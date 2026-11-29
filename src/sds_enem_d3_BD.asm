; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - enem_d3_BD (se ejecuta en 0xAE00)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0ae00


; ----------------------------------------------------------------------
; DATOS fichas: las fichas: 7 bytes cada una (numero, DE = su lista, BC = sus
;   sucesos, HL = su dibujo) hasta un 0 (combate 0x8333 ficha_enemigo); 5
;   fichas
;   0xae00..0xae24  (36 bytes)
DATA_fichas:
	defb 022h,024h,0aeh,000h,000h,0dch,0afh,023h,091h,0aeh,000h,000h,0eeh,0b0h,038h,0feh	; ae00  "$.....#......8.
	defb 0aeh,000h,000h,033h,0b2h,039h,053h,0afh,000h,000h,030h,0b3h,03bh,0a8h,0afh,0cdh	; ae10  ...3.9S...0.....
	defb 0afh,05dh,0b4h,000h	; ae20

; ----------------------------------------------------------------------
; DATOS e22_lista: la lista del enemigo 0x22: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae24..0xae30  (12 bytes)
DATA_e22_lista:
	defb 030h,0aeh,081h,0aeh,086h,0aeh,087h,0aeh,08ah,0aeh,08fh,0aeh	; ae24  0...........

; ----------------------------------------------------------------------
; DATOS e22_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae30..0xae81  (81 bytes)
DATA_e22_partes:
	defb 00ah,000h,000h,000h,04ch,000h,09eh,000h,02dh,000h,000h,000h,000h,093h,09eh,000h	; ae30  ....L...-.......
	defb 000h,000h,000h,07bh,000h,000h,09eh,000h,000h,000h,000h,000h,000h,000h,09eh,000h	; ae40  ...{............
	defb 000h,000h,01dh,000h,000h,000h,069h,000h,000h,000h,013h,000h,000h,000h,069h,000h	; ae50  ......i.......i.
	defb 000h,040h,000h,000h,000h,000h,09eh,000h,000h,000h,000h,067h,000h,000h,09eh,000h	; ae60  .@.........g....
	defb 000h,000h,013h,000h,000h,000h,069h,000h,000h,000h,01dh,000h,000h,000h,069h,000h	; ae70  ......i.......i.
	defb 000h	; ae80

; ----------------------------------------------------------------------
; DATOS e22_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xae81..0xae86  (5 bytes)
DATA_e22_lista1:
	defb 01ch,01bh,01ch,01fh,03dh	; ae81

; ----------------------------------------------------------------------
; DATOS e22_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xae86..0xae87  (1 bytes)
DATA_e22_lista2:
	defb 02dh	; ae86

; ----------------------------------------------------------------------
; DATOS e22_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xae87..0xae8a  (3 bytes)
DATA_e22_lista3:
	defb 0ffh,0ffh,040h	; ae87

; ----------------------------------------------------------------------
; DATOS e22_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xae8a..0xae8f  (5 bytes)
DATA_e22_lista4:
	defb 001h,000h,000h,090h,0aeh	; ae8a

; ======================================================================
; CODIGO 0xae8f..0xae91  (2 bytes)
; ======================================================================


e22_herido:		; La palabra 5 del enemigo 0x22: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;ae8f   ; nada: la rutina esta vacia
e22_parte_0:		; Al enemigo 0x22 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;ae90   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e23_lista: la lista del enemigo 0x23: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae91..0xae9d  (12 bytes)
DATA_e23_lista:
	defb 09dh,0aeh,0eeh,0aeh,0f3h,0aeh,0f4h,0aeh,0f7h,0aeh,0fch,0aeh	; ae91  ............

; ----------------------------------------------------------------------
; DATOS e23_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae9d..0xaeee  (81 bytes)
DATA_e23_partes:
	defb 00ah,000h,023h,000h,02eh,000h,0cbh,000h,000h,000h,000h,04ah,000h,000h,0ffh,000h	; ae9d  ..#........J....
	defb 000h,01eh,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,055h,0ffh,000h	; aead  .............U..
	defb 000h,000h,000h,000h,000h,080h,0d6h,000h,000h,000h,000h,04ah,000h,000h,0ffh,000h	; aebd  ...........J....
	defb 000h,000h,023h,000h,000h,000h,0cbh,000h,000h,000h,017h,000h,000h,000h,0cbh,000h	; aecd  ..#.............
	defb 000h,02dh,000h,000h,000h,000h,0ffh,000h,000h,000h,017h,000h,000h,000h,0cbh,000h	; aedd  .-..............
	defb 000h	; aeed

; ----------------------------------------------------------------------
; DATOS e23_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaeee..0xaef3  (5 bytes)
DATA_e23_lista1:
	defb 01dh,01eh,018h,01bh,035h	; aeee

; ----------------------------------------------------------------------
; DATOS e23_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaef3..0xaef4  (1 bytes)
DATA_e23_lista2:
	defb 02eh	; aef3

; ----------------------------------------------------------------------
; DATOS e23_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaef4..0xaef7  (3 bytes)
DATA_e23_lista3:
	defb 0ffh,0ffh,0ffh	; aef4

; ----------------------------------------------------------------------
; DATOS e23_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaef7..0xaefc  (5 bytes)
DATA_e23_lista4:
	defb 001h,000h,000h,0fdh,0aeh	; aef7

; ======================================================================
; CODIGO 0xaefc..0xaefe  (2 bytes)
; ======================================================================


e23_herido:		; La palabra 5 del enemigo 0x23: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;aefc   ; nada: la rutina esta vacia
e23_parte_0:		; Al enemigo 0x23 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;aefd   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e38_lista: la lista del enemigo 0x38: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaefe..0xaf0a  (12 bytes)
DATA_e38_lista:
	defb 00ah,0afh,043h,0afh,048h,0afh,049h,0afh,04ch,0afh,051h,0afh	; aefe  ..C.H.I.L.Q.

; ----------------------------------------------------------------------
; DATOS e38_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaf0a..0xaf43  (57 bytes)
DATA_e38_partes:
	defb 007h,000h,000h,000h,060h,040h,0ffh,000h,000h,064h,000h,000h,000h,040h,0ffh,000h	; af0a  ....`@...d...@..
	defb 000h,000h,000h,000h,000h,009h,04fh,000h,000h,000h,000h,05ah,000h,025h,0abh,000h	; af1a  ......O....Z.%..
	defb 000h,000h,000h,000h,000h,009h,04fh,000h,000h,000h,038h,000h,000h,000h,0b0h,000h	; af2a  ......O...8.....
	defb 000h,000h,038h,000h,000h,000h,0b0h,000h,000h	; af3a  ..8......

; ----------------------------------------------------------------------
; DATOS e38_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf43..0xaf48  (5 bytes)
DATA_e38_lista1:
	defb 01ch,01eh,021h,01eh,03ah	; af43

; ----------------------------------------------------------------------
; DATOS e38_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf48..0xaf49  (1 bytes)
DATA_e38_lista2:
	defb 02fh	; af48

; ----------------------------------------------------------------------
; DATOS e38_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf49..0xaf4c  (3 bytes)
DATA_e38_lista3:
	defb 0ffh,0ffh,0ffh	; af49

; ----------------------------------------------------------------------
; DATOS e38_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf4c..0xaf51  (5 bytes)
DATA_e38_lista4:
	defb 001h,000h,000h,052h,0afh	; af4c

; ======================================================================
; CODIGO 0xaf51..0xaf53  (2 bytes)
; ======================================================================


e38_herido:		; La palabra 5 del enemigo 0x38: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af51   ; nada: la rutina esta vacia
e38_parte_0:		; Al enemigo 0x38 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af52   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e39_lista: la lista del enemigo 0x39: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaf53..0xaf5f  (12 bytes)
DATA_e39_lista:
	defb 05fh,0afh,098h,0afh,09dh,0afh,09eh,0afh,0a1h,0afh,0a6h,0afh	; af53  _...........

; ----------------------------------------------------------------------
; DATOS e39_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaf5f..0xaf98  (57 bytes)
DATA_e39_partes:
	defb 007h,000h,000h,000h,050h,04ch,0ffh,000h,000h,043h,000h,000h,000h,04ch,0ffh,000h	; af5f  ....PL...C...L..
	defb 000h,000h,000h,000h,000h,00ah,05dh,000h,000h,000h,000h,000h,000h,00ah,05dh,000h	; af6f  ......].......].
	defb 000h,000h,000h,05ah,000h,02bh,0cah,000h,000h,000h,03ah,000h,000h,000h,0cfh,000h	; af7f  ...Z.+....:.....
	defb 000h,000h,03ah,000h,000h,000h,0cfh,000h,000h	; af8f  ..:......

; ----------------------------------------------------------------------
; DATOS e39_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf98..0xaf9d  (5 bytes)
DATA_e39_lista1:
	defb 01eh,01eh,01eh,01eh,03ah	; af98

; ----------------------------------------------------------------------
; DATOS e39_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf9d..0xaf9e  (1 bytes)
DATA_e39_lista2:
	defb 02fh	; af9d

; ----------------------------------------------------------------------
; DATOS e39_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf9e..0xafa1  (3 bytes)
DATA_e39_lista3:
	defb 0ffh,0ffh,0ffh	; af9e

; ----------------------------------------------------------------------
; DATOS e39_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xafa1..0xafa6  (5 bytes)
DATA_e39_lista4:
	defb 001h,000h,000h,0a7h,0afh	; afa1

; ======================================================================
; CODIGO 0xafa6..0xafa8  (2 bytes)
; ======================================================================


e39_herido:		; La palabra 5 del enemigo 0x39: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;afa6   ; nada: la rutina esta vacia
e39_parte_0:		; Al enemigo 0x39 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;afa7   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e3B_lista: la lista del enemigo 0x3B: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xafa8..0xafb4  (12 bytes)
DATA_e3B_lista:
	defb 0b4h,0afh,0bdh,0afh,0c2h,0afh,0c3h,0afh,0c6h,0afh,0cbh,0afh	; afa8  ............

; ----------------------------------------------------------------------
; DATOS e3B_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xafb4..0xafbd  (9 bytes)
DATA_e3B_partes:
	defb 001h,051h,057h,04ch,038h,0beh,0b4h,000h,000h	; afb4  .QWL8....

; ----------------------------------------------------------------------
; DATOS e3B_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xafbd..0xafc2  (5 bytes)
DATA_e3B_lista1:
	defb 019h,019h,019h,019h,031h	; afbd

; ----------------------------------------------------------------------
; DATOS e3B_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xafc2..0xafc3  (1 bytes)
DATA_e3B_lista2:
	defb 028h	; afc2

; ----------------------------------------------------------------------
; DATOS e3B_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xafc3..0xafc6  (3 bytes)
DATA_e3B_lista3:
	defb 0ffh,0ffh,0ffh	; afc3

; ----------------------------------------------------------------------
; DATOS e3B_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xafc6..0xafcb  (5 bytes)
DATA_e3B_lista4:
	defb 001h,000h,000h,0cch,0afh	; afc6

; ======================================================================
; CODIGO 0xafcb..0xafcd  (2 bytes)
; ======================================================================


e3B_herido:		; La palabra 5 del enemigo 0x3B: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;afcb   ; nada: la rutina esta vacia
e3B_parte_0:		; Al enemigo 0x3B le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;afcc   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e3B_sucesos: los sucesos del enemigo 0x3B: byte y rutina, 3 bytes cada
;   uno, hasta 0xFF (pagina1_d1 0x7F83 ficha_bc)
;   0xafcd..0xafd1  (4 bytes)
DATA_e3B_sucesos:
	defb 000h,0d1h,0afh,0ffh	; afcd

; ======================================================================
; CODIGO 0xafd1..0xafdc  (11 bytes)
; ======================================================================


e3B_suceso_0:		; El suceso 0 del enemigo 0x3B (pagina1_d1 0x7F83 ficha_bc, lista 0xAFCD)
	ld a,001h		;afd1   ; 0xC2BB = 1: se acaba el combate
	ld (0c2bbh),a		;afd3
	ld a,021h		;afd6   ; el aviso 0x21...
	call 04006h		;afd8   ; -> pagina1_d1 L_4006 | ...(pagina1_d1 0x59C3)
	ret			;afdb   ; vuelve

; ----------------------------------------------------------------------
; DATOS e22_dibujo: el dibujo del enemigo 0x22: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xafdc..0xb020  (68 bytes)
DATA_e22_dibujo:
	defb 020h,0b0h,060h,0b0h,0a0h,0b0h,0b9h,0b0h,0d1h,0b0h,0d2h,0b0h,004h,005h,005h,000h	; afdc   .`.............
	defb 000h,000h,002h,00ah,003h,004h,008h,007h,000h,000h,004h,001h,000h,001h,002h,003h	; afec  ................
	defb 000h,000h,004h,007h,003h,000h,005h,006h,007h,009h,00ah,005h,006h,008h,009h,00ah	; affc  ................
	defb 000h,001h,022h,003h,000h,000h,004h,047h,023h,000h,005h,046h,027h,049h,00ah,005h	; b00c  .."....G#..F'I..
	defb 006h,008h,009h,00ah	; b01c

; ----------------------------------------------------------------------
; DATOS e22_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb020..0xb060  (64 bytes)
DATA_e22_dib0:
	defb 047h,048h,04dh,04eh,049h,04ah,04fh,050h,04bh,04ch,051h,052h,057h,058h,05dh,05eh	; b020  GHMNIJOPKLQRWX]^
	defb 053h,054h,059h,05ah,05fh,060h,068h,069h,071h,072h,07ah,07bh,061h,062h,06ah,06bh	; b030  STYZ_`hiqrz{abjk
	defb 073h,074h,07ch,07dh,055h,056h,05bh,05ch,063h,064h,06ch,06dh,075h,076h,07eh,07fh	; b040  st|}UV[\cdlmuv~.
	defb 065h,066h,06eh,06fh,077h,078h,080h,081h,060h,067h,069h,070h,072h,079h,07bh,082h	; b050  efnowx..`gipry{.

; ----------------------------------------------------------------------
; DATOS e22_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb060..0xb0a0  (64 bytes)
DATA_e22_dib1:
	defb 000h,000h,000h,089h,049h,04ah,04fh,050h,000h,000h,000h,08ah,057h,058h,05dh,05eh	; b060  ....IJOP....WX]^
	defb 000h,08bh,000h,08ch,000h,08dh,000h,08fh,000h,090h,000h,097h,061h,062h,06ah,06bh	; b070  ............abjk
	defb 091h,092h,098h,000h,055h,056h,05bh,05ch,063h,064h,06ch,06dh,093h,094h,000h,000h	; b080  ....UV[\cdlm....
	defb 065h,066h,06eh,06fh,095h,096h,000h,099h,08eh,000h,08fh,000h,090h,000h,097h,000h	; b090  efno............

; ----------------------------------------------------------------------
; DATOS e22_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb0a0..0xb0b9  (25 bytes)
DATA_e22_dib2:
	defb 001h,000h,001h,0ffh,0a6h,0b0h,005h,00ah,0ffh,05fh,085h,068h,086h,071h,087h,07ah	; b0a0  ........._.h.q.z
	defb 088h,085h,067h,086h,070h,087h,079h,088h,082h	; b0b0  ..g.p.y..

; ----------------------------------------------------------------------
; DATOS e22_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb0b9..0xb0bd  (4 bytes)
DATA_e22_dib3:
	defb 0bdh,0b0h,0c7h,0b0h	; b0b9

; ----------------------------------------------------------------------
; DATOS e22_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb0bd..0xb0c7  (10 bytes)
DATA_e22_dib3_1:
	defb 003h,0ffh,04bh,083h,051h,052h,057h,058h,05dh,05eh	; b0bd  ..K.QRWX]^

; ----------------------------------------------------------------------
; DATOS e22_dib3_2: la lista 2 de la dib3, hasta 0xFF
;   0xb0c7..0xb0d1  (10 bytes)
DATA_e22_dib3_2:
	defb 003h,0ffh,04bh,083h,051h,084h,057h,058h,05dh,05eh	; b0c7  ..K.Q.WX]^

; ----------------------------------------------------------------------
; DATOS e22_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb0d1..0xb0ee  (29 bytes)
DATA_e22_dib4:
	defb 0ffh,0dah,0b0h,0e5h,0b0h,0e9h,0b0h,0eah,0b0h,000h,001h,0feh,005h,03ah,002h,0feh	; b0d1  .............:..
	defb 00ch,03ah,002h,0ffh,0feh,034h,026h,0ffh,0ffh,0feh,017h,015h,0ffh	; b0e1  .:...4&......

; ----------------------------------------------------------------------
; DATOS e23_dibujo: el dibujo del enemigo 0x23: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb0ee..0xb13c  (78 bytes)
DATA_e23_dibujo:
	defb 03ch,0b1h,084h,0b1h,0cch,0b1h,0ebh,0b1h,01bh,0b2h,01ch,0b2h,005h,005h,005h,000h	; b0ee  <...............
	defb 000h,000h,000h,00ah,002h,002h,006h,002h,000h,000h,000h,000h,000h,000h,000h,000h	; b0fe  ................
	defb 000h,000h,002h,003h,006h,000h,000h,002h,004h,006h,000h,001h,002h,005h,006h,007h	; b10e  ................
	defb 008h,008h,009h,00ah,00ah,000h,002h,000h,006h,000h,000h,002h,023h,006h,000h,000h	; b11e  ............#...
	defb 042h,024h,026h,000h,001h,022h,025h,046h,007h,008h,048h,049h,02ah,00ah	; b12e  B$&.."%F..HI*.

; ----------------------------------------------------------------------
; DATOS e23_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb13c..0xb184  (72 bytes)
DATA_e23_dib0:
	defb 0aeh,0afh,0b8h,0b9h,000h,000h,000h,000h,000h,000h,09ch,09dh,0a2h,0a3h,0a8h,0a9h	; b13c  ................
	defb 0b0h,0b1h,0bah,0bbh,09ah,09bh,09eh,09fh,0a4h,0a5h,0aah,0abh,0b2h,0b3h,0bch,0bdh	; b14c  ................
	defb 000h,000h,000h,000h,000h,000h,0a0h,0a1h,0a6h,0a7h,0ach,0adh,0b4h,0b5h,0beh,0bfh	; b15c  ................
	defb 0b6h,0b7h,0c0h,0c1h,0c2h,0c3h,0cch,0cdh,0c4h,0c5h,0ceh,0cfh,0c6h,0c7h,0d0h,0d1h	; b16c  ................
	defb 0c8h,0c9h,0d2h,0d3h,0cah,0cbh,0d4h,0d5h	; b17c  ........

; ----------------------------------------------------------------------
; DATOS e23_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb184..0xb1cc  (72 bytes)
DATA_e23_dib1:
	defb 000h,000h,000h,0fah,000h,000h,000h,000h,000h,000h,000h,0f8h,0a2h,0a3h,0a8h,0a9h	; b184  ................
	defb 0b0h,0b1h,0bah,0bbh,09ah,09bh,09eh,09fh,0a4h,0a5h,0aah,0abh,0b2h,0b3h,0bch,0bdh	; b194  ................
	defb 000h,000h,000h,000h,000h,000h,0f9h,000h,0a6h,0a7h,0ach,0adh,0b4h,0b5h,0beh,0bfh	; b1a4  ................
	defb 000h,000h,0fbh,000h,000h,0fch,000h,0feh,0c4h,0c5h,0ceh,0cfh,0c6h,0c7h,0d0h,0d1h	; b1b4  ................
	defb 0c8h,0c9h,0d2h,0d3h,0fdh,000h,0ffh,000h	; b1c4  ........

; ----------------------------------------------------------------------
; DATOS e23_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb1cc..0xb1eb  (31 bytes)
DATA_e23_dib2:
	defb 000h,000h,001h,002h,0ffh,0d5h,0b1h,0e0h,0b1h,001h,007h,0ffh,0ech,0edh,0eeh,0b9h	; b1cc  ................
	defb 0efh,0f0h,0c0h,0f1h,001h,007h,0ffh,0f5h,0f6h,0f7h,0b9h,0f2h,0f3h,0c0h,0f4h	; b1dc  ...............

; ----------------------------------------------------------------------
; DATOS e23_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb1eb..0xb1ef  (4 bytes)
DATA_e23_dib3:
	defb 0efh,0b1h,005h,0b2h	; b1eb

; ----------------------------------------------------------------------
; DATOS e23_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb1ef..0xb205  (22 bytes)
DATA_e23_dib3_1:
	defb 002h,0ffh,0d6h,0d7h,0d8h,0d9h,0dah,0dbh,0dch,0ddh,0e0h,0e1h,0e4h,0e5h,0e8h,0e9h	; b1ef  ................
	defb 0bah,0bbh,000h,000h,000h,000h	; b1ff

; ----------------------------------------------------------------------
; DATOS e23_dib3_2: la lista 2 de la dib3, hasta 0xFF
;   0xb205..0xb21b  (22 bytes)
DATA_e23_dib3_2:
	defb 006h,0ffh,0d6h,0d7h,0d8h,0d9h,0dah,0dbh,0deh,0dfh,0e2h,0e3h,0e6h,0e7h,0eah,0ebh	; b205  ................
	defb 0beh,0bfh,000h,000h,000h,000h	; b215

; ----------------------------------------------------------------------
; DATOS e23_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb21b..0xb233  (24 bytes)
DATA_e23_dib4:
	defb 0ffh,024h,0b2h,02bh,0b2h,032h,0b2h,032h,0b2h,001h,001h,0feh,007h,018h,001h,0ffh	; b21b  .$.+.2.2........
	defb 002h,002h,0feh,007h,038h,002h,0ffh,0ffh	; b22b  ....8...

; ----------------------------------------------------------------------
; DATOS e38_dibujo: el dibujo del enemigo 0x38: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb233..0xb277  (68 bytes)
DATA_e38_dibujo:
	defb 077h,0b2h,0bfh,0b2h,007h,0b3h,00ah,0b3h,01eh,0b3h,01fh,0b3h,005h,004h,003h,000h	; b233  w...............
	defb 001h,000h,000h,007h,004h,002h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h	; b243  ................
	defb 000h,002h,002h,000h,003h,004h,004h,005h,003h,004h,004h,005h,000h,006h,007h,000h	; b253  ................
	defb 001h,001h,001h,001h,002h,042h,042h,002h,003h,044h,024h,005h,003h,024h,044h,005h	; b263  .....BB..D$..$D.
	defb 000h,006h,007h,000h	; b273

; ----------------------------------------------------------------------
; DATOS e38_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb277..0xb2bf  (72 bytes)
DATA_e38_dib0:
	defb 000h,03fh,000h,045h,040h,041h,046h,047h,042h,043h,048h,049h,044h,000h,04ah,000h	; b277  .?.E@AFGBCHID.J.
	defb 000h,04bh,000h,051h,04ch,04dh,052h,053h,04eh,04fh,054h,055h,050h,000h,056h,000h	; b287  .K.QLMRSNOTUP.V.
	defb 000h,057h,05dh,05eh,065h,066h,000h,000h,058h,059h,05fh,060h,05ah,05bh,061h,062h	; b297  .W]^ef..XY_`Z[ab
	defb 067h,068h,06dh,06eh,069h,06ah,06fh,070h,05ch,000h,063h,064h,06bh,06ch,000h,000h	; b2a7  ghmnijop\.cdkl..
	defb 071h,072h,075h,076h,073h,074h,077h,078h	; b2b7  qruvstwx

; ----------------------------------------------------------------------
; DATOS e38_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb2bf..0xb307  (72 bytes)
DATA_e38_dib1:
	defb 000h,000h,000h,085h,081h,082h,046h,047h,083h,084h,048h,049h,000h,000h,086h,000h	; b2bf  ......FG..HI....
	defb 000h,087h,000h,089h,04ch,04dh,052h,053h,04eh,04fh,054h,055h,088h,000h,08ah,000h	; b2cf  ....LMRSNOTU....
	defb 000h,08bh,08dh,08eh,000h,090h,000h,000h,058h,059h,05fh,060h,05ah,05bh,061h,062h	; b2df  ........XY_`Z[ab
	defb 067h,068h,06dh,06eh,069h,06ah,06fh,070h,08ch,000h,08fh,000h,091h,092h,000h,000h	; b2ef  ghmnijop........
	defb 071h,072h,093h,094h,073h,074h,095h,096h	; b2ff  qr..st..

; ----------------------------------------------------------------------
; DATOS e38_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb307..0xb30a  (3 bytes)
DATA_e38_dib2:
	defb 000h,000h,0ffh	; b307

; ----------------------------------------------------------------------
; DATOS e38_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb30a..0xb30c  (2 bytes)
DATA_e38_dib3:
	defb 00ch,0b3h	; b30a

; ----------------------------------------------------------------------
; DATOS e38_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb30c..0xb31e  (18 bytes)
DATA_e38_dib3_1:
	defb 004h,0ffh,058h,059h,079h,07ah,05ah,05bh,07bh,07ch,07dh,07eh,06dh,06eh,07fh,080h	; b30c  ..XYyzZ[{|}~mn..
	defb 06fh,070h	; b31c

; ----------------------------------------------------------------------
; DATOS e38_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb31e..0xb330  (18 bytes)
DATA_e38_dib4:
	defb 0ffh,027h,0b3h,02fh,0b3h,02fh,0b3h,02fh,0b3h,0fdh,001h,001h,0feh,02ah,020h,001h	; b31e  .'./././.....* .
	defb 0ffh,0ffh	; b32e

; ----------------------------------------------------------------------
; DATOS e39_dibujo: el dibujo del enemigo 0x39: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb330..0xb384  (84 bytes)
DATA_e39_dibujo:
	defb 084h,0b3h,0dch,0b3h,034h,0b4h,037h,0b4h,04bh,0b4h,04ch,0b4h,007h,004h,00fh,000h	; b330  ....4.7.K.L.....
	defb 001h,000h,000h,007h,005h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b340  ................
	defb 000h,000h,000h,000h,000h,001h,001h,000h,000h,002h,002h,000h,003h,005h,005h,000h	; b350  ................
	defb 000h,005h,005h,004h,000h,006h,007h,000h,000h,000h,001h,001h,000h,001h,001h,000h	; b360  ................
	defb 001h,001h,001h,001h,002h,022h,042h,002h,003h,045h,025h,004h,003h,025h,025h,004h	; b370  ....."B..E%..%%.
	defb 000h,006h,007h,000h	; b380

; ----------------------------------------------------------------------
; DATOS e39_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb384..0xb3dc  (88 bytes)
DATA_e39_dib0:
	defb 097h,098h,09ah,09bh,099h,000h,09ch,000h,000h,09dh,000h,0a0h,09eh,09fh,0a1h,0a2h	; b384  ................
	defb 000h,000h,000h,0a7h,0a3h,0a4h,0a8h,0a9h,0a5h,0a6h,0aah,0abh,000h,000h,0ach,000h	; b394  ................
	defb 000h,0adh,000h,0b3h,0aeh,0afh,0b4h,053h,0b0h,0b1h,054h,055h,0b2h,000h,0b5h,000h	; b3a4  .......S..TU....
	defb 0b6h,0b7h,0bah,0bbh,0c2h,0c3h,000h,000h,000h,000h,0bfh,000h,0c8h,0c9h,0d2h,0d3h	; b3b4  ................
	defb 0b8h,059h,0bch,060h,05ah,0b9h,0bdh,0beh,0c4h,0c5h,0ceh,0cfh,0c6h,0c7h,0d0h,0d1h	; b3c4  .Y.`Z...........
	defb 0d4h,0d5h,0d8h,0d9h,0d6h,0d7h,0dah,0dbh	; b3d4  ........

; ----------------------------------------------------------------------
; DATOS e39_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb3dc..0xb434  (88 bytes)
DATA_e39_dib1:
	defb 000h,0dch,0ddh,0deh,000h,000h,0dfh,000h,000h,000h,000h,0e2h,0e0h,0e1h,0e3h,0e4h	; b3dc  ................
	defb 000h,000h,000h,0e9h,0e5h,0e6h,0eah,0ebh,0e7h,0e8h,0ech,0edh,000h,000h,0ach,000h	; b3ec  ................
	defb 000h,0eeh,000h,0b3h,0efh,0afh,0b4h,053h,0b0h,0b1h,054h,055h,0b2h,000h,0b5h,000h	; b3fc  .......S..TU....
	defb 000h,0f0h,0f1h,0f2h,0c2h,0f4h,000h,000h,000h,000h,0f3h,000h,0f5h,0f6h,000h,0f7h	; b40c  ................
	defb 0b8h,059h,0bch,060h,05ah,0b9h,0bdh,0beh,0c4h,0c5h,0ceh,0cfh,0c6h,0c7h,0d0h,0d1h	; b41c  .Y.`Z...........
	defb 0f8h,0f9h,0fch,0fdh,0fah,0fbh,0feh,0ffh	; b42c  ........

; ----------------------------------------------------------------------
; DATOS e39_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb434..0xb437  (3 bytes)
DATA_e39_dib2:
	defb 000h,000h,0ffh	; b434

; ----------------------------------------------------------------------
; DATOS e39_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb437..0xb439  (2 bytes)
DATA_e39_dib3:
	defb 039h,0b4h	; b437

; ----------------------------------------------------------------------
; DATOS e39_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb439..0xb44b  (18 bytes)
DATA_e39_dib3_1:
	defb 005h,0ffh,0b8h,059h,0c0h,07ah,05ah,0b9h,07bh,0c1h,0cah,0cbh,0ceh,0cfh,0cch,0cdh	; b439  ...Y.zZ.{.......
	defb 0d0h,0d1h	; b449

; ----------------------------------------------------------------------
; DATOS e39_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb44b..0xb45d  (18 bytes)
DATA_e39_dib4:
	defb 0ffh,054h,0b4h,05ch,0b4h,05ch,0b4h,05ch,0b4h,0fdh,001h,001h,0feh,04ah,020h,001h	; b44b  .T.\.\.\.....J .
	defb 0ffh,0ffh	; b45b

; ----------------------------------------------------------------------
; DATOS e3B_dibujo: el dibujo del enemigo 0x3B: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb45d..0xb4a9  (76 bytes)
DATA_e3B_dibujo:
	defb 0a9h,0b4h,0a9h,0b4h,009h,0b5h,00ch,0b5h,00ch,0b5h,00dh,0b5h,006h,004h,000h,001h	; b45d  ................
	defb 000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b46d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b47d  ................
	defb 000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; b48d  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; b49d  ............

; ----------------------------------------------------------------------
; DATOS e3B_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb4a9..0xb509  (96 bytes)
DATA_e3B_dib0:
	defb 000h,000h,001h,002h,000h,000h,003h,004h,000h,000h,005h,006h,000h,000h,007h,000h	; b4a9  ................
	defb 008h,009h,00fh,010h,00ah,00bh,011h,012h,00ch,00dh,013h,014h,00eh,000h,015h,000h	; b4b9  ................
	defb 016h,017h,01dh,01eh,018h,019h,01fh,020h,01ah,01bh,021h,022h,01ch,000h,023h,000h	; b4c9  ....... ..!"..#.
	defb 000h,024h,000h,02ah,025h,026h,02bh,02ch,027h,028h,02dh,02eh,029h,000h,02fh,000h	; b4d9  .$.*%&+,'(-.)./.
	defb 000h,030h,000h,036h,031h,032h,037h,038h,033h,034h,039h,03ah,035h,000h,03bh,000h	; b4e9  .0.61278349:5...
	defb 000h,03ch,000h,042h,03dh,03eh,043h,000h,03fh,040h,044h,045h,041h,000h,046h,000h	; b4f9  .<.B=>C.?@DEA.F.

; ----------------------------------------------------------------------
; DATOS e3B_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb509..0xb50c  (3 bytes)
DATA_e3B_dib2:
	defb 000h,000h,0ffh	; b509

; ----------------------------------------------------------------------
; DATOS e3B_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb50c..0xb800  (756 bytes)
DATA_e3B_dib3:
	defb 0ffh,015h,0b5h,015h,0b5h,015h,0b5h,015h,0b5h,0ffh,000h,000h,000h,000h,000h,000h	; b50c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b51c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b52c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b53c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b54c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b55c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b56c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b57c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b58c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b59c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b60c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b61c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b62c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b63c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b64c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b65c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b66c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b67c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b68c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b69c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b70c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b71c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b72c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b73c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b74c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b75c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b76c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b77c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b78c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b79c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7ec  ................
	defb 000h,000h,000h,000h	; b7fc
