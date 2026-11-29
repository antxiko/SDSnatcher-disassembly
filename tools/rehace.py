#!/usr/bin/env python3
"""Rehace los tres discos enteros y comprueba su sha1.

1. El .dsk (720 KB, sectores logicos) de cada disco: los bytes de cada modulo salen de su listado
   reensamblado (work/<m>.out.bin, de `make verify`), puestos en su sitio y en sus copias (tools/modulos.py);
   el resto (datos: graficos, mapas, textos, musica; tools/mapa.py dice de quien es cada sector) sale del disco.
2. El .dmk (pista en bruto): por cada sector normal (C = pista, H = cara, N = 2, R = 1-9) los 512 bytes salen
   del .dsk de 1 y su CRC se vuelve a calcular; lo que no es un sector (huecos, marcas, IDs) y el sector
   protegido (pista 0 cara 1 R=6 del disco 1, que lleva el CRC MAL a proposito) salen de la imagen.
3. sha1 de cada .dmk rehecho = el de disk/SHA1SUMS.

  python tools/rehace.py      (despues de make verify)
"""
import hashlib
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import dmk                                         # noqa: E402
from modulos import COPIAS, MODULOS, SECTOR, situacion   # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")


def dsk_rehecho(n):
    d = bytearray(open(os.path.join(RAIZ, "work", "sds%d.dsk" % n), "rb").read())
    puestos = 0
    for m in MODULOS:
        out = open(os.path.join(RAIZ, "work", m + ".out.bin"), "rb").read()
        dsk, o, k = situacion(m)
        assert len(out) == k, (m, len(out), k)
        sitios = [(dsk, o)] + [(d2, s2 * SECTOR + (o % SECTOR)) for d2, s2 in COPIAS.get(m, ())]
        for d2, o2 in sitios:
            if d2 == n:
                d[o2:o2 + k] = out
                puestos += k
    return bytes(d), puestos


def dmk_rehecho(n, dsk):
    ruta = os.path.join(RAIZ, "disk", "sds%d.dmk" % n)
    raw = bytearray(open(ruta, "rb").read())
    im = dmk.lee(ruta)
    caras, largo = im["caras"], im["largo"]
    for s in im["sectores"]:
        p, c, C, H, R, N, marca, datos, id_ok, dat_ok, off = s
        if not (C == p and H == c and N == 2 and 1 <= R <= 9 and p < 80 and marca):
            continue
        if not dat_ok:                     # el sector protegido: tal cual, con su CRC malo
            continue
        base = 16 + (p * caras + c) * largo
        t = raw[base:base + largo]
        j = next(j for j in range(off + 7, off + 50) if t[j] == marca and t[j - 1] == 0xA1)
        sec = dsk[((p * 2 + c) * 9 + R - 1) * SECTOR:][:SECTOR]
        crc = dmk.crc16(b"\xA1\xA1\xA1" + bytes([marca]) + sec)
        raw[base + j + 1:base + j + 1 + SECTOR] = sec
        raw[base + j + 1 + SECTOR] = crc >> 8
        raw[base + j + 2 + SECTOR] = crc & 0xFF
    return bytes(raw)


def sha1s():
    r = {}
    for ln in open(os.path.join(RAIZ, "disk", "SHA1SUMS")):
        h, f = ln.split()
        r[f.lstrip("*")] = h
    return r


def main():
    buenos = sha1s()
    mal = 0
    for n in (1, 2, 3):
        dsk, puestos = dsk_rehecho(n)
        raw = dmk_rehecho(n, dsk)
        h = hashlib.sha1(raw).hexdigest()
        ok = h == buenos["sds%d.dmk" % n]
        mal += not ok
        print("disco %d: %6d bytes desde los listados, sds%d.dmk %s %s" % (n, puestos, n, h[:12], "OK" if ok else "DISTINTO"))
    if mal:
        sys.exit(1)
    print("OK: los tres .dmk rehechos dan su sha1")


if __name__ == "__main__":
    main()
