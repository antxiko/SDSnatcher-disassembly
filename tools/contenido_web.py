#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de SD Snatcher.

jekyll.py y make_web.py son la maquinaria y no llevan dentro el nombre de ningun juego: lo leen de aqui.

Cifras medidas sobre los listados (2026-11-29): MODULOS = tools/modulos.py; CODIGO = suma de code_bytes de
work/<m>.trace.json y DATOS = el resto de los bytes de los modulos (modulos.largo); RUTINAS, INSTRUCCIONES y
COMENTARIOS = tools/densidad.py sobre los 71 listados (suma de "de N" rutinas y de "N instrucciones, M
comentarios"); FLOJAS = suma de "N rutinas por debajo del 10 %". MUSICAS = MP3 de tools/musicas.py (99
sonidos de musica menos 4 silencios). SECTORES = 3 discos x 1.440.
"""

NOMBRE = "SD Snatcher"
EDITOR = "Konami"
ANIO = 1990
REPOSITORIO = "https://github.com/antxiko/SDSnatcher-disassembly"
SHA1 = ("18b949f6", "0d803312", "79235c7b")          # disk/SHA1SUMS (los .dmk de FERPECT)

SECTORES = 4320
MODULOS = 71
CODIGO = 87221
DATOS = 169834
RUTINAS = 5924
INSTRUCCIONES = 43013
COMENTARIOS = 28778
FLOJAS = 0
MUSICAS = 95


def mil(n, idioma):
    return f"{n:,}".replace(",", "." if idioma == "es" else ",")


def densidad(idioma):
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


SOPORTE = {"es": ("Los tres discos", "de los discos"), "en": ("The three disks", "disk")}

CIFRAS = {
    "es": [(mil(SECTORES, "es"), "sectores en tres discos, cada uno con su due&ntilde;o"),
           (str(MODULOS), "m&oacute;dulos de c&oacute;digo, reensamblados byte a byte"),
           (mil(CODIGO, "es"), "bytes de c&oacute;digo"),
           (mil(RUTINAS, "es"), "rutinas, ninguna sin explicar"),
           (str(MUSICAS), "m&uacute;sicas tocadas por su controlador y cotejadas con openMSX"),
           (densidad("es") + " %", "del listado comentado")],
    "en": [(mil(SECTORES, "en"), "sectors on three disks, each with its owner"),
           (str(MODULOS), "code modules, reassembled byte for byte"),
           (mil(CODIGO, "en"), "bytes of code"),
           (mil(RUTINAS, "en"), "routines, none left unexplained"),
           (str(MUSICAS), "tunes played by its driver and checked against openMSX"),
           (densidad("en") + "%", "of the listing commented")],
}

PIE_LEGAL = {
    "es": "<em>SD Snatcher</em> (SDスナッチャー) es un juego de Konami para MSX2, de 1990, en tres discos de 720 KB "
          "con un cartucho de sonido SCC+. Todos los derechos siguen siendo de sus titulares. Este trabajo es de "
          "preservaci&oacute;n, estudio y documentaci&oacute;n, y las im&aacute;genes de los discos no se "
          "distribuyen.",
    "en": "<em>SD Snatcher</em> (SDスナッチャー) is a 1990 Konami game for the MSX2, on three 720 KB disks with an "
          "SCC+ sound cartridge. All rights remain with their holders. This is preservation, study and "
          "documentation work, and the disk images are not distributed.",
}

PORTADA = {
    "es": dict(
        titulo="SD Snatcher - desensamblado comentado",
        claim="Un juego de rol de acci&oacute;n: Gillian Seed recorre Neo Kobe por zonas y pelea con los "
              "Snatchers en combates por turnos, apuntando a cada parte del enemigo. Tres discos que se piden "
              "unos a otros, una pista protegida en el primero y un cartucho de sonido SCC+ con RAM donde viven "
              "el controlador de sonido y la m&uacute;sica de cada zona.",
        ficha=["Konami - <b>(c) 1990</b>",
               "<b>3 discos</b> de 720 KB y cartucho de sonido <b>SCC+</b>",
               "<b>MSX2</b>", "Volcados <b>%s</b>" % " / ".join(SHA1)],
        aviso="<b>Aqu&iacute; no hay capturas.</b> Cada imagen sale de <b>ejecutar el juego</b> desde los discos "
              "en un Z80 y un V9938 escritos para esto (tools/sds_run.py), y cada m&uacute;sica de su propio "
              "controlador de sonido, cotejado con openMSX.",
    ),
    "en": dict(
        titulo="SD Snatcher - commented disassembly",
        claim="An action role-playing game: Gillian Seed travels Neo Kobe zone by zone and fights the Snatchers "
              "in turn-based battles, aiming at each part of the enemy. Three disks that ask for each other, a "
              "protected track on the first one and an SCC+ sound cartridge with RAM where the sound driver and "
              "the music of each zone live.",
        ficha=["Konami - <b>(c) 1990</b>",
               "<b>3 disks</b> of 720 KB and an <b>SCC+</b> sound cartridge",
               "<b>MSX2</b>", "Dumps <b>%s</b>" % " / ".join(SHA1)],
        aviso="<b>There are no screenshots here.</b> Every picture comes from <b>running the game</b> from the "
              "disks on a Z80 and a V9938 written for this (tools/sds_run.py), and every tune from its own sound "
              "driver, checked against openMSX.",
    ),
}

BLOQUES = {"es": ["El juego", "Curiosidades", "Por dentro"], "en": ["The game", "Curiosities", "Under the hood"]}

PAGINAS = [
    [("THE-GAME.html", "EL-JUEGO.html", "The game", "El juego",
      "what it is about and how it is played, in GIFs played by the game itself",
      "de qu&eacute; va y c&oacute;mo se juega, en GIF jugados por el propio juego"),
     ("THE-MAPS.html", "LOS-MAPAS.html", "The maps", "Los mapas",
      "every zone of Neo Kobe, painted from the disks with the blocks the engine loads",
      "todas las zonas de Neo Kobe, pintadas desde los discos con los bloques que carga el motor"),
     ("THE-ENEMIES.html", "LOS-ENEMIGOS.html", "The enemies", "Los enemigos",
      "every enemy and boss, animated by the combat code, with their figures",
      "cada enemigo y cada jefe, animados por el c&oacute;digo del combate, con sus cifras"),
     ("THE-COMBAT.html", "EL-COMBATE.html", "The combat", "El combate",
      "how a battle is worked out: levels, the floating-point interpreter and its curves",
      "c&oacute;mo se resuelve una pelea: los niveles, el int&eacute;rprete de coma flotante y sus curvas"),
     ("THE-ITEMS.html", "LOS-OBJETOS.html", "The items", "Los objetos",
      "guns, options, drugs and evidence, the shop and the armoury",
      "armas, opciones, drogas y pruebas, la tienda y la armer&iacute;a"),
     ("THE-MUSIC.html", "LA-MUSICA.html", "The music", "La m&uacute;sica",
      "every tune on the three disks, played by the game's own sound driver",
      "todas las m&uacute;sicas de los tres discos, tocadas por el propio controlador de sonido del juego"),
     ("THE-FACES.html", "LAS-CARAS.html", "The faces", "Las caras",
      "the faces of the people who speak, painted by the game with the line they go with",
      "las caras de quien habla, pintadas por el juego con la frase que acompa&ntilde;an"),
     ("THE-SCENES.html", "LAS-ESCENAS.html", "The scenes", "Las escenas",
      "the prologue, the scene on disk 3 and the ending, played by the game and translated",
      "el pr&oacute;logo, la escena del disco 3 y el final, jugados por el juego y traducidos"),
     ("THE-TEXTS.html", "LOS-TEXTOS.html", "The texts", "Los textos",
      "every line of every room script and the opening, with their translation into English and Spanish",
      "todas las frases de los guiones de todas las salas y la apertura, traducidas al ingl&eacute;s y al espa&ntilde;ol")],
    [("CURIOSITIES.html", "CURIOSIDADES.html", "Curiosities", "Curiosidades",
      "the copy protection, a rigged slot machine, and what is still not known",
      "la protecci&oacute;n anticopia, una tragaperras amañada y lo que a&uacute;n no se sabe")],
    [("UNDER-THE-HOOD.html", "POR-DENTRO.html", "Under the hood", "Por dentro",
      "rebuilding the three disks, the 71 modules, the sound cartridge, the scripts and the tools",
      "rehacer los tres discos, los 71 m&oacute;dulos, el cartucho de sonido, los guiones y las herramientas")],
]

VIEJAS = {}

LOGOTIPO = "titulo.png"
