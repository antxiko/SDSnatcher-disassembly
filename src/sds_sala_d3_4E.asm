; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d3_4E (se ejecuta en 0xAE00)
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
	defb 01dh,0aeh,000h,0b4h,0ech,0aeh,077h,0aeh,0b4h,0aeh,029h,0b0h,0afh,0b0h,000h,000h	; ae00  ......w...).....
	defb 07eh,0b2h,02fh,0aeh,090h,0b2h,027h,0aeh	; ae10  ~./...'.

; ----------------------------------------------------------------------
; DATOS modos: los modos de las partes: 5 bytes por modo (partida 0x99E0
;   parte_modo, lista fija 0xAE18); 5 bytes = 1 x 5
;   0xae18..0xae1d  (5 bytes)
DATA_modos:
	defb 000h,03eh,053h,000h,000h	; ae18

; ----------------------------------------------------------------------
; DATOS partes: las partes de la sala: modo y limites (partida 0x99B4
;   parte_prepara); 10 bytes = 2 x 5
;   0xae1d..0xae27  (10 bytes)
DATA_partes:
	defb 000h,04bh,080h,0ffh,050h,000h,04bh,070h,04fh,06eh	; ae1d  .K..P.KpOn

; ----------------------------------------------------------------------
; DATOS paletas: las paletas de las partes: 8 bytes por parte (partida 0x9A59
;   parte_paleta); 8 bytes = 1 x 8
;   0xae27..0xae2f  (8 bytes)
DATA_paletas:
	defb 022h,002h,022h,003h,007h,003h,024h,005h	; ae27  "."...$.

; ----------------------------------------------------------------------
; DATOS clases: las clases de actor: 6 bytes (partida 0x8FB7 clase); 72 bytes
;   = 12 x 6
;   0xae2f..0xae77  (72 bytes)
DATA_clases:
	defb 04bh,052h,001h,002h,000h,020h,03ah,07eh,001h,002h,000h,020h,024h,020h,000h,002h	; ae2f  KR... :~... $ ..
	defb 000h,000h,024h,060h,000h,004h,033h,010h,022h,0a0h,000h,004h,0a2h,000h,022h,0c0h	; ae3f  ..$`..3.".....".
	defb 000h,004h,022h,000h,022h,0e0h,000h,004h,021h,000h,022h,000h,001h,004h,022h,000h	; ae4f  .."."...!."...".
	defb 022h,020h,001h,004h,021h,000h,024h,060h,000h,004h,023h,000h,024h,020h,000h,004h	; ae5f  " ..!.$`..#.$ ..
	defb 033h,000h,046h,066h,001h,002h,000h,020h	; ae6f  3.Ff...

; ----------------------------------------------------------------------
; DATOS salidas: las salidas: 10 bytes cada una hasta 0xFF (partida 0x8B00
;   salidas_mira); 61 bytes = 6 x 10 + 0xFF (el final)
;   0xae77..0xaeb4  (61 bytes)
DATA_salidas:
	defb 000h,0ffh,079h,031h,001h,002h,000h,005h,06eh,022h,004h,0ffh,04ch,048h,001h,004h	; ae77  ..y1....n"..LH..
	defb 000h,002h,04ch,032h,004h,00dh,07fh,048h,001h,002h,000h,000h,06eh,032h,000h,00fh	; ae87  ..L2...H....n2..
	defb 04ch,05dh,001h,004h,001h,002h,04ch,050h,001h,0ffh,06fh,05dh,001h,004h,001h,000h	; ae97  L]....LP..o]....
	defb 05eh,050h,000h,012h,061h,01ch,001h,002h,000h,002h,058h,00dh,0ffh	; aea7  ^P..a.....X..

; ----------------------------------------------------------------------
; DATOS cambios: los cambios del mapa por numero: 6 bytes (partida 0x96F1
;   cambio_entrada); 36 bytes = 6 x 6
;   0xaeb4..0xaed8  (36 bytes)
DATA_cambios:
	defb 01ah,076h,091h,0b2h,0d8h,0aeh,01ah,076h,094h,0b2h,0d8h,0aeh,01eh,076h,091h,0b2h	; aeb4  .v.....v.....v..
	defb 0d8h,0aeh,01eh,076h,094h,0b2h,0d8h,0aeh,01ch,060h,091h,0b2h,0e2h,0aeh,01ch,060h	; aec4  ...v.....`.....`
	defb 094h,0b2h,0e2h,0aeh	; aed4

; ----------------------------------------------------------------------
; DATOS cambio_1_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 1 (partida 0x9733, 0x9746); tambien cambio_2_datos;
;   tambien cambio_3_datos; tambien cambio_4_datos
;   0xaed8..0xaee2  (10 bytes)
DATA_cambio_1_datos:
	defb 002h,002h,08eh,08fh,08ch,08dh,042h,042h,049h,040h	; aed8  ......BBI@

; ----------------------------------------------------------------------
; DATOS cambio_5_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 5 (partida 0x9733, 0x9746); tambien cambio_6_datos
;   0xaee2..0xaeec  (10 bytes)
DATA_cambio_5_datos:
	defb 002h,002h,03ch,03ch,03dh,03dh,000h,000h,000h,000h	; aee2  ..<<==....

; ----------------------------------------------------------------------
; DATOS cambios_fijos: los cambios del mapa que siempre corren: cuantos y 6
;   bytes cada uno (partida 0xA473); 25 bytes = 4 x 6 + 1 (b0)
;   0xaeec..0xaf05  (25 bytes)
DATA_cambios_fijos:
	defb 004h,019h,062h,005h,0afh,01bh,0b0h,01bh,062h,047h,0afh,00dh,0b0h,01eh,062h,089h	; aeec  ..b.....bG....b.
	defb 0afh,00dh,0b0h,020h,062h,0cbh,0afh,01bh,0b0h	; aefc  ... b....

; ----------------------------------------------------------------------
; DATOS cambio_fijo_1_lista: la lista de cuadros del cambio_fijo 1 (partida
;   0x975A); 2 cuadros y el 0 final
;   0xaf05..0xaf08  (3 bytes)
DATA_cambio_fijo_1_lista:
	defb 040h,001h,000h	; af05

; ----------------------------------------------------------------------
; DATOS listas_AF08: 25 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xaf08..0xaf42  (58 bytes)
DATA_listas_AF08:
	defb 000h,000h,001h,002h,003h,003h,003h,003h,003h,002h,001h,000h,000h,000h,000h,001h	; af08  ................
	defb 002h,003h,003h,003h,003h,003h,003h,003h,003h,002h,001h,000h,000h,000h,000h,000h	; af18  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,003h	; af28  ................
	defb 003h,003h,003h,003h,003h,003h,003h,002h,001h,000h	; af38  ..........

; ----------------------------------------------------------------------
; DATOS relleno_AF42: ceros hasta 0xAF47
;   0xaf42..0xaf47  (5 bytes)
DATA_relleno_AF42:
	defb 000h,000h,000h,000h,000h	; af42

; ----------------------------------------------------------------------
; DATOS cambio_fijo_2_lista: la lista de cuadros del cambio_fijo 2 (partida
;   0x975A); 11 cuadros y el 0 final
;   0xaf47..0xaf53  (12 bytes)
DATA_cambio_fijo_2_lista:
	defb 040h,001h,001h,002h,003h,003h,003h,003h,003h,002h,001h,000h	; af47  @...........

; ----------------------------------------------------------------------
; DATOS listas_AF53: 23 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xaf53..0xaf82  (47 bytes)
DATA_listas_AF53:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,003h,003h,003h,003h,003h,003h	; af53  ................
	defb 003h,003h,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af63  ................
	defb 000h,000h,001h,002h,003h,003h,003h,003h,003h,003h,003h,003h,002h,001h,000h	; af73  ...............

; ----------------------------------------------------------------------
; DATOS relleno_AF82: ceros hasta 0xAF89
;   0xaf82..0xaf89  (7 bytes)
DATA_relleno_AF82:
	defb 000h,000h,000h,000h,000h,000h,000h	; af82

; ----------------------------------------------------------------------
; DATOS cambio_fijo_3_lista: la lista de cuadros del cambio_fijo 3 (partida
;   0x975A); 11 cuadros y el 0 final
;   0xaf89..0xaf95  (12 bytes)
DATA_cambio_fijo_3_lista:
	defb 040h,001h,001h,002h,003h,003h,003h,003h,003h,002h,001h,000h	; af89  @...........

; ----------------------------------------------------------------------
; DATOS listas_AF95: 21 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xaf95..0xafc2  (45 bytes)
DATA_listas_AF95:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,003h,003h,003h,003h	; af95  ................
	defb 003h,003h,003h,003h,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afa5  ................
	defb 001h,002h,003h,003h,003h,003h,003h,003h,003h,003h,002h,001h,000h	; afb5  .............

; ----------------------------------------------------------------------
; DATOS relleno_AFC2: ceros hasta 0xAFCB
;   0xafc2..0xafcb  (9 bytes)
DATA_relleno_AFC2:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; afc2  .........

; ----------------------------------------------------------------------
; DATOS cambio_fijo_4_lista: la lista de cuadros del cambio_fijo 4 (partida
;   0x975A); 2 cuadros y el 0 final
;   0xafcb..0xafce  (3 bytes)
DATA_cambio_fijo_4_lista:
	defb 040h,001h,000h	; afcb

; ----------------------------------------------------------------------
; DATOS listas_AFCE: 19 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xafce..0xb002  (52 bytes)
DATA_listas_AFCE:
	defb 000h,000h,001h,002h,003h,003h,003h,003h,003h,002h,001h,000h,000h,000h,000h,000h	; afce  ................
	defb 000h,000h,000h,000h,000h,001h,002h,003h,003h,003h,003h,003h,003h,003h,003h,002h	; afde  ................
	defb 001h,000h,000h,000h,000h,000h,000h,001h,002h,003h,003h,003h,003h,003h,003h,003h	; afee  ................
	defb 003h,002h,001h,000h	; affe

; ----------------------------------------------------------------------
; DATOS relleno_B002: ceros hasta 0xB00D
;   0xb002..0xb00d  (11 bytes)
DATA_relleno_B002:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b002  ...........

; ----------------------------------------------------------------------
; DATOS cambio_fijo_2_datos: alto, ancho y los cuadros (alto x ancho bloques
;   cada uno) del cambio_fijo 2 (partida 0x9733, 0x9746); tambien
;   cambio_fijo_3_datos
;   0xb00d..0xb01b  (14 bytes)
DATA_cambio_fijo_2_datos:
	defb 003h,001h,046h,046h,046h,046h,046h,00bh,046h,00bh,00ah,00bh,00ah,00ah	; b00d  ..FFFFF.F.....

; ----------------------------------------------------------------------
; DATOS cambio_fijo_1_datos: alto, ancho y los cuadros (alto x ancho bloques
;   cada uno) del cambio_fijo 1 (partida 0x9733, 0x9746); tambien
;   cambio_fijo_4_datos
;   0xb01b..0xb029  (14 bytes)
DATA_cambio_fijo_1_datos:
	defb 003h,001h,046h,0bah,046h,046h,0bah,00bh,046h,00bh,00ah,00bh,00ah,00ah	; b01b  ..F.FF..F.....

; ----------------------------------------------------------------------
; DATOS zonas: las zonas: 6 bytes (sonido, ?, fila, columna, alto, ancho;
;   partida 0x8A6B zonas_mira); 103 bytes = 17 x 6 + 0xFF (el final)
;   0xb029..0xb090  (103 bytes)
DATA_zonas:
	defb 052h,000h,079h,02eh,001h,002h,061h,000h,078h,012h,001h,004h,061h,001h,067h,02dh	; b029  R.y...a.x...a.g-
	defb 001h,004h,061h,002h,05ch,047h,001h,004h,061h,003h,07eh,048h,001h,002h,061h,004h	; b039  ..a.\G..a.~H..a.
	defb 062h,01ch,001h,002h,063h,000h,075h,01ah,001h,002h,063h,001h,078h,01ah,001h,002h	; b049  b...c.u...c.x...
	defb 063h,002h,075h,01eh,001h,002h,063h,003h,078h,01eh,001h,002h,060h,000h,078h,027h	; b059  c.u...c.x...`.x'
	defb 007h,002h,060h,001h,066h,014h,001h,003h,060h,001h,066h,023h,001h,003h,060h,002h	; b069  ..`.f...`.f#..`.
	defb 058h,00bh,001h,004h,060h,003h,057h,03ah,008h,001h,060h,004h,058h,04dh,001h,002h	; b079  X...`.W:..`.XM..
	defb 05ah,001h,050h,04ch,002h,001h,0ffh	; b089

; ----------------------------------------------------------------------
; DATOS rutinas: la tabla de rutinas de la sala (primera palabra de la lista
;   de guiones)
;   0xb090..0xb0ae  (30 bytes)
DATA_rutinas:
	defb 0d6h,0b0h,0feh,0b0h,027h,0b1h,04ah,0b1h,080h,0b1h,0beh,0b1h,0a9h,0b1h,0aeh,0b0h	; b090  ....'.J.........
	defb 008h,0b2h,01ah,0b2h,030h,0b2h,0e6h,0b1h,0f6h,0b1h,068h,0b2h,0bdh,0b1h	; b0a0  ....0.....h...

; ======================================================================
; CODIGO 0xb0ae..0xb0af  (1 bytes)
; ======================================================================


sala_orden_7:		; La rutina 7 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 7; la tabla 0xB090)
	ret			;b0ae   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS guiones: la lista de guiones: la palabra 0 es la tabla de rutinas, las
;   demas los guiones de actor (partida 0x9AC6 guion_llama, 0x9ADA
;   guion_actor)
;   0xb0af..0xb0cf  (32 bytes)
DATA_guiones:
	defb 090h,0b0h,0e8h,0b0h,017h,0b1h,03ch,0b1h,062h,0b1h,013h,0b2h,0b6h,0b1h,0c9h,0b1h	; b0af  ......<.b.......
	defb 003h,0b2h,027h,0b2h,04fh,0b2h,079h,0b2h,0bdh,0b1h,091h,0b1h,0cfh,0b0h,0dbh,0b1h	; b0bf  ..'.O.y.........

; ----------------------------------------------------------------------
; DATOS guion_14: el guion de actor 14 (partida 0x9ADA guion_actor)
;   0xb0cf..0xb0d6  (7 bytes)
DATA_guion_14:
	defb 002h,080h,082h,081h,083h,081h,089h	; b0cf

; ======================================================================
; CODIGO 0xb0d6..0xb0e1  (11 bytes)
; ======================================================================


sala_orden_0:		; La rutina 0 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 0; la tabla 0xB090)
	ld a,016h		;b0d6   ; la vista pedida: columna 0x16...
	ld (0c32ah),a		;b0d8   ; ...(0xC32A; partida 0x8816 vista_sigue)
	ld hl,0b0e1h		;b0db   ; el actor suelto de 0xB0E1...
	jp 0022ah		;b0de   ; -> motor L_022A | ...sale (motor 0x022A -> partida 0x9016 actor_suelto)

; ----------------------------------------------------------------------
; DATOS dato_B0E1: lo nombra el codigo de la sala: ld hl,0b0e1h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB0DB
;   0xb0e1..0xb0e8  (7 bytes)
DATA_dato_B0E1:
	defb 078h,01ah,002h,001h,002h,0ffh,000h	; b0e1

; ----------------------------------------------------------------------
; DATOS guion_1: el guion de actor 1 (partida 0x9ADA guion_actor)
;   0xb0e8..0xb0fe  (22 bytes)
DATA_guion_1:
	defb 000h,080h,08dh,000h,00eh,084h,004h,001h,080h,00ch,075h,00ah,001h,080h,004h,003h	; b0e8  ..........u.....
	defb 00ah,002h,08eh,004h,008h,0ffh	; b0f8

; ======================================================================
; CODIGO 0xb0fe..0xb110  (18 bytes)
; ======================================================================


sala_orden_1:		; La rutina 1 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 1; la tabla 0xB090)
	ld a,(0c320h)		;b0fe   ; la fila de lo alto de la pantalla...
	cp 061h		;b101   ; ...antes de la 0x61?
	jr c,L_B10A		;b103   ; si: sin vista pedida
	ld a,061h		;b105   ; la vista pedida: fila 0x61...
	ld (0c329h),a		;b107   ; ...(0xC329)
L_B10A:
	ld hl,0b110h		;b10a   ; el actor suelto de 0xB110...
	jp 0022ah		;b10d   ; -> motor L_022A | ...sale

; ----------------------------------------------------------------------
; DATOS dato_B110: lo nombra el codigo de la sala: ld hl,0b110h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB10A
;   0xb110..0xb117  (7 bytes)
DATA_dato_B110:
	defb 062h,01eh,002h,002h,002h,0ffh,000h	; b110

; ----------------------------------------------------------------------
; DATOS guion_2: el guion de actor 2 (partida 0x9ADA guion_actor)
;   0xb117..0xb127  (16 bytes)
DATA_guion_2:
	defb 000h,080h,08dh,000h,004h,084h,004h,002h,082h,002h,011h,08eh,084h,004h,007h,0ffh	; b117  ................

; ======================================================================
; CODIGO 0xb127..0xb13c  (21 bytes)
; ======================================================================


sala_orden_2:		; La rutina 2 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 2; la tabla 0xB090)
	ld a,003h		;b127   ; IX = el actor con +1 = 3...
	call 08027h		;b129   ; -> partida L_8027 | ...(partida 0x9429 actor_con_1)
	ret c			;b12c   ; no esta: nada
	ld (ix+000h),002h		;b12d   ; su tipo = 2
	ld a,003h		;b131   ; su guion = 3 desde el principio
	call guion_desde_cero		;b133
	ld a,04dh		;b136   ; la vista pedida: fila 0x4D
	ld (0c329h),a		;b138
	ret			;b13b   ; vuelve

; ----------------------------------------------------------------------
; DATOS guion_3: el guion de actor 3 (partida 0x9ADA guion_actor)
;   0xb13c..0xb14a  (14 bytes)
DATA_guion_3:
	defb 000h,080h,08dh,000h,005h,000h,001h,083h,003h,00fh,08eh,003h,00fh,0ffh	; b13c  ..............

; ======================================================================
; CODIGO 0xb14a..0xb162  (24 bytes)
; ======================================================================


sala_orden_3:		; La rutina 3 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 3; la tabla 0xB090)
	ld a,00ah		;b14a   ; IX = el actor con +1 = 0x0A...
	call 08027h		;b14c   ; -> partida L_8027 | ...(partida 0x9429 actor_con_1)
	ret c			;b14f   ; no esta: nada
	ld a,004h		;b150   ; su guion = 4 desde el principio
	call guion_desde_cero		;b152
	ld a,(0c320h)		;b155   ; la fila de lo alto de la pantalla...
	cp 052h		;b158   ; ...antes de la 0x52?
	jr c,L_B161		;b15a   ; si: nada mas
	ld hl,0c329h		;b15c   ; la vista pedida: fila 0x52
	ld (hl),052h		;b15f
L_B161:
	ret			;b161   ; vuelve

; ----------------------------------------------------------------------
; DATOS guion_4: el guion de actor 4 (partida 0x9ADA guion_actor)
;   0xb162..0xb180  (30 bytes)
DATA_guion_4:
	defb 000h,080h,08dh,000h,002h,083h,003h,007h,000h,002h,081h,001h,007h,00bh,009h,000h	; b162  ................
	defb 002h,083h,003h,007h,003h,003h,000h,001h,08eh,084h,004h,00ch,081h,0fdh	; b172  ..............

; ======================================================================
; CODIGO 0xb180..0xb191  (17 bytes)
; ======================================================================


sala_orden_4:		; La rutina 4 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 4; la tabla 0xB090)
	ld a,00ah		;b180   ; IX = el actor con +1 = 0x0A...
	call 08027h		;b182   ; -> partida L_8027 | ...(partida 0x9429 actor_con_1)
	ret c			;b185   ; no esta: nada
	ld a,00dh		;b186   ; su guion = 0x0D desde el principio
	call guion_desde_cero		;b188
	ld a,04dh		;b18b   ; la vista pedida: fila 0x4D
	ld (0c329h),a		;b18d
	ret			;b190   ; vuelve

; ----------------------------------------------------------------------
; DATOS guion_13: el guion de actor 13 (partida 0x9ADA guion_actor)
;   0xb191..0xb1a9  (24 bytes)
DATA_guion_13:
	defb 000h,080h,08dh,000h,005h,000h,001h,082h,00bh,006h,000h,001h,002h,001h,086h,080h	; b191  ................
	defb 000h,005h,00bh,008h,000h,013h,08eh,0ffh	; b1a1  ........

; ======================================================================
; CODIGO 0xb1a9..0xb1af  (6 bytes)
; ======================================================================


sala_orden_6:		; La rutina 6 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 6; la tabla 0xB090)
	ld hl,0b1afh		;b1a9   ; el actor suelto de 0xB1AF...
	jp 0022ah		;b1ac   ; -> motor L_022A | ...sale

; ----------------------------------------------------------------------
; DATOS dato_B1AF: lo nombra el codigo de la sala: ld hl,0b1afh; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB1A9
;   0xb1af..0xb1b6  (7 bytes)
DATA_dato_B1AF:
	defb 04eh,04ah,001h,006h,002h,0ffh,0ffh	; b1af

; ----------------------------------------------------------------------
; DATOS guion_6: el guion de actor 6 (partida 0x9ADA guion_actor)
;   0xb1b6..0xb1bd  (7 bytes)
DATA_guion_6:
	defb 000h,080h,00ch,0a9h,000h,005h,0ffh	; b1b6

; ======================================================================
; CODIGO 0xb1bd..0xb1c9  (12 bytes)
; ======================================================================


sala_orden_14:		; La rutina 14 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 14; la tabla 0xB090)
	ret			;b1bd   ; nada: la rutina esta vacia
sala_orden_5:		; La rutina 5 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 5; la tabla 0xB090)
	ld a,000h		;b1be   ; IX = el actor con +1 = 0...
	call 08027h		;b1c0   ; -> partida L_8027 | ...(partida 0x9429 actor_con_1)
	ret c			;b1c3   ; no esta: nada
	ld a,007h		;b1c4   ; y el jugador con el guion 7
	jp jugador_guion		;b1c6

; ----------------------------------------------------------------------
; DATOS guion_7: el guion de actor 7 (partida 0x9ADA guion_actor)
;   0xb1c9..0xb1db  (18 bytes)
DATA_guion_7:
	defb 001h,082h,080h,00bh,006h,080h,002h,001h,086h,080h,00bh,008h,000h,00bh,00bh,00bh	; b1c9  ................
	defb 080h,0ffh	; b1d9

; ----------------------------------------------------------------------
; DATOS guion_15: el guion de actor 15 (partida 0x9ADA guion_actor)
;   0xb1db..0xb1e6  (11 bytes)
DATA_guion_15:
	defb 001h,080h,000h,001h,004h,01eh,000h,00fh,004h,005h,0ffh	; b1db  ...........

; ======================================================================
; CODIGO 0xb1e6..0xb1f4  (14 bytes)
; ======================================================================


sala_orden_11:		; La rutina 11 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 11; la tabla 0xB090)
	call sala_orden_12		;b1e6   ; el actor suelto de 0xB1FC (la rutina 12)
	ld hl,0b1f4h		;b1e9   ; la salida de 0xB1F4...
	call 00218h		;b1ec   ; -> motor L_0218 | ...pedida (motor 0x0218 -> partida 0x98B6 salida_guion)
	ld a,00fh		;b1ef   ; el jugador con el guion 0x0F
	jp jugador_guion		;b1f1

; ----------------------------------------------------------------------
; DATOS dato_B1F4: lo nombra el codigo de la sala: ld hl,0b1f4h; se lo pasa a
;   0x0218 (motor -> partida 0x98B6 salida_guion): una salida pedida por la
;   sala, a 0xC208 en 0xB1E9
;   0xb1f4..0xb1f6  (2 bytes)
DATA_dato_B1F4:
	defb 004h,0ffh	; b1f4

; ======================================================================
; CODIGO 0xb1f6..0xb1fc  (6 bytes)
; ======================================================================


sala_orden_12:		; La rutina 12 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 12; la tabla 0xB090)
	ld hl,0b1fch		;b1f6   ; el actor suelto de 0xB1FC...
	jp 0022ah		;b1f9   ; -> motor L_022A | ...sale

; ----------------------------------------------------------------------
; DATOS dato_B1FC: lo nombra el codigo de la sala: ld hl,0b1fch; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB1F6
;   0xb1fc..0xb203  (7 bytes)
DATA_dato_B1FC:
	defb 070h,05dh,000h,008h,002h,0ffh,0ffh	; b1fc

; ----------------------------------------------------------------------
; DATOS guion_8: el guion de actor 8 (partida 0x9ADA guion_actor)
;   0xb203..0xb208  (5 bytes)
DATA_guion_8:
	defb 001h,084h,004h,02fh,0ffh	; b203

; ======================================================================
; CODIGO 0xb208..0xb213  (11 bytes)
; ======================================================================


sala_orden_8:		; La rutina 8 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 8; la tabla 0xB090)
	ld a,000h		;b208   ; IX = el actor con +1 = 0...
	call 08027h		;b20a   ; -> partida L_8027 | ...(partida 0x9429 actor_con_1)
	ret c			;b20d   ; no esta: nada
	ld a,005h		;b20e   ; su guion = 5 desde el principio
	jp guion_desde_cero		;b210

; ----------------------------------------------------------------------
; DATOS guion_5: el guion de actor 5 (partida 0x9ADA guion_actor)
;   0xb213..0xb21a  (7 bytes)
DATA_guion_5:
	defb 001h,084h,00ch,08ah,004h,00bh,0ffh	; b213

; ======================================================================
; CODIGO 0xb21a..0xb220  (6 bytes)
; ======================================================================


sala_orden_9:		; La rutina 9 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 9; la tabla 0xB090)
	ld hl,0b220h		;b21a   ; el actor suelto de 0xB220...
	jp 0022ah		;b21d   ; -> motor L_022A | ...sale

; ----------------------------------------------------------------------
; DATOS dato_B220: lo nombra el codigo de la sala: ld hl,0b220h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB21A
;   0xb220..0xb227  (7 bytes)
DATA_dato_B220:
	defb 040h,048h,000h,009h,002h,0ffh,0ffh	; b220

; ----------------------------------------------------------------------
; DATOS guion_9: el guion de actor 9 (partida 0x9ADA guion_actor)
;   0xb227..0xb230  (9 bytes)
DATA_guion_9:
	defb 001h,080h,00ch,084h,001h,00bh,000h,001h,0fdh	; b227  .........

; ======================================================================
; CODIGO 0xb230..0xb246  (22 bytes)
; ======================================================================


sala_orden_10:		; La rutina 10 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 10; la tabla 0xB090)
	ld hl,0b24dh		;b230   ; la salida de 0xB24D...
	call 00218h		;b233   ; -> motor L_0218 | ...pedida
	ld hl,0c51dh		;b236   ; el jugador...
	set 6,(hl)		;b239   ; ...no se ve (bit 6 de +1D)
	ld a,00ah		;b23b   ; con el guion 0x0A
	call jugador_guion		;b23d
	ld hl,0b246h		;b240   ; el actor suelto de 0xB246...
	jp 0022ah		;b243   ; -> motor L_022A | ...sale

; ----------------------------------------------------------------------
; DATOS dato_B246: lo nombra el codigo de la sala: ld hl,0b246h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB240
;   0xb246..0xb24d  (7 bytes)
DATA_dato_B246:
	defb 040h,05dh,000h,00bh,002h,0ffh,0ffh	; b246

; ----------------------------------------------------------------------
; DATOS dato_B24D: lo nombra el codigo de la sala: ld hl,0b24dh; se lo pasa a
;   0x0218 (motor -> partida 0x98B6 salida_guion): una salida pedida por la
;   sala, a 0xC208 en 0xB230
;   0xb24d..0xb24f  (2 bytes)
DATA_dato_B24D:
	defb 003h,0ffh	; b24d

; ----------------------------------------------------------------------
; DATOS guion_10: el guion de actor 10 (partida 0x9ADA guion_actor)
;   0xb24f..0xb268  (25 bytes)
DATA_guion_10:
	defb 001h,080h,000h,002h,001h,01bh,000h,00fh,00bh,00dh,000h,00fh,00bh,006h,083h,085h	; b24f  ................
	defb 003h,002h,081h,000h,001h,00bh,008h,080h,0ffh	; b25f  .........

; ======================================================================
; CODIGO 0xb268..0xb271  (9 bytes)
; ======================================================================


sala_orden_13:		; La rutina 13 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 13; la tabla 0xB090)
	call sala_orden_9		;b268   ; el actor suelto de 0xB220 (la rutina 9)
	ld hl,0b271h		;b26b   ; la salida de 0xB271...
	jp 00218h		;b26e   ; -> motor L_0218 | ...pedida

; ----------------------------------------------------------------------
; DATOS dato_B271: lo nombra el codigo de la sala: ld hl,0b271h; se lo pasa a
;   0x0218 (motor -> partida 0x98B6 salida_guion): una salida pedida por la
;   sala, a 0xC208 en 0xB26B
;   0xb271..0xb279  (8 bytes)
DATA_dato_B271:
	defb 0ffh,0ffh,050h,04ah,000h,005h,0ffh,0ffh	; b271  ..PJ....

; ----------------------------------------------------------------------
; DATOS guion_11: el guion de actor 11 (partida 0x9ADA guion_actor)
;   0xb279..0xb27e  (5 bytes)
DATA_guion_11:
	defb 001h,080h,001h,02fh,0ffh	; b279

; ======================================================================
; CODIGO 0xb27e..0xb291  (19 bytes)
; ======================================================================


jugador_guion:		; El jugador (0xC500) con el guion A desde el principio
	ld ix,0c500h		;b27e   ; el jugador
guion_desde_cero:		; +2 = A, el guion del actor IX, desde el principio: +3, +0E y +5 a 0
	ld (ix+002h),a		;b282   ; el guion
	xor a			;b285   ; 0:
	ld (ix+003h),a		;b286   ; la orden,
	ld (ix+00eh),a		;b289   ; la espera
	ld (ix+005h),a		;b28c   ; y las repeticiones
	ret			;b28f   ; vuelve
sala_gancho:		; La rutina de la sala (0xAE14): con A = 0 e IX = un actor, acarreo si se pinta en la tabla de bloques (partida 0x84AB); con A = 1, por cada bloque del actor (HL = fila y columna dentro, 0x84EB/0x84F4); y en el area 15 (0x8B9D)
	ret			;b290   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS cambio_1_lista: la lista de cuadros del cambio 1 (partida 0x975A);
;   tambien cambio_3_lista; tambien cambio_5_lista
;   0xb291..0xb294  (3 bytes)
DATA_cambio_1_lista:
	defb 001h,001h,001h	; b291

; ----------------------------------------------------------------------
; DATOS cambio_2_lista: la lista de cuadros del cambio 2 (partida 0x975A);
;   tambien cambio_4_lista; tambien cambio_6_lista; 2 cuadros y el 0 final
;   0xb294..0xb297  (3 bytes)
DATA_cambio_2_lista:
	defb 001h,001h,000h	; b294

; ----------------------------------------------------------------------
; DATOS listas_B297: 3 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb297..0xb2b5  (30 bytes)
DATA_listas_B297:
	defb 002h,005h,001h,002h,002h,005h,001h,000h,003h,005h,001h,002h,003h,003h,005h,002h	; b297  ................
	defb 001h,000h,004h,005h,001h,002h,003h,004h,004h,005h,003h,002h,001h,000h	; b2a7  ..............

; ----------------------------------------------------------------------
; DATOS relleno_B2B5: ceros hasta 0xB400
;   0xb2b5..0xb400  (331 bytes)
DATA_relleno_B2B5:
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
	defb 002h,04dh,00ch,003h,0ffh,080h,0ffh,080h,00eh,003h,0ffh,0ffh,002h,052h,039h,00ah	; b400  .M...........R9.
	defb 0ffh,080h,0ffh,080h,00eh,002h,0ffh,0ffh,000h,05ch,004h,007h,057h,060h,000h,008h	; b410  .........\..W`..
	defb 000h,000h,05fh,003h,000h,068h,007h,005h,065h,06dh,000h,00ch,000h,000h,05fh,002h	; b420  .._..h..em...._.
	defb 000h,06fh,022h,005h,06ch,072h,01dh,028h,000h,000h,05fh,000h,000h,068h,028h,004h	; b430  .o".lr.(.._..h(.
	defb 060h,070h,026h,02ch,000h,000h,05fh,001h,000h,058h,02dh,005h,054h,064h,02bh,030h	; b440  `p&,.._..X-.Td+0
	defb 000h,000h,05fh,007h,000h,06ch,04ch,006h,06ah,070h,043h,050h,000h,000h,05fh,004h	; b450  .._..lL.jpCP.._.
	defb 000h,068h,042h,007h,066h,06bh,03ch,04ch,000h,000h,05fh,005h,000h,058h,044h,006h	; b460  .hB.fk<L.._..XD.
	defb 055h,05bh,043h,048h,000h,000h,05fh,006h,0ffh,000h,000h,000h,000h,000h,000h,000h	; b470  U[CH.._.........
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
