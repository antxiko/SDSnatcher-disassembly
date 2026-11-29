; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d1_33 (se ejecuta en 0xAE00)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0ae00


; ----------------------------------------------------------------------
; DATOS cabecera: la cabecera de la sala: 12 palabras (CABECERA_SALA)
;   0xae00..0xae18  (24 bytes)
DATA_cabecera:
	defb 01dh,0aeh,000h,0b4h,0fbh,0b0h,04ah,0aeh,0afh,0aeh,0fch,0b0h,07fh,0b1h,000h,000h	; ae00  ......J.........
	defb 001h,0b4h,03eh,0aeh,017h,0b2h,036h,0aeh	; ae10  ..>...6.

; ----------------------------------------------------------------------
; DATOS modos: los modos de las partes: 5 bytes por modo (partida 0x99E0
;   parte_modo, lista fija 0xAE18); 5 bytes = 1 x 5
;   0xae18..0xae1d  (5 bytes)
DATA_modos:
	defb 000h,01eh,035h,000h,000h	; ae18

; ----------------------------------------------------------------------
; DATOS partes: las partes de la sala: modo y limites (partida 0x99B4
;   parte_prepara); 25 bytes = 5 x 5
;   0xae1d..0xae36  (25 bytes)
DATA_partes:
	defb 000h,0ffh,012h,0ffh,01eh,000h,0ffh,012h,01dh,03ch,000h,0ffh,012h,03bh,05ah,000h	; ae1d  .........<....Z.
	defb 0ffh,012h,059h,078h,000h,011h,024h,0ffh,01eh	; ae2d  ..Yx..$..

; ----------------------------------------------------------------------
; DATOS paletas: las paletas de las partes: 8 bytes por parte (partida 0x9A59
;   parte_paleta); 8 bytes = 1 x 8
;   0xae36..0xae3e  (8 bytes)
DATA_paletas:
	defb 001h,002h,022h,002h,007h,003h,002h,005h	; ae36  ..".....

; ----------------------------------------------------------------------
; DATOS clases: las clases de actor: 6 bytes (partida 0x8FB7 clase); 12 bytes
;   = 2 x 6
;   0xae3e..0xae4a  (12 bytes)
DATA_clases:
	defb 022h,000h,000h,003h,0feh,000h,022h,020h,000h,003h,0feh,000h	; ae3e  "....." ....

; ----------------------------------------------------------------------
; DATOS salidas: las salidas: 10 bytes cada una hasta 0xFF (partida 0x8B00
;   salidas_mira); 101 bytes = 10 x 10 + 0xFF (el final)
;   0xae4a..0xaeaf  (101 bytes)
DATA_salidas:
	defb 000h,000h,00fh,00dh,001h,004h,000h,000h,000h,000h,002h,0ffh,005h,008h,001h,002h	; ae4a  ................
	defb 000h,002h,000h,000h,001h,0ffh,00ch,025h,001h,002h,001h,000h,000h,01eh,006h,0ffh	; ae5a  .......%........
	defb 007h,025h,001h,002h,001h,002h,000h,01eh,008h,0ffh,007h,033h,001h,002h,001h,002h	; ae6a  .%.........3....
	defb 000h,01eh,009h,0ffh,008h,037h,003h,001h,001h,003h,000h,01eh,003h,0ffh,00fh,045h	; ae7a  .....7.........E
	defb 001h,002h,002h,000h,000h,03ch,009h,00dh,005h,043h,001h,002h,002h,002h,000h,03ch	; ae8a  .....<...C.....<
	defb 004h,0ffh,00fh,06fh,001h,002h,003h,000h,000h,05ah,005h,0ffh,01ch,005h,003h,001h	; ae9a  ...o.....Z......
	defb 004h,001h,012h,000h,0ffh	; aeaa

; ----------------------------------------------------------------------
; DATOS cambios: los cambios del mapa por numero: 6 bytes (partida 0x96F1
;   cambio_entrada); 228 bytes = 38 x 6
;   0xaeaf..0xaf93  (228 bytes)
DATA_cambios:
	defb 00dh,00eh,01eh,0b2h,093h,0afh,00dh,00eh,022h,0b2h,093h,0afh,008h,002h,01eh,0b2h	; aeaf  ........".......
	defb 0adh,0afh,008h,002h,022h,0b2h,0adh,0afh,025h,00bh,01eh,0b2h,0c7h,0afh,025h,00bh	; aebf  ...."...%.....%.
	defb 022h,0b2h,0c7h,0afh,025h,004h,01eh,0b2h,0d5h,0afh,025h,004h,022h,0b2h,0d5h,0afh	; aecf  "...%.....%."...
	defb 06ah,008h,01bh,0b2h,0f1h,0b0h,06ah,008h,018h,0b2h,0f1h,0b0h,06ah,006h,01bh,0b2h	; aedf  j.....j.....j...
	defb 0e7h,0b0h,06ah,006h,018h,0b2h,0e7h,0b0h,033h,004h,01eh,0b2h,0efh,0afh,033h,004h	; aeef  ..j.....3.....3.
	defb 022h,0b2h,0efh,0afh,036h,006h,026h,0b2h,025h,0b0h,036h,006h,02bh,0b2h,025h,0b0h	; aeff  "...6.&.%.6.+.%.
	defb 045h,00eh,01eh,0b2h,009h,0b0h,045h,00eh,022h,0b2h,009h,0b0h,06fh,00eh,01eh,0b2h	; af0f  E.....E."...o...
	defb 017h,0b0h,06fh,00eh,022h,0b2h,017h,0b0h,005h,01ah,026h,0b2h,04fh,0b0h,005h,01ah	; af1f  ..o.".....&.O...
	defb 02bh,0b2h,04fh,0b0h,043h,004h,018h,0b2h,065h,0b0h,043h,004h,01bh,0b2h,065h,0b0h	; af2f  +.O.C...e.C...e.
	defb 00eh,004h,01bh,0b2h,0adh,0b0h,00eh,004h,018h,0b2h,0adh,0b0h,06dh,009h,01bh,0b2h	; af3f  ............m...
	defb 0d3h,0b0h,06dh,009h,018h,0b2h,0d3h,0b0h,027h,008h,01bh,0b2h,0b7h,0b0h,027h,008h	; af4f  ..m.....'.....'.
	defb 018h,0b2h,0b7h,0b0h,02bh,008h,018h,0b2h,0c5h,0b0h,02bh,008h,01bh,0b2h,0c5h,0b0h	; af5f  ....+.....+.....
	defb 04ah,005h,01bh,0b2h,0c9h,0b0h,04ah,005h,018h,0b2h,0c9h,0b0h,00ah,019h,01bh,0b2h	; af6f  J.....J.........
	defb 0ddh,0b0h,00ah,019h,018h,0b2h,0ddh,0b0h,062h,006h,030h,0b2h,06fh,0b0h,062h,006h	; af7f  ........b.0.o.b.
	defb 036h,0b2h,06fh,0b0h	; af8f

; ----------------------------------------------------------------------
; DATOS cambio_1_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 1 (partida 0x9733, 0x9746); tambien cambio_2_datos
;   0xaf93..0xafad  (26 bytes)
DATA_cambio_1_datos:
	defb 002h,004h,007h,007h,007h,007h,0dah,0dbh,0dch,0ddh,007h,023h,023h,007h,0dah,025h	; af93  ...........##..%
	defb 024h,0ddh,023h,023h,023h,023h,023h,023h,023h,024h	; afa3  $.#######$

; ----------------------------------------------------------------------
; DATOS cambio_3_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 3 (partida 0x9733, 0x9746); tambien cambio_4_datos
;   0xafad..0xafc7  (26 bytes)
DATA_cambio_3_datos:
	defb 004h,002h,009h,00ah,0b3h,0b4h,0b1h,0b2h,0afh,0b0h,03ch,038h,03bh,037h,03ah,036h	; afad  ..........<8.7:6
	defb 039h,035h,023h,023h,023h,024h,023h,024h,026h,027h	; afbd  95###$#$&'

; ----------------------------------------------------------------------
; DATOS cambio_5_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 5 (partida 0x9733, 0x9746); tambien cambio_6_datos
;   0xafc7..0xafd5  (14 bytes)
DATA_cambio_5_datos:
	defb 002h,002h,009h,00ah,0b3h,0b4h,03ch,038h,03bh,037h,023h,023h,023h,024h	; afc7  ......<8.7###$

; ----------------------------------------------------------------------
; DATOS cambio_7_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 7 (partida 0x9733, 0x9746); tambien cambio_8_datos
;   0xafd5..0xafef  (26 bytes)
DATA_cambio_7_datos:
	defb 004h,002h,005h,006h,0e2h,0e3h,0e0h,0e1h,0deh,0dfh,006h,020h,0e3h,021h,0e1h,021h	; afd5  ........... .!.!
	defb 0dfh,027h,020h,020h,020h,021h,020h,021h,026h,027h	; afe5  .'   ! !&'

; ----------------------------------------------------------------------
; DATOS cambio_13_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 13 (partida 0x9733, 0x9746); tambien cambio_14_datos
;   0xafef..0xb009  (26 bytes)
DATA_cambio_13_datos:
	defb 004h,002h,005h,006h,0e2h,0e3h,0e0h,0e1h,0deh,0dfh,006h,032h,0e3h,033h,0e1h,033h	; afef  ...........2.3.3
	defb 0dfh,027h,032h,032h,032h,033h,032h,033h,026h,027h	; afff  .'222323&'

; ----------------------------------------------------------------------
; DATOS cambio_17_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 17 (partida 0x9733, 0x9746); tambien cambio_18_datos
;   0xb009..0xb017  (14 bytes)
DATA_cambio_17_datos:
	defb 002h,002h,005h,006h,0e2h,0e3h,006h,020h,0e3h,021h,020h,020h,020h,021h	; b009  ....... .!   !

; ----------------------------------------------------------------------
; DATOS cambio_19_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 19 (partida 0x9733, 0x9746); tambien cambio_20_datos
;   0xb017..0xb025  (14 bytes)
DATA_cambio_19_datos:
	defb 002h,002h,005h,006h,0e2h,0e3h,006h,032h,0e3h,033h,032h,032h,032h,033h	; b017  .......2.32223

; ----------------------------------------------------------------------
; DATOS cambio_15_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 15 (partida 0x9733, 0x9746); tambien cambio_16_datos
;   0xb025..0xb04f  (42 bytes)
DATA_cambio_15_datos:
	defb 005h,002h,0e5h,0d3h,0e6h,0d4h,024h,0d4h,024h,0d5h,024h,0f8h,0e5h,0d3h,0e6h,0d4h	; b025  ......$.$.$.....
	defb 024h,0d4h,024h,0d2h,025h,0f8h,0e5h,0d3h,0e6h,0d4h,024h,0d1h,025h,0d0h,023h,0f8h	; b035  $.$.%.....$.%.#.
	defb 0e5h,0d1h,0e6h,069h,025h,069h,023h,028h,023h,004h	; b045  ...i%i#(#.

; ----------------------------------------------------------------------
; DATOS cambio_21_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 21 (partida 0x9733, 0x9746); tambien cambio_22_datos
;   0xb04f..0xb065  (22 bytes)
DATA_cambio_21_datos:
	defb 005h,001h,0d3h,0d4h,0d4h,0d5h,0f8h,0d3h,0d4h,0d4h,0d2h,0f8h,0d3h,0d4h,0d1h,0d0h	; b04f  ................
	defb 0f8h,0d1h,069h,069h,028h,004h	; b05f

; ----------------------------------------------------------------------
; DATOS cambio_23_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 23 (partida 0x9733, 0x9746); tambien cambio_24_datos
;   0xb065..0xb06f  (10 bytes)
DATA_cambio_23_datos:
	defb 002h,002h,0ceh,0cfh,0cch,0cdh,008h,008h,029h,02ah	; b065  ........)*

; ----------------------------------------------------------------------
; DATOS cambio_37_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 37 (partida 0x9733, 0x9746); tambien cambio_38_datos
;   0xb06f..0xb0ad  (62 bytes)
DATA_cambio_37_datos:
	defb 003h,004h,090h,091h,090h,091h,08eh,08fh,08eh,08fh,08ch,08dh,08ch,08dh,091h,04bh	; b06f  ...............K
	defb 04ah,090h,08fh,049h,048h,08eh,08dh,047h,046h,08ch,04ah,04bh,04ah,04bh,048h,049h	; b07f  J..IH..GF.JKJKHI
	defb 048h,049h,046h,047h,046h,047h,04bh,051h,04eh,04ah,049h,050h,04dh,048h,047h,04fh	; b08f  HIFGFGKQNJIPMHGO
	defb 04ch,046h,051h,051h,051h,04eh,050h,050h,050h,04dh,04fh,04fh,04fh,04ch	; b09f  LFQQQNPPPMOOOL

; ----------------------------------------------------------------------
; DATOS cambio_25_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 25 (partida 0x9733, 0x9746); tambien cambio_26_datos
;   0xb0ad..0xb0b7  (10 bytes)
DATA_cambio_25_datos:
	defb 002h,002h,09bh,09ch,0a1h,0a2h,058h,059h,056h,057h	; b0ad  ......XYVW

; ----------------------------------------------------------------------
; DATOS cambio_29_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 29 (partida 0x9733, 0x9746); tambien cambio_30_datos
;   0xb0b7..0xb0c5  (14 bytes)
DATA_cambio_29_datos:
	defb 002h,003h,02bh,060h,061h,02ch,05fh,05eh,023h,023h,023h,023h,023h,023h	; b0b7  ..+`a,_^######

; ----------------------------------------------------------------------
; DATOS cambio_31_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 31 (partida 0x9733, 0x9746); tambien cambio_32_datos
;   0xb0c5..0xb0c9  (4 bytes)
DATA_cambio_31_datos:
	defb 001h,001h,05dh,023h	; b0c5

; ----------------------------------------------------------------------
; DATOS cambio_33_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 33 (partida 0x9733, 0x9746); tambien cambio_34_datos
;   0xb0c9..0xb0d3  (10 bytes)
DATA_cambio_33_datos:
	defb 002h,002h,0b7h,0b8h,0bdh,0beh,043h,041h,044h,045h	; b0c9  ......CADE

; ----------------------------------------------------------------------
; DATOS cambio_27_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 27 (partida 0x9733, 0x9746); tambien cambio_28_datos
;   0xb0d3..0xb0dd  (10 bytes)
DATA_cambio_27_datos:
	defb 002h,002h,01bh,01ch,076h,077h,032h,032h,032h,032h	; b0d3  ....vw2222

; ----------------------------------------------------------------------
; DATOS cambio_35_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 35 (partida 0x9733, 0x9746); tambien cambio_36_datos
;   0xb0dd..0xb0e7  (10 bytes)
DATA_cambio_35_datos:
	defb 002h,002h,017h,018h,065h,066h,023h,023h,023h,023h	; b0dd  ....ef####

; ----------------------------------------------------------------------
; DATOS cambio_11_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 11 (partida 0x9733, 0x9746); tambien cambio_12_datos
;   0xb0e7..0xb0f1  (10 bytes)
DATA_cambio_11_datos:
	defb 002h,002h,07ch,07dh,07ah,07bh,087h,086h,032h,032h	; b0e7  ..|}z{..22

; ----------------------------------------------------------------------
; DATOS cambio_9_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 9 (partida 0x9733, 0x9746); tambien cambio_10_datos
;   0xb0f1..0xb0fb  (10 bytes)
DATA_cambio_9_datos:
	defb 002h,002h,019h,01ah,078h,079h,032h,032h,032h,032h	; b0f1  ....xy2222

; ----------------------------------------------------------------------
; DATOS cambios_fijos: los cambios del mapa que siempre corren: cuantos y 6
;   bytes cada uno (partida 0xA473); 1 bytes = 0 x 6 + 1 (00)
;   0xb0fb..0xb0fc  (1 bytes)
DATA_cambios_fijos:
	defb 000h	; b0fb

; ----------------------------------------------------------------------
; DATOS zonas: las zonas: 6 bytes (sonido, ?, fila, columna, alto, ancho;
;   partida 0x8A6B zonas_mira); 121 bytes = 20 x 6 + 0xFF (el final)
;   0xb0fc..0xb175  (121 bytes)
DATA_zonas:
	defb 000h,000h,008h,00eh,001h,002h,001h,000h,009h,04ah,001h,002h,002h,000h,00bh,06dh	; b0fc  .........J.....m
	defb 001h,002h,002h,001h,009h,062h,001h,004h,002h,002h,00ah,027h,001h,003h,003h,000h	; b10c  .....b.....'....
	defb 00ah,06ah,001h,002h,003h,001h,008h,06ah,001h,002h,004h,000h,01bh,00ah,001h,002h	; b11c  .j.....j........
	defb 005h,000h,01bh,00dh,001h,002h,006h,000h,006h,008h,001h,002h,006h,001h,00bh,025h	; b12c  ...............%
	defb 001h,002h,006h,002h,008h,025h,001h,002h,006h,003h,008h,033h,001h,002h,006h,004h	; b13c  .....%.....3....
	defb 009h,036h,002h,001h,006h,005h,00eh,045h,001h,002h,006h,006h,00eh,06fh,001h,002h	; b14c  .6.....E.....o..
	defb 006h,007h,01dh,006h,002h,001h,006h,008h,00eh,00dh,001h,004h,006h,009h,006h,043h	; b15c  ...............C
	defb 001h,002h,04eh,001h,007h,008h,001h,002h,0ffh	; b16c  ..N......

; ----------------------------------------------------------------------
; DATOS rutinas: la tabla de rutinas de la sala (primera palabra de la lista
;   de guiones)
;   0xb175..0xb17f  (10 bytes)
DATA_rutinas:
	defb 0a0h,0b1h,0bah,0b1h,0c9h,0b1h,0a6h,0b1h,08dh,0b1h	; b175  ..........

; ----------------------------------------------------------------------
; DATOS guiones: la lista de guiones: la palabra 0 es la tabla de rutinas, las
;   demas los guiones de actor (partida 0x9AC6 guion_llama, 0x9ADA
;   guion_actor)
;   0xb17f..0xb18d  (14 bytes)
DATA_guiones:
	defb 075h,0b1h,0eah,0b1h,0ech,0b1h,0efh,0b1h,004h,0b2h,0d8h,0b1h,0e1h,0b1h	; b17f  u.............

; ======================================================================
; CODIGO 0xb18d..0xb198  (11 bytes)
; ======================================================================


sala_orden_4:		; La rutina 4 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 4; la tabla 0xB175)
	ld a,006h		;b18d   ; el jugador mira...
	ld (0c50fh),a		;b18f   ; ...arriba (+0F = 6)
	ld hl,0b198h		;b192   ; la salida de 0xB198...
	jp 00218h		;b195   ; -> motor L_0218 | ...pedida (motor 0x0218 -> partida 0x98B6 salida_guion)

; ----------------------------------------------------------------------
; DATOS dato_B198: lo nombra el codigo de la sala: ld hl,0b198h; se lo pasa a
;   0x0218 (motor -> partida 0x98B6 salida_guion): una salida pedida por la
;   sala, a 0xC208 en 0xB192
;   0xb198..0xb1a0  (8 bytes)
DATA_dato_B198:
	defb 0ffh,0ffh,008h,04ah,002h,002h,000h,03ch	; b198  ...J...<

; ======================================================================
; CODIGO 0xb1a0..0xb1ac  (12 bytes)
; ======================================================================


sala_orden_0:		; La rutina 0 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 0; la tabla 0xB175)
	ld hl,0b1ach		;b1a0   ; el actor suelto de 0xB1AC...
	jp 0022ah		;b1a3   ; -> motor L_022A | ...sale (motor 0x022A -> partida 0x9016 actor_suelto)
sala_orden_3:		; La rutina 3 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 3; la tabla 0xB175)
	ld hl,0b1b3h		;b1a6   ; el actor suelto de 0xB1B3...
	jp 0022ah		;b1a9   ; -> motor L_022A | ...sale

; ----------------------------------------------------------------------
; DATOS dato_B1AC: lo nombra el codigo de la sala: ld hl,0b1ach; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB1A0
;   0xb1ac..0xb1b3  (7 bytes)
DATA_dato_B1AC:
	defb 008h,048h,001h,001h,000h,04eh,000h	; b1ac

; ----------------------------------------------------------------------
; DATOS dato_B1B3: lo nombra el codigo de la sala: ld hl,0b1b3h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB1A6
;   0xb1b3..0xb1ba  (7 bytes)
DATA_dato_B1B3:
	defb 00bh,00eh,001h,002h,000h,0ffh,000h	; b1b3

; ======================================================================
; CODIGO 0xb1ba..0xb1d8  (30 bytes)
; ======================================================================


sala_orden_1:		; La rutina 1 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 1; la tabla 0xB175)
	ld a,001h		;b1ba   ; IX = el actor con +1 = 1...
	call 08027h		;b1bc   ; -> partida L_8027 | ...(partida 0x9429 actor_con_1)
	ld (ix+002h),003h		;b1bf   ; su guion = 3
	ld a,005h		;b1c3   ; el jugador, con el guion 5
	ld (0c502h),a		;b1c5
	ret			;b1c8   ; vuelve
sala_orden_2:		; La rutina 2 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 2; la tabla 0xB175)
	ld a,001h		;b1c9   ; IX = el actor con +1 = 1...
	call 08027h		;b1cb   ; -> partida L_8027 | ...(partida 0x9429 actor_con_1)
	ld (ix+002h),004h		;b1ce   ; su guion = 4
	ld a,006h		;b1d2   ; el jugador, con el guion 6
	ld (0c502h),a		;b1d4
	ret			;b1d7   ; vuelve

; ----------------------------------------------------------------------
; DATOS guion_5: el guion de actor 5 (partida 0x9ADA guion_actor)
;   0xb1d8..0xb1e1  (9 bytes)
DATA_guion_5:
	defb 002h,087h,000h,001h,000h,010h,080h,088h,0ffh	; b1d8  .........

; ----------------------------------------------------------------------
; DATOS guion_6: el guion de actor 6 (partida 0x9ADA guion_actor)
;   0xb1e1..0xb1ea  (9 bytes)
DATA_guion_6:
	defb 002h,087h,000h,001h,000h,007h,080h,088h,0ffh	; b1e1  .........

; ----------------------------------------------------------------------
; DATOS guion_1: el guion de actor 1 (partida 0x9ADA guion_actor)
;   0xb1ea..0xb1ec  (2 bytes)
DATA_guion_1:
	defb 000h,0fdh	; b1ea

; ----------------------------------------------------------------------
; DATOS guion_2: el guion de actor 2 (partida 0x9ADA guion_actor)
;   0xb1ec..0xb1ef  (3 bytes)
DATA_guion_2:
	defb 000h,084h,0fdh	; b1ec

; ----------------------------------------------------------------------
; DATOS guion_3: el guion de actor 3 (partida 0x9ADA guion_actor)
;   0xb1ef..0xb204  (21 bytes)
DATA_guion_3:
	defb 002h,083h,080h,082h,002h,002h,081h,001h,004h,00ch,074h,00ah,011h,080h,001h,001h	; b1ef  ..........t.....
	defb 00ch,074h,00ah,012h,0ffh	; b1ff

; ----------------------------------------------------------------------
; DATOS guion_4: el guion de actor 4 (partida 0x9ADA guion_actor)
;   0xb204..0xb217  (19 bytes)
DATA_guion_4:
	defb 002h,084h,080h,082h,081h,001h,001h,00ch,074h,00ah,001h,080h,001h,002h,00ch,074h	; b204  ........t......t
	defb 00ah,002h,0ffh	; b214

; ======================================================================
; CODIGO 0xb217..0xb218  (1 bytes)
; ======================================================================


sala_gancho:		; La rutina de la sala (0xAE14): con A = 0 e IX = un actor, acarreo si se pinta en la tabla de bloques (partida 0x84AB); con A = 1, por cada bloque del actor (HL = fila y columna dentro, 0x84EB/0x84F4); y en el area 15 (0x8B9D)
	ret			;b217   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS cambio_10_lista: la lista de cuadros del cambio 10 (partida 0x975A);
;   tambien cambio_12_lista; tambien cambio_23_lista; tambien cambio_26_lista;
;   tambien cambio_28_lista; tambien cambio_30_lista; tambien cambio_31_lista;
;   tambien cambio_34_lista; tambien cambio_36_lista
;   0xb218..0xb21b  (3 bytes)
DATA_cambio_10_lista:
	defb 001h,001h,001h	; b218

; ----------------------------------------------------------------------
; DATOS cambio_9_lista: la lista de cuadros del cambio 9 (partida 0x975A);
;   tambien cambio_11_lista; tambien cambio_24_lista; tambien cambio_25_lista;
;   tambien cambio_27_lista; tambien cambio_29_lista; tambien cambio_32_lista;
;   tambien cambio_33_lista; tambien cambio_35_lista
;   0xb21b..0xb21e  (3 bytes)
DATA_cambio_9_lista:
	defb 001h,001h,000h	; b21b

; ----------------------------------------------------------------------
; DATOS cambio_1_lista: la lista de cuadros del cambio 1 (partida 0x975A);
;   tambien cambio_3_lista; tambien cambio_5_lista; tambien cambio_7_lista;
;   tambien cambio_13_lista; tambien cambio_17_lista; tambien cambio_19_lista
;   0xb21e..0xb222  (4 bytes)
DATA_cambio_1_lista:
	defb 002h,005h,001h,002h	; b21e

; ----------------------------------------------------------------------
; DATOS cambio_2_lista: la lista de cuadros del cambio 2 (partida 0x975A);
;   tambien cambio_4_lista; tambien cambio_6_lista; tambien cambio_8_lista;
;   tambien cambio_14_lista; tambien cambio_18_lista; tambien cambio_20_lista
;   0xb222..0xb226  (4 bytes)
DATA_cambio_2_lista:
	defb 002h,005h,001h,000h	; b222

; ----------------------------------------------------------------------
; DATOS cambio_15_lista: la lista de cuadros del cambio 15 (partida 0x975A);
;   tambien cambio_21_lista
;   0xb226..0xb22b  (5 bytes)
DATA_cambio_15_lista:
	defb 003h,005h,001h,002h,003h	; b226

; ----------------------------------------------------------------------
; DATOS cambio_16_lista: la lista de cuadros del cambio 16 (partida 0x975A);
;   tambien cambio_22_lista
;   0xb22b..0xb230  (5 bytes)
DATA_cambio_16_lista:
	defb 003h,005h,002h,001h,000h	; b22b

; ----------------------------------------------------------------------
; DATOS cambio_37_lista: la lista de cuadros del cambio 37 (partida 0x975A)
;   0xb230..0xb236  (6 bytes)
DATA_cambio_37_lista:
	defb 004h,005h,001h,002h,003h,004h	; b230

; ----------------------------------------------------------------------
; DATOS cambio_38_lista: la lista de cuadros del cambio 38 (partida 0x975A); 5
;   cuadros y el 0 final
;   0xb236..0xb23c  (6 bytes)
DATA_cambio_38_lista:
	defb 004h,005h,003h,002h,001h,000h	; b236

; ----------------------------------------------------------------------
; DATOS relleno_B23C: ceros hasta 0xB400
;   0xb23c..0xb400  (452 bytes)
DATA_relleno_B23C:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b23c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b24c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b25c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b26c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b27c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b28c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b29c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b30c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b31c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b32c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b33c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b34c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b35c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b36c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b37c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b38c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b39c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ec  ................
	defb 000h,000h,000h,000h	; b3fc

; ----------------------------------------------------------------------
; DATOS actores: la lista de actores (partida 0x9460 entrada_n): 12 bytes,
;   0xFF separa las partes; 0xB400-0xB7FF va en la partida guardada (partidas
;   0xD12B); 1 bytes = 0 x 12 + 0xFF (el final)
;   0xb400..0xb401  (1 bytes)
DATA_actores:
	defb 0ffh	; b400

; ----------------------------------------------------------------------
; DATOS cuadros: los cuadros: palabras a sus piezas (partida 0x9CE8 cuadro_de)
;   0xb401..0xb421  (32 bytes)
DATA_cuadros:
	defb 0a1h,0b5h,057h,0b4h,08dh,0b4h,0c3h,0b4h,0f9h,0b4h,02fh,0b5h,07ah,0b5h,021h,0b4h	; b401  ..W......./.z.!.
	defb 0a1h,0b5h,057h,0b4h,08dh,0b4h,0c3h,0b4h,0f9h,0b4h,02fh,0b5h,0c8h,0b5h,00fh,0b6h	; b411  ..W......./.....

; ----------------------------------------------------------------------
; DATOS cuadro_8: las piezas del cuadro 8 (partida 0x9CE8 cuadro_de)
;   0xb421..0xb457  (54 bytes)
DATA_cuadro_8:
	defb 02fh,0b4h,037h,0b4h,037h,0b4h,03fh,0b4h,04fh,0b4h,04fh,0b4h,047h,0b4h,0c1h,018h	; b421  /.7.7.?.O.O.G...
	defb 010h,038h,038h,060h,0a8h,002h,001h,018h,010h,010h,018h,078h,0b8h,002h,001h,018h	; b431  .88`.......x....
	defb 010h,010h,018h,0a0h,0e8h,002h,001h,028h,010h,008h,018h,088h,0b8h,002h,001h,028h	; b441  .......(.......(
	defb 010h,008h,018h,0b0h,0e8h,002h	; b451

; ----------------------------------------------------------------------
; DATOS cuadro_2: las piezas del cuadro 2 (partida 0x9CE8 cuadro_de); tambien
;   cuadro_10
;   0xb457..0xb48d  (54 bytes)
DATA_cuadro_2:
	defb 065h,0b4h,06dh,0b4h,06dh,0b4h,075h,0b4h,085h,0b4h,085h,0b4h,07dh,0b4h,0c1h,018h	; b457  e.m.m.u.....}...
	defb 020h,038h,038h,098h,038h,002h,001h,018h,010h,010h,018h,0b0h,048h,002h,001h,018h	; b467   88.8.......H...
	defb 010h,010h,018h,0c0h,0e8h,002h,001h,028h,018h,008h,008h,0c0h,050h,002h,001h,028h	; b477  .......(....P..(
	defb 018h,008h,008h,068h,0e0h,002h	; b487

; ----------------------------------------------------------------------
; DATOS cuadro_3: las piezas del cuadro 3 (partida 0x9CE8 cuadro_de); tambien
;   cuadro_11
;   0xb48d..0xb4c3  (54 bytes)
DATA_cuadro_3:
	defb 09bh,0b4h,0a3h,0b4h,0a3h,0b4h,0abh,0b4h,0bbh,0b4h,0bbh,0b4h,0b3h,0b4h,0c1h,018h	; b48d  ................
	defb 020h,038h,038h,060h,000h,002h,001h,018h,010h,008h,018h,078h,010h,002h,001h,018h	; b49d   88`.......x....
	defb 010h,008h,018h,060h,0e8h,002h,001h,020h,010h,010h,018h,080h,010h,002h,001h,020h	; b4ad  ...`... .......
	defb 010h,010h,018h,068h,0e8h,002h	; b4bd

; ----------------------------------------------------------------------
; DATOS cuadro_4: las piezas del cuadro 4 (partida 0x9CE8 cuadro_de); tambien
;   cuadro_12
;   0xb4c3..0xb4f9  (54 bytes)
DATA_cuadro_4:
	defb 0d1h,0b4h,0d9h,0b4h,0d9h,0b4h,0e1h,0b4h,0f1h,0b4h,0f1h,0b4h,0e9h,0b4h,0c1h,018h	; b4c3  ................
	defb 010h,038h,038h,060h,038h,002h,001h,018h,010h,010h,018h,078h,048h,002h,001h,018h	; b4d3  .88`8......xH...
	defb 010h,010h,018h,078h,0e8h,002h,001h,028h,018h,008h,008h,088h,050h,002h,001h,028h	; b4e3  ...x...(....P..(
	defb 018h,008h,008h,060h,0e0h,002h	; b4f3

; ----------------------------------------------------------------------
; DATOS cuadro_5: las piezas del cuadro 5 (partida 0x9CE8 cuadro_de); tambien
;   cuadro_13
;   0xb4f9..0xb52f  (54 bytes)
DATA_cuadro_5:
	defb 007h,0b5h,00fh,0b5h,00fh,0b5h,017h,0b5h,027h,0b5h,027h,0b5h,01fh,0b5h,0c1h,010h	; b4f9  ........'.'.....
	defb 0b0h,038h,038h,060h,070h,002h,001h,018h,010h,008h,018h,078h,080h,002h,001h,018h	; b509  .88`p......x....
	defb 010h,008h,018h,088h,0e8h,002h,001h,020h,010h,010h,018h,080h,080h,002h,001h,020h	; b519  ....... .......
	defb 010h,010h,018h,090h,0e8h,002h	; b529

; ----------------------------------------------------------------------
; DATOS cuadro_6: las piezas del cuadro 6 (partida 0x9CE8 cuadro_de); tambien
;   cuadro_14
;   0xb52f..0xb57a  (75 bytes)
DATA_cuadro_6:
	defb 03dh,0b5h,045h,0b5h,054h,0b5h,054h,0b5h,06bh,0b5h,06bh,0b5h,063h,0b5h,0c1h,018h	; b52f  =.E.T.T.k.k.c...
	defb 088h,038h,040h,098h,0a8h,002h,002h,008h,030h,018h,010h,0a0h,0d8h,002h,008h,000h	; b53f  .8@.....0.......
	defb 018h,010h,0a0h,0a8h,002h,002h,008h,030h,018h,010h,0d0h,030h,002h,008h,000h,018h	; b54f  .......0...0....
	defb 010h,0d0h,020h,002h,001h,008h,018h,010h,010h,0a0h,0c0h,002h,002h,008h,018h,008h	; b55f  .. .............
	defb 010h,0d0h,000h,002h,010h,018h,008h,010h,0d0h,010h,002h	; b56f  ...........

; ----------------------------------------------------------------------
; DATOS cuadro_7: las piezas del cuadro 7 (partida 0x9CE8 cuadro_de)
;   0xb57a..0xb5a1  (39 bytes)
DATA_cuadro_7:
	defb 088h,0b5h,090h,0b5h,090h,0b5h,090h,0b5h,099h,0b5h,099h,0b5h,091h,0b5h,0c1h,030h	; b57a  ...............0
	defb 038h,038h,038h,098h,070h,002h,000h,001h,000h,018h,008h,008h,098h,088h,002h,001h	; b58a  888.p...........
	defb 000h,018h,008h,008h,070h,0e0h,002h	; b59a

; ----------------------------------------------------------------------
; DATOS cuadro_1: las piezas del cuadro 1 (partida 0x9CE8 cuadro_de); tambien
;   cuadro_9
;   0xb5a1..0xb5c8  (39 bytes)
DATA_cuadro_1:
	defb 0afh,0b5h,0b7h,0b5h,0b7h,0b5h,0b7h,0b5h,0c0h,0b5h,0c0h,0b5h,0b8h,0b5h,0c1h,030h	; b5a1  ...............0
	defb 038h,038h,038h,098h,000h,002h,000h,001h,028h,010h,008h,018h,0c0h,010h,002h,001h	; b5b1  888.....(.......
	defb 028h,010h,008h,018h,0b8h,0e8h,002h	; b5c1

; ----------------------------------------------------------------------
; DATOS cuadro_15: las piezas del cuadro 15 (partida 0x9CE8 cuadro_de)
;   0xb5c8..0xb60f  (71 bytes)
DATA_cuadro_15:
	defb 0d8h,0b5h,0e0h,0b5h,0e0h,0b5h,0e8h,0b5h,0ffh,0b5h,0ffh,0b5h,0f7h,0b5h,007h,0b6h	; b5c8  ................
	defb 0c1h,024h,070h,038h,050h,058h,000h,002h,001h,010h,018h,018h,018h,068h,018h,002h	; b5d8  .$p8PX.......h..
	defb 002h,010h,018h,010h,018h,090h,000h,002h,020h,018h,008h,008h,0a0h,000h,002h,001h	; b5e8  ........ .......
	defb 020h,020h,010h,010h,078h,020h,002h,001h,020h,020h,010h,010h,090h,018h,002h,001h	; b5f8    ..x ..  ......
	defb 000h,000h,038h,038h,058h,050h,002h	; b608

; ----------------------------------------------------------------------
; DATOS cuadro_16: las piezas del cuadro 16 (partida 0x9CE8 cuadro_de)
;   0xb60f..0xb800  (497 bytes)
DATA_cuadro_16:
	defb 01fh,0b6h,027h,0b6h,027h,0b6h,02fh,0b6h,03fh,0b6h,03fh,0b6h,037h,0b6h,047h,0b6h	; b60f  ..'.'./.?.?.7.G.
	defb 0c1h,024h,064h,038h,038h,058h,088h,002h,001h,020h,010h,008h,018h,078h,0c8h,002h	; b61f  .$d88X... ...x..
	defb 001h,020h,010h,008h,018h,090h,028h,002h,001h,028h,018h,008h,010h,080h,0d0h,002h	; b62f  . ....(..(......
	defb 001h,028h,018h,008h,010h,0a0h,018h,002h,001h,000h,008h,038h,030h,058h,0c0h,002h	; b63f  .(.........80X..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b64f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b65f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b66f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b67f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b68f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b69f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b70f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b71f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b72f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b73f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b74f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b75f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b76f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b77f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b78f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b79f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7ef  ................
	defb 000h	; b7ff
