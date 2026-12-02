"""Las escenas (tools/escenas_web.py) y las caras (tools/caras_web.py) de la web: cada frase leida de la pantalla cae en
un plano con su GIF, con original, ingles y espanol; cada cara publicada tiene nombre y su imagen."""
import json
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import escenas_web as S  # noqa: E402


class LasEscenas(unittest.TestCase):
    def test_cada_frase_en_un_plano_con_gif(self):
        tramos = json.load(open(S.PLANOS))
        for clave, _, tsv, _ in S.ESCENAS:
            for nombre, a, b, seg in tramos[clave]:
                self.assertTrue(os.path.exists(os.path.join(S.DOCS_IMG, nombre)), nombre)
            if not tsv:
                continue
            ts = S.textos_tsv(tsv)
            self.assertTrue(ts)
            for n, o, en, es in ts:
                self.assertTrue(o and en and es, "%s %05d" % (clave, n))
                self.assertTrue(any(a <= n <= b for _, a, b, _ in tramos[clave]), "%s %05d" % (clave, n))

    def test_cuantas(self):
        self.assertEqual(len(S.textos_tsv("escena_d3.tsv")), 130)
        self.assertEqual(len(S.textos_tsv("final.tsv")), 31)


class LasCaras(unittest.TestCase):
    def test_cada_cara_con_nombre_e_imagen(self):
        import caras_web as C
        texto = open(os.path.join(RAIZ, "docs", "es", "LAS-CARAS.md"), encoding="utf-8").read()
        imgs = sorted(os.listdir(os.path.join(RAIZ, "docs", "imagenes", "caras")))
        self.assertEqual(len(imgs), 25)          # 20 llamando al cuadro y 5 jugando la escena (caras_evento)
        for f in imgs:
            self.assertIn("caras/" + f, texto)
            self.assertIn(f[5:11], C.QUIEN)


if __name__ == "__main__":
    unittest.main()
