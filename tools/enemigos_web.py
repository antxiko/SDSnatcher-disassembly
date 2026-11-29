#!/usr/bin/env python3
"""LOS ENEMIGOS: un GIF de cada uno animado por el propio codigo del combate, en tools/sds_run.py.

Como se llega a cada combate: la foto work/rec_libre.pkl (jugando, en el disco 1); se cargan en la VRAM los
ficheros del grupo de la tabla de enemigos como los deja el motor (los graficos, descompresor 2, en su pagina y
fila; la tabla, descompresor 6, en la VRAM 0x19E00, de donde el motor 0x1024 cambia_combate la pasa a 0xAE00
al entrar en el combate) y la variable 0x2056 (0xCE56) = el enemigo: la partida empieza el combate (L_815B).

Uso: python tools/enemigos_web.py prueba NN      (un combate y sus cuadros en work/enem_NN/)
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import directorio as D                  # noqa: E402
import formatos as F                    # noqa: E402
import sds_run as R                     # noqa: E402

FOTO = os.path.join(RAIZ, "work", "rec_libre.pkl")
TABLA_VRAM = 0x19E00


def fichero(n, k):
    f = D.ficheros(D.disco(n))[k]
    return f, b"".join(D.sector(D.disco(n), f[1] + i) for i in range(f[2]))


def tablas():
    """{enemigo: (disco, tabla, grupo)}: la primera tabla en que sale cada numero (disco 1, 2, 3)."""
    gr = D.grupos(D.disco(1))
    out = {}
    for n, k, sec, c, b, fichas in F.tablas_enemigos():
        gs = [i for i, (dk, fl) in enumerate(gr) if dk == n and k in fl]
        for f in fichas:
            out.setdefault(f[0], (n, k, gs[0] if gs else None))
    return out


def carga_grupo(s, g):
    dk, fl = D.grupos(D.disco(1))[g]
    for k in fl:
        f, b = fichero(dk, k)
        if f[4] == 2 and b[0] == 0x80:
            h, fin, vram, pal = F.grafico(b)
            for a, v in vram.items():
                s.vdp.vram[a & 0x1FFFF] = v
        elif f[4] == 6:
            for i, v in enumerate(b[:0x20000 - TABLA_VRAM]):
                s.vdp.vram[TABLA_VRAM + i] = v


def pantalla(s):
    v = s.vdp
    im = v.pagina((v.r[2] >> 5) & 3)
    v.sprites(im)
    return im


def combate(numero, cuadros=600, cada=2):
    """Las imagenes del combate con el enemigo numero, una cada `cada` cuadros."""
    s = R.carga(FOTO)
    n, k, g = tablas()[numero]
    carga_grupo(s, g)
    s.mem[0xCE56] = numero
    out = []
    for i in range(cuadros // cada):
        s.cuadro(cada)
        out.append(pantalla(s))
    return out, s


def gif(numero, ruta, segundos=5, cada=2):
    """El GIF del combate con el enemigo: desde que el juego entra en el combate (0xC1A0 = 9) hasta `segundos`
    despues, una imagen cada `cada` cuadros (60 por segundo). Devuelve las cifras de la pantalla (0xC800...)."""
    s = R.carga(FOTO)
    n, k, g = tablas()[numero]
    carga_grupo(s, g)
    s.mem[0xCE56] = numero
    tope = s.cuadros + 600
    while s.mem[0xC1A0] != 9:
        s.cuadro(1)
        if s.cuadros > tope:
            raise RuntimeError("%02X: no empieza el combate" % numero)
    ims = []
    for i in range(segundos * 60 // cada):
        s.cuadro(cada)
        ims.append(pantalla(s).convert("P", palette=1, colors=16))
    ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=1000 * cada // 60, loop=0, optimize=True)
    return s


def todos(dirsal):
    os.makedirs(dirsal, exist_ok=True)
    for num in sorted(tablas()):
        ruta = os.path.join(dirsal, "enemigo_%02X.gif" % num)
        try:
            s = gif(num, ruta)
            print(ruta, os.path.getsize(ruta) // 1024, "KB", "en", hex(s.mem[0xC801]), flush=True)
        except Exception as e:                 # noqa: BLE001
            print("%02X: %s" % (num, e), flush=True)


if __name__ == "__main__":
    if sys.argv[1] == "prueba":
        num = int(sys.argv[2], 16)
        ims, s = combate(num, int(sys.argv[3]) if len(sys.argv) > 3 else 400, 4)
        d = os.path.join(RAIZ, "work", "enem_%02X" % num)
        os.makedirs(d, exist_ok=True)
        for i, im in enumerate(ims):
            im.save(os.path.join(d, "f%04d.png" % i))
        print(len(ims), "C801", hex(s.mem[0xC801]), "C1A0", hex(s.mem[0xC1A0]))
    if sys.argv[1] == "gif":
        todos(sys.argv[2] if len(sys.argv) > 2 else os.path.join(RAIZ, "docs", "imagenes", "enemigos"))
