#!/usr/bin/env python3
"""SD Snatcher ejecutado de verdad: el Z80 y el V9938 de tools/msx2run.py con la maquina que
los discos esperan, y los discos servidos desde disk/ (los .dmk, sector a sector).

La maquina (la que se monta aqui, no una concreta):
- slot 0: la BIOS (atrapada por su direccion); slot 1: el cartucho de sonido (SCC+ con 64 KB
  de RAM en 8 bancos de 8 KB, como el que venia con el juego: MEDIRLO en el codigo);
  slot 3: la RAM de 64 KB. Ningun slot expandido (EXPTBL 0xFCC1-0xFCC4 = 0), RAMAD0-3 = 3.
- El arranque es el de MSX-DOS: al llamar al sector 0 (0xC01E, acarreo puesto) las cuatro
  paginas son RAM y la pagina 0 lleva las entradas RDSLT (0x000C), WRSLT (0x0014), CALSLT
  (0x001C), ENASLT (0x0024) y CALLF (0x0030), que aqui se atrapan mientras nadie las pise.
- El BDOS (0xF37D) se atrapa: 0x09 escribir, 0x1A poner el DTA, 0x2F leer sectores (DE el
  primero, H cuantos, L la unidad), 0x30 escribirlos. Un sector con el CRC de datos mal
  (pista 0 cara 1 R=6 del disco 1) se lee igual y luego se llama al gestor de error de
  disco que diga DISKVE (0xF323) con C = 4, como el MSX-DOS 1.
- El puerto 0xA8 elige el slot de cada pagina; el PPI (0xAA/0xA9) da la fila del teclado;
  el PSG (0xA0-0xA2) se apunta, y el registro 14 es el mando.

Uso: s = Sds(); s.arranca(); s.cuadro(60); s.foto("x.png")
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import dmk                                   # noqa: E402
from msx2run import ParadaZ80, V9938         # noqa: E402
from z80run import Z80, Maquina              # noqa: E402

RAIZ = os.path.dirname(AQUI)
RAM, CART, BIOS = 3, 1, 0
SECTOR = 512
ENTRADAS_DOS = (0x000C, 0x0014, 0x001C, 0x0024, 0x0030)
PIDE_DISCO = 0x0966                            # nucleo: (HL) = disco que quiere; lee el sector 0 y compara 'NO.N'
PIDE_DISCO_MOTOR = 0x0639                      # la copia del motor (pide_disco_m): la usan los grupos de la partida
CRC_MAL = 4                                   # codigo de error de disco del MSX-DOS 1: datos (CRC)


def discos():
    """Los tres discos y el de partidas: por disco, {sector logico: (bytes, crc_ok)}."""
    out = {}
    for n, f in ((1, "sds1.dmk"), (2, "sds2.dmk"), (3, "sds3.dmk")):
        im = dmk.lee(os.path.join(RAIZ, "disk", f))
        d = {}
        for s in im["sectores"]:
            p, c, C, H, R, N = s[:6]
            if C == p and H == c and N == 2 and 1 <= R <= 9 and p < 80:
                d[(p * 2 + c) * 9 + R - 1] = (bytes(s[7][:512]).ljust(512, b"\0"), s[9])
        out[n] = d
    sav = open(os.path.join(RAIZ, "disk", "sdsave.dsk"), "rb").read()
    out[4] = {i: (sav[i * SECTOR:(i + 1) * SECTOR], True) for i in range(len(sav) // SECTOR)}
    return out


class Puertos(Maquina):
    def __init__(self, m):
        super().__init__()
        self.m = m
        self.vdp = V9938()

    def escribe(self, p, v):
        p &= 0xFF
        v &= 0xFF
        if p in (0x98, 0x99, 0x9A, 0x9B):
            self.vdp.puerto(p, v)
        elif p == 0xA8:
            self.m.pon_slots(v)
        elif p == 0xA1:
            self.m.sonido.append((self.m.cuadros, "psg", self.psg_reg, v))
            self.psg[self.psg_reg] = v
        else:
            if p not in (0xA0, 0xAA, 0xAB):
                self.m.puertos_raros.add(("out", p))
            super().escribe(p, v)

    def lee(self, p):
        p &= 0xFF
        if p in (0x98, 0x99):
            return self.vdp.lee(p)
        if p == 0xA8:
            return sum(s << (2 * i) for i, s in enumerate(self.m.slot))
        if p == 0xA9:
            return self.m.teclas.get(self.fila, 0xFF)
        if p == 0xA2 and self.psg_reg == 14:
            return self.m.mando
        if p == 0xA2 and self.psg_reg == 15:
            return self.psg[15]
        if p not in (0xA2, 0xAA):
            self.m.puertos_raros.add(("in", p))
        return super().lee(p)


class Sds(Z80):
    POR_CUADRO = 8000        # instrucciones entre dos VBLANK (3,58 MHz / 60 a unos 7,5 ciclos)

    def __init__(self):
        super().__init__()
        self.D = discos()
        self.disco = 1
        self.ram = bytearray(0x10000)
        self.scc = bytearray(0x10000)
        self.modo = 0
        self.vent = [0, 1, 2, 3]
        self.slot = [RAM, RAM, RAM, RAM]
        self.maq = Puertos(self)
        self.vdp = self.maq.vdp
        self.sonido, self.lecturas, self.escrituras = [], [], []
        self.puertos_raros, self.bios_llamada = set(), {}
        self.teclas, self.mando = {}, 0x3F
        self.iff, self.im, self.esperando = 0, 0, False
        self.reloj = self.cuadros = 0
        self.dta = 0x0080
        self.discos_pedidos = []
        self.dos_pisadas = set()
        self._copia = False
        self.origen = None                    # activar con sigue_origen(): sombra de donde vino cada byte
        self.vista()
        for a in range(0xFCC1, 0xFCC5):
            self._escribir(a, 0)
        for a in range(0xF341, 0xF345):
            self._escribir(a, RAM)
        self._escribir16(0xF323, 0xF320)          # DISKVE -> puntero a un gestor que ignora
        self._escribir16(0xF320, 0xF31F)
        self._escribir(0xF31F, 0xC9)
        for a in (0xFD9A, 0xFD9F):
            self._escribir(a, 0xC9)
        self.dos_pisadas.clear()

    # --------------------------------------------------------------- sombra
    def sigue_origen(self):
        """Desde ahora cada byte de RAM (0-0xFFFF) y del cartucho (0x10000 + banco*0x2000) sabe de que
        sector vino (disco << 16 | sector), y cada instruccion ejecutada apunta el suyo en self.ejecutado."""
        import array
        self.origen = array.array("i", [-1]) * 0x30000
        self.ejecutado = {}

    def _donde(self, d):
        """El indice de la sombra para la direccion d con los slots de ahora (None: ROM o nada)."""
        pag = d >> 14
        s = self.slot[pag]
        if s == RAM:
            return d
        if s == CART and pag in (1, 2):
            w = (d - 0x4000) >> 13
            return 0x10000 + (self.vent[w] & 15) * 0x2000 + (d & 0x1FFF)
        return None

    # --------------------------------------------------------------- memoria
    def pon_slots(self, v):
        self.slot = [(v >> (2 * i)) & 3 for i in range(4)]
        self.vista()

    def _pag(self, pag):
        a = pag * 0x4000
        s = self.slot[pag]
        if s == RAM:
            self.mem[a:a + 0x4000] = self.ram[a:a + 0x4000]
        elif s == CART and pag in (1, 2):
            for w in (0, 1):
                v = (pag - 1) * 2 + w
                b = self.vent[v]
                d = a + w * 0x2000
                if v == 3 and b & 0x80:
                    self.mem[d:d + 0x2000] = bytes([0xFF]) * 0x2000
                elif v == 2 and (b & 0x3F) == 0x3F:
                    self.mem[d:d + 0x2000] = bytes([0xFF]) * 0x2000
                else:
                    o = (b & 7) * 0x2000
                    self.mem[d:d + 0x2000] = self.scc[o:o + 0x2000]
        else:
            self.mem[a:a + 0x4000] = bytes([0xFF]) * 0x4000
            if pag == 0 and s == BIOS:
                self.mem[0x0006] = self.mem[0x0007] = 0x98
                self.mem[0x002B] = 0x11

    def vista(self):
        for p in range(4):
            self._pag(p)

    def _escribir(self, d, v):
        d &= 0xFFFF
        v &= 0xFF
        pag = d >> 14
        s = self.slot[pag]
        if self.origen is not None and not self._copia:
            o = self._donde(d)
            if o is not None:
                self.origen[o] = -2                       # lo escribio la CPU (no viene de un sector)
        if s == RAM:
            if d < 0x0038 and pag == 0:
                for e in ENTRADAS_DOS:
                    if e <= d < e + 3:
                        self.dos_pisadas.add(e)
            self.ram[d] = v
            self.mem[d] = v
        elif s == CART and pag in (1, 2):
            w = (d - 0x4000) >> 13
            if d in (0xBFFE, 0xBFFF):
                self.modo = v
                self.sonido.append((self.cuadros, "modo", d, v))
                return
            ram = self.modo & 0x10 or (w < 3 and self.modo & (1 << w))
            if ram:
                b = self.vent[w]
                self.scc[(b & 7) * 0x2000 + (d & 0x1FFF)] = v
                self.mem[d] = v
                return
            if (d & 0x1800) == 0x1000:
                self.vent[w] = v
                self._pag(pag)
            elif (w == 2 and (self.vent[2] & 0x3F) == 0x3F and d >= 0x9800) or \
                 (w == 3 and self.vent[3] & 0x80 and d >= 0xB800):
                self.sonido.append((self.cuadros, "scc", d, v))

    # --------------------------------------------------------------- BIOS y DOS
    def bios(self, pc):
        self.bios_llamada[pc] = self.bios_llamada.get(pc, 0) + 1
        hl = (self.h << 8) | self.l
        if pc == 0x0024:                                  # ENASLT: A slot, H la pagina
            self.slot[(self.h >> 6) & 3] = self.a & 3
            self._pag((self.h >> 6) & 3)
            self.iff = 0
        elif pc in (0x000C, 0x0014):                      # RDSLT / WRSLT
            pag = hl >> 14
            antes = self.slot[pag]
            self.slot[pag] = self.a & 3
            self._pag(pag)
            if pc == 0x000C:
                self.a = self.mem[hl]
            else:
                self._escribir(hl, self.e)
            self.slot[pag] = antes
            self._pag(pag)
            self.iff = 0
        elif pc == 0x001C:                                # CALSLT: IY alto slot, IX direccion
            self.bios(self.ix)
        elif pc == 0x0047:                                # WRTVDP
            self.vdp.registro(self.c & 0x3F, self.b)
        elif pc == 0x0156 or pc == 0x0090:                # KILBUF, GICINI
            pass
        else:
            raise ParadaZ80("BIOS 0x%04X sin hacer (pc antes 0x%04X)" % (pc, self._leer16(self.sp)))

    def bdos(self):
        c = self.c
        de = (self.d << 8) | self.e
        if c == 0x1A:
            self.dta = de
        elif c == 0x09:
            t = []
            while self.mem[de] != 0x24:
                t.append(chr(self.mem[de]))
                de += 1
            self.texto = "".join(t)
            print("BDOS 09:", self.texto)
        elif c in (0x2F, 0x30):
            n, ud = self.h, self.l
            disco = 4 if ud == 1 else self.disco
            mal = False
            for i in range(n):
                sec = de + i
                if c == 0x2F:
                    datos, ok = self.D[disco].get(sec, (bytes(SECTOR), True))
                    for k, x in enumerate(datos):
                        self._escribir(self.dta + i * SECTOR + k, x)
                        if self.origen is not None:
                            o = self._donde((self.dta + i * SECTOR + k) & 0xFFFF)
                            if o is not None:
                                self.origen[o] = (disco << 16) | sec
                    mal |= not ok
                else:
                    a = self.dta + i * SECTOR
                    self.D[disco][sec] = (bytes(self.mem[a:a + SECTOR]), True)
            (self.lecturas if c == 0x2F else self.escrituras).append(
                (self.cuadros, disco, de, n, self.dta, (self._leer16(self.sp))))
            if mal:                                       # el gestor de DISKVE, con C = 4
                gestor = self._leer16(self._leer16(0xF323))
                self.c = CRC_MAL
                self._sub(gestor)
            self.a = 0
        else:
            raise ParadaZ80("BDOS 0x%02X sin hacer" % c)

    # --------------------------------------------------------------- ejecucion
    REGS = ("a", "f", "b", "c", "d", "e", "h", "l", "ix", "iy", "af_", "bc_", "de_", "hl_")

    def _sub(self, donde):
        pc = self.pc
        self._push(pc)
        self._push(0xFFFD)
        self.pc = donde
        n = 0
        while self.pc != 0xFFFD:
            n += 1
            if n > 20_000_000:
                raise ParadaZ80("0x%04X sin volver (pc=0x%04X)" % (donde, self.pc))
            self._paso(con_int=False)
        self.pc = self._pop()

    def interrupcion(self):
        self.iff = 0
        self.vdp.f = 0x80
        self.cuadros += 1
        if self.slot[0] == RAM:                           # la del juego: rst 38h
            self._push(self.pc)
            self.pc = 0x0038
            return
        guarda = [getattr(self, r) for r in self.REGS]
        for g in (0xFD9A, 0xFD9F):
            self._sub(g)
        for r, v in zip(self.REGS, guarda):
            setattr(self, r, v)
        self.iff = 1

    def _paso(self, con_int=True):
        if con_int:
            self.reloj += 1
            if self.reloj >= self.POR_CUADRO or self.esperando:
                if self.iff and (self.vdp.r[1] & 0x20):
                    self.reloj = 0
                    if self.esperando:
                        self.esperando = False
                        self.pc = (self.pc + 1) & 0xFFFF
                    self.interrupcion()
                    return
                if self.reloj >= self.POR_CUADRO:
                    self.reloj = 0
                    self.vdp.f = 0x80                     # el VBLANK llega aunque no interrumpa
                    self.cuadros += 1
                if self.esperando and not self.iff:
                    raise ParadaZ80("halt con di en 0x%04X" % self.pc)
                if self.esperando:
                    return
        pc = self.pc
        if ((pc == PIDE_DISCO and self.mem[pc:pc + 3] == bytes((0x7E, 0xB7, 0xC8))) or
                (pc == PIDE_DISCO_MOTOR and self.mem[pc:pc + 3] == bytes((0x7E, 0xB7, 0x28)))):
            q = self.mem[(self.h << 8) | self.l]
            if 1 <= q <= 3:                               # se mete el disco que pide (y el sector 0 lo dira)
                self.disco = q
                self.discos_pedidos.append((self.cuadros, q))
        if pc == 0xF37D:
            self.bdos()
            self.pc = self._pop()
            return
        if pc < 0x4000 and (self.slot[0] == BIOS or
                            (pc in ENTRADAS_DOS and pc not in self.dos_pisadas)):
            self.bios(pc)
            self.pc = self._pop()
            return
        op = self.mem[pc]
        if op == 0xF3:
            self.iff = 0
        elif op == 0xFB:
            self.iff = 1
        elif op == 0x76:
            self.esperando = True
            return
        elif op == 0xED and self.mem[(pc + 1) & 0xFFFF] in (0x46, 0x56, 0x5E):
            self.im = {0x46: 0, 0x56: 1, 0x5E: 2}[self.mem[pc + 1]]
        elif op == 0xED and self.mem[(pc + 1) & 0xFFFF] in (0x4D, 0x45):
            if self.mem[pc + 1] == 0x45:
                self.iff = 1
        self.pasos += 1
        if self.origen is not None:
            o = self._donde(pc)
            g = self.origen[o] if o is not None else -1
            self.ejecutado.setdefault(g, set()).add((pc, o))
            if op == 0xED and self.mem[(pc + 1) & 0xFFFF] in (0xB0, 0xB8, 0xA0, 0xA8):
                self._ldir_con_origen(self.mem[(pc + 1) & 0xFFFF])
                return
        self._una()

    def _ldir_con_origen(self, op):
        """ldir/lddr/ldi/ldd con la sombra: cada byte copiado se lleva el origen del de la fuente."""
        paso = 1 if op in (0xB0, 0xA0) else -1
        n = ((self.b << 8) | self.c) or 0x10000 if op in (0xB0, 0xB8) else 1
        hl, de = (self.h << 8) | self.l, (self.d << 8) | self.e
        pares = []
        for i in range(n):
            a, b = (hl + i * paso) & 0xFFFF, (de + i * paso) & 0xFFFF
            oa = self._donde(a)
            pares.append((b, self.origen[oa] if oa is not None else -1))
        self._copia = True
        self._una()
        self._copia = False
        for b, g in pares:
            ob = self._donde(b)
            if ob is not None:
                self.origen[ob] = g

    # --------------------------------------------------------------- uso
    def arranca(self):
        """El disco ROM del MSX: el sector 0 en 0xC000, y se le llama en 0xC01E con acarreo."""
        for k, x in enumerate(self.D[1][0][0]):
            self._escribir(0xC000 + k, x)
        self.sp = 0xF51F
        self._push(0xFFFE)
        self.f |= 1
        self.pc = 0xC01E

    def corre(self, hasta=None, tope=50_000_000):
        n = 0
        while self.pc != (hasta if hasta is not None else -1):
            n += 1
            if n > tope:
                raise ParadaZ80("tope de %d pasos (pc=0x%04X)" % (tope, self.pc))
            self._paso()

    def cuadro(self, n=1):
        fin = self.cuadros + n
        while self.cuadros < fin:
            self._paso()

    def pulsa(self, fila, bit, cuadros=4, despues=0):
        self.teclas[fila] = 0xFF & ~(1 << bit)
        self.cuadro(cuadros)
        self.teclas.pop(fila, None)
        self.cuadro(despues)

    def guarda(self, ruta):
        import pickle
        pickle.dump(self, open(ruta, "wb"))


def carga(ruta):
    import pickle
    return pickle.load(open(ruta, "rb"))


ESPACIO, RETURN, ESC, F1 = (8, 0), (7, 7), (7, 2), (6, 5)
ARRIBA, ABAJO, IZQUIERDA, DERECHA = (8, 5), (8, 6), (8, 4), (8, 7)

if __name__ == "__main__":
    s = Sds()
    s.arranca()
    s.cuadro(int(sys.argv[1]) if len(sys.argv) > 1 else 60)
    print("cuadros", s.cuadros, "pc 0x%04X" % s.pc, "lecturas", len(s.lecturas))
