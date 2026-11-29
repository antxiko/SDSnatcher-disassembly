# El juego

**SD Snatcher** (Konami, 1990) es un RPG de acci&oacute;n para MSX2: tres disquetes de 720 KB, un disco de
partidas y un cartucho de sonido propio (un SCC+ con RAM, ver [Por dentro](POR-DENTRO.html)). Cuenta la historia
de Snatcher con los personajes en peque&ntilde;o: Gillian Seed, un Runner de la agencia JUNKER, recorre las zonas
de Neo Kobe y pelea con los Snatcher en combates por turnos.

Todos los GIF de esta web los ha jugado el propio juego, ejecutado desde los discos en `tools/sds_run.py`, a 60
cuadros por segundo.

## La presentaci&oacute;n

![La presentaci&oacute;n](../imagenes/juego/presentacion.gif)

Tras la apertura (en [Los textos](LOS-TEXTOS.html), traducida), Gillian dispara y sale el r&oacute;tulo.

## Andar por Neo Kobe

![Gillian andando](../imagenes/juego/andar.gif)

Gillian se mueve con los cursores por salas de bloques de 8 x 8 puntos; abajo, su ficha: nombre, nivel (LV),
dinero, vida (LIFE) y fuerza, defensa y velocidad (STR, DEF, SPD). Al pisar ciertos sitios el guion de la sala
saca un texto. Las zonas enteras est&aacute;n en [Los mapas](LOS-MAPAS.html).

## El combate

![Un turno de combate](../imagenes/enemigos/enemigo_01.gif)

En la pantalla de combate, cada turno se elige qu&eacute; hacer (ATTACK) y con
qu&eacute; arma de las tres casillas, y se lleva la **mira** sobre el enemigo con los cursores: cada pulsaci&oacute;n
la mueve 2 casillas (0x6C1A) y el disparo la fija (0x6C77). Sale el tiro, el informe de da&ntilde;os
(「テキ・ダメージ・リポート」, &laquo;informe de da&ntilde;os del enemigo&raquo;) y luego dispara el enemigo. En el GIF,
el enemigo 0x01 pierde 3 de vida con el tiro de Gillian, con el BLASTER. Las cuentas del combate
est&aacute;n en [El combate](EL-COMBATE.html), y todos los enemigos en [Los enemigos](LOS-ENEMIGOS.html).
