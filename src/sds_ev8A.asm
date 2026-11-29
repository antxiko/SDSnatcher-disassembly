; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - ev8A (se ejecuta en 0x6000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ======================================================================
; CODIGO 0x6000..0x60e1  (225 bytes)
; ======================================================================


L_6000:
	ei			;6000
	jp L_6008		;6001
L_6004:
	ei			;6004
	jp L_600A		;6005
L_6008:
	ei			;6008
	ret			;6009
L_600A:
	ei			;600a
	call L_64DA		;600b
	xor a			;600e
	ld hl,0c170h		;600f
	ld de,0c171h		;6012
	ld bc,00007h		;6015
	ldir		;6018
	ld a,(0c028h)		;601a   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld (0c160h),a		;601d   ; 0xC160 pagina_cifras = A (la pagina donde se escriben las cifras)
	call 032aah		;6020   ; -> motor L_32AA
	ld hl,00058h		;6023   ; HL = el sitio (x, y) (rellena)
	ld bc,00020h		;6026   ; BC = ancho x alto (rellena)
	ld a,022h		;6029   ; A = el byte de color (dos puntos) (rellena)
	ld d,003h		;602b   ; D = la pagina (rellena)
	call 00ed0h		;602d   ; -> motor rellena
	call 020d7h		;6030   ; -> motor L_20D7
L_6033:
	call 01d17h		;6033   ; -> motor L_1D17
	call 00dc2h		;6036   ; -> motor L_0DC2
	ld hl,060e1h		;6039
	call 037d6h		;603c   ; -> motor L_37D6
	ld hl,060f6h		;603f
	ld bc,00502h		;6042
	call 037d9h		;6045   ; -> motor L_37D9
	ld hl,06109h		;6048
	ld de,040bch		;604b
	ld b,003h		;604e
	ld c,080h		;6050
	call L_64E8		;6052
	ld a,(0c800h)		;6055
	cp 002h		;6058
	jp nc,L_60D4		;605a
	ld hl,0612ah		;605d
	or a			;6060
	jr z,L_6066		;6061
	ld hl,0613ch		;6063
L_6066:
	call 0804bh		;6066   ; -> partida L_804B
	call L_61D1		;6069
	xor a			;606c
	ld (0c170h),a		;606d
	ld (0c171h),a		;6070
	ld (0c0c9h),a		;6073
	call L_638C		;6076
	ld a,(0c800h)		;6079
	and 001h		;607c
	ld hl,06151h		;607e
	jr z,L_608B		;6081
	ld hl,06185h		;6083
	ld a,00ch		;6086
	ld (0c0c9h),a		;6088
L_608B:
	ld (0c174h),hl		;608b
	call L_62F7		;608e
	call L_6297		;6091
	call L_65B8		;6094
L_6097:
	call L_62ED		;6097
	call L_6297		;609a
	call 0804eh		;609d   ; -> partida L_804E
	jr nc,L_6097		;60a0
	dec b			;60a2
	jr z,L_60B0		;60a3
	dec b			;60a5
	jr z,L_60CB		;60a6
	call L_638C		;60a8
	call L_65B8		;60ab
	jr L_6097		;60ae
L_60B0:
	ld a,(0c170h)		;60b0
	ld b,a			;60b3
	ld a,(0c811h)		;60b4
	cp b			;60b7
	jr z,L_60CB		;60b8
	call L_63D5		;60ba
	call L_6431		;60bd
	call L_62F7		;60c0
	call L_6297		;60c3
	call L_65B8		;60c6
	jr L_6097		;60c9
L_60CB:
	call 01d17h		;60cb   ; -> motor L_1D17
	call L_61B1		;60ce
	jp L_6033		;60d1
L_60D4:
	call L_61B1		;60d4
	call 032d2h		;60d7   ; -> motor bloques_borra
	call 020ddh		;60da   ; -> motor L_20DD
	call 005bdh		;60dd   ; -> motor espera_cuadro_m
	ret			;60e0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x60e1..0x61b1  (208 bytes)
DATA_60E1:
	defb 038h,0a8h,0ech,0feh,070h,05eh,05ah,069h,068h,067h,0feh,06ch,06dh,068h,05ch,064h	; 60e1  8...p^Zihg.lmh\d
	defb 05eh,06bh,0feh,0ech,0ffh,040h,0b2h,05eh,06ah,06eh,062h,069h,066h,05eh,067h,06dh	; 60f1  ^k...@.^jnbif^gm
	defb 0feh,06ch,05eh,065h,05eh,05ch,06dh,0ffh,011h,061h,018h,061h,022h,061h,028h,061h	; 6101  .l^e^\m..a.a"a(a
	defb 040h,0bch,060h,06eh,067h,0feh,0ffh,068h,0bch,068h,069h,06dh,062h,068h,067h,0feh	; 6111  @.`ng..h.himbhg.
	defb 0ffh,0a8h,0bch,05eh,067h,05dh,0ffh,0ffh,0ffh,010h,028h,080h,0b0h,06ch,018h,0ech	; 6121  ...^g]....(..l..
	defb 060h,06eh,067h,0ech,000h,030h,07ch,05eh,067h,05dh,0ffh,018h,040h,06ch,080h,060h	; 6131  `ng..0|^g]..@l.`
	defb 020h,0ech,068h,069h,06dh,062h,068h,067h,0ech,000h,070h,070h,05eh,067h,05dh,0ffh	; 6141   .himbhg..pp^g].
	defb 00ch,003h,002h,001h,00ah,004h,000h,002h,00bh,005h,001h,000h,000h,006h,005h,004h	; 6151  ................
	defb 001h,007h,003h,005h,002h,008h,004h,003h,003h,009h,008h,007h,004h,00ah,006h,008h	; 6161  ................
	defb 005h,00bh,007h,006h,006h,00ch,00bh,00ah,007h,001h,009h,00bh,008h,002h,00ah,009h	; 6171  ................
	defb 009h,000h,00ch,00ch,009h,003h,002h,001h,00ah,004h,000h,002h,008h,005h,001h,000h	; 6181  ................
	defb 000h,006h,005h,004h,001h,007h,003h,005h,002h,008h,004h,003h,003h,009h,008h,007h	; 6191  ................
	defb 004h,00ah,006h,008h,005h,002h,007h,006h,006h,000h,00ah,00ah,007h,001h,009h,009h	; 61a1  ................

; ======================================================================
; CODIGO 0x61b1..0x62e1  (304 bytes)
; ======================================================================


L_61B1:
	ld a,(0c028h)		;61b1   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 001h		;61b4
	push af			;61b6
	add a,a			;61b7
	add a,a			;61b8
	ld b,a			;61b9
	pop af			;61ba
	xor 001h		;61bb
	or b			;61bd   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	ld hl,00808h		;61be   ; HL = desde (x, y) (copia_hmmm)
	ld de,00808h		;61c1   ; DE = a (x, y) (copia_hmmm)
	ld bc,0f090h		;61c4   ; BC = ancho x alto (copia_hmmm)
	call 00f0ch		;61c7   ; -> motor copia_hmmm_nucleo
	call 00dc2h		;61ca   ; -> motor L_0DC2
	call 005bdh		;61cd   ; -> motor espera_cuadro_m
	ret			;61d0
L_61D1:
	ld b,00ch		;61d1
	ld de,064aah		;61d3
	ld a,(0c800h)		;61d6
	and 001h		;61d9
	jr z,L_61E2		;61db
	ld b,00ah		;61dd
	ld de,064c4h		;61df
L_61E2:
	ld a,b			;61e2
	ld (0c811h),a		;61e3
	ld (0c808h),de		;61e6
	ld c,b			;61ea
L_61EB:
	push bc			;61eb
	ld a,c			;61ec
	sub b			;61ed
	ld (0c170h),a		;61ee
	call L_6263		;61f1
	call L_61FB		;61f4
	pop bc			;61f7
	djnz L_61EB		;61f8
	ret			;61fa
L_61FB:
	call 03531h		;61fb   ; -> motor entrada_c3a0
	ld a,(hl)			;61fe
	cp 002h		;61ff
	jr z,L_6206		;6201
	or a			;6203
	jr z,L_6241		;6204
L_6206:
	call L_6282		;6206
	ld a,(0c0c9h)		;6209
	call 0353bh		;620c   ; -> motor L_353B
	call L_6250		;620f
	push bc			;6212
	push de			;6213
	ld a,(0c0c9h)		;6214
	call 03531h		;6217   ; -> motor entrada_c3a0
	inc hl			;621a
	ld e,(hl)			;621b
	inc hl			;621c
	ld d,(hl)			;621d
	call 00b68h		;621e   ; -> motor hl_a_bcd
	ld a,e			;6221
	ld (0c80ah),a		;6222
	ld a,d			;6225
	ld (0c80bh),a		;6226
	pop de			;6229
	ex de,hl			;622a
	pop bc			;622b
	ld c,008h		;622c
	add hl,bc			;622e
	ex de,hl			;622f
	ld hl,0c80bh		;6230
	ld a,(0c0c9h)		;6233
	cp 00ch		;6236
	jr c,L_623E		;6238
	dec hl			;623a
	jp 02fcfh		;623b   ; -> motor L_2FCF
L_623E:
	jp 02fd4h		;623e   ; -> motor L_2FD4
L_6241:
	call L_6282		;6241
	ld hl,0d850h		;6244
	ld a,(0c0c9h)		;6247
	cp 00ch		;624a
	jr c,L_6250		;624c
	ld h,0f0h		;624e
L_6250:
	ld a,(0c028h)		;6250   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	add a,a			;6253
	add a,a			;6254
	add a,a			;6255
	add a,a			;6256
	and 030h		;6257
	or 0c8h		;6259   ; A = paginas y operacion logica (copia_lmmm)
	push bc			;625b
	push de			;625c
	call 00f92h		;625d   ; -> motor copia_lmmm_nucleo
	pop de			;6260
	pop bc			;6261
	ret			;6262
L_6263:
	ld a,(0c170h)		;6263
	call L_626D		;6266
	ld (0c0c9h),a		;6269
	ret			;626c
L_626D:
	push af			;626d
	ld hl,(0c808h)		;626e
	call 00a28h		;6271   ; -> motor palabra_a_de
	ld b,000h		;6274
	ld a,(0c800h)		;6276
	and 001h		;6279
	jr z,L_627F		;627b
	ld b,00ch		;627d
L_627F:
	pop af			;627f
	add a,b			;6280
	ret			;6281
L_6282:
	ld a,(0c170h)		;6282
L_6285:
	ld hl,(0c808h)		;6285
	call 00a28h		;6288   ; -> motor palabra_a_de
	ld bc,01810h		;628b
	ld a,(0c0c9h)		;628e
	cp 00ch		;6291
	ret c			;6293
	ld b,010h		;6294
	ret			;6296
L_6297:
	ld bc,00303h		;6297
	ld hl,0c14fh		;629a
	ld a,(0c800h)		;629d
	or a			;62a0
	jr z,L_62A6		;62a1
	ld hl,0c154h		;62a3
L_62A6:
	push bc			;62a6
	inc hl			;62a7
	ld a,(hl)			;62a8
	cp 0ffh		;62a9
	jr z,L_62B8		;62ab
	cp 00ch		;62ad
	jr c,L_62B3		;62af
	sub 00ch		;62b1
L_62B3:
	push hl			;62b3
	call L_62BC		;62b4
	pop hl			;62b7
L_62B8:
	pop bc			;62b8
	djnz L_62A6		;62b9
	ret			;62bb
L_62BC:
	push bc			;62bc
	call L_6285		;62bd
	pop bc			;62c0
	ld hl,062e1h		;62c1
	ld a,(0c800h)		;62c4
	or a			;62c7
	jr z,L_62CD		;62c8
	ld hl,062e7h		;62ca
L_62CD:
	ld a,c			;62cd
	sub b			;62ce   ; A = la entrada (palabra_de_tabla)
	call 00a10h		;62cf   ; -> motor palabra_de_tabla_m
	ld bc,01810h		;62d2
	ld a,(0c800h)		;62d5
	or a			;62d8
	jr z,L_62DD		;62d9
	ld b,010h		;62db
L_62DD:
	call L_6250		;62dd
	ret			;62e0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x62e1..0x62ed  (12 bytes)
DATA_62E1:
	defb 060h,088h,060h,0b0h,060h,0d8h,060h,0a0h,060h,0c8h,060h,0f0h	; 62e1  `.`.`.`.`.`.

; ======================================================================
; CODIGO 0x62ed..0x649a  (429 bytes)
; ======================================================================


L_62ED:
	ld hl,0c812h		;62ed
	inc (hl)			;62f0
	ld a,(hl)			;62f1
	ld b,a			;62f2
	and 0f0h		;62f3
	cp b			;62f5
	ret nz			;62f6
L_62F7:
	call L_6431		;62f7
	call L_637E		;62fa
	ld hl,0c812h		;62fd
	ld a,(hl)			;6300
	rra			;6301
	rra			;6302
	rra			;6303
	rra			;6304
	and 003h		;6305   ; A = la entrada (palabra_de_tabla)
	push af			;6307
	ld hl,0649ah		;6308   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;630b   ; -> motor palabra_de_tabla_m
	ld de,08860h		;630e
	ld b,003h		;6311
L_6313:
	push bc			;6313
	ld bc,01810h		;6314
	call L_6374		;6317
	ld a,d			;631a
	add a,028h		;631b
	ld d,a			;631d
	pop bc			;631e
	djnz L_6313		;631f
	pop af			;6321
	ld hl,064a2h		;6322   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6325   ; -> motor palabra_de_tabla_m
	ld de,0a060h		;6328
	ld b,003h		;632b
L_632D:
	push bc			;632d
	ld bc,01010h		;632e
	call L_6374		;6331
	ld a,d			;6334
	add a,028h		;6335
	ld d,a			;6337
	pop bc			;6338
	djnz L_632D		;6339
	ld hl,0c150h		;633b
	ld de,08860h		;633e
	ld c,000h		;6341
	call L_634E		;6343
	ld hl,0c155h		;6346
	ld de,0a060h		;6349
	ld c,001h		;634c
L_634E:
	ld b,003h		;634e
L_6350:
	push bc			;6350
	push de			;6351
	push hl			;6352
	ld a,(hl)			;6353
	cp 0ffh		;6354
	jr z,L_6369		;6356
	call 0353bh		;6358   ; -> motor L_353B
	ld a,c			;635b
	or a			;635c
	ld bc,01810h		;635d
	jr z,L_6364		;6360
	ld b,010h		;6362
L_6364:
	ld a,0f8h		;6364   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6366   ; -> motor copia_lmmm_nucleo
L_6369:
	pop hl			;6369
	inc hl			;636a
	pop de			;636b
	ld a,d			;636c
	add a,028h		;636d
	ld d,a			;636f
	pop bc			;6370
	djnz L_6350		;6371
	ret			;6373
L_6374:
	push hl			;6374
	push de			;6375
	ld a,038h		;6376   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6378   ; -> motor copia_lmmm_nucleo
	pop de			;637b
	pop hl			;637c
	ret			;637d
L_637E:
	ld hl,08860h		;637e   ; HL = el sitio (x, y) (rellena)
	ld bc,07810h		;6381   ; BC = ancho x alto (rellena)
	ld a,022h		;6384   ; A = el byte de color (dos puntos) (rellena)
	ld d,003h		;6386   ; D = la pagina (rellena)
	call 00ed0h		;6388   ; -> motor rellena
	ret			;638b
L_638C:
	call L_6263		;638c
	ld a,(0c171h)		;638f
	ld c,002h		;6392
	call L_63A3		;6394
	ld a,(0c170h)		;6397
	ld c,005h		;639a
	call L_63A3		;639c
	call 005bdh		;639f   ; -> motor espera_cuadro_m
	ret			;63a2
L_63A3:
	push af			;63a3
	call L_63CF		;63a4
	ld de,01a09h		;63a7
	jr z,L_63B7		;63aa
	ld a,(0c800h)		;63ac
	ld de,01810h		;63af
	or a			;63b2
	jr z,L_63B7		;63b3
	ld d,010h		;63b5
L_63B7:
	pop af			;63b7
	ld hl,(0c808h)		;63b8   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;63bb   ; -> motor palabra_de_tabla_m
	inc d			;63be
	inc d			;63bf
	inc e			;63c0
	inc e			;63c1
	dec h			;63c2
	dec l			;63c3
	push hl			;63c4
	push de			;63c5
	ld a,(0c028h)		;63c6   ; A = la pagina (marco)
	call 00ea2h		;63c9   ; -> motor marco_nucleo
	pop de			;63cc
	pop hl			;63cd
	ret			;63ce
L_63CF:
	ld b,a			;63cf
	ld a,(0c811h)		;63d0
	cp b			;63d3
	ret			;63d4
L_63D5:
	call L_6263		;63d5
	call 03531h		;63d8   ; -> motor entrada_c3a0
	ld a,(hl)			;63db
	or a			;63dc
	ret z			;63dd
	cp 001h		;63de
	jr z,L_63E8		;63e0
	cp 002h		;63e2
	jp z,L_646B		;63e4
	ret			;63e7
L_63E8:
	ld (hl),002h		;63e8
	call L_6410		;63ea
	ret c			;63ed
	ld (hl),0ffh		;63ee
	call L_6402		;63f0
	call L_6206		;63f3
	call L_638C		;63f6
	call L_6431		;63f9
	ld a,065h		;63fc
	call 00257h		;63fe   ; -> motor L_0257
	ret			;6401
L_6402:
	call L_6282		;6402
	ex de,hl			;6405
	ld a,(0c028h)		;6406   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld d,a			;6409   ; D = la pagina (rellena)
	ld a,022h		;640a   ; A = el byte de color (dos puntos) (rellena)
	call 00ed0h		;640c   ; -> motor rellena
	ret			;640f
L_6410:
	call L_6425		;6410
	ld a,(0c0c9h)		;6413
	ld b,003h		;6416
	cp 00ch		;6418
	jr c,L_641E		;641a
	ld b,003h		;641c
L_641E:
	inc hl			;641e
	cp (hl)			;641f
	ret z			;6420
	djnz L_641E		;6421
	scf			;6423
	ret			;6424
L_6425:
	ld hl,0c14fh		;6425
	ld a,(0c800h)		;6428
	or a			;642b
	ret z			;642c
	ld hl,0c154h		;642d
	ret			;6430
L_6431:
	ld b,004h		;6431
L_6433:
	push bc			;6433
	call L_6425		;6434
	inc hl			;6437
	push hl			;6438
	ld c,(hl)			;6439
	inc hl			;643a
	ld b,(hl)			;643b
	inc hl			;643c
	ld e,(hl)			;643d
	inc hl			;643e
	ld d,(hl)			;643f
	call L_644F		;6440
	pop hl			;6443
	ld (hl),c			;6444
	inc hl			;6445
	ld (hl),b			;6446
	inc hl			;6447
	ld (hl),e			;6448
	inc hl			;6449
	ld (hl),d			;644a
	pop bc			;644b
	djnz L_6433		;644c
	ret			;644e
L_644F:
	ld a,c			;644f
	cp b			;6450
	call nc,L_645F		;6451
	ld a,b			;6454
	cp e			;6455
	call nc,L_6463		;6456
	ld a,e			;6459
	cp d			;645a
	call nc,L_6467		;645b
	ret			;645e
L_645F:
	ld a,c			;645f
	ld c,b			;6460
	ld b,a			;6461
	ret			;6462
L_6463:
	ld a,b			;6463
	ld b,e			;6464
	ld e,a			;6465
	ret			;6466
L_6467:
	ld a,e			;6467
	ld e,d			;6468
	ld d,a			;6469
	ret			;646a
L_646B:
	call L_6425		;646b
	call L_6487		;646e
	ret c			;6471
	ld a,065h		;6472
	call 00257h		;6474   ; -> motor L_0257
	ld a,(0c0c9h)		;6477
	ld (hl),a			;647a
	call 03531h		;647b   ; -> motor entrada_c3a0
	ld (hl),001h		;647e
	call L_638C		;6480
	call L_6431		;6483
	ret			;6486
L_6487:
	ld b,003h		;6487
	ld a,(0c800h)		;6489
	or a			;648c
	jr z,L_6491		;648d
	ld b,003h		;648f
L_6491:
	inc hl			;6491
	ld a,(hl)			;6492
	cp 0ffh		;6493
	ret z			;6495
	djnz L_6491		;6496
	scf			;6498
	ret			;6499

; ----------------------------------------------------------------------
; DATOS sin identificar  0x649a..0x64da  (64 bytes)
DATA_649A:
	defb 0e0h,048h,0e0h,030h,0e0h,018h,0e0h,000h,0e0h,090h,0e0h,080h,0e0h,070h,0e0h,060h	; 649a  .H.0.........p.`
	defb 028h,030h,028h,068h,028h,0a0h,03ch,030h,03ch,068h,03ch,0a0h,050h,030h,050h,068h	; 64aa  (0(h(.<0<h<.P0Ph
	defb 050h,0a0h,064h,030h,064h,068h,064h,0a0h,07ch,030h,030h,048h,030h,070h,030h,098h	; 64ba  P.d0dhd.|00H0p0.
	defb 044h,048h,044h,070h,044h,098h,058h,048h,058h,070h,058h,098h,06ch,048h,070h,070h	; 64ca  DHDpD.XHXpX.lHpp

; ======================================================================
; CODIGO 0x64da..0x65d9  (255 bytes)
; ======================================================================


L_64DA:
	xor a			;64da
	ld hl,0c800h		;64db
	ld (hl),a			;64de
	ld de,0c801h		;64df
	ld bc,000ffh		;64e2
	ldir		;64e5
	ret			;64e7
L_64E8:
	ld (0c802h),hl		;64e8
	ld (0c804h),de		;64eb
	ld a,b			;64ef
	ld (0c806h),a		;64f0
	ld a,c			;64f3
	ld (0c807h),a		;64f4
	call L_64FE		;64f7
	call L_653F		;64fa
	ret			;64fd
L_64FE:
	ld hl,00050h		;64fe   ; HL = el sitio (x, y) (rellena)
	ld bc,00010h		;6501   ; BC = ancho x alto (rellena)
	ld a,022h		;6504   ; A = el byte de color (dos puntos) (rellena)
	ld d,003h		;6506   ; D = la pagina (rellena)
	call 00ed0h		;6508   ; -> motor rellena
	ld hl,0c8e0h		;650b   ; HL = desde (x, y) (copia_lmmm)
	ld de,0d850h		;650e   ; DE = a (x, y) (copia_lmmm)
	ld bc,02810h		;6511   ; BC = ancho x alto (copia_lmmm)
	ld a,038h		;6514   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6516   ; -> motor copia_lmmm_nucleo
	ld de,00050h		;6519
	ld a,(0c806h)		;651c
	ld b,a			;651f
	ld c,a			;6520
L_6521:
	push bc			;6521
	ld a,c			;6522
	sub b			;6523   ; A = la entrada (palabra_de_tabla)
	ld hl,(0c802h)		;6524   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6527   ; -> motor palabra_de_tabla_m
	inc hl			;652a
	inc hl			;652b
	ld a,003h		;652c
	ld bc,00f02h		;652e
	call 0381dh		;6531   ; -> motor L_381D
	ld a,d			;6534
	add a,008h		;6535
	ld d,a			;6537
	pop bc			;6538
	djnz L_6521		;6539
	call L_658A		;653b
	ret			;653e
L_653F:
	call 00b81h		;653f   ; -> motor lee_mandos_m
	ld hl,0c800h		;6542
	ld a,(0c01ah)		;6545   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	rra			;6548
	rra			;6549
	rra			;654a
	jr c,L_655B		;654b
	rra			;654d
	jr c,L_6566		;654e
	rra			;6550
	jr c,L_657C		;6551
	rra			;6553
	jr c,L_6583		;6554
	call 005bdh		;6556   ; -> motor espera_cuadro_m
	jr L_653F		;6559
L_655B:
	ld a,(hl)			;655b
	or a			;655c
	jr nz,L_6563		;655d
	ld a,(0c806h)		;655f
	ld (hl),a			;6562
L_6563:
	dec (hl)			;6563
	jr L_6572		;6564
L_6566:
	ld a,(0c806h)		;6566
	dec a			;6569
	ld b,a			;656a
	ld a,(hl)			;656b
	cp b			;656c
	jr c,L_6571		;656d
	ld (hl),0ffh		;656f
L_6571:
	inc (hl)			;6571
L_6572:
	ld a,064h		;6572
	call 00257h		;6574   ; -> motor L_0257
	call L_658A		;6577
	jr L_653F		;657a
L_657C:
	ld a,065h		;657c
	call 00257h		;657e   ; -> motor L_0257
	or a			;6581
	ret			;6582
L_6583:
	ld a,(0c806h)		;6583
	dec a			;6586
	ld (hl),a			;6587
	scf			;6588
	ret			;6589
L_658A:
	ld a,(0c807h)		;658a
	ld b,a			;658d
	ld c,008h		;658e
	ld hl,00050h		;6590
	ld de,(0c804h)		;6593   ; DE = a (x, y) (copia_lmmm)
	ld a,(0c028h)		;6597   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	add a,a			;659a
	add a,a			;659b
	add a,a			;659c
	add a,a			;659d
	and 030h		;659e
	or 0c0h		;65a0   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;65a2   ; -> motor copia_lmmm_nucleo
	call 00dc2h		;65a5   ; -> motor L_0DC2
	ld a,(0c800h)		;65a8   ; A = la entrada (palabra_de_tabla)
	ld hl,(0c802h)		;65ab   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;65ae   ; -> motor palabra_de_tabla_m
	ld bc,00102h		;65b1
	call 037d9h		;65b4   ; -> motor L_37D9
	ret			;65b7
L_65B8:
	call 01d17h		;65b8   ; -> motor L_1D17
	ld a,(0c0c9h)		;65bb
	ld b,a			;65be
	call 03531h		;65bf   ; -> motor entrada_c3a0
	ld a,(hl)			;65c2
	or a			;65c3
	ret z			;65c4
	ld a,(0c811h)		;65c5
	ld c,a			;65c8
	ld a,(0c170h)		;65c9
	cp c			;65cc
	ret nc			;65cd
	ld a,b			;65ce
	ld hl,0721eh		;65cf
	call 00a28h		;65d2   ; -> motor palabra_a_de
	call 01ab4h		;65d5   ; -> motor L_1AB4
	ret			;65d8

; ----------------------------------------------------------------------
; DATOS sin identificar  0x65d9..0x6800  (551 bytes)
DATA_65D9:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65d9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65e9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65f9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6609  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6619  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6629  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6639  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6649  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6659  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6669  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6679  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6689  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6699  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66a9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66b9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66c9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66d9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66e9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66f9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6709  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6719  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6729  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6739  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6749  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6759  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6769  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6779  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6789  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6799  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67a9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67b9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67c9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67d9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67e9  ................
	defb 000h,000h,000h,000h,000h,000h,000h	; 67f9
