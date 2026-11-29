; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d3_4D (se ejecuta en 0xAE00)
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
	defb 01dh,0aeh,000h,0b4h,005h,0afh,09ch,0aeh,0bbh,0aeh,006h,0afh,073h,0afh,000h,000h	; ae00  ............s...
	defb 047h,0b2h,02ah,0aeh,080h,0b2h,022h,0aeh	; ae10  G.*...".

; ----------------------------------------------------------------------
; DATOS modos: los modos de las partes: 5 bytes por modo (partida 0x99E0
;   parte_modo, lista fija 0xAE18); 5 bytes = 1 x 5
;   0xae18..0xae1d  (5 bytes)
DATA_modos:
	defb 000h,029h,042h,001h,000h	; ae18

; ----------------------------------------------------------------------
; DATOS partes: las partes de la sala: modo y limites (partida 0x99B4
;   parte_prepara); 5 bytes = 1 x 5
;   0xae1d..0xae22  (5 bytes)
DATA_partes:
	defb 000h,0ffh,04ch,0ffh,080h	; ae1d

; ----------------------------------------------------------------------
; DATOS paletas: las paletas de las partes: 8 bytes por parte (partida 0x9A59
;   parte_paleta); 8 bytes = 1 x 8
;   0xae22..0xae2a  (8 bytes)
DATA_paletas:
	defb 022h,002h,007h,003h,022h,003h,024h,005h	; ae22  "...".$.

; ----------------------------------------------------------------------
; DATOS clases: las clases de actor: 6 bytes (partida 0x8FB7 clase); 114 bytes
;   = 19 x 6
;   0xae2a..0xae9c  (114 bytes)
DATA_clases:
	defb 04bh,052h,001h,002h,000h,020h,03ah,07eh,001h,002h,000h,020h,024h,020h,000h,002h	; ae2a  KR... :~... $ ..
	defb 000h,000h,024h,060h,000h,004h,033h,000h,022h,0a0h,000h,004h,0a1h,000h,022h,0c0h	; ae3a  ..$`..3.".....".
	defb 000h,004h,022h,000h,022h,0e0h,000h,004h,021h,000h,022h,000h,001h,004h,022h,000h	; ae4a  .."."...!."...".
	defb 022h,020h,001h,004h,021h,000h,024h,060h,000h,004h,0a3h,000h,024h,020h,000h,004h	; ae5a  " ..!.$`....$ ..
	defb 033h,000h,046h,066h,001h,002h,000h,020h,034h,09ch,001h,004h,010h,030h,024h,0ffh	; ae6a  3.Ff... 4....0$.
	defb 001h,002h,000h,080h,033h,0c0h,001h,002h,000h,000h,023h,040h,001h,004h,010h,030h	; ae7a  ....3.....#@...0
	defb 032h,04ch,001h,004h,010h,030h,023h,046h,001h,004h,010h,030h,034h,0a8h,001h,004h	; ae8a  2L...0#F...04...
	defb 010h,030h	; ae9a

; ----------------------------------------------------------------------
; DATOS salidas: las salidas: 10 bytes cada una hasta 0xFF (partida 0x8B00
;   salidas_mira); 31 bytes = 3 x 10 + 0xFF (el final)
;   0xae9c..0xaebb  (31 bytes)
DATA_salidas:
	defb 003h,019h,04bh,002h,001h,004h,000h,000h,03ah,000h,000h,014h,011h,052h,003h,001h	; ae9c  ..K.....:....R..
	defb 000h,001h,00ah,048h,000h,011h,000h,077h,001h,008h,000h,002h,000h,062h,0ffh	; aeac  ...H...w.....b.

; ----------------------------------------------------------------------
; DATOS cambios: los cambios del mapa por numero: 6 bytes (partida 0x96F1
;   cambio_entrada); 36 bytes = 6 x 6
;   0xaebb..0xaedf  (36 bytes)
DATA_cambios:
	defb 07ah,03eh,0f8h,0b3h,0f1h,0aeh,07ah,03eh,0fch,0b3h,0f1h,0aeh,052h,010h,0f2h,0b3h	; aebb  z>....z>....R...
	defb 0dfh,0aeh,052h,010h,0f5h,0b3h,0dfh,0aeh,034h,019h,0f5h,0b3h,0ffh,0aeh,034h,019h	; aecb  ..R.....4.....4.
	defb 0f2h,0b3h,0ffh,0aeh	; aedb

; ----------------------------------------------------------------------
; DATOS cambio_3_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 3 (partida 0x9733, 0x9746); tambien cambio_4_datos
;   0xaedf..0xaef1  (18 bytes)
DATA_cambio_3_datos:
	defb 004h,002h,0fah,0fah,0fah,0fah,0f9h,0fah,063h,0f9h,001h,001h,028h,028h,019h,028h	; aedf  ........c...((.(
	defb 00ah,019h	; aeef

; ----------------------------------------------------------------------
; DATOS cambio_1_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 1 (partida 0x9733, 0x9746); tambien cambio_2_datos
;   0xaef1..0xaeff  (14 bytes)
DATA_cambio_1_datos:
	defb 002h,002h,016h,016h,0d0h,0d0h,03bh,016h,041h,0d0h,03bh,03bh,03ch,041h	; aef1  ........A...<A

; ----------------------------------------------------------------------
; DATOS cambio_5_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 5 (partida 0x9733, 0x9746); tambien cambio_6_datos
;   0xaeff..0xaf05  (6 bytes)
DATA_cambio_5_datos:
	defb 001h,002h,0dfh,0ebh,01ah,01bh	; aeff

; ----------------------------------------------------------------------
; DATOS cambios_fijos: los cambios del mapa que siempre corren: cuantos y 6
;   bytes cada uno (partida 0xA473); 1 bytes = 0 x 6 + 1 (00)
;   0xaf05..0xaf06  (1 bytes)
DATA_cambios_fijos:
	defb 000h	; af05

; ----------------------------------------------------------------------
; DATOS zonas: las zonas: 6 bytes (sonido, ?, fila, columna, alto, ancho;
;   partida 0x8A6B zonas_mira); 109 bytes = 18 x 6 + 0xFF (el final)
;   0xaf06..0xaf73  (109 bytes)
DATA_zonas:
	defb 061h,000h,007h,003h,001h,002h,061h,001h,007h,01ah,001h,002h,061h,002h,006h,033h	; af06  a.....a.....a..3
	defb 001h,002h,061h,003h,007h,04bh,001h,002h,061h,004h,049h,00ah,001h,004h,061h,005h	; af16  ..a..K..a.I...a.
	defb 006h,006h,001h,002h,061h,006h,01dh,058h,001h,002h,063h,000h,044h,006h,002h,001h	; af26  ....a..X..c.D...
	defb 063h,001h,03eh,07ah,001h,002h,063h,002h,040h,07ah,001h,002h,060h,005h,03dh,025h	; af36  c.>z..c.@z..`.=%
	defb 005h,001h,060h,006h,016h,031h,001h,007h,060h,006h,01dh,031h,001h,007h,060h,006h	; af46  ..`..1..`..1..`.
	defb 017h,031h,006h,001h,060h,007h,01eh,053h,005h,003h,062h,001h,038h,07ah,001h,002h	; af56  .1..`..S..b.8z..
	defb 062h,002h,036h,07bh,001h,002h,00ch,000h,016h,038h,008h,001h,0ffh	; af66  b.6{.....8...

; ----------------------------------------------------------------------
; DATOS guiones: la lista de guiones: la palabra 0 es la tabla de rutinas, las
;   demas los guiones de actor (partida 0x9AC6 guion_llama, 0x9ADA
;   guion_actor)
;   0xaf73..0xafa1  (46 bytes)
DATA_guiones:
	defb 0a1h,0afh,0c1h,0b1h,0d3h,0b1h,0f8h,0b1h,00eh,0b2h,02fh,0b2h,0bah,0b0h,0efh,0b0h	; af73  ........../.....
	defb 00bh,0b1h,044h,0b1h,063h,0b1h,01fh,0b0h,02fh,0b0h,069h,0b0h,052h,0b0h,05dh,0b0h	; af83  ..D.c.../.i.R.].
	defb 094h,0b0h,08ch,0b1h,0e5h,0b0h,0b4h,0b1h,0ach,0b1h,0e7h,0afh,017h,0b2h	; af93  ..............

; ----------------------------------------------------------------------
; DATOS rutinas: la tabla de rutinas de la sala (primera palabra de la lista
;   de guiones)
;   0xafa1..0xafca  (41 bytes)
DATA_rutinas:
	defb 01dh,0b2h,0e5h,0b1h,0b7h,0b1h,0edh,0b1h,0ffh,0b1h,0c8h,0b1h,09ch,0b0h,0b0h,0b0h	; afa1  ................
	defb 0cah,0afh,0f6h,0afh,0beh,0b0h,022h,0b1h,071h,0b0h,010h,0b0h,03fh,0b0h,049h,0b0h	; afb1  ......".q...?.I.
	defb 082h,0b1h,09ah,0b1h,0deh,0afh,004h,0b2h,0c9h	; afc1  .........

; ======================================================================
; CODIGO 0xafca..0xafe3  (25 bytes)
; ======================================================================


sala_orden_8:		; La rutina 8 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 8; la tabla 0xAFA1)
	call jugador_quieto		;afca   ; el jugador quieto (guion 0xFE)
	ld a,001h		;afcd   ; 0xC26C = 1: empieza la cuenta de 0xB2A3
	ld (0c26ch),a		;afcf
	ld a,(0c320h)		;afd2   ; la fila de lo alto de la pantalla...
	cp 034h		;afd5   ; ...antes de la 0x34?
	ret c			;afd7   ; si: nada mas
	ld a,034h		;afd8   ; la vista pedida: fila 0x34 (0xC329)
	ld (0c329h),a		;afda
	ret			;afdd   ; vuelve
sala_orden_18:		; La rutina 18 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 18; la tabla 0xAFA1)
	ld hl,0afe3h		;afde   ; el actor de 0xAFE3...
	jr $+97		;afe1   ; ...sale (0xB247)

; ----------------------------------------------------------------------
; DATOS dato_AFE3: lo nombra el codigo de la sala: ld hl,0afe3h en 0xAFDE
;   0xafe3..0xafe7  (4 bytes)
DATA_dato_AFE3:
	defb 037h,028h,002h,015h	; afe3

; ----------------------------------------------------------------------
; DATOS guion_21: el guion de actor 21 (partida 0x9ADA guion_actor)
;   0xafe7..0xaff6  (15 bytes)
DATA_guion_21:
	defb 000h,080h,000h,003h,003h,002h,001h,003h,003h,005h,08eh,084h,004h,01fh,0ffh	; afe7  ...............

; ======================================================================
; CODIGO 0xaff6..0xb01f  (41 bytes)
; ======================================================================


sala_orden_9:		; La rutina 9 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 9; la tabla 0xAFA1)
	ld a,00dh		;aff6   ; IX = el actor con +1 = 0x0D...
	call 08027h		;aff8   ; -> partida L_8027 | ...(partida 0x9429 actor_con_1)
	ret c			;affb   ; no esta: nada
	ld a,00bh		;affc   ; su guion = 0x0B desde el principio
	call guion_desde_cero		;affe
vista_columna_26:		; El jugador quieto y, si la vista esta a la izquierda de la columna 0x26, la vista pedida: columna 0x26
	call jugador_quieto		;b001   ; el jugador quieto
	ld a,(0c321h)		;b004   ; la columna de la izquierda de la pantalla...
	cp 026h		;b007   ; ...0x26 o mas?
	ret nc			;b009   ; si: nada
	ld a,026h		;b00a   ; la vista pedida: columna 0x26 (0xC32A)
	ld (0c32ah),a		;b00c
	ret			;b00f   ; vuelve
sala_orden_13:		; La rutina 13 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 13; la tabla 0xAFA1)
	ld a,00dh		;b010   ; IX = el actor con +1 = 0x0D...
	call 08027h		;b012   ; -> partida L_8027 | ...(partida 0x9429 actor_con_1)
	ret c			;b015   ; no esta: nada
	ld a,00ch		;b016   ; su guion = 0x0C desde el principio
	call guion_desde_cero		;b018
	call vista_columna_26		;b01b   ; y la vista (0xB001)
	ret			;b01e   ; vuelve

; ----------------------------------------------------------------------
; DATOS guion_11: el guion de actor 11 (partida 0x9ADA guion_actor)
;   0xb01f..0xb02f  (16 bytes)
DATA_guion_11:
	defb 000h,080h,000h,003h,082h,000h,003h,083h,000h,001h,00bh,00eh,080h,00ah,006h,0ffh	; b01f  ................

; ----------------------------------------------------------------------
; DATOS guion_12: el guion de actor 12 (partida 0x9ADA guion_actor)
;   0xb02f..0xb03f  (16 bytes)
DATA_guion_12:
	defb 000h,080h,000h,003h,082h,000h,003h,083h,000h,001h,00bh,00fh,080h,00ah,006h,0ffh	; b02f  ................

; ======================================================================
; CODIGO 0xb03f..0xb045  (6 bytes)
; ======================================================================


sala_orden_14:		; La rutina 14 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 14; la tabla 0xAFA1)
	ld hl,0b045h		;b03f   ; el actor de 0xB045...
L_B042:
	jp suelto_de		;b042   ; ...sale (0xB247)

; ----------------------------------------------------------------------
; DATOS dato_B045: lo nombra el codigo de la sala: ld hl,0b045h en 0xB03F
;   0xb045..0xb049  (4 bytes)
DATA_dato_B045:
	defb 016h,034h,002h,00eh	; b045

; ======================================================================
; CODIGO 0xb049..0xb04e  (5 bytes)
; ======================================================================


sala_orden_15:		; La rutina 15 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 15; la tabla 0xAFA1)
	ld hl,0b04eh		;b049   ; el actor de 0xB04E...
	jr $-10		;b04c   ; ...sale (0xB042)

; ----------------------------------------------------------------------
; DATOS dato_B04E: lo nombra el codigo de la sala: ld hl,0b04eh en 0xB049
;   0xb04e..0xb052  (4 bytes)
DATA_dato_B04E:
	defb 016h,034h,002h,00fh	; b04e

; ----------------------------------------------------------------------
; DATOS guion_14: el guion de actor 14 (partida 0x9ADA guion_actor)
;   0xb052..0xb05d  (11 bytes)
DATA_guion_14:
	defb 000h,084h,080h,081h,000h,003h,083h,003h,01fh,08eh,0ffh	; b052  ...........

; ----------------------------------------------------------------------
; DATOS guion_15: el guion de actor 15 (partida 0x9ADA guion_actor)
;   0xb05d..0xb069  (12 bytes)
DATA_guion_15:
	defb 000h,084h,084h,084h,080h,081h,000h,003h,003h,040h,08eh,0ffh	; b05d  .........@..

; ----------------------------------------------------------------------
; DATOS guion_13: el guion de actor 13 (partida 0x9ADA guion_actor)
;   0xb069..0xb071  (8 bytes)
DATA_guion_13:
	defb 001h,00ah,005h,080h,082h,081h,009h,002h	; b069  ........

; ======================================================================
; CODIGO 0xb071..0xb090  (31 bytes)
; ======================================================================


sala_orden_12:		; La rutina 12 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 12; la tabla 0xAFA1)
	ld hl,0b090h		;b071   ; el actor de 0xB090 sale...
	call suelto_de		;b074   ; ...(0xB247)
	call jugador_quieto		;b077   ; el jugador quieto
	ld a,(0c321h)		;b07a   ; la columna de la izquierda de la pantalla:
	cp 041h		;b07d   ; 0x41 o mas?
	jr nc,L_B087		;b07f   ; si: 0xB087
	ld a,041h		;b081   ; la vista pedida: columna 0x41
	ld (0c32ah),a		;b083
	ret			;b086   ; vuelve
L_B087:
	cp 053h		;b087   ; menos de 0x53?
	ret c			;b089   ; si: nada
	ld a,053h		;b08a   ; la vista pedida: columna 0x53
	ld (0c32ah),a		;b08c
	ret			;b08f   ; vuelve

; ----------------------------------------------------------------------
; DATOS dato_B090: lo nombra el codigo de la sala: ld hl,0b090h en 0xB071
;   0xb090..0xb094  (4 bytes)
DATA_dato_B090:
	defb 01ah,05ah,002h,010h	; b090

; ----------------------------------------------------------------------
; DATOS guion_16: el guion de actor 16 (partida 0x9ADA guion_actor)
;   0xb094..0xb09c  (8 bytes)
DATA_guion_16:
	defb 000h,080h,000h,007h,004h,010h,08eh,0ffh	; b094  ........

; ======================================================================
; CODIGO 0xb09c..0xb0a8  (12 bytes)
; ======================================================================


sala_orden_6:		; La rutina 6 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 6; la tabla 0xAFA1)
	ld hl,0b0ach		;b09c   ; los actores de 0xB0AC...
	call suelto_de		;b09f   ; ...(0xB247)
	ld hl,0b0a8h		;b0a2   ; ...y 0xB0A8
	jp suelto_de		;b0a5

; ----------------------------------------------------------------------
; DATOS dato_B0A8: lo nombra el codigo de la sala: ld hl,0b0a8h en 0xB0A2
;   0xb0a8..0xb0ac  (4 bytes)
DATA_dato_B0A8:
	defb 034h,07ah,00eh,006h	; b0a8

; ----------------------------------------------------------------------
; DATOS dato_B0AC: lo nombra el codigo de la sala: ld hl,0b0ach en 0xB09C
;   0xb0ac..0xb0b0  (4 bytes)
DATA_dato_B0AC:
	defb 036h,07bh,008h,006h	; b0ac

; ======================================================================
; CODIGO 0xb0b0..0xb0ba  (10 bytes)
; ======================================================================


sala_orden_7:		; La rutina 7 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 7; la tabla 0xAFA1)
	ld a,008h		;b0b0   ; se van los actores con +1 = 8...
	call se_van_todos		;b0b2   ; ...(0xB26F)
	ld a,00eh		;b0b5   ; ...y los de +1 = 0x0E
	jp se_van_todos		;b0b7

; ----------------------------------------------------------------------
; DATOS guion_6: el guion de actor 6 (partida 0x9ADA guion_actor)
;   0xb0ba..0xb0be  (4 bytes)
DATA_guion_6:
	defb 000h,080h,080h,0fdh	; b0ba

; ======================================================================
; CODIGO 0xb0be..0xb0e5  (39 bytes)
; ======================================================================


sala_orden_10:		; La rutina 10 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 10; la tabla 0xAFA1)
	ld a,00eh		;b0be   ; IX = el actor con +1 = 0x0E...
	call 08027h		;b0c0   ; -> partida L_8027 | ...(partida 0x9429 actor_con_1)
	ret c			;b0c3   ; no esta: nada
	ld a,007h		;b0c4   ; su guion = 7
	call guion_desde_cero		;b0c6
	ld a,008h		;b0c9   ; IX = el actor con +1 = 8...
	call 08027h		;b0cb   ; -> partida L_8027
	ret c			;b0ce   ; no esta: nada
	ld a,012h		;b0cf   ; su guion = 0x12
	call guion_desde_cero		;b0d1
	ld a,008h		;b0d4   ; el jugador con el guion 8
	call jugador_guion		;b0d6
	ld a,(0c320h)		;b0d9   ; la fila de lo alto de la pantalla...
	cp 033h		;b0dc   ; ...antes de la 0x33?
	ret c			;b0de   ; si: nada mas
	ld a,033h		;b0df   ; la vista pedida: fila 0x33
	ld (0c329h),a		;b0e1
	ret			;b0e4   ; vuelve

; ----------------------------------------------------------------------
; DATOS guion_18: el guion de actor 18 (partida 0x9ADA guion_actor)
;   0xb0e5..0xb0ef  (10 bytes)
DATA_guion_18:
	defb 000h,080h,000h,005h,000h,001h,084h,000h,001h,0ffh	; b0e5  ..........

; ----------------------------------------------------------------------
; DATOS guion_7: el guion de actor 7 (partida 0x9ADA guion_actor)
;   0xb0ef..0xb10b  (28 bytes)
DATA_guion_7:
	defb 000h,080h,000h,005h,000h,004h,00fh,009h,080h,000h,005h,00fh,009h,080h,000h,002h	; b0ef  ................
	defb 00ch,08bh,00fh,009h,080h,000h,002h,00fh,0cah,004h,035h,0ffh	; b0ff  ..........5.

; ----------------------------------------------------------------------
; DATOS guion_8: el guion de actor 8 (partida 0x9ADA guion_actor)
;   0xb10b..0xb122  (23 bytes)
DATA_guion_8:
	defb 000h,084h,004h,005h,000h,005h,083h,083h,084h,084h,000h,001h,086h,080h,000h,002h	; b10b  ................
	defb 004h,031h,000h,005h,004h,005h,0ffh	; b11b

; ======================================================================
; CODIGO 0xb122..0xb138  (22 bytes)
; ======================================================================


sala_orden_11:		; La rutina 11 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 11; la tabla 0xAFA1)
	ld hl,0b13ch		;b122   ; la salida de 0xB13C...
	call 00218h		;b125   ; -> motor L_0218 | ...pedida (motor 0x0218 -> partida 0x98B6 salida_guion)
	ld hl,0c51dh		;b128   ; el jugador...
	set 6,(hl)		;b12b   ; ...no se ve (bit 6 de +1D)
	ld a,00ah		;b12d   ; con el guion 0x0A
	call jugador_guion		;b12f
	ld hl,0b138h		;b132   ; y el actor de 0xB138 sale
	jp suelto_de		;b135

; ----------------------------------------------------------------------
; DATOS dato_B138: lo nombra el codigo de la sala: ld hl,0b138h en 0xB132
;   0xb138..0xb13c  (4 bytes)
DATA_dato_B138:
	defb 025h,07ah,00eh,009h	; b138

; ----------------------------------------------------------------------
; DATOS dato_B13C: lo nombra el codigo de la sala: ld hl,0b13ch; se lo pasa a
;   0x0218 (motor -> partida 0x98B6 salida_guion): una salida pedida por la
;   sala, a 0xC208 en 0xB122
;   0xb13c..0xb144  (8 bytes)
DATA_dato_B13C:
	defb 0ffh,0ffh,037h,07bh,000h,004h,032h,0ffh	; b13c  ..7{..2.

; ----------------------------------------------------------------------
; DATOS guion_9: el guion de actor 9 (partida 0x9ADA guion_actor)
;   0xb144..0xb163  (31 bytes)
DATA_guion_9:
	defb 000h,00fh,02dh,080h,001h,003h,00ch,085h,001h,00bh,000h,002h,00fh,0e5h,080h,000h	; b144  ..-.............
	defb 002h,000h,003h,00fh,0f7h,080h,000h,002h,00bh,010h,080h,00fh,0f7h,080h,0feh	; b154  ...............

; ----------------------------------------------------------------------
; DATOS guion_10: el guion de actor 10 (partida 0x9ADA guion_actor)
;   0xb163..0xb182  (31 bytes)
DATA_guion_10:
	defb 000h,080h,000h,00fh,000h,006h,085h,080h,000h,002h,000h,003h,000h,01fh,003h,002h	; b163  ................
	defb 001h,002h,002h,003h,001h,006h,080h,001h,001h,00ch,074h,00ah,002h,080h,0ffh	; b173  ..........t....

; ======================================================================
; CODIGO 0xb182..0xb188  (6 bytes)
; ======================================================================


sala_orden_16:		; La rutina 16 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 16; la tabla 0xAFA1)
	ld hl,0b188h		;b182   ; el actor de 0xB188...
	jp suelto_de		;b185   ; ...sale

; ----------------------------------------------------------------------
; DATOS dato_B188: lo nombra el codigo de la sala: ld hl,0b188h en 0xB182
;   0xb188..0xb18c  (4 bytes)
DATA_dato_B188:
	defb 037h,07ah,008h,011h	; b188

; ----------------------------------------------------------------------
; DATOS guion_17: el guion de actor 17 (partida 0x9ADA guion_actor)
;   0xb18c..0xb19a  (14 bytes)
DATA_guion_17:
	defb 000h,080h,001h,004h,080h,00ch,074h,00ah,001h,001h,002h,002h,020h,0ffh	; b18c  ......t..... .

; ======================================================================
; CODIGO 0xb19a..0xb1ac  (18 bytes)
; ======================================================================


sala_orden_17:		; La rutina 17 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 17; la tabla 0xAFA1)
	ld a,008h		;b19a   ; IX = el actor con +1 = 8...
	call 08027h		;b19c   ; -> partida L_8027 | ...(partida 0x9429 actor_con_1)
	ret c			;b19f   ; no esta: nada
	ld (ix+000h),002h		;b1a0   ; su tipo = 2
	ld a,014h		;b1a4   ; su guion = 0x14
	call guion_desde_cero		;b1a6
	jp jugador_quieto		;b1a9   ; y el jugador quieto

; ----------------------------------------------------------------------
; DATOS guion_20: el guion de actor 20 (partida 0x9ADA guion_actor)
;   0xb1ac..0xb1b4  (8 bytes)
DATA_guion_20:
	defb 002h,080h,00ah,003h,002h,003h,08eh,0ffh	; b1ac  ........

; ----------------------------------------------------------------------
; DATOS guion_19: el guion de actor 19 (partida 0x9ADA guion_actor)
;   0xb1b4..0xb1b7  (3 bytes)
DATA_guion_19:
	defb 000h,080h,0feh	; b1b4

; ======================================================================
; CODIGO 0xb1b7..0xb1bd  (6 bytes)
; ======================================================================


sala_orden_2:		; La rutina 2 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 2; la tabla 0xAFA1)
	ld hl,0b1bdh		;b1b7   ; el actor de 0xB1BD...
	jp suelto_de		;b1ba   ; ...sale

; ----------------------------------------------------------------------
; DATOS dato_B1BD: lo nombra el codigo de la sala: ld hl,0b1bdh en 0xB1B7
;   0xb1bd..0xb1c1  (4 bytes)
DATA_dato_B1BD:
	defb 042h,004h,001h,001h	; b1bd

; ----------------------------------------------------------------------
; DATOS guion_1: el guion de actor 1 (partida 0x9ADA guion_actor)
;   0xb1c1..0xb1c8  (7 bytes)
DATA_guion_1:
	defb 000h,080h,00ch,0a9h,000h,005h,0ffh	; b1c1

; ======================================================================
; CODIGO 0xb1c8..0xb1d3  (11 bytes)
; ======================================================================


sala_orden_5:		; La rutina 5 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 5; la tabla 0xAFA1)
	ld a,000h		;b1c8   ; IX = el actor con +1 = 0...
	call 08027h		;b1ca   ; -> partida L_8027 | ...(partida 0x9429 actor_con_1)
	ret c			;b1cd   ; no esta: nada
	ld a,002h		;b1ce   ; el jugador con el guion 2
	jp jugador_guion		;b1d0

; ----------------------------------------------------------------------
; DATOS guion_2: el guion de actor 2 (partida 0x9ADA guion_actor)
;   0xb1d3..0xb1e5  (18 bytes)
DATA_guion_2:
	defb 001h,082h,080h,00bh,002h,080h,002h,001h,086h,080h,00bh,003h,000h,00eh,00bh,001h	; b1d3  ................
	defb 080h,0ffh	; b1e3

; ======================================================================
; CODIGO 0xb1e5..0xb1eb  (6 bytes)
; ======================================================================


sala_orden_1:		; La rutina 1 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 1; la tabla 0xAFA1)
	ld hl,0b1ebh		;b1e5   ; la salida de 0xB1EB...
	jp 00218h		;b1e8   ; -> motor L_0218 | ...pedida

; ----------------------------------------------------------------------
; DATOS dato_B1EB: lo nombra el codigo de la sala: ld hl,0b1ebh; se lo pasa a
;   0x0218 (motor -> partida 0x98B6 salida_guion): una salida pedida por la
;   sala, a 0xC208 en 0xB1E5
;   0xb1eb..0xb1ed  (2 bytes)
DATA_dato_B1EB:
	defb 003h,019h	; b1eb

; ======================================================================
; CODIGO 0xb1ed..0xb1f8  (11 bytes)
; ======================================================================


sala_orden_3:		; La rutina 3 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 3; la tabla 0xAFA1)
	ld a,000h		;b1ed   ; IX = el actor con +1 = 0...
	call 08027h		;b1ef   ; -> partida L_8027 | ...(partida 0x9429 actor_con_1)
	ret c			;b1f2   ; no esta: nada
	ld a,003h		;b1f3   ; su guion = 3
	jp guion_desde_cero		;b1f5

; ----------------------------------------------------------------------
; DATOS guion_3: el guion de actor 3 (partida 0x9ADA guion_actor)
;   0xb1f8..0xb1ff  (7 bytes)
DATA_guion_3:
	defb 001h,080h,00ch,08ah,001h,00ah,0ffh	; b1f8

; ======================================================================
; CODIGO 0xb1ff..0xb20a  (11 bytes)
; ======================================================================


sala_orden_4:		; La rutina 4 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 4; la tabla 0xAFA1)
	ld a,016h		;b1ff   ; el jugador con el guion 0x16
	call jugador_guion		;b201
sala_orden_19:		; La rutina 19 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 19; la tabla 0xAFA1)
	ld hl,0b20ah		;b204   ; el actor de 0xB20A...
	jp suelto_de		;b207   ; ...sale

; ----------------------------------------------------------------------
; DATOS dato_B20A: lo nombra el codigo de la sala: ld hl,0b20ah en 0xB204
;   0xb20a..0xb20e  (4 bytes)
DATA_dato_B20A:
	defb 04ch,002h,000h,004h	; b20a

; ----------------------------------------------------------------------
; DATOS guion_4: el guion de actor 4 (partida 0x9ADA guion_actor)
;   0xb20e..0xb217  (9 bytes)
DATA_guion_4:
	defb 001h,084h,00ch,084h,004h,00ah,000h,001h,0fdh	; b20e  .........

; ----------------------------------------------------------------------
; DATOS guion_22: el guion de actor 22 (partida 0x9ADA guion_actor)
;   0xb217..0xb21d  (6 bytes)
DATA_guion_22:
	defb 001h,087h,000h,009h,088h,0ffh	; b217

; ======================================================================
; CODIGO 0xb21d..0xb22d  (16 bytes)
; ======================================================================


sala_orden_0:		; La rutina 0 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 0; la tabla 0xAFA1)
	ld hl,0b22dh		;b21d   ; la salida de 0xB22D...
	call 00218h		;b220   ; -> motor L_0218 | ...pedida
	ld hl,0c51dh		;b223   ; el jugador...
	set 6,(hl)		;b226   ; ...no se ve (bit 6 de +1D)
	ld a,005h		;b228   ; con el guion 5
	jp jugador_guion		;b22a

; ----------------------------------------------------------------------
; DATOS dato_B22D: lo nombra el codigo de la sala: ld hl,0b22dh; se lo pasa a
;   0x0218 (motor -> partida 0x98B6 salida_guion): una salida pedida por la
;   sala, a 0xC208 en 0xB21D
;   0xb22d..0xb22f  (2 bytes)
DATA_dato_B22D:
	defb 000h,0ffh	; b22d

; ----------------------------------------------------------------------
; DATOS guion_5: el guion de actor 5 (partida 0x9ADA guion_actor)
;   0xb22f..0xb247  (24 bytes)
DATA_guion_5:
	defb 001h,084h,00bh,013h,000h,006h,004h,005h,083h,083h,00bh,002h,085h,080h,003h,003h	; b22f  ................
	defb 081h,000h,001h,00bh,003h,000h,009h,0ffh	; b23f  ........

; ======================================================================
; CODIGO 0xb247..0xb254  (13 bytes)
; ======================================================================


suelto_de:		; El actor suelto de HL: sus 4 primeros bytes a 0xB254 (los 3 de detras son fijos) y sale (motor 0x022A -> partida 0x9016 actor_suelto)
	ld de,0b254h		;b247   ; a 0xB254...
	push de			;b24a
	ld bc,00004h		;b24b   ; ...4 bytes
	ldir		;b24e
	pop hl			;b250   ; HL = 0xB254
	jp 0022ah		;b251   ; -> motor L_022A | sale

; ----------------------------------------------------------------------
; DATOS dato_B254: lo nombra el codigo de la sala: ld de,0b254h en 0xB247
;   0xb254..0xb25b  (7 bytes)
DATA_dato_B254:
	defb 000h,000h,000h,000h,002h,0ffh,0ffh	; b254

; ======================================================================
; CODIGO 0xb25b..0xb327  (204 bytes)
; ======================================================================


jugador_quieto:		; El jugador con el guion 0xFE (quieto) desde el principio
	ld a,0feh		;b25b   ; 0xFE
jugador_guion:		; El jugador (0xC500) con el guion A desde el principio
	ld ix,0c500h		;b25d   ; el jugador
guion_desde_cero:		; +2 = A, el guion del actor IX, desde el principio: +3, +0E y +5 a 0
	ld (ix+002h),a		;b261   ; el guion
	xor a			;b264   ; 0:
	ld (ix+003h),a		;b265   ; la orden,
	ld (ix+00eh),a		;b268   ; la espera
	ld (ix+005h),a		;b26b   ; y las repeticiones
	ret			;b26e   ; vuelve
se_van_todos:		; Cada actor con +1 = A se va: tipo 0 y un hueco mas (0xC337)
	push af			;b26f   ; se guarda A
	call 08027h		;b270   ; -> partida L_8027 | IX = un actor con +1 = A (partida 0x9429 actor_con_1)
	pop bc			;b273   ; B = A
	ret c			;b274   ; no hay mas: vuelve
	ld a,b			;b275   ; A
	ld (ix+000h),000h		;b276   ; tipo 0: se va
	ld hl,0c337h		;b27a   ; un hueco mas...
	inc (hl)			;b27d   ; ...(0xC337)
	jr se_van_todos		;b27e   ; otro
sala_gancho:		; La rutina de la sala (0xAE14): con A = 0 e IX = un actor, acarreo si se pinta en la tabla de bloques (partida 0x84AB); con A = 1, por cada bloque del actor (HL = fila y columna dentro, 0x84EB/0x84F4); y en el area 15 (0x8B9D)
	call cuenta_c26c		;b280   ; aqui no mira A ni IX: la cuenta 0xC26C (0xB2A3)...
	call decorados_quita		;b283   ; ...quita los decorados (0xB28A)...
	call decorados_saca		;b286   ; ...y los vuelve a sacar en su paso (0xB2B6)
	ret			;b289   ; vuelve
decorados_quita:		; Se van los actores con +1 = 0x12, 0x0C, 0x0F, 0x10 y 0x11 (0xB26F)
	ld a,012h		;b28a   ; 0x12
	call se_van_todos		;b28c
	ld a,00ch		;b28f   ; 0x0C
	call se_van_todos		;b291
	ld a,00fh		;b294   ; 0x0F
	call se_van_todos		;b296
	ld a,010h		;b299   ; 0x10
	call se_van_todos		;b29b
	ld a,011h		;b29e   ; 0x11
	jp se_van_todos		;b2a0
cuenta_c26c:		; Si 0xC26C no es 0 y 0xC26A es 0: 0xC26C + 1, de 1 a 3 y vuelta a 0
	ld hl,0c26ch		;b2a3   ; 0xC26C...
	ld a,(hl)			;b2a6
	and a			;b2a7   ; ...0?
	ret z			;b2a8   ; si: nada
	ld a,(0c26ah)		;b2a9   ; 0xC26A...
	and a			;b2ac   ; ...no es 0?
	ret nz			;b2ad   ; si: nada
	inc (hl)			;b2ae   ; + 1
	ld a,(hl)			;b2af
	cp 004h		;b2b0   ; 4?
	ret c			;b2b2   ; no: ya esta
	ld (hl),000h		;b2b3   ; si: 0
	ret			;b2b5   ; vuelve
decorados_saca:		; Los tres grupos de decorados en su paso: 6 desde (0x46, 0x35) con el paso de 0xC269 (0xB35D, tabla 0xB3AD), 6 desde (0x20, 0x32) con el de 0xC26A (0xB34A) y 9 desde (0x1A, 0x0D) con el de 0xC26B (0xB374, tabla 0xB3C5)
	call paso_c269		;b2b6   ; HL = el paso de 0xC269
	ld de,04635h		;b2b9   ; desde (0x46, 0x35)...
	ld bc,0060fh		;b2bc   ; ...6 actores, el numero 0x0F
	call decorados_grupo		;b2bf
	call paso_c26a		;b2c2   ; HL = el paso de 0xC26A
	ld de,02032h		;b2c5   ; desde (0x20, 0x32)...
	ld bc,00610h		;b2c8   ; ...6 actores, el numero 0x10
	call decorados_cuenta		;b2cb   ; con la cuenta 0xC26C (0xB2D9)
	call paso_c26b		;b2ce   ; HL = el paso de 0xC26B
	ld de,01a0dh		;b2d1   ; desde (0x1A, 0x0D)...
	ld bc,00911h		;b2d4   ; ...9 actores, el numero 0x11
	jr decorados_grupo		;b2d7
decorados_cuenta:		; Con 0xC26C entre 1 y 3, A = 0xC26C (el actor que toca va aparte, 0xB32E); si no, 0xFF
	ld a,(0c26ch)		;b2d9   ; 0xC26C...
	and a			;b2dc
	jr z,decorados_grupo		;b2dd   ; ...0: 0xFF
	cp 004h		;b2df   ; 4 o mas?
	jr nc,decorados_grupo		;b2e1   ; si: 0xFF
	jr L_B2E7		;b2e3   ; si no, A = 0xC26C
decorados_grupo:		; B actores desde la esquina DE (D columna, E fila): cada byte de HL da su sitio (bits 0-4 columna, 5-7 fila); el numero C; el que cae en A (cuenta hacia atras con B) va con 0xB32E; si se ve (0xB38C), sale (0xB31A)
	ld a,0ffh		;b2e5   ; sin ninguno aparte
L_B2E7:
	push af			;b2e7   ; se guardan
	push bc			;b2e8
	push de			;b2e9
	cp b			;b2ea   ; es el que va aparte?
	call z,decorado_aparte		;b2eb   ; si: 0xB32E
	ld a,c			;b2ee   ; el numero
	push af			;b2ef
	ld a,(hl)			;b2f0   ; el byte del sitio:
	rra			;b2f1   ; los bits 5-7...
	rra			;b2f2
	rra			;b2f3
	rra			;b2f4
	rra			;b2f5
	and 007h		;b2f6
	ld c,a			;b2f8   ; ...C = la fila
	ld a,(hl)			;b2f9   ; los bits 0-4...
	and 01fh		;b2fa
	ld b,a			;b2fc   ; ...B = la columna
	pop af			;b2fd   ; el numero
	inc hl			;b2fe   ; el siguiente
	push hl			;b2ff
	push af			;b300
	ld a,b			;b301   ; la columna...
	add a,d			;b302   ; ...+ D
	ld h,a			;b303   ; H = la columna
	ld a,c			;b304   ; la fila...
	add a,e			;b305   ; ...+ E
	ld l,a			;b306   ; L = la fila
	pop af			;b307
	ld c,a			;b308   ; C = el numero
	push hl			;b309
	push bc			;b30a
	call se_ve		;b30b   ; se ve? (0xB38C)
	pop bc			;b30e
	pop hl			;b30f
	call nc,decorado_sale		;b310   ; si: sale (0xB31A)
	pop hl			;b313   ; se recuperan
	pop de			;b314
	pop bc			;b315
	pop af			;b316
	djnz L_B2E7		;b317   ; otro
	ret			;b319   ; vuelve
decorado_sale:		; El actor suelto de 0xB327 con el sitio HL y el numero C sale (motor 0x022A -> partida 0x9016 actor_suelto)
	ld (0b327h),hl		;b31a   ; el sitio
	ld a,c			;b31d   ; el numero...
	ld (0b329h),a		;b31e   ; ...en su byte 2
	ld hl,0b327h		;b321   ; sale
	jp 0022ah		;b324   ; -> motor L_022A

; ----------------------------------------------------------------------
; DATOS dato_B327: lo nombra el codigo de la sala: ld (0b327h),hl; se lo pasa
;   a 0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes
;   en 0xB31A
;   0xb327..0xb329  (2 bytes)
DATA_dato_B327:
	defb 000h,000h	; b327

; ----------------------------------------------------------------------
; DATOS dato_B329: lo nombra el codigo de la sala: ld (0b329h),a en 0xB31E
;   0xb329..0xb32e  (5 bytes)
DATA_dato_B329:
	defb 000h,000h,000h,0ffh,0ffh	; b329

; ======================================================================
; CODIGO 0xb32e..0xb3ad  (127 bytes)
; ======================================================================


decorado_aparte:		; El que va aparte: una fila arriba y numero 0x0C; con 0xC26C = 3, numero 0x12 (si 0xC26A es 0 o 6 o mas; con 0, ademas 0xC312 = 0x13)
	dec e			;b32e   ; una fila arriba
	ld c,00ch		;b32f   ; numero 0x0C
	ld a,(0c26ch)		;b331   ; 0xC26C...
	cp 003h		;b334   ; ...es 3?
	ret nz			;b336   ; no: ya esta
	ld a,(0c26ah)		;b337   ; 0xC26A...
	and a			;b33a   ; ...0?
	jr z,L_B342		;b33b   ; si: 0xB342
	cp 006h		;b33d   ; 6 o mas?
	jr nc,L_B347		;b33f   ; si: numero 0x12
	ret			;b341   ; vuelve
L_B342:
	ld a,013h		;b342   ; 0xC312 = 0x13 (motor 0x315D guion_pendientes)
	ld (0c312h),a		;b344
L_B347:
	ld c,012h		;b347   ; numero 0x12
	ret			;b349   ; vuelve
paso_c26a:		; HL = el paso del segundo grupo: 0xC26A cuenta de 0 a 7 y el paso es 3 - la cuenta / 2 (filas de 6 bytes de 0xB3AD)
	ld hl,0c26ah		;b34a   ; la cuenta 0xC26A...
	ld a,(hl)			;b34d
	inc (hl)			;b34e   ; ...+ 1
	cp 007h		;b34f   ; menos de 7?
	jr c,L_B355		;b351   ; si: sigue
	ld (hl),000h		;b353   ; si no, a 0
L_B355:
	srl a		;b355   ; / 2
	sub 003h		;b357   ; 3 - eso
	neg		;b359
	jr fila_6		;b35b   ; la fila de la tabla
paso_c269:		; HL = el paso del primer grupo: 0xC269 cuenta de 0 a 3 (filas de 6 bytes de 0xB3AD)
	ld hl,0c269h		;b35d   ; la cuenta 0xC269...
	ld a,(hl)			;b360
	inc (hl)			;b361   ; ...+ 1
	cp 003h		;b362   ; menos de 3?
	jr c,fila_6		;b364   ; si: sigue
	ld (hl),000h		;b366   ; si no, a 0
fila_6:		; HL = 0xB3AD + A x 6
	ld b,a			;b368
	add a,a			;b369   ; x 6
	add a,b			;b36a
	add a,a			;b36b
	ld e,a			;b36c
	ld d,000h		;b36d
	ld hl,0b3adh		;b36f   ; + 0xB3AD
	add hl,de			;b372
	ret			;b373   ; vuelve
paso_c26b:		; HL = el paso del tercer grupo: 0xC26B cuenta de 0 a 4, filas de 9 bytes de 0xB3C5
	ld hl,0c26bh		;b374   ; la cuenta 0xC26B...
	ld a,(hl)			;b377
	inc (hl)			;b378   ; ...+ 1
	cp 004h		;b379   ; menos de 4?
	jr c,L_B37F		;b37b   ; si: sigue
	ld (hl),000h		;b37d   ; si no, a 0
L_B37F:
	ld b,a			;b37f   ; x 9
	add a,a			;b380
	add a,a			;b381
	add a,a			;b382
	add a,b			;b383
	ld e,a			;b384
	ld d,000h		;b385
	ld hl,0b3c5h		;b387   ; + 0xB3C5
	add hl,de			;b38a
	ret			;b38b   ; vuelve
se_ve:		; Sin acarreo si el sitio HL (columna, fila) cae en la vista (0xC320/0xC321) ampliada 5 bloques: 0x28 columnas por 0x1C filas
	ld de,(0c320h)		;b38c   ; la vista
	ld b,005h		;b390   ; 5 bloques...
	call resta_b		;b392   ; ...menos por cada lado
	ld bc,0281ch		;b395   ; 0x28 x 0x1C
	call dentro		;b398   ; dentro? (0xB39E)
	ccf			;b39b   ; al reves: sin acarreo si se ve
	ret c			;b39c
	ret			;b39d   ; vuelve
dentro:		; Acarreo si H - D < B y L - E < C
	ld a,h			;b39e   ; la columna...
	sub d			;b39f   ; ...- la de la vista
	cp b			;b3a0   ; menos de B?
	ret nc			;b3a1   ; no: fuera
	ld a,l			;b3a2   ; la fila...
	sub e			;b3a3   ; ...- la de la vista
	cp c			;b3a4   ; menos de C?
	ret			;b3a5   ; vuelve
resta_b:		; D y E menos B
	ld a,e			;b3a6   ; E...
	sub b			;b3a7
	ld e,a			;b3a8   ; ...- B
	ld a,d			;b3a9   ; D...
	sub b			;b3aa
	ld d,a			;b3ab   ; ...- B
	ret			;b3ac   ; vuelve

; ----------------------------------------------------------------------
; DATOS dato_B3AD: lo nombra el codigo de la sala: ld hl,0b3adh en 0xB36F
;   0xb3ad..0xb3c5  (24 bytes)
DATA_dato_B3AD:
	defb 003h,007h,06ah,0c7h,0c3h,060h,004h,008h,08ah,0c6h,0c2h,040h,005h,029h,0a9h,0c5h	; b3ad  ..j..`.....@.)..
	defb 0a1h,021h,006h,04ah,0c8h,0c4h,080h,002h	; b3bd  .!.J....

; ----------------------------------------------------------------------
; DATOS dato_B3C5: lo nombra el codigo de la sala: ld hl,0b3c5h en 0xB387
;   0xb3c5..0xb3f2  (45 bytes)
DATA_dato_B3C5:
	defb 004h,049h,0cch,0b1h,010h,00bh,089h,0c4h,060h,005h,069h,0cdh,092h,00fh,02ah,0a8h	; b3c5  .I......`.i...*.
	defb 0c3h,040h,006h,089h,0ceh,072h,00eh,049h,0c7h,0c2h,021h,007h,0aah,0cfh,052h,00dh	; b3d5  .@...r.I..!...R.
	defb 069h,0c6h,0a1h,002h,028h,0cbh,0d0h,031h,00ch,069h,0c5h,080h,003h	; b3e5  i...(..1.i...

; ----------------------------------------------------------------------
; DATOS cambio_3_lista: la lista de cuadros del cambio 3 (partida 0x975A);
;   tambien cambio_6_lista
;   0xb3f2..0xb3f5  (3 bytes)
DATA_cambio_3_lista:
	defb 001h,001h,001h	; b3f2

; ----------------------------------------------------------------------
; DATOS cambio_4_lista: la lista de cuadros del cambio 4 (partida 0x975A);
;   tambien cambio_5_lista
;   0xb3f5..0xb3f8  (3 bytes)
DATA_cambio_4_lista:
	defb 001h,001h,000h	; b3f5

; ----------------------------------------------------------------------
; DATOS cambio_1_lista: la lista de cuadros del cambio 1 (partida 0x975A)
;   0xb3f8..0xb3fc  (4 bytes)
DATA_cambio_1_lista:
	defb 002h,005h,001h,002h	; b3f8

; ----------------------------------------------------------------------
; DATOS cambio_2_lista: la lista de cuadros del cambio 2 (partida 0x975A)
;   0xb3fc..0xb400  (4 bytes)
DATA_cambio_2_lista:
	defb 002h,005h,001h,000h	; b3fc

; ----------------------------------------------------------------------
; DATOS actores: la lista de actores (partida 0x9460 entrada_n): 12 bytes,
;   0xFF separa las partes; 0xB400-0xB7FF va en la partida guardada (partidas
;   0xD12B); 512 bytes = 42 x 12 + 8 (00 00 00 00 00 00 00 00)
;   0xb400..0xb600  (512 bytes)
DATA_actores:
	defb 002h,016h,034h,00dh,0ffh,080h,0ffh,080h,00dh,002h,0ffh,0ffh,002h,011h,055h,008h	; b400  ..4...........U.
	defb 0ffh,080h,0ffh,080h,013h,003h,062h,003h,000h,046h,00eh,007h,042h,049h,00dh,010h	; b410  ......b..F..BI..
	defb 000h,000h,05fh,002h,000h,03eh,00bh,004h,037h,044h,009h,00fh,000h,000h,05fh,001h	; b420  .._..>..7D...._.
	defb 000h,028h,011h,005h,023h,02ch,00fh,016h,000h,000h,05fh,006h,000h,01ch,00ch,006h	; b430  .(..#,...._.....
	defb 015h,020h,009h,010h,000h,000h,05fh,00ah,000h,00ah,00fh,009h,007h,00fh,008h,016h	; b440  . ...._.........
	defb 000h,000h,05fh,011h,000h,007h,028h,009h,004h,018h,024h,030h,000h,000h,05fh,00dh	; b450  .._...(...$0.._.
	defb 000h,01ah,020h,007h,017h,01ch,01bh,024h,000h,000h,05fh,00ch,000h,00dh,03ch,004h	; b460  .. ....$.._...<.
	defb 008h,012h,034h,044h,000h,000h,05fh,00eh,000h,02ch,02eh,004h,02ah,030h,027h,032h	; b470  ..4D.._..,..*0'2
	defb 000h,000h,05fh,007h,000h,018h,04ch,006h,015h,01ch,047h,054h,000h,000h,05fh,00fh	; b480  .._...L...GT.._.
	defb 000h,00ah,061h,005h,007h,00eh,05dh,066h,000h,000h,05fh,00bh,000h,012h,06dh,004h	; b490  ..a...]f.._...m.
	defb 00dh,018h,068h,072h,000h,000h,05fh,010h,000h,028h,04ch,006h,026h,02bh,047h,053h	; b4a0  ..hr.._..(L.&+GS
	defb 000h,000h,05fh,008h,000h,038h,041h,005h,034h,03dh,03eh,045h,000h,000h,05fh,004h	; b4b0  .._..8A.4=>E.._.
	defb 000h,040h,03ch,006h,03ch,044h,036h,044h,000h,000h,05fh,000h,000h,042h,04ch,007h	; b4c0  .@<.<D6D.._..BL.
	defb 040h,044h,047h,052h,000h,000h,05fh,003h,000h,028h,06ch,005h,027h,02ch,065h,071h	; b4d0  @DGR.._..(l.',eq
	defb 000h,000h,05fh,009h,000h,036h,061h,009h,032h,03ch,05fh,068h,000h,000h,05fh,005h	; b4e0  .._..6a.2<_h.._.
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4f0  ................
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
