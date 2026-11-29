#!/usr/bin/env python3
"""Coteja la salida de tools/omsx_musica.tcl (openMSX: el controlador del juego de verdad) con tools/musicas.py.

Para cada "S n": el estado del PSG (registros 0-13) y del SCC+ (0xB800-0xB8AF) al final de cada cuadro, en openMSX
y en musicas.toca(n) partiendo del estado que habia en openMSX al pedirla; se comparan los registros que la musica
escribe. El primer tramo de openMSX lleva tambien lo que escribe la peticion (0x4403).

Uso: python tools/coteja_musica.py SALIDA.txt "n fichero n fichero ..."   (fichero: .bin del banco 11 o -)
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import musicas as M                              # noqa: E402


ESTADOS = {}                                     # {n: [(canales, 0xDD00)]} de las lineas E
PETICIONES = {}                                  # {n: [(cuadro, A)]} de las lineas P


def lee(ruta):
    """[(n, estado al pedir {reg: v}, [cuadros [(reg, v)]], (canales, 0xDD00-0xDD2F))] con el SCC+ como 0x100 +
    desplazamiento."""
    out, estado, actual, siembra = [], {}, None, [b"", b""]
    for ln in open(ruta):
        p = ln.split()
        if not p:
            continue
        if p[0] == "M":
            siembra[0] = bytes.fromhex(p[1])
        elif p[0] == "D":
            siembra[1] = bytes.fromhex(p[1])
        elif p[0] == "S":
            actual = (int(p[1]), dict(estado), [[]], tuple(siembra))
            out.append(actual)
        elif p[0] == "P":                         # una peticion: la nuestra (la primera) o del juego
            if actual:
                PETICIONES.setdefault(actual[0], []).append((len(actual[2]) - 1, int(p[1])))
        elif p[0] == "E":                         # estado al empezar el cuadro (sonda con -todo)
            if actual:
                ESTADOS.setdefault(actual[0], []).append((bytes.fromhex(p[1]), bytes.fromhex(p[2])))
        elif p[0] == "F":
            if actual:
                actual[2].append([])
        else:
            r = int(p[1]) + (0x100 if p[0] == "C" else 0)
            v = int(p[2])
            if p[0] == "W" and int(p[1]) >= 14:
                continue
            estado[r] = v
            if actual:
                actual[2][-1].append((r, v))
    return out


def coteja(n, inicial, suyos, banco11, siembra=None):
    mios, vuelta, acaba, tramos = M.toca(n, banco11, len(suyos), siembra)
    usados = {r for c in mios for r, v in c}
    a, b = dict(inicial), dict(inicial)
    k = min(len(mios), len(suyos))
    for i in range(k):
        for r, v in suyos[i]:
            a[r] = v
        for r, v in mios[i]:
            b[r] = v
        for r in usados:
            if a.get(r) != b.get(r):
                return i, k, r, a.get(r), b.get(r)
    return None, k, None, None, None


if __name__ == "__main__":
    pares = sys.argv[2].split()
    fichero = {int(pares[i]): pares[i + 1] for i in range(0, len(pares), 2)}
    malas = 0
    for n, inicial, cuadros, siembra in lee(sys.argv[1]):
        f = fichero.get(n, "-")
        b = open(f, "rb").read() if f != "-" else None
        ajena = [c for c, a in PETICIONES.get(n, []) if not (c == 0 and a == n)]
        hasta = min(ajena) if ajena else len(cuadros) - 1      # el juego pidio otro sonido: se compara hasta ahi
        i, k, r, va, vb = coteja(n, inicial, cuadros[:hasta], b, siembra)
        if i is None:
            print("0x%02X: %d cuadros iguales%s" % (n, k, " (el juego pide otro sonido en el %d)" % hasta if ajena else ""))
        else:
            malas += 1
            print("0x%02X: distinto en el cuadro %d de %d: registro 0x%X openMSX %s, aqui %s" % (n, i, k, r, va, vb))
    sys.exit(1 if malas else 0)
