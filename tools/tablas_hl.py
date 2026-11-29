#!/usr/bin/env python3
"""Tablas de saltos pasadas en HL: `ld hl,tabla` y, a menos de 16 bytes, `call/jp 0x0A00` del motor
(0x0A00: add a,a / HL + A / ld a,(hl) / inc hl / ld h,(hl) / ld l,a / jp (hl)).

Las palabras de la tabla son destinos de codigo. La tabla acaba en la primera palabra que no cae dentro del
modulo, o cuando llegaria al primero de sus propios destinos que vaya detras de ella. Si antes del call hay un
`cp n` con salto por acarreo (el limite del indice), se usan n entradas.

Escribe una seccion automatica en src/<m>.entries con los destinos (y deja la lista en work/<m>.tablas_hl).

  python tools/tablas_hl.py [modulo ...]
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS, bytes_de, largo   # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
MARCA_I = "# --- tablas_hl.py: destinos de tablas pasadas en HL a 0x0A00 (no editar a mano) ---"
MARCA_F = "# --- fin de tablas_hl.py ---"
DESPACHA = 0x0A00
GRUPOS = ("juego", None)


def tablas(m):
    b, org = bytes_de(m), MODULOS[m][3]
    fin = org + largo(m)
    w = lambda a: b[a - org] | (b[a - org + 1] << 8)
    out = []
    for x in re.finditer(rb"\x21(..)", b, re.S):
        t = x.group(1)[0] | (x.group(1)[1] << 8)
        if not org <= t < fin - 1:
            continue
        cola = b[x.end():x.end() + 16]
        k = cola.find(bytes([0xCD, DESPACHA & 255, DESPACHA >> 8]))
        if k < 0:
            k = cola.find(bytes([0xC3, DESPACHA & 255, DESPACHA >> 8]))
        if k < 0:
            continue
        antes = b[max(0, x.start() - 12):x.start()]
        limite = None
        mm = re.search(rb"\xfe(.)(\x30|\xd0|\xd2)", antes, re.S)
        if mm:
            limite = mm.group(1)[0]
        dest, minv, n = [], 1 << 20, 0
        while t + 2 * n + 1 < fin:
            if limite is not None and n >= limite:
                break
            v = w(t + 2 * n)
            if not org <= v < fin or t + 2 * (n + 1) > min(minv, v if v > t else 1 << 20):
                break
            dest.append(v)
            if v > t:
                minv = min(minv, v)
            n += 1
            if limite is None and n >= 64:
                break
        out.append((org + x.start(), t, dest))
    return out


def main():
    mods = sys.argv[1:] or [m for m in MODULOS if MODULOS[m][4] in GRUPOS]
    for m in mods:
        ts = tablas(m)
        p = os.path.join(RAIZ, "src", m + ".entries")
        txt = open(p, encoding="utf-8").read() if os.path.exists(p) else ""
        if MARCA_I in txt:
            txt = txt[:txt.index(MARCA_I)].rstrip("\n") + "\n"
        lineas = []
        for sitio, t, dest in ts:
            for v in sorted(set(dest)):
                lineas.append("0x%04X   # tabla 0x%04X (ld hl en 0x%04X)" % (v, t, sitio))
        open(p, "w", encoding="utf-8", newline="\n").write(
            txt.rstrip("\n") + "\n" + MARCA_I + "\n" + "\n".join(lineas) + "\n" + MARCA_F + "\n")
        with open(os.path.join(RAIZ, "work", m + ".tablas_hl"), "w") as f:
            for sitio, t, dest in ts:
                f.write("%04X %04X %d %s\n" % (sitio, t, len(dest), " ".join("%04X" % v for v in dest)))
        print("%-11s %3d tablas, %4d destinos" % (m, len(ts), len(lineas)))


if __name__ == "__main__":
    main()
