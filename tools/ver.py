#!/usr/bin/env python3
"""Desensambla un rango de la memoria de una foto del emulador (.pkl) o de un .bin con su org.

  python tools/ver.py work/x.pkl 0x0800 0x08D0
  python tools/ver.py fichero.bin@0x2000 0x2240 0x2300
"""
import os, subprocess, sys, tempfile
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))


def memoria(fuente):
    if "@" in fuente:
        f, org = fuente.split("@")
        m = bytearray(0x10000)
        d = open(f, "rb").read()
        o = int(org, 0)
        m[o:o + len(d)] = d
        return m
    import sds_run
    return sds_run.carga(fuente).ram


def ver(mem, a, b):
    with tempfile.TemporaryDirectory() as t:
        p = os.path.join(t, "x.bin")
        open(p, "wb").write(bytes(mem[a:b]))
        out = subprocess.run(["z80dasm", "-a", "-l", "-g", hex(a), p], capture_output=True, text=True).stdout
    for l in out.splitlines():
        if l.startswith(";") or "org" in l or not l.strip():
            continue
        print(l.replace("\t\t", "\t").rstrip())


if __name__ == "__main__":
    ver(memoria(sys.argv[1]), int(sys.argv[2], 0), int(sys.argv[3], 0))
