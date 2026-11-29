; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - titulo (se ejecuta en 0x2000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x02000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l31a8h:	equ 0x031a8
l31b4h:	equ 0x031b4
l321ch:	equ 0x0321c

; ======================================================================
; CODIGO 0x2000..0x2080  (128 bytes)
; ======================================================================


L_2000:
	di			;2000
	ld a,0c9h		;2001
	ld (00038h),a		;2003
	ld sp,0dd00h		;2006
	call L_209D		;2009
	call L_20C4		;200c
	call L_2112		;200f
	call 00c6fh		;2012   ; -> nucleo L_0C6F
	ld a,(0dd00h)		;2015
	cp 0ffh		;2018
	jr z,L_2054		;201a
	call L_20D2		;201c
	call L_20F4		;201f
	call L_2126		;2022
	call L_2170		;2025
	call L_223A		;2028
	call 009dch		;202b   ; -> nucleo L_09DC
	call L_3A2C		;202e
	call 009d2h		;2031   ; -> nucleo L_09D2
	ld hl,021bch		;2034
	ld (00039h),hl		;2037
	ld a,0c3h		;203a
	ld (00038h),a		;203c
	im 1		;203f
	ei			;2041
	xor a			;2042
	ld (0c93eh),a		;2043
	ld (0c90ch),a		;2046
	ld (0c900h),a		;2049
	ld (0c94eh),a		;204c
L_204F:
	call L_314C		;204f
	jr L_204F		;2052
L_2054:
	call L_20F4		;2054
	call L_2126		;2057
	call L_2170		;205a
	call 009d2h		;205d   ; -> nucleo L_09D2
	call 01625h		;2060   ; -> nucleo L_1625
	call 00eb0h		;2063   ; -> nucleo L_0EB0
	ld hl,04c44h		;2066
	ld bc,0681ch		;2069
	ld de,00302h		;206c
	call 0142ch		;206f   ; -> nucleo L_142C
	ld hl,02080h		;2072
	ld bc,00102h		;2075
	call 014b8h		;2078   ; -> nucleo L_14B8
	call 00473h		;207b   ; -> nucleo L_0473
L_207E:
	jr L_207E		;207e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2080..0x209d  (29 bytes)
DATA_2080:
	defb 050h,048h,0b5h,0adh,0d8h,0beh,0fch,0b0h,0ech,0beh,0d2h,0e1h,0b6h,0fch,0a0h,000h	; 2080  PH..............
	defb 058h,054h,0b8h,0e1h,0beh,07fh,086h,07bh,083h,0fch,07eh,075h,0ffh	; 2090  XT.....{..~u.

; ======================================================================
; CODIGO 0x209d..0x20b0  (19 bytes)
; ======================================================================


L_209D:
	ld b,00ah		;209d
	ld hl,020b0h		;209f
L_20A2:
	push bc			;20a2
	ld c,(hl)			;20a3
	inc hl			;20a4
	ld b,(hl)			;20a5
	inc hl			;20a6
	push hl			;20a7
	call L_214E		;20a8
	pop hl			;20ab
	pop bc			;20ac
	djnz L_20A2		;20ad
	ret			;20af

; ----------------------------------------------------------------------
; DATOS sin identificar  0x20b0..0x20c4  (20 bytes)
DATA_20B0:
	defb 000h,006h,001h,022h,008h,00ah,009h,080h,007h,000h,002h,01fh,005h,0dfh,00bh,000h	; 20b0  ..."............
	defb 006h,00fh,017h,000h	; 20c0

; ======================================================================
; CODIGO 0x20c4..0x2184  (192 bytes)
; ======================================================================


L_20C4:
	ld hl,0c000h		;20c4
	ld de,0c001h		;20c7
	ld bc,01affh		;20ca
	ld (hl),000h		;20cd
	ldir		;20cf
	ret			;20d1
L_20D2:
	call 00800h		;20d2   ; -> nucleo L_0800
	ld a,008h		;20d5
	ld b,008h		;20d7
L_20D9:
	push bc			;20d9
	push af			;20da
	call 00878h		;20db   ; -> nucleo L_0878
	ld hl,04000h		;20de
	ld de,04001h		;20e1
	ld bc,01fffh		;20e4
	ld (hl),000h		;20e7
	ldir		;20e9
	pop af			;20eb
	inc a			;20ec
	pop bc			;20ed
	djnz L_20D9		;20ee
	call 00810h		;20f0   ; -> nucleo L_0810
	ret			;20f3
L_20F4:
	ld d,000h		;20f4
	call L_2109		;20f6
	ld d,001h		;20f9
	call L_2109		;20fb
	ld d,002h		;20fe
	call L_2109		;2100
	ld d,003h		;2103
	call L_2109		;2105
	ret			;2108
L_2109:
	xor a			;2109
	ld h,a			;210a
	ld l,a			;210b
	ld b,a			;210c
	ld c,a			;210d
	call 006c3h		;210e   ; -> nucleo L_06C3
	ret			;2111
L_2112:
	xor a			;2112
	ld (0f3dbh),a		;2113
	ld (0c010h),a		;2116
	ld (0faf6h),a		;2119
	xor a			;211c
	ld (0f3ebh),a		;211d
	ld a,0c9h		;2120
	ld (0fd9ah),a		;2122
	ret			;2125
L_2126:
	ld a,002h		;2126
	call L_2130		;2128
	rra			;212b
	jp c,L_2126		;212c
	ret			;212f
L_2130:
	push bc			;2130
	push hl			;2131
	ld hl,(00006h)		;2132
	inc h			;2135
	inc l			;2136
	ld c,h			;2137
	out (c),a		;2138
	ld a,08fh		;213a
	out (c),a		;213c
	ld c,l			;213e
	in a,(c)		;213f
	push af			;2141
	xor a			;2142
	ld c,h			;2143
	out (c),a		;2144
	ld a,08fh		;2146
	out (c),a		;2148
	pop af			;214a
	pop hl			;214b
	pop bc			;214c
	ret			;214d
L_214E:
	ld l,c			;214e
	ld a,(00007h)		;214f
	inc a			;2152
	ld c,a			;2153
	out (c),b		;2154
	set 7,l		;2156
	out (c),l		;2158
	ld h,000h		;215a
	res 7,l		;215c
	ld a,l			;215e
	cp 020h		;215f
	ret nc			;2161
	cp 008h		;2162
	ld a,b			;2164
	ld bc,0f3dfh		;2165
	jr c,L_216D		;2168
	ld bc,0ffdfh		;216a
L_216D:
	add hl,bc			;216d
	ld (hl),a			;216e
	ret			;216f
L_2170:
	ld hl,02184h		;2170
	ld b,010h		;2173
	ld a,000h		;2175
L_2177:
	ld d,(hl)			;2177
	inc hl			;2178
	ld e,(hl)			;2179
	inc hl			;217a
	push af			;217b
	call L_21A4		;217c
	pop af			;217f
	inc a			;2180
	djnz L_2177		;2181
	ret			;2183

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2184..0x21a4  (32 bytes)
DATA_2184:
	defb 000h,000h,000h,000h,011h,006h,033h,007h,017h,001h,027h,003h,051h,001h,027h,006h	; 2184  ......3...'.Q.'.
	defb 071h,001h,073h,003h,061h,006h,064h,006h,011h,004h,065h,002h,055h,005h,077h,007h	; 2194  q.s.a.d...e.U.w.

; ======================================================================
; CODIGO 0x21a4..0x21de  (58 bytes)
; ======================================================================


L_21A4:
	push bc			;21a4
	push hl			;21a5
	ld b,a			;21a6
	ld a,(00007h)		;21a7
	inc a			;21aa
	ld c,a			;21ab
	out (c),b		;21ac
	ld a,090h		;21ae
	out (c),a		;21b0
	inc c			;21b2
	out (c),d		;21b3
	push af			;21b5
	pop af			;21b6
	out (c),e		;21b7
	pop hl			;21b9
	pop bc			;21ba
	ret			;21bb
	di			;21bc
	push af			;21bd
	ex af,af'			;21be
	push af			;21bf
	push bc			;21c0
	push de			;21c1
	push hl			;21c2
	exx			;21c3
	push bc			;21c4
	push de			;21c5
	push hl			;21c6
	push ix		;21c7
	push iy		;21c9
	call L_21E9		;21cb
	pop iy		;21ce
	pop ix		;21d0
	pop hl			;21d2
	pop de			;21d3
	pop bc			;21d4
	exx			;21d5
	pop hl			;21d6
	pop de			;21d7
	pop bc			;21d8
	pop af			;21d9
	ex af,af'			;21da
	pop af			;21db
	ei			;21dc
	ret			;21dd

; ----------------------------------------------------------------------
; DATOS sin identificar  0x21de..0x21e1  (3 bytes)
DATA_21DE:
	defb 0c3h,000h,000h	; 21de

; ======================================================================
; CODIGO 0x21e1..0x2385  (420 bytes)
; ======================================================================


L_21E1:
	ld a,(00006h)		;21e1
	inc a			;21e4
	ld c,a			;21e5
	in a,(c)		;21e6
	ret			;21e8
L_21E9:
	call L_21E1		;21e9
	call 00260h		;21ec   ; -> nucleo L_0260
	ld hl,0c018h		;21ef
	ld a,(hl)			;21f2
	and a			;21f3
	ret nz			;21f4
	inc (hl)			;21f5
	call 00200h		;21f6   ; -> nucleo L_0200
	call L_2209		;21f9
	xor a			;21fc
	ld (0c018h),a		;21fd
	inc a			;2200
	ld (0c805h),a		;2201
	ld hl,0c92ah		;2204
	inc (hl)			;2207
	ret			;2208
L_2209:
	ld a,(0c937h)		;2209
	and a			;220c
	ret nz			;220d
	ld a,008h		;220e
	call 003ceh		;2210   ; -> nucleo L_03CE
	bit 0,a		;2213
	jp z,L_3024		;2215
	ld a,007h		;2218
	call 003ceh		;221a   ; -> nucleo L_03CE
	bit 7,a		;221d
	jp z,L_3024		;221f
	ld e,08fh		;2222
	ld a,00fh		;2224
	call 003b5h		;2226   ; -> nucleo L_03B5
	ld a,00eh		;2229
	call 003c3h		;222b   ; -> nucleo L_03C3
	ld b,a			;222e
	bit 4,b		;222f
	jp z,L_3024		;2231
	bit 5,b		;2234
	jp z,L_3024		;2236
	ret			;2239
L_223A:
	call 00800h		;223a   ; -> nucleo L_0800
	call 007d5h		;223d   ; -> nucleo L_07D5
	call 008c0h		;2240   ; -> nucleo L_08C0
	ld hl,04000h		;2243
	ld de,04001h		;2246
	ld bc,003ffh		;2249
	ld (hl),000h		;224c
	ldir		;224e
	ld a,008h		;2250
	call 00894h		;2252   ; -> nucleo L_0894
	ld de,08400h		;2255
	ld c,01ah		;2258
	call 0f37dh		;225a   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,00e00h		;225d
	ld de,00080h		;2260
	ld c,02fh		;2263
	call 0f37dh		;2265   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld a,009h		;2268
	call 00894h		;226a   ; -> nucleo L_0894
	ld de,08000h		;226d
	ld c,01ah		;2270
	call 0f37dh		;2272   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,01000h		;2275
	ld de,0008eh		;2278
	ld c,02fh		;227b
	call 0f37dh		;227d   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld a,00ah		;2280
	call 00894h		;2282   ; -> nucleo L_0894
	ld de,08000h		;2285
	ld c,01ah		;2288
	call 0f37dh		;228a   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,01000h		;228d
	ld de,0009eh		;2290
	ld c,02fh		;2293
	call 0f37dh		;2295   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	call 00831h		;2298   ; -> nucleo L_0831
	call L_4400		;229b
	jp 00810h		;229e   ; -> nucleo L_0810
L_22A1:
	di			;22a1
	ld a,0c9h		;22a2
	ld (00038h),a		;22a4
	call 0047fh		;22a7   ; -> nucleo L_047F
	call 0048eh		;22aa   ; -> nucleo L_048E
	ld a,(0dd1eh)		;22ad
	or a			;22b0
	push af			;22b1
	call z,00c1ch		;22b2   ; -> nucleo L_0C1C
	pop af			;22b5
	call nz,004c7h		;22b6   ; -> nucleo L_04C7
	call 00450h		;22b9   ; -> nucleo L_0450
	xor a			;22bc
	call 004a4h		;22bd   ; -> nucleo L_04A4
	ld a,(0dd1eh)		;22c0
	or a			;22c3
	call z,L_23A4		;22c4
	call L_23B5		;22c7
	xor a			;22ca
	ld (0c1a0h),a		;22cb
	ld (0c1b6h),a		;22ce
	ld (0c1a1h),a		;22d1
	ld (0c0d8h),a		;22d4
	ld sp,0dd00h		;22d7
	ld a,001h		;22da
	ld (0c1b5h),a		;22dc
	call L_23D7		;22df
	call L_23E9		;22e2
	call 0160bh		;22e5   ; -> nucleo L_160B
	ld de,0d700h		;22e8
	ld c,01ah		;22eb
	call 0f37dh		;22ed   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,00100h		;22f0
	ld de,0007fh		;22f3
	ld c,02fh		;22f6
	call 0f37dh		;22f8   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,0d700h		;22fb
	ld de,06a00h		;22fe
	ld bc,00200h		;2301
	xor a			;2304
	ld (0faf6h),a		;2305
	call 003e1h		;2308   ; -> nucleo L_03E1
	ld de,0d700h		;230b
	ld c,01ah		;230e
	call 0f37dh		;2310   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,00100h		;2313
	ld de,0007eh		;2316
	ld c,02fh		;2319
	call 0f37dh		;231b   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,0d700h		;231e
	ld de,0ea00h		;2321
	ld bc,00200h		;2324
	xor a			;2327
	ld (0faf6h),a		;2328
	call 003e1h		;232b   ; -> nucleo L_03E1
	ld de,08000h		;232e
	ld c,01ah		;2331
	call 0f37dh		;2333   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,01800h		;2336
	ld de,00058h		;2339
	ld c,02fh		;233c
	call 0f37dh		;233e   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld de,0d900h		;2341
	ld c,01ah		;2344
	call 0f37dh		;2346   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,00100h		;2349
	ld de,00005h		;234c
	ld c,02fh		;234f
	call 0f37dh		;2351   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld de,0d700h		;2354
	ld c,01ah		;2357
	call 0f37dh		;2359   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,00100h		;235c
	ld de,00001h		;235f
	ld c,02fh		;2362
	call 0f37dh		;2364   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	xor a			;2367
	ld (0dd08h),a		;2368
	ld (0c02ch),a		;236b
	ld (0dd1bh),a		;236e
	ld (0dd1ch),a		;2371
	ld (0dd1dh),a		;2374
	ld hl,02385h		;2377
	ld de,0db00h		;237a
	ld bc,0001fh		;237d
	ldir		;2380
	jp 0db00h		;2382

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2385..0x23a4  (31 bytes)
DATA_2385:
	defb 011h,000h,002h,00eh,01ah,0cdh,07dh,0f3h,021h,000h,01fh,011h,0e1h,001h,00eh,02fh	; 2385  ......}.!....../
	defb 0cdh,07dh,0f3h,006h,000h,0c5h,0cdh,09fh,0fdh,0c1h,010h,0f9h,0c3h,000h,002h	; 2395  .}.............

; ======================================================================
; CODIGO 0x23a4..0x23d6  (50 bytes)
; ======================================================================


L_23A4:
	call 00810h		;23a4   ; -> nucleo L_0810
	ld hl,0c000h		;23a7
	ld de,0c001h		;23aa
	ld bc,01affh		;23ad
	ld (hl),000h		;23b0
	ldir		;23b2
	ret			;23b4
L_23B5:
	call 00800h		;23b5   ; -> nucleo L_0800
	ld a,008h		;23b8
	ld b,008h		;23ba
L_23BC:
	push bc			;23bc
	push af			;23bd
	call 00878h		;23be   ; -> nucleo L_0878
	ld hl,04000h		;23c1
	ld de,04001h		;23c4
	ld bc,01fffh		;23c7
	ld (hl),000h		;23ca
	ldir		;23cc
	pop af			;23ce
	inc a			;23cf
	pop bc			;23d0
	djnz L_23BC		;23d1
	jp 00810h		;23d3   ; -> nucleo L_0810

; ----------------------------------------------------------------------
; DATOS sin identificar  0x23d6..0x23d7  (1 bytes)
DATA_23D6:
	defb 02ch	; 23d6

; ======================================================================
; CODIGO 0x23d7..0x2426  (79 bytes)
; ======================================================================


L_23D7:
	call 00800h		;23d7   ; -> nucleo L_0800
	ld ix,023d6h		;23da
	ld a,020h		;23de
	ld bc,00020h		;23e0
	ld de,04000h		;23e3
	jp 008dfh		;23e6   ; -> nucleo L_08DF
L_23E9:
	call 00810h		;23e9   ; -> nucleo L_0810
	ld de,08000h		;23ec
	ld c,01ah		;23ef
	call 0f37dh		;23f1   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,01700h		;23f4
	ld de,00040h		;23f7
	ld c,02fh		;23fa
	call 0f37dh		;23fc   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,08000h		;23ff
	ld de,0f000h		;2402
	ld bc,01000h		;2405
	xor a			;2408
	ld (0faf6h),a		;2409
	call 003e1h		;240c   ; -> nucleo L_03E1
	ld hl,09000h		;240f
	ld de,08000h		;2412
	ld bc,02000h		;2415
	ld a,002h		;2418
	ld (0faf6h),a		;241a
	jp 003e1h		;241d   ; -> nucleo L_03E1
L_2420:
	ld hl,02426h		;2420
	jp 0161dh		;2423   ; -> nucleo L_161D

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2426..0x26a6  (640 bytes)
DATA_2426:
	defb 020h,03eh,048h,03eh,028h,07fh,008h,008h,000h,03eh,022h,03eh,022h,03eh,022h,046h	; 2426   >H>(....>">">"F
	defb 000h,03eh,022h,022h,03eh,022h,022h,03eh,03ah,055h,022h,05dh,094h,03eh,015h,067h	; 2436  .>"">"">:U"].>.g
	defb 000h,02eh,040h,01fh,022h,062h,022h,026h,05fh,044h,05fh,0dfh,054h,04ch,04ah,051h	; 2446  ..@."b"&_D_.TLJQ
	defb 000h,008h,07fh,000h,014h,014h,022h,041h,000h,07fh,049h,07fh,049h,07fh,008h,008h	; 2456  ......"A..I.I...
	defb 000h,008h,008h,008h,049h,049h,049h,07fh,008h,008h,07fh,049h,049h,07fh,008h,008h	; 2466  ....III....II...
	defb 008h,03eh,01ch,03eh,00ah,07fh,03eh,008h,000h,024h,077h,02ah,072h,056h,076h,019h	; 2476  .>.>..>..$w*rVv.
	defb 000h,07eh,048h,05ch,05ch,048h,0aah,059h,000h,07fh,049h,07fh,049h,05dh,063h,07fh	; 2486  .~H\\H.Y..I.I]c.
	defb 008h,008h,07fh,010h,03fh,031h,051h,09fh,008h,07fh,008h,008h,03eh,008h,008h,07fh	; 2496  ....?1Q.....>...
	defb 05fh,051h,0eeh,04ah,06eh,0cah,04eh,051h,050h,05fh,06ah,0ceh,05fh,06dh,055h,06ah	; 24a6  _Q.Jn.NQP_j._mUj
	defb 000h,07fh,008h,018h,02ch,04bh,008h,008h,024h,057h,0fch,057h,074h,057h,074h,053h	; 24b6  ....,K..$W.WtWtS
	defb 000h,07fh,014h,035h,05eh,034h,025h,043h,008h,03eh,00ah,07fh,010h,03eh,05ah,01eh	; 24c6  ...5^4%C.>...>Z.
	defb 00fh,011h,02ah,004h,01fh,071h,011h,01fh,028h,03eh,048h,008h,03eh,008h,008h,07fh	; 24d6  ..*..q..(>H.>...
	defb 010h,07fh,010h,02eh,024h,07fh,0a2h,024h,018h,06ch,018h,016h,06bh,006h,004h,018h	; 24e6  ....$..$.l..k...
	defb 024h,03fh,044h,04eh,0d5h,05fh,044h,044h,000h,07fh,008h,008h,02eh,028h,028h,07fh	; 24f6  $?DN._DD.....((.
	defb 000h,077h,055h,077h,055h,077h,005h,009h,000h,03eh,022h,03eh,022h,03eh,015h,067h	; 2506  .wUwUw...>">">.g
	defb 017h,065h,055h,07fh,02ah,03eh,02ah,03eh,000h,01ch,014h,01ch,000h,077h,055h,077h	; 2516  .eU.*>*>.....wUw
	defb 000h,09eh,052h,09eh,058h,014h,054h,0a2h,000h,042h,0efh,042h,066h,0d6h,042h,046h	; 2526  ..R.X.T..B.Bf.BF
	defb 000h,02eh,0aah,0aah,0a4h,0e4h,02ah,031h,024h,03eh,06ch,03eh,008h,07fh,01ch,06bh	; 2536  ......*1$>l>...k
	defb 000h,07fh,002h,03ah,02ah,03ah,006h,002h,008h,03eh,008h,07fh,008h,01ch,02ah,049h	; 2546  ...:*:...>....*I
	defb 020h,03fh,035h,055h,07dh,015h,02dh,047h,000h,04fh,0f1h,059h,055h,052h,026h,059h	; 2556   ?5U}.-G.O.YUR&Y
	defb 01ch,034h,008h,014h,06bh,004h,018h,004h,000h,008h,008h,008h,008h,014h,022h,041h	; 2566  .4..k........."A
	defb 008h,07fh,008h,01ch,02ah,049h,01ch,008h,022h,072h,012h,027h,072h,022h,022h,02fh	; 2576  ....*I.."r.'r""/
	defb 008h,014h,03eh,041h,03eh,010h,022h,07fh,000h,04fh,022h,042h,02fh,002h,022h,042h	; 2586  ..>A>."..O"B/."B
	defb 000h,010h,020h,07eh,06ah,06ah,06ah,0ffh,010h,07fh,010h,03eh,052h,01eh,01eh,022h	; 2596  .. ~jjj....>R.."
	defb 008h,028h,07fh,051h,075h,053h,071h,006h,040h,07fh,06ah,0bfh,02ah,07fh,000h,055h	; 25a6  .(.QuSq.@.j.*..U
	defb 000h,014h,022h,07fh,012h,012h,022h,04ch,022h,022h,07fh,012h,056h,032h,032h,046h	; 25b6  .."..."L""..V22F
	defb 000h,03fh,029h,03fh,029h,03fh,029h,04bh,01ch,024h,07fh,020h,03eh,052h,051h,09fh	; 25c6  .?)?)?)K.$. >RQ.
	defb 064h,05ah,075h,05eh,05eh,064h,04ah,051h,000h,051h,0f5h,015h,0f5h,055h,0b5h,0e1h	; 25d6  dZu^^dJQ.Q...U..
	defb 000h,014h,077h,014h,077h,014h,077h,024h,004h,05fh,04eh,0ffh,06ah,04eh,04ah,0d6h	; 25e6  ..w.w.w$._N.jNJ.
	defb 03eh,02ah,03eh,03eh,008h,07fh,011h,066h,000h,018h,034h,018h,039h,066h,066h,039h	; 25f6  >*>>...f..4.9ff9
	defb 020h,077h,001h,071h,007h,074h,054h,077h,044h,04eh,0eah,0ffh,04eh,04eh,055h,06fh	; 2606   w.q.tTwDN..NNUo
	defb 03ch,03ch,000h,0ffh,06eh,06ah,0e4h,02ah,022h,07fh,000h,075h,055h,075h,055h,053h	; 2616  <<..nj.*"..uUuUS
	defb 024h,05fh,029h,07fh,024h,075h,0aeh,035h,008h,03eh,023h,03fh,022h,07eh,00ah,036h	; 2626  $_).$u.5.>#?"~.6
	defb 008h,07fh,000h,03eh,000h,03eh,022h,03eh,022h,07fh,02ah,07fh,016h,07fh,01ch,06bh	; 2636  ...>.>">".*....k
	defb 000h,04eh,00ah,0dfh,051h,055h,051h,0bfh,000h,008h,03eh,008h,07fh,010h,022h,07dh	; 2646  .N..QUQ...>..."}
	defb 00ah,06fh,05ah,05fh,06ah,06fh,00ah,00fh,00ch,018h,03eh,008h,07fh,008h,008h,018h	; 2656  .oZ_jo....>.....
	defb 008h,07fh,049h,05dh,055h,05dh,05dh,041h,008h,03eh,022h,03eh,022h,03eh,022h,03eh	; 2666  ..I]U]]A.>">">">
	defb 020h,03fh,05ch,03eh,002h,02ah,019h,065h,000h,057h,0b8h,057h,0fah,052h,07ah,046h	; 2676   ?\>.*.e.W.W.RzF
	defb 000h,048h,02fh,011h,004h,024h,04ah,051h,020h,03fh,062h,0dah,05ah,05ah,042h,046h	; 2686  .H/..$JQ ?b.ZZBF
	defb 008h,07fh,01ch,06bh,03eh,022h,03eh,07fh,000h,044h,0e9h,05fh,050h,05fh,029h,05fh	; 2696  ...k>">..D._P_)_

; ======================================================================
; CODIGO 0x26a6..0x26ac  (6 bytes)
; ======================================================================


L_26A6:
	ld hl,026ach		;26a6
	jp 0161dh		;26a9   ; -> nucleo L_161D

; ----------------------------------------------------------------------
; DATOS sin identificar  0x26ac..0x28bc  (528 bytes)
DATA_26AC:
	defb 020h,03eh,048h,03eh,028h,07fh,008h,008h,000h,03eh,022h,03eh,022h,03eh,022h,046h	; 26ac   >H>(....>">">"F
	defb 000h,03eh,022h,022h,03eh,022h,022h,03eh,000h,004h,057h,0fdh,055h,074h,051h,08fh	; 26bc  .>"">"">..W.UtQ.
	defb 000h,07fh,008h,00ch,00ah,008h,008h,008h,000h,0ffh,04ah,05fh,0eah,0aah,06ah,012h	; 26cc  ..........J_..j.
	defb 008h,07fh,055h,024h,053h,03ch,015h,067h,072h,004h,07fh,07ah,04ah,04ah,04ah,092h	; 26dc  ..U$S<.gr..zJJJ.
	defb 008h,008h,07fh,008h,008h,014h,022h,041h,008h,07fh,049h,07fh,055h,07fh,055h,065h	; 26ec  ......"A..I.U.Ue
	defb 03ah,055h,022h,05dh,094h,03eh,015h,067h,008h,008h,07fh,049h,049h,07fh,008h,008h	; 26fc  :U"].>.g...II...
	defb 028h,03eh,048h,008h,03eh,008h,008h,07fh,028h,0afh,0f3h,0a5h,02bh,065h,0a9h,022h	; 270c  (>H.>...(...+e."
	defb 008h,010h,03eh,024h,024h,07fh,014h,063h,036h,036h,008h,07fh,014h,063h,036h,036h	; 271c  ..>$$..c66...c66
	defb 000h,002h,01ah,024h,044h,044h,04ch,033h,020h,03fh,05ch,03eh,002h,02ah,019h,065h	; 272c  ...$DDL3 ?\>.*.e
	defb 008h,03eh,01ch,03eh,00ah,07fh,03eh,008h,008h,008h,008h,00eh,008h,008h,008h,07fh	; 273c  .>.>..>.........
	defb 000h,03eh,022h,03eh,054h,07fh,014h,024h,084h,05fh,08ah,05eh,001h,05ah,05ah,0a3h	; 274c  .>">T..$._.^.ZZ.
	defb 008h,07fh,008h,03eh,03eh,01ch,02ah,049h,010h,0ffh,091h,0a4h,0d4h,084h,0eah,011h	; 275c  ...>>.*I........
	defb 004h,06eh,05fh,06ah,055h,06eh,044h,05fh,008h,07fh,040h,048h,048h,052h,052h,0bdh	; 276c  .n_jUnD_..@HHRR.
	defb 008h,014h,022h,07fh,008h,03eh,008h,07fh,02ah,02ah,07fh,02ah,02ah,02eh,020h,01fh	; 277c  .."..>..**.**. .
	defb 03eh,02ah,03eh,02ah,01ch,036h,055h,014h,008h,02ah,008h,03eh,008h,07fh,008h,008h	; 278c  >*>*.6U..*.>....
	defb 008h,014h,022h,07fh,012h,012h,022h,04ch,000h,07fh,014h,035h,05eh,034h,025h,043h	; 279c  .."..."L...5^4%C
	defb 020h,057h,021h,051h,077h,004h,0ach,057h,008h,07fh,03eh,022h,03eh,000h,07fh,022h	; 27ac   W!Qw..W..>">.."
	defb 024h,04fh,0a4h,05fh,0c2h,05fh,04ah,046h,07eh,034h,0ffh,081h,0bdh,024h,018h,0e7h	; 27bc  $O._._JF~4...$..
	defb 03eh,014h,008h,07fh,00ah,008h,018h,008h,027h,0fdh,077h,0adh,027h,055h,052h,04fh	; 27cc  >.......'.w.'URO
	defb 020h,05fh,0f5h,055h,0ffh,055h,0f5h,05fh,004h,077h,059h,076h,052h,076h,055h,057h	; 27dc   _.U.U._.wYvRvUW
	defb 04ah,0efh,05ah,04fh,06ah,0cfh,04ah,04fh,008h,07fh,041h,03eh,008h,02eh,028h,05fh	; 27ec  J.ZOj.JO..A>..(_
	defb 004h,004h,07fh,006h,00ch,014h,064h,00ch,07fh,049h,07fh,03eh,03eh,008h,07fh,008h	; 27fc  ......d..I.>>...
	defb 008h,008h,07fh,022h,022h,022h,014h,07fh,04fh,044h,0afh,049h,0efh,02fh,042h,049h	; 280c  ..."""..OD.I./BI
	defb 000h,008h,008h,03eh,008h,008h,008h,07fh,0dfh,015h,0dfh,015h,0dfh,011h,0d5h,0d1h	; 281c  ...>............
	defb 008h,07fh,01ch,06bh,03eh,022h,03eh,07fh,069h,056h,06fh,054h,05bh,056h,06bh,044h	; 282c  ...k>">.iVoT[VkD
	defb 000h,03eh,022h,03eh,022h,03eh,015h,067h,03eh,020h,03eh,03ch,07fh,02ah,02ch,033h	; 283c  .>">">.g> ><.*,3
	defb 067h,065h,0f7h,065h,067h,0f5h,065h,099h,008h,03fh,020h,07fh,024h,077h,034h,05fh	; 284c  ge.eg.e..? .$w4_
	defb 08eh,04ah,00eh,0dfh,051h,055h,051h,0bfh,008h,03eh,008h,07fh,010h,012h,022h,0bdh	; 285c  .J..QUQ..>....".
	defb 01eh,012h,0feh,052h,0feh,05eh,0ech,016h,010h,010h,07fh,014h,03eh,024h,064h,0bfh	; 286c  ...R.^......>$d.
	defb 020h,077h,001h,071h,007h,074h,054h,077h,044h,04eh,0eah,0ffh,04eh,04eh,055h,06fh	; 287c   w.q.tTwDN..NNUo
	defb 008h,07fh,02ah,008h,07fh,02ah,06ch,033h,008h,028h,03eh,048h,07fh,008h,014h,063h	; 288c  ..*..*l3.(>H...c
	defb 008h,07fh,05dh,000h,03eh,014h,025h,047h,004h,044h,029h,05fh,020h,00fh,029h,04fh	; 289c  ..].>.%G.D)_ .)O
	defb 024h,04ah,0b4h,04ah,0dfh,04ah,054h,05bh,008h,07fh,008h,01ch,02ah,049h,01ch,008h	; 28ac  $J.J.JT[....*I..

; ======================================================================
; CODIGO 0x28bc..0x28c2  (6 bytes)
; ======================================================================


L_28BC:
	ld hl,028c2h		;28bc
	jp 0161dh		;28bf   ; -> nucleo L_161D

; ----------------------------------------------------------------------
; DATOS sin identificar  0x28c2..0x28e2  (32 bytes)
DATA_28C2:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03ch,03ch,000h,0ffh,06eh,06ah,0e4h,02ah	; 28c2  ........<<..nj.*
	defb 020h,020h,0ffh,015h,03dh,065h,0a5h,02bh,000h,044h,0e9h,05fh,050h,05fh,029h,05fh	; 28d2    ..=e.+.D._P_)_

; ======================================================================
; CODIGO 0x28e2..0x29b7  (213 bytes)
; ======================================================================


L_28E2:
	call 0047fh		;28e2   ; -> nucleo L_047F
	call 00450h		;28e5   ; -> nucleo L_0450
	call 004ech		;28e8   ; -> nucleo L_04EC
	ld hl,029b7h		;28eb
	call 00520h		;28ee   ; -> nucleo L_0520
	ld a,00fh		;28f1
	call 004a4h		;28f3   ; -> nucleo L_04A4
	call 00e74h		;28f6   ; -> nucleo L_0E74
	ld hl,029b7h		;28f9
	call 00e88h		;28fc   ; -> nucleo L_0E88
	ld hl,02840h		;28ff
	ld bc,0a848h		;2902
	xor a			;2905
	ld d,001h		;2906
	call 006c3h		;2908   ; -> nucleo L_06C3
	ld a,001h		;290b
	ld (0faf6h),a		;290d
	ld hl,02a08h		;2910
	ld de,00800h		;2913
	ld bc,00d01h		;2916
	call 0052eh		;2919   ; -> nucleo L_052E
	ld hl,02a70h		;291c
	ld de,07000h		;291f
	ld bc,00d02h		;2922
	call 0052eh		;2925   ; -> nucleo L_052E
	ld hl,02ad8h		;2928
	ld de,0d800h		;292b
	ld bc,01a03h		;292e
	call 0052eh		;2931   ; -> nucleo L_052E
	ld de,04040h		;2934
	ld hl,029c7h		;2937
	call L_2977		;293a
	call 00473h		;293d   ; -> nucleo L_0473
	ld hl,0c029h		;2940
	ld (hl),031h		;2943
	call L_295A		;2945
	ld hl,0012ch		;2948
	call 0023dh		;294b   ; -> nucleo L_023D
	ld a,006h		;294e
	call 00d20h		;2950   ; -> nucleo L_0D20
	call 00450h		;2953   ; -> nucleo L_0450
	call 0045dh		;2956   ; -> nucleo L_045D
	ret			;2959
L_295A:
	ld a,002h		;295a
	call 00233h		;295c   ; -> nucleo L_0233
	ld hl,0c029h		;295f
	dec (hl)			;2962
	ret z			;2963
	ld a,031h		;2964
	sub (hl)			;2966
	ld c,a			;2967
	ld b,0a8h		;2968
	ld hl,02840h		;296a
	ld de,02840h		;296d
	ld a,001h		;2970
	call 006ffh		;2972   ; -> nucleo L_06FF
	jr L_295A		;2975
L_2977:
	push de			;2977
L_2978:
	ld a,(hl)			;2978
	inc hl			;2979
	ld c,a			;297a
	inc a			;297b
	jr z,L_2995		;297c
	inc a			;297e
	jr nz,L_298C		;297f
	pop de			;2981
	ld a,(hl)			;2982
	inc hl			;2983
	add a,d			;2984
	ld d,a			;2985
	ld a,008h		;2986
	add a,e			;2988
	ld e,a			;2989
	jr L_2977		;298a
L_298C:
	ld a,c			;298c
	call L_2997		;298d
	call 00595h		;2990   ; -> nucleo L_0595
	jr L_2978		;2993
L_2995:
	pop de			;2995
	ret			;2996
L_2997:
	push bc			;2997
	push hl			;2998
	push de			;2999
	call L_29A9		;299a
	ld bc,00808h		;299d
	ld a,005h		;29a0
	call 006ffh		;29a2   ; -> nucleo L_06FF
	pop de			;29a5
	pop hl			;29a6
	pop bc			;29a7
	ret			;29a8
L_29A9:
	ld b,a			;29a9
	and 01fh		;29aa
	add a,a			;29ac
	add a,a			;29ad
	add a,a			;29ae
	ld h,a			;29af
	ld a,b			;29b0
	and 0e0h		;29b1
	rrca			;29b3
	rrca			;29b4
	ld l,a			;29b5
	ret			;29b6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x29b7..0x2f3f  (1416 bytes)
DATA_29B7:
	defb 000h,000h,000h,001h,070h,003h,002h,060h,001h,003h,044h,004h,00fh,077h,007h,0ffh	; 29b7  ....p..`..D..w..
	defb 001h,002h,003h,0feh,0f8h,004h,005h,006h,007h,0feh,0f0h,008h,009h,00ah,00bh,00eh	; 29c7  ................
	defb 00fh,010h,011h,01bh,01ch,01dh,01eh,01fh,020h,021h,022h,023h,024h,025h,026h,0feh	; 29d7  ........ !"#$%&.
	defb 000h,00ch,002h,00dh,012h,013h,014h,015h,027h,028h,029h,02ah,02bh,02ch,02dh,02eh	; 29e7  ........'()*+,-.
	defb 02fh,030h,031h,032h,033h,034h,0feh,010h,016h,019h,017h,0feh,0f8h,018h,019h,01ah	; 29f7  /01234..........
	defb 0ffh,007h,007h,00fh,00fh,00fh,01fh,01fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2a07  ........?.......
	defb 0ffh,0f8h,0f8h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,000h,000h,000h,000h,001h,003h,00fh	; 2a17  ................
	defb 07fh,03fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0f0h	; 2a27  .?..............
	defb 0c0h,0c0h,0c0h,080h,080h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,00fh	; 2a37  ................
	defb 00fh,00fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0fch,0f8h,0f8h	; 2a47  ..?.............
	defb 0f0h,0f8h,0c0h,000h,000h,000h,000h,000h,000h,01fh,01fh,01fh,03fh,03fh,03fh,07fh	; 2a57  ............???.
	defb 07fh,0f0h,0e0h,0e0h,0c0h,0c0h,0c0h,080h,080h,000h,000h,000h,000h,000h,001h,001h	; 2a67  ................
	defb 003h,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh	; 2a77  ................
	defb 0fch,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a87  ................
	defb 007h,003h,007h,007h,00fh,01fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2a97  ......?.........
	defb 0f8h,0fch,0f8h,0f8h,0f0h,0e0h,0c0h,000h,000h,000h,003h,00fh,01fh,03fh,07fh,0ffh	; 2aa7  .............?..
	defb 0ffh,0ffh,0fch,0f0h,0e0h,0c0h,080h,080h,000h,001h,001h,001h,003h,003h,003h,007h	; 2ab7  ................
	defb 007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0fch,0fch,0fch,0f8h	; 2ac7  ................
	defb 0f8h,03ch,03ch,078h,078h,079h,0f3h,0f7h,0ffh,01fh,03eh,07ch,0f9h,0f3h,0e3h,0c3h	; 2ad7  .<<xxy....>|....
	defb 087h,01fh,07fh,0f8h,0f0h,0e0h,0e0h,0c0h,0c0h,0c0h,0f0h,0f8h,078h,078h,079h,079h	; 2ae7  ............xxyy
	defb 079h,07fh,07fh,0ffh,0f7h,0f7h,0e7h,0e7h,0e7h,00fh,00fh,01eh,01eh,01eh,03ch,03ch	; 2af7  y.............<<
	defb 03ch,003h,007h,00fh,00eh,01eh,03ch,038h,078h,0e0h,0e0h,0e0h,0e0h,0e0h,0e1h,0e1h	; 2b07  <.....<8x.......
	defb 0e1h,07eh,07eh,0feh,0f6h,0f6h,0eeh,0eeh,0eeh,00fh,00fh,01fh,01dh,03dh,03bh,07bh	; 2b17  .~~..........=.{
	defb 073h,0f1h,0f1h,0e3h,0e3h,0e3h,0c7h,0c7h,0c7h,0e0h,0e0h,0c0h,0c0h,0c0h,080h,080h	; 2b27  s...............
	defb 080h,001h,001h,001h,003h,003h,003h,007h,007h,0efh,0e7h,0e7h,0c7h,0c7h,0c3h,083h	; 2b37  ................
	defb 083h,087h,087h,087h,0c7h,0c7h,0c7h,0e3h,0e0h,080h,080h,081h,081h,083h,0c7h,0ffh	; 2b47  ................
	defb 0feh,0fbh,0f3h,0f3h,0f7h,0e7h,0c7h,08fh,00fh,0c7h,0c7h,0c7h,087h,087h,087h,007h	; 2b57  ................
	defb 007h,078h,078h,079h,0f1h,0f3h,0f7h,0e7h,0efh,070h,0f0h,0ffh,0ffh,0ffh,080h,080h	; 2b67  .xxy.....p......
	defb 000h,0e3h,0e3h,0e3h,0e7h,0e7h,0e7h,0efh,0efh,0ceh,0ceh,0cfh,08fh,08fh,08fh,00fh	; 2b77  ................
	defb 00fh,0f7h,0e7h,0c7h,0cfh,08fh,08fh,01eh,01eh,08fh,08fh,08fh,01eh,01eh,01eh,03ch	; 2b87  ...............<
	defb 03ch,007h,008h,017h,014h,017h,014h,008h,007h,080h,040h,020h,0a0h,020h,0a0h,040h	; 2b97  <.........@ . .@
	defb 080h,00ah,009h,00ah,009h,00ah,009h,00ah,00ch,00bh,00ch,00dh,00ch,00bh,00ch,00dh	; 2ba7  ................
	defb 00ch,00fh,00eh,00fh,010h,00fh,00eh,00fh,010h,00fh,001h,000h,001h,002h,0cdh,0cch	; 2bb7  ................
	defb 02bh,0cdh,0efh,02dh,0c9h,03ah,02eh,0c9h,0cdh,033h,003h,0f8h,02bh,03ah,02ch,065h	; 2bc7  +..-.:...3..+:,e
	defb 02ch,073h,02ch,08ah,02ch,098h,02ch,0afh,02ch,0bdh,02ch,0dah,02ch,0e2h,02ch,0fbh	; 2bd7  ,s,.,.,.,.,.,.,.
	defb 02ch,003h,02dh,02ch,02dh,044h,02dh,051h,02dh,06ah,02dh,076h,02dh,0a1h,02dh,0bch	; 2be7  ,.-,-D-Q-j-v-.-.
	defb 02dh,0afh,032h,01fh,0c9h,03eh,007h,0cdh,096h,00eh,0afh,0cdh,0a4h,004h,0cdh,09ch	; 2bf7  -.2..>..........
	defb 02eh,0cdh,061h,004h,0cdh,05dh,004h,021h,020h,038h,011h,020h,038h,001h,080h,0a0h	; 2c07  ..a..].! 8. 8...
	defb 03eh,002h,0cdh,0ffh,006h,021h,00eh,02fh,0cdh,088h,00eh,03eh,005h,0cdh,04bh,00dh	; 2c17  >....!./...>..K.
	defb 03eh,006h,0cdh,0f0h,002h,0afh,032h,036h,0c9h,03eh,001h,032h,035h,0c9h,021h,02eh	; 2c27  >.....26.>.25.!.
	defb 0c9h,034h,0c9h,021h,035h,0c9h,035h,0c0h,036h,005h,021h,036h,0c9h,07eh,034h,0feh	; 2c37  .4.!5.5.6.!6.~4.
	defb 00ch,030h,012h,0feh,00ch,038h,004h,0d6h,00ch,018h,0f8h,021h,0b3h,02eh,0cdh,03dh	; 2c47  .0...8.....!...=
	defb 003h,0cdh,020h,005h,0c9h,021h,00eh,02fh,0cdh,020h,005h,0c3h,035h,02ch,03eh,001h	; 2c57  .. ..!./. ..5,>.
	defb 032h,01fh,0c9h,021h,058h,030h,0cdh,0c6h,02dh,0c3h,035h,02ch,001h,007h,003h,011h	; 2c67  2..!X0..-.5,....
	defb 0a8h,02bh,0cdh,0d8h,02dh,0c0h,03eh,0ffh,032h,032h,0c9h,03eh,007h,032h,035h,0c9h	; 2c77  .+..-.>.22.>.25.
	defb 0c3h,035h,02ch,021h,035h,0c9h,035h,0c0h,021h,050h,090h,0cdh,0c6h,02dh,0c3h,035h	; 2c87  .5,!5.5.!P...-.5
	defb 02ch,001h,009h,002h,011h,0b8h,02bh,0cdh,0d8h,02dh,0c0h,03eh,0ffh,032h,032h,0c9h	; 2c97  ,.....+..-.>.22.
	defb 03eh,007h,032h,035h,0c9h,0c3h,035h,02ch,021h,035h,0c9h,035h,0c0h,021h,068h,078h	; 2ca7  >.25..5,!5.5.!hx
	defb 0cdh,0c6h,02dh,0c3h,035h,02ch,001h,009h,002h,011h,0afh,02bh,0cdh,0d8h,02dh,0c0h	; 2cb7  ..-.5,.....+..-.
	defb 03eh,006h,032h,032h,0c9h,021h,060h,070h,022h,033h,0c9h,03eh,001h,032h,035h,0c9h	; 2cc7  >.22.!`p"3.>.25.
	defb 0c3h,035h,02ch,021h,035h,0c9h,035h,0c0h,0c3h,035h,02ch,021h,033h,0c9h,07eh,0c6h	; 2cd7  .5,!5.5..5,!3.~.
	defb 010h,077h,0feh,098h,0d8h,036h,098h,03eh,007h,032h,032h,0c9h,03eh,005h,032h,035h	; 2ce7  .w...6.>.22.>.25
	defb 0c9h,0c3h,035h,02ch,021h,035h,0c9h,035h,0c0h,0c3h,035h,02ch,021h,034h,0c9h,07eh	; 2cf7  ..5,!5.5..5,!4.~
	defb 0d6h,004h,077h,0f5h,03ah,032h,0c9h,0feh,007h,03eh,008h,028h,002h,03eh,007h,032h	; 2d07  ..w.:2...>.(.>.2
	defb 032h,0c9h,0f1h,0d6h,0d0h,0feh,011h,0d0h,03eh,0ffh,032h,032h,0c9h,03eh,006h,032h	; 2d17  2.......>.22.>.2
	defb 035h,0c9h,0c3h,035h,02ch,021h,035h,0c9h,035h,0c0h,03eh,005h,032h,032h,0c9h,021h	; 2d27  5..5,!5.5.>.22.!
	defb 018h,070h,022h,033h,0c9h,03eh,003h,032h,035h,0c9h,0c3h,035h,02ch,021h,035h,0c9h	; 2d37  .p"3.>.25..5,!5.
	defb 035h,0c0h,03eh,003h,032h,032h,0c9h,0c3h,035h,02ch,021h,033h,0c9h,07eh,0c6h,010h	; 2d47  5.>.22..5,!3.~..
	defb 077h,0feh,098h,0d8h,036h,098h,03eh,004h,032h,032h,0c9h,03eh,005h,032h,035h,0c9h	; 2d57  w...6.>.22.>.25.
	defb 0c3h,035h,02ch,021h,035h,0c9h,035h,0c0h,0afh,032h,036h,0c9h,0c3h,035h,02ch,021h	; 2d67  .5,!5.5..26..5,!
	defb 034h,0c9h,07eh,0d6h,006h,077h,0f5h,021h,036h,0c9h,07eh,034h,0e6h,003h,021h,0c1h	; 2d77  4.~..w.!6.~4..!.
	defb 02bh,0cdh,048h,003h,032h,032h,0c9h,0f1h,0d6h,0d0h,0feh,011h,0d0h,03eh,0ffh,032h	; 2d87  +.H.22.......>.2
	defb 032h,0c9h,03eh,00ah,032h,035h,0c9h,0c3h,035h,02ch,021h,035h,0c9h,035h,0c0h,021h	; 2d97  2.>.25..5,!5.5.!
	defb 00eh,02fh,0cdh,088h,00eh,03eh,005h,0cdh,020h,00dh,0cdh,050h,004h,03eh,00ah,032h	; 2da7  ./...>.. ..P.>.2
	defb 035h,0c9h,0c3h,035h,02ch,021h,035h,0c9h,035h,0c0h,0afh,032h,02dh,0c9h,0c9h,022h	; 2db7  5..5,!5.5..2-.."
	defb 033h,0c9h,03eh,0ffh,032h,032h,0c9h,03eh,001h,032h,035h,0c9h,0afh,032h,036h,0c9h	; 2dc7  3.>.22.>.25..26.
	defb 0c9h,021h,035h,0c9h,035h,0c0h,070h,021h,036h,0c9h,07eh,034h,0b9h,0c8h,0ebh,0cdh	; 2dd7  .!5.5.p!6.~4....
	defb 048h,003h,032h,032h,0c9h,0f6h,001h,0c9h,03ah,01fh,0c9h,0b7h,0c8h,0cdh,00dh,02eh	; 2de7  H.22....:.......
	defb 0cdh,028h,02eh,0cdh,0feh,02dh,0c9h,021h,018h,000h,011h,018h,000h,001h,0a0h,000h	; 2df7  .(...-.!........
	defb 03eh,001h,0cdh,0ffh,006h,0c9h,021h,098h,000h,001h,020h,000h,0afh,016h,001h,0cdh	; 2e07  >.....!... .....
	defb 0c3h,006h,021h,018h,030h,011h,018h,030h,001h,088h,0a8h,03eh,006h,0cdh,0ffh,006h	; 2e17  ..!.0..0...>....
	defb 0c9h,03ah,032h,0c9h,0feh,0ffh,0c8h,087h,087h,021h,058h,02eh,0cdh,029h,003h,04eh	; 2e27  .:2......!X..).N
	defb 023h,046h,023h,07eh,023h,066h,06fh,0edh,05bh,033h,0c9h,0cdh,04bh,02eh,03eh,098h	; 2e37  #F#~#fo.[3..K.>.
	defb 0cdh,043h,007h,0c9h,07ah,0d6h,0e0h,0d8h,050h,047h,07ah,090h,084h,067h,016h,000h	; 2e47  .C..z...PGz..g..
	defb 0c9h,020h,020h,0a0h,000h,020h,020h,0a0h,020h,020h,020h,0a0h,040h,020h,020h,0a0h	; 2e57  .  ..  .   .@  .
	defb 060h,020h,020h,0a0h,080h,020h,020h,0a0h,0a0h,020h,020h,0a0h,0c0h,020h,020h,0a0h	; 2e67  `  ..  ..  ..  .
	defb 0e0h,020h,020h,0c0h,000h,020h,018h,0c0h,020h,020h,018h,0c0h,038h,018h,018h,0c0h	; 2e77  .  .. ..  ..8...
	defb 050h,018h,018h,0c0h,068h,018h,018h,0c0h,080h,018h,018h,0c0h,098h,018h,018h,0c0h	; 2e87  P...h...........
	defb 0b0h,018h,018h,0c0h,0c8h,0cdh,004h,008h,03eh,00ch,0cdh,094h,008h,03eh,00dh,0cdh	; 2e97  ........>....>..
	defb 0a2h,008h,021h,000h,080h,0cdh,030h,00ah,0cdh,010h,008h,0c9h,0cbh,02eh,0cfh,02eh	; 2ea7  ..!...0.........
	defb 0d6h,02eh,0ddh,02eh,0e4h,02eh,00eh,02fh,0ebh,02eh,0f2h,02eh,0f9h,02eh,000h,02fh	; 2eb7  ......./......./
	defb 007h,02fh,00eh,02fh,008h,077h,007h,0ffh,008h,004h,000h,002h,077h,007h,0ffh,002h	; 2ec7  ././.w......w...
	defb 006h,006h,003h,077h,007h,0ffh,003h,007h,003h,005h,077h,007h,0ffh,005h,007h,005h	; 2ed7  ...w......w.....
	defb 006h,077h,007h,0ffh,006h,047h,007h,00fh,077h,007h,0ffh,00fh,000h,000h,009h,077h	; 2ee7  .w...G..w......w
	defb 007h,0ffh,009h,030h,002h,00ah,077h,007h,0ffh,00ah,040h,003h,00bh,077h,007h,0ffh	; 2ef7  ...0..w...@..w..
	defb 00bh,060h,005h,00ch,077h,007h,0ffh,000h,000h,000h,001h,077h,007h,002h,006h,000h	; 2f07  .`..w......w....
	defb 003h,007h,003h,004h,000h,000h,005h,007h,005h,006h,047h,007h,007h,070h,004h,008h	; 2f17  ..........G..p..
	defb 004h,000h,009h,030h,002h,00ah,040h,003h,00bh,060h,005h,00ch,073h,007h,00dh,074h	; 2f27  ...0..@..`..s..t
	defb 005h,00eh,044h,004h,00fh,000h,000h,0ffh	; 2f37  ..D.....

; ======================================================================
; CODIGO 0x2f3f..0x2fc7  (136 bytes)
; ======================================================================


L_2F3F:
	call 0047fh		;2f3f   ; -> nucleo L_047F
	call 00450h		;2f42   ; -> nucleo L_0450
	xor a			;2f45
	call 004a4h		;2f46   ; -> nucleo L_04A4
	call 00c1ch		;2f49   ; -> nucleo L_0C1C
	call 00e57h		;2f4c   ; -> nucleo L_0E57
	call 0059fh		;2f4f   ; -> nucleo L_059F
	ld hl,07008h		;2f52
	ld de,02fc7h		;2f55
	ld bc,00008h		;2f58
	ldir		;2f5b
	ld hl,02fcfh		;2f5d
	ld de,07008h		;2f60
	ld bc,00008h		;2f63
	ldir		;2f66
	ld hl,02fe1h		;2f68
	call 014abh		;2f6b   ; -> nucleo L_14AB
	ld hl,02ff3h		;2f6e
	call 014b0h		;2f71   ; -> nucleo L_14B0
	ld hl,03015h		;2f74
	call 014b5h		;2f77   ; -> nucleo L_14B5
	call 00473h		;2f7a   ; -> nucleo L_0473
	ld c,001h		;2f7d
	ld de,07707h		;2f7f
	ld a,006h		;2f82
	call 00dc3h		;2f84   ; -> nucleo L_0DC3
	ld hl,000b4h		;2f87
	call 0023dh		;2f8a   ; -> nucleo L_023D
	ld c,002h		;2f8d
	ld de,07707h		;2f8f
	ld a,006h		;2f92
	call 00dc3h		;2f94   ; -> nucleo L_0DC3
	ld hl,000b4h		;2f97
	call 0023dh		;2f9a   ; -> nucleo L_023D
	ld c,003h		;2f9d
	ld de,07707h		;2f9f
	ld a,006h		;2fa2
	call 00dc3h		;2fa4   ; -> nucleo L_0DC3
	ld hl,000b4h		;2fa7
	call 0023dh		;2faa   ; -> nucleo L_023D
	ld hl,02fd7h		;2fad
	call 00e88h		;2fb0   ; -> nucleo L_0E88
	ld a,006h		;2fb3
	call 00d20h		;2fb5   ; -> nucleo L_0D20
	call 00450h		;2fb8   ; -> nucleo L_0450
	ld hl,02fc7h		;2fbb
	ld de,07008h		;2fbe
	ld bc,00008h		;2fc1
	ldir		;2fc4
	ret			;2fc6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2fc7..0x3024  (93 bytes)
DATA_2FC7:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,01ch,022h,04dh,051h,04dh,022h,01ch	; 2fc7  .........."MQM".
	defb 001h,077h,007h,002h,077h,007h,003h,077h,007h,0ffh,044h,020h,064h,068h,067h,05ah	; 2fd7  .w..w..w..D dhgZ
	defb 066h,062h,0feh,069h,06bh,05eh,06ch,05eh,067h,06dh,06ch,0ffh,040h,048h,080h,0ech	; 2fe7  fb.ik^l^gml.@H..
	defb 08dh,0fdh,0ech,086h,0fch,08fh,0a6h,09ch,095h,0b7h,0bfh,0e1h,0bbh,0deh,0ech,000h	; 2ff7  ................
	defb 054h,058h,06ch,05dh,0ech,06ch,067h,05ah,06dh,05ch,061h,05eh,06bh,0ffh,050h,0a0h	; 3007  TXl].lgZm\a^k.P.
	defb 001h,064h,068h,067h,05ah,066h,062h,0feh,051h,059h,059h,050h,0ffh	; 3017  .dhgZfb.QYYP.

; ======================================================================
; CODIGO 0x3024..0x3132  (270 bytes)
; ======================================================================


L_3024:
	di			;3024
	ld a,001h		;3025
	ld (0c937h),a		;3027
	xor a			;302a
	ld (0c018h),a		;302b
	ld (0c219h),a		;302e
	ld sp,0dd00h		;3031
	ei			;3034
	call 002d7h		;3035   ; -> nucleo L_02D7
	xor a			;3038
	ld (0c938h),a		;3039
	ld (0c939h),a		;303c
	call 0047fh		;303f   ; -> nucleo L_047F
	call 00450h		;3042   ; -> nucleo L_0450
	xor a			;3045
	call 004a4h		;3046   ; -> nucleo L_04A4
	call L_28BC		;3049
	call 00eb0h		;304c   ; -> nucleo L_0EB0
	call L_30E6		;304f
	call 00473h		;3052   ; -> nucleo L_0473
	call 0035ch		;3055   ; -> nucleo L_035C
L_3058:
	call 00227h		;3058   ; -> nucleo L_0227
	call L_3060		;305b
	jr L_3058		;305e
L_3060:
	call 0035ch		;3060   ; -> nucleo L_035C
	ld a,(0c01ah)		;3063
	rrca			;3066
	jr c,L_3075		;3067
	rrca			;3069
	jr c,L_3089		;306a
	rrca			;306c
	rrca			;306d
	rrca			;306e
	jr c,L_3093		;306f
	rrca			;3071
	jr c,L_3093		;3072
	ret			;3074
L_3075:
	ld a,(0c938h)		;3075
	ld (0c939h),a		;3078
	xor 001h		;307b
L_307D:
	ld (0c938h),a		;307d
	call L_3113		;3080
	ld a,064h		;3083
	call 002f0h		;3085   ; -> nucleo L_02F0
	ret			;3088
L_3089:
	ld a,(0c938h)		;3089
	ld (0c939h),a		;308c
	xor 001h		;308f
	jr L_307D		;3091
L_3093:
	ld a,065h		;3093
	call 002f0h		;3095   ; -> nucleo L_02F0
	ld a,03ch		;3098
	call 00233h		;309a   ; -> nucleo L_0233
	ld a,(0c938h)		;309d
	bit 0,a		;30a0
	ld a,000h		;30a2
	jr z,L_30A8		;30a4
	ld a,001h		;30a6
L_30A8:
	ld (0dd19h),a		;30a8
	ld a,(0c938h)		;30ab
	cp 001h		;30ae
	jr z,L_30CB		;30b0
	call L_30D2		;30b2
L_30B5:
	call 002d7h		;30b5   ; -> nucleo L_02D7
	di			;30b8
	ld a,0c9h		;30b9
	ld (00038h),a		;30bb
	call L_20C4		;30be
	call L_20D2		;30c1
	xor a			;30c4
	ld (0dd1eh),a		;30c5
	jp L_22A1		;30c8
L_30CB:
	ld a,0ffh		;30cb
	ld (0dd11h),a		;30cd
	jr L_30B5		;30d0
L_30D2:
	call 002d7h		;30d2   ; -> nucleo L_02D7
	xor a			;30d5
	ld (0c018h),a		;30d6
	ld (0c800h),a		;30d9
	ld (0c801h),a		;30dc
	call L_4DFB		;30df
	call L_3479		;30e2
	ret			;30e5
L_30E6:
	ld hl,05053h		;30e6
	ld bc,0601eh		;30e9
	ld a,022h		;30ec
	ld d,000h		;30ee
	call 006c3h		;30f0   ; -> nucleo L_06C3
	ld hl,05053h		;30f3
	ld de,0601eh		;30f6
	ld c,003h		;30f9
	ld a,000h		;30fb
	call 00644h		;30fd   ; -> nucleo L_0644
	ld hl,03136h		;3100
	ld bc,00102h		;3103
	call 014b8h		;3106   ; -> nucleo L_14B8
	ld hl,03140h		;3109
	ld bc,00f02h		;310c
	call 014b8h		;310f   ; -> nucleo L_14B8
	ret			;3112
L_3113:
	ld a,(0c939h)		;3113
	ld hl,03132h		;3116
	call 0033dh		;3119   ; -> nucleo L_033D
	ld bc,00f02h		;311c
	call 014b8h		;311f   ; -> nucleo L_14B8
	ld a,(0c938h)		;3122
	ld hl,03132h		;3125
	call 0033dh		;3128   ; -> nucleo L_033D
	ld bc,00102h		;312b
	call 014b8h		;312e   ; -> nucleo L_14B8
	ret			;3131

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3132..0x314c  (26 bytes)
DATA_3132:
	defb 036h,031h,040h,031h,060h,058h,001h,002h,079h,09ah,003h,095h,09ch,0ffh,060h,064h	; 3132  61@1`X..y.....`d
	defb 0d5h,0ech,0beh,0fch,07fh,086h,003h,095h,09ch,0ffh	; 3142  ..........

; ======================================================================
; CODIGO 0x314c..0x3245  (249 bytes)
; ======================================================================


L_314C:
	call L_3162		;314c
L_314F:
	xor a			;314f
	ld (0c805h),a		;3150
	ei			;3153
	call L_3170		;3154
	ei			;3157
	call 00227h		;3158   ; -> nucleo L_0227
	ld a,(0c817h)		;315b
	or a			;315e
	jr z,L_314F		;315f
	ret			;3161
L_3162:
	call L_2420		;3162
	xor a			;3165
	ld (0c800h),a		;3166
	ld (0c801h),a		;3169
	ld (0c817h),a		;316c
	ret			;316f
L_3170:
	call 00f51h		;3170   ; -> nucleo L_0F51
	ld a,(0c800h)		;3173
	call 00333h		;3176   ; -> nucleo L_0333
	adc a,a			;3179
	ld sp,l31a8h		;317a
	xor (hl)			;317d
	ld sp,l31b4h		;317e
	cp 031h		;3181
	and h			;3183
	ld (032eeh),a		;3184
	ld c,h			;3187
	inc sp			;3188
	adc a,d			;3189
	inc sp			;318a
	and a			;318b
	inc sp			;318c
	cp (hl)			;318d
	inc sp			;318e
	call 0047fh		;318f   ; -> nucleo L_047F
	call 00450h		;3192   ; -> nucleo L_0450
	xor a			;3195
	call 004a4h		;3196   ; -> nucleo L_04A4
	call 004ech		;3199   ; -> nucleo L_04EC
	call 00e74h		;319c   ; -> nucleo L_0E74
	call 00473h		;319f   ; -> nucleo L_0473
	call 00252h		;31a2   ; -> nucleo L_0252
	jp 00c56h		;31a5   ; -> nucleo L_0C56
L_31A8:
	call L_28E2		;31a8
	jp 00c5bh		;31ab   ; -> nucleo L_0C5B
	call L_2F3F		;31ae
	jp 00c5bh		;31b1   ; -> nucleo L_0C5B
L_31B4:
	ld a,(0c801h)		;31b4
	dec a			;31b7
	jr z,L_31E1		;31b8
	dec a			;31ba
	jr z,L_31EE		;31bb
	ld a,004h		;31bd
	call 002f0h		;31bf   ; -> nucleo L_02F0
	call 0047fh		;31c2   ; -> nucleo L_047F
	call 00450h		;31c5   ; -> nucleo L_0450
	xor a			;31c8
	call 004a4h		;31c9   ; -> nucleo L_04A4
	call 00eb0h		;31cc   ; -> nucleo L_0EB0
	call 00ea9h		;31cf   ; -> nucleo L_0EA9
	call 00473h		;31d2   ; -> nucleo L_0473
	ld hl,05830h		;31d5
	call 00edch		;31d8   ; -> nucleo L_0EDC
	call 00f04h		;31db   ; -> nucleo L_0F04
	jp 00c66h		;31de   ; -> nucleo L_0C66
L_31E1:
	ld a,(0ca10h)		;31e1
	or a			;31e4
	ret nz			;31e5
	ld a,001h		;31e6
	ld (0c807h),a		;31e8
	jp 00c66h		;31eb   ; -> nucleo L_0C66
L_31EE:
	ld hl,0c807h		;31ee
	dec (hl)			;31f1
	ret nz			;31f2
	ld a,006h		;31f3
	call 00d20h		;31f5   ; -> nucleo L_0D20
	call 00450h		;31f8   ; -> nucleo L_0450
	jp 00c5bh		;31fb   ; -> nucleo L_0C5B
	ld a,(0c801h)		;31fe
	call 00333h		;3201   ; -> nucleo L_0333
	inc d			;3204
	ld (l321ch),a		;3205
	ld (hl),032h		;3208
	ld b,l			;320a
	ld (0325bh),a		;320b
	ld (hl),d			;320e
	ld (03284h),a		;320f
	sbc a,c			;3212
	ld (01e3eh),a		;3213
	ld (0c807h),a		;3216
	jp 00c66h		;3219   ; -> nucleo L_0C66
L_321C:
	call L_3ABE		;321c
	ld a,001h		;321f
	ld de,07707h		;3221
	call 004adh		;3224   ; -> nucleo L_04AD
	ld hl,0583ah		;3227
	call 00edch		;322a   ; -> nucleo L_0EDC
	call 00f04h		;322d   ; -> nucleo L_0F04
	call 00252h		;3230   ; -> nucleo L_0252
	jp 00c66h		;3233   ; -> nucleo L_0C66
	ld a,(0ca10h)		;3236
	and a			;3239
	jp nz,L_3AF3		;323a
	ld a,001h		;323d
	ld (0c807h),a		;323f
	jp 00c66h		;3242   ; -> nucleo L_0C66

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3245..0x345d  (536 bytes)
DATA_3245:
	defb 0cdh,0f3h,03ah,021h,007h,0c8h,035h,0c0h,0cdh,039h,03bh,0cdh,050h,004h,03eh,001h	; 3245  ..:!..5..9..P.>.
	defb 032h,007h,0c8h,0c3h,066h,00ch,021h,007h,0c8h,035h,0c0h,0cdh,0b0h,00eh,0cdh,0a9h	; 3255  2...f.!..5......
	defb 00eh,021h,044h,058h,0cdh,0dch,00eh,0cdh,004h,00fh,0c3h,066h,00ch,03ah,010h,0cah	; 3265  .!DX.......f.:..
	defb 0b7h,0c0h,03eh,0f5h,0cdh,0f0h,002h,03eh,078h,032h,007h,0c8h,0c3h,066h,00ch,021h	; 3275  ..>....>x2...f.!
	defb 007h,0c8h,035h,0c0h,03eh,006h,0cdh,020h,00dh,0cdh,050h,004h,03eh,078h,032h,007h	; 3285  ..5.>.. ..P.>x2.
	defb 0c8h,0c3h,066h,00ch,021h,007h,0c8h,035h,0c0h,0cdh,0e1h,002h,0c3h,05bh,00ch,03ah	; 3295  ..f.!..5.....[.:
	defb 001h,0c8h,0cdh,033h,003h,0b4h,032h,0bfh,032h,0ceh,032h,0d9h,032h,0e6h,032h,03eh	; 32a5  ...3..2.2.2.2.2>
	defb 005h,0cdh,0f0h,002h,0cdh,0eah,03eh,0c3h,066h,00ch,0cdh,007h,03fh,021h,04eh,058h	; 32b5  ......>.f...?!NX
	defb 0cdh,0dch,00eh,0cdh,004h,00fh,0c3h,066h,00ch,0cdh,012h,03fh,03ah,004h,0c8h,0a7h	; 32c5  .......f...?:...
	defb 0c8h,0c3h,066h,00ch,03ah,010h,0cah,0b7h,0c0h,03eh,001h,032h,007h,0c8h,0c3h,066h	; 32d5  ..f.:....>.2...f
	defb 00ch,021h,007h,0c8h,035h,0c0h,0c3h,05bh,00ch,03ah,001h,0c8h,0cdh,033h,003h,0feh	; 32e5  .!..5..[.:...3..
	defb 032h,00dh,033h,021h,033h,031h,033h,044h,033h,0cdh,07eh,03bh,021h,058h,058h,0cdh	; 32f5  2.3!313D3.~.!XX.
	defb 0dch,00eh,0cdh,004h,00fh,0c3h,066h,00ch,0cdh,0b3h,03bh,03ah,052h,0c9h,047h,03ah	; 3305  ......f....:R.G:
	defb 010h,0cah,0b0h,0c0h,03eh,001h,032h,007h,0c8h,0c3h,066h,00ch,0cdh,0b3h,03bh,021h	; 3315  ....>.2...f....!
	defb 007h,0c8h,035h,0c0h,03eh,001h,032h,007h,0c8h,0c3h,066h,00ch,0cdh,0b3h,03bh,021h	; 3325  ..5.>.2...f....!
	defb 007h,0c8h,035h,0c0h,0cdh,0c6h,03ch,03eh,014h,032h,007h,0c8h,0c3h,066h,00ch,021h	; 3335  ..5...<>.2...f.!
	defb 007h,0c8h,035h,0c0h,0c3h,05bh,00ch,03ah,001h,0c8h,03dh,028h,011h,03dh,028h,01dh	; 3345  ..5..[.:..=(.=(.
	defb 03dh,028h,02ah,03eh,03fh,0cdh,0f0h,002h,0cdh,0ddh,03ch,0c3h,066h,00ch,0cdh,000h	; 3355  =(*>?.....<.f...
	defb 03dh,03ah,004h,0c8h,0a7h,0c8h,0afh,032h,007h,0c8h,0c3h,066h,00ch,0cdh,088h,03dh	; 3365  =:.....2...f...=
	defb 03ah,004h,0c8h,0a7h,0c8h,03eh,01eh,032h,007h,0c8h,0c3h,066h,00ch,021h,007h,0c8h	; 3375  :....>.2...f.!..
	defb 035h,0c0h,0c3h,05bh,00ch,03ah,001h,0c8h,03dh,028h,00ch,03eh,001h,032h,02dh,0c9h	; 3385  5..[.:..=(.>.2-.
	defb 0afh,032h,02eh,0c9h,0c3h,066h,00ch,0cdh,0c5h,02bh,03ah,02dh,0c9h,0b7h,0c0h,0c3h	; 3395  .2...f...+:-....
	defb 05bh,00ch,03ah,001h,0c8h,03dh,028h,006h,0cdh,065h,03fh,0c3h,066h,00ch,0cdh,072h	; 33a5  [.:..=(..e?.f..r
	defb 03fh,03ah,061h,0c9h,0b7h,0c0h,0c3h,05bh,00ch,03ah,001h,0c8h,0cdh,033h,003h,0d2h	; 33b5  ?:a....[.:...3..
	defb 033h,0e2h,033h,0f6h,033h,0feh,033h,023h,034h,035h,034h,052h,034h,0afh,032h,03ah	; 33c5  3.3.3.3#454R4.2:
	defb 0c9h,032h,031h,0c9h,0cdh,006h,046h,0cdh,097h,041h,0c3h,066h,00ch,0cdh,043h,046h	; 33d5  .21...F..A.f..CF
	defb 03ah,084h,0c9h,0a7h,0c0h,021h,03ah,0c9h,034h,03eh,00ah,032h,007h,0c8h,0c3h,066h	; 33e5  :....!:.4>.2...f
	defb 00ch,021h,007h,0c8h,035h,0c0h,0c3h,066h,00ch,0cdh,0ach,041h,03ah,085h,0c9h,0a7h	; 33f5  .!..5..f...A:...
	defb 0c0h,021h,031h,0c9h,034h,07eh,0feh,008h,030h,00ch,03eh,001h,032h,001h,0c8h,032h	; 3405  .!1.4~..0.>.2..2
	defb 084h,0c9h,032h,085h,0c9h,0c9h,03eh,03ch,032h,007h,0c8h,0c3h,066h,00ch,021h,007h	; 3415  ..2...><2...f.!.
	defb 0c8h,035h,0c0h,03eh,0f5h,0cdh,0f0h,002h,03eh,06eh,032h,007h,0c8h,0c3h,066h,00ch	; 3425  .5.>....>n2...f.
	defb 021h,007h,0c8h,035h,0c0h,03eh,008h,0cdh,020h,00dh,0cdh,050h,004h,03eh,032h,0cdh	; 3435  !..5.>.. ..P.>2.
	defb 033h,002h,0cdh,0e1h,002h,03eh,028h,032h,007h,0c8h,0c3h,066h,00ch,021h,007h,0c8h	; 3445  3....>(2...f.!..
	defb 035h,0c0h,03eh,001h,032h,017h,0c8h,0c9h	; 3455  5.>.2...

; ======================================================================
; CODIGO 0x345d..0x35fd  (416 bytes)
; ======================================================================


L_345D:
	ld de,0050ah		;345d
	ld h,00eh		;3460
	call L_3A83		;3462
	call L_26A6		;3465
	call 009eeh		;3468   ; -> nucleo L_09EE
	xor a			;346b
	ld (0c800h),a		;346c
	ld (0c801h),a		;346f
	ld (0c817h),a		;3472
	ld (0ca10h),a		;3475
	ret			;3478
L_3479:
	ld a,001h		;3479
	ld (0c93eh),a		;347b
	call L_345D		;347e
	call 009d2h		;3481   ; -> nucleo L_09D2
L_3484:
	ei			;3484
	xor a			;3485
	ld (0c805h),a		;3486
	call L_3499		;3489
L_348C:
	ld a,(0c805h)		;348c
	and a			;348f
	jr z,L_348C		;3490
	ld a,(0c817h)		;3492
	or a			;3495
	jr z,L_3484		;3496
	ret			;3498
L_3499:
	call 00f51h		;3499   ; -> nucleo L_0F51
	ld a,(0c800h)		;349c
	call 00333h		;349f   ; -> nucleo L_0333
	xor d			;34a2
	inc (hl)			;34a3
	jp z,0fb34h		;34a4
	inc (hl)			;34a7
	ld c,b			;34a8
	dec (hl)			;34a9
	ld a,(0c801h)		;34aa
	dec a			;34ad
	jr z,L_34BF		;34ae
	call L_542D		;34b0
	ld hl,0586ch		;34b3
	call 00edch		;34b6   ; -> nucleo L_0EDC
	call 00f04h		;34b9   ; -> nucleo L_0F04
	jp 00c66h		;34bc   ; -> nucleo L_0C66
L_34BF:
	call L_5437		;34bf
	ld a,(0c92fh)		;34c2
	or a			;34c5
	ret nz			;34c6
	jp 00c5bh		;34c7   ; -> nucleo L_0C5B
	ld a,(0c801h)		;34ca
	dec a			;34cd
	jr z,L_34EE		;34ce
	call 0047fh		;34d0   ; -> nucleo L_047F
	call 00450h		;34d3   ; -> nucleo L_0450
	call 0059fh		;34d6   ; -> nucleo L_059F
	call 00eb0h		;34d9   ; -> nucleo L_0EB0
	call 00ea9h		;34dc   ; -> nucleo L_0EA9
	call 00473h		;34df   ; -> nucleo L_0473
	ld hl,05876h		;34e2
	call 00edch		;34e5   ; -> nucleo L_0EDC
	call 00f04h		;34e8   ; -> nucleo L_0F04
	jp 00c66h		;34eb   ; -> nucleo L_0C66
L_34EE:
	ld a,(0ca10h)		;34ee
	or a			;34f1
	ret nz			;34f2
	ld a,005h		;34f3
	call 00d20h		;34f5   ; -> nucleo L_0D20
	jp 00c5bh		;34f8   ; -> nucleo L_0C5B
	ld a,(0c801h)		;34fb
	dec a			;34fe
	jr z,L_352F		;34ff
	call 0047fh		;3501   ; -> nucleo L_047F
	call 00450h		;3504   ; -> nucleo L_0450
	ld hl,0385dh		;3507
	push hl			;350a
	call 00520h		;350b   ; -> nucleo L_0520
	pop hl			;350e
	call 00e88h		;350f   ; -> nucleo L_0E88
	ld hl,08000h		;3512
	ld de,02030h		;3515
	ld bc,03860h		;3518
	ld a,003h		;351b
	call 006ffh		;351d   ; -> nucleo L_06FF
	call 00473h		;3520   ; -> nucleo L_0473
	ld hl,05880h		;3523
	call 00edch		;3526   ; -> nucleo L_0EDC
	call 00f04h		;3529   ; -> nucleo L_0F04
	jp 00c66h		;352c   ; -> nucleo L_0C66
L_352F:
	ld a,(0ca10h)		;352f
	and a			;3532
	ret nz			;3533
	ld a,005h		;3534
	call 00d20h		;3536   ; -> nucleo L_0D20
	ld hl,00000h		;3539
	ld (035fdh),hl		;353c
	ld hl,00100h		;353f
	ld (035ffh),hl		;3542
	jp 00c5bh		;3545   ; -> nucleo L_0C5B
	ld a,(0c801h)		;3548
	dec a			;354b
	jr z,L_3587		;354c
	ld a,001h		;354e
	ld (0c802h),a		;3550
	call 0047fh		;3553   ; -> nucleo L_047F
	call 00450h		;3556   ; -> nucleo L_0450
	ld hl,03882h		;3559
	push hl			;355c
	call 00520h		;355d   ; -> nucleo L_0520
	pop hl			;3560
	call 00e88h		;3561   ; -> nucleo L_0E88
	call L_37FC		;3564
	call L_384B		;3567
	call L_36DF		;356a
	call 00473h		;356d   ; -> nucleo L_0473
	call 00499h		;3570   ; -> nucleo L_0499
	xor a			;3573
	ld (0c804h),a		;3574
	ld (0c940h),a		;3577
	inc a			;357a
	ld (0c941h),a		;357b
	ld hl,00000h		;357e
	ld (0c807h),hl		;3581
	jp 00c66h		;3584   ; -> nucleo L_0C66
L_3587:
	call L_35AF		;3587
	call L_37E6		;358a
	call L_35F1		;358d
	call L_372A		;3590
	call L_3643		;3593
	call L_360D		;3596
	call L_3655		;3599
	ld a,(0c804h)		;359c
	and a			;359f
	ret z			;35a0
	call 0048eh		;35a1   ; -> nucleo L_048E
	ld a,005h		;35a4
	call 00d20h		;35a6   ; -> nucleo L_0D20
	ld a,001h		;35a9
	ld (0c817h),a		;35ab
	ret			;35ae
L_35AF:
	ld hl,(0c807h)		;35af
	inc hl			;35b2
	ld (0c807h),hl		;35b3
	ld de,00040h		;35b6
	call 00b84h		;35b9   ; -> nucleo L_0B84
	jr z,L_35EA		;35bc
	ld de,000c2h		;35be
	call 00b84h		;35c1   ; -> nucleo L_0B84
	jr z,$+61		;35c4
	ld de,000c8h		;35c6
	call 00b84h		;35c9   ; -> nucleo L_0B84
	jr z,L_35E5		;35cc
	ld de,000e8h		;35ce
	call 00b84h		;35d1   ; -> nucleo L_0B84
	jr z,L_35EA		;35d4
	ld de,000f8h		;35d6
	call 00b84h		;35d9   ; -> nucleo L_0B84
	jr z,L_35DF		;35dc
	ret			;35de
L_35DF:
	ld a,001h		;35df
	ld (0c804h),a		;35e1
	ret			;35e4
L_35E5:
	ld hl,00400h		;35e5
	jr L_35ED		;35e8
L_35EA:
	ld hl,00000h		;35ea
L_35ED:
	ld (035ffh),hl		;35ed
	ret			;35f0
L_35F1:
	ld hl,(035fdh)		;35f1
	ld de,(035ffh)		;35f4
	add hl,de			;35f8
	ld (035fdh),hl		;35f9
	ret			;35fc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x35fd..0x3601  (4 bytes)
DATA_35FD:
	defb 000h,000h,0c0h,000h	; 35fd

; ======================================================================
; CODIGO 0x3601..0x3640  (63 bytes)
; ======================================================================


L_3601:
	xor a			;3601
	ld (0c942h),a		;3602
	inc a			;3605
	ld (0c940h),a		;3606
	ld (0c941h),a		;3609
	ret			;360c
L_360D:
	ld hl,0c941h		;360d
	dec (hl)			;3610
	ret nz			;3611
	ld (hl),002h		;3612
	ld a,(0c940h)		;3614
	dec a			;3617
	jr z,L_3622		;3618
	ld hl,0c944h		;361a
	ld a,(hl)			;361d
	xor 001h		;361e
	ld (hl),a			;3620
	ret			;3621
L_3622:
	ld hl,0c942h		;3622
	ld a,(hl)			;3625
	inc (hl)			;3626
	cp 003h		;3627
	jr z,L_3636		;3629
	ld hl,03640h		;362b
	call 00329h		;362e   ; -> nucleo L_0329
	ld a,(hl)			;3631
	ld (0c944h),a		;3632
	ret			;3635
L_3636:
	ld a,002h		;3636
	ld (0c940h),a		;3638
	xor a			;363b
	ld (0c944h),a		;363c
	ret			;363f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3640..0x3643  (3 bytes)
DATA_3640:
	defb 002h,003h,002h	; 3640

; ======================================================================
; CODIGO 0x3643..0x36a3  (96 bytes)
; ======================================================================


L_3643:
	ld b,00ah		;3643
	ld hl,038b2h		;3645
L_3648:
	ld e,(hl)			;3648
	inc hl			;3649
	ld d,(hl)			;364a
	inc hl			;364b
	ld (hl),e			;364c
	inc hl			;364d
	ld (hl),d			;364e
	inc hl			;364f
	inc hl			;3650
	inc hl			;3651
	djnz L_3648		;3652
	ret			;3654
L_3655:
	call L_3665		;3655
L_3658:
	ld hl,0d600h		;3658
	ld de,06e00h		;365b
	ld bc,00080h		;365e
	call 003e1h		;3661   ; -> nucleo L_03E1
	ret			;3664
L_3665:
	ld hl,035feh		;3665
	ld a,0c0h		;3668
	sub (hl)			;366a
	add a,01ah		;366b
	ld (0c943h),a		;366d
	ld hl,036a3h		;3670
	cp 040h		;3673
	jr c,L_3689		;3675
	cp 0b8h		;3677
	jr nc,L_3689		;3679
	ld a,(0c944h)		;367b
	ld hl,036afh		;367e
	add a,a			;3681
	add a,a			;3682
	ld c,a			;3683
	add a,a			;3684
	add a,c			;3685
	call 00329h		;3686   ; -> nucleo L_0329
L_3689:
	ld de,0d600h		;3689
	ld b,004h		;368c
L_368E:
	ld a,(hl)			;368e
	ld (de),a			;368f
	inc de			;3690
	inc hl			;3691
	ld a,(0c943h)		;3692
	add a,(hl)			;3695
	ld (de),a			;3696
	inc de			;3697
	inc hl			;3698
	ld a,(hl)			;3699
	ld (de),a			;369a
	inc de			;369b
	inc hl			;369c
	xor a			;369d
	ld (de),a			;369e
	inc de			;369f
	djnz L_368E		;36a0
	ret			;36a2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x36a3..0x36df  (60 bytes)
DATA_36A3:
	defb 0e0h,000h,000h,0e0h,000h,000h,0e0h,000h,000h,0e0h,000h,000h,048h,000h,000h,048h	; 36a3  ............H..H
	defb 000h,004h,0e0h,000h,000h,0e0h,000h,000h,048h,002h,008h,048h,002h,00ch,0e0h,000h	; 36b3  ........H..H....
	defb 000h,0e0h,000h,000h,048h,00bh,010h,048h,00bh,014h,0e0h,000h,000h,0e0h,000h,000h	; 36c3  ....H..H........
	defb 048h,008h,018h,048h,008h,01ch,048h,018h,020h,048h,018h,024h	; 36d3  H..H..H. H.$

; ======================================================================
; CODIGO 0x36df..0x3729  (74 bytes)
; ======================================================================


L_36DF:
	xor a			;36df
	ld (0faf6h),a		;36e0
	ld hl,038ech		;36e3
	ld de,07800h		;36e6
	ld bc,00140h		;36e9
	call 003e1h		;36ec   ; -> nucleo L_03E1
	ld hl,06c00h		;36ef
	ld bc,00010h		;36f2
	ld a,001h		;36f5
	call 00c33h		;36f7   ; -> nucleo L_0C33
	ld hl,06c10h		;36fa
	ld bc,00010h		;36fd
	ld a,042h		;3700
	call 00c33h		;3702   ; -> nucleo L_0C33
	ld hl,06c20h		;3705
	ld bc,00010h		;3708
	ld a,001h		;370b
	call 00c33h		;370d   ; -> nucleo L_0C33
	ld hl,06c30h		;3710
	ld bc,00010h		;3713
	ld a,042h		;3716
	call 00c33h		;3718   ; -> nucleo L_0C33
	ld hl,0d600h		;371b
	ld b,080h		;371e
	ld a,0e0h		;3720
L_3722:
	ld (hl),a			;3722
	inc hl			;3723
	djnz L_3722		;3724
	jp L_3658		;3726

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3729..0x372a  (1 bytes)
DATA_3729:
	defb 0c9h	; 3729

; ======================================================================
; CODIGO 0x372a..0x3837  (269 bytes)
; ======================================================================


L_372A:
	ld a,001h		;372a
	ld (0d700h),a		;372c
	ld hl,04020h		;372f
	ld (0d701h),hl		;3732
	ld bc,00300h		;3735
	ld hl,038b3h		;3738
	call L_377E		;373b
	ld bc,00338h		;373e
	ld hl,038ddh		;3741
	call L_377E		;3744
	ld a,005h		;3747
	ld (0d700h),a		;3749
	ld hl,05038h		;374c
	ld (0d701h),hl		;374f
	ld bc,00418h		;3752
	ld hl,038c5h		;3755
	call L_377E		;3758
	ld hl,035feh		;375b
	ld a,0c0h		;375e
	sub (hl)			;3760
	ld d,a			;3761
	ld e,050h		;3762
	ld hl,0c000h		;3764
	ld bc,04020h		;3767
	ld a,0d8h		;376a
	call 00743h		;376c   ; -> nucleo L_0743
	ld hl,05050h		;376f
	ld de,04038h		;3772
	ld bc,08020h		;3775
	ld a,001h		;3778
	call 006ffh		;377a   ; -> nucleo L_06FF
	ret			;377d
L_377E:
	push bc			;377e
	ld a,(hl)			;377f
	and 0feh		;3780
	ld b,a			;3782
	inc hl			;3783
	inc hl			;3784
	ld a,(hl)			;3785
	and 0feh		;3786
	cp b			;3788
	push hl			;3789
	ld a,b			;378a
	call nz,L_379B		;378b
	pop hl			;378e
	pop bc			;378f
	ld a,c			;3790
	add a,008h		;3791
	ld c,a			;3793
	inc hl			;3794
	inc hl			;3795
	inc hl			;3796
	inc hl			;3797
	djnz L_377E		;3798
	ret			;379a
L_379B:
	cp 082h		;379b
	jr nc,L_37B4		;379d
	ld h,a			;379f
	ld l,c			;37a0
	ld a,(0d701h)		;37a1
	add a,c			;37a4
	ld e,a			;37a5
	ld a,(0d702h)		;37a6
	ld d,a			;37a9
	ld bc,08008h		;37aa
	ld a,(0d700h)		;37ad
	call 006ffh		;37b0   ; -> nucleo L_06FF
	ret			;37b3
L_37B4:
	ld h,a			;37b4
	ld l,c			;37b5
	ld c,a			;37b6
	ld a,(0d701h)		;37b7
	add a,l			;37ba
	ld e,a			;37bb
	ld a,(0d702h)		;37bc
	ld d,a			;37bf
	ld a,c			;37c0
	neg		;37c1
	ld b,a			;37c3
	ld c,008h		;37c4
	ld a,001h		;37c6
	push hl			;37c8
	push de			;37c9
	push bc			;37ca
	ld a,(0d700h)		;37cb
	call 006ffh		;37ce   ; -> nucleo L_06FF
	pop bc			;37d1
	pop de			;37d2
	pop hl			;37d3
	ld h,000h		;37d4
	ld a,(0d702h)		;37d6
	add a,b			;37d9
	ld d,a			;37da
	ld a,080h		;37db
	sub b			;37dd
	ld b,a			;37de
	ld a,(0d700h)		;37df
	call 006ffh		;37e2   ; -> nucleo L_06FF
	ret			;37e5
L_37E6:
	ld hl,038b0h		;37e6
	ld b,00ah		;37e9
L_37EB:
	ld e,(hl)			;37eb
	inc hl			;37ec
	ld d,(hl)			;37ed
	inc hl			;37ee
	ld a,(hl)			;37ef
	add a,e			;37f0
	ld (hl),a			;37f1
	inc hl			;37f2
	ld a,(hl)			;37f3
	adc a,d			;37f4
	ld (hl),a			;37f5
	inc hl			;37f6
	inc hl			;37f7
	inc hl			;37f8
	djnz L_37EB		;37f9
	ret			;37fb
L_37FC:
	ld bc,00a00h		;37fc
	ld hl,03837h		;37ff
L_3802:
	push hl			;3802
	push bc			;3803
	call L_380F		;3804
	pop bc			;3807
	pop hl			;3808
	inc hl			;3809
	inc hl			;380a
	inc c			;380b
	djnz L_3802		;380c
	ret			;380e
L_380F:
	ld b,(hl)			;380f
	inc l			;3810
	ld a,(hl)			;3811
	exx			;3812
	ld b,a			;3813
	exx			;3814
	ld a,c			;3815
	add a,a			;3816
	add a,a			;3817
	add a,a			;3818
	ld e,a			;3819
	add a,020h		;381a
	ld l,a			;381c
	ld h,0c0h		;381d
	ld d,000h		;381f
	ld c,008h		;3821
	exx			;3823
L_3824:
	exx			;3824
	push bc			;3825
	push hl			;3826
	push de			;3827
	ld a,007h		;3828
	call 006ffh		;382a   ; -> nucleo L_06FF
	pop de			;382d
	pop hl			;382e
	pop bc			;382f
	ld a,d			;3830
	add a,b			;3831
	ld d,a			;3832
	exx			;3833
	djnz L_3824		;3834
	ret			;3836

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3837..0x384b  (20 bytes)
DATA_3837:
	defb 010h,010h,010h,010h,008h,020h,020h,008h,008h,020h,020h,008h,008h,020h,008h,020h	; 3837  .....  ..  .. .
	defb 040h,004h,008h,020h	; 3847

; ======================================================================
; CODIGO 0x384b..0x385d  (18 bytes)
; ======================================================================


L_384B:
	ld hl,038b4h		;384b
	ld b,00ah		;384e
L_3850:
	ld (hl),080h		;3850
	inc hl			;3852
	ld (hl),080h		;3853
	inc hl			;3855
	inc hl			;3856
	inc hl			;3857
	inc hl			;3858
	inc hl			;3859
	djnz L_3850		;385a
	ret			;385c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x385d..0x3a2c  (463 bytes)
DATA_385D:
	defb 001h,077h,007h,003h,027h,005h,004h,006h,002h,005h,023h,004h,008h,030h,002h,009h	; 385d  .w..'.....#..0..
	defb 052h,004h,00ah,021h,001h,00bh,075h,006h,00ch,063h,004h,00dh,041h,003h,00eh,031h	; 386d  R..!..u..c..A..1
	defb 002h,00fh,000h,000h,0ffh,001h,077h,007h,002h,006h,004h,003h,005h,000h,004h,006h	; 387d  ......w.........
	defb 002h,005h,001h,000h,006h,074h,006h,007h,070h,005h,008h,065h,005h,009h,043h,003h	; 388d  .....t..p..e..C.
	defb 00ah,032h,002h,00bh,020h,000h,00ch,030h,000h,00dh,040h,001h,00eh,060h,002h,00fh	; 389d  .2.. ..0..@..`..
	defb 000h,000h,0ffh,000h,0ffh,000h,000h,000h,000h,080h,0feh,000h,000h,000h,000h,000h	; 38ad  ................
	defb 000h,000h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,000h,0fdh,000h,000h,000h	; 38bd  ................
	defb 000h,000h,0fch,000h,000h,000h,000h,000h,0fah,000h,000h,000h,000h,000h,000h,000h	; 38cd  ................
	defb 000h,000h,000h,000h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 38dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 38ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,002h,006h,016h,08ch,07ah,014h,000h,000h,000h	; 38fd  ...........z....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 390d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,002h,006h,08eh,0fch,0feh,034h,000h,000h,000h	; 391d  ............4...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,003h,000h,000h,000h,000h	; 392d  ................
	defb 000h,000h,000h,000h,002h,004h,000h,00eh,016h,075h,06eh,09ch,0f4h,000h,000h,000h	; 393d  .........un.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,003h,003h,000h,001h,000h,000h	; 394d  ................
	defb 000h,000h,000h,000h,002h,004h,004h,00eh,00eh,00fh,09eh,0fch,0f4h,000h,000h,000h	; 395d  ................
	defb 000h,000h,000h,000h,001h,007h,006h,00dh,01bh,017h,057h,059h,00eh,047h,001h,000h	; 396d  ..........WY.G..
	defb 000h,000h,000h,000h,0c0h,0f0h,038h,0ceh,0e7h,0f7h,0e7h,0ceh,019h,0f4h,0a5h,000h	; 397d  ......8.........
	defb 000h,000h,000h,000h,001h,007h,007h,00eh,01ch,018h,058h,05eh,00fh,047h,001h,000h	; 398d  ..........X^.G..
	defb 000h,000h,000h,000h,0c2h,0f0h,0f8h,03eh,01fh,00fh,01fh,03eh,0fdh,0f4h,0a5h,000h	; 399d  .......>...>....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 39ad  ................
	defb 000h,000h,000h,000h,001h,000h,001h,003h,003h,003h,039h,033h,00ch,007h,00bh,000h	; 39bd  ..........93....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 39cd  ................
	defb 000h,000h,000h,000h,001h,001h,000h,000h,004h,01ch,03eh,03ch,00fh,007h,00bh,000h	; 39dd  ..........><....
	defb 000h,000h,078h,07eh,087h,031h,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,002h,0ffh,000h	; 39ed  ..x~.1..........
	defb 000h,000h,000h,000h,000h,0c0h,0e0h,07ch,087h,0f9h,0c3h,0beh,078h,0c0h,000h,000h	; 39fd  .......|....x...
	defb 000h,000h,078h,07eh,0ffh,0cfh,001h,000h,000h,000h,000h,000h,002h,0ffh,0ffh,000h	; 3a0d  ..x~............
	defb 000h,000h,000h,000h,000h,0c0h,060h,0fch,07fh,007h,03fh,07eh,0f8h,0c0h,000h	; 3a1d  ......`...?~...

; ======================================================================
; CODIGO 0x3a2c..0x3b39  (269 bytes)
; ======================================================================


L_3A2C:
	call L_3AAD		;3a2c
	ld de,004e0h		;3a2f
	ld h,017h		;3a32
	call L_3A83		;3a34
	ld de,004f8h		;3a37
	ld h,010h		;3a3a
	call L_3A8C		;3a3c
	ld a,080h		;3a3f
	ld (08002h),a		;3a41
	ld hl,08000h		;3a44
	call 00a30h		;3a47   ; -> nucleo L_0A30
	ld de,004d0h		;3a4a
	ld h,00fh		;3a4d
	call L_3A8C		;3a4f
	call 00804h		;3a52   ; -> nucleo L_0804
	ld a,00eh		;3a55
	call 00894h		;3a57   ; -> nucleo L_0894
	ld a,00fh		;3a5a
	call 008a2h		;3a5c   ; -> nucleo L_08A2
	call 008c0h		;3a5f   ; -> nucleo L_08C0
	ld de,004b6h		;3a62
	ld h,019h		;3a65
	call L_3A8C		;3a67
	ld a,00ch		;3a6a
	call 00894h		;3a6c   ; -> nucleo L_0894
	ld a,00dh		;3a6f
	call 008a2h		;3a71   ; -> nucleo L_08A2
	call 008c0h		;3a74   ; -> nucleo L_08C0
	ld de,0051ah		;3a77
	ld h,01ch		;3a7a
	call L_3A8C		;3a7c
	call 00810h		;3a7f   ; -> nucleo L_0810
	ret			;3a82
L_3A83:
	call L_3A8C		;3a83
	ld hl,08000h		;3a86
	jp 00a30h		;3a89   ; -> nucleo L_0A30
L_3A8C:
	push hl			;3a8c
	push de			;3a8d
	ld a,0c9h		;3a8e
	ld (00038h),a		;3a90
	ld de,08000h		;3a93
	ld c,01ah		;3a96
	call 0f37dh		;3a98   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	pop de			;3a9b
	pop hl			;3a9c
	ld l,000h		;3a9d
	ld c,02fh		;3a9f
	call 0f37dh		;3aa1   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	call 009d2h		;3aa4   ; -> nucleo L_09D2
	ld a,0c3h		;3aa7
	ld (00038h),a		;3aa9
	ret			;3aac
L_3AAD:
	xor a			;3aad
	ld (0faf6h),a		;3aae
	ld hl,0621fh		;3ab1
	ld de,07800h		;3ab4
	ld bc,00120h		;3ab7
	call 003e1h		;3aba   ; -> nucleo L_03E1
	ret			;3abd
L_3ABE:
	ld a,(0c93eh)		;3abe
	cp 002h		;3ac1
	call z,L_6428		;3ac3
	call 00c1ch		;3ac6   ; -> nucleo L_0C1C
	call 00e57h		;3ac9   ; -> nucleo L_0E57
	ld hl,08000h		;3acc
	ld de,04020h		;3acf
	ld bc,08050h		;3ad2
	ld a,(0c93eh)		;3ad5
	cp 002h		;3ad8
	ld a,001h		;3ada
	jr z,L_3AE0		;3adc
	ld a,003h		;3ade
L_3AE0:
	call 006ffh		;3ae0   ; -> nucleo L_06FF
	ld hl,03b52h		;3ae3
	call 00e88h		;3ae6   ; -> nucleo L_0E88
	ld a,006h		;3ae9
	call 00d4fh		;3aeb   ; -> nucleo L_0D4F
	xor a			;3aee
	ld (0c91eh),a		;3aef
	ret			;3af2
L_3AF3:
	ld a,(0c91eh)		;3af3
	dec a			;3af6
	jr z,L_3B04		;3af7
	dec a			;3af9
	jr z,L_3B13		;3afa
	call L_3B25		;3afc
L_3AFF:
	ld hl,0c91eh		;3aff
	inc (hl)			;3b02
	ret			;3b03
L_3B04:
	ld hl,03b77h		;3b04
	call 00bdeh		;3b07   ; -> nucleo L_0BDE
	call L_3B2F		;3b0a
	ret nz			;3b0d
	call L_3B25		;3b0e
	jr L_3AFF		;3b11
L_3B13:
	ld hl,03b77h		;3b13
	call 00bcah		;3b16   ; -> nucleo L_0BCA
	call L_3B2F		;3b19
	ret nz			;3b1c
	call L_3B25		;3b1d
	ld hl,0c91eh		;3b20
	dec (hl)			;3b23
	ret			;3b24
L_3B25:
	call 00bc3h		;3b25   ; -> nucleo L_0BC3
	ld hl,00058h		;3b28
	ld (0c92bh),hl		;3b2b
	ret			;3b2e
L_3B2F:
	ld hl,(0c92bh)		;3b2f
	dec hl			;3b32
	ld (0c92bh),hl		;3b33
	ld a,l			;3b36
	or h			;3b37
	ret			;3b38

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3b39..0x4400  (2247 bytes)
DATA_3B39:
	defb 021h,052h,03bh,0e5h,0cdh,020h,005h,0e1h,0cdh,088h,00eh,03eh,001h,011h,007h,077h	; 3b39  !R... .....>...w
	defb 0cdh,065h,00eh,03eh,006h,0cdh,020h,00dh,0c9h,001h,077h,007h,002h,000h,000h,003h	; 3b49  .e.>.. ...w.....
	defb 010h,000h,004h,021h,000h,005h,031h,000h,006h,042h,000h,007h,000h,000h,008h,010h	; 3b59  ...!..1..B......
	defb 000h,009h,077h,007h,00ah,007h,007h,00bh,070h,007h,00fh,000h,000h,0ffh,007h,060h	; 3b69  ..w.....p......`
	defb 000h,008h,070h,000h,0ffh,021h,020h,040h,011h,000h,000h,001h,050h,080h,03eh,004h	; 3b79  ..p..! @....P.>.
	defb 0cdh,0ffh,006h,0afh,032h,053h,0c9h,032h,055h,0c9h,032h,057h,0c9h,032h,059h,0c9h	; 3b89  ....2S.2U.2W.2Y.
	defb 03eh,002h,032h,054h,0c9h,03eh,003h,032h,056h,0c9h,03eh,001h,032h,058h,0c9h,03eh	; 3b99  >.2T.>.2V.>.2X.>
	defb 001h,032h,052h,0c9h,03eh,080h,032h,051h,0c9h,0c9h,0afh,032h,050h,0c9h,0cdh,0d6h	; 3ba9  .2R.>.2Q...2P...
	defb 03bh,0cdh,0efh,03bh,0cdh,0fch,03bh,0cdh,009h,03ch,0cdh,016h,03ch,03ah,052h,0c9h	; 3bb9  .........<..<:R.
	defb 0b7h,0c8h,03ah,051h,0c9h,0feh,009h,0d0h,0afh,032h,052h,0c9h,0c9h,03ah,052h,0c9h	; 3bc9  ..:Q.....2R..:R.
	defb 0b7h,0c8h,021h,053h,0c9h,034h,07eh,0feh,003h,0d8h,036h,000h,021h,051h,0c9h,035h	; 3bd9  ..!S.4~...6.!Q.5
	defb 03eh,001h,032h,050h,0c9h,0c9h,021h,054h,0c9h,035h,0c0h,036h,002h,021h,055h,0c9h	; 3be9  >.2P..!T.5.6.!U.
	defb 034h,018h,0edh,021h,056h,0c9h,035h,0c0h,036h,003h,021h,057h,0c9h,034h,018h,0e0h	; 3bf9  4..!V.5.6.!W.4..
	defb 021h,058h,0c9h,035h,0c0h,036h,001h,021h,059h,0c9h,034h,018h,0d3h,0cdh,038h,03ch	; 3c09  !X.5.6.!Y.4...8<
	defb 0cdh,047h,03ch,0cdh,05bh,03ch,0cdh,079h,03ch,0cdh,097h,03ch,0cdh,029h,03ch,0c9h	; 3c19  .G<.[<.y<..<.)<.
	defb 021h,050h,000h,011h,020h,040h,001h,050h,080h,03eh,001h,0cdh,0ffh,006h,0c9h,021h	; 3c29  !P.. @.P.>.....!
	defb 000h,000h,011h,050h,000h,001h,050h,080h,03eh,005h,0cdh,0ffh,006h,0c9h,021h,0a0h	; 3c39  ...P..P.>.....!.
	defb 000h,03ah,051h,0c9h,0c6h,018h,057h,01eh,050h,001h,050h,058h,03eh,0d8h,0cdh,043h	; 3c49  .:Q...W.P.PX>..C
	defb 007h,0c9h,03ah,055h,0c9h,0cbh,047h,021h,0d0h,058h,028h,003h,021h,0d0h,070h,03ah	; 3c59  ..:U..G!.X(.!.p:
	defb 051h,0c9h,0c6h,018h,057h,01eh,050h,001h,028h,018h,03eh,0d8h,0cdh,043h,007h,0c9h	; 3c69  Q...W.P.(.>..C..
	defb 03ah,055h,0c9h,0cbh,047h,021h,0d0h,088h,028h,003h,021h,0d0h,090h,03ah,051h,0c9h	; 3c79  :U..G!..(.!..:Q.
	defb 0c6h,060h,057h,01eh,060h,001h,018h,008h,03eh,0d8h,0cdh,043h,007h,0c9h,03ah,055h	; 3c89  .`W.`...>..C..:U
	defb 0c9h,0cbh,047h,020h,014h,03ah,051h,0c9h,0c6h,010h,057h,01eh,090h,021h,0e8h,088h	; 3c99  ..G .:Q...W..!..
	defb 001h,010h,018h,03eh,0d8h,0cdh,043h,007h,0c9h,03ah,051h,0c9h,0c6h,008h,057h,01eh	; 3ca9  ...>..C..:Q...W.
	defb 098h,021h,0f8h,088h,001h,008h,020h,03eh,0d8h,0cdh,043h,007h,0c9h,021h,0a0h,058h	; 3cb9  .!.... >..C..!.X
	defb 03ah,051h,0c9h,0c6h,020h,057h,01eh,058h,001h,028h,020h,03eh,0d8h,0cdh,043h,007h	; 3cc9  :Q.. W.X.( >..C.
	defb 0cdh,029h,03ch,0c9h,0afh,032h,015h,0c8h,0cdh,07fh,004h,0cdh,050h,004h,021h,0bfh	; 3cd9  .)<..2......P.!.
	defb 03eh,0cdh,020h,005h,0cdh,032h,03dh,0cdh,073h,004h,03eh,008h,032h,007h,0c8h,0afh	; 3ce9  >. ..2=.s.>.2...
	defb 032h,004h,0c9h,032h,016h,0c8h,0c9h,021h,007h,0c8h,035h,0c0h,036h,010h,021h,015h	; 3cf9  2..2...!..5.6.!.
	defb 0c8h,034h,07eh,0feh,002h,028h,008h,03dh,0cch,04ah,03dh,0cdh,032h,03dh,0c9h,021h	; 3d09  .4~..(.=.J=.2=.!
	defb 020h,040h,011h,050h,000h,001h,050h,080h,03eh,004h,0cdh,0ffh,006h,0cdh,08eh,004h	; 3d19   @.P..P.>.......
	defb 0afh,032h,016h,0c8h,03ch,032h,004h,0c8h,0c9h,03ah,015h,0c8h,026h,090h,0a7h,028h	; 3d29  .2..<2...:..&..(
	defb 002h,026h,0c8h,02eh,050h,011h,030h,060h,001h,040h,038h,03eh,003h,0cdh,0ffh,006h	; 3d39  .&..P.0`.@8>....
	defb 0c9h,021h,000h,06ch,03eh,001h,001h,060h,000h,0cdh,033h,00ch,021h,070h,03dh,011h	; 3d49  .!.l>..`..3.!p=.
	defb 000h,06eh,001h,018h,000h,0cdh,0e1h,003h,021h,018h,06eh,001h,068h,000h,03eh,0e0h	; 3d59  .n......!.n.h.>.
	defb 0cdh,033h,00ch,0cdh,099h,004h,0c9h,040h,060h,00ch,000h,040h,070h,010h,000h,050h	; 3d69  .3.....@`..@p..P
	defb 060h,014h,000h,050h,070h,018h,000h,060h,060h,01ch,000h,060h,070h,020h,000h,021h	; 3d79  `..Pp..``..`p .!
	defb 007h,0c8h,034h,0cbh,046h,0c8h,0cdh,0beh,03dh,0cdh,0dbh,03dh,0cdh,0f7h,03dh,0c0h	; 3d89  ..4.F...=..=..=.
	defb 0cdh,09dh,03dh,0c9h,02ah,023h,03eh,0edh,05bh,027h,03eh,0edh,04bh,025h,03eh,03eh	; 3d99  ..=.*#>.['>.K%>>
	defb 0c8h,0cdh,043h,007h,0c9h,06fh,026h,000h,06fh,026h,000h,029h,05dh,054h,029h,019h	; 3da9  ..C..o&.o&.)]T).
	defb 011h,029h,03eh,019h,0c9h,03ah,016h,0c8h,0feh,017h,0d0h,03dh,0f8h,0cdh,0aeh,03dh	; 3db9  .)>..:.....=...=
	defb 023h,023h,04eh,023h,046h,023h,05eh,023h,056h,021h,000h,000h,03eh,040h,0cdh,043h	; 3dc9  ##N#F#^#V!..>@.C
	defb 007h,0c9h,03ah,016h,0c8h,0feh,017h,0d0h,0cdh,0aeh,03dh,023h,023h,04eh,023h,046h	; 3dd9  ..:.......=##N#F
	defb 023h,05eh,023h,056h,0ebh,011h,000h,000h,03eh,010h,0cdh,043h,007h,0c9h,021h,016h	; 3de9  #^#V....>..C..!.
	defb 0c8h,07eh,034h,0feh,01ah,030h,014h,0feh,018h,030h,00dh,0cdh,0aeh,03dh,011h,023h	; 3df9  .~4..0...0...=.#
	defb 03eh,001h,006h,000h,0edh,0b0h,0afh,0c9h,0f6h,0ffh,0c9h,03eh,001h,0cdh,0a4h,004h	; 3e09  >..........>....
	defb 0cdh,050h,004h,03eh,001h,032h,004h,0c8h,0b7h,0c9h,000h,000h,000h,000h,000h,000h	; 3e19  .P.>.2..........
	defb 0f8h,0e0h,008h,008h,054h,064h,0f8h,0e0h,008h,008h,055h,063h,0f8h,0e0h,008h,008h	; 3e29  ....Td....Uc....
	defb 056h,062h,0f8h,0e0h,008h,008h,057h,061h,0f8h,0e0h,008h,008h,058h,060h,0f8h,0e8h	; 3e39  Vb....Wa....X`..
	defb 008h,008h,059h,05eh,0f8h,0e8h,008h,008h,05ah,05dh,0f8h,0e8h,008h,008h,05bh,05ch	; 3e49  ..Y^....Z]....[\
	defb 0f8h,0e8h,008h,008h,05ch,05bh,0f8h,0f0h,008h,008h,05dh,059h,0f8h,0f0h,008h,008h	; 3e59  ....\[....]Y....
	defb 05eh,058h,0f8h,0f0h,008h,008h,05fh,057h,0f8h,0f0h,008h,008h,060h,056h,0f8h,0f8h	; 3e69  ^X...._W....`V..
	defb 008h,008h,061h,054h,0f8h,0f8h,008h,008h,062h,052h,0f8h,0f8h,008h,008h,063h,050h	; 3e79  ..aT....bR....cP
	defb 0e8h,0c8h,010h,008h,05fh,04bh,0e8h,0c8h,010h,008h,064h,047h,0e8h,0d0h,010h,010h	; 3e89  ...._K....dG....
	defb 06ch,03dh,0e8h,0e0h,010h,010h,074h,032h,0e8h,0f0h,010h,010h,07bh,02bh,0e8h,0f0h	; 3e99  l=....t2....{+..
	defb 010h,010h,07eh,028h,0e8h,0b0h,018h,018h,078h,028h,0a0h,078h,030h,030h,068h,028h	; 3ea9  ..~(....x(.x00h(
	defb 090h,0a8h,058h,058h,04dh,028h,001h,077h,007h,003h,027h,005h,004h,006h,002h,005h	; 3eb9  ..XXM(.w..'.....
	defb 023h,004h,006h,077h,007h,007h,077h,004h,008h,030h,002h,009h,052h,004h,00ah,021h	; 3ec9  #..w..w..0..R..!
	defb 001h,00bh,075h,006h,00ch,063h,004h,00dh,041h,003h,00eh,031h,002h,00fh,000h,000h	; 3ed9  ..u..c..A..1....
	defb 0ffh,0cdh,01ch,00ch,021h,000h,000h,011h,020h,040h,001h,050h,080h,03eh,003h,0cdh	; 3ee9  ....!... @.P.>..
	defb 0ffh,006h,021h,037h,03fh,0cdh,088h,00eh,03eh,010h,0cdh,04fh,00dh,0c9h,021h,00ch	; 3ef9  ..!7?...>..O..!.
	defb 000h,022h,007h,0c8h,0afh,032h,004h,0c8h,0c9h,021h,007h,0c8h,035h,0c0h,036h,00ch	; 3f09  ."...2...!..5.6.
	defb 023h,034h,07eh,0feh,051h,030h,011h,0c6h,000h,06fh,026h,000h,011h,020h,040h,001h	; 3f19  #4~.Q0...o&.. @.
	defb 050h,080h,03eh,003h,0cdh,0ffh,006h,0c9h,03eh,001h,032h,004h,0c8h,0c9h,001h,077h	; 3f29  P.>.....>.2....w
	defb 007h,002h,002h,000h,003h,027h,005h,004h,016h,003h,005h,023h,004h,006h,005h,001h	; 3f39  .....'.....#....
	defb 007h,073h,007h,008h,060h,004h,009h,070h,000h,00ah,021h,001h,00bh,075h,006h,00ch	; 3f49  .s..`..p..!..u..
	defb 063h,004h,00dh,041h,003h,00eh,031h,002h,00fh,000h,000h,0ffh,0afh,032h,062h,0c9h	; 3f59  c..A..1......2b.
	defb 032h,064h,0c9h,03eh,001h,032h,061h,0c9h,0c9h,03ah,062h,0c9h,0cdh,033h,003h,086h	; 3f69  2d.>.2a..:b..3..
	defb 03fh,093h,03fh,09ah,03fh,0a8h,03fh,0b5h,03fh,0c2h,03fh,0d5h,03fh,0cdh,028h,041h	; 3f79  ?.?.?.?.?.?.?.(A
	defb 03eh,03ch,032h,063h,0c9h,021h,062h,0c9h,034h,0c9h,021h,063h,0c9h,035h,0c0h,018h	; 3f89  ><2c.!b.4.!c.5..
	defb 0f4h,0cdh,0dfh,03fh,021h,062h,058h,0cdh,0dch,00eh,0cdh,004h,00fh,018h,0e6h,0cdh	; 3f99  ...?!bX.........
	defb 0fbh,03fh,0cdh,041h,040h,03ah,010h,0cah,0b7h,0c0h,018h,0d9h,0cdh,0fbh,03fh,0cdh	; 3fa9  .?.A@:........?.
	defb 041h,040h,03eh,001h,032h,064h,0c9h,018h,0cch,0cdh,0fbh,03fh,0cdh,041h,040h,03ah	; 3fb9  A@>.2d.....?.A@:
	defb 061h,0c9h,0feh,002h,0c0h,03eh,01eh,032h,063h,0c9h,018h,0b9h,021h,063h,0c9h,035h	; 3fc9  a....>.2c...!c.5
	defb 0c0h,0afh,032h,061h,0c9h,0c9h,0afh,032h,065h,0c9h,021h,000h,000h,022h,009h,0c8h	; 3fd9  ..2a...2e.!.."..
	defb 02eh,033h,022h,00bh,0c8h,021h,000h,0fdh,022h,011h,0c8h,021h,000h,0ffh,022h,013h	; 3fe9  .3"..!.."..!..".
	defb 0c8h,0c9h,021h,065h,0c9h,035h,03ah,064h,0c9h,0b7h,0c4h,01dh,040h,02ah,009h,0c8h	; 3ff9  ..!e.5:d....@*..
	defb 0edh,05bh,011h,0c8h,019h,022h,009h,0c8h,02ah,00bh,0c8h,0edh,05bh,013h,0c8h,019h	; 4009  .[..."..*...[...
	defb 022h,00bh,0c8h,0c9h,02ah,013h,0c8h,011h,003h,000h,019h,0cbh,07ch,020h,003h,021h	; 4019  "...*.......| .!
	defb 000h,000h,022h,013h,0c8h,02ah,011h,0c8h,011h,00ch,000h,019h,038h,004h,022h,011h	; 4029  .."..*......8.".
	defb 0c8h,0c9h,03eh,002h,032h,061h,0c9h,0c9h,03ah,00ch,0c8h,067h,02eh,028h,01eh,080h	; 4039  ..>.2a..:..g.(..
	defb 00eh,020h,0afh,0cdh,08bh,040h,03ah,00ah,0c8h,067h,02eh,048h,01eh,080h,00eh,020h	; 4049  . ...@:..g.H...
	defb 03eh,001h,0cdh,08bh,040h,03ah,00ch,0c8h,067h,02eh,000h,01eh,018h,00eh,028h,03eh	; 4059  >...@:..g.....(>
	defb 002h,0cdh,08bh,040h,021h,080h,000h,011h,040h,020h,001h,020h,0c0h,03eh,001h,0cdh	; 4069  ...@!...@ . .>..
	defb 0ffh,006h,03ah,00ah,0c8h,067h,02eh,068h,01eh,060h,00eh,018h,03eh,002h,0cdh,08bh	; 4079  ..:..g.h.`..>...
	defb 040h,0c9h,032h,000h,0d7h,016h,000h,0feh,002h,020h,002h,016h,020h,07ch,067h,0feh	; 4089  @.2...... .. |g.
	defb 041h,038h,019h,0edh,044h,047h,0e5h,0d5h,0c5h,0cdh,0bbh,040h,0c1h,0d1h,0e1h,07ah	; 4099  A8..DG.....@...z
	defb 080h,057h,03eh,0c0h,090h,047h,026h,000h,0cdh,0bbh,040h,0c9h,006h,0c0h,0cdh,0bbh	; 40a9  .W>..G&...@.....
	defb 040h,0c9h,03ah,000h,0d7h,03dh,028h,008h,03dh,028h,00ah,03eh,050h,0c3h,043h,007h	; 40b9  @.:..=(.=(.>P.C.
	defb 03eh,058h,0c3h,043h,007h,03eh,040h,0c3h,043h,007h,021h,000h,000h,011h,018h,020h	; 40c9  >X.C.>@.C.!....
	defb 001h,048h,0c0h,03eh,002h,0cdh,0ffh,006h,021h,048h,000h,011h,040h,020h,001h,038h	; 40d9  .H.>....!H..@ .8
	defb 0c0h,03eh,088h,0cdh,043h,007h,0c9h,021h,000h,000h,011h,000h,000h,001h,048h,000h	; 40e9  .>..C..!......H.
	defb 03eh,006h,0cdh,0ffh,006h,021h,048h,000h,011h,048h,000h,001h,038h,000h,03eh,006h	; 40f9  >....!H..H..8.>.
	defb 0cdh,0ffh,006h,0c9h,0cdh,050h,004h,0cdh,01ch,00ch,0cdh,0d3h,040h,0cdh,0f0h,040h	; 4109  .....P......@..@
	defb 0cdh,057h,00eh,021h,069h,041h,0cdh,088h,00eh,03eh,005h,0cdh,04fh,00dh,0c9h,0cdh	; 4119  .W.!iA...>..O...
	defb 07fh,004h,0cdh,050h,004h,0cdh,04ch,041h,0cdh,01ch,00ch,0cdh,0d3h,040h,0cdh,0f0h	; 4129  ...P..LA.....@..
	defb 040h,0cdh,073h,004h,0cdh,057h,00eh,021h,069h,041h,0cdh,088h,00eh,03eh,005h,0cdh	; 4139  @.s..W.!iA...>..
	defb 04fh,00dh,0c9h,0cdh,004h,008h,03eh,00eh,0cdh,094h,008h,03eh,00fh,0cdh,0a2h,008h	; 4149  O.....>....>....
	defb 021h,000h,080h,0cdh,030h,00ah,0cdh,010h,008h,021h,000h,080h,0cdh,030h,00ah,0c9h	; 4159  !...0....!...0..
	defb 001h,077h,007h,002h,006h,000h,003h,006h,005h,004h,006h,003h,005h,070h,000h,006h	; 4169  .w...........p..
	defb 074h,005h,007h,055h,005h,008h,070h,004h,009h,022h,002h,00ah,033h,003h,00bh,072h	; 4179  t..U..p.."..3..r
	defb 005h,00ch,060h,003h,00dh,050h,002h,00eh,040h,001h,00fh,000h,000h,0ffh,03eh,008h	; 4189  ..`..P..@.....>.
	defb 032h,00bh,0c9h,0afh,032h,030h,0c9h,032h,010h,0c9h,032h,020h,0c9h,03eh,001h,032h	; 4199  2...20.2..2 .>.2
	defb 085h,0c9h,0c9h,0afh,032h,03dh,0c9h,0cdh,0c4h,041h,0cdh,046h,044h,0cdh,0dbh,044h	; 41a9  ....2=...A.FD..D
	defb 0cdh,039h,045h,03ah,03dh,0c9h,0feh,001h,038h,0f9h,0c9h,0cdh,0deh,041h,0c0h,03ah	; 41b9  .9E:=...8....A.:
	defb 031h,0c9h,0cdh,033h,003h,0eah,041h,00fh,042h,05eh,042h,096h,042h,0aah,042h,0f1h	; 41c9  1..3..A.B^B.B.B.
	defb 042h,03bh,043h,084h,043h,021h,03ch,0c9h,034h,021h,00bh,0c9h,07eh,0a7h,0c8h,035h	; 41d9  B.C.C!<.4!..~..5
	defb 0c9h,03ah,030h,0c9h,03dh,028h,009h,03dh,028h,014h,0cdh,0edh,043h,0c3h,0a9h,043h	; 41e9  .:0.=(.=(...C..C
	defb 03ah,024h,0c9h,087h,0d8h,0feh,060h,0d8h,0cdh,020h,044h,0c3h,0a9h,043h,03ah,010h	; 41f9  :$....`.. D..C:.
	defb 0c9h,0a7h,0c0h,0c3h,0aeh,043h,03ah,030h,0c9h,03dh,028h,00fh,03dh,028h,01ah,03dh	; 4209  .....C:0.=(.=(.=
	defb 028h,02dh,03dh,028h,038h,0cdh,0e5h,043h,0c3h,0a9h,043h,03ah,024h,0c9h,087h,0d8h	; 4219  (-=(8..C..C:$...
	defb 0feh,0c0h,0d0h,0cdh,010h,044h,0c3h,0a9h,043h,03ah,014h,0c9h,087h,0d8h,0feh,080h	; 4229  .....D..C:......
	defb 0d0h,03eh,003h,0cdh,0d4h,043h,011h,040h,0feh,0cdh,006h,044h,0c3h,0a9h,043h,03ah	; 4239  .>...C.@...D..C:
	defb 011h,0c9h,0a7h,0c0h,011h,040h,0feh,0cdh,039h,044h,0c3h,0a9h,043h,03ah,010h,0c9h	; 4249  .....@..9D..C:..
	defb 0a7h,0c0h,0c3h,0b3h,043h,03ah,030h,0c9h,03dh,028h,00ch,03dh,028h,019h,03dh,028h	; 4259  ....C:0.=(.=(.=(
	defb 024h,0cdh,030h,044h,0c3h,0a9h,043h,03ah,014h,0c9h,087h,0d8h,0feh,080h,0d8h,03eh	; 4269  $.0D..C:.......>
	defb 006h,0cdh,0c6h,043h,0c3h,0a9h,043h,03ah,011h,0c9h,0a7h,0c0h,011h,0c0h,001h,0cdh	; 4279  ...C..C:........
	defb 039h,044h,0c3h,0a9h,043h,03ah,011h,0c9h,0a7h,0c0h,0c3h,0aeh,043h,03ah,030h,0c9h	; 4289  9D..C:......C:0.
	defb 03dh,028h,006h,0cdh,0f5h,043h,0c3h,0a9h,043h,03ah,020h,0c9h,0a7h,0c0h,0c3h,0b3h	; 4299  =(...C..C: .....
	defb 043h,03ah,030h,0c9h,03dh,028h,00fh,03dh,028h,01ah,03dh,028h,025h,03dh,028h,030h	; 42a9  C:0.=(.=(.=(%=(0
	defb 0cdh,0e5h,043h,0c3h,0a9h,043h,03ah,024h,0c9h,087h,0d8h,0feh,0c0h,0d0h,0cdh,018h	; 42b9  ..C..C:$........
	defb 044h,0c3h,0a9h,043h,03ah,014h,0c9h,087h,0d8h,0feh,080h,0d0h,0cdh,0bbh,043h,0c3h	; 42c9  D..C:.........C.
	defb 0a9h,043h,03ah,011h,0c9h,0a7h,0c0h,011h,040h,0feh,0cdh,039h,044h,0c3h,0a9h,043h	; 42d9  .C:.....@..9D..C
	defb 03ah,010h,0c9h,0a7h,0c0h,0c3h,0aeh,043h,03ah,030h,0c9h,0cdh,033h,003h,001h,043h	; 42e9  :......C:0..3..C
	defb 007h,043h,017h,043h,025h,043h,033h,043h,0cdh,020h,044h,0c3h,0a9h,043h,03ah,014h	; 42f9  .C.C%C3C. D..C:.
	defb 0c9h,087h,0d8h,0feh,080h,0d8h,03eh,006h,0cdh,0c6h,043h,0c3h,0a9h,043h,03ah,011h	; 4309  ......>...C..C:.
	defb 0c9h,0a7h,0c0h,011h,0e0h,000h,0cdh,039h,044h,0c3h,0a9h,043h,03ah,014h,0c9h,087h	; 4319  .......9D..C:...
	defb 0d8h,0feh,098h,0d8h,0cdh,0f5h,043h,0c3h,0a9h,043h,03ah,020h,0c9h,0a7h,0c0h,0c3h	; 4329  ......C..C: ....
	defb 0aeh,043h,03ah,030h,0c9h,03dh,028h,00fh,03dh,028h,01ah,03dh,028h,027h,03dh,028h	; 4339  .C:0.=(.=(.=('=(
	defb 032h,0cdh,0e5h,043h,0c3h,0a9h,043h,03ah,024h,0c9h,087h,0d8h,0feh,0c0h,0d0h,0cdh	; 4349  2..C..C:$.......
	defb 010h,044h,0c3h,0a9h,043h,03ah,014h,0c9h,087h,0d8h,0feh,090h,0d0h,03eh,006h,0cdh	; 4359  .D..C:.......>..
	defb 0d4h,043h,0c3h,0a9h,043h,03ah,011h,0c9h,0a7h,0c0h,011h,040h,0feh,0cdh,039h,044h	; 4369  .C..C:.....@..9D
	defb 0c3h,0a9h,043h,03ah,010h,0c9h,0a7h,0c0h,0c3h,0b3h,043h,03ah,030h,0c9h,03dh,028h	; 4379  ..C:......C:0.=(
	defb 009h,03dh,028h,014h,0cdh,0edh,043h,0c3h,0a9h,043h,03ah,024h,0c9h,087h,0d8h,0feh	; 4389  .=(...C..C:$....
	defb 090h,0d8h,0cdh,030h,044h,0c3h,0a9h,043h,03ah,010h,0c9h,0a7h,0c0h,0c3h,0aeh,043h	; 4399  ...0D..C:......C
	defb 021h,030h,0c9h,034h,0c9h,03eh,006h,032h,00bh,0c9h,0afh,032h,030h,0c9h,032h,085h	; 43a9  !0.4.>.2...20.2.
	defb 0c9h,0c9h,03eh,002h,032h,011h,0c9h,03eh,001h,032h,012h,0c9h,0c9h,032h,018h,0c9h	; 43b9  ..>.2..>.2...2..
	defb 03eh,003h,032h,011h,0c9h,03eh,001h,032h,012h,0c9h,0c9h,087h,032h,018h,0c9h,03eh	; 43c9  >.2..>.2....2..>
	defb 005h,032h,011h,0c9h,0afh,032h,012h,0c9h,032h,019h,0c9h,0c9h,021h,0ffh,07fh,011h	; 43d9  .2...2..2...!...
	defb 020h,0ffh,018h,016h,021h,000h,0f0h,011h,0e0h,000h,018h,00eh,021h,000h,0f0h,011h	; 43e9   ...!.......!...
	defb 0c0h,001h,018h,006h,021h,0ffh,07fh	; 43f9

; ======================================================================
; CODIGO 0x4400..0x4410  (16 bytes)
; ======================================================================


L_4400:
	ld de,0fe40h		;4400
L_4403:
	ld (0c923h),hl		;4403
L_4406:
	ld (0c925h),de		;4406
	ld a,001h		;440a
	ld (0c920h),a		;440c
	ret			;440f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4410..0x4dfb  (2539 bytes)
DATA_4410:
	defb 021h,0ffh,07fh,011h,020h,0ffh,018h,01eh,021h,0ffh,07fh,011h,000h,0ffh,018h,016h	; 4410  !... ...!.......
	defb 021h,000h,0f0h,011h,0e0h,000h,018h,00eh,021h,0ffh,07fh,011h,040h,0feh,018h,006h	; 4420  !.......!...@...
	defb 021h,000h,0f0h,011h,0c0h,001h,022h,013h,0c9h,0edh,053h,015h,0c9h,03eh,001h,032h	; 4430  !....."...S..>.2
	defb 011h,0c9h,032h,010h,0c9h,0c9h,0ddh,021h,010h,0c9h,0ddh,07eh,000h,0a7h,0c8h,0ddh	; 4440  ..2....!...~....
	defb 07eh,001h,0cdh,033h,003h,061h,044h,062h,044h,068h,044h,08fh,044h,0abh,044h,0afh	; 4450  ~..3.aDbDhD.D.D.
	defb 044h,0c9h,00eh,000h,0cdh,0eah,044h,0c9h,0ddh,035h,002h,0c0h,0ddh,07eh,007h,0feh	; 4460  D.....D..5...~..
	defb 007h,028h,017h,0feh,006h,03eh,006h,020h,009h,03ch,0ddh,077h,007h,0ddh,036h,002h	; 4470  .(...>. .<.w..6.
	defb 030h,0c9h,0ddh,077h,007h,0ddh,036h,002h,001h,0c9h,0ddh,036h,001h,000h,0c9h,0ddh	; 4480  0..w..6....6....
	defb 035h,002h,0c0h,0ddh,036h,002h,010h,03eh,012h,0ddh,0beh,007h,020h,001h,03ch,0ddh	; 4490  5...6..>.... .<.
	defb 077h,007h,0ddh,035h,008h,0c0h,0ddh,036h,001h,000h,0c9h,00eh,008h,018h,002h,00eh	; 44a0  w..5...6........
	defb 00ah,0ddh,034h,002h,0ddh,07eh,002h,0feh,004h,0d8h,0ddh,036h,002h,000h,0ddh,07eh	; 44b0  ..4..~.....6...~
	defb 009h,0ddh,034h,009h,0e6h,001h,081h,0ddh,077h,007h,0ddh,035h,008h,0c0h,0ddh,036h	; 44c0  ..4.....w..5...6
	defb 001h,000h,0c9h,008h,009h,008h,009h,00ah,00bh,00ah,00bh,03ah,020h,0c9h,0a7h,0c8h	; 44d0  ...........: ...
	defb 0ddh,021h,020h,0c9h,00eh,00ch,0cdh,0eah,044h,0c9h,0ddh,07eh,003h,0ddh,086h,005h	; 44e0  .! .....D..~....
	defb 0ddh,077h,003h,0ddh,07eh,004h,0ddh,08eh,006h,0ddh,077h,004h,03ah,03ch,0c9h,0e6h	; 44f0  .w..~.....w.:<..
	defb 003h,020h,01bh,0ddh,034h,008h,0ddh,07eh,008h,0e6h,003h,021h,035h,045h,0cdh,029h	; 4500  . ..4..~...!5E.)
	defb 003h,07eh,0ddh,0cbh,006h,07eh,028h,002h,0c6h,003h,081h,0ddh,077h,007h,0ddh,066h	; 4510  .~...~(.....w..f
	defb 004h,0ddh,06eh,003h,029h,0d0h,07ch,0feh,010h,0d8h,0feh,0d0h,0d0h,0afh,0ddh,077h	; 4520  ..n.).|........w
	defb 000h,0ddh,077h,001h,0c9h,000h,001h,002h,001h,0ddh,021h,010h,0c9h,0cdh,056h,045h	; 4530  ..w.......!...VE
	defb 0ddh,021h,020h,0c9h,0cdh,056h,045h,0ddh,021h,010h,0c9h,0cdh,09eh,045h,0ddh,021h	; 4540  .! ..VE.!....E.!
	defb 020h,0c9h,0cdh,09eh,045h,0c9h,0ddh,07eh,000h,0a7h,0c8h,0ddh,06eh,003h,0ddh,066h	; 4550   ...E..~....n..f
	defb 004h,0cbh,07ch,028h,01ah,029h,07ch,0feh,0e1h,0d8h,0c6h,020h,047h,021h,0deh,045h	; 4560  ..|(.)|.... G!.E
	defb 0ddh,07eh,007h,0cdh,03dh,003h,03eh,020h,090h,084h,067h,016h,000h,018h,015h,029h	; 4570  .~..=.> ..g....)
	defb 054h,07ch,006h,020h,0feh,0e0h,038h,003h,0edh,044h,047h,021h,0deh,045h,0ddh,07eh	; 4580  T|. ..8..DG!.E.~
	defb 007h,0cdh,03dh,003h,00eh,020h,01eh,0a0h,03eh,080h,0cdh,043h,007h,0c9h,0ddh,07eh	; 4590  ..=.. ..>..C...~
	defb 000h,0a7h,0c8h,0ddh,06eh,003h,0ddh,066h,004h,0ddh,0cbh,006h,07eh,020h,004h,011h	; 45a0  ....n..f....~ ..
	defb 000h,0ech,019h,011h,000h,010h,019h,029h,030h,00ch,07ch,0feh,0f9h,0d8h,03eh,008h	; 45b0  .......)0.|...>.
	defb 084h,047h,016h,000h,018h,00bh,07ch,057h,006h,008h,0feh,0f8h,038h,003h,0edh,044h	; 45c0  .G....|W....8..D
	defb 047h,01eh,0a0h,00eh,020h,021h,0c0h,080h,03eh,080h,0cdh,043h,007h,0c9h,080h,000h	; 45d0  G... !..>..C....
	defb 080h,020h,080h,040h,080h,060h,080h,080h,080h,0a0h,080h,0c0h,080h,0e0h,0a0h,000h	; 45e0  . .@.`..........
	defb 0a0h,020h,0a0h,040h,0a0h,060h,0a0h,080h,0a0h,0a0h,0a0h,0c0h,0a0h,0e0h,0c0h,000h	; 45f0  . .@.`..........
	defb 0c0h,020h,0c0h,040h,0c0h,060h,0afh,032h,0f6h,0fah,0afh,021h,000h,080h,001h,000h	; 4600  . .@.`.2...!....
	defb 080h,0cdh,033h,00ch,021h,030h,020h,011h,018h,020h,001h,016h,0c0h,03eh,004h,0cdh	; 4610  ..3.!0 .. ...>..
	defb 0ffh,006h,021h,020h,020h,011h,0a0h,020h,001h,008h,0c0h,03eh,004h,0cdh,0ffh,006h	; 4620  ..!  .. ...>....
	defb 0afh,032h,00dh,0c8h,032h,010h,0c8h,032h,03bh,0c9h,032h,00fh,0c8h,03eh,001h,032h	; 4630  .2..2..2..2..>.2
	defb 084h,0c9h,0c9h,03ah,00dh,0c8h,0cdh,033h,003h,051h,046h,05dh,046h,063h,046h,075h	; 4640  ...:...3.QF]FcFu
	defb 046h,0cdh,04ch,048h,0afh,032h,00eh,0c8h,021h,00dh,0c8h,034h,0c9h,0cdh,0e2h,046h	; 4650  F.LH.2..!..4...F
	defb 0c3h,058h,046h,0cdh,096h,046h,030h,00ah,0cdh,0d4h,046h,0cdh,01fh,047h,0cdh,03eh	; 4660  .XF..F0...F..G.>
	defb 047h,0c9h,0c3h,058h,046h,021h,00eh,0c8h,034h,0cdh,0eah,047h,023h,07dh,0b4h,028h	; 4670  G..XF!..4..G#}.(
	defb 00ah,03eh,001h,032h,00dh,0c8h,0afh,032h,010h,0c8h,0c9h,0cdh,03dh,048h,0afh,032h	; 4680  .>.2...2....=H.2
	defb 00dh,0c8h,032h,084h,0c9h,0c9h,021h,00fh,0c8h,07eh,0b7h,028h,003h,035h,020h,017h	; 4690  ..2...!..~.(.5 .
	defb 021h,010h,0c8h,07eh,034h,0feh,009h,030h,010h,021h,0c2h,046h,0cdh,03dh,003h,07dh	; 46a0  !..~4..0.!.F.=.}
	defb 032h,03bh,0c9h,07ch,032h,00fh,0c8h,037h,0c9h,0afh,032h,010h,0c8h,032h,00fh,0c8h	; 46b0  2..|2..7..2..2..
	defb 0b7h,0c9h,004h,005h,000h,001h,001h,020h,002h,004h,003h,004h,002h,004h,001h,020h	; 46c0  ....... .......
	defb 000h,001h,004h,001h,021h,018h,020h,011h,000h,020h,001h,016h,0c0h,03eh,005h,0c3h	; 46d0  ....!. .. ...>..
	defb 0ffh,006h,0cdh,0b3h,047h,021h,000h,098h,0cdh,096h,047h,01eh,002h,0cdh,04dh,047h	; 46e0  ....G!....G...MG
	defb 021h,000h,0a4h,0cdh,096h,047h,011h,004h,002h,0cdh,02bh,048h,01eh,002h,0cdh,04dh	; 46f0  !....G....+H...M
	defb 047h,021h,000h,0b0h,0cdh,096h,047h,011h,003h,004h,0cdh,02bh,048h,011h,004h,002h	; 4700  G!....G....+H...
	defb 0cdh,02bh,048h,01eh,002h,0cdh,04dh,047h,021h,000h,0bch,0cdh,096h,047h,0c9h,03ah	; 4710  .+H...MG!....G.:
	defb 03bh,0c9h,0feh,004h,0d0h,021h,03ah,047h,0cdh,029h,003h,06eh,026h,020h,011h,000h	; 4720  .....!:G.).n& ..
	defb 020h,001h,016h,0c0h,03eh,058h,0cdh,043h,007h,0c9h,030h,048h,060h,078h,021h,000h	; 4730   ...>X.C..0H`x!.
	defb 020h,011h,030h,020h,001h,016h,0c0h,03eh,001h,0cdh,0ffh,006h,0c9h,021h,000h,0a1h	; 4740   .0 ...>.....!..
	defb 001h,000h,014h,07eh,0a7h,0c4h,05fh,047h,023h,00bh,079h,0b0h,020h,0f5h,0c9h,0bbh	; 4750  ...~.._G#.y. ...
	defb 0c8h,023h,07eh,0a7h,020h,001h,073h,02bh,02bh,07eh,0a7h,020h,001h,073h,025h,07eh	; 4760  .#~. .s++~. .s%~
	defb 0a7h,020h,001h,073h,023h,07eh,0a7h,020h,001h,073h,023h,07eh,0a7h,020h,001h,073h	; 4770  . .s#~. .s#~. .s
	defb 024h,024h,07eh,0a7h,020h,001h,073h,02bh,07eh,0a7h,020h,001h,073h,02bh,07eh,0a7h	; 4780  $$~. .s+~. .s+~.
	defb 020h,001h,073h,025h,023h,0c9h,0cdh,002h,004h,03ah,007h,000h,04fh,021h,000h,0a0h	; 4790   .s%#....:..O!..
	defb 011h,000h,00bh,07eh,087h,087h,087h,087h,023h,0b6h,023h,0edh,079h,01bh,07bh,0b2h	; 47a0  ...~....#.#.y.{.
	defb 020h,0f1h,0c9h,021h,000h,0a0h,011h,001h,0a0h,036h,000h,001h,0ffh,015h,0edh,0b0h	; 47b0   ..!.....6......
	defb 0cdh,0eah,047h,07eh,0feh,0ffh,0c8h,0d6h,004h,023h,011h,000h,0a3h,0cdh,02eh,003h	; 47c0  ..G~.....#......
	defb 001h,000h,000h,0cdh,0fah,047h,001h,008h,000h,0cdh,0fah,047h,001h,000h,008h,0cdh	; 47d0  .....G.....G....
	defb 0fah,047h,001h,008h,008h,0cdh,0fah,047h,018h,0d9h,03ah,03ah,0c9h,021h,0c7h,04ah	; 47e0  .G.....G..::.!.J
	defb 0cdh,03dh,003h,03ah,00eh,0c8h,0cdh,03dh,003h,0c9h,0d5h,0ebh,009h,0ebh,07eh,023h	; 47f0  .=.:...=......~#
	defb 0e5h,03dh,0fah,028h,048h,06fh,026h,000h,029h,029h,029h,001h,027h,049h,009h,0ebh	; 4800  .=.(Ho&.))).'I..
	defb 00eh,008h,01ah,006h,008h,087h,030h,002h,036h,001h,023h,010h,0f8h,03eh,0f8h,085h	; 4810  ......0.6.#..>..
	defb 06fh,030h,001h,024h,013h,00dh,020h,0eah,0e1h,0d1h,0c9h,021h,000h,0a1h,001h,000h	; 4820  o0.$.. ....!....
	defb 014h,07eh,0bah,020h,001h,073h,023h,00bh,078h,0b1h,020h,0f5h,0c9h,021h,0a0h,020h	; 4830  .~. .s#.x. ..!.
	defb 011h,020h,020h,001h,008h,0c0h,03eh,001h,0cdh,0ffh,006h,0c9h,0cdh,03fh,063h,021h	; 4840  .  ...>......?c!
	defb 0a0h,020h,011h,090h,020h,001h,008h,0c0h,03eh,005h,0cdh,0ffh,006h,021h,098h,020h	; 4850  . .. ...>....!.
	defb 001h,008h,0c0h,016h,001h,0afh,0cdh,0c3h,006h,03ah,03ah,0c9h,021h,01fh,049h,0cdh	; 4860  .........::.!.I.
	defb 048h,003h,057h,01eh,098h,03ah,03ah,0c9h,021h,0a6h,048h,0cdh,03dh,003h,001h,000h	; 4870  H.W..::.!.H.=...
	defb 001h,03eh,001h,0cdh,0c8h,014h,021h,098h,020h,011h,090h,020h,001h,008h,0c0h,03eh	; 4880  .>....!. .. ...>
	defb 058h,0cdh,043h,007h,021h,090h,020h,011h,020h,020h,001h,008h,0c0h,03eh,001h,0cdh	; 4890  X.C.!. .  ...>..
	defb 0ffh,006h,0cdh,04bh,063h,0c9h,0b6h,048h,0beh,048h,0c7h,048h,0d7h,048h,0e8h,048h	; 48a0  ...Kc..H.H.H.H.H
	defb 0f7h,048h,004h,049h,011h,049h,069h,06bh,068h,05dh,06eh,05ch,05eh,0ffh,069h,065h	; 48b0  .H.I.Iikh]n\^.ie
	defb 05ah,067h,067h,062h,067h,060h,0ffh,066h,05eh,05ch,061h,05ah,067h,062h,05ch,0feh	; 48c0  Zggbg`.f^\aZgb\.
	defb 05dh,05eh,06ch,062h,060h,067h,0ffh,05ch,061h,05ah,06bh,05ah,05ch,06dh,05eh,06bh	; 48d0  ]^lb`g.\aZkZ\m^k
	defb 0feh,05dh,05eh,06ch,062h,060h,067h,0ffh,06ch,072h,06ch,06dh,05eh,066h,0feh,069h	; 48e0  .]^lb`g.lrlm^f.i
	defb 06bh,068h,060h,06bh,05ah,066h,0ffh,060h,05ah,066h,05eh,0feh,069h,06bh,068h,060h	; 48f0  kh`kZf.`Zf^.ikh`
	defb 06bh,05ah,066h,0ffh,06ch,068h,06eh,067h,05dh,0feh,05eh,05fh,05fh,05eh,05ch,06dh	; 4900  kZf.lhng].^__^\m
	defb 0ffh,066h,06eh,06ch,062h,05ch,0feh,05ch,068h,066h,069h,068h,06ch,05eh,0ffh,064h	; 4910  .fnlb\.\hfihl^.d
	defb 060h,044h,040h,048h,050h,050h,04ch,00eh,01fh,01bh,01bh,033h,033h,033h,063h,07fh	; 4920  `D@HPPL....333c.
	defb 07fh,0c3h,0c3h,0c3h,083h,083h,083h,03eh,03fh,033h,033h,063h,066h,07eh,07ch,0fch	; 4930  .......>?33cf~|.
	defb 0ceh,0c6h,0c6h,086h,08eh,0fch,0f8h,01eh,03fh,033h,063h,060h,060h,0c0h,0c0h,0c0h	; 4940  ........?3c``...
	defb 0c0h,080h,08ch,08ch,098h,0f8h,0f0h,03ch,03eh,036h,033h,063h,063h,063h,063h,0c3h	; 4950  .......<>63cccc.
	defb 0c6h,0c6h,0c6h,08ch,09ch,0f8h,0e0h,03fh,03fh,030h,030h,060h,060h,060h,07ch,0fch	; 4960  .......??00```|.
	defb 0c0h,0c0h,0c0h,080h,080h,0f8h,0f8h,03fh,03fh,030h,030h,060h,060h,060h,07ch,0fch	; 4970  .......??00```|.
	defb 0c0h,0c0h,0c0h,080h,080h,080h,080h,01eh,03fh,033h,063h,060h,060h,0c0h,0c0h,0c0h	; 4980  ........?3c``...
	defb 0deh,086h,08ch,08ch,098h,0f8h,0f0h,063h,063h,063h,063h,0c6h,0c6h,0c6h,0feh,0fch	; 4990  .......cccc.....
	defb 08ch,08ch,08ch,018h,018h,018h,018h,00ch,00ch,00ch,00ch,018h,018h,018h,018h,030h	; 49a0  ...............0
	defb 030h,030h,030h,060h,060h,060h,060h,003h,003h,003h,003h,006h,006h,006h,006h,00ch	; 49b0  000````.........
	defb 00ch,00ch,00ch,098h,098h,0f8h,0f0h,063h,063h,066h,066h,0cch,0cch,0d8h,0f8h,0f0h	; 49c0  .......ccff.....
	defb 0b0h,0b0h,098h,018h,018h,00ch,00ch,0c7h,0c7h,0c7h,0cfh,0ceh,0deh,0d6h,0f6h,06ch	; 49d0  ...............l
	defb 06ch,04ch,04ch,018h,018h,018h,018h,063h,063h,063h,063h,0e6h,0e6h,0e6h,0e6h,0ach	; 49e0  lLL....cccc.....
	defb 0ach,0ach,0ach,038h,038h,038h,038h,01eh,03fh,033h,063h,063h,063h,0c6h,0c6h,0c6h	; 49f0  ...8888.?3ccc...
	defb 0c6h,08ch,08ch,08ch,098h,0f8h,0f0h,03eh,03fh,033h,033h,063h,063h,066h,07ch,0fch	; 4a00  .......>?33ccf|.
	defb 0c6h,0c6h,0c6h,08ch,08ch,08fh,087h,00eh,01fh,03bh,031h,030h,030h,030h,018h,018h	; 4a10  ..........1000..
	defb 00ch,00ch,00ch,00ch,09ch,0f8h,0f0h,07fh,07fh,018h,018h,018h,030h,030h,030h,030h	; 4a20  ............0000
	defb 060h,060h,060h,060h,0c0h,0c0h,0c0h,063h,063h,063h,063h,0c6h,0c6h,0c6h,0c6h,08ch	; 4a30  ````...cccc.....
	defb 08ch,08ch,08ch,018h,018h,0f8h,0f0h,001h,001h,001h,001h,001h,003h,003h,003h,09bh	; 4a40  ................
	defb 09bh,09bh,09bh,0b6h,036h,036h,06ch,003h,003h,006h,006h,007h,007h,007h,007h,06ch	; 4a50  ....66l........l
	defb 06ch,0d8h,0d8h,0f8h,0f0h,070h,070h,001h,001h,001h,000h,000h,000h,000h,000h,083h	; 4a60  l....pp.........
	defb 083h,086h,0c6h,0cch,0cch,078h,078h,070h,030h,060h,060h,060h,0c0h,0c0h,0c0h,03fh	; 4a70  .....xxp0```...?
	defb 03fh,007h,006h,00eh,00ch,01ch,018h,038h,030h,070h,060h,0e0h,0c0h,0fch,0fch,000h	; 4a80  ?......80p`.....
	defb 000h,000h,000h,000h,001h,001h,001h,000h,000h,000h,000h,001h,001h,001h,001h,000h	; 4a90  ................
	defb 000h,001h,001h,001h,001h,001h,000h,001h,001h,001h,001h,003h,003h,003h,003h,000h	; 4aa0  ................
	defb 000h,000h,000h,001h,001h,001h,000h,001h,001h,001h,001h,003h,003h,003h,001h,000h	; 4ab0  ................
	defb 000h,000h,000h,000h,000h,001h,001h,0d7h,04ah,0dbh,04ah,0e1h,04ah,0e5h,04ah,0ebh	; 4ac0  ........J.J.J.J.
	defb 04ah,0efh,04ah,0f5h,04ah,0f9h,04ah,077h,04bh,0ffh,0ffh,0fdh,04ah,03fh,04bh,0ffh	; 4ad0  J.J.J.JwK...J?K.
	defb 0ffh,089h,04ch,0ffh,0ffh,012h,04dh,0d0h,04ch,0ffh,0ffh,0b4h,04bh,0ffh,0ffh,0f6h	; 4ae0  ..L...M.L...K...
	defb 04bh,038h,04ch,0ffh,0ffh,068h,04dh,0ffh,0ffh,0afh,04dh,0ffh,0ffh,043h,029h,02ah	; 4af0  K8L..hM...M..C)*
	defb 000h,02bh,04bh,000h,01bh,030h,01ch,053h,000h,01fh,032h,020h,05dh,000h,00fh,031h	; 4b00  .+K..0.S..2 ]..1
	defb 010h,065h,000h,011h,000h,012h,06dh,000h,00fh,031h,010h,075h,000h,011h,000h,012h	; 4b10  .e....m..1.u....
	defb 07dh,000h,015h,031h,016h,085h,000h,01bh,030h,01ch,094h,000h,01bh,030h,01ch,09fh	; 4b20  }..1....0....0..
	defb 000h,00fh,031h,010h,0a9h,000h,021h,000h,022h,0b1h,000h,001h,02eh,002h,0ffh,048h	; 4b30  ..1...!."......H
	defb 000h,00fh,031h,010h,050h,000h,011h,000h,012h,058h,000h,007h,02fh,008h,062h,000h	; 4b40  ..1.P....X../.b.
	defb 009h,02fh,00ah,06ah,000h,01bh,030h,01ch,07ah,000h,015h,031h,016h,084h,000h,01bh	; 4b50  ./.j..0.z..1....
	defb 030h,01ch,08ch,000h,013h,032h,014h,094h,000h,011h,000h,012h,09eh,02fh,017h,013h	; 4b60  0....2......./..
	defb 018h,0a8h,000h,001h,02eh,002h,0ffh,03fh,029h,02ah,000h,02bh,048h,000h,023h,033h	; 4b70  .......?)*.+H.#3
	defb 024h,052h,000h,021h,000h,022h,05ah,000h,001h,02eh,002h,066h,000h,015h,031h,016h	; 4b80  $R.!."Z....f..1.
	defb 06eh,000h,001h,02eh,002h,080h,000h,00fh,031h,010h,089h,000h,001h,02eh,002h,094h	; 4b90  n.......1.......
	defb 000h,01dh,02fh,01eh,0a0h,000h,023h,033h,024h,0aah,000h,015h,031h,016h,0b2h,000h	; 4ba0  ../...#3$...1...
	defb 011h,000h,012h,0ffh,044h,000h,00fh,031h,010h,04ch,000h,011h,000h,012h,054h,000h	; 4bb0  ....D..1.L....T.
	defb 007h,02fh,008h,05eh,000h,009h,02fh,00ah,066h,000h,01bh,030h,01ch,074h,000h,01fh	; 4bc0  ./.^../.f..0.t..
	defb 032h,020h,07eh,000h,00fh,031h,010h,086h,000h,011h,000h,012h,08eh,000h,01bh,030h	; 4bd0  2 ~..1.........0
	defb 01ch,096h,000h,02ch,034h,02dh,09eh,000h,001h,02eh,002h,0aah,000h,015h,031h,016h	; 4be0  ...,4-........1.
	defb 0b2h,000h,011h,000h,012h,0ffh,03eh,000h,021h,000h,022h,046h,000h,01bh,030h,01ch	; 4bf0  ......>.!."F..0.
	defb 04eh,000h,01fh,032h,020h,058h,000h,00fh,031h,010h,060h,000h,011h,000h,012h,06ah	; 4c00  N..2 X..1.`....j
	defb 029h,02ah,000h,02bh,072h,000h,001h,02eh,002h,083h,000h,001h,02eh,002h,08eh,000h	; 4c10  )*.+r...........
	defb 007h,02fh,008h,098h,000h,001h,02eh,002h,0a4h,000h,005h,030h,006h,0aeh,000h,00fh	; 4c20  ./.........0....
	defb 031h,010h,0b6h,000h,011h,000h,012h,0ffh,031h,000h,021h,000h,022h,039h,000h,01bh	; 4c30  1.......1.!."9..
	defb 030h,01ch,044h,02fh,017h,013h,018h,04dh,000h,01bh,030h,01ch,057h,000h,00fh,031h	; 4c40  0.D/...M..0.W..1
	defb 010h,05fh,000h,011h,000h,012h,067h,000h,01dh,02fh,01eh,072h,000h,01bh,030h,01ch	; 4c50  ._....g../.r..0.
	defb 080h,000h,011h,000h,012h,087h,000h,01fh,032h,020h,091h,000h,00fh,031h,010h,098h	; 4c60  ........2 ...1..
	defb 000h,011h,000h,012h,0a2h,02fh,017h,013h,018h,0abh,000h,01bh,030h,01ch,0b4h,000h	; 4c70  ...../......0...
	defb 021h,000h,022h,0bch,000h,01bh,030h,01ch,0ffh,03bh,02fh,017h,013h,018h,044h,000h	; 4c80  !."...0.../...D.
	defb 001h,02eh,002h,04eh,000h,01fh,032h,020h,056h,000h,001h,02eh,002h,060h,000h,01fh	; 4c90  ...N..2 V....`..
	defb 032h,020h,06ah,000h,00fh,031h,010h,072h,000h,011h,000h,012h,07eh,000h,01fh,032h	; 4ca0  2 j..1.r....~..2
	defb 020h,086h,000h,001h,02eh,002h,092h,000h,015h,031h,016h,09ch,000h,023h,033h,024h	; 4cb0   ........1...#3$
	defb 0a4h,000h,01dh,02fh,01eh,0aeh,000h,001h,02eh,002h,0b7h,000h,011h,000h,012h,0ffh	; 4cc0  .../............
	defb 040h,000h,015h,031h,016h,049h,000h,001h,02eh,002h,055h,029h,02ah,000h,02bh,05dh	; 4cd0  @..1.I....U)*.+]
	defb 000h,01bh,030h,01ch,06dh,029h,02ah,000h,02bh,075h,000h,01bh,030h,01ch,07dh,000h	; 4ce0  ..0.m)*.+u..0.}.
	defb 01fh,032h,020h,087h,000h,00fh,031h,010h,08fh,000h,011h,000h,012h,099h,02fh,017h	; 4cf0  .2 ...1......./.
	defb 013h,018h,0a3h,000h,01bh,030h,01ch,0ach,000h,021h,000h,022h,0b4h,000h,01bh,030h	; 4d00  .....0...!."...0
	defb 01ch,0ffh,02eh,000h,021h,000h,022h,036h,000h,01bh,030h,01ch,042h,02fh,017h,013h	; 4d10  ....!."6..0.B/..
	defb 018h,04ah,000h,011h,000h,012h,052h,000h,00fh,031h,010h,05ah,000h,001h,02eh,002h	; 4d20  .J....R..1.Z....
	defb 065h,000h,01dh,02fh,01eh,071h,000h,023h,033h,024h,080h,000h,015h,031h,016h,088h	; 4d30  e../.q.#3$...1..
	defb 000h,011h,000h,012h,090h,000h,019h,031h,01ah,09ah,000h,01bh,030h,01ch,0a2h,000h	; 4d40  .......1....0...
	defb 01fh,032h,020h,0ach,000h,00fh,031h,010h,0b4h,000h,011h,000h,012h,0bch,000h,021h	; 4d50  .2 ...1........!
	defb 000h,022h,0c4h,000h,001h,02eh,002h,0ffh,03ah,000h,015h,031h,016h,043h,000h,001h	; 4d60  ."......:..1.C..
	defb 02eh,002h,04dh,000h,02ch,034h,02dh,057h,000h,023h,033h,024h,061h,000h,00fh,031h	; 4d70  ..M.,4-W.#3$a..1
	defb 010h,069h,000h,011h,000h,012h,071h,000h,015h,031h,016h,079h,000h,01bh,030h,01ch	; 4d80  .i....q..1.y..0.
	defb 089h,000h,023h,033h,024h,092h,000h,009h,02fh,00ah,09ch,000h,00fh,031h,010h,0a4h	; 4d90  ..#3$.../....1..
	defb 000h,001h,02eh,002h,0aeh,000h,01dh,02fh,01eh,0b8h,000h,001h,02eh,002h,0ffh,033h	; 4da0  ......./.......3
	defb 02fh,017h,013h,018h,03ch,000h,001h,02eh,002h,046h,000h,01fh,032h,020h,050h,000h	; 4db0  /...<....F..2 P.
	defb 001h,02eh,002h,05ch,000h,00fh,031h,010h,064h,000h,011h,000h,012h,06ch,000h,01dh	; 4dc0  ...\..1.d....l..
	defb 02fh,01eh,076h,000h,01bh,030h,01ch,085h,000h,011h,000h,012h,08eh,000h,015h,031h	; 4dd0  /.v..0.........1
	defb 016h,098h,000h,001h,02eh,002h,0a4h,000h,01dh,02fh,01eh,0aeh,000h,011h,000h,012h	; 4de0  ........./......
	defb 0b7h,000h,015h,031h,016h,0c1h,000h,01bh,030h,01ch,0ffh	; 4df0  ...1....0..

; ======================================================================
; CODIGO 0x4dfb..0x4efd  (258 bytes)
; ======================================================================


L_4DFB:
	xor a			;4dfb
	ld (0c805h),a		;4dfc
	ld (0c817h),a		;4dff
	call 0035ch		;4e02   ; -> nucleo L_035C
	call L_4E15		;4e05
L_4E08:
	ld a,(0c805h)		;4e08
	and a			;4e0b
	jr z,L_4E08		;4e0c
	ld a,(0c817h)		;4e0e
	and a			;4e11
	ret nz			;4e12
	jr L_4DFB		;4e13
L_4E15:
	ld a,(0c800h)		;4e15
	call 00333h		;4e18   ; -> nucleo L_0333
	dec h			;4e1b
	ld c,(hl)			;4e1c
	sbc a,l			;4e1d
	ld c,(hl)			;4e1e
	cp h			;4e1f
	ld c,(hl)			;4e20
	inc de			;4e21
	ld c,a			;4e22
	adc a,h			;4e23
	ld c,a			;4e24
	call 0047fh		;4e25   ; -> nucleo L_047F
	xor a			;4e28
	call 004a4h		;4e29   ; -> nucleo L_04A4
	call 00450h		;4e2c   ; -> nucleo L_0450
	call 00eb0h		;4e2f   ; -> nucleo L_0EB0
	call 01631h		;4e32   ; -> nucleo L_1631
	call L_5096		;4e35
	call L_505F		;4e38
	ld hl,050bdh		;4e3b
	ld de,04858h		;4e3e
	ld a,002h		;4e41
	ld (0c802h),a		;4e43
	call L_53ED		;4e46
	ld hl,050e7h		;4e49
	ld de,08858h		;4e4c
	call L_53ED		;4e4f
	ld hl,0515bh		;4e52
	ld de,08894h		;4e55
	call L_53F1		;4e58
	ld a,004h		;4e5b
	ld (0c802h),a		;4e5d
	ld hl,05155h		;4e60
	ld de,08838h		;4e63
	call L_53F1		;4e66
	ld a,004h		;4e69
	ld (0c802h),a		;4e6b
	ld hl,0515fh		;4e6e
	ld de,03c28h		;4e71
	call L_53F1		;4e74
	xor a			;4e77
	ld (0c819h),a		;4e78
	ld (0c81ch),a		;4e7b
	ld l,a			;4e7e
	ld h,a			;4e7f
	ld (0c81ah),hl		;4e80
	ld (0c81ch),a		;4e83
	ld hl,0dd11h		;4e86
	ld b,007h		;4e89
	ld a,0ffh		;4e8b
L_4E8D:
	ld (hl),a			;4e8d
	inc hl			;4e8e
	djnz L_4E8D		;4e8f
	call L_4FD6		;4e91
	call 00499h		;4e94   ; -> nucleo L_0499
	call 00473h		;4e97   ; -> nucleo L_0473
	jp 00c5bh		;4e9a   ; -> nucleo L_0C5B
	ld hl,0c807h		;4e9d
	inc (hl)			;4ea0
	ld a,(0c819h)		;4ea1
	push af			;4ea4
	call L_52F5		;4ea5
	pop af			;4ea8
	ld hl,0c819h		;4ea9
	cp (hl)			;4eac
	jr z,L_4EB5		;4ead
	call L_4F97		;4eaf
	call L_4FD6		;4eb2
L_4EB5:
	call L_5191		;4eb5
	call L_4FAD		;4eb8
	ret			;4ebb
	call 0048eh		;4ebc   ; -> nucleo L_048E
	call L_507C		;4ebf
	xor a			;4ec2
	ld (0c81dh),a		;4ec3
	ld (0c81eh),a		;4ec6
	ld a,008h		;4ec9
	ld (0c807h),a		;4ecb
	call L_4ED4		;4ece
	jp 00c5bh		;4ed1   ; -> nucleo L_0C5B
L_4ED4:
	ld hl,0dd11h		;4ed4
	ld de,0c820h		;4ed7
	ld b,000h		;4eda
L_4EDC:
	ld a,(hl)			;4edc
	cp 0ffh		;4edd
	jr z,L_4EE7		;4edf
	ld (de),a			;4ee1
	inc de			;4ee2
	inc hl			;4ee3
	inc b			;4ee4
	jr L_4EDC		;4ee5
L_4EE7:
	ld a,b			;4ee7
	and a			;4ee8
	jr z,L_4EF4		;4ee9
	ld hl,04f02h		;4eeb
	ld bc,00011h		;4eee
	ldir		;4ef1
	ret			;4ef3
L_4EF4:
	ld hl,04efdh		;4ef4
	ld bc,00016h		;4ef7
	ldir		;4efa
	ret			;4efc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4efd..0x4f13  (22 bytes)
DATA_4EFD:
	defb 0b1h,0fch,0d2h,0abh,0d8h,0e7h,0b6h,0ech,0beh,0fch,0ffh,000h,087h,076h,09eh,07bh	; 4efd  .............v.{
	defb 07fh,092h,07fh,083h,0ffh,000h	; 4f0d

; ======================================================================
; CODIGO 0x4f13..0x4f78  (101 bytes)
; ======================================================================


	xor a			;4f13
	ld (0ca10h),a		;4f14
	ld a,004h		;4f17
	call 01314h		;4f19   ; -> nucleo L_1314
	call L_4F55		;4f1c
	ld hl,04f78h		;4f1f
	call 00edch		;4f22   ; -> nucleo L_0EDC
	call 00f04h		;4f25   ; -> nucleo L_0F04
L_4F28:
	call 00f51h		;4f28   ; -> nucleo L_0F51
	call 00227h		;4f2b   ; -> nucleo L_0227
	ld a,(0ca10h)		;4f2e
	or a			;4f31
	jr nz,L_4F28		;4f32
	ld hl,04f82h		;4f34
	call 00edch		;4f37   ; -> nucleo L_0EDC
	call 00f04h		;4f3a   ; -> nucleo L_0F04
L_4F3D:
	call 00f51h		;4f3d   ; -> nucleo L_0F51
	call 00227h		;4f40   ; -> nucleo L_0227
	ld a,(0ca10h)		;4f43
	or a			;4f46
	jr nz,L_4F3D		;4f47
	xor a			;4f49
	call 01314h		;4f4a   ; -> nucleo L_1314
	ld a,0b4h		;4f4d
	ld (0c807h),a		;4f4f
	jp 00c5bh		;4f52   ; -> nucleo L_0C5B
L_4F55:
	ld hl,0c820h		;4f55
	ld b,000h		;4f58
L_4F5A:
	ld a,(hl)			;4f5a
	inc hl			;4f5b
	cp 0ffh		;4f5c
	jr z,L_4F6E		;4f5e
	sub 0fch		;4f60
	cp 002h		;4f62
	ld a,004h		;4f64
	jr c,L_4F6A		;4f66
	ld a,008h		;4f68
L_4F6A:
	add a,b			;4f6a
	ld b,a			;4f6b
	jr L_4F5A		;4f6c
L_4F6E:
	ld a,b			;4f6e
	rrca			;4f6f
	sub 080h		;4f70
	neg		;4f72
	ld (04f79h),a		;4f74
	ret			;4f77

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4f78..0x4f8c  (20 bytes)
DATA_4F78:
	defb 028h,000h,002h,001h,001h,080h,008h,008h,020h,0c8h,038h,060h,002h,001h,001h,080h	; 4f78  (....... .8`....
	defb 008h,008h,009h,04fh	; 4f88

; ======================================================================
; CODIGO 0x4f8c..0x50bd  (305 bytes)
; ======================================================================


	ld hl,0c807h		;4f8c
	dec (hl)			;4f8f
	ret nz			;4f90
	ld a,001h		;4f91
	ld (0c817h),a		;4f93
	ret			;4f96
L_4F97:
	push af			;4f97
	call L_4FE8		;4f98
	pop af			;4f9b
	call L_4FA5		;4f9c
	ld c,001h		;4f9f
	call L_501D		;4fa1
	ret			;4fa4
L_4FA5:
	ld hl,05111h		;4fa5
	call 00329h		;4fa8   ; -> nucleo L_0329
	ld a,(hl)			;4fab
	ret			;4fac
L_4FAD:
	ld hl,0d600h		;4fad
	ld a,(0c807h)		;4fb0
	and 020h		;4fb3
	ld a,03ah		;4fb5
	jr z,L_4FBB		;4fb7
	ld a,0d8h		;4fb9
L_4FBB:
	ld (hl),a			;4fbb
	inc hl			;4fbc
	ld a,(0c81ch)		;4fbd
	add a,a			;4fc0
	add a,a			;4fc1
	add a,a			;4fc2
	add a,058h		;4fc3
	ld (hl),a			;4fc5
	inc l			;4fc6
	ld (hl),000h		;4fc7
	ld hl,0d600h		;4fc9
	ld de,06e00h		;4fcc
	ld bc,00004h		;4fcf
	call 003e1h		;4fd2   ; -> nucleo L_03E1
	ret			;4fd5
L_4FD6:
	ld a,(0c819h)		;4fd6
	call L_4FE8		;4fd9
	ld a,(0c819h)		;4fdc
	call L_4FA5		;4fdf
	ld c,002h		;4fe2
	call L_501D		;4fe4
	ret			;4fe7
L_4FE8:
	ld c,058h		;4fe8
	cp 041h		;4fea
	jr c,L_4FFA		;4fec
	ld de,08894h		;4fee
	ret z			;4ff1
	cp 042h		;4ff2
	ld d,0a6h		;4ff4
	ret z			;4ff6
	ld d,0b0h		;4ff7
	ret			;4ff9
L_4FFA:
	ld b,000h		;4ffa
L_4FFC:
	inc b			;4ffc
	sub 00ah		;4ffd
	jr nc,L_4FFC		;4fff
	add a,00ah		;5001
	ld c,a			;5003
	ld a,b			;5004
	add a,a			;5005
	ld b,a			;5006
	add a,a			;5007
	add a,a			;5008
	add a,b			;5009
	add a,04eh		;500a
	ld e,a			;500c
	ld a,c			;500d
	add a,a			;500e
	ld c,a			;500f
	add a,a			;5010
	add a,a			;5011
	add a,c			;5012
	cp 032h		;5013
	jr c,L_5019		;5015
	add a,00eh		;5017
L_5019:
	add a,048h		;5019
	ld d,a			;501b
	ret			;501c
L_501D:
	cp 05eh		;501d
	jr nz,L_503B		;501f
	push bc			;5021
	push de			;5022
	call L_503B		;5023
	pop de			;5026
	pop bc			;5027
	ld a,d			;5028
	add a,008h		;5029
	ld d,a			;502b
	ld a,067h		;502c
	push bc			;502e
	push de			;502f
	call L_503B		;5030
	pop de			;5033
	pop bc			;5034
	ld a,d			;5035
	add a,008h		;5036
	ld d,a			;5038
	ld a,05dh		;5039
L_503B:
	ld b,a			;503b
	and 01fh		;503c
	add a,a			;503e
	add a,a			;503f
	add a,a			;5040
	ld h,a			;5041
	ld a,b			;5042
	and 0e0h		;5043
	rra			;5045
	rra			;5046
	ld l,a			;5047
	dec c			;5048
	ld a,0c0h		;5049
	jr z,L_5054		;504b
	dec c			;504d
	ld a,090h		;504e
	jr z,L_5054		;5050
	ld a,060h		;5052
L_5054:
	add a,l			;5054
	ld l,a			;5055
	ld a,003h		;5056
	ld bc,00808h		;5058
	call 006ffh		;505b   ; -> nucleo L_06FF
	ret			;505e
L_505F:
	call L_507C		;505f
	ld hl,03050h		;5062
	ld bc,0a058h		;5065
	ld a,022h		;5068
	ld d,000h		;506a
	call 006c3h		;506c   ; -> nucleo L_06C3
	ld hl,03050h		;506f
	ld de,0a058h		;5072
	ld c,003h		;5075
	xor a			;5077
	call 00644h		;5078   ; -> nucleo L_0644
	ret			;507b
L_507C:
	ld hl,03020h		;507c
	ld bc,0a028h		;507f
	ld a,022h		;5082
	ld d,000h		;5084
	call 006c3h		;5086   ; -> nucleo L_06C3
	ld hl,03020h		;5089
	ld de,0a028h		;508c
	ld c,003h		;508f
	xor a			;5091
	call 00644h		;5092   ; -> nucleo L_0644
	ret			;5095
L_5096:
	xor a			;5096
	ld (0faf6h),a		;5097
	ld hl,05171h		;509a
	ld de,07800h		;509d
	ld bc,00020h		;50a0
	call 003e1h		;50a3   ; -> nucleo L_03E1
	ld hl,06c00h		;50a6
	ld a,001h		;50a9
	ld bc,00020h		;50ab
	call 00c33h		;50ae   ; -> nucleo L_0C33
	ld hl,06e00h		;50b1
	ld a,0d8h		;50b4
	ld bc,00080h		;50b6
	call 00c33h		;50b9   ; -> nucleo L_0C33
	ret			;50bc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x50bd..0x5191  (212 bytes)
DATA_50BD:
	defb 0abh,0ach,0adh,0aeh,0afh,0f4h,0b0h,0b1h,0b2h,0b3h,0b4h,0f4h,0b5h,0b6h,0b7h,0b8h	; 50bd  ................
	defb 0b9h,0f4h,0bah,0bbh,0bch,0bdh,0beh,0f4h,0bfh,0c0h,0c1h,0c2h,0c3h,0f4h,0c4h,0c5h	; 50cd  ................
	defb 0c6h,0c7h,0c8h,0f4h,0c9h,0cah,0cbh,0cch,0cdh,0ffh,0ceh,0feh,0cfh,0feh,0d0h,0f4h	; 50dd  ................
	defb 0d1h,0d2h,0d3h,0d4h,0d5h,0f4h,0d6h,0d7h,0d8h,0feh,0feh,0f4h,0d9h,0dah,0dbh,0dch	; 50ed  ................
	defb 0ddh,0f4h,0deh,0feh,0dfh,0feh,0e0h,0f4h,0e1h,0feh,0fdh,0fch,0ech,0f4h,0feh,0feh	; 50fd  ................
	defb 0feh,0f9h,0f8h,0ffh,0abh,0ach,0adh,0aeh,0afh,0ceh,0feh,0cfh,0feh,0d0h,0b0h,0b1h	; 510d  ................
	defb 0b2h,0b3h,0b4h,0d1h,0d2h,0d3h,0d4h,0d5h,0b5h,0b6h,0b7h,0b8h,0b9h,0d6h,0d7h,0d8h	; 511d  ................
	defb 0feh,0feh,0bah,0bbh,0bch,0bdh,0beh,0d9h,0dah,0dbh,0dch,0ddh,0bfh,0c0h,0c1h,0c2h	; 512d  ................
	defb 0c3h,0deh,0feh,0dfh,0feh,0e0h,0c4h,0c5h,0c6h,0c7h,0c8h,0e1h,0feh,0fdh,0fch,0ech	; 513d  ................
	defb 0c9h,0cah,0cbh,0cch,0cdh,05eh,0f9h,0f8h,0e7h,0b6h,0ech,0beh,0fch,0ffh,05eh,067h	; 514d  .....^........^g
	defb 05dh,0ffh,0ech,05eh,067h,06dh,06bh,072h,0feh,072h,068h,06eh,06bh,0feh,067h,05ah	; 515d  ]..^gmkr.rhnk.gZ
	defb 066h,05eh,0ech,0ffh,000h,000h,000h,000h,000h,000h,0ffh,0ffh,000h,000h,000h,000h	; 516d  f^..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 517d  ................
	defb 000h,000h,000h,000h	; 518d

; ======================================================================
; CODIGO 0x5191..0x51fa  (105 bytes)
; ======================================================================


L_5191:
	ld a,(0c01ah)		;5191
	bit 4,a		;5194
	jr nz,L_51CA		;5196
	bit 5,a		;5198
	jp nz,L_519E		;519a
	ret			;519d
L_519E:
	call L_51B3		;519e
	call L_524F		;51a1
	cp 004h		;51a4
	jr z,L_519E		;51a6
	ld hl,0c81ch		;51a8
	ld a,(hl)			;51ab
	and a			;51ac
	jr z,L_51B0		;51ad
	dec (hl)			;51af
L_51B0:
	jp L_522D		;51b0
L_51B3:
	ld a,(0c81ch)		;51b3
	ld c,a			;51b6
	ld hl,0dd11h		;51b7
	call 00329h		;51ba   ; -> nucleo L_0329
	ld e,l			;51bd
	ld d,h			;51be
	inc hl			;51bf
	ld a,006h		;51c0
	sub c			;51c2
	ld c,a			;51c3
	ld b,000h		;51c4
	ld a,(hl)			;51c6
	ldir		;51c7
	ret			;51c9
L_51CA:
	ld a,065h		;51ca
	call 002f0h		;51cc   ; -> nucleo L_02F0
	call L_5249		;51cf
	call 00333h		;51d2   ; -> nucleo L_0333
	rst 18h			;51d5
	ld d,c			;51d6
	jp m,00351h		;51d7   ; -> nucleo L_0351
	ld d,d			;51da
	dec bc			;51db
	ld d,d			;51dc
	inc l			;51dd
	ld d,d			;51de
	ld a,(0c819h)		;51df
	call L_4FA5		;51e2
	ld c,a			;51e5
	ld hl,0dd11h		;51e6
	ld de,0c81ch		;51e9
	ld a,(de)			;51ec
	call 00329h		;51ed   ; -> nucleo L_0329
	ld (hl),c			;51f0
	ld a,(de)			;51f1
	cp 005h		;51f2
	jr nc,$+57		;51f4
	inc a			;51f6
	ld (de),a			;51f7
	jr $+53		;51f8

; ----------------------------------------------------------------------
; DATOS sin identificar  0x51fa..0x520b  (17 bytes)
DATA_51FA:
	defb 021h,01ch,0c8h,07eh,0feh,005h,0d0h,034h,0c9h,021h,01ch,0c8h,07eh,0a7h,0c8h,035h	; 51fa  !..~...4.!..~..5
	defb 0c9h	; 520a

; ======================================================================
; CODIGO 0x520b..0x5226  (27 bytes)
; ======================================================================


	ld a,078h		;520b
	call 00233h		;520d   ; -> nucleo L_0233
	ld de,0dd11h		;5210
	ld a,(de)			;5213
	inc a			;5214
	jp nz,00c5bh		;5215   ; -> nucleo L_0C5B
	ld hl,05226h		;5218
	ld bc,00006h		;521b
	ldir		;521e
	call L_522D		;5220
	jp 00c5bh		;5223   ; -> nucleo L_0C5B

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5226..0x522d  (7 bytes)
DATA_5226:
	defb 0b1h,0fch,0d2h,0abh,0d8h,0ffh,0c9h	; 5226

; ======================================================================
; CODIGO 0x522d..0x52d9  (172 bytes)
; ======================================================================


L_522D:
	ld hl,0dd11h		;522d
	ld de,05838h		;5230
	ld b,006h		;5233
L_5235:
	ld a,(hl)			;5235
	inc hl			;5236
	ld c,002h		;5237
	push bc			;5239
	push hl			;523a
	push de			;523b
	call L_501D		;523c
	pop de			;523f
	pop hl			;5240
	pop bc			;5241
	ld a,d			;5242
	add a,008h		;5243
	ld d,a			;5245
	djnz L_5235		;5246
	ret			;5248
L_5249:
	ld a,(0c819h)		;5249
	call L_4FA5		;524c
L_524F:
	cp 05eh		;524f
	jr z,L_5273		;5251
	cp 0f8h		;5253
	jr z,L_5282		;5255
	cp 0f9h		;5257
	jr z,L_5276		;5259
	cp 0fdh		;525b
	jr z,L_52B7		;525d
	cp 0fch		;525f
	jr z,L_52B2		;5261
	cp 0e1h		;5263
	jr z,L_529E		;5265
	cp 0ech		;5267
	jr z,L_5296		;5269
	sub 0d9h		;526b
	cp 008h		;526d
	jr c,L_5296		;526f
	xor a			;5271
	ret			;5272
L_5273:
	ld a,003h		;5273
	ret			;5275
L_5276:
	ld a,(0c81ch)		;5276
	and a			;5279
	jr z,L_527F		;527a
	ld a,002h		;527c
	ret			;527e
L_527F:
	ld a,004h		;527f
	ret			;5281
L_5282:
	ld a,(0c81ch)		;5282
	cp 005h		;5285
	jr z,L_527F		;5287
	ld hl,0dd11h		;5289
	call 00329h		;528c   ; -> nucleo L_0329
	ld a,(hl)			;528f
	inc a			;5290
	jr z,L_527F		;5291
	ld a,001h		;5293
	ret			;5295
L_5296:
	ld a,(0c81ch)		;5296
	and a			;5299
	jr z,L_527F		;529a
	xor a			;529c
	ret			;529d
L_529E:
	ld a,(0c81ch)		;529e
	and a			;52a1
	jr z,L_527F		;52a2
	dec a			;52a4
	ld hl,0dd11h		;52a5
	call 00329h		;52a8   ; -> nucleo L_0329
	ld a,(hl)			;52ab
	cp 0e1h		;52ac
	jr z,L_527F		;52ae
	xor a			;52b0
	ret			;52b1
L_52B2:
	ld de,052d9h		;52b2
	jr L_52BA		;52b5
L_52B7:
	ld de,052efh		;52b7
L_52BA:
	ld a,(0c81ch)		;52ba
	and a			;52bd
	jr z,L_527F		;52be
	dec a			;52c0
	ld hl,0dd11h		;52c1
	call 00329h		;52c4   ; -> nucleo L_0329
	ld c,(hl)			;52c7
	call L_52CF		;52c8
	jr c,L_527F		;52cb
	xor a			;52cd
	ret			;52ce
L_52CF:
	ld a,(de)			;52cf
	and a			;52d0
	scf			;52d1
	ret z			;52d2
	inc de			;52d3
	cp c			;52d4
	jr nz,L_52CF		;52d5
	xor a			;52d7
	ret			;52d8

; ----------------------------------------------------------------------
; DATOS sin identificar  0x52d9..0x52f5  (28 bytes)
DATA_52D9:
	defb 0adh,0b0h,0b1h,0b2h,0b3h,0b4h,0b5h,0b6h,0b7h,0b8h,0b9h,0bah,0bbh,0bch,0bdh,0beh	; 52d9  ................
	defb 0c4h,0c5h,0c6h,0c7h,0c8h,000h,0c4h,0c5h,0c6h,0c7h,0c8h,000h	; 52e9  ............

; ======================================================================
; CODIGO 0x52f5..0x5530  (571 bytes)
; ======================================================================


L_52F5:
	call L_5303		;52f5
	ld a,(0c819h)		;52f8
	call L_4FA5		;52fb
	cp 0feh		;52fe
	ret nz			;5300
	jr L_52F5		;5301
L_5303:
	ld a,(0c01ah)		;5303
	ld c,a			;5306
	bit 4,a		;5307
	ret nz			;5309
	bit 5,a		;530a
	ret nz			;530c
	and 00fh		;530d
	ld a,064h		;530f
	call nz,002f0h		;5311   ; -> nucleo L_02F0
	bit 0,c		;5314
	call nz,L_534D		;5316
	bit 1,c		;5319
	call nz,L_5391		;531b
	bit 2,c		;531e
	call nz,L_53D2		;5320
	bit 3,c		;5323
	call nz,L_53B6		;5325
	ld hl,(0c81ah)		;5328
	ld a,l			;532b
	cp 006h		;532c
	jr nz,L_5342		;532e
	ld a,h			;5330
	cp 006h		;5331
	jr c,L_5342		;5333
	cp 008h		;5335
	ld a,041h		;5337
	jr c,L_5349		;5339
	ld a,042h		;533b
	jr z,L_5349		;533d
	inc a			;533f
	jr L_5349		;5340
L_5342:
	ld a,l			;5342
	add a,a			;5343
	add a,a			;5344
	add a,a			;5345
	add a,l			;5346
	add a,l			;5347
	add a,h			;5348
L_5349:
	ld (0c819h),a		;5349
	ret			;534c
L_534D:
	ld hl,0c81ah		;534d
	ld a,(hl)			;5350
	cp 006h		;5351
	jr z,L_5385		;5353
	and a			;5355
	jr nz,L_538C		;5356
	ld a,(0c81bh)		;5358
	cp 005h		;535b
	jr c,L_538C		;535d
	cp 008h		;535f
	jr c,L_536A		;5361
	jr z,L_536F		;5363
L_5365:
	ld hl,00906h		;5365
	jr L_5381		;5368
L_536A:
	ld hl,00606h		;536a
	jr L_5381		;536d
L_536F:
	ld hl,00806h		;536f
	jr L_5381		;5372
L_5374:
	ld hl,00406h		;5374
	jr L_5381		;5377
L_5379:
	ld hl,00500h		;5379
	jr L_5381		;537c
L_537E:
	ld hl,00505h		;537e
L_5381:
	ld (0c81ah),hl		;5381
	ret			;5384
L_5385:
	ld a,(0c81bh)		;5385
	cp 006h		;5388
	jr z,L_537E		;538a
L_538C:
	dec (hl)			;538c
	ret p			;538d
	ld (hl),006h		;538e
	ret			;5390
L_5391:
	ld hl,0c81ah		;5391
	ld a,(hl)			;5394
	cp 005h		;5395
	jr c,L_53B4		;5397
	jr z,L_53A5		;5399
	ld (hl),000h		;539b
	ld a,(0c81bh)		;539d
	cp 006h		;53a0
	jr z,L_5379		;53a2
	ret			;53a4
L_53A5:
	ld a,(0c81bh)		;53a5
	cp 005h		;53a8
	jr c,L_53B4		;53aa
	cp 008h		;53ac
	jr c,L_536A		;53ae
	jr z,L_536F		;53b0
	jr L_5365		;53b2
L_53B4:
	inc (hl)			;53b4
	ret			;53b5
L_53B6:
	ld hl,0c81bh		;53b6
	ld a,(hl)			;53b9
	ld a,(0c81ah)		;53ba
	cp 006h		;53bd
	jr nz,L_53CA		;53bf
	ld a,(hl)			;53c1
	cp 004h		;53c2
	jr z,L_536A		;53c4
	cp 006h		;53c6
	jr z,L_536F		;53c8
L_53CA:
	inc (hl)			;53ca
	ld a,(hl)			;53cb
	cp 00ah		;53cc
	ret c			;53ce
	ld (hl),000h		;53cf
	ret			;53d1
L_53D2:
	ld hl,0c81bh		;53d2
	ld a,(hl)			;53d5
	ld a,(0c81ah)		;53d6
	cp 006h		;53d9
	jr nz,L_53E8		;53db
	ld a,(hl)			;53dd
	cp 005h		;53de
	jr c,L_53E8		;53e0
	cp 008h		;53e2
	jr z,L_536A		;53e4
	jr c,L_5374		;53e6
L_53E8:
	dec (hl)			;53e8
	ret p			;53e9
	ld (hl),009h		;53ea
	ret			;53ec
L_53ED:
	ld a,001h		;53ed
	jr L_53F2		;53ef
L_53F1:
	xor a			;53f1
L_53F2:
	ld (0d702h),a		;53f2
L_53F5:
	ld (0d700h),de		;53f5
L_53F9:
	ld a,(hl)			;53f9
	inc hl			;53fa
	cp 0ffh		;53fb
	ret z			;53fd
	cp 0f4h		;53fe
	jr z,L_5419		;5400
	call 00b8ah		;5402   ; -> nucleo L_0B8A
	ld a,(0d702h)		;5405
	ld b,008h		;5408
	and a			;540a
	jr z,L_540F		;540b
	ld b,00ah		;540d
L_540F:
	ld a,d			;540f
	add a,b			;5410
	ld d,a			;5411
	jr nc,L_53F9		;5412
	ld a,e			;5414
	add a,b			;5415
	ld e,a			;5416
	jr L_53F9		;5417
L_5419:
	ld de,(0d700h)		;5419
	ld a,(0c802h)		;541d
	ld b,008h		;5420
	cp 002h		;5422
	jr nz,L_5428		;5424
	ld b,00ah		;5426
L_5428:
	ld a,b			;5428
	add a,e			;5429
	ld e,a			;542a
	jr L_53F5		;542b
L_542D:
	ld a,001h		;542d
	ld (0c92fh),a		;542f
	xor a			;5432
	ld (0c93fh),a		;5433
	ret			;5436
L_5437:
	ld a,(0c93fh)		;5437
	call 00333h		;543a   ; -> nucleo L_0333
	ld c,l			;543d
	ld d,h			;543e
	ld a,(hl)			;543f
	ld d,h			;5440
	adc a,a			;5441
	ld d,h			;5442
	xor d			;5443
	ld d,h			;5444
	out (054h),a		;5445
	sub 054h		;5447
	ret pe			;5449
	ld d,h			;544a
	push af			;544b
	ld d,h			;544c
	call 00450h		;544d   ; -> nucleo L_0450
	call 00e57h		;5450   ; -> nucleo L_0E57
	call 00c1ch		;5453   ; -> nucleo L_0C1C
	ld hl,0563dh		;5456
	call 00e88h		;5459   ; -> nucleo L_0E88
	ld hl,00000h		;545c
	ld de,04020h		;545f
	ld bc,08050h		;5462
	ld a,003h		;5465
	call 006ffh		;5467   ; -> nucleo L_06FF
	ld a,00ch		;546a
	call 00d4fh		;546c   ; -> nucleo L_0D4F
	ld a,03eh		;546f
	call 002f0h		;5471   ; -> nucleo L_02F0
	ld a,0b4h		;5474
	ld (0c946h),a		;5476
L_5479:
	ld hl,0c93fh		;5479
	inc (hl)			;547c
	ret			;547d
	ld hl,0c946h		;547e
	dec (hl)			;5481
	ret nz			;5482
	xor a			;5483
	ld (0c902h),a		;5484
	ld a,009h		;5487
	ld (0c901h),a		;5489
	jp L_5479		;548c
	call L_550D		;548f
	ret nc			;5492
	call L_5665		;5493
	call 00499h		;5496   ; -> nucleo L_0499
	ld a,032h		;5499
	ld (0c946h),a		;549b
	xor a			;549e
	ld (0c902h),a		;549f
	ld a,009h		;54a2
	ld (0c901h),a		;54a4
	jp L_5479		;54a7
	ld hl,0c946h		;54aa
	ld a,(hl)			;54ad
	and a			;54ae
	jr z,L_54B3		;54af
	dec (hl)			;54b1
	ret			;54b2
L_54B3:
	ld hl,0c901h		;54b3
	dec (hl)			;54b6
	ret nz			;54b7
	ld (hl),009h		;54b8
	ld hl,0c902h		;54ba
	ld a,(hl)			;54bd
	cp 006h		;54be
	jp nc,L_5479		;54c0
	inc (hl)			;54c3
	ld hl,05553h		;54c4
	call 0033dh		;54c7   ; -> nucleo L_033D
	push hl			;54ca
	call 00520h		;54cb   ; -> nucleo L_0520
	pop hl			;54ce
	call 00e88h		;54cf   ; -> nucleo L_0E88
	ret			;54d2
	jp L_5479		;54d3
	ld a,(0ca10h)		;54d6
	or a			;54d9
	jr z,L_54E0		;54da
	call L_5676		;54dc
	ret			;54df
L_54E0:
	ld a,001h		;54e0
	ld (0c946h),a		;54e2
	jp L_5479		;54e5
	ld hl,0c946h		;54e8
	dec (hl)			;54eb
	jr z,L_54F2		;54ec
	call L_5676		;54ee
	ret			;54f1
L_54F2:
	jp L_5479		;54f2
	ld a,005h		;54f5
	call 00d20h		;54f7   ; -> nucleo L_0D20
	call 00450h		;54fa   ; -> nucleo L_0450
	ld a,0d8h		;54fd
	ld hl,06e00h		;54ff
	call 003f4h		;5502   ; -> nucleo L_03F4
	call 0048eh		;5505   ; -> nucleo L_048E
	xor a			;5508
	ld (0c92fh),a		;5509
	ret			;550c
L_550D:
	ld hl,0c901h		;550d
	dec (hl)			;5510
	ret nz			;5511
	ld (hl),009h		;5512
	inc hl			;5514
	ld a,(hl)			;5515
	cp 005h		;5516
	ccf			;5518
	ret c			;5519
	inc (hl)			;551a
	ld c,a			;551b
	add a,a			;551c
	add a,a			;551d
	add a,a			;551e
	sub c			;551f
	ld hl,05530h		;5520
	call 00329h		;5523   ; -> nucleo L_0329
	push hl			;5526
	call 00520h		;5527   ; -> nucleo L_0520
	pop hl			;552a
	call 00e88h		;552b   ; -> nucleo L_0E88
	and a			;552e
	ret			;552f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5530..0x5665  (309 bytes)
DATA_5530:
	defb 002h,036h,003h,003h,057h,006h,0ffh,002h,047h,004h,003h,067h,006h,0ffh,002h,057h	; 5530  .6..W...G..g...W
	defb 005h,003h,077h,007h,0ffh,002h,067h,006h,003h,077h,007h,0ffh,002h,077h,007h,003h	; 5540  ..w...g..w...w..
	defb 077h,007h,0ffh,061h,055h,086h,055h,0abh,055h,0cah,055h,0e9h,055h,005h,056h,021h	; 5550  w..aU.U.U.U.U.V!
	defb 056h,002h,066h,006h,003h,066h,006h,004h,053h,005h,005h,040h,003h,006h,054h,004h	; 5560  V.f..f..S..@..T.
	defb 007h,031h,001h,008h,011h,001h,009h,013h,003h,00ah,066h,006h,00bh,030h,001h,00dh	; 5570  .1........f..0..
	defb 070h,007h,00fh,010h,000h,0ffh,002h,055h,005h,003h,055h,005h,004h,052h,004h,005h	; 5580  p......U..U..R..
	defb 040h,002h,006h,053h,003h,007h,030h,000h,008h,020h,000h,009h,022h,002h,00ah,065h	; 5590  @..S..0.. .."..e
	defb 005h,00bh,030h,000h,00dh,070h,007h,00fh,020h,000h,0ffh,002h,044h,004h,003h,054h	; 55a0  ..0..p.. ...D..T
	defb 004h,004h,051h,003h,005h,040h,001h,006h,052h,002h,007h,030h,000h,009h,031h,001h	; 55b0  ..Q..@..R..0..1.
	defb 00ah,064h,004h,00bh,030h,000h,00dh,070h,007h,0ffh,002h,043h,003h,003h,053h,003h	; 55c0  .d..0..p...C..S.
	defb 004h,050h,002h,005h,040h,000h,006h,051h,001h,007h,030h,000h,009h,030h,000h,00ah	; 55d0  .P..@..Q..0..0..
	defb 063h,003h,00bh,030h,000h,00dh,070h,007h,0ffh,002h,042h,002h,003h,052h,002h,004h	; 55e0  c..0..p...B..R..
	defb 050h,001h,005h,040h,000h,006h,050h,000h,007h,030h,000h,00ah,062h,002h,00bh,030h	; 55f0  P..@..P..0..b..0
	defb 000h,00dh,070h,007h,0ffh,002h,041h,001h,003h,051h,001h,004h,050h,000h,005h,040h	; 5600  ..p...A..Q..P..@
	defb 000h,006h,050h,000h,007h,030h,000h,00ah,061h,001h,00bh,030h,000h,00dh,070h,007h	; 5610  ..P..0..a..0..p.
	defb 0ffh,002h,040h,000h,003h,050h,000h,004h,050h,000h,005h,040h,000h,006h,050h,000h	; 5620  ..@..P..P..@..P.
	defb 007h,030h,000h,00ah,060h,000h,00bh,030h,000h,00dh,070h,007h,0ffh,001h,077h,007h	; 5630  .0..`..0..p...w.
	defb 002h,025h,002h,003h,046h,005h,004h,064h,006h,005h,050h,004h,006h,065h,005h,007h	; 5640  .%..F..d..P..e..
	defb 032h,002h,008h,002h,002h,009h,004h,004h,00ah,077h,007h,00bh,030h,002h,00dh,070h	; 5650  2........w..0..p
	defb 007h,00fh,000h,000h,0ffh	; 5660

; ======================================================================
; CODIGO 0x5665..0x57f0  (395 bytes)
; ======================================================================


L_5665:
	ld hl,0d800h		;5665
	ld de,0d801h		;5668
	ld (hl),000h		;566b
	ld bc,001ffh		;566d
	ldir		;5670
	call L_57D4		;5672
	ret			;5675
L_5676:
	call L_5683		;5676
	call L_56C4		;5679
	call L_576E		;567c
	call L_57A8		;567f
	ret			;5682
L_5683:
	ld hl,0c945h		;5683
	inc (hl)			;5686
	ld a,(hl)			;5687
	and 007h		;5688
	ret nz			;568a
	ld hl,0d800h		;568b
	ld de,00010h		;568e
	ld b,020h		;5691
L_5693:
	ld a,(hl)			;5693
	and a			;5694
	jr z,L_569B		;5695
	add hl,de			;5697
	djnz L_5693		;5698
	ret			;569a
L_569B:
	ld (hl),001h		;569b
	inc l			;569d
	ld c,000h		;569e
	ld (hl),001h		;56a0
	inc l			;56a2
	ld (hl),c			;56a3
	inc l			;56a4
	ld (hl),020h		;56a5
	inc l			;56a7
	ld (hl),c			;56a8
	inc l			;56a9
	ld a,r		;56aa
	and 07fh		;56ac
	add a,040h		;56ae
	ld (hl),a			;56b0
	inc l			;56b1
	ld (hl),c			;56b2
	inc l			;56b3
	ld (hl),c			;56b4
	inc l			;56b5
	ld (hl),c			;56b6
	inc l			;56b7
	ld (hl),c			;56b8
	inc l			;56b9
	ld a,r		;56ba
	and 004h		;56bc
	ld (hl),a			;56be
	inc l			;56bf
	ld a,001h		;56c0
	ld (hl),a			;56c2
	ret			;56c3
L_56C4:
	ld ix,0d800h		;56c4
	ld b,020h		;56c8
L_56CA:
	push bc			;56ca
	call L_56DA		;56cb
	call L_5738		;56ce
	pop bc			;56d1
	ld de,00010h		;56d2
	add ix,de		;56d5
	djnz L_56CA		;56d7
	ret			;56d9
L_56DA:
	ld a,(ix+000h)		;56da
	and a			;56dd
	ret z			;56de
	call L_571D		;56df
	dec (ix+001h)		;56e2
	ret nz			;56e5
	ld a,r		;56e6
	and 00fh		;56e8
	add a,010h		;56ea
	ld (ix+001h),a		;56ec
	ld e,(ix+008h)		;56ef
	ld d,(ix+009h)		;56f2
	ld h,000h		;56f5
	ld a,r		;56f7
	and 00fh		;56f9
	add a,004h		;56fb
	bit 0,a		;56fd
	jr z,L_5704		;56ff
	neg		;5701
	dec h			;5703
L_5704:
	ld l,a			;5704
	add hl,de			;5705
	ld (ix+008h),l		;5706
	ld (ix+009h),h		;5709
	ld a,r		;570c
	and 00fh		;570e
	ld hl,00060h		;5710
	call 00329h		;5713   ; -> nucleo L_0329
	ld (ix+006h),l		;5716
	ld (ix+007h),h		;5719
	ret			;571c
L_571D:
	dec (ix+00bh)		;571d
	ret nz			;5720
	ld a,r		;5721
	and 003h		;5723
	add a,002h		;5725
	ld (ix+00bh),a		;5727
	ld a,(ix+00ch)		;572a
	dec a			;572d
	ld a,001h		;572e
	jr nz,L_5734		;5730
	ld a,00dh		;5732
L_5734:
	ld (ix+00ch),a		;5734
	ret			;5737
L_5738:
	ld a,(ix+000h)		;5738
	and a			;573b
	ret z			;573c
	ld e,(ix+002h)		;573d
	ld d,(ix+003h)		;5740
	ld l,(ix+006h)		;5743
	ld h,(ix+007h)		;5746
	add hl,de			;5749
	ld (ix+002h),l		;574a
	ld (ix+003h),h		;574d
	ld a,h			;5750
	cp 068h		;5751
	jr nc,L_5769		;5753
	ld e,(ix+004h)		;5755
	ld d,(ix+005h)		;5758
	ld l,(ix+008h)		;575b
	ld h,(ix+009h)		;575e
	add hl,de			;5761
	ld (ix+004h),l		;5762
	ld (ix+005h),h		;5765
	ret			;5768
L_5769:
	ld (ix+000h),000h		;5769
	ret			;576d
L_576E:
	ld ix,0d800h		;576e
	ld de,00010h		;5772
	ld hl,0d600h		;5775
	ld b,020h		;5778
L_577A:
	ld a,(ix+000h)		;577a
	and a			;577d
	jr z,L_57A2		;577e
	ld a,(ix+005h)		;5780
	cp 040h		;5783
	jr c,L_57A2		;5785
	cp 0b8h		;5787
	jr nc,L_57A2		;5789
	ld c,a			;578b
	ld a,(ix+003h)		;578c
	ld (hl),a			;578f
	inc hl			;5790
	ld (hl),c			;5791
	inc hl			;5792
	ld a,(ix+00ah)		;5793
	ld (hl),a			;5796
L_5797:
	inc hl			;5797
	ld a,(ix+00ch)		;5798
	ld (hl),a			;579b
	inc hl			;579c
	add ix,de		;579d
	djnz L_577A		;579f
	ret			;57a1
L_57A2:
	ld (hl),0e0h		;57a2
	inc hl			;57a4
	inc hl			;57a5
	jr L_5797		;57a6
L_57A8:
	ld hl,0d600h		;57a8
	ld de,06e00h		;57ab
	ld bc,00080h		;57ae
	call 003e1h		;57b1   ; -> nucleo L_03E1
	ld hl,06c00h		;57b4
	call 00402h		;57b7   ; -> nucleo L_0402
	ld a,(00007h)		;57ba
	ld c,a			;57bd
	ld hl,0d603h		;57be
	ld b,020h		;57c1
L_57C3:
	push bc			;57c3
	ld b,010h		;57c4
	ld a,(hl)			;57c6
L_57C7:
	out (c),a		;57c7
	nop			;57c9
	djnz L_57C7		;57ca
	inc hl			;57cc
	inc hl			;57cd
	inc hl			;57ce
	inc hl			;57cf
	pop bc			;57d0
	djnz L_57C3		;57d1
	ret			;57d3
L_57D4:
	xor a			;57d4
	ld (0faf6h),a		;57d5
	ld hl,057f0h		;57d8
	ld de,07800h		;57db
	ld bc,00040h		;57de
	call 003e1h		;57e1   ; -> nucleo L_03E1
	ld hl,06e00h		;57e4
	ld a,0d8h		;57e7
	ld bc,00080h		;57e9
	call 00c33h		;57ec   ; -> nucleo L_0C33
	ret			;57ef

; ----------------------------------------------------------------------
; DATOS sin identificar  0x57f0..0x6428  (3128 bytes)
DATA_57F0:
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,000h,000h,000h,000h,000h,000h	; 57f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,080h,080h,000h,000h,000h,000h,000h,000h,000h	; 5800  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5810  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h	; 5820  ................
	defb 018h,020h,000h,001h,010h,0c8h,003h,002h,08ah,058h,090h,010h,000h,001h,004h,0e8h	; 5830  . .......X......
	defb 008h,004h,0f2h,059h,038h,010h,000h,001h,00dh,0e8h,008h,002h,0deh,05ah,090h,010h	; 5840  ...Y8........Z..
	defb 000h,001h,004h,0e8h,008h,004h,0e1h,05bh,090h,010h,000h,001h,004h,0e8h,001h,004h	; 5850  .......[........
	defb 084h,05ch,090h,010h,000h,001h,004h,0e8h,001h,004h,009h,05eh,090h,010h,000h,001h	; 5860  .\.........^....
	defb 004h,0e8h,006h,004h,0f6h,05eh,038h,010h,000h,001h,00dh,0e8h,006h,004h,002h,060h	; 5870  .....^8........`
	defb 038h,060h,000h,001h,007h,098h,006h,004h,0cah,060h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h	; 5880  8`.......`......
	defb 0c6h,0d9h,0ech,0b7h,0beh,0e7h,0b4h,0d8h,0bah,0b2h,0beh,0ffh,002h,080h,0ffh,001h	; 5890  ................
	defb 0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,052h,050h,053h,059h,000h,051h,052h,001h	; 58a0  ........RPSY.QR.
	defb 052h,052h,002h,0ffh,002h,050h,0ffh,001h,0e4h,0c2h,0afh,0e7h,0b4h,0adh,0c7h,0fch	; 58b0  RR...P..........
	defb 003h,0beh,0adh,0b1h,0e0h,0adh,004h,06ch,068h,06ch,054h,050h,050h,053h,005h,0ffh	; 58c0  .......lhlTPPS..
	defb 001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,006h,007h,008h,009h,089h,085h,075h,09ah	; 58d0  ..............u.
	defb 07bh,0ffh,002h,050h,0ffh,001h,0ffh,001h,0e4h,0e4h,00ah,00bh,00ch,00dh,0ech,0ffh	; 58e0  {..P............
	defb 002h,050h,00eh,00fh,099h,07bh,08ch,0cch,0ach,0d8h,0aeh,0d8h,0b6h,0fch,0d8h,052h	; 58f0  .P...{.........R
	defb 0b1h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,010h,011h,089h,099h,09ch,0b9h	; 5900  ................
	defb 0adh,0bah,0fch,012h,013h,0ffh,002h,050h,0ffh,001h,0e4h,0e4h,014h,015h,0feh,0feh	; 5910  .......P........
	defb 0ech,0ffh,002h,050h,052h,059h,056h,016h,0ffh,002h,050h,0ffh,001h,0e4h,0e4h,017h	; 5920  ...PRYV...P.....
	defb 018h,015h,0feh,0ech,0ffh,002h,050h,0b8h,0fch,0d5h,0ffh,002h,0a0h,0ffh,001h,0ffh	; 5930  ......P.........
	defb 001h,0ffh,007h,008h,0e4h,0e4h,0e4h,0e4h,0e4h,019h,080h,076h,08ch,097h,07ch,07dh	; 5940  ...........v..|}
	defb 07ch,0fch,083h,0ach,01ah,08ch,009h,079h,09ah,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h	; 5950  |......y........
	defb 01bh,01ah,012h,01ch,08ch,0c4h,0fch,0ach,0afh,0d5h,0ach,0beh,0fch,0a0h,003h,01dh	; 5960  ................
	defb 0ffh,002h,060h,0ffh,001h,0e4h,0ach,01ah,08dh,0ach,01eh,01fh,079h,09ah,0fah,0b4h	; 5970  ..`.........y...
	defb 0d8h,0c5h,0fdh,0dfh,0ech,0bah,0ech,0aeh,0d8h,0b6h,0fch,0c0h,0abh,0ffh,001h,0e4h	; 5980  ................
	defb 0e4h,0e4h,0e4h,0d2h,0e1h,0b2h,0e7h,020h,021h,087h,079h,07bh,089h,0a1h,07eh,09dh	; 5990  ....... !.y{..~.
	defb 083h,079h,0fch,0ffh,002h,060h,0ffh,001h,0e4h,0e4h,010h,011h,079h,0fch,08dh,07ch	; 59a0  .y...`......y..|
	defb 0fch,07fh,07bh,0bdh,0fch,0ech,0bah,08ch,022h,023h,08dh,012h,024h,013h,0e7h,0e7h	; 59b0  ..{....."#..$...
	defb 0e7h,0ffh,002h,0ffh,0ffh,009h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h	; 59c0  ................
	defb 0ffh,001h,0ffh,007h,010h,0e4h,0e4h,0e7h,0e7h,0e7h,01bh,01ah,012h,01ch,08ch,025h	; 59d0  ...............%
	defb 026h,08ch,0c4h,0fch,0ach,0afh,0d5h,0ach,0beh,0fch,0e7h,0e7h,0e7h,0ffh,002h,080h	; 59e0  &...............
	defb 0ffh,000h,0ffh,007h,008h,0e4h,0e4h,0e4h,027h,09ah,08dh,092h,075h,000h,028h,089h	; 59f0  ........'...u.(.
	defb 088h,09ch,087h,074h,09ah,09fh,09dh,0fah,029h,0a0h,07eh,085h,079h,0fch,075h,0ffh	; 5a00  ...t....).~.y.u.
	defb 001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,08eh,082h,079h,089h,02ah,029h,087h	; 5a10  ...........y.*).
	defb 080h,09bh,079h,09fh,09bh,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,02bh,02ch	; 5a20  ..y...........+,
	defb 089h,07fh,0a1h,087h,076h,07fh,086h,075h,07bh,0e7h,0e7h,0e7h,0ffh,002h,0c0h,0ffh	; 5a30  ....v..u{.......
	defb 001h,0ffh,009h,0e4h,029h,0aeh,08ch,08eh,08fh,0a0h,092h,087h,075h,02dh,0a0h,079h	; 5a40  ....).......u-.y
	defb 07ah,0fah,02eh,0a0h,088h,079h,0fch,080h,07dh,087h,096h,086h,0fch,07ah,09ch,0ffh	; 5a50  z....y..}....z..
	defb 001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,07ah,09fh,095h,086h,02fh,0b1h,030h,079h,085h	; 5a60  .......z.../.0y.
	defb 031h,0b1h,01ah,082h,08ch,096h,08ch,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0afh,0d2h,0b6h	; 5a70  1...............
	defb 0fch,0bfh,0d3h,087h,08ch,0fah,093h,032h,07ch,08dh,091h,087h,0a1h,087h,0fch,085h	; 5a80  .......2|.......
	defb 079h,088h,075h,0ffh,002h,050h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,029h,08ch	; 5a90  y.u..P........).
	defb 01ah,087h,080h,09bh,079h,09fh,09ch,07dh,087h,079h,09ah,0ffh,007h,018h,0e7h,0e7h	; 5aa0  ....y..}.y......
	defb 0e7h,0ffh,002h,080h,0ffh,007h,010h,0ffh,009h,0ffh,001h,0ffh,001h,0e7h,0e7h,0e7h	; 5ab0  ................
	defb 06ch,067h,05ah,06dh,05ch,061h,05eh,06bh,0e9h,0b7h,0bfh,0e1h,0bbh,0deh,0ech,0eah	; 5ac0  lgZm\a^k........
	defb 087h,099h,08dh,0fch,09dh,083h,0e7h,0e7h,0e7h,0ffh,002h,080h,0ffh,000h,0ffh,007h	; 5ad0  ................
	defb 00dh,0e4h,0e4h,0b7h,0bfh,0e1h,0bbh,0deh,0ech,089h,099h,09ch,0fah,07ah,0a9h,07bh	; 5ae0  .............z.{
	defb 07ch,0fch,0a1h,08ch,07ah,0a9h,076h,08fh,0ffh,007h,016h,0e7h,0e7h,0e7h,0ffh,002h	; 5af0  |...z.v.........
	defb 030h,0ffh,001h,0ffh,007h,008h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,07fh,079h,07fh	; 5b00  0.............y.
	defb 082h,09dh,08dh,033h,0b7h,0bfh,0e1h,0bbh,0deh,0ech,034h,0ffh,001h,0e4h,0e4h,0e4h	; 5b10  ...3......4.....
	defb 0e4h,0e4h,0e4h,087h,07bh,07fh,0a8h,07ch,075h,07eh,085h,0a0h,096h,076h,093h,083h	; 5b20  ....{..|u~...v..
	defb 0fch,07fh,083h,0ffh,002h,040h,0ffh,001h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,035h,036h	; 5b30  .....@........56
	defb 0a0h,079h,076h,037h,09dh,0a1h,07eh,09dh,083h,038h,039h,08ch,03ah,083h,084h,0e7h	; 5b40  .yv7..~..89.:...
	defb 0e7h,0e7h,0ffh,002h,080h,0ffh,001h,0ffh,001h,0ffh,007h,003h,0e4h,0e4h,0e4h,0e4h	; 5b50  ................
	defb 063h,06eh,05dh,060h,05eh,066h,05eh,067h,06dh,0feh,0ffh,002h,010h,06eh,067h,062h	; 5b60  cn]`^f^gm....ngb
	defb 067h,05fh,05eh,05ch,06dh,05eh,05dh,0ffh,002h,010h,0ffh,001h,0e4h,0e4h,0e4h,0e4h	; 5b70  g_^\m^].........
	defb 0e4h,0e4h,0e4h,0e4h,0e4h,067h,05ah,064h,05eh,05dh,0feh,0ffh,002h,010h,064h,062h	; 5b80  .....gZd^]....db
	defb 067h,05dh,0ffh,002h,010h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,03bh,0feh,0ffh	; 5b90  g]..............
	defb 002h,010h,05eh,071h,05eh,05ch,06eh,06dh,05eh,0feh,0ffh,002h,010h,06bh,05ah,067h	; 5ba0  ..^q^\nm^....kZg
	defb 060h,05eh,06bh,0ffh,002h,080h,0ffh,009h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h	; 5bb0  `^k.............
	defb 0ffh,020h,003h,0ffh,007h,008h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,063h,0e7h	; 5bc0  . ............c.
	defb 06eh,0e7h,067h,0e7h,064h,0e7h,05eh,0e7h,06bh,0ffh,002h,0e0h,0ffh,020h,001h,0ffh	; 5bd0  n.g.d.^.k.... ..
	defb 000h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,08eh,087h,09bh,08ch,03ah,079h,0fch,063h,06eh	; 5be0  ...........:y.cn
	defb 067h,064h,05eh,06bh,089h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,08dh,075h,082h,0fch	; 5bf0  gd^k.........u..
	defb 07bh,07eh,09dh,099h,076h,087h,07fh,086h,075h,09ch,0e7h,0e7h,0e7h,0ffh,002h,060h	; 5c00  {~..v...u......`
	defb 0ffh,001h,0e4h,076h,07fh,088h,09fh,09dh,083h,03ch,03dh,08ch,009h,089h,076h,0aah	; 5c10  ...v.....<=...v.
	defb 080h,09ah,087h,076h,079h,08fh,0fch,0f2h,0b0h,0b3h,0fch,0f3h,089h,0ffh,001h,0e4h	; 5c20  ...vy...........
	defb 0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,08eh,07ah,080h,0fch,09ah,09dh,09ch,099h,076h,089h	; 5c30  .......z......v.
	defb 0e7h,0e7h,0e7h,0ffh,002h,0c0h,0ffh,009h,0e4h,0e4h,0e4h,0e4h,0e4h,03eh,03fh,040h	; 5c40  .............>?@
	defb 089h,041h,0a0h,087h,076h,07fh,0fch,099h,076h,087h,07fh,086h,075h,09ch,03ah,0ffh	; 5c50  .A..v...v...u.:.
	defb 002h,040h,0ffh,001h,0ffh,001h,0ffh,007h,004h,0ffh,020h,007h,0e4h,0e4h,0e4h,0e4h	; 5c60  .@........ .....
	defb 0e4h,0e4h,0e4h,0e4h,0e4h,0b1h,0fch,0d2h,0abh,0d8h,0e7h,0b6h,0ech,0beh,0fch,0ffh	; 5c70  ................
	defb 002h,0c0h,0ffh,000h,0ffh,009h,0ffh,002h,050h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0f0h	; 5c80  ........P.......
	defb 078h,09dh,08ch,03ch,03dh,08ch,079h,083h,080h,093h,089h,08ch,07dh,09ch,0ffh,001h	; 5c90  x..<=.y.....}...
	defb 0ffh,020h,007h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0feh,0f2h,0b7h,0bfh,0e1h,0bbh,0deh	; 5ca0  . ..............
	defb 0ech,0f3h,0ffh,020h,001h,087h,075h,076h,042h,043h,0f1h,0ffh,002h,024h,0ffh,009h	; 5cb0  ... ..uvBC...$..
	defb 0e4h,0f0h,0e7h,0e7h,0e7h,0afh,0d4h,087h,0b6h,0fch,0dch,0cah,0ech,08ch,076h,07fh	; 5cc0  ..............v.
	defb 088h,09fh,09dh,083h,044h,045h,0a0h,0b6h,0b5h,080h,09ch,0ffh,001h,0e4h,0e4h,0e4h	; 5cd0  ....DE..........
	defb 0e4h,0e4h,0e4h,0e4h,0e4h,046h,0ech,08ch,047h,079h,0fch,079h,09bh,0fbh,0f1h,0ffh	; 5ce0  .....F..Gy.y....
	defb 002h,024h,0ffh,009h,0e4h,0e4h,0f0h,0ech,01ah,0fah,0e7h,0e7h,0e7h,0afh,0d4h,083h	; 5cf0  .$..............
	defb 084h,087h,0b7h,0bfh,0e1h,0bbh,0deh,0ech,08ch,048h,089h,087h,0fch,0a1h,088h,0ffh	; 5d00  .........H......
	defb 001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,085h,088h,079h,0fch,09bh,079h,0fch,074h	; 5d10  ..........y..y.t
	defb 09ch,08ch,079h,0e5h,0e7h,0e7h,0e7h,0ffh,002h,008h,0ffh,001h,0e4h,0e4h,0e4h,0e4h	; 5d20  ..y.............
	defb 0e4h,0e4h,0afh,0d4h,083h,084h,08ch,044h,045h,089h,088h,089h,079h,0fch,0e5h,0e7h	; 5d30  .......DE...y...
	defb 0e7h,0e7h,0f1h,0ffh,002h,024h,0ffh,009h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0f0h,087h	; 5d40  .....$..........
	defb 0fch,076h,097h,09ah,0fah,082h,08ch,07dh,083h,077h,08dh,049h,032h,086h,0fch,0ffh	; 5d50  .v.....}.w.I2...
	defb 001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,083h,0fch,080h,099h,09bh,07fh,079h,083h	; 5d60  ..............y.
	defb 088h,075h,09ah,07fh,075h,0fbh,0ffh,002h,008h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,063h	; 5d70  .u..u..........c
	defb 06eh,067h,064h,05eh,06bh,079h,0e7h,0e7h,0e7h,04ah,08dh,080h,080h,092h,0a1h,079h	; 5d80  ngd^ky...J.....y
	defb 0fch,0ffh,001h,0e4h,0e4h,0e4h,0e4h,044h,045h,0a0h,088h,07bh,07fh,083h,03ah,089h	; 5d90  .......DE..{..:.
	defb 08dh,089h,074h,075h,079h,096h,07fh,09dh,0a1h,0f1h,0ffh,002h,024h,0ffh,009h,0e4h	; 5da0  ..tuy.......$...
	defb 0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0f0h,0ffh,020h,007h,0f2h,0b7h,0bfh,0e1h,0bbh	; 5db0  ......... ......
	defb 0deh,0ech,0f3h,0ffh,020h,001h,0e7h,0e7h,0e7h,0ffh,002h,00ch,0ffh,001h,0e4h,0e4h	; 5dc0  .... ...........
	defb 0e4h,0e4h,0e4h,0e4h,027h,09ah,08dh,07dh,08ch,0b6h,0bdh,0dah,08ch,087h,0fch,07dh	; 5dd0  ....'..}.......}
	defb 079h,089h,075h,09ch,0fbh,0ffh,002h,010h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,082h	; 5de0  y.u.............
	defb 07fh,086h,0e7h,0e7h,0e7h,0ffh,002h,005h,0afh,0d4h,083h,084h,08ch,044h,045h,096h	; 5df0  .............DE.
	defb 0e7h,0e7h,0e7h,0f1h,0ffh,002h,024h,0ffh,000h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h	; 5e00  ......$.........
	defb 0e4h,0e4h,052h,050h,054h,052h,000h,051h,052h,001h,0ffh,001h,0ffh,001h,0ffh,002h	; 5e10  ..RPTR.QR.......
	defb 018h,0e4h,0e4h,0e4h,083h,075h,08dh,075h,08ch,04bh,0e7h,0e7h,0e7h,0ffh,002h,010h	; 5e20  .....u.u.K......
	defb 0ffh,007h,002h,067h,05eh,068h,0e7h,064h,068h,05bh,05eh,0e7h,05ch,062h,06dh,072h	; 5e30  ...g^h.dh[^.\bmr
	defb 0ffh,002h,028h,0ffh,007h,001h,0ffh,009h,0e4h,0e4h,0e4h,0e4h,0e4h,04ch,0f4h,087h	; 5e40  ..(..........L..
	defb 029h,0a0h,07eh,085h,079h,0fch,075h,0fah,080h,09bh,079h,09fh,0aah,086h,075h,07bh	; 5e50  ).~.y.u...y...u{
	defb 0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,0bfh,0b9h,0fch,08ch,0c4h,0fch,0ach,0afh,0d5h	; 5e60  ................
	defb 0ach,0beh,0fch,0e7h,0b7h,0bfh,0e1h,0bbh,0deh,0ech,0ffh,002h,028h,0ffh,001h,0ffh	; 5e70  ............(...
	defb 009h,0e4h,0e4h,0e4h,0e4h,08dh,083h,07fh,086h,0b7h,0bfh,0e1h,0bbh,0deh,0ech,087h	; 5e80  ................
	defb 08dh,04dh,015h,088h,08ch,079h,0e5h,0ffh,001h,0ffh,002h,008h,0e4h,0e4h,0b1h,0fch	; 5e90  .M...y..........
	defb 0d2h,0abh,0d8h,0e7h,0b6h,0ech,0beh,0fch,08ch,03ch,03dh,089h,079h,07bh,07eh,09dh	; 5ea0  .........<=.y{~.
	defb 083h,096h,08ch,087h,08dh,0e5h,0ffh,001h,0ffh,002h,008h,0e4h,0e4h,0e4h,0e4h,0b7h	; 5eb0  ................
	defb 0d2h,0d3h,087h,0b5h,0b7h,0c7h,0fdh,0d8h,0b7h,089h,093h,084h,083h,082h,076h,04eh	; 5ec0  ..............vN
	defb 079h,0fch,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,075h,092h,0ffh,002h,005h,04fh,092h	; 5ed0  y........u....O.
	defb 09eh,076h,087h,07fh,086h,075h,09ch,0ffh,007h,003h,0e7h,0e7h,0e7h,0e7h,0e7h,0ffh	; 5ee0  .v...u..........
	defb 002h,020h,0ffh,009h,0ffh,000h,0ffh,007h,003h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h	; 5ef0  . ..............
	defb 051h,059h,059h,051h,000h,056h,001h,056h,002h,0feh,0cdh,0b7h,0b2h,0d6h,0ffh,002h	; 5f00  QYYQ.V.V........
	defb 060h,0ffh,001h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0b2h	; 5f10  `...............
	defb 0d4h,0cbh,0d2h,0d8h,003h,004h,0ffh,002h,0f0h,0ffh,002h,0f0h,0ffh,002h,0c0h,0ffh	; 5f20  ................
	defb 009h,0ffh,007h,006h,0e4h,0e4h,0bbh,0dch,0d3h,0c3h,0ech,0beh,0d8h,005h,006h,007h	; 5f30  ................
	defb 089h,078h,075h,086h,0fah,0bfh,0b9h,0fch,08ch,008h,0c4h,0fch,0b2h,0c4h,0bch,0ffh	; 5f40  .xu.............
	defb 002h,060h,0ffh,001h,0e4h,0e4h,009h,00ah,00bh,08ch,00ch,00dh,0e9h,0c4h,0fch,0ach	; 5f50  .`..............
	defb 0afh,0eah,00eh,00fh,0f2h,0d3h,0b6h,0c6h,0d9h,0ech,010h,0f3h,079h,0fch,0ffh,001h	; 5f60  ............y...
	defb 0e4h,0e4h,008h,011h,00bh,089h,096h,09dh,09ch,008h,07eh,0a1h,012h,0e9h,0c4h,0fch	; 5f70  ..........~.....
	defb 0ach,0afh,0e7h,0c4h,0b5h,0fch,0ech,0beh,0fch,0eah,00ah,00ch,0ffh,002h,0c0h,0ffh	; 5f80  ................
	defb 009h,0e4h,0e4h,0e4h,0e4h,0e4h,013h,014h,011h,015h,089h,08ch,0aah,083h,0f2h,0d3h	; 5f90  ................
	defb 0b6h,0c6h,0d9h,0ech,010h,0f3h,08dh,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,0ech,011h	; 5fa0  ................
	defb 089h,016h,017h,0e7h,0cfh,0ech,0d1h,0b6h,0abh,008h,018h,089h,019h,079h,0fch,09bh	; 5fb0  .............y..
	defb 0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,082h,08ch,0ffh,002h,030h	; 5fc0  ...............0
	defb 058h,050h,0e3h,079h,0fch,079h,075h,095h,085h,0ffh,002h,0c0h,0ffh,009h,0ffh,001h	; 5fd0  XP.y.yu.........
	defb 0ffh,007h,008h,0e4h,0e4h,0e7h,0e7h,0e7h,07dh,08ch,087h,07ah,0fah,01ah,01bh,01ch	; 5fe0  ........}..z....
	defb 08ch,01dh,01eh,079h,0fch,01fh,095h,085h,07fh,083h,0e7h,0e7h,0e7h,0ffh,002h,0c0h	; 5ff0  ...y............
	defb 0ffh,000h,0ffh,007h,008h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,07fh,079h	; 6000  ...............y
	defb 07fh,0ffh,002h,038h,082h,08ch,01dh,01bh,020h,07dh,0fch,089h,0ffh,002h,030h,0ffh	; 6010  ...8.... }....0.
	defb 001h,0e4h,0e4h,0e4h,021h,08ch,0c4h,0fch,0ach,0afh,0e7h,0c4h,0b5h,0fch,0ech,0beh	; 6020  ....!...........
	defb 0fch,079h,0fch,022h,084h,023h,07ch,086h,075h,09ch,07dh,087h,0a0h,0ffh,002h,038h	; 6030  .y.".#|.u.}....8
	defb 0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,083h,0fch,09dh,079h,0fch,024h,025h,07fh,077h	; 6040  ..........y.$%.w
	defb 083h,086h,0fch,074h,09eh,076h,079h,0e7h,0e7h,0e7h,0ffh,002h,0c8h,0ffh,001h,0ffh	; 6050  ...t.vy.........
	defb 001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,021h,08ch,0ffh,002h,038h,0c4h,0fch,0ach	; 6060  ........!...8...
	defb 0afh,0e7h,0c4h,0b5h,0fch,0ech,0beh,0fch,0e7h,0e7h,0e7h,0ffh,002h,0d0h,0ffh,001h	; 6070  ................
	defb 0ffh,001h,0e4h,0e4h,0e4h,0e4h,0b0h,0fch,0d8h,026h,027h,08ch,099h,076h,089h,019h	; 6080  .........&'..v..
	defb 079h,0fch,09bh,094h,07fh,08dh,0fch,0a1h,086h,0fch,075h,07bh,0ffh,002h,040h,0ffh	; 6090  y.........u{..@.
	defb 001h,0ffh,007h,00ah,0e4h,0e4h,0e4h,0bfh,0b9h,0fch,08ch,0ffh,002h,030h,0c4h,0fch	; 60a0  .............0..
	defb 0ach,0afh,0d5h,0ach,0beh,0fch,0e7h,0ffh,002h,028h,0b7h,0bfh,0e1h,0bbh,0deh,0ech	; 60b0  .........(......
	defb 0e7h,0e7h,0e7h,0e7h,0e7h,0ffh,002h,0e0h,0ffh,000h,0ffh,007h,007h,0e4h,0e4h,0ffh	; 60c0  ................
	defb 004h,0e7h,0b6h,0ech,0beh,0fch,0feh,028h,029h,0feh,053h,051h,02ah,0ffh,002h,060h	; 60d0  .......().SQ*..`
	defb 0ffh,001h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,052h,050h,053h,059h,000h,056h	; 60e0  ..........RPSY.V
	defb 001h,0ffh,002h,030h,0ffh,001h,0e4h,0e4h,067h,05ah,06dh,068h,02bh,00bh,02ch,02dh	; 60f0  ...0....gZmh+.,-
	defb 02eh,02fh,030h,031h,089h,099h,09bh,0ffh,002h,028h,0ffh,001h,0e4h,0e4h,0e4h,0e4h	; 6100  ./01.....(......
	defb 0e4h,0b6h,0c7h,0fch,0d2h,0ceh,003h,004h,086h,0fch,0ffh,001h,0e4h,0e4h,0e4h,0b4h	; 6110  ................
	defb 0ech,0d3h,0beh,0fch,0e7h,0b7h,0d2h,0ech,0c6h,0fdh,00bh,0a0h,0ffh,001h,0e4h,0e4h	; 6120  ................
	defb 0e4h,0e4h,0e4h,00ah,032h,0fah,0c8h,0b4h,0fch,07eh,09dh,09ch,0fbh,0ffh,002h,0e0h	; 6130  ....2....~......
	defb 0ffh,009h,0e4h,0e4h,0e4h,0e4h,0e4h,033h,034h,087h,024h,025h,07eh,09dh,09ch,0ffh	; 6140  .......34.$%~...
	defb 001h,0e4h,0e4h,0e4h,0e4h,0b4h,0ech,0d3h,0beh,0fch,0e7h,0b7h,0d2h,0ech,0c6h,0fdh	; 6150  ................
	defb 08ch,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0b4h,0adh,0ach,035h,08ch,083h,095h	; 6160  ............5...
	defb 0ffh,002h,040h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,036h,037h,08dh,08fh,079h,075h	; 6170  ..@.......67..yu
	defb 0bfh,0b9h,0fch,089h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,087h,07eh,0fch,07eh,09dh,086h	; 6180  ...........~.~..
	defb 075h,09ch,0e7h,0e7h,0e7h,0ffh,002h,080h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,053h	; 6190  u..............S
	defb 000h,07dh,0fch,08ch,038h,039h,086h,0fch,096h,0ffh,001h,0e4h,0e4h,03ah,03bh,03ch	; 61a0  .}..89.......:.<
	defb 03dh,08dh,03eh,03fh,07fh,086h,075h,088h,075h,0e7h,0e7h,0e7h,0ffh,002h,0e0h,0ffh	; 61b0  =.>?..u.u.......
	defb 009h,0e4h,0e4h,0e4h,0e4h,052h,000h,056h,0b0h,001h,08ch,02bh,086h,0fch,08ch,0ffh	; 61c0  .....R.V...+....
	defb 001h,0e4h,0e4h,0e4h,0e4h,087h,07bh,07fh,0a8h,07bh,0a1h,09dh,0a1h,08ch,040h,0ffh	; 61d0  ......{..{....@.
	defb 002h,050h,0ffh,001h,0e4h,0e4h,052h,050h,054h,052h,000h,051h,052h,001h,052h,050h	; 61e0  .P....RPTR.QR.RP
	defb 002h,0e9h,041h,002h,0eah,0ffh,002h,038h,0ffh,001h,0e4h,0e4h,0d1h,0d8h,0bfh,0ech	; 61f0  ..A....8........
	defb 087h,07fh,086h,063h,06eh,067h,064h,05eh,06bh,089h,0ffh,001h,0e4h,0e4h,0e4h,0e4h	; 6200  ...cngd^k.......
	defb 0e4h,08dh,075h,082h,0fch,07bh,07eh,09dh,09ch,0fbh,0ffh,002h,0e8h,0ffh,000h,001h	; 6210  ..u..{~.........
	defb 001h,003h,003h,007h,0ffh,07fh,03fh,01fh,01fh,01fh,03fh,03ch,070h,040h,000h,000h	; 6220  ......?...?<p@..
	defb 000h,080h,080h,0c0h,0feh,0fch,0f8h,0f0h,0f0h,0f0h,0f8h,078h,01ch,004h,000h,004h	; 6230  ...........x....
	defb 004h,00eh,00eh,0ffh,07fh,03fh,01fh,03fh,03fh,071h,040h,000h,000h,000h,000h,000h	; 6240  .....?.??q@.....
	defb 000h,000h,000h,0e0h,0c0h,080h,000h,080h,080h,0c0h,040h,000h,000h,000h,000h,010h	; 6250  ..........@.....
	defb 010h,0feh,07ch,038h,07ch,0c6h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6260  ..|8|...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6270  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,040h,060h,070h,030h,038h,000h	; 6280  ..........@`p08.
	defb 040h,040h,040h,040h,040h,060h,060h,060h,070h,070h,078h,078h,0f8h,0fch,0fch,000h	; 6290  @@@@@```ppxx....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,020h,060h,060h,000h	; 62a0  ............ ``.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03dh	; 62b0  ...............=
	defb 03fh,03fh,01fh,01fh,01fh,01fh,01fh,07fh,07fh,03fh,01fh,01fh,03fh,01fh,00fh,0ffh	; 62c0  ??.......?..?...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h	; 62d0  ................
	defb 0c0h,0c0h,0c0h,0e0h,0e0h,0fch,0f8h,0f8h,0f0h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,000h	; 62e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh	; 62f0  ................
	defb 00fh,01fh,01fh,01fh,03fh,061h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh	; 6300  ....?a..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,01fh,00fh,006h,006h,010h,000h,000h,000h,000h,0fch	; 6310  ................
	defb 0fch,0ffh,0ffh,0f0h,0e0h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6320  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03eh	; 6330  ...............>
	defb 001h,032h,086h,0c9h,021h,080h,060h,022h,087h,0c9h,0c9h,0afh,032h,086h,0c9h,0c9h	; 6340  .2..!.`"....2...
	defb 03ch,01ch,02ch,04ch,0fch,08ch,08eh,000h,07ch,026h,026h,07ch,046h,0c6h,0fch,000h	; 6350  <.,L....|&&|F...
	defb 01ch,032h,062h,0e0h,0c0h,0c6h,07ch,000h,078h,02ch,026h,066h,046h,0cch,0f8h,000h	; 6360  .2b...|.x,&fF...
	defb 07eh,020h,020h,07ch,060h,0e0h,0fch,000h,07eh,020h,020h,07ch,060h,0e0h,0c0h,000h	; 6370  ~  |`...~  |`...
	defb 01ch,022h,060h,0ceh,0c6h,0cch,076h,000h,026h,026h,04ch,07ch,04ch,098h,098h,000h	; 6380  ."`...v.&&L|L...
	defb 03eh,018h,018h,030h,030h,070h,0f8h,000h,03eh,00ch,00ch,018h,018h,0b0h,0e0h,000h	; 6390  >..00p..>.......
	defb 032h,034h,068h,078h,0d8h,0cch,0c6h,000h,070h,030h,030h,060h,060h,0c2h,0feh,000h	; 63a0  24hx....p00``...
	defb 024h,024h,06ch,07ch,0b4h,0b6h,096h,000h,022h,022h,074h,074h,0bch,098h,098h,000h	; 63b0  $$l|....""tt....
	defb 03ch,066h,046h,0c6h,0c6h,0cch,078h,000h,07ch,036h,022h,066h,07ch,0c0h,0c0h,000h	; 63c0  <fF...x.|6"f|...
	defb 03ch,066h,046h,0c6h,0dch,0cch,076h,000h,07ch,026h,026h,07ch,058h,0cch,0cch,000h	; 63d0  <fF...v.|&&|X...
	defb 03ah,064h,070h,03ch,00eh,046h,0bch,000h,07eh,018h,030h,030h,030h,060h,060h,000h	; 63e0  :dp<.F..~.000``.
	defb 0f2h,032h,064h,064h,0c8h,0c8h,070h,000h,0e2h,064h,064h,068h,068h,070h,060h,000h	; 63f0  .2dd..p..ddhhp`.
	defb 0dah,0dah,05ch,07ch,06ch,048h,048h,000h,062h,034h,038h,010h,038h,05ch,08ch,000h	; 6400  ..\|lHH.b48.8\..
	defb 062h,062h,034h,018h,018h,030h,030h,000h,07eh,04ch,018h,030h,060h,0c4h,0fch,000h	; 6410  bb4..00.~L.0`...
	defb 000h,000h,000h,000h,000h,000h,018h,018h	; 6420  ........

; ======================================================================
; CODIGO 0x6428..0x642a  (2 bytes)
; ======================================================================


L_6428:
	jr L_6428		;6428

; ----------------------------------------------------------------------
; DATOS sin identificar  0x642a..0x6800  (982 bytes)
DATA_642A:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 642a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 643a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 644a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 645a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 646a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 647a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 648a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 649a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64fa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 650a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 651a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 652a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 653a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 654a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 655a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 656a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 657a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 658a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 659a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65fa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 660a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 661a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 662a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 663a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 664a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 665a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 666a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 667a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 668a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 669a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66fa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 670a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 671a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 672a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 673a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 674a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 675a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 676a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 677a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 678a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 679a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67ea  ................
	defb 000h,000h,000h,000h,000h,000h	; 67fa
