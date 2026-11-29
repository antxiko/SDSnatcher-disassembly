; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d1_8E (se ejecuta en 0xAE00)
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
	defb 022h,0aeh,000h,0b4h,09ah,0afh,074h,0aeh,0c5h,0aeh,09bh,0afh,03eh,0b0h,0c2h,0b2h	; ae00  ".....t.....>...
	defb 099h,0b2h,03eh,0aeh,0d7h,0b2h,036h,0aeh	; ae10  ..>...6.

; ----------------------------------------------------------------------
; DATOS modos: los modos de las partes: 5 bytes por modo (partida 0x99E0
;   parte_modo, lista fija 0xAE18); 10 bytes = 2 x 5
;   0xae18..0xae22  (10 bytes)
DATA_modos:
	defb 000h,016h,03ch,000h,004h,080h,016h,03ch,000h,004h	; ae18  ..<....<..

; ----------------------------------------------------------------------
; DATOS partes: las partes de la sala: modo y limites (partida 0x99B4
;   parte_prepara); 20 bytes = 4 x 5
;   0xae22..0xae36  (20 bytes)
DATA_partes:
	defb 000h,0ffh,022h,0ffh,03ch,000h,0ffh,030h,03bh,05eh,001h,0ffh,03ch,05dh,080h,000h	; ae22  ..".<..0.^..<]..
	defb 021h,046h,0ffh,01eh	; ae32

; ----------------------------------------------------------------------
; DATOS paletas: las paletas de las partes: 8 bytes por parte (partida 0x9A59
;   parte_paleta); 8 bytes = 1 x 8
;   0xae36..0xae3e  (8 bytes)
DATA_paletas:
	defb 063h,006h,022h,002h,007h,003h,042h,004h	; ae36  c."...B.

; ----------------------------------------------------------------------
; DATOS clases: las clases de actor: 6 bytes (partida 0x8FB7 clase); 54 bytes
;   = 9 x 6
;   0xae3e..0xae74  (54 bytes)
DATA_clases:
	defb 022h,020h,000h,002h,000h,000h,022h,040h,000h,006h,081h,000h,022h,060h,000h,006h	; ae3e  " ...."@...."`..
	defb 081h,000h,022h,080h,000h,006h,081h,000h,022h,060h,000h,005h,001h,000h,022h,060h	; ae4e  .."....."`...."`
	defb 000h,005h,002h,000h,022h,040h,000h,005h,003h,000h,022h,060h,000h,005h,003h,000h	; ae5e  ...."@...."`....
	defb 022h,0a0h,000h,002h,000h,080h	; ae6e

; ----------------------------------------------------------------------
; DATOS salidas: las salidas: 10 bytes cada una hasta 0xFF (partida 0x8B00
;   salidas_mira); 81 bytes = 8 x 10 + 0xFF (el final)
;   0xae74..0xaec5  (81 bytes)
DATA_salidas:
	defb 003h,001h,001h,062h,001h,004h,002h,002h,0ffh,0ffh,007h,0ffh,03bh,06dh,001h,004h	; ae74  ...b.........m..
	defb 002h,000h,0ffh,0ffh,006h,0ffh,02fh,04bh,001h,004h,001h,000h,0ffh,0ffh,004h,0ffh	; ae84  ....../K........
	defb 001h,040h,001h,002h,001h,002h,0ffh,0ffh,003h,0ffh,040h,004h,001h,002h,003h,000h	; ae94  .@........@.....
	defb 0ffh,0ffh,000h,0ffh,013h,01dh,001h,002h,000h,005h,009h,00dh,002h,0ffh,012h,00fh	; aea4  ................
	defb 001h,004h,000h,002h,006h,001h,001h,0ffh,012h,021h,001h,004h,000h,002h,006h,014h	; aeb4  .........!......
	defb 0ffh	; aec4

; ----------------------------------------------------------------------
; DATOS cambios: los cambios del mapa por numero: 6 bytes (partida 0x96F1
;   cambio_entrada); 102 bytes = 17 x 6
;   0xaec5..0xaf2b  (102 bytes)
DATA_cambios:
	defb 00fh,011h,0d8h,0b2h,07bh,0afh,00fh,011h,0dbh,0b2h,07bh,0afh,021h,011h,0deh,0b2h	; aec5  ....{.....{.!...
	defb 02bh,0afh,021h,011h,0e2h,0b2h,02bh,0afh,04bh,02eh,0d8h,0b2h,045h,0afh,04bh,02eh	; aed5  +.!...+.K...E.K.
	defb 0dbh,0b2h,045h,0afh,06dh,03ah,0deh,0b2h,057h,0afh,06dh,03ah,0e2h,0b2h,057h,0afh	; aee5  ..E.m:..W.m:..W.
	defb 009h,000h,017h,010h,01eh,011h,063h,013h,0dbh,0b2h,071h,0afh,063h,013h,0d8h,0b2h	; aef5  ......c...q.c...
	defb 071h,0afh,007h,00fh,0dbh,0b2h,08dh,0afh,07ah,021h,0dbh,0b2h,090h,0afh,072h,01ch	; af05  q.......z!....r.
	defb 0dbh,0b2h,090h,0afh,06fh,01ch,0dbh,0b2h,090h,0afh,066h,02dh,0dbh,0b2h,090h,0afh	; af15  ....o.....f-....
	defb 062h,02dh,0dbh,0b2h,090h,0afh	; af25

; ----------------------------------------------------------------------
; DATOS cambio_3_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 3 (partida 0x9733, 0x9746)
;   0xaf2b..0xaf45  (26 bytes)
DATA_cambio_3_datos:
	defb 002h,004h,0cbh,0cch,0cbh,0ceh,0c8h,0c9h,0c8h,0cah,0cch,009h,009h,0cbh,0c9h,02eh	; af2b  ................
	defb 02fh,0c8h,009h,009h,009h,009h,02eh,02eh,02eh,02fh	; af3b  /......../

; ----------------------------------------------------------------------
; DATOS cambio_5_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 5 (partida 0x9733, 0x9746)
;   0xaf45..0xaf57  (18 bytes)
DATA_cambio_5_datos:
	defb 002h,004h,008h,008h,008h,008h,0cbh,0cch,0cbh,0ceh,008h,01bh,01bh,008h,0cch,01bh	; af45  ................
	defb 01fh,0cbh	; af55

; ----------------------------------------------------------------------
; DATOS cambio_7_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 7 (partida 0x9733, 0x9746)
;   0xaf57..0xaf7b  (36 bytes)
DATA_cambio_7_datos:
	defb 002h,004h,008h,008h,008h,008h,0cbh,0cch,0cbh,0ceh,008h,027h,01bh,008h,0cch,01bh	; af57  ...........'....
	defb 01fh,0cbh,01bh,027h,01bh,01bh,026h,01bh,01bh,01fh,002h,002h,03eh,03fh,040h,041h	; af67  ...'..&.....>?@A
	defb 035h,01bh,01bh,01bh	; af77

; ----------------------------------------------------------------------
; DATOS cambio_1_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 1 (partida 0x9733, 0x9746)
;   0xaf7b..0xaf9a  (31 bytes)
DATA_cambio_1_datos:
	defb 002h,004h,0cbh,0cch,0cbh,0ceh,0c8h,0c9h,0c8h,0cah,0cch,009h,009h,0cbh,0c9h,02eh	; af7b  ................
	defb 02fh,0c8h,001h,001h,018h,002h,002h,031h,033h,038h,039h,01bh,01bh,01bh,01bh	; af8b  /......1389....

; ----------------------------------------------------------------------
; DATOS cambios_fijos: los cambios del mapa que siempre corren: cuantos y 6
;   bytes cada uno (partida 0xA473); 1 bytes = 0 x 6 + 1 (00)
;   0xaf9a..0xaf9b  (1 bytes)
DATA_cambios_fijos:
	defb 000h	; af9a

; ----------------------------------------------------------------------
; DATOS zonas: las zonas: 6 bytes (sonido, ?, fila, columna, alto, ancho;
;   partida 0x8A6B zonas_mira); 127 bytes = 21 x 6 + 0xFF (el final)
;   0xaf9b..0xb01a  (127 bytes)
DATA_zonas:
	defb 04fh,000h,013h,010h,001h,002h,04fh,001h,02eh,04ch,001h,002h,04fh,002h,013h,022h	; af9b  O.....O..L..O.."
	defb 001h,002h,04fh,003h,03ah,06eh,001h,002h,058h,000h,027h,066h,001h,003h,058h,001h	; afab  ..O.:n..X.'f..X.
	defb 029h,066h,001h,003h,058h,000h,007h,05fh,001h,00ah,058h,001h,005h,05fh,001h,00ah	; afbb  )f..X.._..X.._..
	defb 058h,002h,006h,05fh,001h,00ah,059h,000h,025h,006h,002h,002h,059h,004h,044h,016h	; afcb  X.._..Y.%...Y.D.
	defb 001h,002h,059h,005h,013h,013h,001h,002h,059h,006h,021h,07ah,002h,002h,059h,007h	; afdb  ..Y.....Y.!z..Y.
	defb 01ch,072h,002h,002h,059h,008h,03ch,014h,007h,002h,059h,009h,01ch,06fh,002h,002h	; afeb  .r..Y.<...Y..o..
	defb 059h,00ah,02dh,066h,002h,002h,059h,00bh,02dh,062h,002h,002h,05ah,000h,015h,063h	; affb  Y.-f..Y.-b..Z..c
	defb 001h,002h,052h,000h,013h,01ah,001h,002h,01ah,000h,017h,01dh,001h,002h,0ffh	; b00b  ..R............

; ----------------------------------------------------------------------
; DATOS rutinas: la tabla de rutinas de la sala (primera palabra de la lista
;   de guiones)
;   0xb01a..0xb03e  (36 bytes)
DATA_rutinas:
	defb 052h,0b0h,067h,0b0h,013h,0b1h,011h,0b2h,08ah,0b0h,016h,0b2h,097h,0b1h,0b5h,0b1h	; b01a  R.g.............
	defb 0c4h,0b1h,01dh,0b1h,01ah,0b2h,080h,0b0h,080h,0b0h,001h,0b2h,027h,0b1h,031h,0b1h	; b02a  ............'.1.
	defb 03bh,0b1h,082h,0b1h	; b03a

; ----------------------------------------------------------------------
; DATOS guiones: la lista de guiones: la palabra 0 es la tabla de rutinas, las
;   demas los guiones de actor (partida 0x9AC6 guion_llama, 0x9ADA
;   guion_actor)
;   0xb03e..0xb052  (20 bytes)
DATA_guiones:
	defb 01ah,0b0h,079h,0b2h,0d3h,0b1h,0f9h,0b1h,072h,0b1h,0abh,0b0h,082h,0b1h,075h,0b0h	; b03e  ..y.....r.....u.
	defb 0c3h,0b0h,0f4h,0b0h	; b04e

; ======================================================================
; CODIGO 0xb052..0xb06d  (27 bytes)
; ======================================================================


L_B052:
	ld a,007h		;b052
	call L_B092		;b054
	ld a,005h		;b057
	call 08027h		;b059   ; -> partida L_8027
	ret c			;b05c
	ld a,(ix+000h)		;b05d
	cp 006h		;b060
	ret z			;b062
	ld a,0ffh		;b063
	jr $+49		;b065
L_B067:
	ld hl,0b06dh		;b067
	jp 00218h		;b06a   ; -> motor L_0218

; ----------------------------------------------------------------------
; DATOS dato_B06D: lo nombra el codigo de la sala: ld hl,0b06dh en 0xB067
;   0xb06d..0xb075  (8 bytes)
DATA_dato_B06D:
	defb 0ffh,0ffh,00dh,013h,000h,002h,008h,004h	; b06d  ........

; ----------------------------------------------------------------------
; DATOS guion_7: el guion de actor 7 (partida 0x9ADA guion_actor)
;   0xb075..0xb080  (11 bytes)
DATA_guion_7:
	defb 001h,001h,004h,00bh,001h,087h,001h,005h,080h,088h,0ffh	; b075  ...........

; ======================================================================
; CODIGO 0xb080..0xb086  (6 bytes)
; ======================================================================


L_B080:
	ld hl,0b086h		;b080
	jp 08057h		;b083   ; -> partida entrada_8057

; ----------------------------------------------------------------------
; DATOS dato_B086: lo nombra el codigo de la sala: ld hl,0b086h en 0xB080
;   0xb086..0xb08a  (4 bytes)
DATA_dato_B086:
	defb 000h,01fh,080h,009h	; b086

; ======================================================================
; CODIGO 0xb08a..0xb0a4  (26 bytes)
; ======================================================================


L_B08A:
	ld hl,0b0a4h		;b08a
	call 0022ah		;b08d   ; -> motor L_022A
	ld a,005h		;b090
L_B092:
	ld ix,0c500h		;b092
L_B096:
	ld (ix+002h),a		;b096
	xor a			;b099
	ld (ix+003h),a		;b09a
	ld (ix+00eh),a		;b09d
	ld (ix+005h),a		;b0a0
	ret			;b0a3

; ----------------------------------------------------------------------
; DATOS dato_B0A4: lo nombra el codigo de la sala: ld hl,0b0a4h en 0xB08A
;   0xb0a4..0xb0ab  (7 bytes)
DATA_dato_B0A4:
	defb 013h,01dh,000h,008h,000h,0ffh,000h	; b0a4

; ----------------------------------------------------------------------
; DATOS guion_5: el guion de actor 5 (partida 0x9ADA guion_actor)
;   0xb0ab..0xb0c3  (24 bytes)
DATA_guion_5:
	defb 000h,086h,00bh,00bh,000h,01fh,000h,004h,000h,00ah,00bh,08ch,080h,085h,080h,081h	; b0ab  ................
	defb 000h,003h,001h,001h,083h,000h,021h,0ffh	; b0bb  ......!.

; ----------------------------------------------------------------------
; DATOS guion_8: el guion de actor 8 (partida 0x9ADA guion_actor)
;   0xb0c3..0xb0f4  (49 bytes)
DATA_guion_8:
	defb 000h,086h,000h,01fh,000h,004h,00bh,08ch,080h,085h,080h,081h,000h,001h,001h,001h	; b0c3  ................
	defb 083h,003h,001h,082h,000h,009h,000h,009h,083h,003h,002h,084h,004h,003h,00ch,074h	; b0d3  ...............t
	defb 080h,00ah,003h,000h,001h,084h,000h,001h,084h,000h,001h,00ch,074h,080h,00ah,004h	; b0e3  ............t...
	defb 0ffh	; b0f3

; ----------------------------------------------------------------------
; DATOS guion_9: el guion de actor 9 (partida 0x9ADA guion_actor)
;   0xb0f4..0xb113  (31 bytes)
DATA_guion_9:
	defb 000h,082h,002h,00fh,00ch,083h,002h,00fh,000h,003h,00ch,09dh,080h,081h,000h,001h	; b0f4  ................
	defb 000h,00ah,080h,00ch,09eh,080h,082h,080h,080h,080h,00ch,082h,002h,01fh,0ffh	; b104  ...............

; ======================================================================
; CODIGO 0xb113..0xb14a  (55 bytes)
; ======================================================================


L_B113:
	call L_B16D		;b113
	ld a,00dh		;b116
	ld hl,0b14ah		;b118
	jr L_B143		;b11b
L_B11D:
	call L_B16D		;b11d
	ld a,00eh		;b120
	ld hl,0b151h		;b122
	jr L_B143		;b125
L_B127:
	call L_B16D		;b127
	ld a,00fh		;b12a
	ld hl,0b158h		;b12c
	jr L_B143		;b12f
L_B131:
	call L_B16D		;b131
	ld a,010h		;b134
	ld hl,0b15fh		;b136
	jr L_B143		;b139
L_B13B:
	call L_B16D		;b13b
	ld a,011h		;b13e
	ld hl,0b166h		;b140
L_B143:
	ld (0b17ah),a		;b143
	call 0022ah		;b146   ; -> motor L_022A
	ret			;b149

; ----------------------------------------------------------------------
; DATOS dato_B14A: lo nombra el codigo de la sala: ld hl,0b14ah en 0xB118
;   0xb14a..0xb151  (7 bytes)
DATA_dato_B14A:
	defb 020h,07ah,008h,004h,000h,0ffh,000h	; b14a

; ----------------------------------------------------------------------
; DATOS dato_B151: lo nombra el codigo de la sala: ld hl,0b151h en 0xB122
;   0xb151..0xb158  (7 bytes)
DATA_dato_B151:
	defb 01bh,072h,008h,004h,000h,0ffh,000h	; b151

; ----------------------------------------------------------------------
; DATOS dato_B158: lo nombra el codigo de la sala: ld hl,0b158h en 0xB12C
;   0xb158..0xb15f  (7 bytes)
DATA_dato_B158:
	defb 01bh,06fh,008h,004h,000h,0ffh,000h	; b158

; ----------------------------------------------------------------------
; DATOS dato_B15F: lo nombra el codigo de la sala: ld hl,0b15fh en 0xB136
;   0xb15f..0xb166  (7 bytes)
DATA_dato_B15F:
	defb 02ch,066h,008h,004h,000h,0ffh,000h	; b15f

; ----------------------------------------------------------------------
; DATOS dato_B166: lo nombra el codigo de la sala: ld hl,0b166h en 0xB140
;   0xb166..0xb16d  (7 bytes)
DATA_dato_B166:
	defb 02ch,062h,008h,004h,000h,0ffh,000h	; b166

; ======================================================================
; CODIGO 0xb16d..0xb172  (5 bytes)
; ======================================================================


L_B16D:
	ld a,0ffh		;b16d
	jp L_B092		;b16f

; ----------------------------------------------------------------------
; DATOS guion_4: el guion de actor 4 (partida 0x9ADA guion_actor)
;   0xb172..0xb17a  (8 bytes)
DATA_guion_4:
	defb 001h,08dh,00ch,07dh,080h,082h,083h,00ah	; b172  ...}....

; ----------------------------------------------------------------------
; DATOS dato_B17A: lo nombra el codigo de la sala: ld (0b17ah),a en 0xB143
;   0xb17a..0xb182  (8 bytes)
DATA_dato_B17A:
	defb 00dh,084h,00bh,011h,086h,080h,08eh,0ffh	; b17a  ........

; ======================================================================
; CODIGO 0xb182..0xb1ae  (44 bytes)
; ======================================================================


L_B182:
	ld a,00ah		;b182
	ld (0c090h),a		;b184
	call 00275h		;b187   ; -> motor L_0275
	call 0028dh		;b18a   ; -> motor L_028D
	ld a,(0ce81h)		;b18d   ; A = 0xCE81 vida (la vida que le queda (LIFE))
	or a			;b190
	ret nz			;b191
	inc a			;b192
	ld (0c21ah),a		;b193
	ret			;b196
L_B197:
	ld hl,0b1aeh		;b197
	call 0022ah		;b19a   ; -> motor L_022A
L_B19D:
	ld (ix+017h),039h		;b19d
	ld (ix+018h),042h		;b1a1
	ld (ix+019h),002h		;b1a5
	ld (ix+01ah),010h		;b1a9
	ret			;b1ad

; ----------------------------------------------------------------------
; DATOS dato_B1AE: lo nombra el codigo de la sala: ld hl,0b1aeh en 0xB197
;   0xb1ae..0xb1b5  (7 bytes)
DATA_dato_B1AE:
	defb 03fh,004h,005h,000h,000h,002h,000h	; b1ae

; ======================================================================
; CODIGO 0xb1b5..0xb1bd  (8 bytes)
; ======================================================================


L_B1B5:
	ld hl,0b1bdh		;b1b5
	call 0022ah		;b1b8   ; -> motor L_022A
	jr $-30		;b1bb

; ----------------------------------------------------------------------
; DATOS dato_B1BD: lo nombra el codigo de la sala: ld hl,0b1bdh en 0xB1B5
;   0xb1bd..0xb1c4  (7 bytes)
DATA_dato_B1BD:
	defb 03fh,004h,006h,000h,000h,001h,000h	; b1bd

; ======================================================================
; CODIGO 0xb1c4..0xb1cc  (8 bytes)
; ======================================================================


L_B1C4:
	ld hl,0b1cch		;b1c4
	call 0022ah		;b1c7   ; -> motor L_022A
	jr $-45		;b1ca

; ----------------------------------------------------------------------
; DATOS dato_B1CC: lo nombra el codigo de la sala: ld hl,0b1cch en 0xB1C4
;   0xb1cc..0xb1d3  (7 bytes)
DATA_dato_B1CC:
	defb 03fh,004h,007h,000h,000h,002h,000h	; b1cc

; ----------------------------------------------------------------------
; DATOS guion_2: el guion de actor 2 (partida 0x9ADA guion_actor)
;   0xb1d3..0xb1f9  (38 bytes)
DATA_guion_2:
	defb 003h,086h,00bh,008h,000h,002h,00bh,007h,000h,002h,00bh,008h,000h,001h,00bh,008h	; b1d3  ................
	defb 000h,001h,00bh,007h,000h,001h,00bh,007h,000h,001h,00bh,007h,000h,001h,084h,085h	; b1e3  ................
	defb 004h,002h,083h,083h,0f6h,081h	; b1f3

; ----------------------------------------------------------------------
; DATOS guion_3: el guion de actor 3 (partida 0x9ADA guion_actor)
;   0xb1f9..0xb201  (8 bytes)
DATA_guion_3:
	defb 001h,084h,004h,002h,083h,083h,0f6h,081h	; b1f9  ........

; ======================================================================
; CODIGO 0xb201..0xb25f  (94 bytes)
; ======================================================================


L_B201:
	ld a,0ffh		;b201
	ld (0c21ch),a		;b203   ; 0xC21C combate_actor = A (el actor con el que empieza el combate (0xFF: un combate pedido con la variable 0x2056))
	ld a,035h		;b206
	ld (0c21dh),a		;b208   ; 0xC21D combate_enemigo = A (el enemigo del combate (el byte +1F del actor, o la variable 0x2056))
	ld a,001h		;b20b
	ld (0c1a1h),a		;b20d   ; 0xC1A1 pausa = A (distinto de 0: pausa (estado 8))
	ret			;b210
L_B211:
	ld hl,0b25fh		;b211
	jr L_B225		;b214
L_B216:
	ld a,004h		;b216
	jr L_B24E		;b218
L_B21A:
	ld a,004h		;b21a
	call 08027h		;b21c   ; -> partida L_8027
	ret c			;b21f
	call 08051h		;b220   ; -> partida entrada_8051
	jr L_B21A		;b223
L_B225:
	ex de,hl			;b225
	ld hl,00007h		;b226
	add hl,de			;b229
	ld b,(hl)			;b22a
	inc hl			;b22b
	ex de,hl			;b22c
L_B22D:
	ld a,(de)			;b22d
	ld (hl),a			;b22e
	inc de			;b22f
	inc hl			;b230
	ld a,(de)			;b231
	ld (hl),a			;b232
	inc de			;b233
	dec hl			;b234
	push bc			;b235
	push hl			;b236
	push de			;b237
	call 0022ah		;b238   ; -> motor L_022A
	pop de			;b23b
	ld a,(de)			;b23c
	inc de			;b23d
	ld (ix+003h),a		;b23e
	ld (ix+00fh),000h		;b241
	ld (ix+01dh),000h		;b245
	pop hl			;b249
	pop bc			;b24a
	djnz L_B22D		;b24b
	ret			;b24d
L_B24E:
	push af			;b24e
	call 08027h		;b24f   ; -> partida L_8027
	pop bc			;b252
	ret c			;b253
	ld a,b			;b254
	ld (ix+000h),000h		;b255
	ld hl,0c337h		;b259
	inc (hl)			;b25c
	jr L_B24E		;b25d

; ----------------------------------------------------------------------
; DATOS dato_B25F: lo nombra el codigo de la sala: ld hl,0b25fh en 0xB211
;   0xb25f..0xb279  (26 bytes)
DATA_dato_B25F:
	defb 000h,000h,004h,000h,000h,035h,000h,006h,011h,063h,000h,012h,065h,005h,014h,065h	; b25f  .....5...c..e..e
	defb 00ah,015h,063h,00eh,014h,061h,013h,011h,061h,018h	; b26f  ..c..a..a.

; ----------------------------------------------------------------------
; DATOS guion_1: el guion de actor 1 (partida 0x9ADA guion_actor)
;   0xb279..0xb299  (32 bytes)
DATA_guion_1:
	defb 000h,083h,003h,001h,081h,081h,080h,081h,000h,001h,081h,081h,082h,080h,082h,082h	; b279  ................
	defb 082h,080h,082h,084h,084h,080h,084h,000h,001h,084h,080h,084h,083h,003h,001h,089h	; b289  ................

; ----------------------------------------------------------------------
; DATOS cuadros: los cuadros: palabras a sus piezas (partida 0x9CE8 cuadro_de)
;   0xb299..0xb29b  (2 bytes)
DATA_cuadros:
	defb 09bh,0b2h	; b299

; ----------------------------------------------------------------------
; DATOS cuadro_1: las piezas del cuadro 1 (partida 0x9CE8 cuadro_de)
;   0xb29b..0xb2c2  (39 bytes)
DATA_cuadro_1:
	defb 0a9h,0b2h,0b1h,0b2h,0b1h,0b2h,0b9h,0b2h,0c1h,0b2h,0c1h,0b2h,0c1h,0b2h,0c1h,020h	; b29b  ...............
	defb 080h,040h,050h,0c0h,000h,002h,001h,020h,020h,010h,010h,0c0h,050h,002h,001h,020h	; b2ab  .@P....  ...P..
	defb 020h,010h,010h,0e0h,020h,002h,000h	; b2bb

; ----------------------------------------------------------------------
; DATOS tramos: los tramos: 4 bytes (fila desde, hasta, columna desde, hasta;
;   partida 0x955F tramo_busca); 21 bytes = 5 x 4 + 0xFF (el final)
;   0xb2c2..0xb2d7  (21 bytes)
DATA_tramos:
	defb 00ch,03ch,05eh,06ah,00ch,032h,06ah,076h,00ch,032h,076h,080h,032h,03ch,06ah,080h	; b2c2  .<^j.2jv.2v.2<j.
	defb 000h,00ch,05eh,080h,0ffh	; b2d2

; ======================================================================
; CODIGO 0xb2d7..0xb2d8  (1 bytes)
; ======================================================================


L_B2D7:
	ret			;b2d7

; ----------------------------------------------------------------------
; DATOS cambio_1_lista: la lista de cuadros del cambio 1 (partida 0x975A)
;   0xb2d8..0xb2db  (3 bytes)
DATA_cambio_1_lista:
	defb 001h,001h,001h	; b2d8

; ----------------------------------------------------------------------
; DATOS cambio_2_lista: la lista de cuadros del cambio 2 (partida 0x975A)
;   0xb2db..0xb2de  (3 bytes)
DATA_cambio_2_lista:
	defb 001h,001h,000h	; b2db

; ----------------------------------------------------------------------
; DATOS cambio_3_lista: la lista de cuadros del cambio 3 (partida 0x975A)
;   0xb2de..0xb2e2  (4 bytes)
DATA_cambio_3_lista:
	defb 002h,005h,001h,002h	; b2de

; ----------------------------------------------------------------------
; DATOS cambio_4_lista: la lista de cuadros del cambio 4 (partida 0x975A); 3
;   cuadros y el 0 final
;   0xb2e2..0xb2e6  (4 bytes)
DATA_cambio_4_lista:
	defb 002h,005h,001h,000h	; b2e2

; ----------------------------------------------------------------------
; DATOS listas_B2E6: 2 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb2e6..0xb2fc  (22 bytes)
DATA_listas_B2E6:
	defb 003h,005h,001h,002h,003h,003h,005h,002h,001h,000h,004h,005h,001h,002h,003h,004h	; b2e6  ................
	defb 004h,005h,003h,002h,001h,000h	; b2f6

; ----------------------------------------------------------------------
; DATOS relleno_B2FC: ceros hasta 0xB400
;   0xb2fc..0xb400  (260 bytes)
DATA_relleno_B2FC:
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
	defb 000h,006h,047h,001h,000h,00ah,044h,04ah,006h,047h,001h,000h,000h,007h,050h,001h	; b400  ..G...DJ.G....P.
	defb 000h,00ah,04ah,053h,007h,050h,001h,000h,000h,007h,056h,001h,000h,00ah,053h,058h	; b410  ..JS.P....V...SX
	defb 007h,056h,001h,000h,000h,008h,05ah,001h,000h,00ch,058h,060h,008h,05ah,001h,000h	; b420  .V....Z...X`.Z..
	defb 000h,00eh,044h,001h,008h,012h,03eh,046h,00eh,044h,001h,000h,000h,00eh,048h,001h	; b430  ..D...>F.D....H.
	defb 008h,012h,046h,050h,00eh,048h,001h,000h,000h,00eh,053h,001h,008h,011h,050h,056h	; b440  ..FP.H....S...PV
	defb 00eh,053h,001h,000h,000h,00eh,058h,001h,008h,011h,056h,05eh,00eh,058h,001h,000h	; b450  .S....X...V^.X..
	defb 000h,012h,056h,001h,011h,018h,053h,058h,012h,056h,001h,000h,000h,017h,046h,001h	; b460  ..V...SX.V....F.
	defb 014h,01ch,040h,04ah,017h,046h,001h,000h,000h,01fh,04ch,001h,01ch,023h,048h,050h	; b470  ..@J.F....L..#HP
	defb 01fh,04ch,001h,000h,000h,01fh,054h,001h,01ch,023h,050h,058h,01fh,054h,001h,000h	; b480  .L....T..#PX.T..
	defb 000h,023h,05ah,001h,020h,02ah,057h,060h,023h,05ah,001h,000h,000h,028h,048h,001h	; b490  .#Z. *W`#Z...(H.
	defb 024h,02ah,044h,04ch,028h,048h,001h,000h,000h,02ah,00eh,002h,025h,02ch,005h,018h	; b4a0  $*DL(H...*..%,..
	defb 02ah,00eh,002h,000h,000h,032h,016h,002h,02eh,036h,010h,019h,032h,016h,002h,000h	; b4b0  *....2...6..2...
	defb 000h,036h,00ah,002h,033h,03ah,006h,00eh,036h,00ah,002h,000h,0ffh,000h,00dh,007h	; b4c0  .6..3:..6.......
	defb 001h,000h,011h,000h,010h,00dh,007h,001h,000h,000h,014h,008h,001h,00fh,016h,000h	; b4d0  ................
	defb 00dh,014h,008h,001h,000h,000h,00fh,01ah,001h,000h,013h,010h,020h,00fh,01ah,001h	; b4e0  ............ ...
	defb 000h,000h,019h,022h,002h,016h,020h,01eh,028h,019h,022h,002h,000h,000h,011h,02ch	; b4f0  ...".. .(."....,
	defb 001h,008h,014h,028h,030h,011h,02ch,001h,000h,000h,014h,030h,002h,011h,018h,02eh	; b500  ...(0.,....0....
	defb 035h,014h,030h,002h,000h,000h,01ah,030h,001h,016h,020h,02bh,038h,01ah,030h,001h	; b510  5.0....0.. +8.0.
	defb 000h,000h,019h,028h,001h,017h,01bh,026h,02ch,019h,028h,001h,000h,000h,012h,038h	; b520  ...(...&,.(....8
	defb 001h,008h,016h,034h,040h,012h,038h,001h,000h,000h,023h,060h,003h,01eh,028h,05eh	; b530  ...4@.8...#`..(^
	defb 064h,023h,060h,003h,000h,000h,034h,064h,003h,02fh,038h,060h,06ah,034h,064h,003h	; b540  d#`...4d./8`j4d.
	defb 000h,000h,02eh,070h,003h,02ch,034h,06ch,074h,02eh,070h,003h,000h,000h,024h,06dh	; b550  ...p.,4lt.p...$m
	defb 003h,021h,027h,068h,073h,024h,06dh,003h,000h,000h,024h,07ch,002h,022h,027h,076h	; b560  .!'hs$m...$|."'v
	defb 080h,024h,07ch,002h,000h,000h,02ah,07ch,002h,028h,02eh,078h,080h,02ah,07ch,002h	; b570  .$|...*|.(.x.*|.
	defb 000h,000h,02eh,07dh,002h,02ch,032h,078h,080h,02eh,07dh,002h,000h,000h,014h,078h	; b580  ...}.,2x..}....x
	defb 002h,010h,018h,075h,080h,014h,078h,002h,000h,0ffh,000h,000h,000h,000h,000h,000h	; b590  ...u..x.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5f0  ................
