#!/usr/bin/env python3
"""Copia las notas (C y L) de un modulo a otro en los tramos de bytes identicos (el mismo codigo compilado en otro
sitio: p. ej. el titulo y los programas del disco 3 comparten rutinas desplazadas).

Busca los bloques iguales de al menos 32 bytes (difflib) y, para cada nota C/L del origen que cae dentro de uno, la
pone en el destino en la direccion correspondiente, si alli no hay ya una nota de la misma clase. Las L llevan el
nombre con el sufijo del origen para que no choquen. Se escribe en una seccion automatica de src/<destino>.notes.

  python tools/copia_notas.py <origen> <destino>
"""
import difflib
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS, bytes_de   # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
MARCA_V = "# --- variables.py:"


def main():
    o, d = sys.argv[1], sys.argv[2]
    MI = "# --- copia_notas.py desde %s: el mismo codigo que alli (no editar a mano) ---" % o
    MF = "# --- fin de copia_notas.py desde %s ---" % o
    bo, bd = bytes_de(o), bytes_de(d)
    oo, od = MODULOS[o][3], MODULOS[d][3]
    sm = difflib.SequenceMatcher(None, bo, bd, autojunk=False)
    bloques = [b for b in sm.get_matching_blocks() if b.size >= 32]
    # solo lo escrito a mano en el origen (antes de la primera seccion automatica)
    notas_o = open(os.path.join(RAIZ, "src", o + ".notes"), encoding="utf-8").read().split("\n# --- ")[0].splitlines()
    p = os.path.join(RAIZ, "src", d + ".notes")
    txt = open(p, encoding="utf-8").read() if os.path.exists(p) else ""
    if MI in txt:
        i = txt.index(MI)
        f = txt.index(MF, i) + len(MF)
        txt = txt[:i] + txt[f:].lstrip("\n")
    ya = {(l.split()[0], int(l.split()[1], 0)) for l in txt.splitlines()
          if len(l.split()) > 2 and l.split()[0] in ("C", "L")}
    nuevas = []
    for l in notas_o:
        q = l.split(None, 2)
        if len(q) < 3 or q[0] not in ("C", "L"):
            continue
        a = int(q[1], 0) - oo
        for b in bloques:
            if b.a <= a < b.a + b.size:
                nd = od + b.b + (a - b.a)
                if (q[0], nd) in ya:
                    break
                if q[0] == "L":
                    nombre, *resto = q[2].split(None, 1)
                    nuevas.append("L 0x%04X %s_%s  %s" % (nd, nombre, o, resto[0] if resto else ""))
                else:
                    nuevas.append("C 0x%04X %s" % (nd, q[2]))
                ya.add((q[0], nd))
                break
    bloque = MI + "\n" + "\n".join(nuevas) + "\n" + MF + "\n"
    if MARCA_V in txt:
        i = txt.index(MARCA_V)
        txt = txt[:i] + bloque + txt[i:]
    else:
        txt = txt.rstrip("\n") + "\n" + bloque
    tmp = p + ".tmp"
    open(tmp, "w", encoding="utf-8", newline="\n").write(txt)
    os.replace(tmp, p)
    print("%s -> %s: %d notas en %d tramos iguales" % (o, d, len(nuevas), len(bloques)))


if __name__ == "__main__":
    main()
