; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - enem_d1_1E (se ejecuta en 0xAE00)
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
	defb 001h,024h,0aeh,000h,000h,0b5h,0afh,002h,049h,0aeh,000h,000h,04dh,0b0h,006h,08eh	; ae00  .$......I...M...
	defb 0aeh,000h,000h,071h,0b1h,007h,0f3h,0aeh,000h,000h,087h,0b2h,008h,058h,0afh,000h	; ae10  ...q.........X..
	defb 000h,0cfh,0b3h,000h	; ae20

; ----------------------------------------------------------------------
; DATOS e01_lista: la lista del enemigo 0x01: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae24..0xae30  (12 bytes)
DATA_e01_lista:
	defb 030h,0aeh,039h,0aeh,03eh,0aeh,03fh,0aeh,042h,0aeh,047h,0aeh	; ae24  0.9.>.?.B.G.

; ----------------------------------------------------------------------
; DATOS e01_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae30..0xae39  (9 bytes)
DATA_e01_partes:
	defb 001h,004h,004h,003h,002h,00ah,009h,000h,000h	; ae30  .........

; ----------------------------------------------------------------------
; DATOS e01_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xae39..0xae3e  (5 bytes)
DATA_e01_lista1:
	defb 001h,002h,001h,001h,002h	; ae39

; ----------------------------------------------------------------------
; DATOS e01_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xae3e..0xae3f  (1 bytes)
DATA_e01_lista2:
	defb 001h	; ae3e

; ----------------------------------------------------------------------
; DATOS e01_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xae3f..0xae42  (3 bytes)
DATA_e01_lista3:
	defb 0ffh,0ffh,0ffh	; ae3f

; ----------------------------------------------------------------------
; DATOS e01_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xae42..0xae47  (5 bytes)
DATA_e01_lista4:
	defb 001h,000h,000h,048h,0aeh	; ae42

; ======================================================================
; CODIGO 0xae47..0xae49  (2 bytes)
; ======================================================================


e01_herido:		; La palabra 5 del enemigo 0x01: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;ae47   ; nada: la rutina esta vacia
e01_parte_0:		; Al enemigo 0x01 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;ae48   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e02_lista: la lista del enemigo 0x02: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae49..0xae55  (12 bytes)
DATA_e02_lista:
	defb 055h,0aeh,07eh,0aeh,083h,0aeh,084h,0aeh,087h,0aeh,08ch,0aeh	; ae49  U.~.........

; ----------------------------------------------------------------------
; DATOS e02_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae55..0xae7e  (41 bytes)
DATA_e02_partes:
	defb 005h,000h,000h,005h,003h,000h,013h,000h,000h,000h,003h,000h,000h,000h,012h,000h	; ae55  ................
	defb 000h,000h,000h,000h,000h,013h,01bh,000h,000h,006h,000h,000h,000h,000h,01bh,000h	; ae65  ................
	defb 000h,000h,003h,000h,000h,000h,012h,000h,000h	; ae75  .........

; ----------------------------------------------------------------------
; DATOS e02_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xae7e..0xae83  (5 bytes)
DATA_e02_lista1:
	defb 002h,002h,002h,001h,003h	; ae7e

; ----------------------------------------------------------------------
; DATOS e02_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xae83..0xae84  (1 bytes)
DATA_e02_lista2:
	defb 002h	; ae83

; ----------------------------------------------------------------------
; DATOS e02_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xae84..0xae87  (3 bytes)
DATA_e02_lista3:
	defb 0ffh,0ffh,0ffh	; ae84

; ----------------------------------------------------------------------
; DATOS e02_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xae87..0xae8c  (5 bytes)
DATA_e02_lista4:
	defb 001h,000h,000h,08dh,0aeh	; ae87

; ======================================================================
; CODIGO 0xae8c..0xae8e  (2 bytes)
; ======================================================================


e02_herido:		; La palabra 5 del enemigo 0x02: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;ae8c   ; nada: la rutina esta vacia
e02_parte_0:		; Al enemigo 0x02 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;ae8d   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e06_lista: la lista del enemigo 0x06: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae8e..0xae9a  (12 bytes)
DATA_e06_lista:
	defb 09ah,0aeh,0e3h,0aeh,0e8h,0aeh,0e9h,0aeh,0ech,0aeh,0f1h,0aeh	; ae8e  ............

; ----------------------------------------------------------------------
; DATOS e06_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae9a..0xaee3  (73 bytes)
DATA_e06_partes:
	defb 009h,000h,000h,00dh,006h,000h,02ah,000h,000h,000h,007h,000h,000h,000h,01ch,000h	; ae9a  ......*.........
	defb 000h,003h,000h,000h,000h,000h,01eh,000h,000h,000h,000h,000h,000h,00ah,02ah,000h	; aeaa  ..............*.
	defb 000h,000h,000h,000h,000h,00ah,02ah,000h,000h,009h,000h,000h,000h,000h,02ah,000h	; aeba  ......*.......*.
	defb 000h,000h,000h,000h,000h,004h,02ah,000h,000h,000h,000h,000h,000h,004h,02ah,000h	; aeca  ......*.......*.
	defb 000h,000h,007h,000h,000h,000h,01ch,000h,000h	; aeda  .........

; ----------------------------------------------------------------------
; DATOS e06_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaee3..0xaee8  (5 bytes)
DATA_e06_lista1:
	defb 004h,005h,004h,004h,008h	; aee3

; ----------------------------------------------------------------------
; DATOS e06_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaee8..0xaee9  (1 bytes)
DATA_e06_lista2:
	defb 007h	; aee8

; ----------------------------------------------------------------------
; DATOS e06_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaee9..0xaeec  (3 bytes)
DATA_e06_lista3:
	defb 0ffh,0ffh,0ffh	; aee9

; ----------------------------------------------------------------------
; DATOS e06_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaeec..0xaef1  (5 bytes)
DATA_e06_lista4:
	defb 001h,000h,000h,0f2h,0aeh	; aeec

; ======================================================================
; CODIGO 0xaef1..0xaef3  (2 bytes)
; ======================================================================


e06_herido:		; La palabra 5 del enemigo 0x06: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;aef1   ; nada: la rutina esta vacia
e06_parte_0:		; Al enemigo 0x06 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;aef2   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e07_lista: la lista del enemigo 0x07: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaef3..0xaeff  (12 bytes)
DATA_e07_lista:
	defb 0ffh,0aeh,048h,0afh,04dh,0afh,04eh,0afh,051h,0afh,056h,0afh	; aef3  ..H.M.N.Q.V.

; ----------------------------------------------------------------------
; DATOS e07_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaeff..0xaf48  (73 bytes)
DATA_e07_partes:
	defb 009h,011h,000h,000h,005h,000h,030h,000h,000h,000h,000h,000h,000h,000h,030h,000h	; aeff  ......0.......0.
	defb 008h,000h,005h,000h,000h,000h,020h,000h,000h,000h,000h,000h,000h,011h,030h,000h	; af0f  ...... .......0.
	defb 000h,000h,000h,000h,000h,011h,030h,000h,000h,000h,005h,000h,000h,000h,020h,000h	; af1f  ......0....... .
	defb 000h,000h,003h,000h,000h,000h,020h,000h,000h,000h,000h,012h,000h,000h,030h,000h	; af2f  ...... .......0.
	defb 000h,000h,003h,000h,000h,000h,020h,000h,000h	; af3f  ...... ..

; ----------------------------------------------------------------------
; DATOS e07_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf48..0xaf4d  (5 bytes)
DATA_e07_lista1:
	defb 004h,006h,004h,005h,00ah	; af48

; ----------------------------------------------------------------------
; DATOS e07_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf4d..0xaf4e  (1 bytes)
DATA_e07_lista2:
	defb 008h	; af4d

; ----------------------------------------------------------------------
; DATOS e07_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf4e..0xaf51  (3 bytes)
DATA_e07_lista3:
	defb 0ffh,0ffh,0ffh	; af4e

; ----------------------------------------------------------------------
; DATOS e07_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf51..0xaf56  (5 bytes)
DATA_e07_lista4:
	defb 001h,000h,000h,057h,0afh	; af51

; ======================================================================
; CODIGO 0xaf56..0xaf58  (2 bytes)
; ======================================================================


e07_herido:		; La palabra 5 del enemigo 0x07: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af56   ; nada: la rutina esta vacia
e07_parte_0:		; Al enemigo 0x07 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af57   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e08_lista: la lista del enemigo 0x08: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaf58..0xaf64  (12 bytes)
DATA_e08_lista:
	defb 064h,0afh,0a5h,0afh,0aah,0afh,0abh,0afh,0aeh,0afh,0b3h,0afh	; af58  d...........

; ----------------------------------------------------------------------
; DATOS e08_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaf64..0xafa5  (65 bytes)
DATA_e08_partes:
	defb 008h,000h,000h,013h,006h,000h,034h,000h,000h,000h,000h,000h,000h,018h,034h,000h	; af64  ......4.......4.
	defb 000h,000h,000h,000h,000h,000h,034h,000h,009h,000h,005h,000h,000h,000h,023h,000h	; af74  ......4.......#.
	defb 000h,015h,000h,000h,000h,000h,034h,000h,000h,000h,005h,000h,000h,00ch,023h,000h	; af84  ......4.......#.
	defb 000h,000h,005h,000h,000h,000h,023h,000h,000h,000h,005h,000h,000h,000h,023h,000h	; af94  ......#.......#.
	defb 000h	; afa4

; ----------------------------------------------------------------------
; DATOS e08_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xafa5..0xafaa  (5 bytes)
DATA_e08_lista1:
	defb 005h,006h,005h,005h,00bh	; afa5

; ----------------------------------------------------------------------
; DATOS e08_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xafaa..0xafab  (1 bytes)
DATA_e08_lista2:
	defb 009h	; afaa

; ----------------------------------------------------------------------
; DATOS e08_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xafab..0xafae  (3 bytes)
DATA_e08_lista3:
	defb 0ffh,080h,0ffh	; afab

; ----------------------------------------------------------------------
; DATOS e08_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xafae..0xafb3  (5 bytes)
DATA_e08_lista4:
	defb 001h,000h,000h,0b4h,0afh	; afae

; ======================================================================
; CODIGO 0xafb3..0xafb5  (2 bytes)
; ======================================================================


e08_herido:		; La palabra 5 del enemigo 0x08: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;afb3   ; nada: la rutina esta vacia
e08_parte_0:		; Al enemigo 0x08 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;afb4   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e01_dibujo: el dibujo del enemigo 0x01: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xafb5..0xafdd  (40 bytes)
DATA_e01_dibujo:
	defb 0ddh,0afh,0edh,0afh,0fdh,0afh,03fh,0b0h,03fh,0b0h,040h,0b0h,002h,003h,000h,000h	; afb5  ......?.?.@.....
	defb 000h,000h,000h,001h,001h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afc5  ................
	defb 001h,000h,000h,001h,000h,001h,001h,001h	; afd5  ........

; ----------------------------------------------------------------------
; DATOS e01_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xafdd..0xafed  (16 bytes)
DATA_e01_dib0:
	defb 000h,000h,088h,089h,000h,08ah,000h,08eh,08bh,08ch,08fh,090h,08dh,000h,091h,000h	; afdd  ................

; ----------------------------------------------------------------------
; DATOS e01_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xafed..0xaffd  (16 bytes)
DATA_e01_dib1:
	defb 000h,000h,000h,000h,000h,09ch,000h,08eh,09dh,09eh,0a0h,0a1h,09fh,000h,0a2h,000h	; afed  ................

; ----------------------------------------------------------------------
; DATOS e01_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xaffd..0xb03f  (66 bytes)
DATA_e01_dib2:
	defb 005h,000h,001h,002h,003h,0ffh,009h,0b0h,01bh,0b0h,02dh,0b0h,001h,0ffh,000h,000h	; affd  ..........-.....
	defb 092h,089h,000h,093h,000h,095h,094h,08ch,08fh,090h,08dh,000h,091h,000h,001h,0ffh	; b00d  ................
	defb 000h,000h,092h,096h,000h,093h,000h,095h,094h,097h,099h,09ah,098h,000h,09bh,000h	; b01d  ................
	defb 001h,0ffh,000h,000h,088h,096h,000h,08ah,000h,08eh,08bh,097h,08fh,090h,098h,000h	; b02d  ................
	defb 09bh,000h	; b03d

; ----------------------------------------------------------------------
; DATOS e01_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb03f..0xb04d  (14 bytes)
DATA_e01_dib3:
	defb 0ffh,048h,0b0h,04ch,0b0h,04ch,0b0h,04ch,0b0h,0feh,01ch,017h,0ffh,0ffh	; b03f  .H.L.L.L......

; ----------------------------------------------------------------------
; DATOS e02_dibujo: el dibujo del enemigo 0x02: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb04d..0xb08d  (64 bytes)
DATA_e02_dibujo:
	defb 08dh,0b0h,0c1h,0b0h,0f5h,0b0h,063h,0b1h,063h,0b1h,064h,0b1h,003h,006h,002h,000h	; b04d  ......c.c.d.....
	defb 000h,000h,000h,005h,001h,005h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h	; b05d  ................
	defb 000h,000h,000h,002h,003h,003h,005h,000h,002h,002h,004h,004h,005h,005h,000h,000h	; b06d  ................
	defb 001h,000h,000h,000h,002h,002h,023h,023h,005h,005h,002h,002h,004h,004h,005h,005h	; b07d  ......##........

; ----------------------------------------------------------------------
; DATOS e02_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb08d..0xb0c1  (52 bytes)
DATA_e02_dib0:
	defb 0a3h,0a4h,0a5h,0a6h,000h,000h,000h,000h,0a7h,0a8h,0aeh,0afh,000h,0b7h,0c2h,0c3h	; b08d  ................
	defb 0b8h,0b9h,0c4h,000h,0a9h,0aah,0b0h,0b1h,0abh,0ach,0b2h,0b3h,0bah,0bbh,0c5h,0c6h	; b09d  ................
	defb 0bch,0bdh,0c7h,0c8h,000h,0adh,0b4h,0b5h,000h,000h,0b6h,000h,0beh,0bfh,000h,0c9h	; b0ad  ................
	defb 0c0h,0c1h,0cah,000h	; b0bd

; ----------------------------------------------------------------------
; DATOS e02_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb0c1..0xb0f5  (52 bytes)
DATA_e02_dib1:
	defb 000h,000h,0dfh,0e0h,000h,000h,000h,000h,0e1h,0e2h,0e4h,0e5h,000h,0e9h,000h,0f4h	; b0c1  ................
	defb 0eah,0ebh,0f5h,000h,0a9h,0aah,0b0h,0b1h,0abh,0ach,0b2h,0b3h,0ech,0edh,0f6h,0f7h	; b0d1  ................
	defb 0eeh,0efh,0f8h,0f9h,000h,0e3h,0e6h,0e7h,000h,000h,0e8h,000h,0f0h,0f1h,000h,0fah	; b0e1  ................
	defb 0f2h,0f3h,0fbh,000h	; b0f1

; ----------------------------------------------------------------------
; DATOS e02_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb0f5..0xb163  (110 bytes)
DATA_e02_dib2:
	defb 002h,000h,001h,002h,003h,0ffh,001h,0b1h,00bh,0b1h,037h,0b1h,004h,0ffh,0bah,0bbh	; b0f5  ..........7.....
	defb 0c5h,0fch,0bch,0bdh,0fdh,0c8h,002h,005h,004h,0ffh,000h,000h,000h,0ceh,0cbh,000h	; b105  ................
	defb 0cfh,0d0h,0d3h,0d4h,000h,0dah,0d5h,0d6h,0dbh,000h,0cch,0cdh,0d1h,0d2h,000h,000h	; b115  ................
	defb 000h,000h,0d7h,0d8h,000h,0dch,0d9h,000h,0ddh,0deh,0bah,0bbh,0c5h,0feh,0bch,0bdh	; b125  ................
	defb 0ffh,0c8h,002h,005h,004h,0ffh,000h,000h,000h,0ceh,0cbh,000h,0cfh,0d0h,0d3h,0d4h	; b135  ................
	defb 000h,0dah,0d5h,0d6h,0dbh,000h,0cch,0cdh,0d1h,0d2h,000h,000h,000h,000h,0d7h,0d8h	; b145  ................
	defb 000h,0dch,0d9h,000h,0ddh,0deh,0bah,0bbh,0c5h,0fch,0bch,0bdh,0fdh,0c8h	; b155  ..............

; ----------------------------------------------------------------------
; DATOS e02_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb163..0xb171  (14 bytes)
DATA_e02_dib3:
	defb 0ffh,06ch,0b1h,070h,0b1h,070h,0b1h,070h,0b1h,0feh,007h,028h,0ffh,0ffh	; b163  .l.p.p.p...(..

; ----------------------------------------------------------------------
; DATOS e06_dibujo: el dibujo del enemigo 0x06: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb171..0xb1ad  (60 bytes)
DATA_e06_dibujo:
	defb 0adh,0b1h,0e1h,0b1h,015h,0b2h,025h,0b2h,025h,0b2h,026h,0b2h,004h,004h,002h,000h	; b171  ......%.%.&.....
	defb 001h,000h,000h,009h,001h,003h,000h,000h,000h,000h,000h,000h,000h,001h,002h,002h	; b181  ................
	defb 003h,004h,005h,006h,007h,004h,005h,008h,000h,009h,009h,000h,000h,001h,002h,002h	; b191  ................
	defb 003h,004h,025h,006h,007h,024h,005h,008h,000h,009h,009h,000h	; b1a1  ..%..$......

; ----------------------------------------------------------------------
; DATOS e06_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb1ad..0xb1e1  (52 bytes)
DATA_e06_dib0:
	defb 005h,006h,00ah,00bh,007h,008h,00ch,00dh,009h,000h,00eh,00fh,010h,011h,000h,018h	; b1ad  ................
	defb 012h,013h,019h,01ah,021h,022h,029h,02ah,014h,015h,01bh,01ch,023h,024h,02bh,02ch	; b1bd  ....!")*....#$+,
	defb 016h,017h,01dh,01eh,01fh,020h,027h,028h,025h,026h,02dh,02eh,02fh,030h,033h,034h	; b1cd  ..... '(%&-./034
	defb 031h,032h,035h,036h	; b1dd

; ----------------------------------------------------------------------
; DATOS e06_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb1e1..0xb215  (52 bytes)
DATA_e06_dib1:
	defb 000h,000h,041h,042h,000h,000h,043h,044h,040h,000h,045h,000h,000h,046h,000h,04ah	; b1e1  ..AB..CD@.E..F.J
	defb 047h,048h,04bh,04ch,021h,022h,029h,02ah,014h,015h,01bh,01ch,04fh,050h,052h,053h	; b1f1  GHKL!")*....OPRS
	defb 049h,000h,04dh,000h,000h,04eh,000h,000h,051h,000h,000h,000h,054h,055h,058h,059h	; b201  I.M..N..Q...TUXY
	defb 056h,057h,05ah,05bh	; b211

; ----------------------------------------------------------------------
; DATOS e06_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb215..0xb225  (16 bytes)
DATA_e06_dib2:
	defb 001h,000h,001h,0ffh,01bh,0b2h,009h,0ffh,038h,039h,03ch,03dh,03ah,03bh,03eh,03fh	; b215  ........89<=:.>?

; ----------------------------------------------------------------------
; DATOS e06_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb225..0xb287  (98 bytes)
DATA_e06_dib3:
	defb 0ffh,02eh,0b2h,032h,0b2h,032h,0b2h,032h,0b2h,0feh,004h,017h,0ffh,0ffh,008h,010h	; b225  ...2.2.2........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b235  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,005h,006h,00ah,00bh,007h,008h,00ch,00dh	; b245  ................
	defb 009h,000h,00eh,00fh,010h,011h,000h,018h,012h,013h,019h,01ah,021h,022h,029h,02ah	; b255  ............!")*
	defb 014h,015h,01bh,01ch,023h,024h,02bh,02ch,016h,017h,01dh,01eh,01fh,020h,027h,028h	; b265  ....#$+,..... '(
	defb 025h,026h,02dh,02eh,008h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b275  %&-.............
	defb 000h,000h	; b285

; ----------------------------------------------------------------------
; DATOS e07_dibujo: el dibujo del enemigo 0x07: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb287..0xb2c7  (64 bytes)
DATA_e07_dibujo:
	defb 0c7h,0b2h,0ffh,0b2h,037h,0b3h,0c1h,0b3h,0c1h,0b3h,0c2h,0b3h,003h,006h,002h,000h	; b287  ....7...........
	defb 001h,000h,000h,009h,008h,002h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h	; b297  ................
	defb 000h,000h,003h,003h,004h,005h,006h,006h,000h,007h,008h,005h,009h,000h,000h,000h	; b2a7  ................
	defb 001h,002h,000h,000h,003h,003h,024h,025h,006h,006h,003h,007h,008h,005h,009h,006h	; b2b7  ......$%........

; ----------------------------------------------------------------------
; DATOS e07_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb2c7..0xb2ff  (56 bytes)
DATA_e07_dib0:
	defb 05ch,05dh,05fh,060h,000h,05eh,000h,061h,000h,062h,000h,06ch,063h,064h,06dh,06eh	; b2c7  \]_`.^.a.b.lcdmn
	defb 000h,076h,000h,000h,065h,066h,06fh,070h,067h,068h,071h,072h,07bh,07ch,084h,085h	; b2d7  .v..efopghqr{|..
	defb 069h,06ah,073h,074h,06bh,000h,075h,000h,07fh,000h,000h,000h,077h,078h,080h,081h	; b2e7  ijstk.u.....wx..
	defb 079h,07ah,082h,083h,07dh,07eh,086h,087h	; b2f7  yz..}~..

; ----------------------------------------------------------------------
; DATOS e07_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb2ff..0xb337  (56 bytes)
DATA_e07_dib1:
	defb 000h,000h,09dh,09eh,000h,000h,000h,000h,000h,09fh,000h,0a3h,0a0h,0a1h,0a4h,0a5h	; b2ff  ................
	defb 000h,0a7h,000h,000h,065h,066h,06fh,070h,067h,068h,071h,072h,0ach,0adh,0b3h,0b4h	; b30f  ....efopghqr....
	defb 0a0h,0a1h,0a4h,0a5h,0a2h,000h,0a6h,000h,0aeh,000h,000h,000h,0a8h,0a9h,0afh,0b0h	; b31f  ................
	defb 0aah,0abh,0b1h,0b2h,0a8h,0a9h,0afh,0b0h	; b32f  ........

; ----------------------------------------------------------------------
; DATOS e07_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb337..0xb3c1  (138 bytes)
DATA_e07_dib2:
	defb 000h,000h,001h,002h,003h,0ffh,043h,0b3h,06dh,0b3h,097h,0b3h,001h,003h,006h,007h	; b337  ......C.m.......
	defb 009h,0ffh,05ch,05dh,05fh,060h,000h,089h,000h,08dh,08ah,064h,08eh,08fh,000h,093h	; b347  ..\]_`.....d....
	defb 000h,000h,069h,08bh,090h,091h,08ch,000h,092h,000h,098h,000h,000h,000h,094h,095h	; b357  ..i.............
	defb 099h,09ah,096h,097h,09bh,09ch,001h,003h,006h,007h,009h,0ffh,05ch,05dh,05fh,088h	; b367  ............\]_.
	defb 000h,062h,000h,06ch,063h,064h,06dh,06eh,000h,076h,000h,000h,069h,06ah,073h,074h	; b377  .b.lcdmn.v..ijst
	defb 06bh,000h,075h,000h,07fh,000h,000h,000h,077h,078h,080h,081h,07dh,07eh,086h,087h	; b387  k.u.....wx..}~..
	defb 001h,003h,006h,007h,009h,0ffh,05ch,05dh,05fh,088h,000h,089h,000h,08dh,08ah,064h	; b397  ......\]_......d
	defb 08eh,08fh,000h,093h,000h,000h,069h,08bh,090h,091h,08ch,000h,092h,000h,098h,000h	; b3a7  ......i.........
	defb 000h,000h,094h,095h,099h,09ah,096h,097h,09bh,09ch	; b3b7  ..........

; ----------------------------------------------------------------------
; DATOS e07_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb3c1..0xb3cf  (14 bytes)
DATA_e07_dib3:
	defb 0ffh,0cah,0b3h,0ceh,0b3h,0ceh,0b3h,0ceh,0b3h,0feh,02ah,02ch,0ffh,0ffh	; b3c1  ..........*,..

; ----------------------------------------------------------------------
; DATOS e08_dibujo: el dibujo del enemigo 0x08: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb3cf..0xb403  (52 bytes)
DATA_e08_dibujo:
	defb 003h,0b4h,033h,0b4h,063h,0b4h,09ch,0b4h,09ch,0b4h,09dh,0b4h,003h,004h,002h,000h	; b3cf  ..3.c...........
	defb 001h,001h,000h,008h,001h,001h,000h,000h,000h,000h,000h,000h,001h,002h,002h,003h	; b3df  ................
	defb 004h,005h,006h,007h,004h,008h,008h,007h,001h,002h,002h,003h,004h,005h,006h,007h	; b3ef  ................
	defb 004h,028h,028h,007h	; b3ff

; ----------------------------------------------------------------------
; DATOS e08_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb403..0xb433  (48 bytes)
DATA_e08_dib0:
	defb 000h,0b5h,000h,0bch,0b6h,0b7h,0bdh,0beh,0b8h,0b9h,0bfh,0c0h,0bah,0bbh,0c1h,000h	; b403  ................
	defb 0c2h,0c3h,0cah,0cbh,0d2h,0d3h,000h,0dah,0c4h,0c5h,0cch,0cdh,0c6h,0c7h,0ceh,0cfh	; b413  ................
	defb 0c8h,0c9h,0d0h,0d1h,0d8h,0d9h,0dfh,000h,0d4h,0d5h,0dbh,0dch,0d6h,0d7h,0ddh,0deh	; b423  ................

; ----------------------------------------------------------------------
; DATOS e08_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb433..0xb463  (48 bytes)
DATA_e08_dib1:
	defb 000h,000h,000h,0e6h,0e3h,0e4h,0e7h,0e8h,0e5h,000h,0e9h,0eah,000h,000h,0ebh,000h	; b433  ................
	defb 0ech,0edh,0f4h,0f5h,000h,0fch,000h,0feh,0eeh,0efh,0f6h,0f7h,0f0h,0f1h,0f8h,0f9h	; b443  ................
	defb 0f2h,0f3h,0fah,0fbh,0fdh,000h,0ffh,000h,0d4h,0d5h,0dbh,0dch,0d6h,0d7h,0ddh,0deh	; b453  ................

; ----------------------------------------------------------------------
; DATOS e08_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb463..0xb49c  (57 bytes)
DATA_e08_dib2:
	defb 002h,000h,001h,002h,003h,0ffh,06fh,0b4h,07eh,0b4h,08dh,0b4h,002h,006h,0ffh,0b6h	; b463  ......o.~.......
	defb 0b7h,0bdh,0beh,0b8h,0b9h,0bfh,0e0h,0c6h,0c7h,0ceh,0cfh,002h,006h,0ffh,0b6h,0b7h	; b473  ................
	defb 0bdh,0beh,0b8h,0b9h,0bfh,0c0h,0e2h,0c7h,0ceh,0cfh,002h,006h,0ffh,0b6h,0b7h,0bdh	; b483  ................
	defb 0beh,0b8h,0b9h,0bfh,0c0h,0c6h,0c7h,0ceh,0cfh	; b493  .........

; ----------------------------------------------------------------------
; DATOS e08_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb49c..0xb600  (356 bytes)
DATA_e08_dib3:
	defb 0ffh,0a5h,0b4h,0a9h,0b4h,0a9h,0b4h,0a9h,0b4h,0feh,007h,00bh,0ffh,0ffh,000h,000h	; b49c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b50c  ................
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
	defb 000h,000h,000h,000h	; b5fc
