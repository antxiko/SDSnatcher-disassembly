#!/usr/bin/env python3
"""Nombra los registros del VDP que escribe cada `out (c),r` del listado.

Sigue, instruccion a instruccion, que puerto hay en C (0x98-0x9B, sacado de las variables 0x0006/0x0007 del BIOS
o de un numero) y que valor constante hay en A:
  - en el puerto 0x99, el segundo `out (c),a` con A = 0x80 | n escribe el registro R#n (el valor es el de la
    escritura anterior). Si n = 17, desde ahi el puerto 0x9B escribe R#k, R#k+1... (k = el valor, sin el bit 7);
    si n = 15, el `in a,(c)` siguiente del puerto 0x99 lee el registro de estado S#k.
  - en el puerto 0x9B, cada `out (c),r` es el registro indirecto que toca, con su nombre (SX, DX, NX, CMD...).
Un salto sin condicion, un ret o un call borran lo seguido. Las lineas con comentario a mano no se tocan.
Escribe una seccion automatica en src/<m>.notes, antes de la de variables.py.

  python tools/vdp_notas.py [modulo ...]
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS   # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
MARCA_I = "# --- vdp_notas.py: registros del VDP de cada out (no editar a mano) ---"
MARCA_F = "# --- fin de vdp_notas.py ---"
MARCA_V = "# --- variables.py:"

NOMBRE = {0: "modo 0", 1: "modo 1", 2: "tabla de nombres", 3: "tabla de colores", 4: "tabla de patrones",
          5: "atributos de sprites", 6: "patrones de sprites", 7: "color del borde", 8: "modo 2", 9: "modo 3",
          10: "tabla de colores alta", 11: "atributos de sprites alta", 12: "colores del parpadeo",
          13: "tiempos del parpadeo", 14: "VRAM, bits 14-16", 15: "puntero de estado", 16: "puntero de paleta",
          17: "puntero indirecto", 18: "ajuste de la pantalla", 19: "linea de interrupcion",
          23: "desplazamiento vertical",
          32: "SX bajo", 33: "SX alto", 34: "SY bajo", 35: "SY alto", 36: "DX bajo", 37: "DX alto",
          38: "DY bajo", 39: "DY alto", 40: "NX bajo", 41: "NX alto", 42: "NY bajo", 43: "NY alto",
          44: "CLR: color o byte", 45: "ARG", 46: "CMD: la orden"}
ESTADO = {0: "interrupcion de cuadro", 1: "interrupcion de linea", 2: "orden en marcha (bit 0 CE)",
          3: "x de la colision", 5: "y de la colision", 7: "byte del VDP (LMCM)", 8: "x del borde", 9: "x alta"}


def nombre(n):
    return "R#%d %s" % (n, NOMBRE.get(n, ""))


def notas_de(m):
    lineas = []
    for ln in open(os.path.join(RAIZ, "src", "sds_%s.asm" % m), encoding="utf-8"):
        mm = re.match(r"^\t(\S[^;]*?)\s*;([0-9a-f]{4})", ln)
        if mm:
            lineas.append((int(mm.group(2), 16), re.sub(r"\s+", " ", mm.group(1).strip())))
    out = {}
    r = {}            # simbolos de registros: numero, o ("P", puerto) para valores de puerto
    c = None
    previa = None     # valor de la ultima escritura de datos al 0x99 (para la pareja valor, registro)
    indirecto = None
    estado = None

    def val(x):
        x = x.strip()
        if re.fullmatch(r"0?[0-9a-f]+h", x):
            return int(x[:-1], 16)
        return r.get(x)
    for k, (a, ins) in enumerate(lineas):
        op = ins.split()[0]
        arg = ins[len(op):].strip()
        if op in ("ret", "reti", "retn") and arg == "" or op in ("jp", "jr") and "," not in arg or op == "call" \
                or op == "rst":
            r, c, previa, indirecto, estado = {}, None, None, None, None
            continue
        mm = re.fullmatch(r"ld (a|b|c|d|e|h|l),(.+)", ins)
        if mm:
            d, s = mm.groups()
            if s == "(00007h)":
                r[d] = ("P", 0x98)
            elif s == "(00006h)":
                r[d] = ("P", 0x98)
            else:
                v = val(s)
                r[d] = v
            if d == "c":
                c = r["c"][1] if isinstance(r.get("c"), tuple) else r.get("c")
            continue
        if ins == "ld hl,(00006h)":
            r["h"], r["l"] = ("P", 0x98), ("P", 0x98)
            continue
        mm = re.fullmatch(r"(inc|dec) (a|b|c|d|e|h|l)", ins)
        if mm:
            o, d = mm.groups()
            x = r.get(d)
            if isinstance(x, tuple):
                r[d] = ("P", x[1] + (1 if o == "inc" else -1))
            elif isinstance(x, int):
                r[d] = (x + (1 if o == "inc" else -1)) & 0xFF
            else:
                r[d] = None
            if d == "c" and c is not None:
                c += 1 if o == "inc" else -1
            elif d == "c":
                c = None
            continue
        if ins == "xor a":
            r["a"] = 0
            continue
        mm = re.fullmatch(r"out \(c\),(a|b|c|d|e|h|l)", ins)
        if mm:
            s = mm.group(1)
            v = r.get(s)
            v = v if isinstance(v, int) else None
            if c == 0x99:
                if previa is None:
                    previa = (v, a)
                else:
                    if v is not None and v & 0x80:
                        n = v & 0x3F
                        if a not in out:
                            out[a] = "al registro %s" % nombre(n)
                        if n == 17 and previa[0] is not None:
                            indirecto = previa[0] & 0x3F
                        if n == 15 and previa[0] is not None:
                            estado = previa[0] & 0x0F
                    elif v is not None and a not in out:
                        out[a] = "direccion de la VRAM, bits 8-13, para %s" % ("escribir" if v & 0x40 else "leer")
                    previa = None
            elif c == 0x9B and indirecto is not None:
                if a not in out:
                    out[a] = "%s = %s" % (nombre(indirecto), s.upper())
                indirecto += 1
            elif c == 0x9A and a not in out:
                out[a] = "a la paleta"
            elif c == 0x98 and a not in out:
                out[a] = "a la VRAM"
            continue
        mm = re.fullmatch(r"in (a|b|c|d|e|h|l),\(c\)", ins)
        if mm:
            if c == 0x99 and estado is not None and a not in out:
                out[a] = "lee S#%d %s" % (estado, ESTADO.get(estado, ""))
            elif c == 0x98 and a not in out:
                out[a] = "de la VRAM"
            r[mm.group(1)] = None
            continue
        # cualquier otra instruccion que escriba un registro lo deja sin valor conocido
        mm = re.match(r"(?:ld|add|adc|sub|sbc|and|or|xor|rl|rr|rlc|rrc|sla|sra|srl|pop|ex|exx|cpl|neg|rlca|rrca|rla|rra|daa|in) ?([a-z]*)", ins)
        if mm:
            if op in ("exx", "ex") or op == "pop":
                r, c = {}, None
                if op == "exx":
                    previa, indirecto = previa, indirecto
            elif op in ("add", "adc", "sub", "sbc", "and", "or", "xor", "cpl", "neg", "rlca", "rrca", "rla", "rra",
                        "daa"):
                r["a"] = None
            elif mm.group(1) in r or len(mm.group(1)) == 1:
                d = mm.group(1)
                r[d] = None
                if d == "c":
                    c = None
    return out


def main():
    for m in (sys.argv[1:] or list(MODULOS)):
        p = os.path.join(RAIZ, "src", m + ".notes")
        txt = open(p, encoding="utf-8").read() if os.path.exists(p) else ""
        if MARCA_I in txt:
            i = txt.index(MARCA_I)
            f = txt.index(MARCA_F, i) + len(MARCA_F)
            txt = txt[:i] + txt[f:].lstrip("\n")
        ya = {int(l.split()[1], 0) for l in txt.split(MARCA_V)[0].splitlines()
              if l.startswith("C ") and len(l.split()) > 2}
        nuevas = {a: t for a, t in notas_de(m).items() if a not in ya}
        bloque = MARCA_I + "\n" + "".join("C 0x%04X %s\n" % (a, t) for a, t in sorted(nuevas.items())) + MARCA_F + "\n"
        if MARCA_V in txt:
            i = txt.index(MARCA_V)
            txt = txt[:i] + bloque + txt[i:]
        else:
            txt = txt.rstrip("\n") + "\n" + bloque
        tmp = p + ".tmp"
        open(tmp, "w", encoding="utf-8", newline="\n").write(txt)
        os.replace(tmp, p)
        print("%-11s %4d out del VDP" % (m, len(nuevas)))


if __name__ == "__main__":
    main()
