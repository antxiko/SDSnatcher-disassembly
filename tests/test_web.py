"""La web, comprobada contra los listados y los discos: las cifras de la portada, los pares de paginas, que
cada imagen y cada MP3 nombrados existan y que no se nombre otro juego de la serie."""
import json
import os
import re
import subprocess
import sys
import unittest

RAIZ = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
DOCS = os.path.join(RAIZ, "docs")

# Los demas juegos de la serie. "Snatcher" y "Metal Gear" NO estan: este juego cuenta la historia de Snatcher,
# y en el texto de la sala 00 se propone el nombre falso "Solid Snake".
OTROS_JUEGOS = (
    "Tennis", "Pitfall", "Temptations", "Stardust", "Ale Hop", "Colt 36",
    "Antarctic", "Athletic Land", "Monkey Academy", "F-1 Spirit", "Pippols",
    "Time Pilot", "Frogger", "Super Cobra", "Billiards", "Mahjong",
    "Hyper Rally", "Nemesis", "Demonia", "Cabbage", "Hole in One",
    "Casio World Open", "3D Golf", "Konami's Baseball", "Yie Ar Kung-Fu",
    "King's Valley", "Sky Jaguar", "Mopi Ranger", "Descubrimiento",
    "War in Middle Earth", "Ping Pong", "Road Fighter",
    "Hyper Sports", "Hyper Olympic", "Goonies", "Knightmare", "Twin Bee",
    "Circus Charlie", "Comic Bakery", "Magical Tree",
    "King Kong", "Vampire Killer", "Q*bert", "Qbert", "Quarth",
    "Space Manbow", "Salamander", "Parodius", "Usas", "Galious",
    "Goemon", "Hinotori", "Shalom", "Rastan", "Dunk Shot", "Pennant",
    "Game Master", "Synthesizer", "Majutsushi", "Sparkie", "Juno First",
    "Crazy Train", "Pooyan", "Ski Command", "Exciting Baseball", "Exciting Jockey",
    "Pachinko", "Car Fighter", "Ice World", "Sindbad", "Eagle Fighter", "Exoide", "Ninpouchou",
    "Mangetsu", "Koneko", "Moai", "Stone of Wisdom", "Seal of Hades", "Youkai", "Issun", "Game Land",
    "Uranai", "Fortune", "omikuji", "Elevator Action", "Konami Game Collection",
)

PARES = [("THE-GAME.md", "EL-JUEGO.md"), ("THE-MAPS.md", "LOS-MAPAS.md"), ("THE-ENEMIES.md", "LOS-ENEMIGOS.md"),
         ("THE-COMBAT.md", "EL-COMBATE.md"), ("THE-ITEMS.md", "LOS-OBJETOS.md"), ("THE-MUSIC.md", "LA-MUSICA.md"),
         ("THE-TEXTS.md", "LOS-TEXTOS.md"), ("CURIOSITIES.md", "CURIOSIDADES.md"),
         ("UNDER-THE-HOOD.md", "POR-DENTRO.md")]


def lee(ruta):
    with open(ruta, encoding="utf-8") as f:
        return f.read()


def imagenes(texto):
    """Las imagenes de una pagina; las que van por idioma (_es / _en) cuentan como una."""
    return [re.sub(r"_(es|en)\.png$", ".png", i) for i in imagenes_tal_cual(texto)]


def imagenes_tal_cual(texto):
    return (re.findall(r'src="(?:\.\./)?imagenes/([^"]+)"', texto)
            + re.findall(r"\]\((?:\.\./)?imagenes/([^)]+)\)", texto))


class LasCifras(unittest.TestCase):
    def setUp(self):
        import contenido_web
        self.w = contenido_web

    def test_codigo_y_datos_de_los_modulos(self):
        from modulos import MODULOS, largo
        c = d = 0
        for m in MODULOS:
            p = os.path.join(RAIZ, "work", m + ".trace.json")
            if not os.path.exists(p):
                self.skipTest("falta make listado")
            n = json.load(open(p))["report"]["code_bytes"]
            c += n
            d += largo(m) - n
        self.assertEqual((c, d), (self.w.CODIGO, self.w.DATOS))
        self.assertEqual(len(MODULOS), self.w.MODULOS)

    def test_rutinas_instrucciones_y_comentarios(self):
        from modulos import MODULOS
        r = i = c = f = 0
        for m in MODULOS:
            out = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"),
                                  os.path.join(RAIZ, "src", "sds_%s.asm" % m)],
                                 capture_output=True, text=True, check=True).stdout
            a, b = re.search(r"(\d+) rutinas por debajo del 10 %, de (\d+)", out).groups()
            x, y = re.search(r"en total: (\d+) instrucciones, (\d+) comentarios", out).groups()
            f, r, i, c = f + int(a), r + int(b), i + int(x), c + int(y)
        self.assertEqual((r, i, c, f), (self.w.RUTINAS, self.w.INSTRUCCIONES, self.w.COMENTARIOS, self.w.FLOJAS))

    def test_la_ficha_dice_los_tres_volcados(self):
        sha = [ln.split()[0][:8] for ln in open(os.path.join(RAIZ, "disk", "SHA1SUMS")) if ".dmk" in ln]
        self.assertEqual(tuple(sha), self.w.SHA1)
        for idioma in ("es", "en"):
            ficha = " ".join(self.w.PORTADA[idioma]["ficha"])
            for s in sha:
                self.assertIn(s, ficha)


class LasPaginas(unittest.TestCase):
    def test_los_pares_existen_y_tienen_las_mismas_imagenes(self):
        for en, es in PARES:
            a = lee(os.path.join(DOCS, en))
            b = lee(os.path.join(DOCS, "es", es))
            self.assertEqual(sorted(imagenes(a)), sorted(imagenes(b)), en)

    def test_cada_imagen_nombrada_existe(self):
        for en, es in PARES:
            for t in (lee(os.path.join(DOCS, en)), lee(os.path.join(DOCS, "es", es))):
                for im in imagenes_tal_cual(t):
                    self.assertTrue(os.path.exists(os.path.join(DOCS, "imagenes", im)), im)

    def test_cada_enemigo_con_gif_sale_en_su_pagina(self):
        gifs = sorted(os.listdir(os.path.join(DOCS, "imagenes", "enemigos")))
        self.assertEqual(sorted(os.path.basename(i) for i in imagenes(lee(os.path.join(DOCS, "THE-ENEMIES.md")))),
                         gifs)

    def test_cada_musica_nombrada_existe_y_todas_se_usan(self):
        a = set(re.findall(r'musica/([0-9A-Za-z_]+\.mp3)', lee(os.path.join(DOCS, "THE-MUSIC.md"))))
        b = set(re.findall(r'musica/([0-9A-Za-z_]+\.mp3)', lee(os.path.join(DOCS, "es", "LA-MUSICA.md"))))
        self.assertEqual(a, b)
        self.assertEqual(a, set(os.listdir(os.path.join(DOCS, "musica"))))


class OtrosJuegos(unittest.TestCase):
    def _revisa(self, ruta):
        texto = re.sub(r'data:image/[^"]+', "", lee(ruta))
        if re.search(r"(THE-TEXTS|LOS-TEXTOS)-\d", os.path.basename(ruta)):
            # las filas de la tabla son frases del juego, que anuncia otros de Konami (sala 0x19: クォース, メタルギア2)
            texto = "\n".join(lin for lin in texto.splitlines() if not lin.startswith("| "))
        for j in OTROS_JUEGOS:
            self.assertNotIn(j, texto, "%s nombra %s" % (ruta, j))

    def test_la_web_no_nombra_otro(self):
        for raiz, _, ficheros in os.walk(DOCS):
            for fn in ficheros:
                if fn.endswith((".md", ".html")) and not fn.startswith("_"):
                    self._revisa(os.path.join(raiz, fn))

    def test_las_herramientas_de_la_web_no_nombran_otro(self):
        for fn in ("contenido_web.py", "make_web.py", "jekyll.py", "estilo_web.py", "musica_web.py",
                   "mapas_web.py", "mapas_pagina.py", "enemigos_web.py", "combate_web.py", "objetos_web.py"):
            self._revisa(os.path.join(RAIZ, "tools", fn))


if __name__ == "__main__":
    unittest.main()
