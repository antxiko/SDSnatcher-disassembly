#!/usr/bin/env python3
"""Copia las notas (C y L) de un modulo a otro donde el codigo es el mismo (el mismo codigo compilado en otro sitio:
el titulo y los programas del disco 3 comparten muchas rutinas, desplazadas y con sus saltos internos cambiados).

Compara los dos listados instruccion a instruccion (difflib), con los numeros de 16 bits que caen dentro de cada
modulo (direcciones propias, que cambian al desplazar) cambiados por "X"; los tramos iguales de 4 instrucciones o
mas se emparejan. Cada nota C/L del origen en una instruccion emparejada pasa al destino, si alli no hay ya una nota
de esa clase; las L con el sufijo del origen. Se escribe en una seccion automatica de src/<destino>.notes. Los
comentarios que nombran una direccion propia del origen pueden no valer en el destino: van como estan.

  python tools/copia_notas.py <origen> <destino>
"""
import difflib
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS, largo   # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
MARCA_V = "# --- variables.py:"


def instrucciones(m):
    org = MODULOS[m][3]
    fin = org + largo(m)
    out = []
    for ln in open(os.path.join(RAIZ, "src", "sds_%s.asm" % m), encoding="utf-8"):
        mm = re.match(r"^\t(\S[^;]*?)\s*;([0-9a-f]{4})", ln)
        if not mm:
            continue
        ins = re.sub(r"\s+", " ", mm.group(1).strip())

        def norm(x):
            v = int(x.group(1), 16)
            return "X" if org <= v < fin else x.group(0)
        ins = re.sub(r"0?([0-9a-f]{4,5})h", norm, ins)
        ins = re.sub(r"\b[LD]_[0-9A-Fa-f]{4}\b|\b[a-z_]+_[a-z0-9_]*\b(?![,(])", "X", ins) if " " in ins else ins
        out.append((int(mm.group(2), 16), ins))
    return out


def main():
    o, d = sys.argv[1], sys.argv[2]
    MI = "# --- copia_notas.py desde %s: el mismo codigo que alli (no editar a mano) ---" % o
    MF = "# --- fin de copia_notas.py desde %s ---" % o
    io, idd = instrucciones(o), instrucciones(d)
    sm = difflib.SequenceMatcher(None, [x[1] for x in io], [x[1] for x in idd], autojunk=False)
    mapa = {}
    for b in sm.get_matching_blocks():
        if b.size >= 4:
            for k in range(b.size):
                mapa[io[b.a + k][0]] = idd[b.b + k][0]
    notas_o = open(os.path.join(RAIZ, "src", o + ".notes"), encoding="utf-8").read().split("\n# --- ")[0].splitlines()
    p = os.path.join(RAIZ, "src", d + ".notes")
    txt = open(p, encoding="utf-8").read() if os.path.exists(p) else ""
    if MI in txt:
        i = txt.index(MI)
        f = txt.index(MF, i) + len(MF)
        txt = txt[:i] + txt[f:].lstrip("\n")
    ya = {(l.split()[0], int(l.split()[1], 0)) for l in txt.splitlines()
          if len(l.split()) > 2 and l.split()[0] in ("C", "L")}
    nombres = {l.split()[2] for l in txt.splitlines() if l.startswith("L ") and len(l.split()) > 2}
    nuevas = []
    for l in notas_o:
        q = l.split(None, 2)
        if len(q) < 3 or q[0] not in ("C", "L"):
            continue
        a = int(q[1], 0)
        if a not in mapa or (q[0], mapa[a]) in ya:
            continue
        nd = mapa[a]
        if q[0] == "L":
            nombre, *resto = q[2].split(None, 1)
            nuevo = "%s_%s" % (nombre, o)
            if nuevo in nombres:
                continue
            nombres.add(nuevo)
            nuevas.append("L 0x%04X %s  %s" % (nd, nuevo, resto[0] if resto else ""))
        else:
            nuevas.append("C 0x%04X %s" % (nd, q[2]))
        ya.add((q[0], nd))
    bloque = MI + "\n" + "\n".join(nuevas) + "\n" + MF + "\n"
    if MARCA_V in txt:
        i = txt.index(MARCA_V)
        txt = txt[:i] + bloque + txt[i:]
    else:
        txt = txt.rstrip("\n") + "\n" + bloque
    tmp = p + ".tmp"
    open(tmp, "w", encoding="utf-8", newline="\n").write(txt)
    os.replace(tmp, p)
    print("%s -> %s: %d notas (%d instrucciones emparejadas)" % (o, d, len(nuevas), len(mapa)))


if __name__ == "__main__":
    main()
