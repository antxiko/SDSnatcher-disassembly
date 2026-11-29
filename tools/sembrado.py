#!/usr/bin/env python3
"""Las direcciones que SE EJECUTARON en tools/sds_run.py (con s.sigue_origen()), repartidas por modulo:
src/<m>.vistas (una por linea). Solo cuentan las que vienen del sector que toca a esa posicion del
modulo (si no, son de otra carga en la misma direccion).

  python tools/sembrado.py work/av.pkl [mas.pkl ...]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sds_run                      # noqa: E402
from modulos import MODULOS, RAIZ, situacion   # noqa: E402


def main():
    vistas = {m: set() for m in MODULOS}
    for ruta in sys.argv[1:]:
        s = sds_run.carga(ruta)
        for g, v in s.ejecutado.items():
            if g < 0:
                continue
            dsk, sec = g >> 16, g & 0xFFFF
            for pc, o in v:
                for m, v2 in MODULOS.items():
                    d2, o2, n2 = situacion(m)
                    org = v2[3]
                    if d2 == dsk and org <= pc < org + n2 and (o2 + pc - org) // 512 == sec:
                        vistas[m].add(pc)
    for m, v in vistas.items():
        anteriores = set()
        p = os.path.join(RAIZ, "src", m + ".vistas")
        if os.path.exists(p):
            anteriores = {int(x, 16) for x in open(p).read().split()}
        v |= anteriores
        open(p, "w").write("".join("%04X\n" % a for a in sorted(v)))
        print("%-10s %5d direcciones ejecutadas" % (m, len(v)))


if __name__ == "__main__":
    main()
