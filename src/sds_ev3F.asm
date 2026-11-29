; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - ev3F (se ejecuta en 0x6000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ======================================================================
; CODIGO 0x6000..0x6155  (341 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Acontecimiento 0x3F: la armeria: GUN (11 armas), OPTION (10 opciones), BULLET (balas) y END; cada arma pide un RANK (tabla 0xC0F6); con la variable 0x10DA, el otro vendedor y otros textos  =====
; ----------------------------------------------------------------------
ev3F_entra_1:		; Entrada 1: la armeria (0x64AB)
	ei			;6000
	jp ev3F_armeria		;6001
ev3F_entra_2:		; Entrada 2: la lista de las drogas (0x61D1)
	ei			;6004
	jp ev3F_drogas		;6005
ev3F_borra_c800:		; 0xC800-0xC8FF a 0
	xor a			;6008   ; 0
	ld hl,0c800h		;6009   ; 0xC800
	ld (hl),a			;600c   ; a 0
	ld de,0c801h		;600d   ; DE = HL + 1
	ld bc,000ffh		;6010   ; 255 mas
	ldir		;6013   ; borrado
	ret			;6015   ; vuelve
ev3F_menu_elige:		; Un menu: 0xC802 = los textos (HL), 0xC804 = el sitio (DE), 0xC806 = cuantos (B), 0xC807 = el ancho (C); se pinta (0x602C) y se elige (0x606D)
	ld (0c802h),hl		;6016   ; los textos
	ld (0c804h),de		;6019   ; el sitio
	ld a,b			;601d   ; cuantos
	ld (0c806h),a		;601e   ; 0xC806
	ld a,c			;6021   ; el ancho
	ld (0c807h),a		;6022   ; 0xC807
	call ev3F_menu_pinta		;6025
	call ev3F_menu_mandos		;6028
	ret			;602b   ; vuelve
ev3F_menu_pinta:		; En la pagina 3 borra (0, 0x50) 256 x 16, copia (0xC8, 0xE0) 40 x 16 a (0xD8, 0x50) y escribe los textos 8 a la derecha cada uno; luego a la pantalla (0x60B8)
	ld hl,00050h		;602c   ; HL = el sitio (x, y) (rellena)
	ld bc,00010h		;602f   ; BC = ancho x alto (rellena)
	ld a,022h		;6032   ; A = el byte de color (dos puntos) (rellena)
	ld d,003h		;6034   ; D = la pagina (rellena)
	call 00ed0h		;6036   ; -> motor rellena | se rellena
	ld hl,0c8e0h		;6039   ; HL = desde (x, y) (copia_lmmm)
	ld de,0d850h		;603c   ; DE = a (x, y) (copia_lmmm)
	ld bc,02810h		;603f   ; BC = ancho x alto (copia_lmmm)
	ld a,038h		;6042   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6044   ; -> motor copia_lmmm_nucleo | se copia
	ld de,00050h		;6047   ; (0, 0x50)
	ld a,(0c806h)		;604a   ; cuantos
	ld b,a			;604d   ; B
	ld c,a			;604e   ; C
L_604F:
	push bc			;604f   ; se guarda
	ld a,c			;6050   ; C...
	sub b			;6051   ; A = la entrada (palabra_de_tabla)
	ld hl,(0c802h)		;6052   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6055   ; -> motor palabra_de_tabla_m | HL = el texto
	inc hl			;6058   ; los 2 bytes...
	inc hl			;6059   ; ...de sitio, fuera
	ld a,003h		;605a   ; tipo 3
	ld bc,00f02h		;605c   ; fuente 0x0F, colores 2
	call 0381dh		;605f   ; -> motor L_381D | se escribe
	ld a,d			;6062   ; D...
	add a,008h		;6063   ; ...+ 8
	ld d,a			;6065   ; D
	pop bc			;6066   ; BC
	djnz L_604F		;6067   ; otro
	call ev3F_menu_a_pantalla		;6069
	ret			;606c   ; vuelve
ev3F_menu_mandos:		; Izquierda o derecha mueven 0xC800 con vuelta; el disparo elige (sonido 0x65, sin acarreo); GRAPH: el ultimo y acarreo
	call 00b81h		;606d   ; -> motor lee_mandos_m | los mandos
	ld hl,0c800h		;6070   ; lo elegido
	ld a,(0c01ah)		;6073   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	rra			;6076   ; los bits...
	rra			;6077
	rra			;6078   ; ...de las flechas
	jr c,L_6089		;6079   ; izquierda
	rra			;607b   ; derecha?
	jr c,L_6094		;607c   ; si
	rra			;607e   ; el disparo?
	jr c,L_60AA		;607f   ; si
	rra			;6081   ; GRAPH?
	jr c,L_60B1		;6082   ; si
	call 005bdh		;6084   ; -> motor espera_cuadro_m | un cuadro
	jr ev3F_menu_mandos		;6087
L_6089:
	ld a,(hl)			;6089   ; el elegido
	or a			;608a   ; 0?
	jr nz,L_6091		;608b   ; no
	ld a,(0c806h)		;608d   ; cuantos
	ld (hl),a			;6090   ; a 0xC800
L_6091:
	dec (hl)			;6091   ; - 1
	jr L_60A0		;6092   ; y sigue
L_6094:
	ld a,(0c806h)		;6094   ; cuantos...
	dec a			;6097   ; ...- 1
	ld b,a			;6098   ; B
	ld a,(hl)			;6099   ; el elegido
	cp b			;609a   ; menos?
	jr c,L_609F		;609b   ; si
	ld (hl),0ffh		;609d   ; 0xFF
L_609F:
	inc (hl)			;609f   ; + 1
L_60A0:
	ld a,064h		;60a0   ; el sonido 0x64
	call 00257h		;60a2   ; -> motor L_0257 | se pide
	call ev3F_menu_a_pantalla		;60a5
	jr ev3F_menu_mandos		;60a8
L_60AA:
	ld a,065h		;60aa   ; el sonido 0x65
	call 00257h		;60ac   ; -> motor L_0257 | se pide
	or a			;60af   ; sin acarreo
	ret			;60b0   ; vuelve
L_60B1:
	ld a,(0c806h)		;60b1   ; cuantos...
	dec a			;60b4   ; ...- 1
	ld (hl),a			;60b5   ; el ultimo
	scf			;60b6   ; acarreo
	ret			;60b7   ; vuelve
ev3F_menu_a_pantalla:		; La franja del menu de la pagina 3 a su sitio (0xC804) en la que se ve; espera al VDP; el elegido otra vez con color 0x0102
	ld a,(0c807h)		;60b8   ; el ancho
	ld b,a			;60bb   ; B
	ld c,008h		;60bc   ; 8 de alto
	ld hl,00050h		;60be   ; (0, 0x50)
	ld de,(0c804h)		;60c1   ; DE = a (x, y) (copia_lmmm)
	ld a,(0c028h)		;60c5   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	add a,a			;60c8
	add a,a			;60c9
	add a,a			;60ca
	add a,a			;60cb
	and 030h		;60cc
	or 0c0h		;60ce   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;60d0   ; -> motor copia_lmmm_nucleo
	call 00dc2h		;60d3   ; -> motor L_0DC2 | espera al VDP
	ld a,(0c800h)		;60d6   ; A = la entrada (palabra_de_tabla)
	ld hl,(0c802h)		;60d9   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;60dc   ; -> motor palabra_de_tabla_m | HL = el suyo
	ld bc,00102h		;60df   ; colores
	call 037d9h		;60e2   ; -> motor L_37D9 | se escribe
	ret			;60e5   ; vuelve
ev3F_precio_pinta:		; El precio del objeto 0xC0C9 (0xC052 con el ajuste) en (0x10, 0xA8) o, sin objeto, la franja borrada; luego el dinero
	ld a,(0c0c9h)		;60e6   ; el objeto
	ld de,010a8h		;60e9   ; (0x10, 0xA8)
	cp 0ffh		;60ec   ; ninguno?
	jr z,ev3F_precio_borra		;60ee   ; si: borra
	call 03544h		;60f0   ; -> motor L_3544 | su precio
	call ev3F_ajuste		;60f3   ; el ajuste
	call L_60FF		;60f6   ; se pinta
ev3F_dinero:		; El dinero en (0xB8, 0xA8); desde 0x60FF, HL en decimal detras de la letra 0xE2 en DE (5 cifras)
	ld hl,(0ce8dh)		;60f9   ; HL = 0xCE8D dinero (el dinero (16 bits y uno mas))
	ld de,0b8a8h		;60fc   ; (0xB8, 0xA8)
L_60FF:
	push de			;60ff   ; se guarda
	ex de,hl			;6100   ; a DE
	call 00b68h		;6101   ; -> motor hl_a_bcd | en decimal
	ld a,e			;6104   ; E
	ld (0c808h),a		;6105   ; 0xC808
	ld a,d			;6108   ; D
	ld (0c809h),a		;6109   ; 0xC809
	ld a,c			;610c   ; C
	ld (0c80ah),a		;610d   ; 0xC80A
	pop de			;6110   ; el sitio
	call ev3F_letra_e2		;6111
	ld hl,0c80ah		;6114   ; las cifras
	call 02fdeh		;6117   ; -> motor L_2FDE | 5 cifras
	ret			;611a   ; vuelve
ev3F_precio_borra:		; La franja del precio borrada (48 x 8 en (0x10, 0xA8)) y el dinero
	call 01d17h		;611b   ; -> motor L_1D17 | la ventana
	ld hl,010a8h		;611e   ; HL = el sitio (x, y) (rellena)
	ld bc,03008h		;6121   ; BC = ancho x alto (rellena)
	ld a,(0c028h)		;6124   ; la que se ve
	ld d,a			;6127   ; D = la pagina (rellena)
	ld a,022h		;6128   ; A = el byte de color (dos puntos) (rellena)
	call 00ed0h		;612a   ; -> motor rellena | se rellena
	jr ev3F_dinero		;612d   ; el dinero
ev3F_letra_e2:		; Espera al VDP; la letra 0xE2 con color 2 en DE y D + 8
	call 00dc2h		;612f   ; -> motor L_0DC2 | espera al VDP
	ld a,(0c028h)		;6132   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld b,a			;6135   ; B
	ld a,0e2h		;6136   ; la letra 0xE2
	ld c,002h		;6138   ; color 2
	call 03783h		;613a   ; -> motor letra_fuente_1_nucleo | se pinta
	ld a,d			;613d   ; D...
	add a,008h		;613e   ; ...+ 8
	ld d,a			;6140   ; D
	ret			;6141   ; vuelve
ev3F_ficha_de:		; La ventana y la ficha del objeto 0xC0C9 (texto de 0x721E) si no es 0xFF
	call 01d17h		;6142   ; -> motor L_1D17 | la ventana
	ld a,(0c0c9h)		;6145   ; el objeto
	cp 0ffh		;6148   ; 0xFF?
	ret z			;614a   ; si: vuelve
	ld hl,0721eh		;614b   ; las fichas
	call 00a28h		;614e   ; -> motor palabra_a_de | DE = la suya
	call 01ab4h		;6151   ; -> motor L_1AB4 | se escribe
	ret			;6154   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev3F_textos_abajo: Los textos de abajo (0x6155) y al salir (0x615F)
;   0x6155..0x6169  (20 bytes)
DATA_ev3F_textos_abajo:
	defb 0ffh,00ah,001h,000h,0ffh,006h,0ffh,00dh,0ffh,000h,0ffh,00ch,0ffh,000h,0ffh,00ch	; 6155  ................
	defb 0ffh,01dh,0ffh,000h	; 6165

; ======================================================================
; CODIGO 0x6169..0x61eb  (130 bytes)
; ======================================================================


ev3F_se_puede:		; 0xC0C9 = A; 0xC810 = 1 si el dinero no llega al precio (0xC052); 2 si la cuenta llega al maximo (0xC0B0); 0 si se puede
	ld (0c0c9h),a		;6169   ; el objeto
	call 03544h		;616c   ; -> motor L_3544 | su precio
	ex de,hl			;616f   ; a DE
	ld hl,(0ce8dh)		;6170   ; el dinero
	call ev3F_compara		;6173   ; contra el precio
	ld a,001h		;6176   ; 1
	ld (0c810h),a		;6178   ; sin dinero
	ret c			;617b   ; menos: vuelve
	ld a,(0c0c9h)		;617c   ; el objeto
	call 03549h		;617f   ; -> motor L_3549 | su maximo
	ex de,hl			;6182   ; a DE
	ld a,(0c0c9h)		;6183   ; el objeto
	call 03531h		;6186   ; -> motor entrada_c3a0 | su entrada
	inc hl			;6189   ; +1
	ld a,(hl)			;618a   ; el bajo
	inc hl			;618b   ; +2
	ld h,(hl)			;618c   ; el alto
	ld l,a			;618d   ; L
	call ev3F_compara		;618e   ; contra el maximo
	ld a,002h		;6191   ; 2
	ld (0c810h),a		;6193   ; lleno
	ret nc			;6196   ; llega: vuelve
	xor a			;6197
	ld (0c810h),a		;6198
	ret			;619b
ev3F_rango:		; 0xC0C9 = A; 0xC810 = 1 si ya lo tiene (estado no 0); 2 si el RANK (0xCE80) es menor que el suyo (tabla 0xC0F6); 0 si se puede
	ld (0c0c9h),a		;619c   ; el objeto
	call 03531h		;619f   ; -> motor entrada_c3a0 | su entrada
	ld a,(hl)			;61a2   ; el estado
	or a			;61a3   ; 0?
	ld a,001h		;61a4   ; 1
	ld (0c810h),a		;61a6   ; ya lo tiene
	ret nz			;61a9   ; no 0: vuelve
	ld a,(0c0c9h)		;61aa   ; el objeto
	call 0355ch		;61ad   ; -> motor L_355C | el RANK que pide
	ld b,a			;61b0   ; B
	ld a,(0ce80h)		;61b1   ; el RANK
	cp b			;61b4   ; contra el que pide
	ld a,002h		;61b5   ; 2
	ld (0c810h),a		;61b7   ; sin RANK
	ret c			;61ba   ; menos: vuelve
	xor a			;61bb   ; 0
	ld (0c810h),a		;61bc   ; se puede
	ret			;61bf   ; vuelve
ev3F_cobra:		; El dinero - DE, se pinta y un cuadro
	ex de,hl			;61c0   ; el precio
	ld hl,(0ce8dh)		;61c1   ; HL = 0xCE8D dinero (el dinero (16 bits y uno mas))
	xor a			;61c4   ; sin acarreo
	sbc hl,de		;61c5   ; - el precio
	ld (0ce8dh),hl		;61c7   ; 0xCE8D dinero = HL (el dinero (16 bits y uno mas))
	call ev3F_dinero		;61ca
	call 005bdh		;61cd   ; -> motor espera_cuadro_m
	ret			;61d0
ev3F_drogas:		; La lista 0x61EB (las drogas 0x16-0x18) en (0x70, 0x70) y el dinero a las variables 0x208D y 0x208E
	ld hl,061ebh		;61d1   ; la lista
	ld de,07070h		;61d4   ; (0x70, 0x70)
	call ev3F_lista		;61d7   ; se compra
	ld bc,0ce8dh		;61da   ; el dinero
	ld de,0208dh		;61dd   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	ld a,(bc)			;61e0   ; A = el valor (pon_variable)
	call 018e1h		;61e1   ; -> motor pon_variable | se pone
	inc bc			;61e4   ; el alto
	inc de			;61e5   ; 0x208E
	ld a,(bc)			;61e6   ; A = el valor (pon_variable)
	call 018e1h		;61e7   ; -> motor pon_variable | se pone
	ret			;61ea   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev3F_drogas_lista: Las drogas que se venden: 0x16, 0x17, 0x18 y el
;   final
;   0x61eb..0x61ef  (4 bytes)
DATA_ev3F_drogas_lista:
	defb 016h,017h,018h,0ffh	; 61eb

; ======================================================================
; CODIGO 0x61ef..0x627b  (140 bytes)
; ======================================================================


ev3F_lista:		; Una lista de compra: 0xC884 = los objetos (HL), 0xC886 = el sitio de la ventana (DE); 0xC893 = la variable 0x11A0; en la pagina 3 las figuras, END y el marco, copia de respaldo; la ventana, el cursor, el precio y la ficha; izquierda/derecha (4 casillas), el disparo compra o, en END, sale
	ei			;61ef   ; interrupciones
	push hl			;61f0   ; se guardan
	push de			;61f1
	call ev3F_borra_c880		;61f2
	pop de			;61f5   ; se recuperan
	pop hl			;61f6
	ld (0c884h),hl		;61f7   ; los objetos
	ld (0c886h),de		;61fa   ; el sitio
	ld a,(0c028h)		;61fe   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 001h		;6201   ; 0 o 1
	ld (0c160h),a		;6203   ; 0xC160 pagina_cifras = A (la pagina donde se escriben las cifras)
	call 01d17h		;6206   ; -> motor L_1D17 | la ventana
	ld de,011a0h		;6209   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;620c   ; -> motor lee_variable | se lee
	ld (0c893h),a		;620f   ; 0xC893
	ld hl,00050h		;6212   ; HL = el sitio (x, y) (rellena)
	ld bc,07020h		;6215   ; BC = ancho x alto (rellena)
	ld a,022h		;6218   ; A = el byte de color (dos puntos) (rellena)
	ld d,003h		;621a   ; D = la pagina (rellena)
	call 00ed0h		;621c   ; -> motor rellena | se rellena
	call ev3F_figuras		;621f
	ld hl,0627bh		;6222   ; END
	ld de,05060h		;6225   ; (0x50, 0x60)
	ld a,003h		;6228   ; pagina 3
	call 0380fh		;622a   ; -> motor L_380F | se escribe
	ld de,06155h		;622d   ; el texto de abajo
	call 01ab4h		;6230   ; -> motor L_1AB4 | se escribe
	ld hl,00050h		;6233   ; (0, 0x50)
	ld de,07020h		;6236   ; 112 x 32
	ld c,003h		;6239   ; C = color (marco)
	ld a,003h		;623b   ; A = la pagina (marco)
	call 00ea2h		;623d   ; -> motor marco_nucleo | el marco
	ld hl,00050h		;6240   ; HL = desde (x, y) (copia_hmmm)
	ld de,07050h		;6243   ; DE = a (x, y) (copia_hmmm)
	ld bc,07020h		;6246   ; BC = ancho x alto (copia_hmmm)
	ld a,00fh		;6249   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 00f0ch		;624b   ; -> motor copia_hmmm_nucleo | el respaldo
	call L_62CC		;624e
	call ev3F_ventana_abre		;6251
	call ev3F_precio_pinta		;6254
	call ev3F_ficha_lista		;6257
	call 005bdh		;625a   ; -> motor espera_cuadro_m | un cuadro
L_625D:
	call 00b81h		;625d   ; -> motor lee_mandos_m | los mandos
	ld hl,0c880h		;6260   ; el cursor
	ld a,(0c01ah)		;6263   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	and 03ch		;6266   ; bits 2-5
	rra			;6268   ; los bits...
	rra			;6269
	rra			;626a   ; ...de las flechas
	jr c,$+20		;626b   ; izquierda: 0x627F
	rra			;626d   ; derecha?
	jr c,$+31		;626e   ; si: 0x628D
	rra			;6270   ; el disparo?
	jr c,$+58		;6271
	rra			;6273   ; GRAPH?
	jr c,$+76		;6274
L_6276:
	call 005bdh		;6276   ; -> motor espera_cuadro_m | un cuadro
	jr L_625D		;6279   ; otra

; ----------------------------------------------------------------------
; DATOS ev3F_end: END en la letra del juego y el final
;   0x627b..0x627f  (4 bytes)
DATA_ev3F_end:
	defb 05eh,067h,05dh,0ffh	; 627b

; ======================================================================
; CODIGO 0x627f..0x62f5  (118 bytes)
; ======================================================================


ev3F_lista_izquierda:		; El cursor - 1 (de 0 al 3), el sonido 0x64 y se repinta
	ld a,(hl)			;627f   ; el cursor
	or a			;6280   ; 0?
	jr nz,L_6285		;6281   ; no
	ld (hl),004h		;6283   ; 4
L_6285:
	dec (hl)			;6285   ; - 1
	ld a,064h		;6286   ; el sonido 0x64
	call 00257h		;6288   ; -> motor L_0257 | se pide
	jr L_629A		;628b   ; se repinta
ev3F_lista_derecha:		; El cursor + 1 (del 3 al 0), el sonido 0x64; la ventana, el cursor, el precio, la ventana a la pantalla y la ficha
	ld a,(hl)			;628d   ; el cursor
	cp 003h		;628e   ; 3?
	jr c,L_6294		;6290   ; menos
	ld (hl),0ffh		;6292   ; 0xFF
L_6294:
	inc (hl)			;6294   ; + 1
	ld a,064h		;6295   ; el sonido 0x64
	call 00257h		;6297   ; -> motor L_0257 | se pide
L_629A:
	call 01d17h		;629a   ; -> motor L_1D17 | la ventana
	call L_62CC		;629d
	call ev3F_precio_pinta		;62a0
	call ev3F_a_pantalla		;62a3
	call ev3F_ficha_lista		;62a6
	jr $-51		;62a9
ev3F_lista_disparo:		; El sonido 0x65; en END sale (0x62C0); si no, el cursor, a la pantalla y se compra (0x6396)
	ld a,065h		;62ab   ; el sonido 0x65
	call 00257h		;62ad   ; -> motor L_0257 | se pide
	ld a,(hl)			;62b0   ; el cursor
	cp 003h		;62b1   ; END?
	jr z,ev3F_lista_sale		;62b3   ; si: sale
	call L_62CF		;62b5   ; el cursor
	call ev3F_a_pantalla		;62b8   ; a la pantalla
	call ev3F_compra_lista		;62bb   ; se compra
	jr $-72		;62be   ; a los mandos
ev3F_lista_sale:		; El texto 0x615F, la ventana se cierra y un cuadro
	ld de,0615fh		;62c0
	call 01ab4h		;62c3   ; -> motor L_1AB4
	call ev3F_ventana_cierra		;62c6
	jp 005bdh		;62c9   ; -> motor espera_cuadro_m
L_62CC:
	call ev3F_respaldo		;62cc
L_62CF:
	ld a,(0c880h)		;62cf   ; A = la entrada (byte_de_tabla)
	ld hl,(0c884h)		;62d2   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;62d5   ; -> motor byte_de_tabla_m | el suyo
	ld (0c0c9h),a		;62d8   ; 0xC0C9
	ld de,01414h		;62db   ; 20 x 20
	ld a,(0c880h)		;62de   ; el cursor
	cp 003h		;62e1   ; END?
	jr nz,L_62E8		;62e3   ; no
	ld de,01a0bh		;62e5   ; 26 x 11
L_62E8:
	ld hl,062f5h		;62e8   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;62eb   ; -> motor palabra_de_tabla_m | HL = el suyo
	ld c,005h		;62ee   ; C = color (marco)
	ld a,003h		;62f0   ; A = la pagina (marco)
	jp 00ea2h		;62f2   ; -> motor marco_nucleo | el marco

; ----------------------------------------------------------------------
; DATOS ev3F_cursor_sitios: Los sitios (x, y) del cursor en la pagina 3: los
;   tres objetos y END
;   0x62f5..0x62fd  (8 bytes)
DATA_ev3F_cursor_sitios:
	defb 056h,076h,056h,08eh,056h,0a6h,05fh,0c0h	; 62f5  VvV.V._.

; ======================================================================
; CODIGO 0x62fd..0x6383  (134 bytes)
; ======================================================================


ev3F_ventana_abre:		; La ventana de la lista (de (0x70, 0x50) de la pagina 3, 112 x 32) se abre en 0xC886 (0x28EE)
	ld a,(0c028h)		;62fd   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld l,a			;6300   ; L
	ld h,003h		;6301   ; H = 3
	ld c,003h		;6303   ; C = 3
	exx			;6305   ; los alternos
	ld hl,07050h		;6306   ; (0x70, 0x50)
	ld de,(0c886h)		;6309   ; a su sitio
	ld bc,07020h		;630d   ; 112 x 32
	ld a,020h		;6310   ; 0x20
	call 028eeh		;6312   ; -> motor ventana_abre_c | se abre
	ret			;6315   ; vuelve
ev3F_ventana_cierra:		; La ventana se cierra con la otra pagina (0x2907)
	ld a,(0c028h)		;6316   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld l,a			;6319   ; L
	xor 001h		;631a   ; la otra
	ld h,a			;631c   ; H
	ld c,003h		;631d   ; C = 3
	exx			;631f   ; los alternos
	ld hl,(0c886h)		;6320   ; su sitio
	ld de,(0c886h)		;6323   ; su sitio
	ld bc,07020h		;6327   ; 112 x 32
	ld a,020h		;632a   ; 0x20
	call 02907h		;632c   ; -> motor ventana_cierra_c | se cierra
	ret			;632f   ; vuelve
ev3F_a_pantalla:		; HMMM de (0x70, 0x50) de la pagina 3, 112 x 32, a la ventana (0xC886) en la que se ve
	ld hl,07050h		;6330   ; HL = desde (x, y) (copia_hmmm)
	ld de,(0c886h)		;6333   ; DE = a (x, y) (copia_hmmm)
	ld bc,07020h		;6337   ; BC = ancho x alto (copia_hmmm)
	ld a,(0c028h)		;633a   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	add a,a			;633d   ; x 4
	add a,a			;633e
	and 00ch		;633f   ; destino
	or 003h		;6341   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	jp 00f0ch		;6343   ; -> motor copia_hmmm_nucleo | HMMM
ev3F_respaldo:		; HMMM de (0, 0x50) a (0x70, 0x50) en la pagina 3, 112 x 32
	ld hl,00050h		;6346   ; HL = desde (x, y) (copia_hmmm)
	ld de,07050h		;6349   ; DE = a (x, y) (copia_hmmm)
	ld bc,07020h		;634c   ; BC = ancho x alto (copia_hmmm)
	ld a,00fh		;634f   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	jp 00f0ch		;6351   ; -> motor copia_hmmm_nucleo | HMMM
ev3F_figuras:		; Las figuras de los 3 objetos de la lista (16 x 16) en la pagina 3 desde (0x08, 0x58), 24 a la derecha cada una
	ld b,003h		;6354   ; 3
	ld de,00858h		;6356   ; (0x08, 0x58)
L_6359:
	push bc			;6359   ; se guardan
	push de			;635a
	ld a,003h		;635b   ; la casilla...
	sub b			;635d   ; A = la entrada (byte_de_tabla)
	ld hl,(0c884h)		;635e   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;6361   ; -> motor byte_de_tabla_m | el suyo
	or a			;6364   ; 0?
	jr z,L_6374		;6365   ; si: la siguiente
	push de			;6367   ; se guarda
	call 0353bh		;6368   ; -> motor L_353B | de donde
	pop de			;636b   ; el sitio
	ld bc,01010h		;636c   ; BC = ancho x alto (copia_lmmm)
	ld a,0f8h		;636f   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6371   ; -> motor copia_lmmm_nucleo | se copia
L_6374:
	pop de			;6374   ; DE
	ld a,d			;6375   ; x...
	add a,018h		;6376   ; ...+ 24
	ld d,a			;6378   ; D
	pop bc			;6379   ; BC
	djnz L_6359		;637a   ; otra
	ret			;637c   ; vuelve
ev3F_compara:		; HL contra DE: Z si son iguales, acarreo si HL es menor
	ld a,h			;637d   ; H
	cp d			;637e   ; contra D
	ret nz			;637f   ; distintos: vuelve
	ld a,l			;6380   ; L
	cp e			;6381   ; contra E
	ret			;6382   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev3F_sin_trazar_6383: 19 bytes de codigo que nadie llama (ninguna
;   direccion 0x6383 en los ficheros): A con los nibbles cambiados (el mismo
;   de 0x6904 de 0x92)
;   0x6383..0x6396  (19 bytes)
DATA_ev3F_sin_trazar_6383:
	defb 0c5h,047h,01fh,01fh,01fh,01fh,0e6h,00fh,04fh,078h,087h,087h,087h,087h,0e6h,0f0h	; 6383  .G......Ox......
	defb 0b1h,0c1h,0c9h	; 6393

; ======================================================================
; CODIGO 0x6396..0x644b  (181 bytes)
; ======================================================================


ev3F_compra_lista:		; Comprar el objeto del cursor de la lista: lleno (0x63E4), sin dinero (0x63EC) o se paga (0x6429) y se suma (0x6436); la ventana y la ficha
	call ev3F_cabe		;6396   ; cabe?
	jr nc,ev3F_lista_lleno		;6399   ; no: lleno
	call ev3F_precio		;639b   ; hay dinero?
	jr c,ev3F_lista_sin_dinero		;639e   ; no
	call ev3F_paga		;63a0   ; se paga
	call ev3F_suma		;63a3   ; se suma
	call 01d17h		;63a6   ; -> motor L_1D17 | la ventana
	jp ev3F_ficha_lista		;63a9   ; la ficha
ev3F_precio:		; DE = el precio del objeto (tabla 0xC052, con el ajuste); el dinero contra el
	call ev3F_objeto		;63ac
	call 03544h		;63af   ; -> motor L_3544
	call ev3F_ajuste		;63b2
	ld e,l			;63b5
	ld d,h			;63b6
	ld hl,(0ce8dh)		;63b7   ; HL = 0xCE8D dinero (el dinero (16 bits y uno mas))
	jp ev3F_compara		;63ba
ev3F_objeto:		; 0xC0C9 = el objeto del cursor
	ld a,(0c880h)		;63bd   ; A = la entrada (byte_de_tabla)
	ld hl,(0c884h)		;63c0   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;63c3   ; -> motor byte_de_tabla_m | el suyo
	ld (0c0c9h),a		;63c6   ; 0xC0C9
	ret			;63c9   ; vuelve
ev3F_ajuste:		; Con 0xC893 (la variable 0x11A0): sin la variable 0x1125, el precio + 20; con ella, 25
	ld a,(0c893h)		;63ca   ; 0xC893
	or a			;63cd   ; 0?
	ret z			;63ce   ; si: vuelve
	push de			;63cf   ; se guarda
	ld de,01125h		;63d0   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;63d3   ; -> motor lee_variable | se lee
	pop de			;63d6   ; DE
	or a			;63d7   ; 0?
	jr nz,L_63E0		;63d8   ; no: 25
	ld a,014h		;63da   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;63dc   ; -> motor suma_a_hl_m | + 20
	ret			;63df   ; vuelve
L_63E0:
	ld hl,00019h		;63e0   ; 25
	ret			;63e3   ; vuelve
ev3F_lista_lleno:		; La ventana y el texto 0x6FD8
	call 01d17h		;63e4   ; -> motor L_1D17 | la ventana
	ld de,06fd8h		;63e7   ; el texto
	jr L_63FE		;63ea   ; y sigue
ev3F_lista_sin_dinero:		; La ventana y el texto 0x6FC2 (0x6FF6 con la variable 0x1043); el cursor, a la pantalla, un cuadro, el sonido 0x92, el texto y la ficha (0x648B)
	call 01d17h		;63ec   ; -> motor L_1D17 | la ventana
	ld de,01043h		;63ef   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;63f2   ; -> motor lee_variable | se lee
	or a			;63f5   ; 0?
	ld de,06fc2h		;63f6
	jr z,L_63FE		;63f9   ; si
	ld de,06ff6h		;63fb
L_63FE:
	push de			;63fe   ; se guarda
	call L_62CF		;63ff   ; el cursor
	call ev3F_a_pantalla		;6402
	call 005bdh		;6405   ; -> motor espera_cuadro_m | un cuadro
	ld a,092h		;6408   ; el sonido 0x92
	call 00257h		;640a   ; -> motor L_0257 | se pide
	pop de			;640d   ; el texto
	call 01ab4h		;640e   ; -> motor L_1AB4 | se escribe
	jr $+122		;6411   ; la ficha (0x648B)
ev3F_cabe:		; BC = +1 de su entrada; HL = la cuenta, DE = el maximo (0xC0B0): acarreo si cabe
	call ev3F_objeto		;6413
	push af			;6416   ; se guarda
	call 03531h		;6417   ; -> motor entrada_c3a0 | su entrada
	inc hl			;641a   ; +1
	ld c,l			;641b   ; C
	ld b,h			;641c   ; B
	ld e,(hl)			;641d   ; la cuenta
	inc hl			;641e
	ld d,(hl)			;641f
	pop af			;6420   ; el objeto
	call 03549h		;6421   ; -> motor L_3549 | su maximo
	ex de,hl			;6424   ; HL = la cuenta
	call ev3F_compara		;6425
	ret			;6428
ev3F_paga:		; El dinero - DE, se pinta y un cuadro
	xor a			;6429   ; sin acarreo
	sbc hl,de		;642a   ; - el precio
	ld (0ce8dh),hl		;642c   ; guardado
	call ev3F_precio_pinta		;642f   ; se pinta
	call 005bdh		;6432   ; -> motor espera_cuadro_m | un cuadro
	ret			;6435   ; vuelve
ev3F_suma:		; Salta por el estado del objeto (bits 0-1, tabla 0x644B): 0 o 1 se queda en 1 y una mas, con la bandera 0x1400 + objeto; 2 se queda en 2 y una mas; 3 nada
	ld a,(0c880h)		;6436   ; A = la entrada (byte_de_tabla)
	ld hl,(0c884h)		;6439   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;643c   ; -> motor byte_de_tabla_m | el suyo
	ld (0c0c9h),a		;643f   ; 0xC0C9
	call 03531h		;6442   ; -> motor entrada_c3a0 | su entrada
	ld a,(hl)			;6445   ; el estado
	and 003h		;6446   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;6448   ; -> motor salta_tabla_m | se salta

; ----------------------------------------------------------------------
; DATOS ev3F_suma_saltos: Tabla de saltos por el estado: 0x6453, 0x6453,
;   0x6472, 0x647C
;   0x644b..0x6453  (8 bytes)
DATA_ev3F_suma_saltos:
	defb 053h,064h,053h,064h,072h,064h,07ch,064h	; 644b  SdSdrd|d

; ======================================================================
; CODIGO 0x6453..0x647d  (42 bytes)
; ======================================================================


L_6453:
	ld a,(0c0c9h)		;6453   ; el objeto
	call 03531h		;6456   ; -> motor entrada_c3a0 | su entrada
	ld (hl),001h		;6459   ; lo tiene
L_645B:
	inc hl			;645b   ; +1
	ld c,(hl)			;645c   ; la cuenta
	inc hl			;645d
	ld b,(hl)			;645e
	inc bc			;645f   ; + 1
	ld (hl),b			;6460   ; guardada
	dec hl			;6461
	ld (hl),c			;6462
	ld de,01400h		;6463   ; 0x1400...
	ld a,(0c0c9h)		;6466   ; ...+ el objeto
	call 009fah		;6469   ; -> motor suma_a_de_m | la bandera
	ld a,001h		;646c   ; A = el valor (pon_variable)
	call 018e1h		;646e   ; -> motor pon_variable | se pone
	ret			;6471   ; vuelve
L_6472:
	ld a,(0c0c9h)		;6472   ; el objeto
	call 03531h		;6475   ; -> motor entrada_c3a0 | su entrada
	ld (hl),002h		;6478   ; sin poner
	jr L_645B		;647a   ; a la cuenta
L_647C:
	ret			;647c   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev3F_sin_trazar_647D: 14 bytes de codigo que nadie llama: HL = la
;   primera ranura de opciones libre (el mismo de 0x69FE de 0x92)
;   0x647d..0x648b  (14 bytes)
DATA_ev3F_sin_trazar_647D:
	defb 006h,003h,021h,054h,0c1h,023h,07eh,0feh,0ffh,0c8h,010h,0f9h,037h,0c9h	; 647d  ..!T.#~.....7.

; ======================================================================
; CODIGO 0x648b..0x64ff  (116 bytes)
; ======================================================================


ev3F_ficha_lista:		; La ficha del objeto del cursor (texto de 0x721E) si no es 0xFF
	call ev3F_objeto		;648b
	cp 0ffh		;648e   ; 0xFF?
	jr z,L_649C		;6490   ; si: vuelve
	ld hl,0721eh		;6492   ; las fichas
	call 00a28h		;6495   ; -> motor palabra_a_de | DE = la suya
	call 01ab4h		;6498   ; -> motor L_1AB4 | se escribe
	ret			;649b   ; vuelve
L_649C:
	ret			;649c
ev3F_borra_c880:		; 0xC880-0xC89F a 0
	xor a			;649d   ; 0
	ld hl,0c880h		;649e   ; 0xC880
	ld (hl),a			;64a1   ; a 0
	ld de,0c881h		;64a2   ; DE = HL + 1
	ld bc,0001fh		;64a5   ; 31 mas
	ldir		;64a8   ; borrado
	ret			;64aa
ev3F_armeria:		; 0xC160 = la pagina; 0xC0D2/0xC0CD = 2; 0xC800-0xC8FF a 0; las listas (0x6563); la variable 0x10B4 = 1; el saludo 0x6155 y el dinero; luego el menu (0x64D0)
	ld a,(0c028h)		;64ab   ; la que se ve
	and 001h		;64ae   ; 0 o 1
	ld (0c160h),a		;64b0   ; la de las cifras
	ld a,002h		;64b3   ; 2
	ld (0c0d2h),a		;64b5   ; 0xC0D2
	ld (0c0cdh),a		;64b8   ; 0xC0CD
	call ev3F_borra_c800		;64bb   ; 0xC800-0xC8FF a 0
	call ev3F_listas		;64be   ; las listas
	call ev3F_10b4_1		;64c1   ; la variable 0x10B4 = 1
	call 01d17h		;64c4   ; -> motor L_1D17 | la ventana
	ld de,06155h		;64c7   ; el saludo
	call 01ab4h		;64ca   ; -> motor L_1AB4 | se escribe
	call ev3F_dinero		;64cd   ; el dinero
ev3F_menu:		; El texto 0x6DF4 (0x6EF3 con 0xC816) y el menu GUN / OPTION / BULLET / END (0x6516 en (0x28, 0xBC)); 0xC80F = lo elegido y se salta por 0x64FF
	call 01d17h		;64d0   ; -> motor L_1D17 | la ventana
	ld de,06df4h		;64d3   ; el texto
	ld a,(0c816h)		;64d6   ; 0xC816
	or a			;64d9   ; 0?
	jr z,L_64DF		;64da   ; si
	ld de,06ef3h		;64dc   ; el otro
L_64DF:
	call 01ab4h		;64df   ; -> motor L_1AB4 | se escribe
	ld hl,06516h		;64e2   ; el menu
	ld de,028bch		;64e5   ; (0x28, 0xBC)
	ld bc,004a8h		;64e8   ; 4, ancho 0xA8
	call ev3F_menu_elige		;64eb   ; se elige
	call 01d17h		;64ee   ; -> motor L_1D17 | la ventana
	ld a,(0c800h)		;64f1   ; lo elegido
	and 003h		;64f4   ; A = la entrada de la tabla (salta_tabla)
	ld (0c80fh),a		;64f6   ; 0xC80F
	ld hl,064ffh		;64f9   ; la tabla
	call 009ffh		;64fc   ; -> motor salta_tabla_m | se salta

; ----------------------------------------------------------------------
; DATOS ev3F_menu_saltos: GUN 0x65A5, OPTION 0x65D6, BULLET 0x6607, END 0x6631
;   0x64ff..0x6507  (8 bytes)
DATA_ev3F_menu_saltos:
	defb 0a5h,065h,0d6h,065h,007h,066h,031h,066h	; 64ff  .e.e.f1f

; ======================================================================
; CODIGO 0x6507..0x6516  (15 bytes)
; ======================================================================


ev3F_10b4_0:		; La variable 0x10B4 = 0
	ld de,010b4h		;6507   ; la variable 0x10B4
	xor a			;650a   ; 0
	jr L_6512		;650b   ; y sigue
ev3F_10b4_1:		; La variable 0x10B4 = 1
	ld de,010b4h		;650d   ; la variable 0x10B4
	ld a,001h		;6510   ; 1
L_6512:
	call 018e1h		;6512   ; -> motor pon_variable | se pone
	ret			;6515   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev3F_menu_textos: Las 5 palabras del menu y sus textos con el sitio
;   delante: GUN, OPTION, BULLET, END (0x653A sin sitio) y una vacia
;   0x6516..0x6540  (42 bytes)
DATA_ev3F_menu_textos:
	defb 020h,065h,026h,065h,02fh,065h,038h,065h,03eh,065h,028h,0bch,060h,06eh,067h,0ffh	; 6516   e&e/e8e>e(.`ng.
	defb 048h,0bch,068h,069h,06dh,062h,068h,067h,0ffh,080h,0bch,05bh,06eh,065h,065h,05eh	; 6526  H.himbhg...[nee^
	defb 06dh,0ffh,0b8h,0bch,05eh,067h,05dh,0ffh,0ffh,0ffh	; 6536  m...^g]...

; ======================================================================
; CODIGO 0x6540..0x6655  (277 bytes)
; ======================================================================


ev3F_vendedor:		; HMMM de 56 x 56 de la pagina 2: (0x70, 0x60) a (0xB0, 0x10); con 0xC816, (0x00, 0x98) a (0x38, 0x30); un cuadro
	ld hl,07060h		;6540   ; desde (0x70, 0x60)
	ld de,0b010h		;6543   ; a (0xB0, 0x10)
	ld a,(0c816h)		;6546   ; 0xC816
	or a			;6549   ; 0?
	jr z,L_6552		;654a   ; si
	ld hl,00098h		;654c   ; desde (0x00, 0x98)
	ld de,03830h		;654f   ; a (0x38, 0x30)
L_6552:
	ld bc,03838h		;6552   ; BC = ancho x alto (copia_hmmm)
	ld a,(0c028h)		;6555   ; la que se ve
	add a,a			;6558   ; x 4
	add a,a			;6559
	or 002h		;655a   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 00f0ch		;655c   ; -> motor copia_hmmm_nucleo | HMMM
	call 005bdh		;655f   ; -> motor espera_cuadro_m | un cuadro
	ret			;6562   ; vuelve
ev3F_listas:		; En 0xC860 las 11 armas de 0x6655 (0xFF las que ya se tienen) y un 0xFF; en 0xC86C las 10 opciones de 0x6660 y dos 0xFF; 0xC816 = la variable 0x10DA
	ld hl,0c860h		;6563   ; 0xC860
	ld bc,00b0bh		;6566   ; 11
L_6569:
	push bc			;6569   ; se guardan
	push hl			;656a
	ld a,c			;656b   ; la casilla...
	sub b			;656c   ; A = la entrada (byte_de_tabla)
	ld hl,06655h		;656d   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;6570   ; -> motor byte_de_tabla_m | la suya
	ld (0c808h),a		;6573   ; 0xC808
	call 03531h		;6576   ; -> motor entrada_c3a0 | su entrada
	ld a,(hl)			;6579   ; el estado
	or a			;657a   ; 0?
	ld a,(0c808h)		;657b   ; el arma
	jr z,L_6582		;657e   ; si: se vende
	ld a,0ffh		;6580   ; no: 0xFF
L_6582:
	pop hl			;6582   ; HL
	ld (hl),a			;6583   ; a la lista
	inc hl			;6584   ; siguiente
	pop bc			;6585   ; BC
	djnz L_6569		;6586   ; otra
	ld (hl),0ffh		;6588   ; el final
	ld hl,06660h		;658a   ; las opciones
	ld de,0c86ch		;658d   ; a 0xC86C
	ld bc,0000ah		;6590   ; 10
	ldir		;6593   ; copiadas
	ex de,hl			;6595   ; detras
	ld (hl),0ffh		;6596   ; 0xFF
	inc hl			;6598   ; siguiente
	ld (hl),0ffh		;6599   ; 0xFF
	ld de,010dah		;659b   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;659e   ; -> motor lee_variable | se lee
	ld (0c816h),a		;65a1   ; 0xC816
	ret			;65a4   ; vuelve
ev3F_gun:		; GUN: el marco y el titulo, las 11 figuras (24 x 16) con sus precios (5 cifras), el dinero y la rejilla (0x67D8); la pantalla de antes y el menu
	call ev3F_titulo		;65a5   ; marco y titulo
	ld a,00bh		;65a8   ; 11
	ld hl,0c860h		;65aa   ; la lista
	ld de,0666ah		;65ad   ; los sitios
	ld bc,01810h		;65b0   ; 24 x 16
	call ev3F_figuras_rejilla		;65b3   ; las figuras
	ld a,00bh		;65b6   ; 11
	ld hl,0c860h		;65b8   ; la lista
	ld de,0666ah		;65bb   ; los sitios
	ld b,005h		;65be   ; 5 cifras
	call ev3F_precios		;65c0   ; los precios
	call ev3F_dinero		;65c3   ; el dinero
	ld a,00bh		;65c6   ; 11
	ld hl,0c860h		;65c8   ; la lista
	ld de,0666ah		;65cb   ; los sitios
	ld bc,01810h		;65ce   ; 24 x 16
	call ev3F_rejilla		;65d1   ; se elige
	jr ev3F_restaura		;65d4   ; la pantalla de antes
ev3F_option:		; OPTION: igual con las 10 opciones (16 x 16) y precios de 3 cifras
	call ev3F_titulo		;65d6   ; marco y titulo
	ld a,00ah		;65d9   ; 10
	ld hl,0c86ch		;65db   ; la lista
	ld de,06682h		;65de   ; los sitios
	ld bc,01010h		;65e1   ; 16 x 16
	call ev3F_figuras_rejilla		;65e4   ; las figuras
	ld a,00ah		;65e7   ; 10
	ld hl,0c86ch		;65e9   ; la lista
	ld de,06682h		;65ec   ; los sitios
	ld b,003h		;65ef   ; 3 cifras
	call ev3F_precios		;65f1   ; los precios
	call ev3F_dinero		;65f4   ; el dinero
	ld a,00ah		;65f7   ; 10
	ld hl,0c86ch		;65f9   ; la lista
	ld de,06682h		;65fc   ; los sitios
	ld bc,01010h		;65ff   ; 16 x 16
	call ev3F_rejilla		;6602   ; se elige
	jr ev3F_restaura		;6605   ; la pantalla de antes
ev3F_bullet:		; BULLET: las balas (0x6B05); 0xC0D2/0xC0CD = 2 y la pantalla de antes (desde 0x6612 tambien el vendedor y el menu)
	call ev3F_balas_pantalla		;6607   ; las balas
	ld a,002h		;660a   ; 2
	ld (0c0d2h),a		;660c   ; 0xC0D2
	ld (0c0cdh),a		;660f   ; 0xC0CD
ev3F_restaura:		; HMMM de 240 x 144 en (8, 8) de la otra pagina a la que se ve
	ld a,(0c028h)		;6612   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 001h		;6615   ; 0 o 1
	push af			;6617   ; se guarda
	xor 001h		;6618   ; la otra
	ld b,a			;661a   ; B: fuente
	pop af			;661b   ; la que se ve
	add a,a			;661c   ; x 4...
	add a,a			;661d   ; ...destino
	or b			;661e   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	ld hl,00808h		;661f   ; HL = desde (x, y) (copia_hmmm)
	ld de,00808h		;6622   ; DE = a (x, y) (copia_hmmm)
	ld bc,0f090h		;6625   ; BC = ancho x alto (copia_hmmm)
	call 00f0ch		;6628   ; -> motor copia_hmmm_nucleo | HMMM
	call ev3F_vendedor		;662b   ; el vendedor
	jp ev3F_menu		;662e   ; el menu
ev3F_end_sale:		; END: el texto 0x615F, la variable 0x10B4 = 0, la ventana, el dinero a las variables 0x208D/0x208E y 0xC0D2/0xC0CD a 0
	ld de,0615fh		;6631   ; el texto
	call 01ab4h		;6634   ; -> motor L_1AB4 | se escribe
	call ev3F_10b4_0		;6637   ; 0x10B4 = 0
	call 01d17h		;663a   ; -> motor L_1D17 | la ventana
	ld bc,0ce8dh		;663d   ; BC apunta a 0xCE8D dinero (el dinero (16 bits y uno mas))
	ld de,0208dh		;6640   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	ld a,(bc)			;6643   ; A = el valor (pon_variable)
	call 018e1h		;6644   ; -> motor pon_variable | se pone
	inc bc			;6647   ; el alto
	inc de			;6648   ; 0x208E
	ld a,(bc)			;6649   ; A = el valor (pon_variable)
	call 018e1h		;664a   ; -> motor pon_variable | se pone
	xor a			;664d   ; 0
	ld (0c0d2h),a		;664e   ; 0xC0D2
	ld (0c0cdh),a		;6651   ; 0xC0CD
	ret			;6654   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev3F_armas_opciones: Las 11 armas (0x01-0x0B) y las 10 opciones
;   (0x0C-0x15) que se venden; los sitios (y, x) de las 12 casillas de armas
;   (0x666A, la ultima END) y de las de opciones (0x6682)
;   0x6655..0x669a  (69 bytes)
DATA_ev3F_armas_opciones:
	defb 001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh,010h	; 6655  ................
	defb 011h,012h,013h,014h,015h,020h,038h,020h,070h,020h,0a8h,03ch,038h,03ch,070h,03ch	; 6665  ..... 8 p .<8<p<
	defb 0a8h,058h,038h,058h,070h,058h,0a8h,074h,038h,074h,070h,074h,0a8h,020h,050h,020h	; 6675  .X8XpX.t8tpt. P
	defb 078h,020h,0a0h,03ch,050h,03ch,078h,03ch,0a0h,058h,050h,058h,078h,058h,0a0h,074h	; 6685  x .<P<x<.XPXxX.t
	defb 050h,074h,09ch,074h,09ch	; 6695

; ======================================================================
; CODIGO 0x669a..0x670e  (116 bytes)
; ======================================================================


ev3F_titulo:		; Rellena y enmarca el recuadro de 0x670E (GUN u OPTION); el nombre del menu entre dos letras 0xEC en el sitio de 0x6716 y END en (0xA8, 0x78) o (0x9C, 0x78)
	ld a,(0c800h)		;669a   ; lo elegido
	and 001h		;669d   ; 0 o 1
	add a,a			;669f   ; x 2
	ld hl,0670eh		;66a0   ; los recuadros
	call 00a28h		;66a3   ; -> motor palabra_a_de | DE = el sitio
	ld c,(hl)			;66a6   ; el alto
	inc hl			;66a7
	ld b,(hl)			;66a8   ; BC = ancho x alto (rellena)
	ex de,hl			;66a9   ; HL = el sitio
	ld a,(0c028h)		;66aa   ; la que se ve
	ld d,a			;66ad   ; D = la pagina (rellena)
	ld a,022h		;66ae   ; A = el byte de color (dos puntos) (rellena)
	push hl			;66b0   ; se guardan
	push bc			;66b1
	call 00ed0h		;66b2   ; -> motor rellena | se rellena
	pop de			;66b5   ; el tamano
	pop hl			;66b6   ; el sitio
	ld c,003h		;66b7   ; C = color (marco)
	ld a,(0c028h)		;66b9   ; A = la pagina (marco)
	call 00ea2h		;66bc   ; -> motor marco_nucleo | el marco
	ld a,(0c800h)		;66bf   ; lo elegido
	and 001h		;66c2   ; 0 o 1
	ld hl,06716h		;66c4   ; los titulos
	call 00a28h		;66c7   ; -> motor palabra_a_de | DE = el sitio
	call ev3F_letra_ec		;66ca   ; la letra 0xEC
	ld a,(0c800h)		;66cd   ; lo elegido
	and 003h		;66d0   ; A = la entrada (palabra_de_tabla)
	ld hl,06516h		;66d2   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;66d5   ; -> motor palabra_de_tabla_m | HL = el suyo
	inc hl			;66d8   ; los 2 bytes...
	inc hl			;66d9   ; ...de sitio, fuera
	ld bc,00102h		;66da   ; colores
	call 0380ah		;66dd   ; -> motor L_380A | se escribe
	call ev3F_letra_ec		;66e0   ; la letra 0xEC
	ld hl,0653ah		;66e3   ; END
	ld a,(0c800h)		;66e6   ; lo elegido
	cp 002h		;66e9   ; GUN u OPTION?
	ret nc			;66eb   ; no: vuelve
	ld de,0a878h		;66ec   ; (0xA8, 0x78)
	or a			;66ef   ; GUN?
	jr z,L_66F5		;66f0   ; si
	ld de,09c78h		;66f2   ; (0x9C, 0x78)
L_66F5:
	ld bc,00102h		;66f5   ; colores
	call 0380ah		;66f8   ; -> motor L_380A | se escribe
	ret			;66fb   ; vuelve
ev3F_letra_ec:		; La letra 0xEC con color 2 en DE y D + 8
	ld a,0ech		;66fc   ; la letra 0xEC
	push af			;66fe   ; se guarda
	ld a,(0c028h)		;66ff   ; la que se ve
	ld b,a			;6702   ; B
	ld c,002h		;6703   ; color 2
	pop af			;6705   ; A
	call 03783h		;6706   ; -> motor letra_fuente_1_nucleo | se pinta
	ld a,d			;6709   ; D...
	add a,008h		;670a   ; ...+ 8
	ld d,a			;670c   ; D
	ret			;670d   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev3F_recuadros: Por GUN y OPTION: sitio (x, y) y tamano (alto, ancho)
;   del recuadro: (0x20, 0x08) 184 x 144 y (0x38, 0x08) 144 x 144; el sitio
;   del titulo: (0x68, 0x10) y (0x60, 0x10)
;   0x670e..0x671a  (12 bytes)
DATA_ev3F_recuadros:
	defb 008h,020h,090h,0b8h,008h,038h,090h,090h,010h,068h,010h,060h	; 670e  . ...8...h.`

; ======================================================================
; CODIGO 0x671a..0x696b  (593 bytes)
; ======================================================================


ev3F_figuras_rejilla:		; 0xC884 = el tamano (BC), 0xC882 = los sitios (DE); A figuras de la lista HL (0xFF: el hueco de (0xD8, 0x50)) a su casilla
	ld (0c884h),bc		;671a   ; el tamano
	ld (0c882h),de		;671e   ; los sitios
	ld b,a			;6722   ; cuantas
	ld c,b			;6723   ; C
L_6724:
	push bc			;6724   ; se guardan
	push hl			;6725
	ld a,c			;6726   ; la casilla...
	sub b			;6727   ; A = la entrada (byte_de_tabla)
	push af			;6728   ; se guarda
	call 00a09h		;6729   ; -> motor byte_de_tabla_m | el objeto
	cp 0ffh		;672c   ; ninguno?
	jr z,L_6753		;672e   ; si: el hueco
	call 0353bh		;6730   ; -> motor L_353B | de donde
L_6733:
	pop af			;6733   ; la casilla
	push hl			;6734   ; se guarda
	ld hl,(0c882h)		;6735   ; los sitios
	call 00a28h		;6738   ; -> motor palabra_a_de | DE = el suyo
	pop hl			;673b   ; HL
	ld bc,(0c884h)		;673c   ; BC = ancho x alto (copia_lmmm)
	ld a,(0c028h)		;6740   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 003h		;6743
	add a,a			;6745
	add a,a			;6746
	add a,a			;6747
	add a,a			;6748
	or 0c8h		;6749   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;674b   ; -> motor copia_lmmm_nucleo | se copia
	pop hl			;674e   ; HL
	pop bc			;674f   ; BC
	djnz L_6724		;6750   ; otra
	ret			;6752   ; vuelve
L_6753:
	ld hl,0d850h		;6753   ; el hueco
	jr L_6733		;6756   ; y sigue
ev3F_precios:		; 0xC886 = los sitios (DE), 0xC882 = la lista (HL), 0xC808 = las cifras (B); por casilla, la letra 0xE2 y el precio (0xC052, 0 sin objeto) en 5 o 3 cifras
	ld (0c886h),de		;6758   ; los sitios
	ld (0c882h),hl		;675c   ; la lista
	ld c,a			;675f   ; cuantas
	ld a,b			;6760   ; las cifras
	ld (0c808h),a		;6761   ; 0xC808
	ld a,(0c028h)		;6764   ; la que se ve
	and 001h		;6767   ; 0 o 1
	ld (0c160h),a		;6769   ; la de las cifras
	ld b,c			;676c   ; B
L_676D:
	push bc			;676d   ; se guarda
	ld a,c			;676e   ; la casilla...
	sub b			;676f   ; ...C - B
	push af			;6770   ; se guarda
	ld hl,(0c886h)		;6771   ; los sitios
	call 00a28h		;6774   ; -> motor palabra_a_de | DE = el suyo
	call ev3F_precio_sitio		;6777   ; la letra 0xE2
	pop af			;677a   ; la casilla
	ld hl,(0c882h)		;677b   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;677e   ; -> motor byte_de_tabla_m | el objeto
	cp 0ffh		;6781   ; ninguno?
	jr z,L_67D3		;6783   ; si: 0
	call 03544h		;6785   ; -> motor L_3544 | su precio
L_6788:
	push de			;6788   ; se guarda
	ld e,l			;6789   ; E
	ld d,h			;678a   ; D
	call 00b68h		;678b   ; -> motor hl_a_bcd | en decimal
	ld (0c809h),de		;678e   ; 0xC809
	ld a,c			;6792   ; C
	ld (0c80bh),a		;6793   ; 0xC80B
	pop de			;6796   ; el sitio
	ld a,(0c808h)		;6797   ; las cifras
	cp 005h		;679a   ; 5?
	jr nz,L_67A6		;679c   ; no
	ld hl,0c80bh		;679e   ; 5 cifras
	call 02fdeh		;67a1   ; -> motor L_2FDE | se escriben
	jr L_67AC		;67a4   ; y sigue
L_67A6:
	ld hl,0c80ah		;67a6   ; 3 cifras
	call 02fd4h		;67a9   ; -> motor L_2FD4 | se escriben
L_67AC:
	pop bc			;67ac   ; BC
	djnz L_676D		;67ad   ; otra
	ret			;67af   ; vuelve
ev3F_precio_sitio:		; DE = la casilla con x - 12 (GUN) o - 8 (OPTION) e y + 16; la letra 0xE2 y D + 8
	ld a,(0c800h)		;67b0   ; lo elegido
	or a			;67b3   ; GUN?
	jr nz,L_67BB		;67b4   ; no
	ld a,d			;67b6   ; x...
	sub 00ch		;67b7   ; ...- 12
	jr L_67BE		;67b9   ; y sigue
L_67BB:
	ld a,d			;67bb   ; x...
	sub 008h		;67bc   ; ...- 8
L_67BE:
	ld d,a			;67be   ; D
	ld a,e			;67bf   ; y...
	add a,010h		;67c0   ; ...+ 16
	ld e,a			;67c2   ; E
	ld a,(0c028h)		;67c3   ; la que se ve
	ld b,a			;67c6   ; B
	ld c,002h		;67c7   ; color 2
	ld a,0e2h		;67c9   ; la letra 0xE2
	call 03783h		;67cb   ; -> motor letra_fuente_1_nucleo | se pinta
	ld a,d			;67ce   ; D...
	add a,008h		;67cf   ; ...+ 8
	ld d,a			;67d1   ; D
	ret			;67d2   ; vuelve
L_67D3:
	ld hl,00000h		;67d3   ; 0
	jr L_6788		;67d6   ; y sigue
ev3F_rejilla:		; La rejilla de 3 x 4 (0xC889 = cuantos, 0xC882 la lista, 0xC886 los sitios, 0xC884 el tamano); el cursor 0xC888 empieza en END (0x0B); arriba/abajo de 3 en 3, izquierda/derecha en la fila; el disparo compra (0x68B2), GRAPH sale
	ld (0c889h),a		;67d8   ; cuantos
	ld (0c882h),hl		;67db   ; la lista
	ld (0c886h),de		;67de   ; los sitios
	ld (0c884h),bc		;67e2   ; el tamano
	ld a,00bh		;67e6   ; END
	ld (0c888h),a		;67e8   ; el cursor
	call ev3F_fuera		;67eb   ; fuera de la lista: END
	xor a			;67ee   ; 0
	call ev3F_guarda_debajo		;67ef   ; guarda lo de debajo
	call ev3F_marco		;67f2   ; el marco
	call 005bdh		;67f5   ; -> motor espera_cuadro_m | un cuadro
L_67F8:
	call 00b81h		;67f8   ; -> motor lee_mandos_m | los mandos
	ld hl,0c888h		;67fb   ; el cursor
	ld a,(0c01ah)		;67fe   ; lo recien pulsado
	rra			;6801   ; bit 0
	jr c,ev3F_arriba		;6802   ; arriba
	rra			;6804   ; bit 1
	jr c,ev3F_abajo		;6805   ; abajo
	rra			;6807   ; bit 2
	jr c,ev3F_izquierda		;6808   ; izquierda
	rra			;680a   ; bit 3
	jr c,ev3F_derecha		;680b   ; derecha
	rra			;680d   ; bit 4
	jp c,ev3F_compra		;680e   ; el disparo: compra
	rra			;6811   ; bit 5
	jp c,ev3F_sale_rejilla		;6812   ; GRAPH: sale
L_6815:
	call 005bdh		;6815   ; -> motor espera_cuadro_m | un cuadro
	jr L_67F8		;6818   ; otra
ev3F_arriba:		; El cursor - 3 (de la fila de arriba a la de abajo: + 9)
	call ev3F_repone		;681a   ; se repone
	ld a,(hl)			;681d   ; el cursor
	ld b,a			;681e   ; B
	sub 003h		;681f   ; - 3
	jr nc,L_6826		;6821   ; cabe
	ld a,b			;6823   ; B...
	add a,009h		;6824   ; ...+ 9
L_6826:
	and 00fh		;6826   ; 0-15
	ld (hl),a			;6828   ; guardado
	jr ev3F_movido		;6829   ; y sigue
ev3F_abajo:		; El cursor + 3 (de la de abajo a la de arriba: - 9)
	call ev3F_repone		;682b   ; se repone
	ld a,(hl)			;682e   ; el cursor
	ld b,a			;682f   ; B
	add a,003h		;6830   ; + 3
	cp 00ch		;6832   ; 12?
	jr c,L_6839		;6834   ; menos
	ld a,b			;6836   ; B...
	sub 009h		;6837   ; ...- 9
L_6839:
	and 00fh		;6839   ; 0-15
	ld (hl),a			;683b   ; guardado
	jr ev3F_movido		;683c   ; y sigue
ev3F_izquierda:		; El cursor - 1 en la fila (de la columna 0 a la 2); en OPTION, el 10 pasa al 9
	call ev3F_repone		;683e   ; se repone
	ld a,(hl)			;6841   ; el cursor
	or a			;6842   ; 0?
	jr z,L_6865		;6843   ; la columna 0
	cp 003h		;6845   ; 3?
	jr z,L_6865		;6847
	cp 006h		;6849   ; 6?
	jr z,L_6865		;684b
	cp 009h		;684d   ; 9?
	jr z,L_6865		;684f
	dec a			;6851   ; - 1
	and 00fh		;6852   ; 0-15
	ld (hl),a			;6854   ; guardado
	ld b,a			;6855   ; B
	ld a,(0c800h)		;6856   ; lo elegido
	dec a			;6859   ; OPTION?
	jr nz,ev3F_movido		;685a   ; no
	ld a,b			;685c   ; el cursor
	cp 00ah		;685d   ; 10?
	jr nz,ev3F_movido		;685f   ; no
	ld (hl),009h		;6861   ; 9
	jr ev3F_movido		;6863   ; y sigue
L_6865:
	add a,002h		;6865   ; + 2
	and 00fh		;6867   ; 0-15
	ld (hl),a			;6869   ; guardado
	jr ev3F_movido		;686a   ; y sigue
ev3F_derecha:		; El cursor + 1 en la fila (de la columna 2 a la 0)
	call ev3F_repone		;686c   ; se repone
	ld a,(hl)			;686f   ; el cursor
	cp 002h		;6870   ; 2?
	jr z,L_6886		;6872   ; la columna 2
	cp 005h		;6874   ; 5?
	jr z,L_6886		;6876
	cp 008h		;6878   ; 8?
	jr z,L_6886		;687a
	cp 00bh		;687c   ; 11?
	jr z,L_6886		;687e
	inc a			;6880   ; + 1
	and 00fh		;6881   ; 0-15
	ld (hl),a			;6883   ; guardado
	jr ev3F_movido		;6884   ; y sigue
L_6886:
	sub 002h		;6886   ; - 2
	and 00fh		;6888   ; 0-15
	ld (hl),a			;688a   ; guardado
ev3F_movido:		; El sonido 0x64; fuera de la lista a END; lo de debajo, el marco, la ficha y el dinero
	ld a,064h		;688b   ; el sonido 0x64
	call 00257h		;688d   ; -> motor L_0257 | se pide
	call ev3F_fuera		;6890   ; fuera: END
	call ev3F_guarda_debajo		;6893   ; guarda lo de debajo
	call ev3F_marco		;6896   ; el marco
	ld hl,(0c882h)		;6899   ; la lista
	call ev3F_objeto_rejilla		;689c   ; el objeto
	call ev3F_ficha_de		;689f   ; su ficha
	call ev3F_dinero		;68a2   ; el dinero
	jp L_6815		;68a5   ; a los mandos
ev3F_fuera:		; Si el cursor (HL) es cuantos (0xC889), END (0x0B)
	ld a,(0c889h)		;68a8   ; cuantos
	ld b,a			;68ab   ; B
	ld a,(hl)			;68ac   ; el cursor
	cp b			;68ad   ; el mismo?
	ret nz			;68ae   ; no: vuelve
	ld (hl),00bh		;68af   ; END
	ret			;68b1   ; vuelve
ev3F_compra:		; El sonido 0x65; en END sale; GUN: el arma (vendida: el sonido 0x92), sin dinero (0x6A38), ya la tiene (0x6A62) o sin RANK (0x6A46); si no: se quita de la lista, el precio a 0, se paga y a una ranura libre de 0xC150 con sus balas (0x695A) y la bandera 0x1400 + arma; OPTION en 0x6977
	ld a,065h		;68b2   ; el sonido 0x65
	call 00257h		;68b4   ; -> motor L_0257 | se pide
	call ev3F_en_end		;68b7   ; END?
	jp z,ev3F_sale_rejilla		;68ba   ; si: sale
	call 01d17h		;68bd   ; -> motor L_1D17 | la ventana
	ld a,(0c800h)		;68c0   ; lo elegido
	or a			;68c3   ; GUN?
	jp nz,ev3F_compra_opcion		;68c4   ; no: OPTION
	ld hl,0c860h		;68c7   ; la lista
	call ev3F_objeto_rejilla		;68ca   ; el arma
	ld a,(0c0c9h)		;68cd   ; el arma
	cp 0ffh		;68d0   ; vendida?
	jp z,ev3F_no_rejilla		;68d2   ; si
	ld a,(0c0c9h)		;68d5   ; el arma
	call ev3F_se_puede		;68d8   ; dinero y maximo
	ld a,(0c810h)		;68db   ; 0xC810
	dec a			;68de   ; 1?
	jp z,ev3F_sin_dinero		;68df   ; sin dinero
	ld a,(0c0c9h)		;68e2   ; el arma
	call ev3F_rango		;68e5   ; la tiene y el RANK
	ld a,(0c810h)		;68e8   ; 0xC810
	dec a			;68eb   ; 1?
	jp z,ev3F_no_rejilla		;68ec   ; ya la tiene
	dec a			;68ef   ; 2?
	jp z,ev3F_sin_rango		;68f0   ; sin RANK
	ld a,(0c888h)		;68f3   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,0c860h		;68f6   ; la lista
	call 009f5h		;68f9   ; -> motor suma_a_hl_m | su casilla
	ld (hl),0ffh		;68fc   ; vendida
	call ev3F_hueco		;68fe   ; el hueco
	call ev3F_repone		;6901   ; se repone
	call ev3F_marco		;6904   ; el marco
	ld hl,00000h		;6907   ; 0
	ld (0c808h),hl		;690a   ; las cifras
	xor a			;690d   ; 0
	ld (0c80ah),a		;690e   ; 0xC80A
	ld a,(0c888h)		;6911   ; el cursor
	ld hl,0666ah		;6914   ; los sitios
	call 00a28h		;6917   ; -> motor palabra_a_de | DE = el suyo
	ld a,d			;691a   ; x...
	sub 004h		;691b   ; ...- 4
	ld d,a			;691d   ; D
	ld a,e			;691e   ; y...
	add a,010h		;691f   ; ...+ 16
	ld e,a			;6921   ; E
	ld hl,0c80ah		;6922   ; las cifras
	call 02fdeh		;6925   ; -> motor L_2FDE | el precio a 0
	call 01d17h		;6928   ; -> motor L_1D17 | la ventana
	ld a,(0c0c9h)		;692b   ; el arma
	call 03544h		;692e   ; -> motor L_3544 | su precio
	call ev3F_cobra		;6931   ; se paga
	ld hl,0c150h		;6934   ; las ranuras de armas
	call ev3F_ranura_libre		;6937   ; una libre
	jp c,ev3F_sin_ranura		;693a   ; no hay
	ld a,(0c0c9h)		;693d   ; el arma
	ld (hl),a			;6940   ; a la ranura
	call 03531h		;6941   ; -> motor entrada_c3a0 | su entrada
	ld (hl),001h		;6944   ; la tiene
	call ev3F_balas_nuevas		;6946   ; sus balas
	ld a,(0c0c9h)		;6949   ; el arma
	ld de,01400h		;694c   ; 0x1400...
	call 009fah		;694f   ; -> motor suma_a_de_m | ...+ el arma
	ld a,001h		;6952   ; A = el valor (pon_variable)
	call 018e1h		;6954   ; -> motor pon_variable | la bandera
	jp L_6815		;6957   ; a los mandos
ev3F_balas_nuevas:		; Con un arma (menos de 0x0C), (HL + 1) = sus balas de 0x696B
	ld a,(0c0c9h)		;695a   ; el objeto
	cp 00ch		;695d   ; un arma?
	ret nc			;695f   ; no: vuelve
	push hl			;6960   ; se guarda
	ld hl,0696bh		;6961   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;6964   ; -> motor byte_de_tabla_m | las suyas
	pop hl			;6967   ; HL
	inc hl			;6968   ; +1
	ld (hl),a			;6969   ; guardadas
	ret			;696a   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev3F_balas_iniciales: Las balas con que viene cada arma 0x00-0x0B:
;   100, 90, 85, 80, 75, 70, 65, 60, 55, 50, 45, 40
;   0x696b..0x6977  (12 bytes)
DATA_ev3F_balas_iniciales:
	defb 064h,05ah,055h,050h,04bh,046h,041h,03ch,037h,032h,02dh,028h	; 696b  dZUPKFA<72-(

; ======================================================================
; CODIGO 0x6977..0x6c2e  (695 bytes)
; ======================================================================


ev3F_compra_opcion:		; OPTION: sin dinero (0x6A38) o llena (0x6A2A); si no, se paga y una mas; con estado 2 (0x69E2); con 0, a una ranura libre de 0xC155 (sin ranura, 0x6A06); la bandera y la ficha
	ld hl,0c86ch		;6977   ; la lista
	call ev3F_objeto_rejilla		;697a   ; la opcion
	ld a,(0c0c9h)		;697d   ; la opcion
	call ev3F_se_puede		;6980   ; dinero y maximo
	ld a,(0c810h)		;6983   ; 0xC810
	dec a			;6986   ; 1?
	jp z,ev3F_sin_dinero		;6987   ; sin dinero
	dec a			;698a   ; 2?
	jp z,ev3F_llena		;698b   ; llena
	ld a,(0c0c9h)		;698e   ; la opcion
	call 03544h		;6991   ; -> motor L_3544 | su precio
	call ev3F_cobra		;6994   ; se paga
	ld a,(0c0c9h)		;6997   ; el objeto
	call 03531h		;699a   ; -> motor entrada_c3a0 | su entrada
	inc hl			;699d   ; +1
	ld e,(hl)			;699e   ; la cuenta...
	inc hl			;699f
	ld d,(hl)			;69a0
	inc de			;69a1   ; ...+ 1
	ld (hl),d			;69a2   ; guardada
	dec hl			;69a3
	ld (hl),e			;69a4
	ld a,(0c0c9h)		;69a5   ; la opcion
	call 03531h		;69a8   ; -> motor entrada_c3a0 | su entrada
	ld a,(hl)			;69ab   ; el estado
	cp 002h		;69ac   ; 2?
	jr z,ev3F_sin_poner		;69ae   ; si
	or a			;69b0   ; 0?
	jr nz,L_69C4		;69b1   ; no: la bandera
	ld hl,0c155h		;69b3   ; las ranuras de opciones
	call ev3F_ranura_libre		;69b6   ; una libre
	jr c,ev3F_sin_ranura		;69b9   ; no hay
	ld a,(0c0c9h)		;69bb   ; la opcion
	ld (hl),a			;69be   ; a la ranura
	call 03531h		;69bf   ; -> motor entrada_c3a0 | su entrada
	ld (hl),001h		;69c2   ; la tiene
L_69C4:
	ld a,(0c0c9h)		;69c4   ; la opcion
	ld de,01400h		;69c7   ; 0x1400...
	call 009fah		;69ca   ; -> motor suma_a_de_m | ...+ la opcion
	ld a,001h		;69cd   ; A = el valor (pon_variable)
	call 018e1h		;69cf   ; -> motor pon_variable | la bandera
	call ev3F_ficha_de		;69d2   ; la ficha
	jp L_6815		;69d5   ; a los mandos
ev3F_sale_rejilla:		; La ventana y vuelve
	call 01d17h		;69d8   ; -> motor L_1D17 | la ventana
	ret			;69db   ; vuelve
ev3F_en_end:		; Z si el cursor esta en END (0x0B)
	ld a,(0c888h)		;69dc   ; el cursor
	cp 00bh		;69df   ; END?
	ret			;69e1   ; vuelve
ev3F_sin_poner:		; Estado 2 y sus balas; en GUN 0xC0C9 = 0xFF; el texto 0x6EDA (0x6F98 con 0xC816)
	ld a,(0c0c9h)		;69e2   ; el objeto
	call 03531h		;69e5   ; -> motor entrada_c3a0 | su entrada
	ld (hl),002h		;69e8   ; sin poner
	call ev3F_balas_nuevas		;69ea   ; sus balas
	ld a,(0c800h)		;69ed   ; lo elegido
	or a			;69f0   ; GUN?
	jr nz,L_69F8		;69f1   ; no
	ld a,0ffh		;69f3   ; ninguno
	ld (0c0c9h),a		;69f5   ; 0xC0C9
L_69F8:
	ld de,06edah		;69f8   ; el texto
	ld a,(0c816h)		;69fb   ; 0xC816
	or a			;69fe   ; 0?
	jr z,ev3F_texto_no		;69ff   ; si
	ld de,06f98h		;6a01   ; el otro
	jr ev3F_texto_no		;6a04   ; y sigue
ev3F_sin_ranura:		; Sin ranura libre: estado 2 y sus balas; en GUN 0xC0C9 = 0xFF; el texto 0x6E62 (0x6F2F con 0xC816)
	ld a,(0c0c9h)		;6a06   ; el objeto
	call 03531h		;6a09   ; -> motor entrada_c3a0 | su entrada
	ld (hl),002h		;6a0c   ; sin poner
	call ev3F_balas_nuevas		;6a0e   ; sus balas
	ld a,(0c800h)		;6a11   ; lo elegido
	or a			;6a14   ; GUN?
	jr nz,ev3F_texto_ranura		;6a15   ; no
	ld a,0ffh		;6a17   ; ninguno
	ld (0c0c9h),a		;6a19   ; 0xC0C9
ev3F_texto_ranura:		; El texto 0x6E62 (0x6F2F con 0xC816)
	ld de,06e62h		;6a1c   ; el texto
	ld a,(0c816h)		;6a1f   ; 0xC816
	or a			;6a22   ; 0?
	jr z,ev3F_texto_no		;6a23   ; si
	ld de,06f2fh		;6a25   ; el otro
	jr ev3F_texto_no		;6a28   ; y sigue
ev3F_llena:		; El texto 0x6E82 (0x6F4B con 0xC816)
	ld de,06e82h		;6a2a   ; el texto
	ld a,(0c816h)		;6a2d   ; 0xC816
	or a			;6a30   ; 0?
	jr z,ev3F_texto_no		;6a31   ; si
	ld de,06f4bh		;6a33   ; el otro
	jr ev3F_texto_no		;6a36   ; y sigue
ev3F_sin_dinero:		; El texto 0x6E09 (0x6F04 con 0xC816)
	ld de,06e09h		;6a38   ; el texto
	ld a,(0c816h)		;6a3b   ; 0xC816
	or a			;6a3e   ; 0?
	jr z,ev3F_texto_no		;6a3f   ; si
	ld de,06f04h		;6a41   ; el otro
	jr ev3F_texto_no		;6a44   ; y sigue
ev3F_sin_rango:		; El texto 0x6E31 (0x6F17 con 0xC816)
	ld de,06e31h		;6a46   ; el texto
	ld a,(0c816h)		;6a49   ; 0xC816
	or a			;6a4c   ; 0?
	jr z,ev3F_texto_no		;6a4d   ; si
	ld de,06f17h		;6a4f   ; el otro
	jr ev3F_texto_no		;6a52   ; y sigue
ev3F_texto_no:		; El sonido 0x92, el texto DE y la ficha
	ld a,092h		;6a54   ; el sonido 0x92
	call 00257h		;6a56   ; -> motor L_0257 | se pide
	call 01ab4h		;6a59   ; -> motor L_1AB4 | se escribe
	call ev3F_ficha_de		;6a5c   ; la ficha
	jp L_6815		;6a5f   ; a los mandos
ev3F_no_rejilla:		; El sonido 0x92 y la ficha
	ld a,092h		;6a62   ; el sonido 0x92
	call 00257h		;6a64   ; -> motor L_0257 | se pide
	call ev3F_ficha_de		;6a67   ; la ficha
	jp L_6815		;6a6a   ; a los mandos
ev3F_ranura_libre:		; HL = la primera de las 3 ranuras desde HL a 0xFF; acarreo si no hay
	ld b,003h		;6a6d   ; 3
	dec hl			;6a6f   ; la de antes
L_6A70:
	inc hl			;6a70   ; la siguiente
	ld a,(hl)			;6a71   ; la ranura
	cp 0ffh		;6a72   ; libre?
	ret z			;6a74   ; si: vuelve
	djnz L_6A70		;6a75   ; otra
	scf			;6a77   ; acarreo
	ret			;6a78   ; vuelve
ev3F_guarda_debajo:		; Lo de debajo del cursor (32 x 16 desde x - 4) a (0, 0x58) de la pagina 3
	ld a,(0c888h)		;6a79   ; el cursor
	and 00fh		;6a7c   ; A = la entrada (palabra_de_tabla)
	ld hl,(0c886h)		;6a7e   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6a81   ; -> motor palabra_de_tabla_m | HL = el suyo
	ld a,h			;6a84   ; x...
	sub 004h		;6a85   ; ...- 4
	ld h,a			;6a87   ; H
	ld de,00058h		;6a88   ; DE = a (x, y) (copia_lmmm)
	ld bc,02010h		;6a8b   ; BC = ancho x alto (copia_lmmm)
	ld a,(0c028h)		;6a8e   ; la que se ve
	rra			;6a91   ; fuente
	rra			;6a92
	rra			;6a93
	and 0c0h		;6a94   ; bits 6-7
	or 030h		;6a96   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6a98   ; -> motor copia_lmmm_nucleo | se copia
	ret			;6a9b   ; vuelve
ev3F_repone:		; Lo guardado en (0, 0x58) de la pagina 3 a la casilla del cursor (x - 4)
	push hl			;6a9c   ; se guarda
	ld a,(0c888h)		;6a9d   ; el cursor
	and 00fh		;6aa0   ; 0-15
	ld hl,(0c886h)		;6aa2   ; los sitios
	call 00a28h		;6aa5   ; -> motor palabra_a_de | DE = el suyo
	ld a,d			;6aa8   ; x...
	sub 004h		;6aa9   ; ...- 4
	ld d,a			;6aab   ; D
	ld hl,00058h		;6aac   ; desde (0, 0x58)
	ld bc,02010h		;6aaf   ; BC = ancho x alto (copia_lmmm)
	ld a,(0c028h)		;6ab2   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	add a,a			;6ab5   ; x 16
	add a,a			;6ab6
	add a,a			;6ab7
	add a,a			;6ab8
	and 030h		;6ab9   ; bits 4-5
	or 0c0h		;6abb   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6abd   ; -> motor copia_lmmm_nucleo | se copia
	pop hl			;6ac0
	ret			;6ac1
ev3F_hueco:		; El hueco de (0xD8, 0x50) a (0x04, 0x58) de la pagina 3: lo guardado queda sin figura
	ld hl,0d850h		;6ac2   ; HL = desde (x, y) (copia_lmmm)
	ld de,00458h		;6ac5   ; DE = a (x, y) (copia_lmmm)
	ld bc,01810h		;6ac8   ; BC = ancho x alto (copia_lmmm)
	ld a,0f0h		;6acb   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6acd   ; -> motor copia_lmmm_nucleo | se copia
	ret			;6ad0   ; vuelve
ev3F_marco:		; El marco de color 5 en la casilla del cursor (2 mas a la izquierda, el tamano + 4 de ancho; END: 28 x 16)
	ld a,(0c888h)		;6ad1   ; el cursor
	and 00fh		;6ad4   ; A = la entrada (palabra_de_tabla)
	ld hl,(0c886h)		;6ad6   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6ad9   ; -> motor palabra_de_tabla_m | HL = el suyo
	dec h			;6adc   ; x...
	dec h			;6add   ; ...- 2
	ld de,(0c884h)		;6ade   ; el tamano
	ld a,004h		;6ae2   ; 4...
	add a,d			;6ae4   ; ...+ el ancho
	ld d,a			;6ae5   ; D
	ld a,(0c888h)		;6ae6   ; el cursor
	and 00fh		;6ae9   ; 0-15
	cp 00bh		;6aeb   ; END?
	jr nz,L_6AF2		;6aed   ; no
	ld de,01c10h		;6aef   ; 28 x 16
L_6AF2:
	ld c,005h		;6af2   ; C = color (marco)
	ld a,(0c028h)		;6af4   ; A = la pagina (marco)
	call 00ea2h		;6af7   ; -> motor marco_nucleo | el marco
	ret			;6afa   ; vuelve
ev3F_objeto_rejilla:		; 0xC0C9 = el objeto del cursor en la lista HL
	ld a,(0c888h)		;6afb   ; A = la entrada (byte_de_tabla)
	call 00a09h		;6afe   ; -> motor byte_de_tabla_m | el objeto
	ld (0c0c9h),a		;6b01   ; 0xC0C9
	ret			;6b04   ; vuelve
ev3F_balas_pantalla:		; Las balas: 0xC8C3 = la variable 0x11A0; las tres armas puestas (0x6B38), el dinero y el texto; el cursor en la primera; el disparo compra, GRAPH sale
	ld de,011a0h		;6b05   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6b08   ; -> motor lee_variable | se lee
	ld (0c8c3h),a		;6b0b   ; 0xC8C3
	ld a,(0c028h)		;6b0e   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld (0c160h),a		;6b11   ; 0xC160 pagina_cifras = A (la pagina donde se escriben las cifras)
	call ev3F_armas		;6b14   ; las armas
	call ev3F_dinero		;6b17   ; el dinero
	call ev3F_balas_texto		;6b1a   ; el texto
	xor a			;6b1d   ; 0
	ld (0c8c1h),a		;6b1e   ; el cursor
	ld (0c810h),a		;6b21   ; 0xC810
	call ev3F_cursor_pinta		;6b24   ; se pinta
L_6B27:
	call ev3F_balas_mandos		;6b27   ; los mandos
	ld a,(0c810h)		;6b2a   ; 0xC810
	or a			;6b2d   ; 0?
	ret z			;6b2e   ; si: sale
	dec a			;6b2f   ; 1?
	call z,ev3F_compra_balas		;6b30   ; si: compra
	call 005bdh		;6b33   ; -> motor espera_cuadro_m | un cuadro
	jr L_6B27		;6b36   ; otra
ev3F_armas:		; El fondo; por cada ranura de arma (0xC150-0xC152): su figura, sus balas y su precio
	call ev3F_balas_fondo		;6b38   ; el fondo
	ld bc,00303h		;6b3b   ; 3
L_6B3E:
	push bc			;6b3e   ; se guarda
	ld a,c			;6b3f   ; la casilla...
	sub b			;6b40   ; A = la entrada (byte_de_tabla)
	ld (0c8c0h),a		;6b41   ; 0xC8C0
	ld hl,0c150h		;6b44   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;6b47   ; -> motor byte_de_tabla_m | el arma
	ld (0c0c9h),a		;6b4a   ; 0xC0C9
	call ev3F_arma_figura		;6b4d
	call ev3F_arma_balas		;6b50
	call ev3F_arma_precio		;6b53   ; el precio
	pop bc			;6b56   ; BC
	djnz L_6B3E		;6b57   ; otra
	ret			;6b59   ; vuelve
ev3F_balas_fondo:		; Rellena (0x20, 0x30) 192 x 64 con 0x22, el marco de color 3 y el texto 0x6C34
	ld hl,02030h		;6b5a   ; HL = el sitio (x, y) (rellena)
	ld bc,0c040h		;6b5d   ; BC = ancho x alto (rellena)
	ld a,(0c028h)		;6b60   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 001h		;6b63   ; 0 o 1
	ld d,a			;6b65   ; D = la pagina (rellena)
	ld a,022h		;6b66   ; A = el byte de color (dos puntos) (rellena)
	call 00ed0h		;6b68   ; -> motor rellena | se rellena
	ld hl,02030h		;6b6b   ; (0x20, 0x30)
	ld de,0c040h		;6b6e   ; DE apunta a 0xC040 grupo_ptr (el grupo de carga)
	ld a,(0c028h)		;6b71   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 001h		;6b74   ; A = la pagina (marco)
	ld c,003h		;6b76   ; C = color (marco)
	call 00ea2h		;6b78   ; -> motor marco_nucleo | el marco
	ld hl,06c34h		;6b7b   ; el texto
	call 037d6h		;6b7e   ; -> motor L_37D6 | se escribe
	ret			;6b81   ; vuelve
ev3F_arma_figura:		; La figura del arma 0xC0C9 (o el hueco de (0xD8, 0x50) si no hay) en su casilla, 24 x 16
	ld a,(0c0c9h)		;6b82   ; el arma
	cp 0ffh		;6b85   ; ninguna?
	ld hl,0d850h		;6b87   ; el hueco
	jr z,L_6B8F		;6b8a   ; si
	call 0353bh		;6b8c   ; -> motor L_353B | de donde
L_6B8F:
	call ev3F_casilla		;6b8f
	ld a,(0c028h)		;6b92   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 003h		;6b95   ; 0-3
	add a,a			;6b97   ; x 16
	add a,a			;6b98
	add a,a			;6b99
	add a,a			;6b9a
	or 0c8h		;6b9b   ; A = paginas y operacion logica (copia_lmmm)
	ld bc,01810h		;6b9d   ; BC = ancho x alto (copia_lmmm)
	call 00f92h		;6ba0   ; -> motor copia_lmmm_nucleo | se copia
	ret			;6ba3   ; vuelve
ev3F_arma_balas:		; Las balas del arma (+1/+2, 0 sin arma) en 3 cifras en la casilla + (0x18, 0x08)
	ld a,(0c0c9h)		;6ba4   ; el arma
	cp 0ffh		;6ba7   ; ninguna?
	ld de,00000h		;6ba9   ; 0
	jr z,L_6BB5		;6bac   ; si
	call 03531h		;6bae   ; -> motor entrada_c3a0 | su entrada
	inc hl			;6bb1   ; +1
	ld e,(hl)			;6bb2   ; el bajo
	inc hl			;6bb3   ; +2
	ld d,(hl)			;6bb4   ; el alto
L_6BB5:
	call 00b68h		;6bb5   ; -> motor hl_a_bcd | en decimal
	ld a,e			;6bb8   ; E
	ld (0c808h),a		;6bb9   ; 0xC808
	ld a,d			;6bbc   ; D
	ld (0c809h),a		;6bbd   ; 0xC809
	call ev3F_casilla		;6bc0
	ld hl,01808h		;6bc3   ; (0x18, 0x08)...
	add hl,de			;6bc6   ; ...+ el sitio
	ex de,hl			;6bc7   ; DE
	ld hl,0c809h		;6bc8   ; las cifras
	call 02fd4h		;6bcb   ; -> motor L_2FD4 | 3 cifras
	ret			;6bce   ; vuelve
ev3F_arma_precio:		; El precio de las balas (tabla 0xC098; doble con 0xC8C3 y sin la variable 0x1125) con sus textos y 3 cifras
	ld a,(0c0c9h)		;6bcf   ; el arma
	cp 0ffh		;6bd2   ; ninguna?
	ret z			;6bd4   ; si: vuelve
	call 0354eh		;6bd5   ; -> motor L_354E | su precio
	ld a,(0c8c3h)		;6bd8   ; 0xC8C3
	or a			;6bdb   ; 0?
	jr z,L_6BE8		;6bdc   ; si
	ld de,01125h		;6bde   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6be1   ; -> motor lee_variable | se lee
	or a			;6be4   ; 0?
	jr nz,L_6BE8		;6be5   ; no
	add hl,hl			;6be7   ; el doble
L_6BE8:
	ex de,hl			;6be8   ; a DE
	call 00b68h		;6be9   ; -> motor hl_a_bcd | en decimal
	ld a,e			;6bec   ; E
	ld (0c808h),a		;6bed   ; 0xC808
	ld a,d			;6bf0   ; D
	ld (0c809h),a		;6bf1   ; 0xC809
	call ev3F_casilla		;6bf4
	ld hl,00010h		;6bf7   ; (0, 0x10)...
	add hl,de			;6bfa   ; ...+ el sitio
	ex de,hl			;6bfb   ; DE
	ld hl,06c3fh		;6bfc   ; el texto
	ld a,002h		;6bff   ; 2
	ld (0c0d2h),a		;6c01   ; 0xC0D2
	ld (0c0cdh),a		;6c04   ; 0xC0CD
	call 03807h		;6c07   ; -> motor L_3807 | se escribe
	xor a			;6c0a   ; 0
	ld (0c0d2h),a		;6c0b   ; 0xC0D2
	ld (0c0cdh),a		;6c0e   ; 0xC0CD
	call ev3F_casilla		;6c11
	ld hl,01018h		;6c14
	add hl,de			;6c17
	ex de,hl			;6c18
	ld hl,06c43h		;6c19
	call 03807h		;6c1c   ; -> motor L_3807
	call ev3F_casilla		;6c1f
	ld hl,01818h		;6c22   ; (0x18, 0x18)...
	add hl,de			;6c25   ; ...+ el sitio
	ex de,hl			;6c26   ; DE
	ld hl,0c809h		;6c27   ; las cifras
	call 02fd4h		;6c2a   ; -> motor L_2FD4 | 3 cifras
	ret			;6c2d   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev3F_balas_datos: Los sitios (x, y) de las 3 casillas: (0x30, 0x48),
;   (0x68, 0x48), (0xA0, 0x48); los textos 0x6C34, 0x6C3F y 0x6C43
;   0x6c2e..0x6c45  (23 bytes)
DATA_ev3F_balas_datos:
	defb 048h,030h,048h,068h,048h,0a0h,060h,038h,0ech,05bh,06eh,065h,065h,05eh,06dh,0ech	; 6c2e  H0HhH.`8.[nee^m.
	defb 0ffh,051h,050h,020h,0ffh,0e2h,0ffh	; 6c3e

; ======================================================================
; CODIGO 0x6c45..0x6df4  (431 bytes)
; ======================================================================


ev3F_casilla:		; DE = el sitio de la casilla 0xC8C0 (0x6C2E)
	push hl			;6c45   ; se guarda
	ld a,(0c8c0h)		;6c46   ; la casilla
	ld hl,06c2eh		;6c49   ; los sitios
	call 00a28h		;6c4c   ; -> motor palabra_a_de | DE = el suyo
	pop hl			;6c4f   ; HL
	ret			;6c50   ; vuelve
ev3F_balas_mandos:		; Izquierda o derecha mueven el cursor (0xC8C1, 0-2) con el sonido 0x64; el disparo: 0xC810 = 1; GRAPH: 0xC810 = 0
	call 00b81h		;6c51   ; -> motor lee_mandos_m | los mandos
	ld hl,0c8c1h		;6c54   ; el cursor
	ld de,0c810h		;6c57   ; 0xC810
	ld a,(0c01ah)		;6c5a   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	rra			;6c5d   ; los bits...
	rra			;6c5e
	rra			;6c5f   ; ...de las flechas
	jr c,L_6C84		;6c60   ; izquierda
	rra			;6c62   ; derecha?
	jr c,L_6C77		;6c63   ; si
	rra			;6c65   ; el disparo?
	jr c,L_6C73		;6c66   ; si
	rra			;6c68   ; GRAPH?
	jr c,L_6C70		;6c69   ; si
L_6C6B:
	call 005bdh		;6c6b   ; -> motor espera_cuadro_m | un cuadro
	jr ev3F_balas_mandos		;6c6e
L_6C70:
	xor a			;6c70   ; 0: sale
	ld (de),a			;6c71   ; 0xC810
	ret			;6c72   ; vuelve
L_6C73:
	ld a,001h		;6c73   ; 1: compra
	ld (de),a			;6c75   ; 0xC810
	ret			;6c76   ; vuelve
L_6C77:
	call ev3F_cursor_borra		;6c77
	ld a,(hl)			;6c7a
	cp 002h		;6c7b
	jr c,L_6C81		;6c7d
	ld (hl),0ffh		;6c7f
L_6C81:
	inc (hl)			;6c81
	jr L_6C8E		;6c82
L_6C84:
	call ev3F_cursor_borra		;6c84
	ld a,(hl)			;6c87   ; el cursor
	or a			;6c88   ; 0?
	jr nz,L_6C8D		;6c89   ; no
	ld (hl),003h		;6c8b   ; 3
L_6C8D:
	dec (hl)			;6c8d   ; - 1
L_6C8E:
	ld a,064h		;6c8e   ; el sonido 0x64
	call 00257h		;6c90   ; -> motor L_0257 | se pide
	call ev3F_cursor_pinta		;6c93
	call ev3F_dinero		;6c96
	call 005bdh		;6c99   ; -> motor espera_cuadro_m | un cuadro
	jr L_6C6B		;6c9c   ; otra
ev3F_cursor_borra:		; Lo de debajo del cursor (guardado en (0, 0x58) de la pagina 3, 28 x 16) a su casilla
	push hl			;6c9e   ; se guarda
	ld a,(0c8c1h)		;6c9f   ; el cursor
	ld hl,06c2eh		;6ca2   ; los sitios
	call 00a28h		;6ca5   ; -> motor palabra_a_de | DE = el suyo
	ld a,d			;6ca8   ; x...
	sub 002h		;6ca9   ; ...- 2
	ld d,a			;6cab   ; D
	ld hl,00058h		;6cac   ; desde (0, 0x58)
	ld bc,01c10h		;6caf   ; BC = ancho x alto (copia_lmmm)
	ld a,(0c028h)		;6cb2   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	rrca			;6cb5   ; a los bits 4-5
	rrca			;6cb6
	rrca			;6cb7
	rrca			;6cb8
	and 030h		;6cb9   ; destino
	or 0c0h		;6cbb   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6cbd   ; -> motor copia_lmmm_nucleo | se copia
	pop hl			;6cc0   ; HL
	ret			;6cc1   ; vuelve
ev3F_cursor_pinta:		; Lo de debajo del cursor a (0, 0x58) de la pagina 3 y el marco de color 5
	ld a,(0c8c1h)		;6cc2   ; A = la entrada (palabra_de_tabla)
	ld hl,06c2eh		;6cc5   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6cc8   ; -> motor palabra_de_tabla_m | HL = el suyo
	ld a,h			;6ccb   ; x...
	sub 002h		;6ccc   ; ...- 2
	ld h,a			;6cce   ; H
	ld de,00058h		;6ccf   ; a (0, 0x58)
	ld bc,01c10h		;6cd2   ; BC = ancho x alto (copia_lmmm)
	ld a,(0c028h)		;6cd5   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	rrca			;6cd8   ; fuente
	rrca			;6cd9
	and 0c0h		;6cda   ; bits 6-7
	or 030h		;6cdc   ; A = paginas y operacion logica (copia_lmmm)
	push hl			;6cde   ; se guardan
	push bc			;6cdf
	call 00f92h		;6ce0   ; -> motor copia_lmmm_nucleo | se copia
	pop de			;6ce3   ; el tamano
	pop hl			;6ce4   ; el sitio
	ld a,(0c028h)		;6ce5   ; A = la pagina (marco)
	ld c,005h		;6ce8   ; C = color (marco)
	jp 00ea2h		;6cea   ; -> motor marco_nucleo | el marco
ev3F_no:		; El sonido 0x92
	ld a,092h		;6ced   ; el sonido 0x92
	jp 00257h		;6cef   ; -> motor L_0257 | se pide
ev3F_compra_balas:		; El arma del cursor (sin arma: el sonido 0x92); sin dinero (0x6D84) o llena (0x6DAA); si no, se paga y 10 balas mas (sin pasar el maximo); se repinta y el sonido 0x65
	ld a,(0c8c1h)		;6cf2   ; A = la entrada (byte_de_tabla)
	ld hl,0c150h		;6cf5   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;6cf8   ; -> motor byte_de_tabla_m | el arma
	ld (0c0c9h),a		;6cfb   ; 0xC0C9
	cp 0ffh		;6cfe   ; ninguna?
	jr z,ev3F_no		;6d00
	call 0354eh		;6d02   ; -> motor L_354E | su precio
	ld a,(0c8c3h)		;6d05   ; 0xC8C3
	or a			;6d08   ; 0?
	jr z,L_6D15		;6d09   ; si
	ld de,01125h		;6d0b   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6d0e   ; -> motor lee_variable | se lee
	or a			;6d11   ; 0?
	jr nz,L_6D15		;6d12   ; no
	add hl,hl			;6d14   ; el doble
L_6D15:
	ex de,hl			;6d15   ; DE = el precio
	ld hl,(0ce8dh)		;6d16   ; HL = 0xCE8D dinero (el dinero (16 bits y uno mas))
	call ev3F_compara		;6d19
	jr c,ev3F_balas_sin_dinero		;6d1c
	ld a,(0c0c9h)		;6d1e   ; el arma
	call 03531h		;6d21   ; -> motor entrada_c3a0 | su entrada
	inc hl			;6d24   ; +1
	ld e,(hl)			;6d25   ; las balas
	inc hl			;6d26
	ld d,(hl)			;6d27
	ld a,(0c0c9h)		;6d28   ; el arma
	call 03549h		;6d2b   ; -> motor L_3549 | su maximo
	ex de,hl			;6d2e   ; HL = las balas
	call ev3F_compara		;6d2f
	jr nc,ev3F_balas_llena		;6d32
	ld a,(0c0c9h)		;6d34   ; el arma
	call 0354eh		;6d37   ; -> motor L_354E | su precio
	ld a,(0c8c3h)		;6d3a   ; 0xC8C3
	or a			;6d3d   ; 0?
	jr z,L_6D4A		;6d3e   ; si
	ld de,01125h		;6d40   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6d43   ; -> motor lee_variable | se lee
	or a			;6d46   ; 0?
	jr nz,L_6D4A		;6d47   ; no
	add hl,hl			;6d49   ; el doble
L_6D4A:
	call ev3F_cobra		;6d4a
	ld a,(0c0c9h)		;6d4d   ; el arma
	call 03531h		;6d50   ; -> motor entrada_c3a0 | su entrada
	inc hl			;6d53   ; +1
	ld e,(hl)			;6d54   ; las balas
	inc hl			;6d55
	ld d,(hl)			;6d56
	push hl			;6d57   ; se guarda
	ld a,(0c0c9h)		;6d58   ; el arma
	call 03549h		;6d5b   ; -> motor L_3549 | su maximo
	ex de,hl			;6d5e   ; HL = las balas
	ld a,00ah		;6d5f   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;6d61   ; -> motor suma_a_hl_m | + 10
	call ev3F_compara		;6d64
	jr c,L_6D6B		;6d67   ; menos: se quedan
	ld l,e			;6d69   ; el maximo
	ld h,d			;6d6a
L_6D6B:
	ex de,hl			;6d6b   ; a DE
	pop hl			;6d6c   ; HL
	ld (hl),d			;6d6d   ; guardadas
	dec hl			;6d6e
	ld (hl),e			;6d6f
	ld a,(0c8c1h)		;6d70   ; el cursor
	ld (0c8c0h),a		;6d73   ; la casilla
	call ev3F_cursor_borra		;6d76
	call ev3F_arma_balas		;6d79
	call ev3F_cursor_pinta		;6d7c
	ld a,065h		;6d7f   ; el sonido 0x65
	jp 00257h		;6d81   ; -> motor L_0257 | se pide
ev3F_balas_sin_dinero:		; El texto de no llegar para las balas
	call 01d17h		;6d84   ; -> motor L_1D17 | la ventana
	ld de,06e09h		;6d87
	ld a,(0c816h)		;6d8a   ; 0xC816
	or a			;6d8d   ; 0?
	jr z,L_6D93		;6d8e   ; si
	ld de,06f04h		;6d90
L_6D93:
	ld a,(0c8c3h)		;6d93   ; 0xC8C3
	or a			;6d96   ; 0?
	jr z,L_6DC2		;6d97   ; si
	ld de,01043h		;6d99   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6d9c   ; -> motor lee_variable | se lee
	or a			;6d9f   ; 0?
	ld de,06fc2h		;6da0
	jr z,L_6DC2		;6da3   ; si
	ld de,06ff6h		;6da5
	jr L_6DC2		;6da8   ; y sigue
ev3F_balas_llena:		; El texto de arma llena; el sonido 0x92 y el texto
	call 01d17h		;6daa   ; -> motor L_1D17 | la ventana
	ld de,06ebch		;6dad
	ld a,(0c816h)		;6db0   ; 0xC816
	or a			;6db3   ; 0?
	jr z,L_6DB9		;6db4   ; si
	ld de,06f7bh		;6db6
L_6DB9:
	ld a,(0c8c3h)		;6db9   ; 0xC8C3
	or a			;6dbc   ; 0?
	jr z,L_6DC2		;6dbd   ; si
	ld de,06ff6h		;6dbf
L_6DC2:
	call ev3F_no		;6dc2
	ld a,002h		;6dc5   ; 2
	ld (0c0d2h),a		;6dc7   ; 0xC0D2
	ld (0c0cdh),a		;6dca   ; 0xC0CD
	call 01ab4h		;6dcd   ; -> motor L_1AB4 | se escribe
	xor a			;6dd0   ; 0
	ld (0c0d2h),a		;6dd1   ; 0xC0D2
	ld (0c0cdh),a		;6dd4   ; 0xC0CD
	jr L_6DDC		;6dd7   ; y sigue
ev3F_balas_texto:		; La ventana y el texto de las balas
	call 01d17h		;6dd9   ; -> motor L_1D17 | la ventana
L_6DDC:
	ld de,06e9bh		;6ddc
	ld a,(0c816h)		;6ddf   ; 0xC816
	or a			;6de2   ; 0?
	jr z,L_6DE8		;6de3   ; si
	ld de,06f61h		;6de5
L_6DE8:
	ld a,(0c8c3h)		;6de8   ; 0xC8C3
	or a			;6deb   ; 0?
	jr z,L_6DF1		;6dec   ; si
	ld de,06ff6h		;6dee
L_6DF1:
	jp 01ab4h		;6df1   ; -> motor L_1AB4 | se escribe

; ----------------------------------------------------------------------
; DATOS ev3F_textos: Los textos de la armeria (ordenes del texto del motor):
;   0x6DF4 y 0x6EF3 el menu, 0x6E09/0x6F04 sin dinero, 0x6E31/0x6F17 sin RANK,
;   0x6E62/0x6F2F sin ranura, 0x6E82/0x6F4B lleno, 0x6EDA/0x6F98 sin poner,
;   0x6FC2, 0x6FD8, 0x6FF6 (los segundos, con la variable 0x10DA)
;   0x6df4..0x7000  (524 bytes)
DATA_ev3F_textos:
	defb 0ffh,01fh,002h,0f0h,0ffh,004h,0fah,087h,0fch,09dh,089h,080h,09ch,0a1h,07fh,0fch	; 6df4  ................
	defb 0a7h,0e5h,0f1h,0ffh,000h,0ffh,01fh,002h,0f0h,0ffh,004h,0fah,078h,001h,079h,0fch	; 6e04  ............x.y.
	defb 083h,09bh,0a1h,08ch,0fbh,0ffh,001h,0feh,096h,0aah,087h,0fah,079h,081h,07bh,0fch	; 6e14  ............y.{.
	defb 07dh,087h,07fh,0fch,0a7h,0e6h,0f1h,0ffh,001h,0ffh,003h,0ffh,000h,0ffh,01fh,002h	; 6e24  }...............
	defb 0f0h,07eh,0fch,0a1h,08bh,0a1h,07fh,0fch,0a7h,079h,0fch,0fah,0ffh,001h,0feh,078h	; 6e34  .~.......y.....x
	defb 006h,07eh,0a1h,089h,08dh,0fah,092h,083h,0fch,0fah,010h,075h,07dh,088h,081h,0a1h	; 6e44  .~.........u}...
	defb 099h,076h,07fh,0fch,0a7h,088h,0fbh,0f1h,0ffh,001h,0ffh,003h,0ffh,000h,0ffh,01fh	; 6e54  .v..............
	defb 002h,0f0h,0ffh,004h,0fah,096h,076h,096h,086h,0a1h,088h,0fbh,002h,003h,004h,089h	; 6e64  ......v.........
	defb 075h,09dh,087h,07bh,082h,0fch,0e6h,0f1h,0ffh,001h,0ffh,003h,0ffh,000h,0ffh,01fh	; 6e74  u..{............
	defb 002h,0f0h,082h,08ch,002h,003h,08dh,0fah,096h,076h,096h,086h,0a1h,082h,0fch,0e6h	; 6e84  .........v......
	defb 0f1h,0ffh,001h,0ffh,003h,0ffh,000h,0ffh,009h,0ffh,01fh,002h,0f0h,087h,0fch,09dh	; 6e94  ................
	defb 089h,0fah,0aeh,0c2h,0d3h,0b1h,0fch,0ech,0e7h,0bbh,0deh,0ech,0b6h,0fch,080h,09ch	; 6ea4  ................
	defb 0a1h,07fh,0fch,0a7h,0e5h,0f1h,0ffh,000h,0ffh,01fh,002h,0f0h,082h,075h,085h,08dh	; 6eb4  .............u..
	defb 0fah,096h,076h,0c6h,0d3h,0e7h,0bbh,0deh,0ech,0b6h,0fch,07fh,087h,09ch,082h,0fch	; 6ec4  ..v.............
	defb 0e6h,0f1h,0ffh,003h,0ffh,000h,0ffh,01fh,002h,0f0h,0ffh,004h,0fah,002h,003h,004h	; 6ed4  ................
	defb 089h,075h,09dh,087h,07bh,082h,0fch,0e6h,0f1h,0ffh,001h,0ffh,003h,0ffh,000h,0f0h	; 6ee4  .u..{...........
	defb 0ffh,004h,07eh,0a1h,0fah,087h,0fch,09dh,089h,07fh,092h,080h,0e5h,0f1h,0ffh,000h	; 6ef4  ..~.............
	defb 0f0h,078h,001h,079h,0fch,083h,09bh,092h,081h,0a1h,099h,0e7h,0e7h,0e7h,0f1h,0ffh	; 6f04  .x.y............
	defb 003h,0ffh,000h,0f0h,082h,09dh,08dh,092h,083h,0fch,010h,075h,07dh,088h,081h,092h	; 6f14  ...........u}...
	defb 081h,0a1h,08bh,0e7h,0e7h,0e7h,0f1h,0ffh,003h,0ffh,000h,0f0h,096h,076h,096h,086h	; 6f24  .............v..
	defb 092h,081h,0a1h,08bh,0e7h,0e7h,0e7h,002h,003h,004h,090h,007h,09dh,086h,078h,07ah	; 6f34  ..............xz
	defb 092h,080h,0f1h,0ffh,003h,0ffh,000h,0f0h,082h,08ch,002h,003h,08dh,096h,076h,0fah	; 6f44  ..............v.
	defb 096h,086h,092h,081h,0a1h,0e7h,0e7h,0e7h,0f1h,0ffh,003h,0ffh,000h,0ffh,009h,0f0h	; 6f54  ................
	defb 087h,0fch,09dh,089h,0aeh,0c2h,0d3h,0b1h,0fch,0ech,0e7h,0bbh,0deh,0ech,0b6h,0fch	; 6f64  ................
	defb 07fh,092h,080h,0e5h,0f1h,0ffh,000h,0f0h,082h,09dh,08dh,096h,076h,0c6h,0d3h,0e7h	; 6f74  ............v...
	defb 0bbh,0deh,0ech,0b6h,0fch,07fh,086h,092h,080h,07ch,087h,0fch,0e7h,0e7h,0e7h,0f1h	; 6f84  .........|......
	defb 0ffh,003h,0ffh,000h,0f0h,002h,003h,004h,090h,007h,09dh,086h,078h,07ah,092h,080h	; 6f94  ............xz..
	defb 0f1h,0ffh,003h,0ffh,000h,0ffh,01fh,004h,0f0h,0b2h,0b7h,0d2h,0d7h,0fah,08fh,0fch	; 6fa4  ................
	defb 09dh,0a1h,087h,0fch,0b6h,0c9h,0b7h,0b0h,0e5h,0f1h,0ffh,006h,0ffh,000h,0ffh,01fh	; 6fb4  ................
	defb 004h,0f0h,0afh,0b0h,0c2h,0b0h,0fch,0fah,0bah,0d2h,0c9h,0b8h,0d8h,0f1h,0ffh,001h	; 6fc4  ................
	defb 0ffh,003h,0ffh,000h,0ffh,01fh,004h,0f0h,0ach,0e1h,0c4h,0fdh,0ach,0bdh,0fch,0b7h	; 6fd4  ................
	defb 0e6h,0feh,0cdh,0adh,0fah,0cdh,0bdh,0c9h,0b8h,0d8h,0fbh,0f1h,0ffh,001h,0ffh,003h	; 6fe4  ................
	defb 0ffh,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ff4  ............
