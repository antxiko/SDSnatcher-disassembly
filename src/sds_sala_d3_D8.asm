; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d3_D8 (se ejecuta en 0xAE00)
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
	defb 040h,0aeh,000h,0b4h,065h,0afh,0a8h,0aeh,0a9h,0aeh,066h,0afh,079h,0afh,03eh,0b2h	; ae00  @...e.....f.y.>.
	defb 02ch,0b2h,096h,0aeh,047h,0b2h,086h,0aeh	; ae10  ,...G...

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
;   cambio_entrada); 48 bytes = 8 x 6
;   0xaea9..0xaed9  (48 bytes)
DATA_cambios:
	defb 024h,002h,04eh,0b2h,0d9h,0aeh,024h,002h,052h,0b2h,0d9h,0aeh,040h,03eh,04eh,0b2h	; aea9  $.N...$.R...@>N.
	defb 008h,0afh,040h,03eh,052h,0b2h,008h,0afh,01eh,039h,04eh,0b2h,028h,0afh,01eh,039h	; aeb9  ..@>R....9N.(..9
	defb 052h,0b2h,028h,0afh,00eh,064h,04eh,0b2h,057h,0afh,00eh,064h,052h,0b2h,057h,0afh	; aec9  R.(..dN.W..dR.W.

; ----------------------------------------------------------------------
; DATOS cambio_1_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 1 (partida 0x9733, 0x9746)
;   0xaed9..0xaf08  (47 bytes)
DATA_cambio_1_datos:
	defb 005h,003h,07fh,0edh,0edh,041h,0eeh,0eeh,041h,0efh,0efh,037h,0f0h,0f0h,036h,0f1h	; aed9  .....A..A..7..6.
	defb 0f1h,07fh,0edh,0edh,041h,0eeh,0eeh,041h,04eh,04eh,04ch,04dh,04dh,035h,0f1h,0f1h	; aee9  ....A..ANNLMM5..
	defb 07fh,050h,050h,041h,04fh,04fh,042h,04fh,04fh,034h,040h,040h,035h,013h,013h	; aef9  .PPAOOBOO4@@5..

; ----------------------------------------------------------------------
; DATOS cambio_3_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 3 (partida 0x9733, 0x9746)
;   0xaf08..0xaf28  (32 bytes)
DATA_cambio_3_datos:
	defb 005h,002h,02bh,02ch,06ch,06dh,068h,069h,06ah,06bh,06ch,06dh,02ch,044h,06dh,03fh	; af08  ..+,lmhijklm,Dm?
	defb 069h,040h,06bh,041h,06dh,042h,044h,044h,044h,03fh,040h,040h,040h,041h,040h,042h	; af18  i@kAmBDDD?@@@A@B

; ----------------------------------------------------------------------
; DATOS cambio_5_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 5 (partida 0x9733, 0x9746)
;   0xaf28..0xaf57  (47 bytes)
DATA_cambio_5_datos:
	defb 005h,003h,041h,0edh,0edh,041h,0eeh,0eeh,041h,0efh,0efh,037h,0f0h,0f0h,036h,0f1h	; af28  ..A..A..A..7..6.
	defb 0f1h,041h,0edh,0edh,041h,0eeh,0eeh,041h,04eh,04eh,04ch,04dh,04dh,035h,0f1h,0f1h	; af38  .A..A..ANNLMM5..
	defb 041h,050h,050h,041h,04fh,04fh,042h,04fh,04fh,034h,040h,040h,035h,013h,013h	; af48  APPAOOBOO4@@5..

; ----------------------------------------------------------------------
; DATOS cambio_7_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 7 (partida 0x9733, 0x9746)
;   0xaf57..0xaf65  (14 bytes)
DATA_cambio_7_datos:
	defb 002h,002h,00ah,00bh,0c1h,0c2h,013h,00ah,014h,0c1h,013h,013h,013h,014h	; af57  ..............

; ----------------------------------------------------------------------
; DATOS cambios_fijos: los cambios del mapa que siempre corren: cuantos y 6
;   bytes cada uno (partida 0xA473); 1 bytes = 0 x 6 + 1 (00)
;   0xaf65..0xaf66  (1 bytes)
DATA_cambios_fijos:
	defb 000h	; af65

; ----------------------------------------------------------------------
; DATOS zonas: las zonas: 6 bytes (sonido, ?, fila, columna, alto, ancho;
;   partida 0x8A6B zonas_mira); 19 bytes = 3 x 6 + 0xFF (el final)
;   0xaf66..0xaf79  (19 bytes)
DATA_zonas:
	defb 06bh,002h,05dh,00eh,001h,002h,06bh,003h,05dh,00fh,001h,002h,06bh,004h,065h,00eh	; af66  k.]...k.]...k.e.
	defb 001h,002h,0ffh	; af76

; ----------------------------------------------------------------------
; DATOS guiones: la lista de guiones: la palabra 0 es la tabla de rutinas, las
;   demas los guiones de actor (partida 0x9AC6 guion_llama, 0x9ADA
;   guion_actor)
;   0xaf79..0xaf97  (30 bytes)
DATA_guiones:
	defb 097h,0afh,0e8h,0afh,0c5h,0afh,003h,0b0h,05eh,0b0h,0a0h,0b0h,082h,0b0h,0e6h,0b0h	; af79  ........^.......
	defb 0fch,0b0h,07ch,0b1h,0a5h,0b1h,046h,0b1h,033h,0b1h,0edh,0b1h,010h,0b2h	; af89  ..|...F.3.....

; ----------------------------------------------------------------------
; DATOS rutinas: la tabla de rutinas de la sala (primera palabra de la lista
;   de guiones)
;   0xaf97..0xafbb  (36 bytes)
DATA_rutinas:
	defb 0bbh,0afh,0bbh,0afh,0bbh,0afh,0bbh,0afh,0bbh,0afh,0bbh,0afh,02ah,0b0h,0bbh,0afh	; af97  ............*...
	defb 0bbh,0afh,0bch,0afh,0bfh,0afh,009h,0b1h,0c8h,0b1h,050h,0b1h,0c2h,0afh,0bah,0b0h	; afa7  ..........P.....
	defb 024h,0b2h,027h,0b2h	; afb7

; ======================================================================
; CODIGO 0xafbb..0xafc5  (10 bytes)
; ======================================================================


L_AFBB:
	ret			;afbb
L_AFBC:
	jp 0028ah		;afbc   ; -> motor L_028A
L_AFBF:
	jp 00266h		;afbf   ; -> motor L_0266
L_AFC2:
	jp 00263h		;afc2   ; -> motor L_0263

; ----------------------------------------------------------------------
; DATOS guion_2: el guion de actor 2 (partida 0x9ADA guion_actor)
;   0xafc5..0xafe8  (35 bytes)
DATA_guion_2:
	defb 001h,084h,000h,001h,004h,001h,000h,001h,080h,081h,000h,002h,080h,083h,083h,080h	; afc5  ................
	defb 081h,000h,002h,082h,082h,081h,000h,002h,001h,009h,000h,00fh,00bh,009h,080h,00bh	; afd5  ................
	defb 006h,080h,0ffh	; afe5

; ----------------------------------------------------------------------
; DATOS guion_1: el guion de actor 1 (partida 0x9ADA guion_actor)
;   0xafe8..0xb003  (27 bytes)
DATA_guion_1:
	defb 001h,081h,000h,001h,000h,001h,000h,001h,080h,080h,000h,002h,080h,080h,080h,080h	; afe8  ................
	defb 080h,000h,002h,080h,080h,080h,000h,002h,001h,009h,0ffh	; aff8  ...........

; ----------------------------------------------------------------------
; DATOS guion_3: el guion de actor 3 (partida 0x9ADA guion_actor)
;   0xb003..0xb02a  (39 bytes)
DATA_guion_3:
	defb 001h,084h,000h,001h,000h,001h,000h,001h,00ch,074h,00ah,007h,004h,007h,080h,000h	; b003  .........t......
	defb 002h,000h,002h,082h,002h,001h,083h,000h,001h,081h,000h,002h,083h,003h,001h,081h	; b013  ................
	defb 001h,007h,00ch,074h,00ah,008h,0ffh	; b023

; ======================================================================
; CODIGO 0xb02a..0xb048  (30 bytes)
; ======================================================================


L_B02A:
	ld hl,00e07h		;b02a
	ld (0c1d2h),hl		;b02d
	ld hl,0b056h		;b030
	call 00218h		;b033   ; -> motor L_0218
	ld a,004h		;b036
	call L_B22C		;b038
	ld hl,0b048h		;b03b
	call 0022ah		;b03e   ; -> motor L_022A
	ld hl,0b04fh		;b041
	call 0022ah		;b044   ; -> motor L_022A
	ret			;b047

; ----------------------------------------------------------------------
; DATOS dato_B048: lo nombra el codigo de la sala: ld hl,0b048h en 0xB03B
;   0xb048..0xb04f  (7 bytes)
DATA_dato_B048:
	defb 03dh,040h,001h,005h,002h,0ffh,000h	; b048

; ----------------------------------------------------------------------
; DATOS dato_B04F: lo nombra el codigo de la sala: ld hl,0b04fh en 0xB041
;   0xb04f..0xb056  (7 bytes)
DATA_dato_B04F:
	defb 039h,041h,000h,006h,002h,0ffh,000h	; b04f

; ----------------------------------------------------------------------
; DATOS dato_B056: lo nombra el codigo de la sala: ld hl,0b056h en 0xB030
;   0xb056..0xb05e  (8 bytes)
DATA_dato_B056:
	defb 0ffh,0ffh,038h,040h,00bh,002h,0ffh,0ffh	; b056  ..8@....

; ----------------------------------------------------------------------
; DATOS guion_4: el guion de actor 4 (partida 0x9ADA guion_actor)
;   0xb05e..0xb082  (36 bytes)
DATA_guion_4:
	defb 000h,084h,00bh,00ah,080h,00ch,019h,004h,009h,082h,082h,080h,002h,003h,084h,080h	; b05e  ................
	defb 004h,00bh,080h,082h,080h,002h,00dh,084h,080h,084h,080h,004h,016h,00bh,009h,084h	; b06e  ................
	defb 00bh,00fh,080h,0ffh	; b07e

; ----------------------------------------------------------------------
; DATOS guion_6: el guion de actor 6 (partida 0x9ADA guion_actor)
;   0xb082..0xb0a0  (30 bytes)
DATA_guion_6:
	defb 000h,084h,080h,004h,009h,080h,084h,082h,002h,003h,080h,080h,082h,084h,004h,00ah	; b082  ................
	defb 080h,080h,084h,082h,002h,00ch,080h,082h,084h,084h,004h,017h,084h,0ffh	; b092  ..............

; ----------------------------------------------------------------------
; DATOS guion_5: el guion de actor 5 (partida 0x9ADA guion_actor)
;   0xb0a0..0xb0ba  (26 bytes)
DATA_guion_5:
	defb 000h,00ah,003h,084h,080h,00ah,004h,000h,002h,004h,00eh,082h,080h,002h,004h,084h	; b0a0  ................
	defb 080h,004h,009h,080h,084h,080h,084h,080h,082h,0fdh	; b0b0  ..........

; ======================================================================
; CODIGO 0xb0ba..0xb0d7  (29 bytes)
; ======================================================================


L_B0BA:
	ld hl,00e07h		;b0ba
	ld (0c1d2h),hl		;b0bd
	ld hl,0c51dh		;b0c0
	res 6,(hl)		;b0c3
	ld hl,0b0d7h		;b0c5
	call 00218h		;b0c8   ; -> motor L_0218
	ld a,007h		;b0cb
	call L_B22C		;b0cd
	ld hl,0b0dfh		;b0d0
	call 0022ah		;b0d3   ; -> motor L_022A
	ret			;b0d6

; ----------------------------------------------------------------------
; DATOS dato_B0D7: lo nombra el codigo de la sala: ld hl,0b0d7h en 0xB0C5
;   0xb0d7..0xb0df  (8 bytes)
DATA_dato_B0D7:
	defb 0ffh,0ffh,03bh,01eh,00ah,002h,0ffh,0ffh	; b0d7  ........

; ----------------------------------------------------------------------
; DATOS dato_B0DF: lo nombra el codigo de la sala: ld hl,0b0dfh en 0xB0D0
;   0xb0df..0xb0e6  (7 bytes)
DATA_dato_B0DF:
	defb 03bh,020h,000h,008h,002h,0ffh,000h	; b0df

; ----------------------------------------------------------------------
; DATOS guion_7: el guion de actor 7 (partida 0x9ADA guion_actor)
;   0xb0e6..0xb0fc  (22 bytes)
DATA_guion_7:
	defb 000h,080h,00ah,005h,00bh,00ah,082h,002h,001h,080h,084h,084h,080h,004h,017h,00bh	; b0e6  ................
	defb 009h,084h,00bh,00bh,080h,0ffh	; b0f6

; ----------------------------------------------------------------------
; DATOS guion_8: el guion de actor 8 (partida 0x9ADA guion_actor)
;   0xb0fc..0xb109  (13 bytes)
DATA_guion_8:
	defb 000h,080h,082h,002h,001h,080h,080h,082h,084h,004h,017h,084h,0ffh	; b0fc  .............

; ======================================================================
; CODIGO 0xb109..0xb12b  (34 bytes)
; ======================================================================


L_B109:
	ld a,001h		;b109
	call 08027h		;b10b   ; -> partida L_8027
	ret c			;b10e
	ld a,00bh		;b10f
	call L_B230		;b111
	ld hl,0b12bh		;b114
	call 00218h		;b117   ; -> motor L_0218
	ld hl,00e07h		;b11a
	ld (0c1d2h),hl		;b11d
	ld hl,0c51dh		;b120
	set 6,(hl)		;b123
	ld a,00ch		;b125
	call L_B22C		;b127
	ret			;b12a

; ----------------------------------------------------------------------
; DATOS dato_B12B: lo nombra el codigo de la sala: ld hl,0b12bh en 0xB114
;   0xb12b..0xb133  (8 bytes)
DATA_dato_B12B:
	defb 0ffh,0ffh,024h,03ah,00bh,002h,0ffh,0ffh	; b12b  ..$:....

; ----------------------------------------------------------------------
; DATOS guion_12: el guion de actor 12 (partida 0x9ADA guion_actor)
;   0xb133..0xb146  (19 bytes)
DATA_guion_12:
	defb 000h,080h,00bh,00ah,080h,000h,007h,084h,004h,00bh,000h,007h,00bh,009h,080h,00bh	; b133  ................
	defb 00dh,080h,0ffh	; b143

; ----------------------------------------------------------------------
; DATOS guion_11: el guion de actor 11 (partida 0x9ADA guion_actor)
;   0xb146..0xb150  (10 bytes)
DATA_guion_11:
	defb 000h,082h,080h,000h,007h,084h,004h,00bh,080h,0feh	; b146  ..........

; ======================================================================
; CODIGO 0xb150..0xb16d  (29 bytes)
; ======================================================================


L_B150:
	ld hl,00e07h		;b150
	ld (0c1d2h),hl		;b153
	ld hl,0c51dh		;b156
	res 6,(hl)		;b159
	ld hl,0b16dh		;b15b
	call 00218h		;b15e   ; -> motor L_0218
	ld a,009h		;b161
	call L_B22C		;b163
	ld hl,0b175h		;b166
	call 0022ah		;b169   ; -> motor L_022A
	ret			;b16c

; ----------------------------------------------------------------------
; DATOS dato_B16D: lo nombra el codigo de la sala: ld hl,0b16dh en 0xB15B
;   0xb16d..0xb175  (8 bytes)
DATA_dato_B16D:
	defb 0ffh,0ffh,01ch,015h,00ah,002h,0ffh,0ffh	; b16d  ........

; ----------------------------------------------------------------------
; DATOS dato_B175: lo nombra el codigo de la sala: ld hl,0b175h en 0xB166
;   0xb175..0xb17c  (7 bytes)
DATA_dato_B175:
	defb 01dh,016h,000h,00ah,002h,0ffh,000h	; b175

; ----------------------------------------------------------------------
; DATOS guion_9: el guion de actor 9 (partida 0x9ADA guion_actor)
;   0xb17c..0xb1a5  (41 bytes)
DATA_guion_9:
	defb 000h,080h,00bh,00ah,082h,002h,003h,084h,004h,00fh,082h,082h,080h,002h,005h,081h	; b17c  ................
	defb 080h,081h,080h,001h,006h,082h,080h,002h,006h,084h,080h,084h,080h,084h,084h,080h	; b18c  ................
	defb 004h,009h,00bh,009h,084h,00bh,00ch,080h,0ffh	; b19c  .........

; ----------------------------------------------------------------------
; DATOS guion_10: el guion de actor 10 (partida 0x9ADA guion_actor)
;   0xb1a5..0xb1c8  (35 bytes)
DATA_guion_10:
	defb 000h,080h,082h,002h,003h,082h,084h,004h,00fh,080h,084h,082h,002h,005h,080h,080h	; b1a5  ................
	defb 081h,001h,006h,000h,001h,081h,082h,002h,005h,080h,082h,082h,084h,080h,004h,00ch	; b1b5  ................
	defb 084h,080h,0ffh	; b1c5

; ======================================================================
; CODIGO 0xb1c8..0xb1de  (22 bytes)
; ======================================================================


L_B1C8:
	ld hl,0b1e5h		;b1c8
	call 00218h		;b1cb   ; -> motor L_0218
	ld hl,0c51dh		;b1ce
	set 6,(hl)		;b1d1
	ld a,00eh		;b1d3
	call L_B22C		;b1d5
	ld hl,0b1deh		;b1d8
	jp 0022ah		;b1db   ; -> motor L_022A

; ----------------------------------------------------------------------
; DATOS dato_B1DE: lo nombra el codigo de la sala: ld hl,0b1deh en 0xB1D8
;   0xb1de..0xb1e5  (7 bytes)
DATA_dato_B1DE:
	defb 016h,03bh,002h,00dh,002h,0ffh,000h	; b1de

; ----------------------------------------------------------------------
; DATOS dato_B1E5: lo nombra el codigo de la sala: ld hl,0b1e5h en 0xB1C8
;   0xb1e5..0xb1ed  (8 bytes)
DATA_dato_B1E5:
	defb 0ffh,0ffh,012h,03eh,00bh,002h,0ffh,0ffh	; b1e5  ...>....

; ----------------------------------------------------------------------
; DATOS guion_13: el guion de actor 13 (partida 0x9ADA guion_actor)
;   0xb1ed..0xb210  (35 bytes)
DATA_guion_13:
	defb 001h,087h,080h,084h,080h,00ch,0f5h,000h,006h,00ch,002h,00fh,004h,080h,00fh,004h	; b1ed  ................
	defb 084h,000h,001h,00fh,004h,084h,00fh,004h,080h,080h,00fh,004h,081h,086h,000h,002h	; b1fd  ................
	defb 00ch,097h,0ffh	; b20d

; ----------------------------------------------------------------------
; DATOS guion_14: el guion de actor 14 (partida 0x9ADA guion_actor)
;   0xb210..0xb224  (20 bytes)
DATA_guion_14:
	defb 001h,080h,00bh,00ah,080h,000h,015h,000h,013h,00bh,00eh,080h,00ch,05ah,000h,01fh	; b210  .............Z..
	defb 00bh,010h,080h,0ffh	; b220

; ======================================================================
; CODIGO 0xb224..0xb23e  (26 bytes)
; ======================================================================


L_B224:
	jp 00287h		;b224   ; -> motor L_0287
L_B227:
	ld a,0f5h		;b227
	jp 00257h		;b229   ; -> motor L_0257
L_B22C:
	ld ix,0c500h		;b22c
L_B230:
	ld (ix+002h),a		;b230
	xor a			;b233
	ld (ix+003h),a		;b234
	ld (ix+00eh),a		;b237
	ld (ix+005h),a		;b23a
	ret			;b23d

; ----------------------------------------------------------------------
; DATOS tramos: los tramos: 4 bytes (fila desde, hasta, columna desde, hasta;
;   partida 0x955F tramo_busca); 9 bytes = 2 x 4 + 0xFF (el final)
;   0xb23e..0xb247  (9 bytes)
DATA_tramos:
	defb 000h,040h,000h,020h,000h,040h,020h,026h,0ffh	; b23e  .@. .@ &.

; ======================================================================
; CODIGO 0xb247..0xb248  (1 bytes)
; ======================================================================


L_B247:
	ret			;b247

; ----------------------------------------------------------------------
; DATOS listas_B248: 1 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb248..0xb24e  (6 bytes)
DATA_listas_B248:
	defb 001h,001h,001h,001h,001h,000h	; b248

; ----------------------------------------------------------------------
; DATOS cambio_1_lista: la lista de cuadros del cambio 1 (partida 0x975A)
;   0xb24e..0xb252  (4 bytes)
DATA_cambio_1_lista:
	defb 002h,005h,001h,002h	; b24e

; ----------------------------------------------------------------------
; DATOS cambio_2_lista: la lista de cuadros del cambio 2 (partida 0x975A); 3
;   cuadros y el 0 final
;   0xb252..0xb256  (4 bytes)
DATA_cambio_2_lista:
	defb 002h,005h,001h,000h	; b252

; ----------------------------------------------------------------------
; DATOS listas_B256: 2 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb256..0xb26c  (22 bytes)
DATA_listas_B256:
	defb 003h,005h,001h,002h,003h,003h,005h,002h,001h,000h,004h,005h,001h,002h,003h,004h	; b256  ................
	defb 004h,005h,003h,002h,001h,000h	; b266

; ----------------------------------------------------------------------
; DATOS relleno_B26C: ceros hasta 0xB400
;   0xb26c..0xb400  (404 bytes)
DATA_relleno_B26C:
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
