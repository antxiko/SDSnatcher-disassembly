#!/usr/bin/env python3
"""Nombra en las notas las tablas de saltos que el trazado ya conoce, para que no salgan como datos sin
identificar: las de detras de un call al despachador (work/<m>.trace.json "tablas") y las pasadas en HL a
0x0A00 (work/<m>.tablas_hl, de tools/tablas_hl.py). Cada una como D (palabras) con el sitio que la usa.

Escribe una seccion automatica en src/<m>.notes (antes de las de variables.py).

  python tools/tablas_notas.py [modulo ...]
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS   # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
MARCA_I = "# --- tablas_notas.py: tablas de saltos que sigue el trazado (no editar a mano) ---"
MARCA_F = "# --- fin de tablas_notas.py ---"
MARCA_V = "# --- variables.py:"


def main():
    for m in (sys.argv[1:] or list(MODULOS)):
        tabs = []
        tj = os.path.join(RAIZ, "work", m + ".trace.json")
        if os.path.exists(tj):
            for sitio, dests in json.load(open(tj))["tablas"]:
                tabs.append((sitio + 3, len(dests), "tras el call de 0x%04X" % sitio))
        th = os.path.join(RAIZ, "work", m + ".tablas_hl")
        if os.path.exists(th):
            for ln in open(th):
                p = ln.split()
                if len(p) >= 3 and int(p[2]):
                    tabs.append((int(p[1], 16), int(p[2]), "ld hl en 0x%s y call 0x0A00" % p[0]))
        p = os.path.join(RAIZ, "src", m + ".notes")
        txt = open(p, encoding="utf-8").read() if os.path.exists(p) else ""
        if MARCA_I in txt:
            i = txt.index(MARCA_I)
            f = txt.index(MARCA_F, i) + len(MARCA_F)
            txt = txt[:i] + txt[f:].lstrip("\n")
        ya = {int(l.split()[1], 0) for l in txt.splitlines() if l.startswith("D ") and len(l.split()) > 3}
        lineas = []
        for ini, n, quien in sorted(set(tabs)):
            if ini in ya:
                continue
            lineas.append("D 0x%04X 0x%04X saltos_%04X  Tabla de saltos (%d destinos de codigo), %s" %
                          (ini, ini + 2 * n, ini, n, quien))
            lineas.append("F 0x%04X w%d" % (ini, min(n, 8)))
        bloque = MARCA_I + "\n" + "\n".join(lineas) + "\n" + MARCA_F + "\n"
        if MARCA_V in txt:
            i = txt.index(MARCA_V)
            txt = txt[:i] + bloque + txt[i:]
        else:
            txt = txt.rstrip("\n") + "\n" + bloque
        tmp = p + ".tmp"
        open(tmp, "w", encoding="utf-8", newline="\n").write(txt)
        os.replace(tmp, p)
        print("%-11s %3d tablas" % (m, len(lineas) // 2))


if __name__ == "__main__":
    main()
