; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - ev91 (se ejecuta en 0x6000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ======================================================================
; CODIGO 0x6000..0x6004  (4 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Acontecimiento 0x91: el juego de los nueve agujeros: salen figuras, se golpean con el teclado; la cuenta (variable 0x209D) tiene que pasar la de la variable 0x209E en 20 segundos  =====
; ----------------------------------------------------------------------
ev91_entra:		; Va a 0x60A4 (la entrada 0x6004 del motor no se usa con este fichero: alli hay datos)
	ei			;6000
	jp ev91_juego		;6001

; ----------------------------------------------------------------------
; DATOS ev91_niveles: Por nivel (0xC090, 0-3): 0x6004 + 8 x nivel, 4 bytes a
;   0xC9B0 (subida, arriba, cuantas a la vez, espera) y los 4 de 0x6008 para
;   los ultimos 7 segundos; 0x6024 + 16 x nivel, los tipos que salen; 0x6064 +
;   16 x nivel, los agujeros (1-9)
;   0x6004..0x60a4  (160 bytes)
DATA_ev91_niveles:
	defb 00ch,020h,004h,02ch,008h,018h,005h,024h,00ah,01ch,005h,024h,008h,016h,006h,01ch	; 6004  . .,...$...$....
	defb 009h,01ah,006h,01ch,006h,014h,007h,014h,007h,01ah,007h,014h,005h,014h,008h,00ch	; 6014  ................
	defb 001h,001h,002h,001h,001h,001h,001h,004h,001h,001h,001h,002h,001h,001h,004h,001h	; 6024  ................
	defb 001h,002h,001h,001h,004h,001h,001h,001h,002h,001h,001h,004h,001h,002h,001h,001h	; 6034  ................
	defb 001h,002h,001h,001h,004h,001h,001h,001h,001h,004h,001h,001h,002h,001h,001h,004h	; 6044  ................
	defb 001h,002h,001h,001h,004h,001h,001h,002h,004h,001h,001h,002h,004h,001h,001h,001h	; 6054  ................
	defb 001h,004h,005h,008h,009h,006h,005h,002h,003h,006h,005h,008h,007h,004h,005h,002h	; 6064  ................
	defb 001h,005h,007h,004h,008h,006h,003h,002h,005h,009h,007h,004h,006h,008h,009h,005h	; 6074  ................
	defb 001h,009h,006h,008h,004h,002h,007h,005h,003h,009h,006h,001h,007h,005h,002h,004h	; 6084  ................
	defb 001h,009h,004h,003h,005h,003h,007h,002h,008h,006h,004h,009h,002h,007h,009h,003h	; 6094  ................

; ======================================================================
; CODIGO 0x60a4..0x6160  (188 bytes)
; ======================================================================


ev91_juego:		; Prepara (0x60AE), juega (0x6120) y borra los bloques
	call ev91_prepara		;60a4   ; prepara
	call ev91_vuelta		;60a7   ; juega
	call 032d2h		;60aa   ; -> motor bloques_borra | los bloques
	ret			;60ad   ; vuelve
ev91_prepara:		; 0xC940-0xC9BF a 0, la variable 0x209D a 0, el nivel (0x60C9) y la pantalla (0x60F8)
	ld hl,0c940h		;60ae   ; 0xC940...
	ld de,0c941h		;60b1   ; DE = HL + 1
	ld bc,0007fh		;60b4   ; ...128 bytes
	ld (hl),000h		;60b7
	ldir		;60b9   ; a 0
	xor a			;60bb   ; A = el valor (pon_variable)
	ld de,0209dh		;60bc   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;60bf   ; -> motor pon_variable | a 0
	call ev91_nivel		;60c2   ; el nivel
	call ev91_pantalla		;60c5   ; la pantalla
	ret			;60c8   ; vuelve
ev91_nivel:		; 0xC090 = el nivel (0-3); los 4 bytes de 0x6004 + 8 x nivel a 0xC9B0
	ld a,(0c090h)		;60c9   ; el nivel
	and 003h		;60cc   ; 0-3
	ld (0c090h),a		;60ce   ; guardado
	add a,a			;60d1   ; x 8
	add a,a			;60d2
	add a,a			;60d3   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,06004h		;60d4   ; la tabla
	call 009f5h		;60d7   ; -> motor suma_a_hl_m | + nivel x 8
	ld de,0c9b0h		;60da   ; a 0xC9B0
	ld bc,00004h		;60dd   ; 4 bytes
	ldir		;60e0   ; copiados
	ret			;60e2   ; vuelve
ev91_nivel_rapido:		; Los 4 bytes de 0x6008 + 8 x nivel a 0xC9B0 (los ultimos 7 segundos)
	ld a,(0c090h)		;60e3   ; el nivel
	add a,a			;60e6   ; x 8
	add a,a			;60e7
	add a,a			;60e8   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,06008h		;60e9   ; la tabla
	call 009f5h		;60ec   ; -> motor suma_a_hl_m | + nivel x 8
	ld de,0c9b0h		;60ef   ; a 0xC9B0
	ld bc,00004h		;60f2   ; 4 bytes
	ldir		;60f5   ; copiados
	ret			;60f7   ; vuelve
ev91_pantalla:		; 0x2C6B; con trozos de 8 x 8 de la pagina 2: 6 x 18 de 0x6A8E en (0xA8, 0x08) (base 0xC0) y 16 x 18 de 0x696E en (0x28, 0x08) (base 0x80)
	call 02c6bh		;60f8   ; -> motor L_2C6B | 0x2C6B
	call ev91_base_c0		;60fb   ; base 0xC0
	ld hl,00612h		;60fe   ; 18 filas de 6
	ld (0c99bh),hl		;6101   ; 0xC99B
	ld hl,06a8eh		;6104   ; los trozos
	ld de,0a808h		;6107   ; (0xA8, 0x08)
	call L_6751		;610a   ; se pintan
	call ev91_base_80		;610d   ; base 0x80
	ld hl,01012h		;6110   ; 18 filas de 16
	ld (0c99bh),hl		;6113   ; 0xC99B
	ld hl,0696eh		;6116   ; los trozos
	ld de,02808h		;6119   ; (0x28, 0x08)
	call L_6751		;611c   ; se pintan
	ret			;611f   ; vuelve
ev91_vuelta:		; La fase (0x615A) y el dibujo (0x66B7); el reloj (0x6136) mientras dura la espera 0xC042; hasta 0xC989
	call ev91_fase		;6120   ; la fase
	call ev91_pinta		;6123   ; se pinta
L_6126:
	call ev91_reloj		;6126   ; el reloj
	ld a,(0c042h)		;6129   ; la espera
	or a			;612c   ; 0?
	jr nz,L_6126		;612d   ; no: otra
	ld a,(0c989h)		;612f   ; acabar?
	or a			;6132   ; 0?
	jr z,ev91_vuelta		;6133   ; si: otra vuelta
	ret			;6135   ; vuelve
ev91_reloj:		; Con 0xC98A, cada 60 cuadros un segundo menos (0xC98C); en el 7 los tiempos rapidos (0x60E3); en el 0, 0xC98B = 1
	ld a,(0c98ah)		;6136   ; en marcha?
	or a			;6139   ; 0?
	ret z			;613a   ; si: vuelve
	ld hl,0c03ch		;613b   ; el cuadro
	ld a,(hl)			;613e
	cp 03ch		;613f   ; 60?
	ret c			;6141   ; menos: vuelve
	ld (hl),000h		;6142   ; a 0
	ld hl,0c98ch		;6144   ; los segundos
	dec (hl)			;6147   ; - 1
	push af			;6148   ; se guarda
	ld a,(hl)			;6149   ; los segundos
	cp 007h		;614a   ; 7?
	call z,ev91_nivel_rapido		;614c   ; si: mas rapido
	call ev91_reloj_pinta		;614f   ; se pintan
	pop af			;6152   ; Z?
	ret nz			;6153   ; no: vuelve
	ld a,001h		;6154   ; 1
	ld (0c98bh),a		;6156   ; se acabo el tiempo
	ret			;6159   ; vuelve
ev91_fase:		; Salta por la fase 0xC988 (11 de 0x6160)
	ld a,(0c988h)		;615a   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;615d   ; -> motor salta_tabla_m | se salta

; ----------------------------------------------------------------------
; DATOS ev91_fases: Las 11 fases: 0x6176 empieza, 0x61FF y 0x620E el letrero
;   1, 0x622C el letrero 2 y el reloj, 0x624A se juega, 0x6271 se acaba,
;   0x62A8 y 0x62D6 parpadean las cuentas, 0x6305 y 0x630D pasan, 0x6315 sale
;   0x6160..0x6176  (22 bytes)
DATA_ev91_fases:
	defb 076h,061h,0ffh,061h,00eh,062h,02ch,062h,04ah,062h,071h,062h,0a8h,062h,0d6h,062h	; 6160  va.a.b,bJbqb.b.b
	defb 005h,063h,00dh,063h,015h,063h	; 6170

; ======================================================================
; CODIGO 0x6176..0x6585  (1039 bytes)
; ======================================================================


ev91_empieza:		; Fase 0: el sonido 0x36, 60 cuadros, todo a 0; el martillo en el agujero 5 (dibujo 1); las semillas; los 9 agujeros (+5 = 1-9); las cuentas, el reloj a 0 y el letrero 0
	ld a,036h		;6176   ; el sonido 0x36
	call 00257h		;6178   ; -> motor L_0257 | se pide
	ld a,03ch		;617b   ; 60 cuadros
	ld (0c042h),a		;617d   ; la espera
	xor a			;6180   ; 0
	ld (0c98ah),a		;6181   ; el reloj parado
	ld (0c9b8h),a		;6184   ; ninguna fuera
	ld hl,0c940h		;6187   ; 0xC940...
	ld de,0c941h		;618a
	ld bc,00047h		;618d   ; ...72 bytes
	ld (hl),a			;6190   ; a 0
	ldir		;6191   ; borrado
	ld hl,0c990h		;6193   ; 0xC990...
	ld de,0c991h		;6196
	ld bc,00009h		;6199   ; ...10 bytes
	ld (hl),a			;619c   ; a 0
	ldir		;619d   ; borrado
	ld a,005h		;619f   ; agujero 5
	ld (0c9a2h),a		;61a1   ; el martillo
	ld (0c9a4h),a		;61a4   ; el de antes
	ld a,001h		;61a7   ; dibujo 1
	ld (0c9a3h),a		;61a9   ; el martillo
	xor a			;61ac   ; 0
	ld (0c9a5h),a		;61ad   ; el de antes
	ld a,(0c9b3h)		;61b0   ; la espera
	ld (0c9b9h),a		;61b3   ; a la cuenta de salir
	ld a,(0c014h)		;61b6   ; los cuadros
	and 00fh		;61b9   ; 0-15
	ld (0c9bah),a		;61bb   ; el agujero que toca
	ld a,r		;61be   ; R
	and 00fh		;61c0   ; 0-15
	ld (0c9bbh),a		;61c2   ; el tipo que toca
	ld a,001h		;61c5   ; agujero 1
	ld (0c945h),a		;61c7   ; al primero
	inc a			;61ca   ; 2
	ld (0c94dh),a		;61cb
	inc a			;61ce   ; 3
	ld (0c955h),a		;61cf
	inc a			;61d2   ; 4
	ld (0c95dh),a		;61d3
	inc a			;61d6   ; 5
	ld (0c965h),a		;61d7
	inc a			;61da   ; 6
	ld (0c96dh),a		;61db
	inc a			;61de   ; 7
	ld (0c975h),a		;61df
	inc a			;61e2   ; 8
	ld (0c97dh),a		;61e3
	inc a			;61e6   ; 9
	ld (0c985h),a		;61e7
	call ev91_objetivo_arriba		;61ea   ; el objetivo
	call ev91_cuenta_abajo		;61ed   ; la cuenta
	xor a			;61f0   ; 0
	ld (0c98ch),a		;61f1   ; los segundos
	call ev91_reloj_pinta		;61f4   ; el reloj
	call ev91_letrero_0		;61f7   ; el letrero 0
ev91_siguiente:		; La fase siguiente
	ld hl,0c988h		;61fa   ; la fase
	inc (hl)			;61fd   ; + 1
	ret			;61fe   ; vuelve
ev91_letrero_1:		; Fase 1: 4 cuadros, 0xC99E = 60 y el letrero 1
	ld a,004h		;61ff   ; 4 cuadros
	ld (0c042h),a		;6201   ; la espera
	ld a,03ch		;6204   ; 60
	ld (0c99eh),a		;6206   ; 0xC99E
	call ev91_letrero_1p		;6209   ; el letrero 1
	jr ev91_siguiente		;620c   ; la siguiente
ev91_parpadeo_1:		; Fase 2: cada 4 cuadros el letrero 0 o el 1 (bit 1 de 0xC99E), 60 veces
	ld a,004h		;620e   ; 4 cuadros
	ld (0c042h),a		;6210   ; la espera
	ld a,(0c99eh)		;6213   ; la cuenta
	bit 1,a		;6216   ; bit 1?
	push af			;6218   ; se guarda
	call nz,ev91_letrero_0		;6219   ; si: el 0
	pop af			;621c   ; se recupera
	call z,ev91_letrero_1p		;621d   ; no: el 1
	ld hl,0c99eh		;6220   ; la cuenta
	dec (hl)			;6223   ; - 1
	ret nz			;6224   ; quedan: vuelve
	ld a,001h		;6225   ; 1 cuadro
	ld (0c042h),a		;6227   ; la espera
	jr ev91_siguiente		;622a   ; la siguiente
ev91_arranca:		; Fase 3: el letrero 2, 20 segundos, el reloj en marcha y el cuadro a 0
	ld a,001h		;622c   ; 1 cuadro
	ld (0c042h),a		;622e   ; la espera
	call ev91_letrero_2		;6231   ; el letrero 2
	ld a,014h		;6234   ; 20 segundos
	ld (0c98ch),a		;6236   ; 0xC98C
	call ev91_reloj_pinta		;6239   ; se pintan
	ld a,001h		;623c   ; 1
	ld (0c98ah),a		;623e   ; en marcha
	xor a			;6241   ; 0
	ld (0c98bh),a		;6242   ; con tiempo
	ld (0c03ch),a		;6245   ; el cuadro
	jr ev91_siguiente		;6248   ; la siguiente
ev91_juega:		; Fase 4: con tiempo, el martillo y las figuras (0x6320); sin el, el reloj parado, el martillo al 5 (dibujo 1) y el letrero 3
	ld a,(0c98bh)		;624a   ; sin tiempo?
	or a			;624d   ; 0?
	jr nz,L_6259		;624e   ; no
	ld a,001h		;6250   ; 1 cuadro
	ld (0c042h),a		;6252   ; la espera
	call ev91_martillo_y_figuras		;6255   ; se juega
	ret			;6258   ; vuelve
L_6259:
	xor a			;6259   ; 0
	ld (0c98ah),a		;625a   ; el reloj parado
	ld a,001h		;625d   ; 1 cuadro
	ld (0c042h),a		;625f   ; la espera
	ld a,001h		;6262   ; dibujo 1
	call ev91_martillo_dibujo		;6264   ; el martillo
	ld a,005h		;6267   ; agujero 5
	ld (0c9a2h),a		;6269   ; el martillo
	call ev91_letrero_3		;626c   ; el letrero 3
	jr ev91_siguiente		;626f   ; la siguiente
ev91_acaba:		; Fase 5: las figuras hasta que no quede ninguna (0x6557); si la cuenta (0x209D) pasa el objetivo (0x209E), el sonido 0x37 y a parpadear; si no, el sonido 0x38 y la fase 10
	ld a,002h		;6271   ; 2 cuadros
	ld (0c042h),a		;6273   ; la espera
	call ev91_mueve		;6276   ; las figuras
	call ev91_queda		;6279   ; queda alguna?
	ret nz			;627c   ; si: vuelve
	ld de,0209eh		;627d   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6280   ; -> motor lee_variable | se lee
	push af			;6283   ; se guarda
	ld de,0209dh		;6284   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6287   ; -> motor lee_variable | se lee
	pop bc			;628a   ; B = el objetivo
	cp b			;628b   ; menos?
	jr c,L_629D		;628c   ; si: no llega
	jr z,L_629D		;628e   ; igual: no llega
	ld a,014h		;6290   ; 20
	ld (0c99eh),a		;6292   ; 0xC99E
	ld a,037h		;6295   ; el sonido 0x37
	call 00257h		;6297   ; -> motor L_0257 | se pide
	jp ev91_siguiente		;629a   ; la siguiente
L_629D:
	ld a,038h		;629d   ; el sonido 0x38
	call 00257h		;629f   ; -> motor L_0257 | se pide
	ld a,00ah		;62a2   ; la fase 10
	ld (0c988h),a		;62a4   ; 0xC988
	ret			;62a7   ; vuelve
ev91_parpadeo_2:		; Fase 6: cada 4 cuadros, con el bit 1 de 0xC99E, el objetivo arriba y la fila de abajo borrada; si no, la cuenta abajo y la de arriba borrada; 20 veces
	ld a,004h		;62a8   ; 4 cuadros
	ld (0c042h),a		;62aa   ; la espera
	ld a,(0c99eh)		;62ad   ; la cuenta
	bit 1,a		;62b0   ; bit 1?
	push af			;62b2
	call nz,ev91_borra_abajo		;62b3   ; si: borra abajo
	pop af			;62b6
	push af			;62b7
	call nz,ev91_objetivo_arriba		;62b8   ; si: el objetivo
	pop af			;62bb
	push af			;62bc
	call z,ev91_cuenta_abajo		;62bd   ; no: la cuenta abajo
	pop af			;62c0
	push af			;62c1
	call z,ev91_borra_arriba		;62c2   ; no: borra arriba
	pop af			;62c5
	ld hl,0c99eh		;62c6   ; la cuenta
	dec (hl)			;62c9   ; - 1
	ret nz			;62ca   ; quedan: vuelve
	call ev91_cuenta_abajo		;62cb   ; la cuenta abajo
	ld a,014h		;62ce   ; 20
	ld (0c99eh),a		;62d0   ; 0xC99E
	jp ev91_siguiente		;62d3   ; la siguiente
ev91_parpadeo_3:		; Fase 7: igual, con la cuenta arriba y abajo; al final las dos
	ld a,001h		;62d6   ; 1 cuadro
	ld (0c042h),a		;62d8   ; 0xC042 cuenta_n_m = A (cuenta de cuadros que baja)
	ld a,004h		;62db   ; 4 cuadros (este vale)
	ld (0c042h),a		;62dd   ; la espera
	ld a,(0c99eh)		;62e0   ; la cuenta
	bit 1,a		;62e3   ; bit 1?
	push af			;62e5
	call nz,ev91_borra_arriba		;62e6   ; si: borra arriba
	pop af			;62e9
	push af			;62ea
	call nz,ev91_cuenta_abajo		;62eb   ; si: la cuenta abajo
	pop af			;62ee
	push af			;62ef
	call z,ev91_cuenta_arriba		;62f0   ; no: la cuenta arriba
	pop af			;62f3
	call z,ev91_borra_abajo		;62f4   ; no: borra abajo
	ld hl,0c99eh		;62f7   ; la cuenta
	dec (hl)			;62fa   ; - 1
	ret nz			;62fb   ; quedan: vuelve
	call ev91_cuenta_abajo		;62fc   ; abajo
	call ev91_cuenta_arriba		;62ff   ; arriba
	jp ev91_siguiente		;6302   ; la siguiente
ev91_pasa_8:		; Fase 8: 1 cuadro y la siguiente
	ld a,001h		;6305   ; 1 cuadro
	ld (0c042h),a		;6307   ; la espera
	jp ev91_siguiente		;630a   ; la siguiente
ev91_pasa_9:		; Fase 9: 1 cuadro y la siguiente
	ld a,001h		;630d   ; 1 cuadro
	ld (0c042h),a		;630f   ; la espera
	jp ev91_siguiente		;6312   ; la siguiente
ev91_sale:		; Fase 10: 60 cuadros y 0xC989 = 1
	ld a,03ch		;6315   ; 60 cuadros
	ld (0c042h),a		;6317   ; la espera
	ld a,001h		;631a   ; 1
	ld (0c989h),a		;631c   ; acabar
	ret			;631f   ; vuelve
ev91_martillo_y_figuras:		; El martillo (0x6327) y las figuras (0x64A8)
	call ev91_martillo		;6320   ; el martillo
	call ev91_figuras		;6323   ; las figuras
	ret			;6326   ; vuelve
ev91_martillo:		; Con una tecla nueva (0x63FC), el golpe (0x6340); si no, sigue el golpe que haya (0xC9A0) o el dibujo 1
	call ev91_teclado		;6327   ; el teclado
	jr nz,ev91_golpe		;632a   ; tecla nueva: golpe
	ld a,(0c9a0h)		;632c   ; golpeando?
	or a			;632f   ; 0?
	jr nz,ev91_golpe_sigue		;6330   ; no: sigue
	ld a,001h		;6332   ; dibujo 1
ev91_martillo_dibujo:		; 0xC9A5 = el dibujo de antes, 0xC9A3 = A
	push af			;6334   ; se guarda
	ld a,(0c9a3h)		;6335   ; el dibujo
	ld (0c9a5h),a		;6338   ; el de antes
	pop af			;633b   ; A
	ld (0c9a3h),a		;633c   ; el nuevo
	ret			;633f   ; vuelve
ev91_golpe:		; 0xC9A0 = 1; el agujero de la primera tecla (bits 0-7 de 0xC9A8, 1-8; bit 0 de 0xC9AA, 9) a 0xC9A2 y el sonido 0x95
	ld hl,0c9a0h		;6340   ; golpeando
	ld (hl),001h		;6343   ; 1
	ld a,(0c9a8h)		;6345   ; las teclas 1-8
	ld b,001h		;6348   ; el 1
	rrca			;634a   ; el bit
	jr c,L_6371		;634b   ; puesto: este
	inc b			;634d   ; el 2
	rrca			;634e
	jr c,L_6371		;634f
	inc b			;6351   ; el 3
	rrca			;6352
	jr c,L_6371		;6353
	inc b			;6355   ; el 4
	rrca			;6356
	jr c,L_6371		;6357
	inc b			;6359   ; el 5
	rrca			;635a
	jr c,L_6371		;635b
	inc b			;635d   ; el 6
	rrca			;635e
	jr c,L_6371		;635f
	inc b			;6361   ; el 7
	rrca			;6362
	jr c,L_6371		;6363
	inc b			;6365   ; el 8
	rrca			;6366
	jr c,L_6371		;6367
	inc b			;6369   ; el 9
	ld a,(0c9aah)		;636a   ; la tecla 9
	rrca			;636d
	jr c,L_6371		;636e   ; puesto: este
	ret			;6370   ; ninguna: vuelve
L_6371:
	ld a,b			;6371   ; el agujero
	ld (0c9a2h),a		;6372   ; el martillo
	ld a,095h		;6375   ; el sonido 0x95
	call 00257h		;6377   ; -> motor L_0257 | se pide
ev91_golpe_sigue:		; 0xC9A0: 1 mira el agujero (0x6398); 2, 3 o 4 cuentan 0xC9A1 y vuelven a 0
	ld a,(0c9a0h)		;637a   ; el paso
	dec a			;637d   ; 1?
	jr z,L_638A		;637e   ; si: mira
	dec a			;6380   ; 2?
	jr z,L_638E		;6381
	dec a			;6383   ; 3?
	jr z,L_638E		;6384
	dec a			;6386   ; 4?
	jr z,L_638E		;6387
	ret			;6389   ; vuelve
L_638A:
	call ev91_mira		;638a   ; mira
	ret			;638d   ; vuelve
L_638E:
	ld hl,0c9a1h		;638e   ; la cuenta
	dec (hl)			;6391   ; - 1
	ret nz			;6392   ; quedan: vuelve
	xor a			;6393   ; 0
	ld (0c9a0h),a		;6394   ; acabado
	ret			;6397   ; vuelve
ev91_mira:		; El +3 de la figura del agujero 0xC9A2: 1 acierto (0x63BA), 2 fallo (0x63DB); si no, al aire: dibujo 2, 12 cuadros, paso 3
	ld a,(0c9a2h)		;6398   ; el agujero
	add a,a			;639b   ; x 8
	add a,a			;639c
	add a,a			;639d   ; A = la entrada (byte_de_tabla)
	ld hl,0c93bh		;639e   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;63a1   ; -> motor byte_de_tabla_m | el golpe
	dec a			;63a4   ; 1?
	jr z,ev91_acierto		;63a5   ; si: acierto
	dec a			;63a7   ; 2?
	jr z,ev91_fallo		;63a8   ; si: fallo
	ld a,002h		;63aa   ; dibujo 2
	call ev91_martillo_dibujo		;63ac   ; el martillo
	ld a,00ch		;63af   ; 12 cuadros
	ld (0c9a1h),a		;63b1   ; 0xC9A1
	ld a,003h		;63b4   ; paso 3
	ld (0c9a0h),a		;63b6   ; 0xC9A0
	ret			;63b9   ; vuelve
ev91_acierto:		; La figura pasa al tipo 3 (+3 y +1 a 0), la cuenta + 1 (0x6494); dibujo 3, 12 cuadros, paso 2 y el sonido 0x9A
	ld (hl),000h		;63ba   ; sin golpe
	dec hl			;63bc   ; +2...
	dec hl			;63bd   ; ...+1
	ld (hl),000h		;63be   ; el paso 0
	dec hl			;63c0   ; +0
	ld (hl),003h		;63c1   ; el tipo 3
	call ev91_cuenta_mas		;63c3   ; la cuenta + 1
	ld a,003h		;63c6   ; dibujo 3
	call ev91_martillo_dibujo		;63c8   ; el martillo
	ld a,00ch		;63cb   ; 12 cuadros
	ld (0c9a1h),a		;63cd   ; 0xC9A1
	ld a,002h		;63d0   ; paso 2
	ld (0c9a0h),a		;63d2   ; 0xC9A0
	ld a,09ah		;63d5   ; el sonido 0x9A
	call 00257h		;63d7   ; -> motor L_0257 | se pide
	ret			;63da   ; vuelve
ev91_fallo:		; La figura pasa al tipo 5, la cuenta - 1 (0x6481); dibujo 4, 12 cuadros, paso 4 y el sonido 0xA3
	ld (hl),000h		;63db   ; sin golpe
	dec hl			;63dd   ; +2...
	dec hl			;63de   ; ...+1
	ld (hl),000h		;63df   ; el paso 0
	dec hl			;63e1   ; +0
	ld (hl),005h		;63e2   ; el tipo 5
	call ev91_cuenta_menos		;63e4   ; la cuenta - 1
	ld a,004h		;63e7   ; dibujo 4
	call ev91_martillo_dibujo		;63e9   ; el martillo
	ld a,00ch		;63ec   ; 12 cuadros
	ld (0c9a1h),a		;63ee   ; 0xC9A1
	ld a,004h		;63f1   ; paso 4
	ld (0c9a0h),a		;63f3   ; 0xC9A0
	ld a,0a3h		;63f6   ; el sonido 0xA3
	call 00257h		;63f8   ; -> motor L_0257 | se pide
	ret			;63fb   ; vuelve
ev91_teclado:		; Las filas 3, 4, 5, 0, 1, 9 y 10 del teclado (0 = pulsada, se invierten) se juntan en 9 bits por agujero: dos juegos de teclas (0xC9AC/0xC9AD y el resto) y lo recien pulsado (0x0B87) a 0xC9A9/0xC9AB; NZ si hay tecla nueva
	ld a,003h		;63fc   ; A = la fila del teclado (fila_teclado)
	call 00bebh		;63fe   ; -> motor fila_teclado_m | se lee
	cpl			;6401   ; 1 = pulsada
	push af			;6402   ; se guarda
	ld a,004h		;6403   ; A = la fila del teclado (fila_teclado)
	call 00bebh		;6405   ; -> motor fila_teclado_m | se lee
	cpl			;6408   ; 1 = pulsada
	pop bc			;6409   ; B = la 3
	rra			;640a   ; bit a bit...
	rr b		;640b   ; ...a B
	rra			;640d
	rr b		;640e
	push af			;6410
	push bc			;6411
	ld a,005h		;6412   ; A = la fila del teclado (fila_teclado)
	call 00bebh		;6414   ; -> motor fila_teclado_m | se lee
	cpl			;6417   ; 1 = pulsada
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
	call 00bebh		;642e   ; -> motor fila_teclado_m | se lee
	cpl			;6431   ; 1 = pulsada
	rla			;6432
	pop bc			;6433
	rr b		;6434
	push bc			;6436
	ld a,001h		;6437   ; A = la fila del teclado (fila_teclado)
	call 00bebh		;6439   ; -> motor fila_teclado_m | se lee
	cpl			;643c   ; 1 = pulsada
	rra			;643d
	pop bc			;643e
	rr b		;643f
	and 001h		;6441   ; el noveno bit
	ld (0c9adh),a		;6443   ; 0xC9AD
	ld a,b			;6446   ; los otros ocho
	ld (0c9ach),a		;6447   ; 0xC9AC
	ld a,009h		;644a   ; A = la fila del teclado (fila_teclado)
	call 00bebh		;644c   ; -> motor fila_teclado_m | se lee
	cpl			;644f   ; 1 = pulsada
	push af			;6450   ; se guarda
	ld a,00ah		;6451   ; A = la fila del teclado (fila_teclado)
	call 00bebh		;6453   ; -> motor fila_teclado_m | se lee
	cpl			;6456   ; 1 = pulsada
	pop bc			;6457   ; B = la 9
	rra			;6458
	rr b		;6459
	rra			;645b
	rr b		;645c
	rra			;645e
	rr b		;645f
	rra			;6461
	rr b		;6462
	push bc			;6464   ; se guardan
	and 001h		;6465   ; el noveno bit
	ld hl,0c9adh		;6467   ; con el otro juego
	or (hl)			;646a   ; juntos
	ld hl,0c9abh		;646b   ; lo de antes
	call 00b87h		;646e   ; -> motor L_0B87 | lo recien pulsado
	pop af			;6471   ; los ocho
	ld hl,0c9ach		;6472   ; con el otro juego
	or (hl)			;6475   ; juntos
	ld hl,0c9a9h		;6476   ; lo de antes
	call 00b87h		;6479   ; -> motor L_0B87 | lo recien pulsado
	ld hl,0c9aah		;647c   ; el noveno
	or (hl)			;647f   ; NZ: hay tecla
	ret			;6480   ; vuelve
ev91_cuenta_menos:		; La cuenta (0x209D) - 1 si no es 0, y se pinta
	ld de,0209dh		;6481   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6484   ; -> motor lee_variable | se lee
	or a			;6487   ; 0?
	ret z			;6488   ; si: vuelve
	dec a			;6489   ; A = el valor (pon_variable)
	ld de,0209dh		;648a   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;648d   ; -> motor pon_variable | se pone
	call ev91_cuenta_pinta		;6490   ; se pinta
	ret			;6493   ; vuelve
ev91_cuenta_mas:		; La cuenta (0x209D) + 1 hasta 99, y se pinta
	ld de,0209dh		;6494   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6497   ; -> motor lee_variable | se lee
	cp 063h		;649a   ; 99?
	ret nc			;649c   ; si: vuelve
	inc a			;649d   ; A = el valor (pon_variable)
	ld de,0209dh		;649e   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;64a1   ; -> motor pon_variable | se pone
	call ev91_cuenta_pinta		;64a4   ; se pinta
	ret			;64a7   ; vuelve
ev91_figuras:		; Salen (0x64AF) y se mueven (0x6567)
	call ev91_salen		;64a8   ; salen
	call ev91_mueve		;64ab   ; se mueven
	ret			;64ae   ; vuelve
ev91_salen:		; Al acabar la espera 0xC9B9, sale una (0x64D1); cada 8 salidas (0xC9BC) otra, y cada 16 otra mas
	ld hl,0c9b9h		;64af   ; la espera
	dec (hl)			;64b2   ; - 1
	ret nz			;64b3   ; quedan: vuelve
	call ev91_sale_una		;64b4   ; sale una
	ret nz			;64b7   ; no: vuelve
	ld a,(0c9bch)		;64b8   ; las salidas
	and 007h		;64bb   ; cada 8
	ret nz			;64bd   ; no: vuelve
	call L_64E6		;64be   ; otra
	ld b,000h		;64c1   ; 0
	jr nz,L_64C6		;64c3   ; no salio
	inc b			;64c5   ; 1
L_64C6:
	ld a,(0c9bch)		;64c6   ; las salidas...
	sub b			;64c9   ; ...- B
	and 00fh		;64ca   ; cada 16
	ret nz			;64cc   ; no: vuelve
	call L_64E6		;64cd   ; otra
	ret			;64d0   ; vuelve
ev91_sale_una:		; Con menos fuera (0xC9B8) que las que caben (0xC9B2): espera nueva (0xC9B3 + R 0-7); desde 0x64E6 el agujero (0x6064) y el tipo (0x6024) que tocan; si el agujero esta ocupado o no caben, espera 1 y NZ
	ld a,(0c9b8h)		;64d1   ; las de fuera
	ld hl,0c9b2h		;64d4   ; las que caben
	cp (hl)			;64d7   ; contra
	jr nc,L_652C		;64d8   ; no caben
	ld a,(0c9b3h)		;64da   ; la espera
	ld b,a			;64dd   ; B
	ld a,r		;64de   ; R
	and 007h		;64e0   ; 0-7
	add a,b			;64e2   ; + la espera
	ld (0c9b9h),a		;64e3   ; la nueva
L_64E6:
	ld a,(0c090h)		;64e6   ; el nivel
	add a,a			;64e9   ; x 16
	add a,a			;64ea
	add a,a			;64eb
	add a,a			;64ec   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,06064h		;64ed   ; los agujeros
	call 009f5h		;64f0   ; -> motor suma_a_hl_m | los del nivel
	ld a,(0c9bah)		;64f3   ; el que toca
	and 00fh		;64f6   ; A = la entrada (byte_de_tabla)
	call 00a09h		;64f8   ; -> motor byte_de_tabla_m | el agujero
	ld c,a			;64fb   ; C
	ld hl,0c9bah		;64fc   ; el que toca
	ld a,(hl)			;64ff
	inc a			;6500   ; + 1
	and 00fh		;6501   ; 0-15
	ld (hl),a			;6503   ; guardado
	ld a,(0c090h)		;6504   ; el nivel
	add a,a			;6507   ; x 16
	add a,a			;6508
	add a,a			;6509
	add a,a			;650a   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,06024h		;650b   ; los tipos
	call 009f5h		;650e   ; -> motor suma_a_hl_m | los del nivel
	ld a,(0c9bbh)		;6511   ; el que toca
	and 00fh		;6514   ; A = la entrada (byte_de_tabla)
	call 00a09h		;6516   ; -> motor byte_de_tabla_m | el tipo
	ld b,a			;6519   ; B
	ld hl,0c9bbh		;651a   ; el que toca
	ld a,(hl)			;651d
	inc a			;651e   ; + 1
	cp 010h		;651f   ; 16?
	jr c,L_6525		;6521   ; no
	ld a,r		;6523   ; si: R
L_6525:
	and 00fh		;6525   ; 0-15
	ld (hl),a			;6527   ; guardado
	call ev91_pon		;6528   ; al agujero
	ret z			;652b   ; cabe: vuelve
L_652C:
	ld a,001h		;652c   ; 1
	ld (0c9b9h),a		;652e   ; la espera
	or 0ffh		;6531   ; NZ
	ret			;6533   ; vuelve
ev91_pon:		; Si la figura del agujero C (0xC938 + 8 x C) esta libre: el tipo B, +1 a +4 a 0, una mas fuera y una salida mas (Z)
	ld a,c			;6534   ; el agujero
	add a,a			;6535   ; x 8
	add a,a			;6536
	add a,a			;6537   ; A = la entrada (byte_de_tabla)
	ld hl,0c938h		;6538   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;653b   ; -> motor byte_de_tabla_m | su tipo
	or a			;653e   ; 0?
	ret nz			;653f   ; no: ocupado
	ld (hl),b			;6540   ; el tipo
	inc hl			;6541
	ld (hl),000h		;6542   ; +1
	inc hl			;6544
	ld (hl),000h		;6545   ; +2
	inc hl			;6547
	ld (hl),000h		;6548   ; +3
	inc hl			;654a
	ld (hl),000h		;654b   ; +4
	ld hl,0c9b8h		;654d   ; las de fuera
	inc (hl)			;6550   ; + 1
	ld hl,0c9bch		;6551   ; las salidas
	inc (hl)			;6554   ; + 1
	xor a			;6555   ; Z
	ret			;6556   ; vuelve
ev91_queda:		; NZ si queda alguna figura (tipo de las 9 no 0)
	ld hl,0c940h		;6557   ; la primera
	ld b,009h		;655a   ; 9
	ld de,00008h		;655c   ; de 8 en 8
	xor a			;655f   ; 0
L_6560:
	cp (hl)			;6560   ; el tipo
	ret nz			;6561   ; no 0: vuelve
	add hl,de			;6562   ; la siguiente
	dec b			;6563   ; quedan
	jr nz,L_6560		;6564   ; otra
	ret			;6566   ; vuelve
ev91_mueve:		; Las 9 figuras (8 bytes desde 0xC940: +0 tipo, +1 paso, +2 cuenta, +3 golpe, +4 dibujo, +5 agujero, +6 el dibujo pintado), un paso (0x657F)
	ld ix,0c940h		;6567   ; la primera
	ld a,009h		;656b   ; 9
	ld (0c99dh),a		;656d   ; 0xC99D
L_6570:
	call ev91_paso		;6570   ; un paso
	ld bc,00008h		;6573   ; 8...
	add ix,bc		;6576   ; ...la siguiente
	ld hl,0c99dh		;6578   ; la cuenta
	dec (hl)			;657b   ; - 1
	jr nz,L_6570		;657c   ; otra
	ret			;657e   ; vuelve
ev91_paso:		; Salta por el tipo (0x6585) y luego por el paso (+1)
	ld a,(ix+000h)		;657f   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;6582   ; -> motor salta_tabla_m | se salta

; ----------------------------------------------------------------------
; DATOS ev91_tipos: Los 6 tipos: 0 nada, 1 (0x6591), 2 (0x65A5), 3 (0x65B5,
;   golpeada), 4 (0x65C5), 5 (0x65D9, golpeada mala)
;   0x6585..0x6591  (12 bytes)
DATA_ev91_tipos:
	defb 00dh,066h,091h,065h,0a5h,065h,0b5h,065h,0c5h,065h,0d9h,065h	; 6585  .f.e.e.e.e.e

; ======================================================================
; CODIGO 0x6591..0x6597  (6 bytes)
; ======================================================================


ev91_tipo_1:		; Por el paso (0x6597): sale, sube, arriba se puede golpear (+3 = 1), baja y se va
	ld a,(ix+001h)		;6591   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;6594   ; -> motor salta_tabla_m | se salta

; ----------------------------------------------------------------------
; DATOS ev91_pasos_1: 0x65FE, 0x661A, 0x6628, 0x665C, 0x666E, 0x667C, 0x65E9
;   0x6597..0x65a5  (14 bytes)
DATA_ev91_pasos_1:
	defb 0feh,065h,01ah,066h,028h,066h,05ch,066h,06eh,066h,07ch,066h,0e9h,065h	; 6597  .e.f(f\fnf|f.e

; ======================================================================
; CODIGO 0x65a5..0x65ab  (6 bytes)
; ======================================================================


ev91_tipo_2:		; Por el paso (0x65AB): sale, sube, baja y se va (sin golpe)
	ld a,(ix+001h)		;65a5   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;65a8   ; -> motor salta_tabla_m | se salta

; ----------------------------------------------------------------------
; DATOS ev91_pasos_2: 0x65FE, 0x661A, 0x666E, 0x667C, 0x65E9
;   0x65ab..0x65b5  (10 bytes)
DATA_ev91_pasos_2:
	defb 0feh,065h,01ah,066h,06eh,066h,07ch,066h,0e9h,065h	; 65ab  .e.fnf|f.e

; ======================================================================
; CODIGO 0x65b5..0x65bb  (6 bytes)
; ======================================================================


ev91_tipo_3:		; Por el paso (0x65BB): el dibujo 6 y baja
	ld a,(ix+001h)		;65b5   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;65b8   ; -> motor salta_tabla_m | se salta

; ----------------------------------------------------------------------
; DATOS ev91_pasos_3: 0x6612, 0x666E, 0x666E, 0x667C, 0x65E9
;   0x65bb..0x65c5  (10 bytes)
DATA_ev91_pasos_3:
	defb 012h,066h,06eh,066h,06eh,066h,07ch,066h,0e9h,065h	; 65bb  .fnfnf|f.e

; ======================================================================
; CODIGO 0x65c5..0x65cb  (6 bytes)
; ======================================================================


ev91_tipo_4:		; Por el paso (0x65CB): como el 1 desde el dibujo 7, con +3 = 2 (golpe que resta)
	ld a,(ix+001h)		;65c5   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;65c8   ; -> motor salta_tabla_m | se salta

; ----------------------------------------------------------------------
; DATOS ev91_pasos_4: 0x660E, 0x661A, 0x6646, 0x665C, 0x666E, 0x667C, 0x65E9
;   0x65cb..0x65d9  (14 bytes)
DATA_ev91_pasos_4:
	defb 00eh,066h,01ah,066h,046h,066h,05ch,066h,06eh,066h,07ch,066h,0e9h,065h	; 65cb  .f.fFf\fnf|f.e

; ======================================================================
; CODIGO 0x65d9..0x65df  (6 bytes)
; ======================================================================


ev91_tipo_5:		; Por el paso (0x65DF): el dibujo 12 y baja
	ld a,(ix+001h)		;65d9   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;65dc   ; -> motor salta_tabla_m | se salta

; ----------------------------------------------------------------------
; DATOS ev91_pasos_5: 0x6616, 0x666E, 0x666E, 0x667C, 0x65E9
;   0x65df..0x65e9  (10 bytes)
DATA_ev91_pasos_5:
	defb 016h,066h,06eh,066h,06eh,066h,07ch,066h,0e9h,065h	; 65df  .fnfnf|f.e

; ======================================================================
; CODIGO 0x65e9..0x679d  (436 bytes)
; ======================================================================


ev91_se_va:		; La figura libre (+0, +1, +3, +4 a 0) y una menos fuera
	ld (ix+000h),000h		;65e9   ; el tipo
	ld (ix+001h),000h		;65ed   ; el paso
	ld (ix+003h),000h		;65f1   ; el golpe
	ld (ix+004h),000h		;65f5   ; el dibujo
	ld hl,0c9b8h		;65f9   ; las de fuera
	dec (hl)			;65fc   ; - 1
	ret			;65fd   ; vuelve
ev91_sale_1:		; El dibujo A (1 aqui; 7, 6 y 12 desde 0x660E, 0x6612 y 0x6616), la cuenta de subida, sin golpe y el paso siguiente
	ld a,001h		;65fe   ; el dibujo 1
L_6600:
	call ev91_dibujo		;6600   ; el dibujo
	call ev91_cuenta_subida		;6603   ; la cuenta
	ld (ix+003h),000h		;6606   ; sin golpe
	inc (ix+001h)		;660a   ; el paso
L_660D:
	ret			;660d   ; vuelve
ev91_sale_7:		; Con el dibujo 7
	ld a,007h		;660e
	jr L_6600		;6610
ev91_sale_6:		; Con el dibujo 6
	ld a,006h		;6612
	jr L_6600		;6614
ev91_sale_12:		; Con el dibujo 12
	ld a,00ch		;6616
	jr L_6600		;6618
ev91_sube:		; Acabada la cuenta: otra de subida, el dibujo + 1 y el paso siguiente
	dec (ix+002h)		;661a   ; la cuenta
	ret nz			;661d   ; quedan: vuelve
	call ev91_cuenta_subida		;661e   ; otra
	call ev91_dibujo_mas		;6621   ; el dibujo + 1
	inc (ix+001h)		;6624   ; el paso
	ret			;6627   ; vuelve
ev91_arriba:		; Con la cuenta por debajo de 7, se puede golpear (+3 = 1); acabada: la cuenta de arriba (0xC9B1), el dibujo + 1 y el paso siguiente
	dec (ix+002h)		;6628   ; la cuenta
	jr z,L_6638		;662b   ; acabada
	ld a,(ix+002h)		;662d   ; la cuenta
	cp 007h		;6630   ; 7?
	ret nc			;6632   ; mas: vuelve
	ld (ix+003h),001h		;6633   ; golpe que suma
	ret			;6637   ; vuelve
L_6638:
	ld (ix+003h),001h		;6638   ; golpe que suma
L_663C:
	call ev91_cuenta_alto		;663c   ; la de arriba
	call ev91_dibujo_mas		;663f   ; el dibujo + 1
	inc (ix+001h)		;6642   ; el paso
	ret			;6645   ; vuelve
ev91_arriba_mala:		; Igual que 0x6628 con +3 = 2 (golpe que resta)
	dec (ix+002h)		;6646   ; la cuenta
	jr z,L_6656		;6649   ; acabada
	ld a,(ix+002h)		;664b   ; la cuenta
	cp 007h		;664e   ; 7?
	ret nc			;6650   ; mas: vuelve
	ld (ix+003h),002h		;6651   ; golpe que resta
	ret			;6655   ; vuelve
L_6656:
	ld (ix+003h),002h		;6656   ; golpe que resta
	jr L_663C		;665a   ; y sigue
ev91_baja_1:		; Acabada la cuenta: otra, el dibujo - 1, sin golpe y el paso siguiente
	dec (ix+002h)		;665c   ; la cuenta
	ret nz			;665f   ; quedan: vuelve
	call ev91_cuenta_subida		;6660   ; otra
	call ev91_dibujo_menos		;6663   ; el dibujo - 1
	ld (ix+003h),000h		;6666   ; sin golpe
	inc (ix+001h)		;666a   ; el paso
	ret			;666d   ; vuelve
ev91_baja:		; Acabada la cuenta: otra, el dibujo - 1 y el paso siguiente
	dec (ix+002h)		;666e   ; la cuenta
	ret nz			;6671   ; quedan: vuelve
	call ev91_cuenta_subida		;6672   ; otra
	call ev91_dibujo_menos		;6675   ; el dibujo - 1
	inc (ix+001h)		;6678   ; el paso
	ret			;667b   ; vuelve
ev91_dentro:		; Acabada la cuenta: otra, el dibujo 0 (el agujero vacio) y el paso siguiente
	dec (ix+002h)		;667c   ; la cuenta
	ret nz			;667f   ; quedan: vuelve
	call ev91_cuenta_subida		;6680   ; otra
	xor a			;6683   ; 0
	call ev91_dibujo		;6684   ; el dibujo
	inc (ix+001h)		;6687   ; el paso
	ret			;668a   ; vuelve
ev91_dibujo:		; +4 = A y +6 = A - 1 (para que se pinte)
	ld (ix+004h),a		;668b   ; el dibujo
	dec a			;668e   ; - 1
	ld (ix+006h),a		;668f   ; el pintado
	ret			;6692   ; vuelve
ev91_dibujo_mas:		; +6 = el dibujo, +4 = el dibujo + 1
	ld a,(ix+004h)		;6693   ; el dibujo
	ld (ix+006h),a		;6696   ; el pintado
	inc a			;6699   ; + 1
	ld (ix+004h),a		;669a   ; el nuevo
	ret			;669d   ; vuelve
ev91_dibujo_menos:		; +6 = el dibujo, +4 = el dibujo - 1
	ld a,(ix+004h)		;669e   ; el dibujo
	ld (ix+006h),a		;66a1   ; el pintado
	dec a			;66a4   ; - 1
	ld (ix+004h),a		;66a5   ; el nuevo
	ret			;66a8   ; vuelve
ev91_cuenta_subida:		; +2 = 0xC9B0
	ld a,(0c9b0h)		;66a9   ; la de subida
	ld (ix+002h),a		;66ac   ; la cuenta
	ret			;66af   ; vuelve
ev91_cuenta_alto:		; +2 = 0xC9B1
	ld a,(0c9b1h)		;66b0   ; la de arriba
	ld (ix+002h),a		;66b3   ; la cuenta
	ret			;66b6   ; vuelve
ev91_pinta:		; Las figuras (0x66BE) y el martillo (0x66E4)
	call ev91_pinta_figuras		;66b7   ; las figuras
	call ev91_pinta_martillo		;66ba   ; el martillo
	ret			;66bd   ; vuelve
ev91_pinta_figuras:		; Las 9 figuras (0x66D1)
	ld ix,0c940h		;66be   ; la primera
	ld b,009h		;66c2   ; 9
L_66C4:
	push bc			;66c4   ; se guarda
	call ev91_pinta_figura		;66c5   ; se pinta
	ld bc,00008h		;66c8   ; 8...
	add ix,bc		;66cb   ; ...la siguiente
	pop bc			;66cd   ; BC
	djnz L_66C4		;66ce   ; otra
	ret			;66d0   ; vuelve
ev91_pinta_figura:		; Si la figura existe y su dibujo (+4) no es el pintado (+6): +6 = +4 y se pinta (0x672D)
	ld a,(ix+000h)		;66d1   ; el tipo
	or a			;66d4   ; 0?
	ret z			;66d5   ; si: vuelve
	ld a,(ix+004h)		;66d6   ; el dibujo
	cp (ix+006h)		;66d9   ; el pintado?
	ld (ix+006h),a		;66dc   ; ahora si
	ret z			;66df   ; igual: vuelve
	call ev91_pinta_f		;66e0   ; se pinta
	ret			;66e3   ; vuelve
ev91_pinta_martillo:		; Si cambia de agujero (0xC9A2 contra 0xC9A4): el de antes con el dibujo 0 y el nuevo; si no, solo si cambia el dibujo (0xC9A3 contra 0xC9A5)
	ld a,(0c9a2h)		;66e4   ; el agujero
	ld hl,0c9a4h		;66e7   ; el de antes
	cp (hl)			;66ea   ; el mismo?
	jr z,L_66FC		;66eb   ; si
	ld c,(hl)			;66ed   ; C = el de antes
	ld (hl),a			;66ee   ; el nuevo
	ld b,000h		;66ef   ; el dibujo 0
	call ev91_pinta_m		;66f1   ; se pinta
	ld bc,(0c9a2h)		;66f4   ; agujero y dibujo
	call ev91_pinta_m		;66f8   ; se pinta
	ret			;66fb   ; vuelve
L_66FC:
	ld a,(0c9a3h)		;66fc   ; el dibujo
	ld hl,0c9a5h		;66ff   ; el de antes
	cp (hl)			;6702   ; el mismo?
	ld (hl),a			;6703   ; guardado
	ld bc,(0c9a2h)		;6704   ; agujero y dibujo
	call nz,ev91_pinta_m		;6708   ; distinto: se pinta
	ret			;670b   ; vuelve
ev91_letrero_0:		; El letrero 0 con la base 0xC0 de los trozos
	call ev91_base_c0		;670c   ; base 0xC0
	ld b,000h		;670f   ; el 0
	call ev91_pinta_l		;6711   ; se pinta
	call ev91_base_80		;6714   ; base 0x80
	ret			;6717   ; vuelve
ev91_letrero_1p:		; El letrero 1
	ld b,001h		;6718   ; el 1
	jr ev91_pinta_l		;671a   ; se pinta
ev91_letrero_2:		; El letrero 2
	ld b,002h		;671c   ; el 2
	jr ev91_pinta_l		;671e   ; se pinta
ev91_letrero_3:		; El letrero 3
	ld b,003h		;6720   ; el 3
	jr ev91_pinta_l		;6722   ; se pinta
ev91_pinta_m:		; El martillo: dibujo B en el agujero C, 3 x 2 trozos (clase 1)
	ld de,00302h		;6724   ; 3 x 2
	ld a,001h		;6727   ; clase 1
	call ev91_pinta_trozos		;6729   ; se pinta
	ret			;672c   ; vuelve
ev91_pinta_f:		; La figura IX: dibujo +4 en el agujero +5, 4 x 3 trozos (clase 0)
	ld b,(ix+004h)		;672d   ; el dibujo
	ld c,(ix+005h)		;6730   ; el agujero
	ld de,00403h		;6733   ; 4 x 3
	xor a			;6736   ; clase 0
	call ev91_pinta_trozos		;6737   ; se pinta
	ret			;673a   ; vuelve
ev91_pinta_l:		; El letrero B, 4 x 1 trozos (clase 2)
	ld de,00401h		;673b   ; 4 x 1
	ld a,002h		;673e   ; clase 2
	call ev91_pinta_trozos		;6740   ; se pinta
	ret			;6743   ; vuelve
ev91_pinta_trozos:		; 0xC99A = la clase, 0xC99B = las filas (E), 0xC99C = las columnas (D); el sitio (0x6785) y los trozos (0x67C1); desde 0x6751, fila a fila con HL = los trozos y DE = el sitio
	ld (0c99ah),a		;6744   ; la clase
	ld (0c99bh),de		;6747   ; filas y columnas
	call ev91_sitio		;674b   ; el sitio
	call ev91_trozos		;674e   ; los trozos
L_6751:
	call ev91_fila		;6751   ; una fila
	call ev91_baja_fila		;6754   ; a la siguiente
	push hl			;6757   ; se guarda
	ld hl,0c99bh		;6758   ; las filas
	dec (hl)			;675b   ; - 1
	pop hl			;675c   ; HL
	jr nz,L_6751		;675d   ; quedan: otra
	ret			;675f   ; vuelve
ev91_fila:		; Una fila de 0xC99C trozos (0x67ED), 8 a la derecha cada uno
	ld a,(0c99ch)		;6760   ; las columnas
	ld b,a			;6763   ; B
L_6764:
	push bc			;6764   ; se guardan
	push de			;6765
	push hl			;6766
	ld a,(hl)			;6767   ; el trozo
	call ev91_trozo		;6768   ; se pinta
	pop hl			;676b   ; HL
	inc hl			;676c   ; siguiente
	pop de			;676d   ; DE
	ld a,d			;676e   ; x...
	add a,008h		;676f   ; ...+ 8
	ld d,a			;6771   ; D
	pop bc			;6772   ; BC
	djnz L_6764		;6773   ; otro
	ret			;6775   ; vuelve
ev91_baja_fila:		; x - columnas x 8, y + 8
	ld a,(0c99ch)		;6776   ; las columnas
	add a,a			;6779   ; x 8
	add a,a			;677a
	add a,a			;677b
	neg		;677c   ; a restar
	add a,d			;677e   ; + x
	ld d,a			;677f   ; D
	ld a,e			;6780   ; y...
	add a,008h		;6781   ; ...+ 8
	ld e,a			;6783   ; E
	ret			;6784   ; vuelve
ev91_sitio:		; DE = el sitio: clase 0 de 0x679B por el agujero C, clase 1 de 0x67AD, clase 2 (0xB0, 0x78)
	ld a,(0c99ah)		;6785   ; la clase
	ld hl,0679bh		;6788   ; los agujeros
	or a			;678b   ; 0?
	jr z,L_6798		;678c   ; si
	ld hl,067adh		;678e   ; los del martillo
	dec a			;6791   ; 1?
	jr z,L_6798		;6792   ; si
	ld de,0b078h		;6794   ; (0xB0, 0x78)
	ret			;6797   ; vuelve
L_6798:
	ld a,c			;6798   ; el agujero
	call 00a28h		;6799   ; -> motor palabra_a_de | DE = su sitio
	ret			;679c   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev91_sitios: Los sitios (y, x) de los 9 agujeros (0x679D, desde 0x679B
;   + 2) y del martillo en cada uno (0x67AF, desde 0x67AD + 2)
;   0x679d..0x67c1  (36 bytes)
DATA_ev91_sitios:
	defb 070h,030h,070h,058h,070h,080h,048h,030h,048h,058h,048h,080h,020h,030h,020h,058h	; 679d  p0pXp.H0HXH. 0 X
	defb 020h,080h,060h,038h,060h,060h,060h,088h,038h,038h,038h,060h,038h,088h,010h,038h	; 67ad   .`8```.888`8..8
	defb 010h,060h,010h,088h	; 67bd

; ======================================================================
; CODIGO 0x67c1..0x6834  (115 bytes)
; ======================================================================


ev91_trozos:		; HL = los trozos del dibujo B: clase 0 en 0x68A4 + 12 x B, clase 1 en 0x6940 + 6 x B, clase 2 en 0x695E + 4 x B
	ld a,(0c99ah)		;67c1   ; la clase
	or a			;67c4   ; 0?
	jr z,L_67E0		;67c5   ; si
	dec a			;67c7   ; 1?
	jr z,L_67D4		;67c8   ; si
	ld a,b			;67ca   ; el letrero
	add a,a			;67cb   ; x 4
	add a,a			;67cc   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,0695eh		;67cd   ; los letreros
	call 009f5h		;67d0   ; -> motor suma_a_hl_m | el suyo
	ret			;67d3   ; vuelve
L_67D4:
	ld a,b			;67d4   ; el dibujo
	add a,a			;67d5   ; x 2
	ld b,a			;67d6
	add a,a			;67d7   ; x 4...
	add a,b			;67d8   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,06940h		;67d9   ; los del martillo
	call 009f5h		;67dc   ; -> motor suma_a_hl_m | el suyo
	ret			;67df   ; vuelve
L_67E0:
	ld a,b			;67e0   ; el dibujo
	add a,a			;67e1   ; x 4
	add a,a			;67e2
	ld b,a			;67e3   ; B
	add a,a			;67e4   ; x 8...
	add a,b			;67e5   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,068a4h		;67e6   ; los de las figuras
	call 009f5h		;67e9   ; -> motor suma_a_hl_m | el suyo
	ret			;67ec   ; vuelve
ev91_trozo:		; El trozo A: HMMM de 8 x 8 de la pagina 2 (0x67FE) a DE en la que se ve
	call ev91_trozo_sitio		;67ed   ; de donde
	ld bc,00808h		;67f0   ; BC = ancho x alto (copia_hmmm)
	ld a,(0c028h)		;67f3   ; la que se ve
	rlca			;67f6   ; x 4...
	rlca			;67f7   ; ...destino
	or 002h		;67f8   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 00f0ch		;67fa   ; -> motor copia_hmmm_nucleo | HMMM
	ret			;67fd   ; vuelve
ev91_trozo_sitio:		; HL = (x, y) del trozo A: x = (A & 0x1F) x 8, y = la base + (A >> 5) x 8; la base esta escrita en 0x680B (0x80 o 0xC0)
	ld l,a			;67fe   ; se guarda
	and 01fh		;67ff   ; la columna
	add a,a			;6801   ; x 8
	add a,a			;6802
	add a,a			;6803
	ld h,a			;6804   ; x
	ld a,l			;6805   ; A
	and 0e0h		;6806   ; la fila
	rrca			;6808   ; x 8
	rrca			;6809
	add a,080h		;680a   ; + la base (escrita)
	ld l,a			;680c   ; y
	ret			;680d   ; vuelve
ev91_base_80:		; La base de los trozos a 0x80 (se escribe en 0x680B)
	ld a,080h		;680e   ; 0x80
	ld (0680bh),a		;6810   ; en 0x680B
	ret			;6813   ; vuelve
ev91_base_c0:		; La base de los trozos a 0xC0
	ld a,0c0h		;6814   ; 0xC0
	ld (0680bh),a		;6816   ; en 0x680B
	ret			;6819   ; vuelve
ev91_borra_arriba:		; Cuatro espacios (0x6834) en (0xB4, 0x3B)
	ld hl,06834h		;681a   ; los espacios
	ld de,0b43bh		;681d   ; (0xB4, 0x3B)
	ld bc,00f0fh		;6820   ; colores
	call 0380ah		;6823   ; -> motor L_380A | se escribe
	ret			;6826   ; vuelve
ev91_borra_abajo:		; Cuatro espacios en (0xB4, 0x4F)
	ld hl,06834h		;6827   ; los espacios
	ld de,0b44fh		;682a   ; (0xB4, 0x4F)
	ld bc,00f0fh		;682d   ; colores
	call 0380ah		;6830   ; -> motor L_380A | se escribe
	ret			;6833   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev91_espacios: Cuatro espacios y el final
;   0x6834..0x6839  (5 bytes)
DATA_ev91_espacios:
	defb 0feh,0feh,0feh,0feh,0ffh	; 6834

; ======================================================================
; CODIGO 0x6839..0x68a4  (107 bytes)
; ======================================================================


ev91_cuenta_arriba:		; La cuenta (0x209D) arriba y el 0 detras (0x684E)
	call ev91_var_arriba		;6839   ; la cuenta
	call ev91_cero_arriba		;683c   ; el 0
	ret			;683f   ; vuelve
ev91_objetivo_arriba:		; El objetivo (0x209E) arriba y el 0 detras
	call L_686B		;6840   ; el objetivo
	call ev91_cero_arriba		;6843   ; el 0
	ret			;6846   ; vuelve
ev91_cuenta_abajo:		; La cuenta abajo y el 0 detras (0x685A)
	call ev91_cuenta_pinta		;6847   ; la cuenta
	call ev91_cero_abajo		;684a   ; el 0
	ret			;684d   ; vuelve
ev91_cero_arriba:		; Las cifras de 0 en (0xC4, 0x3B)
	ld l,000h		;684e   ; 0
	ld de,0c43bh		;6850   ; (0xC4, 0x3B)
	ld bc,0040fh		;6853   ; colores
	call 038a6h		;6856   ; -> motor L_38A6 | se escriben
	ret			;6859   ; vuelve
ev91_cero_abajo:		; Las cifras de 0 en (0xC4, 0x4F)
	ld l,000h		;685a   ; 0
	ld de,0c44fh		;685c   ; (0xC4, 0x4F)
	ld bc,0050fh		;685f   ; colores
	call 038a6h		;6862   ; -> motor L_38A6 | se escriben
	ret			;6865   ; vuelve
ev91_var_arriba:		; La variable 0x209D (o 0x209E desde 0x686B) en decimal en (0xB4, 0x3B)
	ld de,0209dh		;6866   ; la cuenta
	jr L_686E		;6869   ; y sigue
L_686B:
	ld de,0209eh		;686b   ; el objetivo
L_686E:
	call 018c4h		;686e   ; -> motor lee_variable | se lee
	call 00b65h		;6871   ; -> motor a_bcd | en decimal
	ld l,e			;6874   ; L
	ld de,0b43bh		;6875   ; (0xB4, 0x3B)
	ld bc,0040fh		;6878   ; colores
	call 038a6h		;687b   ; -> motor L_38A6 | se escriben
	ret			;687e   ; vuelve
ev91_cuenta_pinta:		; La cuenta (0x209D) en decimal en (0xB4, 0x4F)
	ld de,0209dh		;687f   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6882   ; -> motor lee_variable | se lee
	call 00b65h		;6885   ; -> motor a_bcd | en decimal
	ld l,e			;6888   ; L
	ld de,0b44fh		;6889   ; (0xB4, 0x4F)
	ld bc,0050fh		;688c   ; colores
	call 038a6h		;688f   ; -> motor L_38A6 | se escriben
	ret			;6892   ; vuelve
ev91_reloj_pinta:		; Los segundos (0xC98C) en decimal en (0xB6, 0x64)
	ld a,(0c98ch)		;6893   ; los segundos
	call 00b65h		;6896   ; -> motor a_bcd | en decimal
	ld l,e			;6899   ; L
	ld de,0b664h		;689a   ; (0xB6, 0x64)
	ld bc,0030fh		;689d   ; colores
	call 038a6h		;68a0   ; -> motor L_38A6 | se escriben
	ret			;68a3   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev91_dibujos: Los trozos de 8 x 8 (columna + 32 x fila) de cada
;   dibujo: 0x68A4 las figuras (13 de 4 x 3), 0x6940 el martillo (5 de 3 x 2),
;   0x695E los letreros (4 de 4 x 1), 0x696E la pantalla (16 x 18), 0x6A8E su
;   lado derecho (6 x 18); detras, ceros
;   0x68a4..0x7000  (1884 bytes)
DATA_ev91_dibujos:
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
