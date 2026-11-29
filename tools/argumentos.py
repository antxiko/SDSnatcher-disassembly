#!/usr/bin/env python3
"""Comenta los argumentos que se cargan antes de llamar a una rutina de biblioteca (src/argumentos.txt).

src/argumentos.txt, una rutina por linea (lo que hace cada registro de entrada, leido en la rutina):
    [titulo]                                   # grupo de modulos donde vale la direccion ([m:modulo]: solo ese)
    0x0D20 fundido_salida  A=cuadros por paso
    0x06FF copia_hmmm  HL=desde (x, y) | DE=a (x, y) | BC=ancho x alto | A=paginas (bits 0-1 fuente, 2-3 destino)
Para cada call/jp a una de ellas, mira hacia atras (hasta 8 instrucciones, sin pasar de una etiqueta ni de otro
salto) la ultima carga de cada registro de entrada: `ld r,n`, `ld rr,nn`, `ld r,(nn)`, `ld rr,(nn)`, `xor a`
(A = 0) o `ld r,r'`. Si esa linea no tiene comentario a mano, le pone "<registro> = <que es>".

Uso: argumentos.py [modulo ...]      (despues, make listado)
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS   # noqa: E402
from variables import grupo   # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
MARCA_I = "# --- argumentos.py: argumentos de las llamadas a la biblioteca (no editar a mano) ---"
MARCA_F = "# --- fin de argumentos.py ---"
MARCA_V = "# --- variables.py:"
PARES = {"hl": ("h", "l"), "de": ("d", "e"), "bc": ("b", "c")}


def tabla():
    t, g = {}, "todos"
    for ln in open(os.path.join(RAIZ, "src", "argumentos.txt"), encoding="utf-8"):
        ln = ln.split("#", 1)[0].rstrip()
        if not ln.strip():
            continue
        if ln.startswith("["):
            g = ln.strip("[] ")
            continue
        a, nombre, resto = ln.split(None, 2)
        regs = {}
        for trozo in resto.split("|"):
            r, que = trozo.strip().split("=", 1)
            regs[r.strip().lower()] = que.strip()
        t.setdefault(g, {})[int(a, 0)] = (nombre, regs)
    return t


def escribe(r, instr):
    """Que registro(s) deja cargados la instruccion (para la busqueda hacia atras)."""
    m = re.match(r"ld (a|b|c|d|e|h|l|hl|de|bc|ix|iy),", instr)
    if m:
        return {m.group(1)}
    if instr == "xor a" or instr.startswith(("sub ", "and ", "or ", "add a,", "inc a", "dec a")):
        return {"a"}
    return set()


def main():
    t = tabla()
    for m in (sys.argv[1:] or list(MODULOS)):
        tab = dict(t.get("todos", {}))
        tab.update(t.get(grupo(m), {}))
        tab.update(t.get("m:" + m, {}))        # las rutinas propias de un solo modulo
        p = os.path.join(RAIZ, "src", m + ".notes")
        txt = open(p, encoding="utf-8").read() if os.path.exists(p) else ""
        auto_v = ""
        if MARCA_I in txt:
            i = txt.index(MARCA_I)
            f = txt.index(MARCA_F, i) + len(MARCA_F)
            txt = txt[:i] + txt[f:].lstrip("\n")
        a_mano = {int(l.split()[1], 0) for l in txt.split(MARCA_V)[0].splitlines()
                  if l.startswith("C ") and len(l.split()) > 2}
        lineas = []
        for ln in open(os.path.join(RAIZ, "src", "sds_%s.asm" % m), encoding="utf-8"):
            if re.match(r"^[A-Za-z_][A-Za-z_0-9]*:", ln):
                lineas.append(None)            # una etiqueta corta la busqueda
                continue
            mm = re.match(r"^\t(\S[^;]*?)\s*;([0-9a-f]{4})", ln)
            if mm:
                lineas.append((int(mm.group(2), 16), re.sub(r"\s+", " ", mm.group(1).strip())))
        nuevas = {}
        for k, x in enumerate(lineas):
            if not x:
                continue
            mm = re.match(r"(?:call|jp)(?: [a-z]+,)? (?:0?([0-9a-f]+)h|([A-Za-z_][A-Za-z_0-9]*))$", x[1])
            if not mm:
                continue
            if mm.group(1):
                dest = int(mm.group(1), 16)
            else:
                dest = next((a for a, (n, r) in tab.items() if n == mm.group(2)), None)
            if dest not in tab:
                continue
            nombre, regs = tab[dest]
            faltan = dict(regs)
            j = k - 1
            while faltan and j >= 0 and k - j <= 8 and lineas[j]:
                a, ins = lineas[j]
                if ins.split()[0] in ("call", "jp", "jr", "ret", "djnz", "rst"):
                    break
                for r in escribe(None, ins):
                    claves = [r] + [pp for pp, (hh, ll) in PARES.items() if r in (hh, ll)]
                    for c in claves:
                        if c in faltan:
                            if a not in a_mano and a not in nuevas:
                                nuevas[a] = "%s = %s (%s)" % (c.upper(), faltan[c], nombre)
                            faltan.pop(c)
                    for c in list(faltan):
                        if c in PARES and r == c:
                            faltan.pop(c)
                j -= 1
        bloque = MARCA_I + "\n" + "".join("C 0x%04X %s\n" % (a, c) for a, c in sorted(nuevas.items())) + MARCA_F + "\n"
        if MARCA_V in txt:
            i = txt.index(MARCA_V)
            txt = txt[:i] + bloque + txt[i:]
        else:
            txt = txt.rstrip("\n") + "\n" + bloque
        tmp = p + ".tmp"
        open(tmp, "w", encoding="utf-8", newline="\n").write(txt)
        os.replace(tmp, p)
        print("%-11s %4d argumentos comentados" % (m, len(nuevas)))


if __name__ == "__main__":
    main()
