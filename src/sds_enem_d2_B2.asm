; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - enem_d2_B2 (se ejecuta en 0xAE00)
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
	defb 00ch,024h,0aeh,000h,000h,0d5h,0afh,01ch,081h,0aeh,000h,000h,032h,0b1h,01dh,0deh	; ae00  .$..........2...
	defb 0aeh,000h,000h,097h,0b2h,031h,043h,0afh,000h,000h,024h,0b4h,034h,0a8h,0afh,000h	; ae10  .....1C...$.4...
	defb 000h,0b1h,0b5h,000h	; ae20

; ----------------------------------------------------------------------
; DATOS e0C_lista: la lista del enemigo 0x0C: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae24..0xae30  (12 bytes)
DATA_e0C_lista:
	defb 030h,0aeh,071h,0aeh,076h,0aeh,077h,0aeh,07ah,0aeh,07fh,0aeh	; ae24  0.q.v.w.z...

; ----------------------------------------------------------------------
; DATOS e0C_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae30..0xae71  (65 bytes)
DATA_e0C_partes:
	defb 008h,000h,01fh,000h,025h,000h,0b4h,000h,000h,027h,000h,000h,000h,000h,0ffh,000h	; ae30  ....%....'......
	defb 000h,000h,000h,000h,000h,097h,0ffh,000h,000h,00fh,000h,000h,000h,000h,0ffh,000h	; ae40  ................
	defb 000h,017h,000h,000h,000h,000h,087h,000h,000h,000h,01fh,000h,000h,000h,0b4h,000h	; ae50  ................
	defb 000h,000h,000h,000h,000h,025h,0ffh,000h,000h,000h,000h,025h,000h,000h,0ffh,000h	; ae60  .....%.....%....
	defb 000h	; ae70

; ----------------------------------------------------------------------
; DATOS e0C_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xae71..0xae76  (5 bytes)
DATA_e0C_lista1:
	defb 016h,014h,013h,011h,021h	; ae71

; ----------------------------------------------------------------------
; DATOS e0C_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xae76..0xae77  (1 bytes)
DATA_e0C_lista2:
	defb 021h	; ae76

; ----------------------------------------------------------------------
; DATOS e0C_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xae77..0xae7a  (3 bytes)
DATA_e0C_lista3:
	defb 0ffh,0ffh,0ffh	; ae77

; ----------------------------------------------------------------------
; DATOS e0C_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xae7a..0xae7f  (5 bytes)
DATA_e0C_lista4:
	defb 001h,000h,000h,080h,0aeh	; ae7a

; ======================================================================
; CODIGO 0xae7f..0xae81  (2 bytes)
; ======================================================================


e0C_herido:		; La palabra 5 del enemigo 0x0C: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;ae7f   ; nada: la rutina esta vacia
e0C_parte_0:		; Al enemigo 0x0C le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;ae80   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e1C_lista: la lista del enemigo 0x1C: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae81..0xae8d  (12 bytes)
DATA_e1C_lista:
	defb 08dh,0aeh,0ceh,0aeh,0d3h,0aeh,0d4h,0aeh,0d7h,0aeh,0dch,0aeh	; ae81  ............

; ----------------------------------------------------------------------
; DATOS e1C_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae8d..0xaece  (65 bytes)
DATA_e1C_partes:
	defb 008h,000h,01fh,000h,025h,000h,0b4h,000h,000h,027h,000h,000h,000h,000h,0ffh,000h	; ae8d  ....%....'......
	defb 000h,000h,000h,000h,000h,097h,0ffh,000h,000h,00fh,000h,000h,000h,000h,0ffh,000h	; ae9d  ................
	defb 000h,017h,000h,000h,000h,000h,087h,000h,000h,000h,01fh,000h,000h,000h,0b4h,000h	; aead  ................
	defb 000h,000h,000h,000h,000h,025h,0ffh,000h,000h,000h,000h,025h,000h,000h,0ffh,000h	; aebd  .....%.....%....
	defb 000h	; aecd

; ----------------------------------------------------------------------
; DATOS e1C_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaece..0xaed3  (5 bytes)
DATA_e1C_lista1:
	defb 016h,014h,013h,011h,021h	; aece

; ----------------------------------------------------------------------
; DATOS e1C_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaed3..0xaed4  (1 bytes)
DATA_e1C_lista2:
	defb 021h	; aed3

; ----------------------------------------------------------------------
; DATOS e1C_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaed4..0xaed7  (3 bytes)
DATA_e1C_lista3:
	defb 0ffh,0ffh,0ffh	; aed4

; ----------------------------------------------------------------------
; DATOS e1C_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaed7..0xaedc  (5 bytes)
DATA_e1C_lista4:
	defb 001h,000h,000h,0ddh,0aeh	; aed7

; ======================================================================
; CODIGO 0xaedc..0xaede  (2 bytes)
; ======================================================================


e1C_herido:		; La palabra 5 del enemigo 0x1C: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;aedc   ; nada: la rutina esta vacia
e1C_parte_0:		; Al enemigo 0x1C le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;aedd   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e1D_lista: la lista del enemigo 0x1D: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaede..0xaeea  (12 bytes)
DATA_e1D_lista:
	defb 0eah,0aeh,033h,0afh,038h,0afh,039h,0afh,03ch,0afh,041h,0afh	; aede  ..3.8.9.<.A.

; ----------------------------------------------------------------------
; DATOS e1D_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaeea..0xaf33  (73 bytes)
DATA_e1D_partes:
	defb 009h,000h,000h,000h,027h,051h,0e8h,000h,000h,000h,000h,000h,000h,010h,0e8h,000h	; aeea  ....'Q..........
	defb 000h,034h,000h,000h,000h,000h,0e8h,000h,000h,034h,000h,000h,000h,000h,0e8h,000h	; aefa  .4.......4......
	defb 000h,000h,000h,000h,000h,010h,0e8h,000h,000h,000h,000h,000h,000h,020h,0e8h,000h	; af0a  ............. ..
	defb 000h,000h,022h,000h,000h,000h,09bh,000h,000h,000h,022h,000h,000h,000h,09bh,000h	; af1a  ..".......".....
	defb 000h,000h,000h,026h,000h,000h,0e8h,000h,000h	; af2a  ...&.....

; ----------------------------------------------------------------------
; DATOS e1D_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf33..0xaf38  (5 bytes)
DATA_e1D_lista1:
	defb 015h,015h,014h,012h,023h	; af33

; ----------------------------------------------------------------------
; DATOS e1D_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf38..0xaf39  (1 bytes)
DATA_e1D_lista2:
	defb 022h	; af38

; ----------------------------------------------------------------------
; DATOS e1D_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf39..0xaf3c  (3 bytes)
DATA_e1D_lista3:
	defb 0ffh,0ffh,0ffh	; af39

; ----------------------------------------------------------------------
; DATOS e1D_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf3c..0xaf41  (5 bytes)
DATA_e1D_lista4:
	defb 001h,000h,000h,042h,0afh	; af3c

; ======================================================================
; CODIGO 0xaf41..0xaf43  (2 bytes)
; ======================================================================


e1D_herido:		; La palabra 5 del enemigo 0x1D: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af41   ; nada: la rutina esta vacia
e1D_parte_0:		; Al enemigo 0x1D le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af42   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e31_lista: la lista del enemigo 0x31: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaf43..0xaf4f  (12 bytes)
DATA_e31_lista:
	defb 04fh,0afh,098h,0afh,09dh,0afh,09eh,0afh,0a1h,0afh,0a6h,0afh	; af43  O...........

; ----------------------------------------------------------------------
; DATOS e31_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaf4f..0xaf98  (73 bytes)
DATA_e31_partes:
	defb 009h,000h,000h,000h,027h,051h,0e8h,000h,000h,000h,000h,000h,000h,010h,0e8h,000h	; af4f  ....'Q..........
	defb 000h,034h,000h,000h,000h,000h,0e8h,000h,000h,034h,000h,000h,000h,000h,0e8h,000h	; af5f  .4.......4......
	defb 000h,000h,000h,000h,000h,010h,0e8h,000h,000h,000h,000h,000h,000h,020h,0e8h,000h	; af6f  ............. ..
	defb 000h,000h,022h,000h,000h,000h,09bh,000h,000h,000h,022h,000h,000h,000h,09bh,000h	; af7f  ..".......".....
	defb 000h,000h,000h,026h,000h,000h,0e8h,000h,000h	; af8f  ...&.....

; ----------------------------------------------------------------------
; DATOS e31_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf98..0xaf9d  (5 bytes)
DATA_e31_lista1:
	defb 015h,015h,014h,012h,023h	; af98

; ----------------------------------------------------------------------
; DATOS e31_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf9d..0xaf9e  (1 bytes)
DATA_e31_lista2:
	defb 022h	; af9d

; ----------------------------------------------------------------------
; DATOS e31_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf9e..0xafa1  (3 bytes)
DATA_e31_lista3:
	defb 0ffh,0ffh,0ffh	; af9e

; ----------------------------------------------------------------------
; DATOS e31_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xafa1..0xafa6  (5 bytes)
DATA_e31_lista4:
	defb 001h,000h,000h,0a7h,0afh	; afa1

; ======================================================================
; CODIGO 0xafa6..0xafa8  (2 bytes)
; ======================================================================


e31_herido:		; La palabra 5 del enemigo 0x31: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;afa6   ; nada: la rutina esta vacia
e31_parte_0:		; Al enemigo 0x31 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;afa7   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e34_lista: la lista del enemigo 0x34: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xafa8..0xafb4  (12 bytes)
DATA_e34_lista:
	defb 0b4h,0afh,0c5h,0afh,0cah,0afh,0cbh,0afh,0ceh,0afh,0d3h,0afh	; afa8  ............

; ----------------------------------------------------------------------
; DATOS e34_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xafb4..0xafc5  (17 bytes)
DATA_e34_partes:
	defb 002h,000h,000h,027h,000h,000h,0ffh,000h,000h,054h,057h,027h,090h,0f8h,0ffh,000h	; afb4  ...'.....TW'....
	defb 000h	; afc4

; ----------------------------------------------------------------------
; DATOS e34_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xafc5..0xafca  (5 bytes)
DATA_e34_lista1:
	defb 029h,019h,029h,012h,024h	; afc5

; ----------------------------------------------------------------------
; DATOS e34_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xafca..0xafcb  (1 bytes)
DATA_e34_lista2:
	defb 023h	; afca

; ----------------------------------------------------------------------
; DATOS e34_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xafcb..0xafce  (3 bytes)
DATA_e34_lista3:
	defb 0ffh,0ffh,0ffh	; afcb

; ----------------------------------------------------------------------
; DATOS e34_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xafce..0xafd3  (5 bytes)
DATA_e34_lista4:
	defb 001h,000h,000h,0d4h,0afh	; afce

; ======================================================================
; CODIGO 0xafd3..0xafd5  (2 bytes)
; ======================================================================


e34_herido:		; La palabra 5 del enemigo 0x34: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;afd3   ; nada: la rutina esta vacia
e34_parte_0:		; Al enemigo 0x34 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;afd4   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e0C_dibujo: el dibujo del enemigo 0x0C: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xafd5..0xb049  (116 bytes)
DATA_e0C_dibujo:
	defb 049h,0b0h,0b5h,0b0h,021h,0b1h,024h,0b1h,024h,0b1h,025h,0b1h,004h,00bh,009h,000h	; afd5  I...!.$.$.%.....
	defb 000h,000h,000h,008h,008h,007h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afe5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,002h,003h,005h,006h,000h,000h,000h,000h	; aff5  ................
	defb 000h,008h,001h,002h,004h,005h,006h,000h,000h,000h,000h,000h,000h,001h,007h,007h	; b005  ................
	defb 007h,006h,000h,000h,000h,000h,000h,000h,000h,000h,008h,008h,008h,008h,000h,000h	; b015  ................
	defb 000h,000h,000h,001h,002h,023h,005h,006h,008h,000h,000h,000h,000h,008h,001h,022h	; b025  .....#........."
	defb 024h,025h,006h,008h,008h,008h,008h,008h,008h,001h,007h,007h,007h,006h,000h,000h	; b035  $%..............
	defb 000h,000h,000h,000h	; b045

; ----------------------------------------------------------------------
; DATOS e0C_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb049..0xb0b5  (108 bytes)
DATA_e0C_dib0:
	defb 000h,000h,067h,068h,073h,074h,080h,081h,08fh,090h,099h,09ah,05fh,060h,069h,06ah	; b049  ..ghst......_`ij
	defb 075h,076h,082h,083h,061h,062h,06bh,06ch,077h,078h,084h,085h,063h,064h,06dh,06eh	; b059  uv..abklwx..cdmn
	defb 079h,07ah,086h,087h,000h,000h,06fh,070h,07bh,07ch,088h,089h,097h,098h,0a1h,0a2h	; b069  yz....op{|......
	defb 091h,092h,09bh,09ch,093h,094h,09dh,09eh,095h,096h,09fh,0a0h,052h,053h,059h,05ah	; b079  ............RSYZ
	defb 054h,055h,05bh,000h,056h,057h,000h,05ch,058h,000h,05dh,05eh,065h,066h,071h,072h	; b089  TU[.VW.\X.]^efqr
	defb 0a3h,0a4h,0a5h,0a6h,000h,07dh,000h,08ah,07eh,000h,08bh,08ch,000h,07fh,08dh,08eh	; b099  .....}..~.......
	defb 0a7h,0a8h,0ach,0adh,0a9h,000h,0aeh,0afh,0aah,0abh,0b0h,0b1h	; b0a9  ............

; ----------------------------------------------------------------------
; DATOS e0C_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb0b5..0xb121  (108 bytes)
DATA_e0C_dib1:
	defb 000h,000h,0b6h,0b7h,0beh,0bfh,0c2h,0c3h,0c6h,0c7h,0cfh,0d0h,0b2h,0b3h,0b8h,0b9h	; b0b5  ................
	defb 075h,076h,082h,083h,061h,062h,06bh,06ch,077h,078h,084h,085h,0b4h,0b5h,0bah,0bbh	; b0c5  uv..abklwx......
	defb 079h,07ah,086h,087h,000h,000h,0bch,0bdh,0c0h,0c1h,0c4h,0c5h,0cdh,0ceh,0d2h,0d3h	; b0d5  yz..............
	defb 0c8h,0c9h,000h,0d1h,0cah,0cbh,000h,000h,0cch,000h,000h,000h,052h,053h,059h,05ah	; b0e5  ............RSYZ
	defb 054h,055h,05bh,000h,056h,057h,000h,05ch,058h,000h,05dh,05eh,065h,066h,071h,072h	; b0f5  TU[.VW.\X.]^efqr
	defb 000h,000h,0d4h,0d5h,000h,07dh,000h,08ah,07eh,000h,08bh,08ch,000h,07fh,08dh,08eh	; b105  .....}..~.......
	defb 0a7h,0a8h,0ach,0adh,0a9h,000h,0aeh,0afh,0aah,0abh,0b0h,0b1h	; b115  ............

; ----------------------------------------------------------------------
; DATOS e0C_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb121..0xb124  (3 bytes)
DATA_e0C_dib2:
	defb 001h,000h,0ffh	; b121

; ----------------------------------------------------------------------
; DATOS e0C_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb124..0xb132  (14 bytes)
DATA_e0C_dib3:
	defb 0ffh,02dh,0b1h,031h,0b1h,031h,0b1h,031h,0b1h,0feh,018h,0a6h,0ffh,0ffh	; b124  .-.1.1.1......

; ----------------------------------------------------------------------
; DATOS e1C_dibujo: el dibujo del enemigo 0x1C: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb132..0xb1a6  (116 bytes)
DATA_e1C_dibujo:
	defb 0a6h,0b1h,016h,0b2h,086h,0b2h,089h,0b2h,089h,0b2h,08ah,0b2h,004h,00bh,00ah,000h	; b132  ................
	defb 000h,000h,000h,008h,008h,007h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b142  ................
	defb 000h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,001h,002h,003h	; b152  ................
	defb 005h,006h,000h,000h,000h,000h,000h,000h,001h,002h,004h,005h,006h,000h,000h,000h	; b162  ................
	defb 000h,000h,000h,001h,007h,007h,007h,006h,000h,000h,000h,000h,000h,008h,008h,008h	; b172  ................
	defb 008h,000h,000h,008h,000h,000h,000h,008h,008h,001h,002h,023h,005h,006h,008h,008h	; b182  ...........#....
	defb 008h,008h,008h,008h,001h,022h,024h,025h,006h,000h,000h,000h,000h,000h,000h,001h	; b192  ....."$%........
	defb 007h,007h,007h,006h	; b1a2

; ----------------------------------------------------------------------
; DATOS e1C_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb1a6..0xb216  (112 bytes)
DATA_e1C_dib0:
	defb 000h,000h,067h,068h,073h,074h,080h,081h,08fh,090h,099h,09ah,05fh,060h,069h,06ah	; b1a6  ..ghst......_`ij
	defb 075h,076h,082h,083h,061h,062h,06bh,06ch,077h,078h,084h,085h,063h,064h,06dh,06eh	; b1b6  uv..abklwx..cdmn
	defb 079h,07ah,086h,087h,000h,000h,06fh,070h,07bh,07ch,088h,089h,097h,098h,0a1h,0a2h	; b1c6  yz....op{|......
	defb 091h,092h,09bh,09ch,093h,094h,09dh,09eh,095h,096h,09fh,0a0h,000h,0d6h,0ddh,0deh	; b1d6  ................
	defb 0d7h,0d8h,0dfh,000h,0d9h,0dah,000h,0e0h,0dbh,0dch,0e1h,0e2h,0f0h,0f1h,0f2h,0f3h	; b1e6  ................
	defb 000h,000h,000h,0e5h,0e3h,0e4h,0e6h,0e7h,0f4h,0f5h,000h,0f9h,000h,0f6h,0fah,0fbh	; b1f6  ................
	defb 0f7h,0f8h,0fch,0fdh,0e8h,000h,0ebh,0ech,000h,0e9h,0edh,0eeh,0eah,000h,0efh,000h	; b206  ................

; ----------------------------------------------------------------------
; DATOS e1C_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb216..0xb286  (112 bytes)
DATA_e1C_dib1:
	defb 000h,000h,0b6h,0b7h,0beh,0bfh,0c2h,0c3h,0c6h,0c7h,0cfh,0d0h,0b2h,0b3h,0b8h,0b9h	; b216  ................
	defb 075h,076h,082h,083h,061h,062h,06bh,06ch,077h,078h,084h,085h,0b4h,0b5h,0bah,0bbh	; b226  uv..abklwx......
	defb 079h,07ah,086h,087h,000h,000h,0bch,0bdh,0c0h,0c1h,0c4h,0c5h,0cdh,0ceh,0d2h,0d3h	; b236  yz..............
	defb 0c8h,0c9h,000h,0d1h,0cah,0cbh,000h,000h,0cch,000h,000h,000h,000h,0d6h,0ddh,0deh	; b246  ................
	defb 0d7h,0d8h,0dfh,000h,0d9h,0dah,000h,0e0h,0dbh,0dch,0e1h,0e2h,000h,000h,0feh,0ffh	; b256  ................
	defb 000h,000h,000h,0e5h,0e3h,0e4h,0e6h,0e7h,0f4h,0f5h,000h,0f9h,000h,0f6h,0fah,0fbh	; b266  ................
	defb 0f7h,0f8h,0fch,0fdh,0e8h,000h,0ebh,0ech,000h,0e9h,0edh,0eeh,0eah,000h,0efh,000h	; b276  ................

; ----------------------------------------------------------------------
; DATOS e1C_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb286..0xb289  (3 bytes)
DATA_e1C_dib2:
	defb 001h,000h,0ffh	; b286

; ----------------------------------------------------------------------
; DATOS e1C_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb289..0xb297  (14 bytes)
DATA_e1C_dib3:
	defb 0ffh,092h,0b2h,096h,0b2h,096h,0b2h,096h,0b2h,0feh,018h,009h,0ffh,0ffh	; b289  ..............

; ----------------------------------------------------------------------
; DATOS e1D_dibujo: el dibujo del enemigo 0x1D: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb297..0xb32b  (148 bytes)
DATA_e1D_dibujo:
	defb 02bh,0b3h,09fh,0b3h,013h,0b4h,016h,0b4h,016h,0b4h,017h,0b4h,006h,00ah,009h,000h	; b297  +...............
	defb 001h,000h,000h,009h,009h,005h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h	; b2a7  ................
	defb 000h,000h,000h,000h,000h,000h,002h,003h,003h,005h,000h,000h,000h,000h,000h,000h	; b2b7  ................
	defb 002h,004h,004h,005h,000h,000h,000h,000h,000h,000h,000h,006h,006h,000h,000h,000h	; b2c7  ................
	defb 000h,000h,000h,009h,000h,007h,008h,000h,000h,000h,000h,000h,000h,000h,007h,007h	; b2d7  ................
	defb 008h,008h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,000h,000h,000h,000h	; b2e7  ................
	defb 000h,000h,002h,023h,023h,005h,000h,000h,000h,000h,000h,000h,002h,024h,024h,005h	; b2f7  ...##........$$.
	defb 000h,009h,009h,000h,000h,000h,000h,006h,006h,009h,009h,009h,009h,009h,009h,009h	; b307  ................
	defb 000h,007h,008h,000h,000h,000h,000h,009h,009h,000h,007h,007h,008h,008h,000h,000h	; b317  ................
	defb 000h,000h,000h,000h	; b327

; ----------------------------------------------------------------------
; DATOS e1D_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb32b..0xb39f  (116 bytes)
DATA_e1D_dib0:
	defb 01bh,01ch,01fh,020h,01dh,01eh,021h,022h,000h,023h,000h,029h,02fh,030h,037h,038h	; b32b  ... ..!".#.)/078
	defb 024h,025h,02ah,02bh,026h,027h,02ch,02dh,031h,032h,039h,03ah,033h,034h,03bh,03ch	; b33b  $%*+&',-129:34.<
	defb 028h,000h,02eh,000h,035h,036h,03dh,03eh,043h,044h,04ch,04dh,045h,046h,04eh,04fh	; b34b  (...56=>CDLMEFNO
	defb 052h,053h,058h,059h,05ch,05dh,064h,065h,05eh,05fh,066h,067h,054h,055h,05ah,05bh	; b35b  RSXY\]de^_fgTUZ[
	defb 060h,061h,068h,069h,062h,063h,06ah,06bh,000h,000h,03fh,040h,000h,000h,041h,042h	; b36b  `ahibcjk..?@..AB
	defb 000h,047h,000h,000h,048h,049h,000h,000h,04ah,000h,000h,000h,000h,04bh,000h,050h	; b37b  .G..HI..J....K.P
	defb 000h,000h,051h,000h,000h,000h,07ah,07bh,074h,075h,07ch,07dh,056h,057h,000h,000h	; b38b  ..Q...z{tu|}VW..
	defb 082h,000h,000h,000h	; b39b

; ----------------------------------------------------------------------
; DATOS e1D_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb39f..0xb413  (116 bytes)
DATA_e1D_dib1:
	defb 000h,000h,06ch,06dh,000h,000h,06eh,06fh,000h,000h,000h,000h,000h,070h,000h,072h	; b39f  ..lm..no.....p.r
	defb 024h,025h,02ah,02bh,026h,027h,02ch,02dh,031h,032h,039h,03ah,033h,034h,03bh,03ch	; b3af  $%*+&',-129:34.<
	defb 000h,000h,000h,000h,071h,000h,03dh,073h,076h,077h,07eh,07fh,078h,079h,080h,081h	; b3bf  ....q.=svw~.xy..
	defb 083h,084h,087h,088h,000h,08bh,000h,091h,08ch,08dh,092h,093h,085h,086h,089h,08ah	; b3cf  ................
	defb 08eh,08fh,094h,095h,090h,000h,096h,000h,000h,000h,03fh,040h,000h,000h,041h,042h	; b3df  ..........?@..AB
	defb 000h,047h,000h,000h,048h,049h,000h,000h,04ah,000h,000h,000h,000h,04bh,000h,050h	; b3ef  .G..HI..J....K.P
	defb 000h,000h,051h,000h,000h,000h,07ah,07bh,097h,000h,098h,000h,056h,057h,000h,000h	; b3ff  ..Q...z{....VW..
	defb 082h,000h,000h,000h	; b40f

; ----------------------------------------------------------------------
; DATOS e1D_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb413..0xb416  (3 bytes)
DATA_e1D_dib2:
	defb 000h,000h,0ffh	; b413

; ----------------------------------------------------------------------
; DATOS e1D_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb416..0xb424  (14 bytes)
DATA_e1D_dib3:
	defb 0ffh,01fh,0b4h,023h,0b4h,023h,0b4h,023h,0b4h,0feh,038h,098h,0ffh,0ffh	; b416  ...#.#.#..8...

; ----------------------------------------------------------------------
; DATOS e31_dibujo: el dibujo del enemigo 0x31: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb424..0xb4b8  (148 bytes)
DATA_e31_dibujo:
	defb 0b8h,0b4h,02ch,0b5h,0a0h,0b5h,0a3h,0b5h,0a3h,0b5h,0a4h,0b5h,006h,00ah,00ah,000h	; b424  ..,.............
	defb 001h,000h,000h,009h,009h,005h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b434  ................
	defb 000h,000h,000h,001h,001h,000h,000h,000h,000h,000h,000h,000h,002h,003h,003h,005h	; b444  ................
	defb 000h,000h,000h,000h,000h,000h,002h,004h,004h,005h,009h,000h,000h,000h,000h,000h	; b454  ................
	defb 000h,006h,006h,000h,000h,000h,000h,000h,000h,000h,000h,007h,008h,000h,000h,000h	; b464  ................
	defb 000h,000h,000h,000h,007h,007h,008h,008h,000h,000h,000h,000h,000h,000h,000h,001h	; b474  ................
	defb 001h,000h,000h,000h,000h,000h,000h,000h,002h,023h,023h,005h,000h,000h,000h,009h	; b484  .........##.....
	defb 009h,000h,002h,024h,024h,005h,009h,009h,009h,009h,009h,009h,009h,006h,006h,000h	; b494  ...$$...........
	defb 000h,009h,009h,000h,000h,000h,000h,007h,008h,000h,000h,000h,000h,000h,000h,000h	; b4a4  ................
	defb 007h,007h,008h,008h	; b4b4

; ----------------------------------------------------------------------
; DATOS e31_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb4b8..0xb52c  (116 bytes)
DATA_e31_dib0:
	defb 01bh,01ch,01fh,020h,01dh,01eh,021h,022h,000h,023h,000h,029h,02fh,030h,09dh,09eh	; b4b8  ... ..!".#.)/0..
	defb 024h,025h,02ah,02bh,026h,027h,02ch,02dh,031h,032h,039h,03ah,033h,034h,03bh,03ch	; b4c8  $%*+&',-129:34.<
	defb 0b1h,000h,02eh,000h,035h,036h,0b2h,0b3h,043h,044h,0ach,04dh,045h,046h,04eh,0b5h	; b4d8  ....56..CD.MEFN.
	defb 0b0h,053h,058h,059h,05ch,05dh,064h,065h,05eh,05fh,066h,067h,054h,055h,05ah,05bh	; b4e8  .SXY\]de^_fgTUZ[
	defb 0b7h,061h,0b8h,069h,062h,063h,06ah,06bh,000h,000h,099h,09ah,000h,000h,09bh,09ch	; b4f8  .a.ibcjk........
	defb 09fh,0a0h,0a6h,0a7h,000h,000h,0a8h,0a9h,000h,000h,000h,0aah,0a1h,000h,0abh,000h	; b508  ................
	defb 000h,0a2h,000h,000h,0a3h,0a4h,000h,000h,0a5h,000h,000h,000h,000h,0adh,000h,000h	; b518  ................
	defb 0aeh,0afh,000h,000h	; b528

; ----------------------------------------------------------------------
; DATOS e31_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb52c..0xb5a0  (116 bytes)
DATA_e31_dib1:
	defb 000h,000h,06ch,06dh,000h,000h,06eh,06fh,000h,000h,000h,000h,000h,070h,0b9h,09eh	; b52c  ..lm..no.....p..
	defb 024h,025h,02ah,02bh,026h,027h,02ch,02dh,031h,032h,039h,03ah,033h,034h,03bh,03ch	; b53c  $%*+&',-129:34.<
	defb 000h,000h,000h,000h,071h,000h,0bah,000h,076h,077h,07eh,07fh,078h,079h,080h,081h	; b54c  ....q...vw~.xy..
	defb 083h,084h,087h,088h,000h,08bh,000h,091h,08ch,08dh,092h,093h,085h,086h,089h,08ah	; b55c  ................
	defb 08eh,08fh,094h,095h,090h,000h,096h,000h,000h,000h,099h,09ah,000h,000h,09bh,09ch	; b56c  ................
	defb 000h,0b4h,000h,0b6h,000h,000h,0a8h,0a9h,000h,000h,000h,0aah,0a1h,000h,0abh,000h	; b57c  ................
	defb 000h,0a2h,000h,000h,0a3h,0a4h,000h,000h,0a5h,000h,000h,000h,000h,0adh,000h,000h	; b58c  ................
	defb 0aeh,0afh,000h,000h	; b59c

; ----------------------------------------------------------------------
; DATOS e31_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb5a0..0xb5a3  (3 bytes)
DATA_e31_dib2:
	defb 000h,000h,0ffh	; b5a0

; ----------------------------------------------------------------------
; DATOS e31_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb5a3..0xb5b1  (14 bytes)
DATA_e31_dib3:
	defb 0ffh,0ach,0b5h,0b0h,0b5h,0b0h,0b5h,0b0h,0b5h,0feh,038h,008h,0ffh,0ffh	; b5a3  ..........8...

; ----------------------------------------------------------------------
; DATOS e34_dibujo: el dibujo del enemigo 0x34: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb5b1..0xb5f1  (64 bytes)
DATA_e34_dibujo:
	defb 0f1h,0b5h,0f1h,0b5h,039h,0b6h,03ch,0b6h,03ch,0b6h,03dh,0b6h,006h,003h,000h,000h	; b5b1  ....9.<.<.=.....
	defb 001h,000h,000h,001h,001h,001h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h	; b5c1  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; b5d1  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; b5e1  ................

; ----------------------------------------------------------------------
; DATOS e34_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb5f1..0xb639  (72 bytes)
DATA_e34_dib0:
	defb 000h,0bbh,0bfh,0c0h,0bch,0bdh,0c1h,0c2h,0beh,000h,0c3h,0c4h,0c5h,0c6h,0cbh,0cch	; b5f1  ................
	defb 0c7h,0c8h,0cdh,0ceh,0c9h,0cah,0cfh,0d0h,0d1h,0d2h,0d7h,0d8h,0d3h,0d4h,0d9h,0dah	; b601  ................
	defb 0d5h,0d6h,0dbh,0dch,0ddh,0deh,0e3h,0e4h,0dfh,0e0h,0e5h,0e6h,0e1h,0e2h,0e7h,0e8h	; b611  ................
	defb 0e9h,0eah,0efh,0f0h,0ebh,0ech,0f1h,0f2h,0edh,0eeh,0f3h,0f4h,0f5h,0f6h,0fbh,0fch	; b621  ................
	defb 0f7h,0f8h,000h,0fdh,0f9h,0fah,0feh,0ffh	; b631  ........

; ----------------------------------------------------------------------
; DATOS e34_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb639..0xb63c  (3 bytes)
DATA_e34_dib2:
	defb 000h,000h,0ffh	; b639

; ----------------------------------------------------------------------
; DATOS e34_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb63c..0xb800  (452 bytes)
DATA_e34_dib3:
	defb 0ffh,045h,0b6h,049h,0b6h,049h,0b6h,049h,0b6h,0feh,03eh,00fh,0ffh,0ffh,006h,00ch	; b63c  .E.I.I.I..>.....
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
