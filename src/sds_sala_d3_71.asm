; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d3_71 (se ejecuta en 0xAE00)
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
	defb 01dh,0aeh,000h,0b4h,027h,0b0h,042h,0aeh,057h,0aeh,028h,0b0h,007h,0b1h,035h,0b1h	; ae00  ....'.B.W.(...5.
	defb 034h,0b1h,02ah,0aeh,034h,0b1h,022h,0aeh	; ae10  4.*.4.".

; ----------------------------------------------------------------------
; DATOS modos: los modos de las partes: 5 bytes por modo (partida 0x99E0
;   parte_modo, lista fija 0xAE18); 5 bytes = 1 x 5
;   0xae18..0xae1d  (5 bytes)
DATA_modos:
	defb 080h,040h,06ah,002h,000h	; ae18

; ----------------------------------------------------------------------
; DATOS partes: las partes de la sala: modo y limites (partida 0x99B4
;   parte_prepara); 5 bytes = 1 x 5
;   0xae1d..0xae22  (5 bytes)
DATA_partes:
	defb 000h,0ffh,042h,0ffh,060h	; ae1d

; ----------------------------------------------------------------------
; DATOS paletas: las paletas de las partes: 8 bytes por parte (partida 0x9A59
;   parte_paleta); 8 bytes = 1 x 8
;   0xae22..0xae2a  (8 bytes)
DATA_paletas:
	defb 022h,002h,006h,003h,050h,004h,030h,002h	; ae22  "...P.0.

; ----------------------------------------------------------------------
; DATOS clases: las clases de actor: 6 bytes (partida 0x8FB7 clase); 24 bytes
;   = 4 x 6
;   0xae2a..0xae42  (24 bytes)
DATA_clases:
	defb 022h,020h,000h,006h,081h,000h,022h,040h,000h,006h,081h,000h,022h,040h,000h,006h	; ae2a  " ...."@...."@..
	defb 081h,000h,022h,020h,000h,004h,022h,000h	; ae3a  .." ..".

; ----------------------------------------------------------------------
; DATOS salidas: las salidas: 10 bytes cada una hasta 0xFF (partida 0x8B00
;   salidas_mira); 21 bytes = 2 x 10 + 0xFF (el final)
;   0xae42..0xae57  (21 bytes)
DATA_salidas:
	defb 001h,013h,041h,036h,001h,002h,000h,000h,0ffh,0ffh,002h,013h,005h,05fh,002h,001h	; ae42  ..A6........._..
	defb 000h,003h,0ffh,0ffh,0ffh	; ae52

; ----------------------------------------------------------------------
; DATOS cambios: los cambios del mapa por numero: 6 bytes (partida 0x96F1
;   cambio_entrada); 444 bytes = 74 x 6
;   0xae57..0xb013  (444 bytes)
DATA_cambios:
	defb 036h,03bh,05ah,0b1h,01dh,0b0h,036h,03bh,05dh,0b1h,01dh,0b0h,044h,031h,05ah,0b1h	; ae57  6.Z...6.]...D1Z.
	defb 01dh,0b0h,044h,031h,05dh,0b1h,01dh,0b0h,029h,02bh,05ah,0b1h,013h,0b0h,029h,02bh	; ae67  ..D1]...)+Z...)+
	defb 05dh,0b1h,013h,0b0h,02dh,02bh,05ah,0b1h,013h,0b0h,02dh,02bh,05dh,0b1h,013h,0b0h	; ae77  ]...-+Z...-+]...
	defb 031h,02ah,05ah,0b1h,013h,0b0h,031h,02ah,05dh,0b1h,013h,0b0h,026h,027h,05ah,0b1h	; ae87  1*Z...1*]...&'Z.
	defb 013h,0b0h,026h,027h,05dh,0b1h,013h,0b0h,030h,026h,05ah,0b1h,013h,0b0h,030h,026h	; ae97  ..&']...0&Z...0&
	defb 05dh,0b1h,013h,0b0h,018h,019h,05ah,0b1h,01dh,0b0h,018h,019h,05dh,0b1h,01dh,0b0h	; aea7  ].....Z.....]...
	defb 01ah,018h,05ah,0b1h,013h,0b0h,01ah,018h,05dh,0b1h,013h,0b0h,010h,00eh,05ah,0b1h	; aeb7  ..Z.....].....Z.
	defb 01dh,0b0h,010h,00eh,05dh,0b1h,01dh,0b0h,012h,00eh,05ah,0b1h,01dh,0b0h,012h,00eh	; aec7  ....].....Z.....
	defb 05dh,0b1h,01dh,0b0h,014h,00eh,05ah,0b1h,01dh,0b0h,014h,00eh,05dh,0b1h,01dh,0b0h	; aed7  ].....Z.....]...
	defb 049h,007h,05ah,0b1h,013h,0b0h,049h,007h,05dh,0b1h,013h,0b0h,052h,008h,05ah,0b1h	; aee7  I.Z...I.]...R.Z.
	defb 013h,0b0h,052h,008h,05dh,0b1h,013h,0b0h,054h,003h,05ah,0b1h,01dh,0b0h,054h,003h	; aef7  ..R.]...T.Z...T.
	defb 05dh,0b1h,01dh,0b0h,056h,003h,05ah,0b1h,01dh,0b0h,056h,003h,05dh,0b1h,01dh,0b0h	; af07  ]...V.Z...V.]...
	defb 058h,003h,05ah,0b1h,01dh,0b0h,058h,003h,05dh,0b1h,01dh,0b0h,05ah,003h,05ah,0b1h	; af17  X.Z...X.]...Z.Z.
	defb 01dh,0b0h,05ah,003h,05dh,0b1h,01dh,0b0h,034h,03bh,05ah,0b1h,01dh,0b0h,034h,03bh	; af27  ..Z.]...4.Z...4.
	defb 05dh,0b1h,01dh,0b0h,047h,032h,05ah,0b1h,013h,0b0h,047h,032h,05dh,0b1h,013h,0b0h	; af37  ]...G2Z...G2]...
	defb 04ah,034h,05ah,0b1h,013h,0b0h,04ah,034h,05dh,0b1h,013h,0b0h,04ch,034h,05ah,0b1h	; af47  J4Z...J4]...L4Z.
	defb 013h,0b0h,04ch,034h,05dh,0b1h,013h,0b0h,04eh,034h,05ah,0b1h,013h,0b0h,04eh,034h	; af57  ..L4]...N4Z...N4
	defb 05dh,0b1h,013h,0b0h,050h,034h,05ah,0b1h,013h,0b0h,050h,034h,05dh,0b1h,013h,0b0h	; af67  ]...P4Z...P4]...
	defb 02bh,02bh,05ah,0b1h,013h,0b0h,02bh,02bh,05dh,0b1h,013h,0b0h,028h,026h,05ah,0b1h	; af77  ++Z...++]...(&Z.
	defb 013h,0b0h,028h,026h,05dh,0b1h,013h,0b0h,02bh,027h,05ah,0b1h,01dh,0b0h,02bh,027h	; af87  ..(&]...+'Z...+'
	defb 05dh,0b1h,01dh,0b0h,02eh,026h,05ah,0b1h,013h,0b0h,02eh,026h,05dh,0b1h,013h,0b0h	; af97  ]....&Z....&]...
	defb 032h,026h,05ah,0b1h,013h,0b0h,032h,026h,05dh,0b1h,013h,0b0h,02fh,02bh,05ah,0b1h	; afa7  2&Z...2&].../+Z.
	defb 013h,0b0h,02fh,02bh,05dh,0b1h,013h,0b0h,00dh,00eh,05ah,0b1h,01dh,0b0h,00dh,00eh	; afb7  ../+].....Z.....
	defb 05dh,0b1h,01dh,0b0h,01eh,00eh,05ah,0b1h,01dh,0b0h,01eh,00eh,05dh,0b1h,01dh,0b0h	; afc7  ].....Z.....]...
	defb 020h,00eh,05ah,0b1h,01dh,0b0h,020h,00eh,05dh,0b1h,01dh,0b0h,04ch,007h,05ah,0b1h	; afd7   .Z... .]...L.Z.
	defb 013h,0b0h,04ch,007h,05dh,0b1h,013h,0b0h,04eh,007h,05ah,0b1h,013h,0b0h,04eh,007h	; afe7  ..L.]...N.Z...N.
	defb 05dh,0b1h,013h,0b0h,050h,008h,05ah,0b1h,01dh,0b0h,050h,008h,05dh,0b1h,01dh,0b0h	; aff7  ]...P.Z...P.]...
	defb 054h,009h,05ah,0b1h,013h,0b0h,054h,009h,05dh,0b1h,013h,0b0h	; b007  T.Z...T.]...

; ----------------------------------------------------------------------
; DATOS cambio_5_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 5 (partida 0x9733, 0x9746); tambien cambio_6_datos;
;   tambien cambio_7_datos; tambien cambio_8_datos; tambien cambio_9_datos;
;   tambien cambio_10_datos; tambien cambio_11_datos; tambien cambio_12_datos;
;   tambien cambio_13_datos; tambien cambio_14_datos; tambien cambio_17_datos;
;   tambien cambio_18_datos; tambien cambio_25_datos; tambien cambio_26_datos;
;   tambien cambio_27_datos; tambien cambio_28_datos; tambien cambio_39_datos;
;   tambien cambio_40_datos; tambien cambio_41_datos; tambien cambio_42_datos;
;   tambien cambio_43_datos; tambien cambio_44_datos; tambien cambio_45_datos;
;   tambien cambio_46_datos; tambien cambio_47_datos; tambien cambio_48_datos;
;   tambien cambio_49_datos; tambien cambio_50_datos; tambien cambio_51_datos;
;   tambien cambio_52_datos; tambien cambio_55_datos; tambien cambio_56_datos;
;   tambien cambio_57_datos; tambien cambio_58_datos; tambien cambio_59_datos;
;   tambien cambio_60_datos; tambien cambio_67_datos; tambien cambio_68_datos;
;   tambien cambio_69_datos; tambien cambio_70_datos; tambien cambio_73_datos;
;   tambien cambio_74_datos
;   0xb013..0xb01d  (10 bytes)
DATA_cambio_5_datos:
	defb 002h,002h,009h,00ah,07ah,07bh,00bh,00ch,07ch,07dh	; b013  ....z{..|}

; ----------------------------------------------------------------------
; DATOS cambio_1_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 1 (partida 0x9733, 0x9746); tambien cambio_2_datos;
;   tambien cambio_3_datos; tambien cambio_4_datos; tambien cambio_15_datos;
;   tambien cambio_16_datos; tambien cambio_19_datos; tambien cambio_20_datos;
;   tambien cambio_21_datos; tambien cambio_22_datos; tambien cambio_23_datos;
;   tambien cambio_24_datos; tambien cambio_29_datos; tambien cambio_30_datos;
;   tambien cambio_31_datos; tambien cambio_32_datos; tambien cambio_33_datos;
;   tambien cambio_34_datos; tambien cambio_35_datos; tambien cambio_36_datos;
;   tambien cambio_37_datos; tambien cambio_38_datos; tambien cambio_53_datos;
;   tambien cambio_54_datos; tambien cambio_61_datos; tambien cambio_62_datos;
;   tambien cambio_63_datos; tambien cambio_64_datos; tambien cambio_65_datos;
;   tambien cambio_66_datos; tambien cambio_71_datos; tambien cambio_72_datos
;   0xb01d..0xb027  (10 bytes)
DATA_cambio_1_datos:
	defb 002h,002h,06ch,06dh,07ah,07bh,0c5h,0c6h,07ch,07dh	; b01d  ..lmz{..|}

; ----------------------------------------------------------------------
; DATOS cambios_fijos: los cambios del mapa que siempre corren: cuantos y 6
;   bytes cada uno (partida 0xA473); 1 bytes = 0 x 6 + 1 (00)
;   0xb027..0xb028  (1 bytes)
DATA_cambios_fijos:
	defb 000h	; b027

; ----------------------------------------------------------------------
; DATOS zonas: las zonas: 6 bytes (sonido, ?, fila, columna, alto, ancho;
;   partida 0x8A6B zonas_mira); 223 bytes = 37 x 6 + 0xFF (el final)
;   0xb028..0xb107  (223 bytes)
DATA_zonas:
	defb 043h,000h,03dh,036h,001h,002h,043h,001h,033h,044h,001h,002h,043h,002h,02dh,029h	; b028  C.=6..C.3D..C.-)
	defb 001h,002h,043h,003h,02dh,02dh,001h,002h,043h,004h,02ch,031h,001h,002h,043h,005h	; b038  ..C.--..C.,1..C.
	defb 029h,026h,001h,002h,043h,006h,028h,030h,001h,002h,043h,007h,01bh,018h,001h,002h	; b048  )&..C.(0..C.....
	defb 043h,008h,01ah,01ah,001h,002h,043h,009h,010h,010h,001h,002h,043h,00ah,010h,012h	; b058  C.....C.....C...
	defb 001h,002h,043h,00bh,010h,014h,001h,002h,043h,00ch,009h,049h,001h,002h,043h,00dh	; b068  ..C.....C..I..C.
	defb 00ah,052h,001h,002h,043h,00eh,005h,054h,001h,002h,043h,00fh,005h,056h,001h,002h	; b078  .R..C..T..C..V..
	defb 043h,010h,005h,058h,001h,002h,043h,011h,005h,05ah,001h,002h,068h,000h,03dh,034h	; b088  C..X..C..Z..h.=4
	defb 001h,002h,068h,001h,034h,047h,001h,002h,068h,002h,036h,04ah,001h,002h,068h,003h	; b098  ..h.4G..h.6J..h.
	defb 036h,04ch,001h,002h,068h,004h,036h,04eh,001h,002h,068h,005h,036h,050h,001h,002h	; b0a8  6L..h.6N..h.6P..
	defb 068h,006h,02dh,02bh,001h,002h,068h,007h,028h,028h,001h,002h,068h,008h,029h,02bh	; b0b8  h.-+..h.((..h.)+
	defb 001h,002h,068h,009h,028h,02eh,001h,002h,068h,00ah,028h,032h,001h,002h,068h,00bh	; b0c8  ..h.(...h.(2..h.
	defb 02dh,02fh,001h,002h,068h,00ch,010h,00dh,001h,002h,068h,00dh,010h,01eh,001h,002h	; b0d8  -/..h.....h.....
	defb 068h,00eh,010h,020h,001h,002h,068h,00fh,009h,04ch,001h,002h,068h,010h,009h,04eh	; b0e8  h.. ..h..L..h..N
	defb 001h,002h,068h,011h,00ah,050h,001h,002h,068h,012h,00bh,054h,001h,002h,0ffh	; b0f8  ..h..P..h..T...

; ----------------------------------------------------------------------
; DATOS guiones: la lista de guiones: la palabra 0 es la tabla de rutinas, las
;   demas los guiones de actor (partida 0x9AC6 guion_llama, 0x9ADA
;   guion_actor)
;   0xb107..0xb10d  (6 bytes)
DATA_guiones:
	defb 00dh,0b1h,00dh,0b1h,00dh,0b1h	; b107

; ----------------------------------------------------------------------
; DATOS rutinas: la tabla de rutinas de la sala (primera palabra de la lista
;   de guiones)
;   0xb10d..0xb117  (10 bytes)
DATA_rutinas:
	defb 018h,0b1h,01eh,0b1h,017h,0b1h,024h,0b1h,017h,0b1h	; b10d  ......$...

; ======================================================================
; CODIGO 0xb117..0xb135  (30 bytes)
; ======================================================================


sala_orden_2:		; La rutina 2 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 2; la tabla 0xB10D)
	ret			;b117   ; nada: la rutina esta vacia
sala_orden_0:		; La rutina 0 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 0; la tabla 0xB10D)
	ld a,018h		;b118   ; 0xC1C9 = 0x18: la paleta del combate (pagina1_d1 0x42A5)
	ld (0c1c9h),a		;b11a
	ret			;b11d   ; vuelve
sala_orden_1:		; La rutina 1 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 1; la tabla 0xB10D)
	ld a,019h		;b11e   ; 0xC1C9 = 0x19
	ld (0c1c9h),a		;b120
	ret			;b123   ; vuelve
sala_orden_3:		; La rutina 3 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 3; la tabla 0xB10D)
	ld a,03ch		;b124   ; el combate con el enemigo 0x3C...
	ld (0c21dh),a		;b126   ; 0xC21D combate_enemigo = A (el enemigo del combate (el byte +1F del actor, o la variable 0x2056))
	ld a,0ffh		;b129   ; ...sin actor (0xFF)
	ld (0c21ch),a		;b12b   ; 0xC21C combate_actor = A (el actor con el que empieza el combate (0xFF: un combate pedido con la variable 0x2056))
	ld a,001h		;b12e   ; 0xC1A1 = 1: empieza el combate (estado 8)
	ld (0c1a1h),a		;b130   ; 0xC1A1 pausa = A (distinto de 0: pausa (estado 8))
	ret			;b133   ; vuelve
sala_gancho:		; La rutina de la sala (0xAE14): con A = 0 e IX = un actor, acarreo si se pinta en la tabla de bloques (partida 0x84AB); con A = 1, por cada bloque del actor (HL = fila y columna dentro, 0x84EB/0x84F4); y en el area 15 (0x8B9D)
	ret			;b134   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS tramos: los tramos: 4 bytes (fila desde, hasta, columna desde, hasta;
;   partida 0x955F tramo_busca); 37 bytes = 9 x 4 + 0xFF (el final)
;   0xb135..0xb15a  (37 bytes)
DATA_tramos:
	defb 000h,01eh,000h,060h,01eh,041h,000h,060h,041h,050h,000h,03bh,050h,068h,000h,020h	; b135  ...`.A.`AP..Ph.
	defb 050h,068h,020h,03bh,068h,078h,000h,03bh,041h,078h,03bh,051h,000h,041h,060h,07eh	; b145  Ph .hx..Ax.Q.A`~
	defb 041h,078h,060h,07eh,0ffh	; b155

; ----------------------------------------------------------------------
; DATOS cambio_1_lista: la lista de cuadros del cambio 1 (partida 0x975A);
;   tambien cambio_3_lista; tambien cambio_5_lista; tambien cambio_7_lista;
;   tambien cambio_9_lista; tambien cambio_11_lista; tambien cambio_13_lista;
;   tambien cambio_15_lista; tambien cambio_17_lista; tambien cambio_19_lista;
;   tambien cambio_21_lista; tambien cambio_23_lista; tambien cambio_25_lista;
;   tambien cambio_27_lista; tambien cambio_29_lista; tambien cambio_31_lista;
;   tambien cambio_33_lista; tambien cambio_35_lista; tambien cambio_37_lista;
;   tambien cambio_39_lista; tambien cambio_41_lista; tambien cambio_43_lista;
;   tambien cambio_45_lista; tambien cambio_47_lista; tambien cambio_49_lista;
;   tambien cambio_51_lista; tambien cambio_53_lista; tambien cambio_55_lista;
;   tambien cambio_57_lista; tambien cambio_59_lista; tambien cambio_61_lista;
;   tambien cambio_63_lista; tambien cambio_65_lista; tambien cambio_67_lista;
;   tambien cambio_69_lista; tambien cambio_71_lista; tambien cambio_73_lista
;   0xb15a..0xb15d  (3 bytes)
DATA_cambio_1_lista:
	defb 001h,001h,001h	; b15a

; ----------------------------------------------------------------------
; DATOS cambio_2_lista: la lista de cuadros del cambio 2 (partida 0x975A);
;   tambien cambio_4_lista; tambien cambio_6_lista; tambien cambio_8_lista;
;   tambien cambio_10_lista; tambien cambio_12_lista; tambien cambio_14_lista;
;   tambien cambio_16_lista; tambien cambio_18_lista; tambien cambio_20_lista;
;   tambien cambio_22_lista; tambien cambio_24_lista; tambien cambio_26_lista;
;   tambien cambio_28_lista; tambien cambio_30_lista; tambien cambio_32_lista;
;   tambien cambio_34_lista; tambien cambio_36_lista; tambien cambio_38_lista;
;   tambien cambio_40_lista; tambien cambio_42_lista; tambien cambio_44_lista;
;   tambien cambio_46_lista; tambien cambio_48_lista; tambien cambio_50_lista;
;   tambien cambio_52_lista; tambien cambio_54_lista; tambien cambio_56_lista;
;   tambien cambio_58_lista; tambien cambio_60_lista; tambien cambio_62_lista;
;   tambien cambio_64_lista; tambien cambio_66_lista; tambien cambio_68_lista;
;   tambien cambio_70_lista; tambien cambio_72_lista; tambien cambio_74_lista;
;   2 cuadros y el 0 final
;   0xb15d..0xb160  (3 bytes)
DATA_cambio_2_lista:
	defb 001h,001h,000h	; b15d

; ----------------------------------------------------------------------
; DATOS listas_B160: 3 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb160..0xb17e  (30 bytes)
DATA_listas_B160:
	defb 002h,005h,001h,002h,002h,005h,001h,000h,003h,005h,001h,002h,003h,003h,005h,002h	; b160  ................
	defb 001h,000h,004h,005h,001h,002h,003h,004h,004h,005h,003h,002h,001h,000h	; b170  ..............

; ----------------------------------------------------------------------
; DATOS relleno_B17E: ceros hasta 0xB400
;   0xb17e..0xb400  (642 bytes)
DATA_relleno_B17E:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b17e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b18e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b19e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1ae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1be  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1ee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b20e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b21e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b22e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b23e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b24e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b25e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b26e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b27e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b28e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b29e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2ae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2be  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2ee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b30e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b31e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b32e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b33e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b34e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b35e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b36e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b37e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b38e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b39e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3be  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ee  ................
	defb 000h,000h	; b3fe

; ----------------------------------------------------------------------
; DATOS actores: la lista de actores (partida 0x9460 entrada_n): 12 bytes,
;   0xFF separa las partes; 0xB400-0xB7FF va en la partida guardada (partidas
;   0xD12B); 512 bytes = 42 x 12 + 8 (00 00 00 00 00 00 00 00)
;   0xb400..0xb600  (512 bytes)
DATA_actores:
	defb 000h,03ch,004h,002h,036h,040h,000h,00ch,03ch,004h,043h,000h,000h,038h,029h,002h	; b400  .<..6@..<.C..8).
	defb 037h,03ch,020h,040h,038h,029h,043h,000h,000h,02ch,016h,002h,02ah,030h,008h,028h	; b410  7< @8)C..,..*0.(
	defb 02ch,016h,043h,000h,000h,01ah,026h,002h,015h,020h,01bh,033h,01ah,026h,043h,000h	; b420  ,.C...&.. .3.&C.
	defb 000h,019h,057h,002h,014h,020h,040h,05ch,019h,057h,043h,000h,000h,03ch,02ah,002h	; b430  ..W.. @\.WC..<*.
	defb 037h,040h,017h,034h,03ch,02ah,041h,000h,000h,035h,008h,002h,030h,03ch,003h,018h	; b440  7@.4<*A..5..0<..
	defb 035h,008h,041h,000h,000h,034h,023h,002h,030h,038h,01ah,030h,034h,023h,041h,000h	; b450  5.A..4#.08.04#A.
	defb 000h,03dh,00fh,002h,038h,040h,008h,020h,03dh,00fh,042h,000h,000h,035h,02dh,002h	; b460  .=..8@. =.B..5-.
	defb 030h,038h,028h,040h,035h,02dh,042h,000h,000h,037h,045h,002h,035h,03ch,040h,058h	; b470  08(@5-B..7E.5<@X
	defb 037h,045h,041h,000h,000h,03dh,04dh,002h,038h,040h,03ch,054h,03dh,04dh,041h,000h	; b480  7EA..=M.8@<T=MA.
	defb 000h,03ch,05ah,002h,02eh,03fh,057h,05fh,03ch,05ah,042h,000h,000h,027h,009h,002h	; b490  .<Z..?W_<ZB..'..
	defb 020h,030h,000h,010h,027h,009h,041h,000h,000h,024h,01ch,002h,020h,02ah,011h,029h	; b4a0   0..'.A..$.. *.)
	defb 024h,01ch,042h,000h,000h,024h,043h,002h,020h,02ah,03ch,04ch,024h,043h,041h,000h	; b4b0  $.B..$C. *<L$CA.
	defb 000h,029h,04dh,002h,028h,030h,044h,056h,029h,04dh,041h,000h,000h,02bh,03ah,002h	; b4c0  .)M.(0DV)MA..+:.
	defb 026h,030h,033h,040h,02bh,03ah,042h,000h,000h,024h,057h,002h,01ch,02ah,052h,060h	; b4d0  &03@+:B..$W..*R`
	defb 024h,057h,042h,000h,000h,017h,014h,002h,010h,020h,012h,028h,017h,014h,041h,000h	; b4e0  $WB...... .(..A.
	defb 000h,00ch,005h,002h,004h,012h,003h,00ch,00ch,005h,042h,000h,000h,010h,006h,002h	; b4f0  ..........B.....
	defb 00ch,01ch,000h,00ah,010h,006h,041h,000h,000h,004h,04bh,002h,000h,00ah,040h,052h	; b500  ......A...K...@R
	defb 004h,04bh,041h,000h,000h,00ch,05bh,002h,007h,010h,057h,05fh,00ch,05bh,041h,000h	; b510  .KA...[...W_.[A.
	defb 000h,008h,02dh,002h,006h,00ch,018h,038h,008h,02dh,042h,000h,000h,007h,043h,002h	; b520  ..-....8.-B...C.
	defb 000h,00ch,03ch,048h,007h,043h,041h,000h,000h,013h,035h,002h,012h,016h,02dh,04ch	; b530  ..<H.CA...5...-L
	defb 013h,035h,042h,000h,000h,008h,018h,002h,004h,01ch,00ch,020h,008h,018h,042h,000h	; b540  .5B........ ..B.
	defb 0ffh,000h,03ch,02ah,001h,037h,040h,017h,034h,03ch,02ah,024h,000h,000h,035h,008h	; b550  ..<*.7@.4<*$..5.
	defb 000h,030h,03ch,003h,018h,035h,008h,025h,000h,000h,034h,023h,001h,030h,038h,01ah	; b560  .0<..5.%..4#.08.
	defb 030h,034h,023h,024h,000h,000h,037h,045h,000h,035h,03ch,040h,058h,037h,045h,025h	; b570  04#$..7E.5<@X7E%
	defb 000h,000h,03dh,04dh,001h,038h,040h,03ch,054h,03dh,04dh,024h,000h,000h,027h,009h	; b580  ..=M.8@<T=M$..'.
	defb 001h,020h,030h,000h,010h,027h,009h,024h,000h,000h,024h,01ch,000h,020h,02ah,011h	; b590  . 0..'.$..$.. *.
	defb 029h,024h,01ch,025h,000h,000h,024h,043h,001h,020h,02ah,03ch,04ch,024h,043h,024h	; b5a0  )$.%..$C. *<L$C$
	defb 000h,000h,029h,04dh,000h,028h,030h,044h,056h,029h,04dh,025h,000h,000h,017h,014h	; b5b0  ..)M.(0DV)M%....
	defb 000h,010h,020h,012h,028h,017h,014h,025h,000h,000h,00ch,005h,001h,004h,012h,003h	; b5c0  .. .(..%........
	defb 00ch,00ch,005h,024h,000h,000h,010h,006h,001h,00ch,01ch,000h,00ah,010h,006h,024h	; b5d0  ...$...........$
	defb 000h,000h,004h,04bh,000h,000h,00ah,040h,052h,004h,04bh,025h,000h,0ffh,000h,000h	; b5e0  ...K...@R.K%....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5f0  ................
