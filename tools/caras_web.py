#!/usr/bin/env python3
"""LAS CARAS: los cuadros de cada sala (la lista de (0xAE10) del fichero de sala), PINTADOS POR EL JUEGO.

Quien las pone: el guion, con la orden `codigo 0x021B N` (motor 0x021B -> 0x31A7: A = la variable 0xC090, el
argumento, y jp 0x8021 = partida 0x9C2A cuadro_sala: pone el cuadro N; N = 0 lo quita). Detras va la frase de quien
habla. Como se pintan aqui: tools/sds_run.py entra en el area (tools/fotos_zonas.py: como una salida de sala) y se
llama a 0x8021 con A = N al empezar un cuadro (una llamada metida en la pila, que vuelve a donde estaba); 90 cuadros
despues se recorta lo que ha cambiado en la pantalla.

  python tools/caras_web.py usos            (area, N, frase) de todos los guiones
  python tools/caras_web.py pinta DIR       DIR/cara_aNN_MM.png y DIR/caras.json
  python tools/caras_web.py pagina [DIR]    docs/THE-FACES.md y docs/es/LAS-CARAS.md (imagenes a docs/imagenes/caras)
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import donde_combate as DC              # noqa: E402
import fotos_zonas as FZ                # noqa: E402
import guiones as G                     # noqa: E402

PON_CUADRO = 0x021B                     # motor: A = (0xC090) y jp 0x8021 (partida cuadro_sala)
CUADRO_SALA = 0x8021


def area_de_guion():
    """{sala del guion: area}: la sala n es el guion del area n; las demas (0x20-0x2A) las pide la orden 0x34
    (sala) desde el guion de un area."""
    areas = set(DC.areas())
    out = {g: g for g in G.salas() if g in areas}
    for a, g in G.repetidas().items():          # el area 0x12 lee el guion de la 0x10 (la misma pareja)
        if a in areas:
            out.setdefault(g, a)
    for g in G.salas():
        if g in out:
            continue
        for p in sorted(out):
            m = G.memoria(p)
            for t in set(G.tabla(p)):
                tk = G.tokens(m, t)
                if any(k == "O" and v == 0x34 and i + 1 < len(tk) and tk[i + 1][2] & 0xFF == g
                       for i, (a, k, v) in enumerate(tk)):
                    out[g] = out[p]
    return out


def grupo_de(m, p):
    """(disco, [ficheros]) del grupo de la orden 0x35 (puntero a "disco, ficheros..., 0xFF" en el guion)."""
    fl = []
    i = p + 1
    while m[i] != 0xFF:
        fl.append(m[i])
        i += 1
    return m[p], fl


def usos():
    """[(area, N, sala del guion, puntero de la primera frase que va detras, grupos cargados antes)]: los grupos son
    los de las ordenes 0x35 (carga_grupo) que el mismo guion lleva antes de poner la cara."""
    ag = area_de_guion()
    out = []
    for g in G.salas():
        if g == G.COMUN or g not in ag:
            continue
        m = G.memoria(g)
        for t in sorted(set(G.tabla(g))):
            tk = G.tokens(m, t)
            grupos = []
            for i, (a, k, v) in enumerate(tk):
                if k == "O" and v == 0x35 and i + 1 < len(tk):
                    grupos.append(grupo_de(m, tk[i + 1][2]))
                if k == "O" and v == 0x31 and i + 2 < len(tk) and tk[i + 1][2] == PON_CUADRO:
                    n = tk[i + 2][2] & 0xFF
                    if n == 0:
                        continue
                    frase = next((tk[j + 1][2] for j in range(i + 3, min(i + 40, len(tk) - 1))
                                  if tk[j][1] == "O" and tk[j][2] == 0x30), None)
                    if not any(u[:4] == (ag[g], n, g, frase) for u in out):
                        out.append((ag[g], n, g, frase, list(grupos)))
    return out


def llama(s, donde, a):
    """Mete una llamada a `donde` con A en la pila; vuelve a donde estaba el Z80. Antes se deja correr hasta que
    las interrupciones esten abiertas y fuera de la rutina de interrupcion (la rutina llamada espera cuadros: con
    la interrupcion cerrada no volveria nunca)."""
    for _ in range(2_000_000):
        if s.iff and s.pc >= 0x4000 and s.slot[2] == 3 and s.mem[donde] == 0xC3:   # la partida en la pagina 2
            break
        s._paso()
    s.sp = (s.sp - 2) & 0xFFFF
    s.mem[s.sp], s.mem[s.sp + 1] = s.pc & 0xFF, s.pc >> 8
    s.pc = donde
    s.a = a


CODIGO_CUADRO = range(0x9C2A, 0x9D47)     # partida: cuadro_sala .. ventana_datos


def _ejecuta(area, n, cargas, cuadros=90):
    """Entra en el area, carga en la VRAM los ficheros `cargas` [(disco, fichero)] y pone el cuadro n. Devuelve
    (imagen, caja, fuentes): fuentes = los origenes (pagina 2 o 3, y >= 512) de las copias que lo llevan a la
    pantalla, lanzadas por la ventana que se abre (motor 0x28EE, desde una tarea de la interrupcion) o por
    pieza_copia (partida 0x9D0E); la caja es su union en esa pagina de la VRAM."""
    import enemigos_web as E
    sd = FZ.sala_de_area(area)
    e = FZ.salidas(FZ.M.fichero(*sd))[0][0]
    s = FZ.entra(area, e)
    for dk, k in cargas:
        try:
            E.carga_fichero(s, dk or 1, k)
        except Exception:                        # noqa: BLE001  (ficheros que no son graficos)
            pass
    rects, fuentes = [], []
    orig = s.vdp.orden

    def orden(v):
        r = s.vdp.r
        sx, sy = r[32] | (r[33] & 1) << 8, r[34] | (r[35] & 3) << 8
        dx, dy = r[36] | (r[37] & 1) << 8, r[38] | (r[39] & 3) << 8
        nx, ny = r[40] | (r[41] & 1) << 8, r[42] | (r[43] & 3) << 8
        pila = [s.mem[(s.sp + 2 * i) & 0xFFFF] | s.mem[(s.sp + 2 * i + 1) & 0xFFFF] << 8 for i in range(4)]
        suya = any(0x28EE <= q < 0x2B00 or 0x9D0E <= q < 0x9D24 for q in pila)
        if v >> 4 in (0x9, 0xD) and sy >= 512 and dy < 512 and suya:
            rects.append((dx, dy & 255, dx + max(nx, 1), (dy & 255) + max(ny, 1)))
            fuentes.append((sx, sy, max(nx, 1), max(ny, 1)))
        return orig(v)
    s.vdp.orden = orden
    llama(s, CUADRO_SALA, n)
    # la cara montada: los origenes de las copias (pagina 2 o 3), recortados de la VRAM en el cuadro en que empieza
    # a copiarse a la pantalla (luego la partida puede reutilizar esa zona)
    mejor, pag = None, None
    for _ in range(cuadros):
        s.cuadro(1)
        if fuentes and mejor is None:
            pag = min(f[1] for f in fuentes) // 256
            mejor = s.vdp.pagina(pag, 256).convert("RGB")
    caja = None
    if fuentes:
        caja = (min(f[0] for f in fuentes), min(f[1] for f in fuentes) - 256 * pag,
                max(f[0] + f[2] for f in fuentes), max(f[1] + f[3] for f in fuentes) - 256 * pag)
    s.vdp.orden = orig
    return (mejor.crop(caja) if caja else None), caja, fuentes


def _cubre(dk, k, fuentes):
    """Parte (0-1) de los bytes de VRAM de las fuentes que escribe el grafico (dk, k)."""
    import enemigos_web as E
    import formatos as F
    f, b = E.fichero(dk, k)
    if f[4] != 2 or b[0] != 0x80:
        return 0
    vram = F.grafico(b)[2]
    pedidos = {(sy + y) * 128 + (sx + x) // 2 for sx, sy, nx, ny in fuentes for y in range(ny) for x in range(0, nx, 2)}
    return sum(1 for a in pedidos if a in vram or (a | 0x10000) in vram) / max(1, len(pedidos))


def grupos_de_guiones(area):
    """Todos los grupos (orden 0x35) de los guiones que corren en el area (los de la sala y los que pide su orden
    0x34), en cualquier rama: candidatos para lo que el juego tiene cargado cuando se pone una cara."""
    ag = area_de_guion()
    out = []
    for g, a in ag.items():
        if a != area:
            continue
        m = G.memoria(g)
        for t in sorted(set(G.tabla(g))):
            tk = G.tokens(m, t)
            for i, (d, k, v) in enumerate(tk):
                if k == "O" and v == 0x35 and i + 1 < len(tk):
                    gr = grupo_de(m, tk[i + 1][2])
                    if gr not in out:
                        out.append(gr)
    return out


def _bloque(fuentes):
    """La caja del bloque mas grande de copias de una linea seguidas con el mismo x y ancho (la ventana que se abre
    linea a linea); si no hay, la union de todo."""
    grupos = {}
    for sx, sy, nx, ny in sorted(set(fuentes), key=lambda f: (f[0], f[2], f[1])):
        grupos.setdefault((sx, nx), []).append((sy, ny))
    mejor = None
    for (sx, nx), ys in grupos.items():
        ys.sort()
        tramo = [ys[0]]
        for y in ys[1:]:
            if y[0] <= tramo[-1][0] + tramo[-1][1]:
                tramo.append(y)
            else:
                if mejor is None or len(tramo) * nx > mejor[0]:
                    mejor = (len(tramo) * nx, (sx, tramo[0][0], sx + nx, tramo[-1][0] + tramo[-1][1]))
                tramo = [y]
        if mejor is None or len(tramo) * nx > mejor[0]:
            mejor = (len(tramo) * nx, (sx, tramo[0][0], sx + nx, tramo[-1][0] + tramo[-1][1]))
    return mejor[1] if mejor and mejor[0] > 64 else None


def pinta(area, n, grupos=(), cuadros=90):
    """(imagen recortada, caja, ficheros cargados a mano) del cuadro n del area. Primero con los grupos del guion; si
    el dibujo de origen no lo trae la lista del area (la que ha cargado el juego al entrar), se busca, entre las
    listas de parte del area (partida 0xA42A) y todos los grupos de sus guiones, el que escribe en ese sitio de la
    VRAM, y se vuelve a pintar con el."""
    im, caja, fuentes = _ejecuta(area, n, [], cuadros)
    pinta.fuentes = fuentes
    if not fuentes:
        return im, caja, []
    bl = _bloque(fuentes)
    fu = [(bl[0], bl[1], bl[2] - bl[0], bl[3] - bl[1])] if bl else fuentes
    dk, fl = DC.areas()[area]
    if any(_cubre(dk, k, fu) > 0.9 for k in fl):
        return _recorta(im, bl, caja), caja, []
    # 1) las listas de parte del area, 2) los grupos que el guion carga antes de la cara, 3) los demas de sus guiones
    sala = FZ.sala_de_area(area)
    ps = DC.partes_lista()
    candidatos = [ps[g] for g in sorted({g for j, g, c, pal in DC.modos_sala(FZ.M.fichero(*sala)) if g})]
    candidatos += list(reversed(list(grupos))) + grupos_de_guiones(area)
    # entre los que escriben esa zona, antes los que traen su paleta en el grafico (los de caras la traen, los de
    # enemigos no: d1:02, d1:03, d1:22, d1:B7, d2:B4...)
    def nota(c):
        cdk, cfl = c
        return max(((_cubre(cdk or dk, k, fu) > 0.9) * (1 + _con_paleta(cdk or dk, k)) for k in cfl), default=0)
    candidatos = sorted(candidatos, key=lambda c: -nota(c))
    for cdk, cfl in candidatos:
        if nota((cdk, cfl)):
            extra = [(cdk or dk, k) for k in cfl]
            im, caja, fuentes = _ejecuta(area, n, extra, cuadros)
            bl = _bloque(fuentes) if fuentes else None
            return _recorta(im, bl, caja), caja, extra
    return _recorta(im, bl, caja), caja, []


def _con_paleta(dk, k):
    import enemigos_web as E
    import formatos as F
    f, b = E.fichero(dk, k)
    if f[4] != 2 or b[0] != 0x80:
        return 0
    return 1 if F.grafico(b)[3] else 0


def _recorta(im, bl, caja):
    """im ya viene recortada con `caja` (la union); con el bloque de la ventana, se recorta a el."""
    if im is None or not bl or not caja:
        return im
    pag = caja[1] // 256 if caja[1] >= 256 else 0
    x0, y0 = bl[0] - caja[0], (bl[1] % 256) - caja[1]
    return im.crop((x0, y0, x0 + bl[2] - bl[0], y0 + bl[3] - bl[1]))


def main(dirsal):
    os.makedirs(dirsal, exist_ok=True)
    hechos = {}
    for area, n, g, frase, grupos in usos():
        clave = "a%02X_%02d" % (area, n)
        if clave in hechos:
            hechos[clave]["frases"].append([g, frase])
            continue
        im, caja, cargas = pinta(area, n, grupos)
        if im is None:
            print(clave, "no cambia nada", flush=True)
            continue
        im.save(os.path.join(dirsal, "cara_%s.png" % clave))
        hechos[clave] = dict(area=area, n=n, caja=caja, frases=[[g, frase]], cargas=cargas,
                             fuentes=sorted(set(map(tuple, getattr(pinta, "fuentes", [])))))
        print(clave, caja, "sala", "%02X" % g, "frase %04X" % frase if frase else "-", flush=True)
        with open(os.path.join(dirsal, "caras.json"), "w") as f:
            json.dump(hechos, f, indent=0)
    return 0


# Quien es cada cara: por la frase que va detras (el personaje se presenta o habla de si mismo); no hay nombres en
# los datos del cuadro.
QUIEN = {
    "a03_01": ("Jeff (Jeffrey Tonegawa)", "Jeff (Jeffrey Tonegawa)"), "a03_09": ("Jeff", "Jeff"),
    "a03_02": ("Mika Slayton", "Mika Slayton"), "a03_10": ("Mika Slayton", "Mika Slayton"),
    "a03_03": ("Benson Cunningham", "Benson Cunningham"), "a03_11": ("Benson Cunningham", "Benson Cunningham"),
    "a03_04": ("Jamie", "Jamie"), "a03_12": ("Jamie", "Jamie"),
    "a03_05": ("Harry Benson", "Harry Benson"), "a03_13": ("Harry Benson", "Harry Benson"),
    "a03_06": ("Robin, the clinic robot", "Robin, el robot de la cl&iacute;nica"),
    "a03_14": ("Robin, the clinic robot", "Robin, el robot de la cl&iacute;nica"),
    "a03_07": ("the Petit Metal", "el Petit Metal"), "a03_08": ("Jean-Jack Gibson", "Jean-Jack Gibson"),
    "a04_01": ("Catherine Gibson", "Catherine Gibson"), "a06_01": ("Napoleon", "Napole&oacute;n"),
    "a07_01": ("Random Hajile, in the shadows", "Random Hajile, en la sombra"),
    "a07_02": ("Random Hajile", "Random Hajile"),
    "a09_01": ("Chin Shuuhou, between two Snatcher skeletons", "Chin Shuuhou, entre dos esqueletos de Snatcher"),
    "a0D_01": ("Benson Cunningham, a Snatcher", "Benson Cunningham, ya Snatcher"),
    "a0D_02": ("the fake Jamie", "la Jamie falsa"), "a11_01": ("Gillian Seed", "Gillian Seed"),
    "a11_02": ("Petrovich Madnar", "Petrovich Madnar"),
    "a11_03": ("the map of Moscow: the Kremlin", "el mapa de Mosc&uacute;: el Kremlin"),
    "a17_01": ("Little John, Gibson's navigator", "Little John, el navegador de Gibson"),
    "a18_01": ("Rob Clampton and Lisa", "Rob Clampton y Lisa"),
    # los cinco que dependen de lo cargado antes: jugados enteros por tools/caras_evento.py
    "a02_01": ("Jean-Jack Gibson, dead", "Jean-Jack Gibson, muerto"),
    "a03_15": ("Harry Benson, wounded", "Harry Benson, herido"),
    "a03_16": ("Mika Slayton, wounded", "Mika Slayton, herida"),
    "a08_01": ("Random Hajile", "Random Hajile"),
    "a11_04": ("the map of Sid Garden, laid over Moscow's", "el mapa de Sid Garden, encima del de Mosc&uacute;"),
}
FUERA = {}           # los que se dejan sin publicar (con el porque); hoy ninguno

TXT_CARAS = {
    "es": dict(intro="""# Las caras

Cuando alguien habla, el juego abre una ventana con su cara. La pone el guion de la sala con la orden `codigo 0x021B N`
(motor 0x021B: A = el argumento y salta a partida 0x8021 = 0x9C2A `cuadro_sala`, que pone el cuadro N de la lista
de la sala, el puntero en +0x10 del fichero de sala; N = 0 lo quita). Cada cuadro son piezas (destino, tama&ntilde;o,
origen y p&aacute;gina, 7 bytes): la cara se monta en la p&aacute;gina 2 o 3 de la VRAM y una tarea de la
interrupci&oacute;n la abre en la pantalla l&iacute;nea a l&iacute;nea (motor 0x28EE); las otras piezas son los ojos y
la boca, que se cambian mientras sale el texto (partida 0x8024).

Estas caras las **pinta el propio juego** (`tools/caras_web.py`): el juego corriendo en `tools/sds_run.py` se lleva al
&aacute;rea (como una salida de sala), se llama a 0x8021 con cada N que usan los guiones y se recorta la cara de donde
la monta, en la VRAM. Si el dibujo no lo trae la lista del &aacute;rea, se carga el de la lista de parte o del grupo
del guion que lo escribe en ese sitio, y entre varios, el que trae su paleta en el gr&aacute;fico (los de caras la
traen; los de enemigos no). Qui&eacute;n es cada uno sale de la frase que va detr&aacute;s. Las que son iguales en
varias salas van juntas.
""", cols="|  | Qui&eacute;n | &Aacute;rea / cuadro | Frase que acompa&ntilde;a |", fuera="""
**Cinco cuadros, con la escena entera.** El 1 del &aacute;rea 0x02, el 15 y el 16 de la 0x03, el 1 de la 0x08 y el 4
de la 0x11 dependen de lo que el juego ha cargado antes, y llamar a 0x8021 al entrar en el &aacute;rea da otra cosa
(el dibujo de los enemigos, o medias caras). Para ellos, `tools/caras_evento.py` juega la escena como el juego: pone
las banderas que pide el guion, entra en el &aacute;rea (su guion de entrada hace sus cargas), pasa los guiones
que van antes (el cad&aacute;ver de Gibson, 160 x 96, lo carga el de la puerta: el fichero 112 del disco 1) y lanza
el del evento por el int&eacute;rprete del juego (motor 0x11C3 `llama_lejos`, con el caso en 0xCE00), con el espacio
pulsado para que corra el texto. Cada cuadro se recorta de donde lo copia el juego a la pantalla.
"""),
    "en": dict(intro="""# The faces

When someone speaks, the game opens a window with their face. The room script puts it there with the order
`codigo 0x021B N` (motor 0x021B: A = the argument, then a jump to partida 0x8021 = 0x9C2A `cuadro_sala`, which puts up
picture N from the room's list, pointer at +0x10 of the room file; N = 0 takes it away). Every picture is made of
pieces (destination, size, source and page, 7 bytes): the face is put together on page 2 or 3 of the VRAM and an
interrupt task opens it on the screen line by line (motor 0x28EE); the other pieces are the eyes and the mouth,
swapped while the text comes out (partida 0x8024).

These faces are **drawn by the game itself** (`tools/caras_web.py`): the game running in `tools/sds_run.py` is taken
to the area (as a room exit does), 0x8021 is called with every N the scripts use, and the face is cropped from where
it is put together, in the VRAM. If the area's list does not bring the picture, the one from the part list or script
group that writes it at that spot is loaded, and among several, the one that carries its palette in the graphic
(face graphics do; enemy graphics don't). Who each one is comes from the line that follows. The ones that are the
same in several rooms go together.
""", cols="|  | Who | Area / picture | Line it goes with |", fuera="""
**Five pictures, with the whole scene.** Picture 1 of area 0x02, 15 and 16 of 0x03, 1 of 0x08 and 4 of 0x11 depend
on what the game has loaded before, and calling 0x8021 on entering the area gives something else (the enemy graphic,
or half faces). For them, `tools/caras_evento.py` plays the scene as the game does: it sets the flags the script
asks for, enters the area (its entry script does its loading), runs the scripts that come before (Gibson's body,
160 x 96, is loaded by the door's: file 112 of disk 1) and starts the event's script through the game's own
interpreter (motor 0x11C3 `llama_lejos`, with the case in 0xCE00), with the space bar pressed so the text runs on.
Each picture is cropped from where the game copies it to the screen.
"""),
}


def pagina(dirfotos):
    """docs/THE-FACES.md y docs/es/LAS-CARAS.md con las caras de `pinta` (las iguales juntas)."""
    import hashlib
    import html
    import textos_web as T
    import caras_evento as EV
    j = json.load(open(os.path.join(dirfotos, "caras.json")))
    fotos = {k: os.path.join(dirfotos, "cara_%s.png" % k) for k in j}
    for k, (sala, frase) in EV.FRASE.items():               # los jugados enteros (tools/caras_evento.py)
        j[k] = dict(area=int(k[1:3], 16), n=int(k[4:]), frases=[[sala, frase]])
        fotos[k] = EV.imagen(k)
    tr = T.traducciones()
    orig = T.originales()
    dest = os.path.join(RAIZ, "docs", "imagenes", "caras")
    os.makedirs(dest, exist_ok=True)
    grupos = {}
    for k in sorted(j):
        if k in FUERA or k not in QUIEN:
            continue
        h = hashlib.sha1(open(fotos[k], "rb").read()).hexdigest()
        grupos.setdefault(h, []).append(k)
    for h, ks in grupos.items():
        from PIL import Image
        im = Image.open(fotos[ks[0]])
        im.resize((im.width * 2, im.height * 2), Image.NEAREST).save(os.path.join(dest, "cara_%s.png" % ks[0]))
    for idioma, ruta, pre in (("en", "docs/THE-FACES.md", ""), ("es", "docs/es/LAS-CARAS.md", "../")):
        x = TXT_CARAS[idioma]
        out = [x["intro"], x["cols"], "|---|---|---|---|"]
        for h, ks in sorted(grupos.items(), key=lambda kv: kv[1][0]):
            k = ks[0]
            quien = QUIEN[k][0 if idioma == "en" else 1]
            donde = ", ".join("0x%02X / %d" % (j[c]["area"], j[c]["n"]) for c in ks)
            con_texto = [(g, f) for c in ks for g, f in j[c]["frases"] if f and dict(orig.get(g, [])).get(f)]
            g, f = con_texto[0] if con_texto else j[k]["frases"][0]
            frase = ""
            if f:
                o = dict(orig.get(g, [])).get(f, "")
                t = tr.get((g, f), ("", ""))[0 if idioma == "en" else 1]
                frase = "%s<br>%s" % (html.escape(o[:70] + ("..." if len(o) > 70 else ""), quote=False),
                                      html.escape(t[:90] + ("..." if len(t) > 90 else ""), quote=False))
            out.append("| ![%s](%simagenes/caras/cara_%s.png) | %s | %s | %s |" % (
                quien, pre, k, quien, donde, frase.replace("|", "&#124;")))
        out.append(x["fuera"])                     # los cinco jugados enteros
        with open(os.path.join(RAIZ, ruta), "w", encoding="utf-8", newline="\n") as fh:
            fh.write("\n".join(out) + "\n")
        print(ruta, len(grupos))
    return 0


if __name__ == "__main__":
    if sys.argv[1] == "usos":
        for u in usos():
            print("area %02X cuadro %d  guion %02X  frase %s" % (u[0], u[1], u[2], "%04X" % u[3] if u[3] else "-"))
    elif sys.argv[1] == "pinta":
        sys.exit(main(sys.argv[2]))
    elif sys.argv[1] == "pagina":
        sys.exit(pagina(sys.argv[2] if len(sys.argv) > 2 else os.path.join(RAIZ, "work", "paso8", "caras")))
