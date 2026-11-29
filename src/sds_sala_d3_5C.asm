; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d3_5C (se ejecuta en 0xAE00)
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
	defb 022h,0aeh,000h,0b4h,0b3h,0b0h,04ch,0aeh,075h,0aeh,09eh,0b1h,0e7h,0b1h,007h,0b2h	; ae00  ".....L.u.......
	defb 006h,0b2h,034h,0aeh,006h,0b2h,02ch,0aeh	; ae10  ..4...,.

; ----------------------------------------------------------------------
; DATOS modos: los modos de las partes: 5 bytes por modo (partida 0x99E0
;   parte_modo, lista fija 0xAE18); 10 bytes = 2 x 5
;   0xae18..0xae22  (10 bytes)
DATA_modos:
	defb 099h,040h,06ah,002h,018h,09ah,040h,06ah,002h,019h	; ae18  .@j...@j..

; ----------------------------------------------------------------------
; DATOS partes: las partes de la sala: modo y limites (partida 0x99B4
;   parte_prepara); 10 bytes = 2 x 5
;   0xae22..0xae2c  (10 bytes)
DATA_partes:
	defb 000h,03fh,078h,0ffh,051h,001h,0ffh,078h,05fh,07eh	; ae22  .?x.Q..x_~

; ----------------------------------------------------------------------
; DATOS paletas: las paletas de las partes: 8 bytes por parte (partida 0x9A59
;   parte_paleta); 8 bytes = 1 x 8
;   0xae2c..0xae34  (8 bytes)
DATA_paletas:
	defb 022h,002h,006h,003h,050h,004h,030h,002h	; ae2c  "...P.0.

; ----------------------------------------------------------------------
; DATOS clases: las clases de actor: 6 bytes (partida 0x8FB7 clase); 24 bytes
;   = 4 x 6
;   0xae34..0xae4c  (24 bytes)
DATA_clases:
	defb 022h,020h,000h,006h,081h,000h,022h,040h,000h,006h,081h,000h,022h,040h,000h,006h	; ae34  " ...."@...."@..
	defb 002h,000h,022h,020h,000h,004h,022h,000h	; ae44  .." ..".

; ----------------------------------------------------------------------
; DATOS salidas: las salidas: 10 bytes cada una hasta 0xFF (partida 0x8B00
;   salidas_mira); 41 bytes = 4 x 10 + 0xFF (el final)
;   0xae4c..0xae75  (41 bytes)
DATA_salidas:
	defb 015h,014h,077h,03dh,001h,004h,000h,000h,0ffh,032h,000h,01ah,041h,036h,001h,002h	; ae4c  ..w=.....2..A6..
	defb 000h,002h,0ffh,0ffh,001h,01ah,005h,060h,002h,001h,001h,001h,0ffh,0ffh,000h,015h	; ae5c  .......`........
	defb 077h,063h,001h,002h,001h,000h,0ffh,0ffh,0ffh	; ae6c  wc.......

; ----------------------------------------------------------------------
; DATOS cambios: los cambios del mapa por numero: 6 bytes (partida 0x96F1
;   cambio_entrada); 282 bytes = 47 x 6
;   0xae75..0xaf8f  (282 bytes)
DATA_cambios:
	defb 03eh,043h,02ch,0b2h,099h,0afh,03eh,043h,02fh,0b2h,099h,0afh,040h,043h,02ch,0b2h	; ae75  >C,...>C/...@C,.
	defb 099h,0afh,040h,043h,02fh,0b2h,099h,0afh,043h,043h,02ch,0b2h,099h,0afh,043h,043h	; ae85  ..@C/...CC,...CC
	defb 02fh,0b2h,099h,0afh,045h,043h,02ch,0b2h,099h,0afh,045h,043h,02fh,0b2h,099h,0afh	; ae95  /...EC,...EC/...
	defb 04bh,043h,02ch,0b2h,099h,0afh,04bh,043h,02fh,0b2h,099h,0afh,04dh,043h,02ch,0b2h	; aea5  KC,...KC/...MC,.
	defb 099h,0afh,04dh,043h,02fh,0b2h,099h,0afh,025h,06dh,02ch,0b2h,08fh,0afh,025h,06dh	; aeb5  ..MC/...%m,...%m
	defb 02fh,0b2h,08fh,0afh,027h,06dh,02ch,0b2h,08fh,0afh,027h,06dh,02fh,0b2h,08fh,0afh	; aec5  /...'m,...'m/...
	defb 021h,043h,02ch,0b2h,099h,0afh,021h,043h,02fh,0b2h,099h,0afh,023h,043h,02ch,0b2h	; aed5  !C,...!C/...#C,.
	defb 099h,0afh,023h,043h,02fh,0b2h,099h,0afh,061h,059h,02fh,0b2h,0b4h,0b0h,060h,059h	; aee5  ..#C/...aY/...`Y
	defb 02fh,0b2h,0c1h,0afh,067h,024h,02ch,0b2h,0a3h,0afh,06fh,024h,02ch,0b2h,0a3h,0afh	; aef5  /...g$,...o$,...
	defb 071h,024h,02ch,0b2h,0a3h,0afh,067h,028h,02ch,0b2h,0a3h,0afh,069h,028h,02ch,0b2h	; af05  q$,...g(,...i(,.
	defb 0a3h,0afh,06fh,028h,02ch,0b2h,0a3h,0afh,077h,028h,02ch,0b2h,0a3h,0afh,079h,028h	; af15  ..o(,...w(,...y(
	defb 02ch,0b2h,0a3h,0afh,06ch,033h,02ch,0b2h,0a3h,0afh,076h,033h,02ch,0b2h,0a3h,0afh	; af25  ,...l3,...v3,...
	defb 076h,037h,02ch,0b2h,0a3h,0afh,078h,037h,02ch,0b2h,0a3h,0afh,076h,03bh,02ch,0b2h	; af35  v7,...x7,...v.,.
	defb 0a3h,0afh,075h,049h,02fh,0b2h,0b7h,0afh,079h,049h,02fh,0b2h,0b7h,0afh,06fh,052h	; af45  ..uI/...yI/...oR
	defb 02fh,0b2h,0b7h,0afh,073h,052h,02fh,0b2h,0b7h,0afh,077h,052h,02fh,0b2h,0b7h,0afh	; af55  /...sR/...wR/...
	defb 07bh,052h,02fh,0b2h,0b7h,0afh,06fh,064h,02fh,0b2h,0b7h,0afh,073h,064h,02fh,0b2h	; af65  {R/...od/...sd/.
	defb 0b7h,0afh,077h,064h,02fh,0b2h,0b7h,0afh,07bh,064h,02fh,0b2h,0b7h,0afh,075h,06dh	; af75  ..wd/...{d/...um
	defb 02fh,0b2h,0b7h,0afh,079h,06dh,02fh,0b2h,0b7h,0afh	; af85  /...ym/...

; ----------------------------------------------------------------------
; DATOS cambio_13_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 13 (partida 0x9733, 0x9746); tambien cambio_14_datos;
;   tambien cambio_15_datos; tambien cambio_16_datos
;   0xaf8f..0xaf99  (10 bytes)
DATA_cambio_13_datos:
	defb 002h,002h,009h,00ah,07ah,07bh,00bh,00ch,07ch,07dh	; af8f  ....z{..|}

; ----------------------------------------------------------------------
; DATOS cambio_1_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 1 (partida 0x9733, 0x9746); tambien cambio_2_datos;
;   tambien cambio_3_datos; tambien cambio_4_datos; tambien cambio_5_datos;
;   tambien cambio_6_datos; tambien cambio_7_datos; tambien cambio_8_datos;
;   tambien cambio_9_datos; tambien cambio_10_datos; tambien cambio_11_datos;
;   tambien cambio_12_datos; tambien cambio_17_datos; tambien cambio_18_datos;
;   tambien cambio_19_datos; tambien cambio_20_datos
;   0xaf99..0xafa3  (10 bytes)
DATA_cambio_1_datos:
	defb 002h,002h,06ch,06dh,07ah,07bh,0c5h,0c6h,07ch,07dh	; af99  ..lmz{..|}

; ----------------------------------------------------------------------
; DATOS cambio_23_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 23 (partida 0x9733, 0x9746); tambien cambio_24_datos;
;   tambien cambio_25_datos; tambien cambio_26_datos; tambien cambio_27_datos;
;   tambien cambio_28_datos; tambien cambio_29_datos; tambien cambio_30_datos;
;   tambien cambio_31_datos; tambien cambio_32_datos; tambien cambio_33_datos;
;   tambien cambio_34_datos; tambien cambio_35_datos
;   0xafa3..0xafb7  (20 bytes)
DATA_cambio_23_datos:
	defb 002h,002h,02ch,02dh,03ch,03dh,012h,012h,013h,028h,002h,002h,02ch,02dh,02fh,030h	; afa3  ..,-<=...(..,-/0
	defb 012h,012h,013h,028h	; afb3

; ----------------------------------------------------------------------
; DATOS cambio_36_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 36 (partida 0x9733, 0x9746); tambien cambio_37_datos;
;   tambien cambio_38_datos; tambien cambio_39_datos; tambien cambio_40_datos;
;   tambien cambio_41_datos; tambien cambio_42_datos; tambien cambio_43_datos;
;   tambien cambio_44_datos; tambien cambio_45_datos; tambien cambio_46_datos;
;   tambien cambio_47_datos
;   0xafb7..0xafc1  (10 bytes)
DATA_cambio_36_datos:
	defb 002h,002h,03eh,03fh,0f2h,0f3h,061h,062h,064h,065h	; afb7  ..>?..abde

; ----------------------------------------------------------------------
; DATOS cambio_22_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 22 (partida 0x9733, 0x9746)
;   0xafc1..0xb0b3  (242 bytes)
DATA_cambio_22_datos:
	defb 008h,01eh,0adh,0adh,0adh,0adh,0adh,0adh,0adh,0adh,0adh,0adh,0adh,0adh,0adh,0adh	; afc1  ................
	defb 0adh,0adh,0adh,0adh,0adh,0adh,0adh,0adh,0adh,0adh,0adh,0adh,0c9h,0cah,0c9h,0cah	; afd1  ................
	defb 0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h,0b1h	; afe1  ................
	defb 0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0c7h,0c8h,0c7h,0c8h,0c9h,0cah	; aff1  ................
	defb 0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah	; b001  ................
	defb 0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah,0c7h,0c8h,0c7h,0c8h	; b011  ................
	defb 0c7h,0c8h,0c7h,0c8h,0c7h,0c8h,0c7h,0c8h,0c7h,0c8h,0c7h,0c8h,0c7h,0c8h,0c7h,0c8h	; b021  ................
	defb 0c7h,0c8h,0c7h,0c8h,0c7h,0c8h,0c7h,0c8h,0c7h,0c8h,0c9h,0cah,0c9h,0cah,0c9h,0cah	; b031  ................
	defb 0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah	; b041  ................
	defb 0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah,0c7h,0c8h,0c7h,0c8h,0c7h,0c8h,0c7h,0c8h	; b051  ................
	defb 0c7h,0c8h,0c7h,0c8h,0c7h,0c8h,0c7h,0c8h,0c7h,0c8h,0c7h,0c8h,0c7h,0c8h,0c7h,0c8h	; b061  ................
	defb 0c7h,0c8h,0c7h,0c8h,0c7h,0c8h,0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah	; b071  ................
	defb 0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah	; b081  ................
	defb 0c9h,0cah,0c9h,0cah,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h	; b091  ....TTTTTTTTTTTT
	defb 054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,0c7h,0c8h	; b0a1  TTTTTTTTTTTTTT..
	defb 0c7h,0c8h	; b0b1

; ----------------------------------------------------------------------
; DATOS cambios_fijos: los cambios del mapa que siempre corren: cuantos y 6
;   bytes cada uno (partida 0xA473); 1 bytes = 0 x 6 + 1 (00)
;   0xb0b3..0xb0b4  (1 bytes)
DATA_cambios_fijos:
	defb 000h	; b0b3

; ----------------------------------------------------------------------
; DATOS cambio_21_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 21 (partida 0x9733, 0x9746)
;   0xb0b4..0xb19e  (234 bytes)
DATA_cambio_21_datos:
	defb 008h,01dh,0adh,0adh,0adh,0adh,0adh,0adh,0adh,0adh,0adh,0adh,0adh,0adh,0adh,0adh	; b0b4  ................
	defb 05fh,05fh,0adh,0adh,0adh,0adh,0adh,0adh,0adh,0adh,0adh,0f8h,0fch,0fch,0fch,0b1h	; b0c4  __..............
	defb 0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h,05fh,05fh,0b1h	; b0d4  .............__.
	defb 0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h,0b0h,0f9h,0fdh,0c3h,0c3h,0cah,0c9h,0cah,0b2h	; b0e4  ................
	defb 0b7h,069h,060h,060h,061h,062h,061h,060h,061h,062h,061h,060h,061h,062h,061h,060h	; b0f4  .i``aba`aba`aba`
	defb 061h,062h,060h,061h,060h,0fah,0feh,080h,08fh,0c8h,0b0h,0b1h,0b3h,0bch,065h,063h	; b104  ab`a`.........ec
	defb 063h,064h,065h,064h,063h,064h,065h,064h,063h,064h,065h,064h,063h,064h,065h,063h	; b114  cdedcdedcdedcdec
	defb 068h,063h,0fbh,0bfh,081h,0bfh,0afh,0aeh,0afh,0b4h,0e0h,067h,066h,066h,066h,067h	; b124  hc.........gfffg
	defb 066h,066h,066h,067h,066h,066h,066h,067h,066h,066h,066h,067h,066h,066h,066h,067h	; b134  fffgfffgfffgfffg
	defb 066h,066h,066h,0b1h,0b0h,0b1h,0b5h,0bah,0f4h,0bdh,0bdh,0bdh,0f4h,0e4h,0bdh,0bdh	; b144  fff.............
	defb 0f4h,05fh,05fh,0bdh,0f4h,0bdh,0bdh,0bdh,0f4h,0bdh,0bdh,0bdh,0f4h,0bdh,0bdh,0bdh	; b154  .__.............
	defb 0cah,0aeh,0afh,0b6h,0bbh,0beh,0c1h,0c1h,0c1h,0beh,0c1h,0c1h,0c1h,0beh,05fh,05fh	; b164  ..............__
	defb 0c1h,0beh,0c1h,0c1h,0c1h,0beh,0c1h,0c1h,0c1h,0beh,0c1h,0c1h,0c1h,054h,054h,054h	; b174  .............TTT
	defb 054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h	; b184  TTTTTTTTTTTTTTTT
	defb 054h,054h,054h,054h,054h,054h,0b0h,0b1h,0b0h,0b1h	; b194  TTTTTT....

; ----------------------------------------------------------------------
; DATOS zonas: las zonas: 6 bytes (sonido, ?, fila, columna, alto, ancho;
;   partida 0x8A6B zonas_mira); 73 bytes = 12 x 6 + 0xFF (el final)
;   0xb19e..0xb1e7  (73 bytes)
DATA_zonas:
	defb 045h,000h,045h,03eh,001h,002h,045h,001h,045h,040h,001h,002h,045h,002h,045h,043h	; b19e  E.E>..E.E@..E.EC
	defb 001h,002h,045h,003h,045h,045h,001h,002h,045h,004h,045h,04bh,001h,002h,045h,005h	; b1ae  ..E.EE..E.EK..E.
	defb 045h,04dh,001h,002h,045h,006h,06fh,025h,001h,002h,045h,007h,06fh,027h,001h,002h	; b1be  EM..E.o%..E.o'..
	defb 045h,008h,045h,021h,001h,002h,045h,009h,045h,023h,001h,002h,066h,000h,057h,06ah	; b1ce  E.E!..E.E#..f.Wj
	defb 002h,002h,066h,001h,022h,06ch,001h,002h,0ffh	; b1de  ..f."l...

; ----------------------------------------------------------------------
; DATOS guiones: la lista de guiones: la palabra 0 es la tabla de rutinas, las
;   demas los guiones de actor (partida 0x9AC6 guion_llama, 0x9ADA
;   guion_actor)
;   0xb1e7..0xb1eb  (4 bytes)
DATA_guiones:
	defb 0ebh,0b1h,0ebh,0b1h	; b1e7

; ----------------------------------------------------------------------
; DATOS rutinas: la tabla de rutinas de la sala (primera palabra de la lista
;   de guiones)
;   0xb1eb..0xb1f5  (10 bytes)
DATA_rutinas:
	defb 0f5h,0b1h,0f5h,0b1h,0f5h,0b1h,0f6h,0b1h,0f5h,0b1h	; b1eb  ..........

; ======================================================================
; CODIGO 0xb1f5..0xb207  (18 bytes)
; ======================================================================


sala_orden_0:		; La rutina 0 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 0; la tabla 0xB1EB)
	ret			;b1f5   ; nada: la rutina esta vacia
sala_orden_3:		; La rutina 3 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 3; la tabla 0xB1EB)
	ld a,03ch		;b1f6   ; el combate con el enemigo 0x3C...
	ld (0c21dh),a		;b1f8   ; 0xC21D combate_enemigo = A (el enemigo del combate (el byte +1F del actor, o la variable 0x2056))
	ld a,0ffh		;b1fb   ; ...sin actor (0xFF)
	ld (0c21ch),a		;b1fd   ; 0xC21C combate_actor = A (el actor con el que empieza el combate (0xFF: un combate pedido con la variable 0x2056))
	ld a,001h		;b200   ; 0xC1A1 = 1: empieza el combate (estado 8)
	ld (0c1a1h),a		;b202   ; 0xC1A1 pausa = A (distinto de 0: pausa (estado 8))
	ret			;b205   ; vuelve
sala_gancho:		; La rutina de la sala (0xAE14): con A = 0 e IX = un actor, acarreo si se pinta en la tabla de bloques (partida 0x84AB); con A = 1, por cada bloque del actor (HL = fila y columna dentro, 0x84EB/0x84F4); y en el area 15 (0x8B9D)
	ret			;b206   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS tramos: los tramos: 4 bytes (fila desde, hasta, columna desde, hasta;
;   partida 0x955F tramo_busca); 37 bytes = 9 x 4 + 0xFF (el final)
;   0xb207..0xb22c  (37 bytes)
DATA_tramos:
	defb 000h,01eh,000h,060h,01eh,041h,000h,060h,041h,050h,000h,03bh,050h,068h,000h,020h	; b207  ...`.A.`AP..Ph.
	defb 050h,068h,020h,03bh,068h,078h,000h,03bh,041h,078h,03bh,051h,000h,041h,060h,07eh	; b217  Ph .hx..Ax.Q.A`~
	defb 041h,078h,060h,07eh,0ffh	; b227

; ----------------------------------------------------------------------
; DATOS cambio_1_lista: la lista de cuadros del cambio 1 (partida 0x975A);
;   tambien cambio_3_lista; tambien cambio_5_lista; tambien cambio_7_lista;
;   tambien cambio_9_lista; tambien cambio_11_lista; tambien cambio_13_lista;
;   tambien cambio_15_lista; tambien cambio_17_lista; tambien cambio_19_lista;
;   tambien cambio_23_lista; tambien cambio_24_lista; tambien cambio_25_lista;
;   tambien cambio_26_lista; tambien cambio_27_lista; tambien cambio_28_lista;
;   tambien cambio_29_lista; tambien cambio_30_lista; tambien cambio_31_lista;
;   tambien cambio_32_lista; tambien cambio_33_lista; tambien cambio_34_lista;
;   tambien cambio_35_lista
;   0xb22c..0xb22f  (3 bytes)
DATA_cambio_1_lista:
	defb 001h,001h,001h	; b22c

; ----------------------------------------------------------------------
; DATOS cambio_2_lista: la lista de cuadros del cambio 2 (partida 0x975A);
;   tambien cambio_4_lista; tambien cambio_6_lista; tambien cambio_8_lista;
;   tambien cambio_10_lista; tambien cambio_12_lista; tambien cambio_14_lista;
;   tambien cambio_16_lista; tambien cambio_18_lista; tambien cambio_20_lista;
;   tambien cambio_21_lista; tambien cambio_22_lista; tambien cambio_36_lista;
;   tambien cambio_37_lista; tambien cambio_38_lista; tambien cambio_39_lista;
;   tambien cambio_40_lista; tambien cambio_41_lista; tambien cambio_42_lista;
;   tambien cambio_43_lista; tambien cambio_44_lista; tambien cambio_45_lista;
;   tambien cambio_46_lista; tambien cambio_47_lista; 2 cuadros y el 0 final
;   0xb22f..0xb232  (3 bytes)
DATA_cambio_2_lista:
	defb 001h,001h,000h	; b22f

; ----------------------------------------------------------------------
; DATOS listas_B232: 3 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb232..0xb250  (30 bytes)
DATA_listas_B232:
	defb 002h,005h,001h,002h,002h,005h,001h,000h,003h,005h,001h,002h,003h,003h,005h,002h	; b232  ................
	defb 001h,000h,004h,005h,001h,002h,003h,004h,004h,005h,003h,002h,001h,000h	; b242  ..............

; ----------------------------------------------------------------------
; DATOS relleno_B250: ceros hasta 0xB400
;   0xb250..0xb400  (432 bytes)
DATA_relleno_B250:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b250  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b260  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b270  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b280  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b290  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b300  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b310  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b320  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b330  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b340  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b350  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b360  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b370  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b380  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b390  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3f0  ................

; ----------------------------------------------------------------------
; DATOS actores: la lista de actores (partida 0x9460 entrada_n): 12 bytes,
;   0xFF separa las partes; 0xB400-0xB7FF va en la partida guardada (partidas
;   0xD12B); 1024 bytes = 85 x 12 + 4 (00 00 00 00)
;   0xb400..0xb800  (1024 bytes)
DATA_actores:
	defb 000h,010h,064h,002h,00ch,015h,060h,068h,010h,064h,043h,000h,000h,03ch,068h,002h	; b400  ..d...`h.dC..<h.
	defb 038h,042h,064h,070h,03ch,068h,043h,000h,000h,045h,078h,002h,041h,04ch,06ch,080h	; b410  8Bdp<hC..Ex.ALl.
	defb 045h,078h,043h,000h,000h,04dh,064h,002h,047h,054h,060h,080h,04dh,064h,043h,000h	; b420  ExC..Md.GT`.MdC.
	defb 000h,026h,078h,003h,020h,030h,073h,080h,000h,000h,065h,007h,000h,026h,06ch,003h	; b430  .&x. 0s...e..&l.
	defb 023h,02dh,067h,076h,000h,000h,065h,006h,000h,026h,063h,003h,020h,02dh,060h,06eh	; b440  #-gv..e..&c. -`n
	defb 000h,000h,065h,005h,000h,031h,06ch,003h,02fh,038h,068h,074h,000h,000h,065h,008h	; b450  ..e..1l./8ht..e.
	defb 000h,03ch,078h,003h,035h,040h,073h,07fh,000h,000h,065h,009h,000h,005h,068h,002h	; b460  .<x.5@s...e...h.
	defb 000h,00ch,064h,077h,005h,068h,041h,000h,000h,014h,077h,002h,008h,01ch,075h,07ah	; b470  ..dw.hA...w...uz
	defb 014h,077h,042h,000h,000h,00fh,06fh,002h,00ch,014h,069h,074h,00fh,06fh,041h,000h	; b480  .wB...o...it.oA.
	defb 000h,01ch,068h,002h,019h,01fh,063h,074h,01ch,068h,041h,000h,000h,05bh,069h,002h	; b490  ..h...ct.hA..[i.
	defb 05ah,05dh,064h,070h,05bh,069h,041h,000h,000h,05bh,06ch,002h,059h,05eh,068h,070h	; b4a0  Z]dp[iA..[l.Y^hp
	defb 05bh,06ch,041h,000h,000h,05bh,06fh,002h,05ah,05dh,06ah,072h,05bh,06fh,041h,000h	; b4b0  [lA..[o.Z]jr[oA.
	defb 000h,05bh,072h,002h,059h,05eh,06ch,078h,05bh,072h,041h,000h,000h,05bh,075h,002h	; b4c0  .[r.Y^lx[rA..[u.
	defb 05ah,05dh,06ch,07ch,05bh,075h,041h,000h,000h,034h,064h,002h,02fh,03ch,060h,070h	; b4d0  Z]l|[uA..4d./<`p
	defb 034h,064h,041h,000h,000h,038h,063h,002h,034h,040h,060h,068h,038h,063h,041h,000h	; b4e0  4dA..8c.4@`h8cA.
	defb 000h,046h,065h,002h,041h,04ch,060h,070h,046h,065h,042h,000h,000h,045h,071h,002h	; b4f0  .Fe.AL`pFeB..Eq.
	defb 041h,04ch,064h,078h,045h,071h,041h,000h,000h,054h,062h,002h,050h,059h,060h,080h	; b500  ALdxEqA..Tb.PY`.
	defb 054h,062h,041h,000h,000h,06ah,063h,002h,05eh,070h,060h,080h,06ah,063h,041h,000h	; b510  TbA..jc.^p`.jcA.
	defb 000h,06ch,067h,002h,068h,070h,060h,080h,06ch,067h,041h,000h,000h,071h,063h,002h	; b520  .lg.hp`.lgA..qc.
	defb 06ch,074h,060h,070h,071h,063h,041h,000h,000h,073h,071h,002h,06fh,078h,068h,080h	; b530  lt`pqcA..sq.oxh.
	defb 073h,071h,042h,000h,000h,048h,03dh,001h,045h,050h,03bh,048h,048h,03dh,024h,000h	; b540  sqB..H=.EP.HH=$.
	defb 000h,04ch,03fh,000h,048h,053h,03bh,048h,04ch,03fh,025h,000h,000h,054h,036h,001h	; b550  .L?.HS.HL?%..T6.
	defb 050h,05ch,028h,03bh,054h,036h,024h,000h,000h,05eh,034h,001h,056h,068h,028h,03ch	; b560  P\(.T6$..^4.Vh(<
	defb 05eh,034h,024h,000h,000h,05fh,023h,000h,058h,068h,020h,030h,05fh,023h,025h,000h	; b570  ^4$.._#.Xh 0_#%.
	defb 000h,06eh,036h,000h,068h,078h,020h,03ch,06eh,036h,025h,000h,000h,073h,01dh,001h	; b580  .n6.hx <n6%..s..
	defb 06fh,078h,010h,028h,073h,01dh,024h,000h,000h,06dh,00ch,000h,068h,078h,008h,018h	; b590  ox.(s.$..m..hx..
	defb 06dh,00ch,025h,000h,000h,05fh,017h,001h,058h,064h,010h,020h,05fh,017h,024h,000h	; b5a0  m.%.._..Xd. _.$.
	defb 000h,05ch,009h,000h,054h,064h,000h,010h,05ch,009h,025h,000h,000h,057h,014h,001h	; b5b0  .\..Td..\.%..W..
	defb 052h,05ch,00ch,020h,057h,014h,024h,000h,000h,049h,004h,000h,044h,04fh,000h,00ah	; b5c0  R\. W.$..I..DO..
	defb 049h,004h,025h,000h,000h,049h,017h,001h,046h,050h,00ch,028h,049h,017h,024h,000h	; b5d0  I.%..I..FP.(I.$.
	defb 000h,04bh,029h,000h,040h,050h,020h,030h,04bh,029h,025h,000h,000h,04ch,035h,001h	; b5e0  .K).@P 0K)%..L5.
	defb 048h,050h,02fh,03ch,04ch,035h,024h,000h,0ffh,000h,005h,068h,003h,000h,00ch,064h	; b5f0  HP/<L5$....h...d
	defb 077h,000h,000h,065h,000h,000h,014h,077h,003h,008h,01ch,075h,07ah,000h,000h,065h	; b600  w..e...w...uz..e
	defb 001h,000h,00fh,06fh,003h,00ch,014h,069h,074h,000h,000h,065h,002h,000h,010h,064h	; b610  ...o...it..e...d
	defb 003h,00ch,015h,060h,068h,000h,000h,065h,003h,000h,01ch,068h,003h,019h,01fh,063h	; b620  ...`h..e...h...c
	defb 074h,000h,000h,065h,004h,000h,026h,078h,003h,020h,030h,073h,080h,000h,000h,065h	; b630  t..e..&x. 0s...e
	defb 007h,000h,026h,06ch,003h,023h,02dh,067h,076h,000h,000h,065h,006h,000h,026h,063h	; b640  ..&l.#-gv..e..&c
	defb 003h,020h,02dh,060h,06eh,000h,000h,065h,005h,000h,031h,06ch,003h,02fh,038h,068h	; b650  . -`n..e..1l./8h
	defb 074h,000h,000h,065h,008h,000h,03ch,078h,003h,035h,040h,073h,07fh,000h,000h,065h	; b660  t..e..<x.5@s...e
	defb 009h,000h,048h,03dh,001h,045h,050h,03bh,048h,048h,03dh,024h,000h,000h,04ch,03fh	; b670  ..H=.EP.HH=$..L?
	defb 000h,048h,053h,03bh,048h,04ch,03fh,025h,000h,000h,054h,036h,001h,050h,05ch,028h	; b680  .HS.HL?%..T6.P\(
	defb 03bh,054h,036h,024h,000h,000h,05eh,034h,001h,056h,068h,028h,03ch,05eh,034h,024h	; b690  .T6$..^4.Vh(<^4$
	defb 000h,000h,05fh,023h,000h,058h,068h,020h,030h,05fh,023h,025h,000h,000h,06eh,036h	; b6a0  .._#.Xh 0_#%..n6
	defb 000h,068h,078h,020h,03ch,06eh,036h,025h,000h,000h,073h,01dh,001h,06fh,078h,010h	; b6b0  .hx <n6%..s..ox.
	defb 028h,073h,01dh,024h,000h,000h,06dh,00ch,000h,068h,078h,008h,018h,06dh,00ch,025h	; b6c0  (s.$..m..hx..m.%
	defb 000h,000h,05fh,017h,001h,058h,064h,010h,020h,05fh,017h,024h,000h,000h,05ch,009h	; b6d0  .._..Xd. _.$..\.
	defb 000h,054h,064h,000h,010h,05ch,009h,025h,000h,000h,057h,014h,001h,052h,05ch,00ch	; b6e0  .Td..\.%..W..R\.
	defb 020h,057h,014h,024h,000h,000h,049h,004h,000h,044h,04fh,000h,00ah,049h,004h,025h	; b6f0   W.$..I..DO..I.%
	defb 000h,000h,049h,017h,001h,046h,050h,00ch,028h,049h,017h,024h,000h,000h,04bh,029h	; b700  ..I..FP.(I.$..K)
	defb 000h,040h,050h,020h,030h,04bh,029h,025h,000h,000h,04ch,035h,001h,048h,050h,02fh	; b710  .@P 0K)%..L5.HP/
	defb 03ch,04ch,035h,024h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b720  <L5$............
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
