#!/usr/bin/env python3
"""LA MUSICA DE SD SNATCHER, tocada por su propio controlador (modulo sonido, banco 8 del cartucho SCC+) en
tools/sds_run.py y sintetizada a MP3.

Lo que se usa del listado de sonido (src/sonido.notes):
- El controlador va en el banco 8 (0x4400; 0x4000-0x43FF son sus canales, 0x40 bytes cada uno) y sus datos en
  los bancos 9 y 10 (disco 1, sectores 0x8E y 0x9E, 16 cada uno; titulo 0x223A). Con los bancos 8-11 en
  0x4000-0xBFFF (nucleo 0x0831): 0x4400 arranca, 0x4403 pide el sonido A, 0x4406 da un cuadro.
- La tabla 0x6631 (banco 9): una palabra por sonido (0x00-0xAF; detras empiezan las entradas, 0x6791) que apunta
  a tipo, prioridad y los punteros de los canales. Tipo 0x10 y 0x30: efectos (1 o 2 canales); 0xCF: musica de 6
  canales (PSG 1-2 y SCC 1-4... los de la mascara); 0xFF: de 8.
- Los canales de muchas musicas estan en 0xA000-0xBFFF: el banco 11, donde cada parte del juego lee SU fichero
  de musica (banderas 0x04, destino 0xA000; los guiones lo piden con la orden 0x35, tools/guiones.py). Cada
  musica se casa con el fichero en el que la toca el controlador sin salirse: los punteros de sus canales (+2/+3)
  se quedan cada uno en su tramo, uno detras de otro y dentro del fichero.
- Escribe en el PSG por los puertos 0xA0/0xA1 (0x5716) y en el SCC+ en 0xB800-0xB8AF con el banco 0x80
  (0x571F): 5 ondas de 32 bytes, periodos (0xB8A0), volumenes (0xB8AA) y canales (0xB8AF).
- Un canal acaba con 0xFF; la musica vuelve con 0xFD (salta) y repite con 0xFB/0xFC. La vuelta: el cuadro en el
  que el estado ENTERO de los canales (contadores incluidos) se repite.

Uso: python tools/musicas.py lista              las musicas y su fichero
     python tools/musicas.py mp3 DIR [N ...]    a DIR/m_NN.mp3
"""
import hashlib
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import directorio as D                          # noqa: E402

RAIZ = D.RAIZ
FOTO = os.path.join(RAIZ, "work", "rec_partida.pkl")   # una partida con el controlador ya cargado
TABLA, ENTRADAS = 0x6631, 0x6791
CANALES, LARGO_CANAL = 0x4000, 0x40
VUELTA = 0xFFF0                                 # direccion de vuelta de las llamadas (se para alli)
MUESTREO = 44100
RELOJ_PSG = 1789772.5
VOLUMEN = (0.0, 0.0137, 0.0205, 0.0291, 0.0423, 0.0618, 0.0847, 0.1369,
           0.1691, 0.2647, 0.3527, 0.4499, 0.5704, 0.6873, 0.8482, 1.0)


def bancos_datos():
    d = D.disco(1)
    return (b"".join(D.sector(d, 0x8E + i) for i in range(16)), b"".join(D.sector(d, 0x9E + i) for i in range(16)))


def ficheros_musica():
    """{contenido: ['d1:6A', ...]}: los ficheros al banco 11 (banderas 0x04, destino 0xA000) de los tres discos."""
    out = {}
    for n in (1, 2, 3):
        f = D.ficheros(D.disco(n))
        for k in sorted(f):
            fl, sec, c, dest, dz, z = f[k]
            if fl & 4 and dest == 0xA000:
                b = b"".join(D.sector(D.disco(n), sec + i) for i in range(c))
                out.setdefault(b, []).append("d%d:%02X" % (n, k))
    return out


def tabla():
    """{sonido: (tipo, prioridad, [canales])} de la tabla 0x6631."""
    b9, b10 = bancos_datos()

    def rd(a):
        return b9[a - 0x6000] if a < 0x8000 else b10[a - 0x8000]

    def w(a):
        return rd(a) | rd(a + 1) << 8
    out = {}
    for s in range((ENTRADAS - TABLA) // 2):
        p = w(TABLA + 2 * s)
        if not 0x6000 <= p < 0xA000:
            continue
        t, pr = rd(p), rd(p + 1)
        n = {0x10: 1, 0x30: 2, 0xCF: 6}.get(t, 8)
        out[s] = (t, pr, [w(p + 2 + 2 * i) for i in range(n)])
    return out


def musicas():
    return {s: v for s, v in tabla().items() if v[0] not in (0x10, 0x30)}


_FOTO = None


def maquina(banco11=None):
    """La partida de FOTO con los bancos 8-11 en las paginas 1 y 2, la RAM del cartucho escribible y, si se da, el
    fichero de musica en el banco 11."""
    import pickle
    global _FOTO
    if _FOTO is None:
        _FOTO = open(FOTO, "rb").read()
    s = pickle.loads(_FOTO)
    if banco11 is not None:
        s.scc[3 * 0x2000:3 * 0x2000 + len(banco11)] = banco11
    s.pon_slots(0b11010111)
    s.vent = [0, 1, 2, 3]
    s.modo = 0x1F
    s.vista()
    s.iff = 0
    return s


def llama(s, pc, a=None, tope=2_000_000):
    if a is not None:
        s.a = a
    s.sp = 0xF000
    s._push(VUELTA)
    s.pc = pc
    n = 0
    while s.pc != VUELTA:
        s._paso(False)
        n += 1
        if n > tope:
            raise RuntimeError("el controlador no vuelve (pc 0x%04X)" % s.pc)


def escrituras(s, desde):
    """Las escrituras al sonido desde el indice desde: [(registro, valor)] (el SCC+ como 0x100 + desplazamiento)."""
    out = []
    for c, que, r, v in s.sonido[desde:]:
        if que == "psg":
            out.append((r & 15, v))
        elif que == "scc" and 0xB800 <= r < 0xB8B0:
            out.append((0x100 + r - 0xB800, v))
    return out


def toca(numero, banco11=None, maximo=60 * 300):
    """(cuadros, vuelta, acaba, tramos): las escrituras de cada cuadro, el cuadro al que vuelve, si se calla, y por
    canal el (minimo, maximo) de su puntero de datos (+2/+3)."""
    s = maquina(banco11)
    llama(s, 0x4400)
    llama(s, 0x4403, numero)
    cuadros, vistos, tramos = [], {}, {}
    for n in range(maximo):
        k = len(s.sonido)
        llama(s, 0x4406)
        s.cuadros += 1
        cuadros.append(escrituras(s, k))
        estado = bytes(s.mem[CANALES:CANALES + 8 * LARGO_CANAL])
        en_marcha = [c for c in range(8) if estado[c * LARGO_CANAL]]        # +0: el sonido (0x46CD)
        for c in en_marcha:
            p = estado[c * LARGO_CANAL + 2] | estado[c * LARGO_CANAL + 3] << 8
            lo, hi = tramos.get(c, (p, p))
            tramos[c] = (min(lo, p), max(hi, p))
        if not en_marcha:
            return cuadros, None, True, tramos
        h = hashlib.sha1(estado).digest()
        if h in vistos:
            return cuadros, vistos[h], False, tramos
        vistos[h] = n + 1
    return cuadros, None, False, tramos


def en_su_sitio(canales, tramos, largo):
    """Cada canal en marcha lee dentro de su tramo: desde su puntero hasta el siguiente puntero de la musica (o el
    final del fichero), sin salirse del banco 11 si empezo en el."""
    ini = sorted(set(canales))
    cual = [0, 1, 4, 5, 6, 7] if len(canales) == 6 else list(range(8))    # tipo 0xCF: canales 1, 2 y 5-8 (0x44A5)
    for c, (lo, hi) in tramos.items():
        if c not in cual:
            return False
        p = canales[cual.index(c)]
        sig = [x for x in ini if x > p]
        fin = sig[0] if sig else (0xA000 + largo if p >= 0xA000 else 0xC000)
        if not (p <= lo and hi < fin):
            return False
    return True


def casa(numeros=None, cuadros=600):
    """{sonido: [nombres de los ficheros con los que se toca en su sitio]} (los de los bancos 9-10: [])."""
    fs = ficheros_musica()
    out = {}
    for s, (t, pr, canales) in sorted(musicas().items()):
        if numeros and s not in numeros:
            continue
        if not any(c >= 0xA000 for c in canales):
            out[s] = []
            continue
        buenos = []
        for b, nombres in fs.items():
            if any(c - 0xA000 >= len(b) for c in canales if c >= 0xA000):
                continue
            try:
                cs, v, acaba, tramos = toca(s, b, cuadros)
            except RuntimeError:
                continue
            if tramos and en_su_sitio(canales, tramos, len(b)):
                buenos.append("/".join(nombres))
        out[s] = buenos
        print("%02X %s" % (s, " | ".join(buenos) or "NINGUNO"), flush=True)
    return out


if __name__ == "__main__":
    q = sys.argv[1] if len(sys.argv) > 1 else "lista"
    if q == "casa":
        r = casa([int(x, 16) for x in sys.argv[2:]] or None)
        json.dump({"%02X" % k: v for k, v in r.items()}, open(os.path.join(RAIZ, "work", "musicas_casa.json"), "w"),
                  indent=1)
