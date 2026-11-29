; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - partidas (se ejecuta en 0xD000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d000


; ======================================================================
; CODIGO 0xd000..0xd33e  (830 bytes)
; ======================================================================


L_D000:
	jp L_D1CE		;d000
L_D003:
	call L_D16A		;d003
	ld hl,0d4cbh		;d006
	call L_D491		;d009
L_D00C:
	call L_D3DB		;d00c
	ld hl,(0d701h)		;d00f
	ld de,00011h		;d012
	or a			;d015
	sbc hl,de		;d016
	jr nz,L_D067		;d018
	ld a,(0d71dh)		;d01a
	cp 030h		;d01d
	jr z,L_D076		;d01f
	ld hl,0d5afh		;d021
	ld a,(hl)			;d024
	ld (hl),001h		;d025
	or a			;d027
	ld a,065h		;d028
	jr z,L_D02E		;d02a
	ld a,092h		;d02c
L_D02E:
	call 00257h		;d02e   ; -> motor L_0257
	ld hl,0d4d4h		;d031
	call L_D48C		;d034
	ld hl,0d59eh		;d037
	call L_D491		;d03a
	ld a,03ch		;d03d
	call 005a6h		;d03f   ; -> motor L_05A6
L_D042:
	call 00b81h		;d042   ; -> motor L_0B81
	bit 5,a		;d045
	jr nz,L_D0C2		;d047
	bit 4,a		;d049
	jr z,L_D042		;d04b
	jr L_D00C		;d04d
L_D04F:
	ld a,092h		;d04f
	call 00257h		;d051   ; -> motor L_0257
	ld hl,0d578h		;d054
	call L_D48C		;d057
	ld hl,0d59eh		;d05a
	call L_D491		;d05d
	ld a,03ch		;d060
	call 005a6h		;d062   ; -> motor L_05A6
	jr L_D042		;d065
L_D067:
	ld a,(0d715h)		;d067
	sub 0f8h		;d06a
	cp 004h		;d06c
	jr nc,L_D04F		;d06e
	call L_D19D		;d070
	call L_D3EA		;d073
L_D076:
	call L_D346		;d076
L_D079:
	ld hl,0d504h		;d079
	call L_D48C		;d07c
L_D07F:
	call 005bdh		;d07f   ; -> motor L_05BD
	call 00b81h		;d082   ; -> motor L_0B81
	bit 4,a		;d085
	jr nz,L_D09D		;d087
	bit 5,a		;d089
	jr nz,L_D0C2		;d08b
	and 003h		;d08d
	jr z,L_D07F		;d08f
	push af			;d091
	ld a,064h		;d092
	call 00257h		;d094   ; -> motor L_0257
	pop af			;d097
	call L_D0C4		;d098
	jr L_D07F		;d09b
L_D09D:
	ld hl,0d532h		;d09d
	call L_D48C		;d0a0
	call 0020ch		;d0a3   ; -> motor L_020C
	ld de,0177eh		;d0a6
	call 018c4h		;d0a9   ; -> motor L_18C4
	or a			;d0ac
	jr z,L_D079		;d0ad
	ld a,03ch		;d0af
	call 005a6h		;d0b1   ; -> motor L_05A6
	ld hl,0d55ah		;d0b4
	call L_D48C		;d0b7
	call L_D0EE		;d0ba
	call 00679h		;d0bd   ; -> motor L_0679
	scf			;d0c0
	ret			;d0c1
L_D0C2:
	or a			;d0c2
	ret			;d0c3
L_D0C4:
	rra			;d0c4
	ld a,(0dd1ah)		;d0c5
	ld (0c04fh),a		;d0c8
	jr c,L_D0D5		;d0cb
	inc a			;d0cd
	cp 00ah		;d0ce
	jr c,L_D0DB		;d0d0
	xor a			;d0d2
	jr L_D0DB		;d0d3
L_D0D5:
	sub 001h		;d0d5
	jr nc,L_D0DB		;d0d7
	ld a,009h		;d0d9
L_D0DB:
	ld (0dd1ah),a		;d0db
	ld (0c04eh),a		;d0de
	call L_D358		;d0e1
	ld a,(0c04fh)		;d0e4
	ld (0c04eh),a		;d0e7
	call L_D358		;d0ea
	ret			;d0ed
L_D0EE:
	ld a,(0dd1ah)		;d0ee
	ld hl,0d720h		;d0f1
	call 009f5h		;d0f4   ; -> motor L_09F5
	ld (hl),001h		;d0f7
	call L_D14B		;d0f9
	ex de,hl			;d0fc
	ld hl,0dd11h		;d0fd   ; HL apunta a 0xDD11 nombre_jugador (el nombre del jugador (orden de texto 0x04), acabado en 0xFF)
	ld bc,00007h		;d100
	ldir		;d103
	ld a,(0ce80h)		;d105
	inc de			;d108
	ld (de),a			;d109
	call L_D3EA		;d10a
	call L_D159		;d10d
	di			;d110
	ld a,0c9h		;d111
	ld (00038h),a		;d113
	ld de,0c000h		;d116
	ld bc,(0c0d0h)		;d119
	ld a,008h		;d11d
	call L_D42E		;d11f
	ld hl,(0c0d0h)		;d122
	ld bc,00008h		;d125
	add hl,bc			;d128
	ld b,h			;d129
	ld c,l			;d12a
	ld de,0b400h		;d12b
	ld a,002h		;d12e
	call L_D42E		;d130
	ld hl,(0c0d0h)		;d133
	ld bc,00010h		;d136
	add hl,bc			;d139
	ld b,h			;d13a
	ld c,l			;d13b
	ld de,04000h		;d13c
	ld a,020h		;d13f
	call L_D42E		;d141
	ld a,0c3h		;d144
	ld (00038h),a		;d146
	ei			;d149
	ret			;d14a
L_D14B:
	ld a,(0dd1ah)		;d14b
	add a,a			;d14e
	add a,a			;d14f
	add a,a			;d150
	add a,a			;d151
	ld hl,0d730h		;d152
	call 009f5h		;d155   ; -> motor L_09F5
	ret			;d158
L_D159:
	ld a,(0dd1ah)		;d159
	ld l,a			;d15c
	ld h,000h		;d15d
	add hl,hl			;d15f
	add hl,hl			;d160
	add hl,hl			;d161
	add hl,hl			;d162
	add hl,hl			;d163
	add hl,hl			;d164
	inc hl			;d165
	ld (0c0d0h),hl		;d166
	ret			;d169
L_D16A:
	xor a			;d16a
	ld (0d5afh),a		;d16b
	ld hl,0302ah		;d16e
	ld (0c0a6h),hl		;d171
	ld hl,0d001h		;d174
	ld (0c0a8h),hl		;d177
	ld hl,03000h		;d17a
	ld (0c0a4h),hl		;d17d
	ld a,002h		;d180
	ld (0c0ceh),a		;d182
	ld a,002h		;d185
	ld (0c0b5h),a		;d187
	ld a,(0c028h)		;d18a
	ld (0c0b7h),a		;d18d
	call 01c85h		;d190   ; -> motor L_1C85
	call L_D469		;d193
	call 00dc2h		;d196   ; -> motor L_0DC2
	call L_D479		;d199
	ret			;d19c
L_D19D:
	ld hl,0d700h		;d19d   ; HL apunta a 0xD700 bufer_sector (el sector leido para comprobar el disco (sector 0, "NO.n" en +0x1A))
	ld de,0d701h		;d1a0
	ld bc,000ffh		;d1a3
	ld (hl),000h		;d1a6
	ldir		;d1a8
	ld a,011h		;d1aa
	ld (0d701h),a		;d1ac
	ld a,030h		;d1af
	ld (0d71dh),a		;d1b1
	ld hl,0d730h		;d1b4
	ld b,00ah		;d1b7
L_D1B9:
	push bc			;d1b9
	push hl			;d1ba
	ld d,h			;d1bb
	ld e,l			;d1bc
	inc de			;d1bd
	ld bc,00006h		;d1be
	ld (hl),0ffh		;d1c1
	ldir		;d1c3
	pop hl			;d1c5
	ld bc,00010h		;d1c6
	add hl,bc			;d1c9
	pop bc			;d1ca
	djnz L_D1B9		;d1cb
	ret			;d1cd
L_D1CE:
	call L_D16A		;d1ce
	ld hl,0d4c2h		;d1d1
	call L_D491		;d1d4
L_D1D7:
	call L_D3DB		;d1d7
	ld hl,(0d701h)		;d1da
	ld de,00011h		;d1dd
	or a			;d1e0
	sbc hl,de		;d1e1
	jr nz,L_D1EC		;d1e3
	ld a,(0d71dh)		;d1e5
	cp 030h		;d1e8
	jr z,L_D223		;d1ea
L_D1EC:
	ld hl,0d5afh		;d1ec
	ld a,(hl)			;d1ef
	ld (hl),001h		;d1f0
	or a			;d1f2
	ld a,065h		;d1f3
	jr z,L_D1F9		;d1f5
	ld a,092h		;d1f7
L_D1F9:
	call 00257h		;d1f9   ; -> motor L_0257
	ld hl,0d4d4h		;d1fc
	call L_D48C		;d1ff
	ld hl,0d59eh		;d202
	call L_D491		;d205
	ld a,03ch		;d208
	call 005a6h		;d20a   ; -> motor L_05A6
L_D20D:
	call 00b81h		;d20d   ; -> motor L_0B81
	bit 5,a		;d210
	jr nz,L_D21A		;d212
	bit 4,a		;d214
	jr z,L_D20D		;d216
	jr L_D1D7		;d218
L_D21A:
	ld a,(0dd19h)		;d21a
	or a			;d21d
	jr nz,L_D1D7		;d21e
	jp L_D0C2		;d220
L_D223:
	call L_D346		;d223
L_D226:
	ld hl,0d51bh		;d226
	call L_D48C		;d229
L_D22C:
	call 005bdh		;d22c   ; -> motor L_05BD
	call 00b81h		;d22f   ; -> motor L_0B81
	bit 4,a		;d232
	jr nz,L_D254		;d234
	bit 5,a		;d236
	jp nz,L_D24B		;d238
	and 003h		;d23b
	jr z,L_D22C		;d23d
	push af			;d23f
	ld a,064h		;d240
	call 00257h		;d242   ; -> motor L_0257
	pop af			;d245
	call L_D0C4		;d246
	jr L_D22C		;d249
L_D24B:
	ld a,(0dd19h)		;d24b
	or a			;d24e
	jr nz,L_D226		;d24f
	jp L_D0C2		;d251
L_D254:
	ld hl,0d546h		;d254
	call L_D48C		;d257
	call 0020ch		;d25a   ; -> motor L_020C
	ld de,0177eh		;d25d
	call 018c4h		;d260   ; -> motor L_18C4
	or a			;d263
	jr z,L_D226		;d264
	ld a,(0dd1ah)		;d266
	ld hl,0d720h		;d269
	call 00a09h		;d26c   ; -> motor L_0A09
	or a			;d26f
	jr nz,L_D284		;d270
	ld a,092h		;d272
	call 00257h		;d274   ; -> motor L_0257
	ld hl,0d58fh		;d277
	call L_D48C		;d27a
	ld a,03ch		;d27d
	call 005a6h		;d27f   ; -> motor L_05A6
	jr L_D226		;d282
L_D284:
	ld a,03ch		;d284
	call 005a6h		;d286   ; -> motor L_05A6
	ld hl,0d569h		;d289
	call L_D48C		;d28c
	call L_D458		;d28f
	call L_D2D0		;d292
	call L_D43F		;d295
	ei			;d298
	ld a,001h		;d299
	ld (0dd08h),a		;d29b
	call 0803fh		;d29e   ; -> partida L_803F
	xor a			;d2a1
	ld (0dd08h),a		;d2a2
	xor a			;d2a5
	ld de,011c8h		;d2a6
	call 018e1h		;d2a9   ; -> motor L_18E1
	ld de,0112eh		;d2ac
	call 018c4h		;d2af   ; -> motor L_18C4
	or a			;d2b2
	push af			;d2b3
	call nz,L_D32B		;d2b4
	pop af			;d2b7
	call z,L_D318		;d2b8
	call 02c29h		;d2bb   ; -> motor L_2C29
	call 032d2h		;d2be   ; -> motor L_32D2
	call 010e2h		;d2c1   ; -> motor L_10E2
	xor a			;d2c4
	ld de,010a7h		;d2c5
	call 018e1h		;d2c8   ; -> motor L_18E1
	call 00679h		;d2cb   ; -> motor L_0679
	scf			;d2ce
	ret			;d2cf
L_D2D0:
	call L_D14B		;d2d0
	ld de,0dd11h		;d2d3   ; DE apunta a 0xDD11 nombre_jugador (el nombre del jugador (orden de texto 0x04), acabado en 0xFF)
	ld bc,00007h		;d2d6
	ldir		;d2d9
	call L_D159		;d2db
	di			;d2de
	ld a,0c9h		;d2df
	ld (00038h),a		;d2e1
	ld de,0c000h		;d2e4
	ld bc,(0c0d0h)		;d2e7
	ld a,008h		;d2eb
	call L_D41D		;d2ed
	ld hl,(0c0d0h)		;d2f0
	ld bc,00008h		;d2f3
	add hl,bc			;d2f6
	ld b,h			;d2f7
	ld c,l			;d2f8
	ld de,0b400h		;d2f9
	ld a,002h		;d2fc
	call L_D41D		;d2fe
	ld hl,(0c0d0h)		;d301
	ld bc,00010h		;d304
	add hl,bc			;d307
	ld b,h			;d308
	ld c,l			;d309
	ld de,04000h		;d30a
	ld a,020h		;d30d
	call L_D41D		;d30f
	ld a,0c3h		;d312
	ld (00038h),a		;d314
	ret			;d317
L_D318:
	di			;d318
	ld a,0c9h		;d319
	ld (00038h),a		;d31b
	ld hl,0d33eh		;d31e
	call 0062dh		;d321   ; -> motor L_062D
	ld a,0c3h		;d324
	ld (00038h),a		;d326
	ei			;d329
	ret			;d32a
L_D32B:
	di			;d32b
	ld a,0c9h		;d32c
	ld (00038h),a		;d32e
	ld hl,0d342h		;d331
	call 0062dh		;d334   ; -> motor L_062D
	ld a,0c3h		;d337
	ld (00038h),a		;d339
	ei			;d33c
	ret			;d33d

; ----------------------------------------------------------------------
; DATOS sin identificar  0xd33e..0xd346  (8 bytes)
DATA_D33E:
	defb 000h,009h,00ah,0ffh,000h,08bh,07ah,0ffh	; d33e  ......z.

; ======================================================================
; CODIGO 0xd346..0xd4a9  (355 bytes)
; ======================================================================


L_D346:
	xor a			;d346
	ld (0c04eh),a		;d347
	ld b,00ah		;d34a
L_D34C:
	push bc			;d34c
	call L_D358		;d34d
	ld hl,0c04eh		;d350
	inc (hl)			;d353
	pop bc			;d354
	djnz L_D34C		;d355
	ret			;d357
L_D358:
	ld de,03c40h		;d358
	call L_D3D2		;d35b
	call L_D3C4		;d35e
	ld c,002h		;d361
	ld (0d5abh),bc		;d363
	ld a,(0c04eh)		;d367
	ld l,a			;d36a
	call 038cfh		;d36b   ; -> motor L_38CF
	ld a,(0c04eh)		;d36e
	ld hl,0d720h		;d371
	call 00a09h		;d374   ; -> motor L_0A09
	or a			;d377
	ret z			;d378
	ld a,(0c04eh)		;d379
	add a,a			;d37c
	add a,a			;d37d
	add a,a			;d37e
	add a,a			;d37f
	ld hl,0d730h		;d380
	add a,l			;d383
	ld l,a			;d384
	ld a,(hl)			;d385
	ld (0d5adh),hl		;d386
	cp 0ffh		;d389
	jr z,L_D39A		;d38b
	ld de,05040h		;d38d
	call L_D3D2		;d390
	ld bc,(0d5abh)		;d393
	call 0380ah		;d397   ; -> motor L_380A
L_D39A:
	ld hl,0d4a9h		;d39a
	ld de,08040h		;d39d
	call L_D3D2		;d3a0
	ld bc,(0d5abh)		;d3a3
	call 0380ah		;d3a7   ; -> motor L_380A
	ld hl,(0d5adh)		;d3aa
	ld a,l			;d3ad
	add a,008h		;d3ae
	ld l,a			;d3b0
	ld a,(hl)			;d3b1
	call 00b65h		;d3b2   ; -> motor L_0B65
	ex de,hl			;d3b5
	ld de,0b040h		;d3b6
	call L_D3D2		;d3b9
	ld bc,(0d5abh)		;d3bc
	call 038a6h		;d3c0   ; -> motor L_38A6
	ret			;d3c3
L_D3C4:
	ld a,(0c04eh)		;d3c4
	ld b,a			;d3c7
	ld a,(0dd1ah)		;d3c8
	cp b			;d3cb
	ld b,001h		;d3cc
	ret z			;d3ce
	ld b,00fh		;d3cf
	ret			;d3d1
L_D3D2:
	ld a,(0c04eh)		;d3d2
	add a,a			;d3d5
	add a,a			;d3d6
	add a,a			;d3d7
	add a,e			;d3d8
	ld e,a			;d3d9
	ret			;d3da
L_D3DB:
	ld a,001h		;d3db
	ld bc,00000h		;d3dd
	ld de,0d700h		;d3e0   ; DE apunta a 0xD700 bufer_sector (el sector leido para comprobar el disco (sector 0, "NO.n" en +0x1A))
	call L_D40B		;d3e3
	call 00679h		;d3e6   ; -> motor L_0679
	ret			;d3e9
L_D3EA:
	ld a,001h		;d3ea
	ld bc,00000h		;d3ec
	ld de,0d700h		;d3ef   ; DE apunta a 0xD700 bufer_sector (el sector leido para comprobar el disco (sector 0, "NO.n" en +0x1A))
	call L_D3F9		;d3f2
	call 00679h		;d3f5   ; -> motor L_0679
	ret			;d3f8
L_D3F9:
	di			;d3f9
	push af			;d3fa
	ld a,0c9h		;d3fb
	ld (00038h),a		;d3fd
	pop af			;d400
	call L_D42E		;d401
	ld a,0c3h		;d404
	ld (00038h),a		;d406
	ei			;d409
	ret			;d40a
L_D40B:
	di			;d40b
	push af			;d40c
	ld a,0c9h		;d40d
	ld (00038h),a		;d40f
	pop af			;d412
	call L_D41D		;d413
	ld a,0c3h		;d416
	ld (00038h),a		;d418
	ei			;d41b
	ret			;d41c
L_D41D:
	push af			;d41d
	push bc			;d41e
	ld c,01ah		;d41f   ; DTA = DE
	call 0f37dh		;d421   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	pop de			;d424   ; DE = el primer sector
	pop hl			;d425   ; H = cuantos
	ld l,000h		;d426   ; L = 0: la unidad por defecto
	ld c,02fh		;d428   ; BDOS 2Fh: leer sectores
	call 0f37dh		;d42a   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ret			;d42d
L_D42E:
	push af			;d42e
	push bc			;d42f
	ld c,01ah		;d430
	call 0f37dh		;d432   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	pop de			;d435
	pop hl			;d436
	ld l,000h		;d437
	ld c,030h		;d439
	call 0f37dh		;d43b   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ret			;d43e
L_D43F:
	ld hl,00808h		;d43f
	ld bc,0f090h		;d442
	xor a			;d445
	ld d,000h		;d446
	call 00ed0h		;d448   ; -> motor L_0ED0
	ld hl,00808h		;d44b
	ld bc,0f090h		;d44e
	xor a			;d451
	ld d,001h		;d452
	call 00ed0h		;d454   ; -> motor L_0ED0
	ret			;d457
L_D458:
	ld hl,00808h		;d458
	ld bc,0f090h		;d45b
	ld a,(0c028h)		;d45e
	xor 001h		;d461
	ld d,a			;d463
	xor a			;d464
	call 00ed0h		;d465   ; -> motor L_0ED0
	ret			;d468
L_D469:
	ld hl,00808h		;d469
	ld bc,0f090h		;d46c
	ld a,(0c028h)		;d46f
	ld d,a			;d472
	ld a,022h		;d473
	call 00ed0h		;d475   ; -> motor L_0ED0
	ret			;d478
L_D479:
	ld hl,0d4afh		;d479
	call L_D491		;d47c
	ld hl,0d4b4h		;d47f
	call L_D491		;d482
	ld hl,0d4bbh		;d485
	call L_D491		;d488
	ret			;d48b
L_D48C:
	push hl			;d48c
	call L_D499		;d48d
	pop hl			;d490
L_D491:
	ld e,(hl)			;d491
	inc hl			;d492
	ld d,(hl)			;d493
	inc hl			;d494
	call 03807h		;d495   ; -> motor L_3807
	ret			;d498
L_D499:
	ld hl,02820h		;d499
	ld bc,0b012h		;d49c
	ld a,(0c028h)		;d49f
	ld d,a			;d4a2
	ld a,022h		;d4a3
	call 00ed0h		;d4a5   ; -> motor L_0ED0
	ret			;d4a8

; ----------------------------------------------------------------------
; DATOS sin identificar  0xd4a9..0xd600  (343 bytes)
DATA_D4A9:
	defb 0e7h,0b6h,0ech,0beh,0fch,0ffh,038h,038h,067h,068h,0ffh,038h,068h,067h,05ah,066h	; d4a9  ......88gh.8hgZf
	defb 05eh,0ffh,038h,0a8h,06bh,05ah,067h,064h,0ffh,010h,068h,0ech,065h,068h,05ah,05dh	; d4b9  ^.8.kZgd..h.ehZ]
	defb 0ech,0ffh,010h,068h,0ech,06ch,05ah,06fh,05eh,0ech,0ffh,020h,028h,0f0h,0cfh,0ech	; d4c9  ...h.lZo^.. (...
	defb 0b5h,0fch,0ech,0bdh,0fch,0dah,0b7h,0b2h,0a0h,0b8h,0e1h,0beh,07fh,086h,07bh,083h	; d4d9  ..............{.
	defb 0fch,07eh,075h,0f1h,0ffh,020h,038h,0f0h,0bdh,0fch,0dah,0b7h,0b2h,051h,0a0h,0b8h	; d4e9  .~u.. 8......Q..
	defb 0e1h,0beh,07fh,086h,07bh,083h,0fch,07eh,075h,0f1h,0ffh,020h,038h,0f0h,087h,0fch	; d4f9  ....{..~u.. 8...
	defb 08ch,0bfh,0d8h,0c4h,0fch,0ech,089h,0b8h,0ech,0c6h,0fch,07fh,092h,080h,079h,0e5h	; d509  ..............y.
	defb 0f1h,0ffh,020h,038h,0f0h,087h,0fch,08ch,0bfh,0d8h,0c4h,0fch,0ech,0a0h,0d5h,0ech	; d519  .. 8............
	defb 0beh,0fch,07fh,092h,080h,079h,0e5h,0f1h,0ffh,020h,040h,0f0h,0b8h,0ech,0c6h,0fch	; d529  .....y... @.....
	defb 07fh,086h,099h,09eh,07fh,075h,086h,0fch,080h,079h,0e5h,0f1h,0ffh,020h,040h,0f0h	; d539  .....u...y... @.
	defb 0d5h,0ech,0beh,0fch,07fh,086h,099h,09eh,07fh,075h,086h,0fch,080h,079h,0e5h,0f1h	; d549  .........u...y..
	defb 0ffh,025h,054h,0f0h,0b8h,0ech,0c6h,0fch,084h,0a8h,076h,086h,0fch,080h,0f1h,0ffh	; d559  .%T.......v.....
	defb 025h,054h,0f0h,0d5h,0ech,0beh,0fch,084h,0a8h,076h,086h,0fch,080h,0f1h,0ffh,020h	; d569  %T.......v.....
	defb 034h,0f0h,052h,05dh,05dh,0bdh,0fch,0dah,0b7h,0b2h,0a0h,085h,079h,0aah,086h,07bh	; d579  4.R]].......y..{
	defb 083h,0fch,07eh,075h,0f1h,0ffh,020h,050h,0f0h,0d5h,0ech,0beh,0fch,086h,0fch,07ah	; d589  ..~u.. P.......z
	defb 092h,081h,0a1h,0f1h,0ffh,02ah,058h,069h,06eh,06ch,061h,0feh,06ch,069h,05ah,05ch	; d599  .....*Xinla.liZ\
	defb 05eh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d5a9  ^...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d5b9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d5c9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d5d9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d5e9  ................
	defb 000h,000h,000h,000h,000h,000h,000h	; d5f9
