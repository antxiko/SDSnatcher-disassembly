# La m&uacute;sica

SD Snatcher toca la m&uacute;sica con **su propio controlador de sonido, guardado en la RAM del cartucho SCC+**:
el juego carga el controlador en el banco 8 (desde el sector 0x80 del disco 1) y sus datos en los bancos 9 y 10
(sectores 0x8E y 0x9E). La tabla 0x6631 del banco 9 tiene una entrada por sonido (0x00-0xAF): el tipo (0x10 y
0x30 son efectos de uno y dos canales; 0xCF, m&uacute;sica de 6 canales -los 2 primeros del PSG y los 4 del
SCC-; 0xFF, de 8), la prioridad y d&oacute;nde empieza cada canal. Hay **99 sonidos de m&uacute;sica**:
4 son silencios (todos los canales en el mismo sitio: paran la m&uacute;sica) y los dem&aacute;s suenan.

Los canales de 78 de ellas no est&aacute;n en los bancos 9-10 sino en el **banco 11**, donde cada zona
carga **su fichero de m&uacute;sica** (8 KB): el guion de la sala lo pide con su orden 0x35 (cargar un grupo de
ficheros). Cada m&uacute;sica se casa con su fichero por una se&ntilde;al que no falla: en el fichero bueno
**todos sus canales empiezan con una orden** del controlador (un byte 0xE0 o mayor) y los que se repiten acaban
con un salto (0xFD) a su propio comienzo; con eso cada una tiene un solo candidato entre los 41 contenidos que
pueden ir al banco 11. Los guiones lo confirman: en los 75 casos en que un guion carga un fichero y luego
pide una m&uacute;sica de ese banco, es la casada. Tres de esos ficheros no vienen en el directorio del disco:
el n&uacute;cleo los lee por n&uacute;mero de sector (0x480, 0x470 y 0x130), y en el 0x480 est&aacute;n las de
la presentaci&oacute;n.

Aqu&iacute; suenan **ejecutando el controlador del juego** cuadro a cuadro (tools/musicas.py, sobre
tools/sds_run.py), y lo que escribe en el PSG y en el SCC+ se sintetiza a MP3. **Las 95 que suenan
est&aacute;n cotejadas con openMSX**: con el disco 1 y el cartucho de SD Snatcher emulado, cada una dio las
mismas escrituras, cuadro a cuadro, durante 300 cuadros o hasta callarse (tools/omsx_musica.tcl y
tools/coteja_musica.py).

Muchos n&uacute;meros son **la misma pieza**: cada fichero de zona lleva su propia copia de las piezas
comunes, as&iacute; que la m&uacute;sica de los jefes es la 0x1D, la 0x3C, la 0x47 o la 0x4F seg&uacute;n
qu&eacute; fichero est&eacute; puesto. Abajo van juntas: **70 piezas distintas**. La vuelta se mide con
el estado entero de los canales; los MP3 que vuelven dan la vuelta y 8 s m&aacute;s con fundido. En las que
tienen canales con periodos distintos (la 0x28: 1.650 y 1.680 cuadros) el conjunto no se repite nunca: el MP3
llega al final del primer ciclo del canal m&aacute;s largo, o a 3 minutos.

| Pieza | Fichero | D&oacute;nde suena | Duraci&oacute;n | Escuchar |
|---|---|---|---|---|
| 0x04 | d1 s480 | la presentaci&oacute;n (texto en ventana) (titulo:31BF) | 1:47 de entrada y 0:43 de bucle | <audio controls preload="none" src="../musica/m_04.mp3"></audio> |
| 0x05 | d1 s480 | la presentaci&oacute;n (escena 5) (titulo:32B6) | 1:28 y acaba | <audio controls preload="none" src="../musica/m_05.mp3"></audio> |
| 0x06 | d1 s480 | la presentaci&oacute;n (primera escena) (titulo:2C29) | 0:41 de entrada y 3:22 de bucle | <audio controls preload="none" src="../musica/m_06.mp3"></audio> |
| 0x07 | d1 6B | guiones de las salas 03 24 | 0:34 de entrada y 0:45 de bucle | <audio controls preload="none" src="../musica/m_07.mp3"></audio> |
| 0x08 | d1 6B | guiones de las salas 20 21 22 25 | 0:15 de entrada y 0:45 de bucle | <audio controls preload="none" src="../musica/m_08.mp3"></audio> |
| 0x09 | d1 6B | sin localizar | 0:36 de entrada y 0:50 de bucle | <audio controls preload="none" src="../musica/m_09.mp3"></audio> |
| 0x0A | d1 6A | guiones de las salas 00 01 17 | 0:47 de entrada y 0:48 de bucle | <audio controls preload="none" src="../musica/m_0A.mp3"></audio> |
| 0x0B, 0x3D, 0x4E | d1 6A, d2 6A, d2 7D | guiones de las salas 00 01 07 09 28 | 0:38 de entrada y 0:38 de bucle | <audio controls preload="none" src="../musica/m_0B.mp3"></audio> |
| 0x0C | d1 6A | guiones de las salas 00 01 05 0C 17 | 0:46 de entrada y 1:00 de bucle | <audio controls preload="none" src="../musica/m_0C.mp3"></audio> |
| 0x0D, 0x4D | d1 6A, d2 7D | guiones de las salas 00 01 07 27 28 | 0:30 de entrada y 0:45 de bucle | <audio controls preload="none" src="../musica/m_0D.mp3"></audio> |
| 0x0E | bancos 9-10 | guiones de las salas 01 02 03 04 0A 0E 14 17 18 26 | 0:26 de entrada y 0:26 de bucle | <audio controls preload="none" src="../musica/m_0E.mp3"></audio> |
| 0x0F, 0x43 | d1 6C, d2 6C | guiones de las salas 02 0A 17 26 | 0:20 de entrada y 0:26 de bucle | <audio controls preload="none" src="../musica/m_0F.mp3"></audio> |
| 0x10, 0x40 | d1 6B, d1 6C | guiones de las salas 01 02 17 23 26 | 0:32 de entrada y 0:34 de bucle | <audio controls preload="none" src="../musica/m_10.mp3"></audio> |
| 0x11 | d2 6A | guiones de las salas 07 09 | 0:28 de entrada y 0:28 de bucle | <audio controls preload="none" src="../musica/m_11.mp3"></audio> |
| 0x12 | d2 6A | guiones de las salas 07 09 | 0:28 de entrada y 0:23 de bucle | <audio controls preload="none" src="../musica/m_12.mp3"></audio> |
| 0x13 | d1 6D | guion de la sala 04 | 3:00: los canales no vuelven a la vez | <audio controls preload="none" src="../musica/m_13.mp3"></audio> |
| 0x14 | d1 6D | guion de la sala 04 | 0:18 de entrada y 0:24 de bucle | <audio controls preload="none" src="../musica/m_14.mp3"></audio> |
| 0x15 | d2 7D | guion de la sala 05 | 0:22 de entrada y 0:42 de bucle | <audio controls preload="none" src="../musica/m_15.mp3"></audio> |
| 0x17 | d2 6F | guion de la sala 06 | 0:37 de entrada y 0:38 de bucle | <audio controls preload="none" src="../musica/m_17.mp3"></audio> |
| 0x18 | d2 6D | guiones de las salas 07 08 | 0:11 de entrada y 0:34 de bucle | <audio controls preload="none" src="../musica/m_18.mp3"></audio> |
| 0x19 | d3 86 | sin localizar | 0:35 de entrada y 0:45 de bucle | <audio controls preload="none" src="../musica/m_19.mp3"></audio> |
| 0x1A, 0x3B | d1 6D, d2 6D | guiones de las salas 08 0C 0D 27 28 | 8,6 s de entrada y 0:34 de bucle | <audio controls preload="none" src="../musica/m_1A.mp3"></audio> |
| 0x1B | bancos 9-10 | guion de la sala 10; combate (los enemigos que no est&aacute;n en la lista) | 4,8 s de entrada y 0:26 de bucle | <audio controls preload="none" src="../musica/m_1B.mp3"></audio> |
| 0x1C | bancos 9-10 | guiones de las salas 0F 10 15; combate (enemigos 0x35, 0x09, 0x0A, 0x12, 0x28, 0x13, 0x33, 0x29, 0x2A, 0x2B, 0x2C, 0x2E, 0x2F, 0x30, 0x3E, 0x27, 0x32, 0x42, 0x43) | 0:25 de entrada y 0:22 de bucle | <audio controls preload="none" src="../musica/m_1C.mp3"></audio> |
| 0x1D, 0x3C, 0x47, 0x4F | d3 6E, d3 85, d3 86, d3 88 | combate (enemigos 0x45) | 0:19 de entrada y 0:25 de bucle | <audio controls preload="none" src="../musica/m_1D.mp3"></audio> |
| 0x1F | d1 6B | guion de la sala 00 | 3:00: los canales no vuelven a la vez | <audio controls preload="none" src="../musica/m_1F.mp3"></audio> |
| 0x20 | d2 6D | guiones de las salas 0E 18 | 0:43 de entrada y 0:53 de bucle | <audio controls preload="none" src="../musica/m_20.mp3"></audio> |
| 0x21 | d2 82 | guiones de las salas 18 2A | 0:25 de entrada y 0:34 de bucle | <audio controls preload="none" src="../musica/m_21.mp3"></audio> |
| 0x22 | d1 6D | guion de la sala 0B | 0:35 de entrada y 0:45 de bucle | <audio controls preload="none" src="../musica/m_22.mp3"></audio> |
| 0x23, 0x42, 0x44, 0x45 | d1 6D, d2 6A, d2 6D, d2 82 | guiones de las salas 07 09 0D 18 | 0:20 de entrada y 0:19 de bucle | <audio controls preload="none" src="../musica/m_23.mp3"></audio> |
| 0x24 | d3 83 | guiones de las salas 10 19 | 0:29 de entrada y 0:26 de bucle | <audio controls preload="none" src="../musica/m_24.mp3"></audio> |
| 0x25 | d3 83 | guion de la sala 0F | 0:43 de entrada y 0:22 de bucle | <audio controls preload="none" src="../musica/m_25.mp3"></audio> |
| 0x26 | d1 6B | guiones de las salas 20 26 | 0:22 de entrada y 0:43 de bucle | <audio controls preload="none" src="../musica/m_26.mp3"></audio> |
| 0x27 | d3 87 | la escena con conversaci&oacute;n del final_a (final_a:2354) | 0:59 de entrada y 1:46 de bucle | <audio controls preload="none" src="../musica/m_27.mp3"></audio> |
| 0x28 | d3 84 | guion de la sala 14 | 0:47: los canales no vuelven a la vez | <audio controls preload="none" src="../musica/m_28.mp3"></audio> |
| 0x29, 0x41 | d2 7D, d3 85 | guiones de las salas 07 09 0A | 0:31 de entrada y 1:00 de bucle | <audio controls preload="none" src="../musica/m_29.mp3"></audio> |
| 0x2A | d3 88 | guiones de las salas 13 15 1A | 0:37 de entrada y 0:46 de bucle | <audio controls preload="none" src="../musica/m_2A.mp3"></audio> |
| 0x2B | d3 86 | sin localizar | 0:41 de entrada y 0:40 de bucle | <audio controls preload="none" src="../musica/m_2B.mp3"></audio> |
| 0x2C | d3 87 | el final (final_b:2133) | 2:41 y acaba | <audio controls preload="none" src="../musica/m_2C.mp3"></audio> |
| 0x2D | d3 87 | los cr&eacute;ditos (final_b:2298) | 1:20 de entrada y 1:09 de bucle | <audio controls preload="none" src="../musica/m_2D.mp3"></audio> |
| 0x2E | bancos 9-10 | GAME OVER (partida:A8CB) | 0:18 de entrada y 2:01 de bucle | <audio controls preload="none" src="../musica/m_2E.mp3"></audio> |
| 0x2F | d2 6A | guiones de las salas 05 08 09 0A 0C 27 28 | 0:15 de entrada y 0:19 de bucle | <audio controls preload="none" src="../musica/m_2F.mp3"></audio> |
| 0x30 | d2 6C | guion de la sala 0A; la tragaperras (ev74:6055) | 0:41 de entrada y 0:58 de bucle | <audio controls preload="none" src="../musica/m_30.mp3"></audio> |
| 0x31 | d3 83 | guion de la sala 11 | 3:00: los canales no vuelven a la vez | <audio controls preload="none" src="../musica/m_31.mp3"></audio> |
| 0x32 | d2 6A | guion de la sala 3F | 4,2 s y acaba | <audio controls preload="none" src="../musica/m_32.mp3"></audio> |
| 0x33 | d3 84 | combate (enemigos 0x3B) | 7,0 s y acaba | <audio controls preload="none" src="../musica/m_33.mp3"></audio> |
| 0x34 | d1 6D | guion de la sala 02 | 0:10 de entrada y 0:58 de bucle | <audio controls preload="none" src="../musica/m_34.mp3"></audio> |
| 0x35 | d2 6B | guion de la sala 05 | 1,2 s y acaba | <audio controls preload="none" src="../musica/m_35.mp3"></audio> |
| 0x36 | d2 6B | los nueve agujeros (ev91:6178) | 0:19 de entrada y 0:26 de bucle | <audio controls preload="none" src="../musica/m_36.mp3"></audio> |
| 0x37 | d2 6B | los nueve agujeros (ev91:6297) | 3,2 s y acaba | <audio controls preload="none" src="../musica/m_37.mp3"></audio> |
| 0x38 | d2 6B | los nueve agujeros (ev91:629F) | 3,2 s y acaba | <audio controls preload="none" src="../musica/m_38.mp3"></audio> |
| 0x39 | d1 6A | guion de la sala 05 | 0:24 y acaba | <audio controls preload="none" src="../musica/m_39.mp3"></audio> |
| 0x3A | d2 6D | guion de la sala 27 | 0:41 de entrada y 0:45 de bucle | <audio controls preload="none" src="../musica/m_3A.mp3"></audio> |
| 0x3E | d1 DB | el t&iacute;tulo (titulo:5471) | 2:23 y acaba | <audio controls preload="none" src="../musica/m_3E.mp3"></audio> |
| 0x3F, 0x5B | d1 s480, d2 6A | la presentaci&oacute;n (estado 7) (titulo:335A); combate ganado (pagina1_d1:5B05) | 1,8 s y acaba | <audio controls preload="none" src="../musica/m_3F.mp3"></audio> |
| 0x46 | d3 88 | guiones de las salas 13 15 1A | 0:31 de entrada y 0:34 de bucle | <audio controls preload="none" src="../musica/m_46.mp3"></audio> |
| 0x48 | d3 88 | guiones de las salas 13 15 1A | 0:26 de entrada y 0:34 de bucle | <audio controls preload="none" src="../musica/m_48.mp3"></audio> |
| 0x49 | d3 6E | guion de la sala 15 | 0:35 de entrada y 0:43 de bucle | <audio controls preload="none" src="../musica/m_49.mp3"></audio> |
| 0x4A | d3 6E | un suceso del enemigo 0x45 (enem_d3_D2:AF5A); combate (enemigos 0x47) | 0:57 de entrada y 0:58 de bucle | <audio controls preload="none" src="../musica/m_4A.mp3"></audio> |
| 0x4B | d3 6E | guion de la sala 15 | 0:50 de entrada y 0:45 de bucle | <audio controls preload="none" src="../musica/m_4B.mp3"></audio> |
| 0x4C | d1 6C | sin localizar | 0:59 de entrada y 1:46 de bucle | <audio controls preload="none" src="../musica/m_4C.mp3"></audio> |
| 0x50, 0x51, 0x52, 0x53, 0x54, 0x55, 0x56, 0x57, 0x58, 0x59, 0x80 | bancos 9-10 | guiones de las salas 02 07 09 0D 15 17 18 26 | 2,2 s y acaba | <audio controls preload="none" src="../musica/m_50.mp3"></audio> |
| 0x5A, 0x7C | d1 6C, d3 86 | guion de la sala 17 | 3,8 s y acaba | <audio controls preload="none" src="../musica/m_5A.mp3"></audio> |
| 0x5C | d1 6A | guion de la sala 05 | 2,5 s y acaba | <audio controls preload="none" src="../musica/m_5C.mp3"></audio> |
| 0x5D | d1 6C | guion de la sala 17 | 0:41: los canales no vuelven a la vez | <audio controls preload="none" src="../musica/m_5D.mp3"></audio> |
| 0x5E | d1 6C | guion de la sala 17 | 0,2 s y acaba | <audio controls preload="none" src="../musica/m_5E.mp3"></audio> |
| 0x5F | d2 6B | guion de la sala 05 | 0:16: los canales no vuelven a la vez | <audio controls preload="none" src="../musica/m_5F.mp3"></audio> |
| 0x73 | bancos 9-10 | guiones de las salas 00 03 0E 18 20 21 22 24 25 26 28 2A | 1,4 s y acaba | <audio controls preload="none" src="../musica/m_73.mp3"></audio> |
| 0x7F | bancos 9-10 | sin localizar | 1,3 s y acaba | <audio controls preload="none" src="../musica/m_7F.mp3"></audio> |
| 0x86 | d1 DB | sin localizar | 2,2 s y acaba | <audio controls preload="none" src="../musica/m_86.mp3"></audio> |
