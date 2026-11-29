; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d2_B9 (se ejecuta en 0xAE00)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0ae00


; ----------------------------------------------------------------------
; DATOS sin identificar  0xae00..0xb12f  (815 bytes)
DATA_AE00:
	defb 01dh,0aeh,000h,0b4h,06dh,0b0h,071h,0aeh,01ch,0afh,07ah,0b0h,0ffh,0b0h,000h,000h	; ae00  ....m.q...z.....
	defb 033h,0b2h,04dh,0aeh,0ceh,0b2h,045h,0aeh,000h,02ch,044h,001h,00dh,000h,0ffh,028h	; ae10  3.M...E..,D....(
	defb 04fh,080h,000h,027h,050h,048h,067h,000h,04fh,078h,0ffh,01eh,000h,04fh,062h,01dh	; ae20  O..'PHg.Ox...Ob.
	defb 03ch,000h,04fh,062h,03bh,05ah,000h,04fh,062h,059h,078h,000h,061h,080h,01dh,03ch	; ae30  <.Ob.Z.ObYx.a..<
	defb 000h,061h,074h,03bh,064h,022h,002h,001h,003h,050h,002h,002h,006h,022h,020h,000h	; ae40  .at.d"...P..." .
	defb 004h,022h,000h,022h,040h,000h,004h,022h,000h,022h,060h,000h,004h,022h,000h,022h	; ae50  ."."@.."."`.."."
	defb 060h,000h,006h,081h,000h,022h,080h,000h,004h,022h,000h,022h,020h,000h,004h,022h	; ae60  `...."..."." .."
	defb 000h,003h,00eh,007h,053h,001h,002h,000h,000h,000h,050h,005h,0ffh,001h,06dh,001h	; ae70  ....S.....P...m.
	defb 002h,000h,002h,000h,060h,00dh,0ffh,036h,04dh,002h,001h,001h,001h,02ah,049h,001h	; ae80  ....`..6M....*I.
	defb 00eh,04eh,057h,001h,002h,001h,000h,03eh,049h,00ah,0ffh,036h,062h,002h,001h,001h	; ae90  .NW....>I..6b...
	defb 003h,03eh,049h,001h,0ffh,077h,00bh,001h,002h,002h,000h,066h,000h,008h,0ffh,056h	; aea0  .>I..w.....f...V
	defb 011h,001h,002h,002h,000h,050h,000h,00ch,0ffh,056h,028h,001h,002h,003h,000h,050h	; aeb0  .....P...V(....P
	defb 01eh,006h,0ffh,056h,030h,001h,002h,003h,002h,050h,01eh,001h,00eh,07fh,02ch,001h	; aec0  ...V0....P....,.
	defb 002h,006h,000h,0ffh,01eh,004h,0ffh,06ch,040h,002h,001h,007h,001h,062h,03ch,00eh	; aed0  .......l@....b<.
	defb 0ffh,06eh,05ch,001h,002h,007h,000h,062h,046h,007h,0ffh,056h,046h,001h,002h,004h	; aee0  .n\....bF..VF...
	defb 002h,050h,03ch,002h,0ffh,05eh,059h,002h,001h,004h,003h,050h,03ch,00bh,0ffh,054h	; aef0  .P<..^Y....P<..T
	defb 063h,001h,002h,005h,002h,050h,05ah,008h,00ch,05eh,068h,001h,002h,005h,000h,050h	; af00  c....PZ..^h....P
	defb 05ah,000h,008h,032h,057h,001h,002h,001h,002h,028h,049h,0ffh,068h,05dh,0d5h,0b2h	; af10  Z..2W....(I.h]..
	defb 0eah,0afh,068h,05dh,0d9h,0b2h,0eah,0afh,05dh,031h,0d5h,0b2h,088h,0afh,05dh,031h	; af20  ..h]....]1....]1
	defb 0d9h,0b2h,088h,0afh,04dh,033h,0ddh,0b2h,0d4h,0afh,04dh,033h,0e2h,0b2h,0d4h,0afh	; af30  ....M3....M3....
	defb 057h,04dh,0d5h,0b2h,09ch,0afh,057h,04dh,0d9h,0b2h,09ch,0afh,02ch,07eh,0d5h,0b2h	; af40  WM....WM....,~..
	defb 09ch,0afh,02ch,07eh,0d9h,0b2h,09ch,0afh,058h,05bh,0ddh,0b2h,0aah,0afh,058h,05bh	; af50  ..,~....X[....X[
	defb 0e2h,0b2h,0aah,0afh,06fh,015h,0d5h,0b2h,088h,0afh,06fh,015h,0d9h,0b2h,088h,0afh	; af60  ....o.....o.....
	defb 056h,02fh,006h,0b0h,013h,0b0h,04fh,035h,0d2h,0b2h,0f8h,0afh,000h,000h,055h,0b0h	; af70  V/....O5......U.
	defb 05fh,0b0h,057h,032h,006h,0b0h,00bh,0b0h,003h,002h,003h,004h,0b4h,0b5h,0b6h,0b7h	; af80  _.W2............
	defb 004h,040h,0b5h,042h,0b7h,03bh,040h,040h,040h,042h,040h,03bh,002h,002h,003h,004h	; af90  .@.B..@@@B@.....
	defb 0b4h,0b5h,004h,040h,0b5h,042h,040h,040h,040h,042h,005h,002h,0f6h,099h,042h,09ah	; afa0  ...@.B@@@B....B.
	defb 042h,09ah,042h,09bh,042h,074h,0f6h,097h,042h,098h,03bh,067h,042h,09ah,042h,074h	; afb0  B.B.Bt..B..gB.Bt
	defb 0f6h,097h,042h,098h,03bh,098h,040h,0bbh,042h,074h,0f6h,097h,042h,098h,03bh,098h	; afc0  ..B...@.Bt..B...
	defb 040h,040h,040h,008h,005h,001h,099h,09ah,09ah,09bh,074h,097h,098h,067h,09ah,074h	; afd0  @@@.......t..g.t
	defb 097h,098h,098h,0bbh,074h,097h,098h,098h,040h,008h,002h,002h,01ah,01ah,0cch,0cch	; afe0  ....t...@.......
	defb 01ah,040h,0cch,042h,040h,040h,040h,042h,002h,003h,032h,09eh,09fh,040h,0a0h,0a7h	; aff0  .@.B@@@B..2..@..
	defb 040h,040h,040h,040h,040h,040h,003h,008h,000h,001h,002h,001h,002h,086h,087h,090h	; b000  @@@@@@..........
	defb 087h,090h,08fh,005h,004h,040h,040h,040h,040h,040h,040h,040h,040h,081h,082h,083h	; b010  .....@@@@@@@@...
	defb 084h,085h,086h,087h,088h,089h,08ah,08bh,08ch,040h,040h,040h,040h,081h,082h,083h	; b020  .........@@@@...
	defb 084h,085h,086h,087h,088h,04bh,04dh,04eh,04ch,040h,030h,031h,03bh,081h,082h,083h	; b030  .....KMNL@01....
	defb 084h,085h,086h,087h,088h,04bh,04fh,050h,04ch,045h,039h,03ah,044h,040h,030h,031h	; b040  .....KOPLE9:D@01
	defb 03bh,002h,002h,000h,001h,008h,001h,000h,001h,000h,001h,001h,002h,002h,002h,002h	; b050  ................
	defb 002h,0e2h,0e2h,0ebh,0edh,0e2h,0e2h,053h,054h,0e2h,056h,091h,092h,002h,055h,028h	; b060  .......ST.V...U(
	defb 051h,0b0h,05fh,0b0h,059h,028h,051h,0b0h,05fh,0b0h,032h,002h,034h,052h,005h,001h	; b070  Q._.Y(Q._.2.4R..
	defb 032h,003h,06dh,05ch,001h,002h,033h,000h,00eh,074h,001h,002h,034h,000h,05dh,068h	; b080  2.m\..3..t..4.]h
	defb 001h,002h,039h,000h,034h,05dh,001h,002h,039h,001h,031h,05dh,001h,002h,039h,002h	; b090  ..9.4]..9.1]..9.
	defb 036h,04eh,002h,002h,039h,003h,04dh,057h,001h,002h,039h,004h,07eh,02ch,001h,002h	; b0a0  6N..9.MW..9.~,..
	defb 039h,005h,05eh,057h,002h,002h,039h,006h,018h,06fh,001h,002h,039h,007h,015h,06fh	; b0b0  9.^W..9..o..9..o
	defb 001h,002h,039h,008h,006h,053h,001h,002h,035h,000h,06fh,02ah,001h,006h,036h,000h	; b0c0  ..9..S..5.o*..6.
	defb 06dh,024h,001h,002h,036h,001h,06dh,027h,001h,002h,036h,002h,06dh,033h,001h,002h	; b0d0  m$..6.m'..6.m3..
	defb 037h,000h,034h,057h,001h,002h,037h,001h,033h,056h,001h,004h,037h,002h,035h,055h	; b0e0  7.4W..7.3V..7.5U
	defb 001h,006h,038h,000h,02bh,055h,001h,002h,038h,001h,02bh,059h,001h,002h,0ffh,00dh	; b0f0  ..8.+U..8.+Y....
	defb 0b1h,0d0h,0b1h,0d0h,0b1h,096h,0b1h,098h,0b1h,0c3h,0b1h,053h,0b1h,055h,0b1h,0d0h	; b100  ...........S.U..
	defb 0b1h,02fh,0b1h,02fh,0b1h,074h,0b1h,02fh,0b1h,07eh,0b1h,0c6h,0b1h,0ach,0b1h,074h	; b110  ././.t./.~.....t
	defb 0b1h,089h,0b1h,0d9h,0b1h,0f9h,0b1h,0edh,0b1h,0b1h,0b1h,068h,0b1h,0a1h,0b1h	; b120  ...........h...

; ======================================================================
; CODIGO 0xb12f..0xb130  (1 bytes)
; ======================================================================


L_B12F:
	ret			;b12f

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb130..0xb155  (37 bytes)
DATA_B130:
	defb 035h,050h,002h,005h,002h,032h,002h,059h,067h,000h,006h,003h,032h,001h,059h,06ah	; b130  5P...2.Yg...2.Yj
	defb 001h,006h,003h,032h,000h,009h,074h,000h,006h,003h,038h,001h,009h,077h,001h,006h	; b140  ...2..t...8..w..
	defb 003h,038h,001h,000h,0fdh	; b150

; ======================================================================
; CODIGO 0xb155..0xb160  (11 bytes)
; ======================================================================


L_B155:
	ld a,006h		;b155
	ld (0c50fh),a		;b157
	ld hl,0b160h		;b15a
	jp 00218h		;b15d   ; -> motor L_0218

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb160..0xb168  (8 bytes)
DATA_B160:
	defb 0ffh,003h,008h,04ah,002h,002h,000h,03ch	; b160  ...J...<

; ======================================================================
; CODIGO 0xb168..0xb18f  (39 bytes)
; ======================================================================


L_B168:
	ld hl,0b145h		;b168
	call 0022ah		;b16b   ; -> motor L_022A
	ld hl,0b14ch		;b16e
	jp 0022ah		;b171   ; -> motor L_022A
L_B174:
	ld a,001h		;b174
	call L_B2AF		;b176
	ld a,000h		;b179
	jp L_B2AF		;b17b
L_B17E:
	ld a,005h		;b17e
	call 08027h		;b180   ; -> partida L_8027
	ret c			;b183
	ld a,004h		;b184
	jp L_B2A1		;b186
L_B189:
	ld hl,0b18fh		;b189
	jp 0022ah		;b18c   ; -> motor L_022A

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb18f..0xb1a1  (18 bytes)
DATA_B18F:
	defb 066h,02ch,005h,003h,002h,0ffh,000h,000h,0fdh,002h,083h,08dh,003h,005h,08eh,003h	; b18f  f,..............
	defb 005h,0ffh	; b19f

; ======================================================================
; CODIGO 0xb1a1..0xb1c3  (34 bytes)
; ======================================================================


L_B1A1:
	ld a,000h		;b1a1
	call L_B2C0		;b1a3
	ld a,001h		;b1a6
	call L_B2C0		;b1a8
	ret			;b1ab
L_B1AC:
	ld a,002h		;b1ac
	jp L_B2AF		;b1ae
L_B1B1:
	ld hl,0b130h		;b1b1
	call 0022ah		;b1b4   ; -> motor L_022A
	ld hl,0b137h		;b1b7
	call 0022ah		;b1ba   ; -> motor L_022A
	ld hl,0b13eh		;b1bd
	jp 0022ah		;b1c0   ; -> motor L_022A

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb1c3..0xb1c6  (3 bytes)
DATA_B1C3:
	defb 000h,083h,0fdh	; b1c3

; ======================================================================
; CODIGO 0xb1c6..0xb233  (109 bytes)
; ======================================================================


L_B1C6:
	call L_B297		;b1c6
	ld a,063h		;b1c9
	inc a			;b1cb
	ld (0c329h),a		;b1cc
	ret			;b1cf
L_B1D0:
	ld a,00ch		;b1d0
	ld (0c1c9h),a		;b1d2
	ld a,02ah		;b1d5
	jr L_B1DF		;b1d7
L_B1D9:
	ld a,02bh		;b1d9
	call L_B1DF		;b1db
	ret			;b1de
L_B1DF:
	ld (0c21dh),a		;b1df
	ld a,0ffh		;b1e2
	ld (0c21ch),a		;b1e4
	ld a,001h		;b1e7
	ld (0c1a1h),a		;b1e9
	ret			;b1ec
L_B1ED:
	call L_B205		;b1ed
	ret c			;b1f0
	ld a,011h		;b1f1
	ld (0c090h),a		;b1f3
	jp 00206h		;b1f6   ; -> motor L_0206
L_B1F9:
	call L_B205		;b1f9
	ret c			;b1fc
	ld a,011h		;b1fd
	ld (0c090h),a		;b1ff
	jp 00203h		;b202   ; -> motor L_0203
L_B205:
	ld a,(0c092h)		;b205
	sub 017h		;b208
	ret c			;b20a
	cp 002h		;b20b
	ccf			;b20d
	ret c			;b20e
	push af			;b20f
	add a,a			;b210
	ld e,a			;b211
	ld d,000h		;b212
	ld hl,0c237h		;b214
	add hl,de			;b217
	ld (hl),0ffh		;b218
	inc hl			;b21a
	ld (hl),000h		;b21b
	pop af			;b21d
	ld d,a			;b21e
	add a,a			;b21f
	add a,d			;b220
	add a,a			;b221
	ld e,a			;b222
	ld d,000h		;b223
	ld hl,0b06eh		;b225
	add hl,de			;b228
	ld bc,00002h		;b229
	ld de,0af7ch		;b22c
	ldir		;b22f
	and a			;b231
	ret			;b232

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb233..0xb297  (100 bytes)
DATA_B233:
	defb 035h,0b2h,04fh,0b2h,057h,0b2h,057h,0b2h,05fh,0b2h,06fh,0b2h,06fh,0b2h,067h,0b2h	; b233  5.O.W.W._.o.o.g.
	defb 077h,0b2h,077h,0b2h,07fh,0b2h,08fh,0b2h,08fh,0b2h,087h,0b2h,0c1h,010h,048h,040h	; b243  w.w...........H@
	defb 070h,0c0h,000h,002h,001h,020h,048h,008h,018h,0e0h,048h,002h,001h,020h,048h,008h	; b253  p.... H...H.. H.
	defb 018h,0c8h,070h,002h,001h,028h,050h,010h,008h,0e8h,050h,002h,001h,028h,050h,010h	; b263  ..p..(P...P..(P.
	defb 008h,0d8h,070h,002h,001h,020h,010h,008h,020h,0e0h,010h,002h,001h,020h,010h,008h	; b273  ..p.. .. .... ..
	defb 020h,0c0h,070h,002h,001h,028h,018h,008h,010h,0e8h,018h,002h,001h,028h,018h,008h	; b283   .p..(.......(..
	defb 010h,0d0h,070h,002h	; b293

; ======================================================================
; CODIGO 0xb297..0xb29b  (4 bytes)
; ======================================================================


L_B297:
	ld a,0feh		;b297
	jr $+4		;b299

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb29b..0xb29d  (2 bytes)
DATA_B29B:
	defb 03eh,0ffh	; b29b

; ======================================================================
; CODIGO 0xb29d..0xb2cf  (50 bytes)
; ======================================================================


L_B29D:
	ld ix,0c500h		;b29d
L_B2A1:
	ld (ix+002h),a		;b2a1
	xor a			;b2a4
	ld (ix+003h),a		;b2a5
	ld (ix+00eh),a		;b2a8
	ld (ix+005h),a		;b2ab
	ret			;b2ae
L_B2AF:
	push af			;b2af
	call 08027h		;b2b0   ; -> partida L_8027
	pop bc			;b2b3
	ret c			;b2b4
	ld a,b			;b2b5
	ld (ix+000h),000h		;b2b6
	ld hl,0c337h		;b2ba
	inc (hl)			;b2bd
	jr L_B2AF		;b2be
L_B2C0:
	push af			;b2c0
	call 08027h		;b2c1   ; -> partida L_8027
	jr c,L_B2CC		;b2c4
	call 08051h		;b2c6   ; -> partida entrada_8051
	pop af			;b2c9
	jr L_B2C0		;b2ca
L_B2CC:
	pop af			;b2cc
	ret			;b2cd
L_B2CE:
	ret			;b2ce

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb2cf..0xb600  (817 bytes)
DATA_B2CF:
	defb 001h,001h,001h,001h,001h,000h,002h,005h,001h,002h,002h,005h,001h,000h,003h,005h	; b2cf  ................
	defb 001h,002h,003h,003h,005h,002h,001h,000h,004h,005h,001h,002h,003h,004h,004h,005h	; b2df  ................
	defb 003h,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b30f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b31f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b32f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b33f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b34f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b35f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b36f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b37f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b38f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b39f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ef  ................
	defb 000h,002h,059h,067h,000h,0ffh,0ffh,0ffh,0ffh,006h,003h,032h,001h,002h,059h,06ah	; b3ff  ..Yg.......2..Yj
	defb 001h,0ffh,0ffh,0ffh,0ffh,006h,003h,032h,000h,002h,009h,074h,000h,0ffh,0ffh,0ffh	; b40f  .......2...t....
	defb 0ffh,006h,003h,0ffh,0ffh,002h,009h,077h,001h,0ffh,0ffh,0ffh,0ffh,006h,003h,0ffh	; b41f  .......w........
	defb 0ffh,0ffh,000h,01ch,072h,004h,019h,020h,068h,078h,000h,000h,032h,004h,002h,005h	; b42f  ....r.. hx..2...
	defb 059h,003h,000h,00ch,056h,060h,005h,059h,018h,000h,002h,007h,05bh,003h,000h,00ch	; b43f  Y...V`.Y....[...
	defb 058h,060h,007h,05bh,018h,000h,000h,00fh,053h,003h,00bh,014h,050h,05dh,00fh,053h	; b44f  X`.[....S...P].S
	defb 018h,000h,000h,018h,05ch,003h,012h,020h,058h,060h,018h,05ch,018h,000h,000h,01fh	; b45f  ....\.. X`.\....
	defb 05ch,003h,018h,028h,058h,060h,01fh,05ch,018h,000h,000h,00fh,062h,003h,000h,018h	; b46f  \..(X`.\....b...
	defb 05fh,066h,00fh,062h,018h,000h,002h,017h,062h,003h,008h,020h,05fh,066h,017h,062h	; b47f  _f.b....b.. _f.b
	defb 018h,000h,000h,020h,062h,003h,018h,028h,05fh,066h,020h,062h,018h,000h,002h,007h	; b48f  ... b..(_f b....
	defb 068h,003h,000h,018h,064h,06ch,007h,068h,018h,000h,002h,00eh,067h,003h,008h,018h	; b49f  h...dl.h....g...
	defb 064h,06ch,00eh,067h,018h,000h,000h,015h,067h,003h,010h,022h,064h,06ch,015h,067h	; b4af  dl.g....g.."dl.g
	defb 018h,000h,002h,021h,068h,003h,018h,028h,064h,06ch,021h,068h,018h,000h,000h,024h	; b4bf  ...!h..(dl!h...$
	defb 06ch,003h,020h,028h,06ah,078h,024h,06ch,018h,000h,000h,024h,073h,003h,020h,028h	; b4cf  l. (jx$l...$s. (
	defb 070h,07ch,024h,073h,018h,000h,002h,023h,07ch,003h,01ch,028h,078h,080h,023h,07ch	; b4df  p|$s...#|..(x.#|
	defb 018h,000h,000h,01ch,07ch,003h,01ch,022h,078h,080h,01ch,07ch,018h,000h,000h,02eh	; b4ef  ....|.."x..|....
	defb 051h,003h,028h,032h,04ch,054h,02eh,051h,018h,000h,000h,02eh,05eh,003h,028h,031h	; b4ff  Q.(2LT.Q....^.(1
	defb 05ah,062h,02eh,05eh,018h,000h,000h,03ah,059h,003h,038h,03eh,04eh,062h,03ah,059h	; b50f  Zb.^...:Y.8>Nb:Y
	defb 018h,000h,000h,03ch,056h,003h,03ah,040h,054h,05ch,03ch,056h,018h,000h,000h,041h	; b51f  ...<V.:@T\<V...A
	defb 057h,003h,03ch,044h,054h,05ch,041h,057h,018h,000h,000h,042h,058h,003h,03eh,046h	; b52f  W.<DT\AW...BX.>F
	defb 054h,05ch,042h,058h,018h,000h,000h,043h,057h,003h,040h,046h,054h,05ch,043h,057h	; b53f  T\BX...CW.@FT\CW
	defb 018h,000h,000h,046h,058h,003h,044h,04bh,054h,05ch,046h,058h,018h,000h,000h,047h	; b54f  ...FX.DKT\FX...G
	defb 058h,003h,046h,04ah,054h,05ch,047h,058h,018h,000h,000h,04bh,055h,003h,049h,04dh	; b55f  X.FJT\GX...KU.IM
	defb 04eh,057h,04bh,055h,018h,000h,000h,04bh,05ch,003h,049h,04dh,058h,062h,04bh,05ch	; b56f  NWKU...K\.IMXbK\
	defb 018h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b57f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b58f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b59f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5ef  ................
	defb 000h	; b5ff
