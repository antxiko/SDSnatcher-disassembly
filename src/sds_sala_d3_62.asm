; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d3_62 (se ejecuta en 0xAE00)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0ae00


; ----------------------------------------------------------------------
; DATOS sin identificar  0xae00..0xb011  (529 bytes)
DATA_AE00:
	defb 02ch,0aeh,000h,0b4h,0a1h,0afh,086h,0aeh,063h,0afh,0a2h,0afh,003h,0b0h,000h,000h	; ae00  ,.......c.......
	defb 0d7h,0b0h,062h,0aeh,0fch,0b0h,04ah,0aeh,040h,01dh,0bbh,011h,013h,040h,01dh,0bbh	; ae10  ..b...J.@....@..
	defb 011h,053h,040h,01dh,0bbh,011h,093h,000h,01dh,0bbh,011h,013h,000h,0ffh,02ch,0ffh	; ae20  .S@...........,.
	defb 050h,001h,02bh,06ah,0ffh,038h,002h,02bh,06ah,037h,060h,003h,0ffh,020h,04fh,080h	; ae30  P.+j.8.+j7`.. O.
	defb 003h,01fh,040h,05fh,07eh,003h,03fh,060h,05fh,07eh,007h,005h,037h,007h,005h,002h	; ae40  ..@_~.?`_~..7...
	defb 022h,002h,060h,004h,070h,006h,050h,002h,022h,002h,003h,005h,024h,007h,001h,003h	; ae50  ".`.p.P."...$...
	defb 022h,002h,022h,090h,000h,002h,000h,000h,022h,020h,000h,006h,081h,000h,022h,040h	; ae60  "."....." ...."@
	defb 000h,006h,081h,080h,022h,050h,000h,006h,0a3h,000h,022h,050h,000h,006h,0a3h,000h	; ae70  ...."P...."P....
	defb 022h,070h,000h,006h,083h,000h,001h,00fh,01ch,04fh,003h,001h,000h,003h,012h,0ffh	; ae80  "p.......O......
	defb 004h,0ffh,006h,020h,001h,002h,000h,000h,0ffh,0ffh,005h,0ffh,006h,040h,001h,002h	; ae90  ... .........@..
	defb 000h,000h,0ffh,0ffh,006h,0ffh,018h,00fh,001h,002h,000h,000h,0ffh,0ffh,001h,0ffh	; aea0  ................
	defb 02eh,014h,001h,002h,001h,002h,0ffh,0ffh,002h,0ffh,02eh,033h,001h,002h,001h,002h	; aeb0  ...........3....
	defb 0ffh,0ffh,003h,0ffh,040h,003h,001h,002h,001h,002h,0ffh,0ffh,00bh,0ffh,03eh,00fh	; aec0  ....@.........>.
	defb 001h,002h,001h,000h,0ffh,0ffh,00ch,0ffh,056h,026h,001h,002h,001h,000h,0ffh,0ffh	; aed0  ........V&......
	defb 00dh,0ffh,062h,01ah,001h,002h,001h,000h,0ffh,0ffh,00eh,0ffh,068h,026h,001h,002h	; aee0  ..b.........h&..
	defb 001h,000h,0ffh,0ffh,007h,0ffh,03ah,03fh,001h,002h,002h,002h,0ffh,0ffh,008h,0ffh	; aef0  ......:?........
	defb 052h,056h,001h,002h,002h,002h,0ffh,0ffh,009h,0ffh,05eh,04ah,001h,002h,002h,002h	; af00  RV........^J....
	defb 0ffh,0ffh,00ah,0ffh,064h,056h,001h,002h,002h,002h,0ffh,0ffh,010h,0ffh,036h,055h	; af10  ....dV........6U
	defb 001h,002h,002h,000h,0ffh,0ffh,00fh,0ffh,001h,075h,001h,002h,003h,002h,000h,062h	; af20  .........u.....b
	defb 012h,0ffh,007h,05bh,001h,002h,003h,000h,000h,050h,011h,0ffh,021h,063h,001h,002h	; af30  ...[.....P..!c..
	defb 004h,002h,020h,0ffh,014h,0ffh,027h,07ah,001h,002h,004h,000h,020h,0ffh,013h,0ffh	; af40  .. ...'z.... ...
	defb 041h,07ah,001h,002h,005h,002h,040h,0ffh,000h,013h,042h,062h,001h,004h,005h,002h	; af50  Az....@...Bb....
	defb 040h,0ffh,0ffh,062h,040h,0deh,0b1h,06fh,0afh,062h,040h,0e3h,0b1h,06fh,0afh,003h	; af60  @..b@..o.b@..o..
	defb 004h,0cch,0cdh,0ceh,0cfh,0d0h,0d1h,0d2h,0d3h,0d4h,0d5h,0d6h,0d7h,0c2h,0bch,0c7h	; af70  ................
	defb 0ceh,0c3h,0c5h,0c8h,0cah,0c4h,0c6h,0c9h,0cbh,0bch,001h,001h,0c7h,0c5h,049h,049h	; af80  ..............II
	defb 0c8h,0c6h,053h,053h,0c9h,001h,001h,001h,001h,049h,049h,049h,04ah,053h,053h,053h	; af90  ..SS.....IIIJSSS
	defb 054h,000h,065h,000h,036h,055h,001h,002h,065h,001h,001h,075h,001h,002h,065h,002h	; afa0  T.e.6U..e..u..e.
	defb 035h,055h,001h,002h,065h,002h,002h,075h,001h,002h,00ah,000h,006h,00fh,001h,002h	; afb0  5U..e..u........
	defb 00ah,001h,018h,01fh,001h,002h,00ah,002h,02ah,038h,001h,002h,00ah,003h,012h,039h	; afc0  ........*8.....9
	defb 001h,002h,00ah,004h,00ch,029h,001h,002h,00ah,005h,032h,01ch,001h,002h,00ah,006h	; afd0  .....)....2.....
	defb 032h,00eh,001h,002h,00ah,007h,044h,029h,001h,002h,00ah,008h,04ah,009h,001h,002h	; afe0  2.....D)....J...
	defb 00ah,009h,056h,009h,001h,002h,00ah,00ah,050h,028h,001h,002h,00ah,00bh,068h,02bh	; aff0  ..V.....P(....h+
	defb 001h,002h,0ffh,009h,0b0h,026h,0b0h,04fh,0b0h,011h,0b0h,018h,0b0h,041h,0b0h,066h	; b000  .....&.O.....A.f
	defb 0b0h	; b010

; ======================================================================
; CODIGO 0xb011..0xb026  (21 bytes)
; ======================================================================


L_B011:
	ld c,c			;b011
	ld (hl),d			;b012
	nop			;b013
	ld bc,0ff02h		;b014
	nop			;b017
L_B018:
	ld a,004h		;b018
	call L_B0EB		;b01a
	ld hl,L_B011		;b01d
	call 0022ah		;b020   ; -> motor L_022A
	jp L_B0D7		;b023

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb026..0xb041  (27 bytes)
DATA_B026:
	defb 000h,08dh,083h,003h,002h,084h,004h,004h,082h,002h,011h,08eh,084h,080h,084h,080h	; b026  ................
	defb 084h,080h,00ch,074h,00ah,001h,000h,001h,004h,001h,0ffh	; b036  ...t.......

; ======================================================================
; CODIGO 0xb041..0xb04f  (14 bytes)
; ======================================================================


L_B041:
	ld a,(0c092h)		;b041
	cp 00ch		;b044
	ret nc			;b046
	ld (0c26dh),a		;b047
	ld a,002h		;b04a
	jp L_B0D9		;b04c

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb04f..0xb066  (23 bytes)
DATA_B04F:
	defb 000h,087h,080h,086h,080h,000h,001h,00ch,097h,000h,00fh,00bh,003h,000h,002h,00ch	; b04f  ................
	defb 098h,085h,080h,000h,001h,088h,0ffh	; b05f

; ======================================================================
; CODIGO 0xb066..0xb077  (17 bytes)
; ======================================================================


L_B066:
	ld a,(0c26dh)		;b066
	add a,a			;b069
	add a,a			;b06a
	add a,a			;b06b
	ld e,a			;b06c
	ld d,000h		;b06d
	ld hl,0b077h		;b06f
	add hl,de			;b072
	call 00218h		;b073   ; -> motor L_0218
	ret			;b076

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb077..0xb0d7  (96 bytes)
DATA_B077:
	defb 0ffh,0ffh,030h,004h,001h,002h,0ffh,0ffh,0ffh,0ffh,042h,014h,001h,002h,0ffh,0ffh	; b077  ..0.......B.....
	defb 0ffh,0ffh,054h,02ch,001h,002h,0ffh,0ffh,0ffh,0ffh,03ch,02dh,001h,002h,0ffh,0ffh	; b087  ..T,......<-....
	defb 0ffh,0ffh,036h,01dh,001h,002h,0ffh,0ffh,0ffh,0ffh,030h,04dh,002h,002h,0ffh,0ffh	; b097  ..6.......0M....
	defb 0ffh,0ffh,030h,03eh,002h,002h,0ffh,0ffh,0ffh,0ffh,042h,058h,002h,002h,0ffh,0ffh	; b0a7  ..0>......BX....
	defb 0ffh,0ffh,048h,039h,002h,002h,0ffh,0ffh,0ffh,0ffh,054h,039h,002h,002h,0ffh,0ffh	; b0b7  ..H9......T9....
	defb 0ffh,0ffh,04eh,058h,002h,002h,0ffh,0ffh,0ffh,0ffh,066h,05bh,002h,002h,0ffh,0ffh	; b0c7  ..NX......f[....

; ======================================================================
; CODIGO 0xb0d7..0xb141  (106 bytes)
; ======================================================================


L_B0D7:
	ld a,0ffh		;b0d7
L_B0D9:
	ld ix,0c500h		;b0d9
	ld (ix+002h),a		;b0dd
	xor a			;b0e0
	ld (ix+003h),a		;b0e1
	ld (ix+00eh),a		;b0e4
	ld (ix+005h),a		;b0e7
	ret			;b0ea
L_B0EB:
	push af			;b0eb
	call 08027h		;b0ec   ; -> partida L_8027
	pop bc			;b0ef
	ret c			;b0f0
	ld a,b			;b0f1
	ld (ix+000h),000h		;b0f2
	ld hl,0c337h		;b0f6
	inc (hl)			;b0f9
	jr L_B0EB		;b0fa
L_B0FC:
	call L_B1C6		;b0fc
	inc bc			;b0ff
	or c			;b100
	ld a,a			;b101
	or c			;b102
	ld a,(ix+000h)		;b103
	cp 007h		;b106
	ret z			;b108
	call L_B149		;b109
	ret nc			;b10c
	push af			;b10d
	push ix		;b10e
	pop hl			;b110
	ld de,0d6c0h		;b111
	ld bc,00020h		;b114
	ldir		;b117
	pop af			;b119
	ld ix,0d6c0h		;b11a
	add a,a			;b11e
	dec a			;b11f
	ld b,a			;b120
	sub (ix+00ah)		;b121
	neg		;b124
	ld (ix+00ah),a		;b126
	ld a,b			;b129
	sub (ix+008h)		;b12a
	neg		;b12d
	ld (ix+008h),a		;b12f
	ld a,(ix+00fh)		;b132
	ld hl,0b141h		;b135
	call L_B1B0		;b138
	ld a,(hl)			;b13b
	ld (ix+00fh),a		;b13c
	scf			;b13f
	ret			;b140

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb141..0xb149  (8 bytes)
DATA_B141:
	defb 007h,006h,003h,002h,005h,004h,001h,000h	; b141  ........

; ======================================================================
; CODIGO 0xb149..0xb17f  (54 bytes)
; ======================================================================


L_B149:
	call L_B1A0		;b149
	ld l,(ix+008h)		;b14c
	ld h,(ix+009h)		;b14f
	ld a,c			;b152
	dec a			;b153
	add a,l			;b154
	ld l,a			;b155
L_B156:
	push hl			;b156
	push bc			;b157
	call L_B163		;b158
	ld a,c			;b15b
	pop bc			;b15c
	pop hl			;b15d
	ret c			;b15e
	inc h			;b15f
	djnz L_B156		;b160
	ret			;b162
L_B163:
	ld bc,00600h		;b163
L_B166:
	ld a,(0c332h)		;b166
	cp l			;b169
	ret z			;b16a
	push bc			;b16b
	push hl			;b16c
	call L_B1B5		;b16d
	ld hl,(0c1cdh)		;b170
	call L_B198		;b173
	pop hl			;b176
	pop bc			;b177
	ret c			;b178
	inc c			;b179
	dec l			;b17a
	djnz L_B166		;b17b
	and a			;b17d
	ret			;b17e

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb17f..0xb198  (25 bytes)
DATA_B17F:
	defb 0ebh,0cdh,08ah,0b1h,02ah,0cbh,0c1h,0cdh,098h,0b1h,0c9h,07dh,0ddh,086h,008h,06fh	; b17f  ....*......}...o
	defb 07ch,0ddh,086h,009h,067h,0cdh,0b5h,0b1h,0c9h	; b18f  |...g....

; ======================================================================
; CODIGO 0xb198..0xb1d0  (56 bytes)
; ======================================================================


L_B198:
	cp l			;b198
	ccf			;b199
	ret nc			;b19a
	cp h			;b19b
	ret c			;b19c
	ret nz			;b19d
	scf			;b19e
	ret			;b19f
L_B1A0:
	ld a,(ix+016h)		;b1a0
	ld b,a			;b1a3
	and 00fh		;b1a4
	ld c,a			;b1a6
	ld a,b			;b1a7
	and 0f0h		;b1a8
	rrca			;b1aa
	rrca			;b1ab
	rrca			;b1ac
	rrca			;b1ad
	ld b,a			;b1ae
	ret			;b1af
L_B1B0:
	add a,l			;b1b0
	ld l,a			;b1b1
	ret nc			;b1b2
	inc h			;b1b3
	ret			;b1b4
L_B1B5:
	ld a,h			;b1b5
	ld h,l			;b1b6
	ld l,000h		;b1b7
	srl h		;b1b9
	rr l		;b1bb
	call L_B1B0		;b1bd
	ld a,h			;b1c0
	add a,040h		;b1c1
	ld h,a			;b1c3
	ld a,(hl)			;b1c4
	ret			;b1c5
L_B1C6:
	pop hl			;b1c6
	add a,a			;b1c7
	call L_B1B0		;b1c8
	ld a,(hl)			;b1cb
	inc hl			;b1cc
	ld h,(hl)			;b1cd
	ld l,a			;b1ce
	jp (hl)			;b1cf

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb1d0..0xb600  (1072 bytes)
DATA_B1D0:
	defb 001h,001h,001h,001h,001h,000h,002h,005h,001h,002h,002h,005h,001h,000h,003h,005h	; b1d0  ................
	defb 001h,002h,003h,003h,005h,002h,001h,000h,004h,005h,001h,002h,003h,004h,004h,005h	; b1e0  ................
	defb 003h,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b200  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b210  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b220  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b230  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b240  ................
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
	defb 002h,049h,071h,004h,048h,04ch,06fh,075h,049h,071h,03bh,000h,000h,03ch,01ch,003h	; b400  .Iq.HLouIq...<..
	defb 034h,048h,010h,024h,03ch,01ch,038h,000h,000h,048h,010h,005h,040h,050h,00ch,020h	; b410  4H.$<.8..H..@P.
	defb 048h,010h,039h,000h,000h,05ah,014h,003h,050h,060h,00ch,028h,05ah,014h,038h,000h	; b420  H.9..Z..P`.(Z.8.
	defb 000h,066h,032h,005h,058h,06ah,02ch,038h,066h,032h,039h,000h,000h,066h,009h,003h	; b430  .f2.Xj,8f29..f..
	defb 058h,06ah,000h,018h,066h,009h,038h,000h,002h,05ah,042h,002h,057h,068h,03ch,04ch	; b440  Xj..f.8..ZB.Wh<L
	defb 05ah,042h,023h,000h,000h,053h,050h,003h,04ch,05ah,044h,054h,053h,050h,038h,000h	; b450  ZB#..SP.LZDTSP8.
	defb 000h,04eh,046h,005h,044h,054h,040h,054h,04eh,046h,039h,000h,000h,042h,04ah,005h	; b460  .NF.DT@TNF9..BJ.
	defb 038h,04ch,040h,058h,042h,04ah,039h,000h,000h,034h,05ch,003h,02ch,03ah,055h,060h	; b470  8L@XBJ9..4\.,:U`
	defb 034h,05ch,038h,000h,000h,00fh,054h,001h,00ah,014h,050h,05ch,00fh,054h,022h,000h	; b480  4\8...T...P\.T".
	defb 000h,010h,059h,002h,00bh,018h,056h,060h,010h,059h,023h,000h,000h,014h,055h,002h	; b490  ..Y...V`.Y#...U.
	defb 00fh,01ah,050h,060h,014h,055h,023h,000h,000h,01bh,054h,001h,017h,020h,050h,05ch	; b4a0  ..P`.U#...T.. P\
	defb 01bh,054h,022h,000h,000h,01ch,05ah,001h,017h,020h,054h,060h,01ch,05ah,022h,000h	; b4b0  .T"...Z.. T`.Z".
	defb 000h,01ch,064h,002h,017h,020h,05fh,078h,01ch,064h,023h,000h,000h,01ch,074h,001h	; b4c0  ..d.. _x.d#...t.
	defb 017h,020h,064h,080h,01ch,074h,022h,000h,000h,015h,069h,001h,011h,018h,060h,070h	; b4d0  . d..t"...i...`p
	defb 015h,069h,022h,000h,000h,015h,074h,002h,011h,018h,068h,078h,015h,074h,023h,000h	; b4e0  .i"...t...hx.t#.
	defb 000h,015h,07ch,002h,011h,018h,070h,080h,015h,07ch,023h,000h,000h,00eh,068h,001h	; b4f0  ..|...p..|#...h.
	defb 006h,012h,060h,070h,00eh,068h,022h,000h,000h,00bh,073h,002h,006h,012h,068h,078h	; b500  ..`p.h"...s...hx
	defb 00bh,073h,023h,000h,000h,00dh,07ch,001h,006h,012h,070h,080h,00dh,07ch,022h,000h	; b510  .s#...|...p..|".
	defb 000h,004h,06ch,002h,000h,008h,060h,072h,004h,06ch,023h,000h,000h,030h,07ah,002h	; b520  ..l...`r.l#..0z.
	defb 028h,038h,078h,080h,030h,07ah,023h,000h,000h,036h,07ch,001h,032h,040h,078h,080h	; b530  (8x.0z#..6|.2@x.
	defb 036h,07ch,022h,000h,000h,03ch,06fh,002h,038h,040h,060h,07ch,03ch,06fh,023h,000h	; b540  6|"..<o.8@`|<o#.
	defb 000h,036h,072h,001h,030h,03ch,06ch,078h,036h,072h,022h,000h,000h,035h,068h,001h	; b550  .6r.0<lx6r"..5h.
	defb 030h,03ch,060h,070h,035h,068h,022h,000h,000h,02ah,06bh,002h,020h,030h,067h,070h	; b560  0<`p5h"..*k. 0gp
	defb 02ah,06bh,023h,000h,000h,02bh,063h,002h,024h,030h,060h,068h,02bh,063h,023h,000h	; b570  *k#..+c.$0`h+c#.
	defb 000h,02fh,064h,001h,02ch,034h,060h,068h,02fh,064h,022h,000h,000h,059h,071h,003h	; b580  ./d.,4`h/d"..Yq.
	defb 052h,060h,06ch,07ah,059h,071h,038h,000h,000h,05ah,06ah,005h,052h,060h,060h,070h	; b590  R`lzYq8..Zj.R``p
	defb 05ah,06ah,039h,000h,000h,04ah,07bh,005h,046h,050h,078h,080h,04ah,07bh,039h,000h	; b5a0  Zj9..J{.FPx.J{9.
	defb 000h,04fh,064h,003h,04ch,052h,061h,06ch,04fh,064h,038h,000h,0ffh,000h,000h,000h	; b5b0  .Od.LRalOd8.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5f0  ................
