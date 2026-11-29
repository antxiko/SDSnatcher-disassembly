; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d1_46 (se ejecuta en 0xAE00)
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
	defb 027h,0aeh,000h,0b4h,0c8h,0afh,077h,0aeh,0f0h,0aeh,0c9h,0afh,04ch,0b0h,000h,000h	; ae00  '.....w.....L...
	defb 001h,0b2h,04dh,0aeh,0aah,0b2h,045h,0aeh	; ae10  ..M...E.

; ----------------------------------------------------------------------
; DATOS modos: los modos de las partes: 5 bytes por modo (partida 0x99E0
;   parte_modo, lista fija 0xAE18); 15 bytes = 3 x 5
;   0xae18..0xae27  (15 bytes)
DATA_modos:
	defb 000h,02ch,07eh,001h,000h,012h,02ch,07eh,001h,011h,013h,02ch,07eh,001h,012h	; ae18  .,~...,~...,~..

; ----------------------------------------------------------------------
; DATOS partes: las partes de la sala: modo y limites (partida 0x99B4
;   parte_prepara); 30 bytes = 6 x 5
;   0xae27..0xae45  (30 bytes)
DATA_partes:
	defb 002h,0ffh,012h,0ffh,01eh,002h,0ffh,012h,01dh,03ch,001h,0ffh,012h,03bh,05ah,001h	; ae27  .........<....Z.
	defb 0ffh,012h,059h,078h,001h,011h,060h,0ffh,080h,002h,05fh,072h,0ffh,01eh	; ae37  ..Yx..`..._r..

; ----------------------------------------------------------------------
; DATOS paletas: las paletas de las partes: 8 bytes por parte (partida 0x9A59
;   parte_paleta); 8 bytes = 1 x 8
;   0xae45..0xae4d  (8 bytes)
DATA_paletas:
	defb 012h,002h,013h,003h,024h,005h,070h,004h	; ae45  ....$.p.

; ----------------------------------------------------------------------
; DATOS clases: las clases de actor: 6 bytes (partida 0x8FB7 clase); 42 bytes
;   = 7 x 6
;   0xae4d..0xae77  (42 bytes)
DATA_clases:
	defb 022h,020h,000h,006h,081h,000h,022h,040h,000h,006h,081h,000h,022h,060h,000h,004h	; ae4d  " ...."@...."`..
	defb 022h,000h,022h,080h,000h,002h,000h,080h,022h,020h,000h,003h,000h,000h,022h,040h	; ae5d  "."....." ...."@
	defb 000h,003h,000h,000h,024h,060h,000h,003h,000h,000h	; ae6d  ....$`....

; ----------------------------------------------------------------------
; DATOS salidas: las salidas: 10 bytes cada una hasta 0xFF (partida 0x8B00
;   salidas_mira); 121 bytes = 12 x 10 + 0xFF (el final)
;   0xae77..0xaef0  (121 bytes)
DATA_salidas:
	defb 00ah,0ffh,00fh,00eh,001h,002h,000h,000h,000h,000h,006h,0ffh,00fh,02ch,001h,002h	; ae77  .............,..
	defb 001h,000h,000h,01eh,003h,0ffh,002h,02ch,001h,002h,001h,002h,000h,01eh,002h,0ffh	; ae87  .......,........
	defb 06fh,00eh,001h,002h,005h,000h,060h,000h,002h,019h,062h,00eh,001h,002h,005h,002h	; ae97  o.....`...b.....
	defb 060h,000h,008h,0ffh,00fh,043h,001h,001h,002h,003h,000h,03ch,001h,0ffh,002h,054h	; aea7  `....C.....<...T
	defb 001h,002h,002h,002h,000h,03ch,00bh,0ffh,003h,061h,001h,002h,003h,002h,000h,05ah	; aeb7  .....<...a.....Z
	defb 005h,0ffh,024h,024h,001h,001h,004h,001h,020h,014h,007h,003h,010h,06fh,001h,002h	; aec7  ..$$.... ....o..
	defb 003h,000h,000h,05ah,000h,0ffh,014h,060h,001h,002h,004h,002h,012h,0ffh,007h,0ffh	; aed7  ...Z...`........
	defb 05eh,01ch,001h,002h,004h,000h,04eh,00eh,0ffh	; aee7  ^.....N..

; ----------------------------------------------------------------------
; DATOS cambios: los cambios del mapa por numero: 6 bytes (partida 0x96F1
;   cambio_entrada); 114 bytes = 19 x 6
;   0xaef0..0xaf62  (114 bytes)
DATA_cambios:
	defb 00ch,029h,06ch,0afh,06fh,0afh,023h,029h,06ch,0afh,06fh,0afh,01ch,030h,06ch,0afh	; aef0  .)l.o.#)l.o..0l.
	defb 06fh,0afh,01fh,038h,06ch,0afh,06fh,0afh,014h,03bh,06ch,0afh,06fh,0afh,023h,03ch	; af00  o..8l.o...l.o.#<
	defb 06ch,0afh,06fh,0afh,006h,028h,0abh,0b2h,08dh,0afh,006h,028h,0aeh,0b2h,08dh,0afh	; af10  l.o..(.....(....
	defb 074h,044h,0abh,0b2h,08dh,0afh,074h,044h,0aeh,0b2h,08dh,0afh,024h,023h,0aeh,0b2h	; af20  tD....tD....$#..
	defb 062h,0afh,024h,023h,0abh,0b2h,062h,0afh,02ch,006h,0aeh,0b2h,083h,0afh,02ch,006h	; af30  b.$#..b.,.....,.
	defb 0abh,0b2h,083h,0afh,02ah,008h,0aeh,0b2h,079h,0afh,02ah,008h,0abh,0b2h,079h,0afh	; af40  ....*...y.*...y.
	defb 02ah,008h,097h,0afh,09ch,0afh,02ah,008h,0aeh,0b2h,0b6h,0afh,02ah,008h,0abh,0b2h	; af50  *.....*.....*...
	defb 0b6h,0afh	; af60

; ----------------------------------------------------------------------
; DATOS cambio_11_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 11 (partida 0x9733, 0x9746)
;   0xaf62..0xaf6c  (10 bytes)
DATA_cambio_11_datos:
	defb 002h,002h,0a1h,0cbh,0e8h,0cdh,024h,025h,026h,027h	; af62  ......$%&'

; ----------------------------------------------------------------------
; DATOS cambio_1_lista: la lista de cuadros del cambio 1 (partida 0x975A); 1
;   cuadros y el 0 final
;   0xaf6c..0xaf6e  (2 bytes)
DATA_cambio_1_lista:
	defb 001h,000h	; af6c

; ----------------------------------------------------------------------
; DATOS listas_AF6E: el principio de una lista de cuadros de la biblioteca: el
;   cambio de esta sala apunta a su cola, en 0xAF6F
;   0xaf6e..0xaf6f  (1 bytes)
DATA_listas_AF6E:
	defb 001h	; af6e

; ----------------------------------------------------------------------
; DATOS cambio_1_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 1 (partida 0x9733, 0x9746)
;   0xaf6f..0xaf79  (10 bytes)
DATA_cambio_1_datos:
	defb 002h,002h,028h,028h,028h,028h,04bh,04ch,04dh,04eh	; af6f  ..((((KLMN

; ----------------------------------------------------------------------
; DATOS cambio_15_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 15 (partida 0x9733, 0x9746)
;   0xaf79..0xaf83  (10 bytes)
DATA_cambio_15_datos:
	defb 002h,002h,095h,096h,093h,094h,04fh,04fh,04fh,04fh	; af79  ......OOOO

; ----------------------------------------------------------------------
; DATOS cambio_13_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 13 (partida 0x9733, 0x9746)
;   0xaf83..0xaf8d  (10 bytes)
DATA_cambio_13_datos:
	defb 002h,002h,017h,023h,097h,098h,04fh,050h,04fh,051h	; af83  ...#..OPOQ

; ----------------------------------------------------------------------
; DATOS cambio_7_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 7 (partida 0x9733, 0x9746)
;   0xaf8d..0xaf97  (10 bytes)
DATA_cambio_7_datos:
	defb 002h,002h,08ch,08dh,08eh,08fh,088h,089h,08ah,08bh	; af8d  ..........

; ----------------------------------------------------------------------
; DATOS cambio_17_lista: la lista de cuadros del cambio 17 (partida 0x975A); 2
;   cuadros y el 0 final
;   0xaf97..0xaf9a  (3 bytes)
DATA_cambio_17_lista:
	defb 003h,002h,000h	; af97

; ----------------------------------------------------------------------
; DATOS listas_AF9A: el principio de una lista de cuadros de la biblioteca: el
;   cambio de esta sala apunta a su cola, en 0xAF9C
;   0xaf9a..0xaf9c  (2 bytes)
DATA_listas_AF9A:
	defb 001h,002h	; af9a

; ----------------------------------------------------------------------
; DATOS cambio_17_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 17 (partida 0x9733, 0x9746)
;   0xaf9c..0xafb6  (26 bytes)
DATA_cambio_17_datos:
	defb 002h,004h,095h,096h,057h,04fh,093h,094h,04fh,04fh,083h,084h,02bh,04fh,086h,087h	; af9c  ....WO..OO..+O..
	defb 058h,04fh,053h,07eh,029h,02ah,07fh,080h,081h,082h	; afac  XOS~)*....

; ----------------------------------------------------------------------
; DATOS cambio_18_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 18 (partida 0x9733, 0x9746)
;   0xafb6..0xafc8  (18 bytes)
DATA_cambio_18_datos:
	defb 002h,004h,053h,054h,04fh,04fh,055h,056h,04fh,04fh,095h,096h,04fh,04fh,093h,094h	; afb6  ..STOOUVOO..OO..
	defb 04fh,04fh	; afc6

; ----------------------------------------------------------------------
; DATOS cambios_fijos: los cambios del mapa que siempre corren: cuantos y 6
;   bytes cada uno (partida 0xA473); 1 bytes = 0 x 6 + 1 (00)
;   0xafc8..0xafc9  (1 bytes)
DATA_cambios_fijos:
	defb 000h	; afc8

; ----------------------------------------------------------------------
; DATOS zonas: las zonas: 6 bytes (sonido, ?, fila, columna, alto, ancho;
;   partida 0x8A6B zonas_mira); 103 bytes = 17 x 6 + 0xFF (el final)
;   0xafc9..0xb030  (103 bytes)
DATA_zonas:
	defb 026h,000h,029h,00ch,002h,002h,026h,001h,029h,023h,002h,002h,026h,002h,030h,01ch	; afc9  &.)...&.)#..&.0.
	defb 002h,002h,026h,003h,038h,01fh,002h,002h,026h,004h,03bh,014h,002h,002h,026h,005h	; afd9  ..&.8...&.....&.
	defb 03ch,023h,002h,002h,027h,000h,02ah,006h,001h,002h,027h,001h,046h,074h,001h,002h	; afe9  <#..'.*...'.Ft..
	defb 025h,000h,008h,02ch,001h,002h,028h,000h,06ch,00eh,001h,003h,029h,000h,00fh,06eh	; aff9  %..,..(.l...)..n
	defb 001h,004h,029h,001h,015h,060h,001h,002h,029h,002h,02bh,01ch,001h,004h,029h,003h	; b009  ..)..`..).+...).
	defb 025h,026h,001h,002h,02ah,000h,00eh,00eh,001h,002h,02ah,000h,00eh,02ch,001h,002h	; b019  %&..*.....*..,..
	defb 02ah,001h,003h,054h,001h,002h,0ffh	; b029

; ----------------------------------------------------------------------
; DATOS rutinas: la tabla de rutinas de la sala (primera palabra de la lista
;   de guiones)
;   0xb030..0xb04c  (28 bytes)
DATA_rutinas:
	defb 07eh,0b1h,0b3h,0b0h,0bdh,0b0h,0c7h,0b0h,0d1h,0b0h,0dbh,0b0h,0e5h,0b0h,09fh,0b0h	; b030  ~...............
	defb 067h,0b0h,06bh,0b0h,064h,0b0h,07bh,0b0h,09ah,0b0h,069h,0b1h	; b040  g.k.d.{...i.

; ----------------------------------------------------------------------
; DATOS guiones: la lista de guiones: la palabra 0 es la tabla de rutinas, las
;   demas los guiones de actor (partida 0x9AC6 guion_llama, 0x9ADA
;   guion_actor)
;   0xb04c..0xb064  (24 bytes)
DATA_guiones:
	defb 030h,0b0h,000h,0b1h,010h,0b1h,020h,0b1h,030h,0b1h,040h,0b1h,050h,0b1h,065h,0b0h	; b04c  0..... .0.@.P.e.
	defb 065h,0b0h,0aah,0b0h,095h,0b0h,063h,0b1h	; b05c  e.....c.

; ======================================================================
; CODIGO 0xb064..0xb065  (1 bytes)
; ======================================================================


L_B064:
	ret			;b064

; ----------------------------------------------------------------------
; DATOS guion_7: el guion de actor 7 (partida 0x9ADA guion_actor)
;   0xb065..0xb067  (2 bytes)
DATA_guion_7:
	defb 000h,0feh	; b065

; ======================================================================
; CODIGO 0xb067..0xb095  (46 bytes)
; ======================================================================


L_B067:
	ld a,02fh		;b067
	jr L_B06D		;b069
L_B06B:
	ld a,030h		;b06b
L_B06D:
	ld (0c21dh),a		;b06d   ; 0xC21D combate_enemigo = A (el enemigo del combate (el byte +1F del actor, o la variable 0x2056))
	ld a,0ffh		;b070
	ld (0c21ch),a		;b072   ; 0xC21C combate_actor = A (el actor con el que empieza el combate (0xFF: un combate pedido con la variable 0x2056))
	ld a,001h		;b075
	ld (0c1a1h),a		;b077   ; 0xC1A1 pausa = A (distinto de 0: pausa (estado 8))
	ret			;b07a
L_B07B:
	ld a,005h		;b07b
	call 08027h		;b07d   ; -> partida L_8027
	ld a,(ix+008h)		;b080
	add a,004h		;b083
	ld (ix+008h),a		;b085
	ld a,(ix+00ah)		;b088
	add a,004h		;b08b
	ld (ix+00ah),a		;b08d
	ld a,00ah		;b090
	jp L_B28B		;b092

; ----------------------------------------------------------------------
; DATOS guion_10: el guion de actor 10 (partida 0x9ADA guion_actor)
;   0xb095..0xb09a  (5 bytes)
DATA_guion_10:
	defb 000h,080h,001h,004h,0ffh	; b095

; ======================================================================
; CODIGO 0xb09a..0xb0aa  (16 bytes)
; ======================================================================


L_B09A:
	ld a,005h		;b09a
	jp L_B299		;b09c
L_B09F:
	ld a,006h		;b09f
	call 08027h		;b0a1   ; -> partida L_8027
	ret c			;b0a4
	ld a,009h		;b0a5
	jp L_B28B		;b0a7

; ----------------------------------------------------------------------
; DATOS guion_9: el guion de actor 9 (partida 0x9ADA guion_actor)
;   0xb0aa..0xb0b3  (9 bytes)
DATA_guion_9:
	defb 000h,084h,08dh,004h,003h,08eh,004h,003h,0ffh	; b0aa  .........

; ======================================================================
; CODIGO 0xb0b3..0xb0f9  (70 bytes)
; ======================================================================


L_B0B3:
	call L_B160		;b0b3
	ld hl,00c28h		;b0b6
	ld a,001h		;b0b9
	jr L_B0ED		;b0bb
L_B0BD:
	call L_B160		;b0bd
	ld hl,02328h		;b0c0
	ld a,002h		;b0c3
	jr L_B0ED		;b0c5
L_B0C7:
	call L_B160		;b0c7
	ld hl,01c2fh		;b0ca
	ld a,003h		;b0cd
	jr L_B0ED		;b0cf
L_B0D1:
	call L_B160		;b0d1
	ld hl,01f37h		;b0d4
	ld a,004h		;b0d7
	jr L_B0ED		;b0d9
L_B0DB:
	call L_B160		;b0db
	ld hl,0143ah		;b0de
	ld a,005h		;b0e1
	jr L_B0ED		;b0e3
L_B0E5:
	call L_B160		;b0e5
	ld hl,0233bh		;b0e8
	ld a,006h		;b0eb
L_B0ED:
	ld (0b0f9h),hl		;b0ed
	ld (0b0fch),a		;b0f0
	ld hl,0b0f9h		;b0f3
	jp 0022ah		;b0f6   ; -> motor L_022A

; ----------------------------------------------------------------------
; DATOS dato_B0F9: lo nombra el codigo de la sala: ld (0b0f9h),hl en 0xB0ED
;   0xb0f9..0xb0fc  (3 bytes)
DATA_dato_B0F9:
	defb 000h,000h,003h	; b0f9

; ----------------------------------------------------------------------
; DATOS dato_B0FC: lo nombra el codigo de la sala: ld (0b0fch),a en 0xB0F0
;   0xb0fc..0xb100  (4 bytes)
DATA_dato_B0FC:
	defb 000h,000h,0ffh,000h	; b0fc

; ----------------------------------------------------------------------
; DATOS guion_1: el guion de actor 1 (partida 0x9ADA guion_actor)
;   0xb100..0xb110  (16 bytes)
DATA_guion_1:
	defb 001h,08dh,00ch,07dh,080h,082h,083h,00ah,001h,084h,00bh,00dh,086h,080h,08eh,0ffh	; b100  ...}............

; ----------------------------------------------------------------------
; DATOS guion_2: el guion de actor 2 (partida 0x9ADA guion_actor)
;   0xb110..0xb120  (16 bytes)
DATA_guion_2:
	defb 001h,08dh,00ch,07dh,080h,082h,083h,00ah,002h,084h,00bh,00dh,086h,080h,08eh,0ffh	; b110  ...}............

; ----------------------------------------------------------------------
; DATOS guion_3: el guion de actor 3 (partida 0x9ADA guion_actor)
;   0xb120..0xb130  (16 bytes)
DATA_guion_3:
	defb 001h,08dh,00ch,07dh,080h,082h,083h,00ah,003h,084h,00bh,00dh,086h,080h,08eh,0ffh	; b120  ...}............

; ----------------------------------------------------------------------
; DATOS guion_4: el guion de actor 4 (partida 0x9ADA guion_actor)
;   0xb130..0xb140  (16 bytes)
DATA_guion_4:
	defb 001h,08dh,00ch,07dh,080h,082h,083h,00ah,004h,084h,00bh,00dh,086h,080h,08eh,0ffh	; b130  ...}............

; ----------------------------------------------------------------------
; DATOS guion_5: el guion de actor 5 (partida 0x9ADA guion_actor)
;   0xb140..0xb150  (16 bytes)
DATA_guion_5:
	defb 001h,08dh,00ch,07dh,080h,082h,083h,00ah,005h,084h,00bh,00dh,086h,080h,08eh,0ffh	; b140  ...}............

; ----------------------------------------------------------------------
; DATOS guion_6: el guion de actor 6 (partida 0x9ADA guion_actor)
;   0xb150..0xb160  (16 bytes)
DATA_guion_6:
	defb 001h,08dh,00ch,07dh,080h,082h,083h,00ah,006h,084h,00bh,00dh,086h,080h,08eh,0ffh	; b150  ...}............

; ======================================================================
; CODIGO 0xb160..0xb163  (3 bytes)
; ======================================================================


L_B160:
	jp L_B285		;b160

; ----------------------------------------------------------------------
; DATOS guion_11: el guion de actor 11 (partida 0x9ADA guion_actor)
;   0xb163..0xb169  (6 bytes)
DATA_guion_11:
	defb 001h,087h,000h,002h,088h,0ffh	; b163

; ======================================================================
; CODIGO 0xb169..0xb19b  (50 bytes)
; ======================================================================


L_B169:
	ld a,01eh		;b169
	ld (0c090h),a		;b16b
	call 00275h		;b16e   ; -> motor L_0275
	call 0028dh		;b171   ; -> motor L_028D
	ld a,(0ce81h)		;b174   ; A = 0xCE81 vida (la vida que le queda (LIFE))
	or a			;b177
	ret nz			;b178
	inc a			;b179
	ld (0c21ah),a		;b17a
	ret			;b17d
L_B17E:
	ld a,039h		;b17e
	ld b,010h		;b180
	ld hl,0b19bh		;b182
	call L_B193		;b185
	ld a,03ah		;b188
	ld b,016h		;b18a
	call L_B193		;b18c
	ld a,03bh		;b18f
	ld b,00dh		;b191
L_B193:
	ld e,(hl)			;b193
	inc hl			;b194
	ld d,(hl)			;b195
	inc hl			;b196
	ld (de),a			;b197
	djnz L_B193		;b198
	ret			;b19a

; ----------------------------------------------------------------------
; DATOS dato_B19B: lo nombra el codigo de la sala: ld hl,0b19bh en 0xB182
;   0xb19b..0xb201  (102 bytes)
DATA_dato_B19B:
	defb 008h,055h,093h,054h,01eh,055h,09dh,057h,01dh,059h,022h,055h,026h,052h,016h,05eh	; b19b  .U.T.U.W.Y"U&R.^
	defb 020h,05dh,022h,05eh,0a9h,055h,0b5h,055h,042h,054h,044h,04eh,0cfh,04eh,060h,04dh	; b1ab   ]"^.U.UBTDN.N`M
	defb 05eh,04eh,0d8h,04eh,056h,04eh,04bh,04eh,044h,051h,0c4h,053h,043h,054h,03eh,054h	; b1bb  ^N.NVNKNDQ.SCT>T
	defb 0bah,055h,039h,055h,0b0h,055h,027h,055h,0a2h,054h,01eh,054h,01ah,054h,08eh,054h	; b1cb  .U9U.U'U.T.T.T.T
	defb 01ch,057h,01eh,05ah,011h,05eh,093h,05dh,09bh,05dh,09fh,05dh,0a5h,05eh,01dh,05dh	; b1db  .W.Z.^.].].].^.]
	defb 09eh,05bh,09eh,058h,08bh,054h,00eh,055h,09ch,053h,01dh,056h,025h,055h,027h,053h	; b1eb  .[.X.T.U.S.V%U'S
	defb 038h,055h,0cch,04eh,05fh,04eh	; b1fb

; ----------------------------------------------------------------------
; DATOS cuadros: los cuadros: palabras a sus piezas (partida 0x9CE8 cuadro_de)
;   0xb201..0xb205  (4 bytes)
DATA_cuadros:
	defb 005h,0b2h,03bh,0b2h	; b201

; ----------------------------------------------------------------------
; DATOS cuadro_1: las piezas del cuadro 1 (partida 0x9CE8 cuadro_de)
;   0xb205..0xb23b  (54 bytes)
DATA_cuadro_1:
	defb 013h,0b2h,01bh,0b2h,01bh,0b2h,023h,0b2h,033h,0b2h,033h,0b2h,02bh,0b2h,0c1h,020h	; b205  ......#.3.3.+..
	defb 018h,040h,040h,0c0h,000h,002h,001h,020h,018h,008h,010h,0e0h,018h,002h,001h,020h	; b215  .@@.... .......
	defb 018h,008h,010h,0c8h,0e8h,002h,001h,028h,010h,018h,028h,0e8h,010h,002h,001h,028h	; b225  .......(..(....(
	defb 010h,018h,028h,0c0h,0b0h,002h	; b235

; ----------------------------------------------------------------------
; DATOS cuadro_2: las piezas del cuadro 2 (partida 0x9CE8 cuadro_de)
;   0xb23b..0xb285  (74 bytes)
DATA_cuadro_2:
	defb 04dh,0b2h,055h,0b2h,055h,0b2h,05dh,0b2h,06dh,0b2h,06dh,0b2h,065h,0b2h,075h,0b2h	; b23b  M.U.U.].m.m.e.u.
	defb 07dh,0b2h,0c1h,020h,0a8h,040h,040h,0c0h,040h,002h,001h,018h,010h,008h,020h,0d8h	; b24b  }.. .@@.@..... .
	defb 050h,002h,001h,018h,010h,008h,020h,0c0h,0d8h,002h,001h,020h,018h,010h,010h,0e0h	; b25b  P..... .... ....
	defb 058h,002h,001h,020h,018h,010h,010h,0c8h,0d8h,002h,001h,010h,010h,020h,020h,0d8h	; b26b  X.. .........  .
	defb 0b0h,002h,001h,000h,008h,040h,030h,0c0h,080h,002h	; b27b  .....@0...

; ======================================================================
; CODIGO 0xb285..0xb2ab  (38 bytes)
; ======================================================================


L_B285:
	ld a,0ffh		;b285
	ld ix,0c500h		;b287
L_B28B:
	ld (ix+002h),a		;b28b
	xor a			;b28e
	ld (ix+003h),a		;b28f
	ld (ix+00eh),a		;b292
	ld (ix+005h),a		;b295
	ret			;b298
L_B299:
	push af			;b299
	call 08027h		;b29a   ; -> partida L_8027
	pop bc			;b29d
	ret c			;b29e
	ld a,b			;b29f
	ld (ix+000h),000h		;b2a0
	ld hl,0c337h		;b2a4
	inc (hl)			;b2a7
	jr L_B299		;b2a8
L_B2AA:
	ret			;b2aa

; ----------------------------------------------------------------------
; DATOS cambio_7_lista: la lista de cuadros del cambio 7 (partida 0x975A)
;   0xb2ab..0xb2ae  (3 bytes)
DATA_cambio_7_lista:
	defb 001h,001h,001h	; b2ab

; ----------------------------------------------------------------------
; DATOS cambio_8_lista: la lista de cuadros del cambio 8 (partida 0x975A); 2
;   cuadros y el 0 final
;   0xb2ae..0xb2b1  (3 bytes)
DATA_cambio_8_lista:
	defb 001h,001h,000h	; b2ae

; ----------------------------------------------------------------------
; DATOS listas_B2B1: 3 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb2b1..0xb2cf  (30 bytes)
DATA_listas_B2B1:
	defb 002h,005h,001h,002h,002h,005h,001h,000h,003h,005h,001h,002h,003h,003h,005h,002h	; b2b1  ................
	defb 001h,000h,004h,005h,001h,002h,003h,004h,004h,005h,003h,002h,001h,000h	; b2c1  ..............

; ----------------------------------------------------------------------
; DATOS relleno_B2CF: ceros hasta 0xB400
;   0xb2cf..0xb400  (305 bytes)
DATA_relleno_B2CF:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b30f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b31f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b32f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b33f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b34f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b35f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b36f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b37f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b38f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b39f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ef  ................
	defb 000h	; b3ff

; ----------------------------------------------------------------------
; DATOS actores: la lista de actores (partida 0x9460 entrada_n): 12 bytes,
;   0xFF separa las partes; 0xB400-0xB7FF va en la partida guardada (partidas
;   0xD12B); 512 bytes = 42 x 12 + 8 (00 00 00 00 00 00 00 00)
;   0xb400..0xb600  (512 bytes)
DATA_actores:
	defb 002h,007h,00eh,005h,0ffh,080h,0ffh,080h,007h,003h,024h,000h,002h,066h,00eh,006h	; b400  ..........$..f..
	defb 0ffh,080h,0ffh,080h,008h,000h,0ffh,0ffh,002h,008h,02ah,005h,0ffh,080h,0ffh,080h	; b410  ..........*.....
	defb 007h,000h,0ffh,0ffh,000h,028h,01ah,001h,022h,030h,014h,022h,028h,01ah,021h,000h	; b420  .....(.."0."(.!.
	defb 000h,028h,02eh,001h,022h,030h,028h,034h,028h,02eh,021h,000h,000h,029h,042h,000h	; b430  .(.."0(4(.!..)B.
	defb 022h,030h,03ch,048h,029h,042h,020h,000h,000h,03ch,018h,001h,034h,040h,00fh,020h	; b440  "0<H)B ..<..4@.
	defb 03ch,018h,021h,000h,000h,028h,011h,000h,022h,030h,00dh,018h,028h,011h,020h,000h	; b450  <.!..(.."0..(. .
	defb 000h,029h,02ah,000h,024h,030h,024h,030h,029h,02ah,020h,000h,000h,029h,033h,001h	; b460  .)*.$0$0)* ..)3.
	defb 022h,030h,030h,03ch,029h,033h,021h,000h,000h,03bh,01dh,001h,038h,040h,018h,023h	; b470  "00<)3!.....8@.#
	defb 03bh,01dh,021h,000h,000h,01ah,04bh,000h,017h,020h,047h,050h,01ah,04bh,020h,000h	; b480  ..!...K.. GP.K .
	defb 000h,01bh,04fh,000h,017h,020h,04ch,057h,01bh,04fh,020h,000h,000h,01dh,056h,000h	; b490  ..O.. LW.O ...V.
	defb 017h,020h,050h,05ch,01dh,056h,020h,000h,000h,01ch,05ah,000h,017h,020h,058h,062h	; b4a0  . P\.V ...Z.. Xb
	defb 01ch,05ah,020h,000h,000h,01bh,062h,000h,017h,020h,05eh,068h,01bh,062h,020h,000h	; b4b0  .Z ...b.. ^h.b .
	defb 000h,01ch,068h,000h,017h,020h,060h,06ch,01ch,068h,020h,000h,000h,03eh,046h,001h	; b4c0  ..h.. `l.h ..>F.
	defb 038h,042h,041h,04ch,03eh,046h,021h,000h,000h,03ah,04dh,001h,037h,040h,045h,053h	; b4d0  8BAL>F!..:M.7@ES
	defb 03ah,04dh,021h,000h,000h,03bh,050h,001h,037h,040h,04ch,058h,03bh,050h,021h,000h	; b4e0  :M!...P.7@LX.P!.
	defb 000h,03eh,053h,001h,03ch,042h,050h,058h,03eh,053h,021h,000h,000h,047h,065h,000h	; b4f0  .>S.<BPX>S!..Ge.
	defb 040h,050h,062h,070h,047h,065h,020h,000h,000h,045h,074h,001h,040h,050h,06dh,07ah	; b500  @PbpGe ..Et.@Pmz
	defb 045h,074h,021h,000h,000h,04ah,06eh,000h,046h,054h,06bh,073h,04ah,06eh,020h,000h	; b510  Et!..Jn.FTksJn .
	defb 000h,054h,073h,001h,04ch,05ch,064h,07ch,054h,073h,021h,000h,000h,053h,00fh,001h	; b520  .Ts.L\d|Ts!..S..
	defb 04fh,05ch,000h,018h,053h,00fh,021h,000h,000h,056h,015h,001h,053h,05ch,00ch,01ch	; b530  O\..S.!..V..S\..
	defb 056h,015h,021h,000h,000h,054h,019h,001h,050h,05ch,014h,020h,054h,019h,021h,000h	; b540  V.!..T..P\. T.!.
	defb 000h,055h,025h,001h,050h,05ch,020h,02ch,055h,025h,021h,000h,000h,055h,02eh,001h	; b550  .U%.P\ ,U%!..U..
	defb 050h,05ch,028h,034h,055h,02eh,021h,000h,000h,057h,03ch,001h,050h,05ch,034h,04ch	; b560  P\(4U.!..W<.P\4L
	defb 057h,03ch,021h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b570  W<!.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b580  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b590  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5f0  ................
