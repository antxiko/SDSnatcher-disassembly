; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d2_37 (se ejecuta en 0xAE00)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0ae00


; ----------------------------------------------------------------------
; DATOS sin identificar  0xae00..0xb1b5  (949 bytes)
DATA_AE00:
	defb 027h,0aeh,000h,0b4h,099h,0b0h,07fh,0aeh,00ch,0afh,09ah,0b0h,067h,0b1h,07ch,0b3h	; ae00  '...........g.|.
	defb 000h,0b3h,043h,0aeh,0e9h,0b3h,03bh,0aeh,094h,02bh,051h,001h,005h,086h,02bh,051h	; ae10  ..C......+Q...+Q
	defb 001h,007h,08dh,02bh,051h,001h,010h,000h,0ffh,060h,03fh,080h,002h,0ffh,048h,0ffh	; ae20  ...+Q....`?...H.
	defb 040h,002h,047h,078h,0ffh,040h,001h,05fh,078h,050h,080h,022h,002h,001h,004h,007h	; ae30  @.Gx.@._xP."....
	defb 003h,040h,001h,023h,050h,000h,005h,000h,000h,023h,080h,000h,006h,081h,080h,022h	; ae40  .@.#P....#....."
	defb 098h,000h,006h,081h,000h,023h,020h,000h,005h,000h,000h,022h,050h,000h,004h,021h	; ae50  .....# ...."P..!
	defb 000h,023h,070h,000h,006h,081h,000h,023h,050h,000h,006h,081h,000h,023h,080h,000h	; ae60  .#p....#P....#..
	defb 006h,081h,000h,042h,020h,000h,005h,008h,080h,022h,030h,000h,004h,023h,000h,007h	; ae70  ...B ...."0..#..
	defb 00ah,05fh,060h,001h,002h,000h,000h,0ffh,0ffh,00ch,0ffh,006h,07bh,001h,002h,000h	; ae80  ._`.........{...
	defb 000h,000h,0ffh,004h,0ffh,018h,07bh,001h,002h,000h,002h,0ffh,0ffh,008h,0ffh,052h	; ae90  ......{........R
	defb 07bh,001h,002h,000h,002h,0ffh,0ffh,002h,0ffh,008h,038h,001h,002h,001h,000h,000h	; aea0  {.........8.....
	defb 0ffh,00ah,0ffh,00eh,01ah,001h,002h,001h,002h,0ffh,0ffh,009h,0ffh,001h,002h,001h	; aeb0  ................
	defb 002h,001h,002h,000h,000h,00bh,0ffh,036h,039h,001h,002h,001h,002h,0ffh,0ffh,003h	; aec0  .......69.......
	defb 0ffh,046h,03bh,001h,002h,001h,000h,0ffh,0ffh,006h,0ffh,04eh,003h,001h,002h,002h	; aed0  .F.........N....
	defb 000h,048h,0ffh,005h,0ffh,055h,01ah,001h,002h,002h,000h,0ffh,0ffh,007h,0ffh,073h	; aee0  .H...U.........s
	defb 039h,001h,002h,002h,000h,0ffh,0ffh,001h,0ffh,061h,07bh,001h,002h,003h,002h,060h	; aef0  9........a{....`
	defb 0ffh,000h,00ch,068h,054h,001h,002h,003h,002h,0ffh,0ffh,0ffh,052h,067h,0edh,0b3h	; af00  ...hT.......Rg..
	defb 0bfh,0afh,043h,04bh,0edh,0b3h,069h,0b0h,070h,064h,0eah,0b3h,0edh,0afh,070h,064h	; af10  ..CK..i.pd....pd
	defb 0edh,0b3h,0edh,0afh,057h,072h,0eah,0b3h,007h,0b0h,057h,072h,0edh,0b3h,007h,0b0h	; af20  ....Wr....Wr....
	defb 05ch,055h,0eah,0b3h,04fh,0b0h,05ch,055h,0edh,0b3h,04fh,0b0h,050h,040h,0eah,0b3h	; af30  \U..O.\U..O.P@..
	defb 04fh,0b0h,050h,040h,0edh,0b3h,04fh,0b0h,05ch,023h,0eah,0b3h,0d3h,0afh,05ch,023h	; af40  O.P@..O.\#....\#
	defb 0edh,0b3h,0d3h,0afh,05ch,016h,0eah,0b3h,033h,0b0h,05ch,016h,0edh,0b3h,033h,0b0h	; af50  ....\...3.\...3.
	defb 03bh,01eh,0eah,0b3h,021h,0b0h,03bh,01eh,0edh,0b3h,021h,0b0h,023h,01eh,0eah,0b3h	; af60  ....!.....!.#...
	defb 021h,0b0h,023h,01eh,0edh,0b3h,021h,0b0h,01eh,042h,0eah,0b3h,035h,0b0h,01eh,042h	; af70  !.#...!..B..5..B
	defb 0edh,0b3h,035h,0b0h,055h,030h,0edh,0b3h,073h,0b0h,06bh,061h,0edh,0b3h,0aeh,0afh	; af80  ..5.U0..s.ka....
	defb 043h,01bh,0eah,0b3h,069h,0b0h,043h,01bh,0edh,0b3h,069h,0b0h,066h,042h,0eah,0b3h	; af90  C...i.C...i.fB..
	defb 069h,0b0h,066h,042h,0edh,0b3h,069h,0b0h,043h,04bh,0eah,0b3h,069h,0b0h,003h,005h	; afa0  i.fB..i.CK..i...
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0f0h,0e8h,0f0h,0e8h,0e8h,02dh,030h,030h,030h,030h,003h	; afb0  ..........-0000.
	defb 006h,068h,065h,01ch,01ch,062h,05fh,067h,064h,049h,049h,061h,05eh,066h,063h,046h	; afc0  .he..b_gdIIa^fcF
	defb 046h,060h,05dh,004h,003h,050h,088h,088h,050h,0d3h,0d3h,050h,0eeh,0eeh,050h,099h	; afd0  F`]..P..P..P..P.
	defb 09ah,050h,0b1h,0b1h,051h,0b2h,0b2h,04eh,03bh,03bh,04eh,021h,022h,004h,003h,02fh	; afe0  .P..Q..N..N!"../
	defb 088h,088h,036h,0d3h,0d3h,036h,0eeh,0eeh,036h,0eah,0eah,02fh,0b1h,0b1h,032h,0e8h	; aff0  ..6..6..6../..2.
	defb 0e8h,030h,03bh,03bh,030h,026h,026h,004h,003h,036h,088h,088h,036h,0d3h,0d3h,02fh	; b000  .0..0&&..6..6../
	defb 0eeh,0eeh,036h,0eah,0eah,036h,0b1h,0b1h,032h,0e8h,0e8h,02eh,03bh,03bh,030h,026h	; b010  ..6..6..2.....0&
	defb 026h,004h,002h,006h,007h,0dbh,0dch,0d9h,0dah,0d7h,0d8h,04ch,04ch,04ch,04dh,04ch	; b020  &..........LLLML
	defb 04dh,03bh,037h,004h,002h,004h,003h,04dh,088h,088h,04dh,0d3h,0d3h,04dh,0eeh,0eeh	; b030  M.7....M..M..M..
	defb 04dh,099h,09ah,04dh,0b1h,0b1h,04bh,0b2h,0b2h,04ch,03bh,03bh,04ch,021h,022h,004h	; b040  M..M..K..L..L!".
	defb 003h,039h,088h,088h,039h,0d3h,0d3h,039h,0eeh,0eeh,039h,099h,09ah,039h,0b1h,0b1h	; b050  .9..9..9..9..9..
	defb 03ah,0b2h,0b2h,04ah,03bh,03bh,04ah,021h,022h,002h,002h,08fh,090h,091h,092h,09dh	; b060  :..J..J!".......
	defb 09eh,09fh,0fbh,006h,006h,04eh,050h,096h,0d4h,04eh,04eh,04fh,050h,0d5h,0d6h,04eh	; b070  .....NP..NNOP..N
	defb 04eh,04eh,02bh,0e3h,0e4h,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,009h	; b080  NN+..NNNNNNNNNN.
	defb 002h,04fh,04eh,04eh,050h,0aah,0abh,04eh,04fh,000h,032h,000h,066h,073h,002h,002h	; b090  .ONNP..NO.2.fs..
	defb 032h,001h,066h,06fh,002h,002h,032h,002h,074h,05ah,002h,002h,032h,003h,074h,056h	; b0a0  2.fo..2.tZ..2.tV
	defb 002h,002h,032h,004h,057h,05fh,002h,002h,032h,005h,057h,05bh,002h,002h,032h,006h	; b0b0  ..2.W_..2.W[..2.
	defb 042h,053h,002h,002h,032h,007h,042h,04fh,002h,002h,032h,008h,025h,05fh,002h,002h	; b0c0  BS..2.BO..2.%_..
	defb 032h,009h,025h,05bh,002h,002h,032h,00ch,022h,03bh,001h,002h,032h,00dh,01eh,03bh	; b0d0  2.%[..2."...2...
	defb 001h,002h,032h,00eh,022h,023h,001h,002h,032h,00fh,01eh,023h,001h,002h,02fh,003h	; b0e0  ..2."#..2..#../.
	defb 00ah,001h,001h,004h,02fh,004h,069h,032h,004h,002h,02fh,005h,069h,02eh,004h,002h	; b0f0  ..../.i2../.i...
	defb 02fh,006h,025h,001h,001h,006h,030h,000h,070h,052h,001h,006h,030h,002h,068h,06bh	; b100  /.%...0.pR..0.hk
	defb 001h,006h,030h,003h,072h,077h,002h,001h,030h,004h,072h,078h,002h,001h,031h,002h	; b110  ..0.rw..0.rx..1.
	defb 06ah,054h,001h,002h,032h,010h,053h,07bh,001h,002h,032h,010h,045h,03bh,001h,002h	; b120  jT..2.S{..2.E...
	defb 032h,010h,019h,07bh,001h,002h,032h,010h,007h,038h,001h,002h,032h,010h,062h,07bh	; b130  2..{..2..8..2.b{
	defb 001h,002h,032h,010h,005h,07bh,001h,002h,021h,000h,04dh,043h,001h,002h,021h,001h	; b140  ..2..{..!.MC..!.
	defb 044h,066h,001h,002h,021h,002h,01dh,043h,001h,002h,032h,012h,044h,021h,002h,001h	; b150  Df..!..C..2.D!..
	defb 032h,013h,033h,057h,002h,001h,0ffh,079h,0b1h,0d2h,0b2h,0bbh,0b1h,0f2h,0b2h,0fah	; b160  2.3W...y........
	defb 0b1h,043h,0b2h,046h,0b2h,03eh,0b2h,0cfh,0b1h,08eh,0b2h,09fh,0b2h,0a9h,0b2h,086h	; b170  .C.F.>..........
	defb 0b2h,0beh,0b1h,08ah,0b2h,066h,0b2h,00ch,0b2h,020h,0b2h,0e1h,0b1h,0dch,0b1h,0d1h	; b180  .....f... ......
	defb 0b1h,024h,0b2h,0c2h,0b1h,0b5h,0b1h,02eh,0b2h,0d7h,0b1h,072h,0b2h,082h,0b2h,0c9h	; b190  .$.........r....
	defb 021h,004h,009h,002h,003h,02fh,002h,064h,06dh,004h,008h,003h,031h,000h,053h,038h	; b1a0  !..../.dm...1.S8
	defb 009h,008h,003h,02fh,000h	; b1b0

; ======================================================================
; CODIGO 0xb1b5..0xb1bb  (6 bytes)
; ======================================================================


L_B1B5:
	ld hl,0b1a0h		;b1b5
	jp 0022ah		;b1b8   ; -> motor L_022A

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb1bb..0xb1be  (3 bytes)
DATA_B1BB:
	defb 000h,082h,0feh	; b1bb

; ======================================================================
; CODIGO 0xb1be..0xb1c8  (10 bytes)
; ======================================================================


L_B1BE:
	ld a,008h		;b1be
	jr $+25		;b1c0
L_B1C2:
	ld hl,0b1c8h		;b1c2
	jp 0022ah		;b1c5   ; -> motor L_022A

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb1c8..0xb1d1  (9 bytes)
DATA_B1C8:
	defb 021h,001h,008h,021h,001h,012h,008h,000h,0fdh	; b1c8  !..!.....

; ======================================================================
; CODIGO 0xb1d1..0xb1ec  (27 bytes)
; ======================================================================


L_B1D1:
	ld hl,0b1a7h		;b1d1
	jp 0022ah		;b1d4   ; -> motor L_022A
L_B1D7:
	ld a,004h		;b1d7
L_B1D9:
	jp L_B36B		;b1d9
L_B1DC:
	ld a,005h		;b1dc
	jp L_B2AB		;b1de
L_B1E1:
	ld hl,0b1ech		;b1e1
	call 0022ah		;b1e4   ; -> motor L_022A
	ld hl,0b1f3h		;b1e7
	jr $+37		;b1ea

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb1ec..0xb20c  (32 bytes)
DATA_B1EC:
	defb 061h,06ch,005h,061h,06ch,013h,004h,061h,06eh,005h,061h,06eh,013h,004h,002h,08dh	; b1ec  al.al..an.an....
	defb 00ah,016h,081h,00ch,07eh,081h,00ch,07eh,081h,00ch,07eh,080h,00bh,012h,08eh,0feh	; b1fc  ....~..~..~.....

; ======================================================================
; CODIGO 0xb20c..0xb212  (6 bytes)
; ======================================================================


L_B20C:
	ld hl,0b212h		;b20c
L_B20F:
	jp 0022ah		;b20f   ; -> motor L_022A

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb212..0xb220  (14 bytes)
DATA_B212:
	defb 06ah,054h,003h,06ah,054h,028h,005h,06eh,054h,003h,06ah,054h,028h,006h	; b212  jT.jT(.nT.jT(.

; ======================================================================
; CODIGO 0xb220..0xb23e  (30 bytes)
; ======================================================================


L_B220:
	xor a			;b220
	ld (0c50fh),a		;b221
L_B224:
	ld a,003h		;b224
	call L_B36B		;b226
	ld hl,0b219h		;b229
	jr $-29		;b22c
L_B22E:
	call L_B252		;b22e
	ld a,003h		;b231
	ld b,007h		;b233
L_B235:
	push bc			;b235
	call 08027h		;b236   ; -> partida L_8027
	pop bc			;b239
	ret c			;b23a
	ld a,b			;b23b
	jr $+28		;b23c

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb23e..0xb252  (20 bytes)
DATA_B23E:
	defb 002h,084h,082h,081h,0fdh,000h,084h,0fdh,000h,001h,003h,083h,083h,00ah,005h,003h	; b23e  ................
	defb 002h,00ah,006h,0ffh	; b24e

; ======================================================================
; CODIGO 0xb252..0xb2b9  (103 bytes)
; ======================================================================


L_B252:
	ld a,0feh		;b252
	ld ix,0c500h		;b254
L_B258:
	ld (ix+002h),a		;b258
	xor a			;b25b
	ld (ix+003h),a		;b25c
	ld (ix+00eh),a		;b25f
	ld (ix+005h),a		;b262
	ret			;b265
L_B266:
	ld a,009h		;b266
	ld b,003h		;b268
	call L_B235		;b26a
	ld (ix+000h),002h		;b26d
	ret			;b271
L_B272:
	ld a,00ah		;b272
L_B274:
	ld (0c21dh),a		;b274
	ld a,0ffh		;b277
	ld (0c21ch),a		;b279
	ld a,001h		;b27c
	ld (0c1a1h),a		;b27e
	ret			;b281
L_B282:
	ld a,013h		;b282
	jr L_B274		;b284
L_B286:
	ld a,028h		;b286
	jr L_B274		;b288
L_B28A:
	ld a,012h		;b28a
	jr L_B274		;b28c
L_B28E:
	ld hl,0b2b9h		;b28e
	ld b,006h		;b291
	ld de,0b2c0h		;b293
	call L_B344		;b296
	ld hl,0b1aeh		;b299
	jp 0022ah		;b29c   ; -> motor L_022A
L_B29F:
	ld a,000h		;b29f
	call L_B36B		;b2a1
	ld a,009h		;b2a4
	jp L_B36B		;b2a6
L_B2A9:
	ld a,000h		;b2a9
L_B2AB:
	push af			;b2ab
	call 08027h		;b2ac   ; -> partida L_8027
	jr c,L_B2B7		;b2af
	call 08051h		;b2b1   ; -> partida entrada_8051
	pop af			;b2b4
	jr L_B2AB		;b2b5
L_B2B7:
	pop af			;b2b7
	ret			;b2b8

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb2b9..0xb344  (139 bytes)
DATA_B2B9:
	defb 000h,000h,000h,000h,000h,00ah,001h,051h,038h,000h,052h,03ah,005h,054h,03ah,00ah	; b2b9  .......Q8.R:.T:.
	defb 055h,038h,00eh,054h,036h,013h,051h,036h,018h,000h,083h,003h,001h,081h,081h,080h	; b2c9  U8.T6.Q6........
	defb 081h,000h,001h,081h,081h,082h,080h,082h,082h,082h,080h,082h,084h,084h,080h,084h	; b2d9  ................
	defb 000h,001h,084h,080h,084h,083h,003h,001h,089h,000h,08dh,002h,005h,004h,005h,08eh	; b2e9  ................
	defb 004h,003h,002h,007h,001h,028h,0ffh,004h,0b3h,00eh,0b3h,006h,0b3h,0c1h,010h,030h	; b2f9  .....(.........0
	defb 050h,040h,080h,000h,002h,01ch,0b3h,024h,0b3h,024h,0b3h,02ch,0b3h,03ch,0b3h,03ch	; b309  P@.....$.$.,.<.<
	defb 0b3h,034h,0b3h,0c1h,010h,020h,050h,050h,080h,040h,002h,001h,028h,010h,010h,028h	; b319  .4... PP.@..(..(
	defb 0a8h,050h,002h,001h,028h,010h,010h,028h,080h,090h,002h,001h,038h,018h,010h,018h	; b329  .P..(..(....8...
	defb 0b8h,058h,002h,001h,038h,018h,010h,018h,090h,090h,002h	; b339  .X..8......

; ======================================================================
; CODIGO 0xb344..0xb37c  (56 bytes)
; ======================================================================


L_B344:
	ld a,(de)			;b344
	ld (hl),a			;b345
	inc de			;b346
	inc hl			;b347
	ld a,(de)			;b348
	ld (hl),a			;b349
	inc de			;b34a
	dec hl			;b34b
	push bc			;b34c
	push hl			;b34d
	push de			;b34e
	call 0022ah		;b34f   ; -> motor L_022A
	jr z,L_B367		;b352
	pop de			;b354
	ld a,(de)			;b355
	inc de			;b356
	ld (ix+003h),a		;b357
	ld (ix+00fh),000h		;b35a
	ld (ix+01dh),000h		;b35e
	pop hl			;b362
	pop bc			;b363
	djnz L_B344		;b364
	ret			;b366
L_B367:
	pop de			;b367
	pop hl			;b368
	pop bc			;b369
	ret			;b36a
L_B36B:
	push af			;b36b
	call 08027h		;b36c   ; -> partida L_8027
	pop bc			;b36f
	ret c			;b370
	ld a,b			;b371
	ld (ix+000h),000h		;b372
	ld hl,0c337h		;b376
	inc (hl)			;b379
	jr L_B36B		;b37a

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb37c..0xb3e9  (109 bytes)
DATA_B37C:
	defb 000h,01fh,000h,006h,000h,01fh,006h,034h,000h,01fh,034h,040h,01fh,048h,000h,008h	; b37c  .......4..4@.H..
	defb 01fh,048h,008h,020h,01fh,025h,020h,040h,025h,02dh,020h,040h,02dh,048h,020h,027h	; b38c  .H. .% @%- @-H '
	defb 02dh,03fh,027h,040h,03fh,048h,027h,040h,048h,078h,000h,040h,000h,017h,040h,04ah	; b39c  -?'@?H'@Hx.@..@J
	defb 000h,007h,04ah,080h,007h,017h,04ah,056h,007h,017h,056h,080h,017h,047h,040h,052h	; b3ac  ..J...JV..V..G@R
	defb 017h,047h,052h,058h,01fh,047h,058h,05eh,017h,01fh,058h,080h,01fh,03fh,05eh,080h	; b3bc  .GRX.GX^..X..?^.
	defb 047h,060h,040h,05eh,03fh,060h,05eh,064h,03fh,060h,064h,080h,060h,078h,050h,059h	; b3cc  G`@^?`^d?`d.`xPY
	defb 060h,078h,059h,06ah,060h,078h,06ah,072h,060h,078h,072h,080h,0ffh	; b3dc  `xYj`xjr`xr..

; ======================================================================
; CODIGO 0xb3e9..0xb3ea  (1 bytes)
; ======================================================================


L_B3E9:
	ret			;b3e9

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb3ea..0xb800  (1046 bytes)
DATA_B3EA:
	defb 001h,001h,001h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ea  ................
	defb 000h,000h,000h,000h,000h,000h,002h,02ch,018h,009h,022h,033h,013h,01eh,000h,000h	; b3fa  .......,.."3....
	defb 02fh,001h,002h,070h,055h,004h,06ah,076h,050h,058h,000h,000h,031h,000h,000h,004h	; b40a  /..pU.jvPX..1...
	defb 050h,002h,000h,008h,04ah,070h,004h,050h,00fh,000h,000h,006h,045h,002h,000h,018h	; b41a  P...Jp.P....E...
	defb 040h,049h,006h,045h,00fh,000h,000h,00ch,042h,001h,007h,018h,040h,049h,00ch,042h	; b42a  @I.E....B...@I.B
	defb 037h,000h,000h,00ch,04fh,002h,008h,018h,048h,058h,00ch,04fh,00fh,000h,000h,013h	; b43a  7...O...HX.O....
	defb 052h,002h,008h,018h,048h,058h,013h,052h,00fh,000h,000h,010h,062h,002h,010h,018h	; b44a  R...HX.R....b...
	defb 05eh,068h,010h,062h,00fh,000h,000h,013h,05dh,001h,010h,016h,058h,068h,013h,05dh	; b45a  ^h.b....]...Xh.]
	defb 037h,000h,000h,012h,070h,002h,010h,018h,068h,080h,012h,070h,00fh,000h,000h,014h	; b46a  7...p...h..p....
	defb 079h,002h,010h,018h,068h,080h,014h,079h,00fh,000h,000h,01ch,044h,001h,018h,028h	; b47a  y...h..y....D..(
	defb 040h,048h,01ch,044h,037h,000h,000h,023h,042h,002h,018h,028h,040h,048h,023h,042h	; b48a  @H.D7..#B..(@H#B
	defb 00fh,000h,000h,01bh,04ch,002h,018h,028h,048h,050h,01bh,04ch,00fh,000h,000h,023h	; b49a  ....L..(HP.L...#
	defb 04dh,001h,01dh,028h,048h,050h,023h,04dh,037h,000h,002h,01eh,054h,002h,018h,030h	; b4aa  M..(HP#M7...T..0
	defb 050h,058h,01eh,054h,00fh,000h,002h,029h,054h,002h,020h,038h,050h,058h,029h,054h	; b4ba  PX.T...)T. 8PX)T
	defb 00fh,000h,002h,03ch,054h,002h,030h,048h,050h,058h,03ch,054h,00fh,000h,000h,02eh	; b4ca  ...<T.0HPX<T....
	defb 044h,002h,028h,03ch,040h,050h,02eh,044h,00fh,000h,000h,035h,04bh,001h,02dh,03ch	; b4da  D.(<@P.D...5K.-<
	defb 040h,050h,035h,04bh,037h,000h,002h,040h,048h,002h,03ah,048h,040h,050h,040h,048h	; b4ea  @P5K7..@H.:H@P@H
	defb 00fh,000h,000h,01ch,062h,002h,018h,020h,058h,070h,01ch,062h,00fh,000h,000h,01ch	; b4fa  ....b.. Xp.b....
	defb 06eh,001h,018h,020h,060h,078h,01ch,06eh,037h,000h,000h,024h,071h,001h,022h,030h	; b50a  n.. `x.n7..$q."0
	defb 06ch,080h,024h,071h,037h,000h,000h,02ah,078h,001h,020h,030h,071h,080h,02ah,078h	; b51a  l.$q7..*x. 0q.*x
	defb 037h,000h,002h,025h,062h,001h,020h,02ah,05fh,06ch,025h,062h,037h,000h,000h,026h	; b52a  7..%b. *_l%b7..&
	defb 05ah,001h,020h,040h,058h,05dh,026h,05ah,037h,000h,000h,033h,076h,001h,033h,03ah	; b53a  Z. @X]&Z7..3v.3:
	defb 068h,080h,033h,076h,037h,000h,000h,035h,06eh,001h,030h,03ah,068h,077h,035h,06eh	; b54a  h.3v7..5n.0:hw5n
	defb 037h,000h,002h,033h,062h,001h,030h,040h,060h,068h,033h,062h,037h,000h,000h,03ah	; b55a  7..3b.0@`h3b7..:
	defb 065h,001h,030h,040h,060h,068h,03ah,065h,037h,000h,000h,047h,078h,001h,040h,04bh	; b56a  e.0@`h:e7..Gx.@K
	defb 06eh,080h,047h,078h,037h,000h,002h,044h,074h,001h,040h,04bh,06eh,080h,044h,074h	; b57a  n.Gx7..Dt.@Kn.Dt
	defb 037h,000h,000h,04ch,075h,001h,04ah,051h,06eh,080h,04ch,075h,037h,000h,002h,045h	; b58a  7..Lu.JQn.Lu7..E
	defb 067h,001h,043h,053h,064h,06dh,045h,067h,037h,000h,000h,04ch,06ah,001h,043h,053h	; b59a  g.CSdmEg7..Lj.CS
	defb 064h,06dh,04ch,06ah,037h,000h,000h,055h,069h,001h,052h,05ah,064h,078h,055h,069h	; b5aa  dmLj7..Ui.RZdxUi
	defb 037h,000h,002h,055h,072h,001h,052h,05ah,064h,078h,055h,072h,037h,000h,000h,05bh	; b5ba  7..Ur.RZdxUr7..[
	defb 06ch,001h,059h,060h,064h,078h,05bh,06ch,037h,000h,000h,04eh,047h,002h,048h,058h	; b5ca  l.Y`dx[l7..NG.HX
	defb 040h,054h,04eh,047h,00fh,000h,000h,04bh,059h,002h,048h,052h,054h,05ch,04bh,059h	; b5da  @TNG...KY.HRT\KY
	defb 00fh,000h,000h,058h,058h,002h,052h,060h,048h,05bh,058h,058h,00fh,000h,000h,005h	; b5ea  ...XX.R`H[XX....
	defb 00dh,006h,000h,00bh,008h,018h,005h,00dh,010h,000h,000h,005h,01ch,006h,000h,010h	; b5fa  ................
	defb 018h,020h,005h,01ch,010h,000h,000h,008h,02eh,007h,000h,00eh,028h,038h,008h,02eh	; b60a  . ..........(8..
	defb 011h,000h,000h,011h,00ch,006h,00bh,018h,008h,00fh,011h,00ch,010h,000h,000h,013h	; b61a  ................
	defb 01fh,007h,00ch,018h,01ah,030h,013h,01fh,011h,000h,000h,013h,02ah,006h,00ch,018h	; b62a  .....0......*...
	defb 020h,038h,013h,02ah,010h,000h,002h,01ch,013h,006h,017h,020h,006h,020h,01ch,013h	; b63a   8.*....... . ..
	defb 010h,000h,002h,01ch,01ch,006h,017h,01eh,018h,028h,01ch,01ch,010h,000h,002h,01ch	; b64a  .........(......
	defb 027h,007h,017h,01eh,020h,032h,01ch,027h,011h,000h,000h,00eh,037h,007h,008h,014h	; b65a  '... 2.'....7...
	defb 033h,040h,00eh,037h,011h,000h,000h,013h,039h,006h,010h,01eh,033h,040h,013h,039h	; b66a  3@.7....9...3@.9
	defb 010h,000h,000h,01ch,03ah,007h,012h,01eh,033h,040h,01ch,03ah,011h,000h,000h,024h	; b67a  ....:...3@.:...$
	defb 00ch,007h,020h,033h,009h,012h,024h,00ch,011h,000h,000h,03ah,00eh,007h,034h,040h	; b68a  .. 3..$....:..4@
	defb 009h,014h,03ah,00eh,011h,000h,000h,03bh,01bh,007h,034h,040h,017h,020h,03bh,01bh	; b69a  ..:.......4@. ..
	defb 011h,000h,000h,029h,028h,006h,024h,02fh,020h,038h,029h,028h,010h,000h,000h,029h	; b6aa  ...)(.$/ 8)(...)
	defb 033h,006h,024h,02fh,030h,040h,029h,033h,010h,000h,000h,035h,023h,006h,02ch,040h	; b6ba  3.$/0@)3...5#.,@
	defb 020h,028h,035h,023h,010h,000h,000h,032h,03bh,006h,02fh,038h,028h,040h,032h,03bh	; b6ca   (5#...2../8(@2.
	defb 010h,000h,000h,043h,033h,006h,03fh,048h,027h,038h,043h,033h,010h,000h,000h,064h	; b6da  ...C3.?H'8C3...d
	defb 038h,006h,05fh,069h,033h,040h,064h,038h,010h,000h,000h,06ch,029h,006h,067h,072h	; b6ea  8._i3@d8...l).gr
	defb 026h,02ch,06ch,029h,010h,000h,000h,073h,02ch,006h,070h,078h,020h,032h,073h,02ch	; b6fa  &,l)...s,.px 2s,
	defb 010h,000h,000h,04eh,022h,007h,048h,050h,01fh,028h,04eh,022h,011h,000h,000h,04ch	; b70a  ...N".HP.(N"...L
	defb 015h,007h,048h,050h,00fh,01ch,04ch,015h,011h,000h,000h,053h,006h,007h,04fh,058h	; b71a  ..HP..L....S..OX
	defb 000h,00dh,053h,006h,011h,000h,000h,05ch,004h,007h,057h,060h,000h,009h,05ch,004h	; b72a  ..S....\..W`..\.
	defb 011h,000h,000h,059h,016h,007h,056h,060h,011h,01bh,059h,016h,011h,000h,000h,064h	; b73a  ...Y..V`..Y....d
	defb 004h,007h,05fh,06ch,000h,068h,064h,004h,011h,000h,000h,066h,00eh,007h,061h,070h	; b74a  .._l.hd....f..ap
	defb 00bh,011h,066h,00eh,011h,000h,000h,063h,018h,007h,060h,068h,014h,01ch,063h,018h	; b75a  ..f....c..`h..c.
	defb 011h,000h,000h,061h,022h,007h,058h,068h,020h,025h,061h,022h,011h,000h,000h,070h	; b76a  ...a".Xh %a"...p
	defb 005h,007h,06ch,078h,000h,009h,070h,005h,011h,000h,000h,06eh,017h,007h,067h,078h	; b77a  ..lx..p....n..gx
	defb 014h,01ch,06eh,017h,011h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b78a  ..n.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b79a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7ea  ................
	defb 000h,000h,000h,000h,000h,000h	; b7fa
