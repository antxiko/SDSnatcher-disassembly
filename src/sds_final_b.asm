; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - final_b (se ejecuta en 0x2000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x02000


; ======================================================================
; CODIGO 0x2000..0x204f  (79 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Programa del disco 3 (0x558 x24): la secuencia del final, por estados  =====
; ----------------------------------------------------------------------
final_b:		; Entrada (carga_d3 0xD003): registros del VDP, graficos, el banco 11, y los estados del final hasta el ultimo
	di			;2000
	ld a,0c9h		;2001   ; 0x38 = ret mientras se prepara
	ld (00038h),a		;2003   ; ...mientras se usa el disco
	ld sp,0dd00h		;2006   ; la pila
	ld a,003h		;2009   ; 0xC93E = 3: la parte del juego
	ld (0c93eh),a		;200b   ; 0xC93E escena = A (escena del titulo)
	call registros_vdp_b		;200e   ; 3 registros del VDP (tabla 0x204F)
	call L_33CD		;2011   ; prepara
	call 00a0dh		;2014   ; -> nucleo lee_130 | lee 0x130 x16 al banco 11
	call graficos_final		;2017   ; los graficos del final
	call 009d2h		;201a   ; -> nucleo espera_256_ganchos | 256 cuadros
	xor a			;201d   ; a cero:
	ld (0c986h),a		;201e   ; una sola fuente
	ld (0c028h),a		;2021
	ld (0c219h),a		;2024   ; sin fundido
	ld (0c94eh),a		;2027   ; ningun retrato habla
	di			;202a
	ld hl,0208ch		;202b   ; la interrupcion: jp 0x208C
	ld (00039h),hl		;202e
	ld a,0c3h		;2031   ; 0x38 = jp: la interrupcion otra vez
	ld (00038h),a		;2033
	ei			;2036   ; en marcha
final_bucle:		; Los estados una y otra vez
	call final_estados		;2037
	jr final_bucle		;203a
registros_vdp_b:		; Los 3 pares (registro, valor) de 0x204F al VDP
	ld b,003h		;203c   ; 3
	ld hl,0204fh		;203e
L_2041:
	push bc			;2041
	ld c,(hl)			;2042   ; C = el registro del VDP (vdp_registro)
	inc hl			;2043
	ld b,(hl)			;2044   ; B = el valor (vdp_registro)
	inc hl			;2045
	push hl			;2046
	call 00429h		;2047   ; -> nucleo vdp_registro | al VDP
	pop hl			;204a
	pop bc			;204b
	djnz L_2041		;204c
	ret			;204e

; ----------------------------------------------------------------------
; DATOS tabla_vdp_b: 3 pares (registro, valor) del VDP
;   0x204f..0x2055  (6 bytes)
DATA_tabla_vdp_b:
	defb 005h,0dfh	; 204f
	defb 00bh,000h	; 2051
	defb 006h,00fh	; 2053

; ======================================================================
; CODIGO 0x2055..0x2115  (192 bytes)
; ======================================================================


graficos_final:		; Lee y descomprime a la VRAM 0x4F2 x13, 0x502 x9 y 0x510 x24 (disco 3)
	ld de,004f2h		;2055   ; desde 0x4F2...
	ld h,00dh		;2058   ; ...13 sectores
	call lee_descomprime_b		;205a
	ld de,00502h		;205d   ; desde 0x502, 9
	ld h,009h		;2060
	call lee_descomprime_b		;2062
	ld de,00510h		;2065   ; desde 0x510, 24
	ld h,018h		;2068
	call lee_descomprime_b		;206a
	ret			;206d
lee_descomprime_b:		; Lee H sectores desde DE en 0x8000 y los descomprime a la VRAM
	call lee_8000_b		;206e
	ld hl,08000h		;2071   ; HL = los graficos comprimidos (descomprime_vram)
	call 00a30h		;2074   ; -> nucleo descomprime_vram
	ret			;2077
lee_8000_b:		; Lee H sectores desde DE en 0x8000
	push hl			;2078   ; se guardan
	push de			;2079
	ld de,08000h		;207a   ; DE = el DTA (1Ah) o el primer sector (2Fh) (BDOS)
	ld c,01ah		;207d   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;207f   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	pop de			;2082   ; de vuelta
	pop hl			;2083
	ld l,000h		;2084   ; HL = H sectores y L la unidad (2Fh) (BDOS)
	ld c,02fh		;2086   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;2088   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ret			;208b
interrupcion_b:		; La interrupcion de final_b (0x38 salta aqui): guarda todos los registros y llama a 0x20B9
	di			;208c   ; sin interrupciones
	push af			;208d   ; AF...
	ex af,af'			;208e   ; ...y su alterno
	push af			;208f
	push bc			;2090   ; BC, DE, HL
	push de			;2091
	push hl			;2092
	exx			;2093   ; los alternos
	push bc			;2094   ; BC'
	push de			;2095
	push hl			;2096
	push ix		;2097   ; IX, IY
	push iy		;2099   ; IY
	call cada_cuadro_b		;209b   ; lo de cada cuadro
	pop iy		;209e   ; todo como estaba
	pop ix		;20a0   ; IX
	pop hl			;20a2
	pop de			;20a3
	pop bc			;20a4
	exx			;20a5   ; los alternos
	pop hl			;20a6   ; los normales
	pop de			;20a7   ; DE
	pop bc			;20a8
	pop af			;20a9
	ex af,af'			;20aa   ; AF alterno
	pop af			;20ab   ; AF
	ei			;20ac   ; interrupciones otra vez
	ret			;20ad   ; fuera
salto_libre_b:		; jp a una direccion que se escribe en marcha. Ningun call ni jp la nombra (buscado en todos los modulos)
	jp 00000h		;20ae   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
lee_s0_b:		; Lee el S#0 del VDP (borra la peticion de interrupcion)
	ld a,(00006h)		;20b1
	inc a			;20b4
	ld c,a			;20b5
	in a,(c)		;20b6
	ret			;20b8
cada_cuadro_b:		; Cada interrupcion: S#0, la pagina que se ve (R#2 segun 0xC028: el doble bufer de los creditos), sonido_cuadro y los contadores
	call lee_s0_b		;20b9   ; el S#0
	ld a,(00007h)		;20bc   ; el puerto de control
	inc a			;20bf
	ld c,a			;20c0
	ld a,(0c028h)		;20c1   ; la pagina de ahora...
	rrca			;20c4   ; ...a los bits 5-6 de R#2
	rrca			;20c5
	rrca			;20c6
	and 060h		;20c7
	or 01fh		;20c9   ; con los bits 0-4 a 1
	out (c),a		;20cb   ; R#2: la pagina que se ve
	ld a,082h		;20cd
	out (c),a		;20cf   ; al registro R#2 tabla de nombres
	call 00260h		;20d1   ; -> nucleo sonido_cuadro | un cuadro de sonido
	ld hl,0c018h		;20d4   ; HL apunta a 0xC018 en_interrupcion (1 mientras la interrupcion hace sus cosas (no se reentra))
	ld a,(hl)			;20d7   ; ya dentro?
	and a			;20d8
	ret nz			;20d9
	inc (hl)			;20da   ; dentro
	call 00200h		;20db   ; -> nucleo cuenta_cuadro | contadores
	xor a			;20de
	ld (0c018h),a		;20df   ; 0xC018 en_interrupcion = A (1 mientras la interrupcion hace sus cosas (no se reentra))
	inc a			;20e2
	ld (0c805h),a		;20e3   ; 0xC805 paso_cuadro = A (1: paso un cuadro (la interrupcion lo pone))
	ld hl,0c92ah		;20e6   ; HL apunta a 0xC92A cuadros_d (contador de cuadros)
	inc (hl)			;20e9   ; 0xC92A + 1
	ret			;20ea
final_estados:		; Estado 0 y cada cuadro el texto y el estado (0xC800, tabla 0x2115) hasta que 0xC817 diga basta
	xor a			;20eb
	ld (0c817h),a		;20ec   ; 0xC817 fin_presentacion = A (distinto de 0: acaba la presentacion)
	ld (0c800h),a		;20ef   ; 0xC800 estado = A (estado del titulo)
	ld (0c801h),a		;20f2   ; 0xC801 subestado = A (subestado del titulo)
	ld (0ca10h),a		;20f5   ; 0xCA10 texto_estado = A (0 sin texto, 1 escribiendo, 2 orden)
L_20F8:
	xor a			;20f8
	ld (0c805h),a		;20f9   ; 0xC805 = 0
	call 00f51h		;20fc   ; -> nucleo texto_cuadro | el texto
	call final_estado		;20ff   ; el estado
L_2102:
	ld a,(0c805h)		;2102   ; espera a la interrupcion
	and a			;2105
	jr z,L_2102		;2106
	ld a,(0c817h)		;2108   ; acabo?
	and a			;210b
	jr z,L_20F8		;210c
	ret			;210e
final_estado:		; Salta por la tabla de 0x2115 segun 0xC800 (9 estados)
	ld a,(0c800h)		;210f   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;2112   ; -> nucleo salta_tabla | salta segun el estado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_2115: Tabla de saltos (9 destinos de codigo), tras el call de
;   0x2112
;   0x2115..0x2127  (18 bytes)
DATA_saltos_2115:
	defw 02127h,0213ch,0217fh,021afh,021dfh,02215h,0228ch,022aeh	; 2115
	defw 022c4h	; 2125  -> fb_estado_8

; ======================================================================
; CODIGO 0x2127..0x212d  (6 bytes)
; ======================================================================


fb_estado_0:		; Sonido 0x2C y al estado siguiente
	ld a,(0c801h)		;2127   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;212a   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_212D: Tabla de saltos (2 destinos de codigo), tras el call de
;   0x212A
;   0x212d..0x2131  (4 bytes)
DATA_saltos_212D:
	defw 02131h,02139h	; 212d  -> L_2131 L_2139

; ======================================================================
; CODIGO 0x2131..0x2142  (17 bytes)
; ======================================================================


L_2131:
	ld a,02ch		;2131   ; A = el sonido que se pide (pide_sonido)
	call 002f0h		;2133   ; -> nucleo pide_sonido
	jp 00c66h		;2136   ; -> nucleo subestado_siguiente
L_2139:
	jp 00c5bh		;2139   ; -> nucleo estado_siguiente
fb_estado_1:		; Escena 0x22C5, una espera y el texto de 0x2175; al acabar, 0x22FE
	ld a,(0c801h)		;213c   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;213f   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_2142: Tabla de saltos (3 destinos de codigo), tras el call de
;   0x213F
;   0x2142..0x2148  (6 bytes)
DATA_saltos_2142:
	defw 02148h,02153h,02167h	; 2142  -> L_2148 L_2153 L_2167

; ======================================================================
; CODIGO 0x2148..0x2175  (45 bytes)
; ======================================================================


L_2148:
	call escena_ciudad		;2148   ; la escena
	ld a,001h		;214b
	ld (0c807h),a		;214d   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;2150   ; -> nucleo subestado_siguiente
L_2153:
	call capas_b		;2153   ; anima
	ld hl,0c807h		;2156   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;2159   ; un cuadro menos de espera
	ret nz			;215a   ; aun no
	ld hl,02175h		;215b   ; HL = los 11 bytes de la ventana y el texto (lee_ventana)
	call 00edch		;215e   ; -> nucleo lee_ventana
	call 00f04h		;2161   ; -> nucleo texto_empieza
	jp 00c66h		;2164   ; -> nucleo subestado_siguiente
L_2167:
	call capas_b		;2167   ; anima
	ld a,(0ca10h)		;216a   ; el texto sigue
	or a			;216d   ; el texto aun se escribe?
	ret nz			;216e   ; si: nada este cuadro
	call escena_funde		;216f   ; al acabar
	jp 00c5bh		;2172   ; -> nucleo estado_siguiente

; ----------------------------------------------------------------------
; DATOS ventana_2175: Ventana del texto de fb_estado_1 para lee_ventana
;   (posicion, colores, lineas y el puntero al texto)
;   0x2175..0x217f  (10 bytes)
DATA_ventana_2175:
	defb 080h,010h,000h,001h,005h,0e8h,008h,004h,0dbh,02eh	; 2175  ..........

; ======================================================================
; CODIGO 0x217f..0x2185  (6 bytes)
; ======================================================================


fb_estado_2:		; Escena 0x2405 y el texto de 0x2F47 en la misma ventana; al acabar, 0x242E
	ld a,(0c801h)		;217f   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;2182   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_2185: Tabla de saltos (3 destinos de codigo), tras el call de
;   0x2182
;   0x2185..0x218b  (6 bytes)
DATA_saltos_2185:
	defw 0218bh,02196h,021a4h	; 2185  -> L_218B L_2196 L_21A4

; ======================================================================
; CODIGO 0x218b..0x21b5  (42 bytes)
; ======================================================================


L_218B:
	call escena_2		;218b
	ld a,001h		;218e
	ld (0c807h),a		;2190   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;2193   ; -> nucleo subestado_siguiente
L_2196:
	ld hl,0c807h		;2196   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;2199   ; un cuadro menos de espera
	ret nz			;219a   ; aun no
	ld hl,02f47h		;219b   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;219e   ; -> nucleo texto_cambia
	jp 00c66h		;21a1   ; -> nucleo subestado_siguiente
L_21A4:
	ld a,(0ca10h)		;21a4   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;21a7   ; el texto aun se escribe?
	ret nz			;21a8   ; si: nada este cuadro
	call escena_2_funde		;21a9
	jp 00c5bh		;21ac   ; -> nucleo estado_siguiente
fb_estado_3:		; Escena 0x2440 y el texto de 0x318F; al acabar, 0x2469
	ld a,(0c801h)		;21af   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;21b2   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_21B5: Tabla de saltos (3 destinos de codigo), tras el call de
;   0x21B2
;   0x21b5..0x21bb  (6 bytes)
DATA_saltos_21B5:
	defw 021bbh,021c6h,021d4h	; 21b5  -> L_21BB L_21C6 L_21D4

; ======================================================================
; CODIGO 0x21bb..0x21e5  (42 bytes)
; ======================================================================


L_21BB:
	call escena_3		;21bb
	ld a,001h		;21be
	ld (0c807h),a		;21c0   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;21c3   ; -> nucleo subestado_siguiente
L_21C6:
	ld hl,0c807h		;21c6   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;21c9   ; un cuadro menos de espera
	ret nz			;21ca   ; aun no
	ld hl,0318fh		;21cb   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;21ce   ; -> nucleo texto_cambia
	jp 00c66h		;21d1   ; -> nucleo subestado_siguiente
L_21D4:
	ld a,(0ca10h)		;21d4   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;21d7   ; el texto aun se escribe?
	ret nz			;21d8   ; si: nada este cuadro
	call escena_3_funde		;21d9
	jp 00c5bh		;21dc   ; -> nucleo estado_siguiente
fb_estado_4:		; Escena 0x22E0 y el texto de 0x3223; al acabar, 0x22FE
	ld a,(0c801h)		;21df   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;21e2   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_21E5: Tabla de saltos (3 destinos de codigo), tras el call de
;   0x21E2
;   0x21e5..0x21eb  (6 bytes)
DATA_saltos_21E5:
	defw 021ebh,021f6h,02207h	; 21e5  -> L_21EB sub_anima_titulo L_2207

; ======================================================================
; CODIGO 0x21eb..0x2278  (141 bytes)
; ======================================================================


L_21EB:
	call escena_ciudad_b		;21eb
	ld a,001h		;21ee
	ld (0c807h),a		;21f0   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;21f3   ; -> nucleo subestado_siguiente
sub_anima_titulo:		; Animacion hasta que acabe la espera; luego borra
	call capas_b		;21f6
	ld hl,0c807h		;21f9   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;21fc   ; un cuadro menos de espera
	ret nz			;21fd   ; aun no
	ld hl,03223h		;21fe   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2201   ; -> nucleo texto_cambia
	jp 00c66h		;2204   ; -> nucleo subestado_siguiente
L_2207:
	call capas_b		;2207
	ld a,(0ca10h)		;220a   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;220d   ; el texto aun se escribe?
	ret nz			;220e   ; si: nada este cuadro
	call escena_funde		;220f
	jp 00c5bh		;2212   ; -> nucleo estado_siguiente
fb_estado_5:		; Pantalla de tres lineas (como la presentacion): el texto de 0x2278 entero y los colores 1, 2 y 3 a blanco con 180 cuadros cada uno; fundido a negro
	call 0047fh		;2215   ; -> nucleo pantalla_off | pantalla apagada
	call 00450h		;2218   ; -> nucleo limpia_pantalla | limpia
	xor a			;221b   ; A = el color del borde (color_borde)
	call 004a4h		;221c   ; -> nucleo color_borde | borde negro
	call 00c1ch		;221f   ; -> nucleo paleta_negra | paleta negra
	call 00e57h		;2222   ; -> nucleo copia_paleta_negra | y su copia
	call 0059fh		;2225   ; -> nucleo espera_orden | que acabe la orden
	ld hl,02278h		;2228   ; HL = los 11 bytes de la ventana y el texto (lee_ventana)
	call 00edch		;222b   ; -> nucleo lee_ventana | la ventana
	call 00f04h		;222e   ; -> nucleo texto_empieza
	call 00f47h		;2231   ; -> nucleo texto_entero | entero
	call 00473h		;2234   ; -> nucleo pantalla_on | pantalla encendida
	ld c,001h		;2237   ; C = el color (fundido_color)
	ld de,07707h		;2239   ; DE = su valor final (fundido_color)
	ld a,006h		;223c   ; A = cuadros por paso (fundido_color)
	call 00dc3h		;223e   ; -> nucleo fundido_color
	ld hl,000b4h		;2241   ; HL = cuadros que se espera (espera_hl)
	call 0023dh		;2244   ; -> nucleo espera_hl
	ld c,002h		;2247   ; C = el color (fundido_color)
	ld de,07707h		;2249   ; DE = su valor final (fundido_color)
	ld a,006h		;224c   ; A = cuadros por paso (fundido_color)
	call 00dc3h		;224e   ; -> nucleo fundido_color
	ld hl,000b4h		;2251   ; HL = cuadros que se espera (espera_hl)
	call 0023dh		;2254   ; -> nucleo espera_hl
	ld c,003h		;2257   ; C = el color (fundido_color)
	ld de,07707h		;2259   ; DE = su valor final (fundido_color)
	ld a,006h		;225c   ; A = cuadros por paso (fundido_color)
	call 00dc3h		;225e   ; -> nucleo fundido_color
	ld hl,000b4h		;2261   ; HL = cuadros que se espera (espera_hl)
	call 0023dh		;2264   ; -> nucleo espera_hl
	ld hl,02282h		;2267   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;226a   ; -> nucleo copia_paleta_lista
	ld a,006h		;226d   ; A = cuadros por paso (fundido_salida)
	call 00d20h		;226f   ; -> nucleo fundido_salida
	call 00450h		;2272   ; -> nucleo limpia_pantalla | limpia
	jp 00c5bh		;2275   ; -> nucleo estado_siguiente

; ----------------------------------------------------------------------
; DATOS ventana_2278: Ventana y texto de las tres lineas de fb_estado_5, y la
;   paleta de 0x2282
;   0x2278..0x228c  (20 bytes)
DATA_ventana_2278:
	defb 048h,010h,000h,001h,003h,0e8h,001h,008h,0c8h,032h,001h,077h,007h,002h,077h,007h	; 2278  H........2.w..w.
	defb 003h,077h,007h,0ffh	; 2288

; ======================================================================
; CODIGO 0x228c..0x2292  (6 bytes)
; ======================================================================


fb_estado_6:		; Sonido 0x2D, la escena 0x247B y 180 cuadros
	ld a,(0c801h)		;228c   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;228f   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_2292: Tabla de saltos (2 destinos de codigo), tras el call de
;   0x228F
;   0x2292..0x2296  (4 bytes)
DATA_saltos_2292:
	defw 02296h,022a6h	; 2292  -> L_2296 sub5_4_titulo

; ======================================================================
; CODIGO 0x2296..0x22b4  (30 bytes)
; ======================================================================


L_2296:
	ld a,02dh		;2296   ; A = el sonido que se pide (pide_sonido)
	call 002f0h		;2298   ; -> nucleo pide_sonido
	call escena_4		;229b   ; la escena
	ld a,0b4h		;229e
	ld (0c807h),a		;22a0   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;22a3   ; -> nucleo subestado_siguiente
sub5_4_titulo:		; Espera y al estado siguiente
	ld hl,0c807h		;22a6   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;22a9   ; un cuadro menos de espera
	ret nz			;22aa   ; aun no
	jp 00c5bh		;22ab   ; -> nucleo estado_siguiente
fb_estado_7:		; Los creditos (0x24B6) y luego 0x24EC; al acabar, al estado siguiente
	ld a,(0c801h)		;22ae   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;22b1   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_22B4: Tabla de saltos (2 destinos de codigo), tras el call de
;   0x22B1
;   0x22b4..0x22b8  (4 bytes)
DATA_saltos_22B4:
	defw 022b8h,022beh	; 22b4  -> L_22B8 L_22BE

; ======================================================================
; CODIGO 0x22b8..0x24fd  (581 bytes)
; ======================================================================


L_22B8:
	call creditos_empiezan		;22b8
	jp 00c66h		;22bb   ; -> nucleo subestado_siguiente
L_22BE:
	call L_24EC		;22be
	jp 00c5bh		;22c1   ; -> nucleo estado_siguiente
fb_estado_8:		; Ultimo estado: nada (ret)
	ret			;22c4
escena_ciudad:		; Paleta a blanco, pagina limpia, fondo de capas (0x232B) y fundido desde negro (8 cuadros) a la paleta de 0x3327
	call colores_blancos		;22c5   ; colores 1-15 a blanco
	call pagina0_negra		;22c8   ; la pagina 0 a cero
	call fondo_capas		;22cb   ; el fondo
	call 00e57h		;22ce   ; -> nucleo copia_paleta_negra | la copia a negro
	ld hl,03327h		;22d1   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;22d4   ; -> nucleo copia_paleta_lista
	call 00473h		;22d7   ; -> nucleo pantalla_on | pantalla encendida
	ld a,008h		;22da   ; A = cuadros por paso (fundido_desde_blanco)
	call 00d4bh		;22dc   ; -> nucleo fundido_desde_blanco
	ret			;22df
escena_ciudad_b:		; Lo mismo desde negro, sin poner blanco
	call 0047fh		;22e0   ; -> nucleo pantalla_off | pantalla apagada
	call 00c1ch		;22e3   ; -> nucleo paleta_negra | paleta negra
	call 00450h		;22e6   ; -> nucleo limpia_pantalla | limpia
	call fondo_capas		;22e9   ; el fondo
	call 00e57h		;22ec   ; -> nucleo copia_paleta_negra
	ld hl,03327h		;22ef   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;22f2   ; -> nucleo copia_paleta_lista
	call 00473h		;22f5   ; -> nucleo pantalla_on | pantalla encendida
	ld a,008h		;22f8   ; A = cuadros por paso (fundido_entrada)
	call 00d4fh		;22fa   ; -> nucleo fundido_entrada
	ret			;22fd
escena_funde:		; Fundido a negro (8 cuadros) desde la paleta de 0x3327 y limpia
	call 00e57h		;22fe   ; -> nucleo copia_paleta_negra | la copia...
	ld hl,03327h		;2301   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;2304   ; -> nucleo copia_paleta_lista
	ld a,008h		;2307   ; A = cuadros por paso (fundido_salida)
	call 00d20h		;2309   ; -> nucleo fundido_salida
	call 00450h		;230c   ; -> nucleo limpia_pantalla
	ret			;230f
colores_blancos:		; Los colores 1-15 a blanco (0x7707)
	ld bc,00f01h		;2310   ; 15 colores desde el 1
	ld de,07707h		;2313
L_2316:
	ld a,c			;2316   ; A = el color (paleta_color)
	call 004adh		;2317   ; -> nucleo paleta_color
	inc c			;231a   ; el siguiente
	djnz L_2316		;231b
	ret			;231d
pagina0_negra:		; La pagina 0 a cero (256 x 212)
	ld hl,00000h		;231e
	ld bc,000d4h		;2321
	xor a			;2324   ; A = byte de color (rect_lleno)
	ld d,000h		;2325   ; D = pagina (rect_lleno)
	call 006c3h		;2327   ; -> nucleo rect_lleno
	ret			;232a
fondo_capas:		; Monta el fondo: copias desde la pagina 2, un LMMM transparente (0x88) y dos copias a la pagina 1; capa 1 en 0 con velocidad 0x80
	ld hl,00000h		;232b   ; HL = desde (x, y) (copia_hmmm)
	ld de,02018h		;232e   ; DE = a (x, y) (copia_hmmm)
	ld bc,0c028h		;2331   ; BC = ancho x alto (copia_hmmm)
	ld a,002h		;2334   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;2336   ; -> nucleo copia_hmmm
	ld hl,00028h		;2339   ; HL = desde (x, y) (copia_lmmm)
	ld de,02030h		;233c   ; DE = a (x, y) (copia_lmmm)
	ld bc,0c038h		;233f   ; BC = ancho x alto (copia_lmmm)
	ld a,088h		;2342   ; A = paginas y operacion logica (copia_lmmm)
	call 00743h		;2344   ; -> nucleo copia_lmmm
	ld hl,00000h		;2347   ; HL = desde (x, y) (copia_hmmm)
	ld de,00000h		;234a   ; DE = a (x, y) (copia_hmmm)
	ld bc,00028h		;234d   ; BC = ancho x alto (copia_hmmm)
	ld a,006h		;2350   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;2352   ; -> nucleo copia_hmmm
	ld hl,00028h		;2355   ; HL = desde (x, y) (copia_hmmm)
	ld de,00028h		;2358   ; DE = a (x, y) (copia_hmmm)
	ld bc,00038h		;235b   ; BC = ancho x alto (copia_hmmm)
	ld a,006h		;235e   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;2360   ; -> nucleo copia_hmmm
	call 00473h		;2363   ; -> nucleo pantalla_on | pantalla encendida
	ld hl,00000h		;2366   ; la capa en 0
	ld (0c809h),hl		;2369
	ld hl,00080h		;236c   ; velocidad 0x80
	ld (0c811h),hl		;236f
	ret			;2372
capas_b:		; Mueve la capa (0x23AF) y pinta las tres franjas: cada una desplazada su x (0xC80A, 0, 0xC80A)
	call capa_avanza_b		;2373   ; mueve
	ld a,(0c80ah)		;2376   ; la x de la capa 1
	ld h,a			;2379
	ld l,018h		;237a   ; franja de y = 0x18
	ld e,080h		;237c   ; 128 x 16
	ld c,010h		;237e
	xor a			;2380   ; tipo 0
	call franja		;2381
	xor a			;2384   ; la de y = 0x28, x = 0
	ld h,a			;2385
	ld l,028h		;2386
	ld e,080h		;2388
	ld c,010h		;238a
	ld a,001h		;238c   ; tipo 1
	call franja		;238e
	ld a,(0c80ah)		;2391   ; la de arriba, desplazada
	ld h,a			;2394
	ld l,000h		;2395
	ld e,018h		;2397
	ld c,018h		;2399
	ld a,002h		;239b   ; tipo 2
	call franja		;239d
	ld hl,00080h		;23a0   ; HL = desde (x, y) (copia_hmmm)
	ld de,02030h		;23a3   ; DE = a (x, y) (copia_hmmm)
	ld bc,0c010h		;23a6   ; BC = ancho x alto (copia_hmmm)
	ld a,001h		;23a9   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;23ab   ; -> nucleo copia_hmmm
	ret			;23ae
capa_avanza_b:		; 0xC809 += 0xC811
	ld hl,(0c809h)		;23af
	ld de,(0c811h)		;23b2
	add hl,de			;23b6
	ld (0c809h),hl		;23b7
	ret			;23ba
franja:		; Pinta una franja H (x), L (y), E x C de tipo A (0xD700): si no cabe entera, en dos trozos que dan la vuelta
	ld (0d700h),a		;23bb   ; el tipo
	ld d,000h		;23be
	cp 002h		;23c0   ; tipo 2: desde y + 0x20
	jr nz,copia_vuelta_titulo		;23c2
	ld d,020h		;23c4
copia_vuelta_titulo:		; Copia una franja que da la vuelta por el borde (dos copias)
	ld a,h			;23c6   ; la x
	ld h,a			;23c7
	cp 041h		;23c8   ; cabe entera?
	jr c,L_23E5		;23ca
	neg		;23cc   ; lo que queda hasta el borde
	ld b,a			;23ce
	push hl			;23cf   ; HL, DE y BC se guardan
	push de			;23d0
	push bc			;23d1
	call franja_copia		;23d2   ; el trozo de la derecha
	pop bc			;23d5   ; de vuelta
	pop de			;23d6
	pop hl			;23d7
	ld a,d			;23d8   ; x del destino + lo copiado
	add a,b			;23d9   ; + lo copiado
	ld d,a			;23da
	ld a,0c0h		;23db   ; el resto...
	sub b			;23dd
	ld b,a			;23de
	ld h,000h		;23df   ; ...desde x = 0
	call franja_copia		;23e1   ; el de la izquierda
	ret			;23e4
L_23E5:
	ld b,0c0h		;23e5   ; entera: 0xC0 de ancho
	call franja_copia		;23e7
	ret			;23ea
franja_copia:		; LMMM segun el tipo: 1 con operacion 0x58, 2 con 0x40, otro con 0x50
	ld a,(0d700h)		;23eb   ; el tipo
	dec a			;23ee
	jr z,L_23F9		;23ef
	dec a			;23f1
	jr z,L_23FF		;23f2
	ld a,050h		;23f4   ; A = paginas y operacion logica (copia_lmmm)
	jp 00743h		;23f6   ; -> nucleo copia_lmmm
L_23F9:
	ld a,058h		;23f9   ; A = paginas y operacion logica (copia_lmmm)
	call 00743h		;23fb   ; -> nucleo copia_lmmm
	ret			;23fe
L_23FF:
	ld a,040h		;23ff   ; A = paginas y operacion logica (copia_lmmm)
	call 00743h		;2401   ; -> nucleo copia_lmmm
	ret			;2404
escena_2:		; Copia la imagen (0x60, 0) de la pagina 2 a (0x20, 0x40) y fundido desde negro a la paleta de 0x3355
	call 0047fh		;2405   ; -> nucleo pantalla_off | pantalla apagada
	call 00c1ch		;2408   ; -> nucleo paleta_negra | paleta negra
	call 00450h		;240b   ; -> nucleo limpia_pantalla | limpia
	ld hl,00060h		;240e   ; HL = desde (x, y) (copia_hmmm)
	ld de,04020h		;2411   ; DE = a (x, y) (copia_hmmm)
	ld bc,08050h		;2414   ; BC = ancho x alto (copia_hmmm)
	ld a,002h		;2417   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;2419   ; -> nucleo copia_hmmm
	call 00e57h		;241c   ; -> nucleo copia_paleta_negra
	ld hl,03355h		;241f   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;2422   ; -> nucleo copia_paleta_lista
	call 00473h		;2425   ; -> nucleo pantalla_on | pantalla encendida
	ld a,008h		;2428   ; A = cuadros por paso (fundido_entrada)
	call 00d4fh		;242a   ; -> nucleo fundido_entrada
	ret			;242d
escena_2_funde:		; Fundido a negro desde la paleta de 0x3355
	call 00e57h		;242e   ; -> nucleo copia_paleta_negra
	ld hl,03355h		;2431   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;2434   ; -> nucleo copia_paleta_lista
	ld a,008h		;2437   ; A = cuadros por paso (fundido_salida)
	call 00d20h		;2439   ; -> nucleo fundido_salida
	call 00450h		;243c   ; -> nucleo limpia_pantalla
	ret			;243f
escena_3:		; Copia la imagen (0x60, 0x80) de la pagina 2 y fundido desde negro a la paleta de 0x3383
	call 0047fh		;2440   ; -> nucleo pantalla_off | pantalla apagada
	call 00c1ch		;2443   ; -> nucleo paleta_negra | paleta negra
	call 00450h		;2446   ; -> nucleo limpia_pantalla | limpia
	ld hl,08060h		;2449   ; HL = desde (x, y) (copia_hmmm)
	ld de,04020h		;244c   ; DE = a (x, y) (copia_hmmm)
	ld bc,08050h		;244f   ; BC = ancho x alto (copia_hmmm)
	ld a,002h		;2452   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;2454   ; -> nucleo copia_hmmm
	call 00e57h		;2457   ; -> nucleo copia_paleta_negra
	ld hl,03383h		;245a   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;245d   ; -> nucleo copia_paleta_lista
	call 00473h		;2460   ; -> nucleo pantalla_on | pantalla encendida
	ld a,008h		;2463   ; A = cuadros por paso (fundido_entrada)
	call 00d4fh		;2465   ; -> nucleo fundido_entrada
	ret			;2468
escena_3_funde:		; Fundido a negro desde la paleta de 0x3383
	call 00e57h		;2469   ; -> nucleo copia_paleta_negra
	ld hl,03383h		;246c   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;246f   ; -> nucleo copia_paleta_lista
	ld a,008h		;2472   ; A = cuadros por paso (fundido_salida)
	call 00d20h		;2474   ; -> nucleo fundido_salida
	call 00450h		;2477   ; -> nucleo limpia_pantalla
	ret			;247a
escena_4:		; Copia la imagen (0, 0) de la pagina 3 a (0x28, 0) y fundido desde negro a la paleta de 0x33A8
	call 0047fh		;247b   ; -> nucleo pantalla_off | pantalla apagada
	call 00c1ch		;247e   ; -> nucleo paleta_negra | paleta negra
	call 00450h		;2481   ; -> nucleo limpia_pantalla | limpia
	ld hl,00000h		;2484   ; HL = desde (x, y) (copia_hmmm)
	ld de,00028h		;2487   ; DE = a (x, y) (copia_hmmm)
	ld bc,00080h		;248a   ; BC = ancho x alto (copia_hmmm)
	ld a,003h		;248d   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;248f   ; -> nucleo copia_hmmm
	call 00e57h		;2492   ; -> nucleo copia_paleta_negra
	ld hl,033a8h		;2495   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;2498   ; -> nucleo copia_paleta_lista
	call 00473h		;249b   ; -> nucleo pantalla_on | pantalla encendida
	ld a,008h		;249e   ; A = cuadros por paso (fundido_entrada)
	call 00d4fh		;24a0   ; -> nucleo fundido_entrada
	ret			;24a3
escena_4_funde:		; Fundido a negro desde la paleta de 0x33A8. Ningun call ni jp la nombra (buscado en todos los modulos)
	call 00e57h		;24a4   ; -> nucleo copia_paleta_negra | la copia a negro
	ld hl,033a8h		;24a7   ; la paleta de destino
	call 00e88h		;24aa   ; -> nucleo copia_paleta_lista
	ld a,008h		;24ad   ; fundido a negro, 8 cuadros
	call 00d20h		;24af   ; -> nucleo fundido_salida
	call 00450h		;24b2   ; -> nucleo limpia_pantalla | limpia
	ret			;24b5
creditos_empiezan:		; Los creditos: 0xC979 = 1, el texto de 0x26C2 (0xC97B), color 1 a blanco, paginas a cero
	ld a,001h		;24b6
	ld (0c979h),a		;24b8   ; en marcha
	xor a			;24bb
	ld (0c989h),a		;24bc   ; a cero
	ld (0c028h),a		;24bf
	ld hl,026c2h		;24c2   ; el texto de los creditos
	ld (0c97bh),hl		;24c5   ; 0xC97B: por donde va
	call L_35BB		;24c8   ; prepara
	ld a,001h		;24cb   ; A = el color (paleta_color)
	ld de,07707h		;24cd
	call 004adh		;24d0   ; -> nucleo paleta_color
	ld hl,00000h		;24d3
	ld bc,00000h		;24d6
	xor a			;24d9   ; A = byte de color (rect_lleno)
	ld d,001h		;24da   ; D = pagina (rect_lleno)
	call 006c3h		;24dc   ; -> nucleo rect_lleno
	ld hl,00000h		;24df
	ld bc,00000h		;24e2
	xor a			;24e5   ; A = byte de color (rect_lleno)
	ld d,002h		;24e6   ; D = pagina (rect_lleno)
	call 006c3h		;24e8   ; -> nucleo rect_lleno
	ret			;24eb
L_24EC:
	call L_24F6		;24ec
	ld a,(0c979h)		;24ef
	or a			;24f2
	jr nz,L_24EC		;24f3
	ret			;24f5
L_24F6:
	ld a,(0c979h)		;24f6
	dec a			;24f9   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;24fa   ; -> nucleo salta_tabla

; ----------------------------------------------------------------------
; DATOS saltos_24FD: Tabla de saltos (3 destinos de codigo), tras el call de
;   0x24FA
;   0x24fd..0x2503  (6 bytes)
DATA_saltos_24FD:
	defw 02503h,02520h,02522h	; 24fd  -> creditos_cuadro L_2520 L_2522

; ======================================================================
; CODIGO 0x2503..0x26c2  (447 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Los creditos: un rodillo que sube punto a punto con dos paginas (0xC028 alterna)  =====
; ----------------------------------------------------------------------
creditos_cuadro:		; Un cuadro de los creditos: cuenta, letras nuevas, copia la pantalla desplazada a la otra pagina y cambia de pagina
	call creditos_linea		;2503   ; la cuenta de lineas
	call L_265E		;2506   ; letras nuevas si toca
	call creditos_centro		;2509   ; copia desplazada
	call L_253C		;250c   ; borra la de abajo
	call 0059fh		;250f   ; -> nucleo espera_orden | que acabe la orden
	ld a,(0c028h)		;2512   ; la otra pagina
	xor 001h		;2515
	ld (0c028h),a		;2517
	ret			;251a
L_251B:
	ld hl,0c979h		;251b
	inc (hl)			;251e
	ret			;251f
L_2520:
	jr L_251B		;2520
L_2522:
	call L_35C7		;2522
	xor a			;2525
	ld (0c979h),a		;2526
	ret			;2529
creditos_linea:		; 0xC989 + 1 (el desplazamiento); cada 8 lineas 0xC982 = 1 (toca otra fila de letras)
	xor a			;252a   ; 0
	ld (0c982h),a		;252b
	ld hl,0c989h		;252e   ; el desplazamiento
	inc (hl)			;2531   ; una linea mas
	ld a,(hl)			;2532
	and 007h		;2533   ; cada 8
	ret nz			;2535
	ld a,001h		;2536   ; toca otra fila
	ld (0c982h),a		;2538
	ret			;253b
L_253C:
	call creditos_parte1		;253c
	call creditos_parte2		;253f
	ret			;2542
creditos_parte1:		; Copia la primera franja (40 lineas) desplazada; si se pasa de 0xD9, en dos trozos
	ld a,(0c989h)		;2543   ; el desplazamiento
	cp 0d9h		;2546   ; 0xD9 o mas: dos trozos
	jr nc,creditos_parte1_dos		;2548
	ld l,a			;254a   ; la y de la fuente
	ld h,000h		;254b
	ld de,00000h		;254d   ; a (0, 0)
	ld bc,00028h		;2550   ; 40 lineas de alto
	call paginas_copia		;2553   ; las paginas
	call 006ffh		;2556   ; -> nucleo copia_hmmm | copia
	ret			;2559
creditos_parte1_dos:		; Lo mismo en dos trozos (hasta el final de la pagina y desde el principio)
	ld a,(0c989h)		;255a   ; el desplazamiento
	ld l,a			;255d
	ld h,000h		;255e
	neg		;2560   ; lo que queda hasta 256
	ld c,a			;2562
	ld b,000h		;2563
	ld de,00000h		;2565   ; a (0, 0)
	call paginas_copia		;2568   ; paginas
	call 006ffh		;256b   ; -> nucleo copia_hmmm | el primer trozo
	ld a,(0c989h)		;256e   ; el resto...
	add a,028h		;2571
	ld c,a			;2573
	ld b,000h		;2574
	ld hl,00000h		;2576   ; ...desde y = 0
	ld d,000h		;2579
	ld a,(0c989h)		;257b
	neg		;257e
	ld e,a			;2580
	call paginas_copia		;2581
	call 006ffh		;2584   ; -> nucleo copia_hmmm
	ret			;2587
creditos_parte2:		; La segunda franja (44 lineas desde y = 0xA8 en la pantalla)
	ld a,(0c989h)		;2588   ; desplazamiento + 0xA8
	add a,0a8h		;258b   ; se pasa?
	cp 0d5h		;258d
	jr nc,creditos_parte2_dos		;258f
	ld l,a			;2591   ; la y de la fuente
	ld h,000h		;2592
	ld de,000a8h		;2594   ; a y = 0xA8
	ld bc,0002ch		;2597   ; 44 lineas
	call paginas_copia		;259a   ; paginas
	call 006ffh		;259d   ; -> nucleo copia_hmmm | copia
	ret			;25a0
creditos_parte2_dos:		; La segunda franja en dos trozos
	ld a,(0c989h)		;25a1   ; el desplazamiento
	add a,0a8h		;25a4   ; + 0xA8
	ld l,a			;25a6
	ld h,000h		;25a7
	neg		;25a9   ; lo que queda
	ld c,a			;25ab
	ld b,000h		;25ac
	ld de,000a8h		;25ae   ; a y = 0xA8
	call paginas_copia		;25b1   ; paginas
	call 006ffh		;25b4   ; -> nucleo copia_hmmm | primer trozo
	ld a,(0c989h)		;25b7   ; el resto
	add a,0d4h		;25ba
	ld c,a			;25bc
	ld b,000h		;25bd
	ld hl,00000h		;25bf
	ld d,000h		;25c2
	ld a,(0c989h)		;25c4
	add a,0a8h		;25c7
	neg		;25c9
	add a,0a8h		;25cb
	ld e,a			;25cd
	call paginas_copia		;25ce
	call 006ffh		;25d1   ; -> nucleo copia_hmmm
	ret			;25d4
paginas_copia:		; A = las paginas de la copia: fuente la de ahora (0xC028 cambiado), destino 2
	ld a,(0c028h)		;25d5   ; la pagina de ahora
	xor 001h		;25d8   ; la otra
	rlca			;25da   ; a los bits 2-3
	rlca			;25db
	and 00ch		;25dc
	or 002h		;25de   ; fuente 2
	ret			;25e0
paginas_copia_b:		; Igual con la fuente 3
	ld a,(0c028h)		;25e1   ; la pagina
	xor 001h		;25e4   ; la otra
	rlca			;25e6
	rlca			;25e7
	and 00ch		;25e8
	or 003h		;25ea   ; fuente 3
	ret			;25ec
paginas_lmmm:		; A = paginas y operacion para LMMM: la otra pagina como destino, 0x80 | 8 (TIMP)
	ld a,(0c028h)		;25ed   ; la pagina
	xor 001h		;25f0   ; la otra
	rlca			;25f2   ; a los bits 4-5
	rlca			;25f3
	rlca			;25f4
	rlca			;25f5
	and 030h		;25f6
	or 080h		;25f8   ; fuente 2
	add a,008h		;25fa   ; operacion 8: TIMP (transparente)
	ret			;25fc
creditos_centro:		; La franja del centro (0x28-0xA8) desplazada, con transparencia; en dos trozos si se pasa
	ld hl,00000h		;25fd   ; desde (0, 0)...
	ld de,00028h		;2600   ; ...a (0, 0x28)
	ld bc,00080h		;2603   ; 128 de alto
	call paginas_copia_b		;2606   ; paginas
	call 006ffh		;2609   ; -> nucleo copia_hmmm | el fondo
	ld a,(0c989h)		;260c   ; desplazamiento + 0x28
	add a,028h		;260f
	cp 081h		;2611   ; se pasa?
	jr nc,creditos_centro_dos		;2613
	ld h,000h		;2615
	ld a,(0c989h)		;2617   ; la y de la fuente
	add a,028h		;261a
	ld l,a			;261c
	ld de,00028h		;261d   ; a y = 0x28
	ld bc,00080h		;2620   ; 128 lineas
	call paginas_lmmm		;2623   ; con transparencia
	call 00743h		;2626   ; -> nucleo copia_lmmm
	ret			;2629
creditos_centro_dos:		; El centro en dos trozos
	ld a,(0c989h)		;262a   ; el desplazamiento
	add a,028h		;262d   ; + 0x28
	ld l,a			;262f
	ld h,000h		;2630
	neg		;2632   ; lo que queda
	ld c,a			;2634
	ld b,000h		;2635
	ld de,00028h		;2637   ; a y = 0x28
	call paginas_lmmm		;263a   ; operacion
	call 00743h		;263d   ; -> nucleo copia_lmmm | primer trozo
	ld a,(0c989h)		;2640   ; el resto
	add a,0a8h		;2643
	ld c,a			;2645
	ld b,000h		;2646
	ld hl,00000h		;2648
	ld d,000h		;264b
	ld a,(0c989h)		;264d
	add a,028h		;2650
	neg		;2652
	add a,028h		;2654
	ld e,a			;2656
	call paginas_lmmm		;2657
	call 00743h		;265a   ; -> nucleo copia_lmmm
	ret			;265d
L_265E:
	ld a,(0c982h)		;265e
	or a			;2661
	ret z			;2662
	ld h,000h		;2663   ; H = x (rect_lleno)
	ld a,(0c989h)		;2665
	add a,0d8h		;2668
	ld l,a			;266a   ; L = y (rect_lleno)
	ld bc,00008h		;266b
	xor a			;266e   ; A = byte de color (rect_lleno)
	ld d,002h		;266f   ; D = pagina (rect_lleno)
	call 006c3h		;2671   ; -> nucleo rect_lleno
	xor a			;2674
	ld (0c97dh),a		;2675
creditos_texto:		; Lee el texto de los creditos (0xC97B): 0 = fila acabada, 1 = otra cosa (0x251B), si no una letra
	ld hl,(0c97bh)		;2678   ; por donde va
	ld a,(hl)			;267b   ; la letra
	inc hl			;267c
	ld (0c97bh),hl		;267d   ; avanza
	or a			;2680   ; 0: fila acabada
	ret z			;2681
	cp 001h		;2682   ; 1
	jp z,L_251B		;2684
	call creditos_letra		;2687   ; la letra
	jr creditos_texto		;268a   ; la siguiente
creditos_letra:		; Pinta la letra (convertida por 0x26B1) en (0xC97D, 0xC989 + 0xD8) de la pagina 1 y avanza 8 puntos
	call creditos_conv		;268c   ; convierte la letra
	ld (0c97eh),a		;268f   ; se guarda
	ld a,(0c97dh)		;2692   ; la x
	ld d,a			;2695
	ld a,(0c989h)		;2696   ; la y: debajo de lo que se ve
	add a,0d8h		;2699
	ld e,a			;269b
	ld b,002h		;269c   ; colores 2
	ld c,000h		;269e
	ld h,001h		;26a0   ; la fuente de la pagina 1
	ld a,(0c97eh)		;26a2
	call 01444h		;26a5   ; -> nucleo letra_con_fuente | pinta
	ld a,(0c97dh)		;26a8   ; x + 8
	add a,008h		;26ab
	ld (0c97dh),a		;26ad
	ret			;26b0
creditos_conv:		; Del texto de los creditos a la fuente: '.' y ' ' aparte, las demas + 0x19
	cp 02eh		;26b1   ; punto
	jr z,L_26BC		;26b3
	cp 020h		;26b5   ; espacio
	jr z,L_26BF		;26b7
	add a,019h		;26b9   ; las letras + 0x19
	ret			;26bb
L_26BC:
	ld a,0fbh		;26bc
	ret			;26be
L_26BF:
	ld a,0feh		;26bf
	ret			;26c1

; ----------------------------------------------------------------------
; DATOS textos_final: El texto de los creditos (0x26C2: letras, 0 fin de fila,
;   1 fin), los textos de las escenas (0x2F47, 0x318F, 0x3223) y las paletas
;   (listas de colores) de 0x3327, 0x3355, 0x3383 y 0x33A8
;   0x26c2..0x33cd  (3339 bytes)
DATA_textos_final:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,053h,054h	; 26c2                ST
	defb 041h,046h,046h,000h,000h,000h,000h,000h,000h,020h,020h,020h,020h,020h,020h,020h	; 26d2  AFF......
	defb 020h,020h,020h,020h,020h,020h,050h,052h,04fh,044h,055h,043h,045h,000h,000h,000h	; 26e2        PRODUCE...
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,059h,055h,054h,041h,04bh,041h	; 26f2            YUTAKA
	defb 020h,048h,041h,052h,055h,04bh,049h,000h,000h,000h,000h,000h,000h,020h,020h,020h	; 2702   HARUKI......
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,050h,04ch,041h,04eh,04eh,049h,04eh	; 2712           PLANNIN
	defb 047h,000h,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,059h,04fh,053h	; 2722  G...         YOS
	defb 048h,049h,048h,049h,04bh,04fh,020h,04fh,048h,054h,041h,000h,000h,000h,000h,000h	; 2732  HIHIKO OHTA.....
	defb 000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,053h,043h,045h	; 2742  .            SCE
	defb 04eh,041h,052h,049h,04fh,000h,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h	; 2752  NARIO...
	defb 020h,059h,04fh,053h,048h,049h,048h,049h,04bh,04fh,020h,04fh,048h,054h,041h,000h	; 2762   YOSHIHIKO OHTA.
	defb 000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,048h,049h,044h,045h,04fh	; 2772  .          HIDEO
	defb 020h,04bh,04fh,04ah,049h,04dh,041h,000h,000h,000h,000h,000h,000h,020h,020h,020h	; 2782   KOJIMA......
	defb 020h,020h,020h,020h,020h,020h,04dh,045h,043h,048h,041h,04eh,049h,043h,020h,044h	; 2792        MECHANIC D
	defb 045h,053h,049h,047h,04eh,000h,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h	; 27a2  ESIGN...
	defb 020h,04dh,041h,053h,041h,053h,048h,049h,020h,053h,041h,04bh,055h,052h,041h,049h	; 27b2   MASASHI SAKURAI
	defb 000h,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,054h,04fh,04dh,04fh,048h	; 27c2  ..         TOMOH
	defb 049h,052h,04fh,020h,04eh,049h,053h,048h,049h,04fh,000h,000h,020h,020h,020h,020h	; 27d2  IRO NISHIO..
	defb 020h,020h,020h,020h,020h,04bh,041h,05ah,055h,054h,04fh,04dh,04fh,020h,054h,045h	; 27e2       KAZUTOMO TE
	defb 052h,041h,044h,041h,000h,000h,000h,000h,000h,000h,020h,020h,020h,020h,020h,020h	; 27f2  RADA......
	defb 020h,020h,043h,048h,041h,052h,041h,043h,054h,045h,052h,020h,044h,045h,053h,049h	; 2802    CHARACTER DESI
	defb 047h,04eh,000h,000h,000h,020h,020h,020h,020h,020h,020h,020h,054h,04fh,04dh,049h	; 2812  GN...       TOMI
	defb 048h,041h,052h,055h,020h,04bh,049h,04eh,04fh,053h,048h,049h,054h,041h,000h,000h	; 2822  HARU KINOSHITA..
	defb 020h,020h,020h,020h,020h,020h,020h,020h,04dh,041h,053h,041h,053h,048h,049h,020h	; 2832          MASASHI
	defb 053h,041h,04bh,055h,052h,041h,049h,000h,000h,020h,020h,020h,020h,020h,020h,020h	; 2842  SAKURAI..
	defb 020h,020h,043h,048h,049h,053h,041h,020h,04dh,041h,054h,053h,055h,044h,041h,000h	; 2852    CHISA MATSUDA.
	defb 000h,000h,000h,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,047h,052h	; 2862  .....         GR
	defb 041h,050h,048h,049h,043h,020h,044h,045h,053h,049h,047h,04eh,000h,000h,000h,020h	; 2872  APHIC DESIGN...
	defb 020h,020h,020h,020h,020h,020h,020h,020h,04bh,041h,059h,04fh,020h,059h,04fh,053h	; 2882          KAYO YOS
	defb 048h,049h,04dh,04fh,054h,04fh,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h	; 2892  HIMOTO..
	defb 020h,04bh,041h,05ah,055h,054h,04fh,04dh,04fh,020h,054h,045h,052h,041h,044h,041h	; 28a2   KAZUTOMO TERADA
	defb 000h,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,054h,041h	; 28b2  ..            TA
	defb 045h,020h,059h,041h,042h,055h,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h	; 28c2  E YABU..
	defb 020h,059h,04fh,053h,048h,049h,048h,049h,04bh,04fh,020h,04fh,048h,054h,041h,000h	; 28d2   YOSHIHIKO OHTA.
	defb 000h,000h,000h,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,044h	; 28e2  .....          D
	defb 045h,04dh,04fh,020h,047h,052h,041h,050h,048h,049h,043h,053h,000h,000h,000h,020h	; 28f2  EMO GRAPHICS...
	defb 020h,020h,020h,020h,020h,020h,054h,04fh,04dh,049h,048h,041h,052h,055h,020h,04bh	; 2902        TOMIHARU K
	defb 049h,04eh,04fh,053h,048h,049h,054h,041h,000h,000h,020h,020h,020h,020h,020h,020h	; 2912  INOSHITA..
	defb 020h,020h,020h,020h,043h,048h,049h,053h,041h,020h,04dh,041h,054h,053h,055h,044h	; 2922      CHISA MATSUD
	defb 041h,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,053h,048h	; 2932  A..           SH
	defb 055h,04bh,04fh,020h,046h,055h,04bh,055h,049h,000h,000h,000h,000h,000h,000h,020h	; 2942  UKO FUKUI......
	defb 020h,020h,020h,020h,020h,020h,020h,020h,053h,059h,053h,054h,045h,04dh,020h,050h	; 2952          SYSTEM P
	defb 052h,04fh,047h,052h,041h,04dh,000h,000h,000h,020h,020h,020h,020h,020h,020h,020h	; 2962  ROGRAM...
	defb 020h,020h,048h,049h,044h,045h,04fh,020h,053h,048h,049h,04fh,05ah,041h,04bh,049h	; 2972    HIDEO SHIOZAKI
	defb 000h,000h,000h,000h,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 2982  ......
	defb 047h,041h,04dh,045h,020h,050h,052h,04fh,047h,052h,041h,04dh,000h,000h,000h,020h	; 2992  GAME PROGRAM...
	defb 020h,020h,020h,020h,020h,020h,020h,020h,054h,04fh,053h,048h,049h,059h,041h,020h	; 29a2          TOSHIYA
	defb 041h,044h,041h,043h,048h,049h,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h	; 29b2  ADACHI..
	defb 020h,048h,049h,044h,045h,04fh,020h,053h,048h,049h,04fh,05ah,041h,04bh,049h,000h	; 29c2   HIDEO SHIOZAKI.
	defb 000h,020h,020h,020h,020h,020h,020h,020h,020h,054h,04fh,04dh,04fh,048h,049h,052h	; 29d2  .        TOMOHIR
	defb 04fh,020h,049h,053h,048h,049h,04dh,04fh,054h,04fh,000h,000h,020h,020h,020h,020h	; 29e2  O ISHIMOTO..
	defb 020h,020h,020h,020h,020h,020h,020h,049h,053h,041h,04fh,020h,041h,04bh,041h,044h	; 29f2         ISAO AKAD
	defb 041h,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,04bh,04fh,048h,04ah	; 2a02  A..         KOHJ
	defb 049h,020h,054h,04fh,059h,04fh,048h,041h,052h,041h,000h,000h,020h,020h,020h,020h	; 2a12  I TOYOHARA..
	defb 020h,020h,020h,020h,020h,054h,04fh,053h,048h,049h,04eh,041h,052h,049h,020h,04fh	; 2a22       TOSHINARI O
	defb 04bh,041h,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,04bh,041h,05ah	; 2a32  KA..         KAZ
	defb 055h,04fh,020h,049h,057h,041h,053h,041h,04bh,049h,000h,000h,020h,020h,020h,020h	; 2a42  UO IWASAKI..
	defb 020h,020h,020h,020h,020h,059h,055h,054h,041h,04bh,041h,020h,048h,041h,052h,055h	; 2a52       YUTAKA HARU
	defb 04bh,049h,000h,000h,000h,000h,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h	; 2a62  KI......
	defb 020h,020h,044h,045h,04dh,04fh,020h,050h,052h,04fh,047h,052h,041h,04dh,000h,000h	; 2a72    DEMO PROGRAM..
	defb 000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,04bh,041h,054h,053h,055h,059h	; 2a82  .         KATSUY
	defb 041h,020h,04eh,041h,047h,041h,045h,000h,000h,020h,020h,020h,020h,020h,020h,020h	; 2a92  A NAGAE..
	defb 020h,020h,059h,055h,054h,041h,04bh,041h,020h,048h,041h,052h,055h,04bh,049h,000h	; 2aa2    YUTAKA HARUKI.
	defb 000h,000h,000h,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,043h,04fh	; 2ab2  .....         CO
	defb 04dh,04dh,041h,04eh,044h,020h,053h,059h,053h,054h,045h,04dh,000h,000h,000h,020h	; 2ac2  MMAND SYSTEM...
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,059h,055h,054h,041h,04bh,041h,020h	; 2ad2           YUTAKA
	defb 048h,041h,052h,055h,04bh,049h,000h,000h,000h,000h,000h,000h,020h,020h,020h,020h	; 2ae2  HARUKI......
	defb 020h,020h,020h,020h,020h,043h,04fh,04dh,04dh,041h,04eh,044h,020h,050h,041h,043h	; 2af2       COMMAND PAC
	defb 04bh,041h,047h,045h,000h,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 2b02  KAGE...
	defb 020h,054h,04fh,053h,048h,049h,04eh,041h,052h,049h,020h,04fh,04bh,041h,000h,000h	; 2b12   TOSHINARI OKA..
	defb 020h,020h,020h,020h,020h,020h,020h,020h,054h,04fh,04dh,04fh,048h,049h,052h,04fh	; 2b22          TOMOHIRO
	defb 020h,049h,053h,048h,049h,04dh,04fh,054h,04fh,000h,000h,020h,020h,020h,020h,020h	; 2b32   ISHIMOTO..
	defb 020h,020h,020h,020h,020h,020h,048h,049h,044h,045h,04fh,020h,04bh,04fh,04ah,049h	; 2b42        HIDEO KOJI
	defb 04dh,041h,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,053h	; 2b52  MA..           S
	defb 048h,055h,04bh,04fh,020h,046h,055h,04bh,055h,049h,000h,000h,020h,020h,020h,020h	; 2b62  HUKO FUKUI..
	defb 020h,020h,020h,020h,020h,059h,04fh,053h,048h,049h,048h,049h,04bh,04fh,020h,04fh	; 2b72       YOSHIHIKO O
	defb 048h,054h,041h,000h,000h,000h,000h,000h,000h,020h,020h,020h,020h,020h,020h,020h	; 2b82  HTA......
	defb 020h,020h,020h,053h,04fh,055h,04eh,044h,020h,045h,046h,046h,045h,043h,054h,000h	; 2b92     SOUND EFFECT.
	defb 000h,000h,020h,020h,020h,020h,020h,020h,020h,020h,04bh,041h,05ah,055h,048h,049h	; 2ba2  ..        KAZUHI
	defb 04bh,04fh,020h,055h,045h,048h,041h,052h,041h,000h,000h,000h,000h,000h,000h,020h	; 2bb2  KO UEHARA......
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,04dh,055h,053h,049h,043h,020h,043h	; 2bc2           MUSIC C
	defb 04fh,04dh,050h,04fh,053h,045h,000h,000h,000h,020h,020h,020h,020h,020h,020h,020h	; 2bd2  OMPOSE...
	defb 020h,04dh,041h,053h,041h,048h,049h,052h,04fh,020h,049h,04bh,041h,052h,049h,04bh	; 2be2   MASAHIRO IKARIK
	defb 04fh,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h,04dh,055h,054h,053h,055h	; 2bf2  O..        MUTSU
	defb 048h,049h,04bh,04fh,020h,049h,05ah,055h,04dh,049h,000h,000h,020h,020h,020h,020h	; 2c02  HIKO IZUMI..
	defb 020h,020h,020h,020h,04dh,04fh,054h,04fh,041h,04bh,049h,020h,046h,055h,052h,055h	; 2c12      MOTOAKI FURU
	defb 04bh,041h,057h,041h,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,04dh	; 2c22  KAWA..         M
	defb 049h,043h,048h,049h,052h,055h,020h,059h,041h,04dh,041h,04eh,045h,000h,000h,020h	; 2c32  ICHIRU YAMANE..
	defb 020h,020h,020h,020h,020h,020h,020h,020h,059h,055h,04ah,049h,020h,054h,041h,04bh	; 2c42          YUJI TAK
	defb 045h,04eh,04fh,055h,043h,048h,049h,000h,000h,020h,020h,020h,020h,020h,020h,020h	; 2c52  ENOUCHI..
	defb 020h,020h,020h,048h,041h,052h,055h,04dh,049h,020h,055h,045h,04bh,04fh,048h,000h	; 2c62     HARUMI UEKOH.
	defb 000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,059h,055h,04bh,04fh,020h,04bh	; 2c72  .         YUKO K
	defb 055h,052h,041h,048h,041h,053h,048h,049h,000h,000h,020h,020h,020h,020h,020h,020h	; 2c82  URAHASHI..
	defb 020h,020h,020h,020h,054h,04fh,04dh,04fh,059h,041h,020h,054h,04fh,04dh,049h,054h	; 2c92      TOMOYA TOMIT
	defb 041h,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,054h,053h,055h,059h	; 2ca2  A..         TSUY
	defb 04fh,053h,048h,049h,020h,053h,045h,04bh,049h,054h,04fh,000h,000h,020h,020h,020h	; 2cb2  OSHI SEKITO..
	defb 020h,020h,020h,020h,020h,020h,04bh,041h,05ah,055h,048h,049h,04bh,04fh,020h,055h	; 2cc2        KAZUHIKO U
	defb 045h,048h,041h,052h,041h,000h,000h,000h,000h,000h,000h,020h,020h,020h,020h,020h	; 2cd2  EHARA......
	defb 020h,020h,020h,020h,020h,020h,04ch,04fh,047h,04fh,020h,044h,045h,053h,049h,047h	; 2ce2        LOGO DESIG
	defb 04eh,000h,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,04eh	; 2cf2  N...           N
	defb 041h,04fh,04bh,049h,020h,053h,041h,054h,04fh,048h,000h,000h,000h,000h,000h,000h	; 2d02  AOKI SATOH......
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,04dh,041h,04eh,055h,041h,04ch	; 2d12            MANUAL
	defb 020h,044h,045h,053h,049h,047h,04eh,000h,000h,000h,020h,020h,020h,020h,020h,020h	; 2d22   DESIGN...
	defb 020h,020h,020h,04dh,041h,052h,049h,020h,04bh,049h,04eh,04fh,053h,048h,049h,054h	; 2d32     MARI KINOSHIT
	defb 041h,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,04dh,041h,053h,041h	; 2d42  A..         MASA
	defb 053h,048h,049h,020h,053h,041h,04bh,055h,052h,041h,049h,000h,000h,020h,020h,020h	; 2d52  SHI SAKURAI..
	defb 020h,020h,020h,020h,020h,020h,059h,04fh,053h,048h,049h,048h,049h,04bh,04fh,020h	; 2d62        YOSHIHIKO
	defb 04fh,048h,054h,041h,000h,000h,000h,000h,000h,000h,020h,020h,020h,020h,020h,020h	; 2d72  OHTA......
	defb 020h,020h,020h,048h,041h,052h,044h,057h,041h,052h,045h,020h,044h,045h,053h,049h	; 2d82     HARDWARE DESI
	defb 047h,04eh,000h,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,059h	; 2d92  GN...          Y
	defb 055h,053h,041h,04bh,055h,020h,057h,041h,04ah,049h,04bh,049h,000h,000h,000h,000h	; 2da2  USAKU WAJIKI....
	defb 000h,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,050h,041h,043h,04bh	; 2db2  ..          PACK
	defb 041h,047h,045h,020h,04dh,04fh,044h,045h,04ch,000h,000h,000h,020h,020h,020h,020h	; 2dc2  AGE MODEL...
	defb 020h,020h,020h,020h,020h,020h,020h,020h,04dh,052h,02eh,053h,041h,045h,047h,055h	; 2dd2          MR.SAEGU
	defb 053h,041h,000h,000h,000h,000h,000h,000h,020h,020h,020h,020h,020h,020h,020h,020h	; 2de2  SA......
	defb 020h,053h,050h,045h,043h,049h,041h,04ch,020h,054h,048h,041h,04eh,04bh,053h,000h	; 2df2   SPECIAL THANKS.
	defb 000h,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,053h,048h,041h	; 2e02  ..           SHA
	defb 044h,04fh,057h,020h,04dh,04fh,04fh,04eh,000h,000h,020h,020h,020h,020h,020h,020h	; 2e12  DOW MOON..
	defb 020h,020h,020h,020h,020h,020h,04dh,052h,02eh,049h,04eh,04fh,055h,045h,000h,000h	; 2e22        MR.INOUE..
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,059h,055h,04dh,049h,04bh,04fh,020h	; 2e32           YUMIKO
	defb 048h,041h,053h,048h,049h,04fh,04bh,041h,000h,000h,000h,000h,020h,020h,020h,020h	; 2e42  HASHIOKA....
	defb 020h,020h,020h,020h,020h,020h,020h,041h,04eh,044h,020h,059h,04fh,055h,02eh,02eh	; 2e52         AND YOU..
	defb 02eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e62  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,020h,020h	; 2e72  .............
	defb 020h,020h,053h,055h,050h,045h,052h,020h,044h,045h,046h,04fh,052h,04dh,020h,053h	; 2e82    SUPER DEFORM S
	defb 04eh,041h,054h,043h,048h,045h,052h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e92  NATCHER.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,020h,020h,020h,020h,020h	; 2ea2  ..........
	defb 020h,020h,020h,020h,050h,052h,045h,053h,045h,04eh,054h,045h,044h,020h,042h,059h	; 2eb2      PRESENTED BY
	defb 000h,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,04bh	; 2ec2  ..             K
	defb 04fh,04eh,041h,04dh,049h,000h,000h,000h,001h,0ffh,007h,001h,0ffh,01fh,000h,0f0h	; 2ed2  ONAMI...........
	defb 000h,055h,001h,002h,003h,004h,0fah,0ffh,002h,008h,005h,006h,007h,008h,0e7h,0e7h	; 2ee2  .U..............
	defb 0e7h,0f1h,0ffh,002h,012h,0ffh,009h,0f0h,000h,057h,009h,00ah,00bh,00ch,0bbh,0ech	; 2ef2  .........W......
	defb 0cbh,0fah,0ffh,002h,008h,005h,006h,081h,099h,0e6h,0e6h,0f1h,0ffh,002h,012h,0ffh	; 2f02  ................
	defb 009h,0f0h,000h,051h,057h,00dh,00eh,0aeh,00fh,0bbh,0ech,0cbh,0fah,0ffh,002h,008h	; 2f12  ...QW...........
	defb 005h,006h,075h,082h,07ch,0fch,0aah,0e6h,0e6h,0f1h,0ffh,002h,012h,0ffh,009h,0f0h	; 2f22  ..u.|...........
	defb 064h,06ch,05dh,05fh,0fah,05ah,0bbh,0ech,0cbh,0e7h,0e7h,0e7h,0e7h,0f1h,0ffh,002h	; 2f32  dl]_.Z..........
	defb 014h,0ffh,009h,0ffh,000h,0ffh,007h,008h,0ffh,01fh,000h,0f0h,097h,0aah,08dh,0fdh	; 2f42  ................
	defb 09bh,0fah,0ffh,002h,030h,010h,07bh,08ch,08bh,0e7h,0e7h,0e7h,0e7h,0f1h,0ffh,002h	; 2f52  ....0.{.........
	defb 080h,0ffh,009h,0ffh,020h,00eh,0ffh,01fh,001h,0f0h,011h,083h,084h,089h,096h,012h	; 2f62  .... ...........
	defb 013h,08dh,074h,09ch,079h,09ah,088h,0fbh,082h,09dh,089h,0b2h,0d4h,0cbh,0d2h,0d8h	; 2f72  ..t.y...........
	defb 090h,010h,07ch,08dh,0fch,0fah,0ffh,001h,014h,015h,079h,0fch,096h,087h,0fch,09ch	; 2f82  ..|.......y.....
	defb 079h,096h,07fh,09dh,088h,075h,0f1h,0ffh,020h,001h,0ffh,002h,090h,0ffh,009h,0ffh	; 2f92  y....u.. .......
	defb 01fh,000h,0f0h,0e7h,0e7h,0e7h,0e7h,0f1h,0ffh,002h,080h,0ffh,009h,0ffh,020h,00eh	; 2fa2  .............. .
	defb 0ffh,01fh,000h,0f0h,014h,015h,079h,0fch,096h,087h,0fch,09dh,08dh,0fch,016h,099h	; 2fb2  ......y.........
	defb 09bh,0fah,096h,0aah,087h,0e7h,0e7h,0e7h,017h,0a0h,018h,081h,09ch,0f1h,0ffh,020h	; 2fc2  ...............
	defb 001h,0ffh,002h,090h,0ffh,009h,0ffh,01fh,000h,0f0h,0ffh,004h,0e7h,0e7h,0e7h,0f1h	; 2fd2  ................
	defb 0ffh,002h,060h,0ffh,009h,0ffh,020h,00eh,0ffh,01fh,001h,0f0h,019h,0aah,086h,086h	; 2fe2  ..`... .........
	defb 07bh,09dh,0fbh,0b2h,0d4h,0cbh,0d2h,0d8h,089h,08ch,07dh,0aah,086h,075h,09ch,0b7h	; 2ff2  {.........}..u..
	defb 0bfh,0e1h,0bbh,0deh,0ech,0a0h,0ffh,001h,079h,075h,095h,085h,07eh,081h,086h,07bh	; 3002  ........yu..~..{
	defb 09ch,0f1h,0ffh,020h,001h,0ffh,002h,090h,0ffh,009h,0ffh,01fh,000h,0f0h,019h,086h	; 3012  ... ............
	defb 088h,075h,079h,096h,099h,0e7h,0e7h,0e7h,0ffh,004h,0e5h,0f1h,0ffh,002h,080h,0ffh	; 3022  .uy.............
	defb 009h,0ffh,020h,00eh,0ffh,01fh,001h,0f0h,0b6h,0fch,0dch,0cah,0ech,0e5h,0e5h,0e7h	; 3032  .. .............
	defb 0e7h,0e7h,0f1h,0ffh,020h,001h,0ffh,002h,060h,0ffh,009h,0ffh,01fh,000h,0f0h,076h	; 3042  .... ...`......v
	defb 082h,0e7h,0e7h,0e7h,0ffh,002h,028h,078h,087h,0fch,09eh,075h,083h,0e5h,0e5h,0ffh	; 3052  ......(x...u....
	defb 002h,030h,0e7h,0e7h,0e7h,086h,0fch,096h,0fah,09fh,083h,07fh,0e7h,0e7h,0e7h,0f1h	; 3062  .0..............
	defb 0ffh,002h,090h,0ffh,009h,0ffh,01fh,000h,0f0h,000h,051h,053h,00dh,00eh,01ah,063h	; 3072  ..........QS...c
	defb 06eh,067h,064h,05eh,06bh,08ch,01bh,08dh,005h,006h,01ch,01dh,0a0h,01eh,075h,086h	; 3082  ngd^k.........u.
	defb 0fch,01fh,07eh,075h,0f1h,0ffh,002h,080h,0ffh,009h,0ffh,01fh,000h,0f0h,074h,088h	; 3092  ..~u..........t.
	defb 083h,079h,0fch,020h,0aah,086h,07bh,09ch,08ch,0a0h,0e7h,0e7h,0e7h,0c4h,0d2h,0ech	; 30a2  .y. ..{.........
	defb 087h,021h,022h,086h,0fch,019h,0aah,086h,09ch,09fh,0f1h,0ffh,002h,080h,0ffh,009h	; 30b2  .!".............
	defb 0ffh,01fh,000h,0ffh,020h,00eh,0f0h,0e5h,0ffh,002h,028h,0e7h,0e7h,0e7h,0c4h,0d2h	; 30c2  .... .....(.....
	defb 0ech,08ch,023h,024h,079h,0e7h,0e7h,0e7h,0f1h,0ffh,002h,080h,0ffh,020h,001h,0ffh	; 30d2  ..#$y........ ..
	defb 009h,0ffh,01fh,003h,0f0h,0ffh,004h,0fah,09fh,083h,07fh,083h,084h,0fah,016h,025h	; 30e2  ...............%
	defb 07dh,082h,0e7h,0e7h,0e7h,076h,092h,07bh,097h,09dh,09ch,09fh,0fbh,0ffh,001h,0feh	; 30f2  }....v.{........
	defb 0adh,0b9h,08ch,026h,027h,07fh,0fch,0a7h,088h,07bh,0fah,028h,07fh,0fch,074h,077h	; 3102  ...&'....{.(..tw
	defb 09ch,029h,02ah,089h,0e7h,0e7h,0e7h,0f1h,0ffh,002h,090h,0ffh,009h,0ffh,020h,00eh	; 3112  .)*........... .
	defb 0ffh,01fh,000h,0f0h,09fh,079h,0aah,086h,09ch,0e7h,0e7h,0e7h,0b6h,0fch,0dch,0cah	; 3122  .....y..........
	defb 0ech,0f1h,0ffh,002h,080h,0ffh,020h,001h,0ffh,009h,0ffh,01fh,000h,0f0h,0ffh,004h	; 3132  ...... .........
	defb 0e7h,0e7h,0e7h,0f1h,0ffh,002h,060h,0ffh,009h,0ffh,020h,00eh,0ffh,01fh,000h,0f0h	; 3142  ......`... .....
	defb 0b6h,0fch,0dch,0cah,0ech,0e7h,0e7h,0e7h,0f1h,0ffh,002h,080h,0ffh,020h,001h,0ffh	; 3152  ............. ..
	defb 009h,0ffh,007h,004h,0ffh,01fh,000h,0f0h,02bh,077h,09ch,08ch,08dh,0fah,020h,0aah	; 3162  ........+w.... .
	defb 086h,079h,09ah,089h,07fh,09eh,0aah,0e6h,0e6h,0ffh,002h,020h,063h,06eh,067h,064h	; 3172  .y......... cngd
	defb 05eh,06bh,0e7h,0e7h,0e7h,0f1h,0ffh,002h,060h,0ffh,009h,0ffh,000h,0ffh,01fh,000h	; 3182  ^k......`.......
	defb 0f0h,074h,088h,083h,0e5h,0e6h,0f1h,0ffh,002h,060h,0ffh,009h,0ffh,020h,00eh,0ffh	; 3192  .t.......`... ..
	defb 01fh,000h,0f0h,0e7h,0e7h,0e7h,02ch,07ah,086h,083h,08ch,079h,0e5h,0e6h,0f1h,0ffh	; 31a2  ......,z...y....
	defb 002h,080h,0ffh,020h,001h,0ffh,009h,0ffh,01fh,000h,0f0h,0b6h,0c7h,0fch,0d2h,0abh	; 31b2  ... ............
	defb 02dh,010h,096h,09fh,09ch,07bh,088h,075h,087h,02eh,0aah,086h,088h,0e7h,0e7h,0e7h	; 31c2  -....{.u........
	defb 0f1h,0ffh,002h,0a0h,0ffh,009h,0ffh,020h,00eh,0ffh,01fh,000h,0f0h,0d1h,0d8h,0bah	; 31d2  ....... ........
	defb 0fch,0cbh,0ffh,002h,030h,0e7h,0e7h,0e7h,092h,083h,0fah,07dh,07ah,085h,079h,076h	; 31e2  ....0......}z.yv
	defb 082h,0fch,0e7h,0e7h,0e7h,0f1h,0ffh,002h,080h,0ffh,020h,001h,0ffh,009h,0ffh,01fh	; 31f2  .......... .....
	defb 000h,0f0h,0c6h,0cbh,0e7h,0e7h,0e7h,02fh,024h,030h,08ch,082h,076h,07fh,0fch,099h	; 3202  ......./$0..v...
	defb 09bh,0fah,083h,08ch,07fh,082h,076h,083h,0fch,0f1h,0ffh,002h,0a0h,0ffh,009h,0ffh	; 3212  ......v.........
	defb 000h,0ffh,007h,001h,0ffh,01fh,000h,0f0h,000h,051h,053h,00dh,00eh,01ah,0fah,0ffh	; 3222  .........QS.....
	defb 002h,008h,005h,006h,01ch,01dh,0a0h,01eh,075h,086h,0fch,01fh,07eh,075h,0f1h,0ffh	; 3232  ........u...~u..
	defb 002h,018h,0ffh,009h,0ffh,01fh,000h,0ffh,020h,00eh,0f0h,07fh,0fch,0a7h,074h,0b6h	; 3242  ........ .....t.
	defb 0fch,0dch,0cah,0ech,0e7h,0e7h,0e7h,075h,07bh,099h,0f1h,0ffh,020h,001h,0ffh,002h	; 3252  .......u{... ...
	defb 00ch,0ffh,009h,0ffh,01fh,000h,0f0h,021h,022h,087h,096h,0fah,0b2h,0d2h,0b7h,0c9h	; 3262  .......!".......
	defb 0b7h,092h,086h,0fch,089h,08dh,020h,0aah,086h,07ah,086h,08bh,0fbh,0ffh,001h,0feh	; 3272  ...... ..z......
	defb 053h,022h,086h,0fch,078h,031h,075h,07fh,092h,07fh,0a9h,076h,0f1h,0ffh,002h,00ch	; 3282  S"..x1u....v....
	defb 0ffh,009h,0ffh,01fh,000h,0f0h,0b2h,0d2h,0b7h,0c9h,0b7h,079h,0e7h,0e7h,0e7h,0f1h	; 3292  ...........y....
	defb 0ffh,002h,00ch,0ffh,009h,0ffh,01fh,000h,0ffh,020h,00eh,0f0h,0e7h,0e7h,0e7h,032h	; 32a2  ......... .....2
	defb 07fh,075h,033h,034h,089h,088h,09bh,082h,076h,083h,0fch,0f1h,0ffh,020h,00ch,0ffh	; 32b2  .u34....v.... ..
	defb 002h,018h,0ffh,009h,0ffh,000h,0ffh,00dh,0ffh,01fh,000h,0ffh,020h,001h,0e4h,0e4h	; 32c2  ............ ...
	defb 0e4h,0e4h,076h,083h,079h,0fch,075h,0fbh,082h,09dh,08dh,075h,085h,096h,035h,036h	; 32d2  ..v.y.u....u..56
	defb 0a0h,076h,0a1h,086h,0fch,07ah,083h,0ffh,001h,0ffh,020h,002h,0e4h,0e4h,0e4h,037h	; 32e2  .v...z.... ....7
	defb 038h,08ch,035h,036h,08dh,0fah,022h,08ch,039h,08ch,03ah,089h,074h,09ch,08ch,079h	; 32f2  8.56..".9.:.t..y
	defb 096h,03bh,09dh,088h,075h,0ffh,001h,0ffh,020h,003h,0e4h,0e4h,0e4h,0e4h,0e4h,016h	; 3302  ....u... .......
	defb 0fah,035h,036h,08dh,03ch,092h,0aah,083h,08dh,0fch,079h,09bh,086h,0fch,074h,09ch	; 3312  .56.<.....y...t.
	defb 0e7h,0e7h,0e7h,0ffh,000h,001h,077h,007h,002h,000h,000h,003h,010h,002h,004h,021h	; 3322  ......w........!
	defb 003h,005h,032h,004h,006h,022h,002h,007h,077h,006h,008h,054h,003h,009h,075h,005h	; 3332  ..2.."..w..T..u.
	defb 00ah,076h,006h,00bh,067h,006h,00ch,043h,005h,00dh,070h,007h,00eh,027h,005h,00fh	; 3342  .v..g..C..p..'..
	defb 000h,000h,0ffh,001h,077h,007h,002h,062h,003h,003h,075h,006h,004h,040h,002h,005h	; 3352  ....w..b..u..@..
	defb 062h,003h,006h,064h,006h,007h,040h,003h,008h,065h,004h,009h,053h,001h,00ah,045h	; 3362  b..d..@..e..S..E
	defb 004h,00bh,020h,001h,00ch,056h,005h,00dh,070h,007h,00eh,027h,005h,00fh,000h,000h	; 3372  .. ..V..p..'....
	defb 0ffh,001h,077h,007h,002h,061h,003h,003h,074h,006h,004h,060h,003h,005h,070h,005h	; 3382  ..w..a..t..`..p.
	defb 006h,073h,007h,007h,040h,003h,008h,032h,001h,009h,061h,003h,00ah,053h,005h,00eh	; 3392  .s..@..2..a..S..
	defb 027h,005h,00fh,000h,000h,0ffh,004h,011h,001h,005h,022h,002h,006h,033h,003h,007h	; 33a2  '........."..3..
	defb 075h,005h,008h,064h,004h,009h,053h,003h,00ah,042h,002h,00bh,031h,001h,00ch,010h	; 33b2  u..d..S..B..1...
	defb 000h,00dh,065h,005h,00eh,077h,007h,00fh,000h,000h,0ffh	; 33c2  ..e..w.....

; ======================================================================
; CODIGO 0x33cd..0x33d3  (6 bytes)
; ======================================================================


L_33CD:
	ld hl,033d3h		;33cd   ; HL = las 80 letras que van delante (fuente_a_ram)
	jp 0161dh		;33d0   ; -> nucleo fuente_a_ram

; ----------------------------------------------------------------------
; DATOS letras_final: Letras de 8 x 8 a 1 bit que fuente_a_ram copia delante
;   de la fuente (copia 0x280 bytes: tambien se lleva los de detras)
;   0x33d3..0x35bb  (488 bytes)
DATA_letras_final:
	defb 024h,014h,07fh,00dh,016h,014h,024h,04ch	; 33d3  $.....$L
	defb 008h,07fh,055h,024h,043h,03eh,008h,07fh	; 33db  ..U$C>..
	defb 041h,0eeh,04ah,057h,07ah,0cfh,058h,067h	; 33e3  A.JWz.Xg
	defb 027h,072h,077h,077h,047h,077h,072h,002h	; 33eb  'rwwGwr.
	defb 000h,07fh,045h,07fh,045h,055h,045h,07fh	; 33f3  ..E.EUE.
	defb 04ah,05fh,0eah,044h,06ah,0dfh,04ah,04eh	; 33fb  J_.Dj.JN
	defb 002h,03ch,02ah,07fh,02ah,01ch,02ah,049h	; 3403  .<*.*.*I
	defb 008h,07fh,05dh,000h,03eh,014h,015h,067h	; 340b  ..].>..g
	defb 000h,07fh,002h,00ch,008h,008h,008h,018h	; 3413  ........
	defb 025h,02ah,075h,02fh,074h,075h,062h,025h	; 341b  %*u/tub%
	defb 010h,064h,0ffh,075h,075h,075h,029h,072h	; 3423  .d.uuu)r
	defb 008h,02eh,028h,07fh,02ah,05bh,004h,038h	; 342b  ..(.*[.8
	defb 008h,010h,03eh,024h,024h,07fh,014h,063h	; 3433  ..>$$..c
	defb 024h,0afh,0f4h,0afh,032h,07fh,0aah,022h	; 343b  $...2.."
	defb 014h,0feh,054h,07fh,0a4h,06eh,055h,095h	; 3443  ..T..nU.
	defb 028h,028h,05fh,0e8h,04eh,048h,04eh,048h	; 344b  ((_.NHNH
	defb 000h,02eh,040h,01fh,022h,062h,022h,026h	; 3453  ..@."b"&
	defb 024h,03fh,04ah,0f1h,05eh,05eh,049h,04fh	; 345b  $?J.^^IO
	defb 008h,03eh,01ch,07fh,01ch,014h,01ch,022h	; 3463  .>....."
	defb 000h,021h,03eh,044h,0dfh,044h,044h,05fh	; 346b  .!>D.DD_
	defb 020h,0f7h,001h,077h,004h,074h,055h,077h	; 3473   ..w.tUw
	defb 044h,04eh,04ah,0ffh,0eeh,04eh,055h,06fh	; 347b  DNJ..NUo
	defb 008h,014h,03eh,041h,03eh,002h,004h,018h	; 3483  ..>A>...
	defb 03eh,012h,07fh,03eh,020h,07eh,0a2h,03eh	; 348b  >..> ~.>
	defb 07fh,02ah,07fh,055h,03eh,054h,018h,067h	; 3493  .*.U>T.g
	defb 024h,04fh,0a4h,05fh,0c2h,05fh,04ah,046h	; 349b  $O._._JF
	defb 000h,0efh,05ah,05ah,0ffh,05ah,06ah,0d7h	; 34a3  ..ZZ.Zj.
	defb 008h,07fh,010h,01eh,012h,012h,02ah,044h	; 34ab  ......*D
	defb 04ah,03fh,054h,03eh,05fh,008h,07fh,008h	; 34b3  J?T>_...
	defb 02ah,03fh,04ah,0ffh,05eh,075h,05fh,055h	; 34bb  *?J.^u_U
	defb 03eh,044h,03eh,01eh,03eh,00ah,055h,04eh	; 34c3  >D>.>.UN
	defb 000h,07fh,008h,00ch,00ah,008h,008h,008h	; 34cb  ........
	defb 02eh,0a2h,0aeh,0bfh,0b5h,0aeh,02eh,044h	; 34d3  .......D
	defb 000h,000h,03eh,000h,000h,000h,000h,07fh	; 34db  ..>.....
	defb 000h,008h,008h,008h,008h,014h,022h,041h	; 34e3  ......"A
	defb 04fh,04bh,0efh,0e0h,0efh,049h,04fh,04fh	; 34eb  OK...IOO
	defb 03eh,004h,008h,07fh,008h,008h,018h,008h	; 34f3  >.......
	defb 008h,07fh,04ah,05fh,04eh,052h,04ch,0b3h	; 34fb  ..J_NRL.
	defb 000h,008h,03eh,008h,07fh,008h,014h,063h	; 3503  ..>....c
	defb 00eh,042h,0eeh,05fh,0b5h,04eh,0aeh,004h	; 350b  .B._.N..
	defb 04ch,07fh,04ch,0cch,040h,05eh,052h,05eh	; 3513  L.L.@^R^
	defb 077h,055h,077h,055h,049h,05dh,049h,055h	; 351b  wUwUI]IU
	defb 02eh,024h,05ah,0cdh,05fh,044h,055h,044h	; 3523  .$Z._DUD
	defb 022h,022h,07fh,022h,03eh,022h,022h,03eh	; 352b  "".">"">
	defb 028h,03eh,048h,008h,03eh,008h,008h,07fh	; 3533  (>H.>...
	defb 048h,0eeh,050h,069h,0b6h,054h,05ah,091h	; 353b  H.Pi.TZ.
	defb 03eh,02ah,03eh,02ah,03eh,015h,052h,04fh	; 3543  >*>*>.RO
	defb 07fh,044h,05fh,053h,05fh,044h,056h,0adh	; 354b  .D_S_DV.
	defb 04fh,050h,0efh,049h,0afh,0a8h,008h,010h	; 3553  OP.I....
	defb 020h,02fh,079h,01fh,026h,076h,0aah,033h	; 355b   /y.&v.3
	defb 008h,05dh,03eh,05dh,008h,07fh,01ch,06bh	; 3563  .]>]...k
	defb 020h,03eh,048h,03eh,028h,07fh,008h,008h	; 356b   >H>(...
	defb 008h,07fh,008h,03eh,008h,01ch,06bh,008h	; 3573  ...>..k.
	defb 008h,07fh,049h,07bh,06fh,07bh,057h,07bh	; 357b  ..I{o{W{
	defb 01ch,024h,03eh,07fh,00ah,03eh,008h,018h	; 3583  .$>..>..
	defb 008h,07fh,008h,01ch,02ah,049h,01ch,008h	; 358b  ....*I..
	defb 008h,02ah,01ch,07eh,002h,03eh,002h,07eh	; 3593  .*.~.>.~
	defb 000h,010h,01ah,055h,050h,050h,091h,00eh	; 359b  ...UPP..
	defb 008h,008h,07fh,049h,049h,07fh,008h,008h	; 35a3  ...II...
	defb 020h,03fh,035h,055h,07dh,015h,02fh,044h	; 35ab   ?5U}./D
	defb 000h,044h,0e9h,05fh,050h,05fh,029h,05fh	; 35b3  .D._P_)_

; ======================================================================
; CODIGO 0x35bb..0x35cc  (17 bytes)
; ======================================================================


L_35BB:
	ld a,001h		;35bb
	ld (0c986h),a		;35bd   ; 0xC986 fuente_doble = A (0: una fuente; si no, las letras 0x5A-0x73 salen de la segunda)
	ld hl,032fch		;35c0
	ld (0c987h),hl		;35c3   ; 0xC987 segunda_fuente = HL (donde esta la segunda fuente)
	ret			;35c6
L_35C7:
	xor a			;35c7
	ld (0c986h),a		;35c8   ; 0xC986 fuente_doble = A (0: una fuente; si no, las letras 0x5A-0x73 salen de la segunda)
	ret			;35cb

; ----------------------------------------------------------------------
; DATOS letras_final_b: 27 letras de 8 x 8 a 1 bit
;   0x35cc..0x36a4  (216 bytes)
DATA_letras_final_b:
	defb 03ch,01ch,02ch,04ch,0fch,08ch,08eh,000h	; 35cc  <.,L....
	defb 07ch,026h,026h,07ch,046h,0c6h,0fch,000h	; 35d4  |&&|F...
	defb 01ch,032h,062h,0e0h,0c0h,0c6h,07ch,000h	; 35dc  .2b...|.
	defb 078h,02ch,026h,066h,046h,0cch,0f8h,000h	; 35e4  x,&fF...
	defb 07eh,020h,020h,07ch,060h,0e0h,0fch,000h	; 35ec  ~  |`...
	defb 07eh,020h,020h,07ch,060h,0e0h,0c0h,000h	; 35f4  ~  |`...
	defb 01ch,022h,060h,0ceh,0c6h,0cch,076h,000h	; 35fc  ."`...v.
	defb 026h,026h,04ch,07ch,04ch,098h,098h,000h	; 3604  &&L|L...
	defb 03eh,018h,018h,030h,030h,070h,0f8h,000h	; 360c  >..00p..
	defb 03eh,00ch,00ch,018h,018h,0b0h,0e0h,000h	; 3614  >.......
	defb 032h,034h,068h,078h,0d8h,0cch,0c6h,000h	; 361c  24hx....
	defb 070h,030h,030h,060h,060h,0c2h,0feh,000h	; 3624  p00``...
	defb 024h,024h,06ch,07ch,0b4h,0b6h,096h,000h	; 362c  $$l|....
	defb 022h,022h,074h,074h,0bch,098h,098h,000h	; 3634  ""tt....
	defb 03ch,066h,046h,0c6h,0c6h,0cch,078h,000h	; 363c  <fF...x.
	defb 07ch,036h,022h,066h,07ch,0c0h,0c0h,000h	; 3644  |6"f|...
	defb 03ch,066h,046h,0c6h,0dch,0cch,076h,000h	; 364c  <fF...v.
	defb 07ch,026h,026h,07ch,058h,0cch,0cch,000h	; 3654  |&&|X...
	defb 03ah,064h,070h,03ch,00eh,046h,0bch,000h	; 365c  :dp<.F..
	defb 07eh,018h,030h,030h,030h,060h,060h,000h	; 3664  ~.000``.
	defb 0f2h,032h,064h,064h,0c8h,0c8h,070h,000h	; 366c  .2dd..p.
	defb 0e2h,064h,064h,068h,068h,070h,060h,000h	; 3674  .ddhhp`.
	defb 0dah,0dah,05ch,07ch,06ch,048h,048h,000h	; 367c  ..\|lHH.
	defb 062h,034h,038h,010h,038h,05ch,08ch,000h	; 3684  b48.8\..
	defb 062h,062h,034h,018h,018h,030h,030h,000h	; 368c  bb4..00.
	defb 07eh,04ch,018h,030h,060h,0c4h,0fch,000h	; 3694  ~L.0`...
	defb 000h,000h,000h,000h,000h,000h,018h,018h	; 369c  ........

; ----------------------------------------------------------------------
; DATOS relleno_final_b: Ceros hasta el final de los 24 sectores leidos
;   0x36a4..0x5000  (6492 bytes)
DATA_relleno_final_b:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 36a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 36b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 36c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 36d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 36e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 36f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3704  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3714  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3724  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3734  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3744  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3754  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3764  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3774  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3784  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3794  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 37a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 37b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 37c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 37d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 37e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 37f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3804  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3814  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3824  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3834  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3844  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3854  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3864  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3874  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3884  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3894  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 38a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 38b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 38c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 38d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 38e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 38f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3904  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3914  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3924  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3934  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3944  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3954  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3964  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3974  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3984  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3994  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 39a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 39b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 39c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 39d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 39e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 39f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3aa4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ab4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ac4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ad4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ae4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3af4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ba4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3bb4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3bc4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3bd4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3be4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3bf4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ca4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3cb4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3cc4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3cd4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ce4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3cf4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3da4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3db4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3dc4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3dd4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3de4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3df4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ea4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3eb4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ec4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ed4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ee4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ef4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fa4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fb4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fc4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fd4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fe4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ff4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4004  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4014  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4024  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4034  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4044  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4054  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4064  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4074  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4084  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4094  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 40a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 40b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 40c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 40d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 40e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 40f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4104  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4114  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4124  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4134  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4144  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4154  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4164  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4174  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4184  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4194  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 41a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 41b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 41c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 41d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 41e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 41f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4204  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4214  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4224  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4234  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4244  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4254  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4264  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4274  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4284  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4294  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 42a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 42b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 42c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 42d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 42e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 42f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4304  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4314  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4324  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4334  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4344  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4354  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4364  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4374  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4384  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4394  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 43a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 43b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 43c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 43d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 43e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 43f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4404  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4414  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4424  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4434  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4444  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4454  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4464  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4474  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4484  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4494  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 44a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 44b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 44c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 44d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 44e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 44f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4504  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4514  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4524  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4534  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4544  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4554  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4564  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4574  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4584  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4594  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 45a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 45b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 45c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 45d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 45e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 45f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4604  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4614  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4624  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4634  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4644  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4654  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4664  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4674  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4684  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4694  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 46a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 46b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 46c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 46d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 46e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 46f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4704  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4714  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4724  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4734  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4744  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4754  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4764  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4774  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4784  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4794  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 47a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 47b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 47c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 47d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 47e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 47f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4804  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4814  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4824  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4834  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4844  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4854  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4864  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4874  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4884  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4894  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 48a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 48b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 48c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 48d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 48e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 48f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4904  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4914  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4924  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4934  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4944  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4954  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4964  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4974  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4984  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4994  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 49a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 49b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 49c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 49d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 49e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 49f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4a04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4a14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4a24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4a34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4a44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4a54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4a64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4a74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4a84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4a94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4aa4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4ab4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4ac4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4ad4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4ae4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4af4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4ba4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4bb4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4bc4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4bd4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4be4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4bf4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4ca4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4cb4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4cc4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4cd4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4ce4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4cf4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4d04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4d14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4d24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4d34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4d44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4d54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4d64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4d74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4d84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4d94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4da4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4db4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4dc4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4dd4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4de4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4df4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4e04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4e14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4e24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4e34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4e44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4e54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4e64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4e74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4e84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4e94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4ea4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4eb4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4ec4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4ed4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4ee4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4ef4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4f04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4f14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4f24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4f34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4f44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4f54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4f64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4f74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4f84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4f94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4fa4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4fb4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4fc4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4fd4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4fe4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4ff4  ............
