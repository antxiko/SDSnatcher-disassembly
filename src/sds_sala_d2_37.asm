; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d2_37 (se ejecuta en 0xAE00)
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
	defb 027h,0aeh,000h,0b4h,099h,0b0h,07fh,0aeh,00ch,0afh,09ah,0b0h,067h,0b1h,07ch,0b3h	; ae00  '...........g.|.
	defb 000h,0b3h,043h,0aeh,0e9h,0b3h,03bh,0aeh	; ae10  ..C.....

; ----------------------------------------------------------------------
; DATOS modos: los modos de las partes: 5 bytes por modo (partida 0x99E0
;   parte_modo, lista fija 0xAE18); 15 bytes = 3 x 5
;   0xae18..0xae27  (15 bytes)
DATA_modos:
	defb 094h,02bh,051h,001h,005h,086h,02bh,051h,001h,007h,08dh,02bh,051h,001h,010h	; ae18  .+Q...+Q...+Q..

; ----------------------------------------------------------------------
; DATOS partes: las partes de la sala: modo y limites (partida 0x99B4
;   parte_prepara); 20 bytes = 4 x 5
;   0xae27..0xae3b  (20 bytes)
DATA_partes:
	defb 000h,0ffh,060h,03fh,080h,002h,0ffh,048h,0ffh,040h,002h,047h,078h,0ffh,040h,001h	; ae27  ..`?...H.@.Gx.@.
	defb 05fh,078h,050h,080h	; ae37

; ----------------------------------------------------------------------
; DATOS paletas: las paletas de las partes: 8 bytes por parte (partida 0x9A59
;   parte_paleta); 8 bytes = 1 x 8
;   0xae3b..0xae43  (8 bytes)
DATA_paletas:
	defb 022h,002h,001h,004h,007h,003h,040h,001h	; ae3b  ".....@.

; ----------------------------------------------------------------------
; DATOS clases: las clases de actor: 6 bytes (partida 0x8FB7 clase); 60 bytes
;   = 10 x 6
;   0xae43..0xae7f  (60 bytes)
DATA_clases:
	defb 023h,050h,000h,005h,000h,000h,023h,080h,000h,006h,081h,080h,022h,098h,000h,006h	; ae43  #P....#....."...
	defb 081h,000h,023h,020h,000h,005h,000h,000h,022h,050h,000h,004h,021h,000h,023h,070h	; ae53  ..# ...."P..!.#p
	defb 000h,006h,081h,000h,023h,050h,000h,006h,081h,000h,023h,080h,000h,006h,081h,000h	; ae63  ....#P....#.....
	defb 042h,020h,000h,005h,008h,080h,022h,030h,000h,004h,023h,000h	; ae73  B ...."0..#.

; ----------------------------------------------------------------------
; DATOS salidas: las salidas: 10 bytes cada una hasta 0xFF (partida 0x8B00
;   salidas_mira); 141 bytes = 14 x 10 + 0xFF (el final)
;   0xae7f..0xaf0c  (141 bytes)
DATA_salidas:
	defb 007h,00ah,05fh,060h,001h,002h,000h,000h,0ffh,0ffh,00ch,0ffh,006h,07bh,001h,002h	; ae7f  .._`.........{..
	defb 000h,000h,000h,0ffh,004h,0ffh,018h,07bh,001h,002h,000h,002h,0ffh,0ffh,008h,0ffh	; ae8f  .......{........
	defb 052h,07bh,001h,002h,000h,002h,0ffh,0ffh,002h,0ffh,008h,038h,001h,002h,001h,000h	; ae9f  R{.........8....
	defb 000h,0ffh,00ah,0ffh,00eh,01ah,001h,002h,001h,002h,0ffh,0ffh,009h,0ffh,001h,002h	; aeaf  ................
	defb 001h,002h,001h,002h,000h,000h,00bh,0ffh,036h,039h,001h,002h,001h,002h,0ffh,0ffh	; aebf  ........69......
	defb 003h,0ffh,046h,03bh,001h,002h,001h,000h,0ffh,0ffh,006h,0ffh,04eh,003h,001h,002h	; aecf  ..F.........N...
	defb 002h,000h,048h,0ffh,005h,0ffh,055h,01ah,001h,002h,002h,000h,0ffh,0ffh,007h,0ffh	; aedf  ..H...U.........
	defb 073h,039h,001h,002h,002h,000h,0ffh,0ffh,001h,0ffh,061h,07bh,001h,002h,003h,002h	; aeef  s9........a{....
	defb 060h,0ffh,000h,00ch,068h,054h,001h,002h,003h,002h,0ffh,0ffh,0ffh	; aeff  `...hT.......

; ----------------------------------------------------------------------
; DATOS cambios: los cambios del mapa por numero: 6 bytes (partida 0x96F1
;   cambio_entrada); 162 bytes = 27 x 6
;   0xaf0c..0xafae  (162 bytes)
DATA_cambios:
	defb 052h,067h,0edh,0b3h,0bfh,0afh,043h,04bh,0edh,0b3h,069h,0b0h,070h,064h,0eah,0b3h	; af0c  Rg....CK..i.pd..
	defb 0edh,0afh,070h,064h,0edh,0b3h,0edh,0afh,057h,072h,0eah,0b3h,007h,0b0h,057h,072h	; af1c  ..pd....Wr....Wr
	defb 0edh,0b3h,007h,0b0h,05ch,055h,0eah,0b3h,04fh,0b0h,05ch,055h,0edh,0b3h,04fh,0b0h	; af2c  ....\U..O.\U..O.
	defb 050h,040h,0eah,0b3h,04fh,0b0h,050h,040h,0edh,0b3h,04fh,0b0h,05ch,023h,0eah,0b3h	; af3c  P@..O.P@..O.\#..
	defb 0d3h,0afh,05ch,023h,0edh,0b3h,0d3h,0afh,05ch,016h,0eah,0b3h,033h,0b0h,05ch,016h	; af4c  ..\#....\...3.\.
	defb 0edh,0b3h,033h,0b0h,03bh,01eh,0eah,0b3h,021h,0b0h,03bh,01eh,0edh,0b3h,021h,0b0h	; af5c  ..3.....!.....!.
	defb 023h,01eh,0eah,0b3h,021h,0b0h,023h,01eh,0edh,0b3h,021h,0b0h,01eh,042h,0eah,0b3h	; af6c  #...!.#...!..B..
	defb 035h,0b0h,01eh,042h,0edh,0b3h,035h,0b0h,055h,030h,0edh,0b3h,073h,0b0h,06bh,061h	; af7c  5..B..5.U0..s.ka
	defb 0edh,0b3h,0aeh,0afh,043h,01bh,0eah,0b3h,069h,0b0h,043h,01bh,0edh,0b3h,069h,0b0h	; af8c  ....C...i.C...i.
	defb 066h,042h,0eah,0b3h,069h,0b0h,066h,042h,0edh,0b3h,069h,0b0h,043h,04bh,0eah,0b3h	; af9c  fB..i.fB..i.CK..
	defb 069h,0b0h	; afac

; ----------------------------------------------------------------------
; DATOS cambio_22_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 22 (partida 0x9733, 0x9746)
;   0xafae..0xafbf  (17 bytes)
DATA_cambio_22_datos:
	defb 003h,005h,0b1h,0b1h,0b1h,0b1h,0b1h,0f0h,0e8h,0f0h,0e8h,0e8h,02dh,030h,030h,030h	; afae  ............-000
	defb 030h	; afbe

; ----------------------------------------------------------------------
; DATOS cambio_1_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 1 (partida 0x9733, 0x9746)
;   0xafbf..0xafd3  (20 bytes)
DATA_cambio_1_datos:
	defb 003h,006h,068h,065h,01ch,01ch,062h,05fh,067h,064h,049h,049h,061h,05eh,066h,063h	; afbf  ..he..b_gdIIa^fc
	defb 046h,046h,060h,05dh	; afcf

; ----------------------------------------------------------------------
; DATOS cambio_11_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 11 (partida 0x9733, 0x9746); tambien cambio_12_datos
;   0xafd3..0xafed  (26 bytes)
DATA_cambio_11_datos:
	defb 004h,003h,050h,088h,088h,050h,0d3h,0d3h,050h,0eeh,0eeh,050h,099h,09ah,050h,0b1h	; afd3  ..P..P..P..P..P.
	defb 0b1h,051h,0b2h,0b2h,04eh,03bh,03bh,04eh,021h,022h	; afe3  .Q..N..N!"

; ----------------------------------------------------------------------
; DATOS cambio_3_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 3 (partida 0x9733, 0x9746); tambien cambio_4_datos
;   0xafed..0xb007  (26 bytes)
DATA_cambio_3_datos:
	defb 004h,003h,02fh,088h,088h,036h,0d3h,0d3h,036h,0eeh,0eeh,036h,0eah,0eah,02fh,0b1h	; afed  ../..6..6..6../.
	defb 0b1h,032h,0e8h,0e8h,030h,03bh,03bh,030h,026h,026h	; affd  .2..0..0&&

; ----------------------------------------------------------------------
; DATOS cambio_5_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 5 (partida 0x9733, 0x9746); tambien cambio_6_datos
;   0xb007..0xb021  (26 bytes)
DATA_cambio_5_datos:
	defb 004h,003h,036h,088h,088h,036h,0d3h,0d3h,02fh,0eeh,0eeh,036h,0eah,0eah,036h,0b1h	; b007  ..6..6../..6..6.
	defb 0b1h,032h,0e8h,0e8h,02eh,03bh,03bh,030h,026h,026h	; b017  .2.....0&&

; ----------------------------------------------------------------------
; DATOS cambio_15_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 15 (partida 0x9733, 0x9746); tambien cambio_16_datos;
;   tambien cambio_17_datos; tambien cambio_18_datos
;   0xb021..0xb033  (18 bytes)
DATA_cambio_15_datos:
	defb 004h,002h,006h,007h,0dbh,0dch,0d9h,0dah,0d7h,0d8h,04ch,04ch,04ch,04dh,04ch,04dh	; b021  ..........LLLMLM
	defb 03bh,037h	; b031

; ----------------------------------------------------------------------
; DATOS cambio_13_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 13 (partida 0x9733, 0x9746); tambien cambio_14_datos
;   0xb033..0xb035  (2 bytes)
DATA_cambio_13_datos:
	defb 004h,002h	; b033

; ----------------------------------------------------------------------
; DATOS cambio_19_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 19 (partida 0x9733, 0x9746); tambien cambio_20_datos
;   0xb035..0xb04f  (26 bytes)
DATA_cambio_19_datos:
	defb 004h,003h,04dh,088h,088h,04dh,0d3h,0d3h,04dh,0eeh,0eeh,04dh,099h,09ah,04dh,0b1h	; b035  ..M..M..M..M..M.
	defb 0b1h,04bh,0b2h,0b2h,04ch,03bh,03bh,04ch,021h,022h	; b045  .K..L..L!"

; ----------------------------------------------------------------------
; DATOS cambio_7_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 7 (partida 0x9733, 0x9746); tambien cambio_8_datos;
;   tambien cambio_9_datos; tambien cambio_10_datos
;   0xb04f..0xb069  (26 bytes)
DATA_cambio_7_datos:
	defb 004h,003h,039h,088h,088h,039h,0d3h,0d3h,039h,0eeh,0eeh,039h,099h,09ah,039h,0b1h	; b04f  ..9..9..9..9..9.
	defb 0b1h,03ah,0b2h,0b2h,04ah,03bh,03bh,04ah,021h,022h	; b05f  .:..J..J!"

; ----------------------------------------------------------------------
; DATOS cambio_2_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 2 (partida 0x9733, 0x9746); tambien cambio_23_datos;
;   tambien cambio_24_datos; tambien cambio_25_datos; tambien cambio_26_datos;
;   tambien cambio_27_datos
;   0xb069..0xb073  (10 bytes)
DATA_cambio_2_datos:
	defb 002h,002h,08fh,090h,091h,092h,09dh,09eh,09fh,0fbh	; b069  ..........

; ----------------------------------------------------------------------
; DATOS cambio_21_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 21 (partida 0x9733, 0x9746)
;   0xb073..0xb099  (38 bytes)
DATA_cambio_21_datos:
	defb 006h,006h,04eh,050h,096h,0d4h,04eh,04eh,04fh,050h,0d5h,0d6h,04eh,04eh,04eh,02bh	; b073  ..NP..NNOP..NNN+
	defb 0e3h,0e4h,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,009h,002h,04fh,04eh	; b083  ..NNNNNNNNNN..ON
	defb 04eh,050h,0aah,0abh,04eh,04fh	; b093

; ----------------------------------------------------------------------
; DATOS cambios_fijos: los cambios del mapa que siempre corren: cuantos y 6
;   bytes cada uno (partida 0xA473); 1 bytes = 0 x 6 + 1 (00)
;   0xb099..0xb09a  (1 bytes)
DATA_cambios_fijos:
	defb 000h	; b099

; ----------------------------------------------------------------------
; DATOS zonas: las zonas: 6 bytes (sonido, ?, fila, columna, alto, ancho;
;   partida 0x8A6B zonas_mira); 205 bytes = 34 x 6 + 0xFF (el final)
;   0xb09a..0xb167  (205 bytes)
DATA_zonas:
	defb 032h,000h,066h,073h,002h,002h,032h,001h,066h,06fh,002h,002h,032h,002h,074h,05ah	; b09a  2.fs..2.fo..2.tZ
	defb 002h,002h,032h,003h,074h,056h,002h,002h,032h,004h,057h,05fh,002h,002h,032h,005h	; b0aa  ..2.tV..2.W_..2.
	defb 057h,05bh,002h,002h,032h,006h,042h,053h,002h,002h,032h,007h,042h,04fh,002h,002h	; b0ba  W[..2.BS..2.BO..
	defb 032h,008h,025h,05fh,002h,002h,032h,009h,025h,05bh,002h,002h,032h,00ch,022h,03bh	; b0ca  2.%_..2.%[..2.".
	defb 001h,002h,032h,00dh,01eh,03bh,001h,002h,032h,00eh,022h,023h,001h,002h,032h,00fh	; b0da  ..2.....2."#..2.
	defb 01eh,023h,001h,002h,02fh,003h,00ah,001h,001h,004h,02fh,004h,069h,032h,004h,002h	; b0ea  .#../...../.i2..
	defb 02fh,005h,069h,02eh,004h,002h,02fh,006h,025h,001h,001h,006h,030h,000h,070h,052h	; b0fa  /.i.../.%...0.pR
	defb 001h,006h,030h,002h,068h,06bh,001h,006h,030h,003h,072h,077h,002h,001h,030h,004h	; b10a  ..0.hk..0.rw..0.
	defb 072h,078h,002h,001h,031h,002h,06ah,054h,001h,002h,032h,010h,053h,07bh,001h,002h	; b11a  rx..1.jT..2.S{..
	defb 032h,010h,045h,03bh,001h,002h,032h,010h,019h,07bh,001h,002h,032h,010h,007h,038h	; b12a  2.E...2..{..2..8
	defb 001h,002h,032h,010h,062h,07bh,001h,002h,032h,010h,005h,07bh,001h,002h,021h,000h	; b13a  ..2.b{..2..{..!.
	defb 04dh,043h,001h,002h,021h,001h,044h,066h,001h,002h,021h,002h,01dh,043h,001h,002h	; b14a  MC..!.Df..!..C..
	defb 032h,012h,044h,021h,002h,001h,032h,013h,033h,057h,002h,001h,0ffh	; b15a  2.D!..2.3W...

; ----------------------------------------------------------------------
; DATOS guiones: la lista de guiones: la palabra 0 es la tabla de rutinas, las
;   demas los guiones de actor (partida 0x9AC6 guion_llama, 0x9ADA
;   guion_actor)
;   0xb167..0xb179  (18 bytes)
DATA_guiones:
	defb 079h,0b1h,0d2h,0b2h,0bbh,0b1h,0f2h,0b2h,0fah,0b1h,043h,0b2h,046h,0b2h,03eh,0b2h	; b167  y.........C.F.>.
	defb 0cfh,0b1h	; b177

; ----------------------------------------------------------------------
; DATOS rutinas: la tabla de rutinas de la sala (primera palabra de la lista
;   de guiones)
;   0xb179..0xb1a0  (39 bytes)
DATA_rutinas:
	defb 08eh,0b2h,09fh,0b2h,0a9h,0b2h,086h,0b2h,0beh,0b1h,08ah,0b2h,066h,0b2h,00ch,0b2h	; b179  ............f...
	defb 020h,0b2h,0e1h,0b1h,0dch,0b1h,0d1h,0b1h,024h,0b2h,0c2h,0b1h,0b5h,0b1h,02eh,0b2h	; b189   .......$.......
	defb 0d7h,0b1h,072h,0b2h,082h,0b2h,0c9h	; b199

; ----------------------------------------------------------------------
; DATOS dato_B1A0: lo nombra el codigo de la sala: ld hl,0b1a0h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB1B5
;   0xb1a0..0xb1a7  (7 bytes)
DATA_dato_B1A0:
	defb 021h,004h,009h,002h,003h,02fh,002h	; b1a0

; ----------------------------------------------------------------------
; DATOS dato_B1A7: lo nombra el codigo de la sala: ld hl,0b1a7h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB1D1
;   0xb1a7..0xb1ae  (7 bytes)
DATA_dato_B1A7:
	defb 064h,06dh,004h,008h,003h,031h,000h	; b1a7

; ----------------------------------------------------------------------
; DATOS dato_B1AE: lo nombra el codigo de la sala: ld hl,0b1aeh; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB299
;   0xb1ae..0xb1b5  (7 bytes)
DATA_dato_B1AE:
	defb 053h,038h,009h,008h,003h,02fh,000h	; b1ae

; ======================================================================
; CODIGO 0xb1b5..0xb1bb  (6 bytes)
; ======================================================================


sala_orden_14:		; La rutina 14 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 14; la tabla 0xB179)
	ld hl,0b1a0h		;b1b5   ; el actor suelto de 0xB1A0...
	jp 0022ah		;b1b8   ; -> motor L_022A | ...sale (motor 0x022A -> partida 0x9016 actor_suelto)

; ----------------------------------------------------------------------
; DATOS guion_2: el guion de actor 2 (partida 0x9ADA guion_actor)
;   0xb1bb..0xb1be  (3 bytes)
DATA_guion_2:
	defb 000h,082h,0feh	; b1bb

; ======================================================================
; CODIGO 0xb1be..0xb1c8  (10 bytes)
; ======================================================================


sala_orden_4:		; La rutina 4 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 4; la tabla 0xB179)
	ld a,008h		;b1be   ; se van los actores con +1 = 8...
	jr $+25		;b1c0   ; ...(0xB1D9 -> 0xB36B)
sala_orden_13:		; La rutina 13 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 13; la tabla 0xB179)
	ld hl,0b1c8h		;b1c2   ; el actor suelto de 0xB1C8...
	jp 0022ah		;b1c5   ; -> motor L_022A | ...sale

; ----------------------------------------------------------------------
; DATOS dato_B1C8: lo nombra el codigo de la sala: ld hl,0b1c8h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB1C2
;   0xb1c8..0xb1cf  (7 bytes)
DATA_dato_B1C8:
	defb 021h,001h,008h,021h,001h,012h,008h	; b1c8

; ----------------------------------------------------------------------
; DATOS guion_8: el guion de actor 8 (partida 0x9ADA guion_actor)
;   0xb1cf..0xb1d1  (2 bytes)
DATA_guion_8:
	defb 000h,0fdh	; b1cf

; ======================================================================
; CODIGO 0xb1d1..0xb1ec  (27 bytes)
; ======================================================================


sala_orden_11:		; La rutina 11 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 11; la tabla 0xB179)
	ld hl,0b1a7h		;b1d1   ; el actor suelto de 0xB1A7...
	jp 0022ah		;b1d4   ; -> motor L_022A | ...sale
sala_orden_16:		; La rutina 16 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 16; la tabla 0xB179)
	ld a,004h		;b1d7   ; se van los actores con +1 = 4
L_B1D9:
	jp se_van_todos		;b1d9   ; (0xB36B)
sala_orden_10:		; La rutina 10 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 10; la tabla 0xB179)
	ld a,005h		;b1dc   ; los actores con +1 = 5 pasan de tipo 8 a 7...
	jp tipo_8_a_7_todos		;b1de   ; ...(0xB2AB)
sala_orden_9:		; La rutina 9 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 9; la tabla 0xB179)
	ld hl,0b1ech		;b1e1   ; los actores sueltos de 0xB1EC...
	call 0022ah		;b1e4   ; -> motor L_022A | ...(motor 0x022A)
	ld hl,0b1f3h		;b1e7   ; ...y 0xB1F3
	jr $+37		;b1ea   ; (0xB20F)

; ----------------------------------------------------------------------
; DATOS dato_B1EC: lo nombra el codigo de la sala: ld hl,0b1ech; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB1E1
;   0xb1ec..0xb1f3  (7 bytes)
DATA_dato_B1EC:
	defb 061h,06ch,005h,061h,06ch,013h,004h	; b1ec

; ----------------------------------------------------------------------
; DATOS dato_B1F3: lo nombra el codigo de la sala: ld hl,0b1f3h en 0xB1E7
;   0xb1f3..0xb1fa  (7 bytes)
DATA_dato_B1F3:
	defb 061h,06eh,005h,061h,06eh,013h,004h	; b1f3

; ----------------------------------------------------------------------
; DATOS guion_4: el guion de actor 4 (partida 0x9ADA guion_actor)
;   0xb1fa..0xb20c  (18 bytes)
DATA_guion_4:
	defb 002h,08dh,00ah,016h,081h,00ch,07eh,081h,00ch,07eh,081h,00ch,07eh,080h,00bh,012h	; b1fa  ......~..~..~...
	defb 08eh,0feh	; b20a

; ======================================================================
; CODIGO 0xb20c..0xb212  (6 bytes)
; ======================================================================


sala_orden_7:		; La rutina 7 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 7; la tabla 0xB179)
	ld hl,0b212h		;b20c   ; el actor suelto de 0xB212...
L_B20F:
	jp 0022ah		;b20f   ; -> motor L_022A | ...sale

; ----------------------------------------------------------------------
; DATOS dato_B212: lo nombra el codigo de la sala: ld hl,0b212h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB20C
;   0xb212..0xb219  (7 bytes)
DATA_dato_B212:
	defb 06ah,054h,003h,06ah,054h,028h,005h	; b212

; ----------------------------------------------------------------------
; DATOS dato_B219: lo nombra el codigo de la sala: ld hl,0b219h en 0xB229
;   0xb219..0xb220  (7 bytes)
DATA_dato_B219:
	defb 06eh,054h,003h,06ah,054h,028h,006h	; b219

; ======================================================================
; CODIGO 0xb220..0xb23e  (30 bytes)
; ======================================================================


sala_orden_8:		; La rutina 8 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 8; la tabla 0xB179)
	xor a			;b220   ; el jugador mira abajo (+0F = 0)
	ld (0c50fh),a		;b221
sala_orden_12:		; La rutina 12 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 12; la tabla 0xB179)
	ld a,003h		;b224   ; se van los actores con +1 = 3
	call se_van_todos		;b226
	ld hl,0b219h		;b229   ; y sale el actor suelto de 0xB219
	jr $-29		;b22c   ; (0xB20F)
sala_orden_15:		; La rutina 15 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 15; la tabla 0xB179)
	call jugador_guion_fe		;b22e   ; el jugador quieto (guion 0xFE)
	ld a,003h		;b231   ; el actor con +1 = 3...
	ld b,007h		;b233   ; ...con el guion 7
guion_del_actor:		; IX = el actor con +1 = A (partida 0x9429 actor_con_1) y, si esta, su guion = B desde el principio (0xB258)
	push bc			;b235   ; se guarda B
	call 08027h		;b236   ; -> partida L_8027 | IX = el actor
	pop bc			;b239
	ret c			;b23a   ; no esta: vuelve
	ld a,b			;b23b   ; el guion
	jr $+28		;b23c   ; (0xB258)

; ----------------------------------------------------------------------
; DATOS guion_7: el guion de actor 7 (partida 0x9ADA guion_actor)
;   0xb23e..0xb243  (5 bytes)
DATA_guion_7:
	defb 002h,084h,082h,081h,0fdh	; b23e

; ----------------------------------------------------------------------
; DATOS guion_5: el guion de actor 5 (partida 0x9ADA guion_actor)
;   0xb243..0xb246  (3 bytes)
DATA_guion_5:
	defb 000h,084h,0fdh	; b243

; ----------------------------------------------------------------------
; DATOS guion_6: el guion de actor 6 (partida 0x9ADA guion_actor)
;   0xb246..0xb252  (12 bytes)
DATA_guion_6:
	defb 000h,001h,003h,083h,083h,00ah,005h,003h,002h,00ah,006h,0ffh	; b246  ............

; ======================================================================
; CODIGO 0xb252..0xb2b9  (103 bytes)
; ======================================================================


jugador_guion_fe:		; El jugador con el guion 0xFE (quieto) desde el principio
	ld a,0feh		;b252   ; 0xFE
	ld ix,0c500h		;b254   ; el jugador
guion_desde_cero:		; +2 = A, el guion del actor IX, desde el principio: +3, +0E y +5 a 0
	ld (ix+002h),a		;b258   ; el guion
	xor a			;b25b   ; 0:
	ld (ix+003h),a		;b25c   ; la orden,
	ld (ix+00eh),a		;b25f   ; la espera
	ld (ix+005h),a		;b262   ; y las repeticiones
	ret			;b265   ; vuelve
sala_orden_6:		; La rutina 6 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 6; la tabla 0xB179)
	ld a,009h		;b266   ; el actor con +1 = 9...
	ld b,003h		;b268   ; ...con el guion 3...
	call guion_del_actor		;b26a   ; ...(0xB235)
	ld (ix+000h),002h		;b26d   ; y tipo 2
	ret			;b271   ; vuelve
sala_orden_17:		; La rutina 17 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 17; la tabla 0xB179)
	ld a,00ah		;b272   ; el combate con el enemigo 0x0A
combate_con:		; El combate con el enemigo A, sin actor (0xC21C = 0xFF), y 0xC1A1 = 1: empieza (estado 8)
	ld (0c21dh),a		;b274   ; el enemigo
	ld a,0ffh		;b277   ; sin actor
	ld (0c21ch),a		;b279   ; 0xC21C combate_actor = A (el actor con el que empieza el combate (0xFF: un combate pedido con la variable 0x2056))
	ld a,001h		;b27c   ; 0xC1A1 = 1
	ld (0c1a1h),a		;b27e   ; 0xC1A1 pausa = A (distinto de 0: pausa (estado 8))
	ret			;b281   ; vuelve
sala_orden_18:		; La rutina 18 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 18; la tabla 0xB179)
	ld a,013h		;b282   ; el combate con el enemigo 0x13
	jr combate_con		;b284
sala_orden_3:		; La rutina 3 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 3; la tabla 0xB179)
	ld a,028h		;b286   ; el combate con el enemigo 0x28
	jr combate_con		;b288
sala_orden_5:		; La rutina 5 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 5; la tabla 0xB179)
	ld a,012h		;b28a   ; el combate con el enemigo 0x12
	jr combate_con		;b28c
sala_orden_0:		; La rutina 0 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 0; la tabla 0xB179)
	ld hl,0b2b9h		;b28e   ; el actor suelto de 0xB2B9...
	ld b,006h		;b291   ; ...6 veces...
	ld de,0b2c0h		;b293   ; ...en los sitios de 0xB2C0 (0xB344)
	call sueltos_en_sitios		;b296
	ld hl,0b1aeh		;b299   ; y el actor suelto de 0xB1AE
	jp 0022ah		;b29c   ; -> motor L_022A
sala_orden_1:		; La rutina 1 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 1; la tabla 0xB179)
	ld a,000h		;b29f   ; se van los actores con +1 = 0...
	call se_van_todos		;b2a1
	ld a,009h		;b2a4   ; ...y los de +1 = 9
	jp se_van_todos		;b2a6
sala_orden_2:		; La rutina 2 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 2; la tabla 0xB179)
	ld a,000h		;b2a9   ; los actores con +1 = 0 pasan de tipo 8 a 7
tipo_8_a_7_todos:		; Cada actor con +1 = A pasa de tipo 8 a 7 (partida 0x8051 -> 0x9493)
	push af			;b2ab   ; se guarda A
	call 08027h		;b2ac   ; -> partida L_8027 | IX = un actor con +1 = A (partida 0x9429 actor_con_1)
	jr c,L_B2B7		;b2af   ; no hay mas: fin
	call 08051h		;b2b1   ; -> partida entrada_8051 | tipo 8 a 7
	pop af			;b2b4   ; A
	jr tipo_8_a_7_todos		;b2b5   ; otro
L_B2B7:
	pop af			;b2b7   ; A fuera de la pila
	ret			;b2b8   ; vuelve

; ----------------------------------------------------------------------
; DATOS dato_B2B9: lo nombra el codigo de la sala: ld hl,0b2b9h en 0xB28E
;   0xb2b9..0xb2c0  (7 bytes)
DATA_dato_B2B9:
	defb 000h,000h,000h,000h,000h,00ah,001h	; b2b9

; ----------------------------------------------------------------------
; DATOS dato_B2C0: lo nombra el codigo de la sala: ld de,0b2c0h en 0xB293
;   0xb2c0..0xb2d2  (18 bytes)
DATA_dato_B2C0:
	defb 051h,038h,000h,052h,03ah,005h,054h,03ah,00ah,055h,038h,00eh,054h,036h,013h,051h	; b2c0  Q8.R:.T:.U8.T6.Q
	defb 036h,018h	; b2d0

; ----------------------------------------------------------------------
; DATOS guion_1: el guion de actor 1 (partida 0x9ADA guion_actor)
;   0xb2d2..0xb2f2  (32 bytes)
DATA_guion_1:
	defb 000h,083h,003h,001h,081h,081h,080h,081h,000h,001h,081h,081h,082h,080h,082h,082h	; b2d2  ................
	defb 082h,080h,082h,084h,084h,080h,084h,000h,001h,084h,080h,084h,083h,003h,001h,089h	; b2e2  ................

; ----------------------------------------------------------------------
; DATOS guion_3: el guion de actor 3 (partida 0x9ADA guion_actor)
;   0xb2f2..0xb300  (14 bytes)
DATA_guion_3:
	defb 000h,08dh,002h,005h,004h,005h,08eh,004h,003h,002h,007h,001h,028h,0ffh	; b2f2  ............(.

; ----------------------------------------------------------------------
; DATOS cuadros: los cuadros: palabras a sus piezas (partida 0x9CE8 cuadro_de)
;   0xb300..0xb304  (4 bytes)
DATA_cuadros:
	defb 004h,0b3h,00eh,0b3h	; b300

; ----------------------------------------------------------------------
; DATOS cuadro_1: las piezas del cuadro 1 (partida 0x9CE8 cuadro_de)
;   0xb304..0xb30e  (10 bytes)
DATA_cuadro_1:
	defb 006h,0b3h,0c1h,010h,030h,050h,040h,080h,000h,002h	; b304  ....0P@...

; ----------------------------------------------------------------------
; DATOS cuadro_2: las piezas del cuadro 2 (partida 0x9CE8 cuadro_de)
;   0xb30e..0xb344  (54 bytes)
DATA_cuadro_2:
	defb 01ch,0b3h,024h,0b3h,024h,0b3h,02ch,0b3h,03ch,0b3h,03ch,0b3h,034h,0b3h,0c1h,010h	; b30e  ..$.$.,.<.<.4...
	defb 020h,050h,050h,080h,040h,002h,001h,028h,010h,010h,028h,0a8h,050h,002h,001h,028h	; b31e   PP.@..(..(.P..(
	defb 010h,010h,028h,080h,090h,002h,001h,038h,018h,010h,018h,0b8h,058h,002h,001h,038h	; b32e  ..(....8....X..8
	defb 018h,010h,018h,090h,090h,002h	; b33e

; ======================================================================
; CODIGO 0xb344..0xb37c  (56 bytes)
; ======================================================================


sueltos_en_sitios:		; B veces: la fila y la columna de DE a los bytes 0 y 1 del actor suelto HL, que sale (motor 0x022A), y el byte siguiente de DE a su +3, con +0F y +1D a 0; si no sale (Z), se acaba
	ld a,(de)			;b344   ; la fila...
	ld (hl),a			;b345   ; ...al byte 0
	inc de			;b346
	inc hl			;b347
	ld a,(de)			;b348   ; la columna...
	ld (hl),a			;b349   ; ...al byte 1
	inc de			;b34a
	dec hl			;b34b   ; HL al principio
	push bc			;b34c   ; se guardan
	push hl			;b34d
	push de			;b34e
	call 0022ah		;b34f   ; -> motor L_022A | el actor sale (partida 0x9016 actor_suelto)
	jr z,L_B367		;b352   ; no salio (Z): se acaba
	pop de			;b354
	ld a,(de)			;b355   ; el byte siguiente...
	inc de			;b356
	ld (ix+003h),a		;b357   ; ...a su +3
	ld (ix+00fh),000h		;b35a   ; +0F (hacia donde mira) = 0
	ld (ix+01dh),000h		;b35e   ; +1D (banderas) = 0
	pop hl			;b362   ; se recuperan
	pop bc			;b363
	djnz sueltos_en_sitios		;b364   ; otro
	ret			;b366   ; vuelve
L_B367:
	pop de			;b367   ; se recuperan...
	pop hl			;b368
	pop bc			;b369
	ret			;b36a   ; ...y vuelve
se_van_todos:		; Cada actor con +1 = A se va: tipo 0 y un hueco mas (0xC337)
	push af			;b36b   ; se guarda A
	call 08027h		;b36c   ; -> partida L_8027 | IX = un actor con +1 = A (partida 0x9429 actor_con_1)
	pop bc			;b36f   ; B = A
	ret c			;b370   ; no hay mas: vuelve
	ld a,b			;b371   ; A
	ld (ix+000h),000h		;b372   ; tipo 0: se va
	ld hl,0c337h		;b376   ; un hueco mas...
	inc (hl)			;b379   ; ...(0xC337)
	jr se_van_todos		;b37a   ; otro

; ----------------------------------------------------------------------
; DATOS tramos: los tramos: 4 bytes (fila desde, hasta, columna desde, hasta;
;   partida 0x955F tramo_busca); 109 bytes = 27 x 4 + 0xFF (el final)
;   0xb37c..0xb3e9  (109 bytes)
DATA_tramos:
	defb 000h,01fh,000h,006h,000h,01fh,006h,034h,000h,01fh,034h,040h,01fh,048h,000h,008h	; b37c  .......4..4@.H..
	defb 01fh,048h,008h,020h,01fh,025h,020h,040h,025h,02dh,020h,040h,02dh,048h,020h,027h	; b38c  .H. .% @%- @-H '
	defb 02dh,03fh,027h,040h,03fh,048h,027h,040h,048h,078h,000h,040h,000h,017h,040h,04ah	; b39c  -?'@?H'@Hx.@..@J
	defb 000h,007h,04ah,080h,007h,017h,04ah,056h,007h,017h,056h,080h,017h,047h,040h,052h	; b3ac  ..J...JV..V..G@R
	defb 017h,047h,052h,058h,01fh,047h,058h,05eh,017h,01fh,058h,080h,01fh,03fh,05eh,080h	; b3bc  .GRX.GX^..X..?^.
	defb 047h,060h,040h,05eh,03fh,060h,05eh,064h,03fh,060h,064h,080h,060h,078h,050h,059h	; b3cc  G`@^?`^d?`d.`xPY
	defb 060h,078h,059h,06ah,060h,078h,06ah,072h,060h,078h,072h,080h,0ffh	; b3dc  `xYj`xjr`xr..

; ======================================================================
; CODIGO 0xb3e9..0xb3ea  (1 bytes)
; ======================================================================


sala_gancho:		; La rutina de la sala (0xAE14): con A = 0 e IX = un actor, acarreo si se pinta en la tabla de bloques (partida 0x84AB); con A = 1, por cada bloque del actor (HL = fila y columna dentro, 0x84EB/0x84F4); y en el area 15 (0x8B9D)
	ret			;b3e9   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS cambio_3_lista: la lista de cuadros del cambio 3 (partida 0x975A);
;   tambien cambio_5_lista; tambien cambio_7_lista; tambien cambio_9_lista;
;   tambien cambio_11_lista; tambien cambio_13_lista; tambien cambio_15_lista;
;   tambien cambio_17_lista; tambien cambio_19_lista; tambien cambio_23_lista;
;   tambien cambio_25_lista; tambien cambio_27_lista
;   0xb3ea..0xb3ed  (3 bytes)
DATA_cambio_3_lista:
	defb 001h,001h,001h	; b3ea

; ----------------------------------------------------------------------
; DATOS cambio_1_lista: la lista de cuadros del cambio 1 (partida 0x975A);
;   tambien cambio_2_lista; tambien cambio_4_lista; tambien cambio_6_lista;
;   tambien cambio_8_lista; tambien cambio_10_lista; tambien cambio_12_lista;
;   tambien cambio_14_lista; tambien cambio_16_lista; tambien cambio_18_lista;
;   tambien cambio_20_lista; tambien cambio_21_lista; tambien cambio_22_lista;
;   tambien cambio_24_lista; tambien cambio_26_lista; 2 cuadros y el 0 final
;   0xb3ed..0xb3f0  (3 bytes)
DATA_cambio_1_lista:
	defb 001h,001h,000h	; b3ed

; ----------------------------------------------------------------------
; DATOS relleno_B3F0: ceros hasta 0xB400
;   0xb3f0..0xb400  (16 bytes)
DATA_relleno_B3F0:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3f0  ................

; ----------------------------------------------------------------------
; DATOS actores: la lista de actores (partida 0x9460 entrada_n): 12 bytes,
;   0xFF separa las partes; 0xB400-0xB7FF va en la partida guardada (partidas
;   0xD12B); 1024 bytes = 85 x 12 + 4 (00 00 00 00)
;   0xb400..0xb800  (1024 bytes)
DATA_actores:
	defb 002h,02ch,018h,009h,022h,033h,013h,01eh,000h,000h,02fh,001h,002h,070h,055h,004h	; b400  .,.."3..../..pU.
	defb 06ah,076h,050h,058h,000h,000h,031h,000h,000h,004h,050h,002h,000h,008h,04ah,070h	; b410  jvPX..1...P...Jp
	defb 004h,050h,00fh,000h,000h,006h,045h,002h,000h,018h,040h,049h,006h,045h,00fh,000h	; b420  .P....E...@I.E..
	defb 000h,00ch,042h,001h,007h,018h,040h,049h,00ch,042h,037h,000h,000h,00ch,04fh,002h	; b430  ..B...@I.B7...O.
	defb 008h,018h,048h,058h,00ch,04fh,00fh,000h,000h,013h,052h,002h,008h,018h,048h,058h	; b440  ..HX.O....R...HX
	defb 013h,052h,00fh,000h,000h,010h,062h,002h,010h,018h,05eh,068h,010h,062h,00fh,000h	; b450  .R....b...^h.b..
	defb 000h,013h,05dh,001h,010h,016h,058h,068h,013h,05dh,037h,000h,000h,012h,070h,002h	; b460  ..]...Xh.]7...p.
	defb 010h,018h,068h,080h,012h,070h,00fh,000h,000h,014h,079h,002h,010h,018h,068h,080h	; b470  ..h..p....y...h.
	defb 014h,079h,00fh,000h,000h,01ch,044h,001h,018h,028h,040h,048h,01ch,044h,037h,000h	; b480  .y....D..(@H.D7.
	defb 000h,023h,042h,002h,018h,028h,040h,048h,023h,042h,00fh,000h,000h,01bh,04ch,002h	; b490  .#B..(@H#B....L.
	defb 018h,028h,048h,050h,01bh,04ch,00fh,000h,000h,023h,04dh,001h,01dh,028h,048h,050h	; b4a0  .(HP.L...#M..(HP
	defb 023h,04dh,037h,000h,002h,01eh,054h,002h,018h,030h,050h,058h,01eh,054h,00fh,000h	; b4b0  #M7...T..0PX.T..
	defb 002h,029h,054h,002h,020h,038h,050h,058h,029h,054h,00fh,000h,002h,03ch,054h,002h	; b4c0  .)T. 8PX)T...<T.
	defb 030h,048h,050h,058h,03ch,054h,00fh,000h,000h,02eh,044h,002h,028h,03ch,040h,050h	; b4d0  0HPX<T....D.(<@P
	defb 02eh,044h,00fh,000h,000h,035h,04bh,001h,02dh,03ch,040h,050h,035h,04bh,037h,000h	; b4e0  .D...5K.-<@P5K7.
	defb 002h,040h,048h,002h,03ah,048h,040h,050h,040h,048h,00fh,000h,000h,01ch,062h,002h	; b4f0  .@H.:H@P@H....b.
	defb 018h,020h,058h,070h,01ch,062h,00fh,000h,000h,01ch,06eh,001h,018h,020h,060h,078h	; b500  . Xp.b....n.. `x
	defb 01ch,06eh,037h,000h,000h,024h,071h,001h,022h,030h,06ch,080h,024h,071h,037h,000h	; b510  .n7..$q."0l.$q7.
	defb 000h,02ah,078h,001h,020h,030h,071h,080h,02ah,078h,037h,000h,002h,025h,062h,001h	; b520  .*x. 0q.*x7..%b.
	defb 020h,02ah,05fh,06ch,025h,062h,037h,000h,000h,026h,05ah,001h,020h,040h,058h,05dh	; b530   *_l%b7..&Z. @X]
	defb 026h,05ah,037h,000h,000h,033h,076h,001h,033h,03ah,068h,080h,033h,076h,037h,000h	; b540  &Z7..3v.3:h.3v7.
	defb 000h,035h,06eh,001h,030h,03ah,068h,077h,035h,06eh,037h,000h,002h,033h,062h,001h	; b550  .5n.0:hw5n7..3b.
	defb 030h,040h,060h,068h,033h,062h,037h,000h,000h,03ah,065h,001h,030h,040h,060h,068h	; b560  0@`h3b7..:e.0@`h
	defb 03ah,065h,037h,000h,000h,047h,078h,001h,040h,04bh,06eh,080h,047h,078h,037h,000h	; b570  :e7..Gx.@Kn.Gx7.
	defb 002h,044h,074h,001h,040h,04bh,06eh,080h,044h,074h,037h,000h,000h,04ch,075h,001h	; b580  .Dt.@Kn.Dt7..Lu.
	defb 04ah,051h,06eh,080h,04ch,075h,037h,000h,002h,045h,067h,001h,043h,053h,064h,06dh	; b590  JQn.Lu7..Eg.CSdm
	defb 045h,067h,037h,000h,000h,04ch,06ah,001h,043h,053h,064h,06dh,04ch,06ah,037h,000h	; b5a0  Eg7..Lj.CSdmLj7.
	defb 000h,055h,069h,001h,052h,05ah,064h,078h,055h,069h,037h,000h,002h,055h,072h,001h	; b5b0  .Ui.RZdxUi7..Ur.
	defb 052h,05ah,064h,078h,055h,072h,037h,000h,000h,05bh,06ch,001h,059h,060h,064h,078h	; b5c0  RZdxUr7..[l.Y`dx
	defb 05bh,06ch,037h,000h,000h,04eh,047h,002h,048h,058h,040h,054h,04eh,047h,00fh,000h	; b5d0  [l7..NG.HX@TNG..
	defb 000h,04bh,059h,002h,048h,052h,054h,05ch,04bh,059h,00fh,000h,000h,058h,058h,002h	; b5e0  .KY.HRT\KY...XX.
	defb 052h,060h,048h,05bh,058h,058h,00fh,000h,000h,005h,00dh,006h,000h,00bh,008h,018h	; b5f0  R`H[XX..........
	defb 005h,00dh,010h,000h,000h,005h,01ch,006h,000h,010h,018h,020h,005h,01ch,010h,000h	; b600  ........... ....
	defb 000h,008h,02eh,007h,000h,00eh,028h,038h,008h,02eh,011h,000h,000h,011h,00ch,006h	; b610  ......(8........
	defb 00bh,018h,008h,00fh,011h,00ch,010h,000h,000h,013h,01fh,007h,00ch,018h,01ah,030h	; b620  ...............0
	defb 013h,01fh,011h,000h,000h,013h,02ah,006h,00ch,018h,020h,038h,013h,02ah,010h,000h	; b630  ......*... 8.*..
	defb 002h,01ch,013h,006h,017h,020h,006h,020h,01ch,013h,010h,000h,002h,01ch,01ch,006h	; b640  ..... . ........
	defb 017h,01eh,018h,028h,01ch,01ch,010h,000h,002h,01ch,027h,007h,017h,01eh,020h,032h	; b650  ...(......'... 2
	defb 01ch,027h,011h,000h,000h,00eh,037h,007h,008h,014h,033h,040h,00eh,037h,011h,000h	; b660  .'....7...3@.7..
	defb 000h,013h,039h,006h,010h,01eh,033h,040h,013h,039h,010h,000h,000h,01ch,03ah,007h	; b670  ..9...3@.9....:.
	defb 012h,01eh,033h,040h,01ch,03ah,011h,000h,000h,024h,00ch,007h,020h,033h,009h,012h	; b680  ..3@.:...$.. 3..
	defb 024h,00ch,011h,000h,000h,03ah,00eh,007h,034h,040h,009h,014h,03ah,00eh,011h,000h	; b690  $....:..4@..:...
	defb 000h,03bh,01bh,007h,034h,040h,017h,020h,03bh,01bh,011h,000h,000h,029h,028h,006h	; b6a0  ....4@. .....)(.
	defb 024h,02fh,020h,038h,029h,028h,010h,000h,000h,029h,033h,006h,024h,02fh,030h,040h	; b6b0  $/ 8)(...)3.$/0@
	defb 029h,033h,010h,000h,000h,035h,023h,006h,02ch,040h,020h,028h,035h,023h,010h,000h	; b6c0  )3...5#.,@ (5#..
	defb 000h,032h,03bh,006h,02fh,038h,028h,040h,032h,03bh,010h,000h,000h,043h,033h,006h	; b6d0  .2../8(@2....C3.
	defb 03fh,048h,027h,038h,043h,033h,010h,000h,000h,064h,038h,006h,05fh,069h,033h,040h	; b6e0  ?H'8C3...d8._i3@
	defb 064h,038h,010h,000h,000h,06ch,029h,006h,067h,072h,026h,02ch,06ch,029h,010h,000h	; b6f0  d8...l).gr&,l)..
	defb 000h,073h,02ch,006h,070h,078h,020h,032h,073h,02ch,010h,000h,000h,04eh,022h,007h	; b700  .s,.px 2s,...N".
	defb 048h,050h,01fh,028h,04eh,022h,011h,000h,000h,04ch,015h,007h,048h,050h,00fh,01ch	; b710  HP.(N"...L..HP..
	defb 04ch,015h,011h,000h,000h,053h,006h,007h,04fh,058h,000h,00dh,053h,006h,011h,000h	; b720  L....S..OX..S...
	defb 000h,05ch,004h,007h,057h,060h,000h,009h,05ch,004h,011h,000h,000h,059h,016h,007h	; b730  .\..W`..\....Y..
	defb 056h,060h,011h,01bh,059h,016h,011h,000h,000h,064h,004h,007h,05fh,06ch,000h,068h	; b740  V`..Y....d.._l.h
	defb 064h,004h,011h,000h,000h,066h,00eh,007h,061h,070h,00bh,011h,066h,00eh,011h,000h	; b750  d....f..ap..f...
	defb 000h,063h,018h,007h,060h,068h,014h,01ch,063h,018h,011h,000h,000h,061h,022h,007h	; b760  .c..`h..c....a".
	defb 058h,068h,020h,025h,061h,022h,011h,000h,000h,070h,005h,007h,06ch,078h,000h,009h	; b770  Xh %a"...p..lx..
	defb 070h,005h,011h,000h,000h,06eh,017h,007h,067h,078h,014h,01ch,06eh,017h,011h,000h	; b780  p....n..gx..n...
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b790  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7f0  ................
