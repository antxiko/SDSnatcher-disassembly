#!/usr/bin/env python3
"""Copia las notas (C y L) de un modulo a otro donde el codigo es el mismo (el mismo codigo compilado en otro sitio:
el titulo y los programas del disco 3 comparten muchas rutinas, desplazadas y con sus saltos internos cambiados).

Compara los dos listados instruccion a instruccion (indice de trozos de 6, en cualquier orden), con los numeros de 16 bits que caen dentro de cada
modulo (direcciones propias, que cambian al desplazar) cambiados por "X"; los tramos iguales de 6 instrucciones o
mas (y 4 de ellas sin direcciones propias) se emparejan. Cada nota C/L del origen en una instruccion emparejada pasa al destino, si alli no hay ya una nota
de esa clase; las L con el sufijo del origen. Se escribe en una seccion automatica de src/<destino>.notes. Las
direcciones propias del origen que nombra una nota se cambian por su pareja; si alguna no la tiene, la nota no pasa.

  python tools/copia_notas.py <origen> <destino> [fijas minimas, 4]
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
    minimo = int(sys.argv[3]) if len(sys.argv) > 3 else 4   # instrucciones sin direcciones propias en el tramo
    MI = "# --- copia_notas.py desde %s: el mismo codigo que alli (no editar a mano) ---" % o
    MF = "# --- fin de copia_notas.py desde %s ---" % o
    io, idd = instrucciones(o), instrucciones(d)
    # indice de trozos de 6 instrucciones del origen; para cada sitio del destino, el tramo igual mas largo que
    # empiece por un trozo del indice (en cualquier orden: las rutinas pueden estar colocadas de otra manera)
    K = 6
    so, sd = [x[1] for x in io], [x[1] for x in idd]
    indice = {}
    for k in range(len(so) - K + 1):
        indice.setdefault(tuple(so[k:k + K]), []).append(k)
    mapa = {}
    i = 0
    while i <= len(sd) - K:
        mejor, desde = 0, None
        for j in indice.get(tuple(sd[i:i + K]), ()):
            n = K
            while i + n < len(sd) and j + n < len(so) and sd[i + n] == so[j + n]:
                n += 1
            if n > mejor:
                mejor, desde = n, j
        fijas = sum(1 for k in range(mejor) if "X" not in sd[i + k]) if desde is not None else 0
        if desde is not None and fijas >= minimo:
            for k in range(mejor):
                mapa[io[desde + k][0]] = idd[i + k][0]
            i += mejor
        else:
            i += 1
    # las notas escritas a mano del origen: todo menos las secciones automaticas (# --- x ... # --- fin de x ---)
    notas_o, dentro = [], False
    for l in open(os.path.join(RAIZ, "src", o + ".notes"), encoding="utf-8").read().splitlines():
        if l.startswith("# --- "):
            dentro = not l.startswith("# --- fin de ")
            continue
        if not dentro:
            notas_o.append(l)
    p = os.path.join(RAIZ, "src", d + ".notes")
    txt = open(p, encoding="utf-8").read() if os.path.exists(p) else ""
    if MI in txt:
        i = txt.index(MI)
        f = txt.index(MF, i) + len(MF)
        txt = txt[:i] + txt[f:].lstrip("\n")
    ya = {(l.split()[0], int(l.split()[1], 0)) for l in txt.splitlines()
          if len(l.split()) > 2 and l.split()[0] in ("C", "L")}
    nombres = {l.split()[2] for l in txt.splitlines() if l.startswith("L ") and len(l.split()) > 2}
    oo, fo = MODULOS[o][3], MODULOS[o][3] + largo(o)

    def traduce(texto):
        """Las direcciones propias del origen que nombra el texto, cambiadas por su pareja en el destino; None si
        alguna no la tiene (la nota no vale alli)."""
        malo = []

        def cambia(x):
            v = int(x.group(1), 16)
            if not oo <= v < fo:
                return x.group(0)
            if v in mapa:
                return "0x%04X" % mapa[v]
            malo.append(v)
            return x.group(0)
        t = re.sub(r"0x([0-9A-Fa-f]{4})", cambia, texto)
        return None if malo else t

    nuevas = []
    for l in notas_o:
        q = l.split(None, 2)
        if len(q) < 3 or q[0] not in ("C", "L"):
            continue
        a = int(q[1], 0)
        if a not in mapa or (q[0], mapa[a]) in ya:
            continue
        t = traduce(q[2])
        if t is None:
            continue
        q[2] = t
        nd = mapa[a]
        if q[0] == "L":
            nombre, *resto = q[2].split(None, 1)
            # con el prefijo del origen (ev92_algo) se cambia el prefijo; si no, el sufijo del origen
            nuevo = d + nombre[len(o):] if nombre.startswith(o + "_") else "%s_%s" % (nombre, o)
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
