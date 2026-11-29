# Por dentro

## Los discos

SD Snatcher son **tres discos de 720 KB** (80 pistas, dos caras, 9 sectores de 512 bytes: 1.440 sectores cada
uno) y un disco de partidas. Aqu&iacute; se parte de los volcados en formato DMK (con las pistas en bruto, para
que se vea la protecci&oacute;n): sha1 `18b949f6` / `0d803312` / `79235c7b`. Las im&aacute;genes no se
distribuyen.

- **El arranque**: el sector 0 del disco 1 no es un sector de MSX-DOS sino un cargador propio (lleva `NO.1` en
  0x1A). Lee la protecci&oacute;n (2 sectores en 0xC200), el n&uacute;cleo (15 sectores en 0x0200) y el programa
  del t&iacute;tulo (36 sectores en 0x2000), y salta all&iacute;. El juego pone su propia interrupci&oacute;n en
  0x38.
- **El directorio**: los sectores 1-6 son iguales en los tres discos. Del 1 al 4, 256 ficheros de 8 bytes
  (banderas, sector, cu&aacute;ntos, destino y descompresor). El 5, los **grupos** ("disco, ficheros..., 0xFF"):
  lo que se carga junto. El 6, la pareja de partes de cada sala (los dibujos de los kanji y los guiones). El
  mismo n&uacute;mero de fichero tiene contenido distinto en cada disco.
- **Los descompresores**: 1 los mapas (RLE de 128 x 128), 2 los gr&aacute;ficos (a la VRAM, con su cabecera de
  p&aacute;gina y fila), 3 los kanji de las salas y 6 las tablas de enemigos (a la VRAM 0x19E00).

## El cartucho de sonido

El juego necesita el cartucho de SD Snatcher: un **SCC+ con RAM y sin ROM**. El n&uacute;cleo pone sus bancos 8
a 11 en 0x4000-0xBFFF; en el 8 va el controlador de sonido (desde el sector 0x80 del disco 1), en el 9 y el 10 sus
datos y en el 11 la m&uacute;sica de la zona. En el 12 van los guiones de la sala; los acontecimientos (tienda,
armer&iacute;a, tragaperras...) se cargan en el 13 y se ejecutan en 0x6000, y la p&aacute;gina 1 del combate va en
el 14 y el 15.

## Los m&oacute;dulos

Todo lo que el juego ejecuta est&aacute; partido en **71 m&oacute;dulos** (tools/modulos.py): el arranque, la
protecci&oacute;n, el n&uacute;cleo, el t&iacute;tulo, el controlador de sonido, el motor y su carga, la partida, el combate y
su p&aacute;gina 1, los seis acontecimientos, las partidas guardadas, la carga del disco 3, los dos finales, las
26 salas con c&oacute;digo y las 25 tablas de enemigos. Cada m&oacute;dulo tiene su listado comentado en
`src/sds_NOMBRE.asm`, que reensambla a sus bytes exactos.

| | |
|---|---|
| Bytes en los m&oacute;dulos | 257.055 |
| De ellos, c&oacute;digo trazado | 87.221 |
| Rutinas | 5.924, ninguna con menos de un 10 % de comentarios |
| Instrucciones | 43.013 |
| Comentadas | 28.776 (66,9 %) |

## Reproducirlo

Con los tres `.dmk` en `disk/` (su sha1 est&aacute; en `disk/SHA1SUMS`; `make comprueba` lo verifica):

    make listado      # los sectores, el trazado y los 71 listados
    make verify       # cada listado se reensambla con pasmo y con ellos salen los tres .dmk enteros
    make test         # los tests: arranque, directorio, formatos, guiones, mapas, musica

`make verify` no solo compara los m&oacute;dulos: rehace **los tres discos enteros**, sector a sector desde los
listados y la pista en bruto (huecos, cabeceras y la pista protegida) desde la imagen, y comprueba que dan el
sha1 del volcado.

## Las herramientas

- **tools/sds_run.py**: un MSX2 escrito para esto (Z80, V9938, slots, el cartucho SCC+ con RAM y las llamadas al
  disco atrapadas) que ejecuta el juego desde los `.dmk`. De &eacute;l salen los mapas cotejados, los GIF y la
  m&uacute;sica.
- **tools/formatos.py** y **tools/guiones.py**: los formatos de datos, cada uno con su decodificador y su test:
  gr&aacute;ficos, mapas, salas, tablas de enemigos, guiones y textos, curvas del combate y la tabla de premios de
  la tragaperras.
- **tools/musicas.py**: la m&uacute;sica tocada por el controlador del juego y sintetizada a MP3; cotejada con
  openMSX con tools/omsx_musica.tcl.
- Los generadores de la web: tools/mapas_web.py, enemigos_web.py, combate_web.py, objetos_web.py y musica_web.py.
