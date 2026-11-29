; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - enem_d3_C3 (se ejecuta en 0xAE00)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0ae00


; ----------------------------------------------------------------------
; DATOS fichas: las fichas: 7 bytes cada una (numero, DE = su lista, BC = sus
;   sucesos, HL = su dibujo) hasta un 0 (combate 0x8333 ficha_enemigo); 3
;   fichas
;   0xae00..0xae16  (22 bytes)
DATA_fichas:
	defb 024h,016h,0aeh,000h,000h,075h,0afh,025h,093h,0aeh,000h,000h,0f0h,0b0h,03ch,030h	; ae00  $....u.%......<0
	defb 0afh,000h,000h,0cdh,0b2h,000h	; ae10

; ----------------------------------------------------------------------
; DATOS e24_lista: la lista del enemigo 0x24: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae16..0xae22  (12 bytes)
DATA_e24_lista:
	defb 022h,0aeh,083h,0aeh,088h,0aeh,089h,0aeh,08ch,0aeh,091h,0aeh	; ae16  "...........

; ----------------------------------------------------------------------
; DATOS e24_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae22..0xae83  (97 bytes)
DATA_e24_partes:
	defb 00ch,000h,000h,06eh,045h,000h,0ffh,000h,000h,000h,000h,000h,000h,058h,0ffh,000h	; ae22  ...nE........X..
	defb 000h,02ah,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,0ffh,000h	; ae32  .*..............
	defb 000h,000h,000h,000h,000h,06eh,0ffh,000h,000h,000h,018h,000h,000h,000h,0d2h,000h	; ae42  .....n..........
	defb 000h,000h,000h,05ch,000h,000h,0ffh,000h,000h,01ch,000h,000h,000h,000h,0ffh,000h	; ae52  ...\............
	defb 000h,000h,018h,000h,000h,000h,0d2h,000h,000h,000h,025h,000h,000h,000h,0d2h,000h	; ae62  ..........%.....
	defb 000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,025h,000h,000h,000h,0d2h,000h	; ae72  ..........%.....
	defb 000h	; ae82

; ----------------------------------------------------------------------
; DATOS e24_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xae83..0xae88  (5 bytes)
DATA_e24_lista1:
	defb 01eh,020h,01dh,01eh,03bh	; ae83

; ----------------------------------------------------------------------
; DATOS e24_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xae88..0xae89  (1 bytes)
DATA_e24_lista2:
	defb 030h	; ae88

; ----------------------------------------------------------------------
; DATOS e24_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xae89..0xae8c  (3 bytes)
DATA_e24_lista3:
	defb 0ffh,0ffh,0ffh	; ae89

; ----------------------------------------------------------------------
; DATOS e24_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xae8c..0xae91  (5 bytes)
DATA_e24_lista4:
	defb 001h,000h,000h,092h,0aeh	; ae8c

; ======================================================================
; CODIGO 0xae91..0xae93  (2 bytes)
; ======================================================================


e24_herido:		; La palabra 5 del enemigo 0x24: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;ae91   ; nada: la rutina esta vacia
e24_parte_0:		; Al enemigo 0x24 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;ae92   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e25_lista: la lista del enemigo 0x25: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae93..0xae9f  (12 bytes)
DATA_e25_lista:
	defb 09fh,0aeh,020h,0afh,025h,0afh,026h,0afh,029h,0afh,02eh,0afh	; ae93  .. .%.&.)...

; ----------------------------------------------------------------------
; DATOS e25_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae9f..0xaf20  (129 bytes)
DATA_e25_partes:
	defb 010h,018h,000h,000h,047h,000h,0ffh,000h,000h,008h,000h,000h,000h,000h,080h,000h	; ae9f  ....G...........
	defb 000h,008h,000h,000h,000h,000h,080h,000h,000h,000h,000h,070h,000h,000h,0ffh,000h	; aeaf  ...........p....
	defb 000h,004h,000h,000h,000h,000h,050h,000h,000h,000h,000h,000h,000h,02ch,0c0h,000h	; aebf  ......P......,..
	defb 000h,020h,000h,000h,000h,059h,0ffh,000h,000h,000h,000h,000h,000h,02ch,0c0h,000h	; aecf  . ...Y.......,..
	defb 000h,004h,000h,000h,000h,000h,050h,000h,000h,000h,000h,05eh,000h,000h,0ffh,000h	; aedf  ......P....^....
	defb 000h,000h,021h,000h,000h,000h,095h,000h,000h,000h,000h,000h,000h,02ch,0c0h,000h	; aeef  ..!..........,..
	defb 000h,000h,021h,000h,000h,000h,095h,000h,000h,000h,000h,05eh,000h,000h,0ffh,000h	; aeff  ..!........^....
	defb 000h,000h,016h,000h,000h,000h,0d5h,000h,000h,000h,016h,000h,000h,000h,0d5h,000h	; af0f  ................
	defb 000h	; af1f

; ----------------------------------------------------------------------
; DATOS e25_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf20..0xaf25  (5 bytes)
DATA_e25_lista1:
	defb 01fh,01eh,01dh,01fh,03dh	; af20

; ----------------------------------------------------------------------
; DATOS e25_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf25..0xaf26  (1 bytes)
DATA_e25_lista2:
	defb 031h	; af25

; ----------------------------------------------------------------------
; DATOS e25_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf26..0xaf29  (3 bytes)
DATA_e25_lista3:
	defb 0ffh,0ffh,0ffh	; af26

; ----------------------------------------------------------------------
; DATOS e25_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf29..0xaf2e  (5 bytes)
DATA_e25_lista4:
	defb 001h,000h,000h,02fh,0afh	; af29

; ======================================================================
; CODIGO 0xaf2e..0xaf30  (2 bytes)
; ======================================================================


e25_herido:		; La palabra 5 del enemigo 0x25: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af2e   ; nada: la rutina esta vacia
e25_parte_0:		; Al enemigo 0x25 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af2f   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e3C_lista: la lista del enemigo 0x3C: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaf30..0xaf3c  (12 bytes)
DATA_e3C_lista:
	defb 03ch,0afh,065h,0afh,06ah,0afh,06bh,0afh,06eh,0afh,073h,0afh	; af30  <.e.j.k.n.s.

; ----------------------------------------------------------------------
; DATOS e3C_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaf3c..0xaf65  (41 bytes)
DATA_e3C_partes:
	defb 005h,028h,000h,000h,060h,05ch,0ffh,000h,000h,000h,000h,000h,000h,000h,0ffh,000h	; af3c  .(..`\..........
	defb 000h,03ch,000h,000h,000h,037h,0ffh,000h,000h,000h,000h,06ch,000h,025h,0ffh,000h	; af4c  .<...7.....l.%..
	defb 000h,000h,000h,000h,000h,000h,0ffh,000h,000h	; af5c  .........

; ----------------------------------------------------------------------
; DATOS e3C_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf65..0xaf6a  (5 bytes)
DATA_e3C_lista1:
	defb 01ch,01ch,021h,021h,040h	; af65

; ----------------------------------------------------------------------
; DATOS e3C_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf6a..0xaf6b  (1 bytes)
DATA_e3C_lista2:
	defb 02fh	; af6a

; ----------------------------------------------------------------------
; DATOS e3C_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf6b..0xaf6e  (3 bytes)
DATA_e3C_lista3:
	defb 0ffh,0ffh,0ffh	; af6b

; ----------------------------------------------------------------------
; DATOS e3C_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf6e..0xaf73  (5 bytes)
DATA_e3C_lista4:
	defb 001h,000h,000h,074h,0afh	; af6e

; ======================================================================
; CODIGO 0xaf73..0xaf75  (2 bytes)
; ======================================================================


e3C_herido:		; La palabra 5 del enemigo 0x3C: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af73   ; nada: la rutina esta vacia
e3C_parte_0:		; Al enemigo 0x3C le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af74   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e24_dibujo: el dibujo del enemigo 0x24: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xaf75..0xafd9  (100 bytes)
DATA_e24_dibujo:
	defb 0d9h,0afh,039h,0b0h,099h,0b0h,0a5h,0b0h,0d5h,0b0h,0d6h,0b0h,006h,006h,005h,000h	; af75  ..9.............
	defb 000h,000h,002h,00ch,001h,004h,007h,005h,000h,000h,004h,006h,000h,001h,002h,002h	; af85  ................
	defb 000h,000h,000h,001h,003h,003h,004h,000h,000h,000h,005h,005h,000h,000h,000h,006h	; af95  ................
	defb 007h,008h,009h,000h,00ah,000h,00bh,00bh,000h,00ch,00ah,000h,000h,000h,000h,00ch	; afa5  ................
	defb 000h,001h,002h,002h,000h,000h,000h,001h,043h,023h,004h,000h,000h,000h,025h,045h	; afb5  ........C#....%E
	defb 000h,000h,006h,026h,047h,028h,029h,009h,00ah,000h,00bh,00bh,009h,00ch,00ah,000h	; afc5  ...&G().........
	defb 00bh,00bh,000h,00ch	; afd5

; ----------------------------------------------------------------------
; DATOS e24_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xafd9..0xb039  (96 bytes)
DATA_e24_dib0:
	defb 07fh,080h,083h,084h,089h,08ah,091h,092h,000h,081h,085h,086h,082h,000h,087h,088h	; afd9  ................
	defb 08bh,08ch,093h,094h,08dh,08eh,095h,096h,08fh,090h,097h,098h,099h,09ah,09dh,09eh	; afe9  ................
	defb 09bh,09ch,09fh,0a0h,000h,000h,0a9h,0aah,0a1h,0a2h,0abh,0ach,0a3h,0a4h,0adh,0aeh	; aff9  ................
	defb 0a5h,0a6h,0afh,0b0h,0a7h,0a8h,0b1h,0b2h,000h,000h,0b3h,0b4h,000h,0b9h,000h,000h	; b009  ................
	defb 0b5h,0b6h,0bch,0bdh,0c2h,0c3h,0c8h,000h,000h,0b7h,000h,0beh,0b8h,000h,0bfh,000h	; b019  ................
	defb 000h,0c4h,000h,000h,0c5h,000h,000h,000h,0bah,0bbh,0c0h,0c1h,0c6h,0c7h,000h,0c9h	; b029  ................

; ----------------------------------------------------------------------
; DATOS e24_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb039..0xb099  (96 bytes)
DATA_e24_dib1:
	defb 000h,000h,000h,0cch,000h,0d1h,000h,0d3h,000h,000h,0cdh,0ceh,000h,000h,0cfh,0d0h	; b039  ................
	defb 08bh,08ch,093h,094h,08dh,08eh,095h,096h,0d2h,000h,0d4h,0d5h,099h,09ah,09dh,09eh	; b049  ................
	defb 09bh,09ch,09fh,0a0h,000h,000h,000h,0d6h,0a1h,0a2h,0abh,0ach,0a3h,0a4h,0adh,0aeh	; b059  ................
	defb 0a5h,0a6h,0afh,0b0h,0a7h,0a8h,0b1h,0b2h,000h,000h,0d7h,000h,000h,0b9h,000h,000h	; b069  ................
	defb 0d8h,0d9h,0deh,0dfh,0e4h,0e5h,0e8h,000h,000h,0dah,000h,0e0h,0dbh,000h,0e1h,000h	; b079  ................
	defb 000h,0c4h,000h,000h,0c5h,000h,000h,000h,0dch,0ddh,0e2h,0e3h,0e6h,0e7h,000h,0e9h	; b089  ................

; ----------------------------------------------------------------------
; DATOS e24_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb099..0xb0a5  (12 bytes)
DATA_e24_dib2:
	defb 001h,000h,001h,0ffh,09fh,0b0h,008h,0ffh,0cah,0a6h,0cbh,0b0h	; b099  ............

; ----------------------------------------------------------------------
; DATOS e24_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb0a5..0xb0ad  (8 bytes)
DATA_e24_dib3:
	defb 0adh,0b0h,0b7h,0b0h,0c1h,0b0h,0cbh,0b0h	; b0a5  ........

; ----------------------------------------------------------------------
; DATOS e24_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb0ad..0xb0b7  (10 bytes)
DATA_e24_dib3_1:
	defb 001h,0ffh,0eah,0ebh,0ech,0edh,0eeh,0efh,0f0h,0f1h	; b0ad  ..........

; ----------------------------------------------------------------------
; DATOS e24_dib3_2: la lista 2 de la dib3, hasta 0xFF
;   0xb0b7..0xb0c1  (10 bytes)
DATA_e24_dib3_2:
	defb 001h,0ffh,0f2h,0f3h,0f4h,0f5h,0f6h,0f7h,0f8h,0f9h	; b0b7  ..........

; ----------------------------------------------------------------------
; DATOS e24_dib3_3: la lista 3 de la dib3, hasta 0xFF
;   0xb0c1..0xb0cb  (10 bytes)
DATA_e24_dib3_3:
	defb 001h,0ffh,0fah,0fbh,0fch,0fdh,0eeh,0efh,0f0h,0f1h	; b0c1  ..........

; ----------------------------------------------------------------------
; DATOS e24_dib3_4: la lista 4 de la dib3, hasta 0xFF
;   0xb0cb..0xb0d5  (10 bytes)
DATA_e24_dib3_4:
	defb 001h,0ffh,0f2h,0f3h,0feh,0ffh,0f6h,0f7h,0f8h,0f9h	; b0cb  ..........

; ----------------------------------------------------------------------
; DATOS e24_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb0d5..0xb0f0  (27 bytes)
DATA_e24_dib4:
	defb 0ffh,0deh,0b0h,0e7h,0b0h,0ebh,0b0h,0ech,0b0h,003h,004h,002h,0feh,00bh,019h,002h	; b0d5  ................
	defb 001h,0ffh,0feh,037h,028h,0ffh,0ffh,0feh,012h,049h,0ffh	; b0e5  ...7(....I.

; ----------------------------------------------------------------------
; DATOS e25_dibujo: el dibujo del enemigo 0x25: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb0f0..0xb160  (112 bytes)
DATA_e25_dibujo:
	defb 060h,0b1h,0d8h,0b1h,050h,0b2h,060h,0b2h,0b0h,0b2h,0b1h,0b2h,006h,007h,00bh,000h	; b0f0  `...P.`.........
	defb 001h,000h,008h,010h,004h,004h,00ah,002h,00eh,002h,004h,001h,000h,000h,002h,000h	; b100  ................
	defb 003h,000h,000h,001h,001h,006h,007h,008h,004h,004h,005h,005h,006h,007h,008h,009h	; b110  ................
	defb 009h,00ah,000h,00bh,00ch,00dh,000h,00eh,000h,000h,00bh,00ch,00dh,000h,000h,000h	; b120  ................
	defb 000h,00fh,000h,010h,000h,000h,000h,001h,002h,000h,003h,004h,000h,001h,001h,006h	; b130  ................
	defb 007h,008h,004h,004h,005h,005h,006h,027h,008h,009h,009h,00ah,000h,04bh,02ch,02dh	; b140  .......'.....K,-
	defb 000h,00eh,000h,000h,00bh,00ch,00dh,000h,000h,000h,00fh,00fh,000h,010h,010h,000h	; b150  ................

; ----------------------------------------------------------------------
; DATOS e25_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb160..0xb1d8  (120 bytes)
DATA_e25_dib0:
	defb 000h,000h,013h,014h,01bh,01ch,029h,02ah,01dh,01eh,02bh,02ch,000h,000h,015h,016h	; b160  ......)*..+,....
	defb 000h,000h,017h,018h,000h,000h,019h,01ah,025h,026h,033h,034h,027h,028h,035h,036h	; b170  ........%&34'(56
	defb 000h,037h,043h,044h,038h,039h,045h,000h,01fh,020h,02dh,02eh,03ah,03bh,046h,047h	; b180  .7CD89E.. -.:.FG
	defb 021h,022h,02fh,030h,03ch,03dh,048h,049h,023h,024h,031h,032h,03eh,03fh,04ah,04bh	; b190  !"/0<=HI#$12>?JK
	defb 040h,041h,000h,04ch,042h,000h,04dh,04eh,04fh,050h,059h,05ah,051h,052h,05bh,05ch	; b1a0  @A.LB.MNOPYZQR[\
	defb 063h,064h,069h,06ah,053h,054h,05dh,05eh,065h,066h,06bh,06ch,055h,056h,05fh,060h	; b1b0  cdijST]^efklUV_`
	defb 067h,068h,06dh,06eh,057h,058h,061h,062h,000h,000h,073h,074h,06fh,070h,075h,076h	; b1c0  ghmnWXab..stopuv
	defb 071h,072h,077h,078h,000h,000h,079h,07ah	; b1d0  qrwx..yz

; ----------------------------------------------------------------------
; DATOS e25_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb1d8..0xb250  (120 bytes)
DATA_e25_dib1:
	defb 000h,000h,000h,08dh,000h,000h,000h,09bh,092h,093h,09ch,09dh,000h,000h,08eh,08fh	; b1d8  ................
	defb 000h,000h,090h,000h,000h,000h,091h,000h,099h,09ah,0a4h,0a5h,000h,000h,0a6h,000h	; b1e8  ................
	defb 000h,000h,0afh,0b0h,0a7h,0a8h,0b1h,000h,094h,095h,09eh,09fh,0a9h,0aah,000h,0b2h	; b1f8  ................
	defb 000h,096h,0a0h,0a1h,03ch,03dh,048h,049h,097h,098h,0a2h,0a3h,0abh,0ach,0b3h,000h	; b208  ....<=HI........
	defb 0adh,0aeh,000h,0b4h,000h,000h,0b5h,000h,0b6h,0b7h,0bah,0bbh,051h,052h,05bh,05ch	; b218  ............QR[\
	defb 0beh,0bfh,0c4h,0c5h,053h,054h,05dh,05eh,0c0h,0c1h,000h,000h,055h,056h,05fh,060h	; b228  ....ST]^....UV_`
	defb 0c2h,0c3h,0c6h,0c7h,0b8h,0b9h,0bch,0bdh,000h,000h,000h,0cch,0c8h,0c9h,0cdh,0ceh	; b238  ................
	defb 0cah,0cbh,0cfh,0d0h,000h,000h,0d1h,000h	; b248  ........

; ----------------------------------------------------------------------
; DATOS e25_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb250..0xb260  (16 bytes)
DATA_e25_dib2:
	defb 001h,000h,001h,0ffh,056h,0b2h,007h,0ffh,021h,022h,02fh,030h,03ch,03dh,08bh,08ch	; b250  ....V...!"/0<=..

; ----------------------------------------------------------------------
; DATOS e25_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb260..0xb26a  (10 bytes)
DATA_e25_dib3:
	defb 06ah,0b2h,078h,0b2h,086h,0b2h,094h,0b2h,0a2h,0b2h	; b260  j.x.......

; ----------------------------------------------------------------------
; DATOS e25_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb26a..0xb278  (14 bytes)
DATA_e25_dib3_1:
	defb 004h,0ffh,000h,000h,019h,01ah,07bh,07ch,083h,084h,027h,028h,035h,036h	; b26a  ......{|..'(56

; ----------------------------------------------------------------------
; DATOS e25_dib3_2: la lista 2 de la dib3, hasta 0xFF
;   0xb278..0xb286  (14 bytes)
DATA_e25_dib3_2:
	defb 004h,0ffh,000h,000h,019h,01ah,07dh,07eh,085h,086h,027h,028h,035h,036h	; b278  ......}~..'(56

; ----------------------------------------------------------------------
; DATOS e25_dib3_3: la lista 3 de la dib3, hasta 0xFF
;   0xb286..0xb294  (14 bytes)
DATA_e25_dib3_3:
	defb 004h,0ffh,000h,000h,019h,01ah,07fh,07eh,087h,086h,027h,028h,035h,036h	; b286  .......~..'(56

; ----------------------------------------------------------------------
; DATOS e25_dib3_4: la lista 4 de la dib3, hasta 0xFF
;   0xb294..0xb2a2  (14 bytes)
DATA_e25_dib3_4:
	defb 004h,0ffh,000h,000h,019h,01ah,080h,081h,088h,089h,027h,028h,035h,036h	; b294  ..........'(56

; ----------------------------------------------------------------------
; DATOS e25_dib3_5: la lista 5 de la dib3, hasta 0xFF
;   0xb2a2..0xb2b0  (14 bytes)
DATA_e25_dib3_5:
	defb 004h,0ffh,000h,000h,019h,01ah,082h,081h,08ah,089h,027h,028h,035h,036h	; b2a2  ..........'(56

; ----------------------------------------------------------------------
; DATOS e25_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb2b0..0xb2cd  (29 bytes)
DATA_e25_dib4:
	defb 0ffh,0b9h,0b2h,0c5h,0b2h,0c9h,0b2h,0b9h,0b2h,001h,002h,003h,004h,0feh,017h,057h	; b2b0  ...............W
	defb 004h,005h,001h,001h,0ffh,0feh,039h,006h,0ffh,0feh,039h,069h,0ffh	; b2c0  ......9...9i.

; ----------------------------------------------------------------------
; DATOS e3C_dibujo: el dibujo del enemigo 0x3C: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb2cd..0xb301  (52 bytes)
DATA_e3C_dibujo:
	defb 001h,0b3h,029h,0b3h,051h,0b3h,054h,0b3h,060h,0b3h,061h,0b3h,003h,004h,00fh,000h	; b2cd  ..).Q.T.`.a.....
	defb 001h,000h,000h,005h,004h,002h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h	; b2dd  ................
	defb 000h,003h,003h,000h,000h,004h,004h,000h,000h,021h,041h,000h,002h,043h,023h,005h	; b2ed  .........!A..C#.
	defb 002h,024h,044h,005h	; b2fd

; ----------------------------------------------------------------------
; DATOS e3C_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb301..0xb329  (40 bytes)
DATA_e3C_dib0:
	defb 0d2h,0d3h,0d6h,0d7h,0d4h,0d5h,0d8h,0d9h,000h,0dah,000h,0e0h,000h,0e6h,000h,0ech	; b301  ................
	defb 0dbh,0dch,0e1h,0e2h,0ddh,0deh,0e3h,0e4h,0e7h,0e8h,0edh,0eeh,0e9h,0eah,0efh,0f0h	; b311  ................
	defb 0dfh,000h,0e5h,000h,0ebh,000h,0f1h,000h	; b321  ........

; ----------------------------------------------------------------------
; DATOS e3C_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb329..0xb351  (40 bytes)
DATA_e3C_dib1:
	defb 0d2h,0d3h,0d6h,0d7h,0d4h,0d5h,0d8h,0d9h,000h,000h,000h,0f2h,000h,0f4h,000h,0f6h	; b329  ................
	defb 0dbh,0dch,0e1h,0e2h,0ddh,0deh,0e3h,0e4h,0e7h,0e8h,0edh,0eeh,0e9h,0eah,0efh,0f0h	; b339  ................
	defb 000h,000h,0f3h,000h,0f5h,000h,0f7h,000h	; b349  ........

; ----------------------------------------------------------------------
; DATOS e3C_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb351..0xb354  (3 bytes)
DATA_e3C_dib2:
	defb 000h,000h,0ffh	; b351

; ----------------------------------------------------------------------
; DATOS e3C_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb354..0xb356  (2 bytes)
DATA_e3C_dib3:
	defb 056h,0b3h	; b354

; ----------------------------------------------------------------------
; DATOS e3C_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb356..0xb360  (10 bytes)
DATA_e3C_dib3_1:
	defb 004h,0ffh,0f8h,0f9h,0fch,0fdh,0fah,0fbh,0feh,0ffh	; b356  ..........

; ----------------------------------------------------------------------
; DATOS e3C_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb360..0xb800  (1184 bytes)
DATA_e3C_dib4:
	defb 0ffh,069h,0b3h,071h,0b3h,071h,0b3h,071h,0b3h,0fdh,001h,001h,0feh,025h,020h,001h	; b360  .i.q.q.q.....% .
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b370  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b380  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b390  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b400  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b410  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b420  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b430  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b440  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b450  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b460  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b470  ................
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
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b600  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b610  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b620  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b630  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b640  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b650  ................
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
