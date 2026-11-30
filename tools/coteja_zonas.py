"""Cotejo de cada foto del juego (tools/fotos_zonas.py) con lo que usa tools/mapas_web.py para pintar esa parte:
la hoja de bloques (sha1 de la VRAM 0x10000, 64 filas) y la paleta del VDP."""
import hashlib
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import donde_combate as DC   # noqa: E402
import formatos as F         # noqa: E402
import mapas_web as M        # noqa: E402

zonas = M.zonas()


def hoja_bytes(dk, k):
    vram = F.grafico(M.fichero(dk, k))[2]
    return bytes(vram.get(0x10000 + i, 0) for i in range(64 * 128))


def area_de(a):
    dk, fl = DC.areas()[a]
    f = DC.D.ficheros(DC.D.disco(dk))
    mapa = [k for k in fl if f[k][4] == 1]
    sala = [k for k in fl if f[k][3] == 0xAE00 and M.es_sala(M.fichero(dk, k))]
    return dk, (mapa[0] if mapa else None), (sala[0] if sala else None)


def coteja(j):
    """(bien, mal): las partes de las fotos del juego cuya hoja y paleta son las del mapa."""
    bien = mal = 0
    for nombre, v in sorted(j.items()):
        if v["C1A0"] != 2:
            continue
        dk, mapa, sala = area_de(v["area"])
        zs = [z for z in zonas if z[0] == dk and z[3] == sala]
        if not zs:
            print(nombre, "SIN ZONA en mapas_web (area %02X mapa %s sala %s)" % (v["area"], mapa, sala))
            mal += 1
            continue
        n, k, hoja, s = zs[0]
        ps = M.partes(M.fichero(n, sala))
        p = ps[v["C1A3"]] if v["C1A3"] < len(ps) else None
        if p is None:
            print(nombre, "parte %d fuera" % v["C1A3"])
            continue
        g = p[5]
        hp = M.hoja_de_parte(g) if g else None
        hf = hp or (n, hoja)
        mia = hashlib.sha1(hoja_bytes(*hf)).hexdigest()
        pal_mia = [list(c) for c in p[0]]
        pal_juego = [[c[0] * 255 // 7, c[1] * 255 // 7, c[2] * 255 // 7] for c in v["paleta"]]
        ok_h = mia == v["hoja"]
        ok_p = pal_mia == pal_juego
        bien += ok_h and ok_p
        mal += not (ok_h and ok_p)
        if not (ok_h and ok_p):
            print(nombre, "zona d%d:%02X sala %02X parte %d grupo %d hoja d%d:%02X" % (n, k, sala, v["C1A3"], g, *hf),
                  "HOJA" if not ok_h else "", "PALETA %s" % [i for i in range(16) if pal_mia[i] != pal_juego[i]] if not ok_p else "")
    return bien, mal


if __name__ == "__main__":
    print(coteja(json.load(open(sys.argv[1]))))
