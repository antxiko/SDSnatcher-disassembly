# Curiosidades

## La protecci&oacute;n: un sector que tiene que fallar

La pista 0, cara 1, del disco 1 lleva 9 sectores, y uno, el **R=6**, est&aacute; hecho para que no se pueda copiar:
su CRC de datos est&aacute; mal y su cabecera va a solo 240 bytes de la del R=7, as&iacute; que un sector de 512
bytes no cabe. El arranque (0xC22D) lo lee como sector l&oacute;gico 0x0E con un gestor de disco propio y **solo
sigue si la lectura da error** (4 u 8) y si los datos le&iacute;dos suman 0x0A y llevan `HPR-0006` en +0xF0. En
una copia el sector sale bien, y el juego escribe `THIS DISK IS NOT ORIGINAL.` y se para
(tests/test_arranque.py lo comprueba con una copia).

## La tragaperras est&aacute; amañada

El acontecimiento 0x74 es una tragaperras: tres rodillos de 8 figuras, se apuesta de 5 en 5 y el premio sale de
una tabla de 512 bytes (0x6605: una entrada por cada combinaci&oacute;n de tres figuras, f1 x 64 + f2 x 8 + f3).
Pero con las variables del guion 0x11AA y 0x11AB puestas, **las tiradas no son al azar**: la rutina 0x64D1 elige
las tres figuras de parada de una lista fija (0x6805), por el n&uacute;mero de tirada y el cuadro, y en la tirada
15 sale siempre la misma. Y con la 0x11AA puesta, lo que se gana **no se paga** (0x6247).

## Los nueve agujeros

El acontecimiento 0x91 es un juego de golpear figuras que salen de nueve agujeros con el teclado: hay 20
segundos y la cuenta (variable 0x209D, hasta 99) tiene que pasar la de la variable 0x209E. Al acabar suena la
m&uacute;sica 0x37 si se gana y la 0x38 si no.

## El azar sale del propio programa

El combate saca sus n&uacute;meros al azar (0x9443) del registro R del Z80, de una cuenta que sube en cada
llamada y de **un byte del c&oacute;digo del cartucho**, en 0x4000 + (A + cuenta), girado tantas veces como dicen
tres bits de 0xC270.

## Las cuentas del combate, en coma flotante

En vez de multiplicar con enteros, el combate lleva un int&eacute;rprete de coma flotante con 16 registros y
curvas de puntos en lugar de f&oacute;rmulas: est&aacute; en [El combate](EL-COMBATE.html).

## El sonido vive en la RAM del cartucho

El cartucho de sonido de SD Snatcher es un SCC+ con RAM y sin ROM: el juego carga en sus bancos 8 a 11 el
controlador de sonido (banco 8), sus datos (9 y 10) y la m&uacute;sica de cada zona (11). Cada fichero de zona
lleva su copia de las piezas comunes, y por eso la m&uacute;sica de los jefes tiene cuatro n&uacute;meros
distintos. Est&aacute; en [La m&uacute;sica](LA-MUSICA.html).

## 705 kanji, dibujados sala a sala

Los textos no usan una fuente de kanji del MSX: cada sala trae los dibujos de 8 x 8 de los kanji que usan sus
frases (parte A de la sala, a la VRAM 0x1F800), y el texto los nombra por su n&uacute;mero en esa sala. En
total son 705 dibujos distintos; 32 no los pide ninguna frase.

## Lo que no se sabe

- **Seis piezas de m&uacute;sica sin localizar**: la 0x09, 0x19, 0x2B, 0x4C, 0x7F y 0x86 no las pide ning&uacute;n
  guion de sala ni ninguna llamada con el n&uacute;mero escrito; pueden venir de la variable de m&uacute;sica de
  la sala (0xC1BA) o de los guiones de actor.
- **Seis curvas del combate sin uso**: la 0, 1, 4, 10, 12 y 13 no las pide ninguna orden del int&eacute;rprete.
- **El mapa 0x8C del disco 1** no va en ning&uacute;n grupo; aqu&iacute; se pinta con los ficheros de al lado
  (0x8D y 0x8E) sin haberlo cotejado.
- **Los nombres de las 10 pruebas** no est&aacute;n en la tabla de nombres de los objetos (sector 0x7F).
