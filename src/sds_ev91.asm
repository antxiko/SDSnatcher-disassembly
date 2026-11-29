; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - ev91 (se ejecuta en 0x6000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l6008h:	equ 0x06008

; ======================================================================
; CODIGO 0x6000..0x6160  (352 bytes)
; ======================================================================


L_6000:
	ei			;6000
	jp L_60A4		;6001
L_6004:
	inc c			;6004
	jr nz,L_600B		;6005
	inc l			;6007
L_6008:
	ex af,af'			;6008
	jr L_6010		;6009
L_600B:
	inc h			;600b
	ld a,(bc)			;600c
	inc e			;600d
	dec b			;600e
	inc h			;600f
L_6010:
	ex af,af'			;6010
	ld d,006h		;6011
	inc e			;6013
	add hl,bc			;6014
	ld a,(de)			;6015
	ld b,01ch		;6016
	ld b,014h		;6018
	rlca			;601a
	inc d			;601b
	rlca			;601c
	ld a,(de)			;601d
	rlca			;601e
	inc d			;601f
	dec b			;6020
	inc d			;6021
	ex af,af'			;6022
	inc c			;6023
	ld bc,00201h		;6024
	ld bc,00101h		;6027
	ld bc,00104h		;602a
	ld bc,00201h		;602d
	ld bc,00401h		;6030
	ld bc,00201h		;6033
	ld bc,00401h		;6036
	ld bc,00101h		;6039
	ld (bc),a			;603c
	ld bc,00401h		;603d
	ld bc,00102h		;6040
	ld bc,00201h		;6043
	ld bc,00401h		;6046
	ld bc,00101h		;6049
	ld bc,00104h		;604c
	ld bc,00102h		;604f
	ld bc,00104h		;6052
	ld (bc),a			;6055
	ld bc,00401h		;6056
	ld bc,00201h		;6059
	inc b			;605c
	ld bc,00201h		;605d
	inc b			;6060
	ld bc,00101h		;6061
	ld bc,00504h		;6064
	ex af,af'			;6067
	add hl,bc			;6068
	ld b,005h		;6069
	ld (bc),a			;606b
	inc bc			;606c
	ld b,005h		;606d
	ex af,af'			;606f
	rlca			;6070
	inc b			;6071
	dec b			;6072
	ld (bc),a			;6073
	ld bc,00705h		;6074
	inc b			;6077
	ex af,af'			;6078
	ld b,003h		;6079
	ld (bc),a			;607b
	dec b			;607c
	add hl,bc			;607d
	rlca			;607e
	inc b			;607f
	ld b,008h		;6080
	add hl,bc			;6082
	dec b			;6083
	ld bc,00609h		;6084
	ex af,af'			;6087
	inc b			;6088
	ld (bc),a			;6089
	rlca			;608a
	dec b			;608b
	inc bc			;608c
	add hl,bc			;608d
	ld b,001h		;608e
	rlca			;6090
	dec b			;6091
	ld (bc),a			;6092
	inc b			;6093
	ld bc,00409h		;6094
	inc bc			;6097
	dec b			;6098
	inc bc			;6099
	rlca			;609a
	ld (bc),a			;609b
	ex af,af'			;609c
	ld b,004h		;609d
	add hl,bc			;609f
	ld (bc),a			;60a0
	rlca			;60a1
	add hl,bc			;60a2
	inc bc			;60a3
L_60A4:
	call L_60AE		;60a4
	call L_6120		;60a7
	call 032d2h		;60aa   ; -> motor sprites_libres
	ret			;60ad
L_60AE:
	ld hl,0c940h		;60ae
	ld de,0c941h		;60b1
	ld bc,0007fh		;60b4
	ld (hl),000h		;60b7
	ldir		;60b9
	xor a			;60bb   ; A = el valor (pon_variable)
	ld de,0209dh		;60bc   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;60bf   ; -> motor pon_variable
	call L_60C9		;60c2
	call L_60F8		;60c5
	ret			;60c8
L_60C9:
	ld a,(0c090h)		;60c9
	and 003h		;60cc
	ld (0c090h),a		;60ce
	add a,a			;60d1
	add a,a			;60d2
	add a,a			;60d3   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,L_6004		;60d4
	call 009f5h		;60d7   ; -> motor suma_a_hl_m
	ld de,0c9b0h		;60da
	ld bc,00004h		;60dd
	ldir		;60e0
	ret			;60e2
L_60E3:
	ld a,(0c090h)		;60e3
	add a,a			;60e6
	add a,a			;60e7
	add a,a			;60e8   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,l6008h		;60e9
	call 009f5h		;60ec   ; -> motor suma_a_hl_m
	ld de,0c9b0h		;60ef
	ld bc,00004h		;60f2
	ldir		;60f5
	ret			;60f7
L_60F8:
	call 02c6bh		;60f8   ; -> motor L_2C6B
	call L_6814		;60fb
	ld hl,00612h		;60fe
	ld (0c99bh),hl		;6101
	ld hl,06a8eh		;6104
	ld de,0a808h		;6107
	call L_6751		;610a
	call L_680E		;610d
	ld hl,01012h		;6110
	ld (0c99bh),hl		;6113
	ld hl,0696eh		;6116
	ld de,02808h		;6119
	call L_6751		;611c
	ret			;611f
L_6120:
	call L_615A		;6120
	call L_66B7		;6123
L_6126:
	call L_6136		;6126
	ld a,(0c042h)		;6129   ; A = 0xC042 cuenta_n_m (cuenta de cuadros que baja)
	or a			;612c
	jr nz,L_6126		;612d
	ld a,(0c989h)		;612f
	or a			;6132
	jr z,L_6120		;6133
	ret			;6135
L_6136:
	ld a,(0c98ah)		;6136
	or a			;6139
	ret z			;613a
	ld hl,0c03ch		;613b   ; HL apunta a 0xC03C cuadro_m (sube en cada interrupcion)
	ld a,(hl)			;613e
	cp 03ch		;613f
	ret c			;6141
	ld (hl),000h		;6142
	ld hl,0c98ch		;6144
	dec (hl)			;6147
	push af			;6148
	ld a,(hl)			;6149
	cp 007h		;614a
	call z,L_60E3		;614c
	call L_6893		;614f
	pop af			;6152
	ret nz			;6153
	ld a,001h		;6154
	ld (0c98bh),a		;6156
	ret			;6159
L_615A:
	ld a,(0c988h)		;615a   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;615d   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6160..0x6176  (22 bytes)
DATA_6160:
	defb 076h,061h,0ffh,061h,00eh,062h,02ch,062h,04ah,062h,071h,062h,0a8h,062h,0d6h,062h	; 6160  va.a.b,bJbqb.b.b
	defb 005h,063h,00dh,063h,015h,063h	; 6170

; ======================================================================
; CODIGO 0x6176..0x6585  (1039 bytes)
; ======================================================================


L_6176:
	ld a,036h		;6176
	call 00257h		;6178   ; -> motor L_0257
	ld a,03ch		;617b
	ld (0c042h),a		;617d   ; 0xC042 cuenta_n_m = A (cuenta de cuadros que baja)
	xor a			;6180
	ld (0c98ah),a		;6181
	ld (0c9b8h),a		;6184
	ld hl,0c940h		;6187
	ld de,0c941h		;618a
	ld bc,00047h		;618d
	ld (hl),a			;6190
	ldir		;6191
	ld hl,0c990h		;6193
	ld de,0c991h		;6196
	ld bc,00009h		;6199
	ld (hl),a			;619c
	ldir		;619d
	ld a,005h		;619f
	ld (0c9a2h),a		;61a1
	ld (0c9a4h),a		;61a4
	ld a,001h		;61a7
	ld (0c9a3h),a		;61a9
	xor a			;61ac
	ld (0c9a5h),a		;61ad
	ld a,(0c9b3h)		;61b0
	ld (0c9b9h),a		;61b3
	ld a,(0c014h)		;61b6   ; A = 0xC014 cuadros_m (cuadros desde la vuelta anterior)
	and 00fh		;61b9
	ld (0c9bah),a		;61bb
	ld a,r		;61be
	and 00fh		;61c0
	ld (0c9bbh),a		;61c2
	ld a,001h		;61c5
	ld (0c945h),a		;61c7
	inc a			;61ca
	ld (0c94dh),a		;61cb
	inc a			;61ce
	ld (0c955h),a		;61cf
	inc a			;61d2
	ld (0c95dh),a		;61d3
	inc a			;61d6
	ld (0c965h),a		;61d7
	inc a			;61da
	ld (0c96dh),a		;61db
	inc a			;61de
	ld (0c975h),a		;61df
	inc a			;61e2
	ld (0c97dh),a		;61e3
	inc a			;61e6
	ld (0c985h),a		;61e7
	call L_6840		;61ea
	call L_6847		;61ed
	xor a			;61f0
	ld (0c98ch),a		;61f1
	call L_6893		;61f4
	call L_670C		;61f7
L_61FA:
	ld hl,0c988h		;61fa
	inc (hl)			;61fd
	ret			;61fe
L_61FF:
	ld a,004h		;61ff
	ld (0c042h),a		;6201   ; 0xC042 cuenta_n_m = A (cuenta de cuadros que baja)
	ld a,03ch		;6204
	ld (0c99eh),a		;6206
	call L_6718		;6209
	jr L_61FA		;620c
L_620E:
	ld a,004h		;620e
	ld (0c042h),a		;6210   ; 0xC042 cuenta_n_m = A (cuenta de cuadros que baja)
	ld a,(0c99eh)		;6213
	bit 1,a		;6216
	push af			;6218
	call nz,L_670C		;6219
	pop af			;621c
	call z,L_6718		;621d
	ld hl,0c99eh		;6220
	dec (hl)			;6223
	ret nz			;6224
	ld a,001h		;6225
	ld (0c042h),a		;6227   ; 0xC042 cuenta_n_m = A (cuenta de cuadros que baja)
	jr L_61FA		;622a
L_622C:
	ld a,001h		;622c
	ld (0c042h),a		;622e   ; 0xC042 cuenta_n_m = A (cuenta de cuadros que baja)
	call L_671C		;6231
	ld a,014h		;6234
	ld (0c98ch),a		;6236
	call L_6893		;6239
	ld a,001h		;623c
	ld (0c98ah),a		;623e
	xor a			;6241
	ld (0c98bh),a		;6242
	ld (0c03ch),a		;6245   ; 0xC03C cuadro_m = A (sube en cada interrupcion)
	jr L_61FA		;6248
L_624A:
	ld a,(0c98bh)		;624a
	or a			;624d
	jr nz,L_6259		;624e
	ld a,001h		;6250
	ld (0c042h),a		;6252   ; 0xC042 cuenta_n_m = A (cuenta de cuadros que baja)
	call L_6320		;6255
	ret			;6258
L_6259:
	xor a			;6259
	ld (0c98ah),a		;625a
	ld a,001h		;625d
	ld (0c042h),a		;625f   ; 0xC042 cuenta_n_m = A (cuenta de cuadros que baja)
	ld a,001h		;6262
	call L_6334		;6264
	ld a,005h		;6267
	ld (0c9a2h),a		;6269
	call L_6720		;626c
	jr L_61FA		;626f
L_6271:
	ld a,002h		;6271
	ld (0c042h),a		;6273   ; 0xC042 cuenta_n_m = A (cuenta de cuadros que baja)
	call L_6567		;6276
	call L_6557		;6279
	ret nz			;627c
	ld de,0209eh		;627d   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6280   ; -> motor lee_variable
	push af			;6283
	ld de,0209dh		;6284   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6287   ; -> motor lee_variable
	pop bc			;628a
	cp b			;628b
	jr c,L_629D		;628c
	jr z,L_629D		;628e
	ld a,014h		;6290
	ld (0c99eh),a		;6292
	ld a,037h		;6295
	call 00257h		;6297   ; -> motor L_0257
	jp L_61FA		;629a
L_629D:
	ld a,038h		;629d
	call 00257h		;629f   ; -> motor L_0257
	ld a,00ah		;62a2
	ld (0c988h),a		;62a4
	ret			;62a7
L_62A8:
	ld a,004h		;62a8
	ld (0c042h),a		;62aa   ; 0xC042 cuenta_n_m = A (cuenta de cuadros que baja)
	ld a,(0c99eh)		;62ad
	bit 1,a		;62b0
	push af			;62b2
	call nz,L_6827		;62b3
	pop af			;62b6
	push af			;62b7
	call nz,L_6840		;62b8
	pop af			;62bb
	push af			;62bc
	call z,L_6847		;62bd
	pop af			;62c0
	push af			;62c1
	call z,L_681A		;62c2
	pop af			;62c5
	ld hl,0c99eh		;62c6
	dec (hl)			;62c9
	ret nz			;62ca
	call L_6847		;62cb
	ld a,014h		;62ce
	ld (0c99eh),a		;62d0
	jp L_61FA		;62d3
L_62D6:
	ld a,001h		;62d6
	ld (0c042h),a		;62d8   ; 0xC042 cuenta_n_m = A (cuenta de cuadros que baja)
	ld a,004h		;62db
	ld (0c042h),a		;62dd   ; 0xC042 cuenta_n_m = A (cuenta de cuadros que baja)
	ld a,(0c99eh)		;62e0
	bit 1,a		;62e3
	push af			;62e5
	call nz,L_681A		;62e6
	pop af			;62e9
	push af			;62ea
	call nz,L_6847		;62eb
	pop af			;62ee
	push af			;62ef
	call z,L_6839		;62f0
	pop af			;62f3
	call z,L_6827		;62f4
	ld hl,0c99eh		;62f7
	dec (hl)			;62fa
	ret nz			;62fb
	call L_6847		;62fc
	call L_6839		;62ff
	jp L_61FA		;6302
L_6305:
	ld a,001h		;6305
	ld (0c042h),a		;6307   ; 0xC042 cuenta_n_m = A (cuenta de cuadros que baja)
	jp L_61FA		;630a
L_630D:
	ld a,001h		;630d
	ld (0c042h),a		;630f   ; 0xC042 cuenta_n_m = A (cuenta de cuadros que baja)
	jp L_61FA		;6312
L_6315:
	ld a,03ch		;6315
	ld (0c042h),a		;6317   ; 0xC042 cuenta_n_m = A (cuenta de cuadros que baja)
	ld a,001h		;631a
	ld (0c989h),a		;631c
	ret			;631f
L_6320:
	call L_6327		;6320
	call L_64A8		;6323
	ret			;6326
L_6327:
	call L_63FC		;6327
	jr nz,L_6340		;632a
	ld a,(0c9a0h)		;632c
	or a			;632f
	jr nz,L_637A		;6330
	ld a,001h		;6332
L_6334:
	push af			;6334
	ld a,(0c9a3h)		;6335
	ld (0c9a5h),a		;6338
	pop af			;633b
	ld (0c9a3h),a		;633c
	ret			;633f
L_6340:
	ld hl,0c9a0h		;6340
	ld (hl),001h		;6343
	ld a,(0c9a8h)		;6345
	ld b,001h		;6348
	rrca			;634a
	jr c,L_6371		;634b
	inc b			;634d
	rrca			;634e
	jr c,L_6371		;634f
	inc b			;6351
	rrca			;6352
	jr c,L_6371		;6353
	inc b			;6355
	rrca			;6356
	jr c,L_6371		;6357
	inc b			;6359
	rrca			;635a
	jr c,L_6371		;635b
	inc b			;635d
	rrca			;635e
	jr c,L_6371		;635f
	inc b			;6361
	rrca			;6362
	jr c,L_6371		;6363
	inc b			;6365
	rrca			;6366
	jr c,L_6371		;6367
	inc b			;6369
	ld a,(0c9aah)		;636a
	rrca			;636d
	jr c,L_6371		;636e
	ret			;6370
L_6371:
	ld a,b			;6371
	ld (0c9a2h),a		;6372
	ld a,095h		;6375
	call 00257h		;6377   ; -> motor L_0257
L_637A:
	ld a,(0c9a0h)		;637a
	dec a			;637d
	jr z,L_638A		;637e
	dec a			;6380
	jr z,L_638E		;6381
	dec a			;6383
	jr z,L_638E		;6384
	dec a			;6386
	jr z,L_638E		;6387
	ret			;6389
L_638A:
	call L_6398		;638a
	ret			;638d
L_638E:
	ld hl,0c9a1h		;638e
	dec (hl)			;6391
	ret nz			;6392
	xor a			;6393
	ld (0c9a0h),a		;6394
	ret			;6397
L_6398:
	ld a,(0c9a2h)		;6398
	add a,a			;639b
	add a,a			;639c
	add a,a			;639d   ; A = la entrada (byte_de_tabla)
	ld hl,0c93bh		;639e   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;63a1   ; -> motor byte_de_tabla_m
	dec a			;63a4
	jr z,L_63BA		;63a5
	dec a			;63a7
	jr z,L_63DB		;63a8
	ld a,002h		;63aa
	call L_6334		;63ac
	ld a,00ch		;63af
	ld (0c9a1h),a		;63b1
	ld a,003h		;63b4
	ld (0c9a0h),a		;63b6
	ret			;63b9
L_63BA:
	ld (hl),000h		;63ba
	dec hl			;63bc
	dec hl			;63bd
	ld (hl),000h		;63be
	dec hl			;63c0
	ld (hl),003h		;63c1
	call L_6494		;63c3
	ld a,003h		;63c6
	call L_6334		;63c8
	ld a,00ch		;63cb
	ld (0c9a1h),a		;63cd
	ld a,002h		;63d0
	ld (0c9a0h),a		;63d2
	ld a,09ah		;63d5
	call 00257h		;63d7   ; -> motor L_0257
	ret			;63da
L_63DB:
	ld (hl),000h		;63db
	dec hl			;63dd
	dec hl			;63de
	ld (hl),000h		;63df
	dec hl			;63e1
	ld (hl),005h		;63e2
	call L_6481		;63e4
	ld a,004h		;63e7
	call L_6334		;63e9
	ld a,00ch		;63ec
	ld (0c9a1h),a		;63ee
	ld a,004h		;63f1
	ld (0c9a0h),a		;63f3
	ld a,0a3h		;63f6
	call 00257h		;63f8   ; -> motor L_0257
	ret			;63fb
L_63FC:
	ld a,003h		;63fc   ; A = la fila del teclado (fila_teclado)
	call 00bebh		;63fe   ; -> motor fila_teclado_m
	cpl			;6401
	push af			;6402
	ld a,004h		;6403   ; A = la fila del teclado (fila_teclado)
	call 00bebh		;6405   ; -> motor fila_teclado_m
	cpl			;6408
	pop bc			;6409
	rra			;640a
	rr b		;640b
	rra			;640d
	rr b		;640e
	push af			;6410
	push bc			;6411
	ld a,005h		;6412   ; A = la fila del teclado (fila_teclado)
	call 00bebh		;6414   ; -> motor fila_teclado_m
	cpl			;6417
	rra			;6418
	rra			;6419
	rra			;641a
	pop bc			;641b
	rr b		;641c
	ld a,b			;641e
	rra			;641f
	rra			;6420
	rra			;6421
	rra			;6422
	rr b		;6423
	pop af			;6425
	rra			;6426
	rra			;6427
	rra			;6428
	rr b		;6429
	push bc			;642b
	ld a,000h		;642c   ; A = la fila del teclado (fila_teclado)
	call 00bebh		;642e   ; -> motor fila_teclado_m
	cpl			;6431
	rla			;6432
	pop bc			;6433
	rr b		;6434
	push bc			;6436
	ld a,001h		;6437   ; A = la fila del teclado (fila_teclado)
	call 00bebh		;6439   ; -> motor fila_teclado_m
	cpl			;643c
	rra			;643d
	pop bc			;643e
	rr b		;643f
	and 001h		;6441
	ld (0c9adh),a		;6443
	ld a,b			;6446
	ld (0c9ach),a		;6447
	ld a,009h		;644a   ; A = la fila del teclado (fila_teclado)
	call 00bebh		;644c   ; -> motor fila_teclado_m
	cpl			;644f
	push af			;6450
	ld a,00ah		;6451   ; A = la fila del teclado (fila_teclado)
	call 00bebh		;6453   ; -> motor fila_teclado_m
	cpl			;6456
	pop bc			;6457
	rra			;6458
	rr b		;6459
	rra			;645b
	rr b		;645c
	rra			;645e
	rr b		;645f
	rra			;6461
	rr b		;6462
	push bc			;6464
	and 001h		;6465
	ld hl,0c9adh		;6467
	or (hl)			;646a
	ld hl,0c9abh		;646b
	call 00b87h		;646e   ; -> motor L_0B87
	pop af			;6471
	ld hl,0c9ach		;6472
	or (hl)			;6475
	ld hl,0c9a9h		;6476
	call 00b87h		;6479   ; -> motor L_0B87
	ld hl,0c9aah		;647c
	or (hl)			;647f
	ret			;6480
L_6481:
	ld de,0209dh		;6481   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6484   ; -> motor lee_variable
	or a			;6487
	ret z			;6488
	dec a			;6489   ; A = el valor (pon_variable)
	ld de,0209dh		;648a   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;648d   ; -> motor pon_variable
	call L_687F		;6490
	ret			;6493
L_6494:
	ld de,0209dh		;6494   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6497   ; -> motor lee_variable
	cp 063h		;649a
	ret nc			;649c
	inc a			;649d   ; A = el valor (pon_variable)
	ld de,0209dh		;649e   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;64a1   ; -> motor pon_variable
	call L_687F		;64a4
	ret			;64a7
L_64A8:
	call L_64AF		;64a8
	call L_6567		;64ab
	ret			;64ae
L_64AF:
	ld hl,0c9b9h		;64af
	dec (hl)			;64b2
	ret nz			;64b3
	call L_64D1		;64b4
	ret nz			;64b7
	ld a,(0c9bch)		;64b8
	and 007h		;64bb
	ret nz			;64bd
	call L_64E6		;64be
	ld b,000h		;64c1
	jr nz,L_64C6		;64c3
	inc b			;64c5
L_64C6:
	ld a,(0c9bch)		;64c6
	sub b			;64c9
	and 00fh		;64ca
	ret nz			;64cc
	call L_64E6		;64cd
	ret			;64d0
L_64D1:
	ld a,(0c9b8h)		;64d1
	ld hl,0c9b2h		;64d4
	cp (hl)			;64d7
	jr nc,L_652C		;64d8
	ld a,(0c9b3h)		;64da
	ld b,a			;64dd
	ld a,r		;64de
	and 007h		;64e0
	add a,b			;64e2
	ld (0c9b9h),a		;64e3
L_64E6:
	ld a,(0c090h)		;64e6
	add a,a			;64e9
	add a,a			;64ea
	add a,a			;64eb
	add a,a			;64ec   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,06064h		;64ed
	call 009f5h		;64f0   ; -> motor suma_a_hl_m
	ld a,(0c9bah)		;64f3
	and 00fh		;64f6   ; A = la entrada (byte_de_tabla)
	call 00a09h		;64f8   ; -> motor byte_de_tabla_m
	ld c,a			;64fb
	ld hl,0c9bah		;64fc
	ld a,(hl)			;64ff
	inc a			;6500
	and 00fh		;6501
	ld (hl),a			;6503
	ld a,(0c090h)		;6504
	add a,a			;6507
	add a,a			;6508
	add a,a			;6509
	add a,a			;650a   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,06024h		;650b
	call 009f5h		;650e   ; -> motor suma_a_hl_m
	ld a,(0c9bbh)		;6511
	and 00fh		;6514   ; A = la entrada (byte_de_tabla)
	call 00a09h		;6516   ; -> motor byte_de_tabla_m
	ld b,a			;6519
	ld hl,0c9bbh		;651a
	ld a,(hl)			;651d
	inc a			;651e
	cp 010h		;651f
	jr c,L_6525		;6521
	ld a,r		;6523
L_6525:
	and 00fh		;6525
	ld (hl),a			;6527
	call L_6534		;6528
	ret z			;652b
L_652C:
	ld a,001h		;652c
	ld (0c9b9h),a		;652e
	or 0ffh		;6531
	ret			;6533
L_6534:
	ld a,c			;6534
	add a,a			;6535
	add a,a			;6536
	add a,a			;6537   ; A = la entrada (byte_de_tabla)
	ld hl,0c938h		;6538   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;653b   ; -> motor byte_de_tabla_m
	or a			;653e
	ret nz			;653f
	ld (hl),b			;6540
	inc hl			;6541
	ld (hl),000h		;6542
	inc hl			;6544
	ld (hl),000h		;6545
	inc hl			;6547
	ld (hl),000h		;6548
	inc hl			;654a
	ld (hl),000h		;654b
	ld hl,0c9b8h		;654d
	inc (hl)			;6550
	ld hl,0c9bch		;6551
	inc (hl)			;6554
	xor a			;6555
	ret			;6556
L_6557:
	ld hl,0c940h		;6557
	ld b,009h		;655a
	ld de,00008h		;655c
	xor a			;655f
L_6560:
	cp (hl)			;6560
	ret nz			;6561
	add hl,de			;6562
	dec b			;6563
	jr nz,L_6560		;6564
	ret			;6566
L_6567:
	ld ix,0c940h		;6567
	ld a,009h		;656b
	ld (0c99dh),a		;656d
L_6570:
	call L_657F		;6570
	ld bc,00008h		;6573
	add ix,bc		;6576
	ld hl,0c99dh		;6578
	dec (hl)			;657b
	jr nz,L_6570		;657c
	ret			;657e
L_657F:
	ld a,(ix+000h)		;657f   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;6582   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6585..0x6591  (12 bytes)
DATA_6585:
	defb 00dh,066h,091h,065h,0a5h,065h,0b5h,065h,0c5h,065h,0d9h,065h	; 6585  .f.e.e.e.e.e

; ======================================================================
; CODIGO 0x6591..0x6597  (6 bytes)
; ======================================================================


L_6591:
	ld a,(ix+001h)		;6591   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;6594   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6597..0x65a5  (14 bytes)
DATA_6597:
	defb 0feh,065h,01ah,066h,028h,066h,05ch,066h,06eh,066h,07ch,066h,0e9h,065h	; 6597  .e.f(f\fnf|f.e

; ======================================================================
; CODIGO 0x65a5..0x65ab  (6 bytes)
; ======================================================================


L_65A5:
	ld a,(ix+001h)		;65a5   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;65a8   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS sin identificar  0x65ab..0x65b5  (10 bytes)
DATA_65AB:
	defb 0feh,065h,01ah,066h,06eh,066h,07ch,066h,0e9h,065h	; 65ab  .e.fnf|f.e

; ======================================================================
; CODIGO 0x65b5..0x65bb  (6 bytes)
; ======================================================================


L_65B5:
	ld a,(ix+001h)		;65b5   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;65b8   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS sin identificar  0x65bb..0x65c5  (10 bytes)
DATA_65BB:
	defb 012h,066h,06eh,066h,06eh,066h,07ch,066h,0e9h,065h	; 65bb  .fnfnf|f.e

; ======================================================================
; CODIGO 0x65c5..0x65cb  (6 bytes)
; ======================================================================


L_65C5:
	ld a,(ix+001h)		;65c5   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;65c8   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS sin identificar  0x65cb..0x65d9  (14 bytes)
DATA_65CB:
	defb 00eh,066h,01ah,066h,046h,066h,05ch,066h,06eh,066h,07ch,066h,0e9h,065h	; 65cb  .f.fFf\fnf|f.e

; ======================================================================
; CODIGO 0x65d9..0x65df  (6 bytes)
; ======================================================================


L_65D9:
	ld a,(ix+001h)		;65d9   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;65dc   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS sin identificar  0x65df..0x65e9  (10 bytes)
DATA_65DF:
	defb 016h,066h,06eh,066h,06eh,066h,07ch,066h,0e9h,065h	; 65df  .fnfnf|f.e

; ======================================================================
; CODIGO 0x65e9..0x679d  (436 bytes)
; ======================================================================


L_65E9:
	ld (ix+000h),000h		;65e9
	ld (ix+001h),000h		;65ed
	ld (ix+003h),000h		;65f1
	ld (ix+004h),000h		;65f5
	ld hl,0c9b8h		;65f9
	dec (hl)			;65fc
	ret			;65fd
L_65FE:
	ld a,001h		;65fe
L_6600:
	call L_668B		;6600
	call L_66A9		;6603
	ld (ix+003h),000h		;6606
	inc (ix+001h)		;660a
L_660D:
	ret			;660d
L_660E:
	ld a,007h		;660e
	jr L_6600		;6610
L_6612:
	ld a,006h		;6612
	jr L_6600		;6614
L_6616:
	ld a,00ch		;6616
	jr L_6600		;6618
L_661A:
	dec (ix+002h)		;661a
	ret nz			;661d
	call L_66A9		;661e
	call L_6693		;6621
	inc (ix+001h)		;6624
	ret			;6627
L_6628:
	dec (ix+002h)		;6628
	jr z,L_6638		;662b
	ld a,(ix+002h)		;662d
	cp 007h		;6630
	ret nc			;6632
	ld (ix+003h),001h		;6633
	ret			;6637
L_6638:
	ld (ix+003h),001h		;6638
L_663C:
	call L_66B0		;663c
	call L_6693		;663f
	inc (ix+001h)		;6642
	ret			;6645
L_6646:
	dec (ix+002h)		;6646
	jr z,L_6656		;6649
	ld a,(ix+002h)		;664b
	cp 007h		;664e
	ret nc			;6650
	ld (ix+003h),002h		;6651
	ret			;6655
L_6656:
	ld (ix+003h),002h		;6656
	jr L_663C		;665a
L_665C:
	dec (ix+002h)		;665c
	ret nz			;665f
	call L_66A9		;6660
	call L_669E		;6663
	ld (ix+003h),000h		;6666
	inc (ix+001h)		;666a
	ret			;666d
L_666E:
	dec (ix+002h)		;666e
	ret nz			;6671
	call L_66A9		;6672
	call L_669E		;6675
	inc (ix+001h)		;6678
	ret			;667b
L_667C:
	dec (ix+002h)		;667c
	ret nz			;667f
	call L_66A9		;6680
	xor a			;6683
	call L_668B		;6684
	inc (ix+001h)		;6687
	ret			;668a
L_668B:
	ld (ix+004h),a		;668b
	dec a			;668e
	ld (ix+006h),a		;668f
	ret			;6692
L_6693:
	ld a,(ix+004h)		;6693
	ld (ix+006h),a		;6696
	inc a			;6699
	ld (ix+004h),a		;669a
	ret			;669d
L_669E:
	ld a,(ix+004h)		;669e
	ld (ix+006h),a		;66a1
	dec a			;66a4
	ld (ix+004h),a		;66a5
	ret			;66a8
L_66A9:
	ld a,(0c9b0h)		;66a9
	ld (ix+002h),a		;66ac
	ret			;66af
L_66B0:
	ld a,(0c9b1h)		;66b0
	ld (ix+002h),a		;66b3
	ret			;66b6
L_66B7:
	call L_66BE		;66b7
	call L_66E4		;66ba
	ret			;66bd
L_66BE:
	ld ix,0c940h		;66be
	ld b,009h		;66c2
L_66C4:
	push bc			;66c4
	call L_66D1		;66c5
	ld bc,00008h		;66c8
	add ix,bc		;66cb
	pop bc			;66cd
	djnz L_66C4		;66ce
	ret			;66d0
L_66D1:
	ld a,(ix+000h)		;66d1
	or a			;66d4
	ret z			;66d5
	ld a,(ix+004h)		;66d6
	cp (ix+006h)		;66d9
	ld (ix+006h),a		;66dc
	ret z			;66df
	call L_672D		;66e0
	ret			;66e3
L_66E4:
	ld a,(0c9a2h)		;66e4
	ld hl,0c9a4h		;66e7
	cp (hl)			;66ea
	jr z,L_66FC		;66eb
	ld c,(hl)			;66ed
	ld (hl),a			;66ee
	ld b,000h		;66ef
	call L_6724		;66f1
	ld bc,(0c9a2h)		;66f4
	call L_6724		;66f8
	ret			;66fb
L_66FC:
	ld a,(0c9a3h)		;66fc
	ld hl,0c9a5h		;66ff
	cp (hl)			;6702
	ld (hl),a			;6703
	ld bc,(0c9a2h)		;6704
	call nz,L_6724		;6708
	ret			;670b
L_670C:
	call L_6814		;670c
	ld b,000h		;670f
	call L_673B		;6711
	call L_680E		;6714
	ret			;6717
L_6718:
	ld b,001h		;6718
	jr L_673B		;671a
L_671C:
	ld b,002h		;671c
	jr L_673B		;671e
L_6720:
	ld b,003h		;6720
	jr L_673B		;6722
L_6724:
	ld de,00302h		;6724
	ld a,001h		;6727
	call L_6744		;6729
	ret			;672c
L_672D:
	ld b,(ix+004h)		;672d
	ld c,(ix+005h)		;6730
	ld de,00403h		;6733
	xor a			;6736
	call L_6744		;6737
	ret			;673a
L_673B:
	ld de,00401h		;673b
	ld a,002h		;673e
	call L_6744		;6740
	ret			;6743
L_6744:
	ld (0c99ah),a		;6744
	ld (0c99bh),de		;6747
	call L_6785		;674b
	call L_67C1		;674e
L_6751:
	call L_6760		;6751
	call L_6776		;6754
	push hl			;6757
	ld hl,0c99bh		;6758
	dec (hl)			;675b
	pop hl			;675c
	jr nz,L_6751		;675d
	ret			;675f
L_6760:
	ld a,(0c99ch)		;6760
	ld b,a			;6763
L_6764:
	push bc			;6764
	push de			;6765
	push hl			;6766
	ld a,(hl)			;6767
	call L_67ED		;6768
	pop hl			;676b
	inc hl			;676c
	pop de			;676d
	ld a,d			;676e
	add a,008h		;676f
	ld d,a			;6771
	pop bc			;6772
	djnz L_6764		;6773
	ret			;6775
L_6776:
	ld a,(0c99ch)		;6776
	add a,a			;6779
	add a,a			;677a
	add a,a			;677b
	neg		;677c
	add a,d			;677e
	ld d,a			;677f
	ld a,e			;6780
	add a,008h		;6781
	ld e,a			;6783
	ret			;6784
L_6785:
	ld a,(0c99ah)		;6785
	ld hl,0679bh		;6788
	or a			;678b
	jr z,L_6798		;678c
	ld hl,067adh		;678e
	dec a			;6791
	jr z,L_6798		;6792
	ld de,0b078h		;6794
	ret			;6797
L_6798:
	ld a,c			;6798
	call 00a28h		;6799   ; -> motor palabra_a_de
	ret			;679c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x679d..0x67c1  (36 bytes)
DATA_679D:
	defb 070h,030h,070h,058h,070h,080h,048h,030h,048h,058h,048h,080h,020h,030h,020h,058h	; 679d  p0pXp.H0HXH. 0 X
	defb 020h,080h,060h,038h,060h,060h,060h,088h,038h,038h,038h,060h,038h,088h,010h,038h	; 67ad   .`8```.888`8..8
	defb 010h,060h,010h,088h	; 67bd

; ======================================================================
; CODIGO 0x67c1..0x6834  (115 bytes)
; ======================================================================


L_67C1:
	ld a,(0c99ah)		;67c1
	or a			;67c4
	jr z,L_67E0		;67c5
	dec a			;67c7
	jr z,L_67D4		;67c8
	ld a,b			;67ca
	add a,a			;67cb
	add a,a			;67cc   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,0695eh		;67cd
	call 009f5h		;67d0   ; -> motor suma_a_hl_m
	ret			;67d3
L_67D4:
	ld a,b			;67d4
	add a,a			;67d5
	ld b,a			;67d6
	add a,a			;67d7
	add a,b			;67d8   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,06940h		;67d9
	call 009f5h		;67dc   ; -> motor suma_a_hl_m
	ret			;67df
L_67E0:
	ld a,b			;67e0
	add a,a			;67e1
	add a,a			;67e2
	ld b,a			;67e3
	add a,a			;67e4
	add a,b			;67e5   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,068a4h		;67e6
	call 009f5h		;67e9   ; -> motor suma_a_hl_m
	ret			;67ec
L_67ED:
	call L_67FE		;67ed
	ld bc,00808h		;67f0   ; BC = ancho x alto (copia_hmmm)
	ld a,(0c028h)		;67f3   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	rlca			;67f6
	rlca			;67f7
	or 002h		;67f8   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 00f0ch		;67fa   ; -> motor copia_hmmm_nucleo
	ret			;67fd
L_67FE:
	ld l,a			;67fe
	and 01fh		;67ff
	add a,a			;6801
	add a,a			;6802
	add a,a			;6803
	ld h,a			;6804
	ld a,l			;6805
	and 0e0h		;6806
	rrca			;6808
	rrca			;6809
	add a,080h		;680a
	ld l,a			;680c
	ret			;680d
L_680E:
	ld a,080h		;680e
	ld (0680bh),a		;6810
	ret			;6813
L_6814:
	ld a,0c0h		;6814
	ld (0680bh),a		;6816
	ret			;6819
L_681A:
	ld hl,06834h		;681a
	ld de,0b43bh		;681d
	ld bc,00f0fh		;6820
	call 0380ah		;6823   ; -> motor L_380A
	ret			;6826
L_6827:
	ld hl,06834h		;6827
	ld de,0b44fh		;682a
	ld bc,00f0fh		;682d
	call 0380ah		;6830   ; -> motor L_380A
	ret			;6833

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6834..0x6839  (5 bytes)
DATA_6834:
	defb 0feh,0feh,0feh,0feh,0ffh	; 6834

; ======================================================================
; CODIGO 0x6839..0x68a4  (107 bytes)
; ======================================================================


L_6839:
	call L_6866		;6839
	call L_684E		;683c
	ret			;683f
L_6840:
	call L_686B		;6840
	call L_684E		;6843
	ret			;6846
L_6847:
	call L_687F		;6847
	call L_685A		;684a
	ret			;684d
L_684E:
	ld l,000h		;684e
	ld de,0c43bh		;6850
	ld bc,0040fh		;6853
	call 038a6h		;6856   ; -> motor L_38A6
	ret			;6859
L_685A:
	ld l,000h		;685a
	ld de,0c44fh		;685c
	ld bc,0050fh		;685f
	call 038a6h		;6862   ; -> motor L_38A6
	ret			;6865
L_6866:
	ld de,0209dh		;6866
	jr L_686E		;6869
L_686B:
	ld de,0209eh		;686b
L_686E:
	call 018c4h		;686e   ; -> motor lee_variable
	call 00b65h		;6871   ; -> motor a_bcd
	ld l,e			;6874
	ld de,0b43bh		;6875
	ld bc,0040fh		;6878
	call 038a6h		;687b   ; -> motor L_38A6
	ret			;687e
L_687F:
	ld de,0209dh		;687f   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6882   ; -> motor lee_variable
	call 00b65h		;6885   ; -> motor a_bcd
	ld l,e			;6888
	ld de,0b44fh		;6889
	ld bc,0050fh		;688c
	call 038a6h		;688f   ; -> motor L_38A6
	ret			;6892
L_6893:
	ld a,(0c98ch)		;6893
	call 00b65h		;6896   ; -> motor a_bcd
	ld l,e			;6899
	ld de,0b664h		;689a
	ld bc,0030fh		;689d
	call 038a6h		;68a0   ; -> motor L_38A6
	ret			;68a3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x68a4..0x7000  (1884 bytes)
DATA_68A4:
	defb 020h,021h,022h,023h,024h,025h,026h,027h,028h,029h,02ah,02bh,02ch,02dh,02eh,02fh	; 68a4   !"#$%&'()*+,-./
	defb 030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,03ah,03bh,03ch,03dh,03eh,03fh	; 68b4  0123456789:.<=>?
	defb 040h,041h,042h,043h,044h,045h,046h,047h,048h,049h,04ah,04bh,04ch,04dh,04eh,04fh	; 68c4  @ABCDEFGHIJKLMNO
	defb 050h,051h,052h,053h,054h,055h,056h,057h,058h,059h,05ah,05bh,05ch,05dh,05eh,05fh	; 68d4  PQRSTUVWXYZ[\]^_
	defb 060h,061h,062h,063h,064h,065h,066h,067h,068h,069h,06ah,06bh,06ch,06dh,06eh,06fh	; 68e4  `abcdefghijklmno
	defb 070h,071h,072h,073h,074h,075h,076h,077h,078h,079h,07ah,07bh,07ch,07dh,07eh,07fh	; 68f4  pqrstuvwxyz{|}~.
	defb 080h,081h,082h,083h,084h,085h,086h,087h,088h,089h,08ah,08bh,08ch,08dh,08eh,08fh	; 6904  ................
	defb 090h,091h,092h,093h,094h,095h,096h,097h,098h,099h,09ah,09bh,09ch,09dh,09eh,09fh	; 6914  ................
	defb 0a0h,0a1h,0a2h,0a3h,0a4h,0a5h,0a6h,0a7h,0a8h,0a9h,0aah,0abh,0ach,0adh,0aeh,0afh	; 6924  ................
	defb 0b0h,0b1h,0b2h,0b3h,0b4h,0b5h,0b6h,0b7h,0b8h,0b9h,0bah,0bbh,001h,002h,003h,004h	; 6934  ................
	defb 005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh,010h,011h,012h,013h,014h	; 6944  ................
	defb 015h,016h,017h,018h,019h,01ah,01bh,01ch,01dh,01eh,045h,046h,046h,047h,0bch,0bdh	; 6954  ..........EFFG..
	defb 0beh,0bfh,0c0h,0c1h,0c2h,0c3h,0d6h,0d7h,0d8h,0d9h,0c4h,0c6h,0c5h,0c6h,0c6h,0c6h	; 6964  ................
	defb 0c5h,0c6h,0c6h,0c6h,0c5h,0c6h,0c6h,0c6h,0c5h,0c6h,0d4h,0d5h,0d5h,0d5h,0d5h,0d5h	; 6974  ................
	defb 0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d4h,0d5h,0d5h,0d5h,0d5h,0d5h	; 6984  ................
	defb 0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d4h,0d5h,0d5h,0d5h,0d5h,0d5h	; 6994  ................
	defb 0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d4h,0c7h,0c8h,0c9h,0cah,0cbh	; 69a4  ................
	defb 0c7h,0c8h,0c9h,0cah,0cbh,0c7h,0c8h,0c9h,0cah,0cbh,0d4h,0cch,0cdh,0ceh,0cfh,0d0h	; 69b4  ................
	defb 0cch,0cdh,0ceh,0cfh,0d0h,0cch,0cdh,0deh,0cfh,0d0h,0d4h,0d5h,0d5h,0d5h,0d5h,0d5h	; 69c4  ................
	defb 0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d4h,0d5h,0d5h,0d5h,0d5h,0d5h	; 69d4  ................
	defb 0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d4h,0d5h,0d5h,0d5h,0d5h,0d5h	; 69e4  ................
	defb 0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d4h,0c7h,0c8h,0c9h,0cah,0cbh	; 69f4  ................
	defb 0c7h,0c8h,0c9h,0cah,0cbh,0c7h,0c8h,0c9h,0cah,0cbh,0d4h,0cch,0cdh,0ceh,0cfh,0d0h	; 6a04  ................
	defb 0cch,0cdh,0ceh,0cfh,0d0h,0cch,0cdh,0deh,0cfh,0d0h,0d4h,0d5h,0d5h,0d5h,0d5h,0d5h	; 6a14  ................
	defb 0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d4h,0d5h,0d5h,0d5h,0d5h,0d5h	; 6a24  ................
	defb 0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d4h,0d5h,0d5h,0d5h,0d5h,0d5h	; 6a34  ................
	defb 0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d4h,0c7h,0c8h,0c9h,0cah,0cbh	; 6a44  ................
	defb 0c7h,0c8h,0c9h,0cah,0cbh,0c7h,0c8h,0c9h,0cah,0cbh,0d4h,0cch,0cdh,0ceh,0cfh,0d0h	; 6a54  ................
	defb 0cch,0cdh,0ceh,0cfh,0d0h,0cch,0cdh,0deh,0cfh,0d0h,0d1h,0d2h,0d2h,0d2h,0d2h,0d2h	; 6a64  ................
	defb 0d2h,0d2h,0d2h,0d2h,0d2h,0d2h,0d2h,0d2h,0d2h,0d2h,0d3h,0d3h,0d3h,0d3h,0d3h,0d3h	; 6a74  ................
	defb 0d3h,0d3h,0d3h,0d3h,0d3h,0d3h,0d3h,0d3h,0d3h,0d3h,001h,002h,003h,004h,005h,006h	; 6a84  ................
	defb 007h,008h,009h,00ah,00bh,00ch,007h,00dh,00eh,00fh,010h,011h,007h,012h,013h,014h	; 6a94  ................
	defb 015h,016h,007h,017h,018h,019h,01ah,01bh,007h,01ch,01dh,01eh,01fh,020h,007h,021h	; 6aa4  ............. .!
	defb 022h,022h,022h,023h,007h,024h,025h,026h,027h,028h,007h,029h,02ah,02bh,02ch,02dh	; 6ab4  """#.$%&'(.)*+,-
	defb 007h,02eh,02fh,02fh,02fh,030h,007h,031h,032h,033h,034h,035h,007h,036h,037h,038h	; 6ac4  ..///0.12345.678
	defb 039h,03ah,007h,03bh,03bh,03ch,03dh,03eh,03fh,040h,041h,042h,043h,044h,007h,045h	; 6ad4  9:...<=>?@ABCD.E
	defb 046h,046h,047h,048h,007h,049h,04ah,04ah,04ah,04bh,04ch,04dh,04eh,04fh,050h,051h	; 6ae4  FFGH.IJJJKLMNOPQ
	defb 052h,053h,054h,055h,056h,057h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6af4  RSTUVW..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ba4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6bb4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6bc4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6bd4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6be4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6bf4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ca4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6cb4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6cc4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6cd4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ce4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6cf4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6da4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6db4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6dc4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6dd4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6de4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6df4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ea4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6eb4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ec4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ed4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ee4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ef4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fa4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fb4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fc4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fd4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fe4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ff4  ............
