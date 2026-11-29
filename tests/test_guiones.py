"""Los guiones y los textos de tools/guiones.py contra los discos, y contra el juego ejecutado (tests/cotejo_guiones.json)."""
import collections
import json
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import directorio as D  # noqa: E402
import guiones as G  # noqa: E402


class LosGuiones(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        if not os.path.exists(os.path.join(RAIZ, "work", "sds1.dsk")):
            raise unittest.SkipTest("sin work/sds1.dsk (make discos)")

    def test_sector_6_igual_en_los_tres(self):
        s = [D.sector(D.disco(n), 6) for n in (1, 2, 3)]
        self.assertTrue(s[0] == s[1] == s[2])

    def test_36_salas(self):
        self.assertEqual(len(G.salas()), 36)
        self.assertEqual(G.repetidas(), {0x12: 0x10, 0x29: 0x0E})
        self.assertTrue(all(G.parte_a(n)[0] <= 0x50 for n in G.salas()))

    def test_las_que_no_son_salas_no_se_cargan(self):
        # ninguna salida de las 26 salas (byte +1: la parte, 0xFF la misma) ni orden 0x34 lleva a ellas
        import glob
        a = set()
        for f in glob.glob(os.path.join(RAIZ, "work", "sala_d*.bin")):
            if ".out." in f:
                continue
            b = open(f, "rb").read()
            p = G.w16(b, 6) - 0xAE00
            while b[p] != 0xFF:
                a.add(b[p + 1])
                p += 10
        for n in G.salas():
            m = G.memoria(n)
            for g in set(G.tabla(n)):
                t = G.tokens(m, g)
                a.update(t[i + 1][2] & 0xFF for i, (x, k, v) in enumerate(t) if k == "O" and v == 0x34)
        self.assertFalse(a & set(G.NO_SALAS), sorted(a & set(G.NO_SALAS)))

    def test_cada_guion_acaba_y_sus_ordenes_existen(self):
        motor = G.ordenes_motor()
        n_g = 0
        for n in G.salas():
            m = G.memoria(n)
            for g in set(G.tabla(n)):
                t = G.tokens(m, g)                 # lanza ValueError si no acaba
                n_g += 1
                self.assertEqual(t[-1][2], 0, "%02X %04X" % (n, g))
                for a, k, v in t:
                    if k == "O":
                        self.assertLess(v, len(motor), "%02X %04X: orden %02X" % (n, a, v))
        self.assertGreater(n_g, 300)

    def test_los_945_textos(self):
        bt = G.bytes_texto()
        total = 0
        for n in G.salas():
            m = G.memoria(n)
            for p, d in G.textos_de(n).items():
                org, b = G.parte_b(d)
                t = G.texto(m, p, bt)
                self.assertTrue(org <= p and t[-1][0] + 2 <= org + len(b), "%02X %04X" % (n, p))
                nk = G.parte_a(d)[0]
                self.assertTrue(all(v < nk for a, k, v, x in t if k == "L" and v < 0x50), "%02X %04X" % (n, p))
                total += d == n
        self.assertEqual(total, 945)

    def test_kanji_leidos_los_usados(self):
        K = G.lee_kanji()
        usados = collections.Counter()
        for n in G.salas():
            m = G.memoria(n)
            for p, d in G.textos_de(n).items():
                ks = G.kanji(d)
                usados.update(ks[v] for a, k, v, x in G.texto(m, p) if k == "L" and v < 0x50)
        self.assertEqual(len(K), 705)
        self.assertEqual(len(usados), 673)
        self.assertEqual({g for g in K if K[g] == "〓"}, set(K) - set(usados))

    def test_un_texto(self):
        self.assertEqual(G.texto_sala(0x03, 0x4BD6), "「がんばってね、{nombre}。きたいしているわ」 ▼ ")
        self.assertIn("局長しつ", G.texto_sala(0x03, 0x4A24))
        self.assertEqual(G.texto_sala(0x3F, 0x789B)[:10], "「使えるブラスターが")


class ContraElJuego(unittest.TestCase):
    """tools/coteja_guiones.py corre el juego y apunta cada orden que ejecuta el motor (HL en 0x127C) y cada texto
    (DE en 0x1AB4) con la sala cargada; todas tienen que caer donde las pone el decodificador."""
    def test_cotejo(self):
        p = os.path.join(RAIZ, "tests", "cotejo_guiones.json")
        if not os.path.exists(os.path.join(RAIZ, "work", "sds1.dsk")):
            self.skipTest("sin work/sds1.dsk (make discos)")
        d = json.load(open(p))
        sitios = {}
        for n in {o[0] for o in d["ordenes"]} | {t[0] for t in d["textos"]}:
            m = G.memoria(n)
            s = set()
            for g in set(G.tabla(n)) | set(G.tabla(G.COMUN)):       # la 0x3F esta siempre en 0x7000
                s.update(a for a, k, v in G.tokens(m, g) if k == "O")
            sitios[n] = (s, set(G.textos_de(n)) | set(G.textos_de(G.COMUN)))
        self.assertGreater(len(d["ordenes"]), 30)
        for n, hl, lo, hi, veces in d["ordenes"]:
            self.assertIn(hl, sitios[n][0], "sala %02X orden en %04X" % (n, hl))
        for n, de, veces in d["textos"]:
            if 0x4000 <= de < 0x8000:                  # los demas son del motor (0x1AB4 tambien escribe los suyos)
                self.assertIn(de, sitios[n][1], "sala %02X texto en %04X" % (n, de))


if __name__ == "__main__":
    unittest.main()
