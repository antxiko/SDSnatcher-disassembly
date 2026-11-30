#!/usr/bin/env python3
"""LOS TEXTOS: todas las frases de los guiones de las salas (tools/guiones.py, 945) con su traduccion.

Original: lo que pinta el juego (guiones.texto_sala, kanji de src/kanji.txt). Traducciones: a mano, en
src/textos/SS.tsv (direccion, ingles, espanol; una linea por frase, tabulador entre columnas). La cabecera de cada
pagina (la apertura) va en src/textos/cabecera_en.md y cabecera_es.md. Las frases vacias (solo ordenes) no salen.

  python tools/textos_web.py falta      las frases sin traducir
  python tools/textos_web.py pagina     docs/THE-TEXTS.md + THE-TEXTS-DISK-N.md y docs/es/LOS-TEXTOS*.md
"""
import html
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import guiones as G                     # noqa: E402

DIR = os.path.join(RAIZ, "src", "textos")


def originales():
    """{sala: [(direccion, texto)]} en el orden de las direcciones; sin las vacias."""
    out = {}
    for n in G.salas():
        m = G.memoria(n)
        ts = [p for p, d in G.textos_de(n).items() if d == n]
        out[n] = [(p, G.texto_sala(n, p, m).strip()) for p in sorted(ts)]
        out[n] = [(p, t) for p, t in out[n] if t.replace("▼", "").strip()]
    return out


def traducciones():
    out = {}
    for f in sorted(os.listdir(DIR)):
        if not f.endswith(".tsv"):
            continue
        n = int(f[:2], 16)
        for linea in open(os.path.join(DIR, f), encoding="utf-8"):
            linea = linea.rstrip("\n")
            if not linea:
                continue
            a, en, es = linea.split("\t")
            out[(n, int(a, 16))] = (en, es)
    return out


def falta():
    o, t = originales(), traducciones()
    faltan = [(n, p) for n in o for p, _ in o[n] if (n, p) not in t]
    sobran = [k for k in t if k not in {(n, p) for n in o for p, _ in o[n]}]
    return faltan, sobran


def disco_de(n):
    return G.pareja(n)[0] or 1


TXT = {
    "en": dict(pag="THE-TEXTS", disco="Disk %d", sala="Room 0x%02X", comun="Room 0x3F (common, always loaded)",
               cols="| Address | Original | English | Spanish |", indice="## The rooms, by disk",
               nota="""Every phrase of every room script (`python tools/guiones.py textos NN`), in address order (the address of
the phrase in bank 12; those of room 0x3F, common to all, in 0x7000). The game's line breaks are `/` and every `▼` waits
for a key. `{nombre}` is where the game writes the player's name; the translations put Gillian. The game's font draws
工, 口 and 力 with the katakana エ, ロ and カ (エ場, 入ロ, 協カ), and the original column keeps them as drawn.
Hand translations, literal rather than adapted. Room *n* is the script loaded with area *n* of
[the maps](THE-MAPS.html).
"""),
    "es": dict(pag="LOS-TEXTOS", disco="Disco %d", sala="Sala 0x%02X", comun="Sala 0x3F (la com&uacute;n, siempre cargada)",
               cols="| Direcci&oacute;n | Original | Ingl&eacute;s | Espa&ntilde;ol |", indice="## Las salas, por disco",
               nota="""Todas las frases de los guiones de todas las salas (`python tools/guiones.py textos NN`), por orden de
direcci&oacute;n (la de la frase en el banco 12; las de la sala 0x3F, com&uacute;n a todas, en 0x7000). Los saltos de
l&iacute;nea del juego van como `/` y cada `▼` espera a que se pulse una tecla. `{nombre}` es donde el juego escribe el
nombre del jugador; las traducciones ponen Gillian. La fuente del juego dibuja 工, 口 y 力 con las katakana エ, ロ y カ
(エ場, 入ロ, 協カ), y la columna original las deja como se ven. Traducciones a mano, literales y no una
adaptaci&oacute;n. La sala *n* es el guion que se carga con el &aacute;rea *n* de [los mapas](LOS-MAPAS.html).
"""),
}


def celda(s):
    return html.escape(s, quote=False).replace("|", "&#124;")


def pagina():
    o, t = originales(), traducciones()
    for idioma, d in (("en", "docs"), ("es", os.path.join("docs", "es"))):
        x = TXT[idioma]
        cab = open(os.path.join(DIR, "cabecera_%s.md" % idioma), encoding="utf-8").read().rstrip("\n")
        por_disco = {}
        for n in o:
            por_disco.setdefault(0 if n == G.COMUN else disco_de(n), []).append(n)
        idx = [cab, "", x["indice"], "", x["nota"]]
        for dk in sorted(por_disco):
            nombre = "%s-%d" % (x["pag"], dk) if dk else "%s-0" % x["pag"]
            titulo = x["comun"] if dk == 0 else x["disco"] % dk
            enl = ", ".join("[%02X](%s.html#%s)" % (n, nombre, ("room-%02x" if idioma == "en" else "sala-%02x") % n)
                            for n in por_disco[dk])
            idx.append("- [%s](%s.html): %s" % (titulo, nombre, enl))
            cuerpo = ["# " + ("The texts: " if idioma == "en" else "Los textos: ") + titulo, "", x["nota"]]
            for n in por_disco[dk]:
                cuerpo += ['<a id="%s"></a>' % (("room-%02x" if idioma == "en" else "sala-%02x") % n), "",
                           "## " + (x["comun"] if n == G.COMUN else x["sala"] % n), "", x["cols"], "|---|---|---|---|"]
                for p, s in o[n]:
                    en, es = t[(n, p)]
                    cuerpo.append("| %04X | %s | %s | %s |" % (p, celda(s), celda(en), celda(es)))
                cuerpo.append("")
            with open(os.path.join(RAIZ, d, nombre + ".md"), "w", encoding="utf-8", newline="\n") as f:
                f.write("\n".join(cuerpo))
        with open(os.path.join(RAIZ, d, x["pag"] + ".md"), "w", encoding="utf-8", newline="\n") as f:
            f.write("\n".join(idx) + "\n")
        print(idioma, sum(len(v) for v in o.values()), "frases")


if __name__ == "__main__":
    if sys.argv[1] == "falta":
        f, s = falta()
        print("faltan", len(f), "sobran", s)
        for n, p in f[:20]:
            print("%02X %04X" % (n, p))
    elif sys.argv[1] == "pagina":
        pagina()
