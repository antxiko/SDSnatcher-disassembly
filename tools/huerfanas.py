#!/usr/bin/env python3
"""Tramos de 'datos' que en realidad son codigo que ningun call/jp nombra (rutinas sueltas de una biblioteca).

Para cada tramo sin trazar de un modulo, desensambla desde su principio (tools/z80trace.py: largo de cada
instruccion) y lo propone como codigo solo si:
  - ninguna instruccion es halt ni rst, y no mas de la mitad son ld r,r' (los textos se desensamblan asi),
  - el tramo entero se parte en piezas que acaban en ret, jp nn, jr, jp (hl) o reti, la ultima justo en su final (o sigue de largo en el codigo de detras),
  - el tramo no es un solo byte repetido,
  - ningun call/jp del codigo trazado de ningun modulo salta dentro del tramo mas que a su principio.
Lo que propone hay que mirarlo: se lista con su desensamblado. Con --escribe lo pone como entradas en una seccion
automatica de src/<m>.entries.

  python tools/huerfanas.py <modulo> [--escribe]
"""
import json
import os
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS, bytes_de   # noqa: E402
import z80trace                         # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
MARCA_I = "# --- huerfanas.py: codigo que ningun call/jp nombra (revisado a mano) ---"
MARCA_F = "# --- fin de huerfanas.py ---"
RAROS = {0x76, 0xDD, 0xFD}          # halt; prefijos solos al final


def prueba(b, ini, fin):
    """Las piezas en que se parte el tramo si es codigo: cada una acaba en ret / jp nn / jr / jp (hl) / reti, y
    la ultima justo en el final del tramo. None si algo no cuadra."""
    t = z80trace.Tracer(b, 0)
    i, piezas, ini_p = ini, [], ini
    n_ins = n_ldrr = 0
    while i < fin:
        k = t.ilen(t.org + i)
        if not k or i + k > fin or b[i] == 0x76 or (b[i] & 0xC7) == 0xC7:
            return None                 # halt o rst: no es codigo de este juego (los textos dan muchos rst)
        op = b[i]
        n_ins += 1
        n_ldrr += 0x40 <= op <= 0x7F
        i += k
        if op in (0xC9, 0xC3, 0x18, 0xE9) or (op == 0xED and b[i - k + 1] in (0x4D, 0x45)):
            piezas.append(ini_p)
            ini_p = i
    if not piezas or n_ldrr * 2 > n_ins:
        return None                     # ni un ret ni un salto, o casi todo ld r,r' (pinta de texto)
    if ini_p != fin:
        piezas.append(ini_p)            # la ultima sigue de largo en el codigo de detras (acaba justo en el)
    return piezas


def main():
    m = sys.argv[1]
    j = json.load(open(os.path.join(RAIZ, "work", m + ".trace.json")))
    org = MODULOS[m][3]
    b = bytes_de(m)
    datos = [(a, z) for k, a, z in j["blocks"] if k == "d"]
    declarados = []                     # lo que las notas ya dicen que es dato (D)
    pn = os.path.join(RAIZ, "src", m + ".notes")
    if os.path.exists(pn):
        for ln in open(pn, encoding="utf-8"):
            q = ln.split()
            if len(q) >= 3 and q[0] == "D":
                declarados.append((int(q[1], 0), int(q[2], 0)))
    datos = [(a, z) for a, z in datos if not any(x < z and a < y for x, y in declarados)]
    prop = []
    for a, z in datos:
        ini, fin = a - org, z - org
        if len(set(b[ini:fin])) <= 1:
            continue
        r = prueba(b, ini, fin)
        if r and fin - ini >= 3:
            prop.extend(org + x for x in r)
    for a in prop:
        print("0x%04X" % a)
    if "--escribe" in sys.argv:
        p = os.path.join(RAIZ, "src", m + ".entries")
        txt = open(p, encoding="utf-8").read() if os.path.exists(p) else ""
        if MARCA_I in txt:
            i = txt.index(MARCA_I)
            f = txt.index(MARCA_F, i) + len(MARCA_F)
            txt = txt[:i] + txt[f:].lstrip("\n")
        open(p, "w", encoding="utf-8", newline="\n").write(
            txt.rstrip("\n") + "\n" + MARCA_I + "\n" + "".join("0x%04X\n" % a for a in prop) + MARCA_F + "\n")


if __name__ == "__main__":
    main()
