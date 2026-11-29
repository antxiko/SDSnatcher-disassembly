; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - enem_d1_90 (se ejecuta en 0xAE00)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0ae00


; ----------------------------------------------------------------------
; DATOS fichas: las fichas: 7 bytes cada una (numero, DE = su lista, BC = sus
;   sucesos, HL = su dibujo) hasta un 0 (combate 0x8333 ficha_enemigo); 4
;   fichas
;   0xae00..0xae1d  (29 bytes)
DATA_fichas:
	defb 001h,07ch,0aeh,000h,000h,03bh,0afh,002h,0a1h,0aeh,000h,000h,0d3h,0afh,003h,0e6h	; ae00  .|..............
	defb 0aeh,000h,000h,0f7h,0b0h,035h,01dh,0aeh,000h,000h,0d3h,0afh,000h	; ae10  .....5.......

; ----------------------------------------------------------------------
; DATOS e35_lista: la lista del enemigo 0x35: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae1d..0xae29  (12 bytes)
DATA_e35_lista:
	defb 029h,0aeh,052h,0aeh,057h,0aeh,058h,0aeh,05bh,0aeh,060h,0aeh	; ae1d  ).R.W.X.[.`.

; ----------------------------------------------------------------------
; DATOS e35_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae29..0xae52  (41 bytes)
DATA_e35_partes:
	defb 005h,000h,000h,007h,003h,000h,018h,000h,000h,000h,003h,000h,000h,000h,016h,000h	; ae29  ................
	defb 000h,000h,000h,000h,000h,018h,022h,000h,000h,00ah,000h,000h,000h,000h,022h,000h	; ae39  ......".......".
	defb 000h,000h,003h,000h,000h,000h,016h,000h,000h	; ae49  .........

; ----------------------------------------------------------------------
; DATOS e35_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xae52..0xae57  (5 bytes)
DATA_e35_lista1:
	defb 002h,002h,002h,002h,004h	; ae52

; ----------------------------------------------------------------------
; DATOS e35_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xae57..0xae58  (1 bytes)
DATA_e35_lista2:
	defb 003h	; ae57

; ----------------------------------------------------------------------
; DATOS e35_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xae58..0xae5b  (3 bytes)
DATA_e35_lista3:
	defb 0ffh,0ffh,0ffh	; ae58

; ----------------------------------------------------------------------
; DATOS e35_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xae5b..0xae60  (5 bytes)
DATA_e35_lista4:
	defb 001h,000h,000h,061h,0aeh	; ae5b

; ======================================================================
; CODIGO 0xae60..0xae62  (2 bytes)
; ======================================================================


e35_herido:		; La palabra 5 del enemigo 0x35: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;ae60   ; nada: la rutina esta vacia
e35_parte_0:		; Al enemigo 0x35 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;ae61   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS sucesos_sin_ficha_AE62: una lista de sucesos (3 -> 0xAE66, hasta 0xFF)
;   que ninguna ficha apunta (BC = 0 en todas): su rutina no la llama nadie
;   0xae62..0xae66  (4 bytes)
DATA_sucesos_sin_ficha_AE62:
	defb 003h,066h,0aeh,0ffh	; ae62

; ======================================================================
; CODIGO 0xae66..0xae7c  (22 bytes)
; ======================================================================


e35_suceso_sin_ficha:		; Lo que haria el suceso 3 de la lista 0xAE62, que ninguna ficha apunta: con el bit 0 de +0E, el enemigo cambia por el 3 y luego por el 5 (0x400C, DE = 0x01FF)
	bit 0,(ix+00eh)		;ae66   ; el bit 0 de +0E?
	ret z			;ae6a   ; no: nada
	ld de,001ffh		;ae6b   ; DE = 0x01FF (donde sale, 0x400C)
	ld a,003h		;ae6e   ; el enemigo 3...
	call 0400ch		;ae70   ; -> pagina1_d1 L_400C | ...cambia por el primero (pagina1_d1 0x7EE0 enemigo_cambia_p)
	ld de,001ffh		;ae73   ; DE = 0x01FF
	ld a,005h		;ae76   ; el enemigo 5...
	call 0400ch		;ae78   ; -> pagina1_d1 L_400C | ...cambia otra vez
	ret			;ae7b   ; vuelve

; ----------------------------------------------------------------------
; DATOS e01_lista: la lista del enemigo 0x01: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae7c..0xae88  (12 bytes)
DATA_e01_lista:
	defb 088h,0aeh,091h,0aeh,096h,0aeh,097h,0aeh,09ah,0aeh,09fh,0aeh	; ae7c  ............

; ----------------------------------------------------------------------
; DATOS e01_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae88..0xae91  (9 bytes)
DATA_e01_partes:
	defb 001h,004h,004h,003h,002h,00ah,009h,000h,000h	; ae88  .........

; ----------------------------------------------------------------------
; DATOS e01_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xae91..0xae96  (5 bytes)
DATA_e01_lista1:
	defb 001h,002h,001h,001h,002h	; ae91

; ----------------------------------------------------------------------
; DATOS e01_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xae96..0xae97  (1 bytes)
DATA_e01_lista2:
	defb 001h	; ae96

; ----------------------------------------------------------------------
; DATOS e01_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xae97..0xae9a  (3 bytes)
DATA_e01_lista3:
	defb 0ffh,0ffh,0ffh	; ae97

; ----------------------------------------------------------------------
; DATOS e01_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xae9a..0xae9f  (5 bytes)
DATA_e01_lista4:
	defb 001h,000h,000h,0a0h,0aeh	; ae9a

; ======================================================================
; CODIGO 0xae9f..0xaea1  (2 bytes)
; ======================================================================


e01_herido:		; La palabra 5 del enemigo 0x01: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;ae9f   ; nada: la rutina esta vacia
e01_parte_0:		; Al enemigo 0x01 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;aea0   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e02_lista: la lista del enemigo 0x02: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaea1..0xaead  (12 bytes)
DATA_e02_lista:
	defb 0adh,0aeh,0d6h,0aeh,0dbh,0aeh,0dch,0aeh,0dfh,0aeh,0e4h,0aeh	; aea1  ............

; ----------------------------------------------------------------------
; DATOS e02_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaead..0xaed6  (41 bytes)
DATA_e02_partes:
	defb 005h,000h,000h,005h,003h,000h,013h,000h,000h,000h,003h,000h,000h,000h,012h,000h	; aead  ................
	defb 000h,000h,000h,000h,000h,013h,01bh,000h,000h,006h,000h,000h,000h,000h,01bh,000h	; aebd  ................
	defb 000h,000h,003h,000h,000h,000h,012h,000h,000h	; aecd  .........

; ----------------------------------------------------------------------
; DATOS e02_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaed6..0xaedb  (5 bytes)
DATA_e02_lista1:
	defb 002h,002h,002h,001h,003h	; aed6

; ----------------------------------------------------------------------
; DATOS e02_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaedb..0xaedc  (1 bytes)
DATA_e02_lista2:
	defb 002h	; aedb

; ----------------------------------------------------------------------
; DATOS e02_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaedc..0xaedf  (3 bytes)
DATA_e02_lista3:
	defb 0ffh,0ffh,0ffh	; aedc

; ----------------------------------------------------------------------
; DATOS e02_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaedf..0xaee4  (5 bytes)
DATA_e02_lista4:
	defb 001h,000h,000h,0e5h,0aeh	; aedf

; ======================================================================
; CODIGO 0xaee4..0xaee6  (2 bytes)
; ======================================================================


e02_herido:		; La palabra 5 del enemigo 0x02: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;aee4   ; nada: la rutina esta vacia
e02_parte_0:		; Al enemigo 0x02 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;aee5   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e03_lista: la lista del enemigo 0x03: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaee6..0xaef2  (12 bytes)
DATA_e03_lista:
	defb 0f2h,0aeh,02bh,0afh,030h,0afh,031h,0afh,034h,0afh,039h,0afh	; aee6  ..+.0.1.4.9.

; ----------------------------------------------------------------------
; DATOS e03_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaef2..0xaf2b  (57 bytes)
DATA_e03_partes:
	defb 007h,000h,000h,000h,002h,000h,014h,000h,004h,000h,002h,000h,000h,000h,008h,000h	; aef2  ................
	defb 000h,000h,002h,000h,000h,000h,008h,000h,000h,000h,000h,00ah,000h,007h,014h,000h	; af02  ................
	defb 000h,00eh,000h,000h,000h,007h,014h,000h,000h,000h,002h,000h,000h,000h,008h,000h	; af12  ................
	defb 000h,000h,002h,000h,000h,000h,008h,000h,000h	; af22  .........

; ----------------------------------------------------------------------
; DATOS e03_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf2b..0xaf30  (5 bytes)
DATA_e03_lista1:
	defb 002h,003h,002h,003h,005h	; af2b

; ----------------------------------------------------------------------
; DATOS e03_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf30..0xaf31  (1 bytes)
DATA_e03_lista2:
	defb 004h	; af30

; ----------------------------------------------------------------------
; DATOS e03_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf31..0xaf34  (3 bytes)
DATA_e03_lista3:
	defb 0ffh,0ffh,0ffh	; af31

; ----------------------------------------------------------------------
; DATOS e03_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf34..0xaf39  (5 bytes)
DATA_e03_lista4:
	defb 001h,000h,000h,03ah,0afh	; af34

; ======================================================================
; CODIGO 0xaf39..0xaf3b  (2 bytes)
; ======================================================================


e03_herido:		; La palabra 5 del enemigo 0x03: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af39   ; nada: la rutina esta vacia
e03_parte_0:		; Al enemigo 0x03 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af3a   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e01_dibujo: el dibujo del enemigo 0x01: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xaf3b..0xaf63  (40 bytes)
DATA_e01_dibujo:
	defb 063h,0afh,073h,0afh,083h,0afh,0c5h,0afh,0c5h,0afh,0c6h,0afh,002h,003h,000h,000h	; af3b  c.s.............
	defb 000h,000h,000h,001h,001h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af4b  ................
	defb 001h,000h,000h,001h,000h,001h,001h,001h	; af5b  ........

; ----------------------------------------------------------------------
; DATOS e01_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xaf63..0xaf73  (16 bytes)
DATA_e01_dib0:
	defb 000h,000h,001h,002h,000h,003h,000h,007h,004h,005h,008h,009h,006h,000h,00ah,000h	; af63  ................

; ----------------------------------------------------------------------
; DATOS e01_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xaf73..0xaf83  (16 bytes)
DATA_e01_dib1:
	defb 000h,000h,000h,000h,000h,015h,000h,007h,016h,017h,019h,01ah,018h,000h,01bh,000h	; af73  ................

; ----------------------------------------------------------------------
; DATOS e01_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xaf83..0xafc5  (66 bytes)
DATA_e01_dib2:
	defb 005h,000h,001h,002h,003h,0ffh,08fh,0afh,0a1h,0afh,0b3h,0afh,001h,0ffh,000h,000h	; af83  ................
	defb 00bh,002h,000h,00ch,000h,00eh,00dh,005h,008h,009h,006h,000h,00ah,000h,001h,0ffh	; af93  ................
	defb 000h,000h,00bh,00fh,000h,00ch,000h,00eh,00dh,010h,012h,013h,011h,000h,014h,000h	; afa3  ................
	defb 001h,0ffh,000h,000h,001h,00fh,000h,003h,000h,007h,004h,010h,008h,009h,011h,000h	; afb3  ................
	defb 014h,000h	; afc3

; ----------------------------------------------------------------------
; DATOS e01_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xafc5..0xafd3  (14 bytes)
DATA_e01_dib3:
	defb 0ffh,0ceh,0afh,0d2h,0afh,0d2h,0afh,0d2h,0afh,0feh,01ch,017h,0ffh,0ffh	; afc5  ..............

; ----------------------------------------------------------------------
; DATOS e02_dibujo: el dibujo del enemigo 0x02: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xafd3..0xb013  (64 bytes)
DATA_e02_dibujo:
	defb 013h,0b0h,047h,0b0h,07bh,0b0h,0e9h,0b0h,0e9h,0b0h,0eah,0b0h,003h,006h,002h,000h	; afd3  ..G.{...........
	defb 000h,000h,000h,005h,001h,005h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h	; afe3  ................
	defb 000h,000h,000h,002h,003h,003h,005h,000h,002h,002h,004h,004h,005h,005h,000h,000h	; aff3  ................
	defb 001h,000h,000h,000h,002h,002h,023h,023h,005h,005h,002h,002h,004h,004h,005h,005h	; b003  ......##........

; ----------------------------------------------------------------------
; DATOS e02_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb013..0xb047  (52 bytes)
DATA_e02_dib0:
	defb 01ch,01dh,01eh,01fh,000h,000h,000h,000h,020h,021h,027h,028h,000h,030h,03bh,03ch	; b013  ........ !'(.0.<
	defb 031h,032h,03dh,000h,022h,023h,029h,02ah,024h,025h,02bh,02ch,033h,034h,03eh,03fh	; b023  12=."#)*$%+,34>?
	defb 035h,036h,040h,041h,000h,026h,02dh,02eh,000h,000h,02fh,000h,037h,038h,000h,042h	; b033  56@A.&-.../.78.B
	defb 039h,03ah,043h,000h	; b043

; ----------------------------------------------------------------------
; DATOS e02_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb047..0xb07b  (52 bytes)
DATA_e02_dib1:
	defb 000h,000h,058h,059h,000h,000h,000h,000h,05ah,05bh,05dh,05eh,000h,062h,000h,06dh	; b047  ..XY....Z[]^.b.m
	defb 063h,064h,06eh,000h,022h,023h,029h,02ah,024h,025h,02bh,02ch,065h,066h,06fh,070h	; b057  cdn."#)*$%+,efop
	defb 067h,068h,071h,072h,000h,05ch,05fh,060h,000h,000h,061h,000h,069h,06ah,000h,073h	; b067  ghqr.\_`..a.ij.s
	defb 06bh,06ch,074h,000h	; b077

; ----------------------------------------------------------------------
; DATOS e02_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb07b..0xb0e9  (110 bytes)
DATA_e02_dib2:
	defb 002h,000h,001h,002h,003h,0ffh,087h,0b0h,091h,0b0h,0bdh,0b0h,004h,0ffh,033h,034h	; b07b  ..............34
	defb 03eh,075h,035h,036h,076h,041h,002h,005h,004h,0ffh,000h,000h,000h,047h,044h,000h	; b08b  >u56vA.......GD.
	defb 048h,049h,04ch,04dh,000h,053h,04eh,04fh,054h,000h,045h,046h,04ah,04bh,000h,000h	; b09b  HILM.SNOT.EFJK..
	defb 000h,000h,050h,051h,000h,055h,052h,000h,056h,057h,033h,034h,03eh,077h,035h,036h	; b0ab  ..PQ.UR.VW34>w56
	defb 078h,041h,002h,005h,004h,0ffh,000h,000h,000h,047h,044h,000h,048h,049h,04ch,04dh	; b0bb  xA.......GD.HILM
	defb 000h,053h,04eh,04fh,054h,000h,045h,046h,04ah,04bh,000h,000h,000h,000h,050h,051h	; b0cb  .SNOT.EFJK....PQ
	defb 000h,055h,052h,000h,056h,057h,033h,034h,03eh,075h,035h,036h,076h,041h	; b0db  .UR.VW34>u56vA

; ----------------------------------------------------------------------
; DATOS e02_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb0e9..0xb0f7  (14 bytes)
DATA_e02_dib3:
	defb 0ffh,0f2h,0b0h,0f6h,0b0h,0f6h,0b0h,0f6h,0b0h,0feh,007h,028h,0ffh,0ffh	; b0e9  ...........(..

; ----------------------------------------------------------------------
; DATOS e03_dibujo: el dibujo del enemigo 0x03: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb0f7..0xb131  (58 bytes)
DATA_e03_dibujo:
	defb 031h,0b1h,05dh,0b1h,089h,0b1h,090h,0b1h,0a5h,0b1h,0a6h,0b1h,003h,005h,001h,000h	; b0f7  1.].............
	defb 000h,000h,010h,007h,004h,007h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h	; b107  ................
	defb 000h,002h,002h,004h,003h,003h,000h,006h,005h,007h,000h,000h,000h,001h,000h,000h	; b117  ................
	defb 002h,002h,024h,003h,003h,006h,006h,005h,007h,007h	; b127  ..$.......

; ----------------------------------------------------------------------
; DATOS e03_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb131..0xb15d  (44 bytes)
DATA_e03_dib0:
	defb 079h,07ah,07bh,07ch,000h,07dh,085h,086h,07eh,07fh,087h,088h,082h,083h,08bh,08ch	; b131  yz{|.}..~.......
	defb 084h,000h,08dh,08eh,080h,081h,089h,08ah,091h,092h,097h,098h,000h,000h,000h,000h	; b141  ................
	defb 08fh,090h,095h,096h,093h,094h,099h,09ah,000h,000h,000h,000h	; b151  ............

; ----------------------------------------------------------------------
; DATOS e03_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb15d..0xb189  (44 bytes)
DATA_e03_dib1:
	defb 000h,000h,0a5h,0a6h,000h,0a7h,000h,000h,0a8h,0a9h,0abh,0ach,0aah,000h,0aeh,0afh	; b15d  ................
	defb 000h,000h,000h,000h,080h,081h,089h,08ah,0b1h,0b2h,000h,000h,000h,000h,000h,000h	; b16d  ................
	defb 000h,0b0h,000h,000h,0b3h,000h,0b4h,000h,000h,000h,000h,000h	; b17d  ............

; ----------------------------------------------------------------------
; DATOS e03_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb189..0xb190  (7 bytes)
DATA_e03_dib2:
	defb 005h,000h,001h,0ffh,08fh,0b1h,0ffh	; b189

; ----------------------------------------------------------------------
; DATOS e03_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb190..0xb192  (2 bytes)
DATA_e03_dib3:
	defb 092h,0b1h	; b190

; ----------------------------------------------------------------------
; DATOS e03_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb192..0xb1a5  (19 bytes)
DATA_e03_dib3_1:
	defb 006h,007h,0ffh,000h,000h,09fh,0a0h,09bh,09ch,0a1h,000h,09dh,09eh,000h,0a2h,000h	; b192  ................
	defb 000h,0a3h,0a4h	; b1a2

; ----------------------------------------------------------------------
; DATOS e03_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb1a5..0xb600  (1115 bytes)
DATA_e03_dib4:
	defb 0ffh,0aeh,0b1h,0b7h,0b1h,0b7h,0b1h,0b7h,0b1h,001h,001h,001h,001h,0feh,019h,028h	; b1a5  ...............(
	defb 000h,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1b5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1c5  ................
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
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3f5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b405  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b415  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b425  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b435  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b445  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b455  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b465  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b475  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b485  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b495  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4a5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4b5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4c5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4d5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4e5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4f5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b505  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b515  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b525  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b535  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b545  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b555  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b565  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b575  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b585  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b595  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5a5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5b5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5c5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5d5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5e5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5f5  ...........
