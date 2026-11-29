; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d2_49 (se ejecuta en 0xAE00)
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
	defb 01dh,0aeh,000h,0b4h,02eh,0afh,053h,0aeh,086h,0aeh,047h,0b0h,020h,0b1h,000h,000h	; ae00  ......S...G. ...
	defb 098h,0b1h,02fh,0aeh,098h,0b1h,027h,0aeh	; ae10  ../...'.

; ----------------------------------------------------------------------
; DATOS modos: los modos de las partes: 5 bytes por modo (partida 0x99E0
;   parte_modo, lista fija 0xAE18); 5 bytes = 1 x 5
;   0xae18..0xae1d  (5 bytes)
DATA_modos:
	defb 000h,02ch,044h,001h,00bh	; ae18

; ----------------------------------------------------------------------
; DATOS partes: las partes de la sala: modo y limites (partida 0x99B4
;   parte_prepara); 10 bytes = 2 x 5
;   0xae1d..0xae27  (10 bytes)
DATA_partes:
	defb 000h,0ffh,028h,0ffh,050h,000h,027h,050h,0ffh,049h	; ae1d  ..(.P.'P.I

; ----------------------------------------------------------------------
; DATOS paletas: las paletas de las partes: 8 bytes por parte (partida 0x9A59
;   parte_paleta); 8 bytes = 1 x 8
;   0xae27..0xae2f  (8 bytes)
DATA_paletas:
	defb 022h,002h,001h,003h,050h,002h,002h,006h	; ae27  "...P...

; ----------------------------------------------------------------------
; DATOS clases: las clases de actor: 6 bytes (partida 0x8FB7 clase); 36 bytes
;   = 6 x 6
;   0xae2f..0xae53  (36 bytes)
DATA_clases:
	defb 022h,020h,000h,004h,022h,000h,023h,040h,000h,006h,081h,000h,023h,070h,000h,006h	; ae2f  " ..".#@....#p..
	defb 081h,000h,022h,0a0h,000h,006h,081h,000h,022h,0c1h,000h,004h,023h,000h,022h,0e1h	; ae3f  .."....."...#.".
	defb 000h,004h,023h,000h	; ae4f

; ----------------------------------------------------------------------
; DATOS salidas: las salidas: 10 bytes cada una hasta 0xFF (partida 0x8B00
;   salidas_mira); 51 bytes = 5 x 10 + 0xFF (el final)
;   0xae53..0xae86  (51 bytes)
DATA_salidas:
	defb 010h,00ch,027h,01ch,001h,002h,000h,000h,016h,00eh,000h,0ffh,002h,026h,001h,002h	; ae53  ..'..........&..
	defb 000h,005h,000h,018h,004h,0ffh,00fh,041h,001h,002h,000h,002h,005h,032h,000h,018h	; ae63  .......A.....2..
	defb 031h,004h,001h,002h,001h,002h,028h,000h,002h,0ffh,036h,03dh,001h,002h,001h,000h	; ae73  1.....(...6=....
	defb 02ch,02ah,0ffh	; ae83

; ----------------------------------------------------------------------
; DATOS cambios: los cambios del mapa por numero: 6 bytes (partida 0x96F1
;   cambio_entrada); 72 bytes = 12 x 6
;   0xae86..0xaece  (72 bytes)
DATA_cambios:
	defb 029h,040h,00ch,0afh,0fdh,0afh,029h,040h,00ch,0afh,0b3h,0afh,01ch,026h,09fh,0b1h	; ae86  )@....)@.....&..
	defb 0f4h,0aeh,01ch,026h,0a3h,0b1h,0f4h,0aeh,02bh,040h,09fh,0b1h,0e0h,0aeh,02bh,040h	; ae96  ...&....+@....+@
	defb 0a3h,0b1h,0e0h,0aeh,00ah,040h,099h,0b1h,002h,0afh,00ah,040h,099h,0b1h,002h,0afh	; aea6  .....@.....@....
	defb 01dh,046h,09fh,0b1h,0e0h,0aeh,01dh,046h,0a3h,0b1h,0e0h,0aeh,009h,03eh,09fh,0b1h	; aeb6  .F.....F.....>..
	defb 0e0h,0aeh,009h,03eh,0a3h,0b1h,0e0h,0aeh	; aec6  ...>....

; ----------------------------------------------------------------------
; DATOS dato_AECE: lo nombra el codigo de la sala: ld de,0aeceh en 0xB191
;   0xaece..0xaee0  (18 bytes)
DATA_dato_AECE:
	defb 000h,000h,016h,0afh,020h,0afh,026h,000h,09fh,0b1h,0e0h,0aeh,026h,000h,0a3h,0b1h	; aece  .... .&.....&...
	defb 0e0h,0aeh	; aede

; ----------------------------------------------------------------------
; DATOS cambio_5_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 5 (partida 0x9733, 0x9746); tambien cambio_6_datos;
;   tambien cambio_9_datos; tambien cambio_10_datos; tambien cambio_11_datos;
;   tambien cambio_12_datos; tambien cambio_14_datos; tambien cambio_15_datos
;   0xaee0..0xaef4  (20 bytes)
DATA_cambio_5_datos:
	defb 003h,002h,003h,004h,0b4h,0b5h,0b6h,0b7h,004h,040h,0b5h,042h,0b7h,03bh,040h,040h	; aee0  .........@.B..@@
	defb 040h,042h,040h,03bh	; aef0

; ----------------------------------------------------------------------
; DATOS cambio_3_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 3 (partida 0x9733, 0x9746); tambien cambio_4_datos
;   0xaef4..0xaf02  (14 bytes)
DATA_cambio_3_datos:
	defb 002h,002h,010h,026h,0e9h,0eah,026h,040h,0eah,042h,040h,040h,040h,042h	; aef4  ...&..&@.B@@@B

; ----------------------------------------------------------------------
; DATOS cambio_7_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 7 (partida 0x9733, 0x9746); tambien cambio_8_datos
;   0xaf02..0xaf0c  (10 bytes)
DATA_cambio_7_datos:
	defb 002h,002h,0f0h,0f1h,0f2h,0f3h,0b7h,0bah,040h,040h	; af02  ........@@

; ----------------------------------------------------------------------
; DATOS cambio_1_lista: la lista de cuadros del cambio 1 (partida 0x975A);
;   tambien cambio_2_lista; 2 cuadros y el 0 final
;   0xaf0c..0xaf0f  (3 bytes)
DATA_cambio_1_lista:
	defb 004h,008h,000h	; af0c

; ----------------------------------------------------------------------
; DATOS listas_AF0F: 2 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xaf0f..0xaf16  (7 bytes)
DATA_listas_AF0F:
	defb 001h,002h,003h,002h,002h,000h,001h	; af0f

; ----------------------------------------------------------------------
; DATOS cambio_13_lista: la lista de cuadros del cambio 13 (partida 0x975A); 2
;   cuadros y el 0 final
;   0xaf16..0xaf19  (3 bytes)
DATA_cambio_13_lista:
	defb 008h,001h,000h	; af16

; ----------------------------------------------------------------------
; DATOS listas_AF19: 2 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xaf19..0xaf20  (7 bytes)
DATA_listas_AF19:
	defb 001h,000h,001h,001h,002h,002h,002h	; af19

; ----------------------------------------------------------------------
; DATOS cambio_13_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 13 (partida 0x9733, 0x9746)
;   0xaf20..0xaf2e  (14 bytes)
DATA_cambio_13_datos:
	defb 002h,002h,01fh,01eh,063h,064h,01fh,01eh,051h,052h,01fh,022h,0d3h,0d4h	; af20  ....cd..QR."..

; ----------------------------------------------------------------------
; DATOS cambios_fijos: los cambios del mapa que siempre corren: cuantos y 6
;   bytes cada uno (partida 0xA473); 1 bytes = 0 x 6 + 1 (16)
;   0xaf2e..0xaf2f  (1 bytes)
DATA_cambios_fijos:
	defb 016h	; af2e

; ----------------------------------------------------------------------
; DATOS dato_AF2F: lo nombra el codigo de la sala: ld hl,0af2fh en 0xB18A
;   0xaf2f..0xafb3  (132 bytes)
DATA_dato_AF2F:
	defb 004h,008h,012h,0afh,020h,0afh,014h,008h,012h,0afh,020h,0afh,024h,000h,012h,0afh	; af2f  .... ..... .$...
	defb 020h,0afh,028h,000h,012h,0afh,020h,0afh,023h,007h,012h,0afh,020h,0afh,027h,007h	; af3f   .(... .#... .'.
	defb 012h,0afh,020h,0afh,042h,000h,012h,0afh,020h,0afh,044h,000h,012h,0afh,020h,0afh	; af4f  .. .B... .D... .
	defb 046h,000h,012h,0afh,020h,0afh,04ch,000h,012h,0afh,020h,0afh,008h,017h,012h,0afh	; af5f  F... .L... .....
	defb 020h,0afh,00ch,017h,012h,0afh,020h,0afh,029h,016h,012h,0afh,020h,0afh,02dh,016h	; af6f   ..... .)... .-.
	defb 012h,0afh,020h,0afh,011h,01fh,012h,0afh,020h,0afh,015h,01fh,012h,0afh,020h,0afh	; af7f  .. ..... ..... .
	defb 003h,028h,012h,0afh,020h,0afh,009h,028h,012h,0afh,020h,0afh,03bh,028h,012h,0afh	; af8f  .(.. ..(.. ..(..
	defb 020h,0afh,03dh,028h,012h,0afh,020h,0afh,02ah,02eh,012h,0afh,020h,0afh,02eh,02eh	; af9f   .=(.. .*... ...
	defb 012h,0afh,020h,0afh	; afaf

; ----------------------------------------------------------------------
; DATOS cambio_2_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 2 (partida 0x9733, 0x9746)
;   0xafb3..0xaffd  (74 bytes)
DATA_cambio_2_datos:
	defb 003h,006h,0a8h,0a3h,0a4h,0a8h,0a8h,0a8h,0a8h,0a5h,0a6h,0a8h,0a8h,0a8h,03bh,0a1h	; afb3  ................
	defb 0a2h,040h,040h,040h,0a3h,0a4h,0a8h,0a8h,0a8h,0a8h,0a5h,0a6h,0a8h,0a8h,0a8h,0a8h	; afc3  .@@@............
	defb 0a1h,0a2h,040h,040h,040h,040h,0a3h,0a4h,0a8h,042h,0a8h,0a8h,0a5h,0a6h,0a8h,03bh	; afd3  ..@@@@...B......
	defb 0a8h,0a8h,0a1h,0a2h,040h,040h,040h,040h,0a3h,0a4h,040h,042h,0a8h,0a8h,0a5h,0a6h	; afe3  ....@@@@..@B....
	defb 040h,03bh,0a8h,0a8h,0a1h,0a2h,040h,040h,040h,040h	; aff3  @.....@@@@

; ----------------------------------------------------------------------
; DATOS cambio_1_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 1 (partida 0x9733, 0x9746)
;   0xaffd..0xb047  (74 bytes)
DATA_cambio_1_datos:
	defb 003h,006h,0a8h,0a8h,0a8h,0a3h,0a4h,0a8h,0a8h,0a8h,0a8h,0a5h,0a6h,0a8h,040h,040h	; affd  ..............@@
	defb 03bh,0a1h,0a2h,040h,0a8h,0a8h,0a8h,0a8h,0a3h,0a4h,0a8h,0a8h,0a8h,0a8h,0a5h,0a6h	; b00d  ...@............
	defb 040h,040h,040h,03bh,0a1h,0a2h,0a8h,0a8h,042h,0a8h,0a3h,0a4h,0a8h,0a8h,03bh,0a8h	; b01d  @@@.....B.......
	defb 0a5h,0a6h,040h,040h,040h,03bh,0a1h,0a2h,0a8h,0a8h,040h,042h,0a3h,0a4h,0a8h,0a8h	; b02d  ..@@@.....@B....
	defb 040h,042h,0a5h,0a6h,040h,040h,040h,03bh,0a1h,0a2h	; b03d  @B..@@@...

; ----------------------------------------------------------------------
; DATOS zonas: las zonas: 6 bytes (sonido, ?, fila, columna, alto, ancho;
;   partida 0x8A6B zonas_mira); 217 bytes = 36 x 6 + 0xFF (el final)
;   0xb047..0xb120  (217 bytes)
DATA_zonas:
	defb 03ch,007h,042h,00ah,001h,002h,03eh,000h,02bh,01ch,004h,002h,043h,000h,00dh,075h	; b047  <.B...>.+...C..u
	defb 001h,002h,02ah,000h,026h,01ch,001h,002h,02ah,001h,049h,01dh,001h,002h,02ah,002h	; b057  ..*.&...*.I...*.
	defb 046h,01dh,001h,002h,02ah,003h,041h,009h,001h,002h,02ah,004h,03eh,009h,001h,002h	; b067  F...*.A...*.>...
	defb 02ah,005h,003h,026h,001h,002h,02ah,006h,002h,026h,001h,002h,02ah,007h,042h,02bh	; b077  *..&..*..&..*.B+
	defb 001h,002h,02ah,008h,016h,06fh,001h,002h,02bh,000h,00bh,004h,001h,002h,02bh,001h	; b087  ..*..o..+.....+.
	defb 00bh,014h,001h,002h,02bh,002h,003h,024h,001h,002h,02bh,003h,003h,028h,001h,002h	; b097  ....+..$..+..(..
	defb 02bh,004h,00ah,023h,001h,002h,02bh,005h,00ah,027h,001h,002h,02bh,006h,003h,042h	; b0a7  +..#..+..'..+..B
	defb 001h,002h,02bh,007h,003h,044h,001h,002h,02bh,008h,003h,046h,001h,002h,02bh,009h	; b0b7  ..+..D..+..F..+.
	defb 003h,04ch,001h,002h,02bh,00ah,01ah,008h,001h,002h,02bh,00bh,01ah,00ch,001h,002h	; b0c7  .L..+.....+.....
	defb 02bh,00ch,019h,029h,001h,002h,02bh,00dh,019h,02dh,001h,002h,02bh,00eh,022h,011h	; b0d7  +..)..+..-..+.".
	defb 001h,002h,02bh,00fh,022h,015h,001h,002h,02bh,010h,02bh,003h,001h,002h,02bh,011h	; b0e7  ..+."...+.+...+.
	defb 02bh,009h,001h,002h,02bh,012h,02bh,03bh,001h,002h,02bh,013h,02bh,03dh,001h,002h	; b0f7  +...+.+...+.+=..
	defb 02bh,014h,031h,02ah,001h,002h,02bh,015h,031h,02eh,001h,002h,05dh,000h,042h,02dh	; b107  +.1*..+.1...].B-
	defb 001h,002h,05dh,001h,042h,029h,001h,002h,0ffh	; b117  ..].B)...

; ----------------------------------------------------------------------
; DATOS guiones: la lista de guiones: la palabra 0 es la tabla de rutinas, las
;   demas los guiones de actor (partida 0x9AC6 guion_llama, 0x9ADA
;   guion_actor)
;   0xb120..0xb124  (4 bytes)
DATA_guiones:
	defb 024h,0b1h,024h,0b1h	; b120

; ----------------------------------------------------------------------
; DATOS rutinas: la tabla de rutinas de la sala (primera palabra de la lista
;   de guiones)
;   0xb124..0xb140  (28 bytes)
DATA_rutinas:
	defb 040h,0b1h,040h,0b1h,041h,0b1h,047h,0b1h,040h,0b1h,040h,0b1h,040h,0b1h,040h,0b1h	; b124  @.@.A.G.@.@.@.@.
	defb 040h,0b1h,040h,0b1h,040h,0b1h,040h,0b1h,05dh,0b1h,051h,0b1h	; b134  @.@.@.@.].Q.

; ======================================================================
; CODIGO 0xb140..0xb14d  (13 bytes)
; ======================================================================


sala_orden_0:		; La rutina 0 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 0; la tabla 0xB124)
	ret			;b140   ; nada: la rutina esta vacia
sala_orden_2:		; La rutina 2 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 2; la tabla 0xB124)
	ld hl,0b14dh		;b141   ; la salida de 0xB14D...
	jp 00218h		;b144   ; -> motor L_0218 | ...pedida (motor 0x0218 -> partida 0x98B6 salida_guion)
sala_orden_3:		; La rutina 3 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 3; la tabla 0xB124)
	ld hl,0b14fh		;b147   ; la salida de 0xB14F...
	jp 00218h		;b14a   ; -> motor L_0218 | ...pedida

; ----------------------------------------------------------------------
; DATOS dato_B14D: lo nombra el codigo de la sala: ld hl,0b14dh; se lo pasa a
;   0x0218 (motor -> partida 0x98B6 salida_guion): una salida pedida por la
;   sala, a 0xC208 en 0xB141
;   0xb14d..0xb14f  (2 bytes)
DATA_dato_B14D:
	defb 003h,018h	; b14d

; ----------------------------------------------------------------------
; DATOS dato_B14F: lo nombra el codigo de la sala: ld hl,0b14fh; se lo pasa a
;   0x0218 (motor -> partida 0x98B6 salida_guion): una salida pedida por la
;   sala, a 0xC208 en 0xB147
;   0xb14f..0xb151  (2 bytes)
DATA_dato_B14F:
	defb 009h,018h	; b14f

; ======================================================================
; CODIGO 0xb151..0xb199  (72 bytes)
; ======================================================================


sala_orden_13:		; La rutina 13 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 13; la tabla 0xB124)
	call cambio_fijo_objeto		;b151   ; el cambio fijo del objeto (0xB169)
	ret c			;b154   ; no vale: nada
	ld a,00dh		;b155   ; 0xC090 = 0x0D...
	ld (0c090h),a		;b157
	jp 00206h		;b15a   ; -> motor L_0206 | ...el cambio 0x0D del mapa, sin esperar a pintarlo (motor 0x0206 -> 0x3137)
sala_orden_12:		; La rutina 12 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 12; la tabla 0xB124)
	call cambio_fijo_objeto		;b15d   ; el cambio fijo del objeto (0xB169)
	ret c			;b160   ; no vale: nada
	ld a,00dh		;b161   ; 0xC090 = 0x0D...
	ld (0c090h),a		;b163
	jp 00203h		;b166   ; -> motor L_0203 | ...el cambio 0x0D del mapa, pintandolo hasta que acaba (motor 0x0203 -> 0x3117)
cambio_fijo_objeto:		; Con N = 0xC092 (1-0x16; si no, acarreo): el estado del cambio fijo N (0xC237 + 2 x (N - 1)) = 0xFF, 0 y la esquina de su entrada (0xAF2F + 6 x (N - 1)) a 0xAECE
	ld a,(0c092h)		;b169   ; 0xC092 (partida 0x9908 objeto_usa)...
	and a			;b16c   ; ...0?
	scf			;b16d   ; acarreo...
	ret z			;b16e   ; ...si: no vale
	cp 017h		;b16f   ; 0x17 o mas?
	ccf			;b171   ; acarreo...
	ret c			;b172   ; ...si: no vale
	dec a			;b173   ; desde 0
	push af			;b174   ; se guarda
	add a,a			;b175   ; x 2
	ld e,a			;b176   ; DE = 2 x (N - 1)
	ld d,000h		;b177
	ld hl,0c237h		;b179   ; + 0xC237: su estado
	add hl,de			;b17c
	ld (hl),0ffh		;b17d   ; 0xFF...
	inc hl			;b17f
	ld (hl),000h		;b180   ; ...y 0
	pop af			;b182   ; N - 1
	ld d,a			;b183   ; x 6...
	add a,a			;b184
	add a,d			;b185
	add a,a			;b186
	ld e,a			;b187   ; DE = 6 x (N - 1)
	ld d,000h		;b188
	ld hl,0af2fh		;b18a   ; + 0xAF2F (la primera entrada de los cambios fijos)
	add hl,de			;b18d
	ld bc,00002h		;b18e   ; 2 bytes, la esquina...
	ld de,0aeceh		;b191   ; ...a 0xAECE
	ldir		;b194
	and a			;b196   ; sin acarreo: vale
	ret			;b197   ; vuelve
sala_gancho:		; La rutina de la sala (0xAE14): con A = 0 e IX = un actor, acarreo si se pinta en la tabla de bloques (partida 0x84AB); con A = 1, por cada bloque del actor (HL = fila y columna dentro, 0x84EB/0x84F4); y en el area 15 (0x8B9D)
	ret			;b198   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS cambio_7_lista: la lista de cuadros del cambio 7 (partida 0x975A);
;   tambien cambio_8_lista
;   0xb199..0xb19f  (6 bytes)
DATA_cambio_7_lista:
	defb 001h,001h,001h,001h,001h,000h	; b199

; ----------------------------------------------------------------------
; DATOS cambio_3_lista: la lista de cuadros del cambio 3 (partida 0x975A);
;   tambien cambio_5_lista; tambien cambio_9_lista; tambien cambio_11_lista;
;   tambien cambio_14_lista
;   0xb19f..0xb1a3  (4 bytes)
DATA_cambio_3_lista:
	defb 002h,005h,001h,002h	; b19f

; ----------------------------------------------------------------------
; DATOS cambio_4_lista: la lista de cuadros del cambio 4 (partida 0x975A);
;   tambien cambio_6_lista; tambien cambio_10_lista; tambien cambio_12_lista;
;   tambien cambio_15_lista; 3 cuadros y el 0 final
;   0xb1a3..0xb1a7  (4 bytes)
DATA_cambio_4_lista:
	defb 002h,005h,001h,000h	; b1a3

; ----------------------------------------------------------------------
; DATOS listas_B1A7: 2 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb1a7..0xb1bd  (22 bytes)
DATA_listas_B1A7:
	defb 003h,005h,001h,002h,003h,003h,005h,002h,001h,000h,004h,005h,001h,002h,003h,004h	; b1a7  ................
	defb 004h,005h,003h,002h,001h,000h	; b1b7

; ----------------------------------------------------------------------
; DATOS relleno_B1BD: ceros hasta 0xB400
;   0xb1bd..0xb400  (579 bytes)
DATA_relleno_B1BD:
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
	defb 000h,00ch,008h,004h,00bh,010h,000h,011h,000h,000h,03ch,001h,000h,00bh,028h,004h	; b400  ..........<...(.
	defb 009h,010h,022h,035h,000h,000h,03ch,003h,000h,00ch,04ch,004h,003h,012h,04ah,050h	; b410  .."5..<...L...JP
	defb 000h,000h,03ch,005h,000h,01ch,010h,004h,01ah,020h,006h,018h,000h,000h,03ch,002h	; b420  ..<...... ....<.
	defb 000h,023h,00bh,005h,021h,028h,006h,015h,000h,000h,03ch,000h,000h,01ch,030h,004h	; b430  .#..!(....<...0.
	defb 019h,020h,029h,035h,000h,000h,03ch,004h,000h,018h,047h,004h,014h,01eh,044h,04ah	; b440  . )5..<...G...DJ
	defb 000h,000h,03ch,006h,0ffh,000h,018h,01ch,000h,00fh,01dh,01ah,01fh,000h,000h,03fh	; b450  ..<............?
	defb 003h,000h,021h,023h,000h,01ah,026h,021h,027h,000h,000h,03fh,004h,000h,04bh,010h	; b460  ..!#..&!'..?..K.
	defb 000h,048h,050h,00bh,017h,000h,000h,03fh,000h,000h,03bh,028h,000h,038h,03fh,01fh	; b470  .HP....?...(.8?.
	defb 02dh,000h,000h,03fh,001h,000h,040h,03ch,000h,03bh,046h,039h,03fh,000h,000h,03fh	; b480  -..?..@<..F9?..?
	defb 002h,002h,005h,005h,001h,000h,00eh,000h,010h,005h,005h,016h,000h,000h,005h,00ch	; b490  ................
	defb 001h,000h,00eh,008h,018h,005h,00ch,016h,000h,000h,00ch,00ch,001h,008h,010h,007h	; b4a0  ................
	defb 013h,00ch,00ch,016h,000h,000h,014h,007h,001h,00fh,01ah,000h,010h,014h,007h,016h	; b4b0  ................
	defb 000h,002h,015h,010h,001h,00fh,01ah,008h,018h,015h,010h,016h,000h,000h,01dh,00ah	; b4c0  ................
	defb 001h,019h,020h,007h,012h,01dh,00ah,016h,000h,000h,01ch,013h,001h,017h,020h,00fh	; b4d0  .. ........... .
	defb 019h,01ch,013h,016h,000h,000h,024h,00ah,001h,01fh,028h,005h,010h,024h,00ah,016h	; b4e0  ......$...(..$..
	defb 000h,002h,004h,02eh,001h,000h,008h,02ah,038h,004h,02eh,016h,000h,000h,004h,036h	; b4f0  .......*8......6
	defb 001h,000h,008h,030h,040h,004h,036h,016h,000h,000h,00bh,02eh,001h,007h,010h,029h	; b500  ...0@.6........)
	defb 038h,00bh,02eh,016h,000h,002h,00bh,035h,001h,007h,010h,030h,03bh,00bh,035h,016h	; b510  8......5...0..5.
	defb 000h,000h,00eh,03ch,001h,008h,018h,03ah,040h,00eh,03ch,016h,000h,000h,00bh,042h	; b520  ...<...:@.<....B
	defb 001h,003h,010h,03fh,049h,00bh,042h,016h,000h,002h,012h,023h,001h,00dh,016h,01fh	; b530  ...?I.B....#....
	defb 030h,012h,023h,016h,000h,000h,013h,02ch,001h,00dh,018h,025h,036h,013h,02ch,016h	; b540  0.#....,...%6.,.
	defb 000h,000h,012h,032h,001h,00dh,018h,02fh,03ah,012h,032h,016h,000h,002h,00dh,04dh	; b550  ...2.../:.2....M
	defb 001h,004h,018h,048h,050h,00dh,04dh,016h,000h,000h,01ch,04ch,002h,010h,020h,048h	; b560  ...HP.M....L.. H
	defb 050h,01ch,04ch,017h,000h,000h,01ch,02ch,001h,019h,020h,028h,034h,01ch,02ch,016h	; b570  P.L....,.. (4.,.
	defb 000h,000h,01bh,034h,001h,017h,020h,02fh,03ah,01bh,034h,016h,000h,000h,018h,042h	; b580  ...4.. /:.4....B
	defb 002h,014h,020h,040h,048h,018h,042h,017h,000h,000h,01bh,041h,001h,016h,020h,040h	; b590  .. @H.B....A.. @
	defb 048h,01bh,041h,016h,000h,002h,01ch,047h,002h,00eh,020h,044h,04ch,01ch,047h,017h	; b5a0  H.A....G.. DL.G.
	defb 000h,002h,024h,02eh,001h,01fh,028h,028h,038h,024h,02eh,016h,000h,000h,023h,039h	; b5b0  ..$...((8$....#9
	defb 001h,01fh,028h,030h,040h,023h,039h,016h,000h,000h,024h,043h,001h,01fh,028h,038h	; b5c0  ..(0@#9...$C..(8
	defb 04ch,024h,043h,016h,000h,000h,02dh,00eh,002h,027h,030h,00bh,012h,02dh,00eh,017h	; b5d0  L$C...-..'0..-..
	defb 000h,000h,02eh,014h,002h,027h,034h,011h,018h,02eh,014h,017h,000h,000h,034h,014h	; b5e0  .....'4.......4.
	defb 003h,030h,038h,00ch,018h,034h,014h,018h,000h,000h,03ch,004h,002h,036h,03eh,000h	; b5f0  .08..4....<..6>.
	defb 010h,03ch,004h,017h,000h,000h,03ah,00ch,003h,037h,03eh,008h,018h,03ah,00ch,018h	; b600  .<....:..7>..:..
	defb 000h,000h,044h,004h,002h,03eh,048h,000h,008h,044h,004h,017h,000h,000h,04ah,003h	; b610  ..D..>H..D....J.
	defb 002h,046h,050h,000h,008h,04ah,003h,017h,000h,000h,02ch,01eh,002h,020h,030h,018h	; b620  .FP..J....,.. 0.
	defb 030h,02ch,01eh,017h,000h,002h,034h,01ch,002h,02eh,038h,018h,028h,034h,01ch,017h	; b630  0,....4...8.(4..
	defb 000h,000h,034h,025h,002h,02eh,038h,01fh,029h,034h,025h,017h,000h,002h,02fh,036h	; b640  ..4%..8.)4%.../6
	defb 002h,020h,038h,032h,038h,02fh,036h,017h,000h,000h,035h,035h,002h,02eh,040h,032h	; b650  . 828/6...55..@2
	defb 038h,035h,035h,017h,000h,000h,02dh,03eh,002h,02bh,030h,038h,040h,02dh,03eh,017h	; b660  855...->.+08@->.
	defb 000h,002h,02eh,045h,002h,020h,038h,041h,048h,02eh,045h,017h,000h,002h,03bh,043h	; b670  ...E. 8AH.E....C
	defb 002h,030h,044h,040h,048h,03bh,043h,017h,000h,000h,042h,044h,002h,038h,048h,040h	; b680  .0D@H.C...BD.8H@
	defb 048h,042h,044h,017h,000h,002h,04bh,043h,002h,040h,050h,040h,048h,04bh,043h,017h	; b690  HBD...KC.@P@HKC.
	defb 000h,000h,04ah,03ch,002h,046h,050h,038h,040h,04ah,03ch,017h,000h,002h,04ah,031h	; b6a0  ..J<.FP8@J<...J1
	defb 002h,046h,050h,028h,038h,04ah,031h,017h,000h,000h,04bh,024h,002h,046h,050h,020h	; b6b0  .FP(8J1...K$.FP
	defb 030h,04bh,024h,017h,000h,000h,04bh,01ch,002h,048h,050h,018h,028h,04bh,01ch,017h	; b6c0  0K$...K..HP.(K..
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6d0  ................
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
