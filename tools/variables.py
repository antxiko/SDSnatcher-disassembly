#!/usr/bin/env python3
"""Comenta cada acceso a una variable de RAM con su nombre (src/variables.txt).

src/variables.txt, una variable por linea (lo medido leyendo el codigo que la usa):
    [titulo]                         # grupo de modulos donde vale (titulo, juego, todos)
    0xC0A2 2 texto_ptr  por donde va el texto que se escribe
El tamano (1 o 2) dice cuantos bytes ocupa; una direccion dentro de una variable de 2 tambien es ella.

Para cada instruccion del listado (src/sds_<m>.asm) que lee o escribe una variable con nombre y que no tiene
comentario a mano en src/<m>.notes, escribe una linea C en la seccion automatica de las notas:
    ld (0c0a2h),hl     -> 0xC0A2 texto_ptr = HL (por donde va el texto que se escribe)
    ld a,(0c0afh)      -> A = 0xC0AF ...
    ld hl,0c0b4h       -> HL apunta a 0xC0B4 ...
Lo escrito a mano manda: aqui solo entra lo que queda.

Uso: variables.py [modulo ...]      (despues, make listado)
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS   # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
MARCA_I = "# --- variables.py: accesos a variables con nombre (no editar a mano) ---"
MARCA_F = "# --- fin de variables.py ---"
GRUPO_DE = {"titulo": "titulo", "final_a": "titulo", "final_b": "titulo", "nucleo": "titulo",
            "carga_motor": "titulo"}


def variables():
    v, grupo = {}, "todos"
    for ln in open(os.path.join(RAIZ, "src", "variables.txt"), encoding="utf-8"):
        ln = ln.split("#", 1)[0].rstrip()
        if not ln.strip():
            continue
        if ln.startswith("["):
            grupo = ln.strip("[] ")
            continue
        if grupo.startswith(("iy:", "ix:")):
            continue
        a, n, nombre, *resto = ln.split(None, 3)
        for k in range(int(n)):
            v.setdefault(grupo, {})[int(a, 0) + k] = (int(a, 0), nombre, " ".join(resto), k)
    return v


def campos():
    """Secciones [ix:modulo] de src/variables.txt: los campos de la estructura que IX apunta en ese modulo."""
    c, actual = {}, None
    for ln in open(os.path.join(RAIZ, "src", "variables.txt"), encoding="utf-8"):
        ln = ln.split("#", 1)[0].rstrip()
        if ln.startswith("["):
            actual = ln.strip("[] ")[3:] if ln.strip("[] ").startswith("ix:") else None
            continue
        if actual and ln.strip():
            a, n, nombre, *resto = ln.split(None, 3)
            c.setdefault(actual, {})[int(a, 0)] = (nombre, " ".join(resto))
    return c


def tramos_iy():
    """Secciones [iy:modulo] de src/variables.txt: los tramos (desde hasta) donde IY apunta a la misma estructura
    que IX (fuera de ellos IY recorre otras listas y no se comenta)."""
    t, actual = {}, None
    for ln in open(os.path.join(RAIZ, "src", "variables.txt"), encoding="utf-8"):
        ln = ln.split("#", 1)[0].rstrip()
        if ln.startswith("["):
            actual = ln.strip("[] ")[3:] if ln.strip("[] ").startswith("iy:") else None
            continue
        if actual and ln.strip():
            a, b = ln.split()[:2]
            t.setdefault(actual, []).append((int(a, 0), int(b, 0)))
    return t


def comenta_ix(instr, tabla, con_iy=False):
    m = re.search(r"\((?:ix%s)\+0?([0-9a-f]+)h\)" % ("|iy" if con_iy else ""), instr)
    if not m:
        return None
    off = int(m.group(1), 16)
    if off not in tabla:
        return None
    nombre, que = tabla[off]
    return "+%02X %s (%s)" % (off, nombre, que)


def grupo(m):
    # el combate (pagina1_d1 y combate) corre con el motor: sus variables y rutinas son las del juego
    # las salas y las tablas de enemigos tambien (cada una es su grupo, pero corren con la partida o el combate)
    g = MODULOS[m][4]
    return GRUPO_DE.get(m, "juego" if g in ("juego", "combate", None) or g.startswith(("sala_", "enem_")) else g)


REG = r"(a|b|c|d|e|h|l|hl|de|bc|ix|iy|sp)"


def comenta(instr, tabla):
    m = re.match(r"ld \(0?([0-9a-f]+)h\)," + REG + r"$", instr)
    if m:
        a = int(m.group(1), 16)
        if a in tabla:
            base, nombre, que, k = tabla[a]
            return "0x%04X %s%s = %s (%s)" % (a, nombre, "+%d" % k if k else "", m.group(2).upper(), que)
    m = re.match(r"ld " + REG + r",\(0?([0-9a-f]+)h\)$", instr)
    if m:
        a = int(m.group(2), 16)
        if a in tabla:
            base, nombre, que, k = tabla[a]
            return "%s = 0x%04X %s%s (%s)" % (m.group(1).upper(), a, nombre, "+%d" % k if k else "", que)
    m = re.match(r"ld (hl|de|bc|ix|iy),0?([0-9a-f]+)h$", instr)
    if m:
        a = int(m.group(2), 16)
        if a in tabla and tabla[a][3] == 0:
            base, nombre, que, k = tabla[a]
            return "%s apunta a 0x%04X %s (%s)" % (m.group(1).upper(), a, nombre, que)
    return None


def main():
    tablas = variables()
    estructuras = campos()
    iys = tramos_iy()
    mods = sys.argv[1:] or list(MODULOS)
    for m in mods:
        tabla = dict(tablas.get("todos", {}))
        tabla.update(tablas.get(grupo(m), {}))
        tabla.update(tablas.get("m:" + m, {}))     # las de un solo modulo
        p = os.path.join(RAIZ, "src", m + ".notes")
        txt = open(p, encoding="utf-8").read() if os.path.exists(p) else ""
        if MARCA_I in txt:
            txt = txt[:txt.index(MARCA_I)].rstrip("\n") + "\n"
        a_mano = {int(l.split()[1], 0) for l in txt.splitlines() if l.startswith("C ") and len(l.split()) > 2}
        nuevas = []
        asm = os.path.join(RAIZ, "src", "sds_%s.asm" % m)
        for ln in open(asm, encoding="utf-8"):
            mm = re.match(r"^\t(\S[^;]*?)\s*;([0-9a-f]{4})", ln)
            if not mm:
                continue
            a = int(mm.group(2), 16)
            if a in a_mano:
                continue
            ins = re.sub(r"\s+", " ", mm.group(1).strip())
            con_iy = any(x <= a < y for x, y in iys.get(m, ()))
            c = comenta(ins, tabla) or (comenta_ix(ins, estructuras[m], con_iy) if m in estructuras else None)
            if c:
                nuevas.append("C 0x%04X %s" % (a, c))
        out = txt.rstrip("\n") + "\n" + MARCA_I + "\n" + "\n".join(nuevas) + "\n" + MARCA_F + "\n"
        open(p, "w", encoding="utf-8", newline="\n").write(out)
        print("%-11s %4d accesos comentados" % (m, len(nuevas)))


if __name__ == "__main__":
    main()
