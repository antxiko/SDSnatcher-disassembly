#!/usr/bin/env python3
"""LOS ENEMIGOS: un GIF de cada uno animado por el propio codigo del combate, en tools/sds_run.py.

Como se llega a cada combate: la foto work/rec_libre.pkl (jugando, en el disco 1); se cargan en la VRAM los
ficheros del grupo de la tabla de enemigos como los deja el motor (los graficos, descompresor 2, en su pagina y
fila; la tabla, descompresor 6, en la VRAM 0x19E00, de donde el motor 0x1024 cambia_combate la pasa a 0xAE00
al entrar en el combate) y la variable 0x2056 (0xCE56) = el enemigo: la partida empieza el combate (L_815B).

Uso: python tools/enemigos_web.py prueba NN      (un combate y sus cuadros en work/enem_NN/)
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import directorio as D                  # noqa: E402
import formatos as F                    # noqa: E402
import sds_run as R                     # noqa: E402

FOTO = os.path.join(RAIZ, "work", "rec_libre.pkl")
TABLA_VRAM = 0x19E00


def fichero(n, k):
    f = D.ficheros(D.disco(n))[k]
    return f, b"".join(D.sector(D.disco(n), f[1] + i) for i in range(f[2]))


def tablas():
    """{enemigo: (disco, tabla, grupo)}: la primera tabla en que sale cada numero (disco 1, 2, 3)."""
    gr = D.grupos(D.disco(1))
    out = {}
    for n, k, sec, c, b, fichas in F.tablas_enemigos():
        gs = [i for i, (dk, fl) in enumerate(gr) if dk == n and k in fl]
        for f in fichas:
            out.setdefault(f[0], (n, k, gs[0] if gs else None))
    return out


def carga_grupo(s, g):
    dk, fl = D.grupos(D.disco(1))[g]
    for k in fl:
        f, b = fichero(dk, k)
        if f[4] == 2 and b[0] == 0x80:
            h, fin, vram, pal = F.grafico(b)
            for a, v in vram.items():
                s.vdp.vram[a & 0x1FFFF] = v
        elif f[4] == 6:
            for i, v in enumerate(b[:0x20000 - TABLA_VRAM]):
                s.vdp.vram[TABLA_VRAM + i] = v


def pantalla(s):
    v = s.vdp
    im = v.pagina((v.r[2] >> 5) & 3)
    v.sprites(im)
    return im


def combate(numero, cuadros=600, cada=2):
    """Las imagenes del combate con el enemigo numero, una cada `cada` cuadros."""
    s = R.carga(FOTO)
    n, k, g = tablas()[numero]
    carga_grupo(s, g)
    s.mem[0xCE56] = numero
    out = []
    for i in range(cuadros // cada):
        s.cuadro(cada)
        out.append(pantalla(s))
    return out, s


# EL TURNO DE GILLIAN. La foto no lleva ningun arma (0xC150-0xC158 = 0xFF, 0xC3A0... a 0), asi que se FUERZA lo
# que hace la partida al dar el BLASTER (sds_partida arma_vacia 0xA60B, rama 0xA621): casilla 0xC150 = arma 0,
# 0xC3A0 = 1 y 0xC3A1/2 = las balas (menu_elegido 0x561D las mira con objeto_palabra 0x839F). Las teclas, fila 8:
#   1. menu de acciones (menu_elige 0x541E): disparo = ATTACK (menu_c2c8 0x5334)
#   2. menu de armas (0x559C sobre 0xC150): disparo = la casilla 0 (menu_vale 0x545E)
#   3. la mira (ataque_jugador 0x6B60 -> apunta_mueve 0x6B73, mandos en 0x6BB7): sale en fila 8, columna 14
#      (0xC7E4 / 0xC7E5), cada flecha la mueve 2 (mira_mueve 0x6C1A) y el disparo la fija (mira_fija 0x6C77)
# y sale el tiro; despues dispara el enemigo y vuelve el menu (unos 290 cuadros desde 0xC1A0 = 9).
PUNTOS = {0x541E: "menu_elige", 0x6B73: "apunta_mueve"}
FIRMA = bytes((0xCD, 0xC4, 0x57))       # call 0x57C4 en 0x541E: el combate esta en la pagina 1
IZQ, ARRIBA, ABAJO, DER = 4, 5, 6, 7


def blaster(s, balas=200):
    for a, v in ((0xC150, 0), (0xC3A0, 1), (0xC3A1, balas & 0xFF), (0xC3A2, balas >> 8)):
        s._escribir(a, v)


def centro(s, ix=0xC800):
    """A donde se lleva la mira: el sitio del enemigo (+2 fila, +3 columna) mas su tamano (+8, +9), en pares.
    MEDIDO con el enemigo 0x01 (acierta); no sale del codigo, y el juego pide apuntar a donde ira."""
    m = s.mem
    return (m[ix + 2] + m[ix + 8]) & 0xFE, (m[ix + 3] + m[ix + 9] - 1) & 0xFE


def cuadro_con_puntos(s):
    """Un cuadro; devuelve los puntos de control por los que pasa el PC."""
    fin, vistos = s.cuadros + 1, set()
    while s.cuadros < fin:
        if s.pc in PUNTOS and bytes(s.mem[0x541E:0x5421]) == FIRMA:
            vistos.add(PUNTOS[s.pc])
        s._paso()
    return vistos


class Jugador:
    """Las teclas de cada cuadro: el disparo en los menus y la mira llevada a `centro` con las flechas."""

    def __init__(self):
        self.fase, self.i = 0, 0

    def tecla(self, s, ahora):
        self.i += 1
        m = s.mem
        if "apunta_mueve" in ahora:
            f, c = centro(s)
            flecha = (ABAJO if m[0xC7E4] < f else ARRIBA if m[0xC7E4] > f
                      else DER if m[0xC7E5] < c else IZQ if m[0xC7E5] > c else None)
            self.fase = (self.fase + 1) % 4
            if self.fase >= 2:
                return None
            return 0xFE if flecha is None else 0xFF & ~(1 << flecha)
        return 0xFE if self.i % 16 < 4 else None


def gif(numero, ruta, segundos=6, cada=2):
    """El GIF del combate con el enemigo, con un turno entero: Gillian dispara con el BLASTER y el enemigo
    responde. Desde que el juego entra en el combate (0xC1A0 = 9), `segundos` (60 cuadros cada uno), una
    imagen cada `cada` cuadros. Devuelve la maquina y las vidas (enemigo 0xC820, Gillian 0xCE81) antes."""
    s = R.carga(FOTO)
    n, k, g = tablas()[numero]
    carga_grupo(s, g)
    blaster(s)
    s.mem[0xCE56] = numero
    tope = s.cuadros + 600
    while s.mem[0xC1A0] != 9:
        s.cuadro(1)
        if s.cuadros > tope:
            raise RuntimeError("%02X: no empieza el combate" % numero)
    vidas = (s.mem[0xC820], s.mem[0xCE81])
    ims, j = [], Jugador()
    for i in range(segundos * 60):
        t = j.tecla(s, cuadro_con_puntos(s))
        if t is None:
            s.teclas.pop(8, None)
        else:
            s.teclas[8] = t
        if i % cada == cada - 1:
            ims.append(pantalla(s).convert("P", palette=1, colors=16))
    ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=1000 * cada // 60, loop=0, optimize=True)
    return s, vidas


def cifras():
    """{enemigo: (vida, STR, DEF, SPD, ACC)} como las deja el combate en su registro 0xC800 (+0x20 vida, +0x21
    SPD, +0x22 ACC, +0x23 DEF, +0x24 STR: cotejado con el panel ENE de la pantalla con los enemigos 0x01 y 0x12)
    medio segundo despues de entrar en el combate. Los que no entran, fuera."""
    out = {}
    for num in sorted(tablas()):
        n, k, g = tablas()[num]
        if g is None:
            continue
        s = R.carga(FOTO)
        carga_grupo(s, g)
        s.mem[0xCE56] = num
        tope = s.cuadros + 600
        while s.mem[0xC1A0] != 9 and s.cuadros < tope:
            s.cuadro(1)
        if s.mem[0xC1A0] != 9:
            continue
        s.cuadro(30)
        m = s.mem
        out[num] = (m[0xC820], m[0xC824], m[0xC823], m[0xC821], m[0xC822])
    return out


def todos(dirsal):
    import json
    os.makedirs(dirsal, exist_ok=True)
    turno = {}
    for num in sorted(tablas()):
        ruta = os.path.join(dirsal, "enemigo_%02X.gif" % num)
        try:
            s, (ene, vida) = gif(num, ruta)
            print("%02X %d KB  enemigo %d -> %d  Gillian %d -> %d  balas %d" % (
                num, os.path.getsize(ruta) // 1024, ene, s.mem[0xC820], vida, s.mem[0xCE81],
                s.mem[0xC3A1] | s.mem[0xC3A2] << 8), flush=True)
            turno["%02X" % num] = [ene, s.mem[0xC820], vida, s.mem[0xCE81], s.mem[0xC3A1] | s.mem[0xC3A2] << 8]
        except Exception as e:                 # noqa: BLE001
            print("%02X: %s" % (num, e), flush=True)
    with open(os.path.join(RAIZ, "work", "enemigos_turno.json"), "w") as fs:
        json.dump(turno, fs, indent=0)


TXT = {
    "es": dict(intro="""# Los enemigos

Cada enemigo tiene su n&uacute;mero (la variable 0xCE56 lo pide) y su ficha en una de las 25 **tablas de
enemigos** de los discos (descompresor 6, a la VRAM 0x19E00, y de ah&iacute; a 0xAE00 al entrar en el combate).
Cada GIF es **un turno jugado por el c&oacute;digo del combate** en `tools/sds_run.py` (`tools/enemigos_web.py`):
la partida entra en el combate con ese enemigo, Gillian elige ATTACK y el BLASTER, lleva la mira al centro del
enemigo y dispara, y el enemigo responde; 6 segundos desde que empieza el combate.

Lo forzado: la partida de la que se parte es de antes de tener arma, as&iacute; que se le da el BLASTER con 200
balas como hace el juego al d&aacute;rselo (sds_partida 0xA621). Gillian est&aacute; en el **nivel 1** (vida 16, STR
4, DEF 2, SPD 4): contra casi todos el tiro no les quita vida, y muchos lo dejan a 0 en ese turno. Las cifras son
las del registro del enemigo (0xC820: vida, SPD, ACC, DEF, STR) al empezar el combate, las mismas que el panel ENE.
Sin GIF: el **0x35** (su tabla, el fichero 0x90 del disco 1, no va en ning&uacute;n grupo) y los **0x45, 0x46 y
0x47** (de la tabla 0xD2 del disco 3), con los que el combate no empieza desde esta partida.
""", disco="Disco %d", cols=["", "Enemigo", "Vida", "STR", "DEF", "SPD", "ACC", "En el turno"],
        turno="vida %d &rarr; %d; Gillian %d &rarr; %d", sin_tiro="Gillian no llega a disparar"),
    "en": dict(intro="""# The enemies

Every enemy has its number (variable 0xCE56 asks for it) and its record in one of the 25 **enemy tables** on the
disks (decompressor 6, to VRAM 0x19E00, and from there to 0xAE00 on entering the combat). Every GIF is **one turn
played by the combat code** in `tools/sds_run.py` (`tools/enemigos_web.py`): the game enters the combat with that
enemy, Gillian picks ATTACK and the BLASTER, brings the sight to the middle of the enemy and fires, and the enemy
answers; 6 seconds from the start of the combat.

What is forced: the saved state it starts from is from before getting a gun, so Gillian is given the BLASTER with
200 bullets as the game does when it hands it over (sds_partida 0xA621). Gillian is at **level 1** (life 16, STR
4, DEF 2, SPD 4): against almost all of them the shot takes no life off, and many bring him down to 0 in that turn.
The figures are those of the enemy's record (0xC820: life, SPD, ACC, DEF, STR) when the combat starts, the same as
the ENE panel. No GIF: **0x35** (its table, file 0x90 of disk 1, is in no group) and **0x45, 0x46 and 0x47** (from
table 0xD2 of disk 3), with which the combat does not start from this saved state.
""", disco="Disk %d", cols=["", "Enemy", "Life", "STR", "DEF", "SPD", "ACC", "In the turn"],
        turno="life %d &rarr; %d; Gillian %d &rarr; %d", sin_tiro="Gillian does not get to fire"),
}


def pagina():
    """docs/THE-ENEMIES.md y docs/es/LOS-ENEMIGOS.md, con work/enemigos_cifras.json (`cifras`) y
    work/enemigos_turno.json (lo que paso en cada GIF: `gif`)."""
    import json
    cif = {int(k, 16): v for k, v in json.load(open(os.path.join(RAIZ, "work", "enemigos_cifras.json"))).items()}
    tur = {int(k, 16): v for k, v in json.load(open(os.path.join(RAIZ, "work", "enemigos_turno.json"))).items()}
    tb = tablas()
    for idioma, ruta, pre in (("en", "docs/THE-ENEMIES.md", ""), ("es", "docs/es/LOS-ENEMIGOS.md", "../")):
        t = TXT[idioma]
        out = [t["intro"]]
        for dk in (1, 2, 3):
            nums = [n for n in sorted(tb) if tb[n][0] == dk and n in cif and n in tur]
            out += ["## " + t["disco"] % dk, "", "| " + " | ".join(t["cols"]) + " |", "|" + "---|" * len(t["cols"])]
            for n in nums:
                e0, e1, g0, g1, balas = tur[n]
                que = t["turno"] % (e0, e1, g0, g1) if balas < 200 else t["sin_tiro"]
                out.append("| ![0x%02X](%simagenes/enemigos/enemigo_%02X.gif) | 0x%02X | %d | %d | %d | %d | %d | %s |" % (
                    n, pre, n, n, *cif[n], que))
            out.append("")
        with open(os.path.join(RAIZ, ruta), "w", encoding="utf-8", newline="\n") as f:
            f.write("\n".join(out))
        print(ruta)


if __name__ == "__main__":
    if sys.argv[1] == "pagina":
        pagina()
    if sys.argv[1] == "prueba":
        num = int(sys.argv[2], 16)
        ims, s = combate(num, int(sys.argv[3]) if len(sys.argv) > 3 else 400, 4)
        d = os.path.join(RAIZ, "work", "enem_%02X" % num)
        os.makedirs(d, exist_ok=True)
        for i, im in enumerate(ims):
            im.save(os.path.join(d, "f%04d.png" % i))
        print(len(ims), "C801", hex(s.mem[0xC801]), "C1A0", hex(s.mem[0xC1A0]))
    if sys.argv[1] == "gif":
        todos(sys.argv[2] if len(sys.argv) > 2 else os.path.join(RAIZ, "docs", "imagenes", "enemigos"))
