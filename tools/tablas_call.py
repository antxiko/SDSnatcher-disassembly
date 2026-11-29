#!/usr/bin/env python3
"""Cuantas entradas tiene la tabla de saltos que va detras de cada call al despachador (!tabla_n).

Despachadores: 0x0333 del nucleo (titulo y los dos programas del disco 3) y 0x09FF del motor (juego).
Ambos: pop hl / add a,a / HL + A / jp a la palabra. La tabla son palabras que caen dentro del modulo y por
detras de ella; acaba en la primera que no, o cuando llegaria al primero de sus propios destinos.
Comprobado a mano en 0x075B (6), 0x9BAB (11: sub 5 / cp 0x0B / ret nc), 0xA4D8 (7: cp 7 / ret nc).

Escribe una seccion automatica en src/<m>.entries (!tabla y un !tabla_n por sitio).

  python tools/tablas_call.py [modulo ...]
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS, bytes_de, largo   # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
MARCA_I = "# --- tablas_call.py: tablas tras el call al despachador (no editar a mano) ---"
MARCA_F = "# --- fin de tablas_call.py ---"
DESPACHADOR = {"titulo": 0x0333, "final_a": 0x0333, "final_b": 0x0333}


# despachadores propios de un modulo, con la misma forma (pop hl / add a,a / HL + A / jp a la palabra)
PROPIOS = {"sala_d3_62": [0xB1C6]}        # 0xB1C6: pop hl / add a,a / call 0xB1B0 (HL + A) / jp (hl)


def despachador(m):
    if m in DESPACHADOR:
        return DESPACHADOR[m]
    g = MODULOS[m][4]
    return 0x09FF if g in ("juego", "combate", None) or g.startswith(("sala_", "enem_")) else None


def despachadores(m):
    d = despachador(m)
    return ([d] if d is not None else []) + PROPIOS.get(m, [])


def sitios(m):
    out = []
    for d in despachadores(m):
        out += sitios_de(m, d)
    return sorted(out)


def sitios_de(m, d):
    b, org = bytes_de(m), MODULOS[m][3]
    fin = org + largo(m)
    out = []
    for x in re.finditer(re.escape(bytes([0xCD, d & 255, d >> 8])), b):
        s = org + x.start()
        t0, n, minv = s + 3, 0, 1 << 20
        while t0 + 2 * n + 1 < fin:
            o = t0 + 2 * n - org
            v = b[o] | (b[o + 1] << 8)
            f = t0 + 2 * (n + 1)
            if not (org <= v < fin) or v < f or f > min(minv, v):
                break
            minv = min(minv, v)
            n += 1
            if t0 + 2 * n >= minv:
                break
        if n:
            out.append((s, n))
    return out


def main():
    mods = sys.argv[1:] or [m for m in MODULOS if despachador(m) is not None and m != "nucleo"]
    for m in mods:
        ss = sitios(m)
        p = os.path.join(RAIZ, "src", m + ".entries")
        txt = open(p, encoding="utf-8").read() if os.path.exists(p) else ""
        if MARCA_I in txt:
            txt = txt[:txt.index(MARCA_I)].rstrip("\n") + "\n"
        # los !tabla_n escritos a mano mandan
        a_mano = {int(l.split()[1], 0) for l in txt.splitlines() if l.lower().startswith("!tabla_n")}
        lineas = ["!tabla 0x%04X" % d for d in despachadores(m)] + ["!tabla_n 0x%04X %d" % (s, n) for s, n in ss if s not in a_mano]
        open(p, "w", encoding="utf-8", newline="\n").write(
            txt.rstrip("\n") + "\n" + MARCA_I + "\n" + "\n".join(lineas) + "\n" + MARCA_F + "\n")
        print("%-11s %3d tablas" % (m, len(ss)))


if __name__ == "__main__":
    main()
