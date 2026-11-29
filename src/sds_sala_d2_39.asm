; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d2_39 (se ejecuta en 0xAE00)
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
	defb 02ch,0aeh,000h,0b4h,0aah,0afh,091h,0aeh,01eh,0afh,0abh,0afh,05ch,0b0h,000h,000h	; ae00  ,...........\...
	defb 0feh,0b0h,067h,0aeh,078h,0b1h,04fh,0aeh	; ae10  ..g.x.O.

; ----------------------------------------------------------------------
; DATOS modos: los modos de las partes: 5 bytes por modo (partida 0x99E0
;   parte_modo, lista fija 0xAE18); 20 bytes = 4 x 5
;   0xae18..0xae2c  (20 bytes)
DATA_modos:
	defb 007h,030h,042h,000h,00fh,01dh,01ch,03ch,000h,040h,008h,01ch,03ch,000h,09ah,018h	; ae18  .0B....<.@..<...
	defb 030h,042h,000h,00fh	; ae28

; ----------------------------------------------------------------------
; DATOS partes: las partes de la sala: modo y limites (partida 0x99B4
;   parte_prepara); 35 bytes = 7 x 5
;   0xae2c..0xae4f  (35 bytes)
DATA_partes:
	defb 002h,02fh,066h,0ffh,02dh,000h,02fh,066h,02fh,080h,000h,0ffh,030h,04fh,080h,003h	; ae2c  ./f.-./f/...0O..
	defb 0ffh,012h,030h,04fh,001h,011h,024h,030h,04fh,001h,065h,078h,0ffh,050h,003h,0ffh	; ae3c  ..0O..$0O.ex.P..
	defb 030h,04fh,080h	; ae4c

; ----------------------------------------------------------------------
; DATOS paletas: las paletas de las partes: 8 bytes por parte (partida 0x9A59
;   parte_paleta); 24 bytes = 3 x 8
;   0xae4f..0xae67  (24 bytes)
DATA_paletas:
	defb 022h,002h,007h,003h,044h,004h,037h,005h,022h,002h,074h,005h,007h,003h,051h,003h	; ae4f  "...D.7.".t...Q.
	defb 022h,002h,037h,004h,004h,001h,006h,003h	; ae5f  ".7.....

; ----------------------------------------------------------------------
; DATOS clases: las clases de actor: 6 bytes (partida 0x8FB7 clase); 42 bytes
;   = 7 x 6
;   0xae67..0xae91  (42 bytes)
DATA_clases:
	defb 023h,020h,000h,006h,081h,000h,022h,050h,000h,006h,081h,000h,022h,070h,000h,002h	; ae67  # ...."P...."p..
	defb 000h,080h,022h,074h,000h,002h,000h,080h,022h,020h,000h,006h,082h,000h,022h,020h	; ae77  .."t...." ...."
	defb 000h,005h,000h,000h,022h,020h,000h,006h,0a2h,000h	; ae87  ...." ....

; ----------------------------------------------------------------------
; DATOS salidas: las salidas: 10 bytes cada una hasta 0xFF (partida 0x8B00
;   salidas_mira); 141 bytes = 14 x 10 + 0xFF (el final)
;   0xae91..0xaf1e  (141 bytes)
DATA_salidas:
	defb 000h,0ffh,06fh,02dh,001h,002h,005h,005h,066h,01ch,00dh,0ffh,06ch,00bh,001h,002h	; ae91  ..o-....f...l...
	defb 005h,002h,066h,000h,00ch,0ffh,06ch,045h,001h,002h,005h,002h,066h,032h,003h,008h	; aea1  ..f...lE....f2..
	defb 05ch,00ah,001h,002h,000h,000h,050h,000h,005h,0ffh,037h,028h,001h,002h,000h,000h	; aeb1  \.....P...7(....
	defb 030h,0ffh,004h,0ffh,032h,058h,001h,002h,001h,002h,030h,04bh,007h,0ffh,030h,07bh	; aec1  0...2X....0K..0{
	defb 001h,004h,001h,002h,0ffh,0ffh,006h,0ffh,02fh,07bh,001h,004h,002h,000h,0ffh,0ffh	; aed1  ......../{......
	defb 00ah,0ffh,017h,059h,001h,002h,002h,002h,00fh,050h,00bh,0ffh,00ch,059h,001h,002h	; aee1  ...Y.....P...Y..
	defb 006h,000h,004h,050h,008h,0ffh,00fh,03fh,001h,002h,003h,000h,000h,031h,009h,0ffh	; aef1  ...P...?.....1..
	defb 006h,03fh,001h,002h,003h,002h,000h,031h,002h,0ffh,01fh,03fh,001h,002h,004h,000h	; af01  .?.....1...?....
	defb 012h,031h,001h,0ffh,065h,016h,001h,002h,000h,000h,0ffh,008h,0ffh	; af11  .1..e........

; ----------------------------------------------------------------------
; DATOS cambios: los cambios del mapa por numero: 6 bytes (partida 0x96F1
;   cambio_entrada); 42 bytes = 7 x 6
;   0xaf1e..0xaf48  (42 bytes)
DATA_cambios:
	defb 00bh,06bh,079h,0b1h,048h,0afh,00bh,06bh,07ch,0b1h,048h,0afh,016h,064h,079h,0b1h	; af1e  .ky.H..k|.H..dy.
	defb 052h,0afh,016h,064h,07ch,0b1h,052h,0afh,058h,004h,079h,0b1h,05ch,0afh,042h,056h	; af2e  R..d|.R.X.y.\.BV
	defb 079h,0b1h,06eh,0afh,058h,006h,07fh,0b1h,078h,0afh	; af3e  y.n.X...x.

; ----------------------------------------------------------------------
; DATOS cambio_1_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 1 (partida 0x9733, 0x9746); tambien cambio_2_datos
;   0xaf48..0xaf52  (10 bytes)
DATA_cambio_1_datos:
	defb 002h,002h,08ch,08eh,08dh,08fh,010h,010h,024h,025h	; af48  ........$%

; ----------------------------------------------------------------------
; DATOS cambio_3_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 3 (partida 0x9733, 0x9746); tambien cambio_4_datos
;   0xaf52..0xaf5c  (10 bytes)
DATA_cambio_3_datos:
	defb 002h,002h,01bh,01bh,0e1h,0e1h,032h,033h,034h,035h	; af52  ......2345

; ----------------------------------------------------------------------
; DATOS cambio_5_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 5 (partida 0x9733, 0x9746)
;   0xaf5c..0xaf6e  (18 bytes)
DATA_cambio_5_datos:
	defb 002h,004h,089h,0aeh,0afh,083h,03ah,0b0h,0b1h,041h,089h,0b2h,0b3h,083h,0b4h,0b5h	; af5c  ......:..A......
	defb 0b6h,0b7h	; af6c

; ----------------------------------------------------------------------
; DATOS cambio_6_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 6 (partida 0x9733, 0x9746)
;   0xaf6e..0xaf78  (10 bytes)
DATA_cambio_6_datos:
	defb 002h,002h,078h,079h,072h,03fh,035h,036h,034h,03fh	; af6e  ..xyr?564?

; ----------------------------------------------------------------------
; DATOS cambio_7_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 7 (partida 0x9733, 0x9746)
;   0xaf78..0xafaa  (50 bytes)
DATA_cambio_7_datos:
	defb 004h,004h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h	; af78  ..AAAAAAAAAAAAAA
	defb 041h,041h,041h,030h,031h,041h,041h,032h,033h,041h,041h,041h,041h,041h,041h,041h	; af88  AAA01AA23AAAAAAA
	defb 041h,041h,030h,030h,030h,031h,032h,032h,032h,033h,026h,026h,026h,026h,00ah,00ah	; af98  AA00012223&&&&..
	defb 00ah,00ah	; afa8

; ----------------------------------------------------------------------
; DATOS cambios_fijos: los cambios del mapa que siempre corren: cuantos y 6
;   bytes cada uno (partida 0xA473); 1 bytes = 0 x 6 + 1 (00)
;   0xafaa..0xafab  (1 bytes)
DATA_cambios_fijos:
	defb 000h	; afaa

; ----------------------------------------------------------------------
; DATOS zonas: las zonas: 6 bytes (sonido, ?, fila, columna, alto, ancho;
;   partida 0x8A6B zonas_mira); 157 bytes = 26 x 6 + 0xFF (el final)
;   0xafab..0xb048  (157 bytes)
DATA_zonas:
	defb 052h,000h,06eh,02ah,001h,002h,007h,000h,06dh,00bh,001h,002h,007h,001h,064h,016h	; afab  R.n*....m.....d.
	defb 001h,002h,007h,002h,065h,016h,001h,002h,007h,003h,06ch,00bh,001h,002h,007h,004h	; afbb  ....e.....l.....
	defb 036h,028h,001h,002h,007h,004h,033h,058h,001h,002h,007h,004h,00eh,03fh,001h,002h	; afcb  6(....3X.....?..
	defb 007h,004h,018h,059h,001h,002h,053h,000h,01bh,03fh,001h,002h,053h,001h,06ch,045h	; afdb  ...Y..S..?..S.lE
	defb 001h,002h,053h,002h,01fh,03fh,001h,002h,053h,003h,01eh,03fh,001h,002h,053h,004h	; afeb  ..S..?..S..?..S.
	defb 06dh,045h,001h,002h,008h,000h,00dh,03fh,001h,002h,008h,001h,058h,041h,001h,004h	; affb  mE.....?....XA..
	defb 008h,002h,020h,057h,001h,006h,008h,003h,021h,057h,001h,006h,008h,004h,033h,027h	; b00b  .. W....!W....3'
	defb 002h,001h,009h,000h,006h,059h,001h,002h,009h,001h,05dh,04ah,001h,002h,009h,002h	; b01b  .....Y....]J....
	defb 05bh,03dh,001h,004h,009h,002h,059h,03eh,001h,004h,009h,002h,05bh,043h,001h,004h	; b02b  [=....Y>....[C..
	defb 009h,002h,05ah,047h,001h,004h,009h,003h,060h,011h,005h,001h,0ffh	; b03b  ..ZG....`....

; ----------------------------------------------------------------------
; DATOS rutinas: la tabla de rutinas de la sala (primera palabra de la lista
;   de guiones)
;   0xb048..0xb05c  (20 bytes)
DATA_rutinas:
	defb 062h,0b0h,0b2h,0b0h,0d2h,0b0h,0dch,0b0h,0e0h,0b0h,0eah,0b0h,0fah,0b0h,0fah,0b0h	; b048  b...............
	defb 08dh,0b0h,0a4h,0b0h	; b058

; ----------------------------------------------------------------------
; DATOS guiones: la lista de guiones: la palabra 0 es la tabla de rutinas, las
;   demas los guiones de actor (partida 0x9AC6 guion_llama, 0x9ADA
;   guion_actor)
;   0xb05c..0xb062  (6 bytes)
DATA_guiones:
	defb 048h,0b0h,0d0h,0b0h,092h,0b0h	; b05c

; ======================================================================
; CODIGO 0xb062..0xb063  (1 bytes)
; ======================================================================


sala_orden_0:		; La rutina 0 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 0; la tabla 0xB048)
	ret			;b062   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS dato_B063: lo nombra el codigo de la sala: ld hl,0b063h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB0B2
;   0xb063..0xb06a  (7 bytes)
DATA_dato_B063:
	defb 009h,03fh,002h,001h,002h,0ffh,000h	; b063

; ----------------------------------------------------------------------
; DATOS dato_B06A: lo nombra el codigo de la sala: ld hl,0b06ah; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB0B8
;   0xb06a..0xb071  (7 bytes)
DATA_dato_B06A:
	defb 009h,03bh,003h,001h,002h,0ffh,000h	; b06a

; ----------------------------------------------------------------------
; DATOS dato_B071: lo nombra el codigo de la sala: ld hl,0b071h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB0BE
;   0xb071..0xb078  (7 bytes)
DATA_dato_B071:
	defb 009h,03dh,003h,001h,002h,0ffh,000h	; b071

; ----------------------------------------------------------------------
; DATOS dato_B078: lo nombra el codigo de la sala: ld hl,0b078h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB0C4
;   0xb078..0xb07f  (7 bytes)
DATA_dato_B078:
	defb 009h,041h,003h,001h,002h,0ffh,000h	; b078

; ----------------------------------------------------------------------
; DATOS dato_B07F: lo nombra el codigo de la sala: ld hl,0b07fh; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB0CA
;   0xb07f..0xb08d  (14 bytes)
DATA_dato_B07F:
	defb 009h,043h,003h,001h,002h,0ffh,000h,032h,027h,005h,032h,027h,034h,001h	; b07f  .C.....2'.2'4.

; ======================================================================
; CODIGO 0xb08d..0xb092  (5 bytes)
; ======================================================================


sala_orden_8:		; La rutina 8 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 8; la tabla 0xB048)
	ld a,002h		;b08d   ; el jugador con el guion 2...
	jp jugador_guion		;b08f   ; ...desde el principio (0xB166)

; ----------------------------------------------------------------------
; DATOS guion_2: el guion de actor 2 (partida 0x9ADA guion_actor)
;   0xb092..0xb0a4  (18 bytes)
DATA_guion_2:
	defb 000h,087h,080h,00ah,007h,080h,00ch,097h,001h,002h,086h,088h,000h,003h,00bh,009h	; b092  ................
	defb 080h,0ffh	; b0a2

; ======================================================================
; CODIGO 0xb0a4..0xb0aa  (6 bytes)
; ======================================================================


sala_orden_9:		; La rutina 9 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 9; la tabla 0xB048)
	ld hl,0b0aah		;b0a4   ; la salida de 0xB0AA...
	jp 00218h		;b0a7   ; -> motor L_0218 | ...pedida (motor 0x0218 -> partida 0x98B6 salida_guion)

; ----------------------------------------------------------------------
; DATOS dato_B0AA: lo nombra el codigo de la sala: ld hl,0b0aah; se lo pasa a
;   0x0218 (motor -> partida 0x98B6 salida_guion): una salida pedida por la
;   sala, a 0xC208 en 0xB0A4
;   0xb0aa..0xb0b2  (8 bytes)
DATA_dato_B0AA:
	defb 0ffh,008h,035h,050h,000h,000h,02ch,041h	; b0aa  ..5P..,A

; ======================================================================
; CODIGO 0xb0b2..0xb0d0  (30 bytes)
; ======================================================================


sala_orden_1:		; La rutina 1 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 1; la tabla 0xB048)
	ld hl,0b063h		;b0b2   ; los actores sueltos de 0xB063...
	call 0022ah		;b0b5   ; -> motor L_022A | ...(motor 0x022A -> partida 0x9016 actor_suelto)
	ld hl,0b06ah		;b0b8   ; ...0xB06A...
	call 0022ah		;b0bb   ; -> motor L_022A
	ld hl,0b071h		;b0be   ; ...0xB071...
	call 0022ah		;b0c1   ; -> motor L_022A
	ld hl,0b078h		;b0c4   ; ...0xB078...
	call 0022ah		;b0c7   ; -> motor L_022A
	ld hl,0b07fh		;b0ca   ; ...y 0xB07F
	jp 0022ah		;b0cd   ; -> motor L_022A

; ----------------------------------------------------------------------
; DATOS guion_1: el guion de actor 1 (partida 0x9ADA guion_actor)
;   0xb0d0..0xb0d2  (2 bytes)
DATA_guion_1:
	defb 000h,0fdh	; b0d0

; ======================================================================
; CODIGO 0xb0d2..0xb0fe  (44 bytes)
; ======================================================================


sala_orden_2:		; La rutina 2 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 2; la tabla 0xB048)
	ld a,002h		;b0d2   ; se van los actores con +1 = 2...
	call se_van_todos		;b0d4   ; ...(0xB155)
	ld a,003h		;b0d7   ; ...y los de +1 = 3
	jp se_van_todos		;b0d9
sala_orden_3:		; La rutina 3 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 3; la tabla 0xB048)
	ld a,02eh		;b0dc   ; el combate con el enemigo 0x2E (0xB0EC)
	jr combate_con		;b0de
sala_orden_4:		; La rutina 4 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 4; la tabla 0xB048)
	ld a,002h		;b0e0   ; los actores con +1 = 2 pasan de tipo 8 a 7...
	call tipo_8_a_7_todos		;b0e2   ; ...(0xB147)
	ld a,003h		;b0e5   ; ...y los de +1 = 3
	jp tipo_8_a_7_todos		;b0e7
sala_orden_5:		; La rutina 5 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 5; la tabla 0xB048)
	ld a,03ah		;b0ea   ; el combate con el enemigo 0x3A
combate_con:		; El combate con el enemigo A, sin actor (0xC21C = 0xFF), y 0xC1A1 = 1: empieza (estado 8)
	ld (0c21dh),a		;b0ec   ; el enemigo
	ld a,0ffh		;b0ef   ; sin actor
	ld (0c21ch),a		;b0f1   ; 0xC21C combate_actor = A (el actor con el que empieza el combate (0xFF: un combate pedido con la variable 0x2056))
	ld a,001h		;b0f4   ; 0xC1A1 = 1
	ld (0c1a1h),a		;b0f6   ; 0xC1A1 pausa = A (distinto de 0: pausa (estado 8))
	ret			;b0f9   ; vuelve
sala_orden_6:		; La rutina 6 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 6; la tabla 0xB048)
	ld a,034h		;b0fa   ; el combate con el enemigo 0x34
	jr combate_con		;b0fc

; ----------------------------------------------------------------------
; DATOS cuadros: los cuadros: palabras a sus piezas (partida 0x9CE8 cuadro_de)
;   0xb0fe..0xb100  (2 bytes)
DATA_cuadros:
	defb 000h,0b1h	; b0fe

; ----------------------------------------------------------------------
; DATOS cuadro_1: las piezas del cuadro 1 (partida 0x9CE8 cuadro_de)
;   0xb100..0xb147  (71 bytes)
DATA_cuadro_1:
	defb 010h,0b1h,018h,0b1h,018h,0b1h,020h,0b1h,030h,0b1h,030h,0b1h,028h,0b1h,038h,0b1h	; b100  ...... .0.0.(.8.
	defb 0c1h,014h,050h,038h,060h,0c0h,000h,002h,001h,018h,020h,010h,020h,0d8h,020h,002h	; b110  ..P8`..... . . .
	defb 001h,018h,020h,008h,020h,0d0h,060h,002h,001h,020h,028h,010h,010h,0e0h,028h,002h	; b120  .. . .`.. (...(.
	defb 001h,020h,028h,010h,010h,0d8h,060h,002h,002h,018h,020h,010h,020h,0c0h,060h,002h	; b130  . (...`... . .`.
	defb 020h,028h,010h,010h,0e0h,028h,002h	; b140

; ======================================================================
; CODIGO 0xb147..0xb179  (50 bytes)
; ======================================================================


tipo_8_a_7_todos:		; Cada actor con +1 = A pasa de tipo 8 a 7 (partida 0x8051 -> 0x9493)
	push af			;b147   ; se guarda A
	call 08027h		;b148   ; -> partida L_8027 | IX = un actor con +1 = A (partida 0x9429 actor_con_1)
	jr c,L_B153		;b14b   ; no hay mas: fin
	call 08051h		;b14d   ; -> partida entrada_8051 | tipo 8 a 7 (partida 0x9493)
	pop af			;b150   ; A
	jr tipo_8_a_7_todos		;b151   ; otro
L_B153:
	pop af			;b153   ; A fuera de la pila
	ret			;b154   ; vuelve
se_van_todos:		; Cada actor con +1 = A se va: tipo 0 y un hueco mas (0xC337)
	push af			;b155   ; se guarda A
	call 08027h		;b156   ; -> partida L_8027 | IX = un actor con +1 = A (partida 0x9429 actor_con_1)
	pop bc			;b159   ; B = A
	ret c			;b15a   ; no hay mas: vuelve
	ld a,b			;b15b   ; A
	ld (ix+000h),000h		;b15c   ; tipo 0: se va
	ld hl,0c337h		;b160   ; un hueco mas...
	inc (hl)			;b163   ; ...(0xC337)
	jr se_van_todos		;b164   ; otro
jugador_guion:		; El jugador (0xC500) con el guion A desde el principio: +3, +0E y +5 a 0
	ld ix,0c500h		;b166   ; el jugador
	ld (ix+002h),a		;b16a   ; el guion
	xor a			;b16d   ; 0:
	ld (ix+003h),a		;b16e   ; la orden,
	ld (ix+00eh),a		;b171   ; la espera
	ld (ix+005h),a		;b174   ; y las repeticiones
	ret			;b177   ; vuelve
sala_gancho:		; La rutina de la sala (0xAE14): con A = 0 e IX = un actor, acarreo si se pinta en la tabla de bloques (partida 0x84AB); con A = 1, por cada bloque del actor (HL = fila y columna dentro, 0x84EB/0x84F4); y en el area 15 (0x8B9D)
	ret			;b178   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS cambio_1_lista: la lista de cuadros del cambio 1 (partida 0x975A);
;   tambien cambio_3_lista; tambien cambio_5_lista; tambien cambio_6_lista
;   0xb179..0xb17c  (3 bytes)
DATA_cambio_1_lista:
	defb 001h,001h,001h	; b179

; ----------------------------------------------------------------------
; DATOS cambio_2_lista: la lista de cuadros del cambio 2 (partida 0x975A);
;   tambien cambio_4_lista
;   0xb17c..0xb17f  (3 bytes)
DATA_cambio_2_lista:
	defb 001h,001h,000h	; b17c

; ----------------------------------------------------------------------
; DATOS cambio_7_lista: la lista de cuadros del cambio 7 (partida 0x975A); 7
;   cuadros y el 0 final
;   0xb17f..0xb187  (8 bytes)
DATA_cambio_7_lista:
	defb 002h,005h,001h,002h,002h,005h,001h,000h	; b17f  ........

; ----------------------------------------------------------------------
; DATOS listas_B187: 2 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb187..0xb19d  (22 bytes)
DATA_listas_B187:
	defb 003h,005h,001h,002h,003h,003h,005h,002h,001h,000h,004h,005h,001h,002h,003h,004h	; b187  ................
	defb 004h,005h,003h,002h,001h,000h	; b197

; ----------------------------------------------------------------------
; DATOS relleno_B19D: ceros hasta 0xB400
;   0xb19d..0xb400  (611 bytes)
DATA_relleno_B19D:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b19d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b20d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b21d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b22d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b23d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b24d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b25d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b26d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b27d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b28d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b29d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b30d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b31d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b32d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b33d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b34d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b35d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b36d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b37d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b38d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b39d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ed  ................
	defb 000h,000h,000h	; b3fd

; ----------------------------------------------------------------------
; DATOS actores: la lista de actores (partida 0x9460 entrada_n): 12 bytes,
;   0xFF separa las partes; 0xB400-0xB7FF va en la partida guardada (partidas
;   0xD12B); 1024 bytes = 85 x 12 + 4 (00 00 00 00)
;   0xb400..0xb800  (1024 bytes)
DATA_actores:
	defb 002h,032h,026h,006h,030h,03ah,01fh,029h,032h,026h,034h,000h,000h,036h,003h,004h	; b400  .2&.0:.)2&4..6..
	defb 030h,03ch,000h,010h,036h,003h,01ch,000h,000h,035h,00dh,004h,030h,03ch,008h,018h	; b410  0<..6....5..0<..
	defb 035h,00dh,00ch,000h,000h,035h,014h,004h,030h,03ch,010h,01ah,035h,014h,01dh,000h	; b420  5....5..0<..5...
	defb 000h,03eh,005h,004h,03ah,048h,000h,010h,03eh,005h,00ch,000h,000h,042h,01ah,004h	; b430  .>..:H..>....B..
	defb 03ah,048h,010h,020h,042h,01ah,01ch,000h,000h,045h,014h,004h,040h,04ch,008h,020h	; b440  :H. B....E..@L.
	defb 045h,014h,01dh,000h,000h,03fh,024h,004h,038h,046h,01fh,028h,03fh,024h,01ch,000h	; b450  E....?$.8F.(?$..
	defb 000h,03eh,02bh,004h,038h,046h,025h,030h,03eh,02bh,031h,000h,000h,048h,024h,004h	; b460  .>+.8F%0>+1..H$.
	defb 044h,04ch,020h,030h,048h,024h,01dh,000h,000h,04eh,025h,004h,048h,054h,020h,030h	; b470  DL 0H$...N%.HT 0
	defb 04eh,025h,031h,000h,000h,054h,023h,004h,050h,058h,020h,030h,054h,023h,00ch,000h	; b480  N%1..T#.PX 0T#..
	defb 000h,057h,028h,004h,054h,060h,020h,030h,057h,028h,01ch,000h,000h,04eh,004h,004h	; b490  .W(.T` 0W(...N..
	defb 048h,058h,000h,009h,04eh,004h,031h,000h,000h,04ch,00eh,004h,048h,058h,006h,014h	; b4a0  HX..N.1..L..HX..
	defb 04ch,00eh,031h,000h,000h,04fh,015h,004h,048h,058h,010h,018h,04fh,015h,031h,000h	; b4b0  L.1..O..HX..O.1.
	defb 000h,04ch,01ch,004h,048h,058h,014h,018h,04ch,01ch,00ch,000h,000h,057h,006h,004h	; b4c0  .L..HX..L....W..
	defb 050h,060h,000h,006h,057h,006h,01dh,000h,000h,05ch,004h,004h,054h,064h,002h,008h	; b4d0  P`..W....\..Td..
	defb 05ch,004h,01ch,000h,000h,060h,006h,004h,058h,068h,002h,008h,060h,006h,01dh,000h	; b4e0  \....`..Xh..`...
	defb 000h,060h,006h,004h,058h,068h,002h,008h,060h,006h,031h,000h,000h,061h,00dh,004h	; b4f0  .`..Xh..`.1..a..
	defb 05ch,064h,007h,010h,061h,00dh,01ch,000h,002h,062h,018h,004h,05ch,064h,010h,020h	; b500  \d..a....b..\d.
	defb 062h,018h,00ch,000h,000h,061h,024h,004h,05ch,064h,01fh,028h,061h,024h,00ch,000h	; b510  b....a$.\d.(a$..
	defb 000h,063h,028h,004h,05ch,064h,020h,030h,063h,028h,01dh,000h,000h,034h,038h,000h	; b520  .c(.\d 0c(...48.
	defb 030h,03ch,030h,040h,034h,038h,01eh,000h,000h,035h,03ch,000h,030h,03ch,038h,048h	; b530  0<0@48...5<.0<8H
	defb 035h,03ch,01eh,000h,000h,035h,04bh,000h,030h,03ch,040h,050h,035h,04bh,01eh,000h	; b540  5<...5K.0<@P5K..
	defb 002h,033h,050h,000h,030h,03ch,048h,055h,033h,050h,01eh,000h,000h,03eh,033h,000h	; b550  .3P.0<HU3P...>3.
	defb 038h,044h,030h,03ch,03eh,033h,01eh,000h,002h,03fh,03ah,000h,038h,044h,033h,040h	; b560  8D0<>3...?:.8D3@
	defb 03fh,03ah,01eh,000h,000h,044h,040h,000h,038h,048h,03ch,048h,044h,040h,01eh,000h	; b570  ?:...D@.8H<HD@..
	defb 002h,03eh,046h,000h,038h,046h,041h,04ch,03eh,046h,01eh,000h,000h,046h,046h,000h	; b580  .>F.8FAL>F...FF.
	defb 044h,04ch,040h,04ah,046h,046h,01eh,000h,000h,044h,04bh,000h,038h,048h,048h,050h	; b590  DL@JFF...DK.8HHP
	defb 044h,04bh,01eh,000h,000h,03eh,052h,000h,038h,046h,04fh,058h,03eh,052h,01eh,000h	; b5a0  DK...>R.8FOX>R..
	defb 000h,03fh,058h,000h,038h,046h,054h,05ch,03fh,058h,01eh,000h,002h,046h,059h,000h	; b5b0  .?X.8FT\?X...FY.
	defb 044h,049h,056h,05ch,046h,059h,01eh,000h,002h,048h,055h,000h,045h,04eh,04fh,05ch	; b5c0  DIV\FY...HU.ENO\
	defb 048h,055h,01eh,000h,000h,050h,058h,000h,04dh,054h,04fh,05ch,050h,058h,01eh,000h	; b5d0  HU...PX.MTO\PX..
	defb 000h,052h,053h,000h,04dh,058h,04eh,058h,052h,053h,01eh,000h,000h,057h,055h,000h	; b5e0  .RS.MXNXRS...WU.
	defb 050h,058h,04fh,05ch,057h,055h,01eh,000h,000h,04eh,04ch,000h,048h,056h,040h,050h	; b5f0  PXO\WU...NL.HV@P
	defb 04eh,04ch,01eh,000h,000h,04ch,044h,000h,048h,056h,03eh,048h,04ch,044h,01eh,000h	; b600  NL...LD.HV>HLD..
	defb 002h,04eh,03fh,000h,048h,056h,038h,043h,04eh,03fh,01eh,000h,000h,04eh,032h,000h	; b610  .N?.HV8CN?...N2.
	defb 048h,056h,030h,038h,04eh,032h,01eh,000h,000h,054h,034h,000h,04ch,05ch,030h,038h	; b620  HV08N2...T4.L\08
	defb 054h,034h,01eh,000h,002h,058h,032h,000h,050h,060h,030h,038h,058h,032h,01eh,000h	; b630  T4...X2.P`08X2..
	defb 000h,060h,033h,000h,058h,068h,030h,038h,060h,033h,01eh,000h,000h,061h,03ch,001h	; b640  .`3.Xh08`3...a<.
	defb 05ch,068h,037h,044h,061h,03ch,01fh,000h,002h,061h,045h,000h,05ch,068h,040h,050h	; b650  \h7Da<...aE.\h@P
	defb 061h,045h,01eh,000h,000h,062h,057h,001h,05ch,068h,050h,060h,062h,057h,01fh,000h	; b660  aE...bW.\hP`bW..
	defb 000h,062h,057h,000h,05ch,068h,050h,060h,062h,057h,01eh,000h,000h,061h,062h,001h	; b670  .bW.\hP`bW...ab.
	defb 05ch,068h,058h,068h,061h,062h,01fh,000h,000h,061h,06ah,000h,05ch,068h,060h,070h	; b680  \hXhab...aj.\h`p
	defb 061h,06ah,01eh,000h,000h,05ah,064h,001h,054h,05eh,058h,070h,05ah,064h,01fh,000h	; b690  aj...Zd.T^XpZd..
	defb 000h,05ah,074h,000h,054h,05eh,06ch,080h,05ah,074h,01eh,000h,000h,03ch,07ch,001h	; b6a0  .Zt.T^l.Zt...<|.
	defb 038h,040h,078h,080h,03ch,07ch,01fh,000h,002h,044h,07dh,001h,03fh,048h,078h,080h	; b6b0  8@x.<|...D}.?Hx.
	defb 044h,07dh,01fh,000h,000h,049h,07ch,001h,044h,050h,078h,080h,049h,07ch,01fh,000h	; b6c0  D}...I|.DPx.I|..
	defb 000h,00ch,06ah,001h,004h,013h,060h,070h,00ch,06ah,01fh,000h,000h,010h,067h,001h	; b6d0  ..j...`p.j....g.
	defb 008h,018h,060h,070h,010h,067h,01fh,000h,000h,011h,06ah,001h,010h,018h,060h,070h	; b6e0  ..`p.g....j...`p
	defb 011h,06ah,01fh,000h,000h,00ah,072h,001h,004h,010h,06fh,07ch,00ah,072h,01fh,000h	; b6f0  .j....r...o|.r..
	defb 000h,00bh,074h,001h,004h,010h,06fh,07ch,00bh,074h,01fh,000h,000h,012h,077h,001h	; b700  ..t...o|.t....w.
	defb 00fh,018h,06fh,07ch,012h,077h,01fh,000h,000h,00ch,07ch,001h,000h,010h,078h,080h	; b710  ..o|.w....|...x.
	defb 00ch,07ch,01fh,000h,000h,012h,07ch,001h,00ch,018h,078h,080h,012h,07ch,01fh,000h	; b720  .|....|...x..|..
	defb 002h,01bh,05ah,001h,018h,01fh,050h,060h,01bh,05ah,01fh,000h,002h,024h,05ah,001h	; b730  ..Z...P`.Z...$Z.
	defb 022h,030h,050h,060h,024h,05ah,01fh,000h,002h,026h,058h,001h,024h,02bh,050h,05ch	; b740  "0P`$Z...&X.$+P\
	defb 026h,058h,01fh,000h,000h,025h,05fh,001h,01fh,02bh,05ch,064h,025h,05fh,01fh,000h	; b750  &X...%_..+\d%_..
	defb 000h,01dh,061h,001h,018h,022h,05ch,068h,01dh,061h,01fh,000h,000h,024h,068h,001h	; b760  ..a.."\h.a...$h.
	defb 020h,02ch,064h,06ch,024h,068h,01fh,000h,000h,026h,06fh,001h,020h,02ch,068h,078h	; b770   ,dl$h...&o. ,hx
	defb 026h,06fh,01fh,000h,000h,024h,074h,001h,01ch,028h,070h,07ch,024h,074h,01fh,000h	; b780  &o...$t..(p|$t..
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b790  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7f0  ................
