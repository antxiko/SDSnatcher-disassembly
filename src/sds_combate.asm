; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - combate (se ejecuta en 0x8000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS sin identificar  0x8000..0x8022  (34 bytes)
DATA_8000:
	defb 0cbh,03fh,0cbh,03fh,0cbh,03fh,03dh,047h,0d1h,0e1h,029h,010h,0fdh,0d0h,049h,0ddh	; 8000  .?.?.?=G..)...I.
	defb 0e5h,0fdh,0e5h,0cdh,01ch,080h,0fdh,0e1h,0ddh,0e1h,049h,0c9h,0ebh,05eh,023h,056h	; 8010  ..........I..^#V
	defb 0ebh,0e9h	; 8020

; ======================================================================
; CODIGO 0x8022..0x8112  (240 bytes)
; ======================================================================


L_8022:
	ld a,(0c766h)		;8022
	or a			;8025
	ret z			;8026
	call L_8059		;8027
	call 057ddh		;802a   ; -> pagina1_d1 L_57DD
	call L_80BE		;802d
	call L_8066		;8030
	call L_80D5		;8033
	call 057ddh		;8036   ; -> pagina1_d1 L_57DD
	ret			;8039
L_803A:
	ld a,(0c766h)		;803a
	or a			;803d
	ret z			;803e
	call L_809B		;803f
	call L_8059		;8042
	xor a			;8045
	call L_80E7		;8046
	call 057ddh		;8049   ; -> pagina1_d1 L_57DD
L_804C:
	ld hl,00000h		;804c
	ld (0ca40h),hl		;804f
	ret			;8052
L_8053:
	xor a			;8053
	ld (0c766h),a		;8054
	jr L_804C		;8057
L_8059:
	ld a,(0c809h)		;8059
	neg		;805c
	add a,010h		;805e
	res 0,a		;8060
	ld (0c807h),a		;8062
	ret			;8065
L_8066:
	ld a,008h		;8066
	ret			;8068
L_8069:
	ld a,(0c766h)		;8069
	or a			;806c
	ret z			;806d
	ld a,(0c802h)		;806e
	ld (0ca42h),a		;8071
	ld a,(0c806h)		;8074
	ld (0ca46h),a		;8077
	ret			;807a
L_807B:
	ld a,(0c766h)		;807b
	or a			;807e
	ret z			;807f
	call L_8091		;8080
	jp 057ddh		;8083   ; -> pagina1_d1 L_57DD
L_8086:
	ld a,(0c766h)		;8086
	or a			;8089
	ret z			;808a
	call L_809B		;808b
	jp 057ddh		;808e   ; -> pagina1_d1 L_57DD
L_8091:
	ld a,(0c766h)		;8091
	or a			;8094
	ret z			;8095
	call 045d8h		;8096   ; -> pagina1_d1 L_45D8
	jr c,L_8053		;8099
L_809B:
	ld a,(0c766h)		;809b
	or a			;809e
	ret z			;809f
	ld a,(0c80eh)		;80a0
	ld (0ca4eh),a		;80a3
	ld a,(0c80fh)		;80a6
	ld (0ca4fh),a		;80a9
	xor a			;80ac
	ld (0ca5ch),a		;80ad
L_80B0:
	ld hl,0ca80h		;80b0
	ld de,0ca81h		;80b3
	ld bc,001ffh		;80b6
	ld (hl),000h		;80b9
	ldir		;80bb
	ret			;80bd
L_80BE:
	ld a,(0c766h)		;80be
	or a			;80c1
	ret z			;80c2
	ld hl,0c800h		;80c3
	ld de,0ca40h		;80c6
	ld bc,00040h		;80c9
	ldir		;80cc
	ld hl,0ca5ch		;80ce
	set 1,(hl)		;80d1
	jr L_80B0		;80d3
L_80D5:
	ld c,a			;80d5
	push bc			;80d6
	call L_9443		;80d7
	cp 080h		;80da
	pop bc			;80dc
	ld iy,0c800h		;80dd
	ld ix,0ca40h		;80e1
	jr c,L_80EF		;80e5
L_80E7:
	ld ix,0c800h		;80e7
	ld iy,0ca40h		;80eb
L_80EF:
	ld a,(ix+007h)		;80ef
	add a,c			;80f2
	ld (ix+007h),a		;80f3
	sub c			;80f6
	sub c			;80f7
	ld (iy+007h),a		;80f8
	ret			;80fb
L_80FC:
	ld a,(0c766h)		;80fc
	or a			;80ff
	ret z			;8100
	ld a,(0c807h)		;8101
	ld c,a			;8104
	ld a,(0c803h)		;8105
	sub c			;8108
	ld c,a			;8109
	ld a,(0ca43h)		;810a
	add a,c			;810d
	ld (0ca47h),a		;810e
	ret			;8111

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8112..0x8113  (1 bytes)
DATA_8112:
	defb 040h	; 8112

; ======================================================================
; CODIGO 0x8113..0x8357  (580 bytes)
; ======================================================================


L_8113:
	ld a,(0c801h)		;8113
	push af			;8116
	call 04403h		;8117   ; -> pagina1_d1 L_4403
	pop af			;811a
	cp 009h		;811b
	jp z,L_81A9		;811d
	cp 00ah		;8120
	jp z,L_8200		;8122
	cp 012h		;8125
	jp z,L_81A9		;8127
	cp 013h		;812a
	jp z,L_81B8		;812c
	cp 035h		;812f
	jp z,L_820A		;8131
	cp 033h		;8134
	jp z,L_81E6		;8136
	cp 027h		;8139
	jp z,L_81A9		;813b
	cp 028h		;813e
	jp z,L_81AF		;8140
	cp 029h		;8143
	jp z,L_81D9		;8145
	cp 02ah		;8148
	jp z,L_81AF		;814a
	cp 02ch		;814d
	jp z,L_81CF		;814f
	cp 02bh		;8152
	jp z,L_81C5		;8154
	cp 02eh		;8157
	jp z,L_81F0		;8159
	cp 02fh		;815c
	jp z,L_81AF		;815e
	cp 030h		;8161
	jp z,L_81A0		;8163
	cp 034h		;8166
	jp z,L_8194		;8168
	cp 03ah		;816b
	jp z,L_81A9		;816d
	cp 03bh		;8170
	jp z,L_81A9		;8172
	cp 03ch		;8175
	jp z,L_81A9		;8177
	cp 03eh		;817a
	jp z,L_81A9		;817c
	cp 043h		;817f
	jp z,L_81A9		;8181
	cp 045h		;8184
	jp z,L_81AF		;8186
	cp 047h		;8189
	jp z,L_81AF		;818b
	cp 02dh		;818e
	jp z,L_81A9		;8190
	ret			;8193
L_8194:
	ld a,001h		;8194
	ld (0c2f0h),a		;8196
	ld (0c2eeh),a		;8199
	ld (0c2fbh),a		;819c
	ret			;819f
L_81A0:
	ld a,001h		;81a0
	ld (0c2efh),a		;81a2
	ld (0c2eeh),a		;81a5
	ret			;81a8
L_81A9:
	ld a,001h		;81a9
	ld (0c2eeh),a		;81ab
	ret			;81ae
L_81AF:
	ld a,001h		;81af
	ld (0c2fbh),a		;81b1
	ld (0c2eeh),a		;81b4
	ret			;81b7
L_81B8:
	ld a,001h		;81b8
	ld (0c2fbh),a		;81ba
	ld (0c2eeh),a		;81bd
	ld a,044h		;81c0
	jp L_A6AE		;81c2
L_81C5:
	ld a,001h		;81c5
	ld (0c2eeh),a		;81c7
	ld a,02ch		;81ca
	jp L_A6AE		;81cc
L_81CF:
	ld a,001h		;81cf
	ld (0c2eeh),a		;81d1
	ld a,02bh		;81d4
	jp L_A6AE		;81d6
L_81D9:
	ld a,001h		;81d9
	ld (0c2eeh),a		;81db
	ld (0c2fbh),a		;81de
	ld a,033h		;81e1
	jp L_A6AE		;81e3
L_81E6:
	ld a,001h		;81e6
	ld (0c2eeh),a		;81e8
	ld a,029h		;81eb
	jp L_A6AE		;81ed
L_81F0:
	ld a,001h		;81f0
	ld (0c2eeh),a		;81f2
	ld bc,02e03h		;81f5
	call L_8212		;81f8
	ld a,02eh		;81fb
	jp L_A6AE		;81fd
L_8200:
	ld a,001h		;8200
	ld (0c2eeh),a		;8202
	ld bc,00a05h		;8205
	jr L_8212		;8208
L_820A:
	ld a,001h		;820a
	ld (0c2eeh),a		;820c
	ld bc,03505h		;820f
L_8212:
	ld hl,0c2cch		;8212
	set 0,(hl)		;8215
	ld a,c			;8217
	ld (0c771h),a		;8218
	ld a,b			;821b
	ld (0c764h),a		;821c
	ret			;821f
L_8220:
	push iy		;8220
	push ix		;8222
	call L_8333		;8224
	jr c,L_8253		;8227
	ex de,hl			;8229
	ld e,(hl)			;822a
	inc hl			;822b
	ld d,(hl)			;822c
	ex de,hl			;822d
	ld a,(hl)			;822e
	inc hl			;822f
	push ix		;8230
	ld de,00040h		;8232
	add ix,de		;8235
	push ix		;8237
	ld b,a			;8239
L_823A:
	push bc			;823a
	call L_82DC		;823b
	push hl			;823e
	call L_830D		;823f
	pop hl			;8242
	ld de,00020h		;8243
	add ix,de		;8246
	pop bc			;8248
	djnz L_823A		;8249
	pop iy		;824b
	pop ix		;824d
	call L_826D		;824f
	or a			;8252
L_8253:
	pop ix		;8253
	pop iy		;8255
	push ix		;8257
	push iy		;8259
	call 04f75h		;825b   ; -> pagina1_d1 L_4F75
	pop iy		;825e
	pop ix		;8260
	ld (ix+034h),a		;8262
	ld (ix+024h),a		;8265
	ld (ix+02ch),a		;8268
	or a			;826b
	ret			;826c
L_826D:
	push ix		;826d
	push iy		;826f
	push ix		;8271
	pop iy		;8273
	ld de,00040h		;8275
	add ix,de		;8278
	ld b,010h		;827a
L_827C:
	push bc			;827c
	call L_828D		;827d
	pop bc			;8280
	ld de,00020h		;8281
	add ix,de		;8284
	djnz L_827C		;8286
	pop iy		;8288
	pop ix		;828a
	ret			;828c
L_828D:
	ld a,(ix+002h)		;828d
	ld b,(iy+022h)		;8290
	add a,b			;8293
	ld (iy+022h),a		;8294
	ld (iy+02ah),a		;8297
	ld a,(ix+000h)		;829a
	ld b,(iy+020h)		;829d
	add a,b			;82a0
	ld (iy+020h),a		;82a1
	ld (iy+028h),a		;82a4
	ld a,(ix+004h)		;82a7
	ld b,(iy+024h)		;82aa
	add a,b			;82ad
	ld (iy+024h),a		;82ae
	ld (iy+02ch),a		;82b1
	ld a,(ix+001h)		;82b4
	ld b,(iy+021h)		;82b7
	add a,b			;82ba
	ld (iy+021h),a		;82bb
	ld (iy+029h),a		;82be
	ld a,(ix+003h)		;82c1
	ld b,(iy+023h)		;82c4
	add a,b			;82c7
	ld (iy+023h),a		;82c8
	ld (iy+02bh),a		;82cb
	ld a,(ix+007h)		;82ce
	ld b,(iy+027h)		;82d1
	add a,b			;82d4
	ld (iy+027h),a		;82d5
	ld (iy+02fh),a		;82d8
	ret			;82db
L_82DC:
	ld a,(hl)			;82dc
	inc hl			;82dd
	ld (ix+002h),a		;82de
	ld a,(hl)			;82e1
	inc hl			;82e2
	ld (ix+001h),a		;82e3
	ld a,(hl)			;82e6
	inc hl			;82e7
	ld (ix+004h),a		;82e8
	ld a,(hl)			;82eb
	inc hl			;82ec
	ld (ix+003h),a		;82ed
	ld a,(hl)			;82f0
	inc hl			;82f1
	ld (ix+000h),a		;82f2
	ld a,(hl)			;82f5
	inc hl			;82f6
	ld (ix+006h),a		;82f7
	ld a,(hl)			;82fa
	inc hl			;82fb
	ld (ix+005h),a		;82fc
	ld a,(hl)			;82ff
	inc hl			;8300
	ld (ix+007h),a		;8301
	ret			;8304
L_8305:
	ld hl,00010h		;8305
	ld de,00000h		;8308
	jr L_8313		;830b
L_830D:
	ld hl,00000h		;830d
	ld de,00008h		;8310
L_8313:
	push ix		;8313
	pop bc			;8315
	add hl,bc			;8316
	ex de,hl			;8317
	add hl,bc			;8318
	ld bc,00008h		;8319
	ex de,hl			;831c
	ldir		;831d
	ret			;831f
L_8320:
	push bc			;8320
	call L_8333		;8321
	pop bc			;8324
	ret c			;8325
	ex de,hl			;8326
	push hl			;8327
	ld b,000h		;8328
	add hl,bc			;832a
	add hl,bc			;832b
	ld e,(hl)			;832c
	inc hl			;832d
	ld d,(hl)			;832e
	ex de,hl			;832f
	pop de			;8330
	or a			;8331
	ret			;8332
L_8333:
	or a			;8333
	scf			;8334
	ret z			;8335
	ld hl,0ae00h		;8336
	ld de,00007h		;8339
L_833C:
	cp (hl)			;833c
	jr z,L_8348		;833d
	ex af,af'			;833f
	ld a,(hl)			;8340
	or a			;8341
	scf			;8342
	ret z			;8343
	ex af,af'			;8344
	add hl,de			;8345
	jr L_833C		;8346
L_8348:
	inc hl			;8348
	ld e,(hl)			;8349
	inc hl			;834a
	ld d,(hl)			;834b
	inc hl			;834c
	ld c,(hl)			;834d
	inc hl			;834e
	ld b,(hl)			;834f
	inc hl			;8350
	ld a,(hl)			;8351
	inc hl			;8352
	ld h,(hl)			;8353
	ld l,a			;8354
	or a			;8355
	ret			;8356

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8357..0x8390  (57 bytes)
DATA_8357:
	defb 0cdh,090h,083h,03eh,064h,0cdh,0a3h,095h,001h,0cdh,075h,094h,021h,031h,0cdh,0afh	; 8357  ...>d.....u.!1..
	defb 095h,001h,0c9h,0c9h,0cdh,0abh,083h,013h,07ah,0b3h,020h,001h,01bh,072h,02bh,073h	; 8367  ........z. ..r+s
	defb 0e5h,0cdh,094h,083h,021h,000h,064h,0cdh,0bfh,095h,003h,0cdh,075h,094h,034h,032h	; 8377  ....!.d.....u.42
	defb 0cdh,0afh,095h,004h,0e1h,023h,023h,077h,0c9h	; 8387  .....##w.

; ======================================================================
; CODIGO 0x8390..0x8391  (1 bytes)
; ======================================================================


L_8390:
	ret			;8390

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8391..0x839f  (14 bytes)
DATA_8391:
	defb 0cdh,0abh,083h,0ebh,0cdh,0bfh,095h,001h,0cdh,075h,094h,032h,051h,0c9h	; 8391  .........u.2Q.

; ======================================================================
; CODIGO 0x839f..0x84ac  (269 bytes)
; ======================================================================


L_839F:
	push hl			;839f
	ld l,a			;83a0
	ld h,000h		;83a1
	ld de,0c3a1h		;83a3
	call L_83B4		;83a6
	pop hl			;83a9
	ret			;83aa
L_83AB:
	ld a,(0c2a5h)		;83ab
	ld l,a			;83ae
	ld h,000h		;83af
	ld de,0c3a3h		;83b1
L_83B4:
	add hl,hl			;83b4
	add hl,hl			;83b5
	add hl,hl			;83b6
	add hl,de			;83b7
	ld e,(hl)			;83b8
	inc hl			;83b9
	ld d,(hl)			;83ba
	ret			;83bb
L_83BC:
	ld c,040h		;83bc
	jr L_83C6		;83be
L_83C0:
	ld c,000h		;83c0
	jr L_83C6		;83c2
L_83C4:
	ld c,0a0h		;83c4
L_83C6:
	ld ix,0c800h		;83c6
	call L_83D6		;83ca
	ld a,(0c766h)		;83cd
	or a			;83d0
	ret nz			;83d1
	ld ix,0ca40h		;83d2
L_83D6:
	ld de,00040h		;83d6
	add ix,de		;83d9
	ld b,010h		;83db
L_83DD:
	ld a,c			;83dd
	or a			;83de
	jr z,L_83F1		;83df
	res 7,(ix+01ch)		;83e1
	ld a,(ix+01ch)		;83e5
	bit 4,a		;83e8
	jr nz,L_841B		;83ea
	and c			;83ec
	jr nz,L_8413		;83ed
	jr L_8403		;83ef
L_83F1:
	res 6,(ix+01ch)		;83f1
	res 5,(ix+01ch)		;83f5
	bit 3,(ix+01ch)		;83f9
	jr z,L_841B		;83fd
	ld (ix+01ch),000h		;83ff
L_8403:
	bit 7,c		;8403
	jr z,L_841B		;8405
	bit 3,(ix+01ch)		;8407
	jr z,L_841B		;840b
	set 7,(ix+01ch)		;840d
	jr L_841B		;8411
L_8413:
	ld a,(ix+01ch)		;8413
	or 090h		;8416
	ld (ix+01ch),a		;8418
L_841B:
	ld de,00020h		;841b
	add ix,de		;841e
	djnz L_83DD		;8420
	ret			;8422
L_8423:
	call L_9443		;8423
	ld bc,00400h		;8426
L_8429:
	push bc			;8429
	call L_845E		;842a
	pop bc			;842d
	ret c			;842e
	djnz L_8429		;842f
	ld bc,00401h		;8431
L_8434:
	push bc			;8434
	call L_845E		;8435
	pop bc			;8438
	ret c			;8439
	djnz L_8434		;843a
	call L_9443		;843c
	and 01eh		;843f
	ld d,a			;8441
	ld b,00fh		;8442
L_8444:
	push bc			;8444
	push de			;8445
	inc b			;8446
	inc b			;8447
	inc b			;8448
	inc b			;8449
	call L_8476		;844a
	pop de			;844d
	pop bc			;844e
	ret c			;844f
	inc d			;8450
	inc d			;8451
	ld a,d			;8452
	and 01eh		;8453
	ld d,a			;8455
	djnz L_8444		;8456
	ld b,014h		;8458
	call L_8492		;845a
	ret			;845d
L_845E:
	call L_849A		;845e
	dec b			;8461
	push bc			;8462
	call L_84BC		;8463
	pop bc			;8466
	ret nc			;8467
	push bc			;8468
	call L_84F3		;8469
	pop bc			;846c
	ret nc			;846d
	push bc			;846e
	call L_84D6		;846f
	pop bc			;8472
	cp 01fh		;8473
	ret nc			;8475
L_8476:
	push de			;8476
	push iy		;8477
	push bc			;8479
	call L_850B		;847a
	pop bc			;847d
	pop iy		;847e
	pop de			;8480
	ret nc			;8481
	push ix		;8482
	push iy		;8484
	push bc			;8486
	push de			;8487
	call L_852C		;8488
	pop de			;848b
	pop bc			;848c
	pop iy		;848d
	pop ix		;848f
	ret nc			;8491
L_8492:
	ld (ix+018h),b		;8492
	ld (ix+01fh),d		;8495
	scf			;8498
	ret			;8499
L_849A:
	ld a,(0c270h)		;849a
	and 00ch		;849d
	ld hl,084ach		;849f
	call 009f5h		;84a2   ; -> motor suma_a_hl_m
	ld a,b			;84a5
	dec a			;84a6
	call 009f5h		;84a7   ; -> motor suma_a_hl_m
	ld b,(hl)			;84aa
	ret			;84ab

; ----------------------------------------------------------------------
; DATOS sin identificar  0x84ac..0x84bc  (16 bytes)
DATA_84AC:
	defb 004h,002h,003h,001h,003h,001h,004h,002h,002h,004h,001h,003h,001h,003h,002h,004h	; 84ac  ................

; ======================================================================
; CODIGO 0x84bc..0x8576  (186 bytes)
; ======================================================================


L_84BC:
	push ix		;84bc
	call L_84CA		;84be
	ld a,(ix+001h)		;84c1
	or a			;84c4
	pop ix		;84c5
	ret z			;84c7
	scf			;84c8
	ret			;84c9
L_84CA:
	bit 1,b		;84ca
	ld ix,0c800h		;84cc
	ret z			;84d0
	ld ix,0ca40h		;84d1
	ret			;84d5
L_84D6:
	push ix		;84d6
	push bc			;84d8
	call L_84CA		;84d9
	pop bc			;84dc
	ld a,(ix+003h)		;84dd
	sub 002h		;84e0
	ld d,a			;84e2
	bit 0,b		;84e3
	jr nz,L_84F0		;84e5
	add a,(ix+009h)		;84e7
	add a,(ix+009h)		;84ea
	add a,002h		;84ed
	ld d,a			;84ef
L_84F0:
	pop ix		;84f0
	ret			;84f2
L_84F3:
	ld a,c			;84f3
	or a			;84f4
	scf			;84f5
	ret nz			;84f6
	push ix		;84f7
	call L_853B		;84f9
	jr nc,L_8507		;84fc
	ld a,b			;84fe
	cp (ix+018h)		;84ff
	pop ix		;8502
	ret z			;8504
	scf			;8505
	ret			;8506
L_8507:
	pop ix		;8507
	scf			;8509
	ret			;850a
L_850B:
	ld iy,0c800h		;850b
	call L_8517		;850f
	ret nc			;8512
	ld iy,0ca40h		;8513
L_8517:
	ld a,(iy+001h)		;8517
	or a			;851a
	scf			;851b
	ret z			;851c
	ld a,(iy+009h)		;851d
	add a,a			;8520
	ld c,a			;8521
	ld a,(iy+003h)		;8522
	ld e,a			;8525
	ld a,d			;8526
	sub e			;8527
	ret c			;8528
	cp c			;8529
	ccf			;852a
	ret			;852b
L_852C:
	push de			;852c
	call L_853B		;852d
	pop de			;8530
	ccf			;8531
	ret c			;8532
	ld a,(ix+01fh)		;8533
	cp d			;8536
	scf			;8537
	ret nz			;8538
	or a			;8539
	ret			;853a
L_853B:
	call L_8545		;853b
	ld a,(ix+000h)		;853e
	or a			;8541
	ret z			;8542
	scf			;8543
	ret			;8544
L_8545:
	push ix		;8545
	pop hl			;8547
	ld ix,0c7a0h		;8548
	push de			;854c
	ld de,0c7a0h		;854d
	or a			;8550
	sbc hl,de		;8551
	pop de			;8553
	ret nz			;8554
	ld ix,0c7c0h		;8555
	ret			;8559
L_855A:
	cp 012h		;855a
	jr nc,L_8572		;855c
	push hl			;855e
	push de			;855f
	ld c,a			;8560
	add a,a			;8561
	add a,c			;8562
	ld hl,08576h		;8563
	ld e,a			;8566
	ld d,000h		;8567
	add hl,de			;8569
	ld a,(hl)			;856a
	inc hl			;856b
	ld b,(hl)			;856c
	inc hl			;856d
	ld c,(hl)			;856e
	pop de			;856f
	pop hl			;8570
	ret			;8571
L_8572:
	xor a			;8572
	ld b,a			;8573
	ld c,a			;8574
	ret			;8575

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8576..0x85ac  (54 bytes)
DATA_8576:
	defb 004h,000h,000h,000h,002h,001h,000h,000h,002h,000h,004h,000h,000h,000h,002h,000h	; 8576  ................
	defb 008h,001h,000h,000h,000h,000h,00ah,001h,000h,000h,002h,000h,00ah,001h,000h,000h	; 8586  ................
	defb 002h,000h,00ah,000h,005h,000h,000h,00ah,000h,000h,014h,000h,000h,005h,000h,000h	; 8596  ................
	defb 00ah,000h,000h,014h,000h,000h	; 85a6

; ======================================================================
; CODIGO 0x85ac..0x867f  (211 bytes)
; ======================================================================


L_85AC:
	push ix		;85ac
	push iy		;85ae
	push bc			;85b0
	push hl			;85b1
	push de			;85b2
	call L_85BE		;85b3
	pop de			;85b6
	pop hl			;85b7
	pop bc			;85b8
	pop iy		;85b9
	pop ix		;85bb
	ret			;85bd
L_85BE:
	ld c,a			;85be
	inc c			;85bf
	ld l,c			;85c0
	ld h,000h		;85c1
	add hl,hl			;85c3
	add hl,hl			;85c4
	add hl,hl			;85c5
	add hl,hl			;85c6
	add hl,hl			;85c7
	push ix		;85c8
	pop de			;85ca
	add hl,de			;85cb
	push hl			;85cc
	pop iy		;85cd
	ld a,(iy+006h)		;85cf
	or a			;85d2
	scf			;85d3
	ret z			;85d4
	xor a			;85d5
	ret			;85d6
L_85D7:
	call 04e07h		;85d7   ; -> pagina1_d1 L_4E07
	ld de,01132h		;85da
	call 018c4h		;85dd   ; -> motor lee_variable
	or a			;85e0
	ret nz			;85e1
L_85E2:
	ld a,(0ce80h)		;85e2
	cp 040h		;85e5
	jr z,L_8609		;85e7
	call 034dah		;85e9   ; -> motor exp_siguiente_vida
	ld de,(0ce82h)		;85ec
	or a			;85f0
	ex de,hl			;85f1
	sbc hl,de		;85f2
	jr c,L_8609		;85f4
	ld hl,0ce80h		;85f6
	inc (hl)			;85f9
	ld de,01093h		;85fa
	ld a,001h		;85fd
	call 018e1h		;85ff   ; -> motor pon_variable
	ld a,00eh		;8602
	call 059c3h		;8604   ; -> pagina1_d1 L_59C3
	jr L_85E2		;8607
L_8609:
	ld a,(0ce84h)		;8609
	cp 040h		;860c
	jr z,L_8630		;860e
	call 034eeh		;8610   ; -> motor exp_siguiente_str
	ld de,(0ce85h)		;8613
	or a			;8617
	ex de,hl			;8618
	sbc hl,de		;8619
	jr c,L_8630		;861b
	ld hl,0ce84h		;861d
	inc (hl)			;8620
	ld de,01094h		;8621
	ld a,001h		;8624
	call 018e1h		;8626   ; -> motor pon_variable
	ld a,00eh		;8629
	call 059c3h		;862b   ; -> pagina1_d1 L_59C3
	jr L_8609		;862e
L_8630:
	ld a,(0ce87h)		;8630
	cp 040h		;8633
	jr z,L_8657		;8635
	call 034feh		;8637   ; -> motor exp_siguiente_def
	ld de,(0ce88h)		;863a
	or a			;863e
	ex de,hl			;863f
	sbc hl,de		;8640
	jr c,L_8657		;8642
	ld hl,0ce87h		;8644
	inc (hl)			;8647
	ld de,01095h		;8648
	ld a,001h		;864b
	call 018e1h		;864d   ; -> motor pon_variable
	ld a,00eh		;8650
	call 059c3h		;8652   ; -> pagina1_d1 L_59C3
	jr L_8630		;8655
L_8657:
	ld a,(0ce8ah)		;8657
	cp 040h		;865a
	jr z,L_867E		;865c
	call 0350eh		;865e   ; -> motor exp_siguiente_spd
	ld de,(0ce8bh)		;8661
	or a			;8665
	ex de,hl			;8666
	sbc hl,de		;8667
	jr c,L_867E		;8669
	ld hl,0ce8ah		;866b
	inc (hl)			;866e
	ld de,01096h		;866f
	ld a,001h		;8672
	call 018e1h		;8674   ; -> motor pon_variable
	ld a,00eh		;8677
	call 059c3h		;8679   ; -> pagina1_d1 L_59C3
	jr L_8657		;867c
L_867E:
	ret			;867e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x867f..0x8680  (1 bytes)
DATA_867F:
	defb 0c9h	; 867f

; ======================================================================
; CODIGO 0x8680..0x878a  (266 bytes)
; ======================================================================


L_8680:
	ld a,(0ce84h)		;8680
	call 034e6h		;8683   ; -> motor str_de_nivel
	ld (0c2c5h),a		;8686
	ld a,(0ce87h)		;8689
	call 034f6h		;868c   ; -> motor def_de_nivel
	ld (0c2c7h),a		;868f
	ld a,(0ce8ah)		;8692
	call 03506h		;8695   ; -> motor spd_de_nivel
	ld (0c2c6h),a		;8698
	ret			;869b
L_869C:
	ld c,000h		;869c
	ld de,02052h		;869e
	call 018c4h		;86a1   ; -> motor lee_variable
	or a			;86a4
	jr z,L_86B0		;86a5
	ld c,001h		;86a7
	ld (0ce80h),a		;86a9
	xor a			;86ac
	call 018e1h		;86ad   ; -> motor pon_variable
L_86B0:
	inc de			;86b0
	call 018c4h		;86b1   ; -> motor lee_variable
	or a			;86b4
	jr z,L_86C0		;86b5
	ld c,001h		;86b7
	ld (0ce84h),a		;86b9
	xor a			;86bc
	call 018e1h		;86bd   ; -> motor pon_variable
L_86C0:
	inc de			;86c0
	call 018c4h		;86c1   ; -> motor lee_variable
	or a			;86c4
	jr z,L_86D0		;86c5
	ld c,001h		;86c7
	ld (0ce87h),a		;86c9
	xor a			;86cc
	call 018e1h		;86cd   ; -> motor pon_variable
L_86D0:
	inc de			;86d0
	call 018c4h		;86d1   ; -> motor lee_variable
	or a			;86d4
	jr z,L_86E0		;86d5
	ld c,001h		;86d7
	ld (0ce8ah),a		;86d9
	xor a			;86dc
	call 018e1h		;86dd   ; -> motor pon_variable
L_86E0:
	inc de			;86e0
	ld a,c			;86e1
	or a			;86e2
	ret z			;86e3
	call L_8680		;86e4
	ret			;86e7
L_86E8:
	call L_9B9C		;86e8
	xor a			;86eb
	ld (0c2c9h),a		;86ec
	call L_881B		;86ef
	ld a,(0c2aah)		;86f2
	cp 002h		;86f5
	jr z,L_870F		;86f7
	ld a,(0c2f0h)		;86f9
	or a			;86fc
	ret nz			;86fd
	ld a,(0c2aah)		;86fe
	or a			;8701
	jp z,L_87CF		;8702
	dec a			;8705
	jp z,L_87D8		;8706
	dec a			;8709
	dec a			;870a
	jp z,L_87A5		;870b
	ret			;870e
L_870F:
	ld a,(0c2a5h)		;870f
	cp 016h		;8712
	jr z,L_872F		;8714
	cp 017h		;8716
	jr z,L_8727		;8718
	cp 018h		;871a
	jr z,L_871F		;871c
	ret			;871e
L_871F:
	call L_873B		;871f
	xor a			;8722
	ld (0c765h),a		;8723
	ret			;8726
L_8727:
	call L_873B		;8727
	xor a			;872a
	ld (0c218h),a		;872b
	ret			;872e
L_872F:
	call L_873B		;872f
	ld a,001h		;8732
	call 026ebh		;8734   ; -> motor L_26EB
	call 04f91h		;8737   ; -> pagina1_d1 L_4F91
	ret			;873a
L_873B:
	call L_83AB		;873b
	dec hl			;873e
	dec hl			;873f
	ld d,(hl)			;8740
	dec hl			;8741
	ld e,(hl)			;8742
	ld a,e			;8743
	or d			;8744
	jr z,L_8748		;8745
	dec de			;8747
L_8748:
	ld (hl),e			;8748
	inc hl			;8749
	ld (hl),d			;874a
	ld a,d			;874b
	or e			;874c
	ret			;874d
L_874E:
	ret nz			;874e
	dec hl			;874f
	dec hl			;8750
	ld (hl),000h		;8751
	ret			;8753
L_8754:
	ld a,(0c2a5h)		;8754
	push af			;8757
	ld hl,0c155h		;8758
	ld b,003h		;875b
L_875D:
	cp (hl)			;875d
	call z,L_8775		;875e
	inc hl			;8761
	djnz L_875D		;8762
	inc hl			;8764
	pop af			;8765
	push af			;8766
	ld l,a			;8767
	ld h,000h		;8768
	ld de,01400h		;876a
	add hl,de			;876d
	ex de,hl			;876e
	xor a			;876f
	call 018e1h		;8770   ; -> motor pon_variable
	pop af			;8773
	ret			;8774
L_8775:
	ld (hl),0ffh		;8775
	ret			;8777
L_8778:
	ld a,(0c2a5h)		;8778
	call L_83AB		;877b
	inc de			;877e
	ld a,d			;877f
	or e			;8780
	ret z			;8781
	ld (hl),d			;8782
	dec hl			;8783
	ld (hl),e			;8784
	push hl			;8785
	ex de,hl			;8786
	call L_95BF		;8787

; ----------------------------------------------------------------------
; DATOS arg_878A: Argumento en linea (1 bytes) de la llamada a 0x95BF
;   0x878a..0x878b  (1 bytes)
DATA_arg_878A:
	defb 000h	; 878a

; ======================================================================
; CODIGO 0x878b..0x878e  (3 bytes)
; ======================================================================


	call L_9475		;878b

; ----------------------------------------------------------------------
; DATOS arg_878E: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x878e..0x8790  (2 bytes)
DATA_arg_878E:
	defb 031h,050h	; 878e

; ======================================================================
; CODIGO 0x8790..0x8796  (6 bytes)
; ======================================================================


	ld hl,06400h		;8790
	call L_95BF		;8793

; ----------------------------------------------------------------------
; DATOS arg_8796: Argumento en linea (1 bytes) de la llamada a 0x95BF
;   0x8796..0x8797  (1 bytes)
DATA_arg_8796:
	defb 002h	; 8796

; ======================================================================
; CODIGO 0x8797..0x879a  (3 bytes)
; ======================================================================


	call L_9475		;8797

; ----------------------------------------------------------------------
; DATOS arg_879A: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x879a..0x879c  (2 bytes)
DATA_arg_879A:
	defb 023h,031h	; 879a

; ======================================================================
; CODIGO 0x879c..0x879f  (3 bytes)
; ======================================================================


	call L_95AF		;879c

; ----------------------------------------------------------------------
; DATOS arg_879F: Argumento en linea (1 bytes) de la llamada a 0x95AF
;   0x879f..0x87a0  (1 bytes)
DATA_arg_879F:
	defb 003h	; 879f

; ======================================================================
; CODIGO 0x87a0..0x8868  (200 bytes)
; ======================================================================


	pop hl			;87a0
	inc hl			;87a1
	inc hl			;87a2
	ld (hl),a			;87a3
	ret			;87a4
L_87A5:
	ld a,(0c2a5h)		;87a5
	push af			;87a8
	call L_873B		;87a9
	call L_874E		;87ac
	call z,L_8754		;87af
	pop af			;87b2
	cp 00fh		;87b3
	jr c,L_87C8		;87b5
	cp 012h		;87b7
	ret c			;87b9
	cp 014h		;87ba
	call c,L_8815		;87bc
	cp 014h		;87bf
	jr z,L_87C4		;87c1
	ret			;87c3
L_87C4:
	call 07e35h		;87c4   ; -> pagina1_d1 L_7E35
	ret			;87c7
L_87C8:
	ld a,001h		;87c8
	ld (0c2c9h),a		;87ca
	jr L_87E9		;87cd
L_87CF:
	ld a,(0c2a5h)		;87cf
	ld de,020aah		;87d2
	call 018e1h		;87d5   ; -> motor pon_variable
L_87D8:
	xor a			;87d8
	ld (0c2c9h),a		;87d9
	ld a,(0c2a5h)		;87dc
	call L_873B		;87df
	call L_87E9		;87e2
	call L_8778		;87e5
	ret			;87e8
L_87E9:
	ld a,040h		;87e9
	ld (0d6e4h),a		;87eb
	ld iy,0c780h		;87ee
	call L_89D2		;87f2
L_87F5:
	xor a			;87f5
	ld (0c2c9h),a		;87f6
	ld a,020h		;87f9
	ld (0d6e4h),a		;87fb
	ld iy,0c7a0h		;87fe
	ld a,(0c7a0h)		;8802
	or a			;8805
	call nz,L_89D2		;8806
	ld iy,0c7c0h		;8809
	ld a,(0c7c0h)		;880d
	or a			;8810
	ret z			;8811
	jp L_89D2		;8812
L_8815:
	sub 012h		;8815
	ld (0c2f2h),a		;8817
	ret			;881a
L_881B:
	ld a,(0c766h)		;881b
	or a			;881e
	ret z			;881f
	ld a,001h		;8820
	ld (0ca5ch),a		;8822
	ret			;8825
L_8826:
	ld ix,0c800h		;8826
	call L_883E		;882a
	push af			;882d
	ld ix,0ca40h		;882e
	call L_883E		;8832
	pop bc			;8835
	cp b			;8836
	jr c,L_883A		;8837
	ld a,b			;8839
L_883A:
	ld (0d6e0h),a		;883a
	ret			;883d
L_883E:
	ld a,(ix+001h)		;883e
	or a			;8841
	ld a,0ffh		;8842
	ret z			;8844
	call L_884C		;8845
	ld a,(0d6e0h)		;8848
	ret			;884b
L_884C:
	ld a,(0d6e4h)		;884c
	and 020h		;884f
	jp nz,L_8906		;8851
	ld a,(iy+010h)		;8854
	sub 00ch		;8857
	cp 003h		;8859
	jp c,L_890D		;885b
	ld a,(iy+010h)		;885e
	push af			;8861
	call L_855A		;8862
	call L_95A3		;8865

; ----------------------------------------------------------------------
; DATOS arg_8868: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x8868..0x8869  (1 bytes)
DATA_arg_8868:
	defb 000h	; 8868

; ======================================================================
; CODIGO 0x8869..0x8870  (7 bytes)
; ======================================================================


	pop af			;8869
	call L_8390		;886a
	call L_95A3		;886d

; ----------------------------------------------------------------------
; DATOS arg_8870: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x8870..0x8871  (1 bytes)
DATA_arg_8870:
	defb 001h	; 8870

; ======================================================================
; CODIGO 0x8871..0x8874  (3 bytes)
; ======================================================================


	call L_9475		;8871

; ----------------------------------------------------------------------
; DATOS arg_8874: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8874..0x8876  (2 bytes)
DATA_arg_8874:
	defb 0b4h,051h	; 8874

; ======================================================================
; CODIGO 0x8876..0x8879  (3 bytes)
; ======================================================================


	call L_9475		;8876

; ----------------------------------------------------------------------
; DATOS arg_8879: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8879..0x887b  (2 bytes)
DATA_arg_8879:
	defb 045h,030h	; 8879

; ======================================================================
; CODIGO 0x887b..0x8881  (6 bytes)
; ======================================================================


	ld a,(0c2c5h)		;887b
	call L_95A3		;887e

; ----------------------------------------------------------------------
; DATOS arg_8881: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x8881..0x8882  (1 bytes)
DATA_arg_8881:
	defb 002h	; 8881

; ======================================================================
; CODIGO 0x8882..0x8885  (3 bytes)
; ======================================================================


	call L_9475		;8882

; ----------------------------------------------------------------------
; DATOS arg_8885: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8885..0x8887  (2 bytes)
DATA_arg_8885:
	defb 023h,005h	; 8885

; ======================================================================
; CODIGO 0x8887..0x88b2  (43 bytes)
; ======================================================================


	ld a,(iy+010h)		;8887
	call L_8EB2		;888a
	ld a,b			;888d
	add a,c			;888e
	cp 002h		;888f
	ld h,004h		;8891
	jr z,L_88A5		;8893
	cp 004h		;8895
	ld h,006h		;8897
	jr z,L_88A5		;8899
	cp 005h		;889b
	ld h,007h		;889d
	jr z,L_88A5		;889f
	cp 006h		;88a1
	ld h,008h		;88a3
L_88A5:
	ld l,000h		;88a5
	srl h		;88a7
	rr l		;88a9
	srl h		;88ab
	rr l		;88ad
	call L_95BF		;88af

; ----------------------------------------------------------------------
; DATOS arg_88B2: Argumento en linea (1 bytes) de la llamada a 0x95BF
;   0x88b2..0x88b3  (1 bytes)
DATA_arg_88B2:
	defb 005h	; 88b2

; ======================================================================
; CODIGO 0x88b3..0x88b6  (3 bytes)
; ======================================================================


	call L_9475		;88b3

; ----------------------------------------------------------------------
; DATOS arg_88B6: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x88b6..0x88b8  (2 bytes)
DATA_arg_88B6:
	defb 053h,043h	; 88b6

; ======================================================================
; CODIGO 0x88b8..0x88bb  (3 bytes)
; ======================================================================


	call L_95AF		;88b8

; ----------------------------------------------------------------------
; DATOS arg_88BB: Argumento en linea (1 bytes) de la llamada a 0x95AF
;   0x88bb..0x88bc  (1 bytes)
DATA_arg_88BB:
	defb 003h	; 88bb

; ======================================================================
; CODIGO 0x88bc..0x88c5  (9 bytes)
; ======================================================================


	ld (0d6e0h),a		;88bc
L_88BF:
	ld a,(0d6e0h)		;88bf
	call L_95A3		;88c2

; ----------------------------------------------------------------------
; DATOS arg_88C5: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x88c5..0x88c6  (1 bytes)
DATA_arg_88C5:
	defb 003h	; 88c5

; ======================================================================
; CODIGO 0x88c6..0x88ed  (39 bytes)
; ======================================================================


	ld a,(iy+010h)		;88c6
	call L_855A		;88c9
	push bc			;88cc
	ld a,(ix+001h)		;88cd
	ld c,003h		;88d0
	call L_8320		;88d2
	pop bc			;88d5
	ret c			;88d6
	ld b,000h		;88d7
	add hl,bc			;88d9
	ld a,(hl)			;88da
	push af			;88db
	ex af,af'			;88dc
	ld a,(iy+010h)		;88dd
	cp 00ch		;88e0
	jr nc,L_88E9		;88e2
	ex af,af'			;88e4
	inc a			;88e5
	ld (0c2f8h),a		;88e6
L_88E9:
	pop af			;88e9
	call L_95A3		;88ea

; ----------------------------------------------------------------------
; DATOS arg_88ED: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x88ed..0x88ee  (1 bytes)
DATA_arg_88ED:
	defb 000h	; 88ed

; ======================================================================
; CODIGO 0x88ee..0x88f1  (3 bytes)
; ======================================================================


	call L_9475		;88ee

; ----------------------------------------------------------------------
; DATOS arg_88F1: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x88f1..0x88f3  (2 bytes)
DATA_arg_88F1:
	defb 001h,033h	; 88f1

; ======================================================================
; CODIGO 0x88f3..0x88f8  (5 bytes)
; ======================================================================


	ld a,0ffh		;88f3
	call L_95A3		;88f5

; ----------------------------------------------------------------------
; DATOS arg_88F8: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x88f8..0x88f9  (1 bytes)
DATA_arg_88F8:
	defb 002h	; 88f8

; ======================================================================
; CODIGO 0x88f9..0x88fc  (3 bytes)
; ======================================================================


	call L_9475		;88f9

; ----------------------------------------------------------------------
; DATOS arg_88FC: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x88fc..0x88fe  (2 bytes)
DATA_arg_88FC:
	defb 024h,041h	; 88fc

; ======================================================================
; CODIGO 0x88fe..0x8901  (3 bytes)
; ======================================================================


	call L_95AF		;88fe

; ----------------------------------------------------------------------
; DATOS arg_8901: Argumento en linea (1 bytes) de la llamada a 0x95AF
;   0x8901..0x8902  (1 bytes)
DATA_arg_8901:
	defb 004h	; 8901

; ======================================================================
; CODIGO 0x8902..0x891c  (26 bytes)
; ======================================================================


	ld (0d6e0h),a		;8902
	ret			;8905
L_8906:
	ld a,(iy+010h)		;8906
	sub 00ch		;8909
	jr L_890D		;890b
L_890D:
	call L_897E		;890d
	push bc			;8910
	push de			;8911
	call L_8978		;8912
	pop de			;8915
	call L_8957		;8916
	call L_9475		;8919

; ----------------------------------------------------------------------
; DATOS arg_891C: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x891c..0x891e  (2 bytes)
DATA_arg_891C:
	defb 080h,067h	; 891c

; ======================================================================
; CODIGO 0x891e..0x8924  (6 bytes)
; ======================================================================


	jp p,L_8926		;891e
	call L_9475		;8921

; ----------------------------------------------------------------------
; DATOS arg_8924: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8924..0x8926  (2 bytes)
DATA_arg_8924:
	defb 007h,028h	; 8924

; ======================================================================
; CODIGO 0x8926..0x8938  (18 bytes)
; ======================================================================


L_8926:
	ld c,000h		;8926
	call L_8320		;8928
	jr c,L_8932		;892b
	ld a,(hl)			;892d
	or a			;892e
	jr nz,L_8932		;892f
	inc a			;8931
L_8932:
	call L_89C7		;8932
	call L_95A3		;8935

; ----------------------------------------------------------------------
; DATOS arg_8938: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x8938..0x8939  (1 bytes)
DATA_arg_8938:
	defb 000h	; 8938

; ======================================================================
; CODIGO 0x8939..0x893d  (4 bytes)
; ======================================================================


	pop af			;8939
	call L_95A3		;893a

; ----------------------------------------------------------------------
; DATOS arg_893D: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x893d..0x893e  (1 bytes)
DATA_arg_893D:
	defb 001h	; 893d

; ======================================================================
; CODIGO 0x893e..0x8941  (3 bytes)
; ======================================================================


	call L_9475		;893e

; ----------------------------------------------------------------------
; DATOS arg_8941: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8941..0x8943  (2 bytes)
DATA_arg_8941:
	defb 012h,010h	; 8941

; ======================================================================
; CODIGO 0x8943..0x8946  (3 bytes)
; ======================================================================


	call L_9475		;8943

; ----------------------------------------------------------------------
; DATOS arg_8946: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8946..0x8948  (2 bytes)
DATA_arg_8946:
	defb 0f3h,052h	; 8946

; ======================================================================
; CODIGO 0x8948..0x894b  (3 bytes)
; ======================================================================


	call L_9475		;8948

; ----------------------------------------------------------------------
; DATOS arg_894B: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x894b..0x894d  (2 bytes)
DATA_arg_894B:
	defb 074h,033h	; 894b

; ======================================================================
; CODIGO 0x894d..0x8950  (3 bytes)
; ======================================================================


	call L_95AF		;894d

; ----------------------------------------------------------------------
; DATOS arg_8950: Argumento en linea (1 bytes) de la llamada a 0x95AF
;   0x8950..0x8951  (1 bytes)
DATA_arg_8950:
	defb 004h	; 8950

; ======================================================================
; CODIGO 0x8951..0x895b  (10 bytes)
; ======================================================================


	ld (0d6e0h),a		;8951
	jp L_88BF		;8954
L_8957:
	ld a,d			;8957
	call L_95A3		;8958

; ----------------------------------------------------------------------
; DATOS arg_895B: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x895b..0x895c  (1 bytes)
DATA_arg_895B:
	defb 003h	; 895b

; ======================================================================
; CODIGO 0x895c..0x8963  (7 bytes)
; ======================================================================


	call L_89AD		;895c
	ret c			;895f
	call L_9475		;8960

; ----------------------------------------------------------------------
; DATOS arg_8963: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8963..0x8965  (2 bytes)
DATA_arg_8963:
	defb 034h,002h	; 8963

; ======================================================================
; CODIGO 0x8965..0x8968  (3 bytes)
; ======================================================================


	call L_9475		;8965

; ----------------------------------------------------------------------
; DATOS arg_8968: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8968..0x896a  (2 bytes)
DATA_arg_8968:
	defb 0e5h,054h	; 8968

; ======================================================================
; CODIGO 0x896a..0x8970  (6 bytes)
; ======================================================================


	call 034e6h		;896a   ; -> motor str_de_nivel
	call L_95A3		;896d

; ----------------------------------------------------------------------
; DATOS arg_8970: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x8970..0x8971  (1 bytes)
DATA_arg_8970:
	defb 006h	; 8970

; ======================================================================
; CODIGO 0x8971..0x8974  (3 bytes)
; ======================================================================


	call L_9475		;8971

; ----------------------------------------------------------------------
; DATOS arg_8974: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8974..0x8976  (2 bytes)
DATA_arg_8974:
	defb 067h,035h	; 8974

; ======================================================================
; CODIGO 0x8976..0x897c  (6 bytes)
; ======================================================================


	or a			;8976
	ret			;8977
L_8978:
	ld a,e			;8978
	call L_95A3		;8979

; ----------------------------------------------------------------------
; DATOS arg_897C: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x897c..0x897d  (1 bytes)
DATA_arg_897C:
	defb 008h	; 897c

; ======================================================================
; CODIGO 0x897d..0x898f  (18 bytes)
; ======================================================================


	ret			;897d
L_897E:
	add a,a			;897e
	add a,a			;897f
	ld l,a			;8980
	ld h,000h		;8981
	ld de,0898fh		;8983
	add hl,de			;8986
	ld d,(hl)			;8987
	inc hl			;8988
	ld e,(hl)			;8989
	inc hl			;898a
	ld b,(hl)			;898b
	inc hl			;898c
	ld c,(hl)			;898d
	ret			;898e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x898f..0x89ad  (30 bytes)
DATA_898F:
	defb 004h,012h,007h,000h,008h,024h,00fh,000h,00ch,038h,019h,000h,00ch,024h,00fh,000h	; 898f  .....$...8...$..
	defb 00ch,038h,023h,000h,00ch,038h,023h,000h,03eh,0ffh,032h,0e0h,0d6h,0c9h	; 899f  .8#..8#.>.2...

; ======================================================================
; CODIGO 0x89ad..0x89b1  (4 bytes)
; ======================================================================


L_89AD:
	xor a			;89ad
	call L_95A3		;89ae

; ----------------------------------------------------------------------
; DATOS arg_89B1: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x89b1..0x89b2  (1 bytes)
DATA_arg_89B1:
	defb 002h	; 89b1

; ======================================================================
; CODIGO 0x89b2..0x89b8  (6 bytes)
; ======================================================================


	call L_89C7		;89b2
	call L_95A3		;89b5

; ----------------------------------------------------------------------
; DATOS arg_89B8: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x89b8..0x89b9  (1 bytes)
DATA_arg_89B8:
	defb 000h	; 89b8

; ======================================================================
; CODIGO 0x89b9..0x89bf  (6 bytes)
; ======================================================================


	ld a,(0ce84h)		;89b9
	call L_95A3		;89bc

; ----------------------------------------------------------------------
; DATOS arg_89BF: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x89bf..0x89c0  (1 bytes)
DATA_arg_89BF:
	defb 001h	; 89bf

; ======================================================================
; CODIGO 0x89c0..0x89c3  (3 bytes)
; ======================================================================


	call L_9475		;89c0

; ----------------------------------------------------------------------
; DATOS arg_89C3: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x89c3..0x89c5  (2 bytes)
DATA_arg_89C3:
	defb 002h,011h	; 89c3

; ======================================================================
; CODIGO 0x89c5..0x8ba5  (480 bytes)
; ======================================================================


	or a			;89c5
	ret			;89c6
L_89C7:
	ld a,(ix+001h)		;89c7
	ld c,002h		;89ca
	call L_8320		;89cc
	ret c			;89cf
	ld a,(hl)			;89d0
	ret			;89d1
L_89D2:
	push ix		;89d2
	push iy		;89d4
	call L_8826		;89d6
	call L_8A40		;89d9
	pop iy		;89dc
	pop ix		;89de
	ld a,(0d6e0h)		;89e0
	push af			;89e3
	ld ix,0c800h		;89e4
	call L_8A2A		;89e8
	pop af			;89eb
	ld (0d6e0h),a		;89ec
	ld a,(0c766h)		;89ef
	or a			;89f2
	ld ix,0ca40h		;89f3
	call z,L_8A2A		;89f7
	call L_A5B8		;89fa
	ret c			;89fd
	call L_8A56		;89fe
	call L_9BC0		;8a01
	ld ix,0c800h		;8a04
	call L_8AC0		;8a08
	ld a,(0c766h)		;8a0b
	or a			;8a0e
	ld ix,0ca40h		;8a0f
	ret nz			;8a13
	call L_8AC0		;8a14
	call L_9C6F		;8a17
	ret			;8a1a
L_8A1B:
	push iy		;8a1b
	push ix		;8a1d
	call L_8826		;8a1f
	pop ix		;8a22
	pop iy		;8a24
	xor a			;8a26
	ld (0d6e4h),a		;8a27
L_8A2A:
	ld a,(ix+000h)		;8a2a
	or a			;8a2d
	ret z			;8a2e
	bit 0,(ix+01ch)		;8a2f
	ret nz			;8a33
	call L_8B17		;8a34
	call L_8B54		;8a37
	call L_8D88		;8a3a
	jp L_8E38		;8a3d
L_8A40:
	ld ix,0c800h		;8a40
	ld c,001h		;8a44
	call L_8A7E		;8a46
	ld a,(0c766h)		;8a49
	or a			;8a4c
	ret nz			;8a4d
	ld ix,0ca40h		;8a4e
	ld c,001h		;8a52
	jr L_8A7E		;8a54
L_8A56:
	ld ix,0c800h		;8a56
	call L_8A66		;8a5a
	ld a,(0c766h)		;8a5d
	or a			;8a60
	ret nz			;8a61
	ld ix,0ca40h		;8a62
L_8A66:
	ld h,(ix+01ah)		;8a66
	ld l,(ix+01bh)		;8a69
	push hl			;8a6c
	ld c,002h		;8a6d
	call L_8A7E		;8a6f
	ex de,hl			;8a72
	pop hl			;8a73
	or a			;8a74
	sbc hl,de		;8a75
	ld (ix+01ah),h		;8a77
	ld (ix+01bh),l		;8a7a
	ret			;8a7d
L_8A7E:
	push iy		;8a7e
	push ix		;8a80
	push ix		;8a82
	pop iy		;8a84
	ld (iy+01ah),000h		;8a86
	ld (iy+01bh),000h		;8a8a
	ld de,00040h		;8a8e
	add ix,de		;8a91
	ld b,010h		;8a93
L_8A95:
	push bc			;8a95
	call L_8AA6		;8a96
	pop bc			;8a99
	ld de,00020h		;8a9a
	add ix,de		;8a9d
	djnz L_8A95		;8a9f
	pop ix		;8aa1
	pop iy		;8aa3
	ret			;8aa5
L_8AA6:
	ld h,(iy+01ah)		;8aa6
	ld l,(iy+01bh)		;8aa9
	ld e,(ix+004h)		;8aac
	bit 0,c		;8aaf
	jr nz,L_8AB6		;8ab1
	ld e,(ix+014h)		;8ab3
L_8AB6:
	ld d,000h		;8ab6
	add hl,de			;8ab8
	ld (iy+01ah),h		;8ab9
	ld (iy+01bh),l		;8abc
	ret			;8abf
L_8AC0:
	ld a,(ix+000h)		;8ac0
	or a			;8ac3
	ret z			;8ac4
	push ix		;8ac5
	ld de,00020h		;8ac7
	add ix,de		;8aca
	ld b,011h		;8acc
L_8ACE:
	push bc			;8ace
	call L_8305		;8acf
	pop bc			;8ad2
	ld de,00020h		;8ad3
	add ix,de		;8ad6
	djnz L_8ACE		;8ad8
	pop ix		;8ada
	push ix		;8adc
	push iy		;8ade
	call 04f75h		;8ae0   ; -> pagina1_d1 L_4F75
	pop iy		;8ae3
	pop ix		;8ae5
	ld (ix+034h),a		;8ae7
	ld (ix+024h),a		;8aea
	ld a,(ix+028h)		;8aed
	ld l,a			;8af0
	ld h,04ch		;8af1
	call 00a3ah		;8af3   ; -> motor multiplica
	ld a,h			;8af6
	cp (ix+020h)		;8af7
	ret c			;8afa
	push ix		;8afb
	push iy		;8afd
	call 07fa4h		;8aff   ; -> pagina1_d1 L_7FA4
	pop iy		;8b02
	pop ix		;8b04
	bit 6,(ix+01ch)		;8b06
	ret nz			;8b0a
	ld a,(ix+01ch)		;8b0b
	or 0c0h		;8b0e
	ld (ix+01ch),a		;8b10
	call L_9026		;8b13
	ret			;8b16
L_8B17:
	push ix		;8b17
	ld de,00020h		;8b19
	add ix,de		;8b1c
	ld b,011h		;8b1e
L_8B20:
	push bc			;8b20
	call L_8B2F		;8b21
	pop bc			;8b24
	ld de,00020h		;8b25
	add ix,de		;8b28
	djnz L_8B20		;8b2a
	pop ix		;8b2c
	ret			;8b2e
L_8B2F:
	ld a,(ix+000h)		;8b2f
	ld (ix+010h),a		;8b32
	ld a,(ix+006h)		;8b35
	ld (ix+016h),a		;8b38
	ld a,(ix+003h)		;8b3b
	ld (ix+013h),a		;8b3e
	ld a,(ix+002h)		;8b41
	ld (ix+012h),a		;8b44
	ld a,(ix+004h)		;8b47
	ld (ix+014h),a		;8b4a
	ld a,(ix+001h)		;8b4d
	ld (ix+011h),a		;8b50
	ret			;8b53
L_8B54:
	ld (0d6e5h),iy		;8b54
	ld a,(ix+023h)		;8b58
	call L_8B9F		;8b5b
	ld (0d6e0h),a		;8b5e
	ld a,(0c2c9h)		;8b61
	dec a			;8b64
	jp z,L_8B7C		;8b65
	ld a,(iy+010h)		;8b68
	call L_8EB2		;8b6b
L_8B6E:
	push bc			;8b6e
L_8B6F:
	push bc			;8b6f
	call L_8BDC		;8b70
	pop bc			;8b73
	dec b			;8b74
	jr nz,L_8B6F		;8b75
	pop bc			;8b77
	dec c			;8b78
	jr nz,L_8B6E		;8b79
	ret			;8b7b
L_8B7C:
	push iy		;8b7c
	push ix		;8b7e
	pop iy		;8b80
	push ix		;8b82
	ld de,00040h		;8b84
	add ix,de		;8b87
	ld b,010h		;8b89
L_8B8B:
	push bc			;8b8b
	call L_8C78		;8b8c
	pop bc			;8b8f
	ld de,00020h		;8b90
	add ix,de		;8b93
	djnz L_8B8B		;8b95
	pop ix		;8b97
	call L_8BCD		;8b99
	pop iy		;8b9c
	ret			;8b9e
L_8B9F:
	or a			;8b9f
	jr z,$+41		;8ba0
	call L_95A3		;8ba2

; ----------------------------------------------------------------------
; DATOS arg_8BA5: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x8ba5..0x8ba6  (1 bytes)
DATA_arg_8BA5:
	defb 000h	; 8ba5

; ======================================================================
; CODIGO 0x8ba6..0x8bac  (6 bytes)
; ======================================================================


	ld a,(0d6e0h)		;8ba6
	call L_95A3		;8ba9

; ----------------------------------------------------------------------
; DATOS arg_8BAC: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x8bac..0x8bad  (1 bytes)
DATA_arg_8BAC:
	defb 001h	; 8bac

; ======================================================================
; CODIGO 0x8bad..0x8bb0  (3 bytes)
; ======================================================================


	call L_9475		;8bad

; ----------------------------------------------------------------------
; DATOS arg_8BB0: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8bb0..0x8bb2  (2 bytes)
DATA_arg_8BB0:
	defb 002h,041h	; 8bb0

; ======================================================================
; CODIGO 0x8bb2..0x8bb5  (3 bytes)
; ======================================================================


	call L_9475		;8bb2

; ----------------------------------------------------------------------
; DATOS arg_8BB5: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8bb5..0x8bb7  (2 bytes)
DATA_arg_8BB5:
	defb 023h,052h	; 8bb5

; ======================================================================
; CODIGO 0x8bb7..0x8bba  (3 bytes)
; ======================================================================


	call L_9475		;8bb7

; ----------------------------------------------------------------------
; DATOS arg_8BBA: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8bba..0x8bbc  (2 bytes)
DATA_arg_8BBA:
	defb 004h,033h	; 8bba

; ======================================================================
; CODIGO 0x8bbc..0x8bc2  (6 bytes)
; ======================================================================


	call L_9438		;8bbc
	call L_9475		;8bbf

; ----------------------------------------------------------------------
; DATOS arg_8BC2: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8bc2..0x8bc4  (2 bytes)
DATA_arg_8BC2:
	defb 085h,004h	; 8bc2

; ======================================================================
; CODIGO 0x8bc4..0x8bc7  (3 bytes)
; ======================================================================


	call L_95AF		;8bc4

; ----------------------------------------------------------------------
; DATOS arg_8BC7: Argumento en linea (1 bytes) de la llamada a 0x95AF
;   0x8bc7..0x8bc8  (1 bytes)
DATA_arg_8BC7:
	defb 005h	; 8bc7

; ======================================================================
; CODIGO 0x8bc8..0x8d80  (440 bytes)
; ======================================================================


	ret			;8bc8
L_8BC9:
	ld a,(0d6e0h)		;8bc9
	ret			;8bcc
L_8BCD:
	ld a,(0d6e0h)		;8bcd
	ld c,a			;8bd0
	ld a,(ix+023h)		;8bd1
	sub c			;8bd4
	call c,L_8D86		;8bd5
	ld (ix+033h),a		;8bd8
	ret			;8bdb
L_8BDC:
	ld a,(iy+01fh)		;8bdc
	sub (ix+007h)		;8bdf
	ld d,a			;8be2
	ld a,(iy+01eh)		;8be3
	sub (ix+006h)		;8be6
	ld e,a			;8be9
	dec b			;8bea
	dec c			;8beb
	ld a,d			;8bec
	add a,b			;8bed
	add a,b			;8bee
	ld h,a			;8bef
	ld a,e			;8bf0
	add a,c			;8bf1
	add a,c			;8bf2
	ld l,a			;8bf3
	call L_8C41		;8bf4
	ret z			;8bf7
	push iy		;8bf8
	push ix		;8bfa
	push ix		;8bfc
	call L_8C67		;8bfe
	pop iy		;8c01
	call L_8C78		;8c03
	pop ix		;8c06
	pop iy		;8c08
	call L_8BCD		;8c0a
	ret			;8c0d
L_8C0E:
	ld ix,0c800h		;8c0e
	push hl			;8c12
	call L_8C20		;8c13
	pop hl			;8c16
	ret nc			;8c17
	ld ix,0ca40h		;8c18
	call L_8C20		;8c1c
	ret			;8c1f
L_8C20:
	ld a,(ix+001h)		;8c20
	or a			;8c23
	scf			;8c24
	ret z			;8c25
	ld a,h			;8c26
	sub (ix+007h)		;8c27
	ret c			;8c2a
	ld h,a			;8c2b
	ld a,l			;8c2c
	sub (ix+006h)		;8c2d
	ret c			;8c30
	ld l,a			;8c31
	call L_8C41		;8c32
	or a			;8c35
	scf			;8c36
	ret z			;8c37
	push ix		;8c38
	call L_8C67		;8c3a
	pop iy		;8c3d
	or a			;8c3f
	ret			;8c40
L_8C41:
	push hl			;8c41
	call 04c87h		;8c42   ; -> pagina1_d1 L_4C87
	pop hl			;8c45
	or a			;8c46
	jr z,L_8C60		;8c47
	push ix		;8c49
	push af			;8c4b
	push hl			;8c4c
	call L_8C67		;8c4d
	pop hl			;8c50
	bit 7,(ix+01ch)		;8c51
	jr nz,L_8C5B		;8c55
	ld a,(ix+006h)		;8c57
	or a			;8c5a
L_8C5B:
	pop bc			;8c5b
	pop ix		;8c5c
	ld a,b			;8c5e
	ret nz			;8c5f
L_8C60:
	push hl			;8c60
	call 04c7fh		;8c61   ; -> pagina1_d1 L_4C7F
	pop hl			;8c64
	or a			;8c65
	ret			;8c66
L_8C67:
	inc a			;8c67
	ld l,a			;8c68
	ld h,000h		;8c69
	add hl,hl			;8c6b
	add hl,hl			;8c6c
	add hl,hl			;8c6d
	add hl,hl			;8c6e
	add hl,hl			;8c6f
	push ix		;8c70
	pop de			;8c72
	add hl,de			;8c73
	push hl			;8c74
	pop ix		;8c75
	ret			;8c77
L_8C78:
	ld a,(ix+00eh)		;8c78
	or a			;8c7b
	ret z			;8c7c
	ld a,(0d6e4h)		;8c7d
	and 020h		;8c80
	jr nz,L_8CC7		;8c82
	ld a,(ix+006h)		;8c84
	or a			;8c87
	ret z			;8c88
	call 07fbbh		;8c89   ; -> pagina1_d1 L_7FBB
	set 7,(ix+01dh)		;8c8c
	call L_8CA1		;8c90
	ret nz			;8c93
	ld a,(0d6e4h)		;8c94
	or (ix+01ch)		;8c97
	ld (ix+01ch),a		;8c9a
	call 07fbfh		;8c9d   ; -> pagina1_d1 L_7FBF
	ret			;8ca0
L_8CA1:
	ld a,(ix+00eh)		;8ca1
	or a			;8ca4
	jr z,L_8CB6		;8ca5
	ld a,(0d6e0h)		;8ca7
	ld c,a			;8caa
	ld a,(ix+006h)		;8cab
	sub c			;8cae
	call c,L_8D86		;8caf
	ld (ix+016h),a		;8cb2
	ret			;8cb5
L_8CB6:
	or 0ffh		;8cb6
	ret			;8cb8
L_8CB9:
	ld a,(0d6e4h)		;8cb9
	or (ix+01ch)		;8cbc
	res 4,a		;8cbf
	ld (ix+01ch),a		;8cc1
	jp 07fbfh		;8cc4   ; -> pagina1_d1 L_7FBF
L_8CC7:
	ld a,(ix+006h)		;8cc7
	or a			;8cca
	call z,L_8FEA		;8ccb
	ret c			;8cce
	ld a,(ix+006h)		;8ccf
	or a			;8cd2
	call nz,07fbbh		;8cd3   ; -> pagina1_d1 L_7FBB
	set 7,(ix+01dh)		;8cd6
	call L_8D23		;8cda
	ld b,(iy+001h)		;8cdd
	push iy		;8ce0
	ld iy,(0d6e5h)		;8ce2
	call L_8CFF		;8ce6
	pop iy		;8ce9
	ret nc			;8ceb
	call L_8CA1		;8cec
	jr z,L_8CB9		;8cef
	ld a,(0d6e4h)		;8cf1
	or (ix+01ch)		;8cf4
	or 008h		;8cf7
	res 4,a		;8cf9
	ld (ix+01ch),a		;8cfb
	ret			;8cfe
L_8CFF:
	ld a,(iy+010h)		;8cff
	cp 00fh		;8d02
	jr nz,L_8D17		;8d04
	call L_8D76		;8d06
	jr nz,L_8D1D		;8d09
	ld a,(ix+009h)		;8d0b
	or a			;8d0e
	jr z,L_8D1D		;8d0f
	ld a,(ix+001h)		;8d11
	or a			;8d14
	jr z,L_8D1D		;8d15
L_8D17:
	ld (iy+000h),000h		;8d17
	scf			;8d1b
	ret			;8d1c
L_8D1D:
	ld (iy+000h),000h		;8d1d
	or a			;8d21
	ret			;8d22
L_8D23:
	push iy		;8d23
	pop hl			;8d25
	ld de,0c800h		;8d26
	or a			;8d29
	sbc hl,de		;8d2a
	ld a,h			;8d2c
	srl a		;8d2d
	inc a			;8d2f
	call L_8D50		;8d30
	push ix		;8d33
	pop hl			;8d35
	push iy		;8d36
	pop de			;8d38
	or a			;8d39
	sbc hl,de		;8d3a
	srl h		;8d3c
	rr l		;8d3e
	srl h		;8d40
	rr l		;8d42
	ld a,l			;8d44
	srl a		;8d45
	srl a		;8d47
	srl a		;8d49
	dec a			;8d4b
	call L_8D63		;8d4c
	ret			;8d4f
L_8D50:
	ld hl,(0d6e5h)		;8d50
	ld de,0c7a0h		;8d53
	or a			;8d56
	sbc hl,de		;8d57
	jr nz,L_8D5F		;8d59
	ld (0c301h),a		;8d5b
	ret			;8d5e
L_8D5F:
	ld (0c303h),a		;8d5f
	ret			;8d62
L_8D63:
	ld hl,(0d6e5h)		;8d63
	ld de,0c7a0h		;8d66
	or a			;8d69
	sbc hl,de		;8d6a
	jr nz,L_8D72		;8d6c
	ld (0c302h),a		;8d6e
	ret			;8d71
L_8D72:
	ld (0c304h),a		;8d72
	ret			;8d75
L_8D76:
	ld a,b			;8d76
	ld hl,08d80h		;8d77
	ld bc,00006h		;8d7a
	cpir		;8d7d
	ret			;8d7f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8d80..0x8d86  (6 bytes)
DATA_8D80:
	defb 006h,007h,015h,012h,00bh,02ah	; 8d80

; ======================================================================
; CODIGO 0x8d86..0x8dbb  (53 bytes)
; ======================================================================


L_8D86:
	xor a			;8d86
	ret			;8d87
L_8D88:
	push iy		;8d88
	push ix		;8d8a
	push ix		;8d8c
	pop iy		;8d8e
	ld de,00040h		;8d90
	add ix,de		;8d93
	ld b,010h		;8d95
L_8D97:
	push bc			;8d97
	call L_8DA8		;8d98
	pop bc			;8d9b
	ld de,00020h		;8d9c
	add ix,de		;8d9f
	djnz L_8D97		;8da1
	pop ix		;8da3
	pop iy		;8da5
	ret			;8da7
L_8DA8:
	ld a,(ix+00eh)		;8da8
	or a			;8dab
	ret z			;8dac
	bit 7,(ix+01dh)		;8dad
	jp z,L_8E19		;8db1
	res 7,(ix+01dh)		;8db4
	call L_95A3		;8db8

; ----------------------------------------------------------------------
; DATOS arg_8DBB: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x8dbb..0x8dbc  (1 bytes)
DATA_arg_8DBB:
	defb 001h	; 8dbb

; ======================================================================
; CODIGO 0x8dbc..0x8dc2  (6 bytes)
; ======================================================================


	ld a,(ix+016h)		;8dbc
	call L_95A3		;8dbf

; ----------------------------------------------------------------------
; DATOS arg_8DC2: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x8dc2..0x8dc3  (1 bytes)
DATA_arg_8DC2:
	defb 000h	; 8dc2

; ======================================================================
; CODIGO 0x8dc3..0x8dc6  (3 bytes)
; ======================================================================


	call L_9475		;8dc3

; ----------------------------------------------------------------------
; DATOS arg_8DC6: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8dc6..0x8dc8  (2 bytes)
DATA_arg_8DC6:
	defb 012h,040h	; 8dc6

; ======================================================================
; CODIGO 0x8dc8..0x8dcb  (3 bytes)
; ======================================================================


	call L_9475		;8dc8

; ----------------------------------------------------------------------
; DATOS arg_8DCB: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8dcb..0x8dcd  (2 bytes)
DATA_arg_8DCB:
	defb 063h,052h	; 8dcb

; ======================================================================
; CODIGO 0x8dcd..0x8dfe  (49 bytes)
; ======================================================================


	ld a,(ix+00ah)		;8dcd
	call L_8DFB		;8dd0
	ld (ix+012h),a		;8dd3
	ld a,(ix+008h)		;8dd6
	call L_8DFB		;8dd9
	ld (ix+010h),a		;8ddc
	ld a,(ix+00ch)		;8ddf
	call L_8DFB		;8de2
	ld (ix+014h),a		;8de5
	ld a,(ix+009h)		;8de8
	call L_8DFB		;8deb
	ld (ix+011h),a		;8dee
	ld a,(ix+00fh)		;8df1
	call L_8DFB		;8df4
	ld (ix+017h),a		;8df7
	ret			;8dfa
L_8DFB:
	call L_95A3		;8dfb

; ----------------------------------------------------------------------
; DATOS arg_8DFE: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x8dfe..0x8dff  (1 bytes)
DATA_arg_8DFE:
	defb 000h	; 8dfe

; ======================================================================
; CODIGO 0x8dff..0x8e02  (3 bytes)
; ======================================================================


	call L_9475		;8dff

; ----------------------------------------------------------------------
; DATOS arg_8E02: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8e02..0x8e04  (2 bytes)
DATA_arg_8E02:
	defb 031h,030h	; 8e02

; ======================================================================
; CODIGO 0x8e04..0x8e0a  (6 bytes)
; ======================================================================


	call L_8E11		;8e04
	call L_9475		;8e07

; ----------------------------------------------------------------------
; DATOS arg_8E0A: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8e0a..0x8e0c  (2 bytes)
DATA_arg_8E0A:
	defb 081h,001h	; 8e0a

; ======================================================================
; CODIGO 0x8e0c..0x8e0f  (3 bytes)
; ======================================================================


	call L_95AF		;8e0c

; ----------------------------------------------------------------------
; DATOS arg_8E0F: Argumento en linea (1 bytes) de la llamada a 0x95AF
;   0x8e0f..0x8e10  (1 bytes)
DATA_arg_8E0F:
	defb 001h	; 8e0f

; ======================================================================
; CODIGO 0x8e10..0x8e17  (7 bytes)
; ======================================================================


	ret			;8e10
L_8E11:
	ld hl,000ffh		;8e11
	call L_95BF		;8e14

; ----------------------------------------------------------------------
; DATOS arg_8E17: Argumento en linea (1 bytes) de la llamada a 0x95BF
;   0x8e17..0x8e18  (1 bytes)
DATA_arg_8E17:
	defb 008h	; 8e17

; ======================================================================
; CODIGO 0x8e18..0x8ec4  (172 bytes)
; ======================================================================


	ret			;8e18
L_8E19:
	ld a,(ix+002h)		;8e19
	ld (ix+012h),a		;8e1c
	ld a,(ix+007h)		;8e1f
	ld (ix+017h),a		;8e22
	ld a,(ix+000h)		;8e25
	ld (ix+010h),a		;8e28
	ld a,(ix+004h)		;8e2b
	ld (ix+014h),a		;8e2e
	ld a,(ix+001h)		;8e31
	ld (ix+011h),a		;8e34
	ret			;8e37
L_8E38:
	xor a			;8e38
	ld (ix+032h),a		;8e39
	ld (ix+037h),a		;8e3c
	ld (ix+030h),a		;8e3f
	ld (ix+034h),a		;8e42
	ld (ix+031h),a		;8e45
	push ix		;8e48
	push iy		;8e4a
	push ix		;8e4c
	pop iy		;8e4e
	ld de,00040h		;8e50
	add ix,de		;8e53
	ld b,010h		;8e55
L_8E57:
	push bc			;8e57
	call L_8E70		;8e58
	pop bc			;8e5b
	ld de,00020h		;8e5c
	add ix,de		;8e5f
	djnz L_8E57		;8e61
	pop iy		;8e63
	pop ix		;8e65
	push ix		;8e67
	push iy		;8e69
	pop iy		;8e6b
	pop ix		;8e6d
	ret			;8e6f
L_8E70:
	ld a,(ix+017h)		;8e70
	ld b,(iy+037h)		;8e73
	add a,b			;8e76
	call c,L_8F58		;8e77
	ld (iy+037h),a		;8e7a
	ld a,(ix+012h)		;8e7d
	ld b,(iy+032h)		;8e80
	add a,b			;8e83
	call c,L_8F58		;8e84
	ld (iy+032h),a		;8e87
	ld a,(ix+010h)		;8e8a
	ld b,(iy+030h)		;8e8d
	add a,b			;8e90
	call c,L_8F58		;8e91
	ld (iy+030h),a		;8e94
	ld a,(ix+011h)		;8e97
	ld b,(iy+031h)		;8e9a
	add a,b			;8e9d
	call c,L_8F58		;8e9e
	ld (iy+031h),a		;8ea1
	ld a,(ix+014h)		;8ea4
	ld b,(iy+034h)		;8ea7
	add a,b			;8eaa
	call c,L_8F58		;8eab
	ld (iy+034h),a		;8eae
	ret			;8eb1
L_8EB2:
	cp 00ch		;8eb2
	ld bc,00101h		;8eb4
	ret nc			;8eb7
	add a,a			;8eb8
	ld l,a			;8eb9
	ld h,000h		;8eba
	ld de,08ec4h		;8ebc
	add hl,de			;8ebf
	ld b,(hl)			;8ec0
	inc hl			;8ec1
	ld c,(hl)			;8ec2
	ret			;8ec3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8ec4..0x8edc  (24 bytes)
DATA_8EC4:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,002h,002h,001h,001h,002h,002h,002h,002h	; 8ec4  ................
	defb 002h,003h,003h,002h,001h,001h,003h,003h	; 8ed4  ........

; ======================================================================
; CODIGO 0x8edc..0x8ee4  (8 bytes)
; ======================================================================


L_8EDC:
	ld a,(ix+021h)		;8edc
	or a			;8edf
	ret z			;8ee0
	call L_95A3		;8ee1

; ----------------------------------------------------------------------
; DATOS arg_8EE4: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x8ee4..0x8ee5  (1 bytes)
DATA_arg_8EE4:
	defb 000h	; 8ee4

; ======================================================================
; CODIGO 0x8ee5..0x8eeb  (6 bytes)
; ======================================================================


	ld a,(ix+02ah)		;8ee5
	call L_95A3		;8ee8

; ----------------------------------------------------------------------
; DATOS arg_8EEB: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x8eeb..0x8eec  (1 bytes)
DATA_arg_8EEB:
	defb 008h	; 8eeb

; ======================================================================
; CODIGO 0x8eec..0x8ef2  (6 bytes)
; ======================================================================


	ld a,(ix+022h)		;8eec
	call L_95A3		;8eef

; ----------------------------------------------------------------------
; DATOS arg_8EF2: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x8ef2..0x8ef3  (1 bytes)
DATA_arg_8EF2:
	defb 007h	; 8ef2

; ======================================================================
; CODIGO 0x8ef3..0x8ef6  (3 bytes)
; ======================================================================


	call L_9475		;8ef3

; ----------------------------------------------------------------------
; DATOS arg_8EF6: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8ef6..0x8ef8  (2 bytes)
DATA_arg_8EF6:
	defb 086h,047h	; 8ef6

; ======================================================================
; CODIGO 0x8ef8..0x8efe  (6 bytes)
; ======================================================================


	ld hl,0004ch		;8ef8
	call L_95BF		;8efb

; ----------------------------------------------------------------------
; DATOS arg_8EFE: Argumento en linea (1 bytes) de la llamada a 0x95BF
;   0x8efe..0x8eff  (1 bytes)
DATA_arg_8EFE:
	defb 007h	; 8efe

; ======================================================================
; CODIGO 0x8eff..0x8f02  (3 bytes)
; ======================================================================


	call L_9475		;8eff

; ----------------------------------------------------------------------
; DATOS arg_8F02: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8f02..0x8f04  (2 bytes)
DATA_arg_8F02:
	defb 070h,066h	; 8f02

; ======================================================================
; CODIGO 0x8f04..0x8f0d  (9 bytes)
; ======================================================================


	jp p,L_8F13		;8f04
	ld hl,00080h		;8f07
	call L_95BF		;8f0a

; ----------------------------------------------------------------------
; DATOS arg_8F0D: Argumento en linea (1 bytes) de la llamada a 0x95BF
;   0x8f0d..0x8f0e  (1 bytes)
DATA_arg_8F0D:
	defb 007h	; 8f0d

; ======================================================================
; CODIGO 0x8f0e..0x8f11  (3 bytes)
; ======================================================================


	call L_9475		;8f0e

; ----------------------------------------------------------------------
; DATOS arg_8F11: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8f11..0x8f13  (2 bytes)
DATA_arg_8F11:
	defb 000h,037h	; 8f11

; ======================================================================
; CODIGO 0x8f13..0x8f3a  (39 bytes)
; ======================================================================


L_8F13:
	ld a,(0c7ffh)		;8f13
	or a			;8f16
	jr z,L_8F21		;8f17
	ld a,(0c2f2h)		;8f19
	inc a			;8f1c
	add a,a			;8f1d
	add a,a			;8f1e
	add a,a			;8f1f
	add a,a			;8f20
L_8F21:
	ld b,a			;8f21
	push bc			;8f22
	ld a,(0c2a5h)		;8f23
	call L_855A		;8f26
	ld a,b			;8f29
	pop bc			;8f2a
	add a,b			;8f2b
	call c,L_8F58		;8f2c
	ld c,a			;8f2f
	ld a,(0c2c6h)		;8f30
	add a,c			;8f33
	call c,L_8F58		;8f34
	call L_95A3		;8f37

; ----------------------------------------------------------------------
; DATOS arg_8F3A: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x8f3a..0x8f3b  (1 bytes)
DATA_arg_8F3A:
	defb 001h	; 8f3a

; ======================================================================
; CODIGO 0x8f3b..0x8f3e  (3 bytes)
; ======================================================================


	call L_9475		;8f3b

; ----------------------------------------------------------------------
; DATOS arg_8F3E: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8f3e..0x8f40  (2 bytes)
DATA_arg_8F3E:
	defb 012h,040h	; 8f3e

; ======================================================================
; CODIGO 0x8f40..0x8f43  (3 bytes)
; ======================================================================


	call L_9475		;8f40

; ----------------------------------------------------------------------
; DATOS arg_8F43: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8f43..0x8f45  (2 bytes)
DATA_arg_8F43:
	defb 053h,052h	; 8f43

; ======================================================================
; CODIGO 0x8f45..0x8f4e  (9 bytes)
; ======================================================================


	call L_9443		;8f45
	ld l,a			;8f48
	ld h,000h		;8f49
	call L_95BF		;8f4b

; ----------------------------------------------------------------------
; DATOS arg_8F4E: Argumento en linea (1 bytes) de la llamada a 0x95BF
;   0x8f4e..0x8f4f  (1 bytes)
DATA_arg_8F4E:
	defb 004h	; 8f4e

; ======================================================================
; CODIGO 0x8f4f..0x8f52  (3 bytes)
; ======================================================================


	call L_9475		;8f4f

; ----------------------------------------------------------------------
; DATOS arg_8F52: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8f52..0x8f54  (2 bytes)
DATA_arg_8F52:
	defb 040h,063h	; 8f52

; ======================================================================
; CODIGO 0x8f54..0x8f73  (31 bytes)
; ======================================================================


	scf			;8f54
	ret p			;8f55
	or a			;8f56
	ret			;8f57
L_8F58:
	ld a,0ffh		;8f58
	ret			;8f5a
L_8F5B:
	ld ix,0c800h		;8f5b
	call L_8FBB		;8f5f
	ld c,a			;8f62
	ld ix,0ca40h		;8f63
	call L_8FBB		;8f67
	cp c			;8f6a
	jr nc,L_8F6E		;8f6b
	ld a,c			;8f6d
L_8F6E:
	or a			;8f6e
	ret z			;8f6f
	call L_95A3		;8f70

; ----------------------------------------------------------------------
; DATOS arg_8F73: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x8f73..0x8f74  (1 bytes)
DATA_arg_8F73:
	defb 000h	; 8f73

; ======================================================================
; CODIGO 0x8f74..0x8fa0  (44 bytes)
; ======================================================================


	ld a,(0c7ffh)		;8f74
	or a			;8f77
	jr z,L_8F81		;8f78
	ld a,(0c2f2h)		;8f7a
	inc a			;8f7d
	add a,a			;8f7e
	add a,a			;8f7f
	add a,a			;8f80
L_8F81:
	ld c,a			;8f81
	ld a,(0c767h)		;8f82
	or a			;8f85
	ld a,(0c2c6h)		;8f86
	jr z,L_8F8D		;8f89
	srl a		;8f8b
L_8F8D:
	add a,c			;8f8d
	call c,L_8F58		;8f8e
	ld c,a			;8f91
	ld a,(0c305h)		;8f92
	inc a			;8f95
	ld (0c305h),a		;8f96
	add a,c			;8f99
	call c,L_8F58		;8f9a
	call L_95A3		;8f9d

; ----------------------------------------------------------------------
; DATOS arg_8FA0: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x8fa0..0x8fa1  (1 bytes)
DATA_arg_8FA0:
	defb 001h	; 8fa0

; ======================================================================
; CODIGO 0x8fa1..0x8fa4  (3 bytes)
; ======================================================================


	call L_9475		;8fa1

; ----------------------------------------------------------------------
; DATOS arg_8FA4: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8fa4..0x8fa6  (2 bytes)
DATA_arg_8FA4:
	defb 002h,011h	; 8fa4

; ======================================================================
; CODIGO 0x8fa6..0x8fa9  (3 bytes)
; ======================================================================


	call L_9475		;8fa6

; ----------------------------------------------------------------------
; DATOS arg_8FA9: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8fa9..0x8fab  (2 bytes)
DATA_arg_8FA9:
	defb 093h,052h	; 8fa9

; ======================================================================
; CODIGO 0x8fab..0x8fb4  (9 bytes)
; ======================================================================


	call L_9443		;8fab
	ld l,a			;8fae
	ld h,000h		;8faf
	call L_95BF		;8fb1

; ----------------------------------------------------------------------
; DATOS arg_8FB4: Argumento en linea (1 bytes) de la llamada a 0x95BF
;   0x8fb4..0x8fb5  (1 bytes)
DATA_arg_8FB4:
	defb 004h	; 8fb4

; ======================================================================
; CODIGO 0x8fb5..0x8fb8  (3 bytes)
; ======================================================================


	call L_9475		;8fb5

; ----------------------------------------------------------------------
; DATOS arg_8FB8: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x8fb8..0x8fba  (2 bytes)
DATA_arg_8FB8:
	defb 040h,063h	; 8fb8

; ======================================================================
; CODIGO 0x8fba..0x900e  (84 bytes)
; ======================================================================


	ret			;8fba
L_8FBB:
	ld a,(ix+000h)		;8fbb
	or a			;8fbe
	ret z			;8fbf
	ld a,(ix+017h)		;8fc0
	or a			;8fc3
	ld a,000h		;8fc4
	ret nz			;8fc6
	ld a,(ix+021h)		;8fc7
	ret			;8fca
L_8FCB:
	ld a,(0c7ffh)		;8fcb
	or a			;8fce
	jr z,L_8FE3		;8fcf
	ld a,(0c2f2h)		;8fd1
	and a			;8fd4
	ld a,0a0h		;8fd5
	jr z,L_8FDB		;8fd7
	ld a,0e0h		;8fd9
L_8FDB:
	push af			;8fdb
	call L_9443		;8fdc
	pop bc			;8fdf
	cp b			;8fe0
	ccf			;8fe1
	ret nc			;8fe2
L_8FE3:
	ld a,(ix+027h)		;8fe3
	or a			;8fe6
	ret z			;8fe7
	scf			;8fe8
	ret			;8fe9
L_8FEA:
	push iy		;8fea
	ld iy,(0d6e5h)		;8fec
	ld l,(iy+01eh)		;8ff0
	ld h,(iy+01fh)		;8ff3
	ld a,(iy+010h)		;8ff6
	pop iy		;8ff9
	inc l			;8ffb
	cp 00fh		;8ffc
	jp z,051f8h		;8ffe   ; -> pagina1_d1 L_51F8
	cp 010h		;9001
	jp z,051f8h		;9003   ; -> pagina1_d1 L_51F8
	dec l			;9006
	cp 011h		;9007
	jp z,051fdh		;9009   ; -> pagina1_d1 L_51FD
	scf			;900c
	ret			;900d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x900e..0x9022  (20 bytes)
DATA_900E:
	defb 021h,0bdh,0c2h,011h,0beh,0c2h,001h,007h,000h,036h,000h,0edh,0b0h,021h,000h,000h	; 900e  !........6...!..
	defb 022h,0cdh,0c2h,0c9h	; 901e

; ======================================================================
; CODIGO 0x9022..0x9093  (113 bytes)
; ======================================================================


L_9022:
	ld c,001h		;9022
	jr L_9028		;9024
L_9026:
	ld c,000h		;9026
L_9028:
	push bc			;9028
	push ix		;9029
	ld a,(ix+001h)		;902b
	push af			;902e
	call L_9EDC		;902f
	pop af			;9032
	call L_A6E1		;9033
	pop ix		;9036
	ld a,(ix+001h)		;9038
	ld c,001h		;903b
	call L_8320		;903d
	call L_910B		;9040
	ex de,hl			;9043
	pop bc			;9044
	ret z			;9045
	ld a,c			;9046
	or a			;9047
	jr nz,L_9088		;9048
	ld a,(0ce80h)		;904a
	call L_909F		;904d
	ld hl,(0c2bdh)		;9050
	call L_90D7		;9053
	ld (0c2bdh),hl		;9056
	ld a,(0ce8ah)		;9059
	call L_909F		;905c
	ld hl,(0c2bfh)		;905f
	call L_90D7		;9062
	ld (0c2bfh),hl		;9065
	ld a,(0ce87h)		;9068
	call L_909F		;906b
	ld hl,(0c2c1h)		;906e
	call L_90D7		;9071
	ld (0c2c1h),hl		;9074
	ld a,(0ce84h)		;9077
	call L_909F		;907a
	ld hl,(0c2c3h)		;907d
	call L_90D7		;9080
	ld (0c2c3h),hl		;9083
	jr L_908C		;9086
L_9088:
	inc de			;9088
	inc de			;9089
	inc de			;908a
	inc de			;908b
L_908C:
	push de			;908c
	ld hl,00180h		;908d
	call L_95BF		;9090

; ----------------------------------------------------------------------
; DATOS arg_9093: Argumento en linea (1 bytes) de la llamada a 0x95BF
;   0x9093..0x9094  (1 bytes)
DATA_arg_9093:
	defb 003h	; 9093

; ======================================================================
; CODIGO 0x9094..0x90b8  (36 bytes)
; ======================================================================


	pop de			;9094
	ld hl,(0c2cdh)		;9095
	call L_90D7		;9098
	ld (0c2cdh),hl		;909b
	ret			;909e
L_909F:
	push ix		;909f
	push iy		;90a1
	push hl			;90a3
	push de			;90a4
	push bc			;90a5
	call L_90B1		;90a6
	pop bc			;90a9
	pop de			;90aa
	pop hl			;90ab
	pop iy		;90ac
	pop ix		;90ae
	ret			;90b0
L_90B1:
	cp 040h		;90b1
	jr z,$+30		;90b3
	call L_95A3		;90b5

; ----------------------------------------------------------------------
; DATOS arg_90B8: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x90b8..0x90b9  (1 bytes)
DATA_arg_90B8:
	defb 001h	; 90b8

; ======================================================================
; CODIGO 0x90b9..0x90c5  (12 bytes)
; ======================================================================


	ld a,(ix+001h)		;90b9
	ld c,002h		;90bc
	call L_8320		;90be
	ld a,(hl)			;90c1
	call L_95A3		;90c2

; ----------------------------------------------------------------------
; DATOS arg_90C5: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x90c5..0x90c6  (1 bytes)
DATA_arg_90C5:
	defb 000h	; 90c5

; ======================================================================
; CODIGO 0x90c6..0x90c9  (3 bytes)
; ======================================================================


	call L_9475		;90c6

; ----------------------------------------------------------------------
; DATOS arg_90C9: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x90c9..0x90cb  (2 bytes)
DATA_arg_90C9:
	defb 012h,010h	; 90c9

; ======================================================================
; CODIGO 0x90cb..0x90ce  (3 bytes)
; ======================================================================


	call L_9475		;90cb

; ----------------------------------------------------------------------
; DATOS arg_90CE: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x90ce..0x90d0  (2 bytes)
DATA_arg_90CE:
	defb 073h,052h	; 90ce

; ======================================================================
; CODIGO 0x90d0..0x90d5  (5 bytes)
; ======================================================================


	ret			;90d0
L_90D1:
	xor a			;90d1
	call L_95A3		;90d2

; ----------------------------------------------------------------------
; DATOS arg_90D5: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x90d5..0x90d6  (1 bytes)
DATA_arg_90D5:
	defb 003h	; 90d5

; ======================================================================
; CODIGO 0x90d6..0x90f7  (33 bytes)
; ======================================================================


	ret			;90d6
L_90D7:
	ld a,(de)			;90d7
	or a			;90d8
	call z,L_90F1		;90d9
	inc de			;90dc
	push de			;90dd
	push hl			;90de
	call L_90F3		;90df
	pop hl			;90e2
	ld e,a			;90e3
	ld d,000h		;90e4
	add hl,de			;90e6
	call c,L_90EC		;90e7
	pop de			;90ea
	ret			;90eb
L_90EC:
	or a			;90ec
	ld hl,0ffffh		;90ed
	ret			;90f0
L_90F1:
	inc a			;90f1
	ret			;90f2
L_90F3:
	push bc			;90f3
	call L_95A3		;90f4

; ----------------------------------------------------------------------
; DATOS arg_90F7: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x90f7..0x90f8  (1 bytes)
DATA_arg_90F7:
	defb 005h	; 90f7

; ======================================================================
; CODIGO 0x90f8..0x90fe  (6 bytes)
; ======================================================================


	call L_8E11		;90f8
	call L_9475		;90fb

; ----------------------------------------------------------------------
; DATOS arg_90FE: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x90fe..0x9100  (2 bytes)
DATA_arg_90FE:
	defb 036h,035h	; 90fe

; ======================================================================
; CODIGO 0x9100..0x9103  (3 bytes)
; ======================================================================


	call L_9475		;9100

; ----------------------------------------------------------------------
; DATOS arg_9103: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x9103..0x9105  (2 bytes)
DATA_arg_9103:
	defb 087h,006h	; 9103

; ======================================================================
; CODIGO 0x9105..0x9108  (3 bytes)
; ======================================================================


	call L_95AF		;9105

; ----------------------------------------------------------------------
; DATOS arg_9108: Argumento en linea (1 bytes) de la llamada a 0x95AF
;   0x9108..0x9109  (1 bytes)
DATA_arg_9108:
	defb 007h	; 9108

; ======================================================================
; CODIGO 0x9109..0x92fc  (499 bytes)
; ======================================================================


	pop bc			;9109
	ret			;910a
L_910B:
	push hl			;910b
	push bc			;910c
	xor a			;910d
	ld b,004h		;910e
L_9110:
	or (hl)			;9110
	inc hl			;9111
	djnz L_9110		;9112
	pop bc			;9114
	pop hl			;9115
	ret			;9116
L_9117:
	xor a			;9117
	ld hl,0c2bdh		;9118
	ld b,008h		;911b
L_911D:
	or (hl)			;911d
	inc hl			;911e
	djnz L_911D		;911f
	ld hl,(0c2cdh)		;9121
	or h			;9124
	or l			;9125
	ret			;9126
L_9127:
	push hl			;9127
	call 018c4h		;9128   ; -> motor lee_variable
	ld e,a			;912b
	ld d,000h		;912c
	pop hl			;912e
	call 00a47h		;912f   ; -> motor L_0A47
	ex de,hl			;9132
	ld a,h			;9133
	or l			;9134
	ld hl,00fffh		;9135
	ret nz			;9138
	ex de,hl			;9139
	srl h		;913a
	rr l		;913c
	srl h		;913e
	rr l		;9140
	srl h		;9142
	rr l		;9144
	srl h		;9146
	rr l		;9148
	ret			;914a
L_914B:
	call L_9117		;914b
	ret z			;914e
	ld hl,(0c2bdh)		;914f
	ld de,02050h		;9152
	call L_9127		;9155
	call L_921A		;9158
	ld (0cef2h),hl		;915b
	ld de,(0ce82h)		;915e
	add hl,de			;9162
	call c,L_90EC		;9163
	ld (0ce82h),hl		;9166
	ld de,08a28h		;9169
	or a			;916c
	sbc hl,de		;916d
	jr c,L_9175		;916f
	ld (0ce82h),de		;9171
L_9175:
	ld hl,(0c2bfh)		;9175
	ld de,02050h		;9178
	call L_9127		;917b
	call L_921A		;917e
	ld (0cef8h),hl		;9181
	ld de,(0ce8bh)		;9184
	add hl,de			;9188
	call c,L_90EC		;9189
	ld (0ce8bh),hl		;918c
	ld de,08a28h		;918f
	or a			;9192
	sbc hl,de		;9193
	jr c,L_919B		;9195
	ld (0ce8bh),de		;9197
L_919B:
	ld hl,(0c2c1h)		;919b
	ld de,02050h		;919e
	call L_9127		;91a1
	call L_921A		;91a4
	ld (0cef6h),hl		;91a7
	ld de,(0ce88h)		;91aa
	add hl,de			;91ae
	call c,L_90EC		;91af
	ld (0ce88h),hl		;91b2
	ld de,08a28h		;91b5
	or a			;91b8
	sbc hl,de		;91b9
	jr c,L_91C1		;91bb
	ld (0ce88h),de		;91bd
L_91C1:
	ld hl,(0c2c3h)		;91c1
	ld de,02050h		;91c4
	call L_9127		;91c7
	call L_921A		;91ca
	ld (0cef4h),hl		;91cd
	ld de,(0ce85h)		;91d0
	add hl,de			;91d4
	call c,L_90EC		;91d5
	ld (0ce85h),hl		;91d8
	ld de,08a28h		;91db
	or a			;91de
	sbc hl,de		;91df
	jr c,L_91E7		;91e1
	ld (0ce85h),de		;91e3
L_91E7:
	ld hl,(0c2cdh)		;91e7
	ld de,02051h		;91ea
	call L_9127		;91ed
	call L_921A		;91f0
	ld (0cef0h),hl		;91f3
	ld de,(0ce8dh)		;91f6
	add hl,de			;91fa
	call c,L_90EC		;91fb
	ld (0ce8dh),hl		;91fe
	ld hl,0c2bdh		;9201
	xor a			;9204
	ld b,008h		;9205
L_9207:
	or (hl)			;9207
	inc hl			;9208
	djnz L_9207		;9209
	ld hl,(0c2cdh)		;920b
	or h			;920e
	or l			;920f
	ret z			;9210
	ld a,002h		;9211
	call 059c3h		;9213   ; -> pagina1_d1 L_59C3
	call L_85D7		;9216
	ret			;9219
L_921A:
	push bc			;921a
	push hl			;921b
	ld bc,0270fh		;921c
	or a			;921f
	sbc hl,bc		;9220
	pop hl			;9222
	pop bc			;9223
	ret c			;9224
	ld hl,0270fh		;9225
	ret			;9228
L_9229:
	call L_9231		;9229
	ret nc			;922c
	call L_9241		;922d
	ret			;9230
L_9231:
	call L_9245		;9231
	ret c			;9234
	call L_9256		;9235
	call L_92B4		;9238
	ret nc			;923b
	call L_9367		;923c
	scf			;923f
	ret			;9240
L_9241:
	call L_940E		;9241
	ret			;9244
L_9245:
	ld a,(0c762h)		;9245
	or a			;9248
	ld ix,0c800h		;9249
	ret z			;924d
	dec a			;924e
	ld ix,0ca40h		;924f
	ret z			;9253
	scf			;9254
	ret			;9255
L_9256:
	push ix		;9256
	push iy		;9258
	call L_9265		;925a
	pop iy		;925d
	pop ix		;925f
	ld (0d6e0h),a		;9261
	ret			;9264
L_9265:
	ld a,(0c762h)		;9265
	call L_92A6		;9268
	ccf			;926b
	ret nc			;926c
	ld a,(0c760h)		;926d
L_9270:
	call L_9292		;9270
	ld a,000h		;9273
	ccf			;9275
	ret nc			;9276
	inc c			;9277
	ld l,c			;9278
	ld h,000h		;9279
	add hl,hl			;927b
	add hl,hl			;927c
	add hl,hl			;927d
	add hl,hl			;927e
	add hl,hl			;927f
	push ix		;9280
	pop de			;9282
	add hl,de			;9283
	push hl			;9284
	pop iy		;9285
	ld a,(iy+006h)		;9287
	or a			;928a
	scf			;928b
	ret z			;928c
	ld a,(iy+004h)		;928d
	scf			;9290
	ret			;9291
L_9292:
	or a			;9292
	ld c,(ix+038h)		;9293
	dec a			;9296
	ret z			;9297
	ld c,(ix+03ah)		;9298
	dec a			;929b
	ret z			;929c
	ld c,(ix+03ch)		;929d
	dec a			;92a0
	ret z			;92a1
	ld c,000h		;92a2
	scf			;92a4
	ret			;92a5
L_92A6:
	ld ix,0c800h		;92a6
	or a			;92aa
	ret z			;92ab
	ld ix,0ca40h		;92ac
	dec a			;92b0
	ret z			;92b1
	scf			;92b2
	ret			;92b3
L_92B4:
	ld a,(0c801h)		;92b4
	cp 02ah		;92b7
	scf			;92b9
	ret z			;92ba
	ld a,(0c760h)		;92bb
	or a			;92be
	jr z,L_92EF		;92bf
	cp 004h		;92c1
	jr c,L_92DA		;92c3
	cp 008h		;92c5
	jr c,L_92E3		;92c7
	jr z,L_92EF		;92c9
	dec a			;92cb
	jr z,L_92E7		;92cc
	dec a			;92ce
	jr z,L_92EF		;92cf
	dec a			;92d1
	jr z,L_92EF		;92d2
	dec a			;92d4
	jr z,L_92EF		;92d5
	jp L_92EF		;92d7
L_92DA:
	call L_92F7		;92da
	jp p,L_92E8		;92dd
	jp L_92EF		;92e0
L_92E3:
	call L_92E8		;92e3
	ret			;92e6
L_92E7:
	ret			;92e7
L_92E8:
	ld a,001h		;92e8
	ld (0c761h),a		;92ea
	scf			;92ed
	ret			;92ee
L_92EF:
	xor a			;92ef
	ld (0d6e0h),a		;92f0
	ld (0c761h),a		;92f3
	ret			;92f6
L_92F7:
	ld a,001h		;92f7
	call L_95A3		;92f9

; ----------------------------------------------------------------------
; DATOS arg_92FC: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x92fc..0x92fd  (1 bytes)
DATA_arg_92FC:
	defb 005h	; 92fc

; ======================================================================
; CODIGO 0x92fd..0x9302  (5 bytes)
; ======================================================================


	ld a,001h		;92fd
	call L_95A3		;92ff

; ----------------------------------------------------------------------
; DATOS arg_9302: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x9302..0x9303  (1 bytes)
DATA_arg_9302:
	defb 006h	; 9302

; ======================================================================
; CODIGO 0x9303..0x9319  (22 bytes)
; ======================================================================


	ld a,(0c7ffh)		;9303
	or a			;9306
	jr z,$+25		;9307
	ld a,(0c2f2h)		;9309
	or a			;930c
	jr z,L_9313		;930d
	ld a,003h		;930f
	jr L_9315		;9311
L_9313:
	ld a,004h		;9313
L_9315:
	push af			;9315
	call L_95A3		;9316

; ----------------------------------------------------------------------
; DATOS arg_9319: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x9319..0x931a  (1 bytes)
DATA_arg_9319:
	defb 005h	; 9319

; ======================================================================
; CODIGO 0x931a..0x931f  (5 bytes)
; ======================================================================


	pop af			;931a
	inc a			;931b
	call L_95A3		;931c

; ----------------------------------------------------------------------
; DATOS arg_931F: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x931f..0x9320  (1 bytes)
DATA_arg_931F:
	defb 006h	; 931f

; ======================================================================
; CODIGO 0x9320..0x9326  (6 bytes)
; ======================================================================


L_9320:
	ld a,(ix+022h)		;9320
	call L_95A3		;9323

; ----------------------------------------------------------------------
; DATOS arg_9326: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x9326..0x9327  (1 bytes)
DATA_arg_9326:
	defb 000h	; 9326

; ======================================================================
; CODIGO 0x9327..0x932a  (3 bytes)
; ======================================================================


	call L_9475		;9327

; ----------------------------------------------------------------------
; DATOS arg_932A: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x932a..0x932c  (2 bytes)
DATA_arg_932A:
	defb 050h,030h	; 932a

; ======================================================================
; CODIGO 0x932c..0x932f  (3 bytes)
; ======================================================================


	call L_9475		;932c

; ----------------------------------------------------------------------
; DATOS arg_932F: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x932f..0x9331  (2 bytes)
DATA_arg_932F:
	defb 060h,040h	; 932f

; ======================================================================
; CODIGO 0x9331..0x9346  (21 bytes)
; ======================================================================


	ld a,(0c2efh)		;9331
	or a			;9334
	ret nz			;9335
	ld a,(0c2c6h)		;9336
	ld c,a			;9339
	ld a,(0c767h)		;933a
	or a			;933d
	ld a,c			;933e
	jr z,L_9343		;933f
	ld a,001h		;9341
L_9343:
	call L_95A3		;9343

; ----------------------------------------------------------------------
; DATOS arg_9346: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x9346..0x9347  (1 bytes)
DATA_arg_9346:
	defb 001h	; 9346

; ======================================================================
; CODIGO 0x9347..0x934a  (3 bytes)
; ======================================================================


	call L_9475		;9347

; ----------------------------------------------------------------------
; DATOS arg_934A: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x934a..0x934c  (2 bytes)
DATA_arg_934A:
	defb 012h,040h	; 934a

; ======================================================================
; CODIGO 0x934c..0x934f  (3 bytes)
; ======================================================================


	call L_9475		;934c

; ----------------------------------------------------------------------
; DATOS arg_934F: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x934f..0x9351  (2 bytes)
DATA_arg_934F:
	defb 083h,052h	; 934f

; ======================================================================
; CODIGO 0x9351..0x935a  (9 bytes)
; ======================================================================


	call L_9443		;9351
	ld l,a			;9354
	ld h,000h		;9355
	call L_95BF		;9357

; ----------------------------------------------------------------------
; DATOS arg_935A: Argumento en linea (1 bytes) de la llamada a 0x95BF
;   0x935a..0x935b  (1 bytes)
DATA_arg_935A:
	defb 004h	; 935a

; ======================================================================
; CODIGO 0x935b..0x935e  (3 bytes)
; ======================================================================


	call L_9475		;935b

; ----------------------------------------------------------------------
; DATOS arg_935E: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x935e..0x9360  (2 bytes)
DATA_arg_935E:
	defb 040h,063h	; 935e

; ======================================================================
; CODIGO 0x9360..0x93a9  (73 bytes)
; ======================================================================


	ret			;9360
L_9361:
	jr L_938E		;9361
L_9363:
	ld a,001h		;9363
	jr L_938E		;9365
L_9367:
	ld a,(0c801h)		;9367
	cp 02ah		;936a
	jr z,L_939C		;936c
	ld a,(0c2c7h)		;936e
	call L_93A3		;9371
	push af			;9374
	add a,00fh		;9375
	call c,L_9399		;9377
	srl a		;937a
	srl a		;937c
	srl a		;937e
	srl a		;9380
	ld b,a			;9382
L_9383:
	ld a,(0c2c7h)		;9383
	sub b			;9386
	call c,L_9397		;9387
	ld (0c2c7h),a		;938a
	pop af			;938d
L_938E:
	push af			;938e
	call L_93D6		;938f
	pop af			;9392
	call L_940F		;9393
	ret			;9396
L_9397:
	xor a			;9397
	ret			;9398
L_9399:
	ld a,0ffh		;9399
	ret			;939b
L_939C:
	ld a,001h		;939c
	push af			;939e
	ld b,001h		;939f
	jr L_9383		;93a1
L_93A3:
	or a			;93a3
	jr z,$+46		;93a4
	call L_95A3		;93a6

; ----------------------------------------------------------------------
; DATOS arg_93A9: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x93a9..0x93aa  (1 bytes)
DATA_arg_93A9:
	defb 000h	; 93a9

; ======================================================================
; CODIGO 0x93aa..0x93b2  (8 bytes)
; ======================================================================


	ld a,(0d6e0h)		;93aa
	or a			;93ad
	ret z			;93ae
	call L_95A3		;93af

; ----------------------------------------------------------------------
; DATOS arg_93B2: Argumento en linea (1 bytes) de la llamada a 0x95A3
;   0x93b2..0x93b3  (1 bytes)
DATA_arg_93B2:
	defb 001h	; 93b2

; ======================================================================
; CODIGO 0x93b3..0x93b6  (3 bytes)
; ======================================================================


	call L_9475		;93b3

; ----------------------------------------------------------------------
; DATOS arg_93B6: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x93b6..0x93b8  (2 bytes)
DATA_arg_93B6:
	defb 002h,041h	; 93b6

; ======================================================================
; CODIGO 0x93b8..0x93bb  (3 bytes)
; ======================================================================


	call L_9475		;93b8

; ----------------------------------------------------------------------
; DATOS arg_93BB: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x93bb..0x93bd  (2 bytes)
DATA_arg_93BB:
	defb 023h,052h	; 93bb

; ======================================================================
; CODIGO 0x93bd..0x93c0  (3 bytes)
; ======================================================================


	call L_9475		;93bd

; ----------------------------------------------------------------------
; DATOS arg_93C0: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x93c0..0x93c2  (2 bytes)
DATA_arg_93C0:
	defb 004h,033h	; 93c0

; ======================================================================
; CODIGO 0x93c2..0x93c8  (6 bytes)
; ======================================================================


	call L_9438		;93c2
	call L_9475		;93c5

; ----------------------------------------------------------------------
; DATOS arg_93C8: Argumento en linea (2 bytes) de la llamada a 0x9475
;   0x93c8..0x93ca  (2 bytes)
DATA_arg_93C8:
	defb 085h,004h	; 93c8

; ======================================================================
; CODIGO 0x93ca..0x93cd  (3 bytes)
; ======================================================================


	call L_95AF		;93ca

; ----------------------------------------------------------------------
; DATOS arg_93CD: Argumento en linea (1 bytes) de la llamada a 0x95AF
;   0x93cd..0x93ce  (1 bytes)
DATA_arg_93CD:
	defb 005h	; 93cd

; ======================================================================
; CODIGO 0x93ce..0x9441  (115 bytes)
; ======================================================================


	or a			;93ce
	ret nz			;93cf
	inc a			;93d0
	ret			;93d1
L_93D2:
	ld a,(0d6e0h)		;93d2
	ret			;93d5
L_93D6:
	ld h,a			;93d6
	ld l,000h		;93d7
	ld a,(0ce81h)		;93d9
	or 001h		;93dc
	ld e,a			;93de
	ld d,000h		;93df
	call 00ab2h		;93e1   ; -> motor L_0AB2
	ld a,h			;93e4
	or a			;93e5
	jr z,L_93EA		;93e6
	ld l,0ffh		;93e8
L_93EA:
	ld a,l			;93ea
	srl a		;93eb
	srl a		;93ed
	add a,010h		;93ef
	ld (0c0e1h),a		;93f1
	ret			;93f4
L_93F5:
	ld a,(0c0e1h)		;93f5
	or a			;93f8
	ret z			;93f9
	ld a,062h		;93fa
	call 00257h		;93fc   ; -> motor L_0257
	ld a,001h		;93ff
	ld (0c0e0h),a		;9401
L_9404:
	ld a,(0c0e1h)		;9404
	or a			;9407
	jr nz,L_9404		;9408
	call 04f91h		;940a   ; -> pagina1_d1 L_4F91
	ret			;940d
L_940E:
	ret			;940e
L_940F:
	push af			;940f
	call L_9431		;9410
	pop af			;9413
	or a			;9414
	ret z			;9415
	ld b,a			;9416
	ld a,(0ce81h)		;9417
	sub b			;941a
	ld (0ce81h),a		;941b
	ret nc			;941e
	ld a,(0c801h)		;941f
	cp 013h		;9422
	jr nz,L_942C		;9424
	ld a,001h		;9426
	ld (0ce81h),a		;9428
	ret			;942b
L_942C:
	xor a			;942c
	ld (0ce81h),a		;942d
	ret			;9430
L_9431:
	ld de,020fah		;9431
	call 018e1h		;9434   ; -> motor pon_variable
	ret			;9437
L_9438:
	call L_9443		;9438
	ld l,a			;943b
	ld h,000h		;943c
	call L_95BF		;943e

; ----------------------------------------------------------------------
; DATOS arg_9441: Argumento en linea (1 bytes) de la llamada a 0x95BF
;   0x9441..0x9442  (1 bytes)
DATA_arg_9441:
	defb 008h	; 9441

; ======================================================================
; CODIGO 0x9442..0x94d9  (151 bytes)
; ======================================================================


	ret			;9442
L_9443:
	push hl			;9443
	push bc			;9444
	ld a,r		;9445
	ld b,a			;9447
	ld a,(0c270h)		;9448
	add a,b			;944b
	call L_945B		;944c
	call L_945B		;944f
	ld (0c270h),a		;9452
	ld (0c272h),a		;9455
	pop bc			;9458
	pop hl			;9459
	ret			;945a
L_945B:
	ld b,a			;945b
	ld a,(0c271h)		;945c
	inc a			;945f
	ld (0c271h),a		;9460
	add a,b			;9463
	ld h,040h		;9464
	ld l,a			;9466
	add a,(hl)			;9467
	xor b			;9468
	ld c,a			;9469
	ld a,(0c270h)		;946a
	and 007h		;946d
	ld b,a			;946f
	ld a,c			;9470
L_9471:
	rrca			;9471
	djnz L_9471		;9472
	ret			;9474
L_9475:
	ld (0d684h),hl		;9475
	ex (sp),hl			;9478
	push de			;9479
	push bc			;947a
	ld e,(hl)			;947b
	inc hl			;947c
	ld d,(hl)			;947d
	inc hl			;947e
	push hl			;947f
	call L_948E		;9480
	pop hl			;9483
	pop bc			;9484
	pop de			;9485
	ex (sp),hl			;9486
	ld hl,(0d684h)		;9487
	ld a,(0d686h)		;948a
	ret			;948d
L_948E:
	exx			;948e
	ex af,af'			;948f
	push af			;9490
	push bc			;9491
	push de			;9492
	push hl			;9493
	ex af,af'			;9494
	exx			;9495
	call L_94A2		;9496
	exx			;9499
	ex af,af'			;949a
	pop hl			;949b
	pop de			;949c
	pop bc			;949d
	pop af			;949e
	ex af,af'			;949f
	exx			;94a0
	ret			;94a1
L_94A2:
	ld a,e			;94a2
	and 00fh		;94a3
	ld (0d682h),a		;94a5   ; 0xD682 sectores_trozo = A (sectores del trozo que se lee (lee_al_cartucho))
	xor e			;94a8
	rrca			;94a9
	rrca			;94aa
	rrca			;94ab
	rrca			;94ac
	ld (0d681h),a		;94ad   ; 0xD681 tmp_d680+1 = A (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	ld a,d			;94b0
	and 00fh		;94b1
	ld (0d680h),a		;94b3   ; 0xD680 tmp_d680 = A (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	xor d			;94b6
	rrca			;94b7
	rrca			;94b8
	rrca			;94b9
	rrca			;94ba
	call 009ffh		;94bb   ; -> motor salta_tabla_m
	ret nc			;94be
	sub h			;94bf
	exx			;94c0
	sub h			;94c1
	jp po,0eb94h		;94c2
	sub h			;94c5
	call p,02594h		;94c6   ; -> motor L_2594
	sub l			;94c9
	ld b,h			;94ca
	sub l			;94cb
	defb 0fdh,094h	;sub iyh		;94cc
	ld de,0cd95h		;94ce
	ld c,d			;94d1
	sub l			;94d2
	call L_95E1		;94d3
	jp L_9586		;94d6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x94d9..0x9555  (124 bytes)
DATA_94D9:
	defb 0cdh,04ah,095h,0cdh,0ech,095h,0c3h,086h,095h,03ah,080h,0d6h,0cdh,055h,095h,0c3h	; 94d9  .J.......:...U..
	defb 086h,095h,0cdh,04ah,095h,0cdh,0f8h,095h,0c3h,086h,095h,0cdh,04ah,095h,0cdh,01ah	; 94e9  ...J........J...
	defb 096h,0c3h,086h,095h,02ah,080h,0d6h,011h,000h,010h,019h,05eh,023h,056h,023h,07eh	; 94f9  ....*......^#V#~
	defb 0ebh,0cdh,058h,095h,0afh,0c3h,08ch,095h,02ah,080h,0d6h,011h,000h,010h,019h,0e5h	; 9509  ..X.....*.......
	defb 0afh,0cdh,055h,095h,0ebh,0e1h,073h,023h,072h,023h,077h,0c9h,02ah,080h,0d6h,0e5h	; 9519  ..U...s#r#w.*...
	defb 02ah,082h,0d6h,0e5h,03ah,080h,0d6h,0cdh,055h,095h,03ah,081h,0d6h,0cdh,0d1h,097h	; 9529  *...:...U.:.....
	defb 0e1h,022h,082h,0d6h,0e1h,022h,080h,0d6h,0c3h,086h,095h,0cdh,04ah,095h,0c3h,0d5h	; 9539  ."..."......J...
	defb 095h,03ah,080h,0d6h,0cdh,055h,095h,03ah,081h,0d6h,018h,010h	; 9549  .:...U.:....

; ======================================================================
; CODIGO 0x9555..0x9565  (16 bytes)
; ======================================================================


L_9555:
	call L_9575		;9555
	ld (0d690h),hl		;9558
	ld hl,00000h		;955b
	ld (0d692h),hl		;955e
	ld (0d694h),a		;9561
	ret			;9564

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9565..0x9575  (16 bytes)
DATA_9565:
	defb 0cdh,075h,095h,022h,098h,0d6h,021h,000h,000h,022h,09ah,0d6h,032h,09ch,0d6h,0c9h	; 9565  .u."..!.."..2...

; ======================================================================
; CODIGO 0x9575..0x95ca  (85 bytes)
; ======================================================================


L_9575:
	ld hl,0d6a0h		;9575
	ld c,a			;9578
	add a,a			;9579
	add a,a			;957a
	ld e,a			;957b
	ld d,000h		;957c
	add hl,de			;957e
	ld e,(hl)			;957f
	inc hl			;9580
	ld d,(hl)			;9581
	inc hl			;9582
	ld a,(hl)			;9583
	ex de,hl			;9584
	ret			;9585
L_9586:
	call L_96C0		;9586
	ld a,(0d682h)		;9589   ; A = 0xD682 sectores_trozo (sectores del trozo que se lee (lee_al_cartucho))
L_958C:
	ld hl,0d6a0h		;958c
	ld c,a			;958f
	add a,a			;9590
	add a,a			;9591
	ld e,a			;9592
	ld d,000h		;9593
	add hl,de			;9595
	ld bc,(0d690h)		;9596
	ld (hl),c			;959a
	inc hl			;959b
	ld (hl),b			;959c
	inc hl			;959d
	ld a,(0d694h)		;959e
	ld (hl),a			;95a1
	ret			;95a2
L_95A3:
	pop hl			;95a3
	ld c,(hl)			;95a4
	inc hl			;95a5
	push hl			;95a6
	ld l,a			;95a7
	ld h,000h		;95a8
	ld b,00eh		;95aa
	jp L_97A2		;95ac
L_95AF:
	pop hl			;95af
	ld c,(hl)			;95b0
	inc hl			;95b1
	push hl			;95b2
	ld b,00eh		;95b3
	call L_97AF		;95b5
	ld a,h			;95b8
	or a			;95b9
	ld a,l			;95ba
	ret z			;95bb
	ld a,0ffh		;95bc
	ret			;95be
L_95BF:
	ex de,hl			;95bf
	pop hl			;95c0
	ld c,(hl)			;95c1
	inc hl			;95c2
	push hl			;95c3
	ex de,hl			;95c4
	ld b,006h		;95c5
	jp L_97A2		;95c7

; ----------------------------------------------------------------------
; DATOS sin identificar  0x95ca..0x95d3  (9 bytes)
DATA_95CA:
	defb 0e1h,04eh,023h,0e5h,006h,006h,0c3h,0afh,097h	; 95ca  .N#......

; ======================================================================
; CODIGO 0x95d3..0x95d5  (2 bytes)
; ======================================================================


L_95D3:
	ld b,b			;95d3
	ret			;95d4

; ----------------------------------------------------------------------
; DATOS sin identificar  0x95d5..0x95e1  (12 bytes)
DATA_95D5:
	defb 0cdh,0c0h,096h,0cdh,03ch,096h,0b7h,0edh,052h,0c3h,02ah,097h	; 95d5  ....<...R.*.

; ======================================================================
; CODIGO 0x95e1..0x95ec  (11 bytes)
; ======================================================================


L_95E1:
	call L_96C0		;95e1
	call L_963C		;95e4
	or a			;95e7
	adc hl,de		;95e8
	jr $+100		;95ea

; ----------------------------------------------------------------------
; DATOS sin identificar  0x95ec..0x963c  (80 bytes)
DATA_95EC:
	defb 0cdh,0c0h,096h,0cdh,03ch,096h,0b7h,0edh,052h,03fh,018h,056h,0cdh,0c0h,096h,0cdh	; 95ec  ....<...R?.V....
	defb 0a1h,096h,0f5h,0cdh,07fh,096h,0f1h,0fch,042h,097h,03ah,09ch,0d6h,047h,03ah,094h	; 95fc  ........B.:..G:.
	defb 0d6h,080h,0ech,0d3h,095h,0c6h,001h,0ech,0d3h,095h,032h,094h,0d6h,0c9h,0cdh,0c0h	; 960c  ..........2.....
	defb 096h,0cdh,0a1h,096h,0f5h,0cdh,064h,096h,0f1h,0fch,042h,097h,03ah,09ch,0d6h,047h	; 961c  ......d...B.:..G
	defb 03ah,094h,0d6h,090h,0ech,0d3h,095h,0c6h,00eh,0ech,0d3h,095h,032h,094h,0d6h,0c9h	; 962c  :...........2...

; ======================================================================
; CODIGO 0x963c..0x9664  (40 bytes)
; ======================================================================


L_963C:
	ld hl,(0d690h)		;963c
	ld a,(0d694h)		;963f
	ld b,a			;9642
	ld de,(0d698h)		;9643
	ld a,(0d69ch)		;9647
	ld c,a			;964a
	jp L_96FF		;964b
L_964E:
	jp po,L_9656		;964e
	rr h		;9651
	rr l		;9653
	inc b			;9655
L_9656:
	ld a,b			;9656
	ld (0d690h),hl		;9657
	ld hl,00000h		;965a
	ld (0d692h),hl		;965d
	ld (0d694h),a		;9660
	ret			;9663

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9664..0x96c0  (92 bytes)
DATA_9664:
	defb 0cdh,096h,096h,0d5h,0d9h,0d1h,001h,000h,000h,0d9h,044h,04dh,011h,000h,000h,0cdh	; 9664  ..........DM....
	defb 0ech,00ah,0edh,043h,090h,0d6h,0edh,053h,092h,0d6h,0c9h,0cdh,096h,096h,0cdh,047h	; 9674  ...C...S.......G
	defb 00ah,0ebh,0cbh,03ch,0cbh,01dh,0cbh,01ah,0cbh,01bh,022h,090h,0d6h,0edh,053h,092h	; 9684  ...<......"...S.
	defb 0d6h,0c9h,0edh,05bh,090h,0d6h,02ah,098h,0d6h,029h,0ebh,029h,0c9h,03ah,091h,0d6h	; 9694  ...[..*..).).:..
	defb 047h,03ah,099h,0d6h,0a8h,0f5h,0cdh,0b8h,096h,0cdh,059h,097h,0cdh,0b8h,096h,0cdh	; 96a4  G:........Y.....
	defb 059h,097h,0f1h,0c9h,03ah,091h,0d6h,0b7h,0f0h,0c3h,042h,097h	; 96b4  Y...:.....B.

; ======================================================================
; CODIGO 0x96c0..0x9735  (117 bytes)
; ======================================================================


L_96C0:
	call L_96CC		;96c0
	call L_9759		;96c3
	call L_96CC		;96c6
	jp L_9759		;96c9
L_96CC:
	call L_978C		;96cc
	ld a,h			;96cf
	or l			;96d0
	or d			;96d1
	or e			;96d2
	jr z,L_96E3		;96d3
	ld a,h			;96d5
	or a			;96d6
	push af			;96d7
	call m,L_9742		;96d8
	call L_96EB		;96db
	pop af			;96de
	ret p			;96df
	jp L_9742		;96e0
L_96E3:
	xor a			;96e3
	ld h,a			;96e4
	ld l,a			;96e5
	ld d,a			;96e6
	ld e,a			;96e7
	jp L_9797		;96e8
L_96EB:
	call L_978C		;96eb
	call L_96F4		;96ee
	jp L_9797		;96f1
L_96F4:
	bit 6,h		;96f4
	ret nz			;96f6
	ex de,hl			;96f7
	add hl,hl			;96f8
	ex de,hl			;96f9
	adc hl,hl		;96fa
	dec a			;96fc
	jr L_96F4		;96fd
L_96FF:
	ld a,h			;96ff
	or l			;9700
	jr nz,L_9704		;9701
	ld b,c			;9703
L_9704:
	ld a,d			;9704
	or e			;9705
	jr nz,L_9709		;9706
	ld c,b			;9708
L_9709:
	ld a,b			;9709
	cp c			;970a
	call L_972A		;970b
	jp p,L_971D		;970e
	ex de,hl			;9711
	ld a,b			;9712
	ld b,c			;9713
	ld c,a			;9714
	call L_971D		;9715
	ex de,hl			;9718
	ld a,b			;9719
	ld b,c			;971a
	ld c,a			;971b
	ret			;971c
L_971D:
	ld a,b			;971d
	sub c			;971e
	or a			;971f
	ret z			;9720
L_9721:
	sra d		;9721
	rr e		;9723
	dec a			;9725
	jr nz,L_9721		;9726
	ld c,b			;9728
	ret			;9729
L_972A:
	ret po			;972a
	jp p,L_9732		;972b
	ld a,001h		;972e
	or a			;9730
	ret			;9731
L_9732:
	or 080h		;9732
	ret			;9734

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9735..0x9742  (13 bytes)
DATA_9735:
	defb 0cdh,042h,097h,0cdh,059h,097h,0cdh,042h,097h,0cdh,059h,097h,0c9h	; 9735  .B..Y..B..Y..

; ======================================================================
; CODIGO 0x9742..0x97d1  (143 bytes)
; ======================================================================


L_9742:
	call L_978F		;9742
	call L_976C		;9745
	call L_979A		;9748
	ret nc			;974b
	ld a,(0d694h)		;974c
	add a,001h		;974f
	ld (0d694h),a		;9751
	ret po			;9754
	call L_95D3		;9755
	ret			;9758
L_9759:
	ld hl,0d690h		;9759
	ld de,0d698h		;975c
	ld b,005h		;975f
L_9761:
	ld c,(hl)			;9761
	ld a,(de)			;9762
	ex de,hl			;9763
	ld (hl),c			;9764
	ld (de),a			;9765
	ex de,hl			;9766
	inc hl			;9767
	inc de			;9768
	djnz L_9761		;9769
	ret			;976b
L_976C:
	scf			;976c
	ld a,e			;976d
	cpl			;976e
	adc a,000h		;976f
	ld e,a			;9771
	ld a,d			;9772
	cpl			;9773
	adc a,000h		;9774
	ld d,a			;9776
	ld a,l			;9777
	cpl			;9778
	adc a,000h		;9779
	ld l,a			;977b
	ld a,h			;977c
	cpl			;977d
	adc a,000h		;977e
	ld h,a			;9780
	ret po			;9781
	srl h		;9782
	rr l		;9784
	rr d		;9786
	rr e		;9788
	scf			;978a
	ret			;978b
L_978C:
	ld a,(0d694h)		;978c
L_978F:
	ld hl,(0d690h)		;978f
	ld de,(0d692h)		;9792
	ret			;9796
L_9797:
	ld (0d694h),a		;9797
L_979A:
	ld (0d690h),hl		;979a
	ld (0d692h),de		;979d
	ret			;97a1
L_97A2:
	push bc			;97a2
	ld a,b			;97a3
	ld de,00000h		;97a4
	call L_9797		;97a7
	pop bc			;97aa
	ld a,c			;97ab
	jp L_958C		;97ac
L_97AF:
	push bc			;97af
	ld a,c			;97b0
	call L_9555		;97b1
	call L_96CC		;97b4
	call L_978C		;97b7
	pop bc			;97ba
	sub b			;97bb
	call pe,L_97CD		;97bc
	ret z			;97bf
	jp p,L_97CD		;97c0
	neg		;97c3
L_97C5:
	sra h		;97c5
	rr l		;97c7
	dec a			;97c9
	jr nz,L_97C5		;97ca
	ret			;97cc
L_97CD:
	xor a			;97cd
	ld h,a			;97ce
	ld l,a			;97cf
	ret			;97d0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x97d1..0x9b9c  (971 bytes)
DATA_97D1:
	defb 0f5h,03eh,009h,0cdh,08ch,095h,0f1h,021h,08ah,098h,0cdh,010h,00ah,0cdh,0e5h,097h	; 97d1  .>.....!........
	defb 0cdh,056h,098h,0c9h,022h,0e2h,0d6h,021h,000h,080h,0cdh,0bfh,095h,00fh,0cdh,037h	; 97e1  .V.."..!.......7
	defb 098h,0cdh,075h,094h,0a0h,069h,0fah,021h,098h,0cdh,02ch,098h,0cdh,037h,098h,0cdh	; 97f1  ..u..i.!..,..7..
	defb 075h,094h,0a0h,06fh,028h,009h,0cdh,075h,094h,0a0h,069h,0f2h,0fah,097h,0c9h,0cdh	; 9801  u..o(..u..i.....
	defb 075h,094h,00ah,02ch,0cdh,075h,094h,00bh,02dh,021h,0ffh,07fh,0cdh,0bfh,095h,00ah	; 9811  u..,.u..-!......
	defb 0cdh,02ch,098h,021h,001h,080h,0cdh,0bfh,095h,00ch,0c9h,0cdh,075h,094h,00ch,02ah	; 9821  .,.!........u..*
	defb 0cdh,075h,094h,00dh,02bh,0c9h,02ah,0e2h,0d6h,05eh,023h,056h,023h,0ebh,0d5h,0cdh	; 9831  .u..+.*..^#V#...
	defb 0bfh,095h,00ah,0d1h,0ebh,05eh,023h,056h,0ebh,0d5h,0cdh,0bfh,095h,00bh,0d1h,0ebh	; 9841  .....^#V........
	defb 023h,022h,0e2h,0d6h,0c9h,0cdh,05eh,098h,0cdh,0cah,095h,00fh,0c9h,0cdh,075h,094h	; 9851  #"....^.......u.
	defb 0d0h,06bh,028h,01fh,0cdh,075h,094h,0deh,01bh,0cdh,075h,094h,0cfh,01ah,0cdh,075h	; 9861  .k(..u....u....u
	defb 094h,0feh,04eh,0cdh,075h,094h,0cfh,019h,0cdh,075h,094h,0feh,03eh,0cdh,075h,094h	; 9871  ..N.u....u..>.u.
	defb 0dfh,00eh,0c9h,0cdh,075h,094h,00fh,02bh,0c9h,0b0h,098h,0d0h,098h,0f0h,098h,008h	; 9881  ....u..+........
	defb 099h,02ch,099h,04ch,099h,078h,099h,088h,099h,0a8h,099h,0c8h,099h,0e0h,099h,0f4h	; 9891  .,.L.x..........
	defb 099h,000h,09ah,020h,09ah,030h,09ah,044h,09ah,010h,09ah,000h,080h,000h,080h,000h	; 98a1  ... .0.D........
	defb 000h,000h,001h,080h,000h,0f8h,000h,0c0h,000h,0e0h,000h,0e0h,000h,0a0h,000h,000h	; 98b1  ................
	defb 001h,080h,000h,080h,001h,020h,000h,000h,002h,000h,000h,000h,080h,000h,080h,000h	; 98c1  ..... ..........
	defb 000h,000h,001h,080h,000h,0f8h,000h,0c0h,000h,0e0h,000h,0e0h,000h,0a0h,000h,000h	; 98d1  ................
	defb 001h,080h,000h,080h,001h,020h,000h,000h,002h,000h,000h,000h,080h,000h,080h,000h	; 98e1  ..... ..........
	defb 000h,000h,000h,0c0h,000h,040h,000h,040h,001h,080h,000h,000h,002h,000h,001h,000h	; 98f1  .....@.@........
	defb 070h,000h,070h,000h,080h,000h,080h,000h,000h,020h,000h,060h,000h,080h,000h,070h	; 9901  p.p...... .`...p
	defb 000h,092h,000h,0a0h,000h,0a4h,000h,0b8h,000h,0b0h,000h,0c8h,000h,0c8h,000h,0d8h	; 9911  ................
	defb 000h,0ech,000h,000h,001h,000h,001h,000h,080h,000h,080h,000h,000h,000h,001h,080h	; 9921  ................
	defb 000h,0f8h,000h,0c0h,000h,0e0h,000h,0e0h,000h,0a0h,000h,000h,001h,080h,000h,080h	; 9931  ................
	defb 001h,020h,000h,000h,002h,000h,000h,000h,080h,000h,080h,020h,000h,00ch,000h,040h	; 9941  . ......... ...@
	defb 000h,019h,000h,080h,000h,033h,000h,0c0h,000h,04ch,000h,000h,001h,066h,000h,020h	; 9951  .....3...L...f.
	defb 001h,080h,000h,040h,001h,0b3h,000h,080h,001h,0d9h,000h,000h,002h,0e6h,000h,000h	; 9961  ...@............
	defb 004h,0f3h,000h,000h,080h,000h,080h,000h,000h,000h,000h,080h,000h,090h,000h,000h	; 9971  ................
	defb 001h,000h,001h,000h,080h,000h,080h,000h,0f8h,020h,000h,000h,0fch,080h,000h,000h	; 9981  ......... ......
	defb 000h,000h,001h,000h,002h,080h,001h,000h,004h,000h,002h,000h,006h,000h,004h,000h	; 9991  ................
	defb 008h,000h,008h,000h,080h,000h,080h,000h,000h,000h,000h,020h,000h,010h,000h,040h	; 99a1  ........... ...@
	defb 000h,020h,000h,080h,000h,040h,000h,000h,001h,080h,000h,000h,002h,0b0h,000h,000h	; 99b1  . ...@..........
	defb 004h,0f0h,000h,000h,080h,000h,080h,000h,0f8h,010h,000h,000h,0feh,040h,000h,000h	; 99c1  .............@..
	defb 000h,080h,000h,000h,002h,0c0h,000h,000h,008h,0f0h,000h,000h,080h,000h,080h,000h	; 99d1  ................
	defb 000h,040h,000h,000h,001h,080h,000h,000h,002h,000h,001h,000h,070h,000h,070h,000h	; 99e1  .@..........p.p.
	defb 080h,000h,080h,000h,000h,080h,000h,000h,001h,000h,001h,000h,080h,000h,080h,000h	; 99f1  ................
	defb 0f9h,000h,001h,000h,000h,000h,003h,000h,007h,000h,006h,000h,080h,000h,080h,000h	; 9a01  ................
	defb 001h,000h,002h,000h,020h,000h,001h,000h,040h,000h,0feh,000h,080h,000h,080h,000h	; 9a11  .... ...@.......
	defb 0f9h,000h,002h,000h,000h,000h,003h,000h,007h,000h,005h,000h,080h,000h,080h,000h	; 9a21  ................
	defb 0f8h,080h,000h,000h,000h,000h,004h,000h,004h,000h,008h,000h,00ch,000h,010h,000h	; 9a31  ................
	defb 080h,000h,080h,000h,0fch,000h,002h,000h,000h,000h,001h,000h,004h,080h,000h,000h	; 9a41  ................
	defb 008h,040h,000h,000h,010h,010h,000h,000h,080h,000h,080h,031h,037h,074h,087h,056h	; 9a51  .@.........17t.V
	defb 031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h	; 9a61  17t.V17t.V17t.V1
	defb 037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h	; 9a71  7t.V17t.V17t.V17
	defb 074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h	; 9a81  t.V17t.V17t.V17t
	defb 087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h	; 9a91  .V17t.V17t.V17t.
	defb 056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h	; 9aa1  V17t.V17t.V17t.V
	defb 031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h	; 9ab1  17t.V17t.V17t.V1
	defb 037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h	; 9ac1  7t.V17t.V17t.V17
	defb 074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h	; 9ad1  t.V17t.V17t.V17t
	defb 087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h	; 9ae1  .V17t.V17t.V17t.
	defb 056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h	; 9af1  V17t.V17t.V17t.V
	defb 031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h	; 9b01  17t.V17t.V17t.V1
	defb 037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h	; 9b11  7t.V17t.V17t.V17
	defb 074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h	; 9b21  t.V17t.V17t.V17t
	defb 087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h	; 9b31  .V17t.V17t.V17t.
	defb 056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h	; 9b41  V17t.V17t.V17t.V
	defb 031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h	; 9b51  17t.V17t.V17t.V1
	defb 037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h	; 9b61  7t.V17t.V17t.V17
	defb 074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h	; 9b71  t.V17t.V17t.V17t
	defb 087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h	; 9b81  .V17t.V17t.V17t.
	defb 056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h	; 9b91  V17t.V17t.V

; ======================================================================
; CODIGO 0x9b9c..0x9d08  (364 bytes)
; ======================================================================


L_9B9C:
	xor a			;9b9c
	ld de,02090h		;9b9d
	call 018e1h		;9ba0   ; -> motor pon_variable
	xor a			;9ba3
	ld de,02094h		;9ba4
	call 018e1h		;9ba7   ; -> motor pon_variable
	xor a			;9baa
	ld de,02092h		;9bab
	call 018e1h		;9bae   ; -> motor pon_variable
	xor a			;9bb1
	ld de,02093h		;9bb2
	call 018e1h		;9bb5   ; -> motor pon_variable
	xor a			;9bb8
	ld de,02091h		;9bb9
	call 018e1h		;9bbc   ; -> motor pon_variable
	ret			;9bbf
L_9BC0:
	call L_9C7C		;9bc0
	ld b,000h		;9bc3
	ld de,02090h		;9bc5
	push bc			;9bc8
	call 018c4h		;9bc9   ; -> motor lee_variable
	pop bc			;9bcc
	ld c,a			;9bcd
	ld a,(ix+020h)		;9bce
	sub (ix+030h)		;9bd1
	add a,c			;9bd4
	call c,L_9C8A		;9bd5
	push af			;9bd8
	or b			;9bd9
	ld b,a			;9bda
	pop af			;9bdb
	ld de,02090h		;9bdc
	push bc			;9bdf
	call 018e1h		;9be0   ; -> motor pon_variable
	pop bc			;9be3
	ld de,02094h		;9be4
	push bc			;9be7
	call 018c4h		;9be8   ; -> motor lee_variable
	pop bc			;9beb
	ld c,a			;9bec
	ld a,(ix+01bh)		;9bed
	add a,c			;9bf0
	call c,L_9C8A		;9bf1
	push af			;9bf4
	or b			;9bf5
	ld b,a			;9bf6
	pop af			;9bf7
	ld de,02094h		;9bf8
	push bc			;9bfb
	call 018e1h		;9bfc   ; -> motor pon_variable
	pop bc			;9bff
	ld de,02092h		;9c00
	push bc			;9c03
	call 018c4h		;9c04   ; -> motor lee_variable
	pop bc			;9c07
	ld c,a			;9c08
	ld a,(ix+022h)		;9c09
	sub (ix+032h)		;9c0c
	add a,c			;9c0f
	call c,L_9C8A		;9c10
	push af			;9c13
	or b			;9c14
	ld b,a			;9c15
	pop af			;9c16
	ld de,02092h		;9c17
	push bc			;9c1a
	call 018e1h		;9c1b   ; -> motor pon_variable
	pop bc			;9c1e
	ld de,02093h		;9c1f
	push bc			;9c22
	call 018c4h		;9c23   ; -> motor lee_variable
	pop bc			;9c26
	ld c,a			;9c27
	ld a,(ix+023h)		;9c28
	sub (ix+033h)		;9c2b
	add a,c			;9c2e
	call c,L_9C8A		;9c2f
	push af			;9c32
	or b			;9c33
	ld b,a			;9c34
	pop af			;9c35
	ld de,02093h		;9c36
	push bc			;9c39
	call 018e1h		;9c3a   ; -> motor pon_variable
	pop bc			;9c3d
	ld de,02091h		;9c3e
	push bc			;9c41
	call 018c4h		;9c42   ; -> motor lee_variable
	pop bc			;9c45
	ld c,a			;9c46
	ld a,(ix+021h)		;9c47
	sub (ix+031h)		;9c4a
	add a,c			;9c4d
	call c,L_9C8A		;9c4e
	push af			;9c51
	or b			;9c52
	ld b,a			;9c53
	pop af			;9c54
	ld de,02091h		;9c55
	push bc			;9c58
	call 018e1h		;9c59   ; -> motor pon_variable
	pop bc			;9c5c
	xor a			;9c5d
	ld (0c2cfh),a		;9c5e
	ld a,b			;9c61
	or a			;9c62
	ret z			;9c63
	bit 6,(ix+01ch)		;9c64
	ret nz			;9c68
	ld a,001h		;9c69
	ld (0c2cfh),a		;9c6b
	ret			;9c6e
L_9C6F:
	call L_9C7C		;9c6f
	bit 6,(ix+01ch)		;9c72
	ret z			;9c76
	xor a			;9c77
	ld (0c2cfh),a		;9c78
	ret			;9c7b
L_9C7C:
	ld a,(0c2bch)		;9c7c
	ld ix,0c800h		;9c7f
	or a			;9c83
	ret z			;9c84
	ld ix,0ca40h		;9c85
	ret			;9c89
L_9C8A:
	ld a,0ffh		;9c8a
	ret			;9c8c
L_9C8D:
	push hl			;9c8d
	push de			;9c8e
	push bc			;9c8f
	push ix		;9c90
	push af			;9c92
	call L_9C9D		;9c93
	pop af			;9c96
	pop ix		;9c97
	pop bc			;9c99
	pop de			;9c9a
	pop hl			;9c9b
	ret			;9c9c
L_9C9D:
	ld a,(0c766h)		;9c9d
	or a			;9ca0
	ld ix,0c800h		;9ca1
	ld c,000h		;9ca5
	jr nz,L_9CD2		;9ca7
	ld a,(0c800h)		;9ca9
	or a			;9cac
	ld ix,0ca40h		;9cad
	inc bc			;9cb1
	jr z,L_9CD2		;9cb2
	ld a,(0ca40h)		;9cb4
	or a			;9cb7
	ld ix,0c800h		;9cb8
	dec bc			;9cbc
	jr nz,L_9CCA		;9cbd
	push bc			;9cbf
	push ix		;9cc0
	call L_9CE4		;9cc2
	pop ix		;9cc5
	pop bc			;9cc7
	jr L_9CD2		;9cc8
L_9CCA:
	call L_9CE4		;9cca
	ret nc			;9ccd
	ld c,d			;9cce
	call L_9D14		;9ccf
L_9CD2:
	ld a,(ix+001h)		;9cd2
	or a			;9cd5
	ret z			;9cd6
	ld a,(0c2bch)		;9cd7
	cp c			;9cda
	ret z			;9cdb
	ld a,c			;9cdc
	ld (0c2bch),a		;9cdd
	call 04f98h		;9ce0   ; -> pagina1_d1 L_4F98
	ret			;9ce3
L_9CE4:
	ld a,(0c2a5h)		;9ce4
	ld e,a			;9ce7
	ld d,000h		;9ce8
	ld hl,09d08h		;9cea
	add hl,de			;9ced
	ld b,(hl)			;9cee
	ld a,(0c7e5h)		;9cef
	cp 010h		;9cf2
	ld d,001h		;9cf4
	jr nc,L_9CFD		;9cf6
	add a,b			;9cf8
	cp 00fh		;9cf9
	ret nc			;9cfb
	dec d			;9cfc
L_9CFD:
	ld a,(0c2cbh)		;9cfd
	cp d			;9d00
	ret z			;9d01
	ld a,d			;9d02
	ld (0c2cbh),a		;9d03
	scf			;9d06
	ret			;9d07

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9d08..0x9d14  (12 bytes)
DATA_9D08:
	defb 001h,001h,001h,001h,002h,001h,002h,002h,002h,003h,001h,003h	; 9d08  ............

; ======================================================================
; CODIGO 0x9d14..0x9fda  (710 bytes)
; ======================================================================


L_9D14:
	ld a,(0c803h)		;9d14
	cp 010h		;9d17
	ld a,c			;9d19
	ld b,000h		;9d1a
	sbc a,b			;9d1c
	ld ix,0ca40h		;9d1d
	ld c,001h		;9d21
	ret z			;9d23
	ld ix,0c800h		;9d24
	dec c			;9d28
	ret			;9d29
L_9D2A:
	call L_9E44		;9d2a
	ret z			;9d2d
	push hl			;9d2e
	pop ix		;9d2f
	call L_9EA9		;9d31
	ld a,0ffh		;9d34
	jp nc,L_9DE6		;9d36
	call L_9EFE		;9d39
	ld b,040h		;9d3c
	ld a,(0c705h)		;9d3e
	cp c			;9d41
	jr nz,L_9D49		;9d42
	call L_9EFA		;9d44
	ld b,046h		;9d47
L_9D49:
	ld a,c			;9d49
	ld (0c700h),a		;9d4a
	ld (0c705h),a		;9d4d
	call 04b9dh		;9d50   ; -> pagina1_d1 L_4B9D
	ld (0c2a1h),hl		;9d53
	call L_9E19		;9d56
	ld (0c702h),a		;9d59
	push ix		;9d5c
	pop de			;9d5e
	ld l,c			;9d5f
	ld h,000h		;9d60
	add hl,hl			;9d62
	add hl,hl			;9d63
	add hl,hl			;9d64
	add hl,hl			;9d65
	add hl,hl			;9d66
	add hl,de			;9d67
	ex de,hl			;9d68
	ld a,b			;9d69
	call 009fah		;9d6a   ; -> motor suma_a_de_m
	push de			;9d6d
	ld hl,0c150h		;9d6e
	ld bc,00300h		;9d71
	ld de,0c708h		;9d74
L_9D77:
	ld a,(hl)			;9d77
	inc a			;9d78
	jr z,L_9D8B		;9d79
	ld a,(hl)			;9d7b
	push de			;9d7c
	push hl			;9d7d
	call L_839F		;9d7e
	ld a,d			;9d81
	or e			;9d82
	pop hl			;9d83
	pop de			;9d84
	jr z,L_9D8B		;9d85
	inc c			;9d87
	ld a,(hl)			;9d88
	ld (de),a			;9d89
	inc de			;9d8a
L_9D8B:
	inc hl			;9d8b
	djnz L_9D77		;9d8c
	pop de			;9d8e
	ld a,c			;9d8f
	and a			;9d90
	jr z,L_9DF2		;9d91
	dec a			;9d93
	ld a,(0c708h)		;9d94
	jr z,L_9DE6		;9d97
	ld b,c			;9d99
	ld hl,0c708h		;9d9a
	exx			;9d9d
	ld hl,0c720h		;9d9e
	ld de,0c740h		;9da1
	ld c,000h		;9da4
	exx			;9da6
L_9DA7:
	push bc			;9da7
	ld a,(hl)			;9da8
	push hl			;9da9
	call L_9DF6		;9daa
	exx			;9dad
	ld (hl),a			;9dae
	inc hl			;9daf
	ld a,c			;9db0
	ld (de),a			;9db1
	inc de			;9db2
	inc c			;9db3
	exx			;9db4
	pop hl			;9db5
	inc hl			;9db6
	pop bc			;9db7
	djnz L_9DA7		;9db8
	push bc			;9dba
	call L_9F57		;9dbb
	pop bc			;9dbe
	ld hl,0c720h		;9dbf
	ld de,0c740h		;9dc2
	ld b,c			;9dc5
	dec b			;9dc6
	ld a,(de)			;9dc7
	ld c,a			;9dc8
	ld a,(hl)			;9dc9
L_9DCA:
	inc hl			;9dca
	inc de			;9dcb
	cp (hl)			;9dcc
	jr z,L_9E25		;9dcd
	jr c,L_9DD4		;9dcf
	ld a,(de)			;9dd1
	ld c,a			;9dd2
	ld a,(hl)			;9dd3
L_9DD4:
	djnz L_9DCA		;9dd4
	ld a,c			;9dd6
	ld hl,0c708h		;9dd7
	call 009f5h		;9dda   ; -> motor suma_a_hl_m
	ld a,(hl)			;9ddd
	push af			;9dde
	call 06e5bh		;9ddf   ; -> pagina1_d1 L_6E5B
	ld (0c2a1h),hl		;9de2
	pop af			;9de5
L_9DE6:
	ld (0c701h),a		;9de6
	cp 0feh		;9de9
	jr nz,L_9DEE		;9deb
	inc a			;9ded
L_9DEE:
	ld (0c2a5h),a		;9dee
	ret			;9df1
L_9DF2:
	ld a,0feh		;9df2
	jr L_9DE6		;9df4
L_9DF6:
	ld (0c2a5h),a		;9df6
	ld iy,0c780h		;9df9
	ld (iy+010h),a		;9dfd
	ld hl,(0c2a1h)		;9e00
	call 06e5bh		;9e03   ; -> pagina1_d1 L_6E5B
	ld (iy+01eh),l		;9e06
	ld (iy+01fh),h		;9e09
	call L_8A1B		;9e0c
	push ix		;9e0f
	pop hl			;9e11
	ld a,030h		;9e12
	call 009f5h		;9e14   ; -> motor suma_a_hl_m
	ld a,(hl)			;9e17
	ret			;9e18
L_9E19:
	push ix		;9e19
	pop hl			;9e1b
	ld de,0c800h		;9e1c
	xor a			;9e1f
	sbc hl,de		;9e20
	ret z			;9e22
	inc a			;9e23
	ret			;9e24
L_9E25:
	push hl			;9e25
	push de			;9e26
	ld a,c			;9e27
	ld hl,0c708h		;9e28
	call 009f5h		;9e2b   ; -> motor suma_a_hl_m
	ld a,(hl)			;9e2e
	push af			;9e2f
	ld a,(de)			;9e30
	ld hl,0c708h		;9e31
	call 009f5h		;9e34   ; -> motor suma_a_hl_m
	ld a,(hl)			;9e37
	pop hl			;9e38
	cp h			;9e39
	pop de			;9e3a
	pop hl			;9e3b
	jr c,L_9E41		;9e3c
	ld a,(de)			;9e3e
	ld c,a			;9e3f
	ld a,(hl)			;9e40
L_9E41:
	jp L_9DD4		;9e41
L_9E44:
	call L_9E7D		;9e44
	ld a,b			;9e47
	ld (0c703h),a		;9e48
	ld a,c			;9e4b
	and a			;9e4c
	ret z			;9e4d
	cp 003h		;9e4e
	jr z,L_9E58		;9e50
	rra			;9e52
	ret c			;9e53
L_9E54:
	ex de,hl			;9e54
	or 001h		;9e55
	ret			;9e57
L_9E58:
	push hl			;9e58
	push de			;9e59
	ld a,020h		;9e5a
	call 009f5h		;9e5c   ; -> motor suma_a_hl_m
	ld a,020h		;9e5f
	call 009fah		;9e61   ; -> motor suma_a_de_m
	ld a,(de)			;9e64
	cp (hl)			;9e65
	pop de			;9e66
	pop hl			;9e67
	jr z,L_9E75		;9e68
	call nc,L_9E54		;9e6a
	call L_9443		;9e6d
	and 003h		;9e70
	ret nz			;9e72
	jr L_9E54		;9e73
L_9E75:
	call L_9443		;9e75
	or a			;9e78
	rra			;9e79
	ret c			;9e7a
	jr L_9E54		;9e7b
L_9E7D:
	ld a,(0c766h)		;9e7d
	push af			;9e80
	xor a			;9e81
	ld (0c766h),a		;9e82
	call L_9E8D		;9e85
	pop af			;9e88
	ld (0c766h),a		;9e89
	ret			;9e8c
L_9E8D:
	ld hl,0c800h		;9e8d
	ld de,0ca40h		;9e90
	ld bc,00000h		;9e93
	ld a,(hl)			;9e96
	and a			;9e97
	jr z,L_9E9D		;9e98
	inc b			;9e9a
	set 0,c		;9e9b
L_9E9D:
	ld a,(0c766h)		;9e9d
	or a			;9ea0
	ret nz			;9ea1
	ld a,(de)			;9ea2
	and a			;9ea3
	ret z			;9ea4
	inc b			;9ea5
	set 1,c		;9ea6
	ret			;9ea8
L_9EA9:
	call L_9ED1		;9ea9
	ret c			;9eac
	ld a,(0c703h)		;9ead
	dec a			;9eb0
	jr z,L_9ECA		;9eb1
	push ix		;9eb3
	pop hl			;9eb5
	ld de,0c800h		;9eb6
	or a			;9eb9
	sbc hl,de		;9eba
	ld ix,0ca40h		;9ebc
	jr z,L_9EC6		;9ec0
	ld ix,0c800h		;9ec2
L_9EC6:
	call L_9ED1		;9ec6
	ret c			;9ec9
L_9ECA:
	ld a,001h		;9eca
	ld (0c704h),a		;9ecc
	or a			;9ecf
	ret			;9ed0
L_9ED1:
	ld a,(ix+001h)		;9ed1
	call L_9EE7		;9ed4
	ld a,(hl)			;9ed7
L_9ED8:
	rra			;9ed8
	djnz L_9ED8		;9ed9
	ret			;9edb
L_9EDC:
	call L_9EE7		;9edc
	xor a			;9edf
	scf			;9ee0
L_9EE1:
	rla			;9ee1
	djnz L_9EE1		;9ee2
	or (hl)			;9ee4
	ld (hl),a			;9ee5
	ret			;9ee6
L_9EE7:
	dec a			;9ee7
	ld c,a			;9ee8
	rrca			;9ee9
	rrca			;9eea
	rrca			;9eeb
	and 00fh		;9eec
	ld hl,0c220h		;9eee
	call 009f5h		;9ef1   ; -> motor suma_a_hl_m
	ld a,c			;9ef4
	and 007h		;9ef5
	inc a			;9ef7
	ld b,a			;9ef8
	ret			;9ef9
L_9EFA:
	ld a,046h		;9efa
	jr L_9F00		;9efc
L_9EFE:
	ld a,040h		;9efe
L_9F00:
	ld hl,0c720h		;9f00
	ld de,0c721h		;9f03
	ld bc,0003fh		;9f06
	ld (hl),000h		;9f09
	ldir		;9f0b
	ld b,(ix+016h)		;9f0d
	push ix		;9f10
	pop de			;9f12
	call 009fah		;9f13   ; -> motor suma_a_de_m
	ld hl,0c720h		;9f16
	exx			;9f19
	ld hl,0c740h		;9f1a
	exx			;9f1d
	ld c,001h		;9f1e
L_9F20:
	ld a,(de)			;9f20
	and a			;9f21
	jr z,L_9F2B		;9f22
	ld (hl),a			;9f24
	inc hl			;9f25
	ld a,c			;9f26
	exx			;9f27
	ld (hl),a			;9f28
	inc hl			;9f29
	exx			;9f2a
L_9F2B:
	ld a,020h		;9f2b
	call 009fah		;9f2d   ; -> motor suma_a_de_m
	inc c			;9f30
	djnz L_9F20		;9f31
	dec c			;9f33
	call L_9F3C		;9f34
	ld a,(0c740h)		;9f37
	ld c,a			;9f3a
	ret			;9f3b
L_9F3C:
	ld hl,0c721h		;9f3c
	ld (0d680h),hl		;9f3f   ; 0xD680 tmp_d680 = HL (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	ld hl,0c720h		;9f42
	ld (0d682h),hl		;9f45   ; 0xD682 sectores_trozo = HL (sectores del trozo que se lee (lee_al_cartucho))
	ld hl,0c741h		;9f48
	ld (0d684h),hl		;9f4b
	ld hl,0c740h		;9f4e
	ld (0d686h),hl		;9f51
	xor a			;9f54
	jr L_9F71		;9f55
L_9F57:
	ld hl,0c741h		;9f57
	ld (0d680h),hl		;9f5a   ; 0xD680 tmp_d680 = HL (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	ld hl,0c740h		;9f5d
	ld (0d682h),hl		;9f60   ; 0xD682 sectores_trozo = HL (sectores del trozo que se lee (lee_al_cartucho))
	ld hl,0c721h		;9f63
	ld (0d684h),hl		;9f66
	ld hl,0c720h		;9f69
	ld (0d686h),hl		;9f6c
	ld a,001h		;9f6f
L_9F71:
	ld (0d688h),a		;9f71
	ld b,c			;9f74
	dec b			;9f75
	ret z			;9f76
L_9F77:
	push bc			;9f77
	ld hl,(0d680h)		;9f78   ; HL = 0xD680 tmp_d680 (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	ld de,(0d682h)		;9f7b   ; DE = 0xD682 sectores_trozo (sectores del trozo que se lee (lee_al_cartucho))
	exx			;9f7f
	ld hl,(0d684h)		;9f80
	ld de,(0d686h)		;9f83
	exx			;9f87
	ld b,c			;9f88
	dec b			;9f89
L_9F8A:
	call L_9F99		;9f8a
	inc hl			;9f8d
	inc de			;9f8e
	exx			;9f8f
	inc hl			;9f90
	inc de			;9f91
	exx			;9f92
	djnz L_9F8A		;9f93
	pop bc			;9f95
	djnz L_9F77		;9f96
	ret			;9f98
L_9F99:
	ld a,(0d688h)		;9f99
	and a			;9f9c
	ld a,(de)			;9f9d
	jr nz,L_9FAB		;9f9e
	cp (hl)			;9fa0
	ret nc			;9fa1
L_9FA2:
	call L_9FAF		;9fa2
	exx			;9fa5
	call L_9FAF		;9fa6
	exx			;9fa9
	ret			;9faa
L_9FAB:
	cp (hl)			;9fab
	ret c			;9fac
	jr L_9FA2		;9fad
L_9FAF:
	ld c,(hl)			;9faf
	ld a,(de)			;9fb0
	ld (hl),a			;9fb1
	ld a,c			;9fb2
	ld (de),a			;9fb3
	ret			;9fb4
L_9FB5:
	call L_9245		;9fb5
	ld a,(ix+017h)		;9fb8
	or a			;9fbb
	jr nz,L_9FC5		;9fbc
	call L_A039		;9fbe
	call L_A2B4		;9fc1
	ret			;9fc4
L_9FC5:
	dec a			;9fc5
	ld (ix+017h),a		;9fc6
	ld a,(0c2fbh)		;9fc9
	or a			;9fcc
	jr z,L_9FD3		;9fcd
	xor a			;9fcf
	ld (ix+017h),a		;9fd0
L_9FD3:
	ld (0c760h),a		;9fd3
	ld (0c761h),a		;9fd6
	ret			;9fd9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9fda..0x9ffc  (34 bytes)
DATA_9FDA:
	defb 0cdh,071h,044h,038h,017h,0ddh,07eh,028h,0cbh,03fh,0cbh,03fh,0ddh,0beh,020h,030h	; 9fda  .qD8..~(.?.?.. 0
	defb 00bh,0ddh,07eh,02ch,0cbh,03fh,0cbh,03fh,0ddh,0beh,024h,0d0h,03eh,00ch,032h,060h	; 9fea  ..~,.?.?..$.>.2`
	defb 0c7h,0c9h	; 9ffa

; ======================================================================
; CODIGO 0x9ffc..0xa194  (408 bytes)
; ======================================================================


L_9FFC:
	call L_9E8D		;9ffc
	ld a,b			;9fff
	dec a			;a000
	jr z,L_A011		;a001
	ld hl,0c763h		;a003
	ld a,(hl)			;a006
	and a			;a007
	jr nz,L_A024		;a008
	ld (hl),001h		;a00a
	call L_9443		;a00c
	jr L_A012		;a00f
L_A011:
	ld a,c			;a011
L_A012:
	ld ix,0c800h		;a012
	rra			;a016
	ld a,000h		;a017
	jr c,L_A020		;a019
	ld ix,0ca40h		;a01b
	inc a			;a01f
L_A020:
	ld (0c762h),a		;a020
	ret			;a023
L_A024:
	ld hl,0c762h		;a024
	ld a,(hl)			;a027
	xor 001h		;a028
	ld (hl),a			;a02a
	ld ix,0c800h		;a02b
	jr z,L_A035		;a02f
	ld ix,0ca40h		;a031
L_A035:
	inc hl			;a035
	ld (hl),000h		;a036
	ret			;a038
L_A039:
	ld a,(ix+001h)		;a039
	cp 02ah		;a03c
	jr z,L_A072		;a03e
	cp 028h		;a040
	jr z,L_A08F		;a042
	cp 029h		;a044
	jr z,L_A08F		;a046
	cp 02fh		;a048
	jr z,L_A09E		;a04a
	call L_A156		;a04c
	ret c			;a04f
	ld a,(ix+013h)		;a050
	and a			;a053
	ld a,000h		;a054
	jp nz,L_A18F		;a056
L_A059:
	call L_A1E0		;a059
	ld a,(hl)			;a05c
	rla			;a05d
	jr c,L_A077		;a05e
	rla			;a060
	jp c,L_A10A		;a061
	ld a,(hl)			;a064
	and 03fh		;a065
	ld c,a			;a067
	cp 004h		;a068
	jr nc,L_A0DF		;a06a
	call L_A0AA		;a06c
	jp L_A18F		;a06f
L_A072:
	ld a,00bh		;a072
	jp L_A18F		;a074
L_A077:
	call L_9443		;a077
	and 003h		;a07a
	jr nz,L_A07F		;a07c
	inc a			;a07e
L_A07F:
	ld b,a			;a07f
	call L_A138		;a080
	ld a,c			;a083
	cp b			;a084
	jr nc,L_A088		;a085
	ld b,c			;a087
L_A088:
	ld a,b			;a088
	call L_A0AA		;a089
	jp L_A18F		;a08c
L_A08F:
	ld hl,0c770h		;a08f
	ld a,(hl)			;a092
	and a			;a093
	jr z,L_A059		;a094
	dec (hl)			;a096
	jr nz,L_A059		;a097
	ld a,00ah		;a099
	jp L_A18F		;a09b
L_A09E:
	ld a,(ix+020h)		;a09e
	cp 010h		;a0a1
	jr nc,L_A059		;a0a3
	ld a,00ah		;a0a5
	jp L_A18F		;a0a7
L_A0AA:
	ld b,a			;a0aa
	call L_A0C7		;a0ab
	ret nz			;a0ae
	push bc			;a0af
	call L_A138		;a0b0
	ld a,c			;a0b3
	pop bc			;a0b4
	dec a			;a0b5
	ret z			;a0b6
	call L_A0D7		;a0b7
	call L_A0C7		;a0ba
	ret nz			;a0bd
	call L_A0D7		;a0be
	call L_A0C7		;a0c1
	ret nz			;a0c4
	xor a			;a0c5
	ret			;a0c6
L_A0C7:
	push bc			;a0c7
	push ix		;a0c8
	ld a,b			;a0ca
	ld (0c760h),a		;a0cb
	call L_9265		;a0ce
	pop ix		;a0d1
	pop bc			;a0d3
	and a			;a0d4
	ld a,b			;a0d5
	ret			;a0d6
L_A0D7:
	inc b			;a0d7
	ld a,b			;a0d8
	cp 004h		;a0d9
	ret c			;a0db
	ld b,001h		;a0dc
	ret			;a0de
L_A0DF:
	ld a,c			;a0df
	sub 004h		;a0e0
	cp 004h		;a0e2
	jr nc,L_A0EE		;a0e4
	ld a,(ix+03eh)		;a0e6
	call L_85AC		;a0e9
	jr c,L_A077		;a0ec
L_A0EE:
	ld a,(hl)			;a0ee
	sub 003h		;a0ef
	ld b,a			;a0f1
	ld a,(ix+010h)		;a0f2
L_A0F5:
	rra			;a0f5
	djnz L_A0F5		;a0f6
	jp nc,L_A077		;a0f8
	ld a,(hl)			;a0fb
	push hl			;a0fc
	call L_A234		;a0fd
	pop hl			;a100
	jp nz,L_A077		;a101
	ld a,(hl)			;a104
	and 07fh		;a105
	jp L_A18F		;a107
L_A10A:
	ld a,(ix+03eh)		;a10a
	call L_85AC		;a10d
	jp c,L_A077		;a110
	ld a,(ix+010h)		;a113
	ld c,004h		;a116
	ld b,005h		;a118
	ld hl,0d680h		;a11a   ; HL apunta a 0xD680 tmp_d680 (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	ld d,000h		;a11d
L_A11F:
	rra			;a11f
	jr nc,L_A125		;a120
	ld (hl),c			;a122
	inc d			;a123
	inc hl			;a124
L_A125:
	inc c			;a125
	djnz L_A11F		;a126
	ld a,d			;a128
	dec a			;a129
	ld hl,0d680h		;a12a   ; HL apunta a 0xD680 tmp_d680 (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	jr z,L_A0EE		;a12d
	call L_9443		;a12f
	rra			;a132
	jr c,L_A0EE		;a133
	inc hl			;a135
	jr L_A0EE		;a136
L_A138:
	ld c,000h		;a138
	ld d,c			;a13a
	ld a,(ix+038h)		;a13b
	and a			;a13e
	jr z,L_A144		;a13f
	inc c			;a141
	set 0,d		;a142
L_A144:
	ld a,(ix+03ah)		;a144
	and a			;a147
	jr z,L_A14D		;a148
	inc c			;a14a
	set 1,d		;a14b
L_A14D:
	ld a,(ix+03ch)		;a14d
	and a			;a150
	ret z			;a151
	inc c			;a152
	set 1,d		;a153
	ret			;a155
L_A156:
	ld a,(ix+013h)		;a156
	and a			;a159
	jr nz,L_A188		;a15a
	ld a,(ix+024h)		;a15c
	and a			;a15f
	ret nz			;a160
	ld a,(ix+001h)		;a161
	cp 002h		;a164
	ld b,007h		;a166
	jr nz,L_A16C		;a168
	ld b,001h		;a16a
L_A16C:
	ld hl,0a197h		;a16c
	call 009f5h		;a16f   ; -> motor suma_a_hl_m
	call L_9443		;a172
	and b			;a175
	cp 006h		;a176
	jr nz,L_A17C		;a178
	ld a,003h		;a17a
L_A17C:
	cp 007h		;a17c
	jr nz,L_A182		;a17e
	ld a,004h		;a180
L_A182:
	add a,(hl)			;a182
	ld (ix+013h),a		;a183
	or a			;a186
	ret			;a187
L_A188:
	or a			;a188
	dec (ix+013h)		;a189
	ret nz			;a18c
	ld a,009h		;a18d
L_A18F:
	ld (0c760h),a		;a18f
	scf			;a192
	ret			;a193

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa194..0xa1e0  (76 bytes)
DATA_A194:
	defb 03eh,00ah,018h,0f7h,001h,001h,001h,002h,001h,002h,001h,001h,001h,001h,002h,001h	; a194  >...............
	defb 001h,001h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,001h,001h	; a1a4  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,002h,002h,001h,001h,001h,001h,001h,001h	; a1b4  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,002h,001h,001h,001h	; a1c4  ................
	defb 001h,001h,002h,002h,001h,001h,001h,001h,001h,001h,001h,001h	; a1d4  ............

; ======================================================================
; CODIGO 0xa1e0..0xa24e  (110 bytes)
; ======================================================================


L_A1E0:
	ld a,(ix+001h)		;a1e0
	ld hl,0a718h		;a1e3
	call 00a10h		;a1e6   ; -> motor palabra_de_tabla_m
	ld a,(ix+011h)		;a1e9
	call 009f5h		;a1ec   ; -> motor suma_a_hl_m
	ld a,(ix+011h)		;a1ef
	inc a			;a1f2
	cp (ix+012h)		;a1f3
	jr c,L_A1F9		;a1f6
	xor a			;a1f8
L_A1F9:
	ld (ix+011h),a		;a1f9
	ret			;a1fc
L_A1FD:
	ld a,(ix+001h)		;a1fd
	dec a			;a200
	ld hl,0a71ah		;a201
	ld e,a			;a204
	ld d,000h		;a205
	add hl,de			;a207
	add hl,de			;a208
	ld e,(hl)			;a209
	inc hl			;a20a
	ld d,(hl)			;a20b
	dec de			;a20c
	ld a,(de)			;a20d
	ld (ix+012h),a		;a20e
	cp 009h		;a211
	ld d,00fh		;a213
	jr nc,L_A225		;a215
	cp 004h		;a217
	ld d,007h		;a219
	jr nc,L_A225		;a21b
	cp 002h		;a21d
	ld d,003h		;a21f
	jr nc,L_A225		;a221
	ld d,001h		;a223
L_A225:
	push af			;a225
	call L_9443		;a226
	pop bc			;a229
	and d			;a22a
	cp b			;a22b
	jr c,L_A230		;a22c
	ld a,b			;a22e
	dec a			;a22f
L_A230:
	ld (ix+011h),a		;a230
	ret			;a233
L_A234:
	sub 004h		;a234
	cp 005h		;a236
	ret nc			;a238
	call 009ffh		;a239   ; -> motor salta_tabla_m
	ld b,(hl)			;a23c
	and d			;a23d
	ld c,(hl)			;a23e
	and d			;a23f
	ld d,(hl)			;a240
	and d			;a241
	ld e,e			;a242
	and d			;a243
	ld h,b			;a244
	and d			;a245
	ld hl,0c218h		;a246
	ld a,(hl)			;a249
	and a			;a24a
	ret nz			;a24b
	xor a			;a24c
	ret			;a24d

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa24e..0xa28d  (63 bytes)
DATA_A24E:
	defb 021h,065h,0c7h,07eh,0b7h,0c0h,0afh,0c9h,021h,066h,0c7h,018h,0f6h,021h,067h,0c7h	; a24e  !e.~....!f...!g.
	defb 018h,0f1h,03ah,000h,0c8h,0a7h,028h,005h,03ah,040h,0cah,0a7h,0c0h,0ddh,07eh,001h	; a25e  ..:...(.:@....~.
	defb 021h,076h,0a8h,0cdh,010h,00ah,07eh,047h,03dh,023h,07eh,028h,00dh,0cdh,043h,094h	; a26e  !v....~G=#~(..C.
	defb 0e6h,003h,0b8h,038h,001h,0afh,0cdh,0f5h,009h,07eh,032h,064h,0c7h,0afh,0c9h	; a27e  ...8.....~2d...

; ======================================================================
; CODIGO 0xa28d..0xa2dd  (80 bytes)
; ======================================================================


L_A28D:
	ld hl,0c765h		;a28d
	call L_A2AD		;a290
	ld hl,0c766h		;a293
	call L_A2AD		;a296
	ld hl,0c767h		;a299
	call L_A2AD		;a29c
	call c,L_A2A3		;a29f
	ret			;a2a2
L_A2A3:
	ld a,02bh		;a2a3
	call 059c3h		;a2a5   ; -> pagina1_d1 L_59C3
	ld a,081h		;a2a8
	jp 04fd6h		;a2aa   ; -> pagina1_d1 L_4FD6
L_A2AD:
	ld a,(hl)			;a2ad
	and a			;a2ae
	ret z			;a2af
	dec (hl)			;a2b0
	ret nz			;a2b1
	scf			;a2b2
	ret			;a2b3
L_A2B4:
	ld a,(0c760h)		;a2b4
	cp 009h		;a2b7
	jp z,L_A2D7		;a2b9
	sub 004h		;a2bc
	cp 005h		;a2be
	jp nc,L_A2D7		;a2c0
	ld a,(0c760h)		;a2c3
	cp 008h		;a2c6
	jp z,L_A2CE		;a2c8
	jp L_A2D7		;a2cb
L_A2CE:
	call L_8FCB		;a2ce
	ret c			;a2d1
	xor a			;a2d2
	ld (0c764h),a		;a2d3
	ret			;a2d6
L_A2D7:
	ld a,001h		;a2d7
	ld (0c761h),a		;a2d9
	ret			;a2dc

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa2dd..0xa2f2  (21 bytes)
DATA_A2DD:
	defb 00eh,000h,03ah,000h,0c8h,0a7h,028h,001h,00ch,03ah,040h,0cah,0a7h,028h,001h,00ch	; a2dd  ..:...(..:@..(..
	defb 0cbh,019h,0cbh,019h,0c9h	; a2ed

; ======================================================================
; CODIGO 0xa2f2..0xa4c0  (462 bytes)
; ======================================================================


L_A2F2:
	ld a,(0c800h)		;a2f2
	and a			;a2f5
	jr z,L_A2FD		;a2f6
	ld a,(0ca40h)		;a2f8
	and a			;a2fb
	ret nz			;a2fc
L_A2FD:
	ld hl,0c771h		;a2fd
	ld a,(hl)			;a300
	and a			;a301
	ret z			;a302
	dec (hl)			;a303
	scf			;a304
	ret			;a305
L_A306:
	ld a,(0c2aah)		;a306
	cp 002h		;a309
	ret nc			;a30b
	ld ix,0c800h		;a30c
	call L_A31C		;a310
	ld a,(0c766h)		;a313
	or a			;a316
	ret nz			;a317
	ld ix,0ca40h		;a318
L_A31C:
	ld a,(ix+001h)		;a31c
	and a			;a31f
	ret z			;a320
	ld a,(ix+017h)		;a321
	or a			;a324
	ret nz			;a325
	ld a,(ix+001h)		;a326
	cp 034h		;a329
	jp z,L_A625		;a32b
	ld h,(ix+003h)		;a32e
	ld l,(ix+002h)		;a331
	ld (0c768h),hl		;a334
	push ix		;a337
	push iy		;a339
	call L_8EDC		;a33b
	pop iy		;a33e
	pop ix		;a340
	jp nc,L_A3EC		;a342
	call L_A5E1		;a345
	jp nc,L_A3EC		;a348
	call L_A54F		;a34b
	ld b,002h		;a34e
	ld de,0c728h		;a350
	ld a,004h		;a353
	call L_A3F1		;a355
	ld b,0feh		;a358
	ld de,0c730h		;a35a
	ld a,002h		;a35d
	call L_A3F1		;a35f
	ld b,000h		;a362
	ld de,0c738h		;a364
	ld a,001h		;a367
	call L_A3F1		;a369
	push ix		;a36c
	pop hl			;a36e
	ld a,028h		;a36f
	call 009f5h		;a371   ; -> motor suma_a_hl_m
	ld de,0c748h		;a374
	ld bc,00008h		;a377
	ldir		;a37a
	push ix		;a37c
	pop de			;a37e
	ld a,020h		;a37f
	call 009fah		;a381   ; -> motor suma_a_de_m
	ld b,003h		;a384
	ld hl,0c728h		;a386
L_A389:
	push bc			;a389
	push de			;a38a
	ld b,008h		;a38b
L_A38D:
	ld a,004h		;a38d
	cp b			;a38f
	jr z,L_A395		;a390
	ld a,(de)			;a392
	sub (hl)			;a393
	ld (hl),a			;a394
L_A395:
	inc hl			;a395
	inc de			;a396
	djnz L_A38D		;a397
	pop de			;a399
	pop bc			;a39a
	djnz L_A389		;a39b
	ld hl,0c728h		;a39d
	ld de,0c76ah		;a3a0
	ld b,002h		;a3a3
	call L_A448		;a3a5
	ld hl,0c730h		;a3a8
	ld de,0c76ch		;a3ab
	ld b,001h		;a3ae
	call L_A448		;a3b0
	ld hl,0c738h		;a3b3
	ld de,0c76eh		;a3b6
	ld b,000h		;a3b9
	call L_A448		;a3bb
	call L_A4C8		;a3be
	ld b,a			;a3c1
	ld c,a			;a3c2
	ld a,(ix+014h)		;a3c3
	inc b			;a3c6
L_A3C7:
	rra			;a3c7
	djnz L_A3C7		;a3c8
	ld a,c			;a3ca
	jr c,L_A3CE		;a3cb
	xor a			;a3cd
L_A3CE:
	cp 001h		;a3ce
	ld de,0fe00h		;a3d0
	jr z,L_A3DB		;a3d3
	ld d,000h		;a3d5
	jr c,L_A3DB		;a3d7
	ld d,002h		;a3d9
L_A3DB:
	ld hl,(0c768h)		;a3db
	ld (ix+002h),l		;a3de
	ld (ix+003h),h		;a3e1
	add hl,de			;a3e4
	ld (ix+006h),l		;a3e5
	ld (ix+007h),h		;a3e8
	ret			;a3eb
L_A3EC:
	ld de,00000h		;a3ec
	jr L_A3DB		;a3ef
L_A3F1:
	ld c,000h		;a3f1
	ld hl,(0c768h)		;a3f3
	add hl,bc			;a3f6
	and (ix+014h)		;a3f7
	jr z,L_A43D		;a3fa
	ld (ix+002h),l		;a3fc
	ld (ix+003h),h		;a3ff
	ld (ix+006h),l		;a402
	ld (ix+007h),h		;a405
	push de			;a408
	push ix		;a409
	push iy		;a40b
	ld iy,0c780h		;a40d
	ld c,001h		;a411
	call L_8A7E		;a413
	call L_8A1B		;a416
	call L_8A66		;a419
	pop iy		;a41c
	pop ix		;a41e
	push ix		;a420
	pop hl			;a422
	ld a,030h		;a423
	call 009f5h		;a425   ; -> motor suma_a_hl_m
	pop de			;a428
	ld bc,00006h		;a429
	ldir		;a42c
	dec de			;a42e
	dec de			;a42f
	ld a,(ix+01ah)		;a430
	or a			;a433
	ld a,0ffh		;a434
	jr nz,L_A43B		;a436
	ld a,(ix+01bh)		;a438
L_A43B:
	ld (de),a			;a43b
	ret			;a43c
L_A43D:
	ld h,d			;a43d
	ld l,e			;a43e
	inc de			;a43f
	ld bc,00007h		;a440
	ld (hl),000h		;a443
	ldir		;a445
	ret			;a447
L_A448:
	push bc			;a448
	push de			;a449
	call L_A453		;a44a
	pop hl			;a44d
	pop bc			;a44e
	ld (hl),a			;a44f
	inc hl			;a450
	ld (hl),b			;a451
	ret			;a452
L_A453:
	push hl			;a453
	call L_A479		;a454
	pop de			;a457
	push de			;a458
	call L_A49E		;a459
	pop hl			;a45c
	ld b,005h		;a45d
	ld c,b			;a45f
L_A460:
	push hl			;a460
	push bc			;a461
	ld d,h			;a462
	ld e,l			;a463
	inc hl			;a464
	ld b,c			;a465
L_A466:
	ld a,(de)			;a466
	cp (hl)			;a467
	jr nc,L_A46F		;a468
	ld a,(de)			;a46a
	ld c,(hl)			;a46b
	ld (hl),a			;a46c
	ld a,c			;a46d
	ld (de),a			;a46e
L_A46F:
	inc hl			;a46f
	inc de			;a470
	djnz L_A466		;a471
	pop bc			;a473
	pop hl			;a474
	djnz L_A460		;a475
	ld a,(hl)			;a477
	ret			;a478
L_A479:
	ld de,0c748h		;a479
	ld b,006h		;a47c
L_A47E:
	push hl			;a47e
	push de			;a47f
	push bc			;a480
	ld h,(hl)			;a481
	ld l,000h		;a482
	ld a,(de)			;a484
	ld e,a			;a485
	ld d,l			;a486
	call 00ab2h		;a487   ; -> motor L_0AB2
	ld a,000h		;a48a
	jr z,L_A495		;a48c
	ld a,h			;a48e
	and a			;a48f
	ld a,l			;a490
	jr z,L_A495		;a491
	ld a,0ffh		;a493
L_A495:
	pop bc			;a495
	pop de			;a496
	pop hl			;a497
	ld (hl),a			;a498
	inc hl			;a499
	inc de			;a49a
	djnz L_A47E		;a49b
	ret			;a49d
L_A49E:
	ld hl,0a4c0h		;a49e
	ld b,006h		;a4a1
L_A4A3:
	push bc			;a4a3
	ld b,(hl)			;a4a4
	ld a,b			;a4a5
	and a			;a4a6
	jr z,L_A4B9		;a4a7
	ld a,(de)			;a4a9
	srl a		;a4aa
	adc a,000h		;a4ac
	ld c,a			;a4ae
	xor a			;a4af
L_A4B0:
	add a,c			;a4b0
	jr c,L_A4B7		;a4b1
	djnz L_A4B0		;a4b3
	jr L_A4B9		;a4b5
L_A4B7:
	ld a,0ffh		;a4b7
L_A4B9:
	ld (de),a			;a4b9
	inc de			;a4ba
	inc hl			;a4bb
	pop bc			;a4bc
	djnz L_A4A3		;a4bd
	ret			;a4bf

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa4c0..0xa4c8  (8 bytes)
DATA_A4C0:
	defb 002h,001h,020h,001h,008h,000h,001h,002h	; a4c0  .. .....

; ======================================================================
; CODIGO 0xa4c8..0xa532  (106 bytes)
; ======================================================================


L_A4C8:
	ld hl,0c76ah		;a4c8
	ld de,0c720h		;a4cb
	exx			;a4ce
	ld de,0c740h		;a4cf
	exx			;a4d2
	ld bc,00300h		;a4d3
L_A4D6:
	ld a,(hl)			;a4d6
	ld (de),a			;a4d7
	inc hl			;a4d8
	ld a,(hl)			;a4d9
	exx			;a4da
	ld (de),a			;a4db
	inc de			;a4dc
	exx			;a4dd
	inc hl			;a4de
	inc de			;a4df
	djnz L_A4D6		;a4e0
	ld c,003h		;a4e2
	call L_9F3C		;a4e4
	ld hl,0c720h		;a4e7
	ld d,h			;a4ea
	ld e,l			;a4eb
	inc hl			;a4ec
	ld bc,00200h		;a4ed
L_A4F0:
	ld a,(de)			;a4f0
	cp (hl)			;a4f1
	jr z,L_A4F7		;a4f2
	or a			;a4f4
	jr L_A4F8		;a4f5
L_A4F7:
	scf			;a4f7
L_A4F8:
	rl c		;a4f8
	inc hl			;a4fa
	djnz L_A4F0		;a4fb
	ld a,c			;a4fd
	and a			;a4fe
	jr nz,L_A50C		;a4ff
	ld a,(0c721h)		;a501
	ld hl,0c722h		;a504
	cp (hl)			;a507
	jr nz,L_A50C		;a508
	ld c,001h		;a50a
L_A50C:
	ld a,c			;a50c
	cp 004h		;a50d
	ld hl,0c742h		;a50f
	jr nc,L_A529		;a512
	and a			;a514
	jr z,L_A529		;a515
	dec a			;a517
	jr z,$+36		;a518
	dec a			;a51a
	jr z,L_A529		;a51b
	call L_9443		;a51d
	and 001h		;a520
	ret z			;a522
	jr L_A52B		;a523
L_A525:
	ld b,a			;a525
	ld a,l			;a526
	sub b			;a527
	ld l,a			;a528
L_A529:
	ld a,(hl)			;a529
	ret			;a52a
L_A52B:
	call L_9443		;a52b
	and 001h		;a52e
	inc a			;a530
	ret			;a531

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa532..0xa53c  (10 bytes)
DATA_A532:
	defb 07eh,0a7h,0c0h,02bh,07eh,0a7h,0c0h,02bh,07eh,0c9h	; a532  ~..+~..+~.

; ======================================================================
; CODIGO 0xa53c..0xa701  (453 bytes)
; ======================================================================


L_A53C:
	ld a,(0c740h)		;a53c
	and a			;a53f
	jr nz,L_A549		;a540
	call L_9443		;a542
	and 001h		;a545
	jr $-34		;a547
L_A549:
	ld a,(hl)			;a549
	and a			;a54a
	ret nz			;a54b
	dec hl			;a54c
	ld a,(hl)			;a54d
	ret			;a54e
L_A54F:
	call L_9E8D		;a54f
	ld a,b			;a552
	dec a			;a553
	jr nz,L_A574		;a554
	ld de,0001fh		;a556
L_A559:
	ld c,007h		;a559
	ld a,(ix+003h)		;a55b
	ld b,a			;a55e
	cp d			;a55f
	jr z,L_A564		;a560
	jr nc,L_A566		;a562
L_A564:
	res 1,c		;a564
L_A566:
	ld a,(ix+009h)		;a566
	add a,a			;a569
	add a,b			;a56a
	cp e			;a56b
	jr c,L_A570		;a56c
	res 2,c		;a56e
L_A570:
	ld (ix+014h),c		;a570
	ret			;a573
L_A574:
	ld c,003h		;a574
	ld a,(ix+003h)		;a576
	cp 010h		;a579
	jr nc,L_A582		;a57b
	ld de,0000fh		;a57d
	jr L_A559		;a580
L_A582:
	ld de,0101fh		;a582
	jr L_A559		;a585
L_A587:
	ld ix,0c800h		;a587
	call L_A599		;a58b
	ld a,(0c766h)		;a58e
	or a			;a591
	jp nz,L_8069		;a592
	ld ix,0ca40h		;a595
L_A599:
	call L_A5C9		;a599
	ret nc			;a59c
	ld a,(ix+00ah)		;a59d
	and 07fh		;a5a0
	ld b,a			;a5a2
	and a			;a5a3
	ret z			;a5a4
	ld (ix+00ah),000h		;a5a5
	ld a,(ix+003h)		;a5a9
	ld (ix+007h),a		;a5ac
	ld a,(ix+002h)		;a5af
	add a,b			;a5b2
	add a,b			;a5b3
	ld (ix+006h),a		;a5b4
	ret			;a5b7
L_A5B8:
	ld ix,0c800h		;a5b8
	call L_A5C9		;a5bc
	ret c			;a5bf
	ld a,(0c766h)		;a5c0
	or a			;a5c3
	ret nz			;a5c4
	ld ix,0ca40h		;a5c5
L_A5C9:
	ld a,(ix+001h)		;a5c9
	and a			;a5cc
	ret z			;a5cd
	ld a,(ix+00ah)		;a5ce
	and a			;a5d1
	ret z			;a5d2
	ld a,(ix+021h)		;a5d3
	and a			;a5d6
	scf			;a5d7
	ret z			;a5d8
	or a			;a5d9
	bit 7,(ix+01ch)		;a5da
	ret z			;a5de
	scf			;a5df
	ret			;a5e0
L_A5E1:
	ld iy,0c780h		;a5e1
	ld hl,(0c768h)		;a5e5
	push ix		;a5e8
	push iy		;a5ea
	ld c,001h		;a5ec
	call L_8A7E		;a5ee
	call L_8A1B		;a5f1
	call L_8A66		;a5f4
	pop iy		;a5f7
	pop ix		;a5f9
	push ix		;a5fb
	pop hl			;a5fd
	ld d,h			;a5fe
	ld e,l			;a5ff
	ld a,020h		;a600
	call 009f5h		;a602   ; -> motor suma_a_hl_m
	ld a,030h		;a605
	call 009fah		;a607   ; -> motor suma_a_de_m
	ld b,006h		;a60a
L_A60C:
	ld a,002h		;a60c
	cp b			;a60e
	jr z,L_A615		;a60f
	ld a,(de)			;a611
	cp (hl)			;a612
	jr nz,L_A623		;a613
L_A615:
	inc hl			;a615
	inc de			;a616
	djnz L_A60C		;a617
	ld a,(ix+01ah)		;a619
	or (ix+01bh)		;a61c
	jr nz,L_A623		;a61f
	or a			;a621
	ret			;a622
L_A623:
	scf			;a623
	ret			;a624
L_A625:
	ld a,(0c2a2h)		;a625
	cp 00fh		;a628
	ld a,(ix+003h)		;a62a
	jr c,L_A63B		;a62d
	cp 00fh		;a62f
	ret c			;a631
	ld a,004h		;a632
L_A634:
	ld (ix+007h),a		;a634
	ld (ix+003h),a		;a637
	ret			;a63a
L_A63B:
	cp 00fh		;a63b
	ret nc			;a63d
	ld a,014h		;a63e
	jr L_A634		;a640
L_A642:
	call L_9C8D		;a642
	call L_A69E		;a645
	call L_A65F		;a648
	call 057ddh		;a64b   ; -> pagina1_d1 L_57DD
	call 04127h		;a64e   ; -> pagina1_d1 L_4127
	call 04553h		;a651   ; -> pagina1_d1 L_4553
	ld a,080h		;a654
	ld (0c2cbh),a		;a656
	ld (0c2bch),a		;a659
	jp L_9C8D		;a65c
L_A65F:
	ld ix,0c800h		;a65f
	call L_A66A		;a663
	ld ix,0ca40h		;a666
L_A66A:
	ld a,(ix+001h)		;a66a
	and a			;a66d
	ret z			;a66e
	call L_A67C		;a66f
	ld (ix+007h),a		;a672
	ld a,(ix+002h)		;a675
	ld (ix+006h),a		;a678
	ret			;a67b
L_A67C:
	ld a,(ix+009h)		;a67c
	add a,(ix+003h)		;a67f
	cp 010h		;a682
	ld a,008h		;a684
	jr c,L_A68A		;a686
	ld a,018h		;a688
L_A68A:
	sub (ix+009h)		;a68a
	and 0feh		;a68d
	ld b,(ix+003h)		;a68f
	cp 010h		;a692
	jr nc,L_A69A		;a694
	cp b			;a696
	ret c			;a697
	ld a,b			;a698
	ret			;a699
L_A69A:
	cp b			;a69a
	ret nc			;a69b
	ld a,b			;a69c
	ret			;a69d
L_A69E:
	ld a,(0c771h)		;a69e
	or a			;a6a1
	ret nz			;a6a2
	ld a,(0c21fh)		;a6a3
	cp 02eh		;a6a6
	ret nz			;a6a8
	dec a			;a6a9
	ld (0c21fh),a		;a6aa
	ret			;a6ad
L_A6AE:
	ld hl,0c21eh		;a6ae
	ld (hl),0ffh		;a6b1
	inc hl			;a6b3
	ld (hl),a			;a6b4
	call L_A642		;a6b5
	call L_A65F		;a6b8
	call 04127h		;a6bb   ; -> pagina1_d1 L_4127
	call 058a1h		;a6be   ; -> pagina1_d1 L_58A1
	ret			;a6c1
L_A6C2:
	ld hl,0c7afh		;a6c2
	call L_A6CB		;a6c5
	ld hl,0c7cfh		;a6c8
L_A6CB:
	ld a,(hl)			;a6cb
	and a			;a6cc
	ret z			;a6cd
	inc hl			;a6ce
	ld a,(hl)			;a6cf
	ld b,a			;a6d0
	ld de,020a9h		;a6d1
	call 018c4h		;a6d4   ; -> motor lee_variable
	cp b			;a6d7
	ret nc			;a6d8
	ld a,b			;a6d9
	ld de,020a9h		;a6da
	call 018e1h		;a6dd   ; -> motor pon_variable
	ret			;a6e0
L_A6E1:
	ld b,a			;a6e1
	ld hl,0a701h		;a6e2
L_A6E5:
	ld a,(hl)			;a6e5
	inc a			;a6e6
	jr z,L_A6FA		;a6e7
	ld a,(hl)			;a6e9
	cp b			;a6ea
	inc hl			;a6eb
	jr z,L_A6F1		;a6ec
	inc hl			;a6ee
	jr L_A6E5		;a6ef
L_A6F1:
	call L_9443		;a6f1
	cp (hl)			;a6f4
	ld a,001h		;a6f5
	jr c,L_A6FA		;a6f7
	xor a			;a6f9
L_A6FA:
	ld de,0103ch		;a6fa
	call 018e1h		;a6fd   ; -> motor pon_variable
	ret			;a700

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa701..0xae00  (1791 bytes)
DATA_A701:
	defb 003h,04ch,007h,066h,00eh,040h,010h,033h,015h,04ch,01ah,04ch,01ch,066h,01fh,080h	; a701  .L.f.@.3.L.L.f..
	defb 021h,080h,023h,033h,03ch,080h,016h,04ch,0ffh,0a9h,0a7h,0a9h,0a7h,01bh,0a8h,0abh	; a711  !.#3<..L........
	defb 0a7h,0a9h,0a7h,0a9h,0a7h,0a9h,0a7h,0a9h,0a7h,0abh,0a7h,0c9h,0a7h,040h,0a8h,0a9h	; a721  .............@..
	defb 0a7h,0cch,0a7h,0a9h,0a7h,0a9h,0a7h,0c9h,0a7h,0a9h,0a7h,0a9h,0a7h,0c9h,0a7h,0a9h	; a731  ................
	defb 0a7h,0deh,0a7h,0c9h,0a7h,04eh,0a8h,057h,0a8h,0c9h,0a7h,024h,0a8h,0bdh,0a7h,0a9h	; a741  .....N.W...$....
	defb 0a7h,0a9h,0a7h,0a9h,0a7h,061h,0a8h,0fdh,0a7h,007h,0a8h,057h,0a8h,0c9h,0a7h,057h	; a751  .....a.....W...W
	defb 0a8h,0e8h,0a7h,06dh,0a8h,0d5h,0a7h,0a9h,0a7h,0a9h,0a7h,0a9h,0a7h,0a9h,0a7h,0a9h	; a761  ...m............
	defb 0a7h,0a9h,0a7h,0a9h,0a7h,0a9h,0a7h,0a9h,0a7h,0a9h,0a7h,0a9h,0a7h,0a9h,0a7h,0a9h	; a771  ................
	defb 0a7h,0a9h,0a7h,0b1h,0a7h,0cch,0a7h,0a9h,0a7h,0a9h,0a7h,0a9h,0a7h,0a9h,0a7h,0a9h	; a781  ................
	defb 0a7h,0a9h,0a7h,0a9h,0a7h,0a9h,0a7h,011h,0a8h,0a9h,0a7h,0a9h,0a7h,0a9h,0a7h,02dh	; a791  ...............-
	defb 0a8h,02fh,0a8h,02fh,0a8h,038h,0a8h,001h,001h,005h,002h,002h,002h,002h,001h,00bh	; a7a1  ././.8..........
	defb 002h,001h,002h,004h,002h,001h,080h,001h,002h,002h,002h,00bh,001h,001h,007h,001h	; a7b1  ................
	defb 002h,080h,001h,007h,002h,001h,001h,002h,001h,002h,008h,080h,080h,001h,002h,001h	; a7c1  ................
	defb 001h,002h,008h,008h,003h,003h,002h,001h,002h,002h,003h,001h,009h,003h,003h,002h	; a7d1  ................
	defb 003h,002h,003h,001h,003h,002h,014h,003h,003h,002h,003h,002h,003h,001h,003h,002h	; a7e1  ................
	defb 007h,003h,003h,002h,003h,002h,003h,001h,003h,002h,008h,009h,003h,003h,002h,001h	; a7f1  ................
	defb 008h,002h,003h,003h,002h,009h,001h,001h,003h,001h,003h,001h,002h,001h,003h,009h	; a801  ................
	defb 001h,001h,002h,001h,002h,001h,003h,001h,002h,008h,001h,008h,001h,001h,001h,001h	; a811  ................
	defb 001h,001h,008h,001h,008h,001h,003h,001h,001h,002h,001h,001h,004h,008h,001h,002h	; a821  ................
	defb 004h,001h,002h,004h,001h,004h,007h,001h,002h,003h,001h,002h,001h,004h,00dh,001h	; a831  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,004h,008h,001h,002h,001h	; a841  ................
	defb 002h,002h,001h,006h,001h,009h,002h,002h,002h,001h,002h,002h,002h,002h,005h,00bh	; a851  ................
	defb 002h,002h,002h,006h,001h,002h,002h,002h,002h,080h,080h,00bh,001h,002h,001h,007h	; a861  ................
	defb 002h,002h,001h,001h,002h,001h,001h,006h,0a9h,008h,0a9h,00ah,0a9h,00eh,0a9h,010h	; a871  ................
	defb 0a9h,012h,0a9h,014h,0a9h,016h,0a9h,018h,0a9h,01ah,0a9h,01ch,0a9h,01eh,0a9h,022h	; a881  ..............."
	defb 0a9h,027h,0a9h,029h,0a9h,02bh,0a9h,02dh,0a9h,02fh,0a9h,031h,0a9h,033h,0a9h,035h	; a891  .'.).+.-./.1.3.5
	defb 0a9h,037h,0a9h,039h,0a9h,03bh,0a9h,03dh,0a9h,03fh,0a9h,043h,0a9h,045h,0a9h,047h	; a8a1  .7.9...=.?.C.E.G
	defb 0a9h,049h,0a9h,04bh,0a9h,04dh,0a9h,04fh,0a9h,051h,0a9h,053h,0a9h,055h,0a9h,057h	; a8b1  .I.K.M.O.Q.S.U.W
	defb 0a9h,05dh,0a9h,05fh,0a9h,061h,0a9h,063h,0a9h,065h,0a9h,067h,0a9h,069h,0a9h,06bh	; a8c1  .]._.a.c.e.g.i.k
	defb 0a9h,06dh,0a9h,06fh,0a9h,071h,0a9h,073h,0a9h,075h,0a9h,077h,0a9h,079h,0a9h,07bh	; a8d1  .m.o.q.s.u.w.y.{
	defb 0a9h,07dh,0a9h,07fh,0a9h,083h,0a9h,085h,0a9h,087h,0a9h,089h,0a9h,08bh,0a9h,08dh	; a8e1  .}..............
	defb 0a9h,08fh,0a9h,091h,0a9h,093h,0a9h,095h,0a9h,097h,0a9h,099h,0a9h,09bh,0a9h,09bh	; a8f1  ................
	defb 0a9h,09bh,0a9h,09bh,0a9h,001h,001h,001h,002h,003h,001h,002h,003h,001h,004h,001h	; a901  ................
	defb 005h,001h,006h,001h,007h,001h,008h,001h,009h,001h,00ah,001h,00bh,003h,00ah,00bh	; a911  ................
	defb 00ch,004h,00eh,00eh,00eh,00dh,001h,00eh,001h,00fh,001h,010h,001h,011h,001h,012h	; a921  ................
	defb 001h,013h,001h,014h,001h,015h,001h,016h,001h,017h,001h,018h,001h,019h,003h,01ah	; a931  ................
	defb 019h,019h,001h,01bh,001h,01ch,001h,01dh,001h,01eh,001h,01fh,001h,020h,001h,021h	; a941  ............. .!
	defb 001h,022h,001h,023h,001h,024h,005h,024h,024h,024h,024h,025h,001h,026h,001h,027h	; a951  .".#.$.$$$$%.&.'
	defb 001h,028h,001h,029h,001h,02ah,001h,02bh,001h,02ch,001h,02dh,001h,02eh,001h,02fh	; a961  .(.).*.+.,.-.../
	defb 001h,030h,001h,031h,001h,032h,001h,033h,001h,034h,001h,035h,001h,036h,003h,00fh	; a971  .0.1.2.3.4.5.6..
	defb 037h,00fh,001h,038h,001h,039h,001h,03ah,001h,03bh,001h,03ch,001h,03dh,001h,03eh	; a981  7..8.9.:...<.=.>
	defb 001h,03fh,001h,040h,001h,041h,001h,042h,001h,043h,004h,001h,002h,003h,004h,000h	; a991  .?.@.A.B.C......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9a1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9b1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9c1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9d1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9e1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0b6h	; a9f1  ................
	defb 0aah,0a2h,0abh,08eh,0ach,05bh,0adh,0c7h,0adh,0c8h,0adh,007h,00bh,010h,000h,000h	; aa01  .....[..........
	defb 000h,001h,010h,002h,007h,004h,006h,00dh,004h,003h,002h,000h,000h,001h,001h,002h	; aa11  ................
	defb 003h,003h,004h,005h,005h,000h,000h,000h,001h,001h,002h,003h,003h,004h,005h,005h	; aa21  ................
	defb 000h,000h,006h,006h,006h,007h,007h,008h,008h,000h,009h,009h,000h,00ah,000h,000h	; aa31  ................
	defb 00ch,00dh,00dh,00eh,00eh,00fh,00fh,00ah,00ah,000h,00bh,00ch,00ch,00eh,00eh,010h	; aa41  ................
	defb 000h,000h,000h,000h,000h,00bh,000h,000h,000h,000h,010h,000h,000h,000h,000h,00bh	; aa51  ................
	defb 00bh,000h,000h,000h,000h,010h,010h,000h,000h,000h,001h,001h,002h,003h,003h,004h	; aa61  ................
	defb 005h,005h,000h,000h,000h,001h,001h,002h,003h,003h,004h,005h,005h,009h,000h,006h	; aa71  ................
	defb 006h,006h,007h,007h,008h,008h,005h,009h,009h,00ah,00ah,006h,00ch,00ch,00dh,00dh	; aa81  ................
	defb 00eh,00eh,00fh,00fh,00ah,00ah,00bh,00bh,00ch,00ch,00eh,00eh,010h,00fh,00fh,000h	; aa91  ................
	defb 000h,00bh,00bh,00ch,000h,000h,000h,010h,000h,000h,000h,000h,00bh,00bh,00ch,00ch	; aaa1  ................
	defb 000h,000h,010h,010h,000h,002h,003h,00ah,00bh,004h,005h,00ch,00dh,012h,013h,01ah	; aab1  ................
	defb 01bh,014h,015h,01ch,01dh,006h,007h,00eh,00fh,016h,017h,01eh,01fh,008h,009h,010h	; aac1  ................
	defb 011h,066h,067h,06eh,06fh,018h,019h,020h,021h,076h,077h,07fh,080h,068h,069h,070h	; aad1  .fgno.. !vw..hip
	defb 071h,078h,079h,081h,082h,06ah,06bh,072h,073h,06ch,06dh,074h,075h,07ah,07bh,083h	; aae1  qxy..jkrslmtuz{.
	defb 084h,07ch,07dh,085h,086h,08ch,08dh,001h,001h,001h,022h,02bh,02ch,023h,024h,02dh	; aaf1  .|}......."+,#$-
	defb 02eh,025h,026h,02fh,030h,037h,001h,03eh,001h,027h,028h,031h,032h,029h,02ah,033h	; ab01  .%&/07.>.'(12)*3
	defb 034h,088h,089h,092h,093h,08ah,08bh,094h,095h,07eh,001h,087h,001h,08eh,08fh,001h	; ab11  4........~......
	defb 096h,090h,091h,097h,098h,001h,001h,001h,03bh,035h,036h,03ch,03dh,044h,045h,04fh	; ab21  .........56<=DEO
	defb 050h,046h,047h,001h,051h,048h,001h,001h,052h,049h,04ah,053h,054h,001h,058h,001h	; ab31  PFG.QH..RIJST.X.
	defb 001h,059h,05ah,05ch,05dh,05eh,05fh,063h,064h,060h,061h,065h,062h,001h,001h,001h	; ab41  .YZ\]^_cd`aeb...
	defb 03fh,001h,038h,040h,041h,04bh,04ch,055h,056h,04dh,04eh,001h,057h,05bh,001h,001h	; ab51  ?.8@AKLUVMN.W[..
	defb 001h,05eh,05eh,062h,062h,05eh,05eh,062h,062h,039h,03ah,042h,043h,099h,09ah,0a2h	; ab61  .^^bb^^bb9:BC...
	defb 0a3h,09bh,09ch,0a4h,0a5h,09dh,09eh,0a6h,0a7h,0ach,0adh,0b6h,0b7h,0aeh,0afh,0b8h	; ab71  ................
	defb 0b9h,001h,09fh,0a8h,0a9h,0a0h,0a1h,0aah,0abh,0b2h,0b3h,001h,001h,0b4h,0b5h,001h	; ab81  ................
	defb 001h,0b0h,0b1h,0bah,0bbh,0bch,0bdh,0beh,0bfh,0c0h,0c1h,0c2h,0c3h,05eh,05eh,0c4h	; ab91  .............^^.
	defb 0c5h,001h,002h,009h,00ah,003h,004h,00bh,00ch,011h,012h,019h,01ah,013h,014h,01bh	; aba1  ................
	defb 01ch,005h,006h,00dh,00eh,015h,016h,01dh,01eh,007h,008h,00fh,010h,05ch,05dh,063h	; abb1  .............\]c
	defb 064h,017h,018h,01fh,020h,06bh,06ch,074h,075h,05eh,05fh,065h,066h,06dh,06eh,076h	; abc1  d... kltu^_efmnv
	defb 077h,060h,061h,067h,068h,062h,001h,069h,06ah,06fh,070h,078h,079h,071h,072h,07ah	; abd1  w`aghb.ijopxyqrz
	defb 07bh,001h,081h,001h,001h,001h,021h,02ah,02bh,022h,023h,02ch,02dh,024h,025h,02eh	; abe1  {.....!*+"#,-$%.
	defb 001h,035h,001h,03ch,001h,026h,027h,02fh,030h,028h,029h,031h,032h,07dh,07eh,085h	; abf1  .5.<.&'/0()12}~.
	defb 086h,07fh,080h,087h,088h,073h,001h,07ch,001h,082h,083h,001h,089h,084h,001h,08ah	; ac01  .....s.|........
	defb 08bh,001h,001h,001h,039h,033h,034h,03ah,03bh,001h,042h,001h,001h,043h,044h,001h	; ac11  ....934:..B..CD.
	defb 001h,001h,001h,001h,001h,045h,046h,04ch,04dh,001h,001h,001h,001h,051h,052h,053h	; ac21  .....EFLM....QRS
	defb 054h,055h,056h,059h,05ah,057h,058h,05bh,059h,001h,001h,001h,03dh,001h,036h,03eh	; ac31  TUVYZWX[Y...=.6>
	defb 03fh,047h,048h,04eh,001h,049h,04ah,001h,001h,001h,001h,001h,001h,055h,055h,059h	; ac41  ?GHN.IJ......UUY
	defb 059h,055h,055h,059h,059h,037h,038h,040h,041h,08ch,08dh,095h,096h,08eh,08fh,097h	; ac51  YUUYY78@A.......
	defb 098h,090h,091h,099h,09ah,09fh,0a0h,0a9h,001h,0a1h,0a2h,001h,0abh,001h,092h,09bh	; ac61  ................
	defb 09ch,093h,094h,09dh,09eh,0a5h,0a6h,001h,001h,0a7h,001h,001h,001h,0a3h,0a4h,0ach	; ac71  ................
	defb 0adh,0aeh,0afh,0b0h,0b1h,0b2h,0b3h,0b4h,0b5h,055h,055h,0b6h,059h,000h,000h,001h	; ac81  .........UU.Y...
	defb 002h,003h,0ffh,09ah,0ach,0e0h,0ach,026h,0adh,003h,007h,008h,00ah,00fh,0ffh,0afh	; ac91  .......&........
	defb 0b0h,0b7h,0b8h,0b1h,0b2h,0b9h,0bah,0bfh,0c0h,0a2h,0c3h,0c1h,0c2h,0c4h,0a5h,09eh	; aca1  ................
	defb 09fh,0aah,0abh,0a0h,083h,092h,0ach,084h,0a1h,0adh,095h,086h,087h,096h,0aeh,0cbh	; acb1  ................
	defb 0cbh,0cbh,0efh,0cch,0cdh,0f0h,0f1h,0cbh,0f6h,0cbh,0fdh,0f7h,0f8h,0cbh,0feh,0cbh	; acc1  ................
	defb 0ceh,0d8h,0d9h,0cfh,0d0h,0dah,0dbh,0e4h,0e5h,0cbh,0cbh,0e6h,0e7h,0cbh,0cbh,003h	; acd1  ................
	defb 007h,008h,00ah,00fh,0ffh,0afh,0b0h,0b7h,0b8h,0b1h,0b2h,0b9h,0bah,0bfh,0c0h,0a2h	; ace1  ................
	defb 0c3h,0c1h,0c2h,0c4h,0a5h,080h,081h,090h,091h,082h,083h,092h,093h,084h,085h,094h	; acf1  ................
	defb 095h,086h,087h,096h,097h,0cbh,0cbh,0cbh,0efh,0cch,0cdh,0f0h,0f1h,0cbh,0f6h,0cbh	; ad01  ................
	defb 0fdh,0f7h,0f8h,0cbh,0feh,0cbh,0edh,0f2h,0f3h,0eeh,0d0h,0f4h,0f5h,0f9h,0fah,0cbh	; ad11  ................
	defb 0cbh,0fbh,0fch,0cbh,0cbh,007h,008h,00ah,00fh,0ffh,09eh,09fh,0aah,0abh,0a0h,083h	; ad21  ................
	defb 092h,0ach,084h,0a1h,0adh,095h,086h,087h,096h,0aeh,0cbh,0cbh,0cbh,0d5h,0cch,0cdh	; ad31  ................
	defb 0d6h,0d7h,0e0h,0e1h,0eah,0ebh,0e2h,0e3h,0cbh,0ech,0cbh,0ceh,0d8h,0d9h,0cfh,0d0h	; ad41  ................
	defb 0dah,0dbh,0e4h,0e5h,0cbh,0cbh,0e6h,0e7h,0cbh,0cbh,069h,0adh,073h,0adh,07dh,0adh	; ad51  ..........i.s.}.
	defb 087h,0adh,091h,0adh,0a3h,0adh,0b5h,0adh,00dh,0ffh,07ch,07dh,08ch,08dh,07eh,07fh	; ad61  ..........|}..~.
	defb 08eh,08fh,00dh,0ffh,09ch,07dh,0a6h,0a7h,07eh,09dh,0a8h,0a9h,00dh,0ffh,0b3h,0b4h	; ad71  .....}..~.......
	defb 0bbh,0bch,0b5h,0b6h,0bdh,0beh,00dh,0ffh,0b3h,0b4h,0bbh,0c5h,0b5h,0b6h,0c6h,0beh	; ad81  ................
	defb 003h,0ffh,078h,079h,088h,089h,07ah,07bh,08ah,08bh,098h,099h,0a2h,0a3h,09ah,09bh	; ad91  ..xy..z{........
	defb 0a4h,0a5h,003h,0ffh,0afh,0b0h,0b7h,0b8h,0b1h,0b2h,0b9h,0bah,0bfh,0c0h,0a2h,0c3h	; ada1  ................
	defb 0c1h,0c2h,0c4h,0a5h,003h,0ffh,0c7h,0c8h,0d1h,0d2h,0c9h,0cah,0d3h,0d4h,0dch,0ddh	; adb1  ................
	defb 0a2h,0e8h,0deh,0dfh,0e9h,0a5h,0ffh,0d0h,0adh,0d4h,0adh,0d8h,0adh,0dfh,0adh,0feh	; adc1  ................
	defb 016h,049h,0ffh,0feh,016h,076h,0ffh,002h,003h,004h,0feh,03ah,060h,0ffh,006h,0fdh	; add1  .I...v.....:`...
	defb 007h,007h,0feh,016h,060h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ade1  ....`...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; adf1  ...............
