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
  de musica (banderas 0x04, destino 0xA000; los guiones lo piden con la orden 0x35, tools/guiones.py) o uno de
  los tres que lee el nucleo por constantes (sectores 0x480 lee_480 0x09DC, 0x470 0x09F7, 0x130 0x0A0D).
  CASADO (casado()): en el fichero bueno TODOS los canales empiezan con una orden (byte >= 0xE0: FE, F9, E9...)
  y los que se repiten acaban en FD + su propio comienzo; con eso cada musica tiene un solo candidato (las de
  todos los canales en el mismo sitio, 0x01, 0x02, 0x16 y 0x1E, son silencios: paran la musica). El criterio viejo (casa(): cuanto avanzan
  los punteros) se equivocaba en una de cada tres.
- Escribe en el PSG por los puertos 0xA0/0xA1 (0x5716) y en el SCC+ en 0xB800-0xB8AF con el banco 0x80
  (0x571F): 5 ondas de 32 bytes, periodos (0xB8A0), volumenes (0xB8AA) y canales (0xB8AF).
- Un canal acaba con 0xFF; la musica vuelve con 0xFD (salta) y repite con 0xFB/0xFC. La vuelta: el cuadro en el
  que el estado ENTERO de los canales (contadores incluidos) se repite.

Uso: python tools/musicas.py lista              las musicas y su fichero
     python tools/musicas.py mp3 DIR [NN@FICHERO ...]   a DIR/m_NN.mp3 (sin lista: todas, con su casado)
"""
import functools
import gc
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
FIJAS = (0x480, 0x470, 0x130)                   # nucleo 0x09DC, 0x09F7, 0x0A0D
VUELTA = 0xFFF0                                 # direccion de vuelta de las llamadas (se para alli)
MUESTREO = 44100
RELOJ_PSG = 1789772.5
VOLUMEN = (0.0, 0.0137, 0.0205, 0.0291, 0.0423, 0.0618, 0.0847, 0.1369,
           0.1691, 0.2647, 0.3527, 0.4499, 0.5704, 0.6873, 0.8482, 1.0)


def bancos_datos():
    d = D.disco(1)
    return (b"".join(D.sector(d, 0x8E + i) for i in range(16)), b"".join(D.sector(d, 0x9E + i) for i in range(16)))


@functools.lru_cache(None)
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
    for n in (1, 2, 3):                                # las lecturas fijas del nucleo al banco 11 (16 sectores)
        for sec in FIJAS:
            b = b"".join(D.sector(D.disco(n), sec + i) for i in range(16))
            out.setdefault(b, []).append("d%d:s%03X" % (n, sec))
    return out


@functools.lru_cache(None)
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
        with open(FOTO, "rb") as f:
            _FOTO = f.read()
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


def toca(numero, banco11=None, maximo=60 * 300, siembra=None):
    """(cuadros, vuelta, acaba, tramos): las escrituras de cada cuadro, el cuadro al que vuelve, si se calla, y por
    canal el (minimo, maximo) de su puntero de datos (+2/+3). toca.pasos = cuantas posiciones distintas pisaron los
    punteros (con el fichero equivocado apenas se mueven)."""
    s = maquina(banco11)
    if siembra:                                   # (canales 0x4000-0x43FF, 0xDD00-0xDD2F) de openMSX al pedir
        for i, v in enumerate(siembra[0]):
            s._escribir(0x4000 + i, v)
        for i, v in enumerate(siembra[1]):
            s._escribir(0xDD00 + i, v)
    else:
        llama(s, 0x4400)
    llama(s, 0x4403, numero)
    cuadros, vistos, tramos, pisadas = [], {}, {}, set()
    toca.pasos = 0
    toca.ciclos = {}                              # {canal: (cuadro, periodo)} la primera vez que repite SU estado
    por_canal = {}
    for n in range(maximo):
        k = len(s.sonido)
        llama(s, 0x4406)
        s.cuadros += 1
        cuadros.append(escrituras(s, k))
        estado = bytes(s.mem[CANALES:CANALES + 8 * LARGO_CANAL])
        en_marcha = [c for c in range(8) if estado[c * LARGO_CANAL]]        # +0: el sonido (0x46CD)
        for c in en_marcha:
            if c not in toca.ciclos:
                e = estado[c * LARGO_CANAL:(c + 1) * LARGO_CANAL]
                v = por_canal.setdefault(c, {})
                if e in v:
                    toca.ciclos[c] = (v[e], n + 1 - v[e])
                else:
                    v[e] = n + 1
        for c in en_marcha:
            p = estado[c * LARGO_CANAL + 2] | estado[c * LARGO_CANAL + 3] << 8
            lo, hi = tramos.get(c, (p, p))
            tramos[c] = (min(lo, p), max(hi, p))
            pisadas.add(p)
        toca.pasos = len(pisadas)
        if not en_marcha:
            return cuadros, None, True, tramos
        h = hashlib.sha1(estado).digest()
        if h in vistos:
            return cuadros, vistos[h], False, tramos
        vistos[h] = n + 1
    return cuadros, None, False, tramos


def casa(numeros=None, cuadros=200, parte=0, de=1):
    """{sonido: [(posiciones pisadas, ficheros)] de mas a menos}: con su fichero los punteros de los canales
    avanzan; con otro se quedan casi quietos (ej. 0x0A: d1:6A 1100 posiciones en 3000 cuadros, d1:6B unas 10).
    Las musicas de los bancos 9-10: []."""
    fs = ficheros_musica()
    out = {}
    for s, (t, pr, canales) in sorted(musicas().items()):
        if numeros and s not in numeros:
            continue
        if not any(c >= 0xA000 for c in canales):
            out[s] = []
            continue
        if s % de != parte:
            continue
        res = []
        for b, nombres in fs.items():
            try:
                toca(s, b, cuadros)
            except RuntimeError:
                continue
            finally:
                gc.collect()                       # la maquina tiene ciclos (Puertos.m): sin esto no se libera
            res.append((toca.pasos, "/".join(nombres)))
        res.sort(reverse=True)
        out[s] = res
        print("%02X %s" % (s, "  ".join("%s:%d" % (n, k) for k, n in res[:3])), flush=True)
    return out


def graba(numero, banco11, ruta, fundido_s=8.0, tope_s=180):
    """El MP3 de la musica: hasta que se calla, o hasta la vuelta mas fundido_s segundos de lo que se repite. Si el
    estado entero no se repite (canales con periodos distintos: 0x28 1650 y 1680 cuadros), hasta que el canal mas
    largo acaba su primer ciclo, y si alguno no repite, tope_s; en los dos casos con fundido_s de mas.
    Devuelve (cuadros, vuelta, acaba)."""
    import sintesis
    k = int(fundido_s * 60)
    cuadros, vuelta, acaba, tramos = toca(numero, banco11, tope_s * 60 + k)
    if vuelta is not None:
        bucle = cuadros[vuelta:]
        cuadros = cuadros + (bucle * (k // len(bucle) + 1))[:k]
    elif acaba:
        k = 0
    else:
        ciclos = toca.ciclos
        largo = max(a + b for a, b in ciclos.values()) if len(ciclos) == len(tramos) else tope_s * 60
        cuadros = cuadros[:min(largo, tope_s * 60) + k]
    sintesis.a_mp3(sintesis.sintetiza(cuadros), ruta, k)
    return len(cuadros), vuelta, acaba


def empieza_bien(s, b):
    """Todos los canales de la musica s caen en el fichero b sobre una orden (>= 0xE0)."""
    return all(0 <= p - 0xA000 < len(b) and b[p - 0xA000] >= 0xE0 for p in tabla()[s][2])


def lazos(s, b):
    """Cuantos canales de s tienen en b un FD (salta) a su propio comienzo."""
    return sum(1 for p in tabla()[s][2] if b.find(bytes([0xFD, p & 0xFF, p >> 8])) >= 0)


def casado():
    """{sonido: nombre del fichero (el primero de su grupo), None (bancos 9-10) o "" (silencio: todos los canales
    en el mismo puntero)}: el unico fichero en el que la musica empieza bien; si hubiera varios, el de mas lazos."""
    fs = ficheros_musica()
    out = {}
    for s, (t, pr, canales) in sorted(musicas().items()):
        if len(set(canales)) == 1:
            out[s] = ""
        elif not any(c >= 0xA000 for c in canales):
            out[s] = None
        else:
            r = sorted(((lazos(s, b), ns[0]) for b, ns in fs.items() if empieza_bien(s, b)), reverse=True)
            if len(r) > 1 and r[0][0] == r[1][0]:
                raise ValueError("%02X: empate %s" % (s, r[:2]))
            out[s] = r[0][1]
    return out


def banco11(nombre):
    return {n: b for b, ns in ficheros_musica().items() for n in ns}.get(nombre)

if __name__ == "__main__":
    q = sys.argv[1] if len(sys.argv) > 1 else "lista"
    if q == "lista":
        for s, f in casado().items():
            t, pr, can = tabla()[s]
            print("%02X %02X %d canales  %s" % (s, t, len(can), {None: "bancos 9-10", "": "silencio"}.get(f, f)))
    if q == "bins":                                  # los ficheros del banco 11 a work/b11/
        os.makedirs(os.path.join(RAIZ, "work", "b11"), exist_ok=True)
        for b, ns in ficheros_musica().items():
            open(os.path.join(RAIZ, "work", "b11", ns[0].replace(":", "_") + ".bin"), "wb").write(b)
    if q == "mp3":
        fs = {n: b for b, ns in ficheros_musica().items() for n in ns}
        os.makedirs(sys.argv[2], exist_ok=True)
        pedidas = sys.argv[3:] or ["%02X@%s" % (s, f or "") for s, f in casado().items() if f != ""]
        for x in pedidas:                                # sin lista: todas las casadas (los silencios no)
            num, _, f = x.partition("@")                  # 0A@d1:6A
            r = os.path.join(sys.argv[2], "m_%s.mp3" % num.upper())
            print(r, graba(int(num, 16), fs.get(f), r), flush=True)
    if q == "casa":                                  # casa [PARTE DE] [N ...]
        parte, de = (int(sys.argv[2]), int(sys.argv[3])) if len(sys.argv) > 3 and "@" not in sys.argv[2] else (0, 1)
        nums = [int(x, 16) for x in sys.argv[4 if de > 1 else 2:]] or None
        r = casa(nums, parte=parte, de=de)
        json.dump({"%02X" % k: v for k, v in r.items()},
                  open(os.path.join(RAIZ, "work", "musicas_casa_%d.json" % parte), "w"), indent=1)
