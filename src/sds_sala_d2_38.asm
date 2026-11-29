; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d2_38 (se ejecuta en 0xAE00)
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
	defb 01dh,0aeh,000h,0b4h,0d8h,0aeh,05fh,0aeh,092h,0aeh,0bdh,0afh,00dh,0b0h,000h,000h	; ae00  ......_.........
	defb 069h,0b0h,02fh,0aeh,0b9h,0b0h,027h,0aeh	; ae10  i./...'.

; ----------------------------------------------------------------------
; DATOS modos: los modos de las partes: 5 bytes por modo (partida 0x99E0
;   parte_modo, lista fija 0xAE18); 5 bytes = 1 x 5
;   0xae18..0xae1d  (5 bytes)
DATA_modos:
	defb 000h,00ch,067h,000h,00eh	; ae18

; ----------------------------------------------------------------------
; DATOS partes: las partes de la sala: modo y limites (partida 0x99B4
;   parte_prepara); 10 bytes = 2 x 5
;   0xae1d..0xae27  (10 bytes)
DATA_partes:
	defb 000h,0ffh,080h,0ffh,060h,000h,0ffh,012h,05fh,07eh	; ae1d  ....`..._~

; ----------------------------------------------------------------------
; DATOS paletas: las paletas de las partes: 8 bytes por parte (partida 0x9A59
;   parte_paleta); 8 bytes = 1 x 8
;   0xae27..0xae2f  (8 bytes)
DATA_paletas:
	defb 022h,002h,032h,003h,044h,004h,021h,002h	; ae27  ".2.D.!.

; ----------------------------------------------------------------------
; DATOS clases: las clases de actor: 6 bytes (partida 0x8FB7 clase); 48 bytes
;   = 8 x 6
;   0xae2f..0xae5f  (48 bytes)
DATA_clases:
	defb 022h,088h,000h,004h,022h,000h,023h,020h,000h,006h,081h,000h,023h,050h,000h,006h	; ae2f  "...".# ....#P..
	defb 081h,080h,022h,068h,000h,006h,081h,000h,023h,020h,000h,006h,001h,000h,023h,050h	; ae3f  .."h....# ....#P
	defb 000h,006h,001h,080h,022h,068h,000h,006h,001h,000h,022h,088h,000h,002h,000h,000h	; ae4f  ...."h....".....

; ----------------------------------------------------------------------
; DATOS salidas: las salidas: 10 bytes cada una hasta 0xFF (partida 0x8B00
;   salidas_mira); 51 bytes = 5 x 10 + 0xFF (el final)
;   0xae5f..0xae92  (51 bytes)
DATA_salidas:
	defb 010h,018h,000h,002h,001h,002h,000h,002h,0ffh,0ffh,004h,0ffh,010h,04fh,001h,002h	; ae5f  .............O..
	defb 000h,002h,008h,041h,003h,002h,065h,013h,001h,002h,000h,002h,060h,005h,003h,009h	; ae6f  ...A..e.....`...
	defb 065h,05bh,001h,002h,000h,002h,060h,04dh,001h,0ffh,010h,06bh,001h,002h,001h,000h	; ae7f  e[....`M...k....
	defb 000h,060h,0ffh	; ae8f

; ----------------------------------------------------------------------
; DATOS cambios: los cambios del mapa por numero: 6 bytes (partida 0x96F1
;   cambio_entrada); 60 bytes = 10 x 6
;   0xae92..0xaece  (60 bytes)
DATA_cambios:
	defb 001h,00bh,0bah,0b0h,0ceh,0aeh,001h,00bh,0bdh,0b0h,0ceh,0aeh,046h,015h,0bah,0b0h	; ae92  ............F...
	defb 0ceh,0aeh,046h,015h,0bdh,0b0h,0ceh,0aeh,001h,047h,0bah,0b0h,0ceh,0aeh,001h,047h	; aea2  ..F......G.....G
	defb 0bdh,0b0h,0ceh,0aeh,00ah,06ah,0bah,0b0h,0ceh,0aeh,00ah,06ah,0bdh,0b0h,0ceh,0aeh	; aeb2  .....j.....j....
	defb 045h,070h,0bah,0b0h,0ceh,0aeh,045h,070h,0bdh,0b0h,0ceh,0aeh	; aec2  Ep....Ep....

; ----------------------------------------------------------------------
; DATOS cambio_1_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 1 (partida 0x9733, 0x9746); tambien cambio_2_datos;
;   tambien cambio_3_datos; tambien cambio_4_datos; tambien cambio_5_datos;
;   tambien cambio_6_datos; tambien cambio_7_datos; tambien cambio_8_datos;
;   tambien cambio_9_datos; tambien cambio_10_datos
;   0xaece..0xaed8  (10 bytes)
DATA_cambio_1_datos:
	defb 002h,002h,0e4h,0e5h,0e6h,0e7h,0e0h,0e1h,0e2h,0e3h	; aece  ..........

; ----------------------------------------------------------------------
; DATOS cambios_fijos: los cambios del mapa que siempre corren: cuantos y 6
;   bytes cada uno (partida 0xA473); 97 bytes = 16 x 6 + 1 (af)
;   0xaed8..0xaf39  (97 bytes)
DATA_cambios_fijos:
	defb 010h,020h,017h,039h,0afh,086h,0afh,023h,01dh,040h,0afh,0b5h,0afh,04ah,01ch,039h	; aed8  . .9...#.@...J.9
	defb 0afh,086h,0afh,010h,02bh,039h,0afh,086h,0afh,020h,030h,039h,0afh,048h,0afh,03ah	; aee8  ....+9... 09.H.:
	defb 030h,039h,0afh,048h,0afh,04ah,030h,039h,0afh,048h,0afh,03dh,038h,040h,0afh,0b5h	; aef8  09.H.J09.H.=8@..
	defb 0afh,008h,045h,040h,0afh,0b5h,0afh,005h,04eh,039h,0afh,086h,0afh,020h,047h,039h	; af08  ..E@....N9... G9
	defb 0afh,086h,0afh,033h,04eh,040h,0afh,0b5h,0afh,04ah,04eh,039h,0afh,086h,0afh,030h	; af18  ...3N@...JN9...0
	defb 063h,039h,0afh,086h,0afh,011h,06ah,040h,0afh,0b5h,0afh,033h,075h,040h,0afh,0b5h	; af28  c9....j@...3u@..
	defb 0afh	; af38

; ----------------------------------------------------------------------
; DATOS cambio_fijo_1_lista: la lista de cuadros del cambio_fijo 1 (partida
;   0x975A); tambien cambio_fijo_3_lista; tambien cambio_fijo_4_lista; tambien
;   cambio_fijo_5_lista; tambien cambio_fijo_6_lista; tambien
;   cambio_fijo_7_lista; tambien cambio_fijo_10_lista; tambien
;   cambio_fijo_11_lista; tambien cambio_fijo_13_lista; tambien
;   cambio_fijo_14_lista; 2 cuadros y el 0 final
;   0xaf39..0xaf3c  (3 bytes)
DATA_cambio_fijo_1_lista:
	defb 005h,003h,000h	; af39

; ----------------------------------------------------------------------
; DATOS listas_AF3C: el principio de una lista de cuadros de la biblioteca: el
;   cambio de esta sala apunta a su cola, en 0xAF40
;   0xaf3c..0xaf40  (4 bytes)
DATA_listas_AF3C:
	defb 001h,002h,003h,004h	; af3c

; ----------------------------------------------------------------------
; DATOS cambio_fijo_2_lista: la lista de cuadros del cambio_fijo 2 (partida
;   0x975A); tambien cambio_fijo_8_lista; tambien cambio_fijo_9_lista; tambien
;   cambio_fijo_12_lista; tambien cambio_fijo_15_lista; tambien
;   cambio_fijo_16_lista; 2 cuadros y el 0 final
;   0xaf40..0xaf43  (3 bytes)
DATA_cambio_fijo_2_lista:
	defb 006h,004h,000h	; af40

; ----------------------------------------------------------------------
; DATOS listas_AF43: 4 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xaf43..0xaf48  (5 bytes)
DATA_listas_AF43:
	defb 001h,000h,000h,000h,001h	; af43

; ----------------------------------------------------------------------
; DATOS cambio_fijo_5_datos: alto, ancho y los cuadros (alto x ancho bloques
;   cada uno) del cambio_fijo 5 (partida 0x9733, 0x9746); tambien
;   cambio_fijo_6_datos; tambien cambio_fijo_7_datos
;   0xaf48..0xaf86  (62 bytes)
DATA_cambio_fijo_5_datos:
	defb 003h,004h,072h,0efh,0afh,0b0h,0afh,0b0h,0eeh,075h,0eeh,074h,0afh,0b0h,073h,0efh	; af48  ..r......u.t..s.
	defb 0afh,0b0h,0afh,0b0h,0eeh,0eeh,0eeh,075h,0afh,0b0h,074h,0efh,0afh,0b0h,0afh,0b0h	; af58  .......u..t.....
	defb 0eeh,072h,0eeh,0eeh,0afh,0b0h,075h,0efh,0afh,0b0h,0afh,0b0h,0eeh,073h,0eeh,072h	; af68  .r....u......s.r
	defb 0afh,0b0h,0eeh,0efh,0afh,0b0h,0afh,0b0h,0eeh,074h,0eeh,073h,0afh,0b0h	; af78  .........t.s..

; ----------------------------------------------------------------------
; DATOS cambio_fijo_1_datos: alto, ancho y los cuadros (alto x ancho bloques
;   cada uno) del cambio_fijo 1 (partida 0x9733, 0x9746); tambien
;   cambio_fijo_3_datos; tambien cambio_fijo_4_datos; tambien
;   cambio_fijo_10_datos; tambien cambio_fijo_11_datos; tambien
;   cambio_fijo_13_datos; tambien cambio_fijo_14_datos
;   0xaf86..0xafb5  (47 bytes)
DATA_cambio_fijo_1_datos:
	defb 003h,003h,072h,0afh,0b0h,0b0h,0eeh,075h,074h,0afh,0b0h,073h,0afh,0b0h,0b0h,0eeh	; af86  ..r....ut..s....
	defb 0eeh,075h,0afh,0b0h,074h,0afh,0b0h,0b0h,0eeh,072h,0eeh,0afh,0b0h,075h,0afh,0b0h	; af96  .u..t....r...u..
	defb 0b0h,0eeh,073h,072h,0afh,0b0h,0efh,0afh,0b0h,0b0h,0eeh,074h,073h,0afh,0b0h	; afa6  ..sr.......ts..

; ----------------------------------------------------------------------
; DATOS cambio_fijo_2_datos: alto, ancho y los cuadros (alto x ancho bloques
;   cada uno) del cambio_fijo 2 (partida 0x9733, 0x9746); tambien
;   cambio_fijo_8_datos; tambien cambio_fijo_9_datos; tambien
;   cambio_fijo_12_datos; tambien cambio_fijo_15_datos; tambien
;   cambio_fijo_16_datos
;   0xafb5..0xafbd  (8 bytes)
DATA_cambio_fijo_2_datos:
	defb 003h,001h,06ch,06dh,06eh,06fh,070h,071h	; afb5  ..lmnopq

; ----------------------------------------------------------------------
; DATOS zonas: las zonas: 6 bytes (sonido, ?, fila, columna, alto, ancho;
;   partida 0x8A6B zonas_mira); 73 bytes = 12 x 6 + 0xFF (el final)
;   0xafbd..0xb006  (73 bytes)
DATA_zonas:
	defb 01dh,000h,00bh,06dh,001h,002h,01dh,001h,011h,04fh,001h,002h,01dh,002h,00fh,06bh	; afbd  ...m.....O.....k
	defb 001h,002h,01eh,000h,001h,002h,001h,002h,01eh,001h,002h,002h,001h,002h,043h,000h	; afcd  ..............C.
	defb 00dh,001h,001h,002h,043h,001h,017h,046h,001h,002h,043h,002h,049h,001h,001h,002h	; afdd  ....C..F..C.I...
	defb 043h,003h,06ch,00ah,001h,002h,043h,004h,072h,045h,001h,002h,031h,000h,057h,02ch	; afed  C.l...C.rE..1.W,
	defb 001h,003h,031h,002h,06dh,057h,003h,001h,0ffh	; affd  ..1.mW...

; ----------------------------------------------------------------------
; DATOS dato_B006: lo nombra el codigo de la sala: ld hl,0b006h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB022
;   0xb006..0xb00d  (7 bytes)
DATA_dato_B006:
	defb 069h,02dh,000h,001h,003h,031h,001h	; b006

; ----------------------------------------------------------------------
; DATOS guiones: la lista de guiones: la palabra 0 es la tabla de rutinas, las
;   demas los guiones de actor (partida 0x9AC6 guion_llama, 0x9ADA
;   guion_actor)
;   0xb00d..0xb017  (10 bytes)
DATA_guiones:
	defb 017h,0b0h,056h,0b0h,02dh,0b0h,051h,0b0h,045h,0b0h	; b00d  ..V.-.Q.E.

; ----------------------------------------------------------------------
; DATOS rutinas: la tabla de rutinas de la sala (primera palabra de la lista
;   de guiones)
;   0xb017..0xb01f  (8 bytes)
DATA_rutinas:
	defb 01fh,0b0h,028h,0b0h,029h,0b0h,038h,0b0h	; b017  ..(.).8.

; ======================================================================
; CODIGO 0xb01f..0xb02d  (14 bytes)
; ======================================================================


sala_orden_0:		; La rutina 0 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 0; la tabla 0xB017)
	call jugador_guion_ff		;b01f   ; el jugador quieto (guion 0xFF desde el principio)
	ld hl,0b006h		;b022   ; el actor suelto de 0xB006...
	jp 0022ah		;b025   ; -> motor L_022A | ...sale (motor 0x022A -> partida 0x9016 actor_suelto)
sala_orden_1:		; La rutina 1 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 1; la tabla 0xB017)
	ret			;b028   ; nada: la rutina esta vacia
sala_orden_2:		; La rutina 2 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 2; la tabla 0xB017)
	ld a,002h		;b029   ; el guion 2...
	jr $+124		;b02b   ; ...para el jugador (0xB0A7)

; ----------------------------------------------------------------------
; DATOS guion_2: el guion de actor 2 (partida 0x9ADA guion_actor)
;   0xb02d..0xb038  (11 bytes)
DATA_guion_2:
	defb 000h,086h,080h,000h,00bh,00ch,098h,085h,000h,003h,0ffh	; b02d  ...........

; ======================================================================
; CODIGO 0xb038..0xb045  (13 bytes)
; ======================================================================


sala_orden_3:		; La rutina 3 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 3; la tabla 0xB017)
	ld a,007h		;b038   ; IX = el actor con +1 = 7...
	call 08027h		;b03a   ; -> partida L_8027 | ...(partida 0x9429 actor_con_1)
	ret c			;b03d   ; no esta: nada
	ld a,004h		;b03e   ; su guion = 4...
	call guion_desde_cero		;b040   ; ...desde el principio
	jr $+94		;b043   ; y el jugador con el guion 0xFE (0xB0A1)

; ----------------------------------------------------------------------
; DATOS guion_4: el guion de actor 4 (partida 0x9ADA guion_actor)
;   0xb045..0xb051  (12 bytes)
DATA_guion_4:
	defb 001h,082h,000h,002h,083h,003h,001h,084h,004h,009h,08eh,0ffh	; b045  ............

; ----------------------------------------------------------------------
; DATOS guion_3: el guion de actor 3 (partida 0x9ADA guion_actor)
;   0xb051..0xb056  (5 bytes)
DATA_guion_3:
	defb 000h,082h,0feh,000h,0ffh	; b051

; ----------------------------------------------------------------------
; DATOS guion_1: el guion de actor 1 (partida 0x9ADA guion_actor)
;   0xb056..0xb069  (19 bytes)
DATA_guion_1:
	defb 000h,08dh,084h,004h,012h,083h,003h,007h,084h,004h,00bh,08eh,083h,003h,009h,084h	; b056  ................
	defb 004h,009h,0ffh	; b066

; ----------------------------------------------------------------------
; DATOS cuadros: los cuadros: palabras a sus piezas (partida 0x9CE8 cuadro_de)
;   0xb069..0xb06b  (2 bytes)
DATA_cuadros:
	defb 06bh,0b0h	; b069

; ----------------------------------------------------------------------
; DATOS cuadro_1: las piezas del cuadro 1 (partida 0x9CE8 cuadro_de)
;   0xb06b..0xb0a1  (54 bytes)
DATA_cuadro_1:
	defb 079h,0b0h,081h,0b0h,081h,0b0h,089h,0b0h,099h,0b0h,099h,0b0h,091h,0b0h,0c1h,024h	; b06b  y..............$
	defb 07ch,038h,038h,058h,000h,002h,001h,020h,010h,008h,018h,078h,010h,002h,001h,020h	; b07b  |88X... ...x...
	defb 010h,008h,018h,058h,038h,002h,001h,028h,010h,008h,010h,080h,010h,002h,001h,028h	; b08b  ...X8..(.......(
	defb 010h,008h,010h,060h,038h,002h	; b09b

; ======================================================================
; CODIGO 0xb0a1..0xb0ba  (25 bytes)
; ======================================================================


jugador_guion_fe:		; El jugador con el guion 0xFE (quieto, partida 0x9BEB) desde el principio
	ld a,0feh		;b0a1   ; 0xFE
	jr jugador_guion		;b0a3   ; al jugador
jugador_guion_ff:		; El jugador con el guion 0xFF desde el principio
	ld a,0ffh		;b0a5   ; 0xFF
jugador_guion:		; El jugador con el guion A desde el principio
	ld ix,0c500h		;b0a7   ; el jugador
guion_desde_cero:		; +2 = A, el guion del actor IX, desde el principio: +3, +0E y +5 a 0
	ld (ix+002h),a		;b0ab   ; el guion
	xor a			;b0ae   ; 0:
	ld (ix+003h),a		;b0af   ; la orden,
	ld (ix+00eh),a		;b0b2   ; la espera
	ld (ix+005h),a		;b0b5   ; y las repeticiones
	ret			;b0b8   ; vuelve
sala_gancho:		; La rutina de la sala (0xAE14): con A = 0 e IX = un actor, acarreo si se pinta en la tabla de bloques (partida 0x84AB); con A = 1, por cada bloque del actor (HL = fila y columna dentro, 0x84EB/0x84F4); y en el area 15 (0x8B9D)
	ret			;b0b9   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS cambio_1_lista: la lista de cuadros del cambio 1 (partida 0x975A);
;   tambien cambio_3_lista; tambien cambio_5_lista; tambien cambio_7_lista;
;   tambien cambio_9_lista
;   0xb0ba..0xb0bd  (3 bytes)
DATA_cambio_1_lista:
	defb 001h,001h,001h	; b0ba

; ----------------------------------------------------------------------
; DATOS cambio_2_lista: la lista de cuadros del cambio 2 (partida 0x975A);
;   tambien cambio_4_lista; tambien cambio_6_lista; tambien cambio_8_lista;
;   tambien cambio_10_lista; 2 cuadros y el 0 final
;   0xb0bd..0xb0c0  (3 bytes)
DATA_cambio_2_lista:
	defb 001h,001h,000h	; b0bd

; ----------------------------------------------------------------------
; DATOS listas_B0C0: 3 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb0c0..0xb0de  (30 bytes)
DATA_listas_B0C0:
	defb 002h,005h,001h,002h,002h,005h,001h,000h,003h,005h,001h,002h,003h,003h,005h,002h	; b0c0  ................
	defb 001h,000h,004h,005h,001h,002h,003h,004h,004h,005h,003h,002h,001h,000h	; b0d0  ..............

; ----------------------------------------------------------------------
; DATOS relleno_B0DE: ceros hasta 0xB400
;   0xb0de..0xb400  (802 bytes)
DATA_relleno_B0DE:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b0de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b0ee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b0fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b10e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b11e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b12e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b13e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b14e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b15e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b16e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b17e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b18e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b19e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1ae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1be  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1ee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b20e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b21e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b22e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b23e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b24e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b25e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b26e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b27e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b28e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b29e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2ae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2be  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2ee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b30e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b31e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b32e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b33e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b34e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b35e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b36e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b37e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b38e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b39e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3be  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ee  ................
	defb 000h,000h	; b3fe

; ----------------------------------------------------------------------
; DATOS actores: la lista de actores (partida 0x9460 entrada_n): 12 bytes,
;   0xFF separa las partes; 0xB400-0xB7FF va en la partida guardada (partidas
;   0xD12B); 512 bytes = 42 x 12 + 8 (00 00 00 00 00 00 00 00)
;   0xb400..0xb600  (512 bytes)
DATA_actores:
	defb 002h,06dh,059h,007h,0ffh,080h,0ffh,080h,003h,002h,0ffh,000h,000h,00bh,011h,001h	; b400  .mY.............
	defb 008h,010h,004h,01ch,00bh,011h,019h,000h,000h,010h,01dh,001h,00ch,016h,01bh,020h	; b410  ...............
	defb 010h,01dh,019h,000h,000h,026h,016h,004h,020h,030h,014h,020h,026h,016h,019h,000h	; b420  .....&.. 0. &...
	defb 000h,016h,016h,001h,010h,020h,00ch,020h,016h,016h,019h,000h,000h,018h,00dh,004h	; b430  ..... . ........
	defb 010h,020h,008h,01ch,018h,00dh,019h,000h,000h,02dh,008h,001h,024h,031h,000h,010h	; b440  . .......-..$1..
	defb 02dh,008h,019h,000h,000h,020h,004h,004h,018h,028h,000h,008h,020h,004h,019h,000h	; b450  -.... ...(.. ...
	defb 000h,035h,036h,005h,030h,040h,028h,03ch,035h,036h,01ah,000h,000h,040h,036h,005h	; b460  .56.0@(<56...@6.
	defb 038h,048h,028h,03ch,040h,036h,01ah,000h,000h,03ah,050h,003h,036h,048h,044h,058h	; b470  8H(<@6...:P.6HDX
	defb 03ah,050h,01bh,000h,000h,041h,047h,006h,030h,048h,044h,058h,041h,047h,01bh,000h	; b480  :P...AG.0HDXAG..
	defb 000h,044h,040h,003h,030h,04ch,038h,046h,044h,040h,01bh,000h,000h,050h,047h,006h	; b490  .D@.0L8FD@...PG.
	defb 046h,058h,038h,04ch,050h,047h,01bh,000h,000h,058h,050h,003h,048h,060h,04ah,054h	; b4a0  FX8LPG...XP.H`JT
	defb 058h,050h,01bh,000h,000h,06ch,03dh,006h,058h,078h,03ch,04ch,06ch,03dh,01bh,000h	; b4b0  XP...l=.Xx<Ll=..
	defb 000h,078h,046h,003h,070h,080h,03ch,058h,078h,046h,01bh,000h,000h,06fh,02dh,002h	; b4c0  .xF.p.<XxF...o-.
	defb 068h,080h,02ah,034h,06fh,02dh,01ah,000h,000h,075h,036h,003h,068h,080h,033h,03ch	; b4d0  h.*4o-...u6.h.3<
	defb 075h,036h,01bh,000h,000h,077h,023h,002h,068h,080h,01ch,02ch,077h,023h,01ah,000h	; b4e0  u6...w#.h..,w#..
	defb 000h,077h,015h,002h,070h,080h,000h,01ch,077h,015h,01ah,000h,000h,037h,01dh,001h	; b4f0  .w..p...w....7..
	defb 030h,040h,018h,020h,037h,01dh,019h,000h,000h,041h,026h,001h,03ch,048h,018h,028h	; b500  0@. 7....A&.<H.(
	defb 041h,026h,019h,000h,000h,04ch,01ch,002h,046h,058h,010h,028h,04ch,01ch,01ah,000h	; b510  A&...L..FX.(L...
	defb 000h,050h,026h,001h,046h,058h,014h,02ch,050h,026h,019h,000h,000h,041h,00bh,002h	; b520  .P&.FX.,P&...A..
	defb 038h,050h,000h,014h,041h,00bh,01ah,000h,0ffh,000h,000h,000h,000h,000h,000h,000h	; b530  8P..A...........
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
