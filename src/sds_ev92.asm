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



; ----------------------------------------------------------------------
; =====  Acontecimiento 0x92: la tienda: curar, comprar drogas, balas y objetos con el dinero (0xCE8D); hasta tres menus segun la variable 0x2039  =====
; ----------------------------------------------------------------------
ev92_entra:		; Va a 0x6003
	jp ev92_tienda		;6000
ev92_tienda:		; Borra 0xC800-0xC8FF, 0x32AA, los menus que hay (0x640A), la ventana y el texto de abajo; luego el menu (0x6019)
	ei			;6003
L_6004:
	call ev92_borra_c800		;6004   ; 0xC800-0xC8FF a 0
	call 032aah		;6007   ; -> motor L_32AA | 0x32AA
	call ev92_menus_hay		;600a   ; los menus
	ld a,(0c028h)		;600d   ; la pagina que se ve
	ld (0c160h),a		;6010   ; la de las cifras
	call 01d17h		;6013   ; -> motor L_1D17 | la ventana
	call ev92_texto_abajo		;6016   ; el texto de abajo
ev92_menu:		; El saludo (0x6443), el dinero y el menu que toca (0x6340, 0x6682); salta por la tabla 0x6059 con el menu x 5 + lo elegido (12 o mas: el 11)
	call 01d17h		;6019   ; -> motor L_1D17 | la ventana
	ld de,06443h		;601c   ; el saludo
	call 01ab4h		;601f   ; -> motor L_1AB4 | se escribe
	call ev92_dinero		;6022   ; el dinero
	call ev92_menu_que_toca		;6025   ; el menu que toca
	ld a,002h		;6028   ; 2
	ld (0c0d2h),a		;602a   ; 0xC0D2
	ld (0c0cdh),a		;602d   ; 0xC0CD
	call ev92_menu_elige		;6030   ; se elige
	xor a			;6033   ; 0
	ld (0c0d2h),a		;6034   ; 0xC0D2
	ld (0c0cdh),a		;6037   ; 0xC0CD
	call 01d17h		;603a   ; -> motor L_1D17 | la ventana
	ld hl,06059h		;603d
	ld a,(0c8a3h)		;6040   ; el menu
	ld b,a			;6043   ; B
	add a,a			;6044   ; x 4...
	add a,a			;6045
	add a,b			;6046   ; ...+ 1: x 5
	ld b,a			;6047   ; B
	ld a,(0c800h)		;6048   ; lo elegido
	add a,b			;604b   ; + B
	cp 00dh		;604c   ; 13?
	jr c,L_6052		;604e   ; menos
	ld a,00bh		;6050   ; el 11
L_6052:
	ld hl,06059h		;6052   ; la tabla
	call 00a00h		;6055   ; -> motor salta_tabla_hl | se salta
	ret			;6058   ; vuelve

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


ev92_curar:		; CURAR: lo que falta de vida (la mitad con la variable 0x1125) a la variable 0x209C; la pregunta (0x64D5, 0x20F1); si y con dinero: se paga, 0x20DD y la vida hasta el maximo (0x26EB)
	call 034c4h		;6073   ; -> motor vida_maxima | la vida maxima
	ld b,a			;6076   ; B
	ld a,(0ce81h)		;6077   ; la vida
	cp b			;607a   ; llena?
	jr z,L_60D7		;607b   ; si: no hace falta
	sub b			;607d   ; - el maximo
	neg		;607e   ; lo que falta
	jr z,L_60D7		;6080   ; 0: no hace falta
	ld b,a			;6082   ; B
	ld de,01125h		;6083   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6086   ; -> motor lee_variable | se lee
	or a			;6089   ; 0?
	jr z,L_608E		;608a   ; si
	srl b		;608c   ; la mitad
L_608E:
	ld a,b			;608e   ; A = el valor (pon_variable)
	ld de,0209ch		;608f   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;6092   ; -> motor pon_variable | se pone
	ld de,064d5h		;6095   ; la pregunta
	call 01ab4h		;6098   ; -> motor L_1AB4 | se escribe
	call 020f1h		;609b   ; -> motor L_20F1 | si o no
	ld de,0177eh		;609e   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;60a1   ; -> motor lee_variable | se lee
	or a			;60a4   ; no?
	jp z,ev92_menu		;60a5   ; si: al menu
	ld de,0209ch		;60a8   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;60ab   ; -> motor lee_variable | se lee
	ld e,a			;60ae   ; E
	ld d,000h		;60af   ; D = 0
	ld hl,(0ce8dh)		;60b1   ; el dinero
	call ev92_compara		;60b4   ; contra el precio
	jp c,L_60DE		;60b7   ; no llega
	ld (0c813h),de		;60ba   ; el precio
	ld hl,(0c813h)		;60be   ; HL
	call ev92_cobra		;60c1   ; se paga
	call 020ddh		;60c4   ; -> motor L_20DD | el texto 0x20E9
	xor a			;60c7   ; 0
	call 026ebh		;60c8   ; -> motor barra_vida_tope | la vida hasta el maximo
	call ev92_texto_abajo		;60cb   ; el texto de abajo
	ld a,(0c028h)		;60ce   ; la que se ve
	ld (0c160h),a		;60d1   ; la de las cifras
	jp ev92_menu		;60d4   ; al menu
L_60D7:
	ld a,092h		;60d7   ; el sonido 0x92
	call 00257h		;60d9   ; -> motor L_0257 | se pide
	jr $+10		;60dc   ; a 0x60E6
L_60DE:
	call ev92_sin_dinero		;60de   ; sin dinero
	jr $+5		;60e1   ; a 0x60E6

; ----------------------------------------------------------------------
; DATOS ev92_sin_trazar_60E3: 3 bytes de codigo que el trazado no alcanza (los
;   dos jr de antes lo saltan): call 0x62DA
;   0x60e3..0x60e6  (3 bytes)
DATA_ev92_sin_trazar_60E3:
	defb 0cdh,0dah,062h	; 60e3

; ======================================================================
; CODIGO 0x60e6..0x61c9  (227 bytes)
; ======================================================================


L_60E6:
	jp ev92_menu		;60e6   ; al menu
ev92_drogas:		; Las drogas (0x6752); la ventana, el texto de abajo y al menu
	call ev92_lista_drogas		;60e9   ; la lista
	call 01d17h		;60ec   ; -> motor L_1D17 | la ventana
	call ev92_texto_abajo		;60ef   ; el texto de abajo
	jp ev92_menu		;60f2   ; al menu
ev92_balas:		; Las balas (0x6A2C), la pantalla de antes y al menu
	call ev92_balas_pantalla		;60f5   ; las balas
	call ev92_restaura		;60f8   ; la pantalla de antes
	jp ev92_menu		;60fb   ; al menu
ev92_menu2_1:		; La variable 0x11F9 = 1 y el texto 0x6523
	ld a,001h		;60fe   ; A = el valor (pon_variable)
	ld de,011f9h		;6100   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;6103   ; -> motor pon_variable | se pone
	ld de,06523h		;6106   ; el texto
	call 01ab4h		;6109   ; -> motor L_1AB4 | se escribe
	jp ev92_menu		;610c   ; al menu
ev92_objeto_1a:		; Con la variable 0x1106, el objeto 0x1A por 300 (0x627F) y la bandera 0x141A; sin ella, el texto 0x65F3
	ld de,01106h		;610f   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6112   ; -> motor lee_variable | se lee
	or a			;6115   ; 0?
	jr z,L_6137		;6116   ; si: el texto
	ld a,01ah		;6118   ; el objeto 0x1A
	ld (0c0c9h),a		;611a   ; 0xC0C9
	call ev92_figura		;611d   ; su figura
	call ev92_ficha		;6120   ; su ficha
	ld hl,0012ch		;6123   ; 300
	call ev92_compra		;6126   ; se compra
	jp c,ev92_menu		;6129   ; no: al menu
	ld a,001h		;612c   ; A = el valor (pon_variable)
	ld de,0141ah		;612e   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;6131   ; -> motor pon_variable | se pone
	jp ev92_menu		;6134   ; al menu
L_6137:
	ld de,065f3h		;6137   ; el texto
	call 01ab4h		;613a   ; -> motor L_1AB4 | se escribe
	jp ev92_menu		;613d   ; al menu
ev92_objeto_1c:		; El objeto 0x1C por 70 y la bandera 0x141C
	ld a,01ch		;6140   ; el objeto 0x1C
	ld (0c0c9h),a		;6142   ; 0xC0C9
	call ev92_figura		;6145   ; su figura
	call ev92_ficha		;6148   ; su ficha
	ld hl,00046h		;614b   ; 70
	call ev92_compra		;614e   ; se compra
	jp c,ev92_menu		;6151   ; no: al menu
	ld a,001h		;6154   ; A = el valor (pon_variable)
	ld de,0141ch		;6156   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;6159   ; -> motor pon_variable | se pone
	jp ev92_menu		;615c   ; al menu
ev92_opcion_15:		; La opcion 0x15 por 30: con la variable 0x1043, el texto 0x6575; sin dinero, 0x6501; si no la tiene, en una ranura libre de 0xC155 (0x61A0); si la tiene (estado 1), una mas
	ld a,015h		;615f   ; la opcion 0x15
	ld (0c0c9h),a		;6161   ; 0xC0C9
	ld de,01043h		;6164   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6167   ; -> motor lee_variable | se lee
	or a			;616a   ; 0?
	jr nz,L_61BB		;616b   ; no: el texto
	call ev92_hay_30		;616d   ; hay 30?
	ld a,(0c0c9h)		;6170   ; el objeto
	call 03531h		;6173   ; -> motor entrada_c3a0 | su entrada
	ld a,(hl)			;6176   ; el estado
	or a			;6177   ; 0?
	jr z,L_617F		;6178   ; si: nueva
	dec a			;617a   ; 1?
	jr z,L_619B		;617b   ; si: una mas
	jr L_61C0		;617d   ; si no: el texto
L_617F:
	call ev92_ranura_libre		;617f   ; ranura libre?
	jr c,L_61C0		;6182   ; no: el texto
	call ev92_compra_30		;6184   ; se compra
	jr c,L_6198		;6187   ; no: al menu
	ld a,(0c0c9h)		;6189   ; el objeto
	call 03531h		;618c   ; -> motor entrada_c3a0 | su entrada
	ld (hl),001h		;618f   ; puesta
	call ev92_ranura_libre		;6191   ; la ranura
	ld a,(0c0c9h)		;6194   ; el objeto
	ld (hl),a			;6197   ; a la ranura
L_6198:
	jp ev92_menu		;6198   ; al menu
L_619B:
	call ev92_compra_30		;619b   ; se compra
	jr L_6198		;619e   ; al menu
ev92_ranura_libre:		; HL = la primera ranura de opciones (0xC155-0xC157) a 0xFF; acarreo si no hay
	ld hl,0c154h		;61a0   ; las ranuras - 1
	ld b,003h		;61a3   ; 3
L_61A5:
	inc hl			;61a5   ; la siguiente
	ld a,0ffh		;61a6   ; 0xFF
	cp (hl)			;61a8   ; libre?
	ret z			;61a9   ; si: vuelve
	djnz L_61A5		;61aa   ; otra
	scf			;61ac   ; acarreo
	ret			;61ad   ; vuelve
ev92_hay_30:		; Si el dinero es menor que 30, sale (quita la vuelta) al texto 0x6501
	ld hl,(0ce8dh)		;61ae   ; el dinero
	ld de,0001eh		;61b1   ; 30
	call ev92_compara		;61b4   ; comparados
	ret nc			;61b7   ; hay: vuelve
	pop hl			;61b8   ; fuera la vuelta
	jr L_61C0		;61b9   ; el texto
L_61BB:
	ld de,06575h		;61bb   ; el texto 0x6575
	jr L_61C3		;61be   ; y sigue
L_61C0:
	ld de,06501h		;61c0   ; el texto 0x6501
L_61C3:
	call 01ab4h		;61c3   ; -> motor L_1AB4 | se escribe
	jp ev92_menu		;61c6   ; al menu

; ----------------------------------------------------------------------
; DATOS ev92_texto_61c9: Ordenes del texto que pone 0x61CF
;   0x61c9..0x61cf  (6 bytes)
DATA_ev92_texto_61c9:
	defb 0ffh,003h,0ffh,009h,0ffh,000h	; 61c9

; ======================================================================
; CODIGO 0x61cf..0x6277  (168 bytes)
; ======================================================================


ev92_compra_30:		; Comprar por 30 el objeto 0xC0C9: figura, ficha, el precio a las variables 0x20A1/0x20A2, la pregunta (0x65BB); con si y sin pasar el maximo (0x3549), se paga y una mas; acarreo si no
	call ev92_figura		;61cf   ; su figura
	call ev92_ficha		;61d2   ; su ficha
	ld de,061c9h		;61d5   ; el texto
	call 01ab4h		;61d8   ; -> motor L_1AB4 | se escribe
	ld hl,0001eh		;61db   ; 30
	ld (0c813h),hl		;61de   ; el precio
	ld a,(0c813h)		;61e1   ; A = el valor (pon_variable)
	ld de,020a1h		;61e4   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;61e7   ; -> motor pon_variable | se pone
	ld a,(0c814h)		;61ea   ; A = el valor (pon_variable)
	inc de			;61ed   ; 0x20A2
	call 018e1h		;61ee   ; -> motor pon_variable | se pone
	ld de,065bbh		;61f1   ; la pregunta
	call 01ab4h		;61f4   ; -> motor L_1AB4 | se escribe
	call 020f1h		;61f7   ; -> motor L_20F1 | si o no
	ld de,0177eh		;61fa   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;61fd   ; -> motor lee_variable | se lee
	or a			;6200   ; 0?
	jr z,L_622D		;6201   ; no: acarreo
	ld a,(0c0c9h)		;6203   ; el objeto
	call 03531h		;6206   ; -> motor entrada_c3a0 | su entrada
	inc hl			;6209   ; +1
	ld e,(hl)			;620a   ; la cuenta...
	inc hl			;620b
	ld d,(hl)			;620c
	inc de			;620d   ; ...+ 1
	ld a,(0c0c9h)		;620e   ; el objeto
	call 03549h		;6211   ; -> motor L_3549 | su maximo
	call ev92_compara		;6214   ; contra la cuenta
	jp c,ev92_lleno		;6217   ; pasa: lleno
	ld hl,(0c813h)		;621a   ; el precio
	call ev92_cobra		;621d   ; se paga
	ld a,(0c0c9h)		;6220   ; el objeto
	call 03531h		;6223   ; -> motor entrada_c3a0 | su entrada
	inc hl			;6226   ; +1
	inc (hl)			;6227   ; una mas
	call ev92_texto_abajo		;6228   ; el texto de abajo
	or a			;622b   ; sin acarreo
	ret			;622c   ; vuelve
L_622D:
	call ev92_texto_abajo		;622d   ; el texto de abajo
	scf			;6230   ; acarreo
	ret			;6231   ; vuelve
ev92_otro_menu_3:		; 0xC800 = 3 y, desde 0x6237, con 0xC8A0 se cambia de menu (0xC8A2); sin el, el texto 0x6456
	ld a,003h		;6232   ; 3
	ld (0c800h),a		;6234   ; lo elegido
L_6237:
	ld a,(0c8a0h)		;6237   ; 0xC8A0
	or a			;623a   ; 0?
	jp z,L_6249		;623b   ; si: el texto
	ld a,(0c8a2h)		;623e   ; 0xC8A2
	xor 001h		;6241   ; cambia
	ld (0c8a2h),a		;6243   ; guardado
	jp ev92_menu		;6246   ; al menu
L_6249:
	ld de,06456h		;6249   ; el texto
	call 01ab4h		;624c   ; -> motor L_1AB4 | se escribe
	jp ev92_menu		;624f   ; al menu
ev92_sale:		; Con la variable 0x1043, el texto 0x6277; si no, 0x20DD; el dinero a las variables 0x208D y 0x208E
	ld de,01043h		;6252   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6255   ; -> motor lee_variable | se lee
	or a			;6258   ; 0?
	jr z,L_6263		;6259   ; si
	ld de,06277h		;625b   ; el texto
	call 01ab4h		;625e   ; -> motor L_1AB4 | se escribe
	jr L_6266		;6261   ; y sigue
L_6263:
	call 020ddh		;6263   ; -> motor L_20DD | el texto 0x20E9
L_6266:
	ld bc,0ce8dh		;6266   ; el dinero
	ld de,0208dh		;6269   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	ld a,(bc)			;626c   ; A = el valor (pon_variable)
	call 018e1h		;626d   ; -> motor pon_variable | se pone
	inc bc			;6270   ; el alto
	inc de			;6271   ; 0x208E
	ld a,(bc)			;6272   ; A = el valor (pon_variable)
	call 018e1h		;6273   ; -> motor pon_variable | se pone
	ret			;6276   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev92_texto_6277: Ordenes del texto de salir con la variable 0x1043
;   0x6277..0x627f  (8 bytes)
DATA_ev92_texto_6277:
	defb 0ffh,00ch,0ffh,009h,0ffh,00fh,0ffh,000h	; 6277  ........

; ======================================================================
; CODIGO 0x627f..0x6333  (180 bytes)
; ======================================================================


ev92_compra:		; Comprar el objeto 0xC0C9 por HL: el precio a las variables 0x20A1/0x20A2, la pregunta; con si, 0x6DA5: sin dinero (0x62C9), lleno (0x62DA) o se paga, estado 1 y una mas; acarreo si no se compra
	ld (0c813h),hl		;627f   ; el precio
	ld a,(0c813h)		;6282   ; A = el valor (pon_variable)
	ld de,020a1h		;6285   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;6288   ; -> motor pon_variable | se pone
	ld a,(0c814h)		;628b   ; A = el valor (pon_variable)
	inc de			;628e   ; 0x20A2
	call 018e1h		;628f   ; -> motor pon_variable | se pone
	ld de,065bbh		;6292   ; la pregunta
	call 01ab4h		;6295   ; -> motor L_1AB4 | se escribe
	call 020f1h		;6298   ; -> motor L_20F1 | si o no
	ld de,0177eh		;629b   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;629e   ; -> motor lee_variable | se lee
	or a			;62a1   ; 0?
	jr z,L_62F4		;62a2   ; no: acarreo
	ld de,(0c813h)		;62a4   ; el precio
	call ev92_se_puede		;62a8   ; se puede?
	ld a,(0c810h)		;62ab   ; 0xC810
	dec a			;62ae   ; 1?
	jr z,ev92_sin_dinero		;62af   ; sin dinero
	dec a			;62b1   ; 2?
	jr z,ev92_lleno		;62b2   ; lleno
	ld hl,(0c813h)		;62b4   ; el precio
	call ev92_cobra		;62b7   ; se paga
	ld a,(0c0c9h)		;62ba   ; el objeto
	call 03531h		;62bd   ; -> motor entrada_c3a0 | su entrada
	ld (hl),001h		;62c0   ; lo tiene
	inc hl			;62c2   ; +1
	inc (hl)			;62c3   ; una mas
	call ev92_texto_abajo		;62c4   ; el texto de abajo
	or a			;62c7   ; sin acarreo
	ret			;62c8   ; vuelve
ev92_sin_dinero:		; El texto de no llegar: 0x663E, o 0x65D6 con la variable 0x1043
	ld de,01043h		;62c9   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;62cc   ; -> motor lee_variable | se lee
	or a			;62cf   ; 0?
	ld de,0663eh		;62d0   ; 0x663E
	jr z,L_62E7		;62d3   ; si
	ld de,065d6h		;62d5   ; 0x65D6
	jr L_62E7		;62d8   ; y sigue
ev92_lleno:		; El texto de no caber: 0x6654, o 0x662B en las pruebas (0x19 o mas); la ventana, el sonido 0x92 y el texto; acarreo
	ld de,06654h		;62da   ; 0x6654
	ld a,(0c0c9h)		;62dd   ; el objeto
	cp 019h		;62e0   ; una prueba?
	jr c,L_62E7		;62e2   ; no
	ld de,0662bh		;62e4   ; 0x662B
L_62E7:
	push de			;62e7   ; se guarda
	call 01d17h		;62e8   ; -> motor L_1D17 | la ventana
	ld a,092h		;62eb   ; el sonido 0x92
	call 00257h		;62ed   ; -> motor L_0257 | se pide
	pop de			;62f0   ; el texto
	call 01ab4h		;62f1   ; -> motor L_1AB4 | se escribe
L_62F4:
	call ev92_texto_abajo		;62f4   ; el texto de abajo
	scf			;62f7   ; acarreo
	ret			;62f8   ; vuelve
ev92_texto_abajo:		; El texto 0x6D8A
	ld de,06d8ah		;62f9   ; el texto
	call 01ab4h		;62fc   ; -> motor L_1AB4 | se escribe
	ret			;62ff   ; vuelve
ev92_figura:		; El texto 0x6333 y la figura del objeto 0xC0C9 (16 x 16) en (0x11, 0xB3) con su marco de color 5
	ld de,06333h		;6300   ; el texto
	call 01ab4h		;6303   ; -> motor L_1AB4 | se escribe
	ld a,(0c0c9h)		;6306   ; el objeto
	call 0353bh		;6309   ; -> motor L_353B | de donde
	ld de,011b3h		;630c   ; (0x11, 0xB3)
	ld bc,01010h		;630f   ; 16 x 16
	ld a,(0c028h)		;6312   ; la que se ve
	add a,a			;6315   ; x 16
	add a,a			;6316
	add a,a			;6317
	add a,a			;6318
	and 030h		;6319   ; bits 4-5
	or 0c8h		;631b   ; A = paginas y operacion logica (copia_lmmm)
	push de			;631d   ; se guardan
	push bc			;631e
	call 00f92h		;631f   ; -> motor copia_lmmm_nucleo | se copia
	pop de			;6322   ; el tamano
	pop hl			;6323   ; el sitio
	inc d			;6324   ; + 2...
	inc d			;6325
	inc e			;6326   ; ...de tamano
	inc e			;6327
	dec l			;6328   ; - 1...
	dec h			;6329   ; ...de sitio
	ld c,005h		;632a   ; C = color (marco)
	ld a,(0c028h)		;632c   ; A = la pagina (marco)
	call 00ea2h		;632f   ; -> motor marco_nucleo | el marco
	ret			;6332   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev92_texto_6333: Ordenes del texto de la figura
;   0x6333..0x6339  (6 bytes)
DATA_ev92_texto_6333:
	defb 0ffh,00ah,001h,003h,0ffh,000h	; 6333

; ======================================================================
; CODIGO 0x6339..0x637a  (65 bytes)
; ======================================================================


ev92_ficha:		; La ficha del objeto 0xC0C9 (0x6D77)
	ld a,(0c0c9h)		;6339   ; el objeto
	call ev92_ficha_de		;633c   ; la ficha
	ret			;633f   ; vuelve
ev92_menu_que_toca:		; 0xC8A3 = el menu: 0; 1 con 0xC8A0 y 0xC8A2; 2 si ademas 0xC8A1 (y lo elegido a 0); DE, BC y HL de su entrada de 0x637A
	xor a			;6340   ; 0
	ld (0c8a3h),a		;6341   ; el menu 0
	ld a,(0c8a0h)		;6344   ; 0xC8A0
	or a			;6347   ; 0?
	jr z,L_6364		;6348   ; si
	ld a,(0c8a2h)		;634a   ; 0xC8A2
	or a			;634d   ; 0?
	jr z,L_6364		;634e   ; si
	ld a,001h		;6350   ; 1
	ld (0c8a3h),a		;6352   ; el menu 1
	ld a,(0c8a1h)		;6355   ; 0xC8A1
	or a			;6358   ; 0?
	jr z,L_6364		;6359   ; si
	ld a,002h		;635b   ; 2
	ld (0c8a3h),a		;635d   ; el menu 2
	xor a			;6360   ; 0
	ld (0c800h),a		;6361   ; lo elegido
L_6364:
	ld a,(0c8a3h)		;6364   ; A = la entrada (palabra_de_tabla)
	ld hl,0637ah		;6367   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;636a   ; -> motor palabra_de_tabla_m | HL = el suyo
	ld e,(hl)			;636d   ; el sitio
	inc hl			;636e
	ld d,(hl)			;636f
	inc hl			;6370
	ld c,(hl)			;6371   ; cuantos y ancho
	inc hl			;6372
	ld b,(hl)			;6373
	inc hl			;6374
	ld a,(hl)			;6375   ; los textos
	inc hl			;6376
	ld h,(hl)			;6377
	ld l,a			;6378
	ret			;6379   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev92_menus: Los 3 menus: palabras 0x6380, 0x6386, 0x638C con 6 bytes
;   (sitio, cuantos x ancho, la tabla de textos) y detras las tablas y los
;   textos de las opciones
;   0x637a..0x640a  (144 bytes)
DATA_ev92_menus:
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


ev92_menus_hay:		; La variable 0x2039 escoge en 0x641F: 0xC8A0 (el byte bajo) y 0xC8A1 (el alto)
	ld de,02039h		;640a   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;640d   ; -> motor lee_variable | se lee
	ld hl,0641fh		;6410   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6413   ; -> motor palabra_de_tabla_m | su palabra
	ld a,l			;6416   ; el bajo
	ld (0c8a0h),a		;6417   ; 0xC8A0
	ld a,h			;641a   ; el alto
	ld (0c8a1h),a		;641b   ; 0xC8A1
	ret			;641e   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev92_menus_tabla: 5 palabras (por el valor de 0x2039): bajo 0xC8A0,
;   alto 0xC8A1
;   0x641f..0x6429  (10 bytes)
DATA_ev92_menus_tabla:
	defb 001h,000h,000h,000h,000h,000h,001h,001h,001h,001h	; 641f  ..........

; ======================================================================
; CODIGO 0x6429..0x6443  (26 bytes)
; ======================================================================


ev92_restaura:		; HMMM de 240 x 144 en (8, 8) de la otra pagina a la que se ve
	ld a,(0c028h)		;6429   ; la que se ve
	and 001h		;642c   ; 0 o 1
	push af			;642e   ; se guarda
	xor 001h		;642f   ; la otra
	ld b,a			;6431   ; B: fuente
	pop af			;6432   ; la que se ve
	add a,a			;6433   ; x 4...
	add a,a			;6434   ; ...destino
	or b			;6435   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	ld hl,00808h		;6436   ; HL = desde (x, y) (copia_hmmm)
	ld de,00808h		;6439   ; DE = a (x, y) (copia_hmmm)
	ld bc,0f090h		;643c   ; BC = ancho x alto (copia_hmmm)
	call 00f0ch		;643f   ; -> motor copia_hmmm_nucleo | HMMM
	ret			;6442   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev92_textos: Los textos de la tienda (ordenes del texto del motor):
;   0x6443 el saludo, 0x6456, 0x6495, 0x64B6, 0x64D5 curar, 0x6501, 0x6523,
;   0x6575, 0x65BB la pregunta, 0x65D6, 0x65F3, 0x662B, 0x663E, 0x6654, 0x6672
;   0x6443..0x6674  (561 bytes)
DATA_ev92_textos:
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


ev92_borra_c800:		; 0xC800-0xC8FF a 0
	xor a			;6674   ; 0
	ld hl,0c800h		;6675   ; 0xC800
	ld (hl),a			;6678   ; a 0
	ld de,0c801h		;6679   ; DE = HL + 1
	ld bc,000ffh		;667c   ; 255 mas
	ldir		;667f   ; borrado
	ret			;6681   ; vuelve
ev92_menu_elige:		; Un menu: 0xC802 = los textos (HL), 0xC804 = el sitio (DE), 0xC806 = cuantos (B), 0xC807 = el ancho (C); se pinta (0x6698) y se elige (0x66D9)
	ld (0c802h),hl		;6682   ; los textos
	ld (0c804h),de		;6685   ; el sitio
	ld a,b			;6689   ; cuantos
	ld (0c806h),a		;668a   ; 0xC806
	ld a,c			;668d   ; el ancho
	ld (0c807h),a		;668e   ; 0xC807
	call ev92_menu_pinta		;6691   ; se pinta
	call ev92_menu_mandos		;6694   ; se elige
	ret			;6697   ; vuelve
ev92_menu_pinta:		; En la pagina 3 borra (0, 0x50) 256 x 16, copia (0xC8, 0xE0) 40 x 16 a (0xD8, 0x50) y escribe los textos 8 a la derecha cada uno; luego a la pantalla (0x6724)
	ld hl,00050h		;6698   ; HL = el sitio (x, y) (rellena)
	ld bc,00010h		;669b   ; BC = ancho x alto (rellena)
	ld a,022h		;669e   ; A = el byte de color (dos puntos) (rellena)
	ld d,003h		;66a0   ; D = la pagina (rellena)
	call 00ed0h		;66a2   ; -> motor rellena | se rellena
	ld hl,0c8e0h		;66a5   ; HL = desde (x, y) (copia_lmmm)
	ld de,0d850h		;66a8   ; DE = a (x, y) (copia_lmmm)
	ld bc,02810h		;66ab   ; BC = ancho x alto (copia_lmmm)
	ld a,038h		;66ae   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;66b0   ; -> motor copia_lmmm_nucleo | se copia
	ld de,00050h		;66b3   ; (0, 0x50)
	ld a,(0c806h)		;66b6   ; cuantos
	ld b,a			;66b9   ; B
	ld c,a			;66ba   ; C
L_66BB:
	push bc			;66bb   ; se guarda
	ld a,c			;66bc   ; C...
	sub b			;66bd   ; A = la entrada (palabra_de_tabla)
	ld hl,(0c802h)		;66be   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;66c1   ; -> motor palabra_de_tabla_m | HL = el texto
	inc hl			;66c4   ; los 2 bytes...
	inc hl			;66c5   ; ...de sitio, fuera
	ld a,003h		;66c6   ; tipo 3
	ld bc,00f02h		;66c8   ; fuente 0x0F, colores 2
	call 0381dh		;66cb   ; -> motor L_381D | se escribe
	ld a,d			;66ce   ; D...
	add a,008h		;66cf   ; ...+ 8
	ld d,a			;66d1   ; D
	pop bc			;66d2   ; BC
	djnz L_66BB		;66d3   ; otro
	call ev92_menu_a_pantalla		;66d5   ; a la pantalla
	ret			;66d8   ; vuelve
ev92_menu_mandos:		; Izquierda o derecha mueven 0xC800 con vuelta; el disparo elige (sonido 0x65, sin acarreo); GRAPH: el ultimo y acarreo
	call 00b81h		;66d9   ; -> motor lee_mandos_m | los mandos
	ld hl,0c800h		;66dc   ; lo elegido
	ld a,(0c01ah)		;66df   ; lo recien pulsado
	rra			;66e2   ; los bits...
	rra			;66e3
	rra			;66e4   ; ...de las flechas
	jr c,L_66F5		;66e5   ; izquierda
	rra			;66e7   ; derecha?
	jr c,L_6700		;66e8   ; si
	rra			;66ea   ; el disparo?
	jr c,L_6716		;66eb   ; si
	rra			;66ed   ; GRAPH?
	jr c,L_671D		;66ee   ; si
	call 005bdh		;66f0   ; -> motor espera_cuadro_m | un cuadro
	jr ev92_menu_mandos		;66f3   ; otra
L_66F5:
	ld a,(hl)			;66f5   ; el elegido
	or a			;66f6   ; 0?
	jr nz,L_66FD		;66f7   ; no
	ld a,(0c806h)		;66f9   ; cuantos
	ld (hl),a			;66fc   ; a 0xC800
L_66FD:
	dec (hl)			;66fd   ; - 1
	jr L_670C		;66fe   ; y sigue
L_6700:
	ld a,(0c806h)		;6700   ; cuantos...
	dec a			;6703   ; ...- 1
	ld b,a			;6704   ; B
	ld a,(hl)			;6705   ; el elegido
	cp b			;6706   ; menos?
	jr c,L_670B		;6707   ; si
	ld (hl),0ffh		;6709   ; 0xFF
L_670B:
	inc (hl)			;670b   ; + 1
L_670C:
	ld a,064h		;670c   ; el sonido 0x64
	call 00257h		;670e   ; -> motor L_0257 | se pide
	call ev92_menu_a_pantalla		;6711   ; a la pantalla
	jr ev92_menu_mandos		;6714   ; otra
L_6716:
	ld a,065h		;6716   ; el sonido 0x65
	call 00257h		;6718   ; -> motor L_0257 | se pide
	or a			;671b   ; sin acarreo
	ret			;671c   ; vuelve
L_671D:
	ld a,(0c806h)		;671d   ; cuantos...
	dec a			;6720   ; ...- 1
	ld (hl),a			;6721   ; el ultimo
	scf			;6722   ; acarreo
	ret			;6723   ; vuelve
ev92_menu_a_pantalla:		; La franja del menu de la pagina 3 a su sitio (0xC804) en la que se ve; espera al VDP; el elegido otra vez con color 0x0102
	ld a,(0c807h)		;6724   ; el ancho
	ld b,a			;6727   ; B
	ld c,008h		;6728   ; 8 de alto
	ld hl,00050h		;672a   ; (0, 0x50)
	ld de,(0c804h)		;672d   ; DE = a (x, y) (copia_lmmm)
	ld a,(0c028h)		;6731   ; la que se ve
	add a,a			;6734   ; x 16
	add a,a			;6735
	add a,a			;6736
	add a,a			;6737
	and 030h		;6738   ; bits 4-5
	or 0c0h		;673a   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;673c   ; -> motor copia_lmmm_nucleo | se copia
	call 00dc2h		;673f   ; -> motor L_0DC2 | espera al VDP
	ld a,(0c800h)		;6742   ; A = la entrada (palabra_de_tabla)
	ld hl,(0c802h)		;6745   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6748   ; -> motor palabra_de_tabla_m | HL = el suyo
	ld bc,00102h		;674b   ; colores
	call 037d9h		;674e   ; -> motor L_37D9 | se escribe
	ret			;6751   ; vuelve
ev92_lista_drogas:		; La lista 0x676C (las drogas 0x16-0x18) en (0x70, 0x70) (0x6770) y el dinero a las variables 0x208D y 0x208E
	ld hl,0676ch		;6752   ; la lista
	ld de,07070h		;6755   ; (0x70, 0x70)
	call ev92_lista		;6758   ; se compra
	ld bc,0ce8dh		;675b   ; el dinero
	ld de,0208dh		;675e   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	ld a,(bc)			;6761   ; A = el valor (pon_variable)
	call 018e1h		;6762   ; -> motor pon_variable | se pone
	inc bc			;6765   ; el alto
	inc de			;6766   ; 0x208E
	ld a,(bc)			;6767   ; A = el valor (pon_variable)
	call 018e1h		;6768   ; -> motor pon_variable | se pone
	ret			;676b   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev92_drogas: Las drogas que se venden: 0x16, 0x17, 0x18 y el final
;   0x676c..0x6770  (4 bytes)
DATA_ev92_drogas:
	defb 016h,017h,018h,0ffh	; 676c

; ======================================================================
; CODIGO 0x6770..0x67fc  (140 bytes)
; ======================================================================


ev92_lista:		; Una lista de compra: 0xC884 = los objetos (HL), 0xC886 = el sitio de la ventana (DE); 0xC893 = la variable 0x11A0; en la pagina 3 las figuras, END y el marco, copia de respaldo; la ventana, el cursor, el precio y la ficha; izquierda/derecha (4 casillas), el disparo compra o, en END, sale
	ei			;6770   ; interrupciones
	push hl			;6771   ; se guardan
	push de			;6772
	call ev92_borra_c880		;6773   ; 0xC880-0xC89F a 0
	pop de			;6776   ; se recuperan
	pop hl			;6777
	ld (0c884h),hl		;6778   ; los objetos
	ld (0c886h),de		;677b   ; el sitio
	ld a,(0c028h)		;677f   ; la que se ve
	and 001h		;6782   ; 0 o 1
	ld (0c160h),a		;6784   ; la de las cifras
	call 01d17h		;6787   ; -> motor L_1D17 | la ventana
	ld de,011a0h		;678a   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;678d   ; -> motor lee_variable | se lee
	ld (0c893h),a		;6790   ; 0xC893
	ld hl,00050h		;6793   ; HL = el sitio (x, y) (rellena)
	ld bc,07020h		;6796   ; BC = ancho x alto (rellena)
	ld a,022h		;6799   ; A = el byte de color (dos puntos) (rellena)
	ld d,003h		;679b   ; D = la pagina (rellena)
	call 00ed0h		;679d   ; -> motor rellena | se rellena
	call ev92_figuras		;67a0   ; las figuras
	ld hl,067fch		;67a3   ; END
	ld de,05060h		;67a6   ; (0x50, 0x60)
	ld a,003h		;67a9   ; pagina 3
	call 0380fh		;67ab   ; -> motor L_380F | se escribe
	ld de,06d8ah		;67ae   ; el texto de abajo
	call 01ab4h		;67b1   ; -> motor L_1AB4 | se escribe
	ld hl,00050h		;67b4   ; (0, 0x50)
	ld de,07020h		;67b7   ; 112 x 32
	ld c,003h		;67ba   ; C = color (marco)
	ld a,003h		;67bc   ; A = la pagina (marco)
	call 00ea2h		;67be   ; -> motor marco_nucleo | el marco
	ld hl,00050h		;67c1   ; HL = desde (x, y) (copia_hmmm)
	ld de,07050h		;67c4   ; DE = a (x, y) (copia_hmmm)
	ld bc,07020h		;67c7   ; BC = ancho x alto (copia_hmmm)
	ld a,00fh		;67ca   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 00f0ch		;67cc   ; -> motor copia_hmmm_nucleo | el respaldo
	call ev92_cursor		;67cf   ; el cursor
	call ev92_ventana_abre		;67d2   ; la ventana se abre
	call ev92_precio_pinta		;67d5   ; el precio
	call ev92_ficha_lista		;67d8   ; la ficha
	call 005bdh		;67db   ; -> motor espera_cuadro_m | un cuadro
L_67DE:
	call 00b81h		;67de   ; -> motor lee_mandos_m | los mandos
	ld hl,0c880h		;67e1   ; el cursor
	ld a,(0c01ah)		;67e4   ; lo recien pulsado
	and 03ch		;67e7   ; bits 2-5
	rra			;67e9   ; los bits...
	rra			;67ea
	rra			;67eb   ; ...de las flechas
	jr c,$+20		;67ec   ; izquierda: 0x6800
	rra			;67ee   ; derecha?
	jr c,$+31		;67ef   ; si: 0x680E
	rra			;67f1   ; el disparo?
	jr c,$+58		;67f2   ; si: 0x682C
	rra			;67f4   ; GRAPH?
	jr c,$+76		;67f5   ; si: sale (0x6841)
L_67F7:
	call 005bdh		;67f7   ; -> motor espera_cuadro_m | un cuadro
	jr L_67DE		;67fa   ; otra

; ----------------------------------------------------------------------
; DATOS ev92_end: END en la letra del juego y el final
;   0x67fc..0x6800  (4 bytes)
DATA_ev92_end:
	defb 05eh,067h,05dh,0ffh	; 67fc

; ======================================================================
; CODIGO 0x6800..0x6876  (118 bytes)
; ======================================================================


ev92_lista_izquierda:		; El cursor - 1 (de 0 al 3), el sonido 0x64 y se repinta
	ld a,(hl)			;6800   ; el cursor
	or a			;6801   ; 0?
	jr nz,L_6806		;6802   ; no
	ld (hl),004h		;6804   ; 4
L_6806:
	dec (hl)			;6806   ; - 1
	ld a,064h		;6807   ; el sonido 0x64
	call 00257h		;6809   ; -> motor L_0257 | se pide
	jr L_681B		;680c   ; se repinta
ev92_lista_derecha:		; El cursor + 1 (del 3 al 0), el sonido 0x64; la ventana, el cursor, el precio, la ventana a la pantalla y la ficha
	ld a,(hl)			;680e   ; el cursor
	cp 003h		;680f   ; 3?
	jr c,L_6815		;6811   ; menos
	ld (hl),0ffh		;6813   ; 0xFF
L_6815:
	inc (hl)			;6815   ; + 1
	ld a,064h		;6816   ; el sonido 0x64
	call 00257h		;6818   ; -> motor L_0257 | se pide
L_681B:
	call 01d17h		;681b   ; -> motor L_1D17 | la ventana
	call ev92_cursor		;681e   ; el cursor
	call ev92_precio_pinta		;6821   ; el precio
	call ev92_a_pantalla		;6824   ; a la pantalla
	call ev92_ficha_lista		;6827   ; la ficha
	jr $-51		;682a   ; a los mandos
ev92_lista_disparo:		; El sonido 0x65; en END sale (0x6841); si no, el cursor, a la pantalla y se compra (0x6917)
	ld a,065h		;682c   ; el sonido 0x65
	call 00257h		;682e   ; -> motor L_0257 | se pide
	ld a,(hl)			;6831   ; el cursor
	cp 003h		;6832   ; END?
	jr z,ev92_lista_sale		;6834   ; si: sale
	call L_6850		;6836   ; el cursor
	call ev92_a_pantalla		;6839   ; a la pantalla
	call ev92_compra_lista		;683c   ; se compra
	jr $-72		;683f   ; a los mandos
ev92_lista_sale:		; El texto 0x6D94, la ventana se cierra y un cuadro
	ld de,06d94h		;6841   ; el texto
	call 01ab4h		;6844   ; -> motor L_1AB4 | se escribe
	call ev92_ventana_cierra		;6847   ; la ventana se cierra
	jp 005bdh		;684a   ; -> motor espera_cuadro_m | un cuadro
ev92_cursor:		; El respaldo a su sitio (0x68C7) y, desde 0x6850, 0xC0C9 = el objeto del cursor y su marco de color 5 en la pagina 3 (20 x 20; en END 26 x 11)
	call ev92_respaldo		;684d   ; el respaldo
L_6850:
	ld a,(0c880h)		;6850   ; A = la entrada (byte_de_tabla)
	ld hl,(0c884h)		;6853   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;6856   ; -> motor byte_de_tabla_m | el suyo
	ld (0c0c9h),a		;6859   ; 0xC0C9
	ld de,01414h		;685c   ; 20 x 20
	ld a,(0c880h)		;685f   ; el cursor
	cp 003h		;6862   ; END?
	jr nz,L_6869		;6864   ; no
	ld de,01a0bh		;6866   ; 26 x 11
L_6869:
	ld hl,06876h		;6869   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;686c   ; -> motor palabra_de_tabla_m | HL = el suyo
	ld c,005h		;686f   ; C = color (marco)
	ld a,003h		;6871   ; A = la pagina (marco)
	jp 00ea2h		;6873   ; -> motor marco_nucleo | el marco

; ----------------------------------------------------------------------
; DATOS ev92_cursor_sitios: Los sitios (x, y) del cursor en la pagina 3: los
;   tres objetos y END
;   0x6876..0x687e  (8 bytes)
DATA_ev92_cursor_sitios:
	defb 056h,076h,056h,08eh,056h,0a6h,05fh,0c0h	; 6876  VvV.V._.

; ======================================================================
; CODIGO 0x687e..0x6904  (134 bytes)
; ======================================================================


ev92_ventana_abre:		; La ventana de la lista (de (0x70, 0x50) de la pagina 3, 112 x 32) se abre en 0xC886 (0x28EE)
	ld a,(0c028h)		;687e   ; la que se ve
	ld l,a			;6881   ; L
	ld h,003h		;6882   ; H = 3
	ld c,003h		;6884   ; C = 3
	exx			;6886   ; los alternos
	ld hl,07050h		;6887   ; (0x70, 0x50)
	ld de,(0c886h)		;688a   ; a su sitio
	ld bc,07020h		;688e   ; 112 x 32
	ld a,020h		;6891   ; 0x20
	call 028eeh		;6893   ; -> motor ventana_abre_c | se abre
	ret			;6896   ; vuelve
ev92_ventana_cierra:		; La ventana se cierra con la otra pagina (0x2907)
	ld a,(0c028h)		;6897   ; la que se ve
	ld l,a			;689a   ; L
	xor 001h		;689b   ; la otra
	ld h,a			;689d   ; H
	ld c,003h		;689e   ; C = 3
	exx			;68a0   ; los alternos
	ld hl,(0c886h)		;68a1   ; su sitio
	ld de,(0c886h)		;68a4   ; su sitio
	ld bc,07020h		;68a8   ; 112 x 32
	ld a,020h		;68ab   ; 0x20
	call 02907h		;68ad   ; -> motor ventana_cierra_c | se cierra
	ret			;68b0   ; vuelve
ev92_a_pantalla:		; HMMM de (0x70, 0x50) de la pagina 3, 112 x 32, a la ventana (0xC886) en la que se ve
	ld hl,07050h		;68b1   ; HL = desde (x, y) (copia_hmmm)
	ld de,(0c886h)		;68b4   ; DE = a (x, y) (copia_hmmm)
	ld bc,07020h		;68b8   ; BC = ancho x alto (copia_hmmm)
	ld a,(0c028h)		;68bb   ; la que se ve
	add a,a			;68be   ; x 4
	add a,a			;68bf
	and 00ch		;68c0   ; destino
	or 003h		;68c2   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	jp 00f0ch		;68c4   ; -> motor copia_hmmm_nucleo | HMMM
ev92_respaldo:		; HMMM de (0, 0x50) a (0x70, 0x50) en la pagina 3, 112 x 32
	ld hl,00050h		;68c7   ; HL = desde (x, y) (copia_hmmm)
	ld de,07050h		;68ca   ; DE = a (x, y) (copia_hmmm)
	ld bc,07020h		;68cd   ; BC = ancho x alto (copia_hmmm)
	ld a,00fh		;68d0   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	jp 00f0ch		;68d2   ; -> motor copia_hmmm_nucleo | HMMM
ev92_figuras:		; Las figuras de los 3 objetos de la lista (16 x 16) en la pagina 3 desde (0x08, 0x58), 24 a la derecha cada una
	ld b,003h		;68d5   ; 3
	ld de,00858h		;68d7   ; (0x08, 0x58)
L_68DA:
	push bc			;68da   ; se guardan
	push de			;68db
	ld a,003h		;68dc   ; la casilla...
	sub b			;68de   ; A = la entrada (byte_de_tabla)
	ld hl,(0c884h)		;68df   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;68e2   ; -> motor byte_de_tabla_m | el suyo
	or a			;68e5   ; 0?
	jr z,L_68F5		;68e6   ; si: la siguiente
	push de			;68e8   ; se guarda
	call 0353bh		;68e9   ; -> motor L_353B | de donde
	pop de			;68ec   ; el sitio
	ld bc,01010h		;68ed   ; BC = ancho x alto (copia_lmmm)
	ld a,0f8h		;68f0   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;68f2   ; -> motor copia_lmmm_nucleo | se copia
L_68F5:
	pop de			;68f5   ; DE
	ld a,d			;68f6   ; x...
	add a,018h		;68f7   ; ...+ 24
	ld d,a			;68f9   ; D
	pop bc			;68fa   ; BC
	djnz L_68DA		;68fb   ; otra
	ret			;68fd   ; vuelve
ev92_compara:		; HL contra DE: Z si son iguales, acarreo si HL es menor
	ld a,h			;68fe   ; H
	cp d			;68ff   ; contra D
	ret nz			;6900   ; distintos: vuelve
	ld a,l			;6901   ; L
	cp e			;6902   ; contra E
	ret			;6903   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev92_sin_trazar_6904: 19 bytes de codigo que nadie llama (ninguna
;   direccion 0x6904 en los ficheros): A con los nibbles cambiados
;   0x6904..0x6917  (19 bytes)
DATA_ev92_sin_trazar_6904:
	defb 0c5h,047h,01fh,01fh,01fh,01fh,0e6h,00fh,04fh,078h,087h,087h,087h,087h,0e6h,0f0h	; 6904  .G......Ox......
	defb 0b1h,0c1h,0c9h	; 6914

; ======================================================================
; CODIGO 0x6917..0x69cc  (181 bytes)
; ======================================================================


ev92_compra_lista:		; Comprar el objeto del cursor: lleno (0x6965), sin dinero (0x696D) o se paga (0x69AA) y se suma (0x69B7); la ventana y la ficha
	call ev92_cabe		;6917   ; cabe?
	jr nc,ev92_lista_lleno		;691a   ; no: lleno
	call ev92_precio		;691c   ; hay dinero?
	jr c,ev92_lista_sin_dinero		;691f   ; no
	call ev92_paga		;6921   ; se paga
	call ev92_suma		;6924   ; se suma
	call 01d17h		;6927   ; -> motor L_1D17 | la ventana
	jp ev92_ficha_lista		;692a   ; la ficha
ev92_precio:		; DE = el precio del objeto (tabla 0xC052, con 0x694B); el dinero contra el
	call ev92_objeto		;692d   ; el objeto
	call 03544h		;6930   ; -> motor L_3544 | su precio
	call ev92_ajuste		;6933   ; el ajuste
	ld e,l			;6936   ; E
	ld d,h			;6937   ; D
	ld hl,(0ce8dh)		;6938   ; el dinero
	jp ev92_compara		;693b   ; comparados
ev92_objeto:		; 0xC0C9 = el objeto del cursor
	ld a,(0c880h)		;693e   ; A = la entrada (byte_de_tabla)
	ld hl,(0c884h)		;6941   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;6944   ; -> motor byte_de_tabla_m | el suyo
	ld (0c0c9h),a		;6947   ; 0xC0C9
	ret			;694a   ; vuelve
ev92_ajuste:		; Con 0xC893 (la variable 0x11A0): sin la variable 0x1125, el precio + 20; con ella, 25
	ld a,(0c893h)		;694b   ; 0xC893
	or a			;694e   ; 0?
	ret z			;694f   ; si: vuelve
	push de			;6950   ; se guarda
	ld de,01125h		;6951   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6954   ; -> motor lee_variable | se lee
	pop de			;6957   ; DE
	or a			;6958   ; 0?
	jr nz,L_6961		;6959   ; no: 25
	ld a,014h		;695b   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;695d   ; -> motor suma_a_hl_m | + 20
	ret			;6960   ; vuelve
L_6961:
	ld hl,00019h		;6961   ; 25
	ret			;6964   ; vuelve
ev92_lista_lleno:		; La ventana y el texto 0x6654
	call 01d17h		;6965   ; -> motor L_1D17 | la ventana
	ld de,06654h		;6968   ; el texto
	jr L_697F		;696b   ; y sigue
ev92_lista_sin_dinero:		; La ventana y el texto 0x663E (0x65D6 con la variable 0x1043); el cursor, a la pantalla, un cuadro, el sonido 0x92, el texto y la ficha (0x6A0C)
	call 01d17h		;696d   ; -> motor L_1D17 | la ventana
	ld de,01043h		;6970   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6973   ; -> motor lee_variable | se lee
	or a			;6976   ; 0?
	ld de,0663eh		;6977   ; 0x663E
	jr z,L_697F		;697a   ; si
	ld de,065d6h		;697c   ; 0x65D6
L_697F:
	push de			;697f   ; se guarda
	call L_6850		;6980   ; el cursor
	call ev92_a_pantalla		;6983   ; a la pantalla
	call 005bdh		;6986   ; -> motor espera_cuadro_m | un cuadro
	ld a,092h		;6989   ; el sonido 0x92
	call 00257h		;698b   ; -> motor L_0257 | se pide
	pop de			;698e   ; el texto
	call 01ab4h		;698f   ; -> motor L_1AB4 | se escribe
	jr $+122		;6992   ; la ficha (0x6A0C)
ev92_cabe:		; BC = +1 de su entrada; HL = la cuenta, DE = el maximo (0xC0B0): acarreo si cabe
	call ev92_objeto		;6994   ; el objeto
	push af			;6997   ; se guarda
	call 03531h		;6998   ; -> motor entrada_c3a0 | su entrada
	inc hl			;699b   ; +1
	ld c,l			;699c   ; C
	ld b,h			;699d   ; B
	ld e,(hl)			;699e   ; la cuenta
	inc hl			;699f
	ld d,(hl)			;69a0
	pop af			;69a1   ; el objeto
	call 03549h		;69a2   ; -> motor L_3549 | su maximo
	ex de,hl			;69a5   ; HL = la cuenta
	call ev92_compara		;69a6   ; comparados
	ret			;69a9   ; vuelve
ev92_paga:		; El dinero - DE, se pinta y un cuadro
	xor a			;69aa   ; sin acarreo
	sbc hl,de		;69ab   ; - el precio
	ld (0ce8dh),hl		;69ad   ; guardado
	call ev92_precio_pinta		;69b0   ; se pinta
	call 005bdh		;69b3   ; -> motor espera_cuadro_m | un cuadro
	ret			;69b6   ; vuelve
ev92_suma:		; Salta por el estado del objeto (bits 0-1, tabla 0x69CC): 0 o 1 se queda en 1 y una mas, con la bandera 0x1400 + objeto; 2 se queda en 2 y una mas; 3 nada
	ld a,(0c880h)		;69b7   ; A = la entrada (byte_de_tabla)
	ld hl,(0c884h)		;69ba   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;69bd   ; -> motor byte_de_tabla_m | el suyo
	ld (0c0c9h),a		;69c0   ; 0xC0C9
	call 03531h		;69c3   ; -> motor entrada_c3a0 | su entrada
	ld a,(hl)			;69c6   ; el estado
	and 003h		;69c7   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;69c9   ; -> motor salta_tabla_m | se salta

; ----------------------------------------------------------------------
; DATOS saltos_69CC: Tabla de saltos (4 destinos de codigo), tras el call de
;   0x69C9
;   0x69cc..0x69d4  (8 bytes)
DATA_saltos_69CC:
	defw 069d4h,069d4h,069f3h,069fdh	; 69cc  -> L_69D4 L_69D4 L_69F3 L_69FD

; ======================================================================
; CODIGO 0x69d4..0x69fe  (42 bytes)
; ======================================================================


L_69D4:
	ld a,(0c0c9h)		;69d4   ; el objeto
	call 03531h		;69d7   ; -> motor entrada_c3a0 | su entrada
	ld (hl),001h		;69da   ; lo tiene
L_69DC:
	inc hl			;69dc   ; +1
	ld c,(hl)			;69dd   ; la cuenta
	inc hl			;69de
	ld b,(hl)			;69df
	inc bc			;69e0   ; + 1
	ld (hl),b			;69e1   ; guardada
	dec hl			;69e2
	ld (hl),c			;69e3
	ld de,01400h		;69e4   ; 0x1400...
	ld a,(0c0c9h)		;69e7   ; ...+ el objeto
	call 009fah		;69ea   ; -> motor suma_a_de_m | la bandera
	ld a,001h		;69ed   ; A = el valor (pon_variable)
	call 018e1h		;69ef   ; -> motor pon_variable | se pone
	ret			;69f2   ; vuelve
L_69F3:
	ld a,(0c0c9h)		;69f3   ; el objeto
	call 03531h		;69f6   ; -> motor entrada_c3a0 | su entrada
	ld (hl),002h		;69f9   ; sin poner
	jr L_69DC		;69fb   ; a la cuenta
L_69FD:
	ret			;69fd   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev92_sin_trazar_69FE: 14 bytes de codigo que nadie llama: HL = la
;   primera ranura de opciones libre (como 0x61A0)
;   0x69fe..0x6a0c  (14 bytes)
DATA_ev92_sin_trazar_69FE:
	defb 006h,003h,021h,054h,0c1h,023h,07eh,0feh,0ffh,0c8h,010h,0f9h,037h,0c9h	; 69fe  ..!T.#~.....7.

; ======================================================================
; CODIGO 0x6a0c..0x6b55  (329 bytes)
; ======================================================================


ev92_ficha_lista:		; La ficha del objeto del cursor (texto de 0x721E) si no es 0xFF
	call ev92_objeto		;6a0c   ; el objeto
	cp 0ffh		;6a0f   ; 0xFF?
	jr z,L_6A1D		;6a11   ; si: vuelve
	ld hl,0721eh		;6a13   ; las fichas
	call 00a28h		;6a16   ; -> motor palabra_a_de | DE = la suya
	call 01ab4h		;6a19   ; -> motor L_1AB4 | se escribe
	ret			;6a1c   ; vuelve
L_6A1D:
	ret			;6a1d
ev92_borra_c880:		; 0xC880-0xC89F a 0
	xor a			;6a1e   ; 0
	ld hl,0c880h		;6a1f   ; 0xC880
	ld (hl),a			;6a22   ; a 0
	ld de,0c881h		;6a23   ; DE = HL + 1
	ld bc,0001fh		;6a26   ; 31 mas
	ldir		;6a29   ; borrado
	ret			;6a2b   ; vuelve
ev92_balas_pantalla:		; Las balas: 0xC8C3 = la variable 0x11A0; las tres armas puestas (0x6A5F), el dinero y el texto; el cursor en la primera; el disparo compra (0x6C19), GRAPH sale
	ld de,011a0h		;6a2c   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6a2f   ; -> motor lee_variable | se lee
	ld (0c8c3h),a		;6a32   ; 0xC8C3
	ld a,(0c028h)		;6a35   ; la que se ve
	ld (0c160h),a		;6a38   ; la de las cifras
	call ev92_armas		;6a3b   ; las armas
	call ev92_dinero		;6a3e   ; el dinero
	call ev92_balas_texto		;6a41   ; el texto
	xor a			;6a44   ; 0
	ld (0c8c1h),a		;6a45   ; el cursor
	ld (0c810h),a		;6a48   ; 0xC810
	call ev92_cursor_pinta		;6a4b   ; se pinta
L_6A4E:
	call ev92_balas_mandos		;6a4e   ; los mandos
	ld a,(0c810h)		;6a51   ; 0xC810
	or a			;6a54   ; 0?
	ret z			;6a55   ; si: sale
	dec a			;6a56   ; 1?
	call z,ev92_compra_balas		;6a57   ; si: compra
	call 005bdh		;6a5a   ; -> motor espera_cuadro_m | un cuadro
	jr L_6A4E		;6a5d   ; otra
ev92_armas:		; El fondo; por cada ranura de arma (0xC150-0xC152): su figura, sus balas y su precio
	call ev92_balas_fondo		;6a5f   ; el fondo
	ld bc,00303h		;6a62   ; 3
L_6A65:
	push bc			;6a65   ; se guarda
	ld a,c			;6a66   ; la casilla...
	sub b			;6a67   ; A = la entrada (byte_de_tabla)
	ld (0c8c0h),a		;6a68   ; 0xC8C0
	ld hl,0c150h		;6a6b   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;6a6e   ; -> motor byte_de_tabla_m | el arma
	ld (0c0c9h),a		;6a71   ; 0xC0C9
	call ev92_arma_figura		;6a74   ; la figura
	call ev92_arma_balas		;6a77   ; las balas
	call ev92_arma_precio		;6a7a   ; el precio
	pop bc			;6a7d   ; BC
	djnz L_6A65		;6a7e   ; otra
	ret			;6a80   ; vuelve
ev92_balas_fondo:		; Rellena (0x20, 0x30) 192 x 64 con 0x22, el marco de color 3 y el texto 0x6B5B
	ld hl,02030h		;6a81   ; HL = el sitio (x, y) (rellena)
	ld bc,0c040h		;6a84   ; BC = ancho x alto (rellena)
	ld a,(0c028h)		;6a87   ; la que se ve
	and 001h		;6a8a   ; 0 o 1
	ld d,a			;6a8c   ; D = la pagina (rellena)
	ld a,022h		;6a8d   ; A = el byte de color (dos puntos) (rellena)
	call 00ed0h		;6a8f   ; -> motor rellena | se rellena
	ld hl,02030h		;6a92   ; (0x20, 0x30)
	ld de,0c040h		;6a95   ; 192 x 64
	ld a,(0c028h)		;6a98   ; la que se ve
	and 001h		;6a9b   ; A = la pagina (marco)
	ld c,003h		;6a9d   ; C = color (marco)
	call 00ea2h		;6a9f   ; -> motor marco_nucleo | el marco
	ld hl,06b5bh		;6aa2   ; el texto
	call 037d6h		;6aa5   ; -> motor L_37D6 | se escribe
	ret			;6aa8   ; vuelve
ev92_arma_figura:		; La figura del arma 0xC0C9 (o el hueco de (0xD8, 0x50) si no hay) en su casilla, 24 x 16
	ld a,(0c0c9h)		;6aa9   ; el arma
	cp 0ffh		;6aac   ; ninguna?
	ld hl,0d850h		;6aae   ; el hueco
	jr z,L_6AB6		;6ab1   ; si
	call 0353bh		;6ab3   ; -> motor L_353B | de donde
L_6AB6:
	call ev92_casilla		;6ab6   ; el sitio
	ld a,(0c028h)		;6ab9   ; la que se ve
	and 003h		;6abc   ; 0-3
	add a,a			;6abe   ; x 16
	add a,a			;6abf
	add a,a			;6ac0
	add a,a			;6ac1
	or 0c8h		;6ac2   ; A = paginas y operacion logica (copia_lmmm)
	ld bc,01810h		;6ac4   ; BC = ancho x alto (copia_lmmm)
	call 00f92h		;6ac7   ; -> motor copia_lmmm_nucleo | se copia
	ret			;6aca   ; vuelve
ev92_arma_balas:		; Las balas del arma (+1/+2, 0 sin arma) en 3 cifras en la casilla + (0x18, 0x08)
	ld a,(0c0c9h)		;6acb   ; el arma
	cp 0ffh		;6ace   ; ninguna?
	ld de,00000h		;6ad0   ; 0
	jr z,L_6ADC		;6ad3   ; si
	call 03531h		;6ad5   ; -> motor entrada_c3a0 | su entrada
	inc hl			;6ad8   ; +1
	ld e,(hl)			;6ad9   ; el bajo
	inc hl			;6ada   ; +2
	ld d,(hl)			;6adb   ; el alto
L_6ADC:
	call 00b68h		;6adc   ; -> motor hl_a_bcd | en decimal
	ld a,e			;6adf   ; E
	ld (0c808h),a		;6ae0   ; 0xC808
	ld a,d			;6ae3   ; D
	ld (0c809h),a		;6ae4   ; 0xC809
	call ev92_casilla		;6ae7   ; el sitio
	ld hl,01808h		;6aea   ; (0x18, 0x08)...
	add hl,de			;6aed   ; ...+ el sitio
	ex de,hl			;6aee   ; DE
	ld hl,0c809h		;6aef   ; las cifras
	call 02fd4h		;6af2   ; -> motor L_2FD4 | 3 cifras
	ret			;6af5   ; vuelve
ev92_arma_precio:		; El precio de las balas (tabla 0xC098; doble con 0xC8C3 y sin la variable 0x1125) con los textos 0x6B66 y 0x6B6A y 3 cifras en la casilla + (0x18, 0x18)
	ld a,(0c0c9h)		;6af6   ; el arma
	cp 0ffh		;6af9   ; ninguna?
	ret z			;6afb   ; si: vuelve
	call 0354eh		;6afc   ; -> motor L_354E | su precio
	ld a,(0c8c3h)		;6aff   ; 0xC8C3
	or a			;6b02   ; 0?
	jr z,L_6B0F		;6b03   ; si
	ld de,01125h		;6b05   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6b08   ; -> motor lee_variable | se lee
	or a			;6b0b   ; 0?
	jr nz,L_6B0F		;6b0c   ; no
	add hl,hl			;6b0e   ; el doble
L_6B0F:
	ex de,hl			;6b0f   ; a DE
	call 00b68h		;6b10   ; -> motor hl_a_bcd | en decimal
	ld a,e			;6b13   ; E
	ld (0c808h),a		;6b14   ; 0xC808
	ld a,d			;6b17   ; D
	ld (0c809h),a		;6b18   ; 0xC809
	call ev92_casilla		;6b1b   ; el sitio
	ld hl,00010h		;6b1e   ; (0, 0x10)...
	add hl,de			;6b21   ; ...+ el sitio
	ex de,hl			;6b22   ; DE
	ld hl,06b66h		;6b23   ; el texto
	ld a,002h		;6b26   ; 2
	ld (0c0d2h),a		;6b28   ; 0xC0D2
	ld (0c0cdh),a		;6b2b   ; 0xC0CD
	call 03807h		;6b2e   ; -> motor L_3807 | se escribe
	xor a			;6b31   ; 0
	ld (0c0d2h),a		;6b32   ; 0xC0D2
	ld (0c0cdh),a		;6b35   ; 0xC0CD
	call ev92_casilla		;6b38   ; el sitio
	ld hl,01018h		;6b3b   ; (0x10, 0x18)...
	add hl,de			;6b3e   ; ...+ el sitio
	ex de,hl			;6b3f   ; DE
	ld hl,06b6ah		;6b40   ; el texto
	call 03807h		;6b43   ; -> motor L_3807 | se escribe
	call ev92_casilla		;6b46   ; el sitio
	ld hl,01818h		;6b49   ; (0x18, 0x18)...
	add hl,de			;6b4c   ; ...+ el sitio
	ex de,hl			;6b4d   ; DE
	ld hl,0c809h		;6b4e   ; las cifras
	call 02fd4h		;6b51   ; -> motor L_2FD4 | 3 cifras
	ret			;6b54   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev92_balas_datos: Los sitios (x, y) de las 3 casillas: (0x30, 0x48),
;   (0x68, 0x48), (0xA0, 0x48); los textos 0x6B5B, 0x6B66 y 0x6B6A
;   0x6b55..0x6b6c  (23 bytes)
DATA_ev92_balas_datos:
	defb 048h,030h,048h,068h,048h,0a0h,060h,038h,0ech,05bh,06eh,065h,065h,05eh,06dh,0ech	; 6b55  H0HhH.`8.[nee^m.
	defb 0ffh,051h,050h,020h,0ffh,0e2h,0ffh	; 6b65

; ======================================================================
; CODIGO 0x6b6c..0x6d8a  (542 bytes)
; ======================================================================


ev92_casilla:		; DE = el sitio de la casilla 0xC8C0 (0x6B55)
	push hl			;6b6c   ; se guarda
	ld a,(0c8c0h)		;6b6d   ; la casilla
	ld hl,06b55h		;6b70   ; los sitios
	call 00a28h		;6b73   ; -> motor palabra_a_de | DE = el suyo
	pop hl			;6b76   ; HL
	ret			;6b77   ; vuelve
ev92_balas_mandos:		; Izquierda o derecha mueven el cursor (0xC8C1, 0-2) con el sonido 0x64; el disparo: 0xC810 = 1; GRAPH: 0xC810 = 0
	call 00b81h		;6b78   ; -> motor lee_mandos_m | los mandos
	ld hl,0c8c1h		;6b7b   ; el cursor
	ld de,0c810h		;6b7e   ; 0xC810
	ld a,(0c01ah)		;6b81   ; lo recien pulsado
	rra			;6b84   ; los bits...
	rra			;6b85
	rra			;6b86   ; ...de las flechas
	jr c,L_6BAB		;6b87   ; izquierda
	rra			;6b89   ; derecha?
	jr c,L_6B9E		;6b8a   ; si
	rra			;6b8c   ; el disparo?
	jr c,L_6B9A		;6b8d   ; si
	rra			;6b8f   ; GRAPH?
	jr c,L_6B97		;6b90   ; si
L_6B92:
	call 005bdh		;6b92   ; -> motor espera_cuadro_m | un cuadro
	jr ev92_balas_mandos		;6b95   ; otra
L_6B97:
	xor a			;6b97   ; 0: sale
	ld (de),a			;6b98   ; 0xC810
	ret			;6b99   ; vuelve
L_6B9A:
	ld a,001h		;6b9a   ; 1: compra
	ld (de),a			;6b9c   ; 0xC810
	ret			;6b9d   ; vuelve
L_6B9E:
	call ev92_cursor_borra		;6b9e   ; se borra
	ld a,(hl)			;6ba1   ; el cursor
	cp 002h		;6ba2   ; 2?
	jr c,L_6BA8		;6ba4   ; menos
	ld (hl),0ffh		;6ba6   ; 0xFF
L_6BA8:
	inc (hl)			;6ba8   ; + 1
	jr L_6BB5		;6ba9   ; y sigue
L_6BAB:
	call ev92_cursor_borra		;6bab   ; se borra
	ld a,(hl)			;6bae   ; el cursor
	or a			;6baf   ; 0?
	jr nz,L_6BB4		;6bb0   ; no
	ld (hl),003h		;6bb2   ; 3
L_6BB4:
	dec (hl)			;6bb4   ; - 1
L_6BB5:
	ld a,064h		;6bb5   ; el sonido 0x64
	call 00257h		;6bb7   ; -> motor L_0257 | se pide
	call ev92_cursor_pinta		;6bba   ; el cursor
	call ev92_dinero		;6bbd   ; el dinero
	call 005bdh		;6bc0   ; -> motor espera_cuadro_m | un cuadro
	jr L_6B92		;6bc3   ; otra
ev92_cursor_borra:		; Lo de debajo del cursor (guardado en (0, 0x58) de la pagina 3, 28 x 16) a su casilla
	push hl			;6bc5   ; se guarda
	ld a,(0c8c1h)		;6bc6   ; el cursor
	ld hl,06b55h		;6bc9   ; los sitios
	call 00a28h		;6bcc   ; -> motor palabra_a_de | DE = el suyo
	ld a,d			;6bcf   ; x...
	sub 002h		;6bd0   ; ...- 2
	ld d,a			;6bd2   ; D
	ld hl,00058h		;6bd3   ; desde (0, 0x58)
	ld bc,01c10h		;6bd6   ; BC = ancho x alto (copia_lmmm)
	ld a,(0c028h)		;6bd9   ; la que se ve
	rrca			;6bdc   ; a los bits 4-5
	rrca			;6bdd
	rrca			;6bde
	rrca			;6bdf
	and 030h		;6be0   ; destino
	or 0c0h		;6be2   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6be4   ; -> motor copia_lmmm_nucleo | se copia
	pop hl			;6be7   ; HL
	ret			;6be8   ; vuelve
ev92_cursor_pinta:		; Lo de debajo del cursor a (0, 0x58) de la pagina 3 y el marco de color 5
	ld a,(0c8c1h)		;6be9   ; A = la entrada (palabra_de_tabla)
	ld hl,06b55h		;6bec   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6bef   ; -> motor palabra_de_tabla_m | HL = el suyo
	ld a,h			;6bf2   ; x...
	sub 002h		;6bf3   ; ...- 2
	ld h,a			;6bf5   ; H
	ld de,00058h		;6bf6   ; a (0, 0x58)
	ld bc,01c10h		;6bf9   ; BC = ancho x alto (copia_lmmm)
	ld a,(0c028h)		;6bfc   ; la que se ve
	rrca			;6bff   ; fuente
	rrca			;6c00
	and 0c0h		;6c01   ; bits 6-7
	or 030h		;6c03   ; A = paginas y operacion logica (copia_lmmm)
	push hl			;6c05   ; se guardan
	push bc			;6c06
	call 00f92h		;6c07   ; -> motor copia_lmmm_nucleo | se copia
	pop de			;6c0a   ; el tamano
	pop hl			;6c0b   ; el sitio
	ld a,(0c028h)		;6c0c   ; A = la pagina (marco)
	ld c,005h		;6c0f   ; C = color (marco)
	jp 00ea2h		;6c11   ; -> motor marco_nucleo | el marco
ev92_no:		; El sonido 0x92
	ld a,092h		;6c14   ; el sonido 0x92
	jp 00257h		;6c16   ; -> motor L_0257 | se pide
ev92_compra_balas:		; El arma del cursor (sin arma: el sonido 0x92); sin dinero (0x6CAB) o llena (0x6CD1); si no, se paga y 10 balas mas (sin pasar el maximo); se repinta y el sonido 0x65
	ld a,(0c8c1h)		;6c19   ; A = la entrada (byte_de_tabla)
	ld hl,0c150h		;6c1c   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;6c1f   ; -> motor byte_de_tabla_m | el arma
	ld (0c0c9h),a		;6c22   ; 0xC0C9
	cp 0ffh		;6c25   ; ninguna?
	jr z,ev92_no		;6c27   ; si: el sonido
	call 0354eh		;6c29   ; -> motor L_354E | su precio
	ld a,(0c8c3h)		;6c2c   ; 0xC8C3
	or a			;6c2f   ; 0?
	jr z,L_6C3C		;6c30   ; si
	ld de,01125h		;6c32   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6c35   ; -> motor lee_variable | se lee
	or a			;6c38   ; 0?
	jr nz,L_6C3C		;6c39   ; no
	add hl,hl			;6c3b   ; el doble
L_6C3C:
	ex de,hl			;6c3c   ; DE = el precio
	ld hl,(0ce8dh)		;6c3d   ; el dinero
	call ev92_compara		;6c40   ; comparados
	jr c,ev92_balas_sin_dinero		;6c43   ; no llega
	ld a,(0c0c9h)		;6c45   ; el arma
	call 03531h		;6c48   ; -> motor entrada_c3a0 | su entrada
	inc hl			;6c4b   ; +1
	ld e,(hl)			;6c4c   ; las balas
	inc hl			;6c4d
	ld d,(hl)			;6c4e
	ld a,(0c0c9h)		;6c4f   ; el arma
	call 03549h		;6c52   ; -> motor L_3549 | su maximo
	ex de,hl			;6c55   ; HL = las balas
	call ev92_compara		;6c56   ; comparadas
	jr nc,ev92_balas_llena		;6c59   ; llena
	ld a,(0c0c9h)		;6c5b   ; el arma
	call 0354eh		;6c5e   ; -> motor L_354E | su precio
	ld a,(0c8c3h)		;6c61   ; 0xC8C3
	or a			;6c64   ; 0?
	jr z,L_6C71		;6c65   ; si
	ld de,01125h		;6c67   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6c6a   ; -> motor lee_variable | se lee
	or a			;6c6d   ; 0?
	jr nz,L_6C71		;6c6e   ; no
	add hl,hl			;6c70   ; el doble
L_6C71:
	call ev92_cobra		;6c71   ; se paga
	ld a,(0c0c9h)		;6c74   ; el arma
	call 03531h		;6c77   ; -> motor entrada_c3a0 | su entrada
	inc hl			;6c7a   ; +1
	ld e,(hl)			;6c7b   ; las balas
	inc hl			;6c7c
	ld d,(hl)			;6c7d
	push hl			;6c7e   ; se guarda
	ld a,(0c0c9h)		;6c7f   ; el arma
	call 03549h		;6c82   ; -> motor L_3549 | su maximo
	ex de,hl			;6c85   ; HL = las balas
	ld a,00ah		;6c86   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;6c88   ; -> motor suma_a_hl_m | + 10
	call ev92_compara		;6c8b   ; contra el maximo
	jr c,L_6C92		;6c8e   ; menos: se quedan
	ld l,e			;6c90   ; el maximo
	ld h,d			;6c91
L_6C92:
	ex de,hl			;6c92   ; a DE
	pop hl			;6c93   ; HL
	ld (hl),d			;6c94   ; guardadas
	dec hl			;6c95
	ld (hl),e			;6c96
	ld a,(0c8c1h)		;6c97   ; el cursor
	ld (0c8c0h),a		;6c9a   ; la casilla
	call ev92_cursor_borra		;6c9d   ; se borra
	call ev92_arma_balas		;6ca0   ; las balas
	call ev92_cursor_pinta		;6ca3   ; el cursor
	ld a,065h		;6ca6   ; el sonido 0x65
	jp 00257h		;6ca8   ; -> motor L_0257 | se pide
ev92_balas_sin_dinero:		; El texto 0x6672 (con 0xC8C3: 0x663E, o 0x65D6 con la variable 0x1043; la prueba de 0xC816 da el mismo en las dos ramas)
	call 01d17h		;6cab   ; -> motor L_1D17 | la ventana
	ld de,06672h		;6cae   ; 0x6672
	ld a,(0c816h)		;6cb1   ; 0xC816
	or a			;6cb4   ; 0?
	jr z,L_6CBA		;6cb5   ; si
	ld de,06672h		;6cb7   ; 0x6672 (el mismo)
L_6CBA:
	ld a,(0c8c3h)		;6cba   ; 0xC8C3
	or a			;6cbd   ; 0?
	jr z,L_6CE9		;6cbe   ; si
	ld de,01043h		;6cc0   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6cc3   ; -> motor lee_variable | se lee
	or a			;6cc6   ; 0?
	ld de,0663eh		;6cc7   ; 0x663E
	jr z,L_6CE9		;6cca   ; si
	ld de,065d6h		;6ccc   ; 0x65D6
	jr L_6CE9		;6ccf   ; y sigue
ev92_balas_llena:		; El texto 0x6672 (con 0xC8C3, 0x64B6); el sonido 0x92, el texto con 0xC0D2/0xC0CD a 2 y el de las balas (0x6D03)
	call 01d17h		;6cd1   ; -> motor L_1D17 | la ventana
	ld de,06672h		;6cd4   ; 0x6672
	ld a,(0c816h)		;6cd7   ; 0xC816
	or a			;6cda   ; 0?
	jr z,L_6CE0		;6cdb   ; si
	ld de,06672h		;6cdd   ; 0x6672 (el mismo)
L_6CE0:
	ld a,(0c8c3h)		;6ce0   ; 0xC8C3
	or a			;6ce3   ; 0?
	jr z,L_6CE9		;6ce4   ; si
	ld de,064b6h		;6ce6   ; 0x64B6
L_6CE9:
	call ev92_no		;6ce9   ; el sonido 0x92
	ld a,002h		;6cec   ; 2
	ld (0c0d2h),a		;6cee   ; 0xC0D2
	ld (0c0cdh),a		;6cf1   ; 0xC0CD
	call 01ab4h		;6cf4   ; -> motor L_1AB4 | se escribe
	xor a			;6cf7   ; 0
	ld (0c0d2h),a		;6cf8   ; 0xC0D2
	ld (0c0cdh),a		;6cfb   ; 0xC0CD
	jr L_6D03		;6cfe   ; y sigue
ev92_balas_texto:		; La ventana y el texto 0x6672 (con 0xC8C3, 0x6495)
	call 01d17h		;6d00   ; -> motor L_1D17 | la ventana
L_6D03:
	ld de,06672h		;6d03   ; 0x6672
	ld a,(0c816h)		;6d06   ; 0xC816
	or a			;6d09   ; 0?
	jr z,L_6D0F		;6d0a   ; si
	ld de,06672h		;6d0c   ; 0x6672 (el mismo)
L_6D0F:
	ld a,(0c8c3h)		;6d0f   ; 0xC8C3
	or a			;6d12   ; 0?
	jr z,L_6D18		;6d13   ; si
	ld de,06495h		;6d15   ; 0x6495
L_6D18:
	jp 01ab4h		;6d18   ; -> motor L_1AB4 | se escribe
ev92_precio_pinta:		; El precio del objeto 0xC0C9 (0xC052 con el ajuste) en (0x10, 0xA8) o, sin objeto, la franja borrada; luego el dinero
	ld a,(0c0c9h)		;6d1b   ; el objeto
	ld de,010a8h		;6d1e   ; (0x10, 0xA8)
	cp 0ffh		;6d21   ; ninguno?
	jr z,L_6D50		;6d23   ; si: borra
	call 03544h		;6d25   ; -> motor L_3544 | su precio
	call ev92_ajuste		;6d28   ; el ajuste
	call L_6D34		;6d2b   ; se pinta
ev92_dinero:		; El dinero en (0xB8, 0xA8); desde 0x6D34, HL en decimal detras de la letra 0xE2 en DE (5 cifras)
	ld hl,(0ce8dh)		;6d2e   ; el dinero
	ld de,0b8a8h		;6d31   ; (0xB8, 0xA8)
L_6D34:
	push de			;6d34   ; se guarda
	ex de,hl			;6d35   ; a DE
	call 00b68h		;6d36   ; -> motor hl_a_bcd | en decimal
	ld a,e			;6d39   ; E
	ld (0c808h),a		;6d3a   ; 0xC808
	ld a,d			;6d3d   ; D
	ld (0c809h),a		;6d3e   ; 0xC809
	ld a,c			;6d41   ; C
	ld (0c80ah),a		;6d42   ; 0xC80A
	pop de			;6d45   ; el sitio
	call ev92_letra_e2		;6d46   ; la letra 0xE2
	ld hl,0c80ah		;6d49   ; las cifras
	call 02fdeh		;6d4c   ; -> motor L_2FDE | 5 cifras
	ret			;6d4f   ; vuelve
L_6D50:
	call 01d17h		;6d50   ; -> motor L_1D17 | la ventana
	ld hl,010a8h		;6d53   ; HL = el sitio (x, y) (rellena)
	ld bc,03008h		;6d56   ; BC = ancho x alto (rellena)
	ld a,(0c028h)		;6d59   ; la que se ve
	ld d,a			;6d5c   ; D = la pagina (rellena)
	ld a,022h		;6d5d   ; A = el byte de color (dos puntos) (rellena)
	call 00ed0h		;6d5f   ; -> motor rellena | se rellena
	jr ev92_dinero		;6d62   ; el dinero
ev92_letra_e2:		; Espera al VDP; la letra 0xE2 con color 2 en DE y D + 8
	call 00dc2h		;6d64   ; -> motor L_0DC2 | espera al VDP
	ld a,(0c028h)		;6d67   ; la que se ve
	ld b,a			;6d6a   ; B
	ld a,0e2h		;6d6b   ; la letra 0xE2
	ld c,002h		;6d6d   ; color 2
	call 03783h		;6d6f   ; -> motor letra_fuente_1_nucleo | se pinta
	ld a,d			;6d72   ; D...
	add a,008h		;6d73   ; ...+ 8
	ld d,a			;6d75   ; D
	ret			;6d76   ; vuelve
ev92_ficha_de:		; La ventana y la ficha del objeto 0xC0C9 (texto de 0x721E) si no es 0xFF
	call 01d17h		;6d77   ; -> motor L_1D17 | la ventana
	ld a,(0c0c9h)		;6d7a   ; el objeto
	cp 0ffh		;6d7d   ; 0xFF?
	ret z			;6d7f   ; si: vuelve
	ld hl,0721eh		;6d80   ; las fichas
	call 00a28h		;6d83   ; -> motor palabra_a_de | DE = la suya
	call 01ab4h		;6d86   ; -> motor L_1AB4 | se escribe
	ret			;6d89   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev92_textos_abajo: Los textos 0x6D8A (el de abajo) y 0x6D94 (al salir
;   de la lista)
;   0x6d8a..0x6da5  (27 bytes)
DATA_ev92_textos_abajo:
	defb 0ffh,00ah,001h,000h,0ffh,006h,0ffh,00dh,0ffh,000h,0ffh,00ch,0ffh,000h,0ffh,00ch	; 6d8a  ................
	defb 0ffh,01dh,0ffh,000h,032h,0c9h,0c0h,0cdh,044h,035h,0ebh	; 6d9a  ....2...D5.

; ======================================================================
; CODIGO 0x6da5..0x6dd1  (44 bytes)
; ======================================================================


ev92_se_puede:		; 0xC810 = 1 si el dinero es menor que DE; 2 si la cuenta (+1/+2) llega al maximo (0xC0B0); 0 si se puede
	ld hl,(0ce8dh)		;6da5   ; el dinero
	call ev92_compara		;6da8   ; contra el precio
	ld a,001h		;6dab   ; 1
	ld (0c810h),a		;6dad   ; sin dinero
	ret c			;6db0   ; menos: vuelve
	ld a,(0c0c9h)		;6db1   ; el objeto
	call 03549h		;6db4   ; -> motor L_3549 | su maximo
	ex de,hl			;6db7   ; a DE
	ld a,(0c0c9h)		;6db8   ; el objeto
	call 03531h		;6dbb   ; -> motor entrada_c3a0 | su entrada
	inc hl			;6dbe   ; +1
	ld a,(hl)			;6dbf   ; el bajo
	inc hl			;6dc0   ; +2
	ld h,(hl)			;6dc1   ; el alto
	ld l,a			;6dc2   ; L
	call ev92_compara		;6dc3   ; contra el maximo
	ld a,002h		;6dc6   ; 2
	ld (0c810h),a		;6dc8   ; lleno
	ret nc			;6dcb   ; llega: vuelve
	xor a			;6dcc   ; 0
	ld (0c810h),a		;6dcd   ; se puede
	ret			;6dd0   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev92_sin_trazar_6DD1: 36 bytes de codigo que nadie llama (ninguna
;   direccion 0x6DD1 en los ficheros): mira el estado y el maximo del objeto
;   0xC0C9 a 0xC810
;   0x6dd1..0x6df5  (36 bytes)
DATA_ev92_sin_trazar_6DD1:
	defb 032h,0c9h,0c0h,0cdh,031h,035h,07eh,0b7h,03eh,001h,032h,010h,0c8h,0c0h,03ah,0c9h	; 6dd1  2...15~.>.2...:.
	defb 0c0h,0cdh,05ch,035h,047h,03ah,080h,0ceh,0b8h,03eh,002h,032h,010h,0c8h,0d8h,0afh	; 6de1  ..\5G:...>.2....
	defb 032h,010h,0c8h,0c9h	; 6df1

; ======================================================================
; CODIGO 0x6df5..0x6e06  (17 bytes)
; ======================================================================


ev92_cobra:		; El dinero - DE, se pinta y un cuadro
	ex de,hl			;6df5   ; el precio
	ld hl,(0ce8dh)		;6df6   ; el dinero
	xor a			;6df9   ; sin acarreo
	sbc hl,de		;6dfa   ; - el precio
	ld (0ce8dh),hl		;6dfc   ; guardado
	call ev92_dinero		;6dff   ; se pinta
	call 005bdh		;6e02   ; -> motor espera_cuadro_m | un cuadro
	ret			;6e05   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev92_ceros: El resto del fichero a cero
;   0x6e06..0x7000  (506 bytes)
DATA_ev92_ceros:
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
