; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - nucleo (se ejecuta en 0x0200)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00200


; ======================================================================
; CODIGO 0x0200..0x0248  (72 bytes)
; ======================================================================


L_0200:
	ld hl,0c03ch		;0200
	inc (hl)			;0203
	ld hl,0c014h		;0204
	inc (hl)			;0207
	ld hl,0c042h		;0208
	ld a,(hl)			;020b
	or a			;020c
	jr z,L_0210		;020d
	dec (hl)			;020f
L_0210:
	ld hl,(0c016h)		;0210
	ld a,h			;0213
	or l			;0214
	jr z,L_021B		;0215
	dec hl			;0217
	ld (0c016h),hl		;0218
L_021B:
	ld hl,(0c0d5h)		;021b
	inc hl			;021e
	ld (0c0d5h),hl		;021f
	ld hl,0c93dh		;0222
	inc (hl)			;0225
	ret			;0226
L_0227:
	push hl			;0227
	push af			;0228
	ld hl,0c03ch		;0229
	ld a,(hl)			;022c
L_022D:
	cp (hl)			;022d
	jr z,L_022D		;022e
	pop af			;0230
	pop hl			;0231
	ret			;0232
L_0233:
	ld (0c042h),a		;0233
L_0236:
	ld a,(0c042h)		;0236
	or a			;0239
	jr nz,L_0236		;023a
	ret			;023c
L_023D:
	ld (0c016h),hl		;023d
L_0240:
	ld hl,(0c016h)		;0240
	ld a,h			;0243
	or l			;0244
	jr nz,L_0240		;0245
	ret			;0247

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0248..0x0252  (10 bytes)
DATA_0248:
	defb 022h,016h,0c0h,0c9h,02ah,016h,0c0h,07ch,0b5h,0c9h	; 0248  "...*..|..

; ======================================================================
; CODIGO 0x0252..0x0259  (7 bytes)
; ======================================================================


L_0252:
	ld hl,00000h		;0252
	ld (0c0d5h),hl		;0255
	ret			;0258

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0259..0x0260  (7 bytes)
DATA_0259:
	defb 02ah,0d5h,0c0h,0b7h,0edh,052h,0c9h	; 0259

; ======================================================================
; CODIGO 0x0260..0x02ec  (140 bytes)
; ======================================================================


L_0260:
	ld a,(0c037h)		;0260
	or a			;0263
	ret nz			;0264
	ld a,(0c019h)		;0265
	or a			;0268
	ret nz			;0269
	ld a,001h		;026a
	ld (0c019h),a		;026c
	ld hl,(0dd02h)		;026f
	push hl			;0272
	ld a,(0dd01h)		;0273
	push af			;0276
	ld hl,(0dd04h)		;0277
	push hl			;027a
	ld hl,(0dd06h)		;027b
	push hl			;027e
	call L_0800		;027f
	call L_02CD		;0282
	ld a,008h		;0285
	ld (05000h),a		;0287
	inc a			;028a
	ld (07000h),a		;028b
	inc a			;028e
	ld (09000h),a		;028f
	inc a			;0292
	ld (0b000h),a		;0293
	call L_02D1		;0296
	ei			;0299
	call 04406h		;029a   ; -> titulo L_4406 o sonido L_4406
	di			;029d
	call L_02CD		;029e
	pop hl			;02a1
	ld a,h			;02a2
	ld (0b000h),a		;02a3
	ld a,l			;02a6
	ld (09000h),a		;02a7
	pop hl			;02aa
	ld a,h			;02ab
	ld (07000h),a		;02ac
	ld a,l			;02af
	ld (05000h),a		;02b0
	pop af			;02b3
	rra			;02b4
	push af			;02b5
	call nc,L_02CD		;02b6
	pop af			;02b9
	call c,L_02D1		;02ba
	pop hl			;02bd
	push hl			;02be
	ld a,l			;02bf
	call L_0824		;02c0
	pop hl			;02c3
	ld a,h			;02c4
	call L_0818		;02c5
	xor a			;02c8
	ld (0c019h),a		;02c9
	ret			;02cc
L_02CD:
	ld a,020h		;02cd
	jr L_02D3		;02cf
L_02D1:
	ld a,03fh		;02d1
L_02D3:
	ld (0bffeh),a		;02d3
	ret			;02d6
L_02D7:
	ld a,0f5h		;02d7
	call L_02F0		;02d9
	ld a,03ch		;02dc
	call L_0233		;02de
	ld a,001h		;02e1
	call L_02F0		;02e3
	ld a,001h		;02e6
	call L_0233		;02e8
	ret			;02eb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x02ec..0x02f0  (4 bytes)
DATA_02EC:
	defb 03eh,0f4h,018h,000h	; 02ec

; ======================================================================
; CODIGO 0x02f0..0x032e  (62 bytes)
; ======================================================================


L_02F0:
	di			;02f0
	push af			;02f1
	ld a,001h		;02f2
	ld (0c037h),a		;02f4
	pop af			;02f7
	push af			;02f8
	ex af,af'			;02f9
	push af			;02fa
	ex af,af'			;02fb
	push bc			;02fc
	push de			;02fd
	push hl			;02fe
	exx			;02ff
	push bc			;0300
	push de			;0301
	push hl			;0302
	push ix		;0303
	push iy		;0305
	push af			;0307
	call L_0800		;0308
	call L_0831		;030b
	pop af			;030e
	call 04403h		;030f   ; -> titulo L_4403 o sonido L_4403
	call L_0810		;0312
	xor a			;0315
	ld (0c037h),a		;0316
	pop iy		;0319
	pop ix		;031b
	pop hl			;031d
	pop de			;031e
	pop bc			;031f
	exx			;0320
	pop hl			;0321
	pop de			;0322
	pop bc			;0323
	pop af			;0324
	ex af,af'			;0325
	pop af			;0326
	ei			;0327
	ret			;0328
L_0329:
	add a,l			;0329
	ld l,a			;032a
	ret nc			;032b
	inc h			;032c
	ret			;032d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x032e..0x0333  (5 bytes)
DATA_032E:
	defb 083h,05fh,0d0h,014h,0c9h	; 032e

; ======================================================================
; CODIGO 0x0333..0x04cc  (409 bytes)
; ======================================================================


L_0333:
	pop hl			;0333
	add a,a			;0334
	call L_0329		;0335
	ld a,(hl)			;0338
	inc hl			;0339
	ld h,(hl)			;033a
	ld l,a			;033b
	jp (hl)			;033c
L_033D:
	add a,a			;033d
	add a,l			;033e
	ld l,a			;033f
	jr nc,L_0343		;0340
	inc h			;0342
L_0343:
	ld a,(hl)			;0343
	inc hl			;0344
	ld h,(hl)			;0345
	ld l,a			;0346
	ret			;0347
L_0348:
	add a,l			;0348
	ld l,a			;0349
	jr nc,L_034D		;034a
	inc h			;034c
L_034D:
	ld a,(hl)			;034d
	ret			;034e
L_034F:
	push de			;034f
	ex de,hl			;0350
L_0351:
	ld l,a			;0351
	ld h,000h		;0352
	add hl,hl			;0354
	add hl,de			;0355
	ld e,(hl)			;0356
	inc hl			;0357
	ld d,(hl)			;0358
	ex de,hl			;0359
	pop de			;035a
	ret			;035b
L_035C:
	call L_036A		;035c
	ld hl,0c01bh		;035f
	ld c,(hl)			;0362
	ld (hl),a			;0363
	xor c			;0364
	and (hl)			;0365
	dec hl			;0366
	ld (hl),a			;0367
	or a			;0368
	ret			;0369
L_036A:
	ld e,08fh		;036a
	ld a,00fh		;036c
	call L_03AF		;036e
	ld a,00eh		;0371
	call L_03BD		;0373
	cpl			;0376
	and 03fh		;0377
	push af			;0379
	ld a,006h		;037a
	call L_03C8		;037c
	cpl			;037f
	rlca			;0380
	rlca			;0381
	rlca			;0382
	and 020h		;0383
	ld e,a			;0385
	ld a,007h		;0386
	call L_03C8		;0388
	cpl			;038b
	rrca			;038c
	rrca			;038d
	and 0c0h		;038e
	or e			;0390
	ld e,a			;0391
	ld a,008h		;0392
	call L_03C8		;0394
	cpl			;0397
	rrca			;0398
	rrca			;0399
	ld b,a			;039a
	and 004h		;039b
	or e			;039d
	ld c,a			;039e
	ld a,b			;039f
	rrca			;03a0
	rrca			;03a1
	ld b,a			;03a2
	and 018h		;03a3
	or c			;03a5
	ld c,a			;03a6
	ld a,b			;03a7
	rrca			;03a8
	and 003h		;03a9
	or c			;03ab
	pop bc			;03ac
	or b			;03ad
	ret			;03ae
L_03AF:
	di			;03af
	call L_03B5		;03b0
	ei			;03b3
	ret			;03b4
L_03B5:
	out (0a0h),a		;03b5
	ex af,af'			;03b7
	ld a,e			;03b8
	out (0a1h),a		;03b9
	ex af,af'			;03bb
	ret			;03bc
L_03BD:
	di			;03bd
	call L_03C3		;03be
	ei			;03c1
	ret			;03c2
L_03C3:
	out (0a0h),a		;03c3
	in a,(0a2h)		;03c5
	ret			;03c7
L_03C8:
	di			;03c8
	call L_03CE		;03c9
	ei			;03cc
	ret			;03cd
L_03CE:
	ld c,a			;03ce
	in a,(0aah)		;03cf
	and 0f0h		;03d1
	add a,c			;03d3
	out (0aah),a		;03d4
	in a,(0a9h)		;03d6
	ret			;03d8
L_03D9:
	ex de,hl			;03d9
	ld a,c			;03da
	or a			;03db
	ld a,b			;03dc
	ld b,c			;03dd
	ret z			;03de
	inc a			;03df
	ret			;03e0
L_03E1:
	ex de,hl			;03e1
	call L_0402		;03e2
	call L_03D9		;03e5
	ex af,af'			;03e8
	ld a,(00007h)		;03e9
	ld c,a			;03ec
	ex af,af'			;03ed
L_03EE:
	otir		;03ee
	dec a			;03f0
	jr nz,L_03EE		;03f1
	ret			;03f3
L_03F4:
	push bc			;03f4
	push af			;03f5
	call L_0402		;03f6
	ld a,(00007h)		;03f9
	ld c,a			;03fc
	pop af			;03fd
	out (c),a		;03fe
	pop bc			;0400
	ret			;0401
L_0402:
	push bc			;0402
	ld a,(0faf6h)		;0403
	add a,a			;0406
	ld b,a			;0407
	ld a,(00007h)		;0408
	inc a			;040b
	ld c,a			;040c
	ld a,h			;040d
	rlca			;040e
	rlca			;040f
	and 003h		;0410
	or b			;0412
	and 007h		;0413
	di			;0415
	out (c),a		;0416
	ld a,08eh		;0418
	out (c),a		;041a
	ld a,l			;041c
	out (c),a		;041d
	ld a,h			;041f
	and 03fh		;0420
	or 040h		;0422
	out (c),a		;0424
	ei			;0426
	pop bc			;0427
	ret			;0428
L_0429:
	push hl			;0429
	ld l,c			;042a
	ld a,(00007h)		;042b
	inc a			;042e
	ld c,a			;042f
	di			;0430
	out (c),b		;0431
	set 7,l		;0433
	out (c),l		;0435
	ei			;0437
	ld h,000h		;0438
	res 7,l		;043a
	ld a,l			;043c
	cp 020h		;043d
	jr nc,L_044E		;043f
	cp 008h		;0441
	ld a,b			;0443
	ld bc,0f3dfh		;0444
	jr c,L_044C		;0447
	ld bc,0ffdfh		;0449
L_044C:
	add hl,bc			;044c
	ld (hl),a			;044d
L_044E:
	pop hl			;044e
	ret			;044f
L_0450:
	call L_0461		;0450
	call L_046D		;0453
	call L_048E		;0456
	call L_059F		;0459
	ret			;045c
L_045D:
	ld d,001h		;045d
	jr L_0463		;045f
L_0461:
	ld d,000h		;0461
L_0463:
	ld hl,00000h		;0463
	ld bc,000d4h		;0466
	xor a			;0469
	jp L_06C3		;046a
L_046D:
	ld bc,00017h		;046d
	jp L_0429		;0470
L_0473:
	ld a,(0f3e0h)		;0473
	or 040h		;0476
	ld b,a			;0478
	ld c,001h		;0479
	call L_0429		;047b
	ret			;047e
L_047F:
	ld a,(0f3e0h)		;047f
	and 0bfh		;0482
	ld b,a			;0484
	ld c,001h		;0485
	call L_0429		;0487
	call L_048E		;048a
	ret			;048d
L_048E:
	ld a,(0ffe7h)		;048e
	or 002h		;0491
	ld b,a			;0493
	ld c,008h		;0494
	jp L_0429		;0496
L_0499:
	ld a,(0ffe7h)		;0499
	and 0fdh		;049c
	ld b,a			;049e
	ld c,008h		;049f
	jp L_0429		;04a1
L_04A4:
	ld (0f3ebh),a		;04a4
	ld b,a			;04a7
	ld c,007h		;04a8
	jp L_0429		;04aa
L_04AD:
	push bc			;04ad
	push hl			;04ae
	ld b,a			;04af
	ld a,(00007h)		;04b0
	inc a			;04b3
	ld c,a			;04b4
	di			;04b5
	out (c),b		;04b6
	ld a,090h		;04b8
	out (c),a		;04ba
	inc c			;04bc
	out (c),d		;04bd
	push af			;04bf
	pop af			;04c0
	out (c),e		;04c1
	pop hl			;04c3
	pop bc			;04c4
	ei			;04c5
	ret			;04c6
L_04C7:
	ld hl,004cch		;04c7
	jr $+37		;04ca

; ----------------------------------------------------------------------
; DATOS sin identificar  0x04cc..0x04ec  (32 bytes)
DATA_04CC:
	defb 000h,000h,077h,007h,004h,000h,007h,006h,070h,000h,070h,007h,033h,003h,074h,005h	; 04cc  ..w.....p.p.3.t.
	defb 055h,005h,060h,003h,040h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 04dc  U.`.@...........

; ======================================================================
; CODIGO 0x04ec..0x0500  (20 bytes)
; ======================================================================


L_04EC:
	ld hl,00500h		;04ec
L_04EF:
	ld b,010h		;04ef
	ld a,000h		;04f1
L_04F3:
	ld d,(hl)			;04f3
	inc hl			;04f4
	ld e,(hl)			;04f5
	inc hl			;04f6
	push af			;04f7
	call L_04AD		;04f8
	pop af			;04fb
	inc a			;04fc
	djnz L_04F3		;04fd
	ret			;04ff

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0500..0x0520  (32 bytes)
DATA_0500:
	defb 000h,000h,077h,007h,011h,006h,033h,007h,017h,001h,027h,003h,051h,001h,027h,006h	; 0500  ..w...3...'.Q.'.
	defb 071h,001h,073h,003h,061h,006h,064h,006h,011h,004h,065h,002h,055h,005h,077h,007h	; 0510  q.s.a.d...e.U.w.

; ======================================================================
; CODIGO 0x0520..0x05c9  (169 bytes)
; ======================================================================


L_0520:
	ld a,(hl)			;0520
	inc hl			;0521
	inc a			;0522
	ret z			;0523
	dec a			;0524
	ld d,(hl)			;0525
	inc hl			;0526
	ld e,(hl)			;0527
	inc hl			;0528
	call L_04AD		;0529
	jr L_0520		;052c
L_052E:
	call L_0563		;052e
	call L_0595		;0531
	djnz L_052E		;0534
	ret			;0536
L_0537:
	ld b,008h		;0537
	ld de,0cc90h		;0539
L_053C:
	push bc			;053c
	push hl			;053d
	ex de,hl			;053e
	ld a,(de)			;053f
	ld d,a			;0540
	ld a,c			;0541
	rra			;0542
	rra			;0543
	rra			;0544
	rra			;0545
	ld e,a			;0546
	ld b,004h		;0547
L_0549:
	ld a,c			;0549
	rl d		;054a
	jr c,L_054F		;054c
	ld a,e			;054e
L_054F:
	rld		;054f
	ld a,c			;0551
	rl d		;0552
	jr c,L_0557		;0554
	ld a,e			;0556
L_0557:
	rld		;0557
	inc hl			;0559
	djnz L_0549		;055a
	ex de,hl			;055c
	pop hl			;055d
	inc hl			;055e
	pop bc			;055f
	djnz L_053C		;0560
	ret			;0562
L_0563:
	push bc			;0563
	push de			;0564
	push hl			;0565
	push de			;0566
	call L_0537		;0567
	pop de			;056a
	ld b,d			;056b
	ld d,e			;056c
	ld e,b			;056d
	srl d		;056e
	rr e		;0570
	ld hl,0cc90h		;0572
	call L_0580		;0575
	pop hl			;0578
	ld bc,00008h		;0579
	add hl,bc			;057c
	pop de			;057d
	pop bc			;057e
	ret			;057f
L_0580:
	push de			;0580
	ld b,008h		;0581
L_0583:
	push bc			;0583
	ld bc,00004h		;0584
	call L_03E1		;0587
	ex de,hl			;058a
	ld bc,00080h		;058b
	add hl,bc			;058e
	ex de,hl			;058f
	pop bc			;0590
	djnz L_0583		;0591
	pop de			;0593
	ret			;0594
L_0595:
	ld a,d			;0595
	add a,008h		;0596
	ld d,a			;0598
	ret nz			;0599
	ld a,e			;059a
	add a,008h		;059b
	ld e,a			;059d
	ret			;059e
L_059F:
	ld a,002h		;059f
	call L_05A9		;05a1
	rra			;05a4
	jp c,L_059F		;05a5
	ret			;05a8
L_05A9:
	push bc			;05a9
	push hl			;05aa
	ld hl,(00006h)		;05ab
	inc h			;05ae
	inc l			;05af
	ld c,h			;05b0
	di			;05b1
	out (c),a		;05b2
	ld a,08fh		;05b4
	out (c),a		;05b6
	ld c,l			;05b8
	in a,(c)		;05b9
	push af			;05bb
	xor a			;05bc
	ld c,h			;05bd
	out (c),a		;05be
	ld a,08fh		;05c0
	out (c),a		;05c2
	pop af			;05c4
	ei			;05c5
	pop hl			;05c6
	pop bc			;05c7
	ret			;05c8

; ----------------------------------------------------------------------
; DATOS sin identificar  0x05c9..0x05cc  (3 bytes)
DATA_05C9:
	defb 032h,02bh,0c0h	; 05c9

; ======================================================================
; CODIGO 0x05cc..0x0606  (58 bytes)
; ======================================================================


L_05CC:
	call L_059F		;05cc
	push bc			;05cf
	ld a,(00007h)		;05d0
	inc a			;05d3
	ld c,a			;05d4
	ld a,024h		;05d5
	di			;05d7
	out (c),a		;05d8
	ld a,091h		;05da
	out (c),a		;05dc
	inc c			;05de
	inc c			;05df
	out (c),h		;05e0
	xor a			;05e2
	out (c),a		;05e3
	out (c),l		;05e5
	ld a,(0c02bh)		;05e7
	out (c),a		;05ea
	pop hl			;05ec
	xor a			;05ed
	cp h			;05ee
	jr nz,L_05F2		;05ef
	inc a			;05f1
L_05F2:
	dec h			;05f2
	out (c),h		;05f3
	out (c),a		;05f5
	xor a			;05f7
	out (c),a		;05f8
	out (c),a		;05fa
	out (c),l		;05fc
	out (c),a		;05fe
	ld a,070h		;0600
	out (c),a		;0602
	ei			;0604
	ret			;0605

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0606..0x0609  (3 bytes)
DATA_0606:
	defb 032h,02bh,0c0h	; 0606

; ======================================================================
; CODIGO 0x0609..0x0672  (105 bytes)
; ======================================================================


L_0609:
	call L_059F		;0609
	push bc			;060c
	ld a,(00007h)		;060d
	inc a			;0610
	ld c,a			;0611
	ld a,024h		;0612
	di			;0614
	out (c),a		;0615
	ld a,091h		;0617
	out (c),a		;0619
	inc c			;061b
	inc c			;061c
	out (c),h		;061d
	xor a			;061f
	out (c),a		;0620
	out (c),l		;0622
	ld a,(0c02bh)		;0624
	out (c),a		;0627
	pop hl			;0629
	xor a			;062a
	cp h			;062b
	jr nz,L_062F		;062c
	inc a			;062e
L_062F:
	dec h			;062f
	out (c),h		;0630
	out (c),a		;0632
	xor a			;0634
	out (c),a		;0635
	out (c),a		;0637
	out (c),l		;0639
	inc a			;063b
	out (c),a		;063c
	ld a,070h		;063e
	out (c),a		;0640
	ei			;0642
	ret			;0643
L_0644:
	ld (0c02bh),a		;0644
	ld b,e			;0647
	call L_065E		;0648
	ld b,d			;064b
	call L_0668		;064c
	push hl			;064f
	ld a,l			;0650
	dec a			;0651
	add a,e			;0652
	ld l,a			;0653
	ld b,d			;0654
	call L_0668		;0655
	pop hl			;0658
	ld a,h			;0659
	dec a			;065a
	add a,d			;065b
	ld h,a			;065c
	ld b,e			;065d
L_065E:
	push hl			;065e
	push de			;065f
	push bc			;0660
	call L_0609		;0661
	pop bc			;0664
	pop de			;0665
	pop hl			;0666
	ret			;0667
L_0668:
	push hl			;0668
	push de			;0669
	push bc			;066a
	call L_05CC		;066b
	pop bc			;066e
	pop de			;066f
	pop hl			;0670
	ret			;0671

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0672..0x06c3  (81 bytes)
DATA_0672:
	defb 008h,0cdh,09fh,005h,0c5h,03ah,007h,000h,03ch,04fh,03eh,024h,0f3h,0edh,079h,03eh	; 0672  .....:..<O>$..y>
	defb 091h,0edh,079h,00ch,00ch,0edh,051h,0afh,0edh,079h,0edh,059h,008h,0edh,079h,0d1h	; 0682  ..y...Q..y.Y..y.
	defb 0edh,051h,0afh,0edh,079h,0edh,059h,0edh,079h,07eh,023h,0edh,079h,0afh,0edh,079h	; 0692  .Q..y.Y.y~#.y..y
	defb 03eh,0f0h,0edh,079h,00dh,00dh,03eh,0ach,0edh,079h,03eh,091h,0edh,079h,00ch,00ch	; 06a2  >..y..>..y>..y..
	defb 03eh,002h,0cdh,0a9h,005h,01fh,0d0h,087h,087h,030h,0f5h,07eh,023h,0edh,079h,018h	; 06b2  >........0.~#.y.
	defb 0efh	; 06c2

; ======================================================================
; CODIGO 0x06c3..0x07dc  (281 bytes)
; ======================================================================


L_06C3:
	ex af,af'			;06c3
	call L_059F		;06c4
	push bc			;06c7
	ld a,(00007h)		;06c8
	inc a			;06cb
	ld c,a			;06cc
	ld a,024h		;06cd
	di			;06cf
	out (c),a		;06d0
	ld a,091h		;06d2
	out (c),a		;06d4
	inc c			;06d6
	inc c			;06d7
	out (c),h		;06d8
	xor a			;06da
	out (c),a		;06db
	out (c),l		;06dd
	out (c),d		;06df
	pop hl			;06e1
	out (c),h		;06e2
	cp h			;06e4
	jr nz,L_06E8		;06e5
	inc a			;06e7
L_06E8:
	out (c),a		;06e8
	xor a			;06ea
	out (c),l		;06eb
	cp l			;06ed
	jr nz,L_06F1		;06ee
	inc a			;06f0
L_06F1:
	out (c),a		;06f1
	ex af,af'			;06f3
	out (c),a		;06f4
	xor a			;06f6
	out (c),a		;06f7
	ld a,0c0h		;06f9
	out (c),a		;06fb
	ei			;06fd
	ret			;06fe
L_06FF:
	ex af,af'			;06ff
	call L_059F		;0700
	push bc			;0703
	ld a,(00007h)		;0704
	inc a			;0707
	ld c,a			;0708
	ld a,020h		;0709
	di			;070b
	out (c),a		;070c
	ld a,091h		;070e
	out (c),a		;0710
	inc c			;0712
	inc c			;0713
	out (c),h		;0714
	xor a			;0716
	out (c),a		;0717
	out (c),l		;0719
	ex af,af'			;071b
	ld l,a			;071c
	and 003h		;071d
	out (c),a		;071f
	out (c),d		;0721
	xor a			;0723
	out (c),a		;0724
	out (c),e		;0726
	ld a,l			;0728
	rra			;0729
	rra			;072a
	and 003h		;072b
	out (c),a		;072d
	pop hl			;072f
	out (c),h		;0730
	xor a			;0732
	out (c),a		;0733
	out (c),l		;0735
	out (c),a		;0737
	out (c),a		;0739
	out (c),a		;073b
	ld a,0d0h		;073d
	out (c),a		;073f
	ei			;0741
	ret			;0742
L_0743:
	ex af,af'			;0743
	call L_059F		;0744
	push bc			;0747
	ld a,(00007h)		;0748
	inc a			;074b
	ld c,a			;074c
	ld a,020h		;074d
	di			;074f
	out (c),a		;0750
	ld a,091h		;0752
	out (c),a		;0754
	inc c			;0756
	inc c			;0757
	out (c),h		;0758
	xor a			;075a
	out (c),a		;075b
	out (c),l		;075d
	ex af,af'			;075f
	rlca			;0760
	rlca			;0761
	ld l,a			;0762
	and 003h		;0763
	out (c),a		;0765
	out (c),d		;0767
	xor a			;0769
	out (c),a		;076a
	out (c),e		;076c
	ld a,l			;076e
	ld e,a			;076f
	rlca			;0770
	rlca			;0771
	and 003h		;0772
	out (c),a		;0774
	pop hl			;0776
	out (c),h		;0777
	xor a			;0779
	out (c),a		;077a
	out (c),l		;077c
	out (c),a		;077e
	out (c),a		;0780
	out (c),a		;0782
	ld a,e			;0784
	rra			;0785
	rra			;0786
	and 00fh		;0787
	or 090h		;0789
	out (c),a		;078b
	ei			;078d
	ret			;078e
L_078F:
	ex af,af'			;078f
	call L_059F		;0790
	push bc			;0793
	ld a,(00007h)		;0794
	inc a			;0797
	ld c,a			;0798
	ld a,024h		;0799
	di			;079b
	out (c),a		;079c
	ld a,091h		;079e
	out (c),a		;07a0
	inc c			;07a2
	inc c			;07a3
	out (c),h		;07a4
	xor a			;07a6
	out (c),a		;07a7
	out (c),l		;07a9
	out (c),d		;07ab
	pop hl			;07ad
	out (c),h		;07ae
	cp h			;07b0
	jr nz,L_07B4		;07b1
	inc a			;07b3
L_07B4:
	out (c),a		;07b4
	xor a			;07b6
	out (c),l		;07b7
	cp l			;07b9
	jr nz,L_07BD		;07ba
	inc a			;07bc
L_07BD:
	out (c),a		;07bd
	ex af,af'			;07bf
	ld b,a			;07c0
	and 00fh		;07c1
	out (c),a		;07c3
	xor a			;07c5
	out (c),a		;07c6
	ld a,b			;07c8
	and 0f0h		;07c9
	rra			;07cb
	rra			;07cc
	rra			;07cd
	rra			;07ce
	or 080h		;07cf
	out (c),a		;07d1
	ei			;07d3
	ret			;07d4
L_07D5:
	di			;07d5
	call L_0800		;07d6
	jp L_0831		;07d9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x07dc..0x0800  (36 bytes)
DATA_07DC:
	defb 0f3h,0cdh,000h,008h,0c3h,02ch,008h,0c9h,0f3h,03ah,003h,0ddh,0f5h,0cdh,000h,008h	; 07dc  .....,...:......
	defb 0cdh,059h,008h,0f1h,018h,026h,0f3h,03ah,003h,0ddh,0f5h,0cdh,000h,008h,0cdh,05eh	; 07ec  .Y...&.:.......^
	defb 008h,0f1h,018h,018h	; 07fc

; ======================================================================
; CODIGO 0x0800..0x082c  (44 bytes)
; ======================================================================


L_0800:
	di			;0800
	call L_080A		;0801
L_0804:
	di			;0804
	ld a,(0dd00h)		;0805
	jr L_0818		;0808
L_080A:
	di			;080a
	ld a,(0dd00h)		;080b
	jr L_0824		;080e
L_0810:
	di			;0810
	call L_0820		;0811
	di			;0814
	ld a,(0f343h)		;0815
L_0818:
	ld (0dd03h),a		;0818
	ld h,080h		;081b
	jp 00024h		;081d   ; BIOS ENASLT - Switches to specified slot and page definitively
L_0820:
	di			;0820
	ld a,(0f342h)		;0821
L_0824:
	ld (0dd02h),a		;0824
	ld h,040h		;0827
	jp 00024h		;0829   ; BIOS ENASLT - Switches to specified slot and page definitively

; ----------------------------------------------------------------------
; DATOS sin identificar  0x082c..0x0831  (5 bytes)
DATA_082C:
	defb 0f3h,03eh,00ch,018h,003h	; 082c

; ======================================================================
; CODIGO 0x0831..0x0859  (40 bytes)
; ======================================================================


L_0831:
	di			;0831
	ld a,008h		;0832
	ld (0083bh),a		;0834
	call L_08BB		;0837
	ld a,000h		;083a
	ld (05000h),a		;083c
	ld (0dd04h),a		;083f
	inc a			;0842
	ld (07000h),a		;0843
	ld (0dd05h),a		;0846
	inc a			;0849
	ld (09000h),a		;084a
	ld (0dd06h),a		;084d
	inc a			;0850
	ld (0b000h),a		;0851
	ld (0dd07h),a		;0854
	jr $+105		;0857

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0859..0x0878  (31 bytes)
DATA_0859:
	defb 0f3h,03eh,00ch,018h,003h,0f3h,03eh,00eh,032h,068h,008h,0cdh,0bbh,008h,03eh,000h	; 0859  .>....>.2h....>.
	defb 032h,000h,050h,032h,004h,0ddh,03ch,032h,000h,070h,032h,005h,0ddh,018h,048h	; 0869  2.P2..<2.p2...H

; ======================================================================
; CODIGO 0x0878..0x0886  (14 bytes)
; ======================================================================


L_0878:
	di			;0878
	ex af,af'			;0879
	call L_08BB		;087a
	ex af,af'			;087d
	ld (05000h),a		;087e
	ld (0dd04h),a		;0881
	jr $+60		;0884

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0886..0x0894  (14 bytes)
DATA_0886:
	defb 0f3h,008h,0cdh,0bbh,008h,008h,032h,000h,070h,032h,005h,0ddh,018h,02ch	; 0886  ......2.p2...,

; ======================================================================
; CODIGO 0x0894..0x08b0  (28 bytes)
; ======================================================================


L_0894:
	di			;0894
	ex af,af'			;0895
	call L_08BB		;0896
	ex af,af'			;0899
	ld (09000h),a		;089a
	ld (0dd06h),a		;089d
	jr $+32		;08a0
L_08A2:
	di			;08a2
	ex af,af'			;08a3
	call L_08BB		;08a4
	ex af,af'			;08a7
	ld (0b000h),a		;08a8
	ld (0dd07h),a		;08ab
	jr $+18		;08ae

; ----------------------------------------------------------------------
; DATOS sin identificar  0x08b0..0x08bb  (11 bytes)
DATA_08B0:
	defb 0f3h,01fh,0f5h,0d4h,0bbh,008h,0f1h,0dch,0c0h,008h,0c9h	; 08b0  ...........

; ======================================================================
; CODIGO 0x08bb..0x0962  (167 bytes)
; ======================================================================


L_08BB:
	di			;08bb
	ld a,020h		;08bc
	jr L_08C3		;08be
L_08C0:
	di			;08c0
	ld a,03fh		;08c1
L_08C3:
	ld (0bffeh),a		;08c3
	ld (0dd01h),a		;08c6
	ret			;08c9
L_08CA:
	push ix		;08ca
	push af			;08cc
	push bc			;08cd
	ld c,01ah		;08ce
	call 0f37dh		;08d0   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	pop de			;08d3
	pop hl			;08d4
	ld l,000h		;08d5
	ld c,02fh		;08d7
	call 0f37dh		;08d9   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	pop ix		;08dc
	ret			;08de
L_08DF:
	ld (0c031h),bc		;08df
	ld (0c033h),a		;08e3
	ld (0c034h),de		;08e6
L_08EA:
	ld a,(0c035h)		;08ea
	and 01eh		;08ed
	or 080h		;08ef
	ld h,a			;08f1
	ld l,000h		;08f2
	ld (0d680h),hl		;08f4
	ld a,(0c035h)		;08f7
	rra			;08fa
	and 00fh		;08fb
	or 0f0h		;08fd
	neg		;08ff
	ld b,a			;0901
	ld a,(0c033h)		;0902
	cp b			;0905
	jr c,L_0909		;0906
	ld a,b			;0908
L_0909:
	ld (0d682h),a		;0909
	ld a,(0c035h)		;090c
	and 0e0h		;090f
	sub 040h		;0911
	rlca			;0913
	rlca			;0914
	rlca			;0915
	and 003h		;0916
	add a,008h		;0918
	bit 3,(ix+000h)		;091a
	jr z,L_092A		;091e
	add a,004h		;0920
	bit 5,(ix+000h)		;0922
	jr z,L_092A		;0926
	add a,002h		;0928
L_092A:
	ld (0cc88h),a		;092a
	call L_0894		;092d
	ld a,(0d682h)		;0930
	ld de,(0d680h)		;0933
	ld bc,(0c031h)		;0937
	call L_08CA		;093b
	ld a,(0d682h)		;093e
	ld b,a			;0941
	ld a,(0c033h)		;0942
	sub b			;0945
	ld (0c033h),a		;0946
	ret z			;0949
	ld hl,(0c031h)		;094a
	ld a,b			;094d
	call L_0329		;094e
	ld (0c031h),hl		;0951
	sla b		;0954
	ld c,000h		;0956
	ld hl,(0c034h)		;0958
	add hl,bc			;095b
	ld (0c034h),hl		;095c
	jp L_08EA		;095f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0962..0x09d2  (112 bytes)
DATA_0962:
	defb 021h,080h,0d6h,077h,07eh,0b7h,0c8h,0e5h,001h,000h,000h,03eh,001h,011h,000h,0d7h	; 0962  !..w~......>....
	defb 0cdh,0cah,008h,0e1h,03ah,01dh,0d7h,0d6h,030h,0beh,0c8h,0e5h,0cdh,084h,009h,0e1h	; 0972  ....:...0.......
	defb 018h,0e2h,07eh,0c6h,050h,0cdh,098h,009h,0cdh,05ch,003h,03ah,01ah,0c0h,0e6h,030h	; 0982  ..~.P....\.:...0
	defb 028h,0f6h,0cdh,061h,004h,0c9h,032h,0b8h,009h,021h,042h,03ch,001h,01ch,088h,011h	; 0992  (..a..2..!B<....
	defb 002h,003h,0cdh,02ch,014h,021h,0b1h,009h,001h,002h,001h,0cdh,0b8h,014h,0c9h,040h	; 09a2  ...,.!.........@
	defb 046h,0bdh,0fch,0dah,0b7h,0b2h,051h,0a0h,0b8h,0e1h,0beh,07fh,086h,07bh,083h,0fch	; 09b2  F.....Q......{..
	defb 07eh,075h,000h,058h,052h,069h,06eh,06ch,061h,0feh,06ch,069h,05ah,05ch,05eh,0ffh	; 09c2  ~u.XRinla.liZ\^.

; ======================================================================
; CODIGO 0x09d2..0x0a0d  (59 bytes)
; ======================================================================


L_09D2:
	ld b,000h		;09d2
L_09D4:
	push bc			;09d4
	call 0fd9fh		;09d5
	pop bc			;09d8
	djnz L_09D4		;09d9
	ret			;09db
L_09DC:
	call L_0A1F		;09dc
	ld hl,01000h		;09df
	ld de,00480h		;09e2
	ld c,02fh		;09e5
	call 0f37dh		;09e7   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	call L_0810		;09ea
	ret			;09ed
L_09EE:
	di			;09ee
	ld a,0c9h		;09ef
	ld (00038h),a		;09f1
	call L_0A1F		;09f4
	ld hl,01000h		;09f7
	ld de,00470h		;09fa
	ld c,02fh		;09fd
	call 0f37dh		;09ff   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	call L_0810		;0a02
	di			;0a05
	ld a,0c3h		;0a06
	ld (00038h),a		;0a08
	ei			;0a0b
	ret			;0a0c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0a0d..0x0a1f  (18 bytes)
DATA_0A0D:
	defb 0cdh,01fh,00ah,021h,000h,010h,011h,030h,001h,00eh,02fh,0cdh,07dh,0f3h,0cdh,010h	; 0a0d  ...!...0../.}...
	defb 008h,0c9h	; 0a1d

; ======================================================================
; CODIGO 0x0a1f..0x0b36  (279 bytes)
; ======================================================================


L_0A1F:
	call L_0804		;0a1f
	ld a,00bh		;0a22
	call L_0894		;0a24
	ld de,08000h		;0a27
	ld c,01ah		;0a2a
	call 0f37dh		;0a2c   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ret			;0a2f
L_0A30:
	ld a,(hl)			;0a30
	cp 080h		;0a31
	ret nz			;0a33
	inc hl			;0a34
	ld a,(hl)			;0a35
	inc hl			;0a36
	cp 001h		;0a37
	jr z,L_0A7B		;0a39
	cp 002h		;0a3b
	jr z,L_0A5C		;0a3d
	call L_0A83		;0a3f
	push af			;0a42
	call L_0AA5		;0a43
	pop af			;0a46
	and a			;0a47
	jr z,L_0A54		;0a48
	call L_0A96		;0a4a
	srl a		;0a4d
	call L_0AEC		;0a4f
	jr L_0A91		;0a52
L_0A54:
	call L_0A96		;0a54
	call L_0AB9		;0a57
	jr L_0A91		;0a5a
L_0A5C:
	push hl			;0a5c
	call L_0A83		;0a5d
	call L_0AAC		;0a60
	call L_0A96		;0a63
	ex de,hl			;0a66
	exx			;0a67
	pop hl			;0a68
	inc hl			;0a69
	inc hl			;0a6a
	inc hl			;0a6b
	ld b,(hl)			;0a6c
	ld c,000h		;0a6d
	srl b		;0a6f
	rr c		;0a71
	push bc			;0a73
	exx			;0a74
	pop bc			;0a75
	call L_03E1		;0a76
	jr L_0A91		;0a79
L_0A7B:
	call L_0A83		;0a7b
	call L_0AAC		;0a7e
	jr L_0A54		;0a81
L_0A83:
	ld e,(hl)			;0a83
	inc hl			;0a84
	ld d,(hl)			;0a85
	inc hl			;0a86
	ld a,(hl)			;0a87
	ld (0faf6h),a		;0a88
	inc hl			;0a8b
	inc hl			;0a8c
	ld a,(hl)			;0a8d
	inc hl			;0a8e
	inc hl			;0a8f
	ret			;0a90
L_0A91:
	xor a			;0a91
	ld (0faf6h),a		;0a92
	ret			;0a95
L_0A96:
	push af			;0a96
	ex de,hl			;0a97
	ld b,l			;0a98
	ld l,h			;0a99
	ld h,b			;0a9a
	ld a,(0faf6h)		;0a9b
	rra			;0a9e
	rr h		;0a9f
	rr l		;0aa1
	pop af			;0aa3
	ret			;0aa4
L_0AA5:
	push de			;0aa5
	ld de,00020h		;0aa6
	add hl,de			;0aa9
	pop de			;0aaa
	ret			;0aab
L_0AAC:
	push de			;0aac
	ld de,00008h		;0aad
	add hl,de			;0ab0
	pop de			;0ab1
	ret			;0ab2
L_0AB3:
	ex de,hl			;0ab3
	ld e,(hl)			;0ab4
	inc hl			;0ab5
	ld d,(hl)			;0ab6
	inc hl			;0ab7
	ex de,hl			;0ab8
L_0AB9:
	call L_0402		;0ab9
	exx			;0abc
	ld a,(00007h)		;0abd
	ld c,a			;0ac0
	exx			;0ac1
L_0AC2:
	ld a,(de)			;0ac2
	inc de			;0ac3
	and a			;0ac4
	ret z			;0ac5
	ld b,a			;0ac6
	and 07fh		;0ac7
	cp b			;0ac9
	jr z,L_0ADA		;0aca
	and a			;0acc
	jr z,L_0AB3		;0acd
	ld b,a			;0acf
L_0AD0:
	ld a,(de)			;0ad0
	inc de			;0ad1
	exx			;0ad2
	out (c),a		;0ad3
	exx			;0ad5
	djnz L_0AD0		;0ad6
	jr L_0AC2		;0ad8
L_0ADA:
	ld a,(de)			;0ada
	inc de			;0adb
L_0ADC:
	exx			;0adc
	out (c),a		;0add
	exx			;0adf
	djnz L_0ADC		;0ae0
	jr L_0AC2		;0ae2
L_0AE4:
	ex de,hl			;0ae4
	ld e,(hl)			;0ae5
	inc hl			;0ae6
	ld d,(hl)			;0ae7
	inc hl			;0ae8
	ld a,(hl)			;0ae9
	inc hl			;0aea
	ex de,hl			;0aeb
L_0AEC:
	ex af,af'			;0aec
	call L_0402		;0aed
	exx			;0af0
	ld a,(00007h)		;0af1
	ld c,a			;0af4
	exx			;0af5
	ex af,af'			;0af6
	ld c,a			;0af7
	ex af,af'			;0af8
L_0AF9:
	ld a,(de)			;0af9
	inc de			;0afa
	and a			;0afb
	ret z			;0afc
	ld b,a			;0afd
	and 07fh		;0afe
	cp b			;0b00
	jr z,L_0B14		;0b01
	and a			;0b03
	jr z,L_0B21		;0b04
	ld b,a			;0b06
L_0B07:
	ld a,(de)			;0b07
	inc de			;0b08
	exx			;0b09
	out (c),a		;0b0a
	exx			;0b0c
	call L_0B24		;0b0d
	djnz L_0B07		;0b10
	jr L_0AF9		;0b12
L_0B14:
	ld a,(de)			;0b14
	inc de			;0b15
L_0B16:
	exx			;0b16
	out (c),a		;0b17
	exx			;0b19
	call L_0B24		;0b1a
	djnz L_0B16		;0b1d
	jr L_0AF9		;0b1f
L_0B21:
	ex af,af'			;0b21
	jr L_0AE4		;0b22
L_0B24:
	dec c			;0b24
	ret nz			;0b25
	ld c,a			;0b26
	ld a,080h		;0b27
	add a,l			;0b29
	ld l,a			;0b2a
	jr nc,L_0B2E		;0b2b
	inc h			;0b2d
L_0B2E:
	call L_0402		;0b2e
	ld a,c			;0b31
	ex af,af'			;0b32
	ld c,a			;0b33
	ex af,af'			;0b34
	ret			;0b35

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0b36..0x0b84  (78 bytes)
DATA_0B36:
	defb 03eh,003h,018h,005h,03eh,002h,018h,001h,0afh,032h,000h,0d7h,05eh,023h,056h,023h	; 0b36  >...>....2..^#V#
	defb 07eh,023h,0feh,0ffh,020h,008h,07eh,023h,0a7h,0c8h,03dh,028h,0efh,0c9h,00eh,001h	; 0b46  ~#.. .~#..=(....
	defb 0cdh,061h,00bh,018h,0ebh,008h,0afh,032h,000h,0d7h,008h,0e5h,0d5h,06fh,026h,000h	; 0b56  .a.....2.....o&.
	defb 029h,029h,029h,011h,000h,070h,019h,0cdh,037h,005h,0d1h,0d5h,021h,090h,0cch,001h	; 0b66  )))..p..7...!...
	defb 008h,008h,03ah,000h,0d7h,0cdh,072h,006h,0d1h,0cdh,095h,005h,0e1h,0c9h	; 0b76  ..:...r.......

; ======================================================================
; CODIGO 0x0b84..0x0bb9  (53 bytes)
; ======================================================================


L_0B84:
	ld a,h			;0b84
	sub d			;0b85
	ret nz			;0b86
	ld a,l			;0b87
	sub e			;0b88
	ret			;0b89
L_0B8A:
	push bc			;0b8a
	push hl			;0b8b
	push de			;0b8c
	call L_0B9A		;0b8d
	ld bc,00808h		;0b90
	call L_06FF		;0b93
	pop de			;0b96
	pop hl			;0b97
	pop bc			;0b98
	ret			;0b99
L_0B9A:
	push de			;0b9a
	ld b,a			;0b9b
	and 01fh		;0b9c
	add a,a			;0b9e
	add a,a			;0b9f
	add a,a			;0ba0
	ld h,a			;0ba1
	ld a,b			;0ba2
	and 0e0h		;0ba3
	rrca			;0ba5
	rrca			;0ba6
	ld l,a			;0ba7
	ld a,(0c802h)		;0ba8
	ex de,hl			;0bab
	ld hl,00bb9h		;0bac
	call L_033D		;0baf
	ld a,l			;0bb2
	add a,e			;0bb3
	ld e,a			;0bb4
	ld a,h			;0bb5
	ex de,hl			;0bb6
	pop de			;0bb7
	ret			;0bb8

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0bb9..0x0bc3  (10 bytes)
DATA_0BB9:
	defb 0c8h,003h,0c8h,007h,0c0h,003h,060h,003h,090h,003h	; 0bb9  ......`...

; ======================================================================
; CODIGO 0x0bc3..0x0c2a  (103 bytes)
; ======================================================================


L_0BC3:
	ld hl,0000ch		;0bc3
	ld (0c901h),hl		;0bc6
	ret			;0bc9
L_0BCA:
	ex de,hl			;0bca
	ld hl,0c901h		;0bcb
	dec (hl)			;0bce
	ret nz			;0bcf
	ld (hl),00ch		;0bd0
	inc hl			;0bd2
	inc (hl)			;0bd3
	ld a,(hl)			;0bd4
	cp 008h		;0bd5
	ret nc			;0bd7
	neg		;0bd8
	add a,007h		;0bda
	jr L_0BEF		;0bdc
L_0BDE:
	ex de,hl			;0bde
	ld hl,0c901h		;0bdf
	dec (hl)			;0be2
	ret nz			;0be3
	ld (hl),00ch		;0be4
	inc hl			;0be6
	inc (hl)			;0be7
	jr nz,L_0BEB		;0be8
	dec (hl)			;0bea
L_0BEB:
	ld a,(hl)			;0beb
	cp 008h		;0bec
	ret nc			;0bee
L_0BEF:
	ld c,a			;0bef
	ex de,hl			;0bf0
L_0BF1:
	ld a,(hl)			;0bf1
	ld b,a			;0bf2
	inc a			;0bf3
	ret z			;0bf4
	inc hl			;0bf5
	ld a,(hl)			;0bf6
	rra			;0bf7
	rra			;0bf8
	rra			;0bf9
	rra			;0bfa
	call L_0C16		;0bfb
	add a,a			;0bfe
	add a,a			;0bff
	add a,a			;0c00
	add a,a			;0c01
	ld d,a			;0c02
	ld a,(hl)			;0c03
	call L_0C16		;0c04
	or d			;0c07
	ld d,a			;0c08
	inc hl			;0c09
	ld a,(hl)			;0c0a
	call L_0C16		;0c0b
	ld e,a			;0c0e
	ld a,b			;0c0f
	call L_04AD		;0c10
	inc hl			;0c13
	jr L_0BF1		;0c14
L_0C16:
	and 00fh		;0c16
	cp c			;0c18
	ret c			;0c19
	ld a,c			;0c1a
	ret			;0c1b
L_0C1C:
	xor a			;0c1c
	ld e,a			;0c1d
	ld d,a			;0c1e
	ld c,a			;0c1f
	ld b,010h		;0c20
L_0C22:
	ld a,c			;0c22
	call L_04AD		;0c23
	inc c			;0c26
	djnz L_0C22		;0c27
	ret			;0c29

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0c2a..0x0c33  (9 bytes)
DATA_0C2A:
	defb 01eh,000h,053h,00eh,002h,006h,00eh,018h,0efh	; 0c2a  ..S......

; ======================================================================
; CODIGO 0x0c33..0x0c4c  (25 bytes)
; ======================================================================


L_0C33:
	push de			;0c33
	push af			;0c34
	call L_0402		;0c35
	ld d,c			;0c38
	ld a,c			;0c39
	or a			;0c3a
	jr z,L_0C3E		;0c3b
	inc b			;0c3d
L_0C3E:
	ld a,(00007h)		;0c3e
	ld c,a			;0c41
	pop af			;0c42
L_0C43:
	out (c),a		;0c43
	dec d			;0c45
	jr nz,L_0C43		;0c46
	djnz L_0C43		;0c48
	pop de			;0c4a
	ret			;0c4b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0c4c..0x0c56  (10 bytes)
DATA_0C4C:
	defb 02ah,007h,0c8h,02bh,022h,007h,0c8h,07dh,0b4h,0c9h	; 0c4c  *..+"..}..

; ======================================================================
; CODIGO 0x0c56..0x0d1c  (198 bytes)
; ======================================================================


L_0C56:
	ld a,000h		;0c56
	ld (0c800h),a		;0c58
L_0C5B:
	ld hl,0c800h		;0c5b
	inc (hl)			;0c5e
	inc l			;0c5f
	xor a			;0c60
	ld (hl),a			;0c61
	ld (0c804h),a		;0c62
	ret			;0c65
L_0C66:
	ld hl,0c801h		;0c66
	inc (hl)			;0c69
	xor a			;0c6a
	ld (0c804h),a		;0c6b
	ret			;0c6e
L_0C6F:
	ld bc,00400h		;0c6f
	ld hl,0fcc1h		;0c72
L_0C75:
	push bc			;0c75
	push hl			;0c76
	ld a,(hl)			;0c77
	bit 7,a		;0c78
	jr nz,L_0C82		;0c7a
	ld a,c			;0c7c
	call L_0CA2		;0c7d
	jr L_0C85		;0c80
L_0C82:
	call L_0C92		;0c82
L_0C85:
	pop hl			;0c85
	pop bc			;0c86
	ret c			;0c87
	inc hl			;0c88
	inc c			;0c89
	djnz L_0C75		;0c8a
	ld a,0ffh		;0c8c
	ld (0dd00h),a		;0c8e
	ret			;0c91
L_0C92:
	and 080h		;0c92
	or c			;0c94
	ld b,004h		;0c95
L_0C97:
	push bc			;0c97
	call L_0CA2		;0c98
	pop bc			;0c9b
	ret c			;0c9c
	add a,004h		;0c9d
	djnz L_0C97		;0c9f
	ret			;0ca1
L_0CA2:
	ld (0dd00h),a		;0ca2
	call L_0CBE		;0ca5
	push af			;0ca8
	ld a,(0f342h)		;0ca9
	ld h,080h		;0cac
	call 00024h		;0cae   ; BIOS ENASLT - Switches to specified slot and page definitively
	pop af			;0cb1
	jr nc,L_0CB9		;0cb2
	ld a,(0dd00h)		;0cb4
	scf			;0cb7
	ret			;0cb8
L_0CB9:
	ld a,(0dd00h)		;0cb9
	and a			;0cbc
	ret			;0cbd
L_0CBE:
	ld h,080h		;0cbe
	call 00024h		;0cc0   ; BIOS ENASLT - Switches to specified slot and page definitively
	call L_0CF4		;0cc3
	call L_0CCA		;0cc6
	ret			;0cc9
L_0CCA:
	ld a,020h		;0cca
	ld (0bffeh),a		;0ccc
	ld bc,00808h		;0ccf
L_0CD2:
	ld a,c			;0cd2
	ld (09000h),a		;0cd3
	call L_0CDF		;0cd6
	ret nc			;0cd9
	inc c			;0cda
	djnz L_0CD2		;0cdb
	scf			;0cdd
	ret			;0cde
L_0CDF:
	ld hl,(09000h)		;0cdf
	call L_0CE9		;0ce2
	ret nc			;0ce5
	ld hl,(09002h)		;0ce6
L_0CE9:
	ld a,l			;0ce9
	cp h			;0cea
	jr nz,L_0CF2		;0ceb
	cp c			;0ced
	jr nz,L_0CF2		;0cee
	scf			;0cf0
	ret			;0cf1
L_0CF2:
	and a			;0cf2
	ret			;0cf3
L_0CF4:
	ld bc,00808h		;0cf4
L_0CF7:
	push bc			;0cf7
	call L_0D0D		;0cf8
	ld l,c			;0cfb
	ld h,c			;0cfc
	ld (09000h),hl		;0cfd
	ld (09002h),hl		;0d00
	pop bc			;0d03
	inc c			;0d04
	djnz L_0CF7		;0d05
	ld a,020h		;0d07
	ld (0bffeh),a		;0d09
	ret			;0d0c
L_0D0D:
	ld a,020h		;0d0d
	ld (0bffeh),a		;0d0f
	ld a,c			;0d12
	ld (09000h),a		;0d13
	ld a,03fh		;0d16
	ld (0bffeh),a		;0d18
	ret			;0d1b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0d1c..0x0d20  (4 bytes)
DATA_0D1C:
	defb 006h,002h,018h,002h	; 0d1c

; ======================================================================
; CODIGO 0x0d20..0x0d4b  (43 bytes)
; ======================================================================


L_0D20:
	ld b,001h		;0d20
	ld c,a			;0d22
	ld a,(0c219h)		;0d23
	and a			;0d26
	ret nz			;0d27
	ld a,b			;0d28
	ld (0c219h),a		;0d29
	ld a,c			;0d2c
	ld (0c90fh),a		;0d2d
	ld hl,0c343h		;0d30
	xor a			;0d33
L_0D34:
	push af			;0d34
	push hl			;0d35
	call L_0D7B		;0d36
	ld a,(0c90fh)		;0d39
	call L_0233		;0d3c
	pop hl			;0d3f
	pop af			;0d40
	inc a			;0d41
	cp 008h		;0d42
	jr c,L_0D34		;0d44
L_0D46:
	xor a			;0d46
	ld (0c219h),a		;0d47
	ret			;0d4a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0d4b..0x0d4f  (4 bytes)
DATA_0D4B:
	defb 006h,002h,018h,002h	; 0d4b

; ======================================================================
; CODIGO 0x0d4f..0x0dbf  (112 bytes)
; ======================================================================


L_0D4F:
	ld b,001h		;0d4f
	ld c,a			;0d51
	ld a,(0c219h)		;0d52
	and a			;0d55
	ret nz			;0d56
	ld a,b			;0d57
	ld (0c219h),a		;0d58
	ld a,c			;0d5b
	ld (0c90fh),a		;0d5c
	ld hl,0c343h		;0d5f
	xor a			;0d62
L_0D63:
	push af			;0d63
	push hl			;0d64
	sub 007h		;0d65
	neg		;0d67
	call L_0D7B		;0d69
	ld a,(0c90fh)		;0d6c
	call L_0233		;0d6f
	pop hl			;0d72
	pop af			;0d73
	inc a			;0d74
	cp 008h		;0d75
	jr c,L_0D63		;0d77
	jr $-51		;0d79
L_0D7B:
	ld de,0d680h		;0d7b
	ld bc,00020h		;0d7e
	ldir		;0d81
	ld d,a			;0d83
	ld hl,0d680h		;0d84
	ld b,020h		;0d87
L_0D89:
	call L_0D95		;0d89
	inc hl			;0d8c
	djnz L_0D89		;0d8d
	ld hl,0d680h		;0d8f
	jp L_04EF		;0d92
L_0D95:
	ld a,(hl)			;0d95
	rra			;0d96
	rra			;0d97
	rra			;0d98
	rra			;0d99
	call L_0DA9		;0d9a
	add a,a			;0d9d
	add a,a			;0d9e
	add a,a			;0d9f
	add a,a			;0da0
	ld c,a			;0da1
	ld a,(hl)			;0da2
	call L_0DA9		;0da3
	or c			;0da6
	ld (hl),a			;0da7
	ret			;0da8
L_0DA9:
	ex af,af'			;0da9
	ld e,007h		;0daa
	ld a,(0c219h)		;0dac
	dec a			;0daf
	jr nz,L_0DB8		;0db0
	ex af,af'			;0db2
	and e			;0db3
	sub d			;0db4
	ret nc			;0db5
	xor a			;0db6
	ret			;0db7
L_0DB8:
	ex af,af'			;0db8
	and e			;0db9
	add a,d			;0dba
	cp e			;0dbb
	ret c			;0dbc
	ld a,e			;0dbd
	ret			;0dbe

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0dbf..0x0dc3  (4 bytes)
DATA_0DBF:
	defb 006h,002h,018h,002h	; 0dbf

; ======================================================================
; CODIGO 0x0dc3..0x0e0d  (74 bytes)
; ======================================================================


L_0DC3:
	ld b,001h		;0dc3
	ld h,a			;0dc5
	ld a,(0c219h)		;0dc6
	and a			;0dc9
	ret nz			;0dca
	ld a,b			;0dcb
	ld (0c219h),a		;0dcc
	ld a,h			;0dcf
	ld (0c90fh),a		;0dd0
	ld a,c			;0dd3
	ld (0c91ah),a		;0dd4
	ld (0c91bh),de		;0dd7
	xor a			;0ddb
L_0DDC:
	push af			;0ddc
	sub 007h		;0ddd
	neg		;0ddf
	ld d,a			;0de1
	ld hl,(0c91bh)		;0de2
	ld (0d680h),hl		;0de5
	ld hl,0d680h		;0de8
	call L_0D95		;0deb
	ld hl,0d681h		;0dee
	call L_0D95		;0df1
	ld a,(0c91ah)		;0df4
	ld de,(0d680h)		;0df7
	call L_04AD		;0dfb
	ld a,(0c90fh)		;0dfe
	call L_0233		;0e01
	pop af			;0e04
	inc a			;0e05
	cp 008h		;0e06
	jr c,L_0DDC		;0e08
	jp L_0D46		;0e0a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0e0d..0x0e57  (74 bytes)
DATA_0E0D:
	defb 006h,002h,018h,002h,006h,001h,067h,03ah,019h,0c2h,0a7h,0c0h,078h,032h,019h,0c2h	; 0e0d  ......g:....x2..
	defb 07ch,032h,00fh,0c9h,079h,032h,01ah,0c9h,0edh,053h,01bh,0c9h,0afh,0f5h,057h,02ah	; 0e1d  |2..y2...S....W*
	defb 01bh,0c9h,022h,080h,0d6h,021h,080h,0d6h,0cdh,095h,00dh,021h,081h,0d6h,0cdh,095h	; 0e2d  .."..!.....!....
	defb 00dh,03ah,01ah,0c9h,0edh,05bh,080h,0d6h,0cdh,0adh,004h,03ah,00fh,0c9h,0cdh,033h	; 0e3d  .:...[.....:...3
	defb 002h,0f1h,03ch,0feh,008h,038h,0d6h,0c3h,046h,00dh	; 0e4d  ..<..8..F.

; ======================================================================
; CODIGO 0x0e57..0x0e96  (63 bytes)
; ======================================================================


L_0E57:
	ld hl,0c343h		;0e57
	ld de,0c344h		;0e5a
	ld bc,0001fh		;0e5d
	ld (hl),000h		;0e60
	ldir		;0e62
	ret			;0e64
L_0E65:
	push af			;0e65
	push hl			;0e66
	add a,a			;0e67
	ld hl,0c343h		;0e68
	call L_0329		;0e6b
	ld (hl),d			;0e6e
	inc hl			;0e6f
	ld (hl),e			;0e70
	pop hl			;0e71
	pop af			;0e72
	ret			;0e73
L_0E74:
	ld hl,00500h		;0e74
	ld b,010h		;0e77
	ld a,000h		;0e79
L_0E7B:
	ld d,(hl)			;0e7b
	inc hl			;0e7c
	ld e,(hl)			;0e7d
	inc hl			;0e7e
	push af			;0e7f
	call L_0E65		;0e80
	pop af			;0e83
	inc a			;0e84
	djnz L_0E7B		;0e85
	ret			;0e87
L_0E88:
	ld a,(hl)			;0e88
	inc hl			;0e89
	inc a			;0e8a
	ret z			;0e8b
	dec a			;0e8c
	ld d,(hl)			;0e8d
	inc hl			;0e8e
	ld e,(hl)			;0e8f
	inc hl			;0e90
	call L_0E65		;0e91
	jr L_0E88		;0e94

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0e96..0x0ea9  (19 bytes)
DATA_0E96:
	defb 05fh,057h,007h,007h,007h,007h,0b2h,057h,001h,000h,010h,079h,0cdh,0adh,004h,00ch	; 0e96  _W.....W...y....
	defb 010h,0f9h,0c9h	; 0ea6

; ======================================================================
; CODIGO 0x0ea9..0x0eb7  (14 bytes)
; ======================================================================


L_0EA9:
	ld hl,00eb7h		;0ea9
	call L_0E88		;0eac
	ret			;0eaf
L_0EB0:
	ld hl,00eb7h		;0eb0
	call L_0520		;0eb3
	ret			;0eb6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0eb7..0x0edc  (37 bytes)
DATA_0EB7:
	defb 000h,000h,000h,001h,077h,007h,002h,004h,000h,003h,007h,006h,004h,007h,000h,005h	; 0eb7  ....w...........
	defb 070h,007h,006h,033h,003h,007h,074h,005h,008h,055h,005h,009h,060h,003h,00ah,040h	; 0ec7  p..3..t..U..`..@
	defb 001h,00fh,000h,000h,0ffh	; 0ed7

; ======================================================================
; CODIGO 0x0edc..0x0efd  (33 bytes)
; ======================================================================


L_0EDC:
	ld e,(hl)			;0edc
	inc hl			;0edd
	ld d,(hl)			;0ede
	inc hl			;0edf
	ld c,(hl)			;0ee0
	inc hl			;0ee1
	ld b,(hl)			;0ee2
	inc hl			;0ee3
	ld a,(hl)			;0ee4
	inc hl			;0ee5
	exx			;0ee6
	ld l,a			;0ee7
	exx			;0ee8
	ld a,(hl)			;0ee9
	inc hl			;0eea
	exx			;0eeb
	ld h,a			;0eec
	exx			;0eed
	ld a,(hl)			;0eee
	inc hl			;0eef
	exx			;0ef0
	ld c,a			;0ef1
	exx			;0ef2
	ld a,(hl)			;0ef3
	inc hl			;0ef4
	exx			;0ef5
	ld b,a			;0ef6
	exx			;0ef7
	ld a,(hl)			;0ef8
	inc hl			;0ef9
	ld h,(hl)			;0efa
	ld l,a			;0efb
	ret			;0efc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0efd..0x0f04  (7 bytes)
DATA_0EFD:
	defb 022h,0a2h,0c0h,0cdh,02eh,00fh,0c9h	; 0efd

; ======================================================================
; CODIGO 0x0f04..0x0f47  (67 bytes)
; ======================================================================


L_0F04:
	ld (0c0a2h),hl		;0f04
	ld a,c			;0f07
	ld (0c0b5h),a		;0f08
	ld a,b			;0f0b
	ld (0c0c8h),a		;0f0c
	ld (0c0a6h),de		;0f0f
	ld e,000h		;0f13
	ld (0c0a4h),de		;0f15
	exx			;0f19
	ld a,l			;0f1a
	ld (0c0a8h),a		;0f1b
	ld a,(0c0a7h)		;0f1e
	add a,h			;0f21
	ld (0c0a9h),a		;0f22
	ld a,b			;0f25
	ld (0c0ceh),a		;0f26
	ld a,c			;0f29
	ld (0c0b2h),a		;0f2a
	exx			;0f2d
	call L_1151		;0f2e
	call L_113D		;0f31
	xor a			;0f34
	ld (0c0b0h),a		;0f35
	ld (0c0b7h),a		;0f38
	ld (0c91dh),a		;0f3b
	ld a,001h		;0f3e
	ld (0ca10h),a		;0f40
	ld (0c0b4h),a		;0f43
	ret			;0f46

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0f47..0x0f51  (10 bytes)
DATA_0F47:
	defb 0cdh,051h,00fh,03ah,010h,0cah,0b7h,020h,0f7h,0c9h	; 0f47  .Q.:... ..

; ======================================================================
; CODIGO 0x0f51..0x0faa  (89 bytes)
; ======================================================================


L_0F51:
	ld a,(0ca10h)		;0f51
	and a			;0f54
	ret z			;0f55
	dec a			;0f56
	jp z,L_1176		;0f57
	dec a			;0f5a
	jp z,L_0F64		;0f5b
	ret			;0f5e
L_0F5F:
	ld a,002h		;0f5f
	ld (0ca10h),a		;0f61
L_0F64:
	ld hl,(0c0a2h)		;0f64
	ld (0c0d3h),hl		;0f67
	inc hl			;0f6a
	ld a,(hl)			;0f6b
	ld (0c0afh),a		;0f6c
	inc hl			;0f6f
	ld (0c0a2h),hl		;0f70
	ld hl,00faah		;0f73
	call L_034F		;0f76
	ld (00f80h),hl		;0f79
	ld hl,(0c0a2h)		;0f7c
	call 00000h		;0f7f   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
	ld a,(0c91dh)		;0f82
	or a			;0f85
	jr z,L_0F8F		;0f86
	ld hl,(0c0d3h)		;0f88
	ld (0c0a2h),hl		;0f8b
	ret			;0f8e
L_0F8F:
	ld a,(0c0afh)		;0f8f
	ld hl,00ff9h		;0f92
	call L_0348		;0f95
	ld hl,(0c0a2h)		;0f98
	call L_0329		;0f9b
	ld (0c0a2h),hl		;0f9e
	ld hl,0ca10h		;0fa1
	ld a,(hl)			;0fa4
	or a			;0fa5
	ret z			;0fa6
	ld (hl),001h		;0fa7
	ret			;0fa9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0faa..0x1020  (118 bytes)
DATA_0FAA:
	defb 020h,010h,025h,010h,057h,011h,073h,011h,0deh,011h,05fh,010h,0f8h,00fh,055h,010h	; 0faa   .%.W.s..._...U.
	defb 05fh,010h,060h,010h,037h,011h,03ch,011h,03dh,011h,049h,011h,04dh,011h,051h,011h	; 0fba  _.`.7.<.=.I.M.Q.
	defb 05fh,010h,0f8h,00fh,0f8h,00fh,0f8h,00fh,0f8h,00fh,0f8h,00fh,0f8h,00fh,0f8h,00fh	; 0fca  _...............
	defb 0f8h,00fh,0f8h,00fh,0f8h,00fh,0f8h,00fh,0f8h,00fh,0f8h,00fh,025h,010h,013h,013h	; 0fda  ............%...
	defb 05ah,010h,0f8h,00fh,0f8h,00fh,05fh,010h,05fh,010h,0f8h,00fh,0f8h,00fh,0c9h,000h	; 0fea  Z....._._.......
	defb 000h,001h,000h,000h,001h,000h,001h,004h,000h,002h,002h,000h,000h,000h,000h,004h	; 0ffa  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,000h,000h,001h,001h	; 100a  ................
	defb 000h,002h,000h,000h,000h,000h	; 101a

; ======================================================================
; CODIGO 0x1020..0x1048  (40 bytes)
; ======================================================================


	xor a			;1020
	ld (0ca10h),a		;1021
	ret			;1024
	ld a,(0c0ach)		;1025
	or a			;1028
	jr nz,L_103D		;1029
	ld a,(0c0a8h)		;102b
	ld b,a			;102e
L_102F:
	ld a,(0c0a4h)		;102f
	inc a			;1032
	cp b			;1033
	jr nc,L_1041		;1034
	ld (0c0a4h),a		;1036
	call L_1049		;1039
	ret			;103c
L_103D:
	ld b,a			;103d
	inc b			;103e
	jr L_102F		;103f
L_1041:
	call L_1091		;1041
	call L_1049		;1044
	ret			;1047

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1048..0x1049  (1 bytes)
DATA_1048:
	defb 0c9h	; 1048

; ======================================================================
; CODIGO 0x1049..0x105a  (17 bytes)
; ======================================================================


L_1049:
	ld a,(0c0a7h)		;1049
	ld b,a			;104c
	ld a,(0c0abh)		;104d
	add a,b			;1050
	ld (0c0a5h),a		;1051
	ret			;1054
	ld a,(hl)			;1055
	ld (0c0b2h),a		;1056
	ret			;1059

; ----------------------------------------------------------------------
; DATOS sin identificar  0x105a..0x1060  (6 bytes)
DATA_105A:
	defb 07eh,032h,0c8h,0c0h,0c9h,0c9h	; 105a

; ======================================================================
; CODIGO 0x1060..0x1137  (215 bytes)
; ======================================================================


	call L_10DF		;1060
	call L_10FD		;1063
	call L_107E		;1066
	call L_106D		;1069
	ret			;106c
L_106D:
	ld a,(0c0abh)		;106d
	ld h,a			;1070
	ld a,(0c0a7h)		;1071
	add a,h			;1074
	ld h,a			;1075
	ld a,(0c0aah)		;1076
	ld l,a			;1079
	ld (0c0a4h),hl		;107a
	ret			;107d
L_107E:
	ld a,d			;107e
	sub h			;107f
	ld b,a			;1080
	ld a,e			;1081
	sub l			;1082
	ld c,a			;1083
	ld a,(0c0b7h)		;1084
	and 001h		;1087
	ld d,a			;1089
	ld a,(0c0b5h)		;108a
	call L_078F		;108d
	ret			;1090
L_1091:
	call L_10DF		;1091
	call L_10FD		;1094
	call L_109B		;1097
	ret			;109a
L_109B:
	push hl			;109b
	push de			;109c
	ld a,(0c0ceh)		;109d
	ld c,a			;10a0
	ld a,e			;10a1
	sub l			;10a2
	sub 008h		;10a3
	sub c			;10a5
	ld c,a			;10a6
	ld a,d			;10a7
	sub h			;10a8
	add a,008h		;10a9
	ld b,a			;10ab
	push hl			;10ac
	ld a,(0c0ceh)		;10ad
	add a,l			;10b0
	add a,008h		;10b1
	ld l,a			;10b3
	push hl			;10b4
	ld a,(0c0b7h)		;10b5
	and 003h		;10b8
	rrca			;10ba
	rrca			;10bb
	ld d,a			;10bc
	rrca			;10bd
	rrca			;10be
	or d			;10bf
	and 0f0h		;10c0
	pop hl			;10c2
	pop de			;10c3
	call L_0743		;10c4
	pop de			;10c7
	pop hl			;10c8
	ld a,e			;10c9
	sub 008h		;10ca
	ld l,a			;10cc
	ld a,d			;10cd
	sub h			;10ce
	add a,008h		;10cf
	ld b,a			;10d1
	ld c,008h		;10d2
	ld a,(0c0b7h)		;10d4
	ld d,a			;10d7
	ld a,(0c0b5h)		;10d8
	call L_078F		;10db
	ret			;10de
L_10DF:
	push bc			;10df
	ld hl,(0c0a6h)		;10e0
	ld de,(0c0aah)		;10e3
	ld a,e			;10e7
	or a			;10e8
	jr z,L_10F6		;10e9
	ld b,a			;10eb
	ld a,(0c0ceh)		;10ec
	add a,008h		;10ef
	ld c,a			;10f1
	xor a			;10f2
L_10F3:
	add a,c			;10f3
	djnz L_10F3		;10f4
L_10F6:
	add a,l			;10f6
	ld l,a			;10f7
	ld a,d			;10f8
	add a,h			;10f9
	ld h,a			;10fa
	pop bc			;10fb
	ret			;10fc
L_10FD:
	push bc			;10fd
	ld a,(0c0ach)		;10fe
	or a			;1101
	jr nz,L_1108		;1102
	ld a,(0c0a8h)		;1104
	dec a			;1107
L_1108:
	call L_1120		;1108
	ld a,(0c0adh)		;110b
	or a			;110e
	jr z,L_1118		;110f
	ld d,a			;1111
	ld a,(0c0a7h)		;1112
	add a,d			;1115
	jr L_111B		;1116
L_1118:
	ld a,(0c0a9h)		;1118
L_111B:
	add a,004h		;111b
	ld d,a			;111d
	pop bc			;111e
	ret			;111f
L_1120:
	or a			;1120
	jr z,L_112E		;1121
	ld b,a			;1123
	ld a,(0c0ceh)		;1124
	add a,008h		;1127
	ld c,a			;1129
	xor a			;112a
L_112B:
	add a,c			;112b
	djnz L_112B		;112c
L_112E:
	add a,008h		;112e
	ld e,a			;1130
	ld a,(0c0a6h)		;1131
	add a,e			;1134
	ld e,a			;1135
	ret			;1136

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1137..0x113d  (6 bytes)
DATA_1137:
	defb 07eh,032h,04eh,0c9h,0c9h,0c9h	; 1137

; ======================================================================
; CODIGO 0x113d..0x1149  (12 bytes)
; ======================================================================


L_113D:
	ld de,00000h		;113d
	ld (0c0aah),de		;1140
	ld (0c0ach),de		;1144
	ret			;1148

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1149..0x1151  (8 bytes)
DATA_1149:
	defb 03eh,002h,018h,006h,03eh,001h,018h,002h	; 1149  >...>...

; ======================================================================
; CODIGO 0x1151..0x1173  (34 bytes)
; ======================================================================


L_1151:
	ld a,000h		;1151
	ld (0c0b1h),a		;1153
	ret			;1156
	ld a,(0c91dh)		;1157
	dec a			;115a
	jr z,L_1169		;115b
	ld a,(hl)			;115d
	ld (0c0b4h),a		;115e
	or a			;1161
	ret z			;1162
	ld a,001h		;1163
	ld (0c91dh),a		;1165
	ret			;1168
L_1169:
	ld hl,0c0b4h		;1169
	dec (hl)			;116c
	ret nz			;116d
	xor a			;116e
	ld (0c91dh),a		;116f
	ret			;1172

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1173..0x1176  (3 bytes)
DATA_1173:
	defb 0c9h,0c9h,0c9h	; 1173

; ======================================================================
; CODIGO 0x1176..0x1313  (413 bytes)
; ======================================================================


L_1176:
	ld hl,0c0b4h		;1176
	ld a,(hl)			;1179
	or a			;117a
	jr z,L_117F		;117b
	dec (hl)			;117d
	ret nz			;117e
L_117F:
	ld hl,(0c0a2h)		;117f
	ld a,(hl)			;1182
	cp 0ffh		;1183
	jp z,L_0F5F		;1185
	ld a,(0c0b1h)		;1188
	or a			;118b
	jr z,L_1196		;118c
	dec a			;118e
	jr z,L_11C4		;118f
	dec a			;1191
	jp z,L_11C4		;1192
	ret			;1195
L_1196:
	ld hl,(0c0a2h)		;1196
	ld a,(hl)			;1199
	ld (0c0aeh),a		;119a
	inc hl			;119d
	ld (0c0a2h),hl		;119e
	call L_12B0		;11a1
	call L_1240		;11a4
	call L_1318		;11a7
	call L_135C		;11aa
	ld hl,(0c0a2h)		;11ad
	ld a,(hl)			;11b0
	cp 0fch		;11b1
	jr z,L_1196		;11b3
	cp 0fdh		;11b5
	jr z,L_1196		;11b7
	cp 0e4h		;11b9
	jr z,L_1196		;11bb
	ld a,(0c0b2h)		;11bd
	ld (0c0b4h),a		;11c0
	ret			;11c3
L_11C4:
	ld hl,(0c0a2h)		;11c4
	ld a,(hl)			;11c7
	ld (0c0aeh),a		;11c8
	inc hl			;11cb
	ld (0c0a2h),hl		;11cc
	call L_12B0		;11cf
	call L_1240		;11d2
	ld hl,(0c0a2h)		;11d5
	ld a,(hl)			;11d8
	cp 0ffh		;11d9
	jr nz,L_11C4		;11db
	ret			;11dd
	ld a,(0c91dh)		;11de
	dec a			;11e1
	jr z,L_11EF		;11e2
	ld hl,0dd11h		;11e4
	ld (0c98ah),hl		;11e7
	ld a,001h		;11ea
	ld (0c91dh),a		;11ec
L_11EF:
	ld hl,0c0b4h		;11ef
	ld a,(hl)			;11f2
	or a			;11f3
	jr z,L_11F8		;11f4
	dec (hl)			;11f6
	ret nz			;11f7
L_11F8:
	ld hl,(0c0a2h)		;11f8
	push hl			;11fb
	ld hl,(0c98ah)		;11fc
	ld (0c0a2h),hl		;11ff
	call L_1210		;1202
	ld hl,(0c0a2h)		;1205
	ld (0c98ah),hl		;1208
	pop hl			;120b
	ld (0c0a2h),hl		;120c
	ret			;120f
L_1210:
	ld a,(hl)			;1210
	cp 0ffh		;1211
	jr z,L_123B		;1213
	ld (0c0aeh),a		;1215
	inc hl			;1218
	ld (0c0a2h),hl		;1219
	call L_12B0		;121c
	call L_1240		;121f
	call L_1318		;1222
	call L_135C		;1225
	ld hl,(0c0a2h)		;1228
	ld a,(hl)			;122b
	cp 0fch		;122c
	jr z,L_1210		;122e
	cp 0fdh		;1230
	jr z,L_1210		;1232
	ld a,(0c0b2h)		;1234
	ld (0c0b4h),a		;1237
	ret			;123a
L_123B:
	xor a			;123b
	ld (0c91dh),a		;123c
	ret			;123f
L_1240:
	xor a			;1240
	ld (0c0b8h),a		;1241
	ld hl,(0c0a2h)		;1244
	ld a,(hl)			;1247
	call L_1296		;1248
	jr nz,L_1258		;124b
	call L_12A2		;124d
	ld a,(0c0a5h)		;1250
	add a,c			;1253
	ld (0c0a5h),a		;1254
	ret			;1257
L_1258:
	inc hl			;1258
	ld a,(hl)			;1259
	dec hl			;125a
	cp 0ffh		;125b
	jr z,L_1274		;125d
	call L_1296		;125f
	jr nz,L_1274		;1262
	ld c,018h		;1264
	call L_127E		;1266
	jp c,L_1274		;1269
	inc hl			;126c
	inc hl			;126d
	ld a,(hl)			;126e
	dec hl			;126f
	dec hl			;1270
	call L_1296		;1271
L_1274:
	call L_12A2		;1274
	call L_127E		;1277
	ld (0c0a5h),a		;127a
	ret			;127d
L_127E:
	ld a,(0c0adh)		;127e
	or a			;1281
	jr z,L_128C		;1282
	ld b,a			;1284
	ld a,(0c0a7h)		;1285
	add a,b			;1288
	ld b,a			;1289
	jr L_1290		;128a
L_128C:
	ld a,(0c0a9h)		;128c
	ld b,a			;128f
L_1290:
	ld a,(0c0a5h)		;1290
	add a,c			;1293
	cp b			;1294
	ret			;1295
L_1296:
	cp 0fah		;1296
	ret z			;1298
	cp 0fbh		;1299
	ret z			;129b
	cp 0fch		;129c
	ret z			;129e
	cp 0fdh		;129f
	ret			;12a1
L_12A2:
	ld c,004h		;12a2
	ld a,(0c0aeh)		;12a4
	cp 0fch		;12a7
	ret z			;12a9
	cp 0fdh		;12aa
	ret z			;12ac
	ld c,008h		;12ad
	ret			;12af
L_12B0:
	call L_12F5		;12b0
	call L_12D1		;12b3
	ld hl,0f8e8h		;12b6
	ld bc,00408h		;12b9
	ld a,(0c0aeh)		;12bc
	call L_1296		;12bf
	jr z,L_12C6		;12c2
	ld b,008h		;12c4
L_12C6:
	ld a,(0c0b7h)		;12c6
	rlca			;12c9
	rlca			;12ca
	rlca			;12cb
	rlca			;12cc
	call L_0743		;12cd
	ret			;12d0
L_12D1:
	push bc			;12d1
	ld c,000h		;12d2
	ld a,(0c0a4h)		;12d4
	or a			;12d7
	jr z,L_12E4		;12d8
	ld b,a			;12da
	ld a,(0c0ceh)		;12db
	ld c,a			;12de
	xor a			;12df
L_12E0:
	add a,c			;12e0
	djnz L_12E0		;12e1
	ld c,a			;12e3
L_12E4:
	ld de,(0c0a4h)		;12e4
	ld a,e			;12e8
	add a,a			;12e9
	add a,a			;12ea
	add a,a			;12eb
	ld e,a			;12ec
	ld a,(0c0a6h)		;12ed
	add a,e			;12f0
	add a,c			;12f1
	ld e,a			;12f2
	pop bc			;12f3
	ret			;12f4
L_12F5:
	ld de,0f8e8h		;12f5
	ld b,000h		;12f8
	ld a,(0c0b5h)		;12fa
	ld c,a			;12fd
	call L_130E		;12fe
	ld a,(0c0aeh)		;1301
	cp 0e4h		;1304
	jr nz,L_130A		;1306
	ld a,0feh		;1308
L_130A:
	call L_1444		;130a
	ret			;130d
L_130E:
	ld a,(0c0c8h)		;130e
	ld h,a			;1311
	ret			;1312

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1313..0x1314  (1 bytes)
DATA_1313:
	defb 07eh	; 1313

; ======================================================================
; CODIGO 0x1314..0x1352  (62 bytes)
; ======================================================================


L_1314:
	ld (0c0c5h),a		;1314
	ret			;1317
L_1318:
	ld a,(0c0c5h)		;1318
	or a			;131b
	ret z			;131c
	ld hl,0c0c6h		;131d
	inc (hl)			;1320
	ld a,(0c0aeh)		;1321
	cp 0e2h		;1324
	ret nc			;1326
	ld a,(hl)			;1327
	ld b,a			;1328
	and 00fh		;1329
	ld hl,01352h		;132b
	cp 008h		;132e
	jr c,L_1333		;1330
	inc hl			;1332
L_1333:
	ld a,b			;1333
	and 007h		;1334
	inc a			;1336
	ld c,(hl)			;1337
L_1338:
	rl c		;1338
	dec a			;133a
	jr nz,L_1338		;133b
	ld bc,00000h		;133d
	jr nc,L_1343		;1340
	inc c			;1342
L_1343:
	ld hl,01352h		;1343
	add hl,bc			;1346
	ld a,(0c0c5h)		;1347
	add a,a			;134a
	call L_0348		;134b
	call L_02F0		;134e
	ret			;1351

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1352..0x135c  (10 bytes)
DATA_1352:
	defb 05ah,063h,06dh,06eh,069h,06ah,06bh,06ch,06fh,070h	; 1352  Zcmnijklop

; ======================================================================
; CODIGO 0x135c..0x144c  (240 bytes)
; ======================================================================


L_135C:
	ld a,(0c94eh)		;135c
	or a			;135f
	ret z			;1360
	ld a,(0c0aeh)		;1361
	cp 0e2h		;1364
	ld b,000h		;1366
	jr nc,L_1372		;1368
	ld hl,0c0c4h		;136a
	inc (hl)			;136d
	ld a,(hl)			;136e
	and 001h		;136f
	ld b,a			;1371
L_1372:
	ld a,(0c94eh)		;1372
	dec a			;1375
	jr z,L_1381		;1376
	dec a			;1378
	jr z,L_13A2		;1379
	dec a			;137b
	jr z,L_13D0		;137c
	dec a			;137e
	jr z,L_13FE		;137f
L_1381:
	dec b			;1381
	jr z,L_1393		;1382
	ld hl,000d0h		;1384
	ld de,07850h		;1387
	ld bc,01010h		;138a
	ld a,002h		;138d
	call L_06FF		;138f
	ret			;1392
L_1393:
	ld hl,010d0h		;1393
	ld de,07850h		;1396
	ld bc,01010h		;1399
	ld a,002h		;139c
	call L_06FF		;139e
	ret			;13a1
L_13A2:
	dec b			;13a2
	jr z,L_13B4		;13a3
	call L_13C3		;13a5
	ld hl,020d0h		;13a8
	ld bc,01010h		;13ab
	ld a,002h		;13ae
	call L_06FF		;13b0
	ret			;13b3
L_13B4:
	call L_13C3		;13b4
	ld hl,030d0h		;13b7
	ld bc,01010h		;13ba
	ld a,002h		;13bd
	call L_06FF		;13bf
	ret			;13c2
L_13C3:
	ld de,(0c973h)		;13c3
	ld a,d			;13c7
	add a,010h		;13c8
	ld d,a			;13ca
	ld a,e			;13cb
	add a,030h		;13cc
	ld e,a			;13ce
	ret			;13cf
L_13D0:
	dec b			;13d0
	jr z,L_13E2		;13d1
	call L_13F1		;13d3
	ld hl,000e0h		;13d6
	ld bc,01010h		;13d9
	ld a,002h		;13dc
	call L_06FF		;13de
	ret			;13e1
L_13E2:
	call L_13F1		;13e2
	ld hl,010e0h		;13e5
	ld bc,01010h		;13e8
	ld a,002h		;13eb
	call L_06FF		;13ed
	ret			;13f0
L_13F1:
	ld de,(0c975h)		;13f1
	ld a,d			;13f5
	add a,018h		;13f6
	ld d,a			;13f8
	ld a,e			;13f9
	add a,018h		;13fa
	ld e,a			;13fc
	ret			;13fd
L_13FE:
	dec b			;13fe
	jr z,L_1410		;13ff
	call L_141F		;1401
	ld hl,020e0h		;1404
	ld bc,01010h		;1407
	ld a,002h		;140a
	call L_06FF		;140c
	ret			;140f
L_1410:
	call L_141F		;1410
	ld hl,030e0h		;1413
	ld bc,01010h		;1416
	ld a,002h		;1419
	call L_06FF		;141b
	ret			;141e
L_141F:
	ld de,(0c977h)		;141f
	ld a,d			;1423
	add a,020h		;1424
	ld d,a			;1426
	ld a,e			;1427
	add a,018h		;1428
	ld e,a			;142a
	ret			;142b
L_142C:
	push hl			;142c
	push de			;142d
	push bc			;142e
	ld a,000h		;142f
	ld d,a			;1431
	ld a,e			;1432
	rlca			;1433
	rlca			;1434
	rlca			;1435
	rlca			;1436
	or e			;1437
	call L_06C3		;1438
	pop de			;143b
	pop bc			;143c
	pop hl			;143d
	ld c,b			;143e
	ld a,000h		;143f
	jp L_0644		;1441
L_1444:
	push af			;1444
	ld a,h			;1445
	ld (0c044h),a		;1446
	pop af			;1449
	jr $+9		;144a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x144c..0x1453  (7 bytes)
DATA_144C:
	defb 0f5h,03eh,001h,032h,044h,0c0h,0f1h	; 144c

; ======================================================================
; CODIGO 0x1453..0x149e  (75 bytes)
; ======================================================================


L_1453:
	push bc			;1453
	push de			;1454
	push hl			;1455
	call L_146C		;1456
	ld a,b			;1459
	ld (0faf6h),a		;145a
	ld a,c			;145d
	exx			;145e
	ld c,a			;145f
	exx			;1460
	ld a,(0c044h)		;1461
	ld c,a			;1464
	call L_152F		;1465
	pop hl			;1468
	pop de			;1469
	pop bc			;146a
	ret			;146b
L_146C:
	push bc			;146c
	ld b,a			;146d
	ld a,(0c986h)		;146e
	or a			;1471
	ld a,b			;1472
	push af			;1473
	call z,L_147D		;1474
	pop af			;1477
	call nz,L_1488		;1478
	pop bc			;147b
	ret			;147c
L_147D:
	ld bc,07000h		;147d
L_1480:
	ld l,a			;1480
	ld h,000h		;1481
	add hl,hl			;1483
	add hl,hl			;1484
	add hl,hl			;1485
	add hl,bc			;1486
	ret			;1487
L_1488:
	cp 05ah		;1488
	jr c,L_147D		;148a
	cp 0fbh		;148c
	jr z,L_149A		;148e
	cp 074h		;1490
	jr nc,L_147D		;1492
L_1494:
	ld bc,(0c987h)		;1494
	jr L_1480		;1498
L_149A:
	ld a,074h		;149a
	jr L_1494		;149c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x149e..0x14ab  (13 bytes)
DATA_149E:
	defb 0e5h,0c5h,0cdh,0b8h,014h,0c1h,0e1h,018h,000h,03eh,001h,018h,00eh	; 149e  .........>...

; ======================================================================
; CODIGO 0x14ab..0x14bf  (20 bytes)
; ======================================================================


L_14AB:
	ld bc,00100h		;14ab
	jr L_14B8		;14ae
L_14B0:
	ld bc,00200h		;14b0
	jr L_14B8		;14b3
L_14B5:
	ld bc,00300h		;14b5
L_14B8:
	xor a			;14b8
	call L_14CF		;14b9
	xor a			;14bc
	jr $+49		;14bd

; ----------------------------------------------------------------------
; DATOS sin identificar  0x14bf..0x14cf  (16 bytes)
DATA_14BF:
	defb 001h,002h,001h,018h,003h,001h,00fh,001h,0afh,0cdh,0cfh,014h,03eh,001h,018h,01fh	; 14bf  ............>...

; ======================================================================
; CODIGO 0x14cf..0x14db  (12 bytes)
; ======================================================================


L_14CF:
	ld (0c045h),a		;14cf
	ld a,c			;14d2
	ld (0c046h),a		;14d3
	ld a,b			;14d6
	ld (0c047h),a		;14d7
	ret			;14da

; ----------------------------------------------------------------------
; DATOS sin identificar  0x14db..0x14ee  (19 bytes)
DATA_14DB:
	defb 00eh,000h,018h,002h,00eh,001h,0afh,032h,045h,0c0h,079h,032h,046h,0c0h,00eh,000h	; 14db  .......2E.y2F...
	defb 0afh,018h,002h	; 14eb

; ======================================================================
; CODIGO 0x14ee..0x1591  (163 bytes)
; ======================================================================


L_14EE:
	ld c,0ffh		;14ee
	or a			;14f0
	jr nz,L_14F7		;14f1
L_14F3:
	ld d,(hl)			;14f3
	inc hl			;14f4
	ld e,(hl)			;14f5
	inc hl			;14f6
L_14F7:
	ld a,(hl)			;14f7
	inc hl			;14f8
	inc a			;14f9
	ret z			;14fa
	dec a			;14fb
	jr z,L_14F3		;14fc
	inc c			;14fe
	dec c			;14ff
	jr nz,L_1504		;1500
	ld a,0feh		;1502
L_1504:
	call L_1515		;1504
	sub 0fch		;1507
	cp 002h		;1509
	ld a,008h		;150b
	jr nc,L_1511		;150d
	ld a,004h		;150f
L_1511:
	add a,d			;1511
	ld d,a			;1512
	jr L_14F7		;1513
L_1515:
	push af			;1515
	push bc			;1516
	push de			;1517
	push hl			;1518
	push af			;1519
	ld a,(0c045h)		;151a
	ld b,a			;151d
	ld a,(0c046h)		;151e
	ld c,a			;1521
	ld a,(0c047h)		;1522
	ld h,a			;1525
	pop af			;1526
	call L_1444		;1527
	pop hl			;152a
	pop de			;152b
	pop bc			;152c
	pop af			;152d
	ret			;152e
L_152F:
	exx			;152f
	push bc			;1530
	exx			;1531
	push bc			;1532
	push de			;1533
	push hl			;1534
	push de			;1535
	call L_1552		;1536
	pop de			;1539
	ld b,d			;153a
	ld d,e			;153b
	ld e,b			;153c
	srl d		;153d
	rr e		;153f
	ld hl,0cc90h		;1541
	call L_157C		;1544
	pop hl			;1547
	ld bc,00008h		;1548
	add hl,bc			;154b
	pop de			;154c
	pop bc			;154d
	exx			;154e
	pop bc			;154f
	exx			;1550
	ret			;1551
L_1552:
	ld b,008h		;1552
	ld de,0cc90h		;1554
L_1557:
	push bc			;1557
	push hl			;1558
	ex de,hl			;1559
	ld a,(de)			;155a
	ld d,a			;155b
	ld b,004h		;155c
L_155E:
	ld a,c			;155e
	rl d		;155f
	jr c,L_1566		;1561
	exx			;1563
	ld a,c			;1564
	exx			;1565
L_1566:
	rld		;1566
	ld a,c			;1568
	rl d		;1569
	jr c,L_1570		;156b
	exx			;156d
	ld a,c			;156e
	exx			;156f
L_1570:
	rld		;1570
	inc hl			;1572
	djnz L_155E		;1573
	ex de,hl			;1575
	pop hl			;1576
	inc hl			;1577
	pop bc			;1578
	djnz L_1557		;1579
	ret			;157b
L_157C:
	push de			;157c
	ld b,008h		;157d
L_157F:
	push bc			;157f
	ld bc,00004h		;1580
	call L_03E1		;1583
	ex de,hl			;1586
	ld bc,00080h		;1587
	add hl,bc			;158a
	ex de,hl			;158b
	pop bc			;158c
	djnz L_157F		;158d
	pop de			;158f
	ret			;1590

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1591..0x160b  (122 bytes)
DATA_1591:
	defb 022h,05ah,0c9h,0edh,053h,05ch,0c9h,03eh,080h,032h,05eh,0c9h,0c9h,03ah,05ch,0c9h	; 1591  "Z..S\.>.2^..:\.
	defb 047h,03ah,05fh,0c9h,067h,03ah,05ah,0c9h,06fh,03ah,060h,0c9h,0c6h,009h,032h,060h	; 15a1  G:_.g:Z.o:`...2`
	defb 0c9h,084h,0c6h,01fh,0e6h,07fh,067h,0e5h,0c6h,000h,067h,0c5h,05dh,054h,001h,001h	; 15b1  ......g...g.]T..
	defb 001h,03eh,048h,0e5h,0cdh,0f0h,015h,0dch,043h,007h,0e1h,07ch,0c6h,080h,067h,05dh	; 15c1  .>H.....C..|..g]
	defb 054h,001h,001h,001h,03eh,048h,0cdh,0f0h,015h,0dch,043h,007h,0c1h,0e1h,02ch,010h	; 15d1  T...>H....C...,.
	defb 0c8h,021h,05fh,0c9h,07eh,0c6h,017h,0e6h,07fh,077h,021h,05eh,0c9h,035h,0c9h,0f5h	; 15e1  .!_.~....w!^.5..
	defb 0e5h,03ah,05dh,0c9h,0b7h,028h,00fh,07ch,021h,05bh,0c9h,096h,021h,05dh,0c9h,0beh	; 15f1  .:]..(.|![..!]..
	defb 038h,004h,0e1h,0f1h,0b7h,0c9h,0e1h,0f1h,037h,0c9h	; 1601  8.......7.

; ======================================================================
; CODIGO 0x160b..0x165b  (80 bytes)
; ======================================================================


L_160B:
	ld a,003h		;160b
	ld (0faf6h),a		;160d
	ld hl,0165bh		;1610
	ld de,0fa80h		;1613
	ld bc,00580h		;1616
	call L_03E1		;1619
	ret			;161c
L_161D:
	ld de,07000h		;161d
	ld bc,00280h		;1620
	ldir		;1623
L_1625:
	ld hl,0165bh		;1625
	ld de,07280h		;1628
	ld bc,00580h		;162b
	ldir		;162e
	ret			;1630
L_1631:
	ld a,003h		;1631
	ld (0faf6h),a		;1633
	ld bc,0b02fh		;1636
	ld de,080d0h		;1639
	ld hl,0165bh		;163c
	call L_052E		;163f
	ld bc,0b021h		;1642
	ld de,080a0h		;1645
	ld hl,0165bh		;1648
	call L_052E		;164b
	ld bc,0b001h		;164e
	ld de,08070h		;1651
	ld hl,0165bh		;1654
	call L_052E		;1657
	ret			;165a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x165b..0x2000  (2469 bytes)
DATA_165B:
	defb 000h,01ch,036h,063h,063h,063h,036h,01ch,000h,00ch,01ch,01ch,00ch,00ch,00ch,00ch	; 165b  ..6ccc6.........
	defb 000h,03eh,063h,003h,01eh,030h,060h,07fh,000h,03eh,063h,003h,01eh,003h,063h,03eh	; 166b  .>c..0`..>c...c>
	defb 000h,00eh,01eh,036h,066h,07fh,006h,006h,000h,07fh,060h,07eh,003h,003h,063h,03eh	; 167b  ...6f.....`~..c>
	defb 000h,01eh,030h,060h,07eh,063h,063h,03eh,000h,07fh,043h,046h,00ch,018h,018h,018h	; 168b  ..0`~cc>..CF....
	defb 000h,03ch,062h,072h,03ch,04fh,043h,03eh,000h,03eh,063h,063h,03fh,003h,006h,03ch	; 169b  .<br<OC>.>cc?..<
	defb 000h,01ch,036h,063h,063h,07fh,063h,063h,000h,07eh,063h,063h,07eh,063h,063h,07eh	; 16ab  ..6cc.cc.~cc~cc~
	defb 000h,01eh,033h,060h,060h,060h,033h,01eh,000h,07ch,066h,063h,063h,063h,066h,07ch	; 16bb  ..3```3..|fcccf|
	defb 000h,03fh,030h,030h,03eh,030h,030h,03fh,000h,03fh,030h,030h,03eh,030h,030h,030h	; 16cb  .?00>00?.?00>000
	defb 000h,01fh,030h,060h,067h,063h,033h,01fh,000h,063h,063h,063h,07fh,063h,063h,063h	; 16db  ..0`gc3..ccc.ccc
	defb 000h,03ch,018h,018h,018h,018h,018h,03ch,000h,007h,007h,007h,007h,007h,047h,03eh	; 16eb  .<.....<......G>
	defb 000h,063h,066h,06ch,078h,07ch,06eh,067h,000h,030h,030h,030h,030h,030h,030h,03fh	; 16fb  .cflx|ng.000000?
	defb 000h,063h,077h,07fh,06bh,063h,063h,063h,000h,063h,073h,07bh,06fh,067h,063h,063h	; 170b  .cw.kccc.cs{ogcc
	defb 000h,03eh,063h,063h,063h,063h,063h,03eh,000h,07eh,063h,063h,063h,07eh,060h,060h	; 171b  .>ccccc>.~ccc~``
	defb 000h,03eh,063h,063h,063h,06fh,066h,03dh,000h,07eh,063h,063h,066h,07ch,06eh,067h	; 172b  .>cccof=.~ccf|ng
	defb 000h,03eh,063h,060h,03eh,003h,063h,03eh,000h,07eh,018h,018h,018h,018h,018h,018h	; 173b  .>c`>.c>.~......
	defb 000h,063h,063h,063h,063h,063h,063h,03eh,000h,063h,063h,063h,063h,036h,01ch,008h	; 174b  .cccccc>.cccc6..
	defb 000h,06bh,06bh,07fh,07fh,036h,036h,036h,000h,063h,077h,03eh,01ch,03eh,077h,063h	; 175b  .kk..666.cw>.>wc
	defb 000h,033h,033h,033h,01eh,00ch,00ch,00ch,000h,07fh,007h,00eh,01ch,038h,070h,07fh	; 176b  .333.........8p.
	defb 010h,03eh,010h,01eh,033h,055h,059h,02ah,000h,000h,042h,041h,041h,041h,050h,020h	; 177b  .>..3UY*..BAAAP
	defb 000h,03ch,000h,07ch,002h,002h,004h,018h,000h,008h,03eh,004h,008h,014h,024h,043h	; 178b  .<.|......>...$C
	defb 000h,010h,03ah,011h,03ch,052h,052h,024h,000h,020h,024h,07ah,029h,029h,028h,050h	; 179b  ..:.<RR$. $z))(P
	defb 000h,010h,07eh,008h,07eh,004h,040h,03ch,000h,004h,008h,010h,020h,010h,008h,004h	; 17ab  ..~.~.@<.... ...
	defb 000h,044h,05eh,044h,044h,044h,044h,028h,000h,03ch,002h,004h,000h,000h,020h,01eh	; 17bb  .D^DDDD(.<.... .
	defb 000h,010h,07eh,008h,03ch,046h,040h,038h,000h,020h,020h,020h,021h,021h,022h,01ch	; 17cb  ..~.<F@8.   !!".
	defb 000h,004h,07eh,004h,01ch,01ch,004h,018h,000h,024h,024h,07fh,024h,024h,020h,01eh	; 17db  ..~......$$.$$ .
	defb 000h,012h,014h,07fh,008h,010h,010h,00ch,000h,020h,070h,027h,020h,020h,028h,047h	; 17eb  ......... p'  (G
	defb 000h,008h,07eh,010h,03ch,062h,002h,01ch,000h,000h,01eh,061h,001h,001h,002h,00ch	; 17fb  ..~.<b.....a....
	defb 000h,07fh,004h,008h,010h,010h,010h,00eh,000h,020h,026h,018h,020h,040h,040h,03eh	; 180b  ......... &. @@>
	defb 000h,022h,071h,024h,024h,04ch,016h,00ch,000h,040h,04fh,040h,040h,040h,048h,027h	; 181b  ."q$$L...@O@@@H'
	defb 000h,024h,02eh,035h,059h,059h,056h,025h,000h,020h,02eh,071h,021h,027h,069h,026h	; 182b  .$.5YYV%. .q!'i&
	defb 000h,01ch,02ah,049h,049h,049h,051h,022h,000h,044h,05eh,044h,044h,04ch,056h,02ch	; 183b  ..*IIIQ".D^DDLV,
	defb 000h,010h,074h,027h,044h,044h,044h,038h,000h,010h,00ch,004h,008h,045h,045h,018h	; 184b  ..t'DDD8.....EE.
	defb 000h,000h,010h,028h,044h,002h,001h,000h,000h,05eh,044h,05eh,044h,04ch,056h,02ch	; 185b  ...(D....^D^DLV,
	defb 000h,03eh,004h,03eh,004h,01ch,026h,018h,000h,030h,012h,012h,03eh,053h,052h,024h	; 186b  .>.>..&..0..>SR$
	defb 000h,010h,07ch,010h,073h,052h,061h,03eh,000h,022h,02eh,033h,055h,055h,059h,02ah	; 187b  ..|.sRa>.".3UUY*
	defb 000h,010h,078h,020h,078h,022h,022h,01ch,000h,024h,01fh,075h,011h,012h,008h,008h	; 188b  ..x x""..$.u....
	defb 000h,008h,05eh,055h,065h,045h,04eh,024h,000h,010h,00eh,008h,008h,038h,04ch,032h	; 189b  ..^UeEN$.....8L2
	defb 000h,008h,004h,010h,01eh,021h,001h,00eh,000h,022h,022h,022h,022h,002h,004h,018h	; 18ab  .....!...""""...
	defb 000h,03ch,008h,010h,03ch,042h,01ah,01ch,000h,020h,028h,074h,024h,024h,065h,022h	; 18bb  .<..<B... (t$$e"
	defb 000h,03ch,008h,010h,03ch,042h,002h,01ch,000h,020h,02eh,071h,021h,021h,061h,022h	; 18cb  .<..<B... .q!!a"
	defb 000h,008h,03eh,010h,03ah,00ch,030h,01eh,000h,008h,010h,020h,038h,024h,045h,042h	; 18db  ..>.:.0.... 8$EB
	defb 000h,000h,004h,01eh,008h,01eh,02bh,01dh,000h,000h,000h,000h,022h,021h,021h,010h	; 18eb  ......+....."!!.
	defb 000h,000h,00ch,000h,00ch,012h,002h,004h,000h,000h,010h,008h,03ch,008h,018h,024h	; 18fb  ............<..$
	defb 000h,000h,010h,03ah,011h,03ch,052h,024h,000h,000h,012h,014h,01eh,032h,008h,008h	; 190b  ...:.<R$.....2..
	defb 000h,000h,008h,05ch,02ah,02ah,00ch,010h,000h,000h,008h,00eh,008h,018h,02ch,012h	; 191b  ...\**........,.
	defb 000h,000h,000h,01ch,062h,002h,004h,008h,000h,07fh,001h,00ah,00ch,008h,010h,020h	; 192b  ....b..........
	defb 000h,003h,00ch,018h,068h,008h,008h,008h,000h,008h,07fh,041h,042h,002h,004h,018h	; 193b  ....h......AB...
	defb 000h,000h,07fh,008h,008h,008h,008h,07fh,000h,004h,07fh,00ch,00ch,014h,024h,04ch	; 194b  ..............$L
	defb 000h,008h,03fh,009h,009h,011h,011h,022h,000h,010h,07eh,008h,008h,03fh,004h,004h	; 195b  ..?...."..~..?..
	defb 000h,01fh,021h,041h,001h,002h,004h,018h,000h,020h,03fh,022h,042h,002h,004h,018h	; 196b  ..!A..... ?"B...
	defb 000h,000h,07fh,001h,001h,001h,001h,07fh,000h,022h,07fh,022h,022h,022h,004h,018h	; 197b  ........."."""..
	defb 000h,060h,010h,061h,011h,002h,00ch,070h,000h,07fh,001h,002h,004h,00ch,012h,061h	; 198b  .`.a...p.......a
	defb 000h,020h,07fh,021h,022h,022h,020h,01fh,000h,041h,021h,021h,011h,002h,004h,018h	; 199b  . .!"" ..A!!....
	defb 000h,01fh,011h,071h,009h,006h,004h,038h,000h,006h,078h,008h,07fh,008h,008h,070h	; 19ab  ...q...8..x....p
	defb 000h,051h,051h,051h,029h,002h,004h,038h,000h,03eh,000h,07fh,004h,004h,008h,030h	; 19bb  .QQQ)..8.>.....0
	defb 000h,020h,020h,038h,024h,022h,020h,020h,000h,004h,07fh,004h,004h,004h,008h,030h	; 19cb  .  8$"  .......0
	defb 000h,000h,03eh,000h,000h,000h,000h,07fh,000h,07fh,001h,011h,00ah,004h,01ah,061h	; 19db  ..>............a
	defb 000h,03eh,000h,07fh,002h,01ch,02ah,049h,000h,002h,002h,002h,002h,004h,008h,070h	; 19eb  .>....*I.......p
	defb 000h,024h,024h,022h,022h,022h,041h,041h,000h,040h,043h,07ch,040h,040h,040h,03fh	; 19fb  .$$"""AA.@C|@@@?
	defb 000h,07fh,001h,001h,001h,002h,004h,018h,000h,010h,028h,024h,044h,002h,001h,001h	; 1a0b  ..........($D...
	defb 000h,008h,07fh,008h,02ah,02ah,02ah,049h,000h,07fh,001h,001h,002h,014h,008h,004h	; 1a1b  ....***I........
	defb 000h,03ch,003h,038h,006h,000h,03ch,003h,000h,010h,010h,020h,022h,042h,041h,07fh	; 1a2b  .<.8..<.... "BA.
	defb 000h,002h,022h,012h,00ch,00ch,012h,060h,000h,07fh,010h,010h,07fh,010h,010h,00fh	; 1a3b  .."....`........
	defb 000h,020h,07fh,021h,022h,014h,010h,010h,000h,000h,07ch,004h,004h,004h,004h,07fh	; 1a4b  . .!".....|.....
	defb 000h,000h,07fh,001h,07fh,001h,001h,07fh,000h,07fh,000h,07fh,001h,002h,004h,018h	; 1a5b  ................
	defb 000h,021h,021h,021h,021h,001h,002h,004h,000h,008h,028h,028h,029h,029h,04ah,04ch	; 1a6b  .!!!!.....(())JL
	defb 000h,040h,040h,040h,040h,042h,04ch,070h,000h,000h,07fh,041h,041h,041h,041h,07fh	; 1a7b  .@@@@BLp...AAAA.
	defb 000h,07fh,041h,041h,001h,002h,004h,018h,000h,07fh,001h,07fh,001h,002h,004h,038h	; 1a8b  ..AA...........8
	defb 000h,060h,011h,001h,001h,002h,004h,078h,000h,000h,000h,01eh,002h,00ch,008h,010h	; 1a9b  .`.....x........
	defb 000h,000h,000h,002h,00ch,038h,008h,008h,000h,000h,000h,008h,03eh,022h,002h,00ch	; 1aab  .....8......>"..
	defb 000h,000h,000h,000h,03eh,008h,008h,03eh,000h,000h,000h,004h,03eh,00ch,014h,024h	; 1abb  ....>..>....>..$
	defb 000h,000h,000h,010h,07eh,012h,014h,010h,000h,000h,000h,000h,038h,008h,008h,07eh	; 1acb  ....~.......8..~
	defb 000h,000h,000h,03eh,002h,03eh,002h,03eh,000h,000h,000h,02ah,02ah,002h,004h,018h	; 1adb  ...>.>.>...**...
	defb 000h,014h,03fh,054h,03eh,015h,07eh,014h,000h,071h,052h,074h,008h,017h,025h,047h	; 1aeb  ..?T>.~..qRt..%G
	defb 000h,024h,07eh,024h,024h,07eh,024h,000h,000h,038h,04ch,04ch,018h,010h,000h,010h	; 1afb  .$~$$~$..8LL....
	defb 000h,018h,018h,018h,010h,010h,000h,010h,000h,000h,000h,000h,018h,018h,000h,000h	; 1b0b  ................
	defb 000h,000h,008h,008h,000h,008h,008h,000h,000h,004h,008h,010h,020h,010h,008h,004h	; 1b1b  ............ ...
	defb 000h,020h,010h,008h,004h,008h,010h,020h,000h,000h,008h,008h,03eh,008h,008h,000h	; 1b2b  . ..... ....>...
	defb 000h,000h,000h,000h,03eh,000h,000h,000h,000h,000h,022h,014h,008h,014h,022h,000h	; 1b3b  ....>....."...".
	defb 000h,000h,018h,000h,07eh,000h,018h,000h,000h,000h,000h,03eh,000h,03eh,000h,000h	; 1b4b  ....~......>.>..
	defb 000h,03ch,020h,020h,020h,020h,000h,000h,000h,000h,000h,004h,004h,004h,004h,03ch	; 1b5b  .<    .........<
	defb 000h,07ch,044h,05ch,050h,070h,000h,000h,000h,000h,000h,00eh,00ah,03ah,022h,03eh	; 1b6b  .|D\Pp.......:">
	defb 000h,000h,01ch,023h,042h,014h,008h,004h,000h,001h,002h,004h,008h,010h,020h,040h	; 1b7b  ...#B......... @
	defb 000h,07fh,03eh,03eh,01ch,01ch,008h,008h,000h,008h,008h,01ch,01ch,03eh,03eh,07fh	; 1b8b  ..>>.........>>.
	defb 000h,040h,070h,07ch,07fh,07ch,070h,040h,000h,002h,00eh,03eh,07eh,03eh,00eh,002h	; 1b9b  .@p|.|p@...>~>..
	defb 000h,000h,000h,000h,000h,030h,010h,020h,000h,000h,000h,000h,000h,000h,030h,030h	; 1bab  .....0. ......00
	defb 000h,0a0h,050h,000h,000h,000h,000h,000h,000h,070h,050h,070h,000h,000h,000h,000h	; 1bbb  ..P......pPp....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1bcb  ................
	defb 0ddh,022h,066h,0c9h,022h,068h,0c9h,0edh,053h,06ah,0c9h,0edh,043h,06ch,0c9h,0fdh	; 1bdb  ."f."h..Sj..Cl..
	defb 022h,06eh,0c9h,032h,070h,0c9h,03ah,06eh,0c9h,032h,072h,0c9h,03eh,001h,032h,071h	; 1beb  "n.2p.:n.2r.>.2q
	defb 0c9h,0c9h,03ah,071h,0c9h,0b7h,0c8h,021h,072h,0c9h,07eh,0b7h,028h,014h,035h,0c0h	; 1bfb  ..:q...!r.~.(.5.
	defb 03ah,06eh,0c9h,077h,03ah,070h,0c9h,03dh,0cah,088h,01ch,03dh,0cah,0d1h,01ch,0c3h	; 1c0b  :n.w:p.=...=....
	defb 030h,01ch,0cdh,00fh,01ch,03ah,071h,0c9h,0b7h,0c8h,001h,000h,003h,00bh,079h,0b0h	; 1c1b  0....:q.......y.
	defb 020h,0fbh,0c3h,01dh,01ch,021h,069h,0c9h,07eh,0c6h,002h,077h,03ah,071h,0c9h,0feh	; 1c2b   ....!i.~..w:q..
	defb 002h,028h,026h,07eh,0feh,002h,028h,01ch,02ah,066h,0c9h,0edh,05bh,068h,0c9h,0edh	; 1c3b  .(&~..(.*f..[h..
	defb 04bh,06ch,0c9h,078h,082h,047h,07ch,092h,067h,016h,000h,03ah,06fh,0c9h,0cdh,0ffh	; 1c4b  Kl.x.G|.g..:o...
	defb 006h,0c3h,07bh,01ch,03eh,002h,032h,071h,0c9h,02ah,066h,0c9h,025h,025h,0edh,05bh	; 1c5b  ..{.>.2q.*f.%%.[
	defb 068h,0c9h,015h,015h,0edh,04bh,06ch,0c9h,004h,004h,03ah,06fh,0c9h,0cdh,0ffh,006h	; 1c6b  h....Kl...:o....
	defb 03ah,069h,0c9h,021h,06bh,0c9h,0beh,0c0h,0afh,032h,071h,0c9h,0c9h,021h,069h,0c9h	; 1c7b  :i.!k....2q..!i.
	defb 07eh,0d6h,002h,077h,03ah,071h,0c9h,0feh,002h,028h,025h,03ah,06dh,0c9h,086h,0feh	; 1c8b  ~..w:q...(%:m...
	defb 0feh,028h,018h,02ah,066h,0c9h,0edh,05bh,068h,0c9h,0edh,04bh,06ch,0c9h,078h,0edh	; 1c9b  .(.*f..[h..Kl.x.
	defb 044h,047h,03ah,06fh,0c9h,0cdh,0ffh,006h,0c3h,07bh,01ch,03eh,002h,032h,071h,0c9h	; 1cab  DG:o.....{.>.2q.
	defb 02ah,066h,0c9h,0edh,05bh,068h,0c9h,0edh,04bh,06ch,0c9h,004h,004h,03ah,06fh,0c9h	; 1cbb  *f..[h..Kl...:o.
	defb 0cdh,0ffh,006h,0c3h,07bh,01ch,021h,068h,0c9h,07eh,0c6h,002h,077h,03ah,071h,0c9h	; 1ccb  ....{.!h.~..w:q.
	defb 0feh,002h,028h,026h,07eh,0feh,002h,028h,01ch,02ah,066h,0c9h,0edh,05bh,068h,0c9h	; 1cdb  ..(&~..(.*f..[h.
	defb 0edh,04bh,06ch,0c9h,079h,083h,04fh,07dh,093h,06fh,01eh,000h,03ah,06fh,0c9h,0cdh	; 1ceb  .Kl.y.O}.o..:o..
	defb 0ffh,006h,0c3h,01ch,01dh,03eh,002h,032h,071h,0c9h,02ah,066h,0c9h,02dh,02dh,0edh	; 1cfb  .....>.2q.*f.--.
	defb 05bh,068h,0c9h,01dh,01dh,0edh,04bh,06ch,0c9h,00ch,00ch,03ah,06fh,0c9h,0cdh,0ffh	; 1d0b  [h....Kl...:o...
	defb 006h,03ah,068h,0c9h,021h,06ah,0c9h,0beh,0c0h,0c3h,083h,01ch,000h,000h,000h,000h	; 1d1b  .:h.!j..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d2b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d3b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d4b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d5b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d6b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d7b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d8b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d9b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1dab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1dbb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1dcb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ddb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1deb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1dfb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e0b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e1b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e2b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e3b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e4b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e5b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e6b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e7b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e8b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e9b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1eab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ebb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ecb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1edb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1eeb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1efb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f0b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f1b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f2b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f3b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f4b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f5b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f6b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f7b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f8b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f9b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fbb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fcb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fdb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1feb  ................
	defb 000h,000h,000h,000h,000h	; 1ffb
