#!/usr/bin/env python3
"""LOS GUIONES Y LOS TEXTOS DE LAS SALAS, leidos como los lee el motor.

LA PAREJA DE CADA SALA (sector 6, igual en los tres discos; motor 0x197E carga_sala): 8 bytes por sala 0x00-0x3F
  +0 disco (0 = el que este puesto), +1/+2 sector de la parte A, +3 cuantos, +4/+5 sector de la parte B, +6 cuantos.
  Parte A: un byte n y n dibujos de 8x8 a 1 bit a la VRAM 0x1F800 (motor 0x1A29): son las letras 0x00..n-1 del
  texto (los kanji de la sala, n <= 0x50). La sala 0x3F (la comun, se carga a la vez que otra) los deja en 0x1F400.
  Parte B: a los bancos 12-13 del cartucho, en 0x4000 (la 0x3F en 0x7000, donde se queda): una tabla de 256
  palabras (la 0x3F, 52) que son los guiones; motor 0x11C3 llama_lejos A = el guion (0xFF al entrar en la sala).
  Salas que no son salas: 0x16 y 0x1B (misma pareja) leen su parte B dos sectores dentro de la de 0x15 y no se
  parte en guiones; 0x1C-0x1F y 0x2B-0x3E apuntan todas al sector 0x2E del disco 1 (2 sectores, "n" = 221). Ninguna
  salida de las 26 salas (sus bytes +1) ni orden 0x34 de los guiones lleva a ellas.

EL GUION (motor 0x125F, 0x127C orden_guion): palabras de 16 bits. (n, 0xFF) es la orden n (tabla 0x12A7, 75);
  las demas palabras son sus argumentos (lee_palabra 0x18D2: 0x00nn el numero nn, 0x1000-0x17FF una bandera,
  0x2000-0x217F el byte 0xCE00 + (v - 0x2000), 0x4000-0x7FFF un puntero) y una lista acaba en la orden siguiente
  (fin_lista 0x18B9 mira si el byte alto es 0xFF). (00, FF) acaba el guion; la 0x34 lee el byte bajo de su
  palabra (la sala) y no vuelve (jp 0x1259). Las ordenes que no hacen nada (0x1538) son las marcas de las estructuras:
    08 SI <condiciones> 10 <si es cierto> 11 <si no> 04          (0x1539: D' = 1 cierto, 0xFF falso)
    07 <ordenes> 03                                              (bloque, OR de sus resultados)
    09-0D <variable> <caso 1> 12 <caso 2> 12 ... 05              (cuenta: elige el caso por el valor)
    3C/3D <28-2E tecla> <ordenes> ... 02                         (menu: espera la tecla; 3C pulsada, 3D recien)

EL TEXTO (orden 0x30 = puntero; motor 0x1AB4): bytes. 0x00-0x4F los kanji de la sala, 0x50-0xFE la fuente fija
  (FUENTE), 0xFF + orden de texto n (tabla 0x1BD9) + los bytes que diga la tabla 0x1C27; FF 00 acaba.
  0xFC y 0xFD (dakuten y handakuten) van detras de la letra; 0xE4 se pinta como 0xFE (espacio).

  python tools/guiones.py resumen            salas, guiones, ordenes y textos
  python tools/guiones.py guion SALA         los guiones de la sala, orden a orden
  python tools/guiones.py textos [SALA]      los textos (kanji como {k12})
  python tools/guiones.py kanji DIR          los kanji de cada sala a DIR/kanji_SS.png
"""
import collections
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import directorio as D                                     # noqa: E402

RAIZ = D.RAIZ
MOTOR_ORG = 0x0200
TABLA_ORDENES, TABLA_BYTES_TEXTO = 0x12A7, 0x1C27
COMUN = 0x3F
NO_SALAS = {0x16: "su parte B empieza 2 sectores dentro de la de 0x15", 0x1B: "la misma pareja que 0x16"}
NO_SALAS.update({n: "relleno: sector 0x2E del disco 1" for n in list(range(0x1C, 0x20)) + list(range(0x2B, 0x3F))})

# la fuente fija (VRAM 0x1F800 + c * 8, medida en una partida: work/rec_libre.pkl)
FUENTE = {}
for i, ch in enumerate("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"):
    FUENTE[0x50 + i] = ch
for i, ch in enumerate("あいうえおかきくけこさしすせそたちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわをんぁぃぅぇぉゃゅょっ"
                       "アイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワヲンァィゥェォャュョッ"):
    FUENTE[0x74 + i] = ch
for i, ch in enumerate("♯%#?!・:<>+ー×÷=「」『』々/▼▲▶◀、。゛゜ "):
    FUENTE[0xE2 + i] = ch
FUENTE[0xE4] = " "                                           # se pinta como 0xFE
DAKU = dict(zip("かきくけこさしすせそたちつてとはひふへほカキクケコサシスセソタチツテトハヒフヘホウ",
                "がぎぐげござじずぜぞだぢづでどばびぶべぼガギグゲゴザジズゼゾダヂヅデドバビブベボヴ"))
HANDAKU = dict(zip("はひふへほハヒフヘホ", "ぱぴぷぺぽパピプペポ"))

NOMBRES = {
    0x00: "fin", 0x01: "nada_01", 0x02: "fin_menu", 0x03: "fin_bloque", 0x04: "fin_si", 0x05: "fin_cuenta",
    0x07: "bloque", 0x08: "si", 0x09: "cuenta_09", 0x0A: "cuenta_0A", 0x0B: "cuenta_sube", 0x0C: "cuenta_0C",
    0x0D: "cuenta_0D", 0x10: "entonces", 0x11: "si_no", 0x12: "caso",
    0x14: "no", 0x15: "y", 0x16: "o", 0x17: "alguna", 0x18: "igual", 0x19: "mayor", 0x1A: "menor",
    0x1B: "mayor_o_igual", 0x1C: "menor_o_igual", 0x1E: "suma_bcd", 0x1F: "resta_bcd", 0x20: "pon_1",
    0x21: "pon_0", 0x22: "copia", 0x23: "a_cero", 0x24: "mas_1", 0x25: "menos_1", 0x26: "suma", 0x27: "resta",
    0x28: "tecla_arriba", 0x29: "tecla_abajo", 0x2A: "tecla_izquierda", 0x2B: "tecla_derecha",
    0x2C: "tecla_disparo", 0x2D: "tecla_b", 0x2E: "tecla_cualquiera", 0x2F: "tecla_2F",
    0x30: "texto", 0x31: "codigo", 0x32: "espera", 0x33: "espera_tecla", 0x34: "sala", 0x35: "carga_grupo",
    0x38: "sonido", 0x39: "sonido_espera", 0x3C: "menu", 0x3D: "menu_nuevo",
    0x40: "copia16", 0x41: "a_cero16", 0x42: "suma16", 0x43: "resta16", 0x44: "igual16", 0x45: "mayor16",
    0x46: "menor16", 0x47: "mayor_o_igual16", 0x48: "menor_o_igual16", 0x49: "suma16_bcd", 0x4A: "resta16_bcd",
}


def motor():
    return open(os.path.join(RAIZ, "work", "motor.bin"), "rb").read()


def w16(b, o):
    return b[o] | b[o + 1] << 8


def ordenes_motor():
    m = motor()
    return [w16(m, TABLA_ORDENES - MOTOR_ORG + 2 * k) for k in range(75)]


def bytes_texto():
    m = motor()
    return list(m[TABLA_BYTES_TEXTO - MOTOR_ORG:TABLA_BYTES_TEXTO - MOTOR_ORG + 39])


S6 = None


def pareja(n):
    global S6
    if S6 is None:
        S6 = D.sector(D.disco(1), 6)
    e = S6[n * 8:n * 8 + 8]
    return e[0], w16(e, 1), e[3], w16(e, 4), e[6]


def lee(dk, sec, k):
    d = D.disco(dk or 1)
    return b"".join(D.sector(d, sec + i) for i in range(k))


def parte_a(n):
    dk, sa, ka, sb, kb = pareja(n)
    return lee(dk, sa, ka)


def kanji(n):
    a = parte_a(n)
    return [a[1 + 8 * i:9 + 8 * i] for i in range(a[0])]


def parte_b(n):
    dk, sa, ka, sb, kb = pareja(n)
    return (0x7000 if n == COMUN else 0x4000), lee(dk, sb, kb)


def salas():
    """Las salas que son salas: sin las de NO_SALAS ni las repetidas (misma pareja que otra anterior)."""
    vistas, out = set(), []
    for n in range(0x40):
        p = pareja(n)
        if n in NO_SALAS or p in vistas:
            continue
        vistas.add(p)
        out.append(n)
    return out


def repetidas():
    """{sala: la sala anterior con la misma pareja} (0x12 = 0x10, 0x29 = 0x0E...)."""
    primera, out = {}, {}
    for n in range(0x40):
        p = pareja(n)
        if p in primera and n not in NO_SALAS:
            out[n] = primera[p]
        primera.setdefault(p, n)
    return out


def memoria(n):
    m = bytearray(0x10000)
    o, b = parte_b(COMUN)
    m[o:o + len(b)] = b
    o, b = parte_b(n)
    m[o:o + len(b)] = b
    return m


def tabla(n):
    """Los guiones de la sala: [puntero de cada uno] (256; la 0x3F, hasta el primer guion)."""
    m = memoria(n)
    org, b = parte_b(n)
    p = [w16(m, org + 2 * i) for i in range(256)]
    lo = min(x for x in p if org <= x < org + len(b))
    return p[:(lo - org) // 2]


def tokens(m, p):
    """[(direccion, 'O' orden | 'A' argumento, valor)] hasta (00, FF). La 0x34 lee solo el byte bajo de su palabra
    (la sala) y no vuelve, pero si va en una rama que no se toma el motor la salta de palabra en palabra (0x18B0)."""
    out = []
    while p < 0xFFFE:
        lo, hi = m[p], m[p + 1]
        if hi == 0xFF:
            out.append((p, "O", lo))
            if lo == 0:
                return out
        else:
            out.append((p, "A", lo | hi << 8))
        p += 2
    raise ValueError("guion sin final")


def arg(v):
    if v < 0x100:
        return "%d" % v
    if 0x1000 <= v < 0x1800:
        return "bandera_%03X" % (v - 0x1000)
    if 0x2000 <= v < 0x2180:
        return "byte_%04X" % (0xCE00 + v - 0x2000)
    return "0x%04X" % v


def guion_texto(m, p, textos=None):
    """El guion de p, una orden por linea, con sangria por las estructuras."""
    out, nivel = [], 0
    t = tokens(m, p)
    i = 0
    abre, cierra, medio = {0x07, 0x08, 0x09, 0x0A, 0x0B, 0x0C, 0x0D, 0x3C, 0x3D}, {0x02, 0x03, 0x04, 0x05}, {0x10, 0x11, 0x12}
    while i < len(t):
        a, k, v = t[i]
        args = []
        j = i + 1
        while j < len(t) and t[j][1] != "O":
            args.append(t[j])
            j += 1
        if v in cierra:
            nivel = max(0, nivel - 1)
        n = nivel - (1 if v in medio and nivel else 0)
        s = NOMBRES.get(v, "orden_%02X" % v)
        if k == "O" and v == 0x34 and args:
            s += " 0x%02X" % (args[0][2] & 0xFF)
        else:
            s += " " + " ".join(arg(x[2]) for x in args) if args else ""
        if v == 0x30 and args and textos is not None:
            s += "   ; " + textos(args[0][2])
        out.append("  %04X  %s%s" % (a, "  " * n, s.rstrip()))
        if v in abre:
            nivel += 1
        i = j
    return out


def texto(m, p, bt=None):
    """[(direccion, 'L' letra | 'O' orden de texto, valor, bytes de la orden)] hasta FF 00."""
    bt = bt or bytes_texto()
    out = []
    while True:
        c = m[p]
        if c != 0xFF:
            out.append((p, "L", c, b""))
            p += 1
            continue
        n = m[p + 1]
        k = bt[n] if n < len(bt) else 0
        out.append((p, "O", n, bytes(m[p + 2:p + 2 + k])))
        if n == 0:
            return out
        p += 2 + k
        if len(out) > 4000:
            raise ValueError("texto sin final")


KANJI = None


def lee_kanji():
    """{dibujo (8 bytes): lectura} de src/kanji.txt."""
    global KANJI
    if KANJI is None:
        KANJI = {}
        for l in open(os.path.join(RAIZ, "src", "kanji.txt"), encoding="utf-8"):
            if l.strip() and not l.startswith("#"):
                h, c = l.split()[:2]
                KANJI[bytes.fromhex(h)] = c
    return KANJI


def nombres_de(sala):
    k = lee_kanji()
    return [k.get(g, "{?}") for g in kanji(sala)]


def es_kana(c, desde, hasta):
    return len(c) == 1 and desde <= ord(c) <= hasta


def raya(antes, despues):
    """0xEC: la raya larga (ー) detras de katakana o de hiragana; el kanji uno (一) detras de un kanji, al empezar o
    tras una pausa, y detras de hiragana si sigue un kanji ("た一人", "への一歩") o en "万が一"; si no, el guion (-)."""
    if es_kana(antes, 0x4E00, 0x9FFF) or not antes or antes in "、。・「『 /":
        return "一"
    if es_kana(antes, 0x3041, 0x309F):
        return "一" if es_kana(despues, 0x4E00, 0x9FFF) else "ー"
    if es_kana(antes, 0x30A0, 0x30FF):
        return "ー"
    return "-"


ORDENES_TEXTO = {0x01: "/", 0x03: " ▼ ", 0x04: "{nombre}", 0x1E: "/"}
VARIABLES_TEXTO = set(range(0x11, 0x1D)) | {0x22}


def texto_str(m, p, nombres_kanji=None, bt=None, crudo=False):
    """El texto de p. Kanji: nombres_kanji (por defecto los de la sala de p, nombres_de) o {kNN}. Con crudo, las
    ordenes de texto como <nn args>; si no, solo las que se ven (linea, espera, nombre del jugador, variables)."""
    s = []
    for a, k, v, x in texto(m, p, bt):
        if k == "L":
            if v == 0xEC:
                s.append("<RAYA>")                # se decide al final, con lo que va detras
            elif v < 0x50:
                s.append(nombres_kanji[v] if nombres_kanji and v < len(nombres_kanji) else "{k%02X}" % v)
            elif v == 0xFC and s and s[-1] in DAKU:
                s[-1] = DAKU[s[-1]]
            elif v == 0xFD and s and s[-1] in HANDAKU:
                s[-1] = HANDAKU[s[-1]]
            else:
                s.append(FUENTE.get(v, "{%02X}" % v))
        elif crudo and v != 0:
            s.append("/" if v == 0x01 else "<%02X%s>" % (v, (" " + x.hex()) if x else ""))
        elif v in ORDENES_TEXTO:
            s.append(ORDENES_TEXTO[v])
        elif v in VARIABLES_TEXTO:
            s.append("{%s}" % arg(x[0] | x[1] << 8))
    for i, c in enumerate(s):
        if c == "<RAYA>":
            antes = s[i - 1][-1:] if i else ""
            despues = s[i + 1][:1] if i + 1 < len(s) else ""
            s[i] = "一" if s[i - 2:i] == ["万", "が"] else raya(antes, despues)
    return "".join(s)


def texto_sala(n, p, m=None, bt=None, crudo=False):
    """El texto p de los guiones de la sala n con sus kanji (los de la 0x3F si esta en 0x7000)."""
    m = m or memoria(n)
    return texto_str(m, p, nombres_de(COMUN if p >= 0x7000 else n), bt, crudo)


def textos_de(n):
    """{puntero: sala de quien es (la sala o la 0x3F)} de las ordenes 0x30 de los guiones de la sala."""
    m = memoria(n)
    out = {}
    for g in sorted(set(tabla(n))):
        t = tokens(m, g)
        for i, (a, k, v) in enumerate(t):
            if k == "O" and v == 0x30:
                out[t[i + 1][2]] = COMUN if t[i + 1][2] >= 0x7000 else n
    return out


def resumen():
    usos = collections.Counter()
    ng = nt = 0
    for n in salas():
        m = memoria(n)
        gs = sorted(set(tabla(n)))
        if n != COMUN:
            gs = [g for g in gs if g < 0x7000]
        ng += len(gs)
        for g in gs:
            for a, k, v in tokens(m, g):
                if k == "O":
                    usos[v] += 1
        ts = [p for p, d in textos_de(n).items() if d == n]
        nt += len(ts)
        print("sala %02X  disco %d  kanji %2d  guiones %3d (distintos %3d)  textos %3d" % (
            n, pareja(n)[0], parte_a(n)[0], len(tabla(n)), len(gs), len(ts)))
    print("salas %d, guiones %d, textos %d; repetidas %s" % (len(salas()), ng, nt,
          " ".join("%02X=%02X" % kv for kv in sorted(repetidas().items()))))
    print("ordenes:", " ".join("%02X:%d" % kv for kv in sorted(usos.items())))


def png_kanji(dirsal):
    from PIL import Image
    os.makedirs(dirsal, exist_ok=True)
    for n in salas():
        ks = kanji(n)
        Z = 3
        im = Image.new("L", (16 * 10 * Z, ((len(ks) + 15) // 16) * 10 * Z), 40)
        for i, g in enumerate(ks):
            cx, cy = (i % 16) * 10, (i // 16) * 10
            for y in range(8):
                for x in range(8):
                    if g[y] >> (7 - x) & 1:
                        for a in range(Z):
                            for b in range(Z):
                                im.putpixel(((cx + x) * Z + a, (cy + y) * Z + b), 255)
        im.save(os.path.join(dirsal, "kanji_%02X.png" % n))


if __name__ == "__main__":
    q = sys.argv[1] if len(sys.argv) > 1 else "resumen"
    if q == "resumen":
        resumen()
    elif q == "guion":
        n = int(sys.argv[2], 16)
        m = memoria(n)
        bt = bytes_texto()
        tx = lambda p: texto_sala(n, p, m, bt)                         # noqa: E731
        t = tabla(n)
        for g in sorted(set(t)):
            print("== guion %s (0x%04X)" % (" ".join("%02X" % i for i, x in enumerate(t) if x == g)[:60], g))
            print("\n".join(guion_texto(m, g, tx)))
    elif q == "textos":
        bt = bytes_texto()
        for n in ([int(sys.argv[2], 16)] if len(sys.argv) > 2 else salas()):
            m = memoria(n)
            for p, d in sorted(textos_de(n).items()):
                if d == n:
                    print("%02X %04X %s" % (n, p, texto_sala(n, p, m, bt, crudo="-c" in sys.argv)))
    elif q == "kanji":
        png_kanji(sys.argv[2])
