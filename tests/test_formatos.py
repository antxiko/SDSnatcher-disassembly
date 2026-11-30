"""Los formatos de tools/formatos.py contra los discos."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402


class ElRLE(unittest.TestCase):
    def test_bajo_repite_alto_copia(self):
        m = {}
        fin = F.rle(bytes([3, 0xAA, 0x82, 1, 2, 0x80, 0x10, 0, 1, 7, 0]), 0, m, 0)
        self.assertEqual(fin, 11)
        self.assertEqual(m, {0: 0xAA, 1: 0xAA, 2: 0xAA, 3: 1, 4: 2, 0x10: 7})

    def test_por_filas(self):
        m = {}
        F.rle(bytes([4, 5, 0]), 0, m, 0, ancho=2)
        self.assertEqual(sorted(m), [0, 1, 128, 129])


class LosGraficos(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        if not os.path.exists(os.path.join(RAIZ, "work", "sds1.dsk")):
            raise unittest.SkipTest("sin work/sds1.dsk (make discos)")
        cls.gs = F.graficos()

    def test_116_graficos_que_acaban_dentro(self):
        buenos = [g for g in self.gs if g[2]]
        self.assertEqual(len(buenos), 116)       # 114 hasta leer las listas de disco 0 (2026-11-30)
        for n, k, h, fin, v, pal, s in buenos:
            self.assertFalse(s == "?", "d%d f%02X" % (n, k))

    def test_tipos(self):
        import collections
        c = collections.Counter(g[2]["tipo"] for g in self.gs if g[2])
        self.assertEqual(c, {1: 95, 3: 20, 2: 1})

    def test_retratos_con_paleta(self):
        g = [x for x in self.gs if (x[0], x[1]) == (1, 2)][0]
        self.assertEqual(g[2]["vram"], (2 * 256 + 88) * 128)
        self.assertIsNotNone(g[5])


class LosMapas(unittest.TestCase):
    def test_21_mapas_de_128_por_128(self):
        if not os.path.exists(os.path.join(RAIZ, "work", "sds1.dsk")):
            self.skipTest("sin work/sds1.dsk (make discos)")
        ms = F.mapas()
        self.assertEqual(len(ms), 22)           # el d3:77 (area 0x12) va en una lista detras de las de disco 0
        for n, k, filas, fin, s in ms:
            self.assertEqual((len(filas), len(filas[0])), (128, 128))
            self.assertNotEqual(s, "?", "d%d f%02X" % (n, k))


class SalasYEnemigos(unittest.TestCase):
    """Cada byte de las salas y de las tablas de enemigos es codigo o un bloque con nombre (tools/formatos.py notas)."""
    @classmethod
    def setUpClass(cls):
        if not os.path.exists(os.path.join(RAIZ, "work", "sds1.dsk")):
            raise unittest.SkipTest("sin work/sds1.dsk (make discos)")

    def test_26_salas_y_25_tablas(self):
        self.assertEqual(len(F.salas()), 26)
        self.assertEqual(len(F.tablas_enemigos()), 25)

    def test_nada_suelto(self):
        import glob
        sueltos = [ln.split()[1] + " " + os.path.basename(p) for p in glob.glob(os.path.join(RAIZ, "src", "sala_*.notes"))
                   + glob.glob(os.path.join(RAIZ, "src", "enem_*.notes"))
                   for ln in open(p, encoding="utf-8") if ln.startswith("D ") and ln.split()[3].startswith("suelto_")]
        self.assertEqual(sueltos, [])

    def test_la_biblioteca_de_listas_son_listas_de_cambios(self):
        # la "cola" igual en casi todas las salas son las listas de cuadros de los cambios del mapa (d1 f30: el cambio
        # 1 apunta a 0xB1C9)
        txt = open(os.path.join(RAIZ, "src", "sala_d1_30.notes"), encoding="utf-8").read()
        self.assertIn("D 0xB1C9 0xB1CF cambio_1_lista", txt)


class LasCurvas(unittest.TestCase):
    """Las 16 (+1) curvas del combate (tabla 0x988A): llenan 0x98B0-0x9A5B sin huecos y la x siempre sube."""
    @classmethod
    def setUpClass(cls):
        if not os.path.exists(os.path.join(RAIZ, "work", "combate.bin")):
            raise unittest.SkipTest("sin work/combate.bin (make trace)")
        cls.cs = F.curvas()

    def test_llenan_el_bloque(self):
        tramos = sorted((a, a + 4 * len(p) + 4) for a, p in self.cs)
        self.assertEqual(tramos[0][0], 0x98B0)
        for (a0, f0), (a1, f1) in zip(tramos, tramos[1:]):
            self.assertEqual(f0, a1)
        self.assertEqual(tramos[-1][1], F.CURVAS_FIN)

    def test_x_sube(self):
        for a, p in self.cs:
            xs = [x for x, y in p]
            self.assertEqual(xs, sorted(set(xs)), "0x%04X" % a)

    def test_valores(self):
        c3 = self.cs[3][1]                               # sube de 0,125 a 1
        self.assertEqual(F.curva_valor(c3, -256), 0x20)  # antes del primero: su y
        self.assertEqual(F.curva_valor(c3, 0x60), 0x80)  # en un punto
        self.assertEqual(F.curva_valor(c3, 0x30), 0x50)  # a mitad de (0, 0x20)-(0x60, 0x80)
        self.assertEqual(F.curva_valor(c3, 0x7000), 0x100)  # pasado el ultimo


class LaTragaperras(unittest.TestCase):
    """ev74: la tabla de premios (0x6605, 512 bytes) es la regla trio/pareja byte a byte."""
    def test_regla(self):
        if not os.path.exists(os.path.join(RAIZ, "work", "ev74.bin")):
            self.skipTest("sin work/ev74.bin (make trace)")
        t, trio, pareja = F.premios()
        self.assertEqual(trio, [40, 40, 25, 20, 10, 15, 30, 35])
        self.assertEqual(pareja, [5, 5, 3, 2, 2, 2, 3, 3])
        for i in range(512):
            self.assertEqual(t[i], F.premio_regla(trio, pareja, i >> 6, (i >> 3) & 7, i & 7), "0x%03X" % i)
        self.assertEqual(len(F.paradas()), 16)
        self.assertTrue(all(max(p) < 8 for p in F.paradas()))


if __name__ == "__main__":
    unittest.main()
