; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d2_35 (se ejecuta en 0xAE00)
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
	defb 02ch,0aeh,000h,0b4h,038h,0b1h,0b1h,0aeh,016h,0afh,04eh,0b1h,0a3h,0b2h,05ah,0aeh	; ae00  ,...8.....N...Z.
	defb 0c9h,0b2h,063h,0aeh,0c9h,0b2h,04ah,0aeh	; ae10  ..c...J.

; ----------------------------------------------------------------------
; DATOS modos: los modos de las partes: 5 bytes por modo (partida 0x99E0
;   parte_modo, lista fija 0xAE18); 20 bytes = 4 x 5
;   0xae18..0xae2c  (20 bytes)
DATA_modos:
	defb 003h,029h,04ah,001h,002h,004h,023h,036h,000h,042h,005h,02ah,040h,000h,042h,084h	; ae18  .)J...#6.B.*@.B.
	defb 023h,036h,000h,042h	; ae28

; ----------------------------------------------------------------------
; DATOS partes: las partes de la sala: modo y limites (partida 0x99B4
;   parte_prepara); 30 bytes = 6 x 5
;   0xae2c..0xae4a  (30 bytes)
DATA_partes:
	defb 000h,0ffh,058h,0ffh,060h,003h,0ffh,026h,05fh,07eh,001h,057h,07eh,0ffh,01eh,002h	; ae2c  ..X.`..&_~.W~...
	defb 025h,038h,05fh,07eh,001h,037h,04ah,05fh,07eh,002h,049h,05ch,05fh,07eh	; ae3c  %8_~.7J_~.I\_~

; ----------------------------------------------------------------------
; DATOS paletas: las paletas de las partes: 8 bytes por parte (partida 0x9A59
;   parte_paleta); 16 bytes = 2 x 8
;   0xae4a..0xae5a  (16 bytes)
DATA_paletas:
	defb 022h,002h,074h,003h,007h,003h,072h,005h,074h,003h,022h,002h,007h,003h,072h,005h	; ae4a  ".t...r.t."...r.

; ----------------------------------------------------------------------
; DATOS tramos: los tramos: 4 bytes (fila desde, hasta, columna desde, hasta;
;   partida 0x955F tramo_busca); 9 bytes = 2 x 4 + 0xFF (el final)
;   0xae5a..0xae63  (9 bytes)
DATA_tramos:
	defb 000h,01ch,060h,080h,01ch,026h,060h,080h,0ffh	; ae5a  ..`..&`..

; ----------------------------------------------------------------------
; DATOS clases: las clases de actor: 6 bytes (partida 0x8FB7 clase); 78 bytes
;   = 13 x 6
;   0xae63..0xaeb1  (78 bytes)
DATA_clases:
	defb 022h,020h,000h,004h,022h,000h,022h,040h,000h,004h,022h,000h,022h,060h,000h,004h	; ae63  " .."."@.."."`..
	defb 022h,000h,022h,080h,000h,004h,022h,000h,022h,0a0h,000h,004h,022h,000h,022h,0c1h	; ae73  "."..."."...".".
	defb 000h,004h,0a3h,000h,023h,056h,001h,006h,080h,080h,022h,06eh,001h,006h,081h,000h	; ae83  ....#V...."n....
	defb 032h,08eh,001h,006h,081h,000h,022h,000h,000h,002h,000h,000h,023h,056h,001h,006h	; ae93  2.....".....#V..
	defb 000h,080h,022h,06eh,001h,006h,001h,000h,032h,08eh,001h,006h,001h,000h	; aea3  .."n....2.....

; ----------------------------------------------------------------------
; DATOS salidas: las salidas: 10 bytes cada una hasta 0xFF (partida 0x8B00
;   salidas_mira); 101 bytes = 10 x 10 + 0xFF (el final)
;   0xaeb1..0xaf16  (101 bytes)
DATA_salidas:
	defb 000h,0ffh,050h,022h,001h,002h,000h,005h,046h,012h,000h,006h,03fh,010h,001h,002h	; aeb1  ..P"....F...?...
	defb 000h,002h,032h,002h,007h,0ffh,03ch,02ch,001h,002h,000h,002h,030h,01dh,008h,0ffh	; aec1  ..2...<,....0...
	defb 006h,01fh,001h,002h,000h,002h,000h,011h,005h,0ffh,007h,04dh,001h,002h,000h,002h	; aed1  ...........M....
	defb 000h,040h,004h,0ffh,025h,06eh,001h,002h,001h,000h,0ffh,060h,009h,0ffh,037h,06eh	; aee1  .@..%n.....`..7n
	defb 001h,002h,003h,000h,026h,060h,002h,0ffh,047h,06fh,001h,002h,004h,000h,038h,060h	; aef1  ....&`..Go....8`
	defb 003h,0ffh,059h,06fh,001h,002h,005h,000h,04ah,060h,006h,0ffh,02bh,052h,001h,002h	; af01  ..Yo....J`..+R..
	defb 000h,002h,022h,042h,0ffh	; af11

; ----------------------------------------------------------------------
; DATOS cambios: los cambios del mapa por numero: 6 bytes (partida 0x96F1
;   cambio_entrada); 244 bytes = 40 x 6 + 4 (4a b0 94 d9)
;   0xaf16..0xb00a  (244 bytes)
DATA_cambios:
	defb 010h,03eh,0d0h,0b2h,00ah,0b0h,010h,03eh,0d4h,0b2h,00ah,0b0h,02ch,03bh,0d0h,0b2h	; af16  .>.....>....,...
	defb 00ah,0b0h,02ch,03bh,0d4h,0b2h,00ah,0b0h,04dh,006h,0d0h,0b2h,00ah,0b0h,04dh,006h	; af26  ..,.....M.....M.
	defb 0d4h,0b2h,00ah,0b0h,06dh,024h,0e2h,0b2h,04eh,0b0h,06dh,024h,0e8h,0b2h,04eh,0b0h	; af36  ....m$..N.m$..N.
	defb 06fh,020h,0d0h,0b2h,02ch,0b0h,06fh,020h,0d4h,0b2h,02ch,0b0h,064h,014h,0d0h,0b2h	; af46  o ..,.o ..,.d...
	defb 03ah,0b0h,064h,014h,0d4h,0b2h,03ah,0b0h,06dh,01fh,0cdh,0b2h,078h,0b0h,06dh,01fh	; af56  :.d...:.m...x.m.
	defb 0cah,0b2h,078h,0b0h,076h,01bh,0d0h,0b2h,018h,0b0h,076h,01bh,0d4h,0b2h,018h,0b0h	; af66  ..x.v.....v.....
	defb 061h,001h,013h,005h,09fh,02ch,061h,001h,013h,005h,081h,02ch,030h,002h,0cah,0b2h	; af76  a....,a....,0...
	defb 000h,0b0h,030h,002h,0cdh,0b2h,000h,0b0h,00ch,028h,0cah,0b2h,000h,0b0h,00ch,028h	; af86  ..0......(.....(
	defb 0cdh,0b2h,000h,0b0h,05ch,04bh,0cah,0b2h,000h,0b0h,05ch,04bh,0cdh,0b2h,000h,0b0h	; af96  ....\K....\K....
	defb 067h,001h,013h,016h,087h,02ch,067h,001h,013h,016h,0a5h,02ch,06eh,001h,082h,0b0h	; afa6  g....,g....,n...
	defb 0b6h,0b0h,06eh,001h,004h,008h,040h,02ch,071h,001h,004h,002h,043h,02eh,070h,001h	; afb6  ..n...@,q...C.p.
	defb 004h,004h,042h,02eh,06fh,001h,004h,006h,041h,02eh,06eh,001h,004h,008h,040h,02eh	; afc6  ..B.o...A.n...@.
	defb 06eh,001h,094h,0b0h,0b6h,0b0h,06eh,001h,004h,008h,040h,030h,06eh,001h,004h,008h	; afd6  n.....n...@0n...
	defb 040h,032h,06eh,001h,004h,008h,040h,034h,06eh,001h,004h,008h,040h,036h,06eh,001h	; afe6  @2n...@4n...@6n.
	defb 004h,008h,040h,038h,06eh,001h,004h,008h,040h,03ah,002h,002h,09bh,09ch,0b1h,0b4h	; aff6  ..@8n...@:......
	defb 04ah,0b0h,094h,0d9h	; b006

; ----------------------------------------------------------------------
; DATOS cambio_1_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 1 (partida 0x9733, 0x9746); tambien cambio_2_datos;
;   tambien cambio_3_datos; tambien cambio_4_datos; tambien cambio_5_datos;
;   tambien cambio_6_datos
;   0xb00a..0xb018  (14 bytes)
DATA_cambio_1_datos:
	defb 002h,002h,098h,098h,099h,099h,0e2h,096h,0e3h,097h,020h,020h,029h,043h	; b00a  ..........  )C

; ----------------------------------------------------------------------
; DATOS cambio_15_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 15 (partida 0x9733, 0x9746); tambien cambio_16_datos
;   0xb018..0xb02c  (20 bytes)
DATA_cambio_15_datos:
	defb 003h,002h,00ch,00ch,0b7h,0b7h,0b8h,0b8h,00ch,030h,0b7h,027h,0b8h,02dh,030h,030h	; b018  .........0.'.-00
	defb 030h,027h,026h,02dh	; b028

; ----------------------------------------------------------------------
; DATOS cambio_9_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 9 (partida 0x9733, 0x9746); tambien cambio_10_datos
;   0xb02c..0xb03a  (14 bytes)
DATA_cambio_9_datos:
	defb 002h,002h,01fh,01fh,078h,078h,01fh,031h,078h,031h,031h,031h,031h,031h	; b02c  ....xx.1x11111

; ----------------------------------------------------------------------
; DATOS cambio_11_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 11 (partida 0x9733, 0x9746); tambien cambio_12_datos
;   0xb03a..0xb04e  (20 bytes)
DATA_cambio_11_datos:
	defb 003h,002h,019h,01ah,083h,084h,085h,086h,01ah,02ch,084h,02ch,086h,02dh,028h,02ch	; b03a  .........,.,.-(,
	defb 028h,02ch,026h,02dh	; b04a

; ----------------------------------------------------------------------
; DATOS cambio_7_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 7 (partida 0x9733, 0x9746); tambien cambio_8_datos
;   0xb04e..0xb078  (42 bytes)
DATA_cambio_7_datos:
	defb 002h,004h,00bh,00bh,00bh,00bh,0d7h,0d7h,0d7h,0d7h,00bh,005h,01eh,00bh,0d7h,0d8h	; b04e  ................
	defb 0d9h,0d7h,00bh,031h,031h,00bh,0d7h,031h,031h,0d7h,005h,031h,031h,009h,0d8h,031h	; b05e  ...11..11..11..1
	defb 031h,0d9h,031h,031h,031h,031h,031h,031h,031h,031h	; b06e  1.11111111

; ----------------------------------------------------------------------
; DATOS cambio_13_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 13 (partida 0x9733, 0x9746); tambien cambio_14_datos
;   0xb078..0xb138  (192 bytes)
DATA_cambio_13_datos:
	defb 002h,002h,00fh,010h,090h,090h,01ch,01dh,090h,090h,010h,004h,000h,001h,000h,001h	; b078  ................
	defb 000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,020h,006h,002h,002h	; b088  ............ ...
	defb 002h,002h,002h,002h,002h,002h,003h,003h,002h,002h,003h,002h,003h,003h,002h,003h	; b098  ................
	defb 003h,003h,003h,003h,003h,003h,003h,003h,002h,002h,002h,002h,002h,002h,004h,008h	; b0a8  ................
	defb 0a6h,0dch,08ah,0a6h,0a6h,08ah,0a6h,08ah,0dch,08ah,0a6h,0a6h,0d5h,0a6h,08ah,0d5h	; b0b8  ................
	defb 0d5h,0dch,08ah,0a6h,0a6h,0a6h,08ah,0a6h,0a6h,08ah,0d5h,0a6h,0dch,08ah,0dch,0a6h	; b0c8  ................
	defb 0dch,0a6h,0dch,08ah,0a6h,0dch,08ah,0d5h,0a6h,0dch,0d5h,08ah,0a6h,0a6h,0dch,0a6h	; b0d8  ................
	defb 0a6h,08ah,0a6h,0d5h,08ah,0dch,0a6h,0dch,0d5h,0dch,08ah,0dch,0a6h,0d5h,0a6h,0dch	; b0e8  ................
	defb 0cbh,0cbh,0cbh,0cbh,0f3h,0f4h,0cbh,0cbh,0cbh,0cbh,0cbh,0cbh,0f5h,0f6h,0cbh,0cbh	; b0f8  ................
	defb 0fah,0fah,0f9h,0f9h,0f7h,0f8h,0fah,0f9h,0fbh,0fch,0feh,0feh,0fch,0fbh,0fch,0feh	; b108  ................
	defb 0cbh,0cbh,0cbh,0cbh,0ddh,0f4h,0cbh,0cbh,0cbh,0dfh,0e0h,0e1h,0deh,0f6h,0cbh,0cbh	; b118  ................
	defb 0fah,0e2h,0e3h,0f9h,0f7h,0f8h,0fah,0f9h,0fbh,0fch,0feh,0feh,0fch,0fbh,0fch,0feh	; b128  ................

; ----------------------------------------------------------------------
; DATOS cambios_fijos: los cambios del mapa que siempre corren: cuantos y 6
;   bytes cada uno (partida 0xA473); 7 bytes = 1 x 6 + 1 (b1)
;   0xb138..0xb13f  (7 bytes)
DATA_cambios_fijos:
	defb 001h,00fh,03dh,03fh,0b1h,044h,0b1h	; b138

; ----------------------------------------------------------------------
; DATOS cambio_fijo_1_lista: la lista de cuadros del cambio_fijo 1 (partida
;   0x975A); 2 cuadros y el 0 final
;   0xb13f..0xb142  (3 bytes)
DATA_cambio_fijo_1_lista:
	defb 003h,005h,000h	; b13f

; ----------------------------------------------------------------------
; DATOS listas_B142: 2 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb142..0xb144  (2 bytes)
DATA_listas_B142:
	defb 000h,001h	; b142

; ----------------------------------------------------------------------
; DATOS cambio_fijo_1_datos: alto, ancho y los cuadros (alto x ancho bloques
;   cada uno) del cambio_fijo 1 (partida 0x9733, 0x9746)
;   0xb144..0xb14e  (10 bytes)
DATA_cambio_fijo_1_datos:
	defb 001h,004h,087h,088h,089h,08ah,0edh,0eeh,0efh,0f0h	; b144  ..........

; ----------------------------------------------------------------------
; DATOS zonas: las zonas: 6 bytes (sonido, ?, fila, columna, alto, ancho;
;   partida 0x8A6B zonas_mira); 295 bytes = 49 x 6 + 0xFF (el final)
;   0xb14e..0xb275  (295 bytes)
DATA_zonas:
	defb 01ch,000h,041h,00eh,001h,002h,01ch,001h,040h,010h,001h,002h,01ch,002h,03dh,02ch	; b14e  ..A.....@.....=,
	defb 001h,002h,01ch,003h,008h,04dh,001h,002h,01ch,004h,024h,06eh,001h,002h,01ch,005h	; b15e  .....M....$n....
	defb 017h,064h,001h,002h,01ch,006h,022h,06fh,001h,002h,01ch,007h,020h,06fh,001h,002h	; b16e  .d...."o.... o..
	defb 01ch,008h,01eh,076h,001h,002h,01ch,009h,01bh,076h,001h,002h,053h,000h,054h,06fh	; b17e  ...v.....v..S.To
	defb 001h,002h,053h,001h,006h,01fh,001h,002h,053h,002h,059h,06fh,001h,002h,053h,003h	; b18e  ..S.....S.Yo..S.
	defb 058h,06fh,001h,002h,053h,004h,007h,01fh,001h,002h,018h,000h,02bh,06bh,001h,002h	; b19e  Xo..S.......+k..
	defb 018h,001h,02bh,052h,001h,002h,018h,002h,037h,06eh,001h,002h,018h,003h,036h,06eh	; b1ae  ..+R....7n....6n
	defb 001h,002h,018h,004h,02ch,052h,001h,002h,01bh,001h,00ch,06fh,001h,002h,01bh,001h	; b1be  ....,R.....o....
	defb 00fh,069h,001h,002h,01bh,001h,012h,075h,001h,002h,01bh,002h,02eh,067h,001h,002h	; b1ce  .i.....u.....g..
	defb 01bh,003h,00ch,077h,001h,002h,01bh,004h,009h,06dh,001h,002h,01bh,008h,035h,063h	; b1de  ...w.....m....5c
	defb 001h,002h,01bh,009h,035h,06bh,001h,002h,01bh,00ah,035h,071h,001h,002h,01bh,00ah	; b1ee  ....5k....5q....
	defb 035h,075h,001h,002h,01bh,016h,04ch,037h,001h,002h,01bh,017h,02eh,079h,001h,002h	; b1fe  5u....L7.....y..
	defb 01bh,018h,02eh,063h,001h,002h,052h,000h,050h,01fh,001h,002h,01eh,000h,042h,072h	; b20e  ...c..R.P.....Br
	defb 001h,002h,01eh,001h,046h,06fh,001h,002h,01eh,002h,047h,06fh,001h,002h,05bh,000h	; b21e  ....Fo....Go..[.
	defb 006h,048h,001h,002h,05bh,001h,022h,06dh,001h,002h,014h,002h,005h,063h,001h,003h	; b22e  .H..[."m.....c..
	defb 014h,003h,00bh,067h,001h,002h,014h,003h,00bh,071h,001h,002h,014h,003h,00bh,07bh	; b23e  ...g.....q.....{
	defb 001h,002h,014h,004h,00fh,067h,001h,002h,014h,004h,00fh,071h,001h,002h,014h,004h	; b24e  .....g.....q....
	defb 00fh,07bh,001h,002h,021h,000h,004h,030h,001h,002h,021h,001h,02ah,00ch,001h,002h	; b25e  .{..!..0..!.*...
	defb 021h,002h,04dh,05ch,001h,002h,0ffh	; b26e

; ----------------------------------------------------------------------
; DATOS rutinas: la tabla de rutinas de la sala (primera palabra de la lista
;   de guiones)
;   0xb275..0xb279  (4 bytes)
DATA_rutinas:
	defb 079h,0b2h,08ah,0b2h	; b275

; ======================================================================
; CODIGO 0xb279..0xb29b  (34 bytes)
; ======================================================================


sala_orden_0:		; La rutina 0 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 0; la tabla 0xB275)
	ld a,(0c320h)		;b279   ; la fila de lo alto de la pantalla...
	cp 004h		;b27c   ; ...menos de 4?
	ret c			;b27e   ; si: nada
	ld a,001h		;b27f   ; el jugador, con el guion 1
	ld (0c502h),a		;b281
	ld hl,0b29bh		;b284   ; el actor de 0xB29B...
	jp 08057h		;b287   ; -> partida entrada_8057 | ...junto al jugador (partida 0xA316 suelto_junto)
sala_orden_1:		; La rutina 1 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 1; la tabla 0xB275)
	ld a,(0c320h)		;b28a   ; la fila de lo alto de la pantalla...
	cp 001h		;b28d   ; ...0?
	ret c			;b28f   ; si: nada
	ld a,002h		;b290   ; el jugador, con el guion 2
	ld (0c502h),a		;b292
	ld hl,0b29fh		;b295   ; el actor de 0xB29F...
	jp 08057h		;b298   ; -> partida entrada_8057 | ...junto al jugador

; ----------------------------------------------------------------------
; DATOS dato_B29B: lo nombra el codigo de la sala: ld hl,0b29bh; se lo pasa a
;   0x8057 (partida 0xA316 suelto_junto): un actor suelto junto al jugador en
;   0xB284
;   0xb29b..0xb29f  (4 bytes)
DATA_dato_B29B:
	defb 000h,000h,009h,003h	; b29b

; ----------------------------------------------------------------------
; DATOS dato_B29F: lo nombra el codigo de la sala: ld hl,0b29fh; se lo pasa a
;   0x8057 (partida 0xA316 suelto_junto): un actor suelto junto al jugador en
;   0xB295
;   0xb29f..0xb2a3  (4 bytes)
DATA_dato_B29F:
	defb 000h,000h,009h,004h	; b29f

; ----------------------------------------------------------------------
; DATOS guiones: la lista de guiones: la palabra 0 es la tabla de rutinas, las
;   demas los guiones de actor (partida 0x9AC6 guion_llama, 0x9ADA
;   guion_actor)
;   0xb2a3..0xb2ad  (10 bytes)
DATA_guiones:
	defb 075h,0b2h,0adh,0b2h,0b6h,0b2h,0bfh,0b2h,0c4h,0b2h	; b2a3  u.........

; ----------------------------------------------------------------------
; DATOS guion_1: el guion de actor 1 (partida 0x9ADA guion_actor)
;   0xb2ad..0xb2b6  (9 bytes)
DATA_guion_1:
	defb 000h,086h,004h,005h,001h,005h,084h,085h,0ffh	; b2ad  .........

; ----------------------------------------------------------------------
; DATOS guion_2: el guion de actor 2 (partida 0x9ADA guion_actor)
;   0xb2b6..0xb2bf  (9 bytes)
DATA_guion_2:
	defb 000h,086h,004h,005h,001h,005h,084h,085h,0ffh	; b2b6  .........

; ----------------------------------------------------------------------
; DATOS guion_3: el guion de actor 3 (partida 0x9ADA guion_actor)
;   0xb2bf..0xb2c4  (5 bytes)
DATA_guion_3:
	defb 000h,084h,000h,00ch,0ffh	; b2bf

; ----------------------------------------------------------------------
; DATOS guion_4: el guion de actor 4 (partida 0x9ADA guion_actor)
;   0xb2c4..0xb2c9  (5 bytes)
DATA_guion_4:
	defb 000h,084h,000h,00ch,0ffh	; b2c4

; ======================================================================
; CODIGO 0xb2c9..0xb2ca  (1 bytes)
; ======================================================================


sala_gancho:		; La rutina de la sala (0xAE14): con A = 0 e IX = un actor, acarreo si se pinta en la tabla de bloques (partida 0x84AB); con A = 1, por cada bloque del actor (HL = fila y columna dentro, 0x84EB/0x84F4); y en el area 15 (0x8B9D)
	ret			;b2c9   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS cambio_14_lista: la lista de cuadros del cambio 14 (partida 0x975A)
;   0xb2ca..0xb2cd  (3 bytes)
DATA_cambio_14_lista:
	defb 001h,001h,001h	; b2ca

; ----------------------------------------------------------------------
; DATOS cambio_13_lista: la lista de cuadros del cambio 13 (partida 0x975A)
;   0xb2cd..0xb2d0  (3 bytes)
DATA_cambio_13_lista:
	defb 001h,001h,000h	; b2cd

; ----------------------------------------------------------------------
; DATOS cambio_1_lista: la lista de cuadros del cambio 1 (partida 0x975A);
;   tambien cambio_3_lista; tambien cambio_5_lista; tambien cambio_9_lista;
;   tambien cambio_11_lista; tambien cambio_15_lista
;   0xb2d0..0xb2d4  (4 bytes)
DATA_cambio_1_lista:
	defb 002h,005h,001h,002h	; b2d0

; ----------------------------------------------------------------------
; DATOS cambio_2_lista: la lista de cuadros del cambio 2 (partida 0x975A);
;   tambien cambio_4_lista; tambien cambio_6_lista; tambien cambio_10_lista;
;   tambien cambio_12_lista; tambien cambio_16_lista; 3 cuadros y el 0 final
;   0xb2d4..0xb2d8  (4 bytes)
DATA_cambio_2_lista:
	defb 002h,005h,001h,000h	; b2d4

; ----------------------------------------------------------------------
; DATOS listas_B2D8: 1 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb2d8..0xb2e2  (10 bytes)
DATA_listas_B2D8:
	defb 003h,005h,001h,002h,003h,003h,005h,002h,001h,000h	; b2d8  ..........

; ----------------------------------------------------------------------
; DATOS cambio_7_lista: la lista de cuadros del cambio 7 (partida 0x975A)
;   0xb2e2..0xb2e8  (6 bytes)
DATA_cambio_7_lista:
	defb 004h,005h,001h,002h,003h,004h	; b2e2

; ----------------------------------------------------------------------
; DATOS cambio_8_lista: la lista de cuadros del cambio 8 (partida 0x975A); 5
;   cuadros y el 0 final
;   0xb2e8..0xb2ee  (6 bytes)
DATA_cambio_8_lista:
	defb 004h,005h,003h,002h,001h,000h	; b2e8

; ----------------------------------------------------------------------
; DATOS relleno_B2EE: ceros hasta 0xB400
;   0xb2ee..0xb400  (274 bytes)
DATA_relleno_B2EE:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2ee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b30e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b31e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b32e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b33e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b34e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b35e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b36e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b37e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b38e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b39e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3be  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ee  ................
	defb 000h,000h	; b3fe

; ----------------------------------------------------------------------
; DATOS actores: la lista de actores (partida 0x9460 entrada_n): 12 bytes,
;   0xFF separa las partes; 0xB400-0xB7FF va en la partida guardada (partidas
;   0xD12B); 512 bytes = 42 x 12 + 8 (00 00 00 00 00 00 00 00)
;   0xb400..0xb600  (512 bytes)
DATA_actores:
	defb 000h,00bh,004h,000h,009h,00fh,001h,012h,000h,000h,01bh,00dh,000h,00ah,044h,000h	; b400  ..............D.
	defb 008h,00dh,040h,04ah,000h,000h,01bh,013h,000h,00ah,058h,001h,008h,00dh,04fh,05dh	; b410  ..@J......X...O]
	defb 000h,000h,01bh,015h,000h,033h,04bh,002h,030h,03ah,047h,04eh,000h,000h,01bh,012h	; b420  .....3K.0:GN....
	defb 000h,048h,013h,000h,042h,04dh,012h,015h,000h,000h,01bh,00eh,000h,04ch,00eh,002h	; b430  .H..BM.......L..
	defb 045h,04fh,00bh,012h,000h,000h,01bh,010h,000h,053h,016h,000h,052h,056h,00fh,026h	; b440  EO.......S..RV.&
	defb 000h,000h,01bh,011h,000h,04ch,027h,000h,042h,04fh,024h,02ch,000h,000h,01bh,00fh	; b450  .....L'.BO$,....
	defb 000h,050h,03eh,001h,04ch,054h,03bh,043h,000h,000h,01bh,014h,000h,017h,063h,005h	; b460  .P>.LT.C......c.
	defb 016h,019h,060h,068h,000h,000h,01bh,000h,000h,021h,062h,004h,01eh,028h,060h,065h	; b470  ..`h.....!b..(`e
	defb 000h,000h,01bh,005h,000h,041h,068h,003h,03eh,045h,064h,06bh,000h,000h,01bh,00bh	; b480  .....Ah.>Edk....
	defb 000h,018h,010h,00ch,013h,01eh,00ah,014h,018h,010h,036h,000h,000h,01ah,01ah,007h	; b490  ..........6.....
	defb 013h,01eh,013h,028h,01ah,01ah,00eh,000h,000h,019h,024h,00ch,013h,01eh,013h,02ch	; b4a0  ...(......$....,
	defb 019h,024h,036h,000h,000h,023h,018h,00ch,01ch,030h,00eh,020h,023h,018h,036h,000h	; b4b0  .$6..#...0. #.6.
	defb 000h,025h,01fh,007h,01fh,02ah,014h,024h,025h,01fh,00eh,000h,000h,028h,022h,00ch	; b4c0  .%...*.$%....(".
	defb 020h,030h,018h,02ch,028h,022h,036h,000h,000h,018h,03ah,00bh,010h,020h,034h,042h	; b4d0   0.,("6...:.. 4B
	defb 018h,03ah,00eh,000h,000h,014h,044h,00bh,00fh,020h,03eh,050h,014h,044h,00eh,000h	; b4e0  .:....D.. >P.D..
	defb 000h,01ch,04ch,00ah,019h,022h,043h,053h,01ch,04ch,00dh,000h,000h,017h,057h,00bh	; b4f0  ..L.."CS.L....W.
	defb 012h,020h,04fh,060h,017h,057h,00eh,000h,000h,008h,031h,006h,004h,010h,02eh,038h	; b500  . O`.W....1....8
	defb 008h,031h,00dh,000h,000h,018h,030h,006h,00fh,01fh,02dh,033h,018h,030h,00dh,000h	; b510  .1....0...-3.0..
	defb 000h,025h,036h,006h,022h,028h,02dh,040h,026h,036h,00dh,000h,000h,02ch,036h,006h	; b520  .%6."(-@&6...,6.
	defb 028h,034h,032h,040h,02ch,036h,00dh,000h,000h,03ch,038h,006h,037h,045h,032h,040h	; b530  (42@,6...<8.7E2@
	defb 03ch,038h,00dh,000h,000h,02ch,03ch,00bh,020h,038h,038h,044h,02ch,03ch,00eh,000h	; b540  <8...,<. 88D,<..
	defb 000h,032h,035h,00bh,020h,040h,030h,03ch,032h,035h,00eh,000h,0ffh,000h,000h,000h	; b550  .25. @0<25......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b560  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b570  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b580  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b590  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5f0  ................
