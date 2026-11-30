#!/usr/bin/env python3
"""LAS ESCENAS: las escenas que el juego cuenta fuera del mapa, grabadas ejecutando el juego (tools/sds_run.py) y
hechas GIF por planos.

Como se graban (work/paso8/graba.py): desde la partida andando (work/rec_libre.pkl) se mete una llamada a la rutina
del motor que las lanza (como en tools/caras_web.py), y se guarda la pantalla cada 4 cuadros despues de la
interrupcion (la que pone en R#2 la pagina que se ve: el doble bufer de los creditos), con el espacio pulsado cada
cierto tiempo para que avance el texto:
  motor 0x3B4F (lo pide el guion de la sala 0x15 con codigo 0x020F): carga_d3 0xD000, la escena del disco 3 (final_a)
  motor 0x3B5E al_final (codigo 0x0287): carga_d3 0xD003, el final (final_b) con los creditos

  python tools/escenas_web.py gifs                         los GIF de las tres escenas (de las grabaciones de work/paso8)
  python tools/escenas_web.py pagina                       docs/THE-SCENES.md y docs/es/LAS-ESCENAS.md
  python tools/escenas_web.py planos DIR SALIDA [PREFIJO]   un GIF por plano (corte = pantalla negra) en SALIDA
  python tools/escenas_web.py textos DIR SALIDA [Y0 Y1]     las imagenes con el texto entero (antes de borrarse)
"""
import os
import sys

from PIL import Image, ImageChops

CADA = 4                       # cuadros de 60 Hz entre imagen e imagen de la grabacion


def imagenes(d):
    return [os.path.join(d, f) for f in sorted(os.listdir(d)) if f.endswith(".png")]


def negra(im):
    return im.convert("L").getextrema()[1] < 24


def planos(d):
    """[[rutas]]: los tramos entre pantallas negras (las negras fuera)."""
    out, cur = [], []
    for r in imagenes(d):
        im = Image.open(r)
        if negra(im):
            if len(cur) > 3:
                out.append(cur)
            cur = []
        else:
            cur.append(r)
    if len(cur) > 3:
        out.append(cur)
    return out


def gif(rutas, salida, reduce=1):
    """GIF con las imagenes en orden; las iguales seguidas se juntan sumando su tiempo (CADA cuadros cada una)."""
    ims, tiempos = [], []
    prev = None
    for r in rutas:
        im = Image.open(r).convert("RGB")
        if reduce != 1:
            im = im.resize((im.width // reduce, im.height // reduce))
        if prev is not None and not ImageChops.difference(prev, im).getbbox():
            tiempos[-1] = min(tiempos[-1] + CADA * 1000 // 60, 5000)      # como mucho 5 s quieta
            continue
        ims.append(im.convert("P", palette=Image.ADAPTIVE, colors=16))
        tiempos.append(CADA * 1000 // 60)
        prev = im
    ims[0].save(salida, save_all=True, append_images=ims[1:], duration=tiempos, loop=0, optimize=True)
    return len(ims), sum(tiempos)


def textos(d, y0=150, y1=212):
    """Rutas de las imagenes en que el texto (de y0 abajo) esta entero: la ultima antes de que esa franja se borre."""
    out = []
    prev, prev_r = None, None
    for r in imagenes(d):
        im = Image.open(r).convert("L").crop((0, y0, 256, y1))
        tinta = sum(1 for v in im.getdata() if v > 64)
        if prev is not None and prev > 40 and tinta < prev * 0.5:
            out.append(prev_r)
        prev, prev_r = tinta, r
    return out


ESCENAS = [
    # (clave, directorio de la grabacion, textos en src/escenas/, quitar el primer plano (la partida de antes))
    ("prologo", "work/paso8/prologo", None, False),
    ("escena_d3", "work/paso8/escena_a", "escena_d3.tsv", True),
    ("final", "work/paso8/final_b", "final.tsv", True),
]
# la ultima imagen de cada escena: despues el juego ya ha vuelto a la partida (escena_d3: desde la 21157 es el mapa)
HASTA = {"escena_d3": 21150}
RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DOCS_IMG = os.path.join(RAIZ, "docs", "imagenes", "escenas")
PLANOS = os.path.join(RAIZ, "src", "escenas", "planos.json")


def gifs():
    """Los GIF de cada escena (uno por plano) a docs/imagenes/escenas y los tramos a src/escenas/planos.json."""
    import json
    os.makedirs(DOCS_IMG, exist_ok=True)
    tramos = {}
    for clave, d, _, sin_primero in ESCENAS:
        ps = planos(os.path.join(RAIZ, d))
        if sin_primero:
            ps = ps[1:]
        if clave in HASTA:
            ps = [p for p in ps if int(os.path.basename(p[0])[1:6]) <= HASTA[clave]]
        tramos[clave] = []
        for i, p in enumerate(ps):
            nombre = "%s_%02d.gif" % (clave, i)
            n, ms = gif(p, os.path.join(DOCS_IMG, nombre))
            a, b = int(os.path.basename(p[0])[1:6]), int(os.path.basename(p[-1])[1:6])
            tramos[clave].append([nombre, a, b, round(ms / 1000, 1)])
            print(nombre, n, "imagenes, %.1f s" % (ms / 1000), os.path.getsize(os.path.join(DOCS_IMG, nombre)) // 1024, "KB")
    with open(PLANOS, "w") as f:
        json.dump(tramos, f, indent=1)


def textos_tsv(nombre):
    out = []
    for linea in open(os.path.join(RAIZ, "src", "escenas", nombre), encoding="utf-8"):
        linea = linea.rstrip("\n")
        if linea:
            n, o, en, es = linea.split("\t")
            out.append((int(n), o, en, es))
    return out


TXT_ESC = {
    "es": dict(
        intro="""# Las escenas

Lo que el juego cuenta fuera del mapa, **jugado por el propio juego** (`tools/sds_run.py`) y cortado en planos (un
GIF por plano, cada vez que la pantalla pasa por negro; al ritmo del juego: una imagen cada 4 cuadros de 60 Hz, las
iguales seguidas juntas, y como mucho 5 segundos quieta). C&oacute;mo se lanzan: desde una partida andando se mete
una llamada a la rutina del motor que las pide, la misma que usan los guiones; se graba despu&eacute;s de cada
interrupci&oacute;n, que es la que dice qu&eacute; p&aacute;gina se ve (el doble b&uacute;fer de los cr&eacute;ditos), con
el espacio pulsado de vez en cuando para que avance el texto (`tools/escenas_web.py`). Los textos de las escenas
est&aacute;n le&iacute;dos de la pantalla y traducidos a mano. En azul habla Gillian.
""",
        prologo="""## El pr&oacute;logo

Al empezar una partida nueva (despu&eacute;s del nombre): el Lucifer-&alpha;, la ficha de Gillian, el viaje en el
Tricycle y la llegada a JUNKER. Sus textos, con la traducci&oacute;n, est&aacute;n en [los textos](LOS-TEXTOS.html).
""",
        escena_d3="""## La escena del disco 3

La pide el guion de la sala 0x15 (la base de los Snatchers) con `codigo 0x020F`: motor 0x3B4F, que carga del disco 3
el n&uacute;cleo y el programa `final_a` (carga_d3 0xD000). Elijah Madnar le cuenta a Gillian su pasado: el Proyecto
Snatcher, Jamie, el Lucifer-&alpha; y los cincuenta a&ntilde;os de hibernaci&oacute;n.
""",
        final="""## El final

Motor 0x3B5E `al_final`: carga del disco 3 el programa `final_b` (carga_d3 0xD003). La despedida en el
aeropuerto, la frase de cierre y el rodillo de cr&eacute;ditos sobre el dibujo del equipo.
""",
        cols="| Imagen | Original | Ingl&eacute;s | Espa&ntilde;ol |"),
    "en": dict(
        intro="""# The scenes

What the game tells outside the map, **played by the game itself** (`tools/sds_run.py`) and cut into shots (one GIF
per shot, every time the screen goes black; at the game's pace: one picture every 4 frames at 60 Hz, identical ones in
a row merged, and at most 5 seconds still). How they are launched: from a game in progress a call is pushed to the
engine routine that asks for them, the same one the scripts use; the screen is recorded after every interrupt, which
is what says which page is shown (the double buffer of the credits), with the space bar pressed now and then so the
text moves on (`tools/escenas_web.py`). The texts of the scenes are read from the screen and translated by hand.
Gillian speaks in blue.
""",
        prologo="""## The prologue

On starting a new game (after the name): Lucifer-&alpha;, Gillian's record, the ride in the Tricycle and the arrival
at JUNKER. Their texts, with the translation, are in [the texts](THE-TEXTS.html).
""",
        escena_d3="""## The scene on disk 3

The script of room 0x15 (the Snatchers' base) asks for it with `codigo 0x020F`: motor 0x3B4F, which loads the core and
the `final_a` program from disk 3 (carga_d3 0xD000). Elijah Madnar tells Gillian his past: the Snatcher Project,
Jamie, Lucifer-&alpha; and the fifty years of cold sleep.
""",
        final="""## The ending

Motor 0x3B5E `al_final`: loads the `final_b` program from disk 3 (carga_d3 0xD003). The farewell at the airport, the
closing words and the credits roll over the picture of the team.
""",
        cols="| Picture | Original | English | Spanish |"),
}


def pagina():
    import html
    import json
    tramos = json.load(open(PLANOS))
    for idioma, ruta, pre in (("en", "docs/THE-SCENES.md", ""), ("es", "docs/es/LAS-ESCENAS.md", "../")):
        x = TXT_ESC[idioma]
        out = [x["intro"]]
        for clave, d, tsv, _ in ESCENAS:
            out.append(x[clave])
            ts = textos_tsv(tsv) if tsv else []
            for nombre, a, b, seg in tramos[clave]:
                out.append("![%s](%simagenes/escenas/%s)" % (nombre, pre, nombre))
                suyos = [t for t in ts if a <= t[0] <= b]
                if suyos:
                    filas = [x["cols"], "|---|---|---|---|"]
                    for n, o, en, es in suyos:
                        filas.append("| %05d | %s | %s | %s |" % (n, *(html.escape(c, quote=False).replace("|", "&#124;")
                                                                       for c in (o, en, es))))
                    out.append("\n".join(filas))
        with open(os.path.join(RAIZ, ruta), "w", encoding="utf-8", newline="\n") as f:
            f.write("\n\n".join(out) + "\n")
        print(ruta)


if __name__ == "__main__":
    if sys.argv[1] == "gifs":
        gifs()
    elif sys.argv[1] == "pagina":
        pagina()
    elif sys.argv[1] == "planos":
        d, sal = sys.argv[2], sys.argv[3]
        pre = sys.argv[4] if len(sys.argv) > 4 else "plano"
        os.makedirs(sal, exist_ok=True)
        for i, p in enumerate(planos(d)):
            ruta = os.path.join(sal, "%s_%02d.gif" % (pre, i))
            n, ms = gif(p, ruta)
            print(ruta, len(p), "imagenes ->", n, "distintas, %.1f s," % (ms / 1000), os.path.getsize(ruta) // 1024, "KB",
                  os.path.basename(p[0]), os.path.basename(p[-1]))
    elif sys.argv[1] == "textos":
        d, sal = sys.argv[2], sys.argv[3]
        y0, y1 = (int(sys.argv[4]), int(sys.argv[5])) if len(sys.argv) > 5 else (150, 212)
        os.makedirs(sal, exist_ok=True)
        for r in textos(d, y0, y1):
            Image.open(r).save(os.path.join(sal, os.path.basename(r)))
            print(os.path.basename(r))
