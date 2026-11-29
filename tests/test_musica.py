"""La musica: la tabla de sonidos del banco 9, el casado de cada musica con su fichero del banco 11 y el
contraste con los guiones (tools/musicas.py, tools/coteja_casado.py)."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import musicas as M  # noqa: E402


class LaTabla(unittest.TestCase):
    def test_musicas_y_efectos(self):
        t = M.tabla()
        mus = M.musicas()
        self.assertEqual(len(mus), 99)
        self.assertTrue(all(v[0] in (0x10, 0x30) for s, v in t.items() if s not in mus))
        self.assertEqual({v[0] for v in mus.values()}, {0xCF, 0xFF})
        self.assertTrue(all(len(v[2]) == (6 if v[0] == 0xCF else 8) for v in mus.values()))

    def test_ficheros_del_banco_11(self):
        fs = M.ficheros_musica()
        self.assertTrue(all(len(b) == 0x2000 for b in fs))
        nombres = [n for ns in fs.values() for n in ns]
        self.assertIn("d1:s480", nombres)              # lectura fija del nucleo (0x09DC)
        self.assertIn("d1:6A", nombres)


class ElCasado(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.c = M.casado()                             # ValueError si hubiera empate

    def test_todas_casadas(self):
        self.assertEqual(len(self.c), 99)
        self.assertEqual(sum(1 for v in self.c.values() if v is None), 17)    # bancos 9-10
        self.assertEqual(sorted(s for s, v in self.c.items() if v == ""), [0x01, 0x02, 0x16, 0x1E])   # silencios

    def test_conocidas(self):
        for s, f in ((0x0A, "d1:6A"), (0x04, "d1:s480"), (0x3F, "d1:s480"), (0x27, "d3:87"), (0x28, "d3:84"),
                     (0x0F, "d1:6C"), (0x19, "d3:86")):
            self.assertEqual(self.c[s], f, "%02X" % s)

    def test_un_solo_candidato(self):
        fs = M.ficheros_musica()
        for s, f in self.c.items():
            if f:
                buenos = [ns[0] for b, ns in fs.items() if M.empieza_bien(s, b)]
                self.assertEqual(buenos, [f], "%02X" % s)

    def test_cuadra_con_los_guiones(self):
        import coteja_casado
        r = coteja_casado.pares()
        self.assertGreaterEqual(len({k[2] for k in r}), 34)
        self.assertEqual([k for k, v in r.items() if v[1] not in v[0]], [])


class ElControlador(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        if not os.path.exists(M.FOTO):
            raise unittest.SkipTest("sin %s" % M.FOTO)

    def test_avanza_con_su_fichero(self):
        fs = {n: b for b, ns in M.ficheros_musica().items() for n in ns}
        M.toca(0x0A, fs["d1:6A"], 600)
        bueno = M.toca.pasos
        M.toca(0x0A, fs["d1:6B"], 600)
        self.assertGreater(bueno, 2 * M.toca.pasos)


if __name__ == "__main__":
    unittest.main()
