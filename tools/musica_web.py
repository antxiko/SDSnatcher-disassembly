#!/usr/bin/env python3
"""La pagina de la MUSICA (docs/THE-MUSIC.md y docs/es/LA-MUSICA.md) y sus MP3 (docs/musica/).

Entradas: work/mp3/m_NN.mp3 y work/mp3_log.txt (tools/musicas.py mp3: cuadros, vuelta, si acaba).
- PIEZAS: los numeros cuyo MP3 es el mismo byte a byte son la misma pieza (cada fichero de zona del banco 11
  lleva su copia de las piezas comunes: 0x1D, 0x3C, 0x47 y 0x4F son una).
- QUIEN LA PIDE, medido en el codigo: los guiones de sala (ordenes 0x38/0x39; tools/guiones.py), las llamadas a
  0x0257/0x02F0/0x1121 con A fija (QUIEN_CODIGO, sacado de los listados con su rutina) y la tabla del combate
  (pagina1_d1 0x40CB combate_musica: 23 parejas enemigo -> musica; 0x1B si el enemigo no esta).

Uso: python tools/musica_web.py
"""
import collections
import hashlib
import os
import re
import shutil
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import guiones as G                     # noqa: E402
import modulos as Mo                    # noqa: E402
import musicas as M                     # noqa: E402
import coteja_casado                    # noqa: E402

HZ = 60
FUNDIDO = 8 * HZ
MP3 = os.path.join(RAIZ, "work", "mp3")

# (sonido, modulo:direccion de la llamada, que es) - de los listados: ld a,N + call 0x0257 / pide_sonido
QUIEN_CODIGO = [
    (0x04, "titulo:31BF", ("la presentaci&oacute;n (texto en ventana)", "the opening (text in a window)")),
    (0x05, "titulo:32B6", ("la presentaci&oacute;n (escena 5)", "the opening (scene 5)")),
    (0x06, "titulo:2C29", ("la presentaci&oacute;n (primera escena)", "the opening (first scene)")),
    (0x3E, "titulo:5471", ("el t&iacute;tulo", "the title")),
    (0x3F, "titulo:335A", ("la presentaci&oacute;n (estado 7)", "the opening (state 7)")),
    (0x27, "final_a:2354", ("la escena con conversaci&oacute;n del final_a", "the conversation scene of final_a")),
    (0x2C, "final_b:2133", ("el final", "the ending")),
    (0x2D, "final_b:2298", ("los cr&eacute;ditos", "the credits")),
    (0x2E, "partida:A8CB", ("GAME OVER", "GAME OVER")),
    (0x30, "ev74:6055", ("la tragaperras", "the slot machine")),
    (0x36, "ev91:6178", ("los nueve agujeros", "the nine holes")),
    (0x37, "ev91:6297", ("los nueve agujeros", "the nine holes")),
    (0x38, "ev91:629F", ("los nueve agujeros", "the nine holes")),
    (0x4A, "enem_d3_D2:AF5A", ("un suceso del enemigo 0x45", "an event of enemy 0x45")),
    (0x5B, "pagina1_d1:5B05", ("combate ganado", "battle won")),
]


def combate():
    """{musica: [enemigos]} de la tabla 0x40CB de pagina1_d1 (y 0x1B: los que no estan)."""
    b = Mo.bytes_de("pagina1_d1")
    t = b[0x40CB - 0x4000:0x40CB - 0x4000 + 46]
    out = collections.defaultdict(list)
    for i in range(0, 46, 2):
        out[t[i + 1]].append(t[i])
    return out


def salas_que_piden():
    out = collections.defaultdict(set)
    for n in G.salas():
        m = G.memoria(n)
        for p in G.tabla(n):
            try:
                t = G.tokens(m, p)
            except ValueError:
                continue
            for i, (a, k, v) in enumerate(t[:-1]):
                if k == "O" and v in (0x38, 0x39) and t[i + 1][1] == "A":
                    out[t[i + 1][2]].add(n)
    return out


def medidas():
    """{sonido: (cuadros, vuelta, acaba)} de work/mp3_log.txt."""
    out = {}
    for ln in open(os.path.join(RAIZ, "work", "mp3_log.txt")):
        m = re.search(r"m_(\w\w)\.mp3 \((\d+), (\w+), (\w+)\)", ln)
        if m:
            out[int(m.group(1), 16)] = (int(m.group(2)), None if m.group(3) == "None" else int(m.group(3)),
                                        m.group(4) == "True")
    return out


def piezas():
    """[[sonidos]] con el mismo MP3, en orden del primero."""
    g = collections.defaultdict(list)
    for f in sorted(os.listdir(MP3)):
        if f.startswith("m_") and f.endswith(".mp3"):
            h = hashlib.sha1(open(os.path.join(MP3, f), "rb").read()).hexdigest()
            g[h].append(int(f[2:4], 16))
    return sorted((sorted(v) for v in g.values()), key=lambda v: v[0])


def sonando(n, cas):
    """Cuadros con algun volumen (PSG 8-10 con su tono o ruido abierto, o SCC+ 0xB8AA-0xB8AE con su canal
    encendido) en los 10 primeros segundos: para las que suenan un golpe y se quedan en un bucle callado."""
    fs = {k: b for b, ns in M.ficheros_musica().items() for k in ns}
    st, k = {}, 0
    for c in M.toca(n, fs.get(cas[n]), 10 * HZ)[0]:
        for r, v in c:
            st[r] = v
        mix = st.get(7, 0xFF)
        psg = any(st.get(8 + i, 0) & 15 and not (mix >> i & 1 and mix >> (i + 3) & 1) for i in range(3))
        scc = any(st.get(0x1AA + i, 0) & 15 and st.get(0x1AF, 0) >> i & 1 for i in range(5))
        k += bool(psg or scc)
    return k


def mmss(cuadros, idioma="en"):
    if cuadros < 10 * HZ:                          # lo corto, en segundos con un decimal
        d = "%.1f s" % (cuadros / HZ)
        return d.replace(".", ",") if idioma == "es" else d
    s = round(cuadros / HZ)
    return "%d:%02d" % (s // 60, s % 60)


TXT = {
    "es": dict(
        titulo="La m&uacute;sica",
        columnas=["Pieza", "Fichero", "D&oacute;nde suena", "Duraci&oacute;n", "Escuchar"],
        banco="bancos 9-10", sala="guion de la sala", salas="guiones de las salas",
        combate="combate (enemigos %s)", combate_resto="combate (los enemigos que no est&aacute;n en la lista)",
        nadie="sin localizar", vuelve="%s de entrada y %s de bucle", acaba="%s y acaba",
        sin_vuelta="%s: los canales no vuelven a la vez", m="audio",
    ),
    "en": dict(
        titulo="The music",
        columnas=["Piece", "File", "Where it plays", "Length", "Listen"],
        banco="banks 9-10", sala="script of room", salas="scripts of rooms",
        combate="combat (enemies %s)", combate_resto="combat (the enemies not on the list)",
        nadie="not located", vuelve="%s intro and %s loop", acaba="%s, and ends",
        sin_vuelta="%s: the channels never loop together", m="audio",
    ),
}

INTRO = {
    "es": """# La m&uacute;sica

SD Snatcher toca la m&uacute;sica con **su propio controlador de sonido, guardado en la RAM del cartucho SCC+**:
el juego carga el controlador en el banco 8 (desde el sector 0x80 del disco 1) y sus datos en los bancos 9 y 10
(sectores 0x8E y 0x9E). La tabla 0x6631 del banco 9 tiene una entrada por sonido (0x00-0xAF): el tipo (0x10 y
0x30 son efectos de uno y dos canales; 0xCF, m&uacute;sica de 6 canales -los 2 primeros del PSG y los 4 del
SCC-; 0xFF, de 8), la prioridad y d&oacute;nde empieza cada canal. Hay **{musicas} sonidos de m&uacute;sica**:
{silencios} son silencios (todos los canales en el mismo sitio: paran la m&uacute;sica) y los dem&aacute;s suenan.

Los canales de {banco11} de ellas no est&aacute;n en los bancos 9-10 sino en el **banco 11**, donde cada zona
carga **su fichero de m&uacute;sica** (8 KB): el guion de la sala lo pide con su orden 0x35 (cargar un grupo de
ficheros). Cada m&uacute;sica se casa con su fichero por una se&ntilde;al que no falla: en el fichero bueno
**todos sus canales empiezan con una orden** del controlador (un byte 0xE0 o mayor) y los que se repiten acaban
con un salto (0xFD) a su propio comienzo; con eso cada una tiene un solo candidato entre los {contenidos} contenidos que
pueden ir al banco 11. Los guiones lo confirman: en los {pares} casos en que un guion carga un fichero y luego
pide una m&uacute;sica de ese banco, es la casada. Tres de esos ficheros no vienen en el directorio del disco:
el n&uacute;cleo los lee por n&uacute;mero de sector (0x480, 0x470 y 0x130), y en el 0x480 est&aacute;n las de
la presentaci&oacute;n.

Aqu&iacute; suenan **ejecutando el controlador del juego** cuadro a cuadro (tools/musicas.py, sobre
tools/sds_run.py), y lo que escribe en el PSG y en el SCC+ se sintetiza a MP3. **Las {cotejadas} que suenan
est&aacute;n cotejadas con openMSX**: con el disco 1 y el cartucho de SD Snatcher emulado, cada una dio las
mismas escrituras, cuadro a cuadro, durante 300 cuadros o hasta callarse (tools/omsx_musica.tcl y
tools/coteja_musica.py).

Muchos n&uacute;meros son **la misma pieza**: cada fichero de zona lleva su propia copia de las piezas
comunes, as&iacute; que la m&uacute;sica de los jefes es la 0x1D, la 0x3C, la 0x47 o la 0x4F seg&uacute;n
qu&eacute; fichero est&eacute; puesto. Abajo van juntas: **{piezas} piezas distintas**. La vuelta se mide con
el estado entero de los canales; los MP3 que vuelven dan la vuelta y 8 s m&aacute;s con fundido. En las que
tienen canales con periodos distintos (la 0x28: 1.650 y 1.680 cuadros) el conjunto no se repite nunca: el MP3
llega al final del primer ciclo del canal m&aacute;s largo, o a 3 minutos.
""",
    "en": """# The music

SD Snatcher plays its music with **its own sound driver, kept in the RAM of the SCC+ cartridge**: the game
loads the driver into bank 8 (from sector 0x80 of disk 1) and its data into banks 9 and 10 (sectors 0x8E and
0x9E). Table 0x6631 in bank 9 has one entry per sound (0x00-0xAF): the type (0x10 and 0x30 are one- and
two-channel effects; 0xCF, 6-channel music -the first 2 PSG channels and the 4 SCC ones-; 0xFF, 8 channels),
the priority and where each channel starts. There are **{musicas} music sounds**: {silencios} are silences
(every channel at the same place: they stop the music) and the rest play.

The channels of {banco11} of them are not in banks 9-10 but in **bank 11**, where every zone loads **its music
file** (8 KB): the room script asks for it with its order 0x35 (load a group of files). Each tune is matched to
its file by a sign that does not fail: in the right file **all its channels start with a driver order** (a byte
0xE0 or above) and the ones that repeat end with a jump (0xFD) back to their own start; with that each one has a
single candidate among the {contenidos} contents that can go into bank 11. The scripts confirm it: in the {pares} cases
where a script loads a file and then asks for a tune from that bank, it is the matched one. Three of those files
are not in the disk directory: the kernel reads them by sector number (0x480, 0x470 and 0x130), and 0x480 holds
the ones of the opening.

Here they play by **running the game's driver** frame by frame (tools/musicas.py, on tools/sds_run.py), and
what it writes to the PSG and the SCC+ is synthesised to MP3. **All {cotejadas} that play are checked against
openMSX**: with disk 1 and the SD Snatcher cartridge emulated, each one gave the same writes, frame by frame,
for 300 frames or until it went silent (tools/omsx_musica.tcl and tools/coteja_musica.py).

Many numbers are **the same piece**: every zone file carries its own copy of the shared pieces, so the boss
music is 0x1D, 0x3C, 0x47 or 0x4F depending on which file is loaded. They are grouped below: **{piezas}
different pieces**. The loop is measured with the whole state of the channels; the MP3s that loop play the loop
and 8 more seconds with a fade. In the ones whose channels have different periods (0x28: 1,650 and 1,680
frames) the whole never repeats: the MP3 runs to the end of the first cycle of the longest channel, or to 3
minutes.
""",
}


def pagina(idioma, filas, cifras):
    t = TXT[idioma]
    pre = "" if idioma == "en" else "../"
    out = [INTRO[idioma].format(**cifras), "| " + " | ".join(t["columnas"]) + " |",
           "|" + "---|" * len(t["columnas"])]
    for nums, fich, donde, dur in filas:
        audio = '<audio controls preload="none" src="%smusica/m_%02X.mp3"></audio>' % (pre, nums[0])
        out.append("| %s | %s | %s | %s | %s |" % (
            ", ".join("0x%02X" % n for n in nums), fich, "; ".join(d[idioma] for d in donde) or t["nadie"],
            dur[idioma], audio))
    return "\n".join(out) + "\n"


def main():
    cas = M.casado()
    med = medidas()
    salas = salas_que_piden()
    com = combate()
    cod = collections.defaultdict(list)
    for s, donde, (es, en) in QUIEN_CODIGO:
        cod[s].append({"es": "%s (%s)" % (es, donde), "en": "%s (%s)" % (en, donde)})
    lista = piezas()
    filas = []
    destino = os.path.join(RAIZ, "docs", "musica")
    os.makedirs(destino, exist_ok=True)
    for f in os.listdir(destino):
        os.remove(os.path.join(destino, f))
    for nums in lista:
        donde, vistos = [], set()
        sl = sorted(set().union(*(salas.get(n, set()) for n in nums)))
        if sl:
            h = " ".join("%02X" % x for x in sl)
            donde.append({i: "%s %s" % (TXT[i]["sala" if len(sl) == 1 else "salas"], h) for i in ("es", "en")})
        for n in nums:
            for d in cod.get(n, []):
                if d["es"] not in vistos:
                    vistos.add(d["es"])
                    donde.append(d)
            if n in com:
                e = ", ".join("0x%02X" % x for x in com[n])
                donde.append({i: TXT[i]["combate"] % e for i in ("es", "en")})
            if n == 0x1B:
                donde.append({i: TXT[i]["combate_resto"] for i in ("es", "en")})
        fs = sorted({cas[n] or TXT["es"]["banco"] for n in nums})
        fich = ", ".join(f.replace(":", " ") for f in fs)
        if fich == TXT["es"]["banco"]:
            fich = {"es": fich, "en": TXT["en"]["banco"]}
        else:
            fich = {"es": fich, "en": fich}
        c, v, a = med[nums[0]]
        dur = {}
        for i in ("es", "en"):
            if v is not None and c - FUNDIDO - v < HZ:      # 0x5E: 14 cuadros de sonido y un bucle callado
                dur[i] = TXT[i]["acaba"] % mmss(sonando(nums[0], cas), i)
            elif v is not None:
                dur[i] = TXT[i]["vuelve"] % (mmss(v, i), mmss(c - FUNDIDO - v, i))
            elif a:
                dur[i] = TXT[i]["acaba"] % mmss(c, i)
            else:
                dur[i] = TXT[i]["sin_vuelta"] % mmss(c - FUNDIDO, i)
        filas.append((nums, fich, donde, dur))
        shutil.copyfile(os.path.join(MP3, "m_%02X.mp3" % nums[0]), os.path.join(destino, "m_%02X.mp3" % nums[0]))
    sonidos = [n for v in lista for n in v]
    cifras = dict(musicas=len(cas), silencios=sum(1 for v in cas.values() if v == ""),
                  banco11=sum(1 for v in cas.values() if v), pares=len(coteja_casado.pares()),
                  contenidos=len(M.ficheros_musica()), cotejadas=len(sonidos), piezas=len(lista))
    for idioma, ruta in (("en", "docs/THE-MUSIC.md"), ("es", "docs/es/LA-MUSICA.md")):
        fl = [(n, f[idioma], d, du) for n, f, d, du in filas]
        p = os.path.join(RAIZ, ruta)
        os.makedirs(os.path.dirname(p), exist_ok=True)
        with open(p, "w", encoding="utf-8", newline="\n") as fh:
            fh.write(pagina(idioma, [(n, f, d, du) for n, f, d, du in fl], cifras))
        print(p, len(lista), "piezas")
    return 0


if __name__ == "__main__":
    sys.exit(main())
