; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d3_7B (se ejecuta en 0xAE00)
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
	defb 040h,0aeh,000h,0b4h,08dh,0afh,0a8h,0aeh,0a9h,0aeh,07fh,0b2h,08ch,0b2h,069h,0b3h	; ae00  @.............i.
	defb 049h,0b3h,096h,0aeh,072h,0b3h,086h,0aeh	; ae10  I...r...

; ----------------------------------------------------------------------
; DATOS modos: los modos de las partes: 5 bytes por modo (partida 0x99E0
;   parte_modo, lista fija 0xAE18); 40 bytes = 8 x 5
;   0xae18..0xae40  (40 bytes)
DATA_modos:
	defb 00eh,021h,046h,000h,014h,08fh,031h,04dh,000h,015h,010h,021h,046h,000h,016h,011h	; ae18  .!F...1M...!F...
	defb 010h,01ah,000h,057h,00fh,031h,04dh,000h,015h,01bh,031h,04dh,000h,015h,01ch,010h	; ae28  ...W.1M...1M....
	defb 01ah,000h,057h,01eh,010h,01ah,000h,057h	; ae38  ..W....W

; ----------------------------------------------------------------------
; DATOS partes: las partes de la sala: modo y limites (partida 0x99B4
;   parte_prepara); 70 bytes = 14 x 5
;   0xae40..0xae86  (70 bytes)
DATA_partes:
	defb 004h,0ffh,041h,0ffh,020h,004h,0ffh,040h,025h,058h,000h,0ffh,040h,057h,080h,004h	; ae40  ..A. ..@%X..@W..
	defb 03fh,052h,0ffh,01eh,000h,03fh,05eh,01fh,080h,002h,05dh,074h,01fh,080h,003h,053h	; ae50  ?R...?^...]t...S
	defb 066h,0ffh,01eh,000h,065h,078h,0ffh,01eh,001h,0ffh,040h,014h,032h,006h,053h,066h	; ae60  f...ex....@.2.Sf
	defb 0ffh,01eh,005h,0ffh,041h,0ffh,020h,005h,0ffh,040h,025h,058h,006h,03fh,05dh,01fh	; ae70  ....A. ..@%X.?].
	defb 080h,007h,053h,066h,0ffh,01eh	; ae80

; ----------------------------------------------------------------------
; DATOS paletas: las paletas de las partes: 8 bytes por parte (partida 0x9A59
;   parte_paleta); 16 bytes = 2 x 8
;   0xae86..0xae96  (16 bytes)
DATA_paletas:
	defb 022h,002h,006h,003h,050h,004h,030h,002h,022h,002h,007h,003h,070h,004h,050h,001h	; ae86  "...P.0."...p.P.

; ----------------------------------------------------------------------
; DATOS clases: las clases de actor: 6 bytes (partida 0x8FB7 clase); 18 bytes
;   = 3 x 6
;   0xae96..0xaea8  (18 bytes)
DATA_clases:
	defb 022h,020h,000h,002h,000h,000h,022h,040h,000h,002h,000h,000h,022h,060h,000h,002h	; ae96  " ...."@...."`..
	defb 000h,000h	; aea6

; ----------------------------------------------------------------------
; DATOS salidas: las salidas: 10 bytes cada una hasta 0xFF (partida 0x8B00
;   salidas_mira); 1 bytes = 0 x 10 + 0xFF (el final)
;   0xaea8..0xaea9  (1 bytes)
DATA_salidas:
	defb 0ffh	; aea8

; ----------------------------------------------------------------------
; DATOS cambios: los cambios del mapa por numero: 6 bytes (partida 0x96F1
;   cambio_entrada); 228 bytes = 38 x 6
;   0xaea9..0xaf8d  (228 bytes)
DATA_cambios:
	defb 005h,05ah,08eh,0afh,09dh,0afh,017h,05ah,08eh,0afh,0a7h,0afh,005h,05ah,08eh,0afh	; aea9  .Z.....Z.....Z..
	defb 0b1h,0afh,015h,05ah,08eh,0afh,0c7h,0afh,005h,05ah,08eh,0afh,0ddh,0afh,012h,05ah	; aeb9  ...Z.....Z.....Z
	defb 08eh,0afh,0fdh,0afh,005h,05ah,08eh,0afh,022h,0b0h,011h,05ah,08eh,0afh,03ch,0b0h	; aec9  .....Z.."..Z..<.
	defb 007h,05ah,09ah,0afh,066h,0b0h,010h,05ah,09ah,0afh,078h,0b0h,009h,05ch,09ah,0afh	; aed9  .Z..f..Z..x..\..
	defb 09dh,0b0h,00fh,05bh,09ah,0afh,0a3h,0b0h,00eh,05bh,091h,0afh,0bdh,0b0h,011h,05dh	; aee9  ...[.....[.....]
	defb 091h,0afh,0c5h,0b0h,00eh,05bh,091h,0afh,0cfh,0b0h,00eh,05ch,091h,0afh,0d7h,0b0h	; aef9  .....[.....\....
	defb 00ah,05bh,091h,0afh,0dfh,0b0h,00eh,05dh,091h,0afh,0eah,0b0h,011h,05bh,091h,0afh	; af09  .[.....].....[..
	defb 0f0h,0b0h,009h,05bh,08eh,0afh,0fbh,0b0h,00bh,05fh,08eh,0afh,02dh,0b1h,008h,05bh	; af19  ...[....._..-..[
	defb 08eh,0afh,035h,0b1h,008h,05ch,08eh,0afh,06fh,0b1h,00bh,05bh,08eh,0afh,073h,0b1h	; af29  ..5..\..o..[..s.
	defb 015h,05ch,08eh,0afh,095h,0b1h,006h,05bh,08eh,0afh,099h,0b1h,00ch,05bh,08eh,0afh	; af39  .\.....[.....[..
	defb 0a4h,0b1h,015h,05bh,08eh,0afh,0beh,0b1h,005h,05bh,08eh,0afh,0c9h,0b1h,00dh,05bh	; af49  ...[.....[.....[
	defb 08eh,0afh,0d7h,0b1h,015h,05bh,08eh,0afh,0e9h,0b1h,005h,05bh,08eh,0afh,0f7h,0b1h	; af59  .....[.....[....
	defb 00eh,05bh,08eh,0afh,001h,0b2h,015h,05bh,08eh,0afh,00bh,0b2h,00eh,05dh,08eh,0afh	; af69  .[.....[.....]..
	defb 015h,0b2h,00eh,05dh,08eh,0afh,01bh,0b2h,005h,05bh,08eh,0afh,021h,0b2h,009h,05eh	; af79  ...].....[..!..^
	defb 08eh,0afh,05fh,0b2h	; af89

; ----------------------------------------------------------------------
; DATOS cambios_fijos: los cambios del mapa que siempre corren: cuantos y 6
;   bytes cada uno (partida 0xA473); 1 bytes = 0 x 6 + 1 (00)
;   0xaf8d..0xaf8e  (1 bytes)
DATA_cambios_fijos:
	defb 000h	; af8d

; ----------------------------------------------------------------------
; DATOS cambio_1_lista: la lista de cuadros del cambio 1 (partida 0x975A);
;   tambien cambio_2_lista; tambien cambio_3_lista; tambien cambio_4_lista;
;   tambien cambio_5_lista; tambien cambio_6_lista; tambien cambio_7_lista;
;   tambien cambio_8_lista; tambien cambio_20_lista; tambien cambio_21_lista;
;   tambien cambio_22_lista; tambien cambio_23_lista; tambien cambio_24_lista;
;   tambien cambio_25_lista; tambien cambio_26_lista; tambien cambio_27_lista;
;   tambien cambio_28_lista; tambien cambio_29_lista; tambien cambio_30_lista;
;   tambien cambio_31_lista; tambien cambio_32_lista; tambien cambio_33_lista;
;   tambien cambio_34_lista; tambien cambio_35_lista; tambien cambio_36_lista;
;   tambien cambio_37_lista; tambien cambio_38_lista
;   0xaf8e..0xaf91  (3 bytes)
DATA_cambio_1_lista:
	defb 001h,001h,000h	; af8e

; ----------------------------------------------------------------------
; DATOS cambio_13_lista: la lista de cuadros del cambio 13 (partida 0x975A);
;   tambien cambio_14_lista; tambien cambio_15_lista; tambien cambio_16_lista;
;   tambien cambio_17_lista; tambien cambio_18_lista; tambien cambio_19_lista;
;   2 cuadros y el 0 final
;   0xaf91..0xaf94  (3 bytes)
DATA_cambio_13_lista:
	defb 003h,003h,000h	; af91

; ----------------------------------------------------------------------
; DATOS listas_AF94: 3 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xaf94..0xaf99  (5 bytes)
DATA_listas_AF94:
	defb 000h,000h,002h,004h,000h	; af94

; ----------------------------------------------------------------------
; DATOS relleno_AF99: ceros hasta 0xAF9A
;   0xaf99..0xaf9a  (1 bytes)
DATA_relleno_AF99:
	defb 000h	; af99

; ----------------------------------------------------------------------
; DATOS cambio_9_lista: la lista de cuadros del cambio 9 (partida 0x975A);
;   tambien cambio_10_lista; tambien cambio_11_lista; tambien cambio_12_lista
;   0xaf9a..0xaf9d  (3 bytes)
DATA_cambio_9_lista:
	defb 001h,004h,000h	; af9a

; ----------------------------------------------------------------------
; DATOS cambio_1_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 1 (partida 0x9733, 0x9746)
;   0xaf9d..0xafa7  (10 bytes)
DATA_cambio_1_datos:
	defb 004h,002h,028h,029h,02ah,02bh,02ch,02dh,02eh,02fh	; af9d  ..()*+,-./

; ----------------------------------------------------------------------
; DATOS cambio_2_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 2 (partida 0x9733, 0x9746)
;   0xafa7..0xafb1  (10 bytes)
DATA_cambio_2_datos:
	defb 004h,002h,040h,029h,02ah,02bh,02ch,02dh,02eh,02fh	; afa7  ..@)*+,-./

; ----------------------------------------------------------------------
; DATOS cambio_3_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 3 (partida 0x9733, 0x9746)
;   0xafb1..0xafc7  (22 bytes)
DATA_cambio_3_datos:
	defb 005h,004h,030h,031h,038h,039h,032h,033h,03ah,03bh,034h,035h,02ch,02dh,036h,037h	; afb1  ..018923:.45,-67
	defb 02eh,02fh,01ch,01dh,01ch,01dh	; afc1

; ----------------------------------------------------------------------
; DATOS cambio_4_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 4 (partida 0x9733, 0x9746)
;   0xafc7..0xafdd  (22 bytes)
DATA_cambio_4_datos:
	defb 005h,004h,028h,051h,052h,053h,02ah,02bh,032h,033h,02ch,02dh,034h,035h,02eh,02fh	; afc7  ..(QRS*+23,-45./
	defb 036h,037h,01ch,01dh,01ch,01dh	; afd7

; ----------------------------------------------------------------------
; DATOS cambio_5_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 5 (partida 0x9733, 0x9746)
;   0xafdd..0xaffd  (32 bytes)
DATA_cambio_5_datos:
	defb 005h,006h,08ch,08bh,03ch,03dh,040h,041h,08dh,08bh,03eh,03fh,042h,02bh,046h,047h	; afdd  ....<=@A..>?B+FG
	defb 034h,035h,02ch,02dh,048h,049h,036h,037h,02eh,02fh,01ch,01dh,01ch,01dh,01ch,01dh	; afed  45,-HI67./......

; ----------------------------------------------------------------------
; DATOS cambio_6_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 6 (partida 0x9733, 0x9746)
;   0xaffd..0xb022  (37 bytes)
DATA_cambio_6_datos:
	defb 005h,007h,010h,015h,08eh,030h,056h,08bh,08ah,057h,0dfh,0f0h,032h,033h,08dh,08bh	; affd  .....0V..W..23..
	defb 058h,059h,05ah,034h,035h,046h,047h,05bh,05ch,05dh,036h,037h,048h,049h,05eh,0f7h	; b00d  XYZ45FG[\]67HI^.
	defb 0f8h,01ch,01dh,01ch,01dh	; b01d

; ----------------------------------------------------------------------
; DATOS cambio_7_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 7 (partida 0x9733, 0x9746)
;   0xb022..0xb03c  (26 bytes)
DATA_cambio_7_datos:
	defb 004h,006h,08ch,08bh,015h,08ch,044h,03dh,08dh,08bh,08ah,08dh,045h,033h,015h,015h	; b022  ......D=....E3..
	defb 046h,047h,034h,035h,04ah,04bh,048h,049h,036h,037h	; b032  FG45JKHI67

; ----------------------------------------------------------------------
; DATOS cambio_8_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 8 (partida 0x9733, 0x9746)
;   0xb03c..0xb066  (42 bytes)
DATA_cambio_8_datos:
	defb 005h,008h,012h,05fh,060h,08eh,08ch,08fh,08bh,08ah,061h,062h,063h,064h,08dh,08bh	; b03c  ..._`.....abcd..
	defb 08dh,08bh,065h,066h,067h,068h,046h,047h,015h,015h,069h,06ah,06bh,06ch,048h,049h	; b04c  ..efghFG..ijklHI
	defb 04ah,04bh,06dh,06eh,0f7h,0f8h,01ch,01dh,01ch,01dh	; b05c  JKmn......

; ----------------------------------------------------------------------
; DATOS cambio_9_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 9 (partida 0x9733, 0x9746)
;   0xb066..0xb078  (18 bytes)
DATA_cambio_9_datos:
	defb 004h,004h,015h,08ch,08ah,08ch,08ah,08dh,08bh,08bh,015h,015h,046h,047h,04ah,04bh	; b066  ............FGJK
	defb 048h,049h	; b076

; ----------------------------------------------------------------------
; DATOS cambio_10_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 10 (partida 0x9733, 0x9746)
;   0xb078..0xb09d  (37 bytes)
DATA_cambio_10_datos:
	defb 005h,007h,011h,012h,010h,015h,08eh,08ch,08fh,06fh,070h,071h,015h,08bh,08dh,08bh	; b078  .........opq....
	defb 072h,073h,074h,075h,015h,015h,015h,076h,077h,078h,079h,07ah,04ah,04bh,08bh,07bh	; b088  rstu...vwxyzJK.{
	defb 07ch,0f7h,0f8h,01ch,01dh	; b098

; ----------------------------------------------------------------------
; DATOS cambio_11_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 11 (partida 0x9733, 0x9746)
;   0xb09d..0xb0a3  (6 bytes)
DATA_cambio_11_datos:
	defb 002h,002h,015h,015h,04ah,04bh	; b09d

; ----------------------------------------------------------------------
; DATOS cambio_12_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 12 (partida 0x9733, 0x9746)
;   0xb0a3..0xb0bd  (26 bytes)
DATA_cambio_12_datos:
	defb 004h,006h,009h,07dh,015h,015h,015h,08bh,04ch,07eh,015h,011h,08fh,015h,015h,015h	; b0a3  ...}....L~......
	defb 07fh,080h,081h,082h,015h,08bh,083h,084h,0f7h,0f8h	; b0b3  ..........

; ----------------------------------------------------------------------
; DATOS cambio_13_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 13 (partida 0x9733, 0x9746)
;   0xb0bd..0xb0c5  (8 bytes)
DATA_cambio_13_datos:
	defb 002h,003h,007h,008h,010h,0a4h,0a5h,015h	; b0bd  ........

; ----------------------------------------------------------------------
; DATOS cambio_14_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 14 (partida 0x9733, 0x9746)
;   0xb0c5..0xb0cf  (10 bytes)
DATA_cambio_14_datos:
	defb 002h,004h,010h,085h,086h,082h,08dh,087h,0f9h,0fah	; b0c5  ..........

; ----------------------------------------------------------------------
; DATOS cambio_15_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 15 (partida 0x9733, 0x9746)
;   0xb0cf..0xb0d7  (8 bytes)
DATA_cambio_15_datos:
	defb 003h,002h,013h,013h,09ch,09dh,0a4h,0a5h	; b0cf  ........

; ----------------------------------------------------------------------
; DATOS cambio_16_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 16 (partida 0x9733, 0x9746)
;   0xb0d7..0xb0df  (8 bytes)
DATA_cambio_16_datos:
	defb 003h,002h,011h,012h,09ch,09dh,0a4h,0a5h	; b0d7  ........

; ----------------------------------------------------------------------
; DATOS cambio_17_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 17 (partida 0x9733, 0x9746)
;   0xb0df..0xb0ea  (11 bytes)
DATA_cambio_17_datos:
	defb 003h,003h,005h,08fh,010h,002h,005h,015h,04bh,08fh,003h	; b0df  ........K..

; ----------------------------------------------------------------------
; DATOS cambio_18_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 18 (partida 0x9733, 0x9746)
;   0xb0ea..0xb0f0  (6 bytes)
DATA_cambio_18_datos:
	defb 002h,002h,0a0h,0a1h,0a2h,0a3h	; b0ea

; ----------------------------------------------------------------------
; DATOS cambio_19_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 19 (partida 0x9733, 0x9746)
;   0xb0f0..0xb0fb  (11 bytes)
DATA_cambio_19_datos:
	defb 003h,003h,015h,015h,006h,015h,006h,002h,006h,085h,086h	; b0f0  ...........

; ----------------------------------------------------------------------
; DATOS cambio_20_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 20 (partida 0x9733, 0x9746)
;   0xb0fb..0xb12d  (50 bytes)
DATA_cambio_20_datos:
	defb 004h,00ch,08bh,002h,005h,010h,011h,013h,013h,010h,015h,006h,002h,08bh,090h,08fh	; b0fb  ................
	defb 002h,005h,012h,011h,012h,015h,006h,002h,08fh,090h,04ah,04eh,090h,002h,003h,0aah	; b10b  ..........JN....
	defb 0abh,006h,002h,085h,054h,055h,01ch,01dh,091h,091h,08bh,0ach,0adh,08bh,091h,089h	; b11b  ....TU..........
	defb 0f9h,0fah	; b12b

; ----------------------------------------------------------------------
; DATOS cambio_21_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 21 (partida 0x9733, 0x9746)
;   0xb12d..0xb135  (8 bytes)
DATA_cambio_21_datos:
	defb 002h,003h,08fh,08eh,08fh,0dah,08fh,08bh	; b12d  ........

; ----------------------------------------------------------------------
; DATOS cambio_22_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 22 (partida 0x9733, 0x9746)
;   0xb135..0xb16f  (58 bytes)
DATA_cambio_22_datos:
	defb 004h,00eh,08dh,08bh,001h,002h,005h,011h,013h,013h,010h,006h,002h,001h,08bh,08dh	; b135  ................
	defb 091h,090h,08fh,08fh,002h,005h,011h,012h,006h,002h,08fh,08fh,090h,091h,04bh,04dh	; b145  ..............KM
	defb 04eh,090h,08fh,002h,0a6h,0a7h,002h,090h,088h,054h,055h,04ah,01dh,01ch,01dh,091h	; b155  N........TUJ....
	defb 091h,08bh,0a8h,0a9h,08bh,091h,089h,0f9h,0fah,01ch	; b165  ..........

; ----------------------------------------------------------------------
; DATOS cambio_23_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 23 (partida 0x9733, 0x9746)
;   0xb16f..0xb173  (4 bytes)
DATA_cambio_23_datos:
	defb 002h,001h,006h,04eh	; b16f

; ----------------------------------------------------------------------
; DATOS cambio_24_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 24 (partida 0x9733, 0x9746)
;   0xb173..0xb195  (34 bytes)
DATA_cambio_24_datos:
	defb 004h,008h,001h,002h,005h,013h,013h,006h,002h,001h,08fh,08fh,002h,003h,004h,002h	; b173  ................
	defb 08fh,08fh,090h,091h,091h,0aah,0abh,091h,091h,088h,091h,091h,08bh,0ach,0adh,08bh	; b183  ................
	defb 091h,089h	; b193

; ----------------------------------------------------------------------
; DATOS cambio_25_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 25 (partida 0x9733, 0x9746)
;   0xb195..0xb199  (4 bytes)
DATA_cambio_25_datos:
	defb 002h,001h,005h,04dh	; b195

; ----------------------------------------------------------------------
; DATOS cambio_26_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 26 (partida 0x9733, 0x9746)
;   0xb199..0xb1a4  (11 bytes)
DATA_cambio_26_datos:
	defb 003h,003h,08bh,08ah,006h,015h,006h,08fh,04eh,04dh,04eh	; b199  ........NMN

; ----------------------------------------------------------------------
; DATOS cambio_27_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 27 (partida 0x9733, 0x9746)
;   0xb1a4..0xb1be  (26 bytes)
DATA_cambio_27_datos:
	defb 004h,006h,001h,002h,003h,004h,002h,001h,08fh,08fh,002h,002h,08fh,08fh,091h,091h	; b1a4  ................
	defb 0a6h,0a7h,091h,091h,091h,08bh,0a8h,0a9h,08bh,091h	; b1b4  ..........

; ----------------------------------------------------------------------
; DATOS cambio_28_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 28 (partida 0x9733, 0x9746)
;   0xb1be..0xb1c9  (11 bytes)
DATA_cambio_28_datos:
	defb 003h,003h,005h,08bh,08dh,002h,005h,015h,04dh,04eh,04dh	; b1be  ........MNM

; ----------------------------------------------------------------------
; DATOS cambio_29_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 29 (partida 0x9733, 0x9746)
;   0xb1c9..0xb1d7  (14 bytes)
DATA_cambio_29_datos:
	defb 003h,004h,08dh,08bh,006h,002h,015h,006h,08fh,090h,04dh,04eh,04dh,04eh	; b1c9  ..........MNMN

; ----------------------------------------------------------------------
; DATOS cambio_30_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 30 (partida 0x9733, 0x9746)
;   0xb1d7..0xb1e9  (18 bytes)
DATA_cambio_30_datos:
	defb 004h,004h,001h,002h,002h,001h,08fh,08fh,08fh,08fh,091h,0aah,0abh,091h,08bh,0ach	; b1d7  ................
	defb 0adh,08bh	; b1e7

; ----------------------------------------------------------------------
; DATOS cambio_31_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 31 (partida 0x9733, 0x9746)
;   0xb1e9..0xb1f7  (14 bytes)
DATA_cambio_31_datos:
	defb 003h,004h,002h,005h,08dh,08bh,090h,002h,005h,015h,04dh,04eh,04dh,04eh	; b1e9  ..........MNMN

; ----------------------------------------------------------------------
; DATOS cambio_32_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 32 (partida 0x9733, 0x9746)
;   0xb1f7..0xb201  (10 bytes)
DATA_cambio_32_datos:
	defb 002h,004h,08dh,006h,002h,001h,006h,002h,08fh,090h	; b1f7  ..........

; ----------------------------------------------------------------------
; DATOS cambio_33_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 33 (partida 0x9733, 0x9746)
;   0xb201..0xb20b  (10 bytes)
DATA_cambio_33_datos:
	defb 004h,002h,001h,001h,08fh,08fh,0a6h,0a7h,0a8h,0a9h	; b201  ..........

; ----------------------------------------------------------------------
; DATOS cambio_34_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 34 (partida 0x9733, 0x9746)
;   0xb20b..0xb215  (10 bytes)
DATA_cambio_34_datos:
	defb 002h,004h,001h,002h,005h,08bh,090h,08fh,002h,005h	; b20b  ..........

; ----------------------------------------------------------------------
; DATOS cambio_35_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 35 (partida 0x9733, 0x9746)
;   0xb215..0xb21b  (6 bytes)
DATA_cambio_35_datos:
	defb 002h,002h,0a0h,0a1h,0a2h,0a3h	; b215

; ----------------------------------------------------------------------
; DATOS cambio_36_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 36 (partida 0x9733, 0x9746)
;   0xb21b..0xb221  (6 bytes)
DATA_cambio_36_datos:
	defb 002h,002h,09eh,09fh,0a4h,0a5h	; b21b

; ----------------------------------------------------------------------
; DATOS cambio_37_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 37 (partida 0x9733, 0x9746)
;   0xb221..0xb25f  (62 bytes)
DATA_cambio_37_datos:
	defb 003h,014h,08dh,08bh,08ah,08dh,08bh,08bh,08fh,010h,011h,013h,013h,010h,015h,015h	; b221  ................
	defb 015h,08bh,08dh,08bh,08dh,08bh,015h,015h,015h,015h,015h,015h,08eh,011h,012h,011h	; b231  ................
	defb 012h,015h,015h,011h,08fh,015h,015h,015h,015h,015h,04ah,04bh,04ah,04bh,04ah,04bh	; b241  ..........JKJKJK
	defb 08ah,012h,010h,015h,015h,015h,010h,085h,086h,082h,04ah,04bh,04ah,04bh	; b251  ..........JKJK

; ----------------------------------------------------------------------
; DATOS cambio_38_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 38 (partida 0x9733, 0x9746)
;   0xb25f..0xb27f  (32 bytes)
DATA_cambio_38_datos:
	defb 003h,00ah,01ch,01dh,08fh,011h,012h,012h,015h,012h,010h,087h,0c3h,0c4h,08eh,015h	; b25f  ................
	defb 011h,015h,010h,010h,012h,08eh,0e0h,0d9h,0dah,015h,010h,015h,010h,015h,010h,0dah	; b26f  ................

; ----------------------------------------------------------------------
; DATOS zonas: las zonas: 6 bytes (sonido, ?, fila, columna, alto, ancho;
;   partida 0x8A6B zonas_mira); 13 bytes = 2 x 6 + 0xFF (el final)
;   0xb27f..0xb28c  (13 bytes)
DATA_zonas:
	defb 06bh,002h,05dh,00fh,001h,002h,06bh,003h,05dh,00fh,001h,002h,0ffh	; b27f  k.]...k.]....

; ----------------------------------------------------------------------
; DATOS guiones: la lista de guiones: la palabra 0 es la tabla de rutinas, las
;   demas los guiones de actor (partida 0x9AC6 guion_llama, 0x9ADA
;   guion_actor)
;   0xb28c..0xb294  (8 bytes)
DATA_guiones:
	defb 094h,0b2h,041h,0b3h,041h,0b3h,041h,0b3h	; b28c  ..A.A.A.

; ----------------------------------------------------------------------
; DATOS rutinas: la tabla de rutinas de la sala (primera palabra de la lista
;   de guiones)
;   0xb294..0xb2a6  (18 bytes)
DATA_rutinas:
	defb 0a6h,0b2h,0a6h,0b2h,0a6h,0b2h,0a6h,0b2h,044h,0b3h,006h,0b3h,0a6h,0b2h,0a7h,0b2h	; b294  ........D.......
	defb 0a6h,0b2h	; b2a4

; ======================================================================
; CODIGO 0xb2a6..0xb2e0  (58 bytes)
; ======================================================================


sala_orden_0:		; La rutina 0 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 0; la tabla 0xB294)
	ret			;b2a6   ; nada: la rutina esta vacia
sala_orden_7:		; La rutina 7 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 7; la tabla 0xB294)
	ld b,012h		;b2a7   ; 18 pasos
	ld a,001h		;b2a9   ; desde el cambio 1 del mapa
	ld hl,0b2e0h		;b2ab   ; la lista de cuantos por paso
L_B2AE:
	call sonido_paso		;b2ae   ; los sonidos de los pasos 1 y 10 (0xB2C7)
	push bc			;b2b1
	ld b,(hl)			;b2b2   ; cuantos cambios en este paso (1-3)
	push hl			;b2b3
	dec b			;b2b4   ; 1?
	jr z,L_B2BE		;b2b5   ; si: solo el ultimo
	dec b			;b2b7   ; 2?
	call nz,cambio_sigue		;b2b8   ; 3: uno sin esperar
	call cambio_sigue		;b2bb   ; y otro
L_B2BE:
	call cambio_espera		;b2be   ; el ultimo, pintandolo hasta que acaba (0xB2FC)
	pop hl			;b2c1   ; la lista...
	inc hl			;b2c2   ; ...siguiente
	pop bc			;b2c3
	djnz L_B2AE		;b2c4   ; otro paso
	ret			;b2c6   ; vuelve
sonido_paso:		; En el paso 1 el sonido 0xA6 y en el 10 el 0xA5 (B cuenta hacia atras desde 18)
	push af			;b2c7   ; se guardan
	push bc			;b2c8
	ld a,012h		;b2c9   ; el paso: 18 - B + 1
	sub b			;b2cb
	inc a			;b2cc
	ld b,a			;b2cd
	cp 001h		;b2ce   ; el 1?
	ld a,0a6h		;b2d0   ; el sonido 0xA6...
	call z,00257h		;b2d2   ; -> motor L_0257 | ...si (motor 0x0257 -> 0x1118 sonido_si)
	ld a,b			;b2d5   ; el paso
	cp 00ah		;b2d6   ; el 10?
	ld a,0a5h		;b2d8   ; el sonido 0xA5...
	call z,00257h		;b2da   ; -> motor L_0257 | ...si
	pop bc			;b2dd   ; se recuperan
	pop af			;b2de
	ret			;b2df   ; vuelve

; ----------------------------------------------------------------------
; DATOS dato_B2E0: lo nombra el codigo de la sala: ld hl,0b2e0h en 0xB2AB
;   0xb2e0..0xb2f2  (18 bytes)
DATA_dato_B2E0:
	defb 002h,002h,002h,002h,002h,002h,002h,001h,001h,003h,002h,001h,003h,003h,003h,003h	; b2e0  ................
	defb 001h,001h	; b2f0

; ======================================================================
; CODIGO 0xb2f2..0xb332  (64 bytes)
; ======================================================================


cambio_sigue:		; El cambio A del mapa (0xC090) sin esperar a pintarlo (motor 0x0206 -> 0x3137) y A + 1
	push af			;b2f2   ; se guarda
	ld (0c090h),a		;b2f3   ; 0xC090 = A
	call 00206h		;b2f6   ; -> motor L_0206 | el cambio
	pop af			;b2f9   ; A...
	inc a			;b2fa   ; ...+ 1
	ret			;b2fb   ; vuelve
cambio_espera:		; El cambio A del mapa (0xC090) pintandolo hasta que acaba (motor 0x0203 -> 0x3117) y A + 1
	push af			;b2fc   ; se guarda
	ld (0c090h),a		;b2fd   ; 0xC090 = A
	call 00203h		;b300   ; -> motor L_0203 | el cambio
	pop af			;b303   ; A...
	inc a			;b304   ; ...+ 1
	ret			;b305   ; vuelve
sala_orden_5:		; La rutina 5 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 5; la tabla 0xB294)
	ld a,000h		;b306   ; IX = el actor con +1 = 0...
	call 08027h		;b308   ; -> partida L_8027 | ...(partida 0x9429 actor_con_1)
	ret c			;b30b   ; no esta: nada
	ld a,001h		;b30c   ; su guion = 1 desde el principio
	call guion_desde_cero		;b30e
	ld hl,(0c508h)		;b311   ; el sitio del jugador...
	dec l			;b314   ; ...una fila arriba...
	ld (0b33bh),hl		;b315   ; ...en la salida de 0xB339
	ld hl,0b339h		;b318   ; que se pide (motor 0x0218 -> partida 0x98B6 salida_guion)
	call 00218h		;b31b   ; -> motor L_0218
	ld a,002h		;b31e   ; el jugador con el guion 2
	call jugador_guion		;b320
	ld hl,0b332h		;b323   ; el actor suelto de 0xB332...
	call 0022ah		;b326   ; -> motor L_022A | ...sale (motor 0x022A -> partida 0x9016 actor_suelto)
	ld a,025h		;b329   ; los cambios 0x25...
	call cambio_sigue		;b32b   ; ...y 0x26 del mapa
	call cambio_sigue		;b32e
	ret			;b331   ; vuelve

; ----------------------------------------------------------------------
; DATOS dato_B332: lo nombra el codigo de la sala: ld hl,0b332h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB323
;   0xb332..0xb339  (7 bytes)
DATA_dato_B332:
	defb 066h,00eh,001h,003h,002h,0ffh,000h	; b332

; ----------------------------------------------------------------------
; DATOS dato_B339: lo nombra el codigo de la sala: ld hl,0b339h; se lo pasa a
;   0x0218 (motor -> partida 0x98B6 salida_guion): una salida pedida por la
;   sala, a 0xC208 en 0xB318
;   0xb339..0xb33b  (2 bytes)
DATA_dato_B339:
	defb 0ffh,0ffh	; b339

; ----------------------------------------------------------------------
; DATOS dato_B33B: lo nombra el codigo de la sala: ld (0b33bh),hl en 0xB315
;   0xb33b..0xb341  (6 bytes)
DATA_dato_B33B:
	defb 000h,000h,00dh,002h,0ffh,0ffh	; b33b

; ----------------------------------------------------------------------
; DATOS guion_1: el guion de actor 1 (partida 0x9ADA guion_actor); tambien
;   guion_2; tambien guion_3
;   0xb341..0xb344  (3 bytes)
DATA_guion_1:
	defb 000h,080h,0feh	; b341

; ======================================================================
; CODIGO 0xb344..0xb369  (37 bytes)
; ======================================================================


sala_orden_4:		; La rutina 4 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 4; la tabla 0xB294)
	ld a,045h		;b344   ; el combate con el enemigo 0x45
	jp combate_con		;b346
jugador_guion:		; El jugador (0xC500) con el guion A desde el principio
	ld ix,0c500h		;b349   ; el jugador
guion_desde_cero:		; +2 = A, el guion del actor IX, desde el principio: +3, +0E y +5 a 0
	ld (ix+002h),a		;b34d   ; el guion
	xor a			;b350   ; 0:
	ld (ix+003h),a		;b351   ; la orden,
	ld (ix+00eh),a		;b354   ; la espera
	ld (ix+005h),a		;b357   ; y las repeticiones
	ret			;b35a   ; vuelve
combate_con:		; El combate con el enemigo A, sin actor (0xC21C = 0xFF), y 0xC1A1 = 1: empieza (estado 8)
	ld (0c21dh),a		;b35b   ; el enemigo
	ld a,0ffh		;b35e   ; sin actor
	ld (0c21ch),a		;b360   ; 0xC21C combate_actor = A (el actor con el que empieza el combate (0xFF: un combate pedido con la variable 0x2056))
	ld a,001h		;b363   ; 0xC1A1 = 1
	ld (0c1a1h),a		;b365   ; 0xC1A1 pausa = A (distinto de 0: pausa (estado 8))
	ret			;b368   ; vuelve

; ----------------------------------------------------------------------
; DATOS tramos: los tramos: 4 bytes (fila desde, hasta, columna desde, hasta;
;   partida 0x955F tramo_busca); 9 bytes = 2 x 4 + 0xFF (el final)
;   0xb369..0xb372  (9 bytes)
DATA_tramos:
	defb 000h,040h,000h,020h,000h,040h,020h,026h,0ffh	; b369  .@. .@ &.

; ======================================================================
; CODIGO 0xb372..0xb373  (1 bytes)
; ======================================================================


sala_gancho:		; La rutina de la sala (0xAE14): con A = 0 e IX = un actor, acarreo si se pinta en la tabla de bloques (partida 0x84AB); con A = 1, por cada bloque del actor (HL = fila y columna dentro, 0x84EB/0x84F4); y en el area 15 (0x8B9D)
	ret			;b372   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS listas_B373: 4 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb373..0xb397  (36 bytes)
DATA_listas_B373:
	defb 001h,001h,001h,001h,001h,000h,002h,005h,001h,002h,002h,005h,001h,000h,003h,005h	; b373  ................
	defb 001h,002h,003h,003h,005h,002h,001h,000h,004h,005h,001h,002h,003h,004h,004h,005h	; b383  ................
	defb 003h,002h,001h,000h	; b393

; ----------------------------------------------------------------------
; DATOS relleno_B397: ceros hasta 0xB400
;   0xb397..0xb400  (105 bytes)
DATA_relleno_B397:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b397  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3a7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3b7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3c7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3f7  .........

; ----------------------------------------------------------------------
; DATOS actores: la lista de actores (partida 0x9460 entrada_n): 12 bytes,
;   0xFF separa las partes; 0xB400-0xB7FF va en la partida guardada (partidas
;   0xD12B); 512 bytes = 42 x 12 + 8 (00 00 00 00 00 00 00 00)
;   0xb400..0xb600  (512 bytes)
DATA_actores:
	defb 002h,01eh,021h,005h,007h,038h,020h,026h,01eh,022h,027h,000h,002h,043h,007h,00ah	; b400  ..!..8 &."'..C..
	defb 040h,052h,000h,016h,043h,007h,03eh,000h,002h,05ah,00eh,000h,0ffh,080h,0ffh,080h	; b410  @R..C.>..Z......
	defb 00ah,002h,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b420  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b430  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b440  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b450  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b460  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b470  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b480  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b490  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b500  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b510  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b520  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b530  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b540  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b550  ................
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
