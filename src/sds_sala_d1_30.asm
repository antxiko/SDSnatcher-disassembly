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
;   uno) del cambio 1 (partida 0x9733, 0x9746); tambien cambio_2_datos
;   0xaee6..0xaf1a  (52 bytes)
DATA_cambio_1_datos:
	defb 002h,004h,0c9h,0c9h,0c9h,0c9h,0d8h,0d9h,0dah,0dbh,0c9h,0c5h,0c6h,0c9h,0d8h,0c7h	; aee6  ................
	defb 0c8h,0dbh,0c9h,001h,001h,0c9h,0d8h,02eh,02fh,0dbh,0c5h,001h,001h,0c6h,0c3h,02eh	; aef6  ......../.......
	defb 02fh,0c4h,001h,001h,001h,001h,02eh,02eh,02eh,030h,002h,002h,0a4h,0a4h,0a3h,0a3h	; af06  /........0......
	defb 027h,027h,047h,047h	; af16

; ----------------------------------------------------------------------
; DATOS cambio_3_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 3 (partida 0x9733, 0x9746); tambien cambio_4_datos
;   0xaf1a..0xaf2c  (18 bytes)
DATA_cambio_3_datos:
	defb 002h,004h,01eh,01fh,020h,021h,090h,091h,092h,093h,02ah,02ah,02ah,02ah,02ah,02ah	; af1a  .... !....******
	defb 02ah,02ah	; af2a

; ----------------------------------------------------------------------
; DATOS cambio_5_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 5 (partida 0x9733, 0x9746); tambien cambio_6_datos;
;   tambien cambio_7_datos; tambien cambio_8_datos
;   0xaf2c..0xaf36  (10 bytes)
DATA_cambio_5_datos:
	defb 002h,002h,085h,085h,06fh,06fh,022h,022h,038h,040h	; af2c  ....oo""8@

; ----------------------------------------------------------------------
; DATOS cambio_9_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 9 (partida 0x9733, 0x9746); tambien cambio_10_datos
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
; DATOS dato_AF70: lo nombra el codigo de la sala: ld hl,0af70h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xAFF9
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


sala_orden_0:		; La rutina 0 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 0; la tabla 0xAF77)
	ld a,00eh		;af95   ; el margen de columnas de la vista = 0x0E...
	ld (0c1d3h),a		;af97   ; ...(0xC1D3)
	ld hl,0afb7h		;af9a   ; la salida de 0xAFB7...
	call 00218h		;af9d   ; -> motor L_0218 | ...pedida (motor 0x0218 -> partida 0x98B6 salida_guion)
	ld a,001h		;afa0   ; el jugador con el guion 1
	call jugador_guion		;afa2
	ld a,040h		;afa5   ; el jugador no se ve (+1D = 0x40)
	ld (0c51dh),a		;afa7
	ld hl,0afbfh		;afaa   ; los actores sueltos de 0xAFBF...
	call 0022ah		;afad   ; -> motor L_022A | ...(motor 0x022A -> partida 0x9016 actor_suelto)
	ld hl,0afc6h		;afb0   ; ...y 0xAFC6
	call 0022ah		;afb3   ; -> motor L_022A
	ret			;afb6   ; vuelve

; ----------------------------------------------------------------------
; DATOS dato_AFB7: lo nombra el codigo de la sala: ld hl,0afb7h; se lo pasa a
;   0x0218 (motor -> partida 0x98B6 salida_guion): una salida pedida por la
;   sala, a 0xC208 en 0xAF9A
;   0xafb7..0xafbf  (8 bytes)
DATA_dato_AFB7:
	defb 0ffh,0ffh,010h,050h,002h,003h,002h,032h	; afb7  ...P...2

; ----------------------------------------------------------------------
; DATOS dato_AFBF: lo nombra el codigo de la sala: ld hl,0afbfh; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xAFAA
;   0xafbf..0xafc6  (7 bytes)
DATA_dato_AFBF:
	defb 00fh,04dh,080h,002h,000h,0ffh,000h	; afbf

; ----------------------------------------------------------------------
; DATOS dato_AFC6: lo nombra el codigo de la sala: ld hl,0afc6h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xAFB0
;   0xafc6..0xafcd  (7 bytes)
DATA_dato_AFC6:
	defb 00eh,04eh,004h,003h,000h,0ffh,000h	; afc6

; ======================================================================
; CODIGO 0xafcd..0xafea  (29 bytes)
; ======================================================================


sala_orden_1:		; La rutina 1 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 1; la tabla 0xAF77)
	ld hl,0afeah		;afcd   ; la salida de 0xAFEA...
	call 00218h		;afd0   ; -> motor L_0218 | ...pedida
	ld a,010h		;afd3   ; el jugador con el guion 0x10
	call jugador_guion		;afd5
	ld hl,0aff2h		;afd8   ; el actor suelto de 0xAFF2...
	call 0022ah		;afdb   ; -> motor L_022A | ...sale
	ld a,017h		;afde   ; la salida de la rutina 9 del juego (0xC231/0xC232: partida 0xA305) = (0x17...
	ld (0c231h),a		;afe0
	ld a,005h		;afe3   ; ...0x05)
	ld (0c232h),a		;afe5
	jr $+57		;afe8   ; y los actores de 0xB035 y 0xB03C (0xB021)

; ----------------------------------------------------------------------
; DATOS dato_AFEA: lo nombra el codigo de la sala: ld hl,0afeah; se lo pasa a
;   0x0218 (motor -> partida 0x98B6 salida_guion): una salida pedida por la
;   sala, a 0xC208 en 0xAFCD
;   0xafea..0xaff2  (8 bytes)
DATA_dato_AFEA:
	defb 0ffh,0ffh,007h,02eh,000h,002h,002h,020h	; afea  .......

; ----------------------------------------------------------------------
; DATOS dato_AFF2: lo nombra el codigo de la sala: ld hl,0aff2h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xAFD8
;   0xaff2..0xaff9  (7 bytes)
DATA_dato_AFF2:
	defb 010h,035h,002h,00dh,000h,0ffh,000h	; aff2

; ======================================================================
; CODIGO 0xaff9..0xb02e  (53 bytes)
; ======================================================================


sala_orden_2:		; La rutina 2 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 2; la tabla 0xAF77)
	ld hl,0af70h		;aff9   ; el actor suelto de 0xAF70...
	jp 0022ah		;affc   ; -> motor L_022A | ...sale
sala_orden_3:		; La rutina 3 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 3; la tabla 0xAF77)
	ld a,003h		;afff   ; IX = el actor con +1 = 3...
	call 08027h		;b001   ; -> partida L_8027 | ...(partida 0x9429 actor_con_1)
	ret c			;b004   ; no esta: nada
	ld a,013h		;b005   ; su guion = 0x13 desde el principio
	call guion_desde_cero		;b007
	ld a,00ch		;b00a   ; la salida de la rutina 9 del juego = (0x0C...
	ld (0c231h),a		;b00c
	ld a,00ch		;b00f   ; ...0x0C)
	ld (0c232h),a		;b011
	ret			;b014   ; vuelve
sala_orden_4:		; La rutina 4 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 4; la tabla 0xAF77)
	ret			;b015   ; nada: la rutina esta vacia
sala_orden_5:		; La rutina 5 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 5; la tabla 0xAF77)
	ld a,009h		;b016   ; el jugador con el guion 9
	call jugador_guion		;b018
	ld hl,0b02eh		;b01b   ; los actores sueltos de 0xB02E...
	call 0022ah		;b01e   ; -> motor L_022A | ...(motor 0x022A)
sala_orden_14:		; La rutina 14 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 14; la tabla 0xAF77)
	ld hl,0b035h		;b021   ; ...0xB035...
	call 0022ah		;b024   ; -> motor L_022A
	ld hl,0b03ch		;b027   ; ...y 0xB03C
	call 0022ah		;b02a   ; -> motor L_022A
	ret			;b02d   ; vuelve

; ----------------------------------------------------------------------
; DATOS dato_B02E: lo nombra el codigo de la sala: ld hl,0b02eh; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB01B
;   0xb02e..0xb035  (7 bytes)
DATA_dato_B02E:
	defb 010h,035h,007h,00ah,000h,0ffh,000h	; b02e

; ----------------------------------------------------------------------
; DATOS dato_B035: lo nombra el codigo de la sala: ld hl,0b035h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB021
;   0xb035..0xb03c  (7 bytes)
DATA_dato_B035:
	defb 00fh,035h,081h,00bh,000h,0ffh,000h	; b035

; ----------------------------------------------------------------------
; DATOS dato_B03C: lo nombra el codigo de la sala: ld hl,0b03ch; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB027
;   0xb03c..0xb043  (7 bytes)
DATA_dato_B03C:
	defb 00fh,034h,080h,00ch,000h,0ffh,000h	; b03c

; ======================================================================
; CODIGO 0xb043..0xb061  (30 bytes)
; ======================================================================


sala_orden_6:		; La rutina 6 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 6; la tabla 0xAF77)
	ld hl,0b061h		;b043   ; los actores de 0xB061...
	call 08057h		;b046   ; -> partida entrada_8057 | ...junto al jugador (partida 0xA316 suelto_junto)
	ld hl,0b065h		;b049   ; ...y 0xB065
	call 08057h		;b04c   ; -> partida entrada_8057
	ld a,00eh		;b04f   ; y el jugador con el guion 0x0E
	jr jugador_guion		;b051
jugador_guion:		; El jugador (0xC500) con el guion A desde el principio: +3, +0E y +5 a 0
	ld (0c502h),a		;b053   ; el guion
	xor a			;b056   ; 0:
	ld (0c503h),a		;b057   ; la orden,
	ld (0c50eh),a		;b05a   ; la espera
	ld (0c505h),a		;b05d   ; y las repeticiones
	ret			;b060   ; vuelve

; ----------------------------------------------------------------------
; DATOS dato_B061: lo nombra el codigo de la sala: ld hl,0b061h; se lo pasa a
;   0x8057 (partida 0xA316 suelto_junto): un actor suelto junto al jugador en
;   0xB043
;   0xb061..0xb065  (4 bytes)
DATA_dato_B061:
	defb 000h,000h,081h,00fh	; b061

; ----------------------------------------------------------------------
; DATOS dato_B065: lo nombra el codigo de la sala: ld hl,0b065h; se lo pasa a
;   0x8057 (partida 0xA316 suelto_junto): un actor suelto junto al jugador en
;   0xB049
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
; DATOS guion_10: el guion de actor 10 (partida 0x9ADA guion_actor); tambien
;   guion_13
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


sala_orden_7:		; La rutina 7 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 7; la tabla 0xAF77)
	ld a,004h		;b10e   ; el jugador con el guion 4
	jp jugador_guion		;b110
sala_orden_8:		; La rutina 8 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 8; la tabla 0xAF77)
	ld a,004h		;b113   ; el cambio 4 del mapa, pendiente...
	ld (0c311h),a		;b115   ; ...(0xC311: motor 0x315D)
	ld hl,0c51dh		;b118   ; el jugador...
	set 6,(hl)		;b11b   ; ...no se ve (bit 6 de +1D)
	ld a,005h		;b11d   ; con el guion 5
	jp jugador_guion		;b11f
sala_orden_9:		; La rutina 9 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 9; la tabla 0xAF77)
	ld hl,0b128h		;b122   ; el actor de 0xB128...
	jp 08057h		;b125   ; -> partida entrada_8057 | ...junto al jugador (partida 0xA316 suelto_junto)

; ----------------------------------------------------------------------
; DATOS dato_B128: lo nombra el codigo de la sala: ld hl,0b128h; se lo pasa a
;   0x8057 (partida 0xA316 suelto_junto): un actor suelto junto al jugador en
;   0xB122
;   0xb128..0xb12c  (4 bytes)
DATA_dato_B128:
	defb 000h,0ffh,080h,006h	; b128

; ======================================================================
; CODIGO 0xb12c..0xb132  (6 bytes)
; ======================================================================


sala_orden_10:		; La rutina 10 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 10; la tabla 0xAF77)
	ld hl,0b132h		;b12c   ; el actor de 0xB132...
	jp 08057h		;b12f   ; -> partida entrada_8057 | ...junto al jugador

; ----------------------------------------------------------------------
; DATOS dato_B132: lo nombra el codigo de la sala: ld hl,0b132h; se lo pasa a
;   0x8057 (partida 0xA316 suelto_junto): un actor suelto junto al jugador en
;   0xB12C
;   0xb132..0xb136  (4 bytes)
DATA_dato_B132:
	defb 0feh,01fh,080h,007h	; b132

; ======================================================================
; CODIGO 0xb136..0xb13c  (6 bytes)
; ======================================================================


sala_orden_11:		; La rutina 11 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 11; la tabla 0xAF77)
	ld hl,0b13ch		;b136   ; el actor de 0xB13C...
	jp 08057h		;b139   ; -> partida entrada_8057 | ...junto al jugador

; ----------------------------------------------------------------------
; DATOS dato_B13C: lo nombra el codigo de la sala: ld hl,0b13ch; se lo pasa a
;   0x8057 (partida 0xA316 suelto_junto): un actor suelto junto al jugador en
;   0xB136
;   0xb13c..0xb140  (4 bytes)
DATA_dato_B13C:
	defb 0ffh,000h,081h,008h	; b13c

; ======================================================================
; CODIGO 0xb140..0xb146  (6 bytes)
; ======================================================================


sala_orden_12:		; La rutina 12 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 12; la tabla 0xAF77)
	ld hl,0b146h		;b140   ; el actor de 0xB146...
	jp 08057h		;b143   ; -> partida entrada_8057 | ...junto al jugador

; ----------------------------------------------------------------------
; DATOS dato_B146: lo nombra el codigo de la sala: ld hl,0b146h; se lo pasa a
;   0x8057 (partida 0xA316 suelto_junto): un actor suelto junto al jugador en
;   0xB140
;   0xb146..0xb14a  (4 bytes)
DATA_dato_B146:
	defb 0feh,000h,081h,008h	; b146

; ======================================================================
; CODIGO 0xb14a..0xb150  (6 bytes)
; ======================================================================


sala_orden_13:		; La rutina 13 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 13; la tabla 0xAF77)
	ld hl,0b150h		;b14a   ; el actor de 0xB150...
	jp 08057h		;b14d   ; -> partida entrada_8057 | ...junto al jugador

; ----------------------------------------------------------------------
; DATOS dato_B150: lo nombra el codigo de la sala: ld hl,0b150h; se lo pasa a
;   0x8057 (partida 0xA316 suelto_junto): un actor suelto junto al jugador en
;   0xB14A
;   0xb150..0xb154  (4 bytes)
DATA_dato_B150:
	defb 0feh,000h,007h,011h	; b150

; ======================================================================
; CODIGO 0xb154..0xb162  (14 bytes)
; ======================================================================


guion_desde_cero:		; +2 = A, el guion del actor IX, desde el principio: +3, +0E y +5 a 0
	ld (ix+002h),a		;b154   ; el guion
	xor a			;b157   ; 0:
	ld (ix+003h),a		;b158   ; la orden,
	ld (ix+00eh),a		;b15b   ; la espera
	ld (ix+005h),a		;b15e   ; y las repeticiones
	ret			;b161   ; vuelve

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


sala_gancho:		; La rutina de la sala (0xAE14): con A = 0 e IX = un actor, acarreo si se pinta en la tabla de bloques (partida 0x84AB); con A = 1, por cada bloque del actor (HL = fila y columna dentro, 0x84EB/0x84F4); y en el area 15 (0x8B9D)
	ret			;b1b0   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS cambio_4_lista: la lista de cuadros del cambio 4 (partida 0x975A);
;   tambien cambio_5_lista; tambien cambio_7_lista
;   0xb1b1..0xb1b4  (3 bytes)
DATA_cambio_4_lista:
	defb 001h,001h,001h	; b1b1

; ----------------------------------------------------------------------
; DATOS cambio_3_lista: la lista de cuadros del cambio 3 (partida 0x975A);
;   tambien cambio_6_lista; tambien cambio_8_lista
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
