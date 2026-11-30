"""Los mapas de las zonas (tools/mapas_web.py): el emparejamiento mapa-hoja-sala y el cotejo con el juego
ejecutado (la foto work/rec_partida.pkl de tools/sds_run.py, en la zona d1:19 con la sala 33)."""
import os
import pickle
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import mapas_web as W  # noqa: E402


class LasZonas(unittest.TestCase):
    def test_ternas(self):
        z = W.zonas()
        self.assertEqual(len(z), 25)
        self.assertIn((3, 0x77, 0x78, 0x79), z)       # area 0x12: lista detras de las de disco 0
        self.assertIn((1, 0x8C, 0x8D, 0x8E), z)       # area 0x17: ya no es suelto
        self.assertIn((3, 0x4A, 0x4B, 0x4D), z)       # el mismo mapa en dos grupos
        self.assertIn((3, 0x4A, 0x4C, 0x4E), z)
        self.assertIn((2, 0x1B, 0x1C, 0x35), z)       # la hoja va en otro grupo
        self.assertIn((2, 0x27, 0x26, 0x38), z)       # la hoja va delante del mapa

    def test_partes_con_grupo(self):
        ps = W.partes(W.fichero(2, 0x35))
        self.assertEqual(sorted({p[5] for p in ps}), [3, 4, 5])
        self.assertEqual(W.hoja_de_parte(3), (2, 0x1C))


class ElCotejo(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        ruta = os.path.join(RAIZ, "work", "rec_partida.pkl")
        if not os.path.exists(ruta):
            raise unittest.SkipTest("sin work/rec_partida.pkl")
        with open(ruta, "rb") as f:
            cls.s = pickle.load(f)
        cls.vram = bytes(cls.s.vdp.vram)

    def test_hoja_igual_a_la_vram(self):
        h, fin, v, pal = W.F.grafico(W.fichero(1, 0x1A))
        hoja = bytes(v.get(0x10000 + i, 0) for i in range(64 * 128))
        self.assertEqual(hoja, self.vram[0x10000:0x10000 + 64 * 128])

    def test_paleta_igual_a_la_del_vdp(self):
        pal = W.partes(W.fichero(1, 0x33))[self.s.mem[0xC1A3]][0]
        self.assertEqual([(r * 255 // 7, g * 255 // 7, b * 255 // 7) for r, g, b in self.s.vdp.pal], pal)

    def test_pantalla_igual_salvo_el_jugador(self):
        filas = W.F.mapa_zona(W.fichero(1, 0x19))[0]
        hp = W.hoja_puntos(W.fichero(1, 0x1A))
        v = self.vram

        def px(x, y):
            b = v[y * 128 + x // 2]
            return b >> 4 if x % 2 == 0 else b & 15
        distintos = [(r, c) for r in range(18) for c in range(30)
                     if not all(px(8 + c * 8 + x, 8 + r * 8 + y) ==
                                hp[((filas[r][c] & 31) * 8 + x, (filas[r][c] & 0xE0) // 4 + y)]
                                for y in range(8) for x in range(8))]
        f, c = self.s.mem[0xC50A], self.s.mem[0xC50B]           # el actor 0: 2 x 2 bloques
        self.assertEqual(distintos, [(f, c), (f, c + 1), (f + 1, c), (f + 1, c + 1)])


class TodasLasPartes(unittest.TestCase):
    """Las fotos del juego de cada parte de cada area (tools/fotos_zonas.py, guardadas en tests/fotos_zonas.json:
    sha1 de la hoja de la VRAM y paleta del VDP): la hoja y la paleta con que se pinta esa parte son las mismas."""

    def test_cada_parte_como_en_el_juego(self):
        import json
        import coteja_zonas as C
        j = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "fotos_zonas.json")))
        self.assertEqual(C.coteja(j), (91, 0))


class LosTextos(unittest.TestCase):
    def test_todas_las_frases_traducidas(self):
        import textos_web as T
        self.assertEqual(T.falta(), ([], []))


if __name__ == "__main__":
    unittest.main()
