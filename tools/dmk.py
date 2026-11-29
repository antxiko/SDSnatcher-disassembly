#!/usr/bin/env python3
"""Lector de imagenes DMK (formato de David Keil): pistas en bruto con la tabla de IDAM de cada una.

Cabecera de 16 bytes: [0] protegido, [1] pistas, [2:4] largo de pista (con la tabla de 128 bytes de IDAM),
[4] banderas (bit 4 = una cara, bit 6 = densidad simple), [12:16] 0 salvo imagen nativa.
Cada pista: 64 punteros de 16 bits (bit 15 = doble densidad; 0 = fin) al byte 0xFE del ID del sector,
contados desde el principio de la pista. Tras el ID (C H R N + CRC) viene el gap, la marca (0xFB datos,
0xF8 borrados) y 128 << N bytes + CRC.

  python tools/dmk.py disk/sds1.dmk            # geometria y lo que se sale de 9 x 512 normales
  python tools/dmk.py disk/sds1.dmk --dsk out  # vuelca los sectores normales a un .dsk (720 KB)
"""
import sys


def crc16(data, crc=0xFFFF):
    for b in data:
        crc ^= b << 8
        for _ in range(8):
            crc = ((crc << 1) ^ 0x1021) if crc & 0x8000 else (crc << 1)
            crc &= 0xFFFF
    return crc


def lee(ruta):
    d = open(ruta, "rb").read()
    pistas, largo, band = d[1], d[2] | (d[3] << 8), d[4]
    caras = 1 if band & 0x10 else 2
    sectores = []           # (pista, cara_fisica, C, H, R, N, marca, datos, crc_id_ok, crc_datos_ok, pos)
    for p in range(pistas):
        for c in range(caras):
            base = 16 + (p * caras + c) * largo
            t = d[base:base + largo]
            for i in range(64):
                ptr = t[2 * i] | (t[2 * i + 1] << 8)
                if ptr == 0:
                    break
                off = ptr & 0x3FFF
                C, H, R, N = t[off + 1:off + 5]
                crc_id = (t[off + 5] << 8) | t[off + 6]
                id_ok = crc16(b"\xA1\xA1\xA1" + t[off:off + 5]) == crc_id
                # busca la marca de datos tras el ID (dentro de 43 bytes, como el FDC)
                marca, datos, dat_ok = None, b"", False
                for j in range(off + 7, min(off + 7 + 43, len(t))):
                    if t[j] in (0xFB, 0xF8) and t[j - 1] == 0xA1:
                        marca = t[j]
                        n = 128 << (N & 3)
                        datos = t[j + 1:j + 1 + n]
                        crc_d = (t[j + 1 + n] << 8) | t[j + 2 + n] if j + 2 + n < len(t) else -1
                        dat_ok = crc16(b"\xA1\xA1\xA1" + bytes([marca]) + datos) == crc_d
                        break
                sectores.append((p, c, C, H, R, N, marca, datos, id_ok, dat_ok, off))
    return dict(pistas=pistas, largo=largo, caras=caras, sectores=sectores)


def informe(ruta):
    im = lee(ruta)
    print("%s: %d pistas x %d caras, %d bytes por pista, %d sectores" %
          (ruta, im["pistas"], im["caras"], im["largo"], len(im["sectores"])))
    porpista = {}
    for s in im["sectores"]:
        porpista.setdefault((s[0], s[1]), []).append(s)
    raras = 0
    for (p, c), ss in sorted(porpista.items()):
        normal = (len(ss) == 9 and sorted(s[4] for s in ss) == list(range(1, 10)) and
                  all(s[2] == p and s[3] == c and s[5] == 2 and s[6] == 0xFB and s[8] and s[9] for s in ss))
        if not normal:
            raras += 1
            print("  pista %2d cara %d: %d sectores" % (p, c, len(ss)))
            for s in ss:
                print("     C=%02X H=%02X R=%02X N=%02X marca=%s id_crc=%s datos_crc=%s pos=%d" %
                      (s[2], s[3], s[4], s[5], ("%02X" % s[6]) if s[6] else "--",
                       "ok" if s[8] else "MAL", "ok" if s[9] else "MAL", s[10]))
    print("pistas fuera de lo normal: %d" % raras)


def a_dsk(ruta, salida):
    im = lee(ruta)
    out = bytearray(80 * 2 * 9 * 512)
    for s in im["sectores"]:
        p, c, C, H, R, N = s[:6]
        if C == p and H == c and N == 2 and 1 <= R <= 9 and s[7] and p < 80:
            o = ((p * 2 + c) * 9 + R - 1) * 512
            out[o:o + 512] = s[7][:512].ljust(512, b"\0")
    open(salida, "wb").write(out)


if __name__ == "__main__":
    if "--dsk" in sys.argv:
        a_dsk(sys.argv[1], sys.argv[sys.argv.index("--dsk") + 1])
    else:
        informe(sys.argv[1])
