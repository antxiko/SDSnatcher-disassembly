; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - ev75 (se ejecuta en 0x6000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
L_6004:	equ 0x06004

; ======================================================================
; CODIGO 0x6000..0x619a  (410 bytes)
; ======================================================================


L_6000:
	call L_6119		;6000
	call L_600C		;6003
	call L_6107		;6006
	jp 032d2h		;6009   ; -> motor sprites_libres
L_600C:
	xor a			;600c
	ld (0c931h),a		;600d
	ld (0c930h),a		;6010
L_6013:
	call L_6020		;6013
	call 005bdh		;6016   ; -> motor espera_cuadro_m
	ld a,(0c931h)		;6019
	or a			;601c
	jr z,L_6013		;601d
	ret			;601f
L_6020:
	ld a,(0c930h)		;6020
	dec a			;6023
	jp z,L_609C		;6024
L_6027:
	call 005bdh		;6027   ; -> motor espera_cuadro_m
	call 00b81h		;602a   ; -> motor lee_mandos_m
	rra			;602d
	rra			;602e
	rra			;602f
	jr c,L_6074		;6030
	rra			;6032
	jr c,L_6082		;6033
	rra			;6035
	jr c,L_603D		;6036
	rra			;6038
	jr c,L_6069		;6039
	jr L_6027		;603b
L_603D:
	ld a,(0c936h)		;603d
	cp 002h		;6040
	jr z,L_6069		;6042
	ld a,(0c936h)		;6044
	or a			;6047
	ld a,(0c932h)		;6048
	jr z,L_6050		;604b
	ld a,(0c933h)		;604d
L_6050:
	ld (0c934h),a		;6050
	ld (0c935h),a		;6053
	call L_61EC		;6056
	ld a,(0c934h)		;6059
	call L_61FD		;605c
	ld a,065h		;605f
	call 00257h		;6061   ; -> motor L_0257
	ld hl,0c930h		;6064
	inc (hl)			;6067
	ret			;6068
L_6069:
	ld a,001h		;6069
	ld (0c931h),a		;606b
	ld a,065h		;606e
	call 00257h		;6070   ; -> motor L_0257
	ret			;6073
L_6074:
	ld a,(0c936h)		;6074
	sub 001h		;6077
	jr nc,L_607D		;6079
	ld a,002h		;607b
L_607D:
	ld (0c936h),a		;607d
	jr L_608E		;6080
L_6082:
	ld a,(0c936h)		;6082
	inc a			;6085
	cp 003h		;6086
	jr c,L_608B		;6088
	xor a			;608a
L_608B:
	ld (0c936h),a		;608b
L_608E:
	ld a,064h		;608e
	call 00257h		;6090   ; -> motor L_0257
	call L_61D3		;6093
	call L_61DE		;6096
	jp L_6157		;6099
L_609C:
	call 005bdh		;609c   ; -> motor espera_cuadro_m
	call 00b81h		;609f   ; -> motor lee_mandos_m
	ld hl,0c934h		;60a2
	ld de,0c935h		;60a5
	rra			;60a8
	rra			;60a9
	rra			;60aa
	jr c,L_60B8		;60ab
	rra			;60ad
	jr c,L_60C2		;60ae
	rra			;60b0
	jr c,L_60DE		;60b1
	rra			;60b3
	jr c,L_60FF		;60b4
	jr L_609C		;60b6
L_60B8:
	ld a,(hl)			;60b8
	ld (de),a			;60b9
	sub 001h		;60ba
	jr nc,L_60C0		;60bc
	ld a,009h		;60be
L_60C0:
	jr L_60CB		;60c0
L_60C2:
	ld a,(hl)			;60c2
	ld (de),a			;60c3
	add a,001h		;60c4
	cp 00ah		;60c6
	jr c,L_60CB		;60c8
	xor a			;60ca
L_60CB:
	ld (hl),a			;60cb
	ld a,(0c935h)		;60cc
	call L_61F8		;60cf
	ld a,(0c934h)		;60d2
	call L_61FD		;60d5
	ld a,064h		;60d8
	call 00257h		;60da   ; -> motor L_0257
	ret			;60dd
L_60DE:
	ld a,065h		;60de
	call 00257h		;60e0   ; -> motor L_0257
	ld a,(0c936h)		;60e3
	or a			;60e6
	ld hl,0c932h		;60e7
	jr z,L_60EF		;60ea
	ld hl,0c933h		;60ec
L_60EF:
	ld a,(0c934h)		;60ef
	ld (hl),a			;60f2
	ld a,(0c936h)		;60f3
	or a			;60f6
	push af			;60f7
	call z,L_61D3		;60f8
	pop af			;60fb
	call nz,L_61DE		;60fc
L_60FF:
	call L_61EC		;60ff
	xor a			;6102
	ld (0c930h),a		;6103
	ret			;6106
L_6107:
	ld a,(0c932h)		;6107   ; A = el valor (pon_variable)
	ld de,0209fh		;610a   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;610d   ; -> motor pon_variable
	ld a,(0c933h)		;6110   ; A = el valor (pon_variable)
	ld de,020a0h		;6113   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	jp 018e1h		;6116   ; -> motor pon_variable
L_6119:
	call 032aah		;6119   ; -> motor L_32AA
	call 02c65h		;611c   ; -> motor L_2C65
	ld hl,0c930h		;611f
	ld de,0c931h		;6122
	ld bc,0000fh		;6125
	ld (hl),000h		;6128
	ldir		;612a
	ld de,0209fh		;612c   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;612f   ; -> motor lee_variable
	ld (0c932h),a		;6132
	ld de,020a0h		;6135   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6138   ; -> motor lee_variable
	ld (0c933h),a		;613b
	ld hl,0202eh		;613e
	ld bc,0c042h		;6141   ; BC apunta a 0xC042 cuenta_n_m (cuenta de cuadros que baja)
	ld de,00302h		;6144
	call 028cfh		;6147   ; -> motor L_28CF
	call L_6157		;614a
	call L_61D3		;614d
	call L_61DE		;6150
	call L_61EC		;6153
	ret			;6156
L_6157:
	call L_6160		;6157
	call L_6174		;615a
	jp L_6188		;615d
L_6160:
	call L_6169		;6160
	ld hl,0619ah		;6163
	jp 037d9h		;6166   ; -> motor L_37D9
L_6169:
	ld bc,00102h		;6169
	ld a,(0c936h)		;616c
	or a			;616f
	ret z			;6170
	ld b,00fh		;6171
	ret			;6173
L_6174:
	call L_617D		;6174
	ld hl,061b5h		;6177
	jp 037d9h		;617a   ; -> motor L_37D9
L_617D:
	ld bc,00102h		;617d
	ld a,(0c936h)		;6180
	dec a			;6183
	ret z			;6184
	ld b,00fh		;6185
	ret			;6187
L_6188:
	ld hl,061cdh		;6188
	ld a,(0c936h)		;618b
	cp 002h		;618e
	ld bc,00102h		;6190
	jr z,L_6197		;6193
	ld b,00fh		;6195
L_6197:
	jp 037d9h		;6197   ; -> motor L_37D9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x619a..0x61d3  (57 bytes)
DATA_619A:
	defb 02ah,036h,08eh,083h,0fch,09bh,08ch,0bah,0fch,0ach,0ceh,0d3h,000h,028h,040h,0e9h	; 619a  *6...........(@.
	defb 0c7h,0fch,0e1h,0beh,0fch,08ch,079h,080h,0fch,0eah,0ffh,07ah,036h,093h,07ah,0fch	; 61aa  ......y....z6.z.
	defb 08ch,0bah,0fch,0ach,0ceh,0d3h,000h,078h,040h,0e9h,0b6h,0bah,0ach,08ch,079h,080h	; 61ba  .......x@.....y.
	defb 0fch,0eah,0ffh,0c0h,03bh,05eh,067h,05dh,0ffh	; 61ca  .....^g].

; ======================================================================
; CODIGO 0x61d3..0x6212  (63 bytes)
; ======================================================================


L_61D3:
	call L_6169		;61d3
	ld a,(0c932h)		;61d6
	ld de,0484eh		;61d9
	jr L_61E7		;61dc
L_61DE:
	call L_617D		;61de
	ld a,(0c933h)		;61e1
	ld de,0984eh		;61e4
L_61E7:
	ld l,a			;61e7
	call 038cfh		;61e8   ; -> motor L_38CF
	ret			;61eb
L_61EC:
	xor a			;61ec
L_61ED:
	push af			;61ed
	call L_61F8		;61ee
	pop af			;61f1
	inc a			;61f2
	cp 00ah		;61f3
	jr c,L_61ED		;61f5
	ret			;61f7
L_61F8:
	ld hl,038cch		;61f8
	jr L_6200		;61fb
L_61FD:
	ld hl,038c7h		;61fd
L_6200:
	ld (0620fh),hl		;6200
	ld l,a			;6203
	add a,a			;6204
	add a,a			;6205
	ld d,a			;6206
	add a,a			;6207
	add a,d			;6208
	add a,046h		;6209
	ld d,a			;620b
	ld e,060h		;620c
	call 00000h		;620e   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
	ret			;6211

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6212..0x6400  (494 bytes)
DATA_6212:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6212  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6222  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6232  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6242  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6252  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6262  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6272  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6282  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6292  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 62a2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 62b2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 62c2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 62d2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 62e2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 62f2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6302  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6312  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6322  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6332  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6342  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6352  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6362  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6372  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6382  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6392  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 63a2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 63b2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 63c2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 63d2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 63e2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 63f2  ..............
