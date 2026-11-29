; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d1_30 (se ejecuta en 0xAE00)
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
	defb 022h,0aeh,000h,0b4h,04ah,0afh,077h,0aeh,0aah,0aeh,04bh,0afh,069h,0b0h,000h,000h	; ae00  "...J.w...K.i...
	defb 0b0h,0b1h,041h,0aeh,0b0h,0b1h,031h,0aeh	; ae10  ..A...1.

; ----------------------------------------------------------------------
; DATOS modos: los modos de las partes: 5 bytes por modo (partida 0x99E0
;   parte_modo, lista fija 0xAE18); 10 bytes = 2 x 5
;   0xae18..0xae22  (10 bytes)
DATA_modos:
	defb 000h,025h,048h,000h,008h,000h,025h,048h,000h,049h	; ae18  .%H...%H.I

; ----------------------------------------------------------------------
; DATOS partes: las partes de la sala: modo y limites (partida 0x99B4
;   parte_prepara); 15 bytes = 3 x 5
;   0xae22..0xae31  (15 bytes)
DATA_partes:
	defb 000h,0ffh,018h,0ffh,080h,001h,017h,036h,0ffh,028h,000h,0ffh,018h,0ffh,050h	; ae22  .......6.(....P

; ----------------------------------------------------------------------
; DATOS paletas: las paletas de las partes: 8 bytes por parte (partida 0x9A59
;   parte_paleta); 16 bytes = 2 x 8
;   0xae31..0xae41  (16 bytes)
DATA_paletas:
	defb 022h,002h,050h,002h,007h,003h,052h,004h,022h,002h,022h,004h,024h,004h,052h,004h	; ae31  ".P...R.".".$.R.

; ----------------------------------------------------------------------
; DATOS clases: las clases de actor: 6 bytes (partida 0x8FB7 clase); 54 bytes
;   = 9 x 6
;   0xae41..0xae77  (54 bytes)
DATA_clases:
	defb 022h,020h,000h,006h,083h,000h,022h,040h,000h,006h,083h,000h,022h,0c1h,000h,002h	; ae41  " ...."@...."...
	defb 000h,000h,022h,0e1h,000h,002h,000h,000h,023h,001h,001h,002h,000h,0c0h,022h,060h	; ae51  ..".....#....."`
	defb 000h,006h,081h,000h,022h,080h,000h,006h,082h,000h,022h,000h,000h,002h,000h,000h	; ae61  ....".....".....
	defb 023h,0a0h,000h,006h,083h,080h	; ae71

; ----------------------------------------------------------------------
; DATOS salidas: las salidas: 10 bytes cada una hasta 0xFF (partida 0x8B00
;   salidas_mira); 51 bytes = 5 x 10 + 0xFF (el final)
;   0xae77..0xaeaa  (51 bytes)
DATA_salidas:
	defb 000h,003h,007h,02dh,001h,004h,000h,002h,000h,020h,004h,0ffh,00ah,071h,001h,002h	; ae77  ...-..... ...q..
	defb 000h,002h,000h,062h,000h,004h,01ah,003h,001h,002h,001h,002h,018h,000h,000h,0ffh	; ae87  ...b............
	defb 011h,035h,001h,002h,000h,005h,004h,026h,001h,0ffh,035h,003h,001h,002h,001h,000h	; ae97  .5.....&..5.....
	defb 0ffh,0ffh,0ffh	; aea7

; ----------------------------------------------------------------------
; DATOS cambios: los cambios del mapa por numero: 6 bytes (partida 0x96F1
;   cambio_entrada); 60 bytes = 10 x 6
;   0xaeaa..0xaee6  (60 bytes)
DATA_cambios:
	defb 02dh,006h,0c9h,0b1h,0e6h,0aeh,02dh,006h,0cfh,0b1h,0e6h,0aeh,034h,00fh,0b4h,0b1h	; aeaa  -.....-.....4...
	defb 01ah,0afh,034h,00fh,0b1h,0b1h,01ah,0afh,071h,009h,0b1h,0b1h,02ch,0afh,071h,009h	; aeba  ..4.....q...,.q.
	defb 0b4h,0b1h,02ch,0afh,071h,009h,0b1h,0b1h,02ch,0afh,071h,009h,0b4h,0b1h,02ch,0afh	; aeca  ..,.q...,.q...,.
	defb 003h,018h,0b7h,0b1h,036h,0afh,003h,018h,0bbh,0b1h,036h,0afh	; aeda  ....6.....6.

; ----------------------------------------------------------------------
; DATOS cambio_1_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 1 (partida 0x9733, 0x9746)
;   0xaee6..0xaf1a  (52 bytes)
DATA_cambio_1_datos:
	defb 002h,004h,0c9h,0c9h,0c9h,0c9h,0d8h,0d9h,0dah,0dbh,0c9h,0c5h,0c6h,0c9h,0d8h,0c7h	; aee6  ................
	defb 0c8h,0dbh,0c9h,001h,001h,0c9h,0d8h,02eh,02fh,0dbh,0c5h,001h,001h,0c6h,0c3h,02eh	; aef6  ......../.......
	defb 02fh,0c4h,001h,001h,001h,001h,02eh,02eh,02eh,030h,002h,002h,0a4h,0a4h,0a3h,0a3h	; af06  /........0......
	defb 027h,027h,047h,047h	; af16

; ----------------------------------------------------------------------
; DATOS cambio_3_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 3 (partida 0x9733, 0x9746)
;   0xaf1a..0xaf2c  (18 bytes)
DATA_cambio_3_datos:
	defb 002h,004h,01eh,01fh,020h,021h,090h,091h,092h,093h,02ah,02ah,02ah,02ah,02ah,02ah	; af1a  .... !....******
	defb 02ah,02ah	; af2a

; ----------------------------------------------------------------------
; DATOS cambio_5_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 5 (partida 0x9733, 0x9746)
;   0xaf2c..0xaf36  (10 bytes)
DATA_cambio_5_datos:
	defb 002h,002h,085h,085h,06fh,06fh,022h,022h,038h,040h	; af2c  ....oo""8@

; ----------------------------------------------------------------------
; DATOS cambio_9_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 9 (partida 0x9733, 0x9746)
;   0xaf36..0xaf4a  (20 bytes)
DATA_cambio_9_datos:
	defb 003h,002h,060h,061h,05eh,05fh,05ch,05dh,026h,061h,043h,05fh,042h,05dh,026h,026h	; af36  ..`a^_\]&aC_B]&&
	defb 026h,043h,041h,042h	; af46

; ----------------------------------------------------------------------
; DATOS cambios_fijos: los cambios del mapa que siempre corren: cuantos y 6
;   bytes cada uno (partida 0xA473); 1 bytes = 0 x 6 + 1 (00)
;   0xaf4a..0xaf4b  (1 bytes)
DATA_cambios_fijos:
	defb 000h	; af4a

; ----------------------------------------------------------------------
; DATOS zonas: las zonas: 6 bytes (sonido, ?, fila, columna, alto, ancho;
;   partida 0x8A6B zonas_mira); 37 bytes = 6 x 6 + 0xFF (el final)
;   0xaf4b..0xaf70  (37 bytes)
DATA_zonas:
	defb 00bh,000h,008h,02dh,001h,004h,00bh,001h,00bh,071h,001h,002h,00bh,002h,034h,002h	; af4b  ...-.....q....4.
	defb 001h,002h,00bh,003h,01bh,003h,001h,002h,052h,000h,011h,035h,001h,002h,052h,001h	; af5b  ........R..5..R.
	defb 010h,035h,001h,002h,0ffh	; af6b

; ----------------------------------------------------------------------
; DATOS dato_AF70: lo nombra el codigo de la sala: ld hl,0af70h en 0xAFF9
;   0xaf70..0xaf77  (7 bytes)
DATA_dato_AF70:
	defb 00dh,02eh,003h,012h,003h,00ah,000h	; af70

; ----------------------------------------------------------------------
; DATOS rutinas: la tabla de rutinas de la sala (primera palabra de la lista
;   de guiones)
;   0xaf77..0xaf95  (30 bytes)
DATA_rutinas:
	defb 095h,0afh,0cdh,0afh,0f9h,0afh,0ffh,0afh,015h,0b0h,016h,0b0h,043h,0b0h,00eh,0b1h	; af77  ............C...
	defb 013h,0b1h,022h,0b1h,02ch,0b1h,036h,0b1h,040h,0b1h,04ah,0b1h,021h,0b0h	; af87  ..".,.6.@.J.!.

; ======================================================================
; CODIGO 0xaf95..0xafb7  (34 bytes)
; ======================================================================


L_AF95:
	ld a,00eh		;af95
	ld (0c1d3h),a		;af97
	ld hl,0afb7h		;af9a
	call 00218h		;af9d   ; -> motor L_0218
	ld a,001h		;afa0
	call L_B053		;afa2
	ld a,040h		;afa5
	ld (0c51dh),a		;afa7
	ld hl,0afbfh		;afaa
	call 0022ah		;afad   ; -> motor L_022A
	ld hl,0afc6h		;afb0
	call 0022ah		;afb3   ; -> motor L_022A
	ret			;afb6

; ----------------------------------------------------------------------
; DATOS dato_AFB7: lo nombra el codigo de la sala: ld hl,0afb7h en 0xAF9A
;   0xafb7..0xafbf  (8 bytes)
DATA_dato_AFB7:
	defb 0ffh,0ffh,010h,050h,002h,003h,002h,032h	; afb7  ...P...2

; ----------------------------------------------------------------------
; DATOS dato_AFBF: lo nombra el codigo de la sala: ld hl,0afbfh en 0xAFAA
;   0xafbf..0xafc6  (7 bytes)
DATA_dato_AFBF:
	defb 00fh,04dh,080h,002h,000h,0ffh,000h	; afbf

; ----------------------------------------------------------------------
; DATOS dato_AFC6: lo nombra el codigo de la sala: ld hl,0afc6h en 0xAFB0
;   0xafc6..0xafcd  (7 bytes)
DATA_dato_AFC6:
	defb 00eh,04eh,004h,003h,000h,0ffh,000h	; afc6

; ======================================================================
; CODIGO 0xafcd..0xafea  (29 bytes)
; ======================================================================


L_AFCD:
	ld hl,0afeah		;afcd
	call 00218h		;afd0   ; -> motor L_0218
	ld a,010h		;afd3
	call L_B053		;afd5
	ld hl,0aff2h		;afd8
	call 0022ah		;afdb   ; -> motor L_022A
	ld a,017h		;afde
	ld (0c231h),a		;afe0
	ld a,005h		;afe3
	ld (0c232h),a		;afe5
	jr $+57		;afe8

; ----------------------------------------------------------------------
; DATOS dato_AFEA: lo nombra el codigo de la sala: ld hl,0afeah en 0xAFCD
;   0xafea..0xaff2  (8 bytes)
DATA_dato_AFEA:
	defb 0ffh,0ffh,007h,02eh,000h,002h,002h,020h	; afea  .......

; ----------------------------------------------------------------------
; DATOS dato_AFF2: lo nombra el codigo de la sala: ld hl,0aff2h en 0xAFD8
;   0xaff2..0xaff9  (7 bytes)
DATA_dato_AFF2:
	defb 010h,035h,002h,00dh,000h,0ffh,000h	; aff2

; ======================================================================
; CODIGO 0xaff9..0xb02e  (53 bytes)
; ======================================================================


L_AFF9:
	ld hl,0af70h		;aff9
	jp 0022ah		;affc   ; -> motor L_022A
L_AFFF:
	ld a,003h		;afff
	call 08027h		;b001   ; -> partida L_8027
	ret c			;b004
	ld a,013h		;b005
	call L_B154		;b007
	ld a,00ch		;b00a
	ld (0c231h),a		;b00c
	ld a,00ch		;b00f
	ld (0c232h),a		;b011
	ret			;b014
L_B015:
	ret			;b015
L_B016:
	ld a,009h		;b016
	call L_B053		;b018
	ld hl,0b02eh		;b01b
	call 0022ah		;b01e   ; -> motor L_022A
L_B021:
	ld hl,0b035h		;b021
	call 0022ah		;b024   ; -> motor L_022A
	ld hl,0b03ch		;b027
	call 0022ah		;b02a   ; -> motor L_022A
	ret			;b02d

; ----------------------------------------------------------------------
; DATOS dato_B02E: lo nombra el codigo de la sala: ld hl,0b02eh en 0xB01B
;   0xb02e..0xb035  (7 bytes)
DATA_dato_B02E:
	defb 010h,035h,007h,00ah,000h,0ffh,000h	; b02e

; ----------------------------------------------------------------------
; DATOS dato_B035: lo nombra el codigo de la sala: ld hl,0b035h en 0xB021
;   0xb035..0xb03c  (7 bytes)
DATA_dato_B035:
	defb 00fh,035h,081h,00bh,000h,0ffh,000h	; b035

; ----------------------------------------------------------------------
; DATOS dato_B03C: lo nombra el codigo de la sala: ld hl,0b03ch en 0xB027
;   0xb03c..0xb043  (7 bytes)
DATA_dato_B03C:
	defb 00fh,034h,080h,00ch,000h,0ffh,000h	; b03c

; ======================================================================
; CODIGO 0xb043..0xb061  (30 bytes)
; ======================================================================


L_B043:
	ld hl,0b061h		;b043
	call 08057h		;b046   ; -> partida entrada_8057
	ld hl,0b065h		;b049
	call 08057h		;b04c   ; -> partida entrada_8057
	ld a,00eh		;b04f
	jr L_B053		;b051
L_B053:
	ld (0c502h),a		;b053
	xor a			;b056
	ld (0c503h),a		;b057
	ld (0c50eh),a		;b05a
	ld (0c505h),a		;b05d
	ret			;b060

; ----------------------------------------------------------------------
; DATOS dato_B061: lo nombra el codigo de la sala: ld hl,0b061h en 0xB043
;   0xb061..0xb065  (4 bytes)
DATA_dato_B061:
	defb 000h,000h,081h,00fh	; b061

; ----------------------------------------------------------------------
; DATOS dato_B065: lo nombra el codigo de la sala: ld hl,0b065h en 0xB049
;   0xb065..0xb069  (4 bytes)
DATA_dato_B065:
	defb 000h,0ffh,080h,00ch	; b065

; ----------------------------------------------------------------------
; DATOS guiones: la lista de guiones: la palabra 0 es la tabla de rutinas, las
;   demas los guiones de actor (partida 0x9AC6 guion_llama, 0x9ADA
;   guion_actor)
;   0xb069..0xb091  (40 bytes)
DATA_guiones:
	defb 077h,0afh,0e8h,0b0h,0f8h,0b0h,002h,0b1h,062h,0b1h,086h,0b1h,06dh,0b1h,090h,0b1h	; b069  w.......b...m...
	defb 0ach,0b1h,0aeh,0b0h,0ceh,0b0h,0bfh,0b0h,0d6h,0b0h,0ceh,0b0h,0b5h,0b0h,0c7h,0b0h	; b079  ................
	defb 0a2h,0b0h,077h,0b1h,0a0h,0b0h,091h,0b0h	; b089  ..w.....

; ----------------------------------------------------------------------
; DATOS guion_19: el guion de actor 19 (partida 0x9ADA guion_actor)
;   0xb091..0xb0a0  (15 bytes)
DATA_guion_19:
	defb 001h,08dh,001h,002h,083h,003h,006h,084h,00bh,00eh,000h,002h,08eh,084h,0ffh	; b091  ...............

; ----------------------------------------------------------------------
; DATOS guion_18: el guion de actor 18 (partida 0x9ADA guion_actor)
;   0xb0a0..0xb0a2  (2 bytes)
DATA_guion_18:
	defb 000h,0fdh	; b0a0

; ----------------------------------------------------------------------
; DATOS guion_16: el guion de actor 16 (partida 0x9ADA guion_actor)
;   0xb0a2..0xb0ae  (12 bytes)
DATA_guion_16:
	defb 000h,080h,000h,007h,001h,009h,083h,003h,006h,084h,084h,0ffh	; b0a2  ............

; ----------------------------------------------------------------------
; DATOS guion_9: el guion de actor 9 (partida 0x9ADA guion_actor)
;   0xb0ae..0xb0b5  (7 bytes)
DATA_guion_9:
	defb 000h,086h,084h,000h,013h,084h,0ffh	; b0ae

; ----------------------------------------------------------------------
; DATOS guion_14: el guion de actor 14 (partida 0x9ADA guion_actor)
;   0xb0b5..0xb0bf  (10 bytes)
DATA_guion_14:
	defb 000h,000h,002h,085h,000h,001h,081h,000h,005h,0ffh	; b0b5  ..........

; ----------------------------------------------------------------------
; DATOS guion_11: el guion de actor 11 (partida 0x9ADA guion_actor)
;   0xb0bf..0xb0c7  (8 bytes)
DATA_guion_11:
	defb 000h,086h,000h,003h,085h,000h,002h,0ffh	; b0bf  ........

; ----------------------------------------------------------------------
; DATOS guion_15: el guion de actor 15 (partida 0x9ADA guion_actor)
;   0xb0c7..0xb0ce  (7 bytes)
DATA_guion_15:
	defb 000h,086h,080h,085h,000h,003h,0ffh	; b0c7

; ----------------------------------------------------------------------
; DATOS guion_10: el guion de actor 10 (partida 0x9ADA guion_actor)
;   0xb0ce..0xb0d6  (8 bytes)
DATA_guion_10:
	defb 000h,084h,000h,002h,084h,000h,001h,0ffh	; b0ce  ........

; ----------------------------------------------------------------------
; DATOS guion_12: el guion de actor 12 (partida 0x9ADA guion_actor)
;   0xb0d6..0xb0e8  (18 bytes)
DATA_guion_12:
	defb 000h,082h,00ah,004h,00ch,09dh,081h,000h,001h,000h,003h,00ch,09eh,082h,00ah,003h	; b0d6  ................
	defb 080h,0ffh	; b0e6

; ----------------------------------------------------------------------
; DATOS guion_1: el guion de actor 1 (partida 0x9ADA guion_actor)
;   0xb0e8..0xb0f8  (16 bytes)
DATA_guion_1:
	defb 000h,000h,010h,002h,008h,00ch,086h,002h,017h,000h,010h,084h,085h,004h,008h,0ffh	; b0e8  ................

; ----------------------------------------------------------------------
; DATOS guion_2: el guion de actor 2 (partida 0x9ADA guion_actor)
;   0xb0f8..0xb102  (10 bytes)
DATA_guion_2:
	defb 000h,086h,000h,010h,085h,002h,020h,000h,008h,0feh	; b0f8  ...... ...

; ----------------------------------------------------------------------
; DATOS guion_3: el guion de actor 3 (partida 0x9ADA guion_actor)
;   0xb102..0xb10e  (12 bytes)
DATA_guion_3:
	defb 000h,000h,010h,002h,020h,000h,007h,081h,00ch,09dh,085h,0feh	; b102  .... .......

; ======================================================================
; CODIGO 0xb10e..0xb128  (26 bytes)
; ======================================================================


L_B10E:
	ld a,004h		;b10e
	jp L_B053		;b110
L_B113:
	ld a,004h		;b113
	ld (0c311h),a		;b115
	ld hl,0c51dh		;b118
	set 6,(hl)		;b11b
	ld a,005h		;b11d
	jp L_B053		;b11f
L_B122:
	ld hl,0b128h		;b122
	jp 08057h		;b125   ; -> partida entrada_8057

; ----------------------------------------------------------------------
; DATOS dato_B128: lo nombra el codigo de la sala: ld hl,0b128h en 0xB122
;   0xb128..0xb12c  (4 bytes)
DATA_dato_B128:
	defb 000h,0ffh,080h,006h	; b128

; ======================================================================
; CODIGO 0xb12c..0xb132  (6 bytes)
; ======================================================================


L_B12C:
	ld hl,0b132h		;b12c
	jp 08057h		;b12f   ; -> partida entrada_8057

; ----------------------------------------------------------------------
; DATOS dato_B132: lo nombra el codigo de la sala: ld hl,0b132h en 0xB12C
;   0xb132..0xb136  (4 bytes)
DATA_dato_B132:
	defb 0feh,01fh,080h,007h	; b132

; ======================================================================
; CODIGO 0xb136..0xb13c  (6 bytes)
; ======================================================================


L_B136:
	ld hl,0b13ch		;b136
	jp 08057h		;b139   ; -> partida entrada_8057

; ----------------------------------------------------------------------
; DATOS dato_B13C: lo nombra el codigo de la sala: ld hl,0b13ch en 0xB136
;   0xb13c..0xb140  (4 bytes)
DATA_dato_B13C:
	defb 0ffh,000h,081h,008h	; b13c

; ======================================================================
; CODIGO 0xb140..0xb146  (6 bytes)
; ======================================================================


L_B140:
	ld hl,0b146h		;b140
	jp 08057h		;b143   ; -> partida entrada_8057

; ----------------------------------------------------------------------
; DATOS dato_B146: lo nombra el codigo de la sala: ld hl,0b146h en 0xB140
;   0xb146..0xb14a  (4 bytes)
DATA_dato_B146:
	defb 0feh,000h,081h,008h	; b146

; ======================================================================
; CODIGO 0xb14a..0xb150  (6 bytes)
; ======================================================================


L_B14A:
	ld hl,0b150h		;b14a
	jp 08057h		;b14d   ; -> partida entrada_8057

; ----------------------------------------------------------------------
; DATOS dato_B150: lo nombra el codigo de la sala: ld hl,0b150h en 0xB14A
;   0xb150..0xb154  (4 bytes)
DATA_dato_B150:
	defb 0feh,000h,007h,011h	; b150

; ======================================================================
; CODIGO 0xb154..0xb162  (14 bytes)
; ======================================================================


L_B154:
	ld (ix+002h),a		;b154
	xor a			;b157
	ld (ix+003h),a		;b158
	ld (ix+00eh),a		;b15b
	ld (ix+005h),a		;b15e
	ret			;b161

; ----------------------------------------------------------------------
; DATOS guion_4: el guion de actor 4 (partida 0x9ADA guion_actor)
;   0xb162..0xb16d  (11 bytes)
DATA_guion_4:
	defb 000h,000h,003h,00bh,009h,000h,01fh,00bh,089h,080h,0ffh	; b162  ...........

; ----------------------------------------------------------------------
; DATOS guion_6: el guion de actor 6 (partida 0x9ADA guion_actor)
;   0xb16d..0xb177  (10 bytes)
DATA_guion_6:
	defb 000h,00ah,004h,002h,002h,00ch,082h,002h,01ch,0ffh	; b16d  ..........

; ----------------------------------------------------------------------
; DATOS guion_17: el guion de actor 17 (partida 0x9ADA guion_actor)
;   0xb177..0xb186  (15 bytes)
DATA_guion_17:
	defb 000h,086h,00bh,00ah,000h,01fh,000h,005h,000h,004h,000h,001h,085h,081h,0ffh	; b177  ...............

; ----------------------------------------------------------------------
; DATOS guion_5: el guion de actor 5 (partida 0x9ADA guion_actor)
;   0xb186..0xb190  (10 bytes)
DATA_guion_5:
	defb 000h,00bh,00dh,000h,005h,000h,028h,085h,080h,0ffh	; b186  ......(...

; ----------------------------------------------------------------------
; DATOS guion_7: el guion de actor 7 (partida 0x9ADA guion_actor)
;   0xb190..0xb1ac  (28 bytes)
DATA_guion_7:
	defb 000h,082h,002h,00fh,00ch,083h,002h,00fh,000h,001h,000h,005h,00ch,09dh,081h,000h	; b190  ................
	defb 002h,00bh,00ch,000h,007h,00ch,09eh,082h,00ah,003h,080h,0ffh	; b1a0  ............

; ----------------------------------------------------------------------
; DATOS guion_8: el guion de actor 8 (partida 0x9ADA guion_actor)
;   0xb1ac..0xb1b0  (4 bytes)
DATA_guion_8:
	defb 000h,000h,003h,0ffh	; b1ac

; ======================================================================
; CODIGO 0xb1b0..0xb1b1  (1 bytes)
; ======================================================================


L_B1B0:
	ret			;b1b0

; ----------------------------------------------------------------------
; DATOS cambio_4_lista: la lista de cuadros del cambio 4 (partida 0x975A)
;   0xb1b1..0xb1b4  (3 bytes)
DATA_cambio_4_lista:
	defb 001h,001h,001h	; b1b1

; ----------------------------------------------------------------------
; DATOS cambio_3_lista: la lista de cuadros del cambio 3 (partida 0x975A)
;   0xb1b4..0xb1b7  (3 bytes)
DATA_cambio_3_lista:
	defb 001h,001h,000h	; b1b4

; ----------------------------------------------------------------------
; DATOS cambio_9_lista: la lista de cuadros del cambio 9 (partida 0x975A)
;   0xb1b7..0xb1bb  (4 bytes)
DATA_cambio_9_lista:
	defb 002h,005h,001h,002h	; b1b7

; ----------------------------------------------------------------------
; DATOS cambio_10_lista: la lista de cuadros del cambio 10 (partida 0x975A); 3
;   cuadros y el 0 final
;   0xb1bb..0xb1bf  (4 bytes)
DATA_cambio_10_lista:
	defb 002h,005h,001h,000h	; b1bb

; ----------------------------------------------------------------------
; DATOS listas_B1BF: 1 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb1bf..0xb1c9  (10 bytes)
DATA_listas_B1BF:
	defb 003h,005h,001h,002h,003h,003h,005h,002h,001h,000h	; b1bf  ..........

; ----------------------------------------------------------------------
; DATOS cambio_1_lista: la lista de cuadros del cambio 1 (partida 0x975A)
;   0xb1c9..0xb1cf  (6 bytes)
DATA_cambio_1_lista:
	defb 004h,005h,001h,002h,003h,004h	; b1c9

; ----------------------------------------------------------------------
; DATOS cambio_2_lista: la lista de cuadros del cambio 2 (partida 0x975A); 5
;   cuadros y el 0 final
;   0xb1cf..0xb1d5  (6 bytes)
DATA_cambio_2_lista:
	defb 004h,005h,003h,002h,001h,000h	; b1cf

; ----------------------------------------------------------------------
; DATOS relleno_B1D5: ceros hasta 0xB400
;   0xb1d5..0xb400  (555 bytes)
DATA_relleno_B1D5:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1d5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1e5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1f5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b205  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b215  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b225  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b235  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b245  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b255  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b265  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b275  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b285  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b295  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2a5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2b5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2c5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2d5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2e5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2f5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b305  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b315  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b325  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b335  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b345  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b355  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b365  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b375  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b385  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b395  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3a5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3b5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3c5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3d5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3e5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3f5  ...........

; ----------------------------------------------------------------------
; DATOS actores: la lista de actores (partida 0x9460 entrada_n): 12 bytes,
;   0xFF separa las partes; 0xB400-0xB7FF va en la partida guardada (partidas
;   0xD12B); 512 bytes = 42 x 12 + 8 (00 00 00 00 00 00 00 00)
;   0xb400..0xb600  (512 bytes)
DATA_actores:
	defb 0ffh,000h,00ch,074h,000h,00ah,00eh,072h,077h,00ch,074h,001h,000h,000h,00ch,070h	; b400  ...t...rw.t....p
	defb 001h,00ah,00eh,06dh,072h,00ch,070h,002h,000h,000h,00fh,074h,000h,00eh,012h,072h	; b410  ...mr.p....t...r
	defb 077h,00fh,074h,001h,000h,000h,00fh,070h,001h,00eh,012h,06dh,072h,00fh,070h,002h	; b420  w.t....p...mr.p.
	defb 000h,000h,00ch,06ah,000h,008h,010h,064h,06dh,00ch,06ah,001h,000h,000h,012h,06ah	; b430  ...j...dm.j....j
	defb 001h,010h,018h,064h,06dh,012h,06ah,002h,000h,000h,00eh,079h,000h,008h,018h,077h	; b440  ...dm.j....y...w
	defb 080h,00eh,079h,001h,000h,000h,031h,009h,005h,028h,033h,005h,010h,031h,009h,006h	; b450  ..y...1..(3..1..
	defb 000h,000h,032h,016h,006h,028h,038h,010h,01ch,032h,016h,007h,000h,000h,032h,021h	; b460  ..2..(8..2....2!
	defb 008h,028h,038h,01ch,024h,032h,021h,008h,000h,000h,02ch,025h,006h,02ah,032h,023h	; b470  .(8.$2!...,%.*2#
	defb 030h,02ch,025h,007h,000h,000h,023h,025h,005h,021h,027h,020h,030h,023h,025h,006h	; b480  0,%...#%.!' 0#%.
	defb 000h,000h,01eh,025h,005h,01ch,021h,023h,030h,01eh,025h,006h,000h,000h,01ch,01eh	; b490  ...%..!#0.%.....
	defb 008h,019h,01eh,01ch,021h,01ch,01eh,008h,000h,000h,01ch,019h,006h,019h,020h,017h	; b4a0  ....!......... .
	defb 01ch,01ch,019h,007h,000h,000h,01ch,015h,008h,019h,020h,013h,018h,01ch,015h,008h	; b4b0  .......... .....
	defb 000h,000h,01ch,010h,006h,019h,020h,00eh,014h,01ch,010h,007h,000h,000h,01ch,009h	; b4c0  ...... .........
	defb 006h,019h,020h,007h,00dh,01ch,009h,007h,000h,0ffh,000h,000h,000h,000h,000h,000h	; b4d0  .. .............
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
