; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - ev92 (se ejecuta en 0x6000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ======================================================================
; CODIGO 0x6000..0x6059  (89 bytes)
; ======================================================================


L_6000:
	jp L_6003		;6000
L_6003:
	ei			;6003
L_6004:
	call L_6674		;6004
	call 032aah		;6007   ; -> motor L_32AA
	call L_640A		;600a
	ld a,(0c028h)		;600d   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld (0c160h),a		;6010   ; 0xC160 pagina_cifras = A (la pagina donde se escriben las cifras)
	call 01d17h		;6013   ; -> motor L_1D17
	call L_62F9		;6016
L_6019:
	call 01d17h		;6019   ; -> motor L_1D17
	ld de,06443h		;601c
	call 01ab4h		;601f   ; -> motor L_1AB4
	call L_6D2E		;6022
	call L_6340		;6025
	ld a,002h		;6028
	ld (0c0d2h),a		;602a
	ld (0c0cdh),a		;602d
	call L_6682		;6030
	xor a			;6033
	ld (0c0d2h),a		;6034
	ld (0c0cdh),a		;6037
	call 01d17h		;603a   ; -> motor L_1D17
	ld hl,06059h		;603d
	ld a,(0c8a3h)		;6040
	ld b,a			;6043
	add a,a			;6044
	add a,a			;6045
	add a,b			;6046
	ld b,a			;6047
	ld a,(0c800h)		;6048
	add a,b			;604b
	cp 00dh		;604c
	jr c,L_6052		;604e
	ld a,00bh		;6050
L_6052:
	ld hl,06059h		;6052
	call 00a00h		;6055   ; -> motor salta_tabla_hl
	ret			;6058

; ----------------------------------------------------------------------
; DATOS saltos_6059: Tabla de saltos (13 destinos de codigo), ld hl en 0x6052
;   y call 0x0A00
;   0x6059..0x6073  (26 bytes)
DATA_saltos_6059:
	defw 06073h,060e9h,060f5h,06237h,06252h,060feh,0610fh,06140h	; 6059
	defw 06237h,06252h,0615fh,06232h,06252h	; 6069

; ======================================================================
; CODIGO 0x6073..0x60e3  (112 bytes)
; ======================================================================


L_6073:
	call 034c4h		;6073   ; -> motor vida_maxima
	ld b,a			;6076
	ld a,(0ce81h)		;6077   ; A = 0xCE81 vida (la vida que le queda (LIFE))
	cp b			;607a
	jr z,L_60D7		;607b
	sub b			;607d
	neg		;607e
	jr z,L_60D7		;6080
	ld b,a			;6082
	ld de,01125h		;6083   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6086   ; -> motor lee_variable
	or a			;6089
	jr z,L_608E		;608a
	srl b		;608c
L_608E:
	ld a,b			;608e   ; A = el valor (pon_variable)
	ld de,0209ch		;608f   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;6092   ; -> motor pon_variable
	ld de,064d5h		;6095
	call 01ab4h		;6098   ; -> motor L_1AB4
	call 020f1h		;609b   ; -> motor L_20F1
	ld de,0177eh		;609e   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;60a1   ; -> motor lee_variable
	or a			;60a4
	jp z,L_6019		;60a5
	ld de,0209ch		;60a8   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;60ab   ; -> motor lee_variable
	ld e,a			;60ae
	ld d,000h		;60af
	ld hl,(0ce8dh)		;60b1   ; HL = 0xCE8D dinero (el dinero (16 bits y uno mas))
	call L_68FE		;60b4
	jp c,L_60DE		;60b7
	ld (0c813h),de		;60ba
	ld hl,(0c813h)		;60be
	call L_6DF5		;60c1
	call 020ddh		;60c4   ; -> motor L_20DD
	xor a			;60c7
	call 026ebh		;60c8   ; -> motor barra_vida_tope
	call L_62F9		;60cb
	ld a,(0c028h)		;60ce   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld (0c160h),a		;60d1   ; 0xC160 pagina_cifras = A (la pagina donde se escriben las cifras)
	jp L_6019		;60d4
L_60D7:
	ld a,092h		;60d7
	call 00257h		;60d9   ; -> motor L_0257
	jr $+10		;60dc
L_60DE:
	call L_62C9		;60de
	jr $+5		;60e1

; ----------------------------------------------------------------------
; DATOS sin identificar  0x60e3..0x60e6  (3 bytes)
DATA_60E3:
	defb 0cdh,0dah,062h	; 60e3

; ======================================================================
; CODIGO 0x60e6..0x61c9  (227 bytes)
; ======================================================================


L_60E6:
	jp L_6019		;60e6
L_60E9:
	call L_6752		;60e9
	call 01d17h		;60ec   ; -> motor L_1D17
	call L_62F9		;60ef
	jp L_6019		;60f2
L_60F5:
	call L_6A2C		;60f5
	call L_6429		;60f8
	jp L_6019		;60fb
L_60FE:
	ld a,001h		;60fe   ; A = el valor (pon_variable)
	ld de,011f9h		;6100   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;6103   ; -> motor pon_variable
	ld de,06523h		;6106
	call 01ab4h		;6109   ; -> motor L_1AB4
	jp L_6019		;610c
L_610F:
	ld de,01106h		;610f   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6112   ; -> motor lee_variable
	or a			;6115
	jr z,L_6137		;6116
	ld a,01ah		;6118
	ld (0c0c9h),a		;611a
	call L_6300		;611d
	call L_6339		;6120
	ld hl,0012ch		;6123
	call L_627F		;6126
	jp c,L_6019		;6129
	ld a,001h		;612c   ; A = el valor (pon_variable)
	ld de,0141ah		;612e   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;6131   ; -> motor pon_variable
	jp L_6019		;6134
L_6137:
	ld de,065f3h		;6137
	call 01ab4h		;613a   ; -> motor L_1AB4
	jp L_6019		;613d
L_6140:
	ld a,01ch		;6140
	ld (0c0c9h),a		;6142
	call L_6300		;6145
	call L_6339		;6148
	ld hl,00046h		;614b
	call L_627F		;614e
	jp c,L_6019		;6151
	ld a,001h		;6154   ; A = el valor (pon_variable)
	ld de,0141ch		;6156   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;6159   ; -> motor pon_variable
	jp L_6019		;615c
L_615F:
	ld a,015h		;615f
	ld (0c0c9h),a		;6161
	ld de,01043h		;6164   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6167   ; -> motor lee_variable
	or a			;616a
	jr nz,L_61BB		;616b
	call L_61AE		;616d
	ld a,(0c0c9h)		;6170
	call 03531h		;6173   ; -> motor entrada_c3a0
	ld a,(hl)			;6176
	or a			;6177
	jr z,L_617F		;6178
	dec a			;617a
	jr z,L_619B		;617b
	jr L_61C0		;617d
L_617F:
	call L_61A0		;617f
	jr c,L_61C0		;6182
	call L_61CF		;6184
	jr c,L_6198		;6187
	ld a,(0c0c9h)		;6189
	call 03531h		;618c   ; -> motor entrada_c3a0
	ld (hl),001h		;618f
	call L_61A0		;6191
	ld a,(0c0c9h)		;6194
	ld (hl),a			;6197
L_6198:
	jp L_6019		;6198
L_619B:
	call L_61CF		;619b
	jr L_6198		;619e
L_61A0:
	ld hl,0c154h		;61a0
	ld b,003h		;61a3
L_61A5:
	inc hl			;61a5
	ld a,0ffh		;61a6
	cp (hl)			;61a8
	ret z			;61a9
	djnz L_61A5		;61aa
	scf			;61ac
	ret			;61ad
L_61AE:
	ld hl,(0ce8dh)		;61ae   ; HL = 0xCE8D dinero (el dinero (16 bits y uno mas))
	ld de,0001eh		;61b1
	call L_68FE		;61b4
	ret nc			;61b7
	pop hl			;61b8
	jr L_61C0		;61b9
L_61BB:
	ld de,06575h		;61bb
	jr L_61C3		;61be
L_61C0:
	ld de,06501h		;61c0
L_61C3:
	call 01ab4h		;61c3   ; -> motor L_1AB4
	jp L_6019		;61c6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x61c9..0x61cf  (6 bytes)
DATA_61C9:
	defb 0ffh,003h,0ffh,009h,0ffh,000h	; 61c9

; ======================================================================
; CODIGO 0x61cf..0x6277  (168 bytes)
; ======================================================================


L_61CF:
	call L_6300		;61cf
	call L_6339		;61d2
	ld de,061c9h		;61d5
	call 01ab4h		;61d8   ; -> motor L_1AB4
	ld hl,0001eh		;61db
	ld (0c813h),hl		;61de
	ld a,(0c813h)		;61e1   ; A = el valor (pon_variable)
	ld de,020a1h		;61e4   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;61e7   ; -> motor pon_variable
	ld a,(0c814h)		;61ea   ; A = el valor (pon_variable)
	inc de			;61ed
	call 018e1h		;61ee   ; -> motor pon_variable
	ld de,065bbh		;61f1
	call 01ab4h		;61f4   ; -> motor L_1AB4
	call 020f1h		;61f7   ; -> motor L_20F1
	ld de,0177eh		;61fa   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;61fd   ; -> motor lee_variable
	or a			;6200
	jr z,L_622D		;6201
	ld a,(0c0c9h)		;6203
	call 03531h		;6206   ; -> motor entrada_c3a0
	inc hl			;6209
	ld e,(hl)			;620a
	inc hl			;620b
	ld d,(hl)			;620c
	inc de			;620d
	ld a,(0c0c9h)		;620e
	call 03549h		;6211   ; -> motor L_3549
	call L_68FE		;6214
	jp c,L_62DA		;6217
	ld hl,(0c813h)		;621a
	call L_6DF5		;621d
	ld a,(0c0c9h)		;6220
	call 03531h		;6223   ; -> motor entrada_c3a0
	inc hl			;6226
	inc (hl)			;6227
	call L_62F9		;6228
	or a			;622b
	ret			;622c
L_622D:
	call L_62F9		;622d
	scf			;6230
	ret			;6231
L_6232:
	ld a,003h		;6232
	ld (0c800h),a		;6234
L_6237:
	ld a,(0c8a0h)		;6237
	or a			;623a
	jp z,L_6249		;623b
	ld a,(0c8a2h)		;623e
	xor 001h		;6241
	ld (0c8a2h),a		;6243
	jp L_6019		;6246
L_6249:
	ld de,06456h		;6249
	call 01ab4h		;624c   ; -> motor L_1AB4
	jp L_6019		;624f
L_6252:
	ld de,01043h		;6252   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6255   ; -> motor lee_variable
	or a			;6258
	jr z,L_6263		;6259
	ld de,06277h		;625b
	call 01ab4h		;625e   ; -> motor L_1AB4
	jr L_6266		;6261
L_6263:
	call 020ddh		;6263   ; -> motor L_20DD
L_6266:
	ld bc,0ce8dh		;6266   ; BC apunta a 0xCE8D dinero (el dinero (16 bits y uno mas))
	ld de,0208dh		;6269   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	ld a,(bc)			;626c   ; A = el valor (pon_variable)
	call 018e1h		;626d   ; -> motor pon_variable
	inc bc			;6270
	inc de			;6271
	ld a,(bc)			;6272   ; A = el valor (pon_variable)
	call 018e1h		;6273   ; -> motor pon_variable
	ret			;6276

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6277..0x627f  (8 bytes)
DATA_6277:
	defb 0ffh,00ch,0ffh,009h,0ffh,00fh,0ffh,000h	; 6277  ........

; ======================================================================
; CODIGO 0x627f..0x6333  (180 bytes)
; ======================================================================


L_627F:
	ld (0c813h),hl		;627f
	ld a,(0c813h)		;6282   ; A = el valor (pon_variable)
	ld de,020a1h		;6285   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;6288   ; -> motor pon_variable
	ld a,(0c814h)		;628b   ; A = el valor (pon_variable)
	inc de			;628e
	call 018e1h		;628f   ; -> motor pon_variable
	ld de,065bbh		;6292
	call 01ab4h		;6295   ; -> motor L_1AB4
	call 020f1h		;6298   ; -> motor L_20F1
	ld de,0177eh		;629b   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;629e   ; -> motor lee_variable
	or a			;62a1
	jr z,L_62F4		;62a2
	ld de,(0c813h)		;62a4
	call L_6DA5		;62a8
	ld a,(0c810h)		;62ab
	dec a			;62ae
	jr z,L_62C9		;62af
	dec a			;62b1
	jr z,L_62DA		;62b2
	ld hl,(0c813h)		;62b4
	call L_6DF5		;62b7
	ld a,(0c0c9h)		;62ba
	call 03531h		;62bd   ; -> motor entrada_c3a0
	ld (hl),001h		;62c0
	inc hl			;62c2
	inc (hl)			;62c3
	call L_62F9		;62c4
	or a			;62c7
	ret			;62c8
L_62C9:
	ld de,01043h		;62c9   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;62cc   ; -> motor lee_variable
	or a			;62cf
	ld de,0663eh		;62d0
	jr z,L_62E7		;62d3
	ld de,065d6h		;62d5
	jr L_62E7		;62d8
L_62DA:
	ld de,06654h		;62da
	ld a,(0c0c9h)		;62dd
	cp 019h		;62e0
	jr c,L_62E7		;62e2
	ld de,0662bh		;62e4
L_62E7:
	push de			;62e7
	call 01d17h		;62e8   ; -> motor L_1D17
	ld a,092h		;62eb
	call 00257h		;62ed   ; -> motor L_0257
	pop de			;62f0
	call 01ab4h		;62f1   ; -> motor L_1AB4
L_62F4:
	call L_62F9		;62f4
	scf			;62f7
	ret			;62f8
L_62F9:
	ld de,06d8ah		;62f9
	call 01ab4h		;62fc   ; -> motor L_1AB4
	ret			;62ff
L_6300:
	ld de,06333h		;6300
	call 01ab4h		;6303   ; -> motor L_1AB4
	ld a,(0c0c9h)		;6306
	call 0353bh		;6309   ; -> motor L_353B
	ld de,011b3h		;630c
	ld bc,01010h		;630f
	ld a,(0c028h)		;6312   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	add a,a			;6315
	add a,a			;6316
	add a,a			;6317
	add a,a			;6318
	and 030h		;6319
	or 0c8h		;631b   ; A = paginas y operacion logica (copia_lmmm)
	push de			;631d
	push bc			;631e
	call 00f92h		;631f   ; -> motor copia_lmmm_nucleo
	pop de			;6322
	pop hl			;6323
	inc d			;6324
	inc d			;6325
	inc e			;6326
	inc e			;6327
	dec l			;6328
	dec h			;6329
	ld c,005h		;632a   ; C = color (marco)
	ld a,(0c028h)		;632c   ; A = la pagina (marco)
	call 00ea2h		;632f   ; -> motor marco_nucleo
	ret			;6332

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6333..0x6339  (6 bytes)
DATA_6333:
	defb 0ffh,00ah,001h,003h,0ffh,000h	; 6333

; ======================================================================
; CODIGO 0x6339..0x637a  (65 bytes)
; ======================================================================


L_6339:
	ld a,(0c0c9h)		;6339
	call L_6D77		;633c
	ret			;633f
L_6340:
	xor a			;6340
	ld (0c8a3h),a		;6341
	ld a,(0c8a0h)		;6344
	or a			;6347
	jr z,L_6364		;6348
	ld a,(0c8a2h)		;634a
	or a			;634d
	jr z,L_6364		;634e
	ld a,001h		;6350
	ld (0c8a3h),a		;6352
	ld a,(0c8a1h)		;6355
	or a			;6358
	jr z,L_6364		;6359
	ld a,002h		;635b
	ld (0c8a3h),a		;635d
	xor a			;6360
	ld (0c800h),a		;6361
L_6364:
	ld a,(0c8a3h)		;6364   ; A = la entrada (palabra_de_tabla)
	ld hl,0637ah		;6367   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;636a   ; -> motor palabra_de_tabla_m
	ld e,(hl)			;636d
	inc hl			;636e
	ld d,(hl)			;636f
	inc hl			;6370
	ld c,(hl)			;6371
	inc hl			;6372
	ld b,(hl)			;6373
	inc hl			;6374
	ld a,(hl)			;6375
	inc hl			;6376
	ld h,(hl)			;6377
	ld l,a			;6378
	ret			;6379

; ----------------------------------------------------------------------
; DATOS sin identificar  0x637a..0x640a  (144 bytes)
DATA_637A:
	defb 080h,063h,086h,063h,08ch,063h,0bch,018h,0c8h,005h,092h,063h,0bch,018h,0d0h,005h	; 637a  .c.c.c.....c....
	defb 0c0h,063h,0bch,018h,068h,003h,0f0h,063h,09ch,063h,0a4h,063h,0abh,063h,0b4h,063h	; 638a  .c..h..c.c.c.c.c
	defb 0bah,063h,018h,0bch,06dh,06bh,05eh,05ah,06dh,0ffh,048h,0bch,05dh,06bh,06eh,060h	; 639a  .c..mk^Zm.H.]kn`
	defb 0ffh,070h,0bch,05bh,06eh,065h,065h,05eh,06dh,0ffh,0a8h,0bch,05eh,06dh,05ch,0ffh	; 63aa  .p.[nee^m...^m\.
	defb 0c8h,0bch,05eh,067h,05dh,0ffh,0cah,063h,0d4h,063h,0ddh,063h,0e4h,063h,0eah,063h	; 63ba  ..^g]..c.c.c.c.c
	defb 018h,0bch,025h,026h,0bdh,0fch,0dah,0b7h,0b2h,0ffh,054h,0bch,053h,05dh,0cch,0b0h	; 63ca  ..%&......T.S]..
	defb 0fch,0c2h,0ffh,088h,0bch,092h,077h,076h,09bh,0ffh,0b0h,0bch,05eh,06dh,05ch,0ffh	; 63da  ......wv....^m\.
	defb 0d0h,0bch,05eh,067h,05dh,0ffh,0f6h,063h,0feh,063h,004h,064h,018h,0bch,0c6h,0d4h	; 63ea  ..^g]..c.c.d....
	defb 0ach,0ceh,0ech,0ffh,048h,0bch,05eh,06dh,05ch,0ffh,068h,0bch,05eh,067h,05dh,0ffh	; 63fa  ....H.^m\.h.^g].

; ======================================================================
; CODIGO 0x640a..0x641f  (21 bytes)
; ======================================================================


L_640A:
	ld de,02039h		;640a   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;640d   ; -> motor lee_variable
	ld hl,0641fh		;6410   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6413   ; -> motor palabra_de_tabla_m
	ld a,l			;6416
	ld (0c8a0h),a		;6417
	ld a,h			;641a
	ld (0c8a1h),a		;641b
	ret			;641e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x641f..0x6429  (10 bytes)
DATA_641F:
	defb 001h,000h,000h,000h,000h,000h,001h,001h,001h,001h	; 641f  ..........

; ======================================================================
; CODIGO 0x6429..0x6443  (26 bytes)
; ======================================================================


L_6429:
	ld a,(0c028h)		;6429   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 001h		;642c
	push af			;642e
	xor 001h		;642f
	ld b,a			;6431
	pop af			;6432
	add a,a			;6433
	add a,a			;6434
	or b			;6435   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	ld hl,00808h		;6436   ; HL = desde (x, y) (copia_hmmm)
	ld de,00808h		;6439   ; DE = a (x, y) (copia_hmmm)
	ld bc,0f090h		;643c   ; BC = ancho x alto (copia_hmmm)
	call 00f0ch		;643f   ; -> motor copia_hmmm_nucleo
	ret			;6442

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6443..0x6674  (561 bytes)
DATA_6443:
	defb 0ffh,01fh,002h,0f0h,087h,0fch,09dh,089h,0fah,088h,07eh,075h,092h,080h,079h,0e5h	; 6443  ..........~u..y.
	defb 0f1h,0ffh,000h,0ffh,01fh,002h,0f0h,074h,075h,089h,07bh,087h,0fah,075h,092h,08dh	; 6453  .......tu.{..u..
	defb 0fah,091h,09bh,083h,0fch,07fh,096h,08ch,08dh,07dh,0fch,07eh,0fch,075h,092h,081h	; 6463  .........}.~.u..
	defb 0a1h,0fbh,0f1h,0ffh,001h,0ffh,003h,0ffh,000h,0ffh,01fh,002h,0f0h,082h,09dh,086h	; 6473  ................
	defb 0fch,099h,09eh,07fh,0a8h,076h,07dh,0fch,07eh,0fch,075h,092h,080h,079h,0e5h,0f1h	; 6483  .....v}.~.u..y..
	defb 0ffh,000h,0ffh,009h,0ffh,01fh,002h,0f0h,087h,0fch,09dh,089h,0fah,0aeh,0c2h,0d3h	; 6493  ................
	defb 0b1h,0fch,0ech,0e7h,0bbh,0deh,0ech,0b6h,0fch,088h,07eh,075h,092h,080h,079h,0e5h	; 64a3  ..........~u..y.
	defb 0f1h,0ffh,000h,0ffh,01fh,002h,0f0h,096h,076h,0fah,0c6h,0d3h,0e7h,0bbh,0deh,0ech	; 64b3  ........v.......
	defb 0b6h,0fch,07fh,086h,075h,09ch,099h,076h,086h,0fch,080h,08bh,0fbh,0f1h,0ffh,003h	; 64c3  ....u..v........
	defb 0ffh,000h,0ffh,01fh,002h,0f0h,082h,08ch,0bah,0fch,0cch,0ech,0b6h,0fch,086h,0fch	; 64d3  ................
	defb 08dh,0fah,0ffh,001h,0feh,0e2h,0ffh,012h,09ch,020h,079h,079h,09bh,092h,080h,079h	; 64e3  ......... yy...y
	defb 0fch,0fah,099h,09eh,07fh,075h,086h,0fch,080h,079h,0e5h,0f1h,0ffh,000h,0ffh,01fh	; 64f3  .....u...y......
	defb 002h,0f0h,096h,076h,07fh,09fh,07ch,074h,09bh,092h,081h,0a1h,0e7h,0e7h,0e7h,074h	; 6503  ...v..|t.......t
	defb 075h,089h,07bh,07ah,09ah,07fh,086h,078h,09bh,092h,080h,0f1h,0ffh,003h,0ffh,000h	; 6513  u.{z...x........
	defb 0ffh,01fh,002h,0f0h,096h,076h,07fh,09fh,07ch,074h,09bh,092h,081h,0a1h,0e7h,0e7h	; 6523  .....v..|t......
	defb 0e7h,0fbh,085h,075h,07dh,08ch,092h,077h,0fah,0ffh,001h,0feh,07eh,0fch,075h,07dh	; 6533  ...u}..w....~.u}
	defb 079h,0fch,08ah,080h,092h,09dh,086h,07fh,092h,075h,092h,07fh,086h,08bh,0fah,07ah	; 6543  y........u.....z
	defb 09ah,07fh,086h,078h,09bh,092h,080h,0fbh,0ffh,001h,0feh,089h,0a8h,076h,079h,08ch	; 6553  ...x.........vy.
	defb 099h,086h,075h,096h,0fah,07dh,0fch,07eh,0fch,075h,092h,081h,0a1h,0f1h,0ffh,003h	; 6563  ..u..}.~.u......
	defb 0ffh,000h,0ffh,01fh,002h,0f0h,0ffh,020h,005h,0c6h,0d4h,0ach,0ceh,0ech,0ffh,020h	; 6573  ....... .......
	defb 001h,0e5h,0ffh,001h,0feh,0e7h,0e7h,0e7h,09fh,09ch,075h,08bh,0fah,07eh,0fch,075h	; 6583  ..........u..~.u
	defb 07dh,0a0h,0feh,07ah,09ah,07fh,086h,075h,09ch,0a1h,086h,0fch,080h,099h,0fbh,0ffh	; 6593  }..z...u........
	defb 001h,076h,077h,08ch,093h,081h,086h,0fch,0fah,079h,0aah,086h,07bh,083h,0fch,07eh	; 65a3  .vw......y..{..~
	defb 075h,088h,0fbh,0f1h,0ffh,003h,0ffh,000h,0ffh,01fh,002h,0f0h,0e2h,0ffh,018h,0a1h	; 65b3  u...............
	defb 020h,086h,0fch,080h,079h,0fch,0fah,099h,09eh,07fh,075h,086h,0fch,080h,079h,0e5h	; 65c3   ...y.....u...y.
	defb 0f1h,0ffh,000h,0ffh,01fh,002h,0f0h,0e7h,0e7h,0e7h,078h,001h,079h,0fch,083h,09bh	; 65d3  ..........x.y...
	defb 08bh,0a5h,081h,0fch,0fbh,074h,0a1h,083h,0e7h,0e7h,0e7h,0f1h,0ffh,003h,0ffh,000h	; 65e3  .....t..........
	defb 0ffh,009h,0f0h,053h,05dh,0b2h,0fch,0d1h,0b7h,08dh,0fah,083h,083h,0fch,075h,092h	; 65f3  ...S].........u.
	defb 0fah,07ah,09ah,07fh,086h,078h,09bh,092h,080h,0fbh,0ffh,001h,0feh,092h,096h,088h	; 6603  .z...x..........
	defb 07bh,0fah,089h,0a8h,076h,079h,080h,09ch,099h,086h,075h,086h,0fch,080h,079h,0fch	; 6613  {...vy....u...y.
	defb 0e7h,0e7h,0e7h,0f1h,0ffh,003h,0ffh,000h,0f0h,080h,086h,0fch,089h,0fah,096h,0aah	; 6623  ................
	defb 086h,075h,092h,080h,099h,0fbh,0f1h,0ffh,003h,0ffh,000h,0ffh,01fh,004h,0f0h,0afh	; 6633  .u..............
	defb 0b0h,0c2h,0b0h,0fch,0fah,0bah,0d2h,0c9h,0b8h,0d8h,0f1h,0ffh,001h,0ffh,003h,0ffh	; 6643  ................
	defb 000h,0ffh,01fh,004h,0f0h,0ach,0e1h,0c4h,0fdh,0ach,0bdh,0fch,0b7h,0e6h,0feh,0cdh	; 6653  ................
	defb 0adh,0fah,0cdh,0bdh,0c9h,0b8h,0d8h,0fbh,0f1h,0ffh,001h,0ffh,003h,0ffh,000h,0ffh	; 6663  ................
	defb 000h	; 6673

; ======================================================================
; CODIGO 0x6674..0x676c  (248 bytes)
; ======================================================================


L_6674:
	xor a			;6674
	ld hl,0c800h		;6675
	ld (hl),a			;6678
	ld de,0c801h		;6679
	ld bc,000ffh		;667c
	ldir		;667f
	ret			;6681
L_6682:
	ld (0c802h),hl		;6682
	ld (0c804h),de		;6685
	ld a,b			;6689
	ld (0c806h),a		;668a
	ld a,c			;668d
	ld (0c807h),a		;668e
	call L_6698		;6691
	call L_66D9		;6694
	ret			;6697
L_6698:
	ld hl,00050h		;6698   ; HL = el sitio (x, y) (rellena)
	ld bc,00010h		;669b   ; BC = ancho x alto (rellena)
	ld a,022h		;669e   ; A = el byte de color (dos puntos) (rellena)
	ld d,003h		;66a0   ; D = la pagina (rellena)
	call 00ed0h		;66a2   ; -> motor rellena
	ld hl,0c8e0h		;66a5   ; HL = desde (x, y) (copia_lmmm)
	ld de,0d850h		;66a8   ; DE = a (x, y) (copia_lmmm)
	ld bc,02810h		;66ab   ; BC = ancho x alto (copia_lmmm)
	ld a,038h		;66ae   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;66b0   ; -> motor copia_lmmm_nucleo
	ld de,00050h		;66b3
	ld a,(0c806h)		;66b6
	ld b,a			;66b9
	ld c,a			;66ba
L_66BB:
	push bc			;66bb
	ld a,c			;66bc
	sub b			;66bd   ; A = la entrada (palabra_de_tabla)
	ld hl,(0c802h)		;66be   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;66c1   ; -> motor palabra_de_tabla_m
	inc hl			;66c4
	inc hl			;66c5
	ld a,003h		;66c6
	ld bc,00f02h		;66c8
	call 0381dh		;66cb   ; -> motor L_381D
	ld a,d			;66ce
	add a,008h		;66cf
	ld d,a			;66d1
	pop bc			;66d2
	djnz L_66BB		;66d3
	call L_6724		;66d5
	ret			;66d8
L_66D9:
	call 00b81h		;66d9   ; -> motor lee_mandos_m
	ld hl,0c800h		;66dc
	ld a,(0c01ah)		;66df   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	rra			;66e2
	rra			;66e3
	rra			;66e4
	jr c,L_66F5		;66e5
	rra			;66e7
	jr c,L_6700		;66e8
	rra			;66ea
	jr c,L_6716		;66eb
	rra			;66ed
	jr c,L_671D		;66ee
	call 005bdh		;66f0   ; -> motor espera_cuadro_m
	jr L_66D9		;66f3
L_66F5:
	ld a,(hl)			;66f5
	or a			;66f6
	jr nz,L_66FD		;66f7
	ld a,(0c806h)		;66f9
	ld (hl),a			;66fc
L_66FD:
	dec (hl)			;66fd
	jr L_670C		;66fe
L_6700:
	ld a,(0c806h)		;6700
	dec a			;6703
	ld b,a			;6704
	ld a,(hl)			;6705
	cp b			;6706
	jr c,L_670B		;6707
	ld (hl),0ffh		;6709
L_670B:
	inc (hl)			;670b
L_670C:
	ld a,064h		;670c
	call 00257h		;670e   ; -> motor L_0257
	call L_6724		;6711
	jr L_66D9		;6714
L_6716:
	ld a,065h		;6716
	call 00257h		;6718   ; -> motor L_0257
	or a			;671b
	ret			;671c
L_671D:
	ld a,(0c806h)		;671d
	dec a			;6720
	ld (hl),a			;6721
	scf			;6722
	ret			;6723
L_6724:
	ld a,(0c807h)		;6724
	ld b,a			;6727
	ld c,008h		;6728
	ld hl,00050h		;672a
	ld de,(0c804h)		;672d   ; DE = a (x, y) (copia_lmmm)
	ld a,(0c028h)		;6731   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	add a,a			;6734
	add a,a			;6735
	add a,a			;6736
	add a,a			;6737
	and 030h		;6738
	or 0c0h		;673a   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;673c   ; -> motor copia_lmmm_nucleo
	call 00dc2h		;673f   ; -> motor L_0DC2
	ld a,(0c800h)		;6742   ; A = la entrada (palabra_de_tabla)
	ld hl,(0c802h)		;6745   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6748   ; -> motor palabra_de_tabla_m
	ld bc,00102h		;674b
	call 037d9h		;674e   ; -> motor L_37D9
	ret			;6751
L_6752:
	ld hl,0676ch		;6752
	ld de,07070h		;6755
	call L_6770		;6758
	ld bc,0ce8dh		;675b   ; BC apunta a 0xCE8D dinero (el dinero (16 bits y uno mas))
	ld de,0208dh		;675e   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	ld a,(bc)			;6761   ; A = el valor (pon_variable)
	call 018e1h		;6762   ; -> motor pon_variable
	inc bc			;6765
	inc de			;6766
	ld a,(bc)			;6767   ; A = el valor (pon_variable)
	call 018e1h		;6768   ; -> motor pon_variable
	ret			;676b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x676c..0x6770  (4 bytes)
DATA_676C:
	defb 016h,017h,018h,0ffh	; 676c

; ======================================================================
; CODIGO 0x6770..0x67fc  (140 bytes)
; ======================================================================


L_6770:
	ei			;6770
	push hl			;6771
	push de			;6772
	call L_6A1E		;6773
	pop de			;6776
	pop hl			;6777
	ld (0c884h),hl		;6778
	ld (0c886h),de		;677b
	ld a,(0c028h)		;677f   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 001h		;6782
	ld (0c160h),a		;6784   ; 0xC160 pagina_cifras = A (la pagina donde se escriben las cifras)
	call 01d17h		;6787   ; -> motor L_1D17
	ld de,011a0h		;678a   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;678d   ; -> motor lee_variable
	ld (0c893h),a		;6790
	ld hl,00050h		;6793   ; HL = el sitio (x, y) (rellena)
	ld bc,07020h		;6796   ; BC = ancho x alto (rellena)
	ld a,022h		;6799   ; A = el byte de color (dos puntos) (rellena)
	ld d,003h		;679b   ; D = la pagina (rellena)
	call 00ed0h		;679d   ; -> motor rellena
	call L_68D5		;67a0
	ld hl,067fch		;67a3
	ld de,05060h		;67a6
	ld a,003h		;67a9
	call 0380fh		;67ab   ; -> motor L_380F
	ld de,06d8ah		;67ae
	call 01ab4h		;67b1   ; -> motor L_1AB4
	ld hl,00050h		;67b4
	ld de,07020h		;67b7
	ld c,003h		;67ba   ; C = color (marco)
	ld a,003h		;67bc   ; A = la pagina (marco)
	call 00ea2h		;67be   ; -> motor marco_nucleo
	ld hl,00050h		;67c1   ; HL = desde (x, y) (copia_hmmm)
	ld de,07050h		;67c4   ; DE = a (x, y) (copia_hmmm)
	ld bc,07020h		;67c7   ; BC = ancho x alto (copia_hmmm)
	ld a,00fh		;67ca   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 00f0ch		;67cc   ; -> motor copia_hmmm_nucleo
	call L_684D		;67cf
	call L_687E		;67d2
	call L_6D1B		;67d5
	call L_6A0C		;67d8
	call 005bdh		;67db   ; -> motor espera_cuadro_m
L_67DE:
	call 00b81h		;67de   ; -> motor lee_mandos_m
	ld hl,0c880h		;67e1
	ld a,(0c01ah)		;67e4   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	and 03ch		;67e7
	rra			;67e9
	rra			;67ea
	rra			;67eb
	jr c,$+20		;67ec
	rra			;67ee
	jr c,$+31		;67ef
	rra			;67f1
	jr c,$+58		;67f2
	rra			;67f4
	jr c,$+76		;67f5
L_67F7:
	call 005bdh		;67f7   ; -> motor espera_cuadro_m
	jr L_67DE		;67fa

; ----------------------------------------------------------------------
; DATOS sin identificar  0x67fc..0x6800  (4 bytes)
DATA_67FC:
	defb 05eh,067h,05dh,0ffh	; 67fc

; ======================================================================
; CODIGO 0x6800..0x6876  (118 bytes)
; ======================================================================


L_6800:
	ld a,(hl)			;6800
	or a			;6801
	jr nz,L_6806		;6802
	ld (hl),004h		;6804
L_6806:
	dec (hl)			;6806
	ld a,064h		;6807
	call 00257h		;6809   ; -> motor L_0257
	jr L_681B		;680c
L_680E:
	ld a,(hl)			;680e
	cp 003h		;680f
	jr c,L_6815		;6811
	ld (hl),0ffh		;6813
L_6815:
	inc (hl)			;6815
	ld a,064h		;6816
	call 00257h		;6818   ; -> motor L_0257
L_681B:
	call 01d17h		;681b   ; -> motor L_1D17
	call L_684D		;681e
	call L_6D1B		;6821
	call L_68B1		;6824
	call L_6A0C		;6827
	jr $-51		;682a
L_682C:
	ld a,065h		;682c
	call 00257h		;682e   ; -> motor L_0257
	ld a,(hl)			;6831
	cp 003h		;6832
	jr z,L_6841		;6834
	call L_6850		;6836
	call L_68B1		;6839
	call L_6917		;683c
	jr $-72		;683f
L_6841:
	ld de,06d94h		;6841
	call 01ab4h		;6844   ; -> motor L_1AB4
	call L_6897		;6847
	jp 005bdh		;684a   ; -> motor espera_cuadro_m
L_684D:
	call L_68C7		;684d
L_6850:
	ld a,(0c880h)		;6850   ; A = la entrada (byte_de_tabla)
	ld hl,(0c884h)		;6853   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;6856   ; -> motor byte_de_tabla_m
	ld (0c0c9h),a		;6859
	ld de,01414h		;685c
	ld a,(0c880h)		;685f
	cp 003h		;6862
	jr nz,L_6869		;6864
	ld de,01a0bh		;6866
L_6869:
	ld hl,06876h		;6869   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;686c   ; -> motor palabra_de_tabla_m
	ld c,005h		;686f   ; C = color (marco)
	ld a,003h		;6871   ; A = la pagina (marco)
	jp 00ea2h		;6873   ; -> motor marco_nucleo

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6876..0x687e  (8 bytes)
DATA_6876:
	defb 056h,076h,056h,08eh,056h,0a6h,05fh,0c0h	; 6876  VvV.V._.

; ======================================================================
; CODIGO 0x687e..0x6904  (134 bytes)
; ======================================================================


L_687E:
	ld a,(0c028h)		;687e   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld l,a			;6881
	ld h,003h		;6882
	ld c,003h		;6884
	exx			;6886
	ld hl,07050h		;6887
	ld de,(0c886h)		;688a
	ld bc,07020h		;688e
	ld a,020h		;6891
	call 028eeh		;6893   ; -> motor ventana_abre_c
	ret			;6896
L_6897:
	ld a,(0c028h)		;6897   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld l,a			;689a
	xor 001h		;689b
	ld h,a			;689d
	ld c,003h		;689e
	exx			;68a0
	ld hl,(0c886h)		;68a1
	ld de,(0c886h)		;68a4
	ld bc,07020h		;68a8
	ld a,020h		;68ab
	call 02907h		;68ad   ; -> motor ventana_cierra_c
	ret			;68b0
L_68B1:
	ld hl,07050h		;68b1   ; HL = desde (x, y) (copia_hmmm)
	ld de,(0c886h)		;68b4   ; DE = a (x, y) (copia_hmmm)
	ld bc,07020h		;68b8   ; BC = ancho x alto (copia_hmmm)
	ld a,(0c028h)		;68bb   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	add a,a			;68be
	add a,a			;68bf
	and 00ch		;68c0
	or 003h		;68c2   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	jp 00f0ch		;68c4   ; -> motor copia_hmmm_nucleo
L_68C7:
	ld hl,00050h		;68c7   ; HL = desde (x, y) (copia_hmmm)
	ld de,07050h		;68ca   ; DE = a (x, y) (copia_hmmm)
	ld bc,07020h		;68cd   ; BC = ancho x alto (copia_hmmm)
	ld a,00fh		;68d0   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	jp 00f0ch		;68d2   ; -> motor copia_hmmm_nucleo
L_68D5:
	ld b,003h		;68d5
	ld de,00858h		;68d7
L_68DA:
	push bc			;68da
	push de			;68db
	ld a,003h		;68dc
	sub b			;68de   ; A = la entrada (byte_de_tabla)
	ld hl,(0c884h)		;68df   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;68e2   ; -> motor byte_de_tabla_m
	or a			;68e5
	jr z,L_68F5		;68e6
	push de			;68e8
	call 0353bh		;68e9   ; -> motor L_353B
	pop de			;68ec
	ld bc,01010h		;68ed   ; BC = ancho x alto (copia_lmmm)
	ld a,0f8h		;68f0   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;68f2   ; -> motor copia_lmmm_nucleo
L_68F5:
	pop de			;68f5
	ld a,d			;68f6
	add a,018h		;68f7
	ld d,a			;68f9
	pop bc			;68fa
	djnz L_68DA		;68fb
	ret			;68fd
L_68FE:
	ld a,h			;68fe
	cp d			;68ff
	ret nz			;6900
	ld a,l			;6901
	cp e			;6902
	ret			;6903

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6904..0x6917  (19 bytes)
DATA_6904:
	defb 0c5h,047h,01fh,01fh,01fh,01fh,0e6h,00fh,04fh,078h,087h,087h,087h,087h,0e6h,0f0h	; 6904  .G......Ox......
	defb 0b1h,0c1h,0c9h	; 6914

; ======================================================================
; CODIGO 0x6917..0x69f3  (220 bytes)
; ======================================================================


L_6917:
	call L_6994		;6917
	jr nc,L_6965		;691a
	call L_692D		;691c
	jr c,L_696D		;691f
	call L_69AA		;6921
	call L_69B7		;6924
	call 01d17h		;6927   ; -> motor L_1D17
	jp L_6A0C		;692a
L_692D:
	call L_693E		;692d
	call 03544h		;6930   ; -> motor L_3544
	call L_694B		;6933
	ld e,l			;6936
	ld d,h			;6937
	ld hl,(0ce8dh)		;6938   ; HL = 0xCE8D dinero (el dinero (16 bits y uno mas))
	jp L_68FE		;693b
L_693E:
	ld a,(0c880h)		;693e   ; A = la entrada (byte_de_tabla)
	ld hl,(0c884h)		;6941   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;6944   ; -> motor byte_de_tabla_m
	ld (0c0c9h),a		;6947
	ret			;694a
L_694B:
	ld a,(0c893h)		;694b
	or a			;694e
	ret z			;694f
	push de			;6950
	ld de,01125h		;6951   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6954   ; -> motor lee_variable
	pop de			;6957
	or a			;6958
	jr nz,L_6961		;6959
	ld a,014h		;695b   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;695d   ; -> motor suma_a_hl_m
	ret			;6960
L_6961:
	ld hl,00019h		;6961
	ret			;6964
L_6965:
	call 01d17h		;6965   ; -> motor L_1D17
	ld de,06654h		;6968
	jr L_697F		;696b
L_696D:
	call 01d17h		;696d   ; -> motor L_1D17
	ld de,01043h		;6970   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6973   ; -> motor lee_variable
	or a			;6976
	ld de,0663eh		;6977
	jr z,L_697F		;697a
	ld de,065d6h		;697c
L_697F:
	push de			;697f
	call L_6850		;6980
	call L_68B1		;6983
	call 005bdh		;6986   ; -> motor espera_cuadro_m
	ld a,092h		;6989
	call 00257h		;698b   ; -> motor L_0257
	pop de			;698e
	call 01ab4h		;698f   ; -> motor L_1AB4
	jr $+122		;6992
L_6994:
	call L_693E		;6994
	push af			;6997
	call 03531h		;6998   ; -> motor entrada_c3a0
	inc hl			;699b
	ld c,l			;699c
	ld b,h			;699d
	ld e,(hl)			;699e
	inc hl			;699f
	ld d,(hl)			;69a0
	pop af			;69a1
	call 03549h		;69a2   ; -> motor L_3549
	ex de,hl			;69a5
	call L_68FE		;69a6
	ret			;69a9
L_69AA:
	xor a			;69aa
	sbc hl,de		;69ab
	ld (0ce8dh),hl		;69ad   ; 0xCE8D dinero = HL (el dinero (16 bits y uno mas))
	call L_6D1B		;69b0
	call 005bdh		;69b3   ; -> motor espera_cuadro_m
	ret			;69b6
L_69B7:
	ld a,(0c880h)		;69b7   ; A = la entrada (byte_de_tabla)
	ld hl,(0c884h)		;69ba   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;69bd   ; -> motor byte_de_tabla_m
	ld (0c0c9h),a		;69c0
	call 03531h		;69c3   ; -> motor entrada_c3a0
	ld a,(hl)			;69c6
	and 003h		;69c7   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;69c9   ; -> motor salta_tabla_m
	call nc,0d469h		;69cc   ; -> partidas fondo_ventana
	ld l,c			;69cf
	di			;69d0
	ld l,c			;69d1
	defb 0fdh,069h	;ld iyl,c		;69d2
	ld a,(0c0c9h)		;69d4
	call 03531h		;69d7   ; -> motor entrada_c3a0
	ld (hl),001h		;69da
	inc hl			;69dc
	ld c,(hl)			;69dd
	inc hl			;69de
	ld b,(hl)			;69df
	inc bc			;69e0
	ld (hl),b			;69e1
	dec hl			;69e2
	ld (hl),c			;69e3
	ld de,01400h		;69e4
	ld a,(0c0c9h)		;69e7
	call 009fah		;69ea   ; -> motor suma_a_de_m
	ld a,001h		;69ed   ; A = el valor (pon_variable)
	call 018e1h		;69ef   ; -> motor pon_variable
	ret			;69f2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x69f3..0x6a0c  (25 bytes)
DATA_69F3:
	defb 03ah,0c9h,0c0h,0cdh,031h,035h,036h,002h,018h,0dfh,0c9h,006h,003h,021h,054h,0c1h	; 69f3  :...156......!T.
	defb 023h,07eh,0feh,0ffh,0c8h,010h,0f9h,037h,0c9h	; 6a03  #~.....7.

; ======================================================================
; CODIGO 0x6a0c..0x6b55  (329 bytes)
; ======================================================================


L_6A0C:
	call L_693E		;6a0c
	cp 0ffh		;6a0f
	jr z,L_6A1D		;6a11
	ld hl,0721eh		;6a13
	call 00a28h		;6a16   ; -> motor palabra_a_de
	call 01ab4h		;6a19   ; -> motor L_1AB4
	ret			;6a1c
L_6A1D:
	ret			;6a1d
L_6A1E:
	xor a			;6a1e
	ld hl,0c880h		;6a1f
	ld (hl),a			;6a22
	ld de,0c881h		;6a23
	ld bc,0001fh		;6a26
	ldir		;6a29
	ret			;6a2b
L_6A2C:
	ld de,011a0h		;6a2c   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6a2f   ; -> motor lee_variable
	ld (0c8c3h),a		;6a32
	ld a,(0c028h)		;6a35   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld (0c160h),a		;6a38   ; 0xC160 pagina_cifras = A (la pagina donde se escriben las cifras)
	call L_6A5F		;6a3b
	call L_6D2E		;6a3e
	call L_6D00		;6a41
	xor a			;6a44
	ld (0c8c1h),a		;6a45
	ld (0c810h),a		;6a48
	call L_6BE9		;6a4b
L_6A4E:
	call L_6B78		;6a4e
	ld a,(0c810h)		;6a51
	or a			;6a54
	ret z			;6a55
	dec a			;6a56
	call z,L_6C19		;6a57
	call 005bdh		;6a5a   ; -> motor espera_cuadro_m
	jr L_6A4E		;6a5d
L_6A5F:
	call L_6A81		;6a5f
	ld bc,00303h		;6a62
L_6A65:
	push bc			;6a65
	ld a,c			;6a66
	sub b			;6a67   ; A = la entrada (byte_de_tabla)
	ld (0c8c0h),a		;6a68
	ld hl,0c150h		;6a6b   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;6a6e   ; -> motor byte_de_tabla_m
	ld (0c0c9h),a		;6a71
	call L_6AA9		;6a74
	call L_6ACB		;6a77
	call L_6AF6		;6a7a
	pop bc			;6a7d
	djnz L_6A65		;6a7e
	ret			;6a80
L_6A81:
	ld hl,02030h		;6a81   ; HL = el sitio (x, y) (rellena)
	ld bc,0c040h		;6a84   ; BC = ancho x alto (rellena)
	ld a,(0c028h)		;6a87   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 001h		;6a8a
	ld d,a			;6a8c   ; D = la pagina (rellena)
	ld a,022h		;6a8d   ; A = el byte de color (dos puntos) (rellena)
	call 00ed0h		;6a8f   ; -> motor rellena
	ld hl,02030h		;6a92
	ld de,0c040h		;6a95   ; DE apunta a 0xC040 grupo_ptr (el grupo de carga)
	ld a,(0c028h)		;6a98   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 001h		;6a9b   ; A = la pagina (marco)
	ld c,003h		;6a9d   ; C = color (marco)
	call 00ea2h		;6a9f   ; -> motor marco_nucleo
	ld hl,06b5bh		;6aa2
	call 037d6h		;6aa5   ; -> motor L_37D6
	ret			;6aa8
L_6AA9:
	ld a,(0c0c9h)		;6aa9
	cp 0ffh		;6aac
	ld hl,0d850h		;6aae
	jr z,L_6AB6		;6ab1
	call 0353bh		;6ab3   ; -> motor L_353B
L_6AB6:
	call L_6B6C		;6ab6
	ld a,(0c028h)		;6ab9   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 003h		;6abc
	add a,a			;6abe
	add a,a			;6abf
	add a,a			;6ac0
	add a,a			;6ac1
	or 0c8h		;6ac2   ; A = paginas y operacion logica (copia_lmmm)
	ld bc,01810h		;6ac4   ; BC = ancho x alto (copia_lmmm)
	call 00f92h		;6ac7   ; -> motor copia_lmmm_nucleo
	ret			;6aca
L_6ACB:
	ld a,(0c0c9h)		;6acb
	cp 0ffh		;6ace
	ld de,00000h		;6ad0
	jr z,L_6ADC		;6ad3
	call 03531h		;6ad5   ; -> motor entrada_c3a0
	inc hl			;6ad8
	ld e,(hl)			;6ad9
	inc hl			;6ada
	ld d,(hl)			;6adb
L_6ADC:
	call 00b68h		;6adc   ; -> motor hl_a_bcd
	ld a,e			;6adf
	ld (0c808h),a		;6ae0
	ld a,d			;6ae3
	ld (0c809h),a		;6ae4
	call L_6B6C		;6ae7
	ld hl,01808h		;6aea
	add hl,de			;6aed
	ex de,hl			;6aee
	ld hl,0c809h		;6aef
	call 02fd4h		;6af2   ; -> motor L_2FD4
	ret			;6af5
L_6AF6:
	ld a,(0c0c9h)		;6af6
	cp 0ffh		;6af9
	ret z			;6afb
	call 0354eh		;6afc   ; -> motor L_354E
	ld a,(0c8c3h)		;6aff
	or a			;6b02
	jr z,L_6B0F		;6b03
	ld de,01125h		;6b05   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6b08   ; -> motor lee_variable
	or a			;6b0b
	jr nz,L_6B0F		;6b0c
	add hl,hl			;6b0e
L_6B0F:
	ex de,hl			;6b0f
	call 00b68h		;6b10   ; -> motor hl_a_bcd
	ld a,e			;6b13
	ld (0c808h),a		;6b14
	ld a,d			;6b17
	ld (0c809h),a		;6b18
	call L_6B6C		;6b1b
	ld hl,00010h		;6b1e
	add hl,de			;6b21
	ex de,hl			;6b22
	ld hl,06b66h		;6b23
	ld a,002h		;6b26
	ld (0c0d2h),a		;6b28
	ld (0c0cdh),a		;6b2b
	call 03807h		;6b2e   ; -> motor L_3807
	xor a			;6b31
	ld (0c0d2h),a		;6b32
	ld (0c0cdh),a		;6b35
	call L_6B6C		;6b38
	ld hl,01018h		;6b3b
	add hl,de			;6b3e
	ex de,hl			;6b3f
	ld hl,06b6ah		;6b40
	call 03807h		;6b43   ; -> motor L_3807
	call L_6B6C		;6b46
	ld hl,01818h		;6b49
	add hl,de			;6b4c
	ex de,hl			;6b4d
	ld hl,0c809h		;6b4e
	call 02fd4h		;6b51   ; -> motor L_2FD4
	ret			;6b54

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6b55..0x6b6c  (23 bytes)
DATA_6B55:
	defb 048h,030h,048h,068h,048h,0a0h,060h,038h,0ech,05bh,06eh,065h,065h,05eh,06dh,0ech	; 6b55  H0HhH.`8.[nee^m.
	defb 0ffh,051h,050h,020h,0ffh,0e2h,0ffh	; 6b65

; ======================================================================
; CODIGO 0x6b6c..0x6d8a  (542 bytes)
; ======================================================================


L_6B6C:
	push hl			;6b6c
	ld a,(0c8c0h)		;6b6d
	ld hl,06b55h		;6b70
	call 00a28h		;6b73   ; -> motor palabra_a_de
	pop hl			;6b76
	ret			;6b77
L_6B78:
	call 00b81h		;6b78   ; -> motor lee_mandos_m
	ld hl,0c8c1h		;6b7b
	ld de,0c810h		;6b7e
	ld a,(0c01ah)		;6b81   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	rra			;6b84
	rra			;6b85
	rra			;6b86
	jr c,L_6BAB		;6b87
	rra			;6b89
	jr c,L_6B9E		;6b8a
	rra			;6b8c
	jr c,L_6B9A		;6b8d
	rra			;6b8f
	jr c,L_6B97		;6b90
L_6B92:
	call 005bdh		;6b92   ; -> motor espera_cuadro_m
	jr L_6B78		;6b95
L_6B97:
	xor a			;6b97
	ld (de),a			;6b98
	ret			;6b99
L_6B9A:
	ld a,001h		;6b9a
	ld (de),a			;6b9c
	ret			;6b9d
L_6B9E:
	call L_6BC5		;6b9e
	ld a,(hl)			;6ba1
	cp 002h		;6ba2
	jr c,L_6BA8		;6ba4
	ld (hl),0ffh		;6ba6
L_6BA8:
	inc (hl)			;6ba8
	jr L_6BB5		;6ba9
L_6BAB:
	call L_6BC5		;6bab
	ld a,(hl)			;6bae
	or a			;6baf
	jr nz,L_6BB4		;6bb0
	ld (hl),003h		;6bb2
L_6BB4:
	dec (hl)			;6bb4
L_6BB5:
	ld a,064h		;6bb5
	call 00257h		;6bb7   ; -> motor L_0257
	call L_6BE9		;6bba
	call L_6D2E		;6bbd
	call 005bdh		;6bc0   ; -> motor espera_cuadro_m
	jr L_6B92		;6bc3
L_6BC5:
	push hl			;6bc5
	ld a,(0c8c1h)		;6bc6
	ld hl,06b55h		;6bc9
	call 00a28h		;6bcc   ; -> motor palabra_a_de
	ld a,d			;6bcf
	sub 002h		;6bd0
	ld d,a			;6bd2
	ld hl,00058h		;6bd3
	ld bc,01c10h		;6bd6   ; BC = ancho x alto (copia_lmmm)
	ld a,(0c028h)		;6bd9   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	rrca			;6bdc
	rrca			;6bdd
	rrca			;6bde
	rrca			;6bdf
	and 030h		;6be0
	or 0c0h		;6be2   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6be4   ; -> motor copia_lmmm_nucleo
	pop hl			;6be7
	ret			;6be8
L_6BE9:
	ld a,(0c8c1h)		;6be9   ; A = la entrada (palabra_de_tabla)
	ld hl,06b55h		;6bec   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6bef   ; -> motor palabra_de_tabla_m
	ld a,h			;6bf2
	sub 002h		;6bf3
	ld h,a			;6bf5
	ld de,00058h		;6bf6
	ld bc,01c10h		;6bf9   ; BC = ancho x alto (copia_lmmm)
	ld a,(0c028h)		;6bfc   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	rrca			;6bff
	rrca			;6c00
	and 0c0h		;6c01
	or 030h		;6c03   ; A = paginas y operacion logica (copia_lmmm)
	push hl			;6c05
	push bc			;6c06
	call 00f92h		;6c07   ; -> motor copia_lmmm_nucleo
	pop de			;6c0a
	pop hl			;6c0b
	ld a,(0c028h)		;6c0c   ; A = la pagina (marco)
	ld c,005h		;6c0f   ; C = color (marco)
	jp 00ea2h		;6c11   ; -> motor marco_nucleo
L_6C14:
	ld a,092h		;6c14
	jp 00257h		;6c16   ; -> motor L_0257
L_6C19:
	ld a,(0c8c1h)		;6c19   ; A = la entrada (byte_de_tabla)
	ld hl,0c150h		;6c1c   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;6c1f   ; -> motor byte_de_tabla_m
	ld (0c0c9h),a		;6c22
	cp 0ffh		;6c25
	jr z,L_6C14		;6c27
	call 0354eh		;6c29   ; -> motor L_354E
	ld a,(0c8c3h)		;6c2c
	or a			;6c2f
	jr z,L_6C3C		;6c30
	ld de,01125h		;6c32   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6c35   ; -> motor lee_variable
	or a			;6c38
	jr nz,L_6C3C		;6c39
	add hl,hl			;6c3b
L_6C3C:
	ex de,hl			;6c3c
	ld hl,(0ce8dh)		;6c3d   ; HL = 0xCE8D dinero (el dinero (16 bits y uno mas))
	call L_68FE		;6c40
	jr c,L_6CAB		;6c43
	ld a,(0c0c9h)		;6c45
	call 03531h		;6c48   ; -> motor entrada_c3a0
	inc hl			;6c4b
	ld e,(hl)			;6c4c
	inc hl			;6c4d
	ld d,(hl)			;6c4e
	ld a,(0c0c9h)		;6c4f
	call 03549h		;6c52   ; -> motor L_3549
	ex de,hl			;6c55
	call L_68FE		;6c56
	jr nc,L_6CD1		;6c59
	ld a,(0c0c9h)		;6c5b
	call 0354eh		;6c5e   ; -> motor L_354E
	ld a,(0c8c3h)		;6c61
	or a			;6c64
	jr z,L_6C71		;6c65
	ld de,01125h		;6c67   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6c6a   ; -> motor lee_variable
	or a			;6c6d
	jr nz,L_6C71		;6c6e
	add hl,hl			;6c70
L_6C71:
	call L_6DF5		;6c71
	ld a,(0c0c9h)		;6c74
	call 03531h		;6c77   ; -> motor entrada_c3a0
	inc hl			;6c7a
	ld e,(hl)			;6c7b
	inc hl			;6c7c
	ld d,(hl)			;6c7d
	push hl			;6c7e
	ld a,(0c0c9h)		;6c7f
	call 03549h		;6c82   ; -> motor L_3549
	ex de,hl			;6c85
	ld a,00ah		;6c86   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;6c88   ; -> motor suma_a_hl_m
	call L_68FE		;6c8b
	jr c,L_6C92		;6c8e
	ld l,e			;6c90
	ld h,d			;6c91
L_6C92:
	ex de,hl			;6c92
	pop hl			;6c93
	ld (hl),d			;6c94
	dec hl			;6c95
	ld (hl),e			;6c96
	ld a,(0c8c1h)		;6c97
	ld (0c8c0h),a		;6c9a
	call L_6BC5		;6c9d
	call L_6ACB		;6ca0
	call L_6BE9		;6ca3
	ld a,065h		;6ca6
	jp 00257h		;6ca8   ; -> motor L_0257
L_6CAB:
	call 01d17h		;6cab   ; -> motor L_1D17
	ld de,06672h		;6cae
	ld a,(0c816h)		;6cb1
	or a			;6cb4
	jr z,L_6CBA		;6cb5
	ld de,06672h		;6cb7
L_6CBA:
	ld a,(0c8c3h)		;6cba
	or a			;6cbd
	jr z,L_6CE9		;6cbe
	ld de,01043h		;6cc0   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6cc3   ; -> motor lee_variable
	or a			;6cc6
	ld de,0663eh		;6cc7
	jr z,L_6CE9		;6cca
	ld de,065d6h		;6ccc
	jr L_6CE9		;6ccf
L_6CD1:
	call 01d17h		;6cd1   ; -> motor L_1D17
	ld de,06672h		;6cd4
	ld a,(0c816h)		;6cd7
	or a			;6cda
	jr z,L_6CE0		;6cdb
	ld de,06672h		;6cdd
L_6CE0:
	ld a,(0c8c3h)		;6ce0
	or a			;6ce3
	jr z,L_6CE9		;6ce4
	ld de,064b6h		;6ce6
L_6CE9:
	call L_6C14		;6ce9
	ld a,002h		;6cec
	ld (0c0d2h),a		;6cee
	ld (0c0cdh),a		;6cf1
	call 01ab4h		;6cf4   ; -> motor L_1AB4
	xor a			;6cf7
	ld (0c0d2h),a		;6cf8
	ld (0c0cdh),a		;6cfb
	jr L_6D03		;6cfe
L_6D00:
	call 01d17h		;6d00   ; -> motor L_1D17
L_6D03:
	ld de,06672h		;6d03
	ld a,(0c816h)		;6d06
	or a			;6d09
	jr z,L_6D0F		;6d0a
	ld de,06672h		;6d0c
L_6D0F:
	ld a,(0c8c3h)		;6d0f
	or a			;6d12
	jr z,L_6D18		;6d13
	ld de,06495h		;6d15
L_6D18:
	jp 01ab4h		;6d18   ; -> motor L_1AB4
L_6D1B:
	ld a,(0c0c9h)		;6d1b
	ld de,010a8h		;6d1e
	cp 0ffh		;6d21
	jr z,L_6D50		;6d23
	call 03544h		;6d25   ; -> motor L_3544
	call L_694B		;6d28
	call L_6D34		;6d2b
L_6D2E:
	ld hl,(0ce8dh)		;6d2e   ; HL = 0xCE8D dinero (el dinero (16 bits y uno mas))
	ld de,0b8a8h		;6d31
L_6D34:
	push de			;6d34
	ex de,hl			;6d35
	call 00b68h		;6d36   ; -> motor hl_a_bcd
	ld a,e			;6d39
	ld (0c808h),a		;6d3a
	ld a,d			;6d3d
	ld (0c809h),a		;6d3e
	ld a,c			;6d41
	ld (0c80ah),a		;6d42
	pop de			;6d45
	call L_6D64		;6d46
	ld hl,0c80ah		;6d49
	call 02fdeh		;6d4c   ; -> motor L_2FDE
	ret			;6d4f
L_6D50:
	call 01d17h		;6d50   ; -> motor L_1D17
	ld hl,010a8h		;6d53   ; HL = el sitio (x, y) (rellena)
	ld bc,03008h		;6d56   ; BC = ancho x alto (rellena)
	ld a,(0c028h)		;6d59   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld d,a			;6d5c   ; D = la pagina (rellena)
	ld a,022h		;6d5d   ; A = el byte de color (dos puntos) (rellena)
	call 00ed0h		;6d5f   ; -> motor rellena
	jr L_6D2E		;6d62
L_6D64:
	call 00dc2h		;6d64   ; -> motor L_0DC2
	ld a,(0c028h)		;6d67   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld b,a			;6d6a
	ld a,0e2h		;6d6b
	ld c,002h		;6d6d
	call 03783h		;6d6f   ; -> motor letra_fuente_1_nucleo
	ld a,d			;6d72
	add a,008h		;6d73
	ld d,a			;6d75
	ret			;6d76
L_6D77:
	call 01d17h		;6d77   ; -> motor L_1D17
	ld a,(0c0c9h)		;6d7a
	cp 0ffh		;6d7d
	ret z			;6d7f
	ld hl,0721eh		;6d80
	call 00a28h		;6d83   ; -> motor palabra_a_de
	call 01ab4h		;6d86   ; -> motor L_1AB4
	ret			;6d89

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6d8a..0x6da5  (27 bytes)
DATA_6D8A:
	defb 0ffh,00ah,001h,000h,0ffh,006h,0ffh,00dh,0ffh,000h,0ffh,00ch,0ffh,000h,0ffh,00ch	; 6d8a  ................
	defb 0ffh,01dh,0ffh,000h,032h,0c9h,0c0h,0cdh,044h,035h,0ebh	; 6d9a  ....2...D5.

; ======================================================================
; CODIGO 0x6da5..0x6dd1  (44 bytes)
; ======================================================================


L_6DA5:
	ld hl,(0ce8dh)		;6da5   ; HL = 0xCE8D dinero (el dinero (16 bits y uno mas))
	call L_68FE		;6da8
	ld a,001h		;6dab
	ld (0c810h),a		;6dad
	ret c			;6db0
	ld a,(0c0c9h)		;6db1
	call 03549h		;6db4   ; -> motor L_3549
	ex de,hl			;6db7
	ld a,(0c0c9h)		;6db8
	call 03531h		;6dbb   ; -> motor entrada_c3a0
	inc hl			;6dbe
	ld a,(hl)			;6dbf
	inc hl			;6dc0
	ld h,(hl)			;6dc1
	ld l,a			;6dc2
	call L_68FE		;6dc3
	ld a,002h		;6dc6
	ld (0c810h),a		;6dc8
	ret nc			;6dcb
	xor a			;6dcc
	ld (0c810h),a		;6dcd
	ret			;6dd0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6dd1..0x6df5  (36 bytes)
DATA_6DD1:
	defb 032h,0c9h,0c0h,0cdh,031h,035h,07eh,0b7h,03eh,001h,032h,010h,0c8h,0c0h,03ah,0c9h	; 6dd1  2...15~.>.2...:.
	defb 0c0h,0cdh,05ch,035h,047h,03ah,080h,0ceh,0b8h,03eh,002h,032h,010h,0c8h,0d8h,0afh	; 6de1  ..\5G:...>.2....
	defb 032h,010h,0c8h,0c9h	; 6df1

; ======================================================================
; CODIGO 0x6df5..0x6e06  (17 bytes)
; ======================================================================


L_6DF5:
	ex de,hl			;6df5
	ld hl,(0ce8dh)		;6df6   ; HL = 0xCE8D dinero (el dinero (16 bits y uno mas))
	xor a			;6df9
	sbc hl,de		;6dfa
	ld (0ce8dh),hl		;6dfc   ; 0xCE8D dinero = HL (el dinero (16 bits y uno mas))
	call L_6D2E		;6dff
	call 005bdh		;6e02   ; -> motor espera_cuadro_m
	ret			;6e05

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6e06..0x7000  (506 bytes)
DATA_6E06:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e06  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e16  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e26  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e36  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e46  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e56  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e66  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e76  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e86  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e96  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ea6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6eb6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ec6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ed6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ee6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ef6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f06  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f16  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f26  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f36  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f46  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f56  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f66  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f76  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f86  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f96  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fa6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fb6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fc6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fd6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fe6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ff6  ..........
