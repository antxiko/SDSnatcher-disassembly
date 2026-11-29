; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d3_66 (se ejecuta en 0xAE00)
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
	defb 03bh,0aeh,000h,0b4h,0a6h,0b1h,0bfh,0aeh,0bah,0afh,0a7h,0b1h,06eh,0b2h,0c7h,0b3h	; ae00  ............n...
	defb 0a5h,0b3h,07dh,0aeh,0d0h,0b3h,06dh,0aeh	; ae10  ..}...m.

; ----------------------------------------------------------------------
; DATOS modos: los modos de las partes: 5 bytes por modo (partida 0x99E0
;   parte_modo, lista fija 0xAE18); 35 bytes = 7 x 5
;   0xae18..0xae3b  (35 bytes)
DATA_modos:
	defb 00eh,021h,046h,000h,014h,08fh,031h,04dh,000h,015h,010h,021h,046h,000h,016h,011h	; ae18  .!F...1M...!F...
	defb 010h,01ah,000h,057h,00fh,031h,04dh,000h,015h,01bh,031h,04dh,000h,015h,01ch,010h	; ae28  ...W.1M...1M....
	defb 01ah,000h,057h	; ae38

; ----------------------------------------------------------------------
; DATOS partes: las partes de la sala: modo y limites (partida 0x99B4
;   parte_prepara); 50 bytes = 10 x 5
;   0xae3b..0xae6d  (50 bytes)
DATA_partes:
	defb 004h,0ffh,041h,0ffh,020h,004h,0ffh,040h,025h,058h,000h,0ffh,040h,057h,080h,004h	; ae3b  ..A. ..@%X..@W..
	defb 03fh,052h,0ffh,01eh,000h,03fh,05eh,01fh,080h,002h,05dh,074h,01fh,080h,003h,053h	; ae4b  ?R...?^...]t...S
	defb 066h,0ffh,01eh,000h,065h,078h,0ffh,01eh,001h,0ffh,040h,014h,032h,006h,053h,066h	; ae5b  f...ex....@.2.Sf
	defb 0ffh,01eh	; ae6b

; ----------------------------------------------------------------------
; DATOS paletas: las paletas de las partes: 8 bytes por parte (partida 0x9A59
;   parte_paleta); 16 bytes = 2 x 8
;   0xae6d..0xae7d  (16 bytes)
DATA_paletas:
	defb 022h,002h,006h,003h,050h,004h,030h,002h,022h,002h,007h,003h,070h,004h,050h,001h	; ae6d  "...P.0."...p.P.

; ----------------------------------------------------------------------
; DATOS clases: las clases de actor: 6 bytes (partida 0x8FB7 clase); 66 bytes
;   = 11 x 6
;   0xae7d..0xaebf  (66 bytes)
DATA_clases:
	defb 022h,020h,000h,004h,022h,000h,022h,040h,000h,004h,022h,000h,022h,060h,000h,006h	; ae7d  " .."."@.."."`..
	defb 082h,000h,022h,080h,000h,006h,082h,000h,022h,060h,000h,006h,081h,000h,032h,080h	; ae8d  .."....."`....2.
	defb 000h,006h,001h,001h,022h,0b0h,000h,004h,022h,000h,022h,0a0h,000h,002h,000h,010h	; ae9d  ...."...".".....
	defb 022h,080h,000h,006h,081h,000h,022h,000h,000h,002h,000h,000h,022h,020h,000h,006h	; aead  "....."....." ..
	defb 022h,000h	; aebd

; ----------------------------------------------------------------------
; DATOS salidas: las salidas: 10 bytes cada una hasta 0xFF (partida 0x8B00
;   salidas_mira); 251 bytes = 25 x 10 + 0xFF (el final)
;   0xaebf..0xafba  (251 bytes)
DATA_salidas:
	defb 003h,013h,000h,003h,001h,002h,000h,002h,000h,000h,002h,0ffh,005h,025h,002h,001h	; aebf  .............%..
	defb 008h,003h,0ffh,0ffh,001h,0ffh,005h,026h,002h,001h,001h,001h,0ffh,0ffh,008h,0ffh	; aecf  .......&........
	defb 03fh,040h,001h,002h,001h,000h,0ffh,0ffh,005h,0ffh,028h,057h,002h,001h,001h,003h	; aedf  ?@........(W....
	defb 0ffh,0ffh,004h,0ffh,028h,058h,002h,001h,002h,001h,0ffh,0ffh,009h,0ffh,03fh,076h	; aeef  ....(X........?v
	defb 001h,002h,002h,000h,0ffh,0ffh,00ah,0ffh,03fh,07ch,001h,002h,002h,000h,0ffh,0ffh	; aeff  ........?|......
	defb 003h,0ffh,042h,040h,001h,002h,004h,002h,0ffh,0ffh,006h,0ffh,040h,076h,001h,002h	; af0f  ..B@........@v..
	defb 004h,002h,0ffh,0ffh,007h,0ffh,042h,07ch,001h,002h,004h,002h,0ffh,0ffh,00dh,0ffh	; af1f  ......B|........
	defb 05dh,023h,001h,002h,004h,000h,0ffh,0ffh,00eh,0ffh,05dh,06fh,001h,002h,004h,000h	; af2f  ]#........]o....
	defb 0ffh,0ffh,00bh,0ffh,05eh,023h,001h,002h,005h,002h,0ffh,0ffh,00ch,0ffh,05eh,06fh	; af3f  ....^#........^o
	defb 001h,002h,005h,002h,0ffh,0ffh,010h,0ffh,054h,02eh,001h,002h,004h,002h,04ch,020h	; af4f  ........T.....L
	defb 00fh,0ffh,065h,00eh,001h,002h,006h,000h,054h,000h,012h,0ffh,01ch,068h,001h,002h	; af5f  ..e.....T....h..
	defb 002h,002h,014h,058h,011h,0ffh,077h,00eh,001h,002h,007h,000h,0ffh,0ffh,014h,0ffh	; af6f  ...X..w.........
	defb 040h,018h,001h,002h,000h,000h,0ffh,0ffh,013h,0ffh,042h,018h,001h,002h,003h,002h	; af7f  @.........B.....
	defb 040h,000h,016h,0ffh,068h,006h,001h,002h,007h,002h,066h,000h,015h,0ffh,007h,05fh	; af8f  @...h.....f...._
	defb 001h,002h,002h,000h,000h,058h,018h,0ffh,03ch,01fh,002h,001h,000h,003h,0ffh,0ffh	; af9f  .....X..<.......
	defb 017h,0ffh,03ch,020h,002h,001h,008h,001h,0ffh,0ffh,0ffh	; afaf  ..< .......

; ----------------------------------------------------------------------
; DATOS cambios: los cambios del mapa por numero: 6 bytes (partida 0x96F1
;   cambio_entrada); 204 bytes = 34 x 6
;   0xafba..0xb086  (204 bytes)
DATA_cambios:
	defb 00ah,009h,0d1h,0b3h,086h,0b0h,00ah,009h,0d4h,0b3h,086h,0b0h,01ah,009h,0d1h,0b3h	; afba  ................
	defb 086h,0b0h,01ah,009h,0d4h,0b3h,086h,0b0h,01dh,00dh,0d1h,0b3h,086h,0b0h,01dh,00dh	; afca  ................
	defb 0d4h,0b3h,086h,0b0h,05ah,01ch,0d1h,0b3h,090h,0b0h,05ah,01ch,0d4h,0b3h,090h,0b0h	; afda  ....Z.....Z.....
	defb 05ch,01ch,0d1h,0b3h,090h,0b0h,05ch,01ch,0d4h,0b3h,090h,0b0h,024h,002h,0d7h,0b3h	; afea  \.....\.....$...
	defb 0c9h,0b0h,024h,002h,0dbh,0b3h,0c9h,0b0h,01eh,039h,0d7h,0b3h,09ah,0b0h,01eh,039h	; affa  ..$......9.....9
	defb 0dbh,0b3h,09ah,0b0h,018h,03fh,0d7h,0b3h,03eh,0b1h,018h,03fh,0dbh,0b3h,03eh,0b1h	; b00a  .....?..>..?..>.
	defb 00eh,064h,0d7h,0b3h,098h,0b1h,00eh,064h,0dbh,0b3h,098h,0b1h,006h,066h,0d7h,0b3h	; b01a  .d.....d.....f..
	defb 020h,0b1h,006h,066h,0dbh,0b3h,020h,0b1h,00eh,076h,0d7h,0b3h,0f8h,0b0h,00eh,076h	; b02a   ..f.. ..v.....v
	defb 0dbh,0b3h,0f8h,0b0h,040h,03eh,0d7h,0b3h,058h,0b1h,040h,03eh,0dbh,0b3h,058h,0b1h	; b03a  ....@>..X.@>..X.
	defb 02eh,051h,0d7h,0b3h,006h,0b1h,02eh,051h,0dbh,0b3h,006h,0b1h,05fh,006h,0d7h,0b3h	; b04a  .Q.....Q...._...
	defb 0f8h,0b0h,05fh,006h,0dbh,0b3h,0f8h,0b0h,068h,019h,0d7h,0b3h,006h,0b1h,068h,019h	; b05a  .._.....h.....h.
	defb 0dbh,0b3h,006h,0b1h,07ch,03eh,0d7h,0b3h,078h,0b1h,07ch,03eh,0dbh,0b3h,078h,0b1h	; b06a  ....|>..x.|>..x.
	defb 00eh,068h,0d4h,0b3h,034h,0b1h,00eh,068h,0d1h,0b3h,034h,0b1h	; b07a  .h..4..h..4.

; ----------------------------------------------------------------------
; DATOS cambio_1_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 1 (partida 0x9733, 0x9746); tambien cambio_2_datos;
;   tambien cambio_3_datos; tambien cambio_4_datos; tambien cambio_5_datos;
;   tambien cambio_6_datos
;   0xb086..0xb090  (10 bytes)
DATA_cambio_1_datos:
	defb 002h,002h,00eh,00fh,088h,089h,00ch,00dh,086h,087h	; b086  ..........

; ----------------------------------------------------------------------
; DATOS cambio_7_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 7 (partida 0x9733, 0x9746); tambien cambio_8_datos;
;   tambien cambio_9_datos; tambien cambio_10_datos
;   0xb090..0xb09a  (10 bytes)
DATA_cambio_7_datos:
	defb 002h,002h,052h,053h,088h,089h,050h,051h,086h,087h	; b090  ..RS..PQ..

; ----------------------------------------------------------------------
; DATOS cambio_13_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 13 (partida 0x9733, 0x9746); tambien cambio_14_datos
;   0xb09a..0xb0c9  (47 bytes)
DATA_cambio_13_datos:
	defb 005h,003h,041h,0edh,0edh,041h,0eeh,0eeh,041h,0efh,0efh,037h,0f0h,0f0h,036h,0f1h	; b09a  ..A..A..A..7..6.
	defb 0f1h,041h,0edh,0edh,041h,0eeh,0eeh,041h,04eh,04eh,04ch,04dh,04dh,035h,0f1h,0f1h	; b0aa  .A..A..ANNLMM5..
	defb 041h,050h,050h,041h,04fh,04fh,042h,04fh,04fh,034h,040h,040h,035h,013h,013h	; b0ba  APPAOOBOO4@@5..

; ----------------------------------------------------------------------
; DATOS cambio_11_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 11 (partida 0x9733, 0x9746); tambien cambio_12_datos
;   0xb0c9..0xb0f8  (47 bytes)
DATA_cambio_11_datos:
	defb 005h,003h,07fh,0edh,0edh,041h,0eeh,0eeh,041h,0efh,0efh,037h,0f0h,0f0h,036h,0f1h	; b0c9  .....A..A..7..6.
	defb 0f1h,07fh,0edh,0edh,041h,0eeh,0eeh,041h,04eh,04eh,04ch,04dh,04dh,035h,0f1h,0f1h	; b0d9  ....A..ANNLMM5..
	defb 07fh,050h,050h,041h,04fh,04fh,042h,04fh,04fh,034h,040h,040h,035h,013h,013h	; b0e9  .PPAOOBOO4@@5..

; ----------------------------------------------------------------------
; DATOS cambio_21_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 21 (partida 0x9733, 0x9746); tambien cambio_22_datos;
;   tambien cambio_27_datos; tambien cambio_28_datos
;   0xb0f8..0xb106  (14 bytes)
DATA_cambio_21_datos:
	defb 002h,002h,01fh,020h,068h,069h,020h,040h,069h,041h,040h,040h,040h,041h	; b0f8  ... hi @iA@@@A

; ----------------------------------------------------------------------
; DATOS cambio_25_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 25 (partida 0x9733, 0x9746); tambien cambio_26_datos;
;   tambien cambio_29_datos; tambien cambio_30_datos
;   0xb106..0xb120  (26 bytes)
DATA_cambio_25_datos:
	defb 004h,002h,01fh,020h,068h,069h,06ah,06bh,06ch,06dh,020h,040h,069h,040h,06bh,041h	; b106  ... hijklm @i@kA
	defb 06dh,042h,040h,040h,040h,040h,040h,041h,040h,042h	; b116  mB@@@@@A@B

; ----------------------------------------------------------------------
; DATOS cambio_19_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 19 (partida 0x9733, 0x9746); tambien cambio_20_datos
;   0xb120..0xb134  (20 bytes)
DATA_cambio_19_datos:
	defb 003h,002h,04ah,04bh,04ch,04dh,04eh,04fh,04bh,02ah,04dh,02ah,04fh,029h,02ah,02ah	; b120  ..JKLMNOK*M*O)**
	defb 041h,02ah,041h,029h	; b130

; ----------------------------------------------------------------------
; DATOS cambio_33_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 33 (partida 0x9733, 0x9746); tambien cambio_34_datos
;   0xb134..0xb13e  (10 bytes)
DATA_cambio_33_datos:
	defb 002h,002h,0a2h,0a3h,0a4h,0a5h,0a9h,0aah,0abh,0ach	; b134  ..........

; ----------------------------------------------------------------------
; DATOS cambio_15_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 15 (partida 0x9733, 0x9746); tambien cambio_16_datos
;   0xb13e..0xb158  (26 bytes)
DATA_cambio_15_datos:
	defb 004h,002h,003h,004h,06ch,06dh,053h,054h,051h,052h,014h,041h,06dh,040h,054h,041h	; b13e  ....lmSTQR.Am@TA
	defb 052h,042h,040h,041h,040h,040h,040h,041h,040h,042h	; b14e  RB@A@@@A@B

; ----------------------------------------------------------------------
; DATOS cambio_23_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 23 (partida 0x9733, 0x9746); tambien cambio_24_datos
;   0xb158..0xb178  (32 bytes)
DATA_cambio_23_datos:
	defb 005h,002h,02bh,02ch,06ch,06dh,068h,069h,06ah,06bh,06ch,06dh,02ch,044h,06dh,03fh	; b158  ..+,lmhijklm,Dm?
	defb 069h,040h,06bh,041h,06dh,042h,044h,044h,044h,03fh,040h,040h,040h,041h,040h,042h	; b168  i@kAmBDDD?@@@A@B

; ----------------------------------------------------------------------
; DATOS cambio_31_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 31 (partida 0x9733, 0x9746); tambien cambio_32_datos
;   0xb178..0xb198  (32 bytes)
DATA_cambio_31_datos:
	defb 005h,002h,01fh,020h,068h,069h,068h,069h,06ah,06bh,06ch,06dh,020h,040h,069h,041h	; b178  ... hihijklm @iA
	defb 069h,040h,06bh,041h,06dh,042h,040h,040h,040h,041h,040h,040h,040h,041h,040h,042h	; b188  i@kAmB@@@A@@@A@B

; ----------------------------------------------------------------------
; DATOS cambio_17_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 17 (partida 0x9733, 0x9746); tambien cambio_18_datos
;   0xb198..0xb1a6  (14 bytes)
DATA_cambio_17_datos:
	defb 002h,002h,00ah,00bh,0c1h,0c2h,013h,00ah,014h,0c1h,013h,013h,013h,014h	; b198  ..............

; ----------------------------------------------------------------------
; DATOS cambios_fijos: los cambios del mapa que siempre corren: cuantos y 6
;   bytes cada uno (partida 0xA473); 1 bytes = 0 x 6 + 1 (00)
;   0xb1a6..0xb1a7  (1 bytes)
DATA_cambios_fijos:
	defb 000h	; b1a6

; ----------------------------------------------------------------------
; DATOS zonas: las zonas: 6 bytes (sonido, ?, fila, columna, alto, ancho;
;   partida 0x8A6B zonas_mira); 199 bytes = 33 x 6 + 0xFF (el final)
;   0xb1a7..0xb26e  (199 bytes)
DATA_zonas:
	defb 043h,000h,00bh,00ah,001h,002h,043h,001h,00bh,01ah,001h,002h,043h,002h,00fh,01dh	; b1a7  C.....C.....C...
	defb 001h,002h,043h,003h,01eh,05ah,001h,002h,043h,004h,01eh,05ch,001h,002h,06ch,000h	; b1b7  ..C..Z..C..\..l.
	defb 03ch,01dh,002h,002h,06ch,001h,03ch,021h,002h,002h,06ch,002h,005h,023h,002h,002h	; b1c7  <...l.<!..l..#..
	defb 06ch,003h,005h,027h,002h,002h,06ch,004h,03fh,018h,001h,002h,06ch,005h,043h,018h	; b1d7  l..'..l.?...l.C.
	defb 001h,002h,06ch,006h,043h,040h,001h,002h,06ch,007h,03eh,040h,001h,002h,06ch,008h	; b1e7  ..l.C@..l.>@..l.
	defb 055h,02eh,001h,002h,06ch,009h,064h,00eh,001h,002h,06ch,00ah,01dh,068h,001h,002h	; b1f7  U...l.d...l..h..
	defb 06ch,00bh,076h,00eh,001h,002h,06ch,00ch,069h,006h,001h,002h,06ch,00dh,006h,05fh	; b207  l.v...l.i...l.._
	defb 001h,002h,06ch,00eh,03eh,07ch,001h,002h,06ch,00fh,043h,07ch,001h,002h,06dh,003h	; b217  ..l.>|..l.C|..m.
	defb 028h,055h,002h,002h,06dh,003h,028h,059h,002h,002h,06dh,003h,05ch,06fh,001h,002h	; b227  (U..m.(Y..m.\o..
	defb 06dh,003h,05fh,06fh,001h,002h,06dh,003h,05ch,023h,001h,002h,06dh,003h,05fh,023h	; b237  m._o..m.\#..m._#
	defb 001h,002h,06dh,000h,031h,075h,001h,002h,06dh,001h,04bh,057h,001h,002h,06bh,000h	; b247  ..m.1u..m.KW..k.
	defb 060h,00eh,001h,002h,06ah,000h,01eh,06ah,001h,002h,06ah,001h,073h,00dh,001h,002h	; b257  `...j..j..j.s...
	defb 06ah,002h,06bh,00eh,001h,002h,0ffh	; b267

; ----------------------------------------------------------------------
; DATOS guiones: la lista de guiones: la palabra 0 es la tabla de rutinas, las
;   demas los guiones de actor (partida 0x9AC6 guion_llama, 0x9ADA
;   guion_actor)
;   0xb26e..0xb284  (22 bytes)
DATA_guiones:
	defb 084h,0b2h,0b8h,0b2h,0eah,0b2h,001h,0b3h,00ch,0b3h,0e5h,0b2h,043h,0b3h,050h,0b3h	; b26e  ............C.P.
	defb 07ch,0b3h,074h,0b3h,0a8h,0b2h	; b27e

; ----------------------------------------------------------------------
; DATOS rutinas: la tabla de rutinas de la sala (primera palabra de la lista
;   de guiones)
;   0xb284..0xb296  (18 bytes)
DATA_rutinas:
	defb 0abh,0b2h,0bbh,0b2h,062h,0b3h,097h,0b2h,096h,0b2h,096h,0b2h,096h,0b2h,096h,0b2h	; b284  ....b...........
	defb 023h,0b3h	; b294

; ======================================================================
; CODIGO 0xb296..0xb2a0  (10 bytes)
; ======================================================================


sala_orden_4:		; La rutina 4 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 4; la tabla 0xB284)
	ret			;b296   ; nada: la rutina esta vacia
sala_orden_3:		; La rutina 3 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 3; la tabla 0xB284)
	ld hl,0b2a0h		;b297   ; la salida de 0xB2A0...
	call 00218h		;b29a   ; -> motor L_0218 | ...pedida (motor 0x0218 -> partida 0x98B6 salida_guion)
	jp jugador_guion_fe		;b29d   ; y el jugador con el guion 0xFE (quieto)

; ----------------------------------------------------------------------
; DATOS dato_B2A0: lo nombra el codigo de la sala: ld hl,0b2a0h; se lo pasa a
;   0x0218 (motor -> partida 0x98B6 salida_guion): una salida pedida por la
;   sala, a 0xC208 en 0xB297
;   0xb2a0..0xb2a8  (8 bytes)
DATA_dato_B2A0:
	defb 0ffh,0ffh,061h,00eh,009h,000h,0ffh,0ffh	; b2a0  ..a.....

; ----------------------------------------------------------------------
; DATOS guion_10: el guion de actor 10 (partida 0x9ADA guion_actor)
;   0xb2a8..0xb2ab  (3 bytes)
DATA_guion_10:
	defb 000h,080h,0feh	; b2a8

; ======================================================================
; CODIGO 0xb2ab..0xb2b1  (6 bytes)
; ======================================================================


sala_orden_0:		; La rutina 0 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 0; la tabla 0xB284)
	ld hl,0b2b1h		;b2ab   ; el actor suelto de 0xB2B1...
	jp 0022ah		;b2ae   ; -> motor L_022A | ...sale (motor 0x022A -> partida 0x9016 actor_suelto)

; ----------------------------------------------------------------------
; DATOS dato_B2B1: lo nombra el codigo de la sala: ld hl,0b2b1h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB2AB
;   0xb2b1..0xb2b8  (7 bytes)
DATA_dato_B2B1:
	defb 01ch,06ah,007h,001h,003h,0ffh,000h	; b2b1

; ----------------------------------------------------------------------
; DATOS guion_1: el guion de actor 1 (partida 0x9ADA guion_actor)
;   0xb2b8..0xb2bb  (3 bytes)
DATA_guion_1:
	defb 000h,080h,0fdh	; b2b8

; ======================================================================
; CODIGO 0xb2bb..0xb2d7  (28 bytes)
; ======================================================================


sala_orden_1:		; La rutina 1 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 1; la tabla 0xB284)
	ld a,007h		;b2bb   ; IX = el actor con +1 = 7...
	call 08027h		;b2bd   ; -> partida L_8027 | ...(partida 0x9429 actor_con_1)
	ret c			;b2c0   ; no esta: nada
	ld a,005h		;b2c1   ; su guion = 5 desde el principio
	call guion_desde_cero		;b2c3
	ld hl,0b2deh		;b2c6   ; el actor suelto de 0xB2DE...
	call 0022ah		;b2c9   ; -> motor L_022A | ...sale
	ld a,003h		;b2cc   ; el jugador con el guion 3
	call jugador_guion		;b2ce
	ld hl,0b2d7h		;b2d1   ; y el actor suelto de 0xB2D7
	jp 0022ah		;b2d4   ; -> motor L_022A

; ----------------------------------------------------------------------
; DATOS dato_B2D7: lo nombra el codigo de la sala: ld hl,0b2d7h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB2D1
;   0xb2d7..0xb2de  (7 bytes)
DATA_dato_B2D7:
	defb 01dh,06ah,009h,004h,002h,0ffh,000h	; b2d7

; ----------------------------------------------------------------------
; DATOS dato_B2DE: lo nombra el codigo de la sala: ld hl,0b2deh; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB2C6
;   0xb2de..0xb2e5  (7 bytes)
DATA_dato_B2DE:
	defb 01ch,06ah,001h,002h,002h,0ffh,000h	; b2de

; ----------------------------------------------------------------------
; DATOS guion_5: el guion de actor 5 (partida 0x9ADA guion_actor)
;   0xb2e5..0xb2ea  (5 bytes)
DATA_guion_5:
	defb 001h,080h,000h,00ah,0ffh	; b2e5

; ----------------------------------------------------------------------
; DATOS guion_2: el guion de actor 2 (partida 0x9ADA guion_actor)
;   0xb2ea..0xb301  (23 bytes)
DATA_guion_2:
	defb 001h,086h,080h,000h,009h,085h,000h,001h,082h,000h,003h,002h,001h,084h,004h,002h	; b2ea  ................
	defb 086h,080h,00ch,074h,00ah,01eh,0ffh	; b2fa

; ----------------------------------------------------------------------
; DATOS guion_3: el guion de actor 3 (partida 0x9ADA guion_actor)
;   0xb301..0xb30c  (11 bytes)
DATA_guion_3:
	defb 001h,084h,086h,000h,01bh,00ah,015h,00bh,008h,080h,0ffh	; b301  ...........

; ----------------------------------------------------------------------
; DATOS guion_4: el guion de actor 4 (partida 0x9ADA guion_actor)
;   0xb30c..0xb323  (23 bytes)
DATA_guion_4:
	defb 001h,086h,084h,085h,080h,082h,000h,002h,002h,001h,084h,000h,002h,084h,00ch,074h	; b30c  ...............t
	defb 00ah,01dh,000h,001h,004h,002h,0ffh	; b31c

; ======================================================================
; CODIGO 0xb323..0xb334  (17 bytes)
; ======================================================================


sala_orden_8:		; La rutina 8 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 8; la tabla 0xB284)
	ld hl,0b33bh		;b323   ; la salida de 0xB33B...
	call 00218h		;b326   ; -> motor L_0218 | ...pedida
	ld a,006h		;b329   ; el jugador con el guion 6
	call jugador_guion		;b32b
	ld hl,0b334h		;b32e   ; y el actor suelto de 0xB334
	jp 0022ah		;b331   ; -> motor L_022A

; ----------------------------------------------------------------------
; DATOS dato_B334: lo nombra el codigo de la sala: ld hl,0b334h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB32E
;   0xb334..0xb33b  (7 bytes)
DATA_dato_B334:
	defb 076h,00eh,001h,007h,002h,0ffh,000h	; b334

; ----------------------------------------------------------------------
; DATOS dato_B33B: lo nombra el codigo de la sala: ld hl,0b33bh; se lo pasa a
;   0x0218 (motor -> partida 0x98B6 salida_guion): una salida pedida por la
;   sala, a 0xC208 en 0xB323
;   0xb33b..0xb343  (8 bytes)
DATA_dato_B33B:
	defb 0ffh,0ffh,077h,00eh,007h,000h,0ffh,0ffh	; b33b  ..w.....

; ----------------------------------------------------------------------
; DATOS guion_6: el guion de actor 6 (partida 0x9ADA guion_actor)
;   0xb343..0xb350  (13 bytes)
DATA_guion_6:
	defb 001h,085h,084h,080h,084h,084h,082h,082h,084h,000h,007h,084h,0ffh	; b343  .............

; ----------------------------------------------------------------------
; DATOS guion_7: el guion de actor 7 (partida 0x9ADA guion_actor)
;   0xb350..0xb362  (18 bytes)
DATA_guion_7:
	defb 001h,086h,084h,000h,002h,085h,080h,084h,00ch,074h,00ah,016h,084h,083h,083h,084h	; b350  .........t......
	defb 084h,0feh	; b360

; ======================================================================
; CODIGO 0xb362..0xb374  (18 bytes)
; ======================================================================


sala_orden_2:		; La rutina 2 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 2; la tabla 0xB284)
	ld hl,0b396h		;b362   ; la salida de 0xB396...
	call 00218h		;b365   ; -> motor L_0218 | ...pedida
	ld a,009h		;b368   ; el jugador con el guion 9
	call jugador_guion		;b36a
	ld hl,0b39eh		;b36d   ; y el actor suelto de 0xB39E
	call 0022ah		;b370   ; -> motor L_022A
	ret			;b373   ; vuelve

; ----------------------------------------------------------------------
; DATOS guion_9: el guion de actor 9 (partida 0x9ADA guion_actor)
;   0xb374..0xb37c  (8 bytes)
DATA_guion_9:
	defb 001h,084h,000h,002h,080h,081h,080h,0fdh	; b374  ........

; ----------------------------------------------------------------------
; DATOS guion_8: el guion de actor 8 (partida 0x9ADA guion_actor)
;   0xb37c..0xb396  (26 bytes)
DATA_guion_8:
	defb 001h,084h,000h,002h,081h,081h,082h,082h,081h,081h,080h,00ch,074h,00ah,015h,080h	; b37c  ............t...
	defb 001h,001h,086h,080h,00ch,074h,00ah,016h,08eh,0ffh	; b38c  .....t....

; ----------------------------------------------------------------------
; DATOS dato_B396: lo nombra el codigo de la sala: ld hl,0b396h; se lo pasa a
;   0x0218 (motor -> partida 0x98B6 salida_guion): una salida pedida por la
;   sala, a 0xC208 en 0xB362
;   0xb396..0xb39e  (8 bytes)
DATA_dato_B396:
	defb 0ffh,0ffh,074h,00dh,007h,000h,066h,000h	; b396  ..t...f.

; ----------------------------------------------------------------------
; DATOS dato_B39E: lo nombra el codigo de la sala: ld hl,0b39eh; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB36D
;   0xb39e..0xb3a5  (7 bytes)
DATA_dato_B39E:
	defb 073h,00fh,001h,008h,002h,0ffh,000h	; b39e

; ======================================================================
; CODIGO 0xb3a5..0xb3c7  (34 bytes)
; ======================================================================


jugador_guion_fe:		; El jugador con el guion 0xFE (quieto) desde el principio
	ld a,0feh		;b3a5   ; 0xFE
jugador_guion:		; El jugador (0xC500) con el guion A desde el principio
	ld ix,0c500h		;b3a7   ; el jugador
guion_desde_cero:		; +2 = A, el guion del actor IX, desde el principio: +3, +0E y +5 a 0
	ld (ix+002h),a		;b3ab   ; el guion
	xor a			;b3ae   ; 0:
	ld (ix+003h),a		;b3af   ; la orden,
	ld (ix+00eh),a		;b3b2   ; la espera
	ld (ix+005h),a		;b3b5   ; y las repeticiones
	ret			;b3b8   ; vuelve
combate_con:		; El combate con el enemigo A, sin actor, y 0xC1A1 = 1 (como 0xB0EC de otras salas); sin llamada encontrada en esta sala
	ld (0c21dh),a		;b3b9   ; el enemigo
	ld a,0ffh		;b3bc   ; sin actor
	ld (0c21ch),a		;b3be   ; 0xC21C combate_actor = A (el actor con el que empieza el combate (0xFF: un combate pedido con la variable 0x2056))
	ld a,001h		;b3c1   ; 0xC1A1 = 1: empieza (estado 8)
	ld (0c1a1h),a		;b3c3   ; 0xC1A1 pausa = A (distinto de 0: pausa (estado 8))
	ret			;b3c6   ; vuelve

; ----------------------------------------------------------------------
; DATOS tramos: los tramos: 4 bytes (fila desde, hasta, columna desde, hasta;
;   partida 0x955F tramo_busca); 9 bytes = 2 x 4 + 0xFF (el final)
;   0xb3c7..0xb3d0  (9 bytes)
DATA_tramos:
	defb 000h,040h,000h,020h,000h,040h,020h,026h,0ffh	; b3c7  .@. .@ &.

; ======================================================================
; CODIGO 0xb3d0..0xb3d1  (1 bytes)
; ======================================================================


sala_gancho:		; La rutina de la sala (0xAE14): con A = 0 e IX = un actor, acarreo si se pinta en la tabla de bloques (partida 0x84AB); con A = 1, por cada bloque del actor (HL = fila y columna dentro, 0x84EB/0x84F4); y en el area 15 (0x8B9D)
	ret			;b3d0   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS cambio_1_lista: la lista de cuadros del cambio 1 (partida 0x975A);
;   tambien cambio_3_lista; tambien cambio_5_lista; tambien cambio_7_lista;
;   tambien cambio_9_lista; tambien cambio_34_lista
;   0xb3d1..0xb3d4  (3 bytes)
DATA_cambio_1_lista:
	defb 001h,001h,001h	; b3d1

; ----------------------------------------------------------------------
; DATOS cambio_2_lista: la lista de cuadros del cambio 2 (partida 0x975A);
;   tambien cambio_4_lista; tambien cambio_6_lista; tambien cambio_8_lista;
;   tambien cambio_10_lista; tambien cambio_33_lista
;   0xb3d4..0xb3d7  (3 bytes)
DATA_cambio_2_lista:
	defb 001h,001h,000h	; b3d4

; ----------------------------------------------------------------------
; DATOS cambio_11_lista: la lista de cuadros del cambio 11 (partida 0x975A);
;   tambien cambio_13_lista; tambien cambio_15_lista; tambien cambio_17_lista;
;   tambien cambio_19_lista; tambien cambio_21_lista; tambien cambio_23_lista;
;   tambien cambio_25_lista; tambien cambio_27_lista; tambien cambio_29_lista;
;   tambien cambio_31_lista
;   0xb3d7..0xb3db  (4 bytes)
DATA_cambio_11_lista:
	defb 002h,005h,001h,002h	; b3d7

; ----------------------------------------------------------------------
; DATOS cambio_12_lista: la lista de cuadros del cambio 12 (partida 0x975A);
;   tambien cambio_14_lista; tambien cambio_16_lista; tambien cambio_18_lista;
;   tambien cambio_20_lista; tambien cambio_22_lista; tambien cambio_24_lista;
;   tambien cambio_26_lista; tambien cambio_28_lista; tambien cambio_30_lista;
;   tambien cambio_32_lista; 3 cuadros y el 0 final
;   0xb3db..0xb3df  (4 bytes)
DATA_cambio_12_lista:
	defb 002h,005h,001h,000h	; b3db

; ----------------------------------------------------------------------
; DATOS listas_B3DF: 2 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb3df..0xb3f5  (22 bytes)
DATA_listas_B3DF:
	defb 003h,005h,001h,002h,003h,003h,005h,002h,001h,000h,004h,005h,001h,002h,003h,004h	; b3df  ................
	defb 004h,005h,003h,002h,001h,000h	; b3ef

; ----------------------------------------------------------------------
; DATOS relleno_B3F5: ceros hasta 0xB400
;   0xb3f5..0xb400  (11 bytes)
DATA_relleno_B3F5:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3f5  ...........

; ----------------------------------------------------------------------
; DATOS actores: la lista de actores (partida 0x9460 entrada_n): 12 bytes,
;   0xFF separa las partes; 0xB400-0xB7FF va en la partida guardada (partidas
;   0xD12B); 1024 bytes = 85 x 12 + 4 (00 00 00 00)
;   0xb400..0xb800  (1024 bytes)
DATA_actores:
	defb 000h,01eh,021h,005h,007h,038h,020h,026h,01eh,022h,027h,000h,000h,043h,007h,00ah	; b400  ..!..8 &."'..C..
	defb 040h,052h,000h,016h,043h,007h,03eh,000h,000h,05ah,00eh,000h,0ffh,080h,0ffh,080h	; b410  @R..C.>..Z......
	defb 00ah,002h,0ffh,0ffh,000h,006h,01ch,006h,000h,00ah,019h,020h,000h,000h,069h,000h	; b420  ........... ..i.
	defb 000h,010h,011h,006h,00ah,018h,00dh,015h,000h,000h,069h,001h,000h,024h,010h,006h	; b430  ..........i..$..
	defb 020h,02ah,009h,01ch,000h,000h,069h,002h,000h,02ch,00fh,006h,028h,030h,005h,015h	; b440   *....i..,..(0..
	defb 000h,000h,069h,003h,000h,035h,011h,006h,030h,03ch,00ch,015h,000h,000h,069h,004h	; b450  ..i..5..0<....i.
	defb 000h,046h,002h,00ah,040h,052h,000h,016h,046h,002h,03dh,000h,000h,04bh,003h,00ah	; b460  .F..@R..F.=..K..
	defb 040h,052h,000h,016h,04bh,003h,03dh,000h,000h,04dh,005h,00ah,040h,052h,000h,016h	; b470  @R..K.=..M..@R..
	defb 04dh,005h,03dh,000h,000h,04eh,00bh,00ah,040h,052h,000h,016h,04eh,00bh,03dh,000h	; b480  M.=..N..@R..N.=.
	defb 000h,04bh,011h,00ah,040h,052h,000h,016h,04bh,011h,03dh,000h,000h,04ah,013h,00ah	; b490  .K..@R..K.=..J..
	defb 040h,052h,000h,016h,04ah,013h,03dh,000h,000h,046h,013h,00ah,040h,052h,000h,016h	; b4a0  @R..J.=..F..@R..
	defb 046h,013h,03dh,000h,000h,043h,00ch,00ah,040h,052h,000h,016h,043h,00ch,03dh,000h	; b4b0  F.=..C..@R..C.=.
	defb 000h,005h,033h,004h,002h,00ch,029h,040h,005h,033h,026h,000h,000h,005h,044h,004h	; b4c0  ..3...)@.3&...D.
	defb 002h,00ch,038h,04ch,005h,044h,026h,000h,000h,008h,054h,004h,003h,010h,04ch,058h	; b4d0  ..8L.D&...T...LX
	defb 008h,054h,026h,000h,000h,010h,02eh,004h,007h,018h,02ch,032h,010h,02eh,026h,000h	; b4e0  .T&.......,2..&.
	defb 000h,01ch,02dh,004h,012h,022h,02ch,032h,01ch,02dh,026h,000h,000h,022h,032h,004h	; b4f0  ..-..",2.-&.."2.
	defb 01ch,028h,02ch,032h,022h,032h,026h,000h,000h,01eh,03bh,004h,014h,024h,038h,048h	; b500  .(,2"2&......$8H
	defb 01eh,03bh,026h,000h,000h,025h,03ch,004h,020h,02ch,038h,040h,025h,03ch,026h,000h	; b510  ..&..%<. ,8@%<&.
	defb 000h,02ch,03bh,004h,028h,030h,038h,042h,02ch,03bh,026h,000h,000h,02eh,030h,004h	; b520  .,..(08B,.&...0.
	defb 028h,032h,028h,03ch,02eh,030h,026h,000h,000h,034h,040h,004h,02dh,03ah,03ch,044h	; b530  (2(<.0&..4@.-:<D
	defb 034h,040h,026h,000h,000h,019h,054h,004h,014h,024h,048h,058h,019h,054h,026h,000h	; b540  4@&...T..$HX.T&.
	defb 000h,021h,053h,004h,01ch,028h,050h,058h,021h,053h,026h,000h,000h,02eh,050h,004h	; b550  .!S..(PX!S&...P.
	defb 02ah,034h,04ch,058h,02eh,050h,026h,000h,000h,01ch,07bh,003h,008h,020h,078h,080h	; b560  *4LX.P&...{.. x.
	defb 01ch,07bh,041h,000h,002h,026h,07ch,003h,01ch,038h,078h,080h,026h,07ch,041h,000h	; b570  .{A..&|..8x.&|A.
	defb 000h,028h,060h,003h,024h,02ch,05bh,078h,028h,060h,041h,000h,000h,032h,066h,003h	; b580  .(`.$,[x(`A..2f.
	defb 02ch,038h,062h,06bh,032h,066h,041h,000h,000h,034h,06bh,003h,02ch,038h,067h,072h	; b590  ,8bk2fA..4k.,8gr
	defb 034h,06bh,041h,000h,000h,03ch,066h,003h,038h,040h,062h,06ch,03ch,066h,041h,000h	; b5a0  4kA..<f.8@bl<fA.
	defb 000h,04dh,04bh,002h,048h,054h,048h,04fh,04dh,04bh,03fh,000h,000h,053h,04ch,002h	; b5b0  .MK.HTHOMK?..SL.
	defb 04eh,058h,048h,04fh,053h,04ch,03fh,000h,000h,057h,04bh,002h,052h,060h,049h,04fh	; b5c0  NXHOSL?..WK.R`IO
	defb 057h,04bh,03fh,000h,000h,04dh,053h,002h,04bh,054h,04eh,05ch,04dh,053h,03fh,000h	; b5d0  WK?..MS.KTN\MS?.
	defb 000h,04eh,059h,002h,04bh,054h,054h,060h,04eh,059h,03fh,000h,000h,04dh,062h,002h	; b5e0  .NY.KTT`NY?..Mb.
	defb 048h,054h,05fh,066h,04dh,062h,03fh,000h,000h,055h,062h,002h,050h,05ch,058h,066h	; b5f0  HT_fMb?..Ub.P\Xf
	defb 055h,062h,03fh,000h,000h,055h,052h,002h,053h,05ah,04eh,05ah,055h,052h,03fh,000h	; b600  Ub?..UR.SZNZUR?.
	defb 000h,04eh,07ch,003h,046h,058h,079h,080h,04eh,07ch,041h,000h,000h,047h,077h,003h	; b610  .N|.FXy.N|A..Gw.
	defb 042h,050h,070h,07ch,047h,077h,041h,000h,000h,052h,076h,003h,04ch,058h,074h,07ch	; b620  BPp|GwA..Rv.LXt|
	defb 052h,076h,041h,000h,000h,058h,077h,003h,054h,05ch,074h,07eh,058h,077h,041h,000h	; b630  RvA..Xw.T\t~XwA.
	defb 000h,052h,06fh,003h,048h,058h,06ch,074h,052h,06fh,041h,000h,000h,057h,070h,003h	; b640  .Ro.HXltRoA..Wp.
	defb 050h,05bh,06ch,074h,057h,070h,041h,000h,000h,04fh,068h,003h,048h,058h,064h,06ch	; b650  P[ltWpA..Oh.HXdl
	defb 04fh,068h,041h,000h,000h,057h,068h,003h,054h,060h,060h,06ch,057h,068h,041h,000h	; b660  OhA..Wh.T``lWhA.
	defb 000h,052h,046h,003h,040h,060h,044h,04ch,052h,046h,041h,000h,000h,058h,025h,003h	; b670  .RF.@`DLRFA..X%.
	defb 055h,05bh,020h,038h,058h,025h,041h,000h,000h,058h,040h,003h,050h,060h,03ch,044h	; b680  U[ 8X%A..X@.P`<D
	defb 058h,040h,041h,000h,000h,063h,071h,004h,060h,068h,06ch,078h,063h,071h,026h,000h	; b690  X@A..cq.`hlxcq&.
	defb 000h,063h,07ah,004h,060h,06ch,074h,080h,063h,07ah,026h,000h,000h,06ah,074h,004h	; b6a0  .cz.`lt.cz&..jt.
	defb 067h,070h,06ch,07ch,06ah,074h,026h,000h,000h,06ah,068h,004h,065h,070h,060h,070h	; b6b0  gpl|jt&..jh.ep`p
	defb 06ah,068h,026h,000h,000h,063h,060h,004h,05fh,068h,058h,06ch,063h,060h,026h,000h	; b6c0  jh&..c`._hXlc`&.
	defb 000h,063h,050h,004h,05fh,068h,048h,05ch,063h,050h,026h,000h,000h,06bh,04dh,004h	; b6d0  .cP._hH\cP&..kM.
	defb 068h,074h,049h,055h,06bh,04dh,026h,000h,000h,06fh,055h,004h,068h,074h,052h,05ch	; b6e0  htIUkM&..oU.htR\
	defb 06fh,055h,026h,000h,000h,06bh,059h,004h,068h,074h,056h,060h,06bh,059h,026h,000h	; b6f0  oU&..kY.htV`kY&.
	defb 000h,06eh,05eh,004h,067h,074h,05ah,064h,06eh,05eh,026h,000h,000h,065h,023h,008h	; b700  .n^.gtZdn^&..e#.
	defb 061h,06ch,020h,028h,065h,023h,040h,000h,000h,06ah,024h,008h,068h,070h,020h,028h	; b710  al (e#@..j$.hp (
	defb 06ah,024h,040h,000h,000h,06eh,022h,008h,06ch,074h,020h,028h,06eh,022h,040h,000h	; b720  j$@..n".lt (n"@.
	defb 000h,070h,02ch,008h,06eh,074h,024h,03ch,070h,02ch,040h,000h,000h,06ah,03ch,008h	; b730  .p,.nt$<p,@..j<.
	defb 067h,070h,030h,042h,06ah,03ch,040h,000h,000h,063h,02bh,008h,060h,068h,028h,038h	; b740  gp0Bj<@..c+.`h(8
	defb 063h,02bh,040h,000h,000h,063h,03eh,008h,060h,068h,034h,044h,063h,03eh,040h,000h	; b750  c+@..c>.`h4Dc>@.
	defb 000h,064h,046h,008h,060h,06ch,044h,049h,064h,046h,040h,000h,000h,06ah,046h,008h	; b760  .dF.`lDIdF@..jF.
	defb 068h,074h,044h,049h,06ah,046h,040h,000h,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b770  htDIjF@.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b780  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b790  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7f0  ................
