#!/usr/bin/env python3
"""Las lecturas de disco con el sector y la cuenta puestos como constantes en el codigo de cada modulo.

Formas (todas medidas en los listados):
  ld hl,NN00 / ld de,SSSS / ld c,2Fh / call 0xF37D     (H = cuantos, L = unidad)
  ld de,SSSS / ld h,NN / call <envoltorio>             (titulo 0x3A8C, motor ...)
  ld bc,SSSS / ld a,NN / ld de,dest / call 0x08DF      (lector virtual del nucleo)
  ld a,NN / ld bc,SSSS / ld de,dest / call ...           (motor 0x3494: 0x0B x3 en 0xD000)
Devuelve [(modulo, direccion, sector, cuantos)].
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS, bytes_de   # noqa: E402


def fijas():
    r = []
    for m, v in MODULOS.items():
        b, org = bytes_de(m), v[3]
        for x in re.finditer(rb"\x21\x00(.)\x11(..)\x0e\x2f", b, re.S):
            r.append((m, org + x.start(), x.group(2)[0] | x.group(2)[1] << 8, x.group(1)[0]))
        for x in re.finditer(rb"\x11(..)\x26(.)\xcd", b, re.S):
            sec = x.group(1)[0] | x.group(1)[1] << 8
            if 0 < sec < 1440:
                r.append((m, org + x.start(), sec, x.group(2)[0]))
        for x in re.finditer(rb"\x01(..)\x3e(.)\x11..\xcd\xdf\x08", b, re.S):
            r.append((m, org + x.start(), x.group(1)[0] | x.group(1)[1] << 8, x.group(2)[0]))
        for x in re.finditer(rb"\x3e(.)\x01(..)\x11..\xcd", b, re.S):
            sec = x.group(2)[0] | x.group(2)[1] << 8
            if 0 < sec < 1440:
                r.append((m, org + x.start(), sec, x.group(1)[0]))
    return r


if __name__ == "__main__":
    for m, a, s, n in fijas():
        print("%-11s %04X  sector %03X x%d" % (m, a, s, n))
