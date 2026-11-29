#!/usr/bin/env python3
"""Nombra en las notas las tablas de saltos que el trazado ya conoce, para que no salgan como datos sin
identificar: las de detras de un call al despachador (work/<m>.trace.json "tablas") y las pasadas en HL a
0x0A00 (work/<m>.tablas_hl, de tools/tablas_hl.py). Cada una como D (palabras) con el sitio que la usa.

Escribe una seccion automatica en src/<m>.notes (antes de las de variables.py).

  python tools/tablas_notas.py [modulo ...]
"""
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS   # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
MARCA_I = "# --- tablas_notas.py: tablas de saltos que sigue el trazado (no editar a mano) ---"
MARCA_F = "# --- fin de tablas_notas.py ---"
MARCA_V = "# --- variables.py:"


def argumentos_en_linea(m):
    """Los bytes que van detras de cada call a una rutina declarada con `!skip dir n` en src/<m>.entries: el
    argumento en linea que la rutina lee de la pila (n bytes)."""
    skip = {}
    pe = os.path.join(RAIZ, "src", m + ".entries")
    if os.path.exists(pe):
        for ln in open(pe):
            ln = ln.split("#")[0].strip()
            if ln.lower().startswith("!skip"):
                _, a, n = ln.split()[:3]
                skip[int(a, 0)] = int(n, 0)
    if not skip:
        return []
    asm = os.path.join(RAIZ, "src", "sds_%s.asm" % m)
    if not os.path.exists(asm):
        return []
    lineas = open(asm, encoding="utf-8").read().splitlines()
    nombres, pend = {}, []
    for ln in lineas:
        mm = re.match(r"^([A-Za-z_]\w*):", ln)
        if mm:
            pend.append(mm.group(1))
            continue
        mm = re.match(r"^	\S.*;([0-9a-f]{4})", ln)
        if mm:
            for n in pend:
                nombres[n] = int(mm.group(1), 16)
            pend = []
    for ln in lineas:
        mm = re.match(r"^([A-Za-z_]\w*):\s+equ\s+0x0*([0-9a-fA-F]+)", ln)
        if mm:
            nombres[mm.group(1)] = int(mm.group(2), 16)
    out = []
    for ln in lineas:
        mm = re.match(r"^	call\s+(?:[a-z]+,)?(\S+?)\s*;([0-9a-f]{4})", ln)
        if not mm:
            continue
        d = mm.group(1)
        dest = int(d[:-1], 16) if re.fullmatch(r"0?[0-9a-f]+h", d) else nombres.get(d)
        if dest in skip:
            out.append((int(mm.group(2), 16) + 3, skip[dest], "arg 0x%04X" % dest))
    return out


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
        tabs += argumentos_en_linea(m)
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
            if quien.startswith("arg "):
                lineas.append("D 0x%04X 0x%04X arg_%04X  Argumento en linea (%d bytes) de la llamada a %s" %
                              (ini, ini + n, ini, n, quien[4:]))
                lineas.append("F 0x%04X %d" % (ini, n))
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
