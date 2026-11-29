; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - enem_d1_67 (se ejecuta en 0xAE00)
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
	defb 001h,024h,0aeh,000h,000h,0c5h,0afh,002h,049h,0aeh,000h,000h,05dh,0b0h,003h,08eh	; ae00  .$......I...]...
	defb 0aeh,000h,000h,081h,0b1h,004h,0e3h,0aeh,000h,000h,047h,0b2h,005h,060h,0afh,000h	; ae10  ..........G..`..
	defb 000h,03ah,0b4h,000h	; ae20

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
; DATOS e03_lista: la lista del enemigo 0x03: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae8e..0xae9a  (12 bytes)
DATA_e03_lista:
	defb 09ah,0aeh,0d3h,0aeh,0d8h,0aeh,0d9h,0aeh,0dch,0aeh,0e1h,0aeh	; ae8e  ............

; ----------------------------------------------------------------------
; DATOS e03_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae9a..0xaed3  (57 bytes)
DATA_e03_partes:
	defb 007h,000h,000h,000h,002h,000h,014h,000h,004h,000h,002h,000h,000h,000h,008h,000h	; ae9a  ................
	defb 000h,000h,002h,000h,000h,000h,008h,000h,000h,000h,000h,00ah,000h,007h,014h,000h	; aeaa  ................
	defb 000h,00eh,000h,000h,000h,007h,014h,000h,000h,000h,002h,000h,000h,000h,008h,000h	; aeba  ................
	defb 000h,000h,002h,000h,000h,000h,008h,000h,000h	; aeca  .........

; ----------------------------------------------------------------------
; DATOS e03_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaed3..0xaed8  (5 bytes)
DATA_e03_lista1:
	defb 002h,003h,002h,003h,005h	; aed3

; ----------------------------------------------------------------------
; DATOS e03_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaed8..0xaed9  (1 bytes)
DATA_e03_lista2:
	defb 004h	; aed8

; ----------------------------------------------------------------------
; DATOS e03_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaed9..0xaedc  (3 bytes)
DATA_e03_lista3:
	defb 0ffh,0ffh,0ffh	; aed9

; ----------------------------------------------------------------------
; DATOS e03_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaedc..0xaee1  (5 bytes)
DATA_e03_lista4:
	defb 001h,000h,000h,0e2h,0aeh	; aedc

; ======================================================================
; CODIGO 0xaee1..0xaee3  (2 bytes)
; ======================================================================


e03_herido:		; La palabra 5 del enemigo 0x03: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;aee1   ; nada: la rutina esta vacia
e03_parte_0:		; Al enemigo 0x03 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;aee2   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e04_lista: la lista del enemigo 0x04: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaee3..0xaeef  (12 bytes)
DATA_e04_lista:
	defb 0efh,0aeh,050h,0afh,055h,0afh,056h,0afh,059h,0afh,05eh,0afh	; aee3  ..P.U.V.Y.^.

; ----------------------------------------------------------------------
; DATOS e04_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaeef..0xaf50  (97 bytes)
DATA_e04_partes:
	defb 00ch,007h,000h,000h,004h,000h,00fh,000h,000h,000h,000h,006h,000h,000h,00fh,000h	; aeef  ................
	defb 000h,000h,000h,000h,000h,002h,00fh,000h,000h,000h,000h,000h,000h,000h,00fh,000h	; aeff  ................
	defb 005h,000h,000h,000h,000h,006h,00fh,000h,000h,000h,000h,000h,000h,006h,00fh,000h	; af0f  ................
	defb 000h,000h,004h,000h,000h,000h,007h,000h,000h,007h,000h,000h,000h,006h,00fh,000h	; af1f  ................
	defb 000h,000h,004h,000h,000h,000h,007h,000h,000h,000h,004h,000h,000h,000h,007h,000h	; af2f  ................
	defb 000h,000h,000h,006h,000h,000h,00fh,000h,000h,000h,004h,000h,000h,000h,007h,000h	; af3f  ................
	defb 000h	; af4f

; ----------------------------------------------------------------------
; DATOS e04_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf50..0xaf55  (5 bytes)
DATA_e04_lista1:
	defb 003h,005h,003h,002h,006h	; af50

; ----------------------------------------------------------------------
; DATOS e04_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf55..0xaf56  (1 bytes)
DATA_e04_lista2:
	defb 005h	; af55

; ----------------------------------------------------------------------
; DATOS e04_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf56..0xaf59  (3 bytes)
DATA_e04_lista3:
	defb 0ffh,0ffh,0ffh	; af56

; ----------------------------------------------------------------------
; DATOS e04_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf59..0xaf5e  (5 bytes)
DATA_e04_lista4:
	defb 001h,000h,000h,05fh,0afh	; af59

; ======================================================================
; CODIGO 0xaf5e..0xaf60  (2 bytes)
; ======================================================================


e04_herido:		; La palabra 5 del enemigo 0x04: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af5e   ; nada: la rutina esta vacia
e04_parte_0:		; Al enemigo 0x04 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af5f   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e05_lista: la lista del enemigo 0x05: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaf60..0xaf6c  (12 bytes)
DATA_e05_lista:
	defb 06ch,0afh,0b5h,0afh,0bah,0afh,0bbh,0afh,0beh,0afh,0c3h,0afh	; af60  l...........

; ----------------------------------------------------------------------
; DATOS e05_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaf6c..0xafb5  (73 bytes)
DATA_e05_partes:
	defb 009h,000h,000h,00ch,006h,000h,026h,000h,000h,000h,000h,000h,000h,000h,026h,000h	; af6c  ......&.......&.
	defb 006h,000h,003h,000h,000h,000h,019h,000h,000h,000h,000h,000h,000h,01bh,026h,000h	; af7c  ..............&.
	defb 000h,000h,003h,000h,000h,000h,019h,000h,000h,000h,003h,000h,000h,000h,019h,000h	; af8c  ................
	defb 000h,00eh,000h,000h,000h,000h,026h,000h,000h,000h,003h,000h,000h,000h,019h,000h	; af9c  ......&.........
	defb 000h,000h,003h,000h,000h,000h,019h,000h,000h	; afac  .........

; ----------------------------------------------------------------------
; DATOS e05_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xafb5..0xafba  (5 bytes)
DATA_e05_lista1:
	defb 006h,009h,007h,007h,00fh	; afb5

; ----------------------------------------------------------------------
; DATOS e05_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xafba..0xafbb  (1 bytes)
DATA_e05_lista2:
	defb 006h	; afba

; ----------------------------------------------------------------------
; DATOS e05_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xafbb..0xafbe  (3 bytes)
DATA_e05_lista3:
	defb 080h,0ffh,0ffh	; afbb

; ----------------------------------------------------------------------
; DATOS e05_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xafbe..0xafc3  (5 bytes)
DATA_e05_lista4:
	defb 001h,000h,000h,0c4h,0afh	; afbe

; ======================================================================
; CODIGO 0xafc3..0xafc5  (2 bytes)
; ======================================================================


e05_herido:		; La palabra 5 del enemigo 0x05: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;afc3   ; nada: la rutina esta vacia
e05_parte_0:		; Al enemigo 0x05 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;afc4   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e01_dibujo: el dibujo del enemigo 0x01: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xafc5..0xafed  (40 bytes)
DATA_e01_dibujo:
	defb 0edh,0afh,0fdh,0afh,00dh,0b0h,04fh,0b0h,04fh,0b0h,050h,0b0h,002h,003h,000h,000h	; afc5  ......O.O.P.....
	defb 000h,000h,000h,001h,001h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afd5  ................
	defb 001h,000h,000h,001h,000h,001h,001h,001h	; afe5  ........

; ----------------------------------------------------------------------
; DATOS e01_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xafed..0xaffd  (16 bytes)
DATA_e01_dib0:
	defb 000h,000h,04ch,04dh,000h,04eh,000h,052h,04fh,050h,053h,054h,051h,000h,055h,000h	; afed  ..LM.N.ROPSTQ.U.

; ----------------------------------------------------------------------
; DATOS e01_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xaffd..0xb00d  (16 bytes)
DATA_e01_dib1:
	defb 000h,000h,000h,000h,000h,060h,000h,052h,061h,062h,064h,065h,063h,000h,066h,000h	; affd  .....`.Rabdec.f.

; ----------------------------------------------------------------------
; DATOS e01_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb00d..0xb04f  (66 bytes)
DATA_e01_dib2:
	defb 005h,000h,001h,002h,003h,0ffh,019h,0b0h,02bh,0b0h,03dh,0b0h,001h,0ffh,000h,000h	; b00d  ........+.=.....
	defb 056h,04dh,000h,057h,000h,059h,058h,050h,053h,054h,051h,000h,055h,000h,001h,0ffh	; b01d  VM.W.YXPSTQ.U...
	defb 000h,000h,056h,05ah,000h,057h,000h,059h,058h,05bh,05dh,05eh,05ch,000h,05fh,000h	; b02d  ..VZ.W.YX[]^\._.
	defb 001h,0ffh,000h,000h,04ch,05ah,000h,04eh,000h,052h,04fh,05bh,053h,054h,05ch,000h	; b03d  ....LZ.N.RO[ST\.
	defb 05fh,000h	; b04d

; ----------------------------------------------------------------------
; DATOS e01_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb04f..0xb05d  (14 bytes)
DATA_e01_dib3:
	defb 0ffh,058h,0b0h,05ch,0b0h,05ch,0b0h,05ch,0b0h,0feh,01ch,017h,0ffh,0ffh	; b04f  .X.\.\.\......

; ----------------------------------------------------------------------
; DATOS e02_dibujo: el dibujo del enemigo 0x02: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb05d..0xb09d  (64 bytes)
DATA_e02_dibujo:
	defb 09dh,0b0h,0d1h,0b0h,005h,0b1h,073h,0b1h,073h,0b1h,074h,0b1h,003h,006h,002h,000h	; b05d  ......s.s.t.....
	defb 000h,000h,000h,005h,001h,005h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h	; b06d  ................
	defb 000h,000h,000h,002h,003h,003h,005h,000h,002h,002h,004h,004h,005h,005h,000h,000h	; b07d  ................
	defb 001h,000h,000h,000h,002h,002h,023h,023h,005h,005h,002h,002h,004h,004h,005h,005h	; b08d  ......##........

; ----------------------------------------------------------------------
; DATOS e02_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb09d..0xb0d1  (52 bytes)
DATA_e02_dib0:
	defb 067h,068h,069h,06ah,000h,000h,000h,000h,06bh,06ch,072h,073h,000h,07bh,086h,087h	; b09d  ghij....klrs.{..
	defb 07ch,07dh,088h,000h,06dh,06eh,074h,075h,06fh,070h,076h,077h,07eh,07fh,089h,08ah	; b0ad  |}..mntuopvw~...
	defb 080h,081h,08bh,08ch,000h,071h,078h,079h,000h,000h,07ah,000h,082h,083h,000h,08dh	; b0bd  .....qxy..z.....
	defb 084h,085h,08eh,000h	; b0cd

; ----------------------------------------------------------------------
; DATOS e02_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb0d1..0xb105  (52 bytes)
DATA_e02_dib1:
	defb 000h,000h,0a3h,0a4h,000h,000h,000h,000h,0a5h,0a6h,0a8h,0a9h,000h,0adh,000h,0b8h	; b0d1  ................
	defb 0aeh,0afh,0b9h,000h,06dh,06eh,074h,075h,06fh,070h,076h,077h,0b0h,0b1h,0bah,0bbh	; b0e1  ....mntuopvw....
	defb 0b2h,0b3h,0bch,0bdh,000h,0a7h,0aah,0abh,000h,000h,0ach,000h,0b4h,0b5h,000h,0beh	; b0f1  ................
	defb 0b6h,0b7h,0bfh,000h	; b101

; ----------------------------------------------------------------------
; DATOS e02_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb105..0xb173  (110 bytes)
DATA_e02_dib2:
	defb 002h,000h,001h,002h,003h,0ffh,011h,0b1h,01bh,0b1h,047h,0b1h,004h,0ffh,07eh,07fh	; b105  ..........G...~.
	defb 089h,0c0h,080h,081h,0c1h,08ch,002h,005h,004h,0ffh,000h,000h,000h,092h,08fh,000h	; b115  ................
	defb 093h,094h,097h,098h,000h,09eh,099h,09ah,09fh,000h,090h,091h,095h,096h,000h,000h	; b125  ................
	defb 000h,000h,09bh,09ch,000h,0a0h,09dh,000h,0a1h,0a2h,07eh,07fh,089h,0c2h,080h,081h	; b135  ..........~.....
	defb 0c3h,08ch,002h,005h,004h,0ffh,000h,000h,000h,092h,08fh,000h,093h,094h,097h,098h	; b145  ................
	defb 000h,09eh,099h,09ah,09fh,000h,090h,091h,095h,096h,000h,000h,000h,000h,09bh,09ch	; b155  ................
	defb 000h,0a0h,09dh,000h,0a1h,0a2h,07eh,07fh,089h,0c0h,080h,081h,0c1h,08ch	; b165  ......~.......

; ----------------------------------------------------------------------
; DATOS e02_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb173..0xb181  (14 bytes)
DATA_e02_dib3:
	defb 0ffh,07ch,0b1h,080h,0b1h,080h,0b1h,080h,0b1h,0feh,007h,028h,0ffh,0ffh	; b173  .|.........(..

; ----------------------------------------------------------------------
; DATOS e03_dibujo: el dibujo del enemigo 0x03: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb181..0xb1bb  (58 bytes)
DATA_e03_dibujo:
	defb 0bbh,0b1h,0e7h,0b1h,013h,0b2h,01ah,0b2h,034h,0b2h,035h,0b2h,003h,005h,001h,000h	; b181  ........4.5.....
	defb 000h,000h,010h,007h,004h,007h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h	; b191  ................
	defb 000h,002h,002h,004h,003h,003h,000h,006h,005h,007h,000h,000h,000h,001h,000h,000h	; b1a1  ................
	defb 002h,002h,024h,003h,003h,006h,006h,005h,007h,007h	; b1b1  ..$.......

; ----------------------------------------------------------------------
; DATOS e03_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb1bb..0xb1e7  (44 bytes)
DATA_e03_dib0:
	defb 0c4h,0c5h,0c6h,0c7h,000h,0c8h,0d0h,0d1h,0c9h,0cah,0d2h,0d3h,0cdh,0ceh,0d6h,0d7h	; b1bb  ................
	defb 0cfh,000h,0d8h,0d9h,0cbh,0cch,0d4h,0d5h,0dch,0ddh,0e2h,0e3h,000h,000h,000h,000h	; b1cb  ................
	defb 0dah,0dbh,0e0h,0e1h,0deh,0dfh,0e4h,0e5h,000h,000h,000h,000h	; b1db  ............

; ----------------------------------------------------------------------
; DATOS e03_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb1e7..0xb213  (44 bytes)
DATA_e03_dib1:
	defb 000h,000h,0f1h,0f2h,000h,0f3h,000h,000h,0f4h,0f5h,0f7h,0f8h,0f6h,000h,0f9h,0fah	; b1e7  ................
	defb 000h,000h,000h,000h,0cbh,0cch,0d4h,0d5h,0fch,0fdh,000h,000h,000h,000h,000h,000h	; b1f7  ................
	defb 000h,0fbh,000h,000h,0feh,000h,0ffh,000h,000h,000h,000h,000h	; b207  ............

; ----------------------------------------------------------------------
; DATOS e03_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb213..0xb21a  (7 bytes)
DATA_e03_dib2:
	defb 005h,000h,001h,0ffh,019h,0b2h,0ffh	; b213

; ----------------------------------------------------------------------
; DATOS e03_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb21a..0xb21c  (2 bytes)
DATA_e03_dib3:
	defb 01ch,0b2h	; b21a

; ----------------------------------------------------------------------
; DATOS e03_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb21c..0xb234  (24 bytes)
DATA_e03_dib3_1:
	defb 005h,006h,007h,0ffh,0dch,0e8h,0e2h,0e3h,000h,000h,0ebh,0ech,0e6h,0e7h,0edh,000h	; b21c  ................
	defb 0e9h,0eah,000h,0eeh,000h,000h,0efh,0f0h	; b22c  ........

; ----------------------------------------------------------------------
; DATOS e03_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb234..0xb247  (19 bytes)
DATA_e03_dib4:
	defb 0ffh,03dh,0b2h,046h,0b2h,046h,0b2h,046h,0b2h,001h,001h,001h,001h,0feh,019h,028h	; b234  .=.F.F.F.......(
	defb 000h,0ffh,0ffh	; b244

; ----------------------------------------------------------------------
; DATOS e04_dibujo: el dibujo del enemigo 0x04: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb247..0xb2a9  (98 bytes)
DATA_e04_dibujo:
	defb 0a9h,0b2h,011h,0b3h,079h,0b3h,028h,0b4h,028h,0b4h,029h,0b4h,005h,007h,003h,000h	; b247  ....y.(.(.).....
	defb 001h,082h,000h,00ch,002h,006h,00bh,006h,000h,000h,000h,000h,000h,001h,002h,003h	; b257  ................
	defb 004h,004h,000h,000h,000h,005h,005h,006h,000h,000h,000h,007h,008h,008h,006h,009h	; b267  ................
	defb 000h,000h,000h,00ah,00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b277  ................
	defb 001h,002h,003h,004h,004h,000h,000h,005h,025h,025h,046h,006h,000h,007h,007h,048h	; b287  ........%%F....H
	defb 028h,026h,009h,009h,000h,00ah,00ah,00bh,00ch,00ch,000h,000h,00ah,00ah,000h,00ch	; b297  (&..............
	defb 00ch,000h	; b2a7

; ----------------------------------------------------------------------
; DATOS e04_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb2a9..0xb311  (104 bytes)
DATA_e04_dib0:
	defb 023h,024h,02bh,02ch,025h,026h,02dh,02eh,000h,000h,02fh,030h,027h,028h,031h,032h	; b2a9  #$+,%&-.../0'(12
	defb 029h,02ah,000h,000h,000h,033h,000h,03bh,034h,035h,03ch,03dh,036h,037h,03eh,03fh	; b2b9  )*...3..45<=67>?
	defb 038h,039h,040h,041h,03ah,000h,042h,000h,049h,04ah,053h,054h,000h,000h,000h,000h	; b2c9  89@A:.B.IJST....
	defb 043h,044h,04dh,04eh,045h,046h,04fh,050h,047h,048h,051h,052h,04bh,04ch,055h,056h	; b2d9  CDMNEFOPGHQRKLUV
	defb 000h,000h,000h,000h,000h,000h,000h,000h,057h,058h,05dh,05eh,000h,000h,000h,000h	; b2e9  ........WX]^....
	defb 000h,000h,000h,000h,059h,05ah,05fh,060h,05bh,05ch,061h,062h,000h,000h,000h,000h	; b2f9  ....YZ_`[\ab....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b309  ........

; ----------------------------------------------------------------------
; DATOS e04_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb311..0xb379  (104 bytes)
DATA_e04_dib1:
	defb 000h,000h,000h,063h,000h,000h,064h,065h,000h,000h,066h,067h,000h,000h,068h,069h	; b311  ...c..de..fg..hi
	defb 000h,000h,000h,000h,000h,06ah,000h,06ch,034h,035h,03ch,03dh,036h,037h,03eh,03fh	; b321  .....j.l45<=67>?
	defb 038h,039h,040h,041h,06bh,000h,06dh,000h,049h,04ah,053h,054h,000h,000h,000h,000h	; b331  89@Ak.m.IJST....
	defb 000h,06eh,000h,070h,045h,046h,04fh,050h,047h,048h,051h,052h,06fh,000h,000h,000h	; b341  .n.pEFOPGHQRo...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,071h,000h,000h,000h,000h,000h,000h	; b351  .........q......
	defb 000h,000h,000h,000h,072h,073h,000h,000h,074h,000h,000h,000h,000h,000h,000h,000h	; b361  ....rs..t.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b371  ........

; ----------------------------------------------------------------------
; DATOS e04_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb379..0xb428  (175 bytes)
DATA_e04_dib2:
	defb 000h,000h,001h,002h,003h,000h,000h,000h,000h,0ffh,089h,0b3h,0beh,0b3h,0f3h,0b3h	; b379  ................
	defb 007h,009h,00ah,00ch,0ffh,000h,000h,000h,000h,075h,076h,079h,07ah,077h,078h,07bh	; b389  .........uvyzwx{
	defb 07ch,000h,000h,000h,000h,000h,000h,000h,000h,07dh,07eh,080h,081h,000h,000h,000h	; b399  |........}~.....
	defb 000h,000h,000h,000h,000h,05bh,07fh,082h,083h,000h,000h,000h,000h,000h,000h,000h	; b3a9  .....[..........
	defb 000h,000h,000h,000h,000h,007h,009h,00ah,00ch,0ffh,000h,084h,000h,000h,085h,086h	; b3b9  ................
	defb 08ah,08bh,087h,088h,08ch,08dh,089h,000h,000h,000h,000h,000h,000h,000h,08eh,08fh	; b3c9  ................
	defb 092h,093h,000h,000h,000h,000h,000h,000h,000h,000h,090h,091h,094h,095h,000h,000h	; b3d9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,009h,00ah,00ch,0ffh,000h	; b3e9  ................
	defb 096h,000h,09ah,097h,086h,09bh,09ch,087h,098h,09dh,09eh,099h,000h,09fh,000h,000h	; b3f9  ................
	defb 0a0h,000h,000h,0a1h,07eh,0a4h,0a5h,000h,000h,000h,000h,000h,0a8h,000h,000h,05bh	; b409  ....~..........[
	defb 0a2h,0a6h,0a7h,0a3h,000h,000h,000h,0a9h,000h,000h,000h,000h,000h,000h,000h	; b419  ...............

; ----------------------------------------------------------------------
; DATOS e04_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb428..0xb43a  (18 bytes)
DATA_e04_dib3:
	defb 0ffh,031h,0b4h,035h,0b4h,039h,0b4h,039h,0b4h,0feh,004h,028h,0ffh,0feh,038h,038h	; b428  .1.5.9.9...(..88
	defb 0ffh,0ffh	; b438

; ----------------------------------------------------------------------
; DATOS e05_dibujo: el dibujo del enemigo 0x05: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb43a..0xb476  (60 bytes)
DATA_e05_dibujo:
	defb 076h,0b4h,0aeh,0b4h,0e6h,0b4h,006h,0b5h,006h,0b5h,007h,0b5h,004h,004h,002h,000h	; b43a  v...............
	defb 001h,001h,000h,009h,001h,002h,000h,000h,000h,000h,000h,000h,000h,001h,002h,000h	; b44a  ................
	defb 003h,004h,004h,005h,006h,007h,007h,008h,006h,009h,009h,008h,000h,001h,002h,000h	; b45a  ................
	defb 003h,024h,024h,005h,006h,007h,007h,008h,006h,009h,009h,008h	; b46a  .$$.........

; ----------------------------------------------------------------------
; DATOS e05_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb476..0xb4ae  (56 bytes)
DATA_e05_dib0:
	defb 0aah,0abh,0adh,0aeh,000h,0ach,000h,0afh,0b0h,0b1h,0b8h,0b9h,0b2h,0b3h,0bah,0bbh	; b476  ................
	defb 0b4h,0b5h,0bch,0bdh,0b6h,0b7h,0beh,0bfh,0c0h,0c1h,0c8h,0c9h,0d0h,0d1h,000h,0d8h	; b486  ................
	defb 0c2h,0c3h,0cah,0cbh,0c4h,0c5h,0cch,0cdh,0c6h,0c7h,0ceh,0cfh,0d6h,0d7h,0ddh,000h	; b496  ................
	defb 0d2h,0d3h,0d9h,0dah,0d4h,0d5h,0dbh,0dch	; b4a6  ........

; ----------------------------------------------------------------------
; DATOS e05_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb4ae..0xb4e6  (56 bytes)
DATA_e05_dib1:
	defb 000h,000h,0deh,0dfh,000h,000h,000h,000h,000h,0e0h,000h,0e2h,0b2h,0b3h,0bah,0bbh	; b4ae  ................
	defb 0b4h,0b5h,0bch,0e3h,0e1h,000h,0e4h,000h,000h,0e5h,000h,0ebh,000h,0f1h,000h,000h	; b4be  ................
	defb 0e6h,0e7h,0ech,0edh,0e8h,0e9h,0eeh,0efh,0eah,000h,0f0h,000h,0f6h,000h,000h,000h	; b4ce  ................
	defb 0f2h,0f3h,0f7h,0f8h,0f4h,0f5h,0f9h,000h	; b4de  ........

; ----------------------------------------------------------------------
; DATOS e05_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb4e6..0xb506  (32 bytes)
DATA_e05_dib2:
	defb 005h,000h,001h,002h,003h,0ffh,0f2h,0b4h,0fch,0b4h,0f2h,0b4h,007h,0ffh,0c2h,0c3h	; b4e6  ................
	defb 0fah,0fbh,0c4h,0c5h,0fch,0fdh,007h,0ffh,0c2h,0c3h,0fah,0feh,0c4h,0c5h,0ffh,0fdh	; b4f6  ................

; ----------------------------------------------------------------------
; DATOS e05_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb506..0xb600  (250 bytes)
DATA_e05_dib3:
	defb 0ffh,00fh,0b5h,013h,0b5h,013h,0b5h,013h,0b5h,0feh,007h,018h,0ffh,0ffh,000h,000h	; b506  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b516  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b526  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b536  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b546  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b556  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b566  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b576  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b586  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b596  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5a6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5b6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5c6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5d6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5e6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5f6  ..........
