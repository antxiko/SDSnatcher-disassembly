; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - enem_d3_CB (se ejecuta en 0xAE00)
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
	defb 03dh,031h,0aeh,01dh,0aeh,0f5h,0afh,03eh,08eh,0aeh,027h,0aeh,0f5h,0afh,026h,0ebh	; ae00  =1.....>..'...&.
	defb 0aeh,000h,000h,0feh,0b0h,027h,058h,0afh,000h,000h,01bh,0b2h,000h	; ae10  .....'X......

; ----------------------------------------------------------------------
; DATOS e3D_sucesos: los sucesos del enemigo 0x3D: byte y rutina, 3 bytes cada
;   uno, hasta 0xFF (pagina1_d1 0x7F83 ficha_bc)
;   0xae1d..0xae21  (4 bytes)
DATA_e3D_sucesos:
	defb 000h,021h,0aeh,0ffh	; ae1d

; ======================================================================
; CODIGO 0xae21..0xae27  (6 bytes)
; ======================================================================


e3D_suceso_0:		; El suceso 0 del enemigo 0x3D (pagina1_d1 0x7F83 ficha_bc, lista 0xAE1D)
	ld a,022h		;ae21   ; el aviso 0x22...
	call 04006h		;ae23   ; -> pagina1_d1 L_4006 | ...(pagina1_d1 0x59C3)
	ret			;ae26   ; vuelve

; ----------------------------------------------------------------------
; DATOS e3E_sucesos: los sucesos del enemigo 0x3E: byte y rutina, 3 bytes cada
;   uno, hasta 0xFF (pagina1_d1 0x7F83 ficha_bc)
;   0xae27..0xae2b  (4 bytes)
DATA_e3E_sucesos:
	defb 000h,02bh,0aeh,0ffh	; ae27

; ======================================================================
; CODIGO 0xae2b..0xae31  (6 bytes)
; ======================================================================


e3E_suceso_0:		; El suceso 0 del enemigo 0x3E (pagina1_d1 0x7F83 ficha_bc, lista 0xAE27)
	ld a,023h		;ae2b   ; el aviso 0x23...
	call 04006h		;ae2d   ; -> pagina1_d1 L_4006 | ...(pagina1_d1 0x59C3)
	ret			;ae30   ; vuelve

; ----------------------------------------------------------------------
; DATOS e3D_lista: la lista del enemigo 0x3D: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae31..0xae3d  (12 bytes)
DATA_e3D_lista:
	defb 03dh,0aeh,07eh,0aeh,083h,0aeh,084h,0aeh,087h,0aeh,08ch,0aeh	; ae31  =.~.........

; ----------------------------------------------------------------------
; DATOS e3D_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae3d..0xae7e  (65 bytes)
DATA_e3D_partes:
	defb 008h,000h,000h,000h,02dh,023h,098h,000h,000h,093h,000h,000h,000h,023h,0ffh,000h	; ae3d  ....-#.......#..
	defb 000h,000h,000h,056h,000h,000h,0feh,000h,000h,000h,000h,000h,000h,008h,04ch,000h	; ae4d  ...V..........L.
	defb 000h,000h,000h,000h,000h,008h,04ch,000h,000h,000h,000h,000h,000h,059h,0feh,000h	; ae5d  ......L......Y..
	defb 000h,000h,038h,000h,000h,000h,0a9h,000h,000h,000h,038h,000h,000h,000h,0a9h,000h	; ae6d  ..8.......8.....
	defb 000h	; ae7d

; ----------------------------------------------------------------------
; DATOS e3D_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xae7e..0xae83  (5 bytes)
DATA_e3D_lista1:
	defb 01bh,01eh,018h,01ch,037h	; ae7e

; ----------------------------------------------------------------------
; DATOS e3D_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xae83..0xae84  (1 bytes)
DATA_e3D_lista2:
	defb 02dh	; ae83

; ----------------------------------------------------------------------
; DATOS e3D_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xae84..0xae87  (3 bytes)
DATA_e3D_lista3:
	defb 0ffh,0ffh,0ffh	; ae84

; ----------------------------------------------------------------------
; DATOS e3D_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xae87..0xae8c  (5 bytes)
DATA_e3D_lista4:
	defb 001h,000h,000h,08dh,0aeh	; ae87

; ======================================================================
; CODIGO 0xae8c..0xae8e  (2 bytes)
; ======================================================================


e3D_herido:		; La palabra 5 del enemigo 0x3D: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;ae8c   ; nada: la rutina esta vacia
e3D_parte_0:		; Al enemigo 0x3D le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;ae8d   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e3E_lista: la lista del enemigo 0x3E: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae8e..0xae9a  (12 bytes)
DATA_e3E_lista:
	defb 09ah,0aeh,0dbh,0aeh,0e0h,0aeh,0e1h,0aeh,0e4h,0aeh,0e9h,0aeh	; ae8e  ............

; ----------------------------------------------------------------------
; DATOS e3E_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae9a..0xaedb  (65 bytes)
DATA_e3E_partes:
	defb 008h,000h,000h,000h,02dh,023h,098h,000h,000h,093h,000h,000h,000h,023h,0ffh,000h	; ae9a  ....-#.......#..
	defb 000h,000h,000h,056h,000h,000h,0feh,000h,000h,000h,000h,000h,000h,008h,04ch,000h	; aeaa  ...V..........L.
	defb 000h,000h,000h,000h,000h,008h,04ch,000h,000h,000h,000h,000h,000h,059h,0feh,000h	; aeba  ......L......Y..
	defb 000h,000h,038h,000h,000h,000h,0a9h,000h,000h,000h,038h,000h,000h,000h,0a9h,000h	; aeca  ..8.......8.....
	defb 000h	; aeda

; ----------------------------------------------------------------------
; DATOS e3E_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaedb..0xaee0  (5 bytes)
DATA_e3E_lista1:
	defb 01bh,01eh,018h,01ch,037h	; aedb

; ----------------------------------------------------------------------
; DATOS e3E_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaee0..0xaee1  (1 bytes)
DATA_e3E_lista2:
	defb 02dh	; aee0

; ----------------------------------------------------------------------
; DATOS e3E_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaee1..0xaee4  (3 bytes)
DATA_e3E_lista3:
	defb 0ffh,0ffh,0ffh	; aee1

; ----------------------------------------------------------------------
; DATOS e3E_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaee4..0xaee9  (5 bytes)
DATA_e3E_lista4:
	defb 001h,000h,000h,0eah,0aeh	; aee4

; ======================================================================
; CODIGO 0xaee9..0xaeeb  (2 bytes)
; ======================================================================


e3E_herido:		; La palabra 5 del enemigo 0x3E: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;aee9   ; nada: la rutina esta vacia
e3E_parte_0:		; Al enemigo 0x3E le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;aeea   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e26_lista: la lista del enemigo 0x26: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaeeb..0xaef7  (12 bytes)
DATA_e26_lista:
	defb 0f7h,0aeh,048h,0afh,04dh,0afh,04eh,0afh,051h,0afh,056h,0afh	; aeeb  ..H.M.N.Q.V.

; ----------------------------------------------------------------------
; DATOS e26_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaef7..0xaf48  (81 bytes)
DATA_e26_partes:
	defb 00ah,000h,000h,000h,033h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,0ffh,000h	; aef7  ....3...........
	defb 032h,000h,014h,000h,000h,030h,0b6h,000h,000h,015h,000h,000h,000h,060h,0ffh,000h	; af07  2....0.......`..
	defb 000h,000h,014h,000h,000h,030h,0b6h,000h,000h,000h,02fh,000h,000h,000h,0b6h,000h	; af17  .....0..../.....
	defb 000h,056h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,060h,000h,000h,0ffh,000h	; af27  .V.........`....
	defb 000h,000h,000h,060h,000h,000h,0ffh,000h,000h,000h,02fh,000h,000h,000h,0b6h,000h	; af37  ...`....../.....
	defb 000h	; af47

; ----------------------------------------------------------------------
; DATOS e26_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf48..0xaf4d  (5 bytes)
DATA_e26_lista1:
	defb 01eh,022h,01bh,020h,03eh	; af48

; ----------------------------------------------------------------------
; DATOS e26_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf4d..0xaf4e  (1 bytes)
DATA_e26_lista2:
	defb 032h	; af4d

; ----------------------------------------------------------------------
; DATOS e26_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf4e..0xaf51  (3 bytes)
DATA_e26_lista3:
	defb 0ffh,0ffh,0ffh	; af4e

; ----------------------------------------------------------------------
; DATOS e26_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf51..0xaf56  (5 bytes)
DATA_e26_lista4:
	defb 001h,000h,000h,057h,0afh	; af51

; ======================================================================
; CODIGO 0xaf56..0xaf58  (2 bytes)
; ======================================================================


e26_herido:		; La palabra 5 del enemigo 0x26: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af56   ; nada: la rutina esta vacia
e26_parte_0:		; Al enemigo 0x26 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af57   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e27_lista: la lista del enemigo 0x27: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaf58..0xaf64  (12 bytes)
DATA_e27_lista:
	defb 064h,0afh,0e5h,0afh,0eah,0afh,0ebh,0afh,0eeh,0afh,0f3h,0afh	; af58  d...........

; ----------------------------------------------------------------------
; DATOS e27_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaf64..0xafe5  (129 bytes)
DATA_e27_partes:
	defb 010h,000h,000h,07fh,0dch,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,0ffh,000h	; af64  ................
	defb 034h,000h,014h,000h,000h,000h,0ffh,000h,000h,018h,000h,000h,000h,090h,0ffh,000h	; af74  4...............
	defb 000h,00ch,000h,000h,000h,030h,0ffh,000h,000h,024h,000h,000h,000h,000h,0ffh,000h	; af84  .....0...$......
	defb 000h,00ch,000h,000h,000h,030h,0ffh,000h,000h,000h,014h,000h,000h,000h,0ffh,000h	; af94  .....0..........
	defb 000h,000h,014h,000h,000h,000h,0ffh,000h,000h,000h,00dh,000h,000h,000h,052h,000h	; afa4  ..............R.
	defb 000h,000h,000h,06ah,000h,000h,0ffh,000h,000h,024h,000h,000h,000h,000h,0ffh,000h	; afb4  ...j.....$......
	defb 000h,000h,000h,06ah,000h,000h,0ffh,000h,000h,000h,01bh,000h,000h,000h,0dch,000h	; afc4  ...j............
	defb 000h,000h,00dh,000h,000h,000h,052h,000h,000h,000h,014h,000h,000h,000h,0ffh,000h	; afd4  ......R.........
	defb 000h	; afe4

; ----------------------------------------------------------------------
; DATOS e27_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xafe5..0xafea  (5 bytes)
DATA_e27_lista1:
	defb 023h,022h,035h,023h,044h	; afe5

; ----------------------------------------------------------------------
; DATOS e27_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xafea..0xafeb  (1 bytes)
DATA_e27_lista2:
	defb 037h	; afea

; ----------------------------------------------------------------------
; DATOS e27_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xafeb..0xafee  (3 bytes)
DATA_e27_lista3:
	defb 080h,080h,080h	; afeb

; ----------------------------------------------------------------------
; DATOS e27_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xafee..0xaff3  (5 bytes)
DATA_e27_lista4:
	defb 001h,000h,000h,0f4h,0afh	; afee

; ======================================================================
; CODIGO 0xaff3..0xaff5  (2 bytes)
; ======================================================================


e27_herido:		; La palabra 5 del enemigo 0x27: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;aff3   ; nada: la rutina esta vacia
e27_parte_0:		; Al enemigo 0x27 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;aff4   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e3D_dibujo: el dibujo del enemigo 0x3D: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xaff5..0xb041  (76 bytes)
DATA_e3D_dibujo:
	defb 041h,0b0h,08dh,0b0h,0d9h,0b0h,0dch,0b0h,0ech,0b0h,0edh,0b0h,006h,004h,007h,000h	; aff5  A...............
	defb 000h,000h,000h,008h,003h,002h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h	; b005  ................
	defb 000h,002h,002h,000h,000h,003h,003h,004h,005h,006h,006h,000h,000h,007h,008h,000h	; b015  ................
	defb 000h,007h,008h,000h,001h,001h,001h,000h,002h,002h,002h,002h,003h,003h,003h,004h	; b025  ................
	defb 005h,006h,006h,004h,000h,007h,008h,000h,000h,007h,008h,000h	; b035  ............

; ----------------------------------------------------------------------
; DATOS e3D_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb041..0xb08d  (76 bytes)
DATA_e3D_dib0:
	defb 000h,000h,000h,013h,048h,010h,014h,015h,011h,012h,016h,017h,000h,018h,000h,01eh	; b041  ....H...........
	defb 019h,01ah,01fh,020h,01bh,01ch,021h,022h,01dh,000h,023h,000h,000h,024h,000h,02bh	; b051  ... ..!"..#..$.+
	defb 025h,026h,02ch,02dh,027h,028h,02eh,02fh,029h,02ah,030h,031h,038h,000h,000h,000h	; b061  %&,-'(./)*018...
	defb 032h,033h,039h,03ah,034h,035h,03bh,03ch,036h,037h,03dh,03eh,03fh,040h,043h,044h	; b071  239:45.<67=>?@CD
	defb 000h,047h,04ah,04bh,041h,042h,045h,046h,000h,049h,000h,04ch	; b081  .GJKABEF.I.L

; ----------------------------------------------------------------------
; DATOS e3D_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb08d..0xb0d9  (76 bytes)
DATA_e3D_dib1:
	defb 000h,000h,000h,000h,053h,054h,057h,058h,055h,056h,059h,05ah,000h,05bh,000h,061h	; b08d  ....STWXUVYZ.[.a
	defb 05ch,05dh,062h,063h,05eh,05fh,064h,065h,060h,000h,066h,000h,000h,067h,000h,06eh	; b09d  \]bc^_de`.f..g.n
	defb 068h,069h,06fh,070h,06ah,06bh,071h,072h,06ch,06dh,073h,074h,07bh,000h,000h,000h	; b0ad  hiopjkqrlmst{...
	defb 075h,076h,07ch,07dh,077h,078h,07eh,07fh,079h,07ah,080h,081h,000h,082h,000h,085h	; b0bd  uv|}wx~.yz......
	defb 000h,088h,000h,08ah,083h,084h,086h,087h,000h,089h,000h,08bh	; b0cd  ............

; ----------------------------------------------------------------------
; DATOS e3D_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb0d9..0xb0dc  (3 bytes)
DATA_e3D_dib2:
	defb 000h,000h,0ffh	; b0d9

; ----------------------------------------------------------------------
; DATOS e3D_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb0dc..0xb0de  (2 bytes)
DATA_e3D_dib3:
	defb 0deh,0b0h	; b0dc

; ----------------------------------------------------------------------
; DATOS e3D_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb0de..0xb0ec  (14 bytes)
DATA_e3D_dib3_1:
	defb 003h,0ffh,000h,024h,000h,02bh,025h,04dh,04fh,050h,04eh,028h,051h,052h	; b0de  ...$.+%MOPN(QR

; ----------------------------------------------------------------------
; DATOS e3D_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb0ec..0xb0fe  (18 bytes)
DATA_e3D_dib4:
	defb 0ffh,0f5h,0b0h,0fdh,0b0h,0fdh,0b0h,0fdh,0b0h,0fdh,001h,001h,0feh,028h,020h,001h	; b0ec  .............( .
	defb 0ffh,0ffh	; b0fc

; ----------------------------------------------------------------------
; DATOS e26_dibujo: el dibujo del enemigo 0x26: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb0fe..0xb14a  (76 bytes)
DATA_e26_dibujo:
	defb 04ah,0b1h,09ah,0b1h,0eah,0b1h,0fah,0b1h,002h,0b2h,003h,0b2h,004h,006h,00fh,000h	; b0fe  J...............
	defb 000h,000h,008h,00ah,008h,005h,009h,005h,000h,000h,001h,001h,000h,000h,001h,002h	; b10e  ................
	defb 000h,000h,003h,003h,004h,004h,005h,005h,006h,006h,007h,007h,00ah,00ah,006h,006h	; b11e  ................
	defb 008h,009h,00ah,00ah,000h,000h,001h,002h,000h,000h,003h,003h,024h,044h,005h,005h	; b12e  ............$D..
	defb 006h,006h,047h,027h,00ah,00ah,026h,006h,048h,029h,00ah,04ah	; b13e  ..G'..&.H).J

; ----------------------------------------------------------------------
; DATOS e26_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb14a..0xb19a  (80 bytes)
DATA_e26_dib0:
	defb 08ch,08dh,090h,091h,08eh,08fh,092h,093h,094h,095h,0a0h,0a1h,096h,097h,0a2h,0a3h	; b14a  ................
	defb 098h,099h,0a4h,0a5h,09ah,09bh,0a6h,0a7h,09ch,09dh,0a8h,0a9h,09eh,09fh,0aah,0abh	; b15a  ................
	defb 0ach,0adh,0b8h,0b9h,0aeh,0afh,0bah,0bbh,0c4h,0c5h,0d0h,0d1h,0c6h,0c7h,0d2h,000h	; b16a  ................
	defb 0b0h,0b1h,0bch,0bdh,0b2h,0b3h,0beh,0bfh,0c8h,0c9h,0d3h,0d4h,0cah,0cbh,0d5h,0d6h	; b17a  ................
	defb 0b4h,0b5h,0c0h,0c1h,0b6h,0b7h,0c2h,0c3h,0cch,0cdh,000h,0d7h,0ceh,0cfh,0d8h,0d9h	; b18a  ................

; ----------------------------------------------------------------------
; DATOS e26_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb19a..0xb1ea  (80 bytes)
DATA_e26_dib1:
	defb 000h,000h,0e0h,0e1h,000h,000h,000h,000h,0e2h,0e3h,0eah,0ebh,0e4h,0e5h,0ech,0edh	; b19a  ................
	defb 098h,099h,0a4h,0a5h,09ah,09bh,0a6h,0a7h,0e6h,0e7h,0eeh,0efh,0e8h,0e9h,0f0h,0f1h	; b1aa  ................
	defb 0f2h,0f3h,0f6h,0f7h,0f4h,0f5h,0f8h,0f9h,0c4h,0c5h,0d0h,0d1h,0fah,0fbh,0feh,000h	; b1ba  ................
	defb 0b0h,0b1h,0bch,0bdh,0b2h,0b3h,0beh,0bfh,0c8h,0c9h,0d3h,0d4h,0cah,0cbh,0d5h,0d6h	; b1ca  ................
	defb 0f2h,0f3h,0f6h,0f7h,0f4h,0f5h,0f8h,0f9h,0fch,0fdh,000h,0ffh,0ceh,0cfh,0d8h,0d9h	; b1da  ................

; ----------------------------------------------------------------------
; DATOS e26_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb1ea..0xb1fa  (16 bytes)
DATA_e26_dib2:
	defb 001h,000h,001h,0ffh,0f0h,0b1h,007h,0ffh,0b0h,0b1h,0bch,0deh,0b2h,0b3h,0dfh,0bfh	; b1ea  ................

; ----------------------------------------------------------------------
; DATOS e26_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb1fa..0xb1fc  (2 bytes)
DATA_e26_dib3:
	defb 0fch,0b1h	; b1fa

; ----------------------------------------------------------------------
; DATOS e26_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb1fc..0xb202  (6 bytes)
DATA_e26_dib3_1:
	defb 001h,0ffh,0dah,0dbh,0dch,0ddh	; b1fc

; ----------------------------------------------------------------------
; DATOS e26_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb202..0xb21b  (25 bytes)
DATA_e26_dib4:
	defb 0ffh,00bh,0b2h,00fh,0b2h,013h,0b2h,014h,0b2h,0feh,039h,024h,0ffh,0feh,039h,03bh	; b202  ..........9$..9.
	defb 0ffh,0ffh,001h,001h,0feh,008h,028h,001h,0ffh	; b212  ......(..

; ----------------------------------------------------------------------
; DATOS e27_dibujo: el dibujo del enemigo 0x27: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb21b..0xb2b5  (154 bytes)
DATA_e27_dibujo:
	defb 0b5h,0b2h,05dh,0b3h,005h,0b4h,01ah,0b4h,032h,0b4h,033h,0b4h,007h,009h,00bh,000h	; b21b  ..].....2.3.....
	defb 001h,000h,000h,010h,001h,004h,00bh,006h,00dh,006h,000h,000h,000h,000h,001h,000h	; b22b  ................
	defb 000h,002h,000h,000h,000h,000h,000h,001h,004h,004h,004h,000h,000h,000h,000h,000h	; b23b  ................
	defb 003h,005h,004h,007h,008h,000h,000h,000h,003h,003h,005h,006h,007h,008h,008h,000h	; b24b  ................
	defb 009h,009h,00ah,00bh,00ch,00dh,00fh,010h,010h,009h,009h,00ah,00eh,00eh,00eh,00fh	; b25b  ................
	defb 010h,010h,009h,009h,00ah,000h,000h,000h,00fh,010h,010h,000h,000h,001h,000h,000h	; b26b  ................
	defb 002h,000h,000h,000h,000h,000h,001h,004h,024h,004h,000h,000h,000h,000h,000h,003h	; b27b  ........$.......
	defb 025h,024h,047h,008h,000h,000h,000h,003h,043h,045h,046h,027h,028h,008h,000h,009h	; b28b  %$G.....CEF'(...
	defb 029h,00ah,04bh,02ch,02dh,00fh,050h,010h,009h,049h,00ah,00eh,00eh,00eh,00fh,030h	; b29b  ).K,-.P..I.....0
	defb 010h,009h,029h,00ah,000h,000h,000h,00fh,030h,010h	; b2ab  ..).....0.

; ----------------------------------------------------------------------
; DATOS e27_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb2b5..0xb35d  (168 bytes)
DATA_e27_dib0:
	defb 009h,00ah,00dh,00eh,011h,012h,019h,01ah,00bh,00ch,00fh,010h,021h,022h,02bh,02ch	; b2b5  ............!"+,
	defb 035h,036h,043h,044h,037h,038h,045h,046h,013h,014h,01bh,01ch,015h,016h,01dh,01eh	; b2c5  56CD78EF........
	defb 017h,018h,01fh,020h,025h,026h,02fh,030h,023h,024h,02dh,02eh,039h,03ah,047h,048h	; b2d5  ... %&/0#$-.9:GH
	defb 03bh,03ch,049h,04ah,027h,028h,031h,032h,03dh,03eh,04bh,04ch,029h,02ah,033h,034h	; b2e5  .<IJ'(12=>KL)*34
	defb 03fh,040h,04dh,04eh,041h,042h,04fh,050h,051h,052h,061h,062h,053h,054h,063h,064h	; b2f5  ?@MNABOPQRabSTcd
	defb 071h,072h,081h,082h,073h,074h,083h,084h,08fh,090h,000h,098h,091h,092h,099h,09ah	; b305  qr..st..........
	defb 055h,056h,065h,066h,075h,076h,085h,086h,093h,094h,09bh,09ch,057h,058h,067h,068h	; b315  UVefuv......WXgh
	defb 059h,05ah,069h,06ah,05bh,05ch,06bh,06ch,077h,078h,087h,088h,079h,07ah,089h,08ah	; b325  YZij[\klwx..yz..
	defb 07bh,07ch,08bh,08ch,05dh,05eh,06dh,06eh,07dh,07eh,08dh,08eh,095h,096h,09dh,09eh	; b335  {|..]^mn}~......
	defb 05fh,060h,06fh,070h,0bah,0bbh,0c2h,0c3h,07fh,080h,083h,084h,0cah,0cbh,0d4h,0d5h	; b345  _`op............
	defb 091h,097h,09fh,0a0h,0ddh,0deh,0e3h,0e4h	; b355  ........

; ----------------------------------------------------------------------
; DATOS e27_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb35d..0xb405  (168 bytes)
DATA_e27_dib1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0a5h,000h,0aeh,0afh,0b2h,0b3h	; b35d  ................
	defb 0b6h,0b7h,0b8h,0b9h,037h,038h,045h,046h,0a6h,0a7h,0aah,0abh,015h,016h,01dh,01eh	; b36d  ....78EF........
	defb 0a8h,0a9h,0ach,0adh,025h,026h,02fh,030h,023h,024h,02dh,02eh,039h,03ah,047h,048h	; b37d  ....%&/0#$-.9:GH
	defb 03bh,03ch,049h,04ah,027h,028h,031h,032h,03dh,03eh,04bh,04ch,0b0h,0b1h,0b4h,0b5h	; b38d  .<IJ'(12=>KL....
	defb 03fh,040h,04dh,04eh,0f0h,0f1h,0f2h,0f3h,0bch,0bdh,0c4h,0c5h,053h,054h,063h,064h	; b39d  ?@MN........STcd
	defb 0cch,0c9h,0d6h,0d7h,073h,074h,083h,084h,0dfh,0e0h,000h,0e5h,091h,092h,099h,09ah	; b3ad  ....st..........
	defb 0beh,0bfh,0c6h,0c7h,0cdh,0ceh,0d3h,0d8h,0e1h,0e2h,0e6h,0e7h,057h,058h,067h,068h	; b3bd  ............WXgh
	defb 059h,05ah,069h,06ah,05bh,05ch,06bh,06ch,0cfh,0d0h,0d9h,0dah,0d1h,0d2h,0dbh,0dch	; b3cd  YZij[\kl........
	defb 0cfh,0d0h,0d9h,0dah,0c0h,0c1h,0c8h,0c9h,0d3h,0cdh,0d8h,0d3h,0e2h,0e1h,09dh,0e6h	; b3dd  ................
	defb 05fh,060h,06fh,070h,0f4h,0f5h,0f6h,0f7h,07fh,080h,083h,084h,0f8h,0f9h,0fah,0fbh	; b3ed  _`op............
	defb 091h,097h,09fh,0a0h,0fch,0fdh,0feh,0ffh	; b3fd  ........

; ----------------------------------------------------------------------
; DATOS e27_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb405..0xb41a  (21 bytes)
DATA_e27_dib2:
	defb 001h,000h,001h,002h,0ffh,00eh,0b4h,014h,0b4h,006h,0ffh,03bh,03ch,0a1h,0a2h,006h	; b405  ............<...
	defb 0ffh,03bh,03ch,0a3h,0a4h	; b415

; ----------------------------------------------------------------------
; DATOS e27_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb41a..0xb41e  (4 bytes)
DATA_e27_dib3:
	defb 01eh,0b4h,028h,0b4h	; b41a

; ----------------------------------------------------------------------
; DATOS e27_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb41e..0xb428  (10 bytes)
DATA_e27_dib3_1:
	defb 001h,0ffh,0e8h,0e9h,0eah,0ebh,011h,012h,019h,01ah	; b41e  ..........

; ----------------------------------------------------------------------
; DATOS e27_dib3_2: la lista 2 de la dib3, hasta 0xFF
;   0xb428..0xb432  (10 bytes)
DATA_e27_dib3_2:
	defb 001h,0ffh,0e8h,0e9h,0eah,0ebh,0ech,0edh,0eeh,0efh	; b428  ..........

; ----------------------------------------------------------------------
; DATOS e27_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb432..0xb800  (974 bytes)
DATA_e27_dib4:
	defb 0ffh,03bh,0b4h,045h,0b4h,049h,0b4h,04dh,0b4h,001h,0feh,008h,028h,002h,0feh,016h	; b432  ...E.I.M....(...
	defb 028h,002h,0ffh,0feh,047h,038h,0ffh,0feh,047h,057h,0ffh,0ffh,000h,000h,000h,000h	; b442  (...G8..GW......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b452  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b462  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b472  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b482  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b492  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4a2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4b2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4c2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4d2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4e2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4f2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b502  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b512  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b522  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b532  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b542  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b552  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b562  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b572  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b582  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b592  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5a2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5b2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5c2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5d2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5e2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5f2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b602  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b612  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b622  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b632  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b642  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b652  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b662  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b672  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b682  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b692  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6a2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6b2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6c2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6d2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6e2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6f2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b702  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b712  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b722  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b732  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b742  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b752  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b762  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b772  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b782  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b792  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7a2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7b2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7c2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7d2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7e2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7f2  ..............
