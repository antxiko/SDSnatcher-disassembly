; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d3_66 (se ejecuta en 0xAE00)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0ae00


; ----------------------------------------------------------------------
; DATOS sin identificar  0xae00..0xb296  (1174 bytes)
DATA_AE00:
	defb 03bh,0aeh,000h,0b4h,0a6h,0b1h,0bfh,0aeh,0bah,0afh,0a7h,0b1h,06eh,0b2h,0c7h,0b3h	; ae00  ............n...
	defb 0a5h,0b3h,07dh,0aeh,0d0h,0b3h,06dh,0aeh,00eh,021h,046h,000h,014h,08fh,031h,04dh	; ae10  ..}...m..!F...1M
	defb 000h,015h,010h,021h,046h,000h,016h,011h,010h,01ah,000h,057h,00fh,031h,04dh,000h	; ae20  ...!F......W.1M.
	defb 015h,01bh,031h,04dh,000h,015h,01ch,010h,01ah,000h,057h,004h,0ffh,041h,0ffh,020h	; ae30  ..1M......W..A.
	defb 004h,0ffh,040h,025h,058h,000h,0ffh,040h,057h,080h,004h,03fh,052h,0ffh,01eh,000h	; ae40  ..@%X..@W..?R...
	defb 03fh,05eh,01fh,080h,002h,05dh,074h,01fh,080h,003h,053h,066h,0ffh,01eh,000h,065h	; ae50  ?^...]t...Sf...e
	defb 078h,0ffh,01eh,001h,0ffh,040h,014h,032h,006h,053h,066h,0ffh,01eh,022h,002h,006h	; ae60  x....@.2.Sf.."..
	defb 003h,050h,004h,030h,002h,022h,002h,007h,003h,070h,004h,050h,001h,022h,020h,000h	; ae70  .P.0."...p.P." .
	defb 004h,022h,000h,022h,040h,000h,004h,022h,000h,022h,060h,000h,006h,082h,000h,022h	; ae80  ."."@.."."`...."
	defb 080h,000h,006h,082h,000h,022h,060h,000h,006h,081h,000h,032h,080h,000h,006h,001h	; ae90  ....."`....2....
	defb 001h,022h,0b0h,000h,004h,022h,000h,022h,0a0h,000h,002h,000h,010h,022h,080h,000h	; aea0  ."..."."....."..
	defb 006h,081h,000h,022h,000h,000h,002h,000h,000h,022h,020h,000h,006h,022h,000h,003h	; aeb0  ..."....." .."..
	defb 013h,000h,003h,001h,002h,000h,002h,000h,000h,002h,0ffh,005h,025h,002h,001h,008h	; aec0  ............%...
	defb 003h,0ffh,0ffh,001h,0ffh,005h,026h,002h,001h,001h,001h,0ffh,0ffh,008h,0ffh,03fh	; aed0  ......&........?
	defb 040h,001h,002h,001h,000h,0ffh,0ffh,005h,0ffh,028h,057h,002h,001h,001h,003h,0ffh	; aee0  @........(W.....
	defb 0ffh,004h,0ffh,028h,058h,002h,001h,002h,001h,0ffh,0ffh,009h,0ffh,03fh,076h,001h	; aef0  ...(X........?v.
	defb 002h,002h,000h,0ffh,0ffh,00ah,0ffh,03fh,07ch,001h,002h,002h,000h,0ffh,0ffh,003h	; af00  .......?|.......
	defb 0ffh,042h,040h,001h,002h,004h,002h,0ffh,0ffh,006h,0ffh,040h,076h,001h,002h,004h	; af10  .B@........@v...
	defb 002h,0ffh,0ffh,007h,0ffh,042h,07ch,001h,002h,004h,002h,0ffh,0ffh,00dh,0ffh,05dh	; af20  .....B|........]
	defb 023h,001h,002h,004h,000h,0ffh,0ffh,00eh,0ffh,05dh,06fh,001h,002h,004h,000h,0ffh	; af30  #........]o.....
	defb 0ffh,00bh,0ffh,05eh,023h,001h,002h,005h,002h,0ffh,0ffh,00ch,0ffh,05eh,06fh,001h	; af40  ...^#........^o.
	defb 002h,005h,002h,0ffh,0ffh,010h,0ffh,054h,02eh,001h,002h,004h,002h,04ch,020h,00fh	; af50  .......T.....L .
	defb 0ffh,065h,00eh,001h,002h,006h,000h,054h,000h,012h,0ffh,01ch,068h,001h,002h,002h	; af60  .e.....T....h...
	defb 002h,014h,058h,011h,0ffh,077h,00eh,001h,002h,007h,000h,0ffh,0ffh,014h,0ffh,040h	; af70  ..X..w.........@
	defb 018h,001h,002h,000h,000h,0ffh,0ffh,013h,0ffh,042h,018h,001h,002h,003h,002h,040h	; af80  .........B.....@
	defb 000h,016h,0ffh,068h,006h,001h,002h,007h,002h,066h,000h,015h,0ffh,007h,05fh,001h	; af90  ...h.....f...._.
	defb 002h,002h,000h,000h,058h,018h,0ffh,03ch,01fh,002h,001h,000h,003h,0ffh,0ffh,017h	; afa0  ....X..<........
	defb 0ffh,03ch,020h,002h,001h,008h,001h,0ffh,0ffh,0ffh,00ah,009h,0d1h,0b3h,086h,0b0h	; afb0  .< .............
	defb 00ah,009h,0d4h,0b3h,086h,0b0h,01ah,009h,0d1h,0b3h,086h,0b0h,01ah,009h,0d4h,0b3h	; afc0  ................
	defb 086h,0b0h,01dh,00dh,0d1h,0b3h,086h,0b0h,01dh,00dh,0d4h,0b3h,086h,0b0h,05ah,01ch	; afd0  ..............Z.
	defb 0d1h,0b3h,090h,0b0h,05ah,01ch,0d4h,0b3h,090h,0b0h,05ch,01ch,0d1h,0b3h,090h,0b0h	; afe0  ....Z.....\.....
	defb 05ch,01ch,0d4h,0b3h,090h,0b0h,024h,002h,0d7h,0b3h,0c9h,0b0h,024h,002h,0dbh,0b3h	; aff0  \.....$.....$...
	defb 0c9h,0b0h,01eh,039h,0d7h,0b3h,09ah,0b0h,01eh,039h,0dbh,0b3h,09ah,0b0h,018h,03fh	; b000  ...9.....9.....?
	defb 0d7h,0b3h,03eh,0b1h,018h,03fh,0dbh,0b3h,03eh,0b1h,00eh,064h,0d7h,0b3h,098h,0b1h	; b010  ..>..?..>..d....
	defb 00eh,064h,0dbh,0b3h,098h,0b1h,006h,066h,0d7h,0b3h,020h,0b1h,006h,066h,0dbh,0b3h	; b020  .d.....f.. ..f..
	defb 020h,0b1h,00eh,076h,0d7h,0b3h,0f8h,0b0h,00eh,076h,0dbh,0b3h,0f8h,0b0h,040h,03eh	; b030   ..v.....v....@>
	defb 0d7h,0b3h,058h,0b1h,040h,03eh,0dbh,0b3h,058h,0b1h,02eh,051h,0d7h,0b3h,006h,0b1h	; b040  ..X.@>..X..Q....
	defb 02eh,051h,0dbh,0b3h,006h,0b1h,05fh,006h,0d7h,0b3h,0f8h,0b0h,05fh,006h,0dbh,0b3h	; b050  .Q...._....._...
	defb 0f8h,0b0h,068h,019h,0d7h,0b3h,006h,0b1h,068h,019h,0dbh,0b3h,006h,0b1h,07ch,03eh	; b060  ..h.....h.....|>
	defb 0d7h,0b3h,078h,0b1h,07ch,03eh,0dbh,0b3h,078h,0b1h,00eh,068h,0d4h,0b3h,034h,0b1h	; b070  ..x.|>..x..h..4.
	defb 00eh,068h,0d1h,0b3h,034h,0b1h,002h,002h,00eh,00fh,088h,089h,00ch,00dh,086h,087h	; b080  .h..4...........
	defb 002h,002h,052h,053h,088h,089h,050h,051h,086h,087h,005h,003h,041h,0edh,0edh,041h	; b090  ..RS..PQ....A..A
	defb 0eeh,0eeh,041h,0efh,0efh,037h,0f0h,0f0h,036h,0f1h,0f1h,041h,0edh,0edh,041h,0eeh	; b0a0  ..A..7..6..A..A.
	defb 0eeh,041h,04eh,04eh,04ch,04dh,04dh,035h,0f1h,0f1h,041h,050h,050h,041h,04fh,04fh	; b0b0  .ANNLMM5..APPAOO
	defb 042h,04fh,04fh,034h,040h,040h,035h,013h,013h,005h,003h,07fh,0edh,0edh,041h,0eeh	; b0c0  BOO4@@5.......A.
	defb 0eeh,041h,0efh,0efh,037h,0f0h,0f0h,036h,0f1h,0f1h,07fh,0edh,0edh,041h,0eeh,0eeh	; b0d0  .A..7..6.....A..
	defb 041h,04eh,04eh,04ch,04dh,04dh,035h,0f1h,0f1h,07fh,050h,050h,041h,04fh,04fh,042h	; b0e0  ANNLMM5...PPAOOB
	defb 04fh,04fh,034h,040h,040h,035h,013h,013h,002h,002h,01fh,020h,068h,069h,020h,040h	; b0f0  OO4@@5..... hi @
	defb 069h,041h,040h,040h,040h,041h,004h,002h,01fh,020h,068h,069h,06ah,06bh,06ch,06dh	; b100  iA@@@A... hijklm
	defb 020h,040h,069h,040h,06bh,041h,06dh,042h,040h,040h,040h,040h,040h,041h,040h,042h	; b110   @i@kAmB@@@@@A@B
	defb 003h,002h,04ah,04bh,04ch,04dh,04eh,04fh,04bh,02ah,04dh,02ah,04fh,029h,02ah,02ah	; b120  ..JKLMNOK*M*O)**
	defb 041h,02ah,041h,029h,002h,002h,0a2h,0a3h,0a4h,0a5h,0a9h,0aah,0abh,0ach,004h,002h	; b130  A*A)............
	defb 003h,004h,06ch,06dh,053h,054h,051h,052h,014h,041h,06dh,040h,054h,041h,052h,042h	; b140  ..lmSTQR.Am@TARB
	defb 040h,041h,040h,040h,040h,041h,040h,042h,005h,002h,02bh,02ch,06ch,06dh,068h,069h	; b150  @A@@@A@B..+,lmhi
	defb 06ah,06bh,06ch,06dh,02ch,044h,06dh,03fh,069h,040h,06bh,041h,06dh,042h,044h,044h	; b160  jklm,Dm?i@kAmBDD
	defb 044h,03fh,040h,040h,040h,041h,040h,042h,005h,002h,01fh,020h,068h,069h,068h,069h	; b170  D?@@@A@B... hihi
	defb 06ah,06bh,06ch,06dh,020h,040h,069h,041h,069h,040h,06bh,041h,06dh,042h,040h,040h	; b180  jklm @iAi@kAmB@@
	defb 040h,041h,040h,040h,040h,041h,040h,042h,002h,002h,00ah,00bh,0c1h,0c2h,013h,00ah	; b190  @A@@@A@B........
	defb 014h,0c1h,013h,013h,013h,014h,000h,043h,000h,00bh,00ah,001h,002h,043h,001h,00bh	; b1a0  .......C.....C..
	defb 01ah,001h,002h,043h,002h,00fh,01dh,001h,002h,043h,003h,01eh,05ah,001h,002h,043h	; b1b0  ...C.....C..Z..C
	defb 004h,01eh,05ch,001h,002h,06ch,000h,03ch,01dh,002h,002h,06ch,001h,03ch,021h,002h	; b1c0  ..\..l.<...l.<!.
	defb 002h,06ch,002h,005h,023h,002h,002h,06ch,003h,005h,027h,002h,002h,06ch,004h,03fh	; b1d0  .l..#..l..'..l.?
	defb 018h,001h,002h,06ch,005h,043h,018h,001h,002h,06ch,006h,043h,040h,001h,002h,06ch	; b1e0  ...l.C...l.C@..l
	defb 007h,03eh,040h,001h,002h,06ch,008h,055h,02eh,001h,002h,06ch,009h,064h,00eh,001h	; b1f0  .>@..l.U...l.d..
	defb 002h,06ch,00ah,01dh,068h,001h,002h,06ch,00bh,076h,00eh,001h,002h,06ch,00ch,069h	; b200  .l..h..l.v...l.i
	defb 006h,001h,002h,06ch,00dh,006h,05fh,001h,002h,06ch,00eh,03eh,07ch,001h,002h,06ch	; b210  ...l.._..l.>|..l
	defb 00fh,043h,07ch,001h,002h,06dh,003h,028h,055h,002h,002h,06dh,003h,028h,059h,002h	; b220  .C|..m.(U..m.(Y.
	defb 002h,06dh,003h,05ch,06fh,001h,002h,06dh,003h,05fh,06fh,001h,002h,06dh,003h,05ch	; b230  .m.\o..m._o..m.\
	defb 023h,001h,002h,06dh,003h,05fh,023h,001h,002h,06dh,000h,031h,075h,001h,002h,06dh	; b240  #..m._#..m.1u..m
	defb 001h,04bh,057h,001h,002h,06bh,000h,060h,00eh,001h,002h,06ah,000h,01eh,06ah,001h	; b250  .KW..k.`...j..j.
	defb 002h,06ah,001h,073h,00dh,001h,002h,06ah,002h,06bh,00eh,001h,002h,0ffh,084h,0b2h	; b260  .j.s...j.k......
	defb 0b8h,0b2h,0eah,0b2h,001h,0b3h,00ch,0b3h,0e5h,0b2h,043h,0b3h,050h,0b3h,07ch,0b3h	; b270  ..........C.P.|.
	defb 074h,0b3h,0a8h,0b2h,0abh,0b2h,0bbh,0b2h,062h,0b3h,097h,0b2h,096h,0b2h,096h,0b2h	; b280  t.......b.......
	defb 096h,0b2h,096h,0b2h,023h,0b3h	; b290

; ======================================================================
; CODIGO 0xb296..0xb2a0  (10 bytes)
; ======================================================================


L_B296:
	ret			;b296
L_B297:
	ld hl,0b2a0h		;b297
	call 00218h		;b29a   ; -> motor L_0218
	jp L_B3A5		;b29d

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb2a0..0xb2ab  (11 bytes)
DATA_B2A0:
	defb 0ffh,0ffh,061h,00eh,009h,000h,0ffh,0ffh,000h,080h,0feh	; b2a0  ..a........

; ======================================================================
; CODIGO 0xb2ab..0xb2b1  (6 bytes)
; ======================================================================


L_B2AB:
	ld hl,0b2b1h		;b2ab
	jp 0022ah		;b2ae   ; -> motor L_022A

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb2b1..0xb2bb  (10 bytes)
DATA_B2B1:
	defb 01ch,06ah,007h,001h,003h,0ffh,000h,000h,080h,0fdh	; b2b1  .j........

; ======================================================================
; CODIGO 0xb2bb..0xb2d7  (28 bytes)
; ======================================================================


L_B2BB:
	ld a,007h		;b2bb
	call 08027h		;b2bd   ; -> partida L_8027
	ret c			;b2c0
	ld a,005h		;b2c1
	call L_B3AB		;b2c3
	ld hl,0b2deh		;b2c6
	call 0022ah		;b2c9   ; -> motor L_022A
	ld a,003h		;b2cc
	call L_B3A7		;b2ce
	ld hl,0b2d7h		;b2d1
	jp 0022ah		;b2d4   ; -> motor L_022A

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb2d7..0xb323  (76 bytes)
DATA_B2D7:
	defb 01dh,06ah,009h,004h,002h,0ffh,000h,01ch,06ah,001h,002h,002h,0ffh,000h,001h,080h	; b2d7  .j......j.......
	defb 000h,00ah,0ffh,001h,086h,080h,000h,009h,085h,000h,001h,082h,000h,003h,002h,001h	; b2e7  ................
	defb 084h,004h,002h,086h,080h,00ch,074h,00ah,01eh,0ffh,001h,084h,086h,000h,01bh,00ah	; b2f7  ......t.........
	defb 015h,00bh,008h,080h,0ffh,001h,086h,084h,085h,080h,082h,000h,002h,002h,001h,084h	; b307  ................
	defb 000h,002h,084h,00ch,074h,00ah,01dh,000h,001h,004h,002h,0ffh	; b317  ....t.......

; ======================================================================
; CODIGO 0xb323..0xb334  (17 bytes)
; ======================================================================


L_B323:
	ld hl,0b33bh		;b323
	call 00218h		;b326   ; -> motor L_0218
	ld a,006h		;b329
	call L_B3A7		;b32b
	ld hl,0b334h		;b32e
	jp 0022ah		;b331   ; -> motor L_022A

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb334..0xb362  (46 bytes)
DATA_B334:
	defb 076h,00eh,001h,007h,002h,0ffh,000h,0ffh,0ffh,077h,00eh,007h,000h,0ffh,0ffh,001h	; b334  v........w......
	defb 085h,084h,080h,084h,084h,082h,082h,084h,000h,007h,084h,0ffh,001h,086h,084h,000h	; b344  ................
	defb 002h,085h,080h,084h,00ch,074h,00ah,016h,084h,083h,083h,084h,084h,0feh	; b354  .....t........

; ======================================================================
; CODIGO 0xb362..0xb374  (18 bytes)
; ======================================================================


L_B362:
	ld hl,0b396h		;b362
	call 00218h		;b365   ; -> motor L_0218
	ld a,009h		;b368
	call L_B3A7		;b36a
	ld hl,0b39eh		;b36d
	call 0022ah		;b370   ; -> motor L_022A
	ret			;b373

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb374..0xb3a5  (49 bytes)
DATA_B374:
	defb 001h,084h,000h,002h,080h,081h,080h,0fdh,001h,084h,000h,002h,081h,081h,082h,082h	; b374  ................
	defb 081h,081h,080h,00ch,074h,00ah,015h,080h,001h,001h,086h,080h,00ch,074h,00ah,016h	; b384  ....t........t..
	defb 08eh,0ffh,0ffh,0ffh,074h,00dh,007h,000h,066h,000h,073h,00fh,001h,008h,002h,0ffh	; b394  ....t...f.s.....
	defb 000h	; b3a4

; ======================================================================
; CODIGO 0xb3a5..0xb3b9  (20 bytes)
; ======================================================================


L_B3A5:
	ld a,0feh		;b3a5
L_B3A7:
	ld ix,0c500h		;b3a7
L_B3AB:
	ld (ix+002h),a		;b3ab
	xor a			;b3ae
	ld (ix+003h),a		;b3af
	ld (ix+00eh),a		;b3b2
	ld (ix+005h),a		;b3b5
	ret			;b3b8

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb3b9..0xb3d0  (23 bytes)
DATA_B3B9:
	defb 032h,01dh,0c2h,03eh,0ffh,032h,01ch,0c2h,03eh,001h,032h,0a1h,0c1h,0c9h,000h,040h	; b3b9  2..>.2..>.2....@
	defb 000h,020h,000h,040h,020h,026h,0ffh	; b3c9

; ======================================================================
; CODIGO 0xb3d0..0xb3d1  (1 bytes)
; ======================================================================


L_B3D0:
	ret			;b3d0

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb3d1..0xb800  (1071 bytes)
DATA_B3D1:
	defb 001h,001h,001h,001h,001h,000h,002h,005h,001h,002h,002h,005h,001h,000h,003h,005h	; b3d1  ................
	defb 001h,002h,003h,003h,005h,002h,001h,000h,004h,005h,001h,002h,003h,004h,004h,005h	; b3e1  ................
	defb 003h,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3f1  ................
	defb 01eh,021h,005h,007h,038h,020h,026h,01eh,022h,027h,000h,000h,043h,007h,00ah,040h	; b401  .!..8 &."'..C..@
	defb 052h,000h,016h,043h,007h,03eh,000h,000h,05ah,00eh,000h,0ffh,080h,0ffh,080h,00ah	; b411  R..C.>..Z.......
	defb 002h,0ffh,0ffh,000h,006h,01ch,006h,000h,00ah,019h,020h,000h,000h,069h,000h,000h	; b421  .......... ..i..
	defb 010h,011h,006h,00ah,018h,00dh,015h,000h,000h,069h,001h,000h,024h,010h,006h,020h	; b431  .........i..$..
	defb 02ah,009h,01ch,000h,000h,069h,002h,000h,02ch,00fh,006h,028h,030h,005h,015h,000h	; b441  *....i..,..(0...
	defb 000h,069h,003h,000h,035h,011h,006h,030h,03ch,00ch,015h,000h,000h,069h,004h,000h	; b451  .i..5..0<....i..
	defb 046h,002h,00ah,040h,052h,000h,016h,046h,002h,03dh,000h,000h,04bh,003h,00ah,040h	; b461  F..@R..F.=..K..@
	defb 052h,000h,016h,04bh,003h,03dh,000h,000h,04dh,005h,00ah,040h,052h,000h,016h,04dh	; b471  R..K.=..M..@R..M
	defb 005h,03dh,000h,000h,04eh,00bh,00ah,040h,052h,000h,016h,04eh,00bh,03dh,000h,000h	; b481  .=..N..@R..N.=..
	defb 04bh,011h,00ah,040h,052h,000h,016h,04bh,011h,03dh,000h,000h,04ah,013h,00ah,040h	; b491  K..@R..K.=..J..@
	defb 052h,000h,016h,04ah,013h,03dh,000h,000h,046h,013h,00ah,040h,052h,000h,016h,046h	; b4a1  R..J.=..F..@R..F
	defb 013h,03dh,000h,000h,043h,00ch,00ah,040h,052h,000h,016h,043h,00ch,03dh,000h,000h	; b4b1  .=..C..@R..C.=..
	defb 005h,033h,004h,002h,00ch,029h,040h,005h,033h,026h,000h,000h,005h,044h,004h,002h	; b4c1  .3...)@.3&...D..
	defb 00ch,038h,04ch,005h,044h,026h,000h,000h,008h,054h,004h,003h,010h,04ch,058h,008h	; b4d1  .8L.D&...T...LX.
	defb 054h,026h,000h,000h,010h,02eh,004h,007h,018h,02ch,032h,010h,02eh,026h,000h,000h	; b4e1  T&.......,2..&..
	defb 01ch,02dh,004h,012h,022h,02ch,032h,01ch,02dh,026h,000h,000h,022h,032h,004h,01ch	; b4f1  .-..",2.-&.."2..
	defb 028h,02ch,032h,022h,032h,026h,000h,000h,01eh,03bh,004h,014h,024h,038h,048h,01eh	; b501  (,2"2&......$8H.
	defb 03bh,026h,000h,000h,025h,03ch,004h,020h,02ch,038h,040h,025h,03ch,026h,000h,000h	; b511  .&..%<. ,8@%<&..
	defb 02ch,03bh,004h,028h,030h,038h,042h,02ch,03bh,026h,000h,000h,02eh,030h,004h,028h	; b521  ,..(08B,.&...0.(
	defb 032h,028h,03ch,02eh,030h,026h,000h,000h,034h,040h,004h,02dh,03ah,03ch,044h,034h	; b531  2(<.0&..4@.-:<D4
	defb 040h,026h,000h,000h,019h,054h,004h,014h,024h,048h,058h,019h,054h,026h,000h,000h	; b541  @&...T..$HX.T&..
	defb 021h,053h,004h,01ch,028h,050h,058h,021h,053h,026h,000h,000h,02eh,050h,004h,02ah	; b551  !S..(PX!S&...P.*
	defb 034h,04ch,058h,02eh,050h,026h,000h,000h,01ch,07bh,003h,008h,020h,078h,080h,01ch	; b561  4LX.P&...{.. x..
	defb 07bh,041h,000h,002h,026h,07ch,003h,01ch,038h,078h,080h,026h,07ch,041h,000h,000h	; b571  {A..&|..8x.&|A..
	defb 028h,060h,003h,024h,02ch,05bh,078h,028h,060h,041h,000h,000h,032h,066h,003h,02ch	; b581  (`.$,[x(`A..2f.,
	defb 038h,062h,06bh,032h,066h,041h,000h,000h,034h,06bh,003h,02ch,038h,067h,072h,034h	; b591  8bk2fA..4k.,8gr4
	defb 06bh,041h,000h,000h,03ch,066h,003h,038h,040h,062h,06ch,03ch,066h,041h,000h,000h	; b5a1  kA..<f.8@bl<fA..
	defb 04dh,04bh,002h,048h,054h,048h,04fh,04dh,04bh,03fh,000h,000h,053h,04ch,002h,04eh	; b5b1  MK.HTHOMK?..SL.N
	defb 058h,048h,04fh,053h,04ch,03fh,000h,000h,057h,04bh,002h,052h,060h,049h,04fh,057h	; b5c1  XHOSL?..WK.R`IOW
	defb 04bh,03fh,000h,000h,04dh,053h,002h,04bh,054h,04eh,05ch,04dh,053h,03fh,000h,000h	; b5d1  K?..MS.KTN\MS?..
	defb 04eh,059h,002h,04bh,054h,054h,060h,04eh,059h,03fh,000h,000h,04dh,062h,002h,048h	; b5e1  NY.KTT`NY?..Mb.H
	defb 054h,05fh,066h,04dh,062h,03fh,000h,000h,055h,062h,002h,050h,05ch,058h,066h,055h	; b5f1  T_fMb?..Ub.P\XfU
	defb 062h,03fh,000h,000h,055h,052h,002h,053h,05ah,04eh,05ah,055h,052h,03fh,000h,000h	; b601  b?..UR.SZNZUR?..
	defb 04eh,07ch,003h,046h,058h,079h,080h,04eh,07ch,041h,000h,000h,047h,077h,003h,042h	; b611  N|.FXy.N|A..Gw.B
	defb 050h,070h,07ch,047h,077h,041h,000h,000h,052h,076h,003h,04ch,058h,074h,07ch,052h	; b621  Pp|GwA..Rv.LXt|R
	defb 076h,041h,000h,000h,058h,077h,003h,054h,05ch,074h,07eh,058h,077h,041h,000h,000h	; b631  vA..Xw.T\t~XwA..
	defb 052h,06fh,003h,048h,058h,06ch,074h,052h,06fh,041h,000h,000h,057h,070h,003h,050h	; b641  Ro.HXltRoA..Wp.P
	defb 05bh,06ch,074h,057h,070h,041h,000h,000h,04fh,068h,003h,048h,058h,064h,06ch,04fh	; b651  [ltWpA..Oh.HXdlO
	defb 068h,041h,000h,000h,057h,068h,003h,054h,060h,060h,06ch,057h,068h,041h,000h,000h	; b661  hA..Wh.T``lWhA..
	defb 052h,046h,003h,040h,060h,044h,04ch,052h,046h,041h,000h,000h,058h,025h,003h,055h	; b671  RF.@`DLRFA..X%.U
	defb 05bh,020h,038h,058h,025h,041h,000h,000h,058h,040h,003h,050h,060h,03ch,044h,058h	; b681  [ 8X%A..X@.P`<DX
	defb 040h,041h,000h,000h,063h,071h,004h,060h,068h,06ch,078h,063h,071h,026h,000h,000h	; b691  @A..cq.`hlxcq&..
	defb 063h,07ah,004h,060h,06ch,074h,080h,063h,07ah,026h,000h,000h,06ah,074h,004h,067h	; b6a1  cz.`lt.cz&..jt.g
	defb 070h,06ch,07ch,06ah,074h,026h,000h,000h,06ah,068h,004h,065h,070h,060h,070h,06ah	; b6b1  pl|jt&..jh.ep`pj
	defb 068h,026h,000h,000h,063h,060h,004h,05fh,068h,058h,06ch,063h,060h,026h,000h,000h	; b6c1  h&..c`._hXlc`&..
	defb 063h,050h,004h,05fh,068h,048h,05ch,063h,050h,026h,000h,000h,06bh,04dh,004h,068h	; b6d1  cP._hH\cP&..kM.h
	defb 074h,049h,055h,06bh,04dh,026h,000h,000h,06fh,055h,004h,068h,074h,052h,05ch,06fh	; b6e1  tIUkM&..oU.htR\o
	defb 055h,026h,000h,000h,06bh,059h,004h,068h,074h,056h,060h,06bh,059h,026h,000h,000h	; b6f1  U&..kY.htV`kY&..
	defb 06eh,05eh,004h,067h,074h,05ah,064h,06eh,05eh,026h,000h,000h,065h,023h,008h,061h	; b701  n^.gtZdn^&..e#.a
	defb 06ch,020h,028h,065h,023h,040h,000h,000h,06ah,024h,008h,068h,070h,020h,028h,06ah	; b711  l (e#@..j$.hp (j
	defb 024h,040h,000h,000h,06eh,022h,008h,06ch,074h,020h,028h,06eh,022h,040h,000h,000h	; b721  $@..n".lt (n"@..
	defb 070h,02ch,008h,06eh,074h,024h,03ch,070h,02ch,040h,000h,000h,06ah,03ch,008h,067h	; b731  p,.nt$<p,@..j<.g
	defb 070h,030h,042h,06ah,03ch,040h,000h,000h,063h,02bh,008h,060h,068h,028h,038h,063h	; b741  p0Bj<@..c+.`h(8c
	defb 02bh,040h,000h,000h,063h,03eh,008h,060h,068h,034h,044h,063h,03eh,040h,000h,000h	; b751  +@..c>.`h4Dc>@..
	defb 064h,046h,008h,060h,06ch,044h,049h,064h,046h,040h,000h,000h,06ah,046h,008h,068h	; b761  dF.`lDIdF@..jF.h
	defb 074h,044h,049h,06ah,046h,040h,000h,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h	; b771  tDIjF@..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b781  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b791  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7a1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7b1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7c1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7d1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7e1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7f1  ...............
