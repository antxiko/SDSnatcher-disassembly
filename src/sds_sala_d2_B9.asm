; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d2_B9 (se ejecuta en 0xAE00)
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
	defb 01dh,0aeh,000h,0b4h,06dh,0b0h,071h,0aeh,01ch,0afh,07ah,0b0h,0ffh,0b0h,000h,000h	; ae00  ....m.q...z.....
	defb 033h,0b2h,04dh,0aeh,0ceh,0b2h,045h,0aeh	; ae10  3.M...E.

; ----------------------------------------------------------------------
; DATOS modos: los modos de las partes: 5 bytes por modo (partida 0x99E0
;   parte_modo, lista fija 0xAE18); 5 bytes = 1 x 5
;   0xae18..0xae1d  (5 bytes)
DATA_modos:
	defb 000h,02ch,044h,001h,00dh	; ae18

; ----------------------------------------------------------------------
; DATOS partes: las partes de la sala: modo y limites (partida 0x99B4
;   parte_prepara); 40 bytes = 8 x 5
;   0xae1d..0xae45  (40 bytes)
DATA_partes:
	defb 000h,0ffh,028h,04fh,080h,000h,027h,050h,048h,067h,000h,04fh,078h,0ffh,01eh,000h	; ae1d  ..(O..'PHg.Ox...
	defb 04fh,062h,01dh,03ch,000h,04fh,062h,03bh,05ah,000h,04fh,062h,059h,078h,000h,061h	; ae2d  Ob.<.Ob.Z.ObYx.a
	defb 080h,01dh,03ch,000h,061h,074h,03bh,064h	; ae3d  ..<.at.d

; ----------------------------------------------------------------------
; DATOS paletas: las paletas de las partes: 8 bytes por parte (partida 0x9A59
;   parte_paleta); 8 bytes = 1 x 8
;   0xae45..0xae4d  (8 bytes)
DATA_paletas:
	defb 022h,002h,001h,003h,050h,002h,002h,006h	; ae45  "...P...

; ----------------------------------------------------------------------
; DATOS clases: las clases de actor: 6 bytes (partida 0x8FB7 clase); 36 bytes
;   = 6 x 6
;   0xae4d..0xae71  (36 bytes)
DATA_clases:
	defb 022h,020h,000h,004h,022h,000h,022h,040h,000h,004h,022h,000h,022h,060h,000h,004h	; ae4d  " .."."@.."."`..
	defb 022h,000h,022h,060h,000h,006h,081h,000h,022h,080h,000h,004h,022h,000h,022h,020h	; ae5d  "."`...."..."."
	defb 000h,004h,022h,000h	; ae6d

; ----------------------------------------------------------------------
; DATOS salidas: las salidas: 10 bytes cada una hasta 0xFF (partida 0x8B00
;   salidas_mira); 171 bytes = 17 x 10 + 0xFF (el final)
;   0xae71..0xaf1c  (171 bytes)
DATA_salidas:
	defb 003h,00eh,007h,053h,001h,002h,000h,000h,000h,050h,005h,0ffh,001h,06dh,001h,002h	; ae71  ...S.....P...m..
	defb 000h,002h,000h,060h,00dh,0ffh,036h,04dh,002h,001h,001h,001h,02ah,049h,001h,00eh	; ae81  ...`..6M....*I..
	defb 04eh,057h,001h,002h,001h,000h,03eh,049h,00ah,0ffh,036h,062h,002h,001h,001h,003h	; ae91  NW....>I..6b....
	defb 03eh,049h,001h,0ffh,077h,00bh,001h,002h,002h,000h,066h,000h,008h,0ffh,056h,011h	; aea1  >I..w.....f...V.
	defb 001h,002h,002h,000h,050h,000h,00ch,0ffh,056h,028h,001h,002h,003h,000h,050h,01eh	; aeb1  ....P...V(....P.
	defb 006h,0ffh,056h,030h,001h,002h,003h,002h,050h,01eh,001h,00eh,07fh,02ch,001h,002h	; aec1  ..V0....P....,..
	defb 006h,000h,0ffh,01eh,004h,0ffh,06ch,040h,002h,001h,007h,001h,062h,03ch,00eh,0ffh	; aed1  ......l@....b<..
	defb 06eh,05ch,001h,002h,007h,000h,062h,046h,007h,0ffh,056h,046h,001h,002h,004h,002h	; aee1  n\....bF..VF....
	defb 050h,03ch,002h,0ffh,05eh,059h,002h,001h,004h,003h,050h,03ch,00bh,0ffh,054h,063h	; aef1  P<..^Y....P<..Tc
	defb 001h,002h,005h,002h,050h,05ah,008h,00ch,05eh,068h,001h,002h,005h,000h,050h,05ah	; af01  ....PZ..^h....PZ
	defb 000h,008h,032h,057h,001h,002h,001h,002h,028h,049h,0ffh	; af11  ..2W....(I.

; ----------------------------------------------------------------------
; DATOS cambios: los cambios del mapa por numero: 6 bytes (partida 0x96F1
;   cambio_entrada); 96 bytes = 16 x 6
;   0xaf1c..0xaf7c  (96 bytes)
DATA_cambios:
	defb 068h,05dh,0d5h,0b2h,0eah,0afh,068h,05dh,0d9h,0b2h,0eah,0afh,05dh,031h,0d5h,0b2h	; af1c  h]....h]....]1..
	defb 088h,0afh,05dh,031h,0d9h,0b2h,088h,0afh,04dh,033h,0ddh,0b2h,0d4h,0afh,04dh,033h	; af2c  ..]1....M3....M3
	defb 0e2h,0b2h,0d4h,0afh,057h,04dh,0d5h,0b2h,09ch,0afh,057h,04dh,0d9h,0b2h,09ch,0afh	; af3c  ....WM....WM....
	defb 02ch,07eh,0d5h,0b2h,09ch,0afh,02ch,07eh,0d9h,0b2h,09ch,0afh,058h,05bh,0ddh,0b2h	; af4c  ,~....,~....X[..
	defb 0aah,0afh,058h,05bh,0e2h,0b2h,0aah,0afh,06fh,015h,0d5h,0b2h,088h,0afh,06fh,015h	; af5c  ..X[....o.....o.
	defb 0d9h,0b2h,088h,0afh,056h,02fh,006h,0b0h,013h,0b0h,04fh,035h,0d2h,0b2h,0f8h,0afh	; af6c  ....V/....O5....

; ----------------------------------------------------------------------
; DATOS dato_AF7C: lo nombra el codigo de la sala: ld de,0af7ch en 0xB22C
;   0xaf7c..0xaf88  (12 bytes)
DATA_dato_AF7C:
	defb 000h,000h,055h,0b0h,05fh,0b0h,057h,032h,006h,0b0h,00bh,0b0h	; af7c  ..U._.W2....

; ----------------------------------------------------------------------
; DATOS cambio_3_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 3 (partida 0x9733, 0x9746); tambien cambio_4_datos;
;   tambien cambio_13_datos; tambien cambio_14_datos
;   0xaf88..0xaf9c  (20 bytes)
DATA_cambio_3_datos:
	defb 003h,002h,003h,004h,0b4h,0b5h,0b6h,0b7h,004h,040h,0b5h,042h,0b7h,03bh,040h,040h	; af88  .........@.B..@@
	defb 040h,042h,040h,03bh	; af98

; ----------------------------------------------------------------------
; DATOS cambio_7_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 7 (partida 0x9733, 0x9746); tambien cambio_8_datos;
;   tambien cambio_9_datos; tambien cambio_10_datos
;   0xaf9c..0xafaa  (14 bytes)
DATA_cambio_7_datos:
	defb 002h,002h,003h,004h,0b4h,0b5h,004h,040h,0b5h,042h,040h,040h,040h,042h	; af9c  .......@.B@@@B

; ----------------------------------------------------------------------
; DATOS cambio_11_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 11 (partida 0x9733, 0x9746); tambien cambio_12_datos
;   0xafaa..0xafd4  (42 bytes)
DATA_cambio_11_datos:
	defb 005h,002h,0f6h,099h,042h,09ah,042h,09ah,042h,09bh,042h,074h,0f6h,097h,042h,098h	; afaa  ....B.B.B.Bt..B.
	defb 03bh,067h,042h,09ah,042h,074h,0f6h,097h,042h,098h,03bh,098h,040h,0bbh,042h,074h	; afba  .gB.Bt..B...@.Bt
	defb 0f6h,097h,042h,098h,03bh,098h,040h,040h,040h,008h	; afca  ..B...@@@.

; ----------------------------------------------------------------------
; DATOS cambio_5_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 5 (partida 0x9733, 0x9746); tambien cambio_6_datos
;   0xafd4..0xafea  (22 bytes)
DATA_cambio_5_datos:
	defb 005h,001h,099h,09ah,09ah,09bh,074h,097h,098h,067h,09ah,074h,097h,098h,098h,0bbh	; afd4  ......t..g.t....
	defb 074h,097h,098h,098h,040h,008h	; afe4

; ----------------------------------------------------------------------
; DATOS cambio_1_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 1 (partida 0x9733, 0x9746); tambien cambio_2_datos
;   0xafea..0xaff8  (14 bytes)
DATA_cambio_1_datos:
	defb 002h,002h,01ah,01ah,0cch,0cch,01ah,040h,0cch,042h,040h,040h,040h,042h	; afea  .......@.B@@@B

; ----------------------------------------------------------------------
; DATOS cambio_16_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 16 (partida 0x9733, 0x9746)
;   0xaff8..0xb006  (14 bytes)
DATA_cambio_16_datos:
	defb 002h,003h,032h,09eh,09fh,040h,0a0h,0a7h,040h,040h,040h,040h,040h,040h	; aff8  ..2..@..@@@@@@

; ----------------------------------------------------------------------
; DATOS cambio_15_lista: la lista de cuadros del cambio 15 (partida 0x975A);
;   tambien cambio_18_lista; 2 cuadros y el 0 final
;   0xb006..0xb009  (3 bytes)
DATA_cambio_15_lista:
	defb 003h,008h,000h	; b006

; ----------------------------------------------------------------------
; DATOS listas_B009: el principio de una lista de cuadros de la biblioteca: el
;   cambio de esta sala apunta a su cola, en 0xB00B
;   0xb009..0xb00b  (2 bytes)
DATA_listas_B009:
	defb 001h,002h	; b009

; ----------------------------------------------------------------------
; DATOS cambio_18_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 18 (partida 0x9733, 0x9746)
;   0xb00b..0xb013  (8 bytes)
DATA_cambio_18_datos:
	defb 001h,002h,086h,087h,090h,087h,090h,08fh	; b00b  ........

; ----------------------------------------------------------------------
; DATOS cambio_15_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 15 (partida 0x9733, 0x9746)
;   0xb013..0xb055  (66 bytes)
DATA_cambio_15_datos:
	defb 005h,004h,040h,040h,040h,040h,040h,040h,040h,040h,081h,082h,083h,084h,085h,086h	; b013  ..@@@@@@@@......
	defb 087h,088h,089h,08ah,08bh,08ch,040h,040h,040h,040h,081h,082h,083h,084h,085h,086h	; b023  ......@@@@......
	defb 087h,088h,04bh,04dh,04eh,04ch,040h,030h,031h,03bh,081h,082h,083h,084h,085h,086h	; b033  ..KMNL@01.......
	defb 087h,088h,04bh,04fh,050h,04ch,045h,039h,03ah,044h,040h,030h,031h,03bh,002h,002h	; b043  ..KOPLE9:D@01...
	defb 000h,001h	; b053

; ----------------------------------------------------------------------
; DATOS cambio_17_lista: la lista de cuadros del cambio 17 (partida 0x975A); 2
;   cuadros y el 0 final
;   0xb055..0xb058  (3 bytes)
DATA_cambio_17_lista:
	defb 008h,001h,000h	; b055

; ----------------------------------------------------------------------
; DATOS listas_B058: 2 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb058..0xb05f  (7 bytes)
DATA_listas_B058:
	defb 001h,000h,001h,001h,002h,002h,002h	; b058

; ----------------------------------------------------------------------
; DATOS cambio_17_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 17 (partida 0x9733, 0x9746)
;   0xb05f..0xb06d  (14 bytes)
DATA_cambio_17_datos:
	defb 002h,002h,0e2h,0e2h,0ebh,0edh,0e2h,0e2h,053h,054h,0e2h,056h,091h,092h	; b05f  ........ST.V..

; ----------------------------------------------------------------------
; DATOS cambios_fijos: los cambios del mapa que siempre corren: cuantos y 6
;   bytes cada uno (partida 0xA473); 1 bytes = 0 x 6 + 1 (02)
;   0xb06d..0xb06e  (1 bytes)
DATA_cambios_fijos:
	defb 002h	; b06d

; ----------------------------------------------------------------------
; DATOS dato_B06E: lo nombra el codigo de la sala: ld hl,0b06eh en 0xB225
;   0xb06e..0xb07a  (12 bytes)
DATA_dato_B06E:
	defb 055h,028h,051h,0b0h,05fh,0b0h,059h,028h,051h,0b0h,05fh,0b0h	; b06e  U(Q._.Y(Q._.

; ----------------------------------------------------------------------
; DATOS zonas: las zonas: 6 bytes (sonido, ?, fila, columna, alto, ancho;
;   partida 0x8A6B zonas_mira); 133 bytes = 22 x 6 + 0xFF (el final)
;   0xb07a..0xb0ff  (133 bytes)
DATA_zonas:
	defb 032h,002h,034h,052h,005h,001h,032h,003h,06dh,05ch,001h,002h,033h,000h,00eh,074h	; b07a  2.4R..2.m\..3..t
	defb 001h,002h,034h,000h,05dh,068h,001h,002h,039h,000h,034h,05dh,001h,002h,039h,001h	; b08a  ..4.]h..9.4]..9.
	defb 031h,05dh,001h,002h,039h,002h,036h,04eh,002h,002h,039h,003h,04dh,057h,001h,002h	; b09a  1]..9.6N..9.MW..
	defb 039h,004h,07eh,02ch,001h,002h,039h,005h,05eh,057h,002h,002h,039h,006h,018h,06fh	; b0aa  9.~,..9.^W..9..o
	defb 001h,002h,039h,007h,015h,06fh,001h,002h,039h,008h,006h,053h,001h,002h,035h,000h	; b0ba  ..9..o..9..S..5.
	defb 06fh,02ah,001h,006h,036h,000h,06dh,024h,001h,002h,036h,001h,06dh,027h,001h,002h	; b0ca  o*..6.m$..6.m'..
	defb 036h,002h,06dh,033h,001h,002h,037h,000h,034h,057h,001h,002h,037h,001h,033h,056h	; b0da  6.m3..7.4W..7.3V
	defb 001h,004h,037h,002h,035h,055h,001h,006h,038h,000h,02bh,055h,001h,002h,038h,001h	; b0ea  ..7.5U..8.+U..8.
	defb 02bh,059h,001h,002h,0ffh	; b0fa

; ----------------------------------------------------------------------
; DATOS guiones: la lista de guiones: la palabra 0 es la tabla de rutinas, las
;   demas los guiones de actor (partida 0x9AC6 guion_llama, 0x9ADA
;   guion_actor)
;   0xb0ff..0xb10d  (14 bytes)
DATA_guiones:
	defb 00dh,0b1h,0d0h,0b1h,0d0h,0b1h,096h,0b1h,098h,0b1h,0c3h,0b1h,053h,0b1h	; b0ff  ............S.

; ----------------------------------------------------------------------
; DATOS rutinas: la tabla de rutinas de la sala (primera palabra de la lista
;   de guiones)
;   0xb10d..0xb12f  (34 bytes)
DATA_rutinas:
	defb 055h,0b1h,0d0h,0b1h,02fh,0b1h,02fh,0b1h,074h,0b1h,02fh,0b1h,07eh,0b1h,0c6h,0b1h	; b10d  U..././.t./.~...
	defb 0ach,0b1h,074h,0b1h,089h,0b1h,0d9h,0b1h,0f9h,0b1h,0edh,0b1h,0b1h,0b1h,068h,0b1h	; b11d  ..t...........h.
	defb 0a1h,0b1h	; b12d

; ======================================================================
; CODIGO 0xb12f..0xb130  (1 bytes)
; ======================================================================


sala_orden_2:		; La rutina 2 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 2; la tabla 0xB10D)
	ret			;b12f   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS dato_B130: lo nombra el codigo de la sala: ld hl,0b130h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB1B1
;   0xb130..0xb137  (7 bytes)
DATA_dato_B130:
	defb 035h,050h,002h,005h,002h,032h,002h	; b130

; ----------------------------------------------------------------------
; DATOS dato_B137: lo nombra el codigo de la sala: ld hl,0b137h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB1B7
;   0xb137..0xb13e  (7 bytes)
DATA_dato_B137:
	defb 059h,067h,000h,006h,003h,032h,001h	; b137

; ----------------------------------------------------------------------
; DATOS dato_B13E: lo nombra el codigo de la sala: ld hl,0b13eh; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB1BD
;   0xb13e..0xb145  (7 bytes)
DATA_dato_B13E:
	defb 059h,06ah,001h,006h,003h,032h,000h	; b13e

; ----------------------------------------------------------------------
; DATOS dato_B145: lo nombra el codigo de la sala: ld hl,0b145h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB168
;   0xb145..0xb14c  (7 bytes)
DATA_dato_B145:
	defb 009h,074h,000h,006h,003h,038h,001h	; b145

; ----------------------------------------------------------------------
; DATOS dato_B14C: lo nombra el codigo de la sala: ld hl,0b14ch; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB16E
;   0xb14c..0xb153  (7 bytes)
DATA_dato_B14C:
	defb 009h,077h,001h,006h,003h,038h,001h	; b14c

; ----------------------------------------------------------------------
; DATOS guion_6: el guion de actor 6 (partida 0x9ADA guion_actor)
;   0xb153..0xb155  (2 bytes)
DATA_guion_6:
	defb 000h,0fdh	; b153

; ======================================================================
; CODIGO 0xb155..0xb160  (11 bytes)
; ======================================================================


sala_orden_0:		; La rutina 0 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 0; la tabla 0xB10D)
	ld a,006h		;b155   ; el jugador mira...
	ld (0c50fh),a		;b157   ; ...arriba (+0F = 6)
	ld hl,0b160h		;b15a   ; la salida de 0xB160...
	jp 00218h		;b15d   ; -> motor L_0218 | ...pedida (motor 0x0218 -> partida 0x98B6 salida_guion)

; ----------------------------------------------------------------------
; DATOS dato_B160: lo nombra el codigo de la sala: ld hl,0b160h; se lo pasa a
;   0x0218 (motor -> partida 0x98B6 salida_guion): una salida pedida por la
;   sala, a 0xC208 en 0xB15A
;   0xb160..0xb168  (8 bytes)
DATA_dato_B160:
	defb 0ffh,003h,008h,04ah,002h,002h,000h,03ch	; b160  ...J...<

; ======================================================================
; CODIGO 0xb168..0xb18f  (39 bytes)
; ======================================================================


sala_orden_15:		; La rutina 15 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 15; la tabla 0xB10D)
	ld hl,0b145h		;b168   ; los actores sueltos de 0xB145...
	call 0022ah		;b16b   ; -> motor L_022A | ...(motor 0x022A -> partida 0x9016 actor_suelto)
	ld hl,0b14ch		;b16e   ; ...y 0xB14C
	jp 0022ah		;b171   ; -> motor L_022A
sala_orden_4:		; La rutina 4 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 4; la tabla 0xB10D)
	ld a,001h		;b174   ; se van los actores con +1 = 1...
	call se_van_todos		;b176   ; ...(0xB2AF)
	ld a,000h		;b179   ; ...y los de +1 = 0
	jp se_van_todos		;b17b
sala_orden_6:		; La rutina 6 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 6; la tabla 0xB10D)
	ld a,005h		;b17e   ; IX = el actor con +1 = 5...
	call 08027h		;b180   ; -> partida L_8027 | ...(partida 0x9429 actor_con_1)
	ret c			;b183   ; no esta: nada
	ld a,004h		;b184   ; su guion = 4 desde el principio
	jp guion_desde_cero		;b186
sala_orden_10:		; La rutina 10 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 10; la tabla 0xB10D)
	ld hl,0b18fh		;b189   ; el actor suelto de 0xB18F...
	jp 0022ah		;b18c   ; -> motor L_022A | ...sale

; ----------------------------------------------------------------------
; DATOS dato_B18F: lo nombra el codigo de la sala: ld hl,0b18fh; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB189
;   0xb18f..0xb196  (7 bytes)
DATA_dato_B18F:
	defb 066h,02ch,005h,003h,002h,0ffh,000h	; b18f

; ----------------------------------------------------------------------
; DATOS guion_3: el guion de actor 3 (partida 0x9ADA guion_actor)
;   0xb196..0xb198  (2 bytes)
DATA_guion_3:
	defb 000h,0fdh	; b196

; ----------------------------------------------------------------------
; DATOS guion_4: el guion de actor 4 (partida 0x9ADA guion_actor)
;   0xb198..0xb1a1  (9 bytes)
DATA_guion_4:
	defb 002h,083h,08dh,003h,005h,08eh,003h,005h,0ffh	; b198  .........

; ======================================================================
; CODIGO 0xb1a1..0xb1c3  (34 bytes)
; ======================================================================


sala_orden_16:		; La rutina 16 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 16; la tabla 0xB10D)
	ld a,000h		;b1a1   ; los actores con +1 = 0 pasan de tipo 8 a 7...
	call tipo_8_a_7_todos		;b1a3   ; ...(0xB2C0)
	ld a,001h		;b1a6   ; ...y los de +1 = 1
	call tipo_8_a_7_todos		;b1a8
	ret			;b1ab   ; vuelve
sala_orden_8:		; La rutina 8 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 8; la tabla 0xB10D)
	ld a,002h		;b1ac   ; se van los actores con +1 = 2
	jp se_van_todos		;b1ae
sala_orden_14:		; La rutina 14 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 14; la tabla 0xB10D)
	ld hl,0b130h		;b1b1   ; los actores sueltos de 0xB130...
	call 0022ah		;b1b4   ; -> motor L_022A | ...(motor 0x022A)
	ld hl,0b137h		;b1b7   ; ...0xB137...
	call 0022ah		;b1ba   ; -> motor L_022A
	ld hl,0b13eh		;b1bd   ; ...y 0xB13E
	jp 0022ah		;b1c0   ; -> motor L_022A

; ----------------------------------------------------------------------
; DATOS guion_5: el guion de actor 5 (partida 0x9ADA guion_actor)
;   0xb1c3..0xb1c6  (3 bytes)
DATA_guion_5:
	defb 000h,083h,0fdh	; b1c3

; ======================================================================
; CODIGO 0xb1c6..0xb233  (109 bytes)
; ======================================================================


sala_orden_7:		; La rutina 7 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 7; la tabla 0xB10D)
	call jugador_guion_fe		;b1c6   ; el jugador quieto (guion 0xFE)
	ld a,063h		;b1c9   ; la vista pedida: fila 0x64...
	inc a			;b1cb
	ld (0c329h),a		;b1cc   ; ...(0xC329; partida 0x8816 vista_sigue)
	ret			;b1cf   ; vuelve
sala_orden_1:		; La rutina 1 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 1; la tabla 0xB10D)
	ld a,00ch		;b1d0   ; la paleta del combate 0x0C (0xC1C9, pagina1_d1 0x42A5)...
	ld (0c1c9h),a		;b1d2
	ld a,02ah		;b1d5   ; ...y el combate con el enemigo 0x2A
	jr combate_con		;b1d7
sala_orden_11:		; La rutina 11 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 11; la tabla 0xB10D)
	ld a,02bh		;b1d9   ; el combate con el enemigo 0x2B
	call combate_con		;b1db
	ret			;b1de   ; vuelve
combate_con:		; El combate con el enemigo A, sin actor (0xC21C = 0xFF), y 0xC1A1 = 1: empieza (estado 8)
	ld (0c21dh),a		;b1df   ; el enemigo
	ld a,0ffh		;b1e2   ; sin actor
	ld (0c21ch),a		;b1e4   ; 0xC21C combate_actor = A (el actor con el que empieza el combate (0xFF: un combate pedido con la variable 0x2056))
	ld a,001h		;b1e7   ; 0xC1A1 = 1
	ld (0c1a1h),a		;b1e9   ; 0xC1A1 pausa = A (distinto de 0: pausa (estado 8))
	ret			;b1ec   ; vuelve
sala_orden_13:		; La rutina 13 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 13; la tabla 0xB10D)
	call cambio_fijo_objeto		;b1ed   ; el cambio fijo del objeto (0xB205)
	ret c			;b1f0   ; no vale: nada
	ld a,011h		;b1f1   ; 0xC090 = 0x11...
	ld (0c090h),a		;b1f3
	jp 00206h		;b1f6   ; -> motor L_0206 | ...el cambio 0x11 del mapa, sin esperar a pintarlo (motor 0x0206 -> 0x3137)
sala_orden_12:		; La rutina 12 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 12; la tabla 0xB10D)
	call cambio_fijo_objeto		;b1f9   ; el cambio fijo del objeto (0xB205)
	ret c			;b1fc   ; no vale: nada
	ld a,011h		;b1fd   ; 0xC090 = 0x11...
	ld (0c090h),a		;b1ff
	jp 00203h		;b202   ; -> motor L_0203 | ...el cambio 0x11, pintandolo hasta que acaba (motor 0x0203 -> 0x3117)
cambio_fijo_objeto:		; Con N = 0xC092 - 0x17 (0 o 1; si no, acarreo): el estado del cambio fijo N (0xC237 + 2N) = 0xFF, 0 y la esquina de su entrada (0xB06E + 6N) a 0xAF7C
	ld a,(0c092h)		;b205   ; 0xC092 (partida 0x9908 objeto_usa)...
	sub 017h		;b208   ; ...- 0x17
	ret c			;b20a   ; menos: no vale (acarreo)
	cp 002h		;b20b   ; 2 o mas?
	ccf			;b20d   ; acarreo...
	ret c			;b20e   ; ...si: no vale
	push af			;b20f   ; se guarda N
	add a,a			;b210   ; x 2
	ld e,a			;b211   ; DE = 2N
	ld d,000h		;b212
	ld hl,0c237h		;b214   ; + 0xC237: su estado
	add hl,de			;b217
	ld (hl),0ffh		;b218   ; 0xFF...
	inc hl			;b21a
	ld (hl),000h		;b21b   ; ...y 0
	pop af			;b21d   ; N
	ld d,a			;b21e   ; x 6...
	add a,a			;b21f
	add a,d			;b220
	add a,a			;b221
	ld e,a			;b222   ; DE = 6N
	ld d,000h		;b223
	ld hl,0b06eh		;b225   ; + 0xB06E
	add hl,de			;b228
	ld bc,00002h		;b229   ; 2 bytes, la esquina...
	ld de,0af7ch		;b22c   ; ...a 0xAF7C
	ldir		;b22f
	and a			;b231   ; sin acarreo: vale
	ret			;b232   ; vuelve

; ----------------------------------------------------------------------
; DATOS cuadros: los cuadros: palabras a sus piezas (partida 0x9CE8 cuadro_de)
;   0xb233..0xb235  (2 bytes)
DATA_cuadros:
	defb 035h,0b2h	; b233

; ----------------------------------------------------------------------
; DATOS cuadro_1: las piezas del cuadro 1 (partida 0x9CE8 cuadro_de)
;   0xb235..0xb297  (98 bytes)
DATA_cuadro_1:
	defb 04fh,0b2h,057h,0b2h,057h,0b2h,05fh,0b2h,06fh,0b2h,06fh,0b2h,067h,0b2h,077h,0b2h	; b235  O.W.W._.o.o.g.w.
	defb 077h,0b2h,07fh,0b2h,08fh,0b2h,08fh,0b2h,087h,0b2h,0c1h,010h,048h,040h,070h,0c0h	; b245  w...........H@p.
	defb 000h,002h,001h,020h,048h,008h,018h,0e0h,048h,002h,001h,020h,048h,008h,018h,0c8h	; b255  ... H...H.. H...
	defb 070h,002h,001h,028h,050h,010h,008h,0e8h,050h,002h,001h,028h,050h,010h,008h,0d8h	; b265  p..(P...P..(P...
	defb 070h,002h,001h,020h,010h,008h,020h,0e0h,010h,002h,001h,020h,010h,008h,020h,0c0h	; b275  p.. .. .... .. .
	defb 070h,002h,001h,028h,018h,008h,010h,0e8h,018h,002h,001h,028h,018h,008h,010h,0d0h	; b285  p..(.......(....
	defb 070h,002h	; b295

; ======================================================================
; CODIGO 0xb297..0xb2cf  (56 bytes)
; ======================================================================


jugador_guion_fe:		; El jugador con el guion 0xFE (quieto) desde el principio
	ld a,0feh		;b297   ; 0xFE
	jr jugador_guion		;b299
jugador_guion_ff:		; El jugador con el guion 0xFF desde el principio; sin llamada encontrada en esta sala
	ld a,0ffh		;b29b   ; 0xFF
jugador_guion:		; El jugador (0xC500) con el guion A desde el principio
	ld ix,0c500h		;b29d   ; el jugador
guion_desde_cero:		; +2 = A, el guion del actor IX, desde el principio: +3, +0E y +5 a 0
	ld (ix+002h),a		;b2a1   ; el guion
	xor a			;b2a4   ; 0:
	ld (ix+003h),a		;b2a5   ; la orden,
	ld (ix+00eh),a		;b2a8   ; la espera
	ld (ix+005h),a		;b2ab   ; y las repeticiones
	ret			;b2ae   ; vuelve
se_van_todos:		; Cada actor con +1 = A se va: tipo 0 y un hueco mas (0xC337)
	push af			;b2af   ; se guarda A
	call 08027h		;b2b0   ; -> partida L_8027 | IX = un actor con +1 = A (partida 0x9429 actor_con_1)
	pop bc			;b2b3   ; B = A
	ret c			;b2b4   ; no hay mas: vuelve
	ld a,b			;b2b5   ; A
	ld (ix+000h),000h		;b2b6   ; tipo 0: se va
	ld hl,0c337h		;b2ba   ; un hueco mas...
	inc (hl)			;b2bd   ; ...(0xC337)
	jr se_van_todos		;b2be   ; otro
tipo_8_a_7_todos:		; Cada actor con +1 = A pasa de tipo 8 a 7 (partida 0x8051 -> 0x9493)
	push af			;b2c0   ; se guarda A
	call 08027h		;b2c1   ; -> partida L_8027 | IX = un actor con +1 = A (partida 0x9429 actor_con_1)
	jr c,L_B2CC		;b2c4   ; no hay mas: fin
	call 08051h		;b2c6   ; -> partida entrada_8051 | tipo 8 a 7
	pop af			;b2c9   ; A
	jr tipo_8_a_7_todos		;b2ca   ; otro
L_B2CC:
	pop af			;b2cc   ; A fuera de la pila
	ret			;b2cd   ; vuelve
sala_gancho:		; La rutina de la sala (0xAE14): con A = 0 e IX = un actor, acarreo si se pinta en la tabla de bloques (partida 0x84AB); con A = 1, por cada bloque del actor (HL = fila y columna dentro, 0x84EB/0x84F4); y en el area 15 (0x8B9D)
	ret			;b2ce   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS listas_B2CF: el principio de una lista de cuadros de la biblioteca: el
;   cambio de esta sala apunta a su cola, en 0xB2D2
;   0xb2cf..0xb2d2  (3 bytes)
DATA_listas_B2CF:
	defb 001h,001h,001h	; b2cf

; ----------------------------------------------------------------------
; DATOS cambio_16_lista: la lista de cuadros del cambio 16 (partida 0x975A)
;   0xb2d2..0xb2d5  (3 bytes)
DATA_cambio_16_lista:
	defb 001h,001h,000h	; b2d2

; ----------------------------------------------------------------------
; DATOS cambio_1_lista: la lista de cuadros del cambio 1 (partida 0x975A);
;   tambien cambio_3_lista; tambien cambio_7_lista; tambien cambio_9_lista;
;   tambien cambio_13_lista
;   0xb2d5..0xb2d9  (4 bytes)
DATA_cambio_1_lista:
	defb 002h,005h,001h,002h	; b2d5

; ----------------------------------------------------------------------
; DATOS cambio_2_lista: la lista de cuadros del cambio 2 (partida 0x975A);
;   tambien cambio_4_lista; tambien cambio_8_lista; tambien cambio_10_lista;
;   tambien cambio_14_lista
;   0xb2d9..0xb2dd  (4 bytes)
DATA_cambio_2_lista:
	defb 002h,005h,001h,000h	; b2d9

; ----------------------------------------------------------------------
; DATOS cambio_5_lista: la lista de cuadros del cambio 5 (partida 0x975A);
;   tambien cambio_11_lista
;   0xb2dd..0xb2e2  (5 bytes)
DATA_cambio_5_lista:
	defb 003h,005h,001h,002h,003h	; b2dd

; ----------------------------------------------------------------------
; DATOS cambio_6_lista: la lista de cuadros del cambio 6 (partida 0x975A);
;   tambien cambio_12_lista; 4 cuadros y el 0 final
;   0xb2e2..0xb2e7  (5 bytes)
DATA_cambio_6_lista:
	defb 003h,005h,002h,001h,000h	; b2e2

; ----------------------------------------------------------------------
; DATOS listas_B2E7: 1 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb2e7..0xb2f3  (12 bytes)
DATA_listas_B2E7:
	defb 004h,005h,001h,002h,003h,004h,004h,005h,003h,002h,001h,000h	; b2e7  ............

; ----------------------------------------------------------------------
; DATOS relleno_B2F3: ceros hasta 0xB400
;   0xb2f3..0xb400  (269 bytes)
DATA_relleno_B2F3:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2f3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b303  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b313  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b323  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b333  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b343  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b353  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b363  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b373  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b383  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b393  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3d3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3f3  .............

; ----------------------------------------------------------------------
; DATOS actores: la lista de actores (partida 0x9460 entrada_n): 12 bytes,
;   0xFF separa las partes; 0xB400-0xB7FF va en la partida guardada (partidas
;   0xD12B); 512 bytes = 42 x 12 + 8 (00 00 00 00 00 00 00 00)
;   0xb400..0xb600  (512 bytes)
DATA_actores:
	defb 002h,059h,067h,000h,0ffh,0ffh,0ffh,0ffh,006h,003h,032h,001h,002h,059h,06ah,001h	; b400  .Yg.......2..Yj.
	defb 0ffh,0ffh,0ffh,0ffh,006h,003h,032h,000h,002h,009h,074h,000h,0ffh,0ffh,0ffh,0ffh	; b410  ......2...t.....
	defb 006h,003h,0ffh,0ffh,002h,009h,077h,001h,0ffh,0ffh,0ffh,0ffh,006h,003h,0ffh,0ffh	; b420  ......w.........
	defb 0ffh,000h,01ch,072h,004h,019h,020h,068h,078h,000h,000h,032h,004h,002h,005h,059h	; b430  ...r.. hx..2...Y
	defb 003h,000h,00ch,056h,060h,005h,059h,018h,000h,002h,007h,05bh,003h,000h,00ch,058h	; b440  ...V`.Y....[...X
	defb 060h,007h,05bh,018h,000h,000h,00fh,053h,003h,00bh,014h,050h,05dh,00fh,053h,018h	; b450  `.[....S...P].S.
	defb 000h,000h,018h,05ch,003h,012h,020h,058h,060h,018h,05ch,018h,000h,000h,01fh,05ch	; b460  ...\.. X`.\....\
	defb 003h,018h,028h,058h,060h,01fh,05ch,018h,000h,000h,00fh,062h,003h,000h,018h,05fh	; b470  ..(X`.\....b..._
	defb 066h,00fh,062h,018h,000h,002h,017h,062h,003h,008h,020h,05fh,066h,017h,062h,018h	; b480  f.b....b.. _f.b.
	defb 000h,000h,020h,062h,003h,018h,028h,05fh,066h,020h,062h,018h,000h,002h,007h,068h	; b490  .. b..(_f b....h
	defb 003h,000h,018h,064h,06ch,007h,068h,018h,000h,002h,00eh,067h,003h,008h,018h,064h	; b4a0  ...dl.h....g...d
	defb 06ch,00eh,067h,018h,000h,000h,015h,067h,003h,010h,022h,064h,06ch,015h,067h,018h	; b4b0  l.g....g.."dl.g.
	defb 000h,002h,021h,068h,003h,018h,028h,064h,06ch,021h,068h,018h,000h,000h,024h,06ch	; b4c0  ..!h..(dl!h...$l
	defb 003h,020h,028h,06ah,078h,024h,06ch,018h,000h,000h,024h,073h,003h,020h,028h,070h	; b4d0  . (jx$l...$s. (p
	defb 07ch,024h,073h,018h,000h,002h,023h,07ch,003h,01ch,028h,078h,080h,023h,07ch,018h	; b4e0  |$s...#|..(x.#|.
	defb 000h,000h,01ch,07ch,003h,01ch,022h,078h,080h,01ch,07ch,018h,000h,000h,02eh,051h	; b4f0  ...|.."x..|....Q
	defb 003h,028h,032h,04ch,054h,02eh,051h,018h,000h,000h,02eh,05eh,003h,028h,031h,05ah	; b500  .(2LT.Q....^.(1Z
	defb 062h,02eh,05eh,018h,000h,000h,03ah,059h,003h,038h,03eh,04eh,062h,03ah,059h,018h	; b510  b.^...:Y.8>Nb:Y.
	defb 000h,000h,03ch,056h,003h,03ah,040h,054h,05ch,03ch,056h,018h,000h,000h,041h,057h	; b520  ..<V.:@T\<V...AW
	defb 003h,03ch,044h,054h,05ch,041h,057h,018h,000h,000h,042h,058h,003h,03eh,046h,054h	; b530  .<DT\AW...BX.>FT
	defb 05ch,042h,058h,018h,000h,000h,043h,057h,003h,040h,046h,054h,05ch,043h,057h,018h	; b540  \BX...CW.@FT\CW.
	defb 000h,000h,046h,058h,003h,044h,04bh,054h,05ch,046h,058h,018h,000h,000h,047h,058h	; b550  ..FX.DKT\FX...GX
	defb 003h,046h,04ah,054h,05ch,047h,058h,018h,000h,000h,04bh,055h,003h,049h,04dh,04eh	; b560  .FJT\GX...KU.IMN
	defb 057h,04bh,055h,018h,000h,000h,04bh,05ch,003h,049h,04dh,058h,062h,04bh,05ch,018h	; b570  WKU...K\.IMXbK\.
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b580  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b590  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5f0  ................
