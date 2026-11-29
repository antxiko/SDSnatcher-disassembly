#!/usr/bin/env python3
"""Los bloques de 'DATOS sin identificar' de un listado: direccion, largo, quien los nombra (ld/call con esa
direccion) y sus primeros bytes, para identificarlos a mano.

  python tools/sin_ident.py <modulo>
"""
import re
import sys
sys.path.insert(0, "tools")
from modulos import MODULOS, bytes_de   # noqa: E402

m = sys.argv[1]
org = MODULOS[m][3]
b = bytes_de(m)
txt = open("src/sds_%s.asm" % m, encoding="utf-8").read()
for mm in re.finditer(r"DATOS sin identificar  0x([0-9a-f]+)\.\.0x([0-9a-f]+)", txt):
    a, e = int(mm.group(1), 16), int(mm.group(2), 16)
    quien = re.findall(r";([0-9a-f]{4})[^\n]*\n", "")
    refs = [x for x in re.findall(r"\t[^\n;]*0%04xh[^\n]*;([0-9a-f]{4})" % a, txt)]
    print("0x%04X 0x%04X %4d %s | %s" % (a, e, e - a, ",".join(refs[:3]) or "-", b[a - org:min(e, a + 20) - org].hex(" ")))
