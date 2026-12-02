#!/usr/bin/env python3
"""LAS CARAS QUE NO SALEN "EN FRIO": el evento entero, jugado por el propio juego.

tools/caras_web.py pone cada cuadro llamando a partida 0x8021 nada mas entrar en el area; para cinco cuadros eso no
basta, porque lo que hay en la VRAM en ese momento depende de lo que el guion de entrada de la sala ha cargado (y
este depende de las banderas) o de lo que carga el propio evento antes. Aqui se hace como en el juego:
  1. desde la partida andando (work/rec_libre.pkl) se ponen las banderas y bytes que el evento pide (la bandera n en
     0xCD00 + n / 8, bit n & 7: motor 0x191C sitio_bandera; el byte 0x20nn en 0xCE00 + nn);
  2. se entra en el area con el propio juego (fotos_zonas.entra: como una salida de sala), y su guion FF hace sus
     cargas (y, si lo dice, pasa a otra sala de guiones con la orden 0x34, que hace las suyas);
  3. se lanza el guion del evento por el interprete del juego (motor 0x11C3 llama_lejos, A = el guion), con el
     espacio pulsado cada 40 cuadros para que avance el texto;
  4. cada vez que el juego copia a la pantalla desde las paginas 2-3 (la ventana de la cara, motor 0x28EE, o una
     pieza, partida 0x9D0E) se apunta la copia, y la cara se recorta de la VRAM en el primer cuadro de cada tanda;
     y cada 8 cuadros se guarda la pantalla entera (lo que ve el jugador) para mirarla.

  python tools/caras_evento.py DIR [CASO...]   DIR/<area>_cNN.png (cada cuadro que se pone, NN = 0xC206) y
                                               DIR/<caso>_pant_FFFF.png (la pantalla cada 32 cuadros)
  (tools/caras_web.py pagina coge de work/caras_evento los cinco cuadros de CASOS)
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import caras_web as C                   # noqa: E402
import fotos_zonas as FZ                # noqa: E402
import sds_run as R                     # noqa: E402

LLAMA_LEJOS = 0x11C3

# caso: (area, guion, banderas a 1, banderas a 0, {byte de 0xCE00: valor}), leidos en el guion (tools/guiones.py);
# el byte 0xCE00 (el caso de las ordenes cuenta_*) va de argumento C de llama_lejos, que lo escribe ahi
CASOS = {
    # sala 02 guion 16 (b:44C0): sin la bandera 0x020, 0xCE34 = 2, sin 0x01C ni 0x01D -> cuadro 1 (Gibson muerto);
    # su dibujo (fichero 112 del disco 1, 160 x 96 en la pagina 2) lo carga antes el guion 17 (la puerta), caso 2:
    # sin 0x0B6 ni 0x01D, carga_grupo 0x4FEC y pon_1 0x0B6
    "a02_01": (0x02, 0x16, [], [0x020, 0x01C, 0x01D, 0x0B6], {0x34: 2}),
    # area 03: con 0x0FD su guion FF carga 0x5D4A (sin 0x09F) y pasa a la sala 0x26; guion 00: 0xCE34 = 2, sin 0x09F,
    # 0x0A0 ni 0x09E -> cuadro 16 (Mika)
    "a03_16": (0x03, 0x00, [0x0FD], [0x09F, 0x0A0, 0x09E], {0x34: 2}),
    # sala 0x26 guion 02: 0xCE00 = 2 (el tercer caso), 0xCE34 = 2, sin 0x09F ni 0x0A0 -> carga 0x4FE9 y cuadro 15
    "a03_15": (0x03, 0x02, [0x0FD], [0x09F, 0x0A0], {0x00: 2, 0x34: 2}),
    # sala 08 guion 31: 0xCE00 = 1 (el segundo caso): carga 0x4934 y cuadro 1
    "a08_01": (0x08, 0x31, [], [], {0x00: 1}),
    # sala 11 guion 64: 0xCE00 = 3 (el cuarto caso), con 0x115-0x117 y sin 0x118: la tarjeta de memoria (cuadros 2
    # y 1), el mapa de Moscu (3) y el de Sid Garden encima (4)
    "a11_04": (0x11, 0x64, [0x115, 0x116, 0x117], [0x118], {0x00: 3}),
}

# la frase que va con cada uno en la pagina: (sala del guion, texto), la de quien sale en el cuadro
FRASE = {"a02_01": (0x02, 0x4C87), "a03_16": (0x26, 0x47B1), "a03_15": (0x26, 0x4947), "a08_01": (0x08, 0x4516),
         "a11_04": (0x11, 0x5368)}
DIR = os.path.join(os.path.dirname(AQUI), "work", "caras_evento")


def imagen(caso, d=DIR):
    """El recorte del cuadro del caso (lo que deja `juega`: <area>_cNN.png)."""
    return os.path.join(d, "%s_c%s.png" % (caso[:3], caso[4:]))


# los guiones que el jugador pasa antes del evento: [(guion, caso)]
ANTES = {"a02_01": [(0x17, 2)]}

LARGO = {"a11_04": 4000}                    # cuadros de evento: el del 11 lleva 30 frases antes del mapa
# ...y con el texto todo seguido (0xC0C1 = 1, lo que hace el disparo B en motor letra_m), que no toca los dibujos
SEGUIDO = {"a11_04"}


def pon_banderas(s, unos, ceros, bytes_ce):
    for n in unos:
        s.mem[0xCD00 + n // 8] |= 1 << (n & 7)
    for n in ceros:
        s.mem[0xCD00 + n // 8] &= ~(1 << (n & 7)) & 0xFF
    for k, v in bytes_ce.items():
        s.mem[0xCE00 + k] = v


def entra(area, unos, ceros, bytes_ce, cuadros=400):
    """Como fotos_zonas.entra, con las banderas puestas antes de entrar (el guion de entrada las mira)."""
    sd = FZ.sala_de_area(area)
    e = FZ.salidas(FZ.M.fichero(*sd))[0][0]
    s = R.carga(FZ.FOTO)
    pon_banderas(s, unos, ceros, bytes_ce)
    m = s.mem
    m[0xC1BB], m[0xC1BC], m[0xC1BD], m[0xC1BE] = 1, 0, e, area
    fin = s.cuadros + cuadros
    while s.cuadros < fin:
        s.cuadro(10)
    pon_banderas(s, unos, ceros, bytes_ce)       # por si la entrada las ha tocado
    return s


def lanza(s, guion, arg=0):
    """Mete en la pila una llamada a llama_lejos con A = el guion y C = el argumento (motor 0x125F lo deja en el
    byte 0xCE00, el que miran las ordenes cuenta_*), en un momento tranquilo: interrupciones abiertas, el Z80 en las
    paginas 2-3 (en la 1 puede haber un slot que llama_lejos no sabe devolver: 0xDD02 no lo apunta) y sin otra llamada de guion en marcha (0xC050 = 0; si no, la nuestra pisaria su pila guardada en 0x125A y
    su rutina en 0xC054). Vuelve a donde estaba el Z80."""
    for _ in range(5_000_000):
        if s.iff and s.pc >= 0x8000 and s.mem[0xC050] == 0:
            break
        s._paso()
    else:
        raise R.ParadaZ80("no hay momento tranquilo para lanzar el guion")
    s.sp = (s.sp - 2) & 0xFFFF
    s.mem[s.sp], s.mem[s.sp + 1] = s.pc & 0xFF, s.pc >> 8
    s.pc = LLAMA_LEJOS
    s.a, s.c = guion, arg


def hasta_el_final(s, guion, arg, maximo=3000):
    """Un guion entero: se lanza y se deja correr (con el espacio para el texto) hasta que no hay llamada en marcha."""
    lanza(s, guion, arg)
    fin = s.cuadros + maximo
    while s.cuadros < fin:
        s.pulsa(8, 0, cuadros=4)
        s.cuadro(4)
        if s.mem[0xC050] == 0:
            return
    raise R.ParadaZ80("el guion %02X no acaba" % guion)


def juega(caso, dirsal, cuadros=None):
    area, guion, unos, ceros, bytes_ce = CASOS[caso]
    cuadros = cuadros or LARGO.get(caso, 1600)
    s = entra(area, unos, ceros, bytes_ce)
    for g, a in ANTES.get(caso, []):
        hasta_el_final(s, g, a)
        pon_banderas(s, [], [], {k: v for k, v in bytes_ce.items() if k})   # 0xCE00 va con el argumento
    tandas = []                                  # [(cuadro, pagina, [fuentes])]
    todas = []                                   # todas las ordenes del VDP (para mirar)
    orig = s.vdp.orden

    def orden(v):
        r = s.vdp.r
        sx, sy = r[32] | (r[33] & 1) << 8, r[34] | (r[35] & 3) << 8
        dy = r[38] | (r[39] & 3) << 8
        nx, ny = r[40] | (r[41] & 1) << 8, r[42] | (r[43] & 3) << 8
        todas.append((s.cuadros, v, sx, sy, r[36] | (r[37] & 1) << 8, dy, nx, ny))
        if v >> 4 in (0x9, 0xD) and sy >= 512 and dy < 512:
            if not tandas or s.cuadros - tandas[-1][0] > 30:
                tandas.append([s.cuadros, s.vdp.pagina(sy // 256, 256).convert("RGB"), [], s.mem[0xC206]])
            tandas[-1][2].append((sx, sy, max(nx, 1), max(ny, 1)))
        return orig(v)
    s.vdp.orden = orden
    lanza(s, guion, bytes_ce.get(0x00, 0))
    for k in range(cuadros // 8):
        try:
            if k % 2 == 0:
                s.pulsa(8, 0, cuadros=4)         # espacio: el texto sigue
            for _ in range(8):
                if caso in SEGUIDO:
                    s.mem[0xC0C1] = 1
                s.cuadro(1)
        except R.ParadaZ80 as e:                 # lo que venga despues del evento ya no hace falta
            print(caso, "parada en el cuadro", s.cuadros, e, flush=True)
            break
        if k % 4 == 0:
            FZ.foto(s)[0].convert("RGB").save(os.path.join(dirsal, "%s_pant_%04d.png" % (caso, k * 8)))
    s.vdp.orden = orig
    juega.todas = todas
    out = []
    vistos = set()
    for i, (t, pag, fu, n) in enumerate(tandas):
        if n in vistos:                          # la primera vez que se pone; luego son piezas (ojos, boca)
            continue
        bl = C._bloque(fu)
        enteras = [f for f in fu if f[2] >= 32 and f[3] >= 32]   # un cuadro copiado de una vez (el mapa del 11_04)
        if not bl and enteras:
            sx, sy, nx, ny = max(enteras, key=lambda f: f[2] * f[3])
            bl = (sx, sy, sx + nx, sy + ny)
        if not bl:
            continue
        x0, y0, x1, y1 = bl
        im = pag.crop((x0, y0 % 256, x1, (y0 % 256) + (y1 - y0)))
        ruta = os.path.join(dirsal, "%s_c%02d.png" % (caso[:3], n))           # el cuadro puesto (0xC206)
        im.save(ruta)
        out.append((t, n, bl, ruta))
        vistos.add(n)
        print(caso, "tanda", i, "en el cuadro", t, "pone el", n, "desde", bl, flush=True)
    return out


if __name__ == "__main__":
    d = sys.argv[1]
    os.makedirs(d, exist_ok=True)
    for c in (sys.argv[2:] or CASOS):
        juega(c, d)
