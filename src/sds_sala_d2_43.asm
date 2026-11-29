; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d2_43 (se ejecuta en 0xAE00)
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
	defb 027h,0aeh,000h,0b4h,087h,0b0h,0beh,0aeh,09bh,0afh,088h,0b0h,061h,0b1h,000h,000h	; ae00  '...........a...
	defb 0c2h,0b2h,064h,0aeh,0d6h,0b2h,054h,0aeh	; ae10  ..d...T.

; ----------------------------------------------------------------------
; DATOS modos: los modos de las partes: 5 bytes por modo (partida 0x99E0
;   parte_modo, lista fija 0xAE18); 15 bytes = 3 x 5
;   0xae18..0xae27  (15 bytes)
DATA_modos:
	defb 017h,031h,056h,001h,00ah,00ch,031h,056h,001h,00ah,00bh,00eh,050h,000h,04ah	; ae18  .1V...1V....P.J

; ----------------------------------------------------------------------
; DATOS partes: las partes de la sala: modo y limites (partida 0x99B4
;   parte_prepara); 45 bytes = 9 x 5
;   0xae27..0xae54  (45 bytes)
DATA_partes:
	defb 000h,0ffh,040h,0ffh,048h,000h,0ffh,040h,047h,080h,001h,03fh,06eh,0ffh,02ch,001h	; ae27  ..@.H..@G..?n.,.
	defb 03fh,069h,02bh,04ch,002h,03fh,064h,04bh,06ah,002h,06dh,080h,0ffh,01eh,002h,06dh	; ae37  ?i+L.?dKj.m....m
	defb 080h,01dh,03ch,002h,06dh,080h,03bh,05ah,002h,06dh,080h,059h,078h	; ae47  ..<.m..Z.m.Yx

; ----------------------------------------------------------------------
; DATOS paletas: las paletas de las partes: 8 bytes por parte (partida 0x9A59
;   parte_paleta); 16 bytes = 2 x 8
;   0xae54..0xae64  (16 bytes)
DATA_paletas:
	defb 022h,002h,000h,005h,007h,003h,050h,002h,022h,002h,007h,002h,031h,002h,011h,005h	; ae54  ".....P."...1...

; ----------------------------------------------------------------------
; DATOS clases: las clases de actor: 6 bytes (partida 0x8FB7 clase); 90 bytes
;   = 15 x 6
;   0xae64..0xaebe  (90 bytes)
DATA_clases:
	defb 022h,020h,000h,006h,081h,000h,022h,040h,000h,006h,081h,000h,022h,060h,000h,006h	; ae64  " ...."@...."`..
	defb 081h,000h,022h,020h,000h,006h,081h,000h,022h,080h,000h,006h,081h,000h,022h,0a0h	; ae74  .." ....".....".
	defb 000h,006h,081h,000h,023h,0c1h,000h,006h,081h,000h,023h,0f1h,000h,006h,081h,000h	; ae84  ....#.....#.....
	defb 022h,020h,000h,002h,000h,000h,022h,040h,000h,002h,000h,000h,022h,060h,000h,004h	; ae94  " ...."@...."`..
	defb 023h,000h,022h,0c0h,001h,004h,023h,000h,022h,0e0h,001h,004h,023h,000h,022h,000h	; aea4  #."...#."...#.".
	defb 002h,004h,024h,000h,042h,0c0h,081h,002h,000h,090h	; aeb4  ..$.B.....

; ----------------------------------------------------------------------
; DATOS salidas: las salidas: 10 bytes cada una hasta 0xFF (partida 0x8B00
;   salidas_mira); 221 bytes = 22 x 10 + 0xFF (el final)
;   0xaebe..0xaf9b  (221 bytes)
DATA_salidas:
	defb 00dh,007h,03fh,008h,001h,002h,000h,000h,0ffh,000h,003h,0ffh,003h,022h,001h,002h	; aebe  ..?.........."..
	defb 000h,002h,000h,0ffh,006h,0ffh,013h,034h,001h,002h,000h,002h,00eh,0ffh,001h,0ffh	; aece  .......4........
	defb 02ch,04dh,001h,002h,001h,000h,020h,048h,00eh,0ffh,004h,04ch,001h,002h,001h,002h	; aede  ,M.... H...L....
	defb 000h,048h,00dh,0ffh,003h,079h,001h,002h,001h,002h,000h,0ffh,002h,0ffh,03dh,05eh	; aeee  .H...y........=^
	defb 001h,002h,001h,000h,0ffh,050h,011h,0ffh,045h,00dh,001h,002h,002h,002h,040h,000h	; aefe  .....P..E.....@.
	defb 00fh,018h,045h,014h,001h,002h,002h,002h,040h,000h,014h,0ffh,048h,020h,001h,002h	; af0e  ..E.....@...H ..
	defb 002h,002h,040h,0ffh,013h,0ffh,053h,015h,001h,002h,002h,002h,048h,0ffh,012h,0ffh	; af1e  ..@...S.....H...
	defb 05dh,008h,001h,002h,002h,002h,054h,0ffh,000h,0ffh,05fh,015h,001h,002h,002h,005h	; af2e  ].....T..._.....
	defb 058h,007h,005h,0ffh,06dh,01fh,001h,002h,002h,000h,0ffh,0ffh,004h,0ffh,068h,033h	; af3e  X...m.........h3
	defb 001h,002h,003h,000h,0ffh,0ffh,015h,0ffh,048h,042h,001h,002h,003h,002h,0ffh,0ffh	; af4e  ........HB......
	defb 000h,00eh,043h,05ch,001h,002h,004h,002h,0ffh,04ch,007h,0ffh,063h,05ah,001h,002h	; af5e  ..C\.....L..cZ..
	defb 004h,000h,0ffh,04ch,00bh,0ffh,07ch,00eh,001h,002h,005h,000h,06eh,000h,00ah,0ffh	; af6e  ...L..|.....n...
	defb 07ch,02ch,001h,002h,006h,000h,06eh,01eh,009h,0ffh,07ch,046h,001h,002h,007h,000h	; af7e  |,....n...|F....
	defb 06eh,03ch,00fh,0ffh,07dh,068h,001h,002h,008h,000h,06eh,05ah,0ffh	; af8e  n<..}h....nZ.

; ----------------------------------------------------------------------
; DATOS cambios: los cambios del mapa por numero: 6 bytes (partida 0x96F1
;   cambio_entrada); 236 bytes = 39 x 6 + 2 (3b 3e)
;   0xaf9b..0xb087  (236 bytes)
DATA_cambios:
	defb 000h,000h,000h,000h,000h,000h,05ch,044h,0d7h,0b2h,04bh,0b0h,05ch,044h,0dah,0b2h	; af9b  ......\D..K.\D..
	defb 04bh,0b0h,008h,05ch,0d7h,0b2h,025h,0b0h,008h,05ch,0dah,0b2h,025h,0b0h,015h,052h	; afab  K..\..%..\..%..R
	defb 0d7h,0b2h,025h,0b0h,015h,052h,0dah,0b2h,025h,0b0h,020h,047h,0d7h,0b2h,025h,0b0h	; afbb  ..%..R..%. G..%.
	defb 020h,047h,0dah,0b2h,025h,0b0h,014h,044h,0ddh,0b2h,02fh,0b0h,014h,044h,0e1h,0b2h	; afcb   G..%..D../..D..
	defb 02fh,0b0h,05ch,042h,0ddh,0b2h,05fh,0b0h,05ch,042h,0e1h,0b2h,05fh,0b0h,008h,03eh	; afdb  /.\B.._.\B.._..>
	defb 0d7h,0b2h,07dh,0b0h,008h,03eh,0dah,0b2h,07dh,0b0h,059h,043h,0dah,0b2h,03dh,0b0h	; afeb  ..}..>..}.YC..=.
	defb 059h,043h,0d7h,0b2h,03dh,0b0h,053h,073h,0dah,0b2h,055h,0b0h,053h,073h,0d7h,0b2h	; affb  YC..=.Ss..U.Ss..
	defb 055h,0b0h,00bh,00eh,0d7h,0b2h,073h,0b0h,00bh,00eh,0dah,0b2h,073h,0b0h,00eh,04dh	; b00b  U.....s.....s..M
	defb 0dah,0b2h,01fh,0b0h,001h,002h,054h,054h,046h,046h,002h,002h,09dh,09eh,09fh,0a0h	; b01b  ......TTFF......
	defb 04ah,04bh,047h,048h,002h,002h,08eh,08eh,08eh,08fh,08eh,04bh,08eh,048h,04ah,04bh	; b02b  JKGH.......K.HJK
	defb 047h,048h,003h,002h,090h,091h,092h,093h,094h,095h,080h,080h,081h,081h,08fh,096h	; b03b  GH..............
	defb 002h,002h,0c1h,0c2h,0c3h,0c4h,08bh,08ch,02dh,02ch,002h,002h,0bdh,0beh,0bfh,0c0h	; b04b  ........-,......
	defb 05ch,05fh,021h,023h,003h,002h,087h,088h,089h,08ah,08bh,08ch,088h,00dh,0cfh,02ch	; b05b  \_!#...........,
	defb 0ceh,035h,00dh,00dh,02dh,02ch,034h,035h,002h,002h,0eah,0ebh,0ech,0edh,0b1h,0e0h	; b06b  .5..-,45........
	defb 0fbh,0fch,002h,002h,028h,028h,0e3h,0e3h,03bh,03ah,03bh,03eh	; b07b  ....((...:.>

; ----------------------------------------------------------------------
; DATOS cambios_fijos: los cambios del mapa que siempre corren: cuantos y 6
;   bytes cada uno (partida 0xA473); 1 bytes = 0 x 6 + 1 (00)
;   0xb087..0xb088  (1 bytes)
DATA_cambios_fijos:
	defb 000h	; b087

; ----------------------------------------------------------------------
; DATOS zonas: las zonas: 6 bytes (sonido, ?, fila, columna, alto, ancho;
;   partida 0x8A6B zonas_mira); 217 bytes = 36 x 6 + 0xFF (el final)
;   0xb088..0xb161  (217 bytes)
DATA_zonas:
	defb 043h,000h,010h,00bh,001h,002h,053h,000h,078h,068h,001h,002h,053h,001h,048h,042h	; b088  C.....S.xh..S.HB
	defb 001h,002h,053h,002h,07dh,068h,001h,002h,053h,003h,07ch,068h,001h,002h,053h,004h	; b098  ..S.}h..S.|h..S.
	defb 049h,042h,001h,002h,052h,000h,05fh,012h,001h,002h,033h,000h,05eh,008h,001h,002h	; b0a8  IB..R._...3.^...
	defb 033h,001h,054h,015h,001h,002h,033h,002h,049h,020h,001h,002h,033h,003h,046h,014h	; b0b8  3.T...3.I ..3.F.
	defb 001h,002h,033h,004h,045h,05ch,001h,002h,033h,005h,07bh,00eh,001h,002h,033h,005h	; b0c8  ..3.E\..3.{...3.
	defb 05eh,008h,001h,002h,033h,005h,07bh,02ch,001h,002h,033h,005h,054h,015h,001h,002h	; b0d8  ^...3.{,..3.T...
	defb 033h,005h,07bh,046h,001h,002h,033h,005h,049h,020h,001h,002h,033h,005h,046h,014h	; b0e8  3.{F..3.I ..3.F.
	defb 001h,002h,033h,005h,045h,05ch,001h,002h,033h,006h,03eh,008h,001h,002h,033h,005h	; b0f8  ..3.E\..3.>...3.
	defb 046h,00dh,001h,002h,033h,005h,062h,05ah,001h,002h,034h,006h,004h,04ch,001h,002h	; b108  F...3.bZ..4..L..
	defb 034h,006h,003h,079h,001h,002h,034h,007h,06dh,01fh,001h,002h,034h,007h,068h,033h	; b118  4..y..4.m...4.h3
	defb 001h,002h,034h,008h,005h,04ch,001h,002h,034h,008h,004h,079h,001h,002h,034h,009h	; b128  ..4..L..4..y..4.
	defb 06ch,01fh,001h,002h,034h,009h,067h,033h,001h,002h,035h,000h,047h,058h,001h,004h	; b138  l...4.g3..5.GX..
	defb 035h,001h,046h,05ch,001h,002h,036h,003h,075h,053h,001h,002h,037h,000h,05dh,00eh	; b148  5.F\..6.uS..7.].
	defb 001h,003h,03bh,002h,061h,015h,001h,002h,0ffh	; b158  ....a....

; ----------------------------------------------------------------------
; DATOS guiones: la lista de guiones: la palabra 0 es la tabla de rutinas, las
;   demas los guiones de actor (partida 0x9AC6 guion_llama, 0x9ADA
;   guion_actor)
;   0xb161..0xb177  (22 bytes)
DATA_guiones:
	defb 077h,0b1h,0adh,0b1h,0bdh,0b1h,0d4h,0b1h,0a0h,0b2h,008h,0b2h,01ch,0b2h,034h,0b2h	; b161  w.............4.
	defb 0b3h,0b2h,064h,0b2h,076h,0b2h	; b171

; ----------------------------------------------------------------------
; DATOS rutinas: la tabla de rutinas de la sala (primera palabra de la lista
;   de guiones)
;   0xb177..0xb191  (26 bytes)
DATA_rutinas:
	defb 0a7h,0b1h,0afh,0b1h,04ah,0b2h,050h,0b2h,091h,0b1h,091h,0b1h,091h,0b1h,091h,0b1h	; b177  ....J.P.........
	defb 0d7h,0b1h,088h,0b2h,0ceh,0b1h,082h,0b2h,091h,0b1h	; b187  ..........

; ======================================================================
; CODIGO 0xb191..0xb192  (1 bytes)
; ======================================================================


sala_orden_4:		; La rutina 4 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 4; la tabla 0xB177)
	ret			;b191   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS dato_B192: lo nombra el codigo de la sala: ld hl,0b192h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB1A7
;   0xb192..0xb199  (7 bytes)
DATA_dato_B192:
	defb 04ch,00eh,008h,001h,003h,037h,001h	; b192

; ----------------------------------------------------------------------
; DATOS dato_B199: lo nombra el codigo de la sala: ld hl,0b199h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB1CE
;   0xb199..0xb1a0  (7 bytes)
DATA_dato_B199:
	defb 061h,011h,009h,003h,003h,03bh,000h	; b199

; ----------------------------------------------------------------------
; DATOS dato_B1A0: lo nombra el codigo de la sala: ld hl,0b1a0h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB1E2
;   0xb1a0..0xb1a7  (7 bytes)
DATA_dato_B1A0:
	defb 05fh,015h,009h,007h,002h,03bh,001h	; b1a0

; ======================================================================
; CODIGO 0xb1a7..0xb1ad  (6 bytes)
; ======================================================================


sala_orden_0:		; La rutina 0 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 0; la tabla 0xB177)
	ld hl,0b192h		;b1a7   ; el actor suelto de 0xB192...
	jp 0022ah		;b1aa   ; -> motor L_022A | ...sale (motor 0x022A -> partida 0x9016 actor_suelto)

; ----------------------------------------------------------------------
; DATOS guion_1: el guion de actor 1 (partida 0x9ADA guion_actor)
;   0xb1ad..0xb1af  (2 bytes)
DATA_guion_1:
	defb 000h,0fdh	; b1ad

; ======================================================================
; CODIGO 0xb1af..0xb1bd  (14 bytes)
; ======================================================================


sala_orden_1:		; La rutina 1 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 1; la tabla 0xB177)
	ld a,008h		;b1af   ; IX = el actor con +1 = 8...
	call 08027h		;b1b1   ; -> partida L_8027 | ...(partida 0x9429 actor_con_1)
	ret c			;b1b4   ; no esta: nada
	ld a,002h		;b1b5   ; su guion = 2 desde el principio
	call guion_desde_cero		;b1b7
	jp jugador_guion_ff		;b1ba   ; y el jugador con el guion 0xFF

; ----------------------------------------------------------------------
; DATOS guion_2: el guion de actor 2 (partida 0x9ADA guion_actor)
;   0xb1bd..0xb1ce  (17 bytes)
DATA_guion_2:
	defb 000h,08dh,084h,004h,005h,083h,08eh,003h,005h,084h,00ch,074h,00ah,00ah,004h,001h	; b1bd  ...........t....
	defb 0ffh	; b1cd

; ======================================================================
; CODIGO 0xb1ce..0xb1d4  (6 bytes)
; ======================================================================


sala_orden_10:		; La rutina 10 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 10; la tabla 0xB177)
	ld hl,0b199h		;b1ce   ; el actor suelto de 0xB199...
	jp 0022ah		;b1d1   ; -> motor L_022A | ...sale

; ----------------------------------------------------------------------
; DATOS guion_3: el guion de actor 3 (partida 0x9ADA guion_actor)
;   0xb1d4..0xb1d7  (3 bytes)
DATA_guion_3:
	defb 000h,084h,0fdh	; b1d4

; ======================================================================
; CODIGO 0xb1d7..0xb1ef  (24 bytes)
; ======================================================================


sala_orden_8:		; La rutina 8 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 8; la tabla 0xB177)
	ld a,005h		;b1d7   ; el jugador con el guion 5
	call jugador_guion		;b1d9
	ld hl,0b1efh		;b1dc   ; la salida de 0xB1EF...
	call 00218h		;b1df   ; -> motor L_0218 | ...pedida (motor 0x0218 -> partida 0x98B6 salida_guion)
	ld hl,0b1a0h		;b1e2   ; y los actores sueltos de 0xB1A0...
	call 0022ah		;b1e5   ; -> motor L_022A
	ld hl,0b1f3h		;b1e8   ; ...y 0xB1F3
	call 0022ah		;b1eb   ; -> motor L_022A
	ret			;b1ee   ; vuelve

; ----------------------------------------------------------------------
; DATOS dato_B1EF: lo nombra el codigo de la sala: ld hl,0b1efh; se lo pasa a
;   0x0218 (motor -> partida 0x98B6 salida_guion): una salida pedida por la
;   sala, a 0xC208 en 0xB1DC
;   0xb1ef..0xb1f1  (2 bytes)
DATA_dato_B1EF:
	defb 00ch,0ffh	; b1ef

; ----------------------------------------------------------------------
; DATOS dato_B1F1: lo nombra el codigo de la sala: ld hl,0b1f1h; se lo pasa a
;   0x0218 (motor -> partida 0x98B6 salida_guion): una salida pedida por la
;   sala, a 0xC208 en 0xB282
;   0xb1f1..0xb1f3  (2 bytes)
DATA_dato_B1F1:
	defb 000h,00bh	; b1f1

; ----------------------------------------------------------------------
; DATOS dato_B1F3: lo nombra el codigo de la sala: ld hl,0b1f3h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB1E8
;   0xb1f3..0xb1fa  (7 bytes)
DATA_dato_B1F3:
	defb 05fh,034h,080h,006h,002h,0ffh,0ffh	; b1f3

; ----------------------------------------------------------------------
; DATOS dato_B1FA: lo nombra el codigo de la sala: ld hl,0b1fah; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB24A
;   0xb1fa..0xb201  (7 bytes)
DATA_dato_B1FA:
	defb 05fh,015h,081h,082h,000h,0ffh,0ffh	; b1fa

; ----------------------------------------------------------------------
; DATOS dato_B201: lo nombra el codigo de la sala: ld hl,0b201h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB29A
;   0xb201..0xb208  (7 bytes)
DATA_dato_B201:
	defb 05fh,034h,00eh,008h,003h,0ffh,0ffh	; b201

; ----------------------------------------------------------------------
; DATOS guion_5: el guion de actor 5 (partida 0x9ADA guion_actor)
;   0xb208..0xb21c  (20 bytes)
DATA_guion_5:
	defb 000h,086h,000h,029h,000h,00dh,00bh,002h,085h,001h,001h,000h,001h,082h,082h,000h	; b208  ...)............
	defb 001h,000h,01fh,0ffh	; b218

; ----------------------------------------------------------------------
; DATOS guion_6: el guion de actor 6 (partida 0x9ADA guion_actor)
;   0xb21c..0xb234  (24 bytes)
DATA_guion_6:
	defb 000h,082h,002h,007h,00ch,083h,002h,017h,000h,003h,081h,000h,012h,082h,000h,001h	; b21c  ................
	defb 080h,000h,003h,00ch,082h,002h,01fh,0ffh	; b22c  ........

; ----------------------------------------------------------------------
; DATOS guion_7: el guion de actor 7 (partida 0x9ADA guion_actor)
;   0xb234..0xb24a  (22 bytes)
DATA_guion_7:
	defb 000h,086h,000h,029h,000h,003h,00bh,002h,085h,001h,001h,000h,001h,082h,002h,003h	; b234  ...)............
	defb 083h,000h,007h,084h,0f3h,0feh	; b244

; ======================================================================
; CODIGO 0xb24a..0xb264  (26 bytes)
; ======================================================================


sala_orden_2:		; La rutina 2 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 2; la tabla 0xB177)
	ld hl,0b1fah		;b24a   ; el actor suelto de 0xB1FA...
	jp 0022ah		;b24d   ; -> motor L_022A | ...sale
sala_orden_3:		; La rutina 3 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 3; la tabla 0xB177)
	ld a,00eh		;b250   ; IX = el actor con +1 = 0x0E...
	call 08027h		;b252   ; -> partida L_8027 | ...(partida 0x9429 actor_con_1)
	ret c			;b255   ; no esta: nada
	ld (ix+000h),002h		;b256   ; su tipo = 2
	ld a,00ah		;b25a   ; su guion = 0x0A desde el principio
	call guion_desde_cero		;b25c
	ld a,009h		;b25f   ; y el jugador con el guion 9
	jp jugador_guion		;b261

; ----------------------------------------------------------------------
; DATOS guion_9: el guion de actor 9 (partida 0x9ADA guion_actor)
;   0xb264..0xb276  (18 bytes)
DATA_guion_9:
	defb 000h,084h,000h,001h,00bh,002h,000h,001h,084h,086h,000h,007h,000h,01fh,00bh,00bh	; b264  ................
	defb 080h,0ffh	; b274

; ----------------------------------------------------------------------
; DATOS guion_10: el guion de actor 10 (partida 0x9ADA guion_actor)
;   0xb276..0xb282  (12 bytes)
DATA_guion_10:
	defb 000h,080h,000h,007h,082h,000h,003h,00ch,082h,002h,01fh,0ffh	; b276  ............

; ======================================================================
; CODIGO 0xb282..0xb2a0  (30 bytes)
; ======================================================================


sala_orden_11:		; La rutina 11 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 11; la tabla 0xB177)
	ld hl,0b1f1h		;b282   ; la salida de 0xB1F1...
	jp 00218h		;b285   ; -> motor L_0218 | ...pedida
sala_orden_9:		; La rutina 9 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 9; la tabla 0xB177)
	ld a,009h		;b288   ; IX = el actor con +1 = 9...
	call 08027h		;b28a   ; -> partida L_8027 | ...(partida 0x9429 actor_con_1)
	ret c			;b28d   ; no esta: nada
	ld (ix+000h),002h		;b28e   ; su tipo = 2
	ld a,004h		;b292   ; su guion = 4 desde el principio
	call guion_desde_cero		;b294
	call jugador_guion_ff		;b297   ; el jugador con el guion 0xFF
	ld hl,0b201h		;b29a   ; y el actor suelto de 0xB201...
	jp 0022ah		;b29d   ; -> motor L_022A | ...sale

; ----------------------------------------------------------------------
; DATOS guion_4: el guion de actor 4 (partida 0x9ADA guion_actor)
;   0xb2a0..0xb2b3  (19 bytes)
DATA_guion_4:
	defb 000h,08dh,084h,000h,025h,083h,003h,003h,000h,001h,084h,084h,00bh,002h,000h,001h	; b2a0  ....%...........
	defb 084h,08eh,0ffh	; b2b0

; ----------------------------------------------------------------------
; DATOS guion_8: el guion de actor 8 (partida 0x9ADA guion_actor)
;   0xb2b3..0xb2c2  (15 bytes)
DATA_guion_8:
	defb 000h,082h,002h,007h,00ch,083h,002h,017h,000h,003h,081h,000h,00eh,082h,0fdh	; b2b3  ...............

; ======================================================================
; CODIGO 0xb2c2..0xb2d7  (21 bytes)
; ======================================================================


jugador_guion_ff:		; El jugador con el guion 0xFF desde el principio
	ld a,0ffh		;b2c2   ; 0xFF
jugador_guion:		; El jugador (0xC500) con el guion A desde el principio
	ld ix,0c500h		;b2c4   ; el jugador
guion_desde_cero:		; +2 = A, el guion del actor IX, desde el principio: +3, +0E y +5 a 0
	ld (ix+002h),a		;b2c8   ; el guion
	xor a			;b2cb   ; 0:
	ld (ix+003h),a		;b2cc   ; la orden,
	ld (ix+00eh),a		;b2cf   ; la espera
	ld (ix+005h),a		;b2d2   ; y las repeticiones
	ret			;b2d5   ; vuelve
sala_gancho:		; La rutina de la sala (0xAE14): con A = 0 e IX = un actor, acarreo si se pinta en la tabla de bloques (partida 0x84AB); con A = 1, por cada bloque del actor (HL = fila y columna dentro, 0x84EB/0x84F4); y en el area 15 (0x8B9D)
	ret			;b2d6   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS listas_B2D7: 4 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb2d7..0xb2fb  (36 bytes)
DATA_listas_B2D7:
	defb 001h,001h,001h,001h,001h,000h,002h,005h,001h,002h,002h,005h,001h,000h,003h,005h	; b2d7  ................
	defb 001h,002h,003h,003h,005h,002h,001h,000h,004h,005h,001h,002h,003h,004h,004h,005h	; b2e7  ................
	defb 003h,002h,001h,000h	; b2f7

; ----------------------------------------------------------------------
; DATOS relleno_B2FB: ceros hasta 0xB400
;   0xb2fb..0xb400  (261 bytes)
DATA_relleno_B2FB:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2fb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b30b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b31b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b32b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b33b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b34b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b35b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b36b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b37b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b38b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b39b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3bb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3db  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3eb  ................
	defb 000h,000h,000h,000h,000h	; b3fb

; ----------------------------------------------------------------------
; DATOS actores: la lista de actores (partida 0x9460 entrada_n): 12 bytes,
;   0xFF separa las partes; 0xB400-0xB7FF va en la partida guardada (partidas
;   0xD12B); 1024 bytes = 85 x 12 + 4 (00 00 00 00)
;   0xb400..0xb800  (1024 bytes)
DATA_actores:
	defb 002h,047h,008h,00bh,044h,049h,005h,00ch,000h,000h,034h,003h,002h,05dh,00ch,00ah	; b400  .G..DI....4..]..
	defb 05ch,060h,009h,011h,000h,000h,034h,004h,002h,057h,026h,00ah,054h,05ch,024h,028h	; b410  \`....4..W&.T\$(
	defb 000h,000h,034h,005h,002h,05ch,064h,00dh,05ah,05eh,063h,068h,000h,000h,034h,000h	; b420  ..4..\d.Z^ch..4.
	defb 002h,05ch,05dh,00dh,05ah,05eh,05ch,064h,000h,000h,034h,001h,002h,05ch,050h,00dh	; b430  .\].Z^\d..4..\P.
	defb 05ah,05eh,04eh,058h,000h,000h,034h,002h,000h,077h,00fh,00ch,074h,07ah,009h,01ch	; b440  Z^NX..4..w..tz..
	defb 000h,000h,036h,000h,000h,075h,02bh,00ch,074h,077h,026h,034h,000h,000h,036h,001h	; b450  ..6..u+.tw&4..6.
	defb 000h,075h,043h,00ch,070h,07ah,041h,046h,000h,000h,036h,002h,000h,014h,00ch,000h	; b460  .uC.pzAF..6.....
	defb 00fh,01ah,008h,010h,014h,00ch,014h,000h,000h,01ah,00eh,002h,015h,01ch,00ah,016h	; b470  ................
	defb 01ah,00eh,00bh,000h,000h,020h,019h,000h,01bh,026h,014h,020h,020h,019h,014h,000h	; b480  ..... ...&.  ...
	defb 000h,028h,020h,002h,025h,02eh,018h,027h,028h,020h,00bh,000h,000h,030h,018h,002h	; b490  .( .%..'( ...0..
	defb 02ah,035h,008h,01ch,030h,018h,00bh,000h,000h,009h,02ah,002h,006h,018h,028h,030h	; b4a0  *5..0.....*...(0
	defb 009h,02ah,00bh,000h,000h,014h,02ah,000h,010h,01ch,028h,030h,014h,02ah,014h,000h	; b4b0  .*....*...(0.*..
	defb 000h,01fh,02ah,002h,018h,028h,028h,030h,01fh,02ah,00bh,000h,000h,02ch,034h,000h	; b4c0  ..*..((0.*...,4.
	defb 024h,032h,02ch,038h,02ch,034h,014h,000h,000h,02eh,041h,000h,024h,038h,03ch,044h	; b4d0  $2,8,4....A.$8<D
	defb 02eh,041h,014h,000h,000h,01ch,040h,002h,018h,024h,03ch,044h,01ch,040h,00bh,000h	; b4e0  .A....@..$<D.@..
	defb 000h,016h,041h,002h,010h,01ch,03bh,044h,016h,041h,00bh,000h,000h,00fh,04ch,000h	; b4f0  ..A....D.A....L.
	defb 00bh,015h,048h,050h,00fh,04ch,014h,000h,000h,019h,04ch,001h,014h,020h,048h,054h	; b500  ..HP.L....L.. HT
	defb 019h,04ch,015h,000h,000h,023h,04bh,001h,01ch,025h,048h,050h,023h,04bh,015h,000h	; b510  .L...#K..%HP#K..
	defb 000h,01eh,058h,000h,01ch,021h,051h,060h,01eh,058h,014h,000h,000h,014h,066h,000h	; b520  ..X..!Q`.X....f.
	defb 00fh,01ch,05ch,070h,014h,066h,014h,000h,000h,005h,06bh,001h,000h,010h,068h,074h	; b530  ..\p.f....k...ht
	defb 005h,06bh,015h,000h,000h,023h,075h,001h,020h,028h,070h,080h,023h,075h,015h,000h	; b540  .k...#u. (p.#u..
	defb 000h,02ah,072h,001h,027h,030h,070h,080h,02ah,072h,015h,000h,000h,02eh,074h,001h	; b550  .*r.'0p.*r....t.
	defb 02ch,032h,068h,080h,02eh,074h,015h,000h,000h,031h,05dh,000h,02ch,037h,058h,070h	; b560  ,2h..t...1].,7Xp
	defb 031h,05dh,014h,000h,000h,049h,034h,006h,047h,050h,030h,03ch,049h,034h,010h,000h	; b570  1]...I4.GP0<I4..
	defb 002h,04fh,03ch,007h,04ah,052h,030h,03eh,04fh,03ch,011h,000h,000h,052h,041h,007h	; b580  .O<.JR0>O<...RA.
	defb 050h,056h,03ch,048h,052h,041h,011h,000h,000h,057h,03bh,006h,052h,05ch,038h,040h	; b590  PV<HRA...W..R\8@
	defb 057h,03bh,010h,000h,002h,05ch,036h,006h,05ah,05fh,030h,03bh,05ch,036h,010h,000h	; b5a0  W....\6.Z_0.\6..
	defb 000h,05ch,03ah,007h,05ah,060h,037h,040h,05ch,03ah,011h,000h,0ffh,000h,077h,00fh	; b5b0  .\:.Z`7@\:....w.
	defb 00ch,074h,07ah,009h,01ch,000h,000h,036h,000h,000h,075h,02bh,00ch,074h,077h,026h	; b5c0  .tz....6..u+.tw&
	defb 034h,000h,000h,036h,001h,000h,075h,043h,00ch,070h,07ah,041h,046h,000h,000h,036h	; b5d0  4..6..uC.pzAF..6
	defb 002h,000h,049h,00fh,004h,048h,04ch,00ch,014h,049h,00fh,014h,000h,000h,051h,00eh	; b5e0  ..I..HL..I....Q.
	defb 005h,04fh,054h,00ch,012h,051h,00eh,015h,000h,000h,055h,006h,004h,054h,058h,000h	; b5f0  .OT..Q....U..TX.
	defb 010h,055h,006h,014h,000h,000h,058h,00fh,005h,055h,05ch,00bh,012h,058h,00fh,015h	; b600  .U....X..U\..X..
	defb 000h,000h,055h,014h,005h,054h,05ch,012h,01ah,055h,014h,015h,000h,000h,049h,024h	; b610  ..U..T\..U....I$
	defb 004h,048h,04ch,020h,028h,049h,024h,014h,000h,000h,04ah,01eh,004h,048h,04dh,018h	; b620  .HL (I$...J..HM.
	defb 023h,04ah,01eh,014h,000h,000h,04fh,01eh,005h,04bh,053h,01ch,023h,04fh,01eh,015h	; b630  #J....O..KS.#O..
	defb 000h,000h,052h,01ch,004h,04fh,055h,019h,01eh,052h,01ch,014h,000h,000h,058h,026h	; b640  ..R..OU..R....X&
	defb 005h,054h,05bh,01ch,02ch,058h,026h,015h,000h,000h,05ah,027h,004h,058h,060h,020h	; b650  .T[.,X&...Z'.X`
	defb 02ch,05ah,027h,014h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b660  ,Z'.............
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
