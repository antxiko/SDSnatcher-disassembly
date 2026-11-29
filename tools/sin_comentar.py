#!/usr/bin/env python3
"""Las rutinas de un listado con mas instrucciones sin comentario, con esas lineas, para completarlas.

Uso: sin_comentar.py <modulo> [cuantas rutinas] [minimo sin comentar]
"""
import re
import sys

m = sys.argv[1]
cuantas = int(sys.argv[2]) if len(sys.argv) > 2 else 15
minimo = int(sys.argv[3]) if len(sys.argv) > 3 else 4
lineas = open("src/sds_%s.asm" % m, encoding="utf-8").read().splitlines()
rut, nombre = {}, None
for ln in lineas:
    mm = re.match(r"^([A-Za-z_][A-Za-z_0-9]*):\s*(;.*)?$", ln)
    if mm:
        nombre = mm.group(1)
        rut.setdefault(nombre, [])
        continue
    mm = re.match(r"^\t(\S[^;]*?)\s*;([0-9a-f]{4})(.*)$", ln)
    if mm and nombre:
        resto = mm.group(3)
        hay = any(t.strip() and not t.strip().startswith("-> ") and not t.strip().startswith("BIOS ")
                  for t in resto.split(";", 1)[1].split(" | ")) if ";" in resto else False
        rut[nombre].append((mm.group(2), re.sub(r"\s+", " ", mm.group(1)), hay))
orden = sorted(rut.items(), key=lambda kv: -sum(1 for x in kv[1] if not x[2]))
for n, ins in orden[:cuantas]:
    sin = [x for x in ins if not x[2]]
    if len(sin) < minimo:
        break
    print("== %s (%d de %d sin comentar)" % (n, len(sin), len(ins)))
    print(" | ".join("%s %s%s" % (a, i, "" if not h else " *") for a, i, h in ins))
