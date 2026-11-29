#!/usr/bin/env python3
"""Imprime en una linea cada rutina (por su etiqueta) de un listado: instrucciones y comentarios.

  python tools/rutina.py <modulo> <etiqueta|0xDIR> [...]
"""
import re
import sys

m = sys.argv[1]
L = open("src/sds_%s.asm" % m, encoding="utf-8").read().splitlines()
for q in sys.argv[2:]:
    ini = None
    for i, l in enumerate(L):
        if re.match(r"^%s:" % re.escape(q), l) or (q.startswith("0x") and re.search(r";%s\b" % q[2:].lower(), l) and l.startswith("\t")):
            ini = i
            break
    if ini is None:
        print(q, "?")
        continue
    out, n = [q + ":"], 0
    for l in L[ini + 1 if L[ini].endswith(":") or ":" in L[ini].split("\t")[0] else ini:]:
        if re.match(r"^[A-Za-z_]\w*:", l) and n:
            break
        mm = re.match(r"^\t(.*?)\s*;([0-9a-f]{4})(?:\s*;\s*(.*))?$", l)
        if mm:
            n += 1
            out.append("%s %s%s" % (mm.group(2).upper(), re.sub(r"\s+", " ", mm.group(1)), " ;" + mm.group(3)[:25] if mm.group(3) else ""))
    print(" | ".join(out)[:520])
