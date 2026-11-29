; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d2_3A (se ejecuta en 0xAE00)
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
	defb 02ch,0aeh,000h,0b4h,0e8h,0b0h,0ach,0aeh,0fdh,0aeh,0e9h,0b0h,068h,0b1h,000h,000h	; ae00  ,...........h...
	defb 002h,0b2h,058h,0aeh,002h,0b2h,040h,0aeh	; ae10  ..X...@.

; ----------------------------------------------------------------------
; DATOS modos: los modos de las partes: 5 bytes por modo (partida 0x99E0
;   parte_modo, lista fija 0xAE18); 20 bytes = 4 x 5
;   0xae18..0xae2c  (20 bytes)
DATA_modos:
	defb 009h,02ch,039h,000h,005h,00ah,02fh,050h,000h,046h,016h,02fh,050h,000h,080h,015h	; ae18  .,9.../P.F./P...
	defb 02fh,050h,000h,046h	; ae28

; ----------------------------------------------------------------------
; DATOS partes: las partes de la sala: modo y limites (partida 0x99B4
;   parte_prepara); 20 bytes = 4 x 5
;   0xae2c..0xae40  (20 bytes)
DATA_partes:
	defb 000h,0ffh,042h,0ffh,066h,002h,041h,054h,000h,01fh,001h,041h,054h,020h,03fh,003h	; ae2c  ..B.f.AT...AT ?.
	defb 041h,054h,040h,05fh	; ae3c

; ----------------------------------------------------------------------
; DATOS paletas: las paletas de las partes: 8 bytes por parte (partida 0x9A59
;   parte_paleta); 24 bytes = 3 x 8
;   0xae40..0xae58  (24 bytes)
DATA_paletas:
	defb 022h,002h,063h,005h,007h,003h,031h,001h,022h,002h,007h,002h,053h,005h,021h,004h	; ae40  ".c...1."...S.!.
	defb 022h,002h,007h,002h,053h,005h,050h,002h	; ae50  "...S.P.

; ----------------------------------------------------------------------
; DATOS clases: las clases de actor: 6 bytes (partida 0x8FB7 clase); 84 bytes
;   = 14 x 6
;   0xae58..0xaeac  (84 bytes)
DATA_clases:
	defb 022h,020h,000h,004h,023h,000h,022h,040h,000h,004h,022h,000h,022h,060h,000h,004h	; ae58  " ..#."@.."."`..
	defb 023h,000h,023h,080h,000h,006h,081h,080h,022h,098h,000h,006h,081h,000h,023h,080h	; ae68  #.#.....".....#.
	defb 000h,006h,000h,080h,022h,098h,000h,006h,000h,000h,022h,098h,000h,006h,081h,000h	; ae78  ....".....".....
	defb 022h,020h,000h,004h,023h,001h,022h,040h,000h,004h,023h,000h,022h,060h,000h,004h	; ae88  " ..#."@..#."`..
	defb 023h,000h,022h,080h,000h,004h,023h,000h,022h,0a0h,000h,004h,023h,000h,023h,03bh	; ae98  #."...#."...#.#.
	defb 001h,004h,023h,000h	; aea8

; ----------------------------------------------------------------------
; DATOS salidas: las salidas: 10 bytes cada una hasta 0xFF (partida 0x8B00
;   salidas_mira); 81 bytes = 8 x 10 + 0xFF (el final)
;   0xaeac..0xaefd  (81 bytes)
DATA_salidas:
	defb 000h,0ffh,03dh,023h,001h,002h,000h,005h,030h,014h,003h,0ffh,004h,03bh,001h,002h	; aeac  ..=#....0.......
	defb 000h,002h,000h,02dh,004h,0ffh,032h,05ah,001h,002h,000h,002h,028h,0ffh,001h,0ffh	; aebc  ...-..2Z....(...
	defb 051h,00fh,001h,002h,001h,000h,042h,001h,002h,0ffh,053h,023h,001h,002h,002h,000h	; aecc  Q.....B...S#....
	defb 042h,021h,006h,0ffh,047h,03eh,002h,001h,002h,003h,042h,021h,005h,0ffh,047h,048h	; aedc  B!..G>....B!..GH
	defb 002h,001h,003h,001h,042h,041h,000h,007h,005h,05ah,001h,002h,000h,002h,000h,04ch	; aeec  ....BA...Z.....L
	defb 0ffh	; aefc

; ----------------------------------------------------------------------
; DATOS cambios: los cambios del mapa por numero: 6 bytes (partida 0x96F1
;   cambio_entrada); 120 bytes = 20 x 6
;   0xaefd..0xaf75  (120 bytes)
DATA_cambios:
	defb 05ah,031h,003h,0b2h,093h,0afh,05ah,031h,006h,0b2h,093h,0afh,023h,052h,003h,0b2h	; aefd  Z1....Z1....#R..
	defb 09dh,0afh,023h,052h,006h,0b2h,09dh,0afh,026h,045h,011h,0b2h,0a7h,0afh,026h,045h	; af0d  ..#R....&E....&E
	defb 016h,0b2h,0a7h,0afh,026h,045h,011h,0b2h,0a7h,0afh,026h,045h,016h,0b2h,0a7h,0afh	; af1d  ....&E....&E....
	defb 03dh,044h,011h,0b2h,0d1h,0afh,03dh,044h,016h,0b2h,0d1h,0afh,04fh,049h,009h,0b2h	; af2d  =D....=D....OI..
	defb 07fh,0afh,04fh,049h,00dh,0b2h,07fh,0afh,04fh,049h,009h,0b2h,07fh,0afh,04fh,049h	; af3d  ..OI....OI....OI
	defb 00dh,0b2h,07fh,0afh,05ah,004h,003h,0b2h,075h,0afh,05ah,004h,006h,0b2h,075h,0afh	; af4d  ....Z...u.Z...u.
	defb 04ch,04dh,0fbh,0afh,002h,0b0h,04ch,04dh,006h,0b2h,0b8h,0b0h,033h,04bh,006h,0b2h	; af5d  LM....LM....3K..
	defb 0deh,0b0h,033h,04bh,003h,0b2h,0deh,0b0h	; af6d  ..3K....

; ----------------------------------------------------------------------
; DATOS cambio_15_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 15 (partida 0x9733, 0x9746); tambien cambio_16_datos
;   0xaf75..0xaf7f  (10 bytes)
DATA_cambio_15_datos:
	defb 002h,002h,0e0h,0e0h,0e1h,0e1h,025h,025h,02fh,02ch	; af75  ......%%/,

; ----------------------------------------------------------------------
; DATOS cambio_11_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 11 (partida 0x9733, 0x9746); tambien cambio_12_datos;
;   tambien cambio_13_datos; tambien cambio_14_datos
;   0xaf7f..0xaf93  (20 bytes)
DATA_cambio_11_datos:
	defb 003h,002h,02dh,02eh,0eah,0ebh,0ech,0edh,02eh,033h,0ebh,031h,0edh,035h,033h,033h	; af7f  ..-......3.1.533
	defb 033h,031h,033h,035h	; af8f

; ----------------------------------------------------------------------
; DATOS cambio_1_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 1 (partida 0x9733, 0x9746); tambien cambio_2_datos
;   0xaf93..0xaf9d  (10 bytes)
DATA_cambio_1_datos:
	defb 002h,002h,084h,084h,083h,083h,025h,025h,02fh,02ch	; af93  ......%%/,

; ----------------------------------------------------------------------
; DATOS cambio_3_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 3 (partida 0x9733, 0x9746); tambien cambio_4_datos
;   0xaf9d..0xafa7  (10 bytes)
DATA_cambio_3_datos:
	defb 002h,002h,00ch,00dh,08eh,08fh,033h,033h,033h,031h	; af9d  ......3331

; ----------------------------------------------------------------------
; DATOS cambio_5_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 5 (partida 0x9733, 0x9746); tambien cambio_6_datos;
;   tambien cambio_7_datos; tambien cambio_8_datos
;   0xafa7..0xafd1  (42 bytes)
DATA_cambio_5_datos:
	defb 005h,002h,031h,0f6h,031h,0c7h,031h,0c8h,031h,0c9h,031h,050h,031h,0f6h,031h,0f7h	; afa7  ..1.1.1.1.1P1.1.
	defb 031h,0f8h,031h,0f9h,035h,050h,031h,0fah,031h,0fbh,031h,0f8h,035h,0f9h,033h,050h	; afb7  1.1.5P1.1.1.5.3P
	defb 031h,0fbh,031h,0fbh,035h,0f8h,033h,033h,033h,023h	; afc7  1.1.5.333#

; ----------------------------------------------------------------------
; DATOS cambio_9_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 9 (partida 0x9733, 0x9746); tambien cambio_10_datos
;   0xafd1..0xaffb  (42 bytes)
DATA_cambio_9_datos:
	defb 005h,002h,0b8h,0f6h,0bah,0c7h,031h,0c8h,031h,0c9h,031h,050h,0b8h,0f6h,0bah,0f7h	; afd1  ......1.1.1P....
	defb 031h,0f8h,031h,0f9h,035h,050h,0b8h,0fah,0bah,0fbh,031h,0f8h,035h,0f9h,033h,050h	; afe1  1.1.5P....1.5.3P
	defb 0b8h,0fbh,0bah,0fbh,035h,0f8h,033h,033h,033h,023h	; aff1  ....5.333#

; ----------------------------------------------------------------------
; DATOS cambio_17_lista: la lista de cuadros del cambio 17 (partida 0x975A); 2
;   cuadros y el 0 final
;   0xaffb..0xaffe  (3 bytes)
DATA_cambio_17_lista:
	defb 005h,004h,000h	; affb

; ----------------------------------------------------------------------
; DATOS listas_AFFE: el principio de una lista de cuadros de la biblioteca: el
;   cambio de esta sala apunta a su cola, en 0xB002
;   0xaffe..0xb002  (4 bytes)
DATA_listas_AFFE:
	defb 001h,002h,003h,004h	; affe

; ----------------------------------------------------------------------
; DATOS cambio_17_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 17 (partida 0x9733, 0x9746)
;   0xb002..0xb0b8  (182 bytes)
DATA_cambio_17_datos:
	defb 004h,009h,033h,033h,033h,033h,033h,033h,033h,033h,033h,00eh,00fh,033h,033h,033h	; b002  ..333333333..333
	defb 033h,008h,009h,033h,010h,011h,033h,033h,033h,037h,00ah,00bh,033h,08ch,08dh,033h	; b012  3..3..3337..3..3
	defb 033h,033h,038h,08ah,08bh,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,079h	; b022  338..3333333333y
	defb 07ah,033h,033h,033h,033h,06fh,070h,033h,07bh,07eh,033h,033h,033h,037h,071h,072h	; b032  z3333op3{~3337qr
	defb 033h,08ch,08dh,033h,033h,033h,038h,08ah,08bh,033h,033h,033h,033h,033h,033h,033h	; b042  3..3338..3333333
	defb 033h,033h,033h,002h,079h,07ah,033h,033h,033h,06fh,070h,033h,004h,081h,082h,033h	; b052  333.yz333op3...3
	defb 033h,037h,071h,072h,033h,08ch,08dh,083h,033h,033h,038h,08ah,08bh,033h,033h,033h	; b062  37qr3...338..333
	defb 084h,085h,033h,033h,033h,033h,033h,002h,033h,086h,087h,033h,06fh,070h,003h,033h	; b072  ..33333.3..3op.3
	defb 004h,005h,088h,089h,033h,073h,074h,007h,033h,08ch,08dh,033h,033h,033h,038h,08ah	; b082  ....3st.3..3338.
	defb 08bh,033h,033h,033h,084h,085h,033h,033h,033h,033h,033h,002h,033h,086h,087h,075h	; b092  .333..33333.3..u
	defb 076h,033h,003h,033h,004h,005h,088h,089h,077h,078h,006h,007h,033h,08ch,08dh,033h	; b0a2  v3.3....wx..3..3
	defb 033h,033h,038h,08ah,08bh,033h	; b0b2

; ----------------------------------------------------------------------
; DATOS cambio_18_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 18 (partida 0x9733, 0x9746)
;   0xb0b8..0xb0de  (38 bytes)
DATA_cambio_18_datos:
	defb 004h,009h,033h,033h,033h,033h,033h,033h,033h,033h,033h,002h,033h,033h,033h,033h	; b0b8  ..333333333.3333
	defb 033h,033h,003h,033h,004h,005h,033h,033h,033h,037h,006h,007h,033h,08ch,08dh,033h	; b0c8  33.3..3337..3..3
	defb 033h,033h,038h,08ah,08bh,033h	; b0d8

; ----------------------------------------------------------------------
; DATOS cambio_19_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 19 (partida 0x9733, 0x9746); tambien cambio_20_datos
;   0xb0de..0xb0e8  (10 bytes)
DATA_cambio_19_datos:
	defb 002h,002h,013h,014h,060h,061h,01fh,020h,062h,063h	; b0de  ....`a. bc

; ----------------------------------------------------------------------
; DATOS cambios_fijos: los cambios del mapa que siempre corren: cuantos y 6
;   bytes cada uno (partida 0xA473); 1 bytes = 0 x 6 + 1 (00)
;   0xb0e8..0xb0e9  (1 bytes)
DATA_cambios_fijos:
	defb 000h	; b0e8

; ----------------------------------------------------------------------
; DATOS zonas: las zonas: 6 bytes (sonido, ?, fila, columna, alto, ancho;
;   partida 0x8A6B zonas_mira); 127 bytes = 21 x 6 + 0xFF (el final)
;   0xb0e9..0xb168  (127 bytes)
DATA_zonas:
	defb 028h,000h,017h,015h,001h,002h,028h,001h,016h,017h,001h,002h,029h,000h,034h,05ch	; b0e9  (.....(.....).4\
	defb 001h,002h,029h,005h,046h,031h,001h,002h,029h,006h,046h,03ch,001h,002h,029h,007h	; b0f9  ..).F1..).F<..).
	defb 04bh,033h,001h,002h,029h,008h,047h,03ch,002h,002h,029h,008h,047h,049h,002h,002h	; b109  K3..).G<..).GI..
	defb 02ch,000h,04ch,04fh,001h,002h,045h,000h,033h,05ah,001h,002h,045h,001h,052h,023h	; b119  ,.LO..E.3Z..E.R#
	defb 001h,002h,045h,002h,048h,025h,002h,002h,045h,003h,048h,028h,002h,002h,045h,004h	; b129  ..E.H%..E.H(..E.
	defb 049h,04fh,001h,002h,045h,005h,006h,05ah,001h,002h,052h,000h,03ch,020h,001h,002h	; b139  IO..E..Z..R.< ..
	defb 053h,000h,04ch,00fh,001h,002h,053h,001h,004h,03bh,001h,002h,053h,002h,051h,00fh	; b149  S.L...S.....S.Q.
	defb 001h,002h,053h,003h,050h,00fh,001h,002h,053h,004h,005h,03bh,001h,002h,0ffh	; b159  ..S.P...S......

; ----------------------------------------------------------------------
; DATOS guiones: la lista de guiones: la palabra 0 es la tabla de rutinas, las
;   demas los guiones de actor (partida 0x9AC6 guion_llama, 0x9ADA
;   guion_actor)
;   0xb168..0xb172  (10 bytes)
DATA_guiones:
	defb 072h,0b1h,096h,0b1h,09fh,0b1h,0beh,0b1h,0cah,0b1h	; b168  r.........

; ----------------------------------------------------------------------
; DATOS rutinas: la tabla de rutinas de la sala (primera palabra de la lista
;   de guiones)
;   0xb172..0xb180  (14 bytes)
DATA_rutinas:
	defb 088h,0b1h,087h,0b1h,0aah,0b1h,0aah,0b1h,0d7h,0b1h,0abh,0b1h,0e7h,0b1h	; b172  ..............

; ----------------------------------------------------------------------
; DATOS dato_B180: lo nombra el codigo de la sala: ld hl,0b180h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB188
;   0xb180..0xb187  (7 bytes)
DATA_dato_B180:
	defb 047h,044h,00bh,001h,003h,0ffh,000h	; b180

; ======================================================================
; CODIGO 0xb187..0xb196  (15 bytes)
; ======================================================================


sala_orden_1:		; La rutina 1 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 1; la tabla 0xB172)
	ret			;b187   ; nada: la rutina esta vacia
sala_orden_0:		; La rutina 0 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 0; la tabla 0xB172)
	ld hl,0b180h		;b188   ; el actor suelto de 0xB180...
	call 0022ah		;b18b   ; -> motor L_022A | ...sale (motor 0x022A -> partida 0x9016 actor_suelto)
	ld a,002h		;b18e   ; y el jugador...
	ld ix,0c500h		;b190
	jr $+96		;b194   ; ...con el guion 2 desde el principio (0xB1F4)

; ----------------------------------------------------------------------
; DATOS guion_1: el guion de actor 1 (partida 0x9ADA guion_actor)
;   0xb196..0xb19f  (9 bytes)
DATA_guion_1:
	defb 001h,083h,003h,00ah,081h,080h,001h,002h,0fdh	; b196  .........

; ----------------------------------------------------------------------
; DATOS guion_2: el guion de actor 2 (partida 0x9ADA guion_actor)
;   0xb19f..0xb1aa  (11 bytes)
DATA_guion_2:
	defb 001h,087h,080h,000h,00ah,088h,084h,081h,001h,002h,0fdh	; b19f  ...........

; ======================================================================
; CODIGO 0xb1aa..0xb1be  (20 bytes)
; ======================================================================


sala_orden_2:		; La rutina 2 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 2; la tabla 0xB172)
	ret			;b1aa   ; nada: la rutina esta vacia
sala_orden_5:		; La rutina 5 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 5; la tabla 0xB172)
	ld a,00bh		;b1ab   ; IX = el actor con +1 = 0x0B...
	call 08027h		;b1ad   ; -> partida L_8027 | ...(partida 0x9429 actor_con_1)
	ret c			;b1b0   ; no esta: nada
	ld a,004h		;b1b1   ; su guion = 4 desde el principio
	call guion_desde_cero		;b1b3
	ld a,003h		;b1b6   ; y el jugador...
	ld ix,0c500h		;b1b8
	jr $+56		;b1bc   ; ...con el guion 3

; ----------------------------------------------------------------------
; DATOS guion_3: el guion de actor 3 (partida 0x9ADA guion_actor)
;   0xb1be..0xb1ca  (12 bytes)
DATA_guion_3:
	defb 001h,000h,001h,084h,000h,002h,080h,000h,002h,000h,006h,0ffh	; b1be  ............

; ----------------------------------------------------------------------
; DATOS guion_4: el guion de actor 4 (partida 0x9ADA guion_actor)
;   0xb1ca..0xb1d7  (13 bytes)
DATA_guion_4:
	defb 001h,000h,001h,080h,000h,002h,084h,004h,002h,082h,002h,008h,0ffh	; b1ca  .............

; ======================================================================
; CODIGO 0xb1d7..0xb1ed  (22 bytes)
; ======================================================================


sala_orden_4:		; La rutina 4 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 4; la tabla 0xB172)
	ld a,033h		;b1d7   ; el combate con el enemigo 0x33...
	ld (0c21dh),a		;b1d9   ; 0xC21D combate_enemigo = A (el enemigo del combate (el byte +1F del actor, o la variable 0x2056))
	ld a,0ffh		;b1dc   ; ...sin actor (0xFF)
	ld (0c21ch),a		;b1de   ; 0xC21C combate_actor = A (el actor con el que empieza el combate (0xFF: un combate pedido con la variable 0x2056))
	ld a,001h		;b1e1   ; 0xC1A1 = 1: el combate empieza (estado 8)
	ld (0c1a1h),a		;b1e3   ; 0xC1A1 pausa = A (distinto de 0: pausa (estado 8))
	ret			;b1e6   ; vuelve
sala_orden_6:		; La rutina 6 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 6; la tabla 0xB172)
	ld hl,0b1edh		;b1e7   ; el actor suelto de 0xB1ED...
	jp 0022ah		;b1ea   ; -> motor L_022A | ...sale

; ----------------------------------------------------------------------
; DATOS dato_B1ED: lo nombra el codigo de la sala: ld hl,0b1edh; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB1E7
;   0xb1ed..0xb1f4  (7 bytes)
DATA_dato_B1ED:
	defb 04dh,04eh,082h,000h,000h,000h,000h	; b1ed

; ======================================================================
; CODIGO 0xb1f4..0xb203  (15 bytes)
; ======================================================================


guion_desde_cero:		; +2 = A, el guion del actor IX, desde el principio: +3, +0E y +5 a 0
	ld (ix+002h),a		;b1f4   ; el guion
	xor a			;b1f7   ; 0:
	ld (ix+003h),a		;b1f8   ; la orden,
	ld (ix+00eh),a		;b1fb   ; la espera
	ld (ix+005h),a		;b1fe   ; y las repeticiones
	ret			;b201   ; vuelve
sala_gancho:		; La rutina de la sala (0xAE14): con A = 0 e IX = un actor, acarreo si se pinta en la tabla de bloques (partida 0x84AB); con A = 1, por cada bloque del actor (HL = fila y columna dentro, 0x84EB/0x84F4); y en el area 15 (0x8B9D)
	ret			;b202   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS cambio_1_lista: la lista de cuadros del cambio 1 (partida 0x975A);
;   tambien cambio_3_lista; tambien cambio_15_lista; tambien cambio_20_lista
;   0xb203..0xb206  (3 bytes)
DATA_cambio_1_lista:
	defb 001h,001h,001h	; b203

; ----------------------------------------------------------------------
; DATOS cambio_2_lista: la lista de cuadros del cambio 2 (partida 0x975A);
;   tambien cambio_4_lista; tambien cambio_16_lista; tambien cambio_18_lista;
;   tambien cambio_19_lista
;   0xb206..0xb209  (3 bytes)
DATA_cambio_2_lista:
	defb 001h,001h,000h	; b206

; ----------------------------------------------------------------------
; DATOS cambio_11_lista: la lista de cuadros del cambio 11 (partida 0x975A);
;   tambien cambio_13_lista
;   0xb209..0xb20d  (4 bytes)
DATA_cambio_11_lista:
	defb 002h,005h,001h,002h	; b209

; ----------------------------------------------------------------------
; DATOS cambio_12_lista: la lista de cuadros del cambio 12 (partida 0x975A);
;   tambien cambio_14_lista
;   0xb20d..0xb211  (4 bytes)
DATA_cambio_12_lista:
	defb 002h,005h,001h,000h	; b20d

; ----------------------------------------------------------------------
; DATOS cambio_5_lista: la lista de cuadros del cambio 5 (partida 0x975A);
;   tambien cambio_7_lista; tambien cambio_9_lista
;   0xb211..0xb216  (5 bytes)
DATA_cambio_5_lista:
	defb 003h,005h,001h,002h,003h	; b211

; ----------------------------------------------------------------------
; DATOS cambio_6_lista: la lista de cuadros del cambio 6 (partida 0x975A);
;   tambien cambio_8_lista; tambien cambio_10_lista; 4 cuadros y el 0 final
;   0xb216..0xb21b  (5 bytes)
DATA_cambio_6_lista:
	defb 003h,005h,002h,001h,000h	; b216

; ----------------------------------------------------------------------
; DATOS listas_B21B: 1 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb21b..0xb227  (12 bytes)
DATA_listas_B21B:
	defb 004h,005h,001h,002h,003h,004h,004h,005h,003h,002h,001h,000h	; b21b  ............

; ----------------------------------------------------------------------
; DATOS relleno_B227: ceros hasta 0xB400
;   0xb227..0xb400  (473 bytes)
DATA_relleno_B227:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b227  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b237  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b247  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b257  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b267  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b277  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b287  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b297  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2a7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2b7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2c7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2f7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b307  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b317  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b327  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b337  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b347  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b357  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b367  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b377  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b387  ................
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
;   0xD12B); 1024 bytes = 85 x 12 + 4 (00 00 00 00)
;   0xb400..0xb800  (1024 bytes)
DATA_actores:
	defb 002h,007h,051h,003h,005h,00ch,04fh,054h,007h,051h,037h,000h,002h,007h,056h,004h	; b400  ..Q...OT.Q7...V.
	defb 005h,00ch,053h,05ch,007h,056h,00fh,000h,002h,00ah,047h,003h,008h,010h,044h,04ch	; b410  ..S\.V....G...DL
	defb 00ah,047h,037h,000h,002h,00ah,04eh,004h,005h,010h,04ah,052h,00ah,04eh,00fh,000h	; b420  .G7...N...JR.N..
	defb 002h,00ah,056h,004h,005h,010h,052h,05bh,00ah,056h,00fh,000h,002h,012h,053h,003h	; b430  ..V...R[.V....S.
	defb 00bh,017h,050h,056h,012h,053h,037h,000h,002h,018h,049h,004h,014h,01ch,044h,056h	; b440  ..PV.S7...I...DV
	defb 018h,049h,00fh,000h,002h,018h,058h,004h,014h,01ch,053h,062h,018h,058h,00fh,000h	; b450  .I....X...Sb.X..
	defb 002h,008h,053h,006h,005h,01ch,050h,064h,008h,053h,00fh,000h,002h,00eh,053h,006h	; b460  ..S...Pd.S....S.
	defb 005h,01ch,050h,064h,00eh,053h,00fh,000h,002h,018h,053h,005h,005h,01ch,050h,064h	; b470  ..Pd.S....S...Pd
	defb 018h,053h,037h,000h,000h,039h,00dh,000h,038h,03bh,007h,016h,000h,000h,027h,000h	; b480  .S7..9..8.....'.
	defb 000h,007h,027h,000h,004h,00bh,024h,02ch,000h,000h,027h,001h,000h,03ch,042h,000h	; b490  ..'...$,..'..<B.
	defb 038h,040h,040h,046h,000h,000h,027h,002h,000h,028h,044h,001h,024h,02bh,040h,054h	; b4a0  8@@F..'..(D.$+@T
	defb 000h,000h,027h,003h,000h,049h,023h,008h,044h,04eh,020h,028h,000h,000h,029h,001h	; b4b0  ..'..I#.DN (..).
	defb 000h,049h,02dh,009h,047h,04bh,02ah,032h,000h,000h,029h,002h,000h,04dh,03bh,009h	; b4c0  .I-.GK*2..)..M..
	defb 048h,051h,037h,03dh,000h,000h,029h,003h,000h,04ch,02ch,00ah,04ah,051h,02ah,030h	; b4d0  HQ7=..)..L,.JQ*0
	defb 000h,000h,029h,004h,000h,004h,009h,004h,000h,009h,000h,010h,004h,009h,00fh,000h	; b4e0  ..).............
	defb 000h,008h,01ch,004h,004h,00ch,010h,020h,008h,01ch,00fh,000h,000h,017h,009h,004h	; b4f0  ....... ........
	defb 010h,01ch,000h,00dh,017h,009h,00fh,000h,000h,017h,02ch,004h,012h,01dh,027h,034h	; b500  ..........,...'4
	defb 017h,02ch,00fh,000h,002h,017h,031h,004h,012h,01dh,02fh,038h,017h,031h,00fh,000h	; b510  .,....1.../8.1..
	defb 000h,02ch,018h,004h,027h,030h,013h,020h,02ch,018h,00fh,000h,000h,02ch,030h,004h	; b520  .,..'0. ,....,0.
	defb 027h,030h,02bh,030h,02ch,030h,00fh,000h,000h,008h,013h,006h,000h,00ch,000h,020h	; b530  '0+0,0.........
	defb 008h,013h,00fh,000h,000h,019h,02eh,006h,012h,01ch,027h,038h,019h,02eh,00fh,000h	; b540  ..........'8....
	defb 000h,029h,00fh,006h,027h,02eh,000h,038h,029h,00fh,00fh,000h,000h,029h,020h,006h	; b550  .)..'..8)....) .
	defb 027h,02eh,000h,038h,029h,020h,00fh,000h,000h,00bh,00dh,003h,009h,00fh,00ch,011h	; b560  '..8) ..........
	defb 00bh,00dh,037h,000h,000h,00dh,00eh,003h,00bh,011h,00ch,012h,00dh,00eh,037h,000h	; b570  ..7...........7.
	defb 000h,010h,00dh,003h,00eh,013h,00ch,012h,010h,00dh,037h,000h,002h,01ch,001h,003h	; b580  ..........7.....
	defb 019h,020h,000h,003h,01ch,001h,037h,000h,000h,021h,001h,003h,01ch,024h,000h,003h	; b590  . ....7..!...$..
	defb 021h,001h,037h,000h,000h,024h,001h,003h,021h,028h,000h,003h,024h,001h,037h,000h	; b5a0  !.7..$..!(..$.7.
	defb 000h,01dh,011h,003h,01ch,022h,00ch,014h,01dh,011h,037h,000h,002h,021h,010h,003h	; b5b0  ....."....7..!..
	defb 020h,025h,00ch,014h,021h,010h,037h,000h,000h,024h,011h,003h,022h,028h,00ch,014h	; b5c0   %..!.7..$.."(..
	defb 024h,011h,037h,000h,000h,025h,00fh,003h,024h,028h,00ch,014h,025h,00fh,037h,000h	; b5d0  $.7..%..$(..%.7.
	defb 000h,01eh,01eh,003h,01bh,022h,01dh,024h,01eh,01eh,037h,000h,000h,020h,020h,003h	; b5e0  .....".$..7..  .
	defb 01ch,026h,01dh,024h,020h,020h,037h,000h,002h,023h,021h,003h,020h,028h,01dh,024h	; b5f0  .&.$  7..#!. (.$
	defb 023h,021h,037h,000h,000h,024h,01eh,003h,022h,028h,01dh,024h,024h,01eh,037h,000h	; b600  #!7..$.."(.$$.7.
	defb 002h,01dh,034h,003h,01ch,023h,02fh,038h,01dh,034h,037h,000h,000h,020h,033h,003h	; b610  ..4..#/8.47.. 3.
	defb 01eh,026h,02fh,038h,020h,033h,037h,000h,000h,023h,034h,003h,021h,028h,02fh,038h	; b620  .&/8 37..#4.!(/8
	defb 023h,034h,037h,000h,002h,02fh,014h,003h,02ch,033h,010h,016h,02fh,014h,037h,000h	; b630  #47../..,3../.7.
	defb 000h,031h,013h,003h,02dh,035h,010h,016h,031h,013h,037h,000h,000h,035h,012h,003h	; b640  .1..-5..1.7..5..
	defb 032h,038h,010h,016h,035h,012h,037h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h	; b650  28..5.7.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b660  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b670  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b680  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b690  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b700  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b710  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b720  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b730  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b740  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b750  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b760  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b770  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b780  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b790  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7f0  ................
