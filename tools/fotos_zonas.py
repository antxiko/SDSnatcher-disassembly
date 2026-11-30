#!/usr/bin/env python3
"""Cada parte de cada area, PINTADA POR EL JUEGO (tools/sds_run.py), para cotejar los mapas de tools/mapas_web.py.

Como se llega: desde la foto work/rec_libre.pkl (andando) se hace lo que hace una salida de sala (partida 0x9778
salida_toma): 0xC1BB = 1 (en una salida), 0xC1BC = 0, 0xC1BD = la entrada de llegada (su indice en la lista de
salidas de la sala de destino, (0xAE06), 10 bytes) y 0xC1BE = el area (el inc de 0x978D y el dec de 0x97A2 se anulan). El juego carga el area (0xA3D6), la sala,
la parte de esa entrada (+6) con su grupo (0xA418) y pone al jugador alli.

Uso: python tools/fotos_zonas.py DIR [area ...]   -> DIR/aNN_eMM.png (pantalla) y DIR/fotos.json
     (por foto: area, entrada, parte 0xC1A3, sala 0xC0C2, C1C9, paleta del VDP, sha1 de la hoja de bloques de la VRAM)
"""
import hashlib
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import donde_combate as DC              # noqa: E402
import formatos as F                    # noqa: E402
import mapas_web as M                   # noqa: E402
import sds_run as R                     # noqa: E402

FOTO = os.path.join(RAIZ, "work", "rec_libre.pkl")


def salidas(b):
    """[(indice, parte)] de la lista de salidas de la sala b ((0xAE06), 10 bytes, hasta 0xFF; la parte en +6)."""
    p = F.w16(b, 6) - 0xAE00
    out = []
    i = 0
    while p + 10 * i < len(b) and b[p + 10 * i] != 0xFF:
        out.append((i, b[p + 10 * i + 6]))
        i += 1
    return out


def sala_de_area(a):
    dk, fl = DC.areas()[a]
    for k in fl:
        if DC.D.ficheros(DC.D.disco(dk))[k][3] == 0xAE00 and M.es_sala(M.fichero(dk, k)):
            return dk, k
    return None


def entra(area, entrada, cuadros=400):
    s = R.carga(FOTO)
    m = s.mem
    m[0xC1BB], m[0xC1BC], m[0xC1BD], m[0xC1BE] = 1, 0, entrada, area
    fin = s.cuadros + cuadros
    while s.cuadros < fin:
        s.cuadro(10)
    return s


def foto(s):
    v = s.vdp
    hoja = bytes(v.vram[0x10000:0x10000 + 64 * 128])
    pal = [list(c) for c in v.pal]
    im = v.pagina((v.r[2] >> 5) & 3)
    v.sprites(im)
    return im, hoja, pal


def main(dirsal, areas):
    os.makedirs(dirsal, exist_ok=True)
    ruta = os.path.join(dirsal, "fotos.json")
    out = json.load(open(ruta)) if os.path.exists(ruta) else {}
    for a in areas:
        sd = sala_de_area(a)
        if not sd:
            continue
        b = M.fichero(*sd)
        vistas = set()
        for e, parte in salidas(b):
            if parte in vistas:
                continue
            s = entra(a, e)
            if s.mem[0xC1A0] != 2:              # un combate por el camino: se prueba la entrada siguiente
                continue
            vistas.add(parte)
            im, hoja, pal = foto(s)
            nombre = "a%02X_e%02X" % (a, e)
            im.convert("RGB").save(os.path.join(dirsal, nombre + ".png"))
            out[nombre] = dict(area=a, entrada=e, parte_salida=parte, C1A2=s.mem[0xC1A2], C1A3=s.mem[0xC1A3],
                               C0C2=s.mem[0xC0C2], C1A0=s.mem[0xC1A0], C1C9=s.mem[0xC1C9], C327=s.mem[0xC327],
                               fila=s.mem[0xC508], col=s.mem[0xC509], paleta=pal,
                               hoja=hashlib.sha1(hoja).hexdigest(), disco=s.disco)
            print(nombre, {k: out[nombre][k] for k in ("C1A2", "C1A3", "C0C2", "C1A0", "C327", "disco")}, flush=True)
            with open(ruta, "w") as f:
                json.dump(out, f, indent=0)
    return 0


if __name__ == "__main__":
    areas = [int(x, 16) for x in sys.argv[2:]] or sorted(DC.areas())
    sys.exit(main(sys.argv[1], areas))
