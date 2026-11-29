; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - final_a (se ejecuta en 0x2000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x02000


; ======================================================================
; CODIGO 0x2000..0x206a  (106 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Programa del disco 3 (0x530 x40): una escena con conversacion; al acabar vuelve a la partida  =====
; ----------------------------------------------------------------------
escena_d3:		; Entrada (carga_d3 0xD000): registros del VDP, fuente, graficos, la escena por estados y vuelta a la partida (0xDD1E = 1: sin borrar la partida)
	di			;2000
	ld a,0c9h		;2001   ; 0x38 = ret mientras se prepara
	ld (00038h),a		;2003
	ld sp,0dd00h		;2006   ; la pila bajo 0xDD00
	ld a,002h		;2009   ; 0xC93E = 2: parte 2
	ld (0c93eh),a		;200b   ; 0xC93E escena = A (escena del titulo)
	call 00450h		;200e   ; -> nucleo limpia_pantalla
	call registros_vdp_a		;2011   ; 3 registros del VDP (0x206A)
	call 00eb0h		;2014   ; -> nucleo paleta_eb7 | paleta de 0x0EB7
	call L_6127		;2017   ; la fuente con las letras de 0x612D
	call 00a0dh		;201a   ; -> nucleo lee_130 | lee 0x130 x16 al banco 11
	call graficos_escena_d3		;201d   ; los graficos de la escena
	call 009d2h		;2020   ; -> nucleo espera_256_ganchos | 256 cuadros
	xor a			;2023
	ld (0c986h),a		;2024   ; 0xC986 fuente_doble = A (0: una fuente; si no, las letras 0x5A-0x73 salen de la segunda)
	ld (0c94eh),a		;2027   ; 0xC94E retrato_habla = A (que retrato mueve la boca (0: ninguno, 1-4))
	ld (0c219h),a		;202a   ; 0xC219 fundido = A (0 sin fundido, 1 oscurecer, 2 aclarar)
	di			;202d
	ld hl,022a0h		;202e   ; la interrupcion: jp 0x22A0
	ld (00039h),hl		;2031
	ld a,0c3h		;2034
	ld (00038h),a		;2036
	ei			;2039
	call 00473h		;203a   ; -> nucleo pantalla_on | pantalla encendida
	call escena_estados		;203d   ; la escena entera
	call 0047fh		;2040   ; -> nucleo pantalla_off | al acabar, pantalla apagada
	call 00450h		;2043   ; -> nucleo limpia_pantalla
	call 0045dh		;2046   ; -> nucleo limpia_pagina1
	call 00eb0h		;2049   ; -> nucleo paleta_eb7
	call 00473h		;204c   ; -> nucleo pantalla_on
	ld a,001h		;204f   ; 0xDD1E = 1: se sigue la partida
	ld (0dd1eh),a		;2051   ; 0xDD1E continua = A (distinto de 0: se viene de una partida cargada)
	jp empieza_partida_titulo		;2054   ; a la partida (recarga el motor)
registros_vdp_a:		; Los 3 pares (registro, valor) de 0x206A al VDP
	ld b,003h		;2057
	ld hl,0206ah		;2059
L_205C:
	push bc			;205c
	ld c,(hl)			;205d   ; C = el registro del VDP (vdp_registro)
	inc hl			;205e
	ld b,(hl)			;205f   ; B = el valor (vdp_registro)
	inc hl			;2060
	push hl			;2061
	call 00429h		;2062   ; -> nucleo vdp_registro
	pop hl			;2065
	pop bc			;2066
	djnz L_205C		;2067
	ret			;2069

; ----------------------------------------------------------------------
; DATOS tabla_vdp_a: 3 pares (registro, valor) del VDP
;   0x206a..0x2070  (6 bytes)
DATA_tabla_vdp_a:
	defb 005h,0dfh	; 206a
	defb 00bh,000h	; 206c
	defb 006h,00fh	; 206e

; ======================================================================
; CODIGO 0x2070..0x2205  (405 bytes)
; ======================================================================


graficos_escena_d3:		; Pide el disco 3 y lee 0x4A0 x28, 0x4C0 x23 y 0x4D8 x26 a la VRAM; pide el 1, lee 0x4B6 x25 y carga los bancos (0x209E)
	ld a,003h		;2070   ; A = el disco que tiene que estar metido (pide_disco)
	call 00962h		;2072   ; -> nucleo pide_disco | el disco 3
	ld de,004a0h		;2075
	ld h,01ch		;2078
	call lee_descomprime_a		;207a
	ld de,004c0h		;207d
	ld h,017h		;2080
	call lee_descomprime_a		;2082
	ld de,004d8h		;2085
	ld h,01ah		;2088
	call lee_descomprime_a		;208a
	ld a,001h		;208d   ; A = el disco que tiene que estar metido (pide_disco)
	call 00962h		;208f   ; -> nucleo pide_disco | el disco 1
	ld de,004b6h		;2092
	ld h,019h		;2095
	call lee_descomprime_a		;2097
	call graficos_bancos_a		;209a
	ret			;209d
graficos_bancos_a:		; 0x4E0 x23 a los bancos 12-13 y 0x50A x14 al 14 (cada uno marcado con 1 en 0x8004)
	call 00804h		;209e   ; -> nucleo cartucho_en_2
	ld a,00ch		;20a1   ; A = el banco del cartucho (banco_8000)
	call 00894h		;20a3   ; -> nucleo banco_8000
	ld a,00dh		;20a6   ; A = el banco del cartucho (banco_a000)
	call 008a2h		;20a8   ; -> nucleo banco_a000
	call 008c0h		;20ab   ; -> nucleo modo_3f
	ld de,004e0h		;20ae
	ld h,017h		;20b1
	call lee_8000_a		;20b3
	ld a,001h		;20b6
	ld (08004h),a		;20b8
	ld a,00eh		;20bb   ; A = el banco del cartucho (banco_8000)
	call 00894h		;20bd   ; -> nucleo banco_8000
	call 008c0h		;20c0   ; -> nucleo modo_3f
	ld de,0050ah		;20c3
	ld h,00eh		;20c6
	call lee_8000_a		;20c8
	ld a,001h		;20cb
	ld (08004h),a		;20cd
	call 00810h		;20d0   ; -> nucleo ram_en_1_y_2
	ret			;20d3
descomprime_banco14:		; Descomprime a la VRAM lo del banco 14
	call 00804h		;20d4   ; -> nucleo cartucho_en_2
	ld a,00eh		;20d7   ; A = el banco del cartucho (banco_8000)
	call 00894h		;20d9   ; -> nucleo banco_8000
	call 008c0h		;20dc   ; -> nucleo modo_3f
	ld hl,08000h		;20df   ; HL = los graficos comprimidos (descomprime_vram)
	call 00a30h		;20e2   ; -> nucleo descomprime_vram
	call 00810h		;20e5   ; -> nucleo ram_en_1_y_2
	ret			;20e8
descomprime_banco12:		; Descomprime a la VRAM lo de los bancos 12-13
	call 00804h		;20e9   ; -> nucleo cartucho_en_2
	ld a,00ch		;20ec   ; A = el banco del cartucho (banco_8000)
	call 00894h		;20ee   ; -> nucleo banco_8000
	ld a,00dh		;20f1   ; A = el banco del cartucho (banco_a000)
	call 008a2h		;20f3   ; -> nucleo banco_a000
	call 008c0h		;20f6   ; -> nucleo modo_3f
	ld hl,08000h		;20f9   ; HL = los graficos comprimidos (descomprime_vram)
	call 00a30h		;20fc   ; -> nucleo descomprime_vram
	call 00810h		;20ff   ; -> nucleo ram_en_1_y_2
	ret			;2102
lee_descomprime_a:		; Lee H sectores desde DE en 0x8000 y los descomprime a la VRAM
	call lee_8000_a		;2103
	ld hl,08000h		;2106   ; HL = los graficos comprimidos (descomprime_vram)
	call 00a30h		;2109   ; -> nucleo descomprime_vram
	ret			;210c
lee_8000_a:		; Lee H sectores desde DE en 0x8000
	push hl			;210d
	push de			;210e
	ld de,08000h		;210f   ; DE = el DTA (1Ah) o el primer sector (2Fh) (BDOS)
	ld c,01ah		;2112   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;2114   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	pop de			;2117
	pop hl			;2118
	ld l,000h		;2119   ; HL = H sectores y L la unidad (2Fh) (BDOS)
	ld c,02fh		;211b   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;211d   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ret			;2120
empieza_partida_titulo:		; Prepara la partida (nueva o cargada, segun 0xDD1E), lee graficos, el codigo de la partida, el directorio y salta al cargador del motor (0xDB00)
	di			;2121   ; sin interrupciones
	ld a,0c9h		;2122   ; 0x38 = ret mientras se carga
	ld (00038h),a		;2124
	call 0047fh		;2127   ; -> nucleo pantalla_off | pantalla apagada
	call 0048eh		;212a   ; -> nucleo sprites_off | sin sprites
	ld a,(0dd1eh)		;212d   ; A = 0xDD1E continua (distinto de 0: se viene de una partida cargada)
	or a			;2130   ; Z si es partida nueva
	push af			;2131   ; se guarda
	call z,00c1ch		;2132   ; -> nucleo paleta_negra | nueva: paleta negra
	pop af			;2135   ; 0xDD1E otra vez
	call nz,004c7h		;2136   ; -> nucleo paleta_titulo | cargada: la paleta de 0x04CC
	call 00450h		;2139   ; -> nucleo limpia_pantalla | la pagina 0 a negro
	xor a			;213c   ; A = el color del borde (color_borde)
	call 004a4h		;213d   ; -> nucleo color_borde | borde negro
	ld a,(0dd1eh)		;2140   ; A = 0xDD1E continua (distinto de 0: se viene de una partida cargada)
	or a			;2143   ; Z: nueva
	call z,borra_variables_p_titulo		;2144   ; nueva: borra las variables
	call borra_bancos_p_titulo		;2147   ; borra los bancos 8-15
	xor a			;214a   ; a cero:
	ld (0c1a0h),a		;214b   ; 0xC1A0
	ld (0c1b6h),a		;214e   ; 0xC1B6
	ld (0c1a1h),a		;2151   ; 0xC1A1
	ld (0c0d8h),a		;2154   ; 0xC0D8
	ld sp,0dd00h		;2157   ; la pila otra vez arriba
	ld a,001h		;215a   ; 0xC1B5 = 1
	ld (0c1b5h),a		;215c
	call lee_fichero1_titulo		;215f   ; el fichero 1 del disco 1 al cartucho (bancos 14-15)
	call graficos_juego_titulo		;2162   ; graficos 0x40 x23 a la VRAM
	call 0160bh		;2165   ; -> nucleo fuente_a_vram | la fuente a la VRAM
	ld de,0d700h		;2168   ; DE = el DTA (1Ah) o el primer sector (2Fh) (BDOS)
	ld c,01ah		;216b   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;216d   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,00100h		;2170   ; 1 sector...
	ld de,0007fh		;2173   ; ...el 0x7F
	ld c,02fh		;2176   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;2178   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,0d700h		;217b   ; HL = desde (RAM) (ram_a_vram)
	ld de,06a00h		;217e   ; DE = a (VRAM) (ram_a_vram)
	ld bc,00200h		;2181   ; BC = cuantos bytes (ram_a_vram)
	xor a			;2184
	ld (0faf6h),a		;2185   ; 0xFAF6 vram_banco = A (bit 16 de la direccion de la VRAM para las rutinas de copia)
	call 003e1h		;2188   ; -> nucleo ram_a_vram
	ld de,0d700h		;218b   ; DE = el DTA (1Ah) o el primer sector (2Fh) (BDOS)
	ld c,01ah		;218e   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;2190   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,00100h		;2193   ; HL = H sectores y L la unidad (2Fh) (BDOS)
	ld de,0007eh		;2196   ; el sector 0x7E
	ld c,02fh		;2199   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;219b   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,0d700h		;219e   ; HL = desde (RAM) (ram_a_vram)
	ld de,0ea00h		;21a1   ; DE = a (VRAM) (ram_a_vram)
	ld bc,00200h		;21a4   ; BC = cuantos bytes (ram_a_vram)
	xor a			;21a7
	ld (0faf6h),a		;21a8   ; 0xFAF6 vram_banco = A (bit 16 de la direccion de la VRAM para las rutinas de copia)
	call 003e1h		;21ab   ; -> nucleo ram_a_vram
	ld de,08000h		;21ae   ; DTA = 0x8000
	ld c,01ah		;21b1   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;21b3   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,01800h		;21b6   ; 24 sectores...
	ld de,00058h		;21b9   ; ...desde 0x58: el codigo de la partida (fichero 0)
	ld c,02fh		;21bc   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;21be   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld de,0d900h		;21c1   ; DTA = 0xD900
	ld c,01ah		;21c4   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;21c6   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,00100h		;21c9   ; HL = H sectores y L la unidad (2Fh) (BDOS)
	ld de,00005h		;21cc   ; el sector 5: los grupos de carga
	ld c,02fh		;21cf   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;21d1   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld de,0d700h		;21d4   ; DE = el DTA (1Ah) o el primer sector (2Fh) (BDOS)
	ld c,01ah		;21d7   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;21d9   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,00100h		;21dc   ; HL = H sectores y L la unidad (2Fh) (BDOS)
	ld de,00001h		;21df   ; el sector 1: la primera parte del directorio
	ld c,02fh		;21e2   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;21e4   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	xor a			;21e7   ; 0xDD08, 0xC02C y 0xDD1B-0xDD1D a cero
	ld (0dd08h),a		;21e8
	ld (0c02ch),a		;21eb
	ld (0dd1bh),a		;21ee
	ld (0dd1ch),a		;21f1
	ld (0dd1dh),a		;21f4
	ld hl,02205h		;21f7   ; el cargador del motor (31 bytes)...
	ld de,0db00h		;21fa   ; ...a 0xDB00
	ld bc,0001fh		;21fd
	ldir		;2200
	jp 0db00h		;2202   ; -> carga_motor L_DB00 | y alli: lee el motor encima del nucleo y salta a 0x0200

; ----------------------------------------------------------------------
; DATOS carga_motor_d3: Copia del cargador del motor (los mismos 31 bytes que
;   sds_carga_motor.asm), que empieza_partida lleva a 0xDB00
;   0x2205..0x2224  (31 bytes)
DATA_carga_motor_d3:
	defb 011h,000h,002h,00eh,01ah,0cdh,07dh,0f3h,021h,000h,01fh,011h,0e1h,001h,00eh,02fh	; 2205  ......}.!....../
	defb 0cdh,07dh,0f3h,006h,000h,0c5h,0cdh,09fh,0fdh,0c1h,010h,0f9h,0c3h,000h,002h	; 2215  .}.............

; ======================================================================
; CODIGO 0x2224..0x2256  (50 bytes)
; ======================================================================


borra_variables_p_titulo:		; La RAM en las paginas 1 y 2 y 0xC000-0xDAFF a cero
	call 00810h		;2224   ; -> nucleo ram_en_1_y_2 | la RAM en las paginas 1 y 2
	ld hl,0c000h		;2227   ; 0xC000...
	ld de,0c001h		;222a
	ld bc,01affh		;222d   ; ...0x1AFF bytes...
	ld (hl),000h		;2230   ; ...a cero
	ldir		;2232
	ret			;2234
borra_bancos_p_titulo:		; La RAM de los bancos 8-15 a cero
	call 00800h		;2235   ; -> nucleo cartucho_en_1_y_2
	ld a,008h		;2238   ; desde el 8
	ld b,008h		;223a   ; 8 bancos
L_223C:
	push bc			;223c   ; los que quedan
	push af			;223d
	call 00878h		;223e   ; -> nucleo banco_4000 | el banco en 0x4000
	ld hl,04000h		;2241   ; sus 8 KB a cero
	ld de,04001h		;2244   ; 8 KB...
	ld bc,01fffh		;2247
	ld (hl),000h		;224a   ; ...a cero
	ldir		;224c
	pop af			;224e
	inc a			;224f   ; el banco siguiente
	pop bc			;2250
	djnz L_223C		;2251   ; 8 bancos
	jp 00810h		;2253   ; -> nucleo ram_en_1_y_2 | la RAM otra vez

; ----------------------------------------------------------------------
; DATOS banderas_f1_a: 0x2C: las banderas del fichero 1 que lee_fichero1 pasa
;   en IX
;   0x2256..0x2257  (1 bytes)
DATA_banderas_f1_a:
	defb 02ch	; 2256

; ======================================================================
; CODIGO 0x2257..0x2314  (189 bytes)
; ======================================================================


lee_fichero1_titulo:		; El fichero 1 del disco 1 (0x20 x32) al cartucho por lee_al_cartucho, con banderas 0x2C (bancos 14-15)
	call 00800h		;2257   ; -> nucleo cartucho_en_1_y_2
	ld ix,02256h		;225a   ; IX apunta a 0x23D6: el byte 0x2C (el inc l de 0x23D6) hace de banderas del directorio
	ld a,020h		;225e   ; A = cuantos sectores (lee_al_cartucho)
	ld bc,00020h		;2260   ; BC = el primero (lee_al_cartucho)
	ld de,04000h		;2263   ; DE = direccion virtual en el cartucho (lee_al_cartucho)
	jp 008dfh		;2266   ; -> nucleo lee_al_cartucho
graficos_juego_titulo:		; Lee 0x40 x23 en 0x8000 y lo pasa a la VRAM: 4 KB a 0x0F000 y 8 KB a 0x28000
	call 00810h		;2269   ; -> nucleo ram_en_1_y_2
	ld de,08000h		;226c   ; DTA = 0x8000
	ld c,01ah		;226f   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;2271   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,01700h		;2274   ; 23 sectores
	ld de,00040h		;2277   ; desde 0x40
	ld c,02fh		;227a   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;227c   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,08000h		;227f   ; HL = desde (RAM) (ram_a_vram)
	ld de,0f000h		;2282   ; DE = a (VRAM) (ram_a_vram)
	ld bc,01000h		;2285   ; BC = cuantos bytes (ram_a_vram)
	xor a			;2288
	ld (0faf6h),a		;2289   ; 0xFAF6 vram_banco = A (bit 16 de la direccion de la VRAM para las rutinas de copia)
	call 003e1h		;228c   ; -> nucleo ram_a_vram
	ld hl,09000h		;228f   ; HL = desde (RAM) (ram_a_vram)
	ld de,08000h		;2292   ; DE = a (VRAM) (ram_a_vram)
	ld bc,02000h		;2295   ; BC = cuantos bytes (ram_a_vram)
	ld a,002h		;2298   ; ...(0xFAF6 = 2: 0x28000)
	ld (0faf6h),a		;229a   ; 0xFAF6 vram_banco = A (bit 16 de la direccion de la VRAM para las rutinas de copia)
	jp 003e1h		;229d   ; -> nucleo ram_a_vram
interrupcion_a:		; La interrupcion de esta escena: guarda todo y llama a 0x22CD
	di			;22a0   ; sin interrupciones
	push af			;22a1   ; AF...
	ex af,af'			;22a2   ; ...y su alterno
	push af			;22a3
	push bc			;22a4   ; BC, DE, HL
	push de			;22a5
	push hl			;22a6
	exx			;22a7   ; los alternos
	push bc			;22a8
	push de			;22a9
	push hl			;22aa
	push ix		;22ab   ; IX, IY
	push iy		;22ad
	call cada_cuadro_a		;22af   ; lo de cada cuadro
	pop iy		;22b2   ; todo como estaba
	pop ix		;22b4
	pop hl			;22b6
	pop de			;22b7
	pop bc			;22b8
	exx			;22b9   ; los alternos
	pop hl			;22ba   ; los normales
	pop de			;22bb
	pop bc			;22bc
	pop af			;22bd
	ex af,af'			;22be   ; AF alterno
	pop af			;22bf
	ei			;22c0   ; interrupciones otra vez
	ret			;22c1
salto_libre_a:		; jp a una direccion escrita en marcha. Ningun call ni jp la nombra (buscado en todos los modulos)
	jp 00000h		;22c2   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
lee_s0_a:		; Lee el S#0 del VDP
	ld a,(00006h)		;22c5
	inc a			;22c8
	ld c,a			;22c9
	in a,(c)		;22ca
	ret			;22cc
cada_cuadro_a:		; Cada interrupcion: S#0, sonido_cuadro y los contadores
	call lee_s0_a		;22cd
	call 00260h		;22d0   ; -> nucleo sonido_cuadro
	ld hl,0c018h		;22d3   ; HL apunta a 0xC018 en_interrupcion (1 mientras la interrupcion hace sus cosas (no se reentra))
	ld a,(hl)			;22d6
	and a			;22d7
	ret nz			;22d8
	inc (hl)			;22d9
	call 00200h		;22da   ; -> nucleo cuenta_cuadro
	xor a			;22dd
	ld (0c018h),a		;22de   ; 0xC018 en_interrupcion = A (1 mientras la interrupcion hace sus cosas (no se reentra))
	inc a			;22e1
	ld (0c805h),a		;22e2   ; 0xC805 paso_cuadro = A (1: paso un cuadro (la interrupcion lo pone))
	ld hl,0c92ah		;22e5   ; HL apunta a 0xC92A cuadros_d (contador de cuadros)
	inc (hl)			;22e8
	ret			;22e9
escena_estados:		; Estado 0 y cada cuadro el texto y el estado (0xC800, tabla de 0x2314: 26 estados) hasta 0xC817
	xor a			;22ea
	ld (0c817h),a		;22eb   ; 0xC817 fin_presentacion = A (distinto de 0: acaba la presentacion)
	ld (0c800h),a		;22ee   ; 0xC800 estado = A (estado del titulo)
	ld (0c801h),a		;22f1   ; 0xC801 subestado = A (subestado del titulo)
	ld (0ca10h),a		;22f4   ; 0xCA10 texto_estado = A (0 sin texto, 1 escribiendo, 2 orden)
L_22F7:
	xor a			;22f7
	ld (0c805h),a		;22f8   ; 0xC805 = 0
	call 00f51h		;22fb   ; -> nucleo texto_cuadro | el texto
	call escena_estado		;22fe   ; el estado
L_2301:
	ld a,(0c805h)		;2301   ; espera a la interrupcion
	and a			;2304
	jr z,L_2301		;2305
	ld a,(0c817h)		;2307   ; acabo?
	and a			;230a
	jr z,L_22F7		;230b
	ret			;230d
escena_estado:		; Salta por la tabla de 0x2314 segun 0xC800
	ld a,(0c800h)		;230e   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;2311   ; -> nucleo salta_tabla | salta segun el estado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_2314: Tabla de saltos (26 destinos de codigo), tras el call de
;   0x2311
;   0x2314..0x2348  (52 bytes)
DATA_saltos_2314:
	defw 02348h,0235dh,02413h,02439h,02478h,024aeh,02543h,02589h	; 2314
	defw 025cfh,02605h,02631h,026bah,026f9h,0272fh,02755h,027abh	; 2324
	defw 027dch,02802h,028a7h,028f1h,02a6ah,02b32h,02b78h,02c41h	; 2334
	defw 02d1ch,02ddeh	; 2344  -> L_2D1C L_2DDE

; ======================================================================
; CODIGO 0x2348..0x234e  (6 bytes)
; ======================================================================


ea_estado_0:		; El sonido 0x27 y al estado siguiente
	ld a,(0c801h)		;2348   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;234b   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_234E: Tabla de saltos (2 destinos de codigo), tras el call de
;   0x234B
;   0x234e..0x2352  (4 bytes)
DATA_saltos_234E:
	defw 02352h,0235ah	; 234e  -> L_2352 L_235A

; ======================================================================
; CODIGO 0x2352..0x2363  (17 bytes)
; ======================================================================


L_2352:
	ld a,027h		;2352   ; A = el sonido que se pide (pide_sonido)
	call 002f0h		;2354   ; -> nucleo pide_sonido
	jp 00c66h		;2357   ; -> nucleo subestado_siguiente
L_235A:
	jp 00c5bh		;235a   ; -> nucleo estado_siguiente
ea_estado_1:		; La conversacion: fuente y escena (0x347F), luego los textos de 0x2409, 0x38B8, 0x38F2, 0x3943, 0x395D, 0x3979, 0x3999, 0x3A28 y 0x3A4F uno tras otro (cada uno cuando acaba el anterior); al final 0x357D
	ld a,(0c801h)		;235d   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;2360   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_2363: Tabla de saltos (11 destinos de codigo), tras el call de
;   0x2360
;   0x2363..0x2379  (22 bytes)
DATA_saltos_2363:
	defw 02379h,02382h,0238eh,0239ch,023aah,023b8h,023c6h,023d4h	; 2363
	defw 023e2h,023f0h,023feh	; 2373  -> L_23E2 L_23F0 L_23FE

; ======================================================================
; CODIGO 0x2379..0x2409  (144 bytes)
; ======================================================================


L_2379:
	call L_6127		;2379   ; la fuente
	call L_347F		;237c   ; la escena
	jp 00c66h		;237f   ; -> nucleo subestado_siguiente
L_2382:
	ld hl,02409h		;2382   ; HL = los 11 bytes de la ventana y el texto (lee_ventana)
	call 00edch		;2385   ; -> nucleo lee_ventana | la ventana
	call 00f04h		;2388   ; -> nucleo texto_empieza | empieza a escribirlo
	jp 00c66h		;238b   ; -> nucleo subestado_siguiente | al subestado 1
L_238E:
	ld a,(0ca10h)		;238e   ; el texto sigue?
	or a			;2391   ; el texto aun se escribe?
	ret nz			;2392   ; si: nada este cuadro
	ld hl,038b8h		;2393   ; el siguiente, en la misma ventana
	call 00efdh		;2396   ; -> nucleo texto_cambia
	jp 00c66h		;2399   ; -> nucleo subestado_siguiente
L_239C:
	ld a,(0ca10h)		;239c   ; el texto sigue?
	or a			;239f   ; el texto aun se escribe?
	ret nz			;23a0   ; si: nada este cuadro
	ld hl,038f2h		;23a1   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;23a4   ; -> nucleo texto_cambia
	jp 00c66h		;23a7   ; -> nucleo subestado_siguiente
L_23AA:
	ld a,(0ca10h)		;23aa   ; el texto sigue?
	or a			;23ad   ; el texto aun se escribe?
	ret nz			;23ae   ; si: nada este cuadro
	ld hl,03943h		;23af   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;23b2   ; -> nucleo texto_cambia
	jp 00c66h		;23b5   ; -> nucleo subestado_siguiente
L_23B8:
	ld a,(0ca10h)		;23b8   ; el texto sigue?
	or a			;23bb   ; el texto aun se escribe?
	ret nz			;23bc   ; si: nada este cuadro
	ld hl,0395dh		;23bd   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;23c0   ; -> nucleo texto_cambia
	jp 00c66h		;23c3   ; -> nucleo subestado_siguiente
L_23C6:
	ld a,(0ca10h)		;23c6   ; el texto sigue?
	or a			;23c9   ; el texto aun se escribe?
	ret nz			;23ca   ; si: nada este cuadro
	ld hl,03979h		;23cb   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;23ce   ; -> nucleo texto_cambia
	jp 00c66h		;23d1   ; -> nucleo subestado_siguiente
L_23D4:
	ld a,(0ca10h)		;23d4   ; el texto sigue?
	or a			;23d7   ; el texto aun se escribe?
	ret nz			;23d8   ; si: nada este cuadro
	ld hl,03999h		;23d9   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;23dc   ; -> nucleo texto_cambia
	jp 00c66h		;23df   ; -> nucleo subestado_siguiente
L_23E2:
	ld a,(0ca10h)		;23e2   ; el texto sigue?
	or a			;23e5   ; el texto aun se escribe?
	ret nz			;23e6   ; si: nada este cuadro
	ld hl,03a28h		;23e7   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;23ea   ; -> nucleo texto_cambia
	jp 00c66h		;23ed   ; -> nucleo subestado_siguiente
L_23F0:
	ld a,(0ca10h)		;23f0   ; el texto sigue?
	or a			;23f3   ; el texto aun se escribe?
	ret nz			;23f4   ; si: nada este cuadro
	ld hl,03a4fh		;23f5   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;23f8   ; -> nucleo texto_cambia
	jp 00c66h		;23fb   ; -> nucleo subestado_siguiente
L_23FE:
	ld a,(0ca10h)		;23fe   ; el texto sigue?
	or a			;2401   ; el texto aun se escribe?
	ret nz			;2402   ; si: nada este cuadro
	call L_357D		;2403   ; acaba la escena
	jp 00c5bh		;2406   ; -> nucleo estado_siguiente

; ----------------------------------------------------------------------
; DATOS ventana_2409: La ventana del primer texto (lee_ventana)
;   0x2409..0x2413  (10 bytes)
DATA_ventana_2409:
	defb 080h,010h,000h,001h,005h,0e8h,008h,004h,091h,038h	; 2409  .........8

; ======================================================================
; CODIGO 0x2413..0x2419  (6 bytes)
; ======================================================================


ea_estado_2:		; Escena 0x3069, el texto de 0x3A78 y al acabar 0x3051
	ld a,(0c801h)		;2413   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;2416   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_2419: Tabla de saltos (3 destinos de codigo), tras el call de
;   0x2416
;   0x2419..0x241f  (6 bytes)
DATA_saltos_2419:
	defw 0241fh,02425h,0242eh	; 2419  -> L_241F L_2425 L_242E

; ======================================================================
; CODIGO 0x241f..0x243f  (32 bytes)
; ======================================================================


L_241F:
	call L_3069		;241f
	jp 00c66h		;2422   ; -> nucleo subestado_siguiente
L_2425:
	ld hl,03a78h		;2425   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2428   ; -> nucleo texto_cambia
	jp 00c66h		;242b   ; -> nucleo subestado_siguiente
L_242E:
	ld a,(0ca10h)		;242e   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2431   ; el texto aun se escribe?
	ret nz			;2432   ; si: nada este cuadro
	call L_3051		;2433
	jp 00c5bh		;2436   ; -> nucleo estado_siguiente
ea_estado_3:		; Escena 0x33B2 animada (0x33E7) con los textos de 0x3BFE y 0x3C7B; al acabar 0x358C
	ld a,(0c801h)		;2439   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;243c   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_243F: Tabla de saltos (4 destinos de codigo), tras el call de
;   0x243C
;   0x243f..0x2447  (8 bytes)
DATA_saltos_243F:
	defw 02447h,0244dh,02459h,0246ah	; 243f  -> L_2447 L_244D L_2459 L_246A

; ======================================================================
; CODIGO 0x2447..0x247e  (55 bytes)
; ======================================================================


L_2447:
	call L_33B2		;2447
	jp 00c66h		;244a   ; -> nucleo subestado_siguiente
L_244D:
	call anima_texto_a		;244d
	ld hl,03bfeh		;2450   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2453   ; -> nucleo texto_cambia
	jp 00c66h		;2456   ; -> nucleo subestado_siguiente
L_2459:
	call anima_texto_a		;2459
	ld a,(0ca10h)		;245c   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;245f   ; el texto aun se escribe?
	ret nz			;2460   ; si: nada este cuadro
	ld hl,03c7bh		;2461   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2464   ; -> nucleo texto_cambia
	jp 00c66h		;2467   ; -> nucleo subestado_siguiente
L_246A:
	call anima_texto_a		;246a
	ld a,(0ca10h)		;246d   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2470   ; el texto aun se escribe?
	ret nz			;2471   ; si: nada este cuadro
	call L_358C		;2472
	jp 00c5bh		;2475   ; -> nucleo estado_siguiente
ea_estado_4:		; Escena 0x349F con los textos de 0x3D17 y 0x3E62; al acabar 0x3593
	ld a,(0c801h)		;2478   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;247b   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_247E: Tabla de saltos (4 destinos de codigo), tras el call de
;   0x247B
;   0x247e..0x2486  (8 bytes)
DATA_saltos_247E:
	defw 02486h,0248ch,02495h,024a3h	; 247e  -> L_2486 L_248C L_2495 L_24A3

; ======================================================================
; CODIGO 0x2486..0x24b4  (46 bytes)
; ======================================================================


L_2486:
	call L_349F		;2486
	jp 00c66h		;2489   ; -> nucleo subestado_siguiente
L_248C:
	ld hl,03d17h		;248c   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;248f   ; -> nucleo texto_cambia
	jp 00c66h		;2492   ; -> nucleo subestado_siguiente
L_2495:
	ld a,(0ca10h)		;2495   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2498   ; el texto aun se escribe?
	ret nz			;2499   ; si: nada este cuadro
	ld hl,03e62h		;249a   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;249d   ; -> nucleo texto_cambia
	jp 00c66h		;24a0   ; -> nucleo subestado_siguiente
L_24A3:
	ld a,(0ca10h)		;24a3   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;24a6   ; el texto aun se escribe?
	ret nz			;24a7   ; si: nada este cuadro
	call L_3593		;24a8
	jp 00c5bh		;24ab   ; -> nucleo estado_siguiente
ea_estado_5:		; Dos ventanas que se abren (abre_ventana) con retratos (0xC973, 0xC975) y el texto de 0x3E95
	ld a,(0c801h)		;24ae   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;24b1   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_24B4: Tabla de saltos (6 destinos de codigo), tras el call de
;   0x24B1
;   0x24b4..0x24c0  (12 bytes)
DATA_saltos_24B4:
	defw 024c0h,024e6h,024f7h,02519h,0252ah,02538h	; 24b4

; ======================================================================
; CODIGO 0x24c0..0x2549  (137 bytes)
; ======================================================================


L_24C0:
	call L_63AD		;24c0   ; la fuente
	call L_353F		;24c3
	call L_3576		;24c6
	ld ix,01010h		;24c9   ; la ventana: fuente de la imagen...
	ld hl,0c820h		;24cd   ; ...tamano final...
	ld de,04020h		;24d0   ; ...donde
	ld (0c973h),de		;24d3   ; el retrato 2 ahi
	ld bc,03850h		;24d7   ; tamano
	ld iy,00100h		;24da   ; IY = espera entre pasos y paginas (abre_ventana)
	ld a,000h		;24de   ; A = modo (0 crece, 1 mengua, 2 baja) (abre_ventana)
	call 01bdbh		;24e0   ; -> nucleo abre_ventana | se abre
	jp 00c66h		;24e3   ; -> nucleo subestado_siguiente
L_24E6:
	call 01bfdh		;24e6   ; -> nucleo ventana_paso | un paso del efecto
	ld a,(0c971h)		;24e9   ; acabo?
	or a			;24ec
	ret nz			;24ed
	ld hl,03e95h		;24ee   ; el texto
	call 00efdh		;24f1   ; -> nucleo texto_cambia
	jp 00c66h		;24f4   ; -> nucleo subestado_siguiente
L_24F7:
	ld a,(0ca10h)		;24f7   ; el texto sigue?
	or a			;24fa   ; el texto aun se escribe?
	ret nz			;24fb   ; si: nada este cuadro
	ld ix,05810h		;24fc   ; la segunda ventana
	ld hl,00048h		;2500   ; HL = punto del destino (abre_ventana)
	ld de,07848h		;2503   ; DE = tamano al acabar (abre_ventana)
	ld (0c975h),de		;2506   ; el retrato 3 ahi
	ld bc,04828h		;250a   ; BC = tamano al empezar (abre_ventana)
	ld iy,00100h		;250d   ; IY = espera entre pasos y paginas (abre_ventana)
	ld a,001h		;2511   ; A = modo (0 crece, 1 mengua, 2 baja) (abre_ventana)
	call 01bdbh		;2513   ; -> nucleo abre_ventana | se abre
	jp 00c66h		;2516   ; -> nucleo subestado_siguiente
L_2519:
	call 01bfdh		;2519   ; -> nucleo ventana_paso | un paso
	ld a,(0c971h)		;251c   ; A = 0xC971 vent_marcha (efecto de ventana: 0 parado, 1 en marcha, 2 ultimo paso)
	or a			;251f
	ret nz			;2520
	ld hl,03ed7h		;2521   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2524   ; -> nucleo texto_cambia
	jp 00c66h		;2527   ; -> nucleo subestado_siguiente
L_252A:
	ld a,(0ca10h)		;252a   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;252d   ; el texto aun se escribe?
	ret nz			;252e   ; si: nada este cuadro
	ld hl,03ef8h		;252f   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2532   ; -> nucleo texto_cambia
	jp 00c66h		;2535   ; -> nucleo subestado_siguiente
L_2538:
	ld a,(0ca10h)		;2538   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;253b   ; el texto aun se escribe?
	ret nz			;253c   ; si: nada este cuadro
	call L_35A2		;253d
	jp 00c5bh		;2540   ; -> nucleo estado_siguiente
L_2543:
	ld a,(0c801h)		;2543   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;2546   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_2549: Tabla de saltos (5 destinos de codigo), tras el call de
;   0x2546
;   0x2549..0x2553  (10 bytes)
DATA_saltos_2549:
	defw 02553h,02559h,02562h,02570h,0257eh	; 2549

; ======================================================================
; CODIGO 0x2553..0x258f  (60 bytes)
; ======================================================================


L_2553:
	call L_347F		;2553
	jp 00c66h		;2556   ; -> nucleo subestado_siguiente
L_2559:
	ld hl,0409bh		;2559   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;255c   ; -> nucleo texto_cambia
	jp 00c66h		;255f   ; -> nucleo subestado_siguiente
L_2562:
	ld a,(0ca10h)		;2562   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2565   ; el texto aun se escribe?
	ret nz			;2566   ; si: nada este cuadro
	ld hl,0410ch		;2567   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;256a   ; -> nucleo texto_cambia
	jp 00c66h		;256d   ; -> nucleo subestado_siguiente
L_2570:
	ld a,(0ca10h)		;2570   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2573   ; el texto aun se escribe?
	ret nz			;2574   ; si: nada este cuadro
	ld hl,04136h		;2575   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2578   ; -> nucleo texto_cambia
	jp 00c66h		;257b   ; -> nucleo subestado_siguiente
L_257E:
	ld a,(0ca10h)		;257e   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2581   ; el texto aun se escribe?
	ret nz			;2582   ; si: nada este cuadro
	call L_357D		;2583
	jp 00c5bh		;2586   ; -> nucleo estado_siguiente
L_2589:
	ld a,(0c801h)		;2589   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;258c   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_258F: Tabla de saltos (5 destinos de codigo), tras el call de
;   0x258C
;   0x258f..0x2599  (10 bytes)
DATA_saltos_258F:
	defw 02599h,0259fh,025a8h,025b6h,025c4h	; 258f

; ======================================================================
; CODIGO 0x2599..0x25d5  (60 bytes)
; ======================================================================


L_2599:
	call L_34BF		;2599
	jp 00c66h		;259c   ; -> nucleo subestado_siguiente
L_259F:
	ld hl,04155h		;259f   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;25a2   ; -> nucleo texto_cambia
	jp 00c66h		;25a5   ; -> nucleo subestado_siguiente
L_25A8:
	ld a,(0ca10h)		;25a8   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;25ab   ; el texto aun se escribe?
	ret nz			;25ac   ; si: nada este cuadro
	ld hl,0423fh		;25ad   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;25b0   ; -> nucleo texto_cambia
	jp 00c66h		;25b3   ; -> nucleo subestado_siguiente
L_25B6:
	ld a,(0ca10h)		;25b6   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;25b9   ; el texto aun se escribe?
	ret nz			;25ba   ; si: nada este cuadro
	ld hl,04266h		;25bb   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;25be   ; -> nucleo texto_cambia
	jp 00c66h		;25c1   ; -> nucleo subestado_siguiente
L_25C4:
	ld a,(0ca10h)		;25c4   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;25c7   ; el texto aun se escribe?
	ret nz			;25c8   ; si: nada este cuadro
	call L_35B1		;25c9
	jp 00c5bh		;25cc   ; -> nucleo estado_siguiente
L_25CF:
	ld a,(0c801h)		;25cf   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;25d2   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_25D5: Tabla de saltos (4 destinos de codigo), tras el call de
;   0x25D2
;   0x25d5..0x25dd  (8 bytes)
DATA_saltos_25D5:
	defw 025ddh,025e3h,025ech,025fah	; 25d5  -> L_25DD L_25E3 L_25EC L_25FA

; ======================================================================
; CODIGO 0x25dd..0x260b  (46 bytes)
; ======================================================================


L_25DD:
	call L_34DF		;25dd
	jp 00c66h		;25e0   ; -> nucleo subestado_siguiente
L_25E3:
	ld hl,04294h		;25e3   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;25e6   ; -> nucleo texto_cambia
	jp 00c66h		;25e9   ; -> nucleo subestado_siguiente
L_25EC:
	ld a,(0ca10h)		;25ec   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;25ef   ; el texto aun se escribe?
	ret nz			;25f0   ; si: nada este cuadro
	ld hl,04499h		;25f1   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;25f4   ; -> nucleo texto_cambia
	jp 00c66h		;25f7   ; -> nucleo subestado_siguiente
L_25FA:
	ld a,(0ca10h)		;25fa   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;25fd   ; el texto aun se escribe?
	ret nz			;25fe   ; si: nada este cuadro
	call L_35C0		;25ff
	jp 00c5bh		;2602   ; -> nucleo estado_siguiente
L_2605:
	ld a,(0c801h)		;2605   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;2608   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_260B: Tabla de saltos (3 destinos de codigo), tras el call de
;   0x2608
;   0x260b..0x2611  (6 bytes)
DATA_saltos_260B:
	defw 02611h,02617h,02623h	; 260b  -> L_2611 L_2617 L_2623

; ======================================================================
; CODIGO 0x2611..0x2637  (38 bytes)
; ======================================================================


L_2611:
	call L_33B2		;2611
	jp 00c66h		;2614   ; -> nucleo subestado_siguiente
L_2617:
	call anima_texto_a		;2617
	ld hl,044b6h		;261a   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;261d   ; -> nucleo texto_cambia
	jp 00c66h		;2620   ; -> nucleo subestado_siguiente
L_2623:
	call anima_texto_a		;2623
	ld a,(0ca10h)		;2626   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2629   ; el texto aun se escribe?
	ret nz			;262a   ; si: nada este cuadro
	call L_358C		;262b
	jp 00c5bh		;262e   ; -> nucleo estado_siguiente
L_2631:
	ld a,(0c801h)		;2631   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;2634   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_2637: Tabla de saltos (7 destinos de codigo), tras el call de
;   0x2634
;   0x2637..0x2645  (14 bytes)
DATA_saltos_2637:
	defw 02645h,02660h,02669h,02683h,0268ch,026a6h,026afh	; 2637

; ======================================================================
; CODIGO 0x2645..0x26c0  (123 bytes)
; ======================================================================


L_2645:
	call L_353F		;2645
	call L_3576		;2648
	ld hl,01010h		;264b   ; HL = desde (x, y) (copia_hmmm)
	ld de,08820h		;264e   ; DE = a (x, y) (copia_hmmm)
	ld (0c973h),de		;2651   ; 0xC973 retrato2_xy = DE (la esquina del retrato 2)
	ld bc,03850h		;2655   ; BC = ancho x alto (copia_hmmm)
	ld a,001h		;2658   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;265a   ; -> nucleo copia_hmmm
	jp 00c66h		;265d   ; -> nucleo subestado_siguiente
L_2660:
	ld hl,045bdh		;2660   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2663   ; -> nucleo texto_cambia
	jp 00c66h		;2666   ; -> nucleo subestado_siguiente
L_2669:
	ld a,(0ca10h)		;2669   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;266c   ; el texto aun se escribe?
	ret nz			;266d   ; si: nada este cuadro
	ld hl,05810h		;266e   ; HL = desde (x, y) (copia_hmmm)
	ld de,04020h		;2671   ; DE = a (x, y) (copia_hmmm)
	ld (0c975h),de		;2674   ; 0xC975 retrato3_xy = DE (la esquina del retrato 3)
	ld bc,04828h		;2678   ; BC = ancho x alto (copia_hmmm)
	ld a,001h		;267b   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;267d   ; -> nucleo copia_hmmm
	jp 00c66h		;2680   ; -> nucleo subestado_siguiente
L_2683:
	ld hl,045f7h		;2683   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2686   ; -> nucleo texto_cambia
	jp 00c66h		;2689   ; -> nucleo subestado_siguiente
L_268C:
	ld a,(0ca10h)		;268c   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;268f   ; el texto aun se escribe?
	ret nz			;2690   ; si: nada este cuadro
	ld hl,05848h		;2691   ; HL = desde (x, y) (copia_hmmm)
	ld de,04048h		;2694   ; DE = a (x, y) (copia_hmmm)
	ld (0c977h),de		;2697   ; 0xC977 retrato4_xy = DE (la esquina del retrato 4)
	ld bc,04828h		;269b   ; BC = ancho x alto (copia_hmmm)
	ld a,001h		;269e   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;26a0   ; -> nucleo copia_hmmm
	jp 00c66h		;26a3   ; -> nucleo subestado_siguiente
L_26A6:
	ld hl,04633h		;26a6   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;26a9   ; -> nucleo texto_cambia
	jp 00c66h		;26ac   ; -> nucleo subestado_siguiente
L_26AF:
	ld a,(0ca10h)		;26af   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;26b2   ; el texto aun se escribe?
	ret nz			;26b3   ; si: nada este cuadro
	call L_35A2		;26b4
	jp 00c5bh		;26b7   ; -> nucleo estado_siguiente
L_26BA:
	ld a,(0c801h)		;26ba   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;26bd   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_26C0: Tabla de saltos (4 destinos de codigo), tras el call de
;   0x26BD
;   0x26c0..0x26c8  (8 bytes)
DATA_saltos_26C0:
	defw 026c8h,026d1h,026dah,026ebh	; 26c0  -> L_26C8 L_26D1 L_26DA L_26EB

; ======================================================================
; CODIGO 0x26c8..0x26ff  (55 bytes)
; ======================================================================


L_26C8:
	call L_6633		;26c8
	call L_3069		;26cb
	jp 00c66h		;26ce   ; -> nucleo subestado_siguiente
L_26D1:
	ld hl,046c3h		;26d1   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;26d4   ; -> nucleo texto_cambia
	jp 00c66h		;26d7   ; -> nucleo subestado_siguiente
L_26DA:
	ld a,(0ca10h)		;26da   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;26dd   ; el texto aun se escribe?
	ret nz			;26de   ; si: nada este cuadro
	call L_2FE3		;26df
	ld hl,046f0h		;26e2   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;26e5   ; -> nucleo texto_cambia
	jp 00c66h		;26e8   ; -> nucleo subestado_siguiente
L_26EB:
	call L_2FED		;26eb
	ld a,(0ca10h)		;26ee   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;26f1   ; el texto aun se escribe?
	ret nz			;26f2   ; si: nada este cuadro
	call L_3051		;26f3
	jp 00c5bh		;26f6   ; -> nucleo estado_siguiente
L_26F9:
	ld a,(0c801h)		;26f9   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;26fc   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_26FF: Tabla de saltos (4 destinos de codigo), tras el call de
;   0x26FC
;   0x26ff..0x2707  (8 bytes)
DATA_saltos_26FF:
	defw 02707h,0270dh,02716h,02724h	; 26ff  -> L_2707 L_270D L_2716 L_2724

; ======================================================================
; CODIGO 0x2707..0x2735  (46 bytes)
; ======================================================================


L_2707:
	call L_34FF		;2707
	jp 00c66h		;270a   ; -> nucleo subestado_siguiente
L_270D:
	ld hl,047a3h		;270d   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2710   ; -> nucleo texto_cambia
	jp 00c66h		;2713   ; -> nucleo subestado_siguiente
L_2716:
	ld a,(0ca10h)		;2716   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2719   ; el texto aun se escribe?
	ret nz			;271a   ; si: nada este cuadro
	ld hl,0486ch		;271b   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;271e   ; -> nucleo texto_cambia
	jp 00c66h		;2721   ; -> nucleo subestado_siguiente
L_2724:
	ld a,(0ca10h)		;2724   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2727   ; el texto aun se escribe?
	ret nz			;2728   ; si: nada este cuadro
	call L_35CF		;2729
	jp 00c5bh		;272c   ; -> nucleo estado_siguiente
L_272F:
	ld a,(0c801h)		;272f   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;2732   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_2735: Tabla de saltos (3 destinos de codigo), tras el call de
;   0x2732
;   0x2735..0x273b  (6 bytes)
DATA_saltos_2735:
	defw 0273bh,02741h,0274ah	; 2735  -> L_273B L_2741 L_274A

; ======================================================================
; CODIGO 0x273b..0x275b  (32 bytes)
; ======================================================================


L_273B:
	call L_347F		;273b
	jp 00c66h		;273e   ; -> nucleo subestado_siguiente
L_2741:
	ld hl,049cfh		;2741   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2744   ; -> nucleo texto_cambia
	jp 00c66h		;2747   ; -> nucleo subestado_siguiente
L_274A:
	ld a,(0ca10h)		;274a   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;274d   ; el texto aun se escribe?
	ret nz			;274e   ; si: nada este cuadro
	call L_357D		;274f
	jp 00c5bh		;2752   ; -> nucleo estado_siguiente
L_2755:
	ld a,(0c801h)		;2755   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;2758   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_275B: Tabla de saltos (6 destinos de codigo), tras el call de
;   0x2758
;   0x275b..0x2767  (12 bytes)
DATA_saltos_275B:
	defw 02767h,0276dh,02776h,02784h,02792h,027a0h	; 275b

; ======================================================================
; CODIGO 0x2767..0x27b1  (74 bytes)
; ======================================================================


L_2767:
	call L_351F		;2767
	jp 00c66h		;276a   ; -> nucleo subestado_siguiente
L_276D:
	ld hl,04ac5h		;276d   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2770   ; -> nucleo texto_cambia
	jp 00c66h		;2773   ; -> nucleo subestado_siguiente
L_2776:
	ld a,(0ca10h)		;2776   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2779   ; el texto aun se escribe?
	ret nz			;277a   ; si: nada este cuadro
	ld hl,04bb2h		;277b   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;277e   ; -> nucleo texto_cambia
	jp 00c66h		;2781   ; -> nucleo subestado_siguiente
L_2784:
	ld a,(0ca10h)		;2784   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2787   ; el texto aun se escribe?
	ret nz			;2788   ; si: nada este cuadro
	ld hl,04bcdh		;2789   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;278c   ; -> nucleo texto_cambia
	jp 00c66h		;278f   ; -> nucleo subestado_siguiente
L_2792:
	ld a,(0ca10h)		;2792   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2795   ; el texto aun se escribe?
	ret nz			;2796   ; si: nada este cuadro
	ld hl,04cc0h		;2797   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;279a   ; -> nucleo texto_cambia
	jp 00c66h		;279d   ; -> nucleo subestado_siguiente
L_27A0:
	ld a,(0ca10h)		;27a0   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;27a3   ; el texto aun se escribe?
	ret nz			;27a4   ; si: nada este cuadro
	call L_35DE		;27a5
	jp 00c5bh		;27a8   ; -> nucleo estado_siguiente
L_27AB:
	ld a,(0c801h)		;27ab   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;27ae   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_27B1: Tabla de saltos (4 destinos de codigo), tras el call de
;   0x27AE
;   0x27b1..0x27b9  (8 bytes)
DATA_saltos_27B1:
	defw 027b9h,027bfh,027c5h,027ceh	; 27b1  -> L_27B9 L_27BF L_27C5 L_27CE

; ======================================================================
; CODIGO 0x27b9..0x27e2  (41 bytes)
; ======================================================================


L_27B9:
	call L_2F59		;27b9
	jp 00c66h		;27bc   ; -> nucleo subestado_siguiente
L_27BF:
	call capas_prepara_titulo		;27bf
	jp 00c66h		;27c2   ; -> nucleo subestado_siguiente
L_27C5:
	ld hl,04ce6h		;27c5   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;27c8   ; -> nucleo texto_cambia
	jp 00c66h		;27cb   ; -> nucleo subestado_siguiente
L_27CE:
	call L_2DF4		;27ce
	ld a,(0ca10h)		;27d1   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;27d4   ; el texto aun se escribe?
	ret nz			;27d5   ; si: nada este cuadro
	call L_2E1B		;27d6
	jp 00c5bh		;27d9   ; -> nucleo estado_siguiente
L_27DC:
	ld a,(0c801h)		;27dc   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;27df   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_27E2: Tabla de saltos (3 destinos de codigo), tras el call de
;   0x27DF
;   0x27e2..0x27e8  (6 bytes)
DATA_saltos_27E2:
	defw 027e8h,027eeh,027f7h	; 27e2  -> L_27E8 L_27EE L_27F7

; ======================================================================
; CODIGO 0x27e8..0x2808  (32 bytes)
; ======================================================================


L_27E8:
	call L_347F		;27e8
	jp 00c66h		;27eb   ; -> nucleo subestado_siguiente
L_27EE:
	ld hl,04e21h		;27ee   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;27f1   ; -> nucleo texto_cambia
	jp 00c66h		;27f4   ; -> nucleo subestado_siguiente
L_27F7:
	ld a,(0ca10h)		;27f7   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;27fa   ; el texto aun se escribe?
	ret nz			;27fb   ; si: nada este cuadro
	call L_357D		;27fc
	jp 00c5bh		;27ff   ; -> nucleo estado_siguiente
L_2802:
	ld a,(0c801h)		;2802   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;2805   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_2808: Tabla de saltos (7 destinos de codigo), tras el call de
;   0x2805
;   0x2808..0x2816  (14 bytes)
DATA_saltos_2808:
	defw 02816h,0283ch,0284dh,0286fh,02880h,0288eh,0289ch	; 2808

; ======================================================================
; CODIGO 0x2816..0x28ad  (151 bytes)
; ======================================================================


L_2816:
	call L_68B9		;2816
	call L_353F		;2819
	call L_3576		;281c
	ld ix,05810h		;281f   ; IX = punto de la fuente (abre_ventana)
	ld hl,0b820h		;2823   ; HL = punto del destino (abre_ventana)
	ld de,04020h		;2826   ; DE = tamano al acabar (abre_ventana)
	ld (0c975h),de		;2829   ; 0xC975 retrato3_xy = DE (la esquina del retrato 3)
	ld bc,04828h		;282d   ; BC = tamano al empezar (abre_ventana)
	ld iy,00100h		;2830   ; IY = espera entre pasos y paginas (abre_ventana)
	ld a,000h		;2834   ; A = modo (0 crece, 1 mengua, 2 baja) (abre_ventana)
	call 01bdbh		;2836   ; -> nucleo abre_ventana
	jp 00c66h		;2839   ; -> nucleo subestado_siguiente
L_283C:
	call 01bfdh		;283c   ; -> nucleo ventana_paso
	ld a,(0c971h)		;283f   ; A = 0xC971 vent_marcha (efecto de ventana: 0 parado, 1 en marcha, 2 ultimo paso)
	or a			;2842
	ret nz			;2843
	ld hl,04ff1h		;2844   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2847   ; -> nucleo texto_cambia
	jp 00c66h		;284a   ; -> nucleo subestado_siguiente
L_284D:
	ld a,(0ca10h)		;284d   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2850   ; el texto aun se escribe?
	ret nz			;2851   ; si: nada este cuadro
	ld ix,01010h		;2852   ; IX = punto de la fuente (abre_ventana)
	ld hl,00020h		;2856   ; HL = punto del destino (abre_ventana)
	ld de,08820h		;2859   ; DE = tamano al acabar (abre_ventana)
	ld (0c973h),de		;285c   ; 0xC973 retrato2_xy = DE (la esquina del retrato 2)
	ld bc,03850h		;2860   ; BC = tamano al empezar (abre_ventana)
	ld iy,00100h		;2863   ; IY = espera entre pasos y paginas (abre_ventana)
	ld a,001h		;2867   ; A = modo (0 crece, 1 mengua, 2 baja) (abre_ventana)
	call 01bdbh		;2869   ; -> nucleo abre_ventana
	jp 00c66h		;286c   ; -> nucleo subestado_siguiente
L_286F:
	call 01bfdh		;286f   ; -> nucleo ventana_paso
	ld a,(0c971h)		;2872   ; A = 0xC971 vent_marcha (efecto de ventana: 0 parado, 1 en marcha, 2 ultimo paso)
	or a			;2875
	ret nz			;2876
	ld hl,05035h		;2877   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;287a   ; -> nucleo texto_cambia
	jp 00c66h		;287d   ; -> nucleo subestado_siguiente
L_2880:
	ld a,(0ca10h)		;2880   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2883   ; el texto aun se escribe?
	ret nz			;2884   ; si: nada este cuadro
	ld hl,05144h		;2885   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2888   ; -> nucleo texto_cambia
	jp 00c66h		;288b   ; -> nucleo subestado_siguiente
L_288E:
	ld a,(0ca10h)		;288e   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2891   ; el texto aun se escribe?
	ret nz			;2892   ; si: nada este cuadro
	ld hl,0517dh		;2893   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2896   ; -> nucleo texto_cambia
	jp 00c66h		;2899   ; -> nucleo subestado_siguiente
L_289C:
	ld a,(0ca10h)		;289c   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;289f   ; el texto aun se escribe?
	ret nz			;28a0   ; si: nada este cuadro
	call L_35A2		;28a1
	jp 00c5bh		;28a4   ; -> nucleo estado_siguiente
L_28A7:
	ld a,(0c801h)		;28a7   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;28aa   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_28AD: Tabla de saltos (4 destinos de codigo), tras el call de
;   0x28AA
;   0x28ad..0x28b5  (8 bytes)
DATA_saltos_28AD:
	defw 028b5h,028c1h,028d2h,028e3h	; 28ad  -> L_28B5 L_28C1 L_28D2 L_28E3

; ======================================================================
; CODIGO 0x28b5..0x28f7  (66 bytes)
; ======================================================================


L_28B5:
	call L_33B2		;28b5
	ld hl,05241h		;28b8   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;28bb   ; -> nucleo texto_cambia
	jp 00c66h		;28be   ; -> nucleo subestado_siguiente
L_28C1:
	call anima_texto_a		;28c1
	ld a,(0ca10h)		;28c4   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;28c7   ; el texto aun se escribe?
	ret nz			;28c8   ; si: nada este cuadro
	ld hl,05278h		;28c9   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;28cc   ; -> nucleo texto_cambia
	jp 00c66h		;28cf   ; -> nucleo subestado_siguiente
L_28D2:
	call anima_texto_a		;28d2
	ld a,(0ca10h)		;28d5   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;28d8   ; el texto aun se escribe?
	ret nz			;28d9   ; si: nada este cuadro
	ld hl,052a6h		;28da   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;28dd   ; -> nucleo texto_cambia
	jp 00c66h		;28e0   ; -> nucleo subestado_siguiente
L_28E3:
	call anima_texto_a		;28e3
	ld a,(0ca10h)		;28e6   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;28e9   ; el texto aun se escribe?
	ret nz			;28ea   ; si: nada este cuadro
	call L_358C		;28eb
	jp 00c5bh		;28ee   ; -> nucleo estado_siguiente
L_28F1:
	ld a,(0c801h)		;28f1   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;28f4   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_28F7: Tabla de saltos (20 destinos de codigo), tras el call de
;   0x28F4
;   0x28f7..0x291f  (40 bytes)
DATA_saltos_28F7:
	defw 0291fh,0293ah,02943h,02965h,02976h,02998h,029a9h,029b7h	; 28f7
	defw 029c5h,029d3h,029e1h,029efh,029fdh,02a0bh,02a19h,02a27h	; 2907
	defw 02a35h,02a43h,02a51h,02a5fh	; 2917  -> L_2A35 L_2A43 L_2A51 L_2A5F

; ======================================================================
; CODIGO 0x291f..0x2a70  (337 bytes)
; ======================================================================


L_291F:
	call L_353F		;291f
	call L_3576		;2922
	ld hl,01010h		;2925   ; HL = desde (x, y) (copia_hmmm)
	ld de,08820h		;2928   ; DE = a (x, y) (copia_hmmm)
	ld (0c973h),de		;292b   ; 0xC973 retrato2_xy = DE (la esquina del retrato 2)
	ld bc,03850h		;292f   ; BC = ancho x alto (copia_hmmm)
	ld a,001h		;2932   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;2934   ; -> nucleo copia_hmmm
	jp 00c66h		;2937   ; -> nucleo subestado_siguiente
L_293A:
	ld hl,0541ah		;293a   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;293d   ; -> nucleo texto_cambia
	jp 00c66h		;2940   ; -> nucleo subestado_siguiente
L_2943:
	ld a,(0ca10h)		;2943   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2946   ; el texto aun se escribe?
	ret nz			;2947   ; si: nada este cuadro
	ld ix,05848h		;2948   ; IX = punto de la fuente (abre_ventana)
	ld hl,0b848h		;294c   ; HL = punto del destino (abre_ventana)
	ld de,04048h		;294f   ; DE = tamano al acabar (abre_ventana)
	ld (0c977h),de		;2952   ; 0xC977 retrato4_xy = DE (la esquina del retrato 4)
	ld bc,04828h		;2956   ; BC = tamano al empezar (abre_ventana)
	ld iy,00100h		;2959   ; IY = espera entre pasos y paginas (abre_ventana)
	ld a,000h		;295d   ; A = modo (0 crece, 1 mengua, 2 baja) (abre_ventana)
	call 01bdbh		;295f   ; -> nucleo abre_ventana
	jp 00c66h		;2962   ; -> nucleo subestado_siguiente
L_2965:
	call 01bfdh		;2965   ; -> nucleo ventana_paso
	ld a,(0c971h)		;2968   ; A = 0xC971 vent_marcha (efecto de ventana: 0 parado, 1 en marcha, 2 ultimo paso)
	or a			;296b
	ret nz			;296c
	ld hl,0548fh		;296d   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2970   ; -> nucleo texto_cambia
	jp 00c66h		;2973   ; -> nucleo subestado_siguiente
L_2976:
	ld a,(0ca10h)		;2976   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2979   ; el texto aun se escribe?
	ret nz			;297a   ; si: nada este cuadro
	ld ix,05810h		;297b   ; IX = punto de la fuente (abre_ventana)
	ld hl,0b820h		;297f   ; HL = punto del destino (abre_ventana)
	ld de,04020h		;2982   ; DE = tamano al acabar (abre_ventana)
	ld (0c975h),de		;2985   ; 0xC975 retrato3_xy = DE (la esquina del retrato 3)
	ld bc,04828h		;2989   ; BC = tamano al empezar (abre_ventana)
	ld iy,00100h		;298c   ; IY = espera entre pasos y paginas (abre_ventana)
	ld a,000h		;2990   ; A = modo (0 crece, 1 mengua, 2 baja) (abre_ventana)
	call 01bdbh		;2992   ; -> nucleo abre_ventana
	jp 00c66h		;2995   ; -> nucleo subestado_siguiente
L_2998:
	call 01bfdh		;2998   ; -> nucleo ventana_paso
	ld a,(0c971h)		;299b   ; A = 0xC971 vent_marcha (efecto de ventana: 0 parado, 1 en marcha, 2 ultimo paso)
	or a			;299e
	ret nz			;299f
	ld hl,054c9h		;29a0   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;29a3   ; -> nucleo texto_cambia
	jp 00c66h		;29a6   ; -> nucleo subestado_siguiente
L_29A9:
	ld a,(0ca10h)		;29a9   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;29ac   ; el texto aun se escribe?
	ret nz			;29ad   ; si: nada este cuadro
	ld hl,054ebh		;29ae   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;29b1   ; -> nucleo texto_cambia
	jp 00c66h		;29b4   ; -> nucleo subestado_siguiente
L_29B7:
	ld a,(0ca10h)		;29b7   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;29ba   ; el texto aun se escribe?
	ret nz			;29bb   ; si: nada este cuadro
	ld hl,05515h		;29bc   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;29bf   ; -> nucleo texto_cambia
	jp 00c66h		;29c2   ; -> nucleo subestado_siguiente
L_29C5:
	ld a,(0ca10h)		;29c5   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;29c8   ; el texto aun se escribe?
	ret nz			;29c9   ; si: nada este cuadro
	ld hl,0553eh		;29ca   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;29cd   ; -> nucleo texto_cambia
	jp 00c66h		;29d0   ; -> nucleo subestado_siguiente
L_29D3:
	ld a,(0ca10h)		;29d3   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;29d6   ; el texto aun se escribe?
	ret nz			;29d7   ; si: nada este cuadro
	ld hl,0557dh		;29d8   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;29db   ; -> nucleo texto_cambia
	jp 00c66h		;29de   ; -> nucleo subestado_siguiente
L_29E1:
	ld a,(0ca10h)		;29e1   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;29e4   ; el texto aun se escribe?
	ret nz			;29e5   ; si: nada este cuadro
	ld hl,055cah		;29e6   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;29e9   ; -> nucleo texto_cambia
	jp 00c66h		;29ec   ; -> nucleo subestado_siguiente
L_29EF:
	ld a,(0ca10h)		;29ef   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;29f2   ; el texto aun se escribe?
	ret nz			;29f3   ; si: nada este cuadro
	ld hl,055e7h		;29f4   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;29f7   ; -> nucleo texto_cambia
	jp 00c66h		;29fa   ; -> nucleo subestado_siguiente
L_29FD:
	ld a,(0ca10h)		;29fd   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2a00   ; el texto aun se escribe?
	ret nz			;2a01   ; si: nada este cuadro
	ld hl,05601h		;2a02   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2a05   ; -> nucleo texto_cambia
	jp 00c66h		;2a08   ; -> nucleo subestado_siguiente
L_2A0B:
	ld a,(0ca10h)		;2a0b   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2a0e   ; el texto aun se escribe?
	ret nz			;2a0f   ; si: nada este cuadro
	ld hl,0562fh		;2a10   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2a13   ; -> nucleo texto_cambia
	jp 00c66h		;2a16   ; -> nucleo subestado_siguiente
L_2A19:
	ld a,(0ca10h)		;2a19   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2a1c   ; el texto aun se escribe?
	ret nz			;2a1d   ; si: nada este cuadro
	ld hl,05653h		;2a1e   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2a21   ; -> nucleo texto_cambia
	jp 00c66h		;2a24   ; -> nucleo subestado_siguiente
L_2A27:
	ld a,(0ca10h)		;2a27   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2a2a   ; el texto aun se escribe?
	ret nz			;2a2b   ; si: nada este cuadro
	ld hl,05674h		;2a2c   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2a2f   ; -> nucleo texto_cambia
	jp 00c66h		;2a32   ; -> nucleo subestado_siguiente
L_2A35:
	ld a,(0ca10h)		;2a35   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2a38   ; el texto aun se escribe?
	ret nz			;2a39   ; si: nada este cuadro
	ld hl,056b2h		;2a3a   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2a3d   ; -> nucleo texto_cambia
	jp 00c66h		;2a40   ; -> nucleo subestado_siguiente
L_2A43:
	ld a,(0ca10h)		;2a43   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2a46   ; el texto aun se escribe?
	ret nz			;2a47   ; si: nada este cuadro
	ld hl,056d2h		;2a48   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2a4b   ; -> nucleo texto_cambia
	jp 00c66h		;2a4e   ; -> nucleo subestado_siguiente
L_2A51:
	ld a,(0ca10h)		;2a51   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2a54   ; el texto aun se escribe?
	ret nz			;2a55   ; si: nada este cuadro
	ld hl,056fbh		;2a56   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2a59   ; -> nucleo texto_cambia
	jp 00c66h		;2a5c   ; -> nucleo subestado_siguiente
L_2A5F:
	ld a,(0ca10h)		;2a5f   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2a62   ; el texto aun se escribe?
	ret nz			;2a63   ; si: nada este cuadro
	call L_3472		;2a64
	jp 00c5bh		;2a67   ; -> nucleo estado_siguiente
L_2A6A:
	ld a,(0c801h)		;2a6a   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;2a6d   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_2A70: Tabla de saltos (11 destinos de codigo), tras el call de
;   0x2A6D
;   0x2a70..0x2a86  (22 bytes)
DATA_saltos_2A70:
	defw 02a86h,02a91h,02aa2h,02ab3h,02abeh,02acfh,02ae0h,02af1h	; 2a70
	defw 02b02h,02b13h,02b24h	; 2a80  -> L_2B02 L_2B13 L_2B24

; ======================================================================
; CODIGO 0x2a86..0x2b38  (178 bytes)
; ======================================================================


L_2A86:
	call zoom_empieza		;2a86
	ld a,078h		;2a89
	ld (0c807h),a		;2a8b   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;2a8e   ; -> nucleo subestado_siguiente
sub_anima_titulo:		; Animacion hasta que acabe la espera; luego borra
	call L_361D		;2a91
	ld hl,0c807h		;2a94   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;2a97   ; un cuadro menos de espera
	ret nz			;2a98   ; aun no
	ld hl,05724h		;2a99   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2a9c   ; -> nucleo texto_cambia
	jp 00c66h		;2a9f   ; -> nucleo subestado_siguiente
L_2AA2:
	call L_361D		;2aa2
	ld a,(0ca10h)		;2aa5   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2aa8   ; el texto aun se escribe?
	ret nz			;2aa9   ; si: nada este cuadro
	ld hl,0574fh		;2aaa   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2aad   ; -> nucleo texto_cambia
	jp 00c66h		;2ab0   ; -> nucleo subestado_siguiente
L_2AB3:
	call L_361D		;2ab3
	ld a,(0ca10h)		;2ab6   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2ab9   ; el texto aun se escribe?
	ret nz			;2aba   ; si: nada este cuadro
	jp 00c66h		;2abb   ; -> nucleo subestado_siguiente
L_2ABE:
	call zoom_cuadro		;2abe
	ld a,(0c948h)		;2ac1
	or a			;2ac4
	ret nz			;2ac5
	ld hl,05776h		;2ac6   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2ac9   ; -> nucleo texto_cambia
	jp 00c66h		;2acc   ; -> nucleo subestado_siguiente
L_2ACF:
	call L_361D		;2acf
	ld a,(0ca10h)		;2ad2   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2ad5   ; el texto aun se escribe?
	ret nz			;2ad6   ; si: nada este cuadro
	ld hl,05790h		;2ad7   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2ada   ; -> nucleo texto_cambia
	jp 00c66h		;2add   ; -> nucleo subestado_siguiente
L_2AE0:
	call L_361D		;2ae0
	ld a,(0ca10h)		;2ae3   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2ae6   ; el texto aun se escribe?
	ret nz			;2ae7   ; si: nada este cuadro
	ld hl,057b8h		;2ae8   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2aeb   ; -> nucleo texto_cambia
	jp 00c66h		;2aee   ; -> nucleo subestado_siguiente
L_2AF1:
	call L_361D		;2af1
	ld a,(0ca10h)		;2af4   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2af7   ; el texto aun se escribe?
	ret nz			;2af8   ; si: nada este cuadro
	ld hl,057deh		;2af9   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2afc   ; -> nucleo texto_cambia
	jp 00c66h		;2aff   ; -> nucleo subestado_siguiente
L_2B02:
	call L_361D		;2b02
	ld a,(0ca10h)		;2b05   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2b08   ; el texto aun se escribe?
	ret nz			;2b09   ; si: nada este cuadro
	ld hl,05824h		;2b0a   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2b0d   ; -> nucleo texto_cambia
	jp 00c66h		;2b10   ; -> nucleo subestado_siguiente
L_2B13:
	call L_361D		;2b13
	ld a,(0ca10h)		;2b16   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2b19   ; el texto aun se escribe?
	ret nz			;2b1a   ; si: nada este cuadro
	ld hl,0584ah		;2b1b   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2b1e   ; -> nucleo texto_cambia
	jp 00c66h		;2b21   ; -> nucleo subestado_siguiente
L_2B24:
	call L_361D		;2b24
	ld a,(0ca10h)		;2b27   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2b2a   ; el texto aun se escribe?
	ret nz			;2b2b   ; si: nada este cuadro
	call L_35ED		;2b2c
	jp 00c5bh		;2b2f   ; -> nucleo estado_siguiente
L_2B32:
	ld a,(0c801h)		;2b32   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;2b35   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_2B38: Tabla de saltos (5 destinos de codigo), tras el call de
;   0x2B35
;   0x2b38..0x2b42  (10 bytes)
DATA_saltos_2B38:
	defw 02b42h,02b48h,02b51h,02b5fh,02b6dh	; 2b38

; ======================================================================
; CODIGO 0x2b42..0x2b7e  (60 bytes)
; ======================================================================


L_2B42:
	call L_347F		;2b42
	jp 00c66h		;2b45   ; -> nucleo subestado_siguiente
L_2B48:
	ld hl,0586bh		;2b48   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2b4b   ; -> nucleo texto_cambia
	jp 00c66h		;2b4e   ; -> nucleo subestado_siguiente
sub_fin_texto_titulo:		; Cuando acaba el texto: sonido 0xF5 y 120 cuadros de espera
	ld a,(0ca10h)		;2b51   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2b54   ; el texto aun se escribe?
	ret nz			;2b55   ; si: nada este cuadro
	ld hl,05906h		;2b56   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2b59   ; -> nucleo texto_cambia
	jp 00c66h		;2b5c   ; -> nucleo subestado_siguiente
sub5_3_titulo:		; Espera a que acabe el texto
	ld a,(0ca10h)		;2b5f   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2b62   ; el texto aun se escribe?
	ret nz			;2b63   ; si: nada este cuadro
	ld hl,0591eh		;2b64   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2b67   ; -> nucleo texto_cambia
	jp 00c66h		;2b6a   ; -> nucleo subestado_siguiente
L_2B6D:
	ld a,(0ca10h)		;2b6d   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2b70   ; el texto aun se escribe?
	ret nz			;2b71   ; si: nada este cuadro
	call L_357D		;2b72
	jp 00c5bh		;2b75   ; -> nucleo estado_siguiente
estado_6_titulo:		; Salta por la tabla de 0x32F4 segun el subestado
	ld a,(0c801h)		;2b78   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;2b7b   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_2B7E: Tabla de saltos (8 destinos de codigo), tras el call de
;   0x2B7B
;   0x2b7e..0x2b8e  (16 bytes)
DATA_saltos_2B7E:
	defw 02b8eh,02bb1h,02bc2h,02be4h,02bf5h,02c17h,02c28h,02c36h	; 2b7e

; ======================================================================
; CODIGO 0x2b8e..0x2c47  (185 bytes)
; ======================================================================


sub6_0_titulo:		; Prepara (0x3B7E) y el texto de 0x5858
	call L_353F		;2b8e
	call L_3576		;2b91
	ld ix,05848h		;2b94   ; IX = punto de la fuente (abre_ventana)
	ld hl,0b848h		;2b98   ; HL = punto del destino (abre_ventana)
	ld de,04048h		;2b9b   ; DE = tamano al acabar (abre_ventana)
	ld (0c977h),de		;2b9e   ; 0xC977 retrato4_xy = DE (la esquina del retrato 4)
	ld bc,04828h		;2ba2   ; BC = tamano al empezar (abre_ventana)
	ld iy,00100h		;2ba5   ; IY = espera entre pasos y paginas (abre_ventana)
	ld a,000h		;2ba9   ; A = modo (0 crece, 1 mengua, 2 baja) (abre_ventana)
	call 01bdbh		;2bab   ; -> nucleo abre_ventana
	jp 00c66h		;2bae   ; -> nucleo subestado_siguiente
L_2BB1:
	call 01bfdh		;2bb1   ; -> nucleo ventana_paso
	ld a,(0c971h)		;2bb4   ; A = 0xC971 vent_marcha (efecto de ventana: 0 parado, 1 en marcha, 2 ultimo paso)
	or a			;2bb7
	ret nz			;2bb8
	ld hl,05ad0h		;2bb9   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2bbc   ; -> nucleo texto_cambia
	jp 00c66h		;2bbf   ; -> nucleo subestado_siguiente
L_2BC2:
	ld a,(0ca10h)		;2bc2   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2bc5   ; el texto aun se escribe?
	ret nz			;2bc6   ; si: nada este cuadro
	ld ix,01010h		;2bc7   ; IX = punto de la fuente (abre_ventana)
	ld hl,00020h		;2bcb   ; HL = punto del destino (abre_ventana)
	ld de,08820h		;2bce   ; DE = tamano al acabar (abre_ventana)
	ld (0c973h),de		;2bd1   ; 0xC973 retrato2_xy = DE (la esquina del retrato 2)
	ld bc,03850h		;2bd5   ; BC = tamano al empezar (abre_ventana)
	ld iy,00100h		;2bd8   ; IY = espera entre pasos y paginas (abre_ventana)
	ld a,001h		;2bdc   ; A = modo (0 crece, 1 mengua, 2 baja) (abre_ventana)
	call 01bdbh		;2bde   ; -> nucleo abre_ventana
	jp 00c66h		;2be1   ; -> nucleo subestado_siguiente
L_2BE4:
	call 01bfdh		;2be4   ; -> nucleo ventana_paso
	ld a,(0c971h)		;2be7   ; A = 0xC971 vent_marcha (efecto de ventana: 0 parado, 1 en marcha, 2 ultimo paso)
	or a			;2bea
	ret nz			;2beb
	ld hl,05b0bh		;2bec   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2bef   ; -> nucleo texto_cambia
	jp 00c66h		;2bf2   ; -> nucleo subestado_siguiente
L_2BF5:
	ld a,(0ca10h)		;2bf5   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2bf8   ; el texto aun se escribe?
	ret nz			;2bf9   ; si: nada este cuadro
	ld ix,05810h		;2bfa   ; IX = punto de la fuente (abre_ventana)
	ld hl,0b820h		;2bfe   ; HL = punto del destino (abre_ventana)
	ld de,04020h		;2c01   ; DE = tamano al acabar (abre_ventana)
	ld (0c975h),de		;2c04   ; 0xC975 retrato3_xy = DE (la esquina del retrato 3)
	ld bc,04828h		;2c08   ; BC = tamano al empezar (abre_ventana)
	ld iy,00100h		;2c0b   ; IY = espera entre pasos y paginas (abre_ventana)
	ld a,000h		;2c0f   ; A = modo (0 crece, 1 mengua, 2 baja) (abre_ventana)
	call 01bdbh		;2c11   ; -> nucleo abre_ventana
	jp 00c66h		;2c14   ; -> nucleo subestado_siguiente
L_2C17:
	call 01bfdh		;2c17   ; -> nucleo ventana_paso
	ld a,(0c971h)		;2c1a   ; A = 0xC971 vent_marcha (efecto de ventana: 0 parado, 1 en marcha, 2 ultimo paso)
	or a			;2c1d
	ret nz			;2c1e
	ld hl,05b54h		;2c1f   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2c22   ; -> nucleo texto_cambia
	jp 00c66h		;2c25   ; -> nucleo subestado_siguiente
L_2C28:
	ld a,(0ca10h)		;2c28   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2c2b   ; el texto aun se escribe?
	ret nz			;2c2c   ; si: nada este cuadro
	ld hl,05bf6h		;2c2d   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2c30   ; -> nucleo texto_cambia
	jp 00c66h		;2c33   ; -> nucleo subestado_siguiente
L_2C36:
	ld a,(0ca10h)		;2c36   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2c39   ; el texto aun se escribe?
	ret nz			;2c3a   ; si: nada este cuadro
	call L_35A2		;2c3b
	jp 00c5bh		;2c3e   ; -> nucleo estado_siguiente
L_2C41:
	ld a,(0c801h)		;2c41   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;2c44   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_2C47: Tabla de saltos (11 destinos de codigo), tras el call de
;   0x2C44
;   0x2c47..0x2c5d  (22 bytes)
DATA_saltos_2C47:
	defw 02c5dh,02c63h,02c6ch,02c7ah,02c88h,02cb1h,02ccch,02ce7h	; 2c47
	defw 02cf5h,02d03h,02d11h	; 2c57  -> L_2CF5 L_2D03 L_2D11

; ======================================================================
; CODIGO 0x2c5d..0x2d22  (197 bytes)
; ======================================================================


L_2C5D:
	call L_347F		;2c5d
	jp 00c66h		;2c60   ; -> nucleo subestado_siguiente
L_2C63:
	ld hl,05d50h		;2c63   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2c66   ; -> nucleo texto_cambia
	jp 00c66h		;2c69   ; -> nucleo subestado_siguiente
L_2C6C:
	ld a,(0ca10h)		;2c6c   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2c6f   ; el texto aun se escribe?
	ret nz			;2c70   ; si: nada este cuadro
	ld hl,05d7eh		;2c71   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2c74   ; -> nucleo texto_cambia
	jp 00c66h		;2c77   ; -> nucleo subestado_siguiente
L_2C7A:
	ld a,(0ca10h)		;2c7a   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2c7d   ; el texto aun se escribe?
	ret nz			;2c7e   ; si: nada este cuadro
	ld hl,05d99h		;2c7f   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2c82   ; -> nucleo texto_cambia
	jp 00c66h		;2c85   ; -> nucleo subestado_siguiente
L_2C88:
	ld a,(0ca10h)		;2c88   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2c8b   ; el texto aun se escribe?
	ret nz			;2c8c   ; si: nada este cuadro
	ld hl,0e0d0h		;2c8d   ; HL = desde (x, y) (copia_hmmm)
	ld de,07850h		;2c90   ; DE = a (x, y) (copia_hmmm)
	ld bc,01010h		;2c93   ; BC = ancho x alto (copia_hmmm)
	ld a,002h		;2c96   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;2c98   ; -> nucleo copia_hmmm
	ld hl,0a0d0h		;2c9b   ; HL = desde (x, y) (copia_hmmm)
	ld de,06040h		;2c9e   ; DE = a (x, y) (copia_hmmm)
	ld bc,04010h		;2ca1   ; BC = ancho x alto (copia_hmmm)
	ld a,002h		;2ca4   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;2ca6   ; -> nucleo copia_hmmm
	ld a,03ch		;2ca9   ; 60 cuadros
	ld (0c807h),a		;2cab   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;2cae   ; -> nucleo subestado_siguiente
sub10_4_titulo:		; Al acabar la espera, el sonido 0xF5 y 110 cuadros
	ld hl,0c807h		;2cb1   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;2cb4   ; un cuadro menos de espera
	ret nz			;2cb5   ; aun no
	ld hl,0a0e0h		;2cb6   ; HL = desde (x, y) (copia_hmmm)
	ld de,06040h		;2cb9   ; DE = a (x, y) (copia_hmmm)
	ld bc,04010h		;2cbc   ; BC = ancho x alto (copia_hmmm)
	ld a,002h		;2cbf   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;2cc1   ; -> nucleo copia_hmmm
	ld a,03ch		;2cc4
	ld (0c807h),a		;2cc6   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;2cc9   ; -> nucleo subestado_siguiente
sub10_5_titulo:		; Fundido a negro (8 cuadros por paso), 50 cuadros, sonido 1 y 40 cuadros
	ld hl,0c807h		;2ccc   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;2ccf   ; un cuadro menos de espera
	ret nz			;2cd0   ; aun no
	ld hl,000f0h		;2cd1   ; HL = desde (x, y) (copia_hmmm)
	ld de,06040h		;2cd4   ; DE = a (x, y) (copia_hmmm)
	ld bc,04010h		;2cd7   ; BC = ancho x alto (copia_hmmm)
	ld a,002h		;2cda   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;2cdc   ; -> nucleo copia_hmmm
	ld a,03ch		;2cdf
	ld (0c807h),a		;2ce1   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;2ce4   ; -> nucleo subestado_siguiente
sub10_6_titulo:		; Al acabar la espera, 0xC817 = 1: fin de la presentacion
	ld hl,0c807h		;2ce7   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;2cea   ; un cuadro menos de espera
	ret nz			;2ceb   ; aun no
	ld hl,05f18h		;2cec   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2cef   ; -> nucleo texto_cambia
	jp 00c66h		;2cf2   ; -> nucleo subestado_siguiente | al subestado 1
L_2CF5:
	ld a,(0ca10h)		;2cf5   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2cf8   ; el texto aun se escribe?
	ret nz			;2cf9   ; si: nada este cuadro
	ld hl,05f3ah		;2cfa   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2cfd   ; -> nucleo texto_cambia
	jp 00c66h		;2d00   ; -> nucleo subestado_siguiente
L_2D03:
	ld a,(0ca10h)		;2d03   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2d06   ; el texto aun se escribe?
	ret nz			;2d07   ; si: nada este cuadro
	ld hl,05f64h		;2d08   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2d0b   ; -> nucleo texto_cambia
	jp 00c66h		;2d0e   ; -> nucleo subestado_siguiente
L_2D11:
	ld a,(0ca10h)		;2d11   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2d14   ; el texto aun se escribe?
	ret nz			;2d15   ; si: nada este cuadro
	call L_357D		;2d16
	jp 00c5bh		;2d19   ; -> nucleo estado_siguiente
L_2D1C:
	ld a,(0c801h)		;2d1c   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;2d1f   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_2D22: Tabla de saltos (9 destinos de codigo), tras el call de
;   0x2D1F
;   0x2d22..0x2d34  (18 bytes)
DATA_saltos_2D22:
	defw 02d34h,02d57h,02d68h,02d8ah,02d9bh,02da9h,02db7h,02dc5h	; 2d22
	defw 02dd3h	; 2d32  -> L_2DD3

; ======================================================================
; CODIGO 0x2d34..0x2dfa  (198 bytes)
; ======================================================================


L_2D34:
	call L_353F		;2d34
	call L_3576		;2d37
	ld ix,05848h		;2d3a   ; IX = punto de la fuente (abre_ventana)
	ld hl,0b818h		;2d3e   ; HL = punto del destino (abre_ventana)
	ld de,08818h		;2d41   ; DE = tamano al acabar (abre_ventana)
	ld (0c977h),de		;2d44   ; 0xC977 retrato4_xy = DE (la esquina del retrato 4)
	ld bc,04828h		;2d48   ; BC = tamano al empezar (abre_ventana)
	ld iy,00100h		;2d4b   ; IY = espera entre pasos y paginas (abre_ventana)
	ld a,000h		;2d4f   ; A = modo (0 crece, 1 mengua, 2 baja) (abre_ventana)
	call 01bdbh		;2d51   ; -> nucleo abre_ventana
	jp 00c66h		;2d54   ; -> nucleo subestado_siguiente
L_2D57:
	call 01bfdh		;2d57   ; -> nucleo ventana_paso
	ld a,(0c971h)		;2d5a   ; A = 0xC971 vent_marcha (efecto de ventana: 0 parado, 1 en marcha, 2 ultimo paso)
	or a			;2d5d
	ret nz			;2d5e
	ld hl,05f80h		;2d5f   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2d62   ; -> nucleo texto_cambia
	jp 00c66h		;2d65   ; -> nucleo subestado_siguiente
L_2D68:
	ld a,(0ca10h)		;2d68   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2d6b   ; el texto aun se escribe?
	ret nz			;2d6c   ; si: nada este cuadro
	ld ix,05810h		;2d6d   ; IX = punto de la fuente (abre_ventana)
	ld hl,00048h		;2d71   ; HL = punto del destino (abre_ventana)
	ld de,03048h		;2d74   ; DE = tamano al acabar (abre_ventana)
	ld (0c975h),de		;2d77   ; 0xC975 retrato3_xy = DE (la esquina del retrato 3)
	ld bc,04828h		;2d7b   ; BC = tamano al empezar (abre_ventana)
	ld iy,00100h		;2d7e   ; IY = espera entre pasos y paginas (abre_ventana)
	ld a,001h		;2d82   ; A = modo (0 crece, 1 mengua, 2 baja) (abre_ventana)
	call 01bdbh		;2d84   ; -> nucleo abre_ventana
	jp 00c66h		;2d87   ; -> nucleo subestado_siguiente
L_2D8A:
	call 01bfdh		;2d8a   ; -> nucleo ventana_paso
	ld a,(0c971h)		;2d8d   ; A = 0xC971 vent_marcha (efecto de ventana: 0 parado, 1 en marcha, 2 ultimo paso)
	or a			;2d90
	ret nz			;2d91
	ld hl,05f9bh		;2d92   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2d95   ; -> nucleo texto_cambia
	jp 00c66h		;2d98   ; -> nucleo subestado_siguiente
L_2D9B:
	ld a,(0ca10h)		;2d9b   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2d9e   ; el texto aun se escribe?
	ret nz			;2d9f   ; si: nada este cuadro
	ld hl,05fbah		;2da0   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2da3   ; -> nucleo texto_cambia
	jp 00c66h		;2da6   ; -> nucleo subestado_siguiente
L_2DA9:
	ld a,(0ca10h)		;2da9   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2dac   ; el texto aun se escribe?
	ret nz			;2dad   ; si: nada este cuadro
	ld hl,06006h		;2dae   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2db1   ; -> nucleo texto_cambia
	jp 00c66h		;2db4   ; -> nucleo subestado_siguiente
L_2DB7:
	ld a,(0ca10h)		;2db7   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2dba   ; el texto aun se escribe?
	ret nz			;2dbb   ; si: nada este cuadro
	ld hl,060d9h		;2dbc   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2dbf   ; -> nucleo texto_cambia
	jp 00c66h		;2dc2   ; -> nucleo subestado_siguiente
L_2DC5:
	ld a,(0ca10h)		;2dc5   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2dc8   ; el texto aun se escribe?
	ret nz			;2dc9   ; si: nada este cuadro
	ld hl,060fdh		;2dca   ; HL = el texto siguiente (en la misma ventana) (texto_cambia)
	call 00efdh		;2dcd   ; -> nucleo texto_cambia
	jp 00c66h		;2dd0   ; -> nucleo subestado_siguiente
L_2DD3:
	ld a,(0ca10h)		;2dd3   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;2dd6   ; el texto aun se escribe?
	ret nz			;2dd7   ; si: nada este cuadro
	call L_35A2		;2dd8
	jp 00c5bh		;2ddb   ; -> nucleo estado_siguiente
L_2DDE:
	call 002d7h		;2dde   ; -> nucleo sonido_f5_y_1
	ld a,001h		;2de1
	ld (0c817h),a		;2de3   ; 0xC817 fin_presentacion = A (distinto de 0: acaba la presentacion)
	ret			;2de6
capas_prepara_titulo:		; 0xC962 y 0xC964 a 0, 0xC961 = 1
	xor a			;2de7   ; 0
	ld (0c962h),a		;2de8   ; 0xC962
	ld (0c964h),a		;2deb   ; 0xC964
	ld a,001h		;2dee
	ld (0c961h),a		;2df0   ; 0xC961 = 1
	ret			;2df3
L_2DF4:
	ld a,(0c962h)		;2df4   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;2df7   ; -> nucleo salta_tabla

; ----------------------------------------------------------------------
; DATOS saltos_2DFA: Tabla de saltos (3 destinos de codigo), tras el call de
;   0x2DF7
;   0x2dfa..0x2e00  (6 bytes)
DATA_saltos_2DFA:
	defw 02e00h,02e0ah,02e14h	; 2dfa  -> L_2E00 L_2E0A L_2E14

; ======================================================================
; CODIGO 0x2e00..0x2fb5  (437 bytes)
; ======================================================================


L_2E00:
	ld a,001h		;2e00
	ld (0c963h),a		;2e02
L_2E05:
	ld hl,0c962h		;2e05
	inc (hl)			;2e08
	ret			;2e09
L_2E0A:
	ld hl,0c963h		;2e0a
	dec (hl)			;2e0d
	ret nz			;2e0e
	call capas_empiezan_titulo		;2e0f
	jr L_2E05		;2e12
L_2E14:
	call desplaza_capas_titulo		;2e14
	call capas_titulo		;2e17
	ret			;2e1a
L_2E1B:
	ld hl,02fb5h		;2e1b   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;2e1e   ; -> nucleo copia_paleta_lista
	ld a,006h		;2e21   ; A = cuadros por paso (fundido_salida)
	call 00d20h		;2e23   ; -> nucleo fundido_salida
	xor a			;2e26   ; acabo:
	ld (0c961h),a		;2e27   ; 0xC961 = 0
	ret			;2e2a
capas_empiezan_titulo:		; Capas del fondo: 0xC809 = 0, 0xC80B = 0x3300, velocidades 0xFD00 y 0xFF00 (hacia la izquierda, a distinta velocidad)
	xor a			;2e2b
	ld (0c965h),a		;2e2c   ; 0xC965 = 0
	ld hl,00000h		;2e2f
	ld (0c809h),hl		;2e32   ; capa 1 en 0
	ld l,033h		;2e35   ; capa 2 en 0x33
	ld (0c80bh),hl		;2e37
	ld hl,0fd00h		;2e3a   ; velocidad de la capa 1: -3
	ld (0c811h),hl		;2e3d
	ld hl,0ff00h		;2e40   ; velocidad de la capa 2: -1
	ld (0c813h),hl		;2e43
	ret			;2e46
desplaza_capas_titulo:		; Una cuenta menos (0xC965), mueve si toca (0x401D) y suma las velocidades de las capas: 0xC809 += 0xC811, 0xC80B += 0xC813
	ld hl,0c965h		;2e47   ; la cuenta
	dec (hl)			;2e4a
	ld a,(0c964h)		;2e4b   ; toca mover?
	or a			;2e4e
	call nz,capa_2_frena_titulo		;2e4f
	ld hl,(0c809h)		;2e52   ; la capa 1...
	ld de,(0c811h)		;2e55   ; ...+ su velocidad
	add hl,de			;2e59
	ld (0c809h),hl		;2e5a
	ld hl,(0c80bh)		;2e5d   ; la capa 2
	ld de,(0c813h)		;2e60   ; + su velocidad
	add hl,de			;2e64
	ld (0c80bh),hl		;2e65
	ret			;2e68
capa_2_frena_titulo:		; La velocidad de la capa 2 sube 3 hasta llegar a 0
	ld hl,(0c813h)		;2e69   ; la velocidad
	ld de,00003h		;2e6c   ; + 3
	add hl,de			;2e6f
	bit 7,h		;2e70   ; aun negativa: sigue
	jr nz,frena_capa_titulo		;2e72
	ld hl,00000h		;2e74   ; parada
frena_capa_titulo:		; Capa 2 con velocidad HL; la de la capa 1 sube 12 hasta pasar de cero
	ld (0c813h),hl		;2e77   ; la velocidad de la capa 2
	ld hl,(0c811h)		;2e7a   ; la de la capa 1
	ld de,0000ch		;2e7d   ; + 12
	add hl,de			;2e80
	jr c,L_2E87		;2e81   ; paso de 0: parada
	ld (0c811h),hl		;2e83
	ret			;2e86
L_2E87:
	ld a,002h		;2e87
	ld (0c961h),a		;2e89
	ret			;2e8c
capas_titulo:		; Pinta las capas del fondo, cada una desplazada su x (0xC80C, 0xC80A): desplazamiento a varias velocidades
	ld a,(0c80ch)		;2e8d   ; la x de la capa 1
	ld h,a			;2e90   ; H = la x
	ld l,028h		;2e91   ; y = 0x28
	ld e,080h		;2e93   ; 128 de ancho...
	ld c,020h		;2e95   ; ...32 de alto
	xor a			;2e97   ; capa 0
	call L_2ED7		;2e98
	ld a,(0c80ah)		;2e9b   ; la x de la capa 2
	ld h,a			;2e9e   ; H = la x
	ld l,048h		;2e9f   ; y = 0x48
	ld e,080h		;2ea1
	ld c,020h		;2ea3   ; 32 de alto
	ld a,001h		;2ea5   ; capa 1
	call L_2ED7		;2ea7
	ld a,(0c80ch)		;2eaa   ; capa 1 otra vez
	ld h,a			;2ead   ; H = la x
	ld l,000h		;2eae   ; y = 0
	ld e,018h		;2eb0   ; 24 de ancho, 40 de alto
	ld c,028h		;2eb2   ; 40 de alto
	ld a,002h		;2eb4   ; capa 2
	call L_2ED7		;2eb6
	ld hl,00080h		;2eb9   ; HL = desde (x, y) (copia_hmmm)
	ld de,02040h		;2ebc   ; DE = a (x, y) (copia_hmmm)
	ld bc,0c020h		;2ebf   ; BC = ancho x alto (copia_hmmm)
	ld a,001h		;2ec2   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;2ec4   ; -> nucleo copia_hmmm
	ld a,(0c80ah)		;2ec7   ; la capa 2
	ld h,a			;2eca   ; H = la x
	ld l,068h		;2ecb   ; y = 0x68
	ld e,060h		;2ecd   ; 96 x 24
	ld c,018h		;2ecf   ; 24 de alto
	ld a,002h		;2ed1   ; capa 2
	call L_2ED7		;2ed3
	ret			;2ed6
L_2ED7:
	ld (0d700h),a		;2ed7   ; 0xD700 bufer_sector = A (el sector leido para comprobar el disco (sector 0, "NO.n" en +0x1A))
	ld d,000h		;2eda
	cp 002h		;2edc
	jr nz,copia_vuelta_titulo		;2ede
	ld d,020h		;2ee0
copia_vuelta_titulo:		; Copia una franja que da la vuelta por el borde (dos copias)
	ld a,h			;2ee2   ; la x
	ld h,a			;2ee3
	cp 041h		;2ee4   ; menos de 0x41: cabe entera
	jr c,L_2F01		;2ee6
	neg		;2ee8   ; lo que falta hasta el borde
	ld b,a			;2eea
	push hl			;2eeb   ; HL, DE y BC se guardan
	push de			;2eec
	push bc			;2eed
	call L_2F07		;2eee   ; la parte de la derecha
	pop bc			;2ef1   ; de vuelta
	pop de			;2ef2
	pop hl			;2ef3
	ld a,d			;2ef4   ; x del destino + lo copiado
	add a,b			;2ef5
	ld d,a			;2ef6
	ld a,0c0h		;2ef7   ; el resto...
	sub b			;2ef9
	ld b,a			;2efa
	ld h,000h		;2efb   ; ...desde x = 0
	call L_2F07		;2efd   ; la parte de la izquierda
	ret			;2f00
L_2F01:
	ld b,0c0h		;2f01
	call L_2F07		;2f03
	ret			;2f06
L_2F07:
	ld a,(0d700h)		;2f07   ; A = 0xD700 bufer_sector (el sector leido para comprobar el disco (sector 0, "NO.n" en +0x1A))
	dec a			;2f0a
	jr z,L_2F15		;2f0b
	dec a			;2f0d
	jr z,L_2F1A		;2f0e
	ld a,050h		;2f10   ; A = paginas y operacion logica (copia_lmmm)
	jp 00743h		;2f12   ; -> nucleo copia_lmmm
L_2F15:
	ld a,058h		;2f15   ; A = paginas y operacion logica (copia_lmmm)
	jp 00743h		;2f17   ; -> nucleo copia_lmmm
L_2F1A:
	ld a,040h		;2f1a   ; A = paginas y operacion logica (copia_lmmm)
	jp 00743h		;2f1c   ; -> nucleo copia_lmmm
L_2F1F:
	ld hl,00000h		;2f1f   ; HL = desde (x, y) (copia_hmmm)
	ld de,02018h		;2f22   ; DE = a (x, y) (copia_hmmm)
	ld bc,0c048h		;2f25   ; BC = ancho x alto (copia_hmmm)
	ld a,002h		;2f28   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;2f2a   ; -> nucleo copia_hmmm
	ld hl,00048h		;2f2d   ; HL = desde (x, y) (copia_lmmm)
	ld de,02040h		;2f30   ; DE = a (x, y) (copia_lmmm)
	ld bc,0c038h		;2f33   ; BC = ancho x alto (copia_lmmm)
	ld a,088h		;2f36   ; A = paginas y operacion logica (copia_lmmm)
	call 00743h		;2f38   ; -> nucleo copia_lmmm
	ret			;2f3b
L_2F3C:
	ld hl,00000h		;2f3c   ; HL = desde (x, y) (copia_hmmm)
	ld de,00000h		;2f3f   ; DE = a (x, y) (copia_hmmm)
	ld bc,00048h		;2f42   ; BC = ancho x alto (copia_hmmm)
	ld a,006h		;2f45   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;2f47   ; -> nucleo copia_hmmm
	ld hl,00048h		;2f4a   ; HL = desde (x, y) (copia_hmmm)
	ld de,00048h		;2f4d   ; DE = a (x, y) (copia_hmmm)
	ld bc,00038h		;2f50   ; BC = ancho x alto (copia_hmmm)
	ld a,006h		;2f53   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;2f55   ; -> nucleo copia_hmmm
	ret			;2f58
L_2F59:
	call 00450h		;2f59   ; -> nucleo limpia_pantalla
	call 00c1ch		;2f5c   ; -> nucleo paleta_negra
	call L_2F1F		;2f5f
	call L_2F3C		;2f62
	call 00e57h		;2f65   ; -> nucleo copia_paleta_negra
	ld hl,02fb5h		;2f68   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;2f6b   ; -> nucleo copia_paleta_lista
	ld a,005h		;2f6e   ; A = cuadros por paso (fundido_entrada)
	call 00d4fh		;2f70   ; -> nucleo fundido_entrada
	ret			;2f73
prepara_capas_titulo:		; Pantalla limpia, piezas (0x414C), paleta negra, capas (0x40D3, 0x40F0), y fundido desde negro (5 cuadros) con la paleta de 0x4169
	call 0047fh		;2f74   ; -> nucleo pantalla_off | pantalla apagada
	call 00450h		;2f77   ; -> nucleo limpia_pantalla | limpia
	call L_2F98		;2f7a   ; las piezas
	call 00c1ch		;2f7d   ; -> nucleo paleta_negra | paleta negra
	call L_2F1F		;2f80   ; una capa
	call L_2F3C		;2f83   ; la otra
	call 00473h		;2f86   ; -> nucleo pantalla_on | pantalla encendida
	call 00e57h		;2f89   ; -> nucleo copia_paleta_negra | la copia a negro
	ld hl,02fb5h		;2f8c   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;2f8f   ; -> nucleo copia_paleta_lista | la paleta de destino
	ld a,005h		;2f92   ; A = cuadros por paso (fundido_entrada)
	call 00d4fh		;2f94   ; -> nucleo fundido_entrada | desde negro
	ret			;2f97
L_2F98:
	call 00804h		;2f98   ; -> nucleo cartucho_en_2
	ld a,00eh		;2f9b   ; A = el banco del cartucho (banco_8000)
	call 00894h		;2f9d   ; -> nucleo banco_8000
	ld a,00fh		;2fa0   ; A = el banco del cartucho (banco_a000)
	call 008a2h		;2fa2   ; -> nucleo banco_a000
	ld hl,08000h		;2fa5   ; HL = los graficos comprimidos (descomprime_vram)
	call 00a30h		;2fa8   ; -> nucleo descomprime_vram
	call 00810h		;2fab   ; -> nucleo ram_en_1_y_2
	ld hl,08000h		;2fae   ; HL = los graficos comprimidos (descomprime_vram)
	call 00a30h		;2fb1   ; -> nucleo descomprime_vram
	ret			;2fb4

; ----------------------------------------------------------------------
; DATOS paleta_2fb5: Lista de colores (numero, RB, G hasta 0xFF) que usan
;   0x2E1B, 0x2F68 y 0x2F8C
;   0x2fb5..0x2fe3  (46 bytes)
DATA_paleta_2fb5:
	defb 001h,077h,007h,002h,006h,000h,003h,006h,005h,004h,006h,003h,005h,070h,000h,006h	; 2fb5  .w...........p..
	defb 074h,005h,007h,055h,005h,008h,070h,004h,009h,022h,002h,00ah,033h,003h,00bh,072h	; 2fc5  t..U..p.."..3..r
	defb 005h,00ch,060h,003h,00dh,050h,002h,00eh,040h,001h,00fh,000h,000h,0ffh	; 2fd5  ..`..P..@.....

; ======================================================================
; CODIGO 0x2fe3..0x2ff3  (16 bytes)
; ======================================================================


L_2FE3:
	ld a,001h		;2fe3
	ld (0c92fh),a		;2fe5
	xor a			;2fe8
	ld (0c93fh),a		;2fe9
	ret			;2fec
L_2FED:
	ld a,(0c93fh)		;2fed   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;2ff0   ; -> nucleo salta_tabla

; ----------------------------------------------------------------------
; DATOS saltos_2FF3: Tabla de saltos (4 destinos de codigo), tras el call de
;   0x2FF0
;   0x2ff3..0x2ffb  (8 bytes)
DATA_saltos_2FF3:
	defw 02ffbh,03009h,03024h,0304dh	; 2ff3  -> L_2FFB L_3009 destello_espera_titulo L_304D

; ======================================================================
; CODIGO 0x2ffb..0x30b2  (183 bytes)
; ======================================================================


L_2FFB:
	xor a			;2ffb
	ld (0c902h),a		;2ffc   ; 0xC902 fundido_paso+1 = A (cuadros por paso (12) y paso del fundido de paleta_tope)
	ld a,00ch		;2fff
	ld (0c901h),a		;3001   ; 0xC901 fundido_paso = A (cuadros por paso (12) y paso del fundido de paleta_tope)
L_3004:
	ld hl,0c93fh		;3004
	inc (hl)			;3007
	ret			;3008
L_3009:
	call L_308F		;3009
	ret nc			;300c
	call piezas_borra_titulo		;300d
	call 00499h		;3010   ; -> nucleo sprites_on
	ld a,03ch		;3013
	ld (0c946h),a		;3015
	xor a			;3018
	ld (0c902h),a		;3019   ; 0xC902 fundido_paso+1 = A (cuadros por paso (12) y paso del fundido de paleta_tope)
	ld a,00ch		;301c
	ld (0c901h),a		;301e   ; 0xC901 fundido_paso = A (cuadros por paso (12) y paso del fundido de paleta_tope)
	jp L_3004		;3021
destello_espera_titulo:		; Baja 0xC946; al llegar a 0, destello_b
	ld hl,0c946h		;3024   ; la espera
	ld a,(hl)			;3027
	and a			;3028
	jr z,destello_b_titulo		;3029   ; 0: destello
	dec (hl)			;302b   ; uno menos
	ret			;302c
destello_b_titulo:		; Cada 9 llamadas un paso (hasta 6) con las paletas de 0x5553; al acabar, 0x5479
	ld hl,0c901h		;302d   ; HL apunta a 0xC901 fundido_paso (cuadros por paso (12) y paso del fundido de paleta_tope)
	dec (hl)			;3030   ; cuenta de 9
	ret nz			;3031
	ld (hl),00ch		;3032
	ld hl,0c902h		;3034
	ld a,(hl)			;3037   ; el paso
	cp 006h		;3038
	jp nc,L_3004		;303a
	inc (hl)			;303d   ; el siguiente
	ld hl,030d5h		;303e   ; HL = la tabla de palabras (palabra_de_tabla)
	call 0033dh		;3041   ; -> nucleo palabra_de_tabla | su paleta
	push hl			;3044
	call 00520h		;3045   ; -> nucleo paleta_lista | al VDP
	pop hl			;3048
	call 00e88h		;3049   ; -> nucleo copia_paleta_lista | a la copia
	ret			;304c
L_304D:
	call L_31F8		;304d
	ret			;3050
L_3051:
	ld a,005h		;3051   ; A = cuadros por paso (fundido_salida)
	call 00d20h		;3053   ; -> nucleo fundido_salida
	call 00450h		;3056   ; -> nucleo limpia_pantalla
	ld a,0d8h		;3059   ; A = el byte (vram_pon_byte)
	ld hl,06e00h		;305b   ; HL = la direccion de la VRAM (vram_pon_byte)
	call 003f4h		;305e   ; -> nucleo vram_pon_byte
	call 0048eh		;3061   ; -> nucleo sprites_off
	xor a			;3064
	ld (0c92fh),a		;3065
	ret			;3068
L_3069:
	call 00450h		;3069   ; -> nucleo limpia_pantalla
	call 00e57h		;306c   ; -> nucleo copia_paleta_negra
	call 00c1ch		;306f   ; -> nucleo paleta_negra
	call descomprime_banco14		;3072
	ld hl,031bfh		;3075   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;3078   ; -> nucleo copia_paleta_lista
	ld hl,00000h		;307b   ; HL = desde (x, y) (copia_hmmm)
	ld de,04020h		;307e   ; DE = a (x, y) (copia_hmmm)
	ld bc,08050h		;3081   ; BC = ancho x alto (copia_hmmm)
	ld a,001h		;3084   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;3086   ; -> nucleo copia_hmmm
	ld a,00ch		;3089   ; A = cuadros por paso (fundido_entrada)
	call 00d4fh		;308b   ; -> nucleo fundido_entrada
	ret			;308e
L_308F:
	ld hl,0c901h		;308f   ; HL apunta a 0xC901 fundido_paso (cuadros por paso (12) y paso del fundido de paleta_tope)
	dec (hl)			;3092
	ret nz			;3093
	ld (hl),00ch		;3094
	inc hl			;3096   ; el paso
	ld a,(hl)			;3097
	cp 005h		;3098   ; 5 pasos
	ccf			;309a
	ret c			;309b   ; acabado: acarreo
	inc (hl)			;309c
	ld c,a			;309d   ; paso * 7
	add a,a			;309e
	add a,a			;309f
	add a,a			;30a0
	sub c			;30a1   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,030b2h		;30a2   ; la tabla de paletas
	call 00329h		;30a5   ; -> nucleo suma_a_hl
	push hl			;30a8
	call 00520h		;30a9   ; -> nucleo paleta_lista | al VDP
	pop hl			;30ac
	call 00e88h		;30ad   ; -> nucleo copia_paleta_lista | a la copia
	and a			;30b0
	ret			;30b1

; ----------------------------------------------------------------------
; DATOS paletas_destello_a: Paletas de los destellos: 0x30B2 (7 bytes por
;   paso), 0x30D5 y 0x31BF
;   0x30b2..0x31e7  (309 bytes)
DATA_paletas_destello_a:
	defb 002h,036h,003h,003h,057h,006h,0ffh,002h,047h,004h,003h,067h,006h,0ffh,002h,057h	; 30b2  .6..W...G..g...W
	defb 005h,003h,077h,007h,0ffh,002h,067h,006h,003h,077h,007h,0ffh,002h,077h,007h,003h	; 30c2  ..w...g..w...w..
	defb 077h,007h,0ffh,0e3h,030h,008h,031h,02dh,031h,04ch,031h,06bh,031h,087h,031h,0a3h	; 30d2  w...0.1-1L1k1.1.
	defb 031h,002h,066h,006h,003h,066h,006h,004h,053h,005h,005h,040h,003h,006h,054h,004h	; 30e2  1.f..f..S..@..T.
	defb 007h,031h,001h,008h,011h,001h,009h,013h,003h,00ah,066h,006h,00bh,030h,001h,00dh	; 30f2  .1........f..0..
	defb 070h,007h,00fh,010h,000h,0ffh,002h,055h,005h,003h,055h,005h,004h,052h,004h,005h	; 3102  p......U..U..R..
	defb 040h,002h,006h,053h,003h,007h,030h,000h,008h,020h,000h,009h,022h,002h,00ah,065h	; 3112  @..S..0.. .."..e
	defb 005h,00bh,030h,000h,00dh,070h,007h,00fh,020h,000h,0ffh,002h,044h,004h,003h,054h	; 3122  ..0..p.. ...D..T
	defb 004h,004h,051h,003h,005h,040h,001h,006h,052h,002h,007h,030h,000h,009h,031h,001h	; 3132  ..Q..@..R..0..1.
	defb 00ah,064h,004h,00bh,030h,000h,00dh,070h,007h,0ffh,002h,043h,003h,003h,053h,003h	; 3142  .d..0..p...C..S.
	defb 004h,050h,002h,005h,040h,000h,006h,051h,001h,007h,030h,000h,009h,030h,000h,00ah	; 3152  .P..@..Q..0..0..
	defb 063h,003h,00bh,030h,000h,00dh,070h,007h,0ffh,002h,042h,002h,003h,052h,002h,004h	; 3162  c..0..p...B..R..
	defb 050h,001h,005h,040h,000h,006h,050h,000h,007h,030h,000h,00ah,062h,002h,00bh,030h	; 3172  P..@..P..0..b..0
	defb 000h,00dh,070h,007h,0ffh,002h,041h,001h,003h,051h,001h,004h,050h,000h,005h,040h	; 3182  ..p...A..Q..P..@
	defb 000h,006h,050h,000h,007h,030h,000h,00ah,061h,001h,00bh,030h,000h,00dh,070h,007h	; 3192  ..P..0..a..0..p.
	defb 0ffh,002h,040h,000h,003h,050h,000h,004h,050h,000h,005h,040h,000h,006h,050h,000h	; 31a2  ..@..P..P..@..P.
	defb 007h,030h,000h,00ah,060h,000h,00bh,030h,000h,00dh,070h,007h,0ffh,001h,077h,007h	; 31b2  .0..`..0..p...w.
	defb 002h,025h,002h,003h,046h,005h,004h,064h,006h,005h,050h,004h,006h,065h,005h,007h	; 31c2  .%..F..d..P..e..
	defb 032h,002h,008h,002h,002h,009h,004h,004h,00ah,077h,007h,00bh,030h,002h,00dh,070h	; 31d2  2........w..0..p
	defb 007h,00fh,000h,000h,0ffh	; 31e2

; ======================================================================
; CODIGO 0x31e7..0x3372  (395 bytes)
; ======================================================================


piezas_borra_titulo:		; Las 32 piezas de 0xD800 (512 bytes) a cero y sus sprites (0x57D4)
	ld hl,0d800h		;31e7   ; 0xD800...
	ld de,0d801h		;31ea
	ld (hl),000h		;31ed
	ld bc,001ffh		;31ef   ; ...512 bytes a cero
	ldir		;31f2
	call L_3356		;31f4   ; los sprites
	ret			;31f7
L_31F8:
	call bajan_piezas_titulo		;31f8
	call L_3246		;31fb
	call L_32F0		;31fe
	call L_332A		;3201
	ret			;3204
bajan_piezas_titulo:		; Cada 8 cuadros (0xC945) recorre las 32 piezas de 0xD800
	ld hl,0c945h		;3205   ; un cuadro
	inc (hl)			;3208
	ld a,(hl)			;3209
	and 007h		;320a   ; cada 8
	ret nz			;320c
	ld hl,0d800h		;320d   ; las piezas
	ld de,00010h		;3210   ; 16 bytes cada una
	ld b,020h		;3213   ; 32
pieza_libre_titulo:		; Busca una pieza libre (byte 0) entre B y la pone en marcha al azar
	ld a,(hl)			;3215   ; en marcha?
	and a			;3216
	jr z,pieza_azar_titulo		;3217   ; libre: al azar
	add hl,de			;3219   ; la siguiente
	djnz pieza_libre_titulo		;321a   ; B piezas
	ret			;321c
pieza_azar_titulo:		; Rellena una pieza (11 bytes en HL): campos fijos, una posicion al azar (R) entre 0x40 y 0xBF y un sentido al azar
	ld (hl),001h		;321d   ; 1
	inc l			;321f   ; el siguiente campo
	ld c,000h		;3220   ; C = 0 para los campos a cero
	ld (hl),001h		;3222   ; 1
	inc l			;3224   ; el campo siguiente
	ld (hl),c			;3225   ; 0
	inc l			;3226
	ld (hl),020h		;3227   ; 0x20
	inc l			;3229
	ld (hl),c			;322a   ; 0
	inc l			;322b
	ld a,r		;322c   ; un numero al azar (registro R)...
	and 07fh		;322e
	add a,040h		;3230   ; ...entre 0x40 y 0xBF
	ld (hl),a			;3232   ; la posicion al azar
	inc l			;3233
	ld (hl),c			;3234   ; cuatro campos a 0
	inc l			;3235
	ld (hl),c			;3236   ; 0
	inc l			;3237
	ld (hl),c			;3238
	inc l			;3239
	ld (hl),c			;323a
	inc l			;323b
	ld a,r		;323c   ; otro bit al azar (0 o 4)
	and 004h		;323e
	ld (hl),a			;3240   ; el sentido al azar
	inc l			;3241
	ld a,001h		;3242   ; 1
	ld (hl),a			;3244   ; 1: la pieza en marcha
	ret			;3245
L_3246:
	ld ix,0d800h		;3246
	ld b,020h		;324a
anima_piezas_titulo:		; B piezas desde IX: anima y mueve cada una (16 bytes)
	push bc			;324c
	call anima_pieza_titulo		;324d   ; anima
	call mueve_pieza_titulo		;3250   ; mueve
	pop bc			;3253
	ld de,00010h		;3254   ; 16 bytes
	add ix,de		;3257
	djnz anima_piezas_titulo		;3259   ; B piezas
	ret			;325b
anima_pieza_titulo:		; Pieza IX en marcha: se mueve y, al acabar su cuenta, nueva cuenta (16-31) y nueva velocidad al azar
	ld a,(ix+000h)		;325c
	and a			;325f   ; en marcha?
	ret z			;3260
	call cuenta_pieza_titulo		;3261   ; se mueve
	dec (ix+001h)		;3264   ; la cuenta
	ret nz			;3267
	ld a,r		;3268   ; al azar...
	and 00fh		;326a
	add a,010h		;326c   ; ...entre 16 y 31
	ld (ix+001h),a		;326e
	ld e,(ix+008h)		;3271   ; la velocidad x
	ld d,(ix+009h)		;3274
	ld h,000h		;3277   ; H = 0
	ld a,r		;3279   ; al azar entre 4 y 19
	and 00fh		;327b   ; 0-15...
	add a,004h		;327d
	bit 0,a		;327f   ; impar: hacia la izquierda
	jr z,velocidad_azar_titulo		;3281
	neg		;3283   ; negativa
	dec h			;3285   ; H = 0xFF
velocidad_azar_titulo:		; La velocidad x nueva y una velocidad y al azar (0x60 + 0-15)
	ld l,a			;3286
	add hl,de			;3287   ; + la de antes
	ld (ix+008h),l		;3288   ; la velocidad x
	ld (ix+009h),h		;328b
	ld a,r		;328e   ; al azar
	and 00fh		;3290   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,00060h		;3292   ; 0x60 +
	call 00329h		;3295   ; -> nucleo suma_a_hl
	ld (ix+006h),l		;3298   ; la velocidad y
	ld (ix+007h),h		;329b
	ret			;329e
cuenta_pieza_titulo:		; Al acabar la cuenta (+0x0B) otra al azar (2-5); el cuadro +0x0C pasa a 1 o a 0x0D
	dec (ix+00bh)		;329f   ; la cuenta
	ret nz			;32a2
	ld a,r		;32a3   ; al azar...
	and 003h		;32a5
	add a,002h		;32a7   ; ...2-5
	ld (ix+00bh),a		;32a9
	ld a,(ix+00ch)		;32ac   ; el cuadro
	dec a			;32af
	ld a,001h		;32b0   ; 1...
	jr nz,L_32B6		;32b2
	ld a,00dh		;32b4   ; ...o 0x0D
L_32B6:
	ld (ix+00ch),a		;32b6
	ret			;32b9
mueve_pieza_titulo:		; Pieza IX: si esta en marcha, x += velocidad x; si no pasa de 0x68, y += velocidad y
	ld a,(ix+000h)		;32ba   ; la pieza en marcha?
	and a			;32bd   ; en marcha?
	ret z			;32be
	ld e,(ix+002h)		;32bf   ; la x (8.8)
	ld d,(ix+003h)		;32c2
	ld l,(ix+006h)		;32c5   ; + su velocidad
	ld h,(ix+007h)		;32c8
	add hl,de			;32cb   ; + la velocidad
	ld (ix+002h),l		;32cc   ; guardada
	ld (ix+003h),h		;32cf
	ld a,h			;32d2   ; 0x68 o mas: no se mueve en y
	cp 068h		;32d3   ; 0x68
	jr nc,L_32EB		;32d5
	ld e,(ix+004h)		;32d7   ; la y
	ld d,(ix+005h)		;32da
	ld l,(ix+008h)		;32dd   ; + su velocidad
	ld h,(ix+009h)		;32e0
	add hl,de			;32e3   ; + la velocidad
	ld (ix+004h),l		;32e4   ; guardada
	ld (ix+005h),h		;32e7
	ret			;32ea
L_32EB:
	ld (ix+000h),000h		;32eb
	ret			;32ef
L_32F0:
	ld ix,0d800h		;32f0
	ld de,00010h		;32f4
	ld hl,0d600h		;32f7
	ld b,020h		;32fa
sprite_de_pieza_titulo:		; Pieza IX en marcha y con la y entre 0x40 y 0xB8: su sprite (y, x, patron) en HL
	ld a,(ix+000h)		;32fc   ; en marcha?
	and a			;32ff
	jr z,L_3324		;3300
	ld a,(ix+005h)		;3302   ; la y
	cp 040h		;3305   ; por encima: fuera
	jr c,L_3324		;3307
	cp 0b8h		;3309   ; por debajo: fuera
	jr nc,L_3324		;330b
	ld c,a			;330d
	ld a,(ix+003h)		;330e   ; la x
	ld (hl),a			;3311   ; al sprite
	inc hl			;3312
	ld (hl),c			;3313
	inc hl			;3314
	ld a,(ix+00ah)		;3315   ; el patron
	ld (hl),a			;3318
L_3319:
	inc hl			;3319   ; el byte siguiente
	ld a,(ix+00ch)		;331a   ; el color
	ld (hl),a			;331d
	inc hl			;331e
	add ix,de		;331f   ; la pieza siguiente
	djnz sprite_de_pieza_titulo		;3321   ; B piezas
	ret			;3323
L_3324:
	ld (hl),0e0h		;3324
	inc hl			;3326
	inc hl			;3327
	jr L_3319		;3328
L_332A:
	ld hl,0d600h		;332a   ; HL = desde (RAM) (ram_a_vram)
	ld de,06e00h		;332d   ; DE = a (VRAM) (ram_a_vram)
	ld bc,00080h		;3330   ; BC = cuantos bytes (ram_a_vram)
	call 003e1h		;3333   ; -> nucleo ram_a_vram
	ld hl,06c00h		;3336
	call 00402h		;3339   ; -> nucleo vram_dir_escribe
	ld a,(00007h)		;333c
	ld c,a			;333f
	ld hl,0d603h		;3340
	ld b,020h		;3343
sprites_de_piezas_titulo:		; Escribe en el VDP B grupos de 4 bytes desde HL (atributos de sprites)
	push bc			;3345
	ld b,010h		;3346
	ld a,(hl)			;3348
L_3349:
	out (c),a		;3349   ; el byte
	nop			;334b   ; pausa
	djnz L_3349		;334c   ; los del grupo
	inc hl			;334e   ; el siguiente grupo
	inc hl			;334f
	inc hl			;3350
	inc hl			;3351
	pop bc			;3352
	djnz sprites_de_piezas_titulo		;3353   ; B grupos
	ret			;3355
L_3356:
	xor a			;3356
	ld (0faf6h),a		;3357   ; 0xFAF6 vram_banco = A (bit 16 de la direccion de la VRAM para las rutinas de copia)
	ld hl,03372h		;335a   ; HL = desde (RAM) (ram_a_vram)
	ld de,07800h		;335d   ; DE = a (VRAM) (ram_a_vram)
	ld bc,00040h		;3360   ; BC = cuantos bytes (ram_a_vram)
	call 003e1h		;3363   ; -> nucleo ram_a_vram
	ld hl,06e00h		;3366   ; HL = desde (vram_relleno)
	ld a,0d8h		;3369   ; A = el byte (vram_relleno)
	ld bc,00080h		;336b   ; BC = cuantos (vram_relleno)
	call 00c33h		;336e   ; -> nucleo vram_relleno
	ret			;3371

; ----------------------------------------------------------------------
; DATOS sprites_3372: Datos de sprites que lee 0x335A
;   0x3372..0x33b2  (64 bytes)
DATA_sprites_3372:
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,000h,000h,000h,000h,000h,000h	; 3372  ................
	defb 000h,000h,000h,000h,000h,000h,000h,080h,080h,000h,000h,000h,000h,000h,000h,000h	; 3382  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3392  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h	; 33a2  ................

; ======================================================================
; CODIGO 0x33b2..0x3446  (148 bytes)
; ======================================================================


L_33B2:
	ld a,(0c93eh)		;33b2   ; A = 0xC93E escena (escena del titulo)
	cp 002h		;33b5
	call z,descomprime_banco12		;33b7
	call 00c1ch		;33ba   ; -> nucleo paleta_negra
	call 00e57h		;33bd   ; -> nucleo copia_paleta_negra
	ld hl,08000h		;33c0
	ld de,04020h		;33c3
	ld bc,08050h		;33c6
	ld a,(0c93eh)		;33c9   ; A = 0xC93E escena (escena del titulo)
	cp 002h		;33cc
	ld a,001h		;33ce
	jr z,L_33D4		;33d0
	ld a,003h		;33d2
L_33D4:
	call 006ffh		;33d4   ; -> nucleo copia_hmmm
	ld hl,03446h		;33d7   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;33da   ; -> nucleo copia_paleta_lista
	ld a,006h		;33dd   ; A = cuadros por paso (fundido_entrada)
	call 00d4fh		;33df   ; -> nucleo fundido_entrada
	xor a			;33e2
	ld (0c91eh),a		;33e3
	ret			;33e6
anima_texto_a:		; Segun 0xC91E (1-2) una animacion mientras se escribe; si no, 0x3419
	ld a,(0c91eh)		;33e7   ; el paso
	dec a			;33ea   ; 1
	jr z,L_33F8		;33eb
	dec a			;33ed   ; 2
	jr z,L_3407		;33ee
	call L_3419		;33f0   ; el resto
L_33F3:
	ld hl,0c91eh		;33f3
	inc (hl)			;33f6
	ret			;33f7
L_33F8:
	ld hl,0346bh		;33f8   ; HL = la paleta (fundido_desde_negro)
	call 00bdeh		;33fb   ; -> nucleo fundido_desde_negro
	call cuenta_92b_a		;33fe
	ret nz			;3401
	call L_3419		;3402
	jr L_33F3		;3405
L_3407:
	ld hl,0346bh		;3407   ; HL = la paleta (fundido_a_negro)
	call 00bcah		;340a   ; -> nucleo fundido_a_negro
	call cuenta_92b_a		;340d
	ret nz			;3410
	call L_3419		;3411
	ld hl,0c91eh		;3414
	dec (hl)			;3417
	ret			;3418
L_3419:
	call 00bc3h		;3419   ; -> nucleo fundido_empieza
	ld hl,00058h		;341c
	ld (0c92bh),hl		;341f
	ret			;3422
cuenta_92b_a:		; Baja la palabra 0xC92B; Z al llegar a cero
	ld hl,(0c92bh)		;3423   ; la cuenta
	dec hl			;3426   ; uno menos
	ld (0c92bh),hl		;3427
	ld a,l			;342a   ; cero?
	or h			;342b
	ret			;342c
L_342D:
	ld hl,03446h		;342d   ; HL = la lista de colores (paleta_lista)
	push hl			;3430
	call 00520h		;3431   ; -> nucleo paleta_lista
	pop hl			;3434
	call 00e88h		;3435   ; -> nucleo copia_paleta_lista
	ld a,001h		;3438   ; A = el color (copia_paleta_color)
	ld de,07707h		;343a
	call 00e65h		;343d   ; -> nucleo copia_paleta_color
	ld a,006h		;3440   ; A = cuadros por paso (fundido_salida)
	call 00d20h		;3442   ; -> nucleo fundido_salida
	ret			;3445

; ----------------------------------------------------------------------
; DATOS paletas_3446: Listas de colores de 0x3446 y 0x346B
;   0x3446..0x3472  (44 bytes)
DATA_paletas_3446:
	defb 001h,077h,007h,002h,000h,000h,003h,010h,000h,004h,021h,000h,005h,031h,000h,006h	; 3446  .w........!..1..
	defb 042h,000h,007h,000h,000h,008h,010h,000h,009h,077h,007h,00ah,007h,007h,00bh,070h	; 3456  B........w.....p
	defb 007h,00fh,000h,000h,0ffh,007h,060h,000h,008h,070h,000h,0ffh	; 3466  ......`..p..

; ======================================================================
; CODIGO 0x3472..0x36fb  (649 bytes)
; ======================================================================


L_3472:
	ld hl,00000h		;3472
	ld bc,00080h		;3475
	ld d,000h		;3478   ; D = pagina (rect_lleno)
	xor a			;347a   ; A = byte de color (rect_lleno)
	call 006c3h		;347b   ; -> nucleo rect_lleno
	ret			;347e
L_347F:
	call 00c1ch		;347f   ; -> nucleo paleta_negra
	call L_3472		;3482
	ld hl,00080h		;3485   ; HL = desde (x, y) (copia_hmmm)
	ld de,04020h		;3488   ; DE = a (x, y) (copia_hmmm)
	ld bc,08050h		;348b   ; BC = ancho x alto (copia_hmmm)
	ld a,002h		;348e   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;3490   ; -> nucleo copia_hmmm
	ld hl,03705h		;3493   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;3496   ; -> nucleo copia_paleta_lista
	ld a,008h		;3499   ; A = cuadros por paso (fundido_entrada)
	call 00d4fh		;349b   ; -> nucleo fundido_entrada
	ret			;349e
L_349F:
	call 00c1ch		;349f   ; -> nucleo paleta_negra
	call L_3472		;34a2
	ld hl,00050h		;34a5   ; HL = desde (x, y) (copia_hmmm)
	ld de,04020h		;34a8   ; DE = a (x, y) (copia_hmmm)
	ld bc,08050h		;34ab   ; BC = ancho x alto (copia_hmmm)
	ld a,003h		;34ae   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;34b0   ; -> nucleo copia_hmmm
	ld hl,0375eh		;34b3   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;34b6   ; -> nucleo copia_paleta_lista
	ld a,008h		;34b9   ; A = cuadros por paso (fundido_entrada)
	call 00d4fh		;34bb   ; -> nucleo fundido_entrada
	ret			;34be
L_34BF:
	call 00c1ch		;34bf   ; -> nucleo paleta_negra
	call L_3472		;34c2
	ld hl,08000h		;34c5   ; HL = desde (x, y) (copia_hmmm)
	ld de,04020h		;34c8   ; DE = a (x, y) (copia_hmmm)
	ld bc,08050h		;34cb   ; BC = ancho x alto (copia_hmmm)
	ld a,003h		;34ce   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;34d0   ; -> nucleo copia_hmmm
	ld hl,03733h		;34d3   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;34d6   ; -> nucleo copia_paleta_lista
	ld a,008h		;34d9   ; A = cuadros por paso (fundido_entrada)
	call 00d4fh		;34db   ; -> nucleo fundido_entrada
	ret			;34de
L_34DF:
	call 00c1ch		;34df   ; -> nucleo paleta_negra
	call L_3472		;34e2
	ld hl,000a0h		;34e5   ; HL = desde (x, y) (copia_hmmm)
	ld de,04020h		;34e8   ; DE = a (x, y) (copia_hmmm)
	ld bc,08050h		;34eb   ; BC = ancho x alto (copia_hmmm)
	ld a,003h		;34ee   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;34f0   ; -> nucleo copia_hmmm
	ld hl,03786h		;34f3   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;34f6   ; -> nucleo copia_paleta_lista
	ld a,008h		;34f9   ; A = cuadros por paso (fundido_entrada)
	call 00d4fh		;34fb   ; -> nucleo fundido_entrada
	ret			;34fe
L_34FF:
	call 00c1ch		;34ff   ; -> nucleo paleta_negra
	call L_3472		;3502
	ld hl,00000h		;3505   ; HL = desde (x, y) (copia_hmmm)
	ld de,04020h		;3508   ; DE = a (x, y) (copia_hmmm)
	ld bc,08050h		;350b   ; BC = ancho x alto (copia_hmmm)
	ld a,003h		;350e   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;3510   ; -> nucleo copia_hmmm
	ld hl,037dfh		;3513   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;3516   ; -> nucleo copia_paleta_lista
	ld a,008h		;3519   ; A = cuadros por paso (fundido_entrada)
	call 00d4fh		;351b   ; -> nucleo fundido_entrada
	ret			;351e
L_351F:
	call 00c1ch		;351f   ; -> nucleo paleta_negra
	call L_3472		;3522
	ld hl,08050h		;3525   ; HL = desde (x, y) (copia_hmmm)
	ld de,04020h		;3528   ; DE = a (x, y) (copia_hmmm)
	ld bc,08050h		;352b   ; BC = ancho x alto (copia_hmmm)
	ld a,003h		;352e   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;3530   ; -> nucleo copia_hmmm
	ld hl,0380ah		;3533   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;3536   ; -> nucleo copia_paleta_lista
	ld a,008h		;3539   ; A = cuadros por paso (fundido_entrada)
	call 00d4fh		;353b   ; -> nucleo fundido_entrada
	ret			;353e
L_353F:
	ld hl,00000h		;353f
	ld bc,00080h		;3542
	ld d,001h		;3545   ; D = pagina (rect_lleno)
	xor a			;3547   ; A = byte de color (rect_lleno)
	call 006c3h		;3548   ; -> nucleo rect_lleno
	ld hl,0c880h		;354b   ; HL = desde (x, y) (copia_hmmm)
	ld de,01010h		;354e   ; DE = a (x, y) (copia_hmmm)
	ld bc,03850h		;3551   ; BC = ancho x alto (copia_hmmm)
	ld a,006h		;3554   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;3556   ; -> nucleo copia_hmmm
	ld hl,08080h		;3559   ; HL = desde (x, y) (copia_hmmm)
	ld de,05810h		;355c   ; DE = a (x, y) (copia_hmmm)
	ld bc,04828h		;355f   ; BC = ancho x alto (copia_hmmm)
	ld a,006h		;3562   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;3564   ; -> nucleo copia_hmmm
	ld hl,080a8h		;3567   ; HL = desde (x, y) (copia_hmmm)
	ld de,05848h		;356a   ; DE = a (x, y) (copia_hmmm)
	ld bc,04828h		;356d   ; BC = ancho x alto (copia_hmmm)
	ld a,006h		;3570   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;3572   ; -> nucleo copia_hmmm
	ret			;3575
L_3576:
	ld hl,037b1h		;3576   ; HL = la lista de colores (paleta_lista)
	call 00520h		;3579   ; -> nucleo paleta_lista
	ret			;357c
L_357D:
	ld hl,03705h		;357d   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;3580   ; -> nucleo copia_paleta_lista
	ld a,008h		;3583   ; A = cuadros por paso (fundido_salida)
	call 00d20h		;3585   ; -> nucleo fundido_salida
	call 00461h		;3588   ; -> nucleo limpia_pagina0
	ret			;358b
L_358C:
	call L_342D		;358c
	call 00461h		;358f   ; -> nucleo limpia_pagina0
	ret			;3592
L_3593:
	ld hl,0375eh		;3593   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;3596   ; -> nucleo copia_paleta_lista
	ld a,008h		;3599   ; A = cuadros por paso (fundido_salida)
	call 00d20h		;359b   ; -> nucleo fundido_salida
	call 00461h		;359e   ; -> nucleo limpia_pagina0
	ret			;35a1
L_35A2:
	ld hl,037b1h		;35a2   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;35a5   ; -> nucleo copia_paleta_lista
	ld a,008h		;35a8   ; A = cuadros por paso (fundido_salida)
	call 00d20h		;35aa   ; -> nucleo fundido_salida
	call 00461h		;35ad   ; -> nucleo limpia_pagina0
	ret			;35b0
L_35B1:
	ld hl,03733h		;35b1   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;35b4   ; -> nucleo copia_paleta_lista
	ld a,008h		;35b7   ; A = cuadros por paso (fundido_salida)
	call 00d20h		;35b9   ; -> nucleo fundido_salida
	call 00461h		;35bc   ; -> nucleo limpia_pagina0
	ret			;35bf
L_35C0:
	ld hl,03786h		;35c0   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;35c3   ; -> nucleo copia_paleta_lista
	ld a,008h		;35c6   ; A = cuadros por paso (fundido_salida)
	call 00d20h		;35c8   ; -> nucleo fundido_salida
	call 00461h		;35cb   ; -> nucleo limpia_pagina0
	ret			;35ce
L_35CF:
	ld hl,037dfh		;35cf   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;35d2   ; -> nucleo copia_paleta_lista
	ld a,008h		;35d5   ; A = cuadros por paso (fundido_salida)
	call 00d20h		;35d7   ; -> nucleo fundido_salida
	call 00461h		;35da   ; -> nucleo limpia_pagina0
	ret			;35dd
L_35DE:
	ld hl,0380ah		;35de   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;35e1   ; -> nucleo copia_paleta_lista
	ld a,008h		;35e4   ; A = cuadros por paso (fundido_salida)
	call 00d20h		;35e6   ; -> nucleo fundido_salida
	call 00461h		;35e9   ; -> nucleo limpia_pagina0
	ret			;35ec
L_35ED:
	ld hl,03838h		;35ed   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;35f0   ; -> nucleo copia_paleta_lista
	ld a,008h		;35f3   ; A = cuadros por paso (fundido_salida)
	call 00d20h		;35f5   ; -> nucleo fundido_salida
	call 00461h		;35f8   ; -> nucleo limpia_pagina0
	ret			;35fb
zoom_empieza:		; Efecto a cero: paso 0, cuadro 0, esperas 2 y 3, en marcha (0xC948 = 1), paleta de 0x3838
	xor a			;35fc   ; 0
	ld (0c94fh),a		;35fd   ; 0xC94F
	ld (0c949h),a		;3600   ; el cuadro de animacion
	ld a,002h		;3603   ; cada 2 cuadros
	ld (0c94ah),a		;3605
	xor a			;3608   ; 0
	ld (0c94bh),a		;3609   ; el paso
	ld a,003h		;360c   ; cada 3 cuadros
	ld (0c94ch),a		;360e
	ld a,001h		;3611   ; en marcha
	ld (0c948h),a		;3613
	ld hl,03838h		;3616   ; HL = la lista de colores (paleta_lista)
	call 00520h		;3619   ; -> nucleo paleta_lista | al VDP
	ret			;361c
L_361D:
	xor a			;361d
	ld (0c94dh),a		;361e
	call zoom_anima		;3621
	call L_36AD		;3624
	ret			;3627
zoom_cuadro:		; Un cuadro del efecto que se acerca (0xC94B pasos): anima (0x3695), avanza (0x3677) y, si toca, copia la imagen cada vez mas grande desde el centro
	xor a			;3628   ; 0
	ld (0c94dh),a		;3629   ; 0xC94D = 0: no toca pintar
	call zoom_anima		;362c   ; el cuadro de la animacion
	call zoom_paso		;362f   ; el paso
	ld a,(0c94dh)		;3632   ; toca pintar?
	or a			;3635
	ret z			;3636
	call L_36DE		;3637   ; borra
	ld a,(0c94bh)		;363a   ; el paso...
	add a,a			;363d   ; ...* 2 hacia fuera...
	neg		;363e
	add a,0a4h		;3640   ; ...desde x = 0xA4
	ld h,a			;3642
	ld a,(0c94bh)		;3643   ; lo mismo para el destino
	add a,a			;3646
	neg		;3647
	add a,064h		;3649   ; desde x = 0x64
	ld d,a			;364b
	ld a,(0c94bh)		;364c   ; la y
	add a,a			;364f
	neg		;3650
	add a,0c4h		;3652   ; desde y = 0xC4
	ld l,a			;3654
	ld a,(0c94bh)		;3655
	add a,a			;3658
	neg		;3659
	add a,044h		;365b
	ld e,a			;365d
	ld a,(0c94bh)		;365e
	add a,a			;3661
	ld b,a			;3662
	add a,a			;3663
	add a,b			;3664
	add a,014h		;3665
	ld b,a			;3667
	ld a,(0c94bh)		;3668
	ld c,a			;366b
	add a,a			;366c
	add a,c			;366d
	add a,01ah		;366e
	ld c,a			;3670   ; BC = ancho x alto (copia_hmmm)
	ld a,003h		;3671   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;3673   ; -> nucleo copia_hmmm
	ret			;3676
zoom_paso:		; Cada 3 cuadros un paso mas (hasta 18); en cada paso, pintar (0x36A7)
	ld hl,0c94ch		;3677   ; la cuenta
	dec (hl)			;367a
	ret nz			;367b
	ld (hl),003h		;367c   ; otra vez 3
	ld hl,0c94bh		;367e   ; el paso
	inc (hl)			;3681   ; uno mas
	ld a,(hl)			;3682
	cp 012h		;3683   ; 18: acabado
	jr nc,L_368B		;3685
	call L_36A7		;3687   ; toca pintar
	ret			;368a
L_368B:
	xor a			;368b
	ld (0c948h),a		;368c
	ld a,001h		;368f
	ld (0c94fh),a		;3691
	ret			;3694
zoom_anima:		; Cada 2 cuadros el cuadro de animacion siguiente (0, 1, 2, 0...)
	ld hl,0c94ah		;3695   ; la cuenta
	dec (hl)			;3698
	ret nz			;3699
	ld (hl),002h		;369a   ; otra vez 2
	ld hl,0c949h		;369c   ; el cuadro
	ld a,(hl)			;369f
	inc a			;36a0   ; el siguiente
	cp 003h		;36a1   ; 3: vuelta al 0
	jr c,L_36A6		;36a3
	xor a			;36a5   ; 0
L_36A6:
	ld (hl),a			;36a6
L_36A7:
	ld a,001h		;36a7
	ld (0c94dh),a		;36a9
	ret			;36ac
L_36AD:
	ld a,(0c94dh)		;36ad
	or a			;36b0
	ret z			;36b1
	call zoom_pieza		;36b2
	ld a,002h		;36b5   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;36b7   ; -> nucleo copia_hmmm
	ret			;36ba
zoom_pieza:		; HL, DE, BC de la pieza: si 0xC94F = 0, (0xD4, 0x44) a (0x44, 0x64), 26 x 20; si no, (0xD0, 0x40) a (0x40, 0x60), 32 x 32
	ld a,(0c94fh)		;36bb   ; cual
	or a			;36be
	ld hl,044d4h		;36bf   ; desde
	ld de,06444h		;36c2   ; a
	ld bc,0141ah		;36c5   ; tamano
	jr z,zoom_cuadro_x		;36c8
	ld hl,040d0h		;36ca   ; la otra
	ld de,06040h		;36cd   ; a
	ld bc,02020h		;36d0   ; 32 x 32
zoom_cuadro_x:		; H + cuadro * 32
	ld a,(0c949h)		;36d3   ; el cuadro
	add a,a			;36d6   ; * 32
	add a,a			;36d7
	add a,a			;36d8
	add a,a			;36d9
	add a,a			;36da
	add a,h			;36db   ; + H
	ld h,a			;36dc
	ret			;36dd
L_36DE:
	call zoom_fuente		;36de
	ld de,0a0c0h		;36e1   ; DE = a (x, y) (copia_hmmm)
	ld a,00eh		;36e4   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;36e6   ; -> nucleo copia_hmmm
	ret			;36e9
zoom_fuente:		; HL = (0x40 + cuadro * 32, 0xD0), BC = 32 x 32: el cuadro de la animacion en la pagina de las piezas
	ld a,(0c949h)		;36ea   ; el cuadro
	add a,a			;36ed   ; * 32
	add a,a			;36ee
	add a,a			;36ef
	add a,a			;36f0
	add a,a			;36f1
	ld hl,040d0h		;36f2   ; desde (0x40, 0xD0)
	add a,h			;36f5   ; + el cuadro
	ld h,a			;36f6
	ld bc,02020h		;36f7   ; 32 x 32
	ret			;36fa

; ----------------------------------------------------------------------
; DATOS textos_escena_d3: Paletas, ventanas (11 bytes para lee_ventana) y los
;   textos de la conversacion de esta escena (0x38B8, 0x38F2, 0x3943, 0x395D,
;   0x3979, 0x3999, 0x3A28, 0x3A4F, 0x3A78, 0x3BFE, 0x3C7B, 0x3D17, 0x3E62,
;   0x3E95...), con sus ordenes 0xFF
;   0x36fb..0x6127  (10796 bytes)
DATA_textos_escena_d3:
	defb 001h,077h,007h,002h,070h,007h,003h,007h,005h,0ffh,001h,077h,007h,002h,070h,007h	; 36fb  .w..p......w..p.
	defb 003h,007h,004h,004h,030h,000h,005h,064h,006h,006h,023h,002h,007h,064h,005h,008h	; 370b  ....0..d..#..d..
	defb 033h,003h,009h,053h,003h,00ah,020h,000h,00bh,034h,003h,00ch,031h,003h,00dh,001h	; 371b  3..S.. ..4..1...
	defb 000h,00eh,055h,004h,00fh,000h,000h,0ffh,001h,077h,007h,002h,070h,007h,003h,007h	; 372b  ..U......w..p...
	defb 004h,005h,076h,007h,006h,064h,005h,007h,074h,005h,008h,043h,003h,009h,042h,002h	; 373b  ..v..d..t..C..B.
	defb 00ah,010h,000h,00bh,064h,004h,00ch,032h,002h,00dh,043h,003h,00eh,031h,001h,00fh	; 374b  ....d..2..C..1..
	defb 000h,000h,0ffh,001h,077h,007h,002h,070h,007h,003h,007h,004h,006h,075h,006h,007h	; 375b  ....w..p.....u..
	defb 074h,005h,008h,054h,004h,009h,052h,003h,00ah,020h,001h,00bh,043h,003h,00ch,032h	; 376b  t..T..R.. ..C..2
	defb 002h,00dh,052h,003h,00eh,041h,002h,00fh,000h,000h,0ffh,001h,077h,007h,002h,070h	; 377b  ..R..A......w..p
	defb 007h,003h,007h,004h,005h,064h,004h,006h,075h,006h,007h,063h,004h,008h,054h,004h	; 378b  .....d..u..c..T.
	defb 009h,042h,002h,00ah,010h,000h,00bh,064h,005h,00ch,032h,002h,00dh,053h,003h,00eh	; 379b  .B.....d..2..S..
	defb 031h,001h,00fh,000h,000h,0ffh,001h,077h,007h,002h,070h,007h,003h,007h,004h,004h	; 37ab  1......w..p.....
	defb 051h,001h,005h,075h,007h,006h,077h,007h,007h,074h,006h,008h,064h,006h,009h,063h	; 37bb  Q..u..w..t..d..c
	defb 004h,00ah,020h,001h,00bh,017h,003h,00ch,041h,003h,00dh,003h,001h,00eh,043h,004h	; 37cb  .. .....A.....C.
	defb 00fh,000h,000h,0ffh,001h,077h,007h,002h,070h,007h,003h,007h,004h,004h,075h,006h	; 37db  .....w..p.....u.
	defb 006h,075h,006h,007h,074h,005h,008h,052h,003h,009h,041h,002h,00ah,030h,001h,00bh	; 37eb  .u..t..R..A..0..
	defb 022h,002h,00ch,044h,004h,00dh,055h,005h,00eh,065h,005h,00fh,000h,000h,0ffh,001h	; 37fb  "..D..U..e......
	defb 077h,007h,002h,070h,007h,003h,007h,004h,004h,076h,007h,005h,054h,004h,006h,075h	; 380b  w..p.....v..T..u
	defb 006h,007h,064h,004h,008h,053h,003h,009h,042h,002h,00ah,031h,001h,00bh,076h,006h	; 381b  ..d..S..B..1..v.
	defb 00ch,021h,001h,00dh,032h,002h,00eh,043h,003h,00fh,000h,000h,0ffh,001h,077h,007h	; 382b  .!..2..C......w.
	defb 002h,070h,007h,003h,007h,004h,005h,050h,004h,006h,075h,007h,007h,075h,006h,008h	; 383b  .p.....P..u..u..
	defb 056h,005h,009h,051h,002h,00ah,030h,001h,00bh,024h,001h,00ch,023h,002h,00dh,026h	; 384b  V..Q..0..$..#..&
	defb 003h,00eh,002h,001h,00fh,000h,000h,0ffh,001h,077h,007h,002h,070h,007h,003h,007h	; 385b  .........w..p...
	defb 004h,004h,020h,000h,005h,053h,005h,006h,012h,001h,007h,053h,004h,008h,022h,002h	; 386b  .. ..S.....S..".
	defb 009h,042h,002h,00ah,010h,000h,00bh,023h,002h,00ch,020h,002h,00dh,000h,000h,00eh	; 387b  .B.....#.. .....
	defb 043h,004h,00fh,000h,000h,0ffh,0ffh,007h,00ah,0ffh,01fh,002h,0ffh,00ah,001h,000h	; 388b  C...............
	defb 0f0h,08eh,07eh,07fh,08fh,0fch,09bh,083h,0fch,088h,0e7h,0e7h,0e7h,0ffh,004h,0e7h	; 389b  ..~.............
	defb 0b6h,0ech,0beh,0fch,0e7h,0e7h,0e7h,0f1h,0ffh,002h,060h,0ffh,000h,0ffh,020h,003h	; 38ab  ..........`... .
	defb 0ffh,01fh,001h,0ffh,00ah,000h,000h,0ffh,009h,0f0h,0e7h,0e7h,0e7h,07ah,07eh,092h	; 38bb  .............z~.
	defb 079h,0fch,0e7h,0e7h,0e7h,0ffh,002h,030h,0ffh,020h,002h,0aeh,0d2h,0abh,0e7h,0ffh	; 38cb  y......0. ......
	defb 002h,020h,0c9h,0e1h,0beh,0fch,0bfh,0ech,0ffh,020h,003h,0e5h,0f1h,0ffh,020h,001h	; 38db  . ....... .... .
	defb 0ffh,002h,050h,0ffh,009h,0ffh,000h,0ffh,01fh,002h,0ffh,00ah,001h,000h,0f0h,000h	; 38eb  ..P.............
	defb 078h,075h,086h,07fh,092h,0aah,083h,087h,08dh,075h,077h,0fah,07dh,08ch,09fh,083h	; 38fb  xu.......uw.}...
	defb 07fh,079h,0fch,09fh,079h,09ah,0a1h,087h,08dh,0ffh,002h,030h,0ffh,001h,091h,0a1h	; 390b  .y..y......0....
	defb 087h,076h,089h,0fah,088h,089h,096h,078h,091h,0fch,077h,086h,075h,088h,075h,099h	; 391b  .v.....x..w.u.u.
	defb 076h,083h,0fch,088h,0fbh,0ffh,001h,0b6h,0ech,0beh,0fch,001h,002h,0e7h,0e7h,0e7h	; 392b  v...............
	defb 0f1h,0ffh,002h,060h,0ffh,009h,0ffh,000h,0ffh,020h,003h,0ffh,01fh,001h,0ffh,00ah	; 393b  ...`..... ......
	defb 000h,000h,0f0h,001h,002h,0e5h,0e7h,0e7h,0e7h,0f1h,0ffh,020h,001h,0ffh,002h,060h	; 394b  ........... ...`
	defb 0ffh,000h,0ffh,009h,0ffh,01fh,002h,0f0h,0ffh,004h,0fah,087h,0fch,076h,075h,076h	; 395b  .............vuv
	defb 07dh,087h,083h,0fch,0e5h,0e5h,0f1h,0ffh,002h,060h,0ffh,009h,0ffh,000h,0ffh,007h	; 396b  }........`......
	defb 00ch,0ffh,020h,003h,0ffh,01fh,001h,0f0h,0e7h,0e7h,0e7h,09fh,079h,09ah,0a1h,0e7h	; 397b  .. .........y...
	defb 0e7h,0e7h,0f1h,0ffh,020h,001h,0ffh,002h,080h,0ffh,007h,008h,0ffh,000h,0ffh,01fh	; 398b  .... ...........
	defb 002h,0ffh,00ah,001h,000h,0ffh,009h,0f0h,099h,079h,09eh,076h,0fbh,0ffh,002h,030h	; 399b  .........y.v...0
	defb 0ffh,004h,0fah,09fh,083h,07fh,079h,0fch,078h,092h,077h,08ch,076h,07fh,088h,09fh	; 39ab  ......y.x.w.v...
	defb 09dh,083h,0ffh,001h,003h,004h,0a0h,076h,095h,086h,097h,09eh,076h,0fbh,0ffh,001h	; 39bb  .......v....v...
	defb 0feh,074h,08ch,075h,092h,09fh,07fh,075h,005h,006h,0a0h,0e7h,0e7h,0e7h,0ffh,002h	; 39cb  .t.u...u........
	defb 080h,0ffh,009h,0feh,09fh,083h,07fh,08ch,007h,0a0h,07ah,075h,083h,07dh,087h,0a0h	; 39db  ..........zu.}..
	defb 0fah,008h,009h,080h,09ch,079h,096h,07fh,09dh,0a1h,0fah,0ffh,002h,030h,0ffh,001h	; 39eb  .....y.......0..
	defb 003h,004h,0a0h,088h,07bh,07fh,083h,07dh,087h,08dh,0fah,074h,09ch,00ah,00bh,086h	; 39fb  ....{..}...t....
	defb 0fch,08dh,081h,075h,079h,075h,083h,0fch,0aah,083h,08ch,0ffh,001h,083h,0fch,079h	; 3a0b  ...uyu.........y
	defb 09ah,088h,0e7h,0e7h,0e7h,0f1h,0ffh,002h,080h,0ffh,009h,0ffh,000h,0ffh,009h,0ffh	; 3a1b  ................
	defb 020h,003h,0ffh,01fh,001h,0ffh,00ah,000h,000h,0f0h,0afh,0d4h,08ch,005h,006h,089h	; 3a2b   ...............
	defb 0e7h,0e7h,0e7h,0ffh,002h,040h,088h,089h,079h,0fch,0e5h,0f1h,0ffh,020h,001h,0ffh	; 3a3b  .....@..y.... ..
	defb 002h,060h,0ffh,000h,0ffh,01fh,002h,0ffh,00ah,001h,000h,0ffh,009h,0f0h,080h,090h	; 3a4b  .`..............
	defb 0fch,086h,08dh,0ffh,002h,030h,055h,050h,000h,092h,077h,089h,07eh,079h,08ch,091h	; 3a5b  .....0UP..w.~y..
	defb 0fch,09ch,0e7h,0e7h,0e7h,0f1h,0ffh,002h,0a0h,0ffh,009h,0ffh,000h,0ffh,00ah,000h	; 3a6b  ................
	defb 000h,0ffh,01fh,002h,0f0h,074h,08ch,07dh,09eh,0fah,0ffh,002h,030h,00ch,00dh,08ch	; 3a7b  .....t.}....0...
	defb 00eh,00fh,07ah,0a1h,07dh,076h,08dh,010h,011h,089h,083h,0aah,07fh,086h,075h,083h	; 3a8b  ..z.}v........u.
	defb 0fbh,0ffh,002h,050h,0ffh,001h,0feh,00ch,09eh,0a1h,086h,0fch,08dh,0e7h,0e7h,0e7h	; 3a9b  ...P............
	defb 012h,0b5h,0ach,013h,014h,0d2h,0e0h,0b2h,0b1h,0b4h,0adh,089h,099h,09ch,015h,016h	; 3aab  ................
	defb 017h,0ffh,001h,018h,019h,0d4h,0bch,01ah,01bh,01ch,08ch,01dh,01eh,01fh,020h,0b1h	; 3abb  .............. .
	defb 0e0h,0adh,0bdh,0ach,08ch,021h,022h,079h,0fch,0ffh,001h,076h,09fh,07eh,089h,088h	; 3acb  .....!"y...v.~..
	defb 0aah,086h,075h,083h,0fbh,0ffh,002h,0a0h,0ffh,001h,0ffh,009h,0feh,0abh,0cch,0d2h	; 3adb  ..u.............
	defb 0b0h,0a0h,08dh,07fh,0fch,095h,087h,080h,09ch,00eh,00fh,023h,012h,086h,0fch,08dh	; 3aeb  ...........#....
	defb 023h,024h,0b3h,0d8h,025h,086h,0fch,08ch,0ffh,001h,00eh,00fh,07ah,0a9h,076h,026h	; 3afb  #$..%.......z.v&
	defb 089h,07fh,08ch,07ah,0fch,0a0h,07ch,080h,0fch,0aah,086h,075h,083h,0fbh,0ffh,002h	; 3b0b  ...z..|....u....
	defb 030h,0ffh,001h,0feh,07fh,079h,07fh,0ffh,002h,030h,0b2h,0d4h,0cbh,0d2h,0d8h,08ch	; 3b1b  0....y...0......
	defb 0c8h,0fch,0adh,0b2h,0d8h,083h,084h,08dh,084h,079h,0fch,0aah,083h,0fbh,0ffh,002h	; 3b2b  .........y......
	defb 030h,0ffh,001h,092h,0aah,083h,07bh,084h,079h,0fch,0aah,083h,027h,028h,079h,09ah	; 3b3b  0.....{.y...'(y.
	defb 08ch,0fah,00eh,00fh,0cfh,0adh,0ach,0a0h,096h,07bh,09eh,0a1h,086h,0fch,0ffh,001h	; 3b4b  .........{......
	defb 075h,083h,08ch,083h,0fch,0fbh,0ffh,002h,080h,0ffh,009h,0feh,083h,0fch,09dh,096h	; 3b5b  u...............
	defb 079h,0fch,029h,077h,096h,085h,079h,08ah,0fah,078h,082h,09eh,07fh,075h,02ah,02bh	; 3b6b  y.)w..y..x...u*+
	defb 0e7h,0e7h,0e7h,0ffh,002h,060h,0ffh,001h,0feh,02ch,02dh,0fah,0ffh,002h,030h,00ch	; 3b7b  .....`...,-...0.
	defb 00dh,08ch,02eh,01eh,012h,089h,0b3h,0ach,0b5h,0fch,0ach,0bdh,0b1h,088h,02fh,0b1h	; 3b8b  ............../.
	defb 079h,0fch,078h,087h,080h,0fch,09dh,086h,0ffh,001h,075h,083h,0e7h,0e7h,0e7h,0ffh	; 3b9b  y.x.......u.....
	defb 002h,030h,030h,031h,032h,0b1h,0fch,08ch,033h,034h,089h,079h,079h,09ch,035h,036h	; 3bab  .0012...34.yy.56
	defb 083h,0fch,0aah,083h,08ch,083h,0fch,0fbh,0ffh,002h,060h,0ffh,001h,0feh,09fh,09dh	; 3bbb  ..........`.....
	defb 09fh,09dh,08dh,074h,081h,0aah,086h,075h,083h,0e7h,0e7h,0e7h,0ffh,002h,030h,082h	; 3bcb  ...t...u......0.
	defb 07fh,086h,0fah,074h,08ch,014h,087h,0fch,096h,07fh,0fch,093h,083h,0ffh,001h,02ah	; 3bdb  ...t...........*
	defb 02bh,079h,0fch,08dh,07fh,09bh,08dh,07fh,0fch,095h,083h,0f1h,0ffh,002h,0a0h,0ffh	; 3beb  +y..............
	defb 009h,0ffh,000h,0ffh,020h,00ah,0ffh,01fh,001h,0ffh,00ah,000h,000h,0f0h,082h,09dh	; 3bfb  .... ...........
	defb 079h,0fch,0ffh,020h,00bh,0b7h,0bfh,0e1h,0bbh,02ah,02bh,0ffh,020h,00ah,0e5h,0e7h	; 3c0b  y.. .....*+. ...
	defb 0e7h,0e7h,0ffh,001h,0feh,0bdh,0b1h,012h,08ch,06fh,062h,069h,0a0h,0b2h,0d4h,0cbh	; 3c1b  .........obi....
	defb 0d2h,0d8h,08ch,074h,097h,085h,09bh,037h,038h,087h,07dh,0fch,07bh,08eh,08ch,0ffh	; 3c2b  ...t...78.}.{...
	defb 001h,076h,084h,089h,080h,09bh,079h,077h,0fah,039h,03ah,097h,0b3h,0ach,0b5h,0fch	; 3c3b  .v....yw.9:.....
	defb 0ach,0a0h,0b9h,0adh,0b5h,07fh,0fah,076h,084h,079h,0fch,09fh,079h,09ah,0ffh,001h	; 3c4b  .......v.y..y...
	defb 02eh,01eh,032h,0b1h,0fch,0fah,030h,031h,032h,0b1h,0fch,0a0h,076h,077h,085h,07ch	; 3c5b  ..2...012...vw.|
	defb 086h,075h,07bh,0e7h,0e7h,0e7h,0e5h,0f1h,0ffh,020h,001h,0ffh,002h,080h,0ffh,000h	; 3c6b  .u{...... ......
	defb 0ffh,009h,0ffh,01fh,002h,0f0h,082h,076h,083h,0fch,0fah,0ffh,004h,0ffh,002h,030h	; 3c7b  .......v.......0
	defb 03bh,07fh,08dh,078h,096h,075h,083h,0fch,07fh,083h,079h,0e5h,0ffh,002h,040h,0ffh	; 3c8b  ...x.u....y...@.
	defb 001h,0feh,082h,07fh,086h,0b7h,0bfh,0e1h,0bbh,0deh,0ech,03ch,03dh,08ch,083h,095h	; 3c9b  ...........<=...
	defb 0fah,00ch,00dh,03eh,079h,09ah,0cfh,0adh,0b6h,0dfh,0adh,088h,0ffh,001h,03fh,040h	; 3cab  ...>y.........?@
	defb 041h,079h,0fch,074h,085h,095h,09ah,09dh,083h,0fbh,0ffh,002h,040h,0ffh,001h,0feh	; 3cbb  Ay.t........@...
	defb 082h,08ch,0bbh,0e0h,0adh,042h,089h,043h,044h,080h,09ch,08ch,079h,0fch,0fah,09fh	; 3ccb  .....B.CD...y...
	defb 09dh,09fh,09dh,08ch,045h,046h,07fh,086h,075h,083h,0ffh,002h,030h,0ffh,001h,0ffh	; 3cdb  ....EF..u...0...
	defb 007h,00ch,0ffh,020h,00bh,0f2h,0c6h,0d1h,0d8h,0b3h,0d8h,0b6h,0dfh,0bah,0ach,0d8h	; 3ceb  ... ............
	defb 0e7h,0c6h,0fdh,0d5h,0b6h,0fch,0dch,0b2h,0beh,0e7h,0bbh,0ech,0cbh,0f3h,0ffh,020h	; 3cfb  ...............
	defb 001h,0fbh,0ffh,002h,0a0h,0ffh,007h,008h,0ffh,009h,0ffh,000h,0ffh,01fh,002h,0ffh	; 3d0b  ................
	defb 00ah,000h,000h,0f0h,047h,08ch,0ffh,020h,002h,0c7h,0fdh,0beh,0d5h,0c5h,0fch,0e1h	; 3d1b  ....G.. ........
	defb 0bbh,0e7h,0c9h,0e1h,0beh,0fch,0bfh,0ech,0ffh,020h,001h,0a0h,0d2h,0ech,0bah,0fch	; 3d2b  ......... ......
	defb 0ech,087h,080h,09ch,054h,037h,08ch,0ffh,001h,03fh,040h,041h,0bbh,0ech,0cbh,0fbh	; 3d3b  ....T7...?@A....
	defb 0ffh,002h,080h,0ffh,009h,0feh,0d5h,0c8h,0fch,0e1h,0beh,0aeh,040h,079h,09ah,08dh	; 3d4b  ............@y..
	defb 0ffh,002h,030h,047h,0fah,0c7h,0fdh,0beh,0d5h,0c5h,0fch,0e1h,0bbh,0e7h,0c9h,0e1h	; 3d5b  ..0G............
	defb 0beh,0fch,0bfh,0ech,0ffh,002h,060h,0ffh,001h,0ach,0bdh,0fch,0d8h,014h,0aeh,040h	; 3d6b  ......`........@
	defb 0fah,019h,014h,01dh,01bh,040h,079h,09ah,08dh,0ffh,002h,030h,09fh,083h,07fh,0ffh	; 3d7b  .....@y....0....
	defb 020h,002h,0aeh,0d2h,0abh,0e7h,0c9h,0e1h,0beh,0fch,0bfh,0ech,0ffh,020h,001h,0ffh	; 3d8b   ............ ..
	defb 002h,060h,0ffh,001h,022h,048h,01dh,049h,040h,0fah,0b8h,0ach,0b6h,0d8h,04ah,049h	; 3d9b  .`.."H.I@.....JI
	defb 040h,079h,09ah,08dh,0ffh,002h,030h,0ffh,020h,002h,0b6h,0fch,0dch,0cah,0ech,0ffh	; 3dab  @y....0. .......
	defb 020h,001h,0ffh,002h,060h,0ffh,001h,082h,07fh,086h,038h,0bah,0ach,04bh,049h,040h	; 3dbb   ...`.....8..KI@
	defb 079h,09ah,08dh,0ffh,002h,030h,078h,092h,077h,0fah,0ffh,007h,00eh,0ffh,020h,002h	; 3dcb  y....0x.w..... .
	defb 0ffh,004h,0ffh,007h,008h,0ffh,020h,001h,0fbh,0ffh,002h,0a0h,0ffh,009h,0feh,0c3h	; 3ddb  ...... .........
	defb 0c8h,0fch,0b6h,0c5h,0fch,0d3h,0b7h,0b2h,089h,074h,0aah,083h,0c2h,0afh,0e7h,0abh	; 3deb  .........t......
	defb 0b0h,0fch,0bdh,0fch,0cbh,0b4h,0fch,0d5h,0beh,0fch,0b2h,086h,0fch,0ffh,001h,04ch	; 3dfb  ...............L
	defb 04dh,03ch,03dh,0fah,0ffh,002h,030h,082h,08ch,008h,0fah,0b2h,0d4h,0cbh,0d2h,0d8h	; 3e0b  M<=...0.........
	defb 089h,076h,085h,0aah,083h,0e7h,0e7h,0e7h,0ffh,002h,060h,0ffh,001h,0feh,0c7h,0fdh	; 3e1b  .v........`.....
	defb 0d4h,0b7h,0beh,0d5h,0ach,0b0h,0fah,0b2h,0fch,0d1h,0b7h,0c3h,0b7h,0bbh,088h,087h	; 3e2b  ................
	defb 0fch,086h,0fch,09fh,079h,0fch,012h,08ch,04eh,032h,04fh,079h,0fch,0ffh,001h,07eh	; 3e3b  ....y...N2Oy...~
	defb 07ch,08dh,0fch,09dh,086h,075h,083h,07eh,088h,079h,08ch,07dh,087h,083h,0fch,0f1h	; 3e4b  |....u.~.y.}....
	defb 0ffh,002h,080h,0ffh,009h,0ffh,000h,0ffh,007h,00ch,0ffh,020h,003h,0ffh,01fh,001h	; 3e5b  ........... ....
	defb 0f0h,0abh,0b0h,0fch,0bdh,0fch,0cbh,0b4h,0fch,0d5h,0beh,0fch,0b2h,0e7h,0e7h,0e7h	; 3e6b  ................
	defb 0ffh,002h,030h,0ffh,020h,002h,0b2h,0d4h,0cbh,0d2h,0d8h,0ffh,020h,003h,0e5h,0f1h	; 3e7b  ..0. ....... ...
	defb 0ffh,020h,001h,0ffh,002h,080h,0ffh,009h,0ffh,000h,0ffh,007h,008h,0ffh,01fh,002h	; 3e8b  . ..............
	defb 0ffh,00ah,002h,000h,0f0h,074h,08ch,07dh,09eh,0fah,09fh,083h,07fh,08dh,0cbh,000h	; 3e9b  .....t.}........
	defb 083h,0fch,0aah,083h,0fbh,0ffh,002h,030h,07fh,0fch,08fh,0fch,0a1h,08ch,001h,002h	; 3eab  .......0........
	defb 089h,0e7h,0e7h,0e7h,0ffh,002h,040h,0ffh,001h,082h,07fh,086h,0fah,0b6h,0fch,0dch	; 3ebb  ......@.........
	defb 0cah,0ech,089h,0e6h,0f1h,0ffh,002h,080h,0ffh,009h,0ffh,000h,0ffh,020h,003h,0ffh	; 3ecb  ............. ..
	defb 01fh,001h,0ffh,00ah,003h,000h,0f0h,0b6h,0fch,0dch,0cah,0ech,083h,0fch,0aah,086h	; 3edb  ................
	defb 0e6h,0e5h,0f1h,0ffh,020h,001h,0ffh,002h,050h,0ffh,009h,0ffh,000h,0ffh,00ah,002h	; 3eeb  .... ...P.......
	defb 000h,0ffh,01fh,002h,0f0h,082h,076h,083h,0fch,0fah,0b6h,0fch,0dch,0cah,0ech,083h	; 3efb  ......v.........
	defb 0fch,0fbh,0ffh,002h,030h,0ffh,020h,002h,0b6h,0fch,0dch,0cah,0ech,0e7h,0d5h,0d4h	; 3f0b  ....0. .........
	defb 0ach,0d8h,0ffh,020h,001h,003h,004h,0fbh,0ffh,001h,08ch,084h,08ch,0ffh,002h,030h	; 3f1b  ... ...........0
	defb 0ffh,007h,00eh,0b6h,0fch,0dch,0cah,0ech,0e7h,0b6h,0ech,0beh,0fch,0e7h,0e7h,0e7h	; 3f2b  ................
	defb 0ffh,002h,080h,0ffh,007h,008h,0ffh,009h,0feh,005h,006h,0fah,09fh,083h,07fh,08dh	; 3f3b  ................
	defb 092h,083h,0fch,007h,07bh,0e7h,0e7h,0e7h,079h,07ch,083h,0fch,07fh,08ch,0ach,0bdh	; 3f4b  ....{...y|......
	defb 0fch,0d8h,008h,0aeh,009h,0ffh,001h,001h,002h,00ah,0fbh,0ffh,002h,060h,0ffh,001h	; 3f5b  .............`..
	defb 0feh,0b6h,0fch,0dch,0cah,0ech,08dh,00bh,00ch,00ah,00dh,009h,00eh,087h,07fh,086h	; 3f6b  ................
	defb 00fh,0fah,0c7h,0fdh,0beh,0d5h,0c5h,0fch,0e1h,0bbh,08ch,0ffh,001h,010h,011h,087h	; 3f7b  ................
	defb 07fh,086h,08dh,083h,09ah,075h,086h,075h,083h,0fbh,0ffh,002h,0a0h,0ffh,009h,0feh	; 3f8b  .....u.u........
	defb 09fh,083h,07fh,08dh,0b6h,0fch,0dch,0cah,0ech,08ch,012h,07fh,07eh,089h,0cah,0d2h	; 3f9b  ............~...
	defb 0e0h,0adh,07eh,09dh,013h,014h,08ch,0ffh,001h,077h,079h,0fch,078h,089h,0fah,093h	; 3fab  ..~......wy.x...
	defb 083h,07eh,09dh,086h,075h,083h,0fbh,0ffh,002h,060h,0ffh,001h,0feh,013h,014h,089h	; 3fbb  .~..u....`......
	defb 08dh,015h,079h,0fch,09fh,08ch,014h,089h,08dh,088h,075h,0fah,0ffh,002h,030h,088h	; 3fcb  ..y.......u...0.
	defb 089h,079h,079h,0fch,074h,0aah,083h,0fbh,0ffh,002h,040h,0ffh,001h,0feh,007h,075h	; 3fdb  .yy.t.....@....u
	defb 09fh,083h,07fh,08ch,087h,07eh,0fch,07eh,09dh,083h,016h,08dh,082h,0a1h,088h,013h	; 3feb  .....~.~........
	defb 014h,089h,07fh,083h,0fch,075h,089h,0ffh,001h,08eh,079h,09dh,086h,075h,0aah,083h	; 3ffb  .....u....y..u..
	defb 0e7h,0e7h,0e7h,0ffh,002h,0a0h,0ffh,009h,0feh,0e7h,0e7h,0e7h,017h,081h,083h,0fch	; 400b  ................
	defb 0aah,083h,099h,0fbh,092h,075h,018h,079h,0fch,019h,01ah,07fh,086h,075h,083h,0fbh	; 401b  .....u.y.....u..
	defb 0ffh,002h,040h,0ffh,001h,00fh,08ch,01bh,01ch,0a0h,076h,07ch,0fah,0b6h,0fch,0dch	; 402b  ..@.......v|....
	defb 0cah,0ech,089h,01dh,092h,096h,09ah,09dh,088h,079h,0fch,09ah,0fah,09fh,083h,07fh	; 403b  .........y......
	defb 08dh,0ffh,001h,001h,002h,0a0h,01eh,01fh,07eh,081h,099h,076h,087h,0fah,097h,0aah	; 404b  ........~..v....
	defb 07ah,089h,088h,0aah,086h,079h,0fch,0a1h,08dh,0fch,0aah,083h,0fbh,0ffh,002h,080h	; 405b  z....y..........
	defb 0ffh,001h,0feh,07fh,079h,07fh,0fah,09fh,083h,07fh,08ch,082h,0a1h,088h,07eh,07eh	; 406b  ....y.........~~
	defb 097h,079h,088h,017h,020h,096h,088h,079h,0fch,07bh,08dh,0ffh,001h,085h,085h,0fch	; 407b  .y.. ..y.{......
	defb 079h,088h,079h,0aah,083h,0e7h,0e7h,0e7h,0f1h,0ffh,002h,0a0h,0ffh,009h,0ffh,000h	; 408b  y.y.............
	defb 0ffh,01fh,002h,0ffh,00ah,001h,000h,0f0h,0ffh,004h,0fah,078h,092h,077h,083h,0fch	; 409b  ...........x.w..
	defb 0aah,0e6h,0e6h,0ffh,002h,030h,078h,092h,077h,079h,0fch,074h,09ah,09fh,09dh,083h	; 40ab  .....0x.wy.t....
	defb 08ch,083h,0fch,0fbh,0ffh,002h,050h,0ffh,001h,021h,086h,079h,0fch,07bh,080h,0fch	; 40bb  ......P..!.y.{..
	defb 09dh,07eh,0aah,086h,075h,0aah,083h,0fbh,0ffh,001h,0ffh,007h,00ch,0feh,0ffh,004h	; 40cb  .~..u...........
	defb 0fah,078h,092h,077h,08dh,09fh,083h,07fh,08ch,021h,086h,0a0h,0e7h,0e7h,0e7h,0ffh	; 40db  .x.w.....!......
	defb 002h,030h,00ah,07ah,079h,0fch,075h,0a0h,0ffh,002h,030h,0ffh,001h,076h,08dh,0fch	; 40eb  .0.zy.u...0..v..
	defb 0aah,086h,075h,0aah,083h,08ch,083h,0fch,0e6h,0f1h,0ffh,002h,060h,0ffh,009h,0ffh	; 40fb  ..u.........`...
	defb 000h,0ffh,020h,003h,0ffh,01fh,001h,0ffh,00ah,000h,000h,0f0h,0e7h,0e7h,0e7h,0afh	; 410b  .. .............
	defb 0d4h,08dh,0ffh,002h,030h,0cdh,0b7h,0b2h,0d6h,089h,075h,083h,0e7h,0e7h,0e7h,0e5h	; 411b  ....0.....u.....
	defb 0f1h,0ffh,020h,001h,0ffh,002h,060h,0ffh,009h,0ffh,000h,0ffh,007h,008h,0ffh,01fh	; 412b  .. ...`.........
	defb 002h,0f0h,0e7h,0e7h,0e7h,087h,0fch,076h,07fh,086h,0fah,00fh,08ch,022h,0a0h,0e7h	; 413b  .......v....."..
	defb 0e7h,0e7h,0f1h,0ffh,002h,0a0h,0ffh,009h,0ffh,000h,0ffh,01fh,002h,0ffh,00ah,000h	; 414b  ................
	defb 000h,0f0h,0b6h,0fch,0dch,0cah,0ech,087h,0fah,078h,092h,077h,08dh,023h,07fh,074h	; 415b  .........x.w.#.t
	defb 075h,0e7h,0e7h,0e7h,0ffh,002h,030h,094h,080h,08dh,0fch,09dh,0e7h,0e7h,0e7h,0ffh	; 416b  u.....0.........
	defb 002h,050h,0ffh,001h,082h,07fh,086h,0fah,051h,024h,08ch,025h,008h,0a0h,096h,076h	; 417b  .P......Q$.%...v
	defb 07ch,083h,0fbh,0ffh,002h,040h,0ffh,001h,0feh,082h,076h,0fah,084h,0a9h,076h,087h	; 418b  |....@....v...v.
	defb 0fch,0ffh,020h,002h,0c4h,0d4h,0ech,080h,075h,026h,0ffh,020h,001h,027h,0b8h,0e1h	; 419b  .. .....u&. .'..
	defb 0b1h,0d8h,08ch,028h,083h,0fch,0aah,083h,0fbh,0ffh,002h,040h,0ffh,001h,0feh,074h	; 41ab  ...(.......@...t
	defb 09dh,08dh,078h,092h,077h,083h,084h,089h,087h,0aah,086h,08dh,017h,020h,08ch,07fh	; 41bb  ..x.w........ ..
	defb 0a9h,076h,084h,0a9h,076h,083h,0fch,0aah,083h,0ffh,001h,079h,096h,07fh,09dh,0a1h	; 41cb  .v..v......y....
	defb 0e5h,0ffh,002h,080h,0ffh,009h,0feh,083h,0fch,079h,0fch,0ffh,002h,030h,09fh,083h	; 41db  .........y...0..
	defb 07fh,089h,087h,0aah,086h,08dh,0e7h,0e7h,0e7h,092h,07eh,089h,029h,02ah,08ch,07fh	; 41eb  ..........~.)*..
	defb 0a9h,076h,084h,0a9h,076h,0ffh,001h,083h,0fch,0aah,083h,0e7h,0e7h,0e7h,0ffh,002h	; 41fb  .v..v...........
	defb 060h,0ffh,001h,0feh,080h,086h,0fch,089h,07dh,08ch,087h,07ah,0e7h,0e7h,0e7h,0ffh	; 420b  `.......}..z....
	defb 002h,030h,09fh,083h,07fh,08ch,088h,079h,086h,0fch,0ech,085h,08ch,02bh,02ch,079h	; 421b  .0.....y.....+,y
	defb 0fch,0ffh,001h,08dh,07fh,09bh,083h,0fch,07fh,086h,075h,083h,0f1h,0ffh,002h,080h	; 422b  ..........u.....
	defb 0ffh,009h,0ffh,000h,0ffh,007h,00ch,0ffh,020h,003h,0ffh,01fh,001h,0f0h,0afh,0d4h	; 423b  ........ .......
	defb 089h,025h,008h,079h,0fch,0e7h,0e7h,0e7h,0c4h,0d4h,0ech,080h,075h,026h,0e5h,0f1h	; 424b  .%.y........u&..
	defb 0ffh,020h,001h,0ffh,002h,080h,0ffh,007h,008h,0ffh,000h,0ffh,009h,0ffh,01fh,002h	; 425b  . ..............
	defb 0f0h,082h,07fh,086h,074h,08ch,018h,0fah,0ffh,007h,010h,0ffh,020h,002h,051h,059h	; 426b  ....t....... .QY
	defb 059h,051h,028h,0fah,056h,02dh,056h,018h,0ffh,020h,001h,0e7h,0e7h,0e7h,0f1h,0ffh	; 427b  YQ(.V-V.. ......
	defb 002h,080h,0ffh,007h,008h,0ffh,009h,0ffh,000h,0ffh,00ah,000h,000h,0ffh,01fh,002h	; 428b  ................
	defb 0f0h,00fh,079h,0fch,02eh,089h,0e7h,0e7h,0e7h,0ffh,004h,0fah,078h,092h,077h,0a0h	; 429b  ..y.........x.w.
	defb 0b7h,0bfh,0e1h,0bbh,0deh,0ech,0e7h,0c6h,0fdh,0ffh,001h,0d5h,0b6h,0fch,0dch,0b2h	; 42ab  ................
	defb 0beh,08ch,0b5h,0c6h,0fch,0d2h,0ech,0bah,0fch,0ech,089h,089h,0a1h,095h,075h,080h	; 42bb  ..............u.
	defb 09ch,087h,075h,075h,083h,0fch,07fh,083h,0fbh,0ffh,002h,050h,0ffh,001h,0feh,07dh	; 42cb  ..uu.......P...}
	defb 08ch,025h,008h,086h,0fch,074h,09ch,09fh,083h,07fh,0a0h,07eh,07fh,078h,07ah,0fah	; 42db  .%...t.....~.xz.
	defb 078h,07bh,09dh,086h,097h,0aah,086h,07ah,083h,0ffh,001h,078h,092h,077h,089h,0e6h	; 42eb  x{.....z...x.w..
	defb 0ffh,002h,0a0h,0ffh,009h,0feh,0b6h,0fch,0dch,0cah,0ech,0a0h,076h,08dh,0fch,0aah	; 42fb  ............v...
	defb 083h,0fah,0ffh,002h,030h,089h,0aah,07bh,07ah,0ffh,004h,089h,0e7h,0e7h,0e7h,0ffh	; 430b  ....0..{z.......
	defb 002h,050h,0ffh,001h,0ffh,007h,00bh,09fh,083h,07fh,08ch,02fh,030h,087h,0c6h,0fdh	; 431b  .P........./0...
	defb 0d1h,0ach,0beh,0fch,092h,086h,0fch,096h,0ffh,002h,020h,074h,083h,077h,099h,076h	; 432b  .......... t.w.v
	defb 087h,075h,076h,08ch,083h,0fch,0e6h,0ffh,002h,0a0h,0ffh,007h,008h,0ffh,009h,0feh	; 433b  .uv.............
	defb 082h,08ch,087h,07ah,0fah,09fh,083h,07fh,089h,08dh,09fh,079h,0aah,083h,099h,0fbh	; 434b  ...z.......y....
	defb 0ffh,002h,040h,0ffh,001h,00fh,08ch,09fh,083h,07fh,089h,031h,080h,09ch,07ah,096h	; 435b  ..@........1..z.
	defb 084h,079h,0fch,0e7h,0e7h,0e7h,0ffh,002h,0a0h,0ffh,001h,0feh,09fh,083h,07fh,08ch	; 436b  .y..............
	defb 032h,08dh,09fh,083h,07fh,0a0h,076h,094h,087h,033h,006h,089h,034h,07bh,088h,0aah	; 437b  2.....v..3..4{..
	defb 083h,0fbh,0ffh,002h,050h,0ffh,001h,088h,0a1h,07eh,0fch,0a1h,083h,0fch,0aah,083h	; 438b  ....P....~......
	defb 079h,0fch,0fah,096h,087h,096h,087h,035h,0b6h,0fch,0deh,0b2h,088h,024h,083h,0fch	; 439b  y......5.....$..
	defb 0aah,083h,0fbh,0ffh,002h,080h,0ffh,001h,0feh,00fh,08dh,09fh,083h,07fh,079h,0fch	; 43ab  ..............y.
	defb 032h,0a0h,036h,07fh,083h,096h,08ch,087h,0fah,089h,07bh,0a1h,086h,0fch,075h,09ch	; 43bb  2.6.......{...u.
	defb 08ch,083h,0fch,087h,0fbh,0ffh,002h,0a0h,0ffh,009h,0feh,09fh,083h,07fh,08ch,083h	; 43cb  ................
	defb 0a1h,00ah,082h,08ch,096h,08ch,079h,0fch,0fah,080h,086h,0fch,089h,09fh,083h,07fh	; 43db  ......y.........
	defb 08ch,0b0h,0b9h,0fch,0b2h,087h,08ch,0ffh,001h,01bh,01ch,0a0h,08dh,079h,075h,07fh	; 43eb  .............yu.
	defb 086h,075h,083h,08ch,083h,0fch,0e7h,0e7h,0e7h,0ffh,002h,030h,0ffh,001h,0feh,09fh	; 43fb  .u.........0....
	defb 083h,07fh,08dh,082h,08ch,087h,07ah,0fah,00fh,089h,025h,008h,087h,07fh,086h,08dh	; 440b  ......z...%.....
	defb 096h,084h,09eh,0a1h,0fah,0ffh,002h,040h,037h,009h,00eh,0ffh,001h,087h,07fh,086h	; 441b  .......@7.......
	defb 096h,01dh,080h,086h,09ah,09dh,083h,0fbh,0ffh,002h,0a0h,0ffh,009h,0feh,082h,09dh	; 442b  ................
	defb 091h,087h,0fch,00fh,08ch,023h,038h,089h,095h,07bh,0fch,092h,09dh,086h,082h,083h	; 443b  .....#8..{......
	defb 0fch,0aah,083h,09fh,07ch,086h,0fch,08dh,0ffh,001h,088h,079h,0aah,083h,079h,0fch	; 444b  ....|......y..y.
	defb 0e7h,0e7h,0e7h,0ffh,002h,030h,0ffh,001h,0feh,007h,075h,09fh,083h,07fh,089h,087h	; 445b  .....0....u.....
	defb 0aah,086h,08dh,082h,09dh,079h,0fch,087h,0fch,09dh,091h,087h,0fch,08ch,0b6h,0e0h	; 446b  .....y..........
	defb 0e1h,0b2h,086h,0fch,0ffh,001h,074h,0aah,083h,079h,0fah,09fh,079h,09ah,0a1h,083h	; 447b  ......t..y..y...
	defb 0fch,09eh,076h,0e7h,0e7h,0e7h,0f1h,0ffh,002h,060h,0ffh,009h,0ffh,000h,0ffh,007h	; 448b  ..v......`......
	defb 00eh,0ffh,020h,003h,0ffh,01fh,000h,0f0h,0e7h,0e7h,0e7h,0e7h,0e7h,0f1h,0ffh,020h	; 449b  .. ............
	defb 001h,0ffh,002h,080h,0ffh,009h,0ffh,007h,008h,0ffh,000h,0ffh,01fh,002h,0ffh,00ah	; 44ab  ................
	defb 000h,000h,0f0h,09fh,083h,07fh,08dh,082h,08ch,087h,07ah,039h,016h,07fh,083h,0fbh	; 44bb  ..........z9....
	defb 0ffh,002h,040h,0ffh,007h,00eh,08eh,082h,079h,089h,080h,080h,095h,086h,075h,083h	; 44cb  ..@.....y.....u.
	defb 02bh,02ch,08ch,0ffh,001h,03ah,03bh,0a0h,01ah,00bh,07fh,099h,076h,087h,0e7h,0e7h	; 44db  +,...:......v...
	defb 0e7h,0ffh,002h,060h,0ffh,007h,008h,0ffh,001h,0feh,005h,006h,0fah,0ffh,002h,030h	; 44eb  ...`...........0
	defb 0c4h,0fch,0ach,0afh,0d5h,0ach,0beh,0fch,08ch,01eh,01fh,03ch,08dh,058h,050h,0c4h	; 44fb  ...........<.XP.
	defb 0fdh,0ech,0b8h,0d8h,0beh,0fah,0ffh,002h,080h,0ffh,001h,0c2h,0ach,0b1h,0e1h,0beh	; 450b  ................
	defb 0fch,0e7h,0c8h,0fch,0bdh,0fch,0dah,08dh,01eh,01fh,07fh,086h,075h,083h,079h,0fch	; 451b  ............u.y.
	defb 0fah,0ffh,002h,030h,024h,0aeh,0c5h,0c6h,0b0h,0d8h,0d4h,0d8h,0ffh,001h,079h,0fch	; 452b  ...0$.........y.
	defb 03dh,01eh,01fh,083h,0fch,0aah,083h,0fbh,0ffh,002h,0a0h,0ffh,009h,0feh,09fh,083h	; 453b  =...............
	defb 07fh,087h,0b6h,0fch,0dch,0cah,0ech,08ch,0bah,0d8h,0beh,0adh,03eh,03fh,083h,0fch	; 454b  ............>?..
	defb 0aah,083h,0fbh,0ffh,002h,040h,0ffh,001h,0feh,074h,08ch,07dh,09eh,08ch,024h,0aeh	; 455b  .....@...t.}..$.
	defb 0c6h,0fdh,0d5h,0bdh,0ach,0d8h,040h,0b6h,0fch,0dfh,0bch,086h,0fch,08dh,091h,0a1h	; 456b  ......@.........
	defb 079h,07bh,0bdh,0b1h,088h,0ffh,001h,0b5h,0ach,0c8h,0fch,0adh,041h,01fh,08dh,07ah	; 457b  y{..........A..z
	defb 09fh,095h,086h,0b4h,0d8h,0bfh,0d8h,0fbh,0ffh,002h,050h,0ffh,001h,0feh,07dh,08ch	; 458b  ..........P...}.
	defb 07fh,0a8h,08ch,001h,002h,089h,08dh,088h,079h,0fch,075h,028h,02dh,079h,0fch,0c5h	; 459b  ........y.u(-y..
	defb 0bch,0d0h,0adh,083h,0fch,0aah,083h,08ch,083h,0fch,0f1h,0ffh,002h,0a0h,0ffh,009h	; 45ab  ................
	defb 0ffh,000h,0ffh,01fh,002h,0ffh,00ah,002h,000h,0f0h,0b7h,0bfh,0e1h,0bbh,03ah,03bh	; 45bb  ..............:.
	defb 08ch,0b6h,0bfh,0d2h,0afh,08dh,091h,0a1h,09ah,075h,0fah,042h,07dh,0fch,087h,0a0h	; 45cb  .........u.B}...
	defb 080h,08dh,0fch,097h,07bh,0ffh,001h,0b7h,0bfh,0e1h,0bbh,080h,09ch,07dh,087h,086h	; 45db  ....{........}..
	defb 0fch,074h,0aah,083h,0fbh,0ffh,002h,060h,0ffh,001h,0ffh,000h,0feh,085h,092h,09bh	; 45eb  .t.....`........
	defb 042h,0fah,0ffh,002h,030h,074h,09ch,075h,08dh,0fah,043h,044h,021h,045h,08ch,042h	; 45fb  B...0t.u..CD!E.B
	defb 046h,0fah,044h,046h,0a0h,0ech,047h,08ch,076h,084h,089h,0ffh,001h,0b7h,0bfh,0e1h	; 460b  F.DF..G.v.......
	defb 0bbh,07fh,086h,07fh,092h,076h,07dh,087h,079h,0fch,0d0h,0adh,0b1h,0dfh,0adh,07eh	; 461b  .....v}.y......~
	defb 09dh,083h,0fbh,0ffh,002h,0a0h,0ffh,000h,0ffh,009h,0feh,082h,08ch,083h,095h,0fah	; 462b  ................
	defb 075h,0aah,07fh,0a8h,0a1h,08ch,076h,084h,089h,021h,042h,046h,0a0h,048h,089h,075h	; 463b  u.....v..!BF.H.u
	defb 083h,09ah,07fh,095h,09ch,0ffh,001h,0b0h,0b2h,0b6h,0fch,0bch,086h,0fch,0b9h,0e1h	; 464b  ................
	defb 0b4h,0adh,0b8h,0ach,08ch,074h,09ch,0c4h,0fch,0ach,0afh,049h,04ah,079h,0fch,03ah	; 465b  .....t.....IJy.:
	defb 03bh,087h,04bh,00bh,07fh,086h,0ffh,001h,04ch,04dh,07eh,09dh,086h,075h,083h,08ch	; 466b  ..K.....LM~..u..
	defb 083h,0fch,0fbh,0ffh,002h,080h,0ffh,001h,0feh,082h,09dh,079h,0fch,0ffh,020h,002h	; 467b  ...........y.. .
	defb 0bbh,0dch,0d3h,0c3h,0ech,0beh,0d8h,001h,002h,04eh,0ffh,020h,001h,086h,0fch,04ch	; 468b  .........N. ...L
	defb 04dh,07eh,09dh,086h,075h,083h,0e7h,0e7h,0e7h,0ffh,002h,030h,0ffh,001h,0ffh,007h	; 469b  M~..u......0....
	defb 00ch,0f2h,06bh,05ah,050h,051h,051h,0f3h,04fh,0adh,0dah,0d3h,0b7h,0e7h,0e7h,0e7h	; 46ab  ..kZPQQ.O.......
	defb 0f1h,0ffh,002h,0a0h,0ffh,009h,0ffh,000h,0ffh,020h,003h,0ffh,01fh,001h,0ffh,007h	; 46bb  ......... ......
	defb 00eh,0ffh,00ah,000h,000h,0f0h,0ffh,020h,00dh,0f2h,0d3h,0b6h,0c6h,0d9h,0ech,000h	; 46cb  ....... ........
	defb 0f3h,0ffh,020h,003h,0e7h,0e7h,0e7h,0f1h,0ffh,020h,001h,0ffh,002h,060h,0ffh,007h	; 46db  .. ...... ...`..
	defb 008h,0ffh,009h,0ffh,000h,0ffh,01fh,002h,0f0h,0b0h,0d8h,0b3h,0ach,001h,086h,0fch	; 46eb  ................
	defb 074h,09ch,09fh,083h,07fh,089h,087h,0aah,086h,0ffh,002h,003h,002h,003h,004h,0a0h	; 46fb  t...............
	defb 0c4h,0fch,0b2h,0c4h,0fah,0ffh,001h,0f2h,0d3h,0b6h,0c6h,0d9h,0ech,000h,0f3h,0a0h	; 470b  ................
	defb 005h,006h,007h,089h,08dh,0fch,09ah,092h,07bh,07dh,087h,088h,087h,0fch,083h,097h	; 471b  ........{}......
	defb 080h,075h,0ffh,001h,07dh,087h,083h,0fch,0aah,083h,0fbh,0ffh,002h,0a0h,0ffh,009h	; 472b  .u..}...........
	defb 0feh,09fh,083h,07fh,08ch,008h,009h,0a0h,075h,084h,00ah,07bh,079h,0a1h,085h,0fch	; 473b  ........u..{y...
	defb 075h,083h,00bh,08dh,0ffh,020h,00dh,0f2h,005h,0b5h,0d8h,0b6h,0fch,0f3h,0ffh,020h	; 474b  u.... .........
	defb 001h,08ch,0ffh,001h,0b4h,0d8h,0d1h,0d8h,08ch,088h,079h,0fah,0ffh,002h,030h,0abh	; 475b  ..........y...0.
	defb 0cch,0d2h,0b0h,090h,00ch,00dh,0e7h,0e7h,0e7h,0ffh,002h,050h,0ffh,001h,0feh,078h	; 476b  ...........P...x
	defb 092h,077h,083h,084h,08ch,00eh,08ch,0b3h,0e1h,0b6h,0e0h,0adh,08ch,094h,080h,00fh	; 477b  .w..............
	defb 08dh,0abh,0cch,0d2h,0b0h,010h,011h,089h,0ffh,001h,0c8h,0b4h,0fch,07eh,09dh,083h	; 478b  .............~..
	defb 0f1h,0ffh,002h,0a0h,0ffh,009h,0ffh,000h,0ffh,01fh,002h,0ffh,00ah,000h,000h,0f0h	; 479b  ................
	defb 089h,07ch,0fch,078h,07bh,09dh,083h,0b6h,0fch,0dch,0cah,0ech,0fah,0ffh,004h,0fah	; 47ab  .|.x{...........
	defb 082h,07fh,086h,09fh,083h,07fh,08ch,0ffh,001h,053h,012h,08dh,0ffh,002h,030h,0f2h	; 47bb  .........S....0.
	defb 0d3h,0b6h,0c6h,0d9h,0ech,000h,0f3h,079h,0fch,013h,014h,089h,0b1h,080h,09ch,08ch	; 47cb  .......y........
	defb 0a0h,08bh,079h,0fch,0aah,086h,0ffh,001h,0b2h,0d4h,0cbh,0d2h,0d8h,08ch,015h,016h	; 47db  ..y.............
	defb 0b6h,0dch,0d3h,0bah,0ech,086h,0fch,0ffh,020h,002h,0b4h,0ech,0d3h,0beh,0fch,0e7h	; 47eb  ........ .......
	defb 0b7h,0d2h,0ech,0c6h,0fdh,0ffh,020h,001h,089h,0ffh,001h,08dh,075h,0aah,083h,0fbh	; 47fb  ...... .....u...
	defb 0ffh,002h,0c0h,0ffh,009h,0feh,005h,006h,007h,079h,09ah,0f2h,0d3h,0b6h,0c6h,0d9h	; 480b  .........y......
	defb 0ech,000h,0f3h,079h,0fch,07ah,077h,09ch,082h,08ch,017h,092h,086h,0fch,0e7h,0e7h	; 481b  ...y.zw.........
	defb 0e7h,0ffh,001h,005h,006h,0b0h,0d8h,0b9h,0b2h,0d5h,0c8h,0fch,0e1h,0beh,0a0h,08ch	; 482b  ................
	defb 07dh,07fh,086h,0fbh,0ffh,002h,060h,0ffh,001h,0feh,0f2h,0d3h,0b6h,0c6h,0d9h,0ech	; 483b  }.....`.........
	defb 000h,0f3h,079h,0fch,013h,014h,089h,088h,09dh,08dh,0fch,0fah,0afh,0ech,0beh,086h	; 484b  ..y.............
	defb 0fch,095h,07eh,0fch,095h,09ch,0ffh,001h,099h,076h,089h,0f1h,0ffh,002h,0a0h,0ffh	; 485b  ..~......v......
	defb 000h,0ffh,020h,002h,0ffh,01fh,004h,0ffh,009h,0f0h,051h,050h,018h,019h,0f2h,0d3h	; 486b  .. .......QP....
	defb 0b6h,0c6h,0d9h,0ech,000h,0f3h,08dh,01ah,01bh,0c7h,0d8h,0ach,0a0h,078h,07dh,07fh	; 487b  .............x}.
	defb 092h,07fh,083h,0fbh,0ffh,002h,040h,0ffh,001h,0feh,07fh,079h,07fh,0fah,0b4h,0ech	; 488b  ......@....y....
	defb 0d3h,0beh,0fch,0e7h,0b7h,0d2h,0ech,0c6h,0fdh,08ch,01ah,01ch,082h,081h,075h,0b9h	; 489b  ..............u.
	defb 0adh,0bbh,08dh,0ffh,001h,01dh,01ch,07fh,092h,081h,0a1h,086h,0fch,07fh,083h,0fbh	; 48ab  ................
	defb 0ffh,002h,060h,0ffh,001h,0feh,082h,07fh,086h,0ffh,002h,028h,055h,050h,018h,019h	; 48bb  ..`........(UP..
	defb 08ch,052h,050h,053h,059h,018h,0fah,059h,01eh,0e7h,0e7h,0e7h,0ffh,002h,028h,0b2h	; 48cb  .RPSY..Y......(.
	defb 0fch,0adh,0b8h,0fch,0d8h,0fah,0ffh,001h,01fh,051h,055h,020h,0b6h,0c7h,0fch,0d2h	; 48db  .........QU ....
	defb 0abh,083h,0a1h,021h,0bah,0ach,089h,099h,0aah,086h,022h,00dh,07eh,09dh,092h,07fh	; 48eb  ...!......".~...
	defb 083h,0fbh,0ffh,002h,0a0h,0ffh,009h,0feh,083h,083h,0fch,07fh,0fah,082h,08ch,087h	; 48fb  ................
	defb 07ah,0fah,079h,09ah,08ch,0c8h,0fdh,0e1h,0beh,0fch,079h,0fch,023h,024h,07eh,09dh	; 490b  z.y.......y.#$~.
	defb 0fah,022h,00dh,0ffh,001h,07eh,09dh,083h,08ch,08dh,0b6h,0fch,0dch,0cah,0ech,087h	; 491b  ."...~..........
	defb 0ffh,004h,08ch,052h,012h,08ch,093h,0e7h,0e7h,0e7h,0ffh,002h,030h,0ffh,001h,0feh	; 492b  ...R........0...
	defb 08ch,07dh,09ch,051h,012h,08dh,023h,024h,07eh,09dh,092h,081h,0a1h,086h,0fch,07fh	; 493b  .}.Q..#$~.......
	defb 083h,0fbh,0ffh,002h,060h,0ffh,001h,0feh,0ffh,004h,087h,0b6h,0fch,0dch,0cah,0ech	; 494b  ....`...........
	defb 08dh,055h,050h,018h,096h,08ch,025h,026h,0b4h,0ech,0d3h,0beh,0fch,0e7h,0ffh,001h	; 495b  .UP...%&........
	defb 0b7h,0d2h,0ech,0c6h,0fdh,08ch,083h,095h,089h,0fah,027h,028h,0a0h,080h,0aah,079h	; 496b  ..........'(...y
	defb 09bh,076h,07fh,088h,0aah,086h,075h,092h,07fh,083h,0fbh,0ffh,002h,0a0h,0ffh,009h	; 497b  .v....u.........
	defb 0feh,029h,0beh,0adh,0b1h,0e0h,0b2h,08dh,052h,012h,08ch,02ah,02bh,0b0h,0ach,0cch	; 498b  .)......R..*+...
	defb 0ach,08ch,083h,095h,089h,0e7h,0e7h,0e7h,0ffh,001h,0f2h,063h,06eh,067h,064h,05eh	; 499b  ...........cngd^
	defb 06bh,0f3h,089h,078h,07bh,09bh,07dh,093h,092h,07fh,083h,0e7h,0e7h,0e7h,0ffh,002h	; 49ab  k..x{.}.........
	defb 040h,084h,079h,0fch,075h,092h,080h,079h,0e5h,0f1h,0ffh,020h,001h,0ffh,002h,060h	; 49bb  @.y.u..y... ...`
	defb 0ffh,009h,0ffh,000h,0ffh,01fh,002h,0ffh,00ah,001h,000h,0f0h,084h,079h,0fch,076h	; 49cb  .............y.v
	defb 088h,0e7h,0e7h,0e7h,0ffh,002h,060h,0ffh,001h,0feh,082h,081h,075h,0b9h,0adh,0bbh	; 49db  ......`.....u...
	defb 08dh,02ah,0b6h,0fch,0e0h,0adh,089h,01dh,01ch,07fh,083h,099h,0fbh,0ffh,002h,030h	; 49eb  .*.............0
	defb 09fh,083h,07fh,08dh,092h,084h,079h,0fch,075h,0ffh,001h,088h,07bh,051h,050h,018h	; 49fb  ......y.u...{QP.
	defb 019h,089h,082h,081h,075h,07fh,083h,0fbh,0ffh,002h,060h,0ffh,001h,0feh,0ffh,004h	; 4a0b  ....u.....`.....
	defb 0fah,078h,092h,077h,083h,084h,099h,09bh,096h,08eh,087h,074h,07fh,02ch,089h,088h	; 4a1b  .x.w.......t.,..
	defb 0e7h,0e7h,0e7h,0ffh,002h,0a0h,0ffh,009h,0feh,088h,089h,096h,079h,096h,02dh,02eh	; 4a2b  ............y.-.
	defb 087h,0fch,076h,09bh,083h,0fch,0aah,083h,0e7h,0e7h,0e7h,0ffh,002h,060h,0ffh,001h	; 4a3b  ..v..........`..
	defb 0feh,07fh,079h,07fh,0fah,09fh,083h,07fh,08ch,02fh,030h,08ch,083h,083h,079h,075h	; 4a4b  ..y....../0...yu
	defb 08dh,082h,09dh,079h,09ah,083h,0fch,0fbh,0ffh,002h,080h,0ffh,001h,0feh,087h,076h	; 4a5b  ...y...........v
	defb 07fh,0a9h,08ch,008h,009h,086h,0fch,08dh,0b6h,0fch,0dch,0cah,0ech,083h,0fch,07ch	; 4a6b  ...............|
	defb 0a0h,082h,081h,075h,0fah,052h,012h,086h,0fch,0ffh,001h,0b7h,0bfh,0e1h,0bbh,0deh	; 4a7b  ...u.R..........
	defb 0ech,0a0h,031h,032h,07eh,081h,09ch,085h,096h,09bh,083h,0fch,0aah,083h,0fbh,0ffh	; 4a8b  ..12~...........
	defb 002h,030h,0ffh,001h,0ffh,004h,0fah,0ffh,002h,030h,0ffh,007h,00eh,078h,092h,077h	; 4a9b  .0.......0...x.w
	defb 083h,0fch,07ch,0a0h,033h,077h,0a1h,089h,08bh,094h,09ah,081h,083h,092h,092h,0f1h	; 4aab  ..|.3w..........
	defb 0ffh,007h,008h,0ffh,002h,0a0h,0ffh,009h,0ffh,000h,0ffh,01fh,002h,0ffh,00ah,000h	; 4abb  ................
	defb 000h,0f0h,07fh,079h,07fh,086h,0fch,07ah,088h,079h,0aah,083h,0fbh,0ffh,002h,030h	; 4acb  ...y...z.y.....0
	defb 034h,09ah,079h,089h,08bh,094h,09ch,0b6h,0fch,0dch,0cah,0ech,08ch,08bh,079h,0fch	; 4adb  4.y...........y.
	defb 078h,0ffh,001h,0a0h,024h,086h,075h,09ch,087h,0e7h,0e7h,0e7h,0ffh,002h,060h,0ffh	; 4aeb  x...$.u.......`.
	defb 001h,0feh,082h,09dh,089h,0fah,087h,076h,07fh,0fch,08ch,09fh,083h,07fh,089h,08dh	; 4afb  .......v........
	defb 0b6h,0fch,0dch,0cah,0ech,0a0h,081h,0aah,087h,07bh,080h,09ch,0ffh,001h,083h,0fch	; 4b0b  .........{......
	defb 07ch,08ch,0b0h,035h,096h,088h,079h,0aah,083h,0fbh,0ffh,002h,080h,0ffh,009h,0feh	; 4b1b  |..5..y.........
	defb 09fh,083h,07fh,08ch,083h,086h,083h,008h,009h,08dh,0b7h,0bfh,0e1h,0bbh,0deh,0ech	; 4b2b  ................
	defb 089h,099h,09ch,036h,037h,0b8h,0ach,0c4h,0fah,0ffh,002h,030h,0ffh,001h,082h,07fh	; 4b3b  ...67......0....
	defb 086h,0fah,0b6h,0fch,0dch,0cah,0ech,087h,08ch,038h,039h,083h,0fch,0aah,083h,08ch	; 4b4b  .........89.....
	defb 083h,0fch,0fbh,0ffh,002h,080h,0ffh,001h,0feh,092h,083h,0fch,082h,08ch,087h,07ah	; 4b5b  ...............z
	defb 086h,0fch,08dh,088h,075h,087h,07eh,087h,0aah,083h,09fh,083h,07fh,08dh,0fah,078h	; 4b6b  ....u.~........x
	defb 092h,077h,09ah,08ch,0ffh,001h,0c8h,0fdh,0e1h,0beh,0fch,08ch,0bah,0ach,0c9h,0ech	; 4b7b  .w..............
	defb 0a0h,013h,0b3h,0fch,0d8h,005h,089h,0b8h,0e1h,0beh,07fh,083h,0fbh,0ffh,002h,060h	; 4b8b  ...............`
	defb 0ffh,001h,0feh,052h,03ah,087h,095h,07eh,0fch,095h,08ah,099h,076h,089h,0e7h,0e7h	; 4b9b  ...R:..~....v...
	defb 0e7h,0f1h,0ffh,002h,0a0h,0ffh,000h,0ffh,020h,003h,0ffh,01fh,001h,0ffh,009h,0f0h	; 4bab  ........ .......
	defb 07bh,09ch,0aah,086h,075h,09ch,0e7h,0e7h,0e7h,0f1h,0ffh,020h,001h,0ffh,002h,0a0h	; 4bbb  {...u...... ....
	defb 0ffh,000h,0ffh,01fh,002h,0ffh,009h,0f0h,082h,09dh,079h,09ah,08ch,054h,050h,018h	; 4bcb  ..........y..TP.
	defb 0e7h,0e7h,0e7h,0e7h,0e7h,0ffh,002h,030h,09fh,083h,07fh,08dh,08eh,087h,09bh,0fah	; 4bdb  .......0........
	defb 074h,08ch,07bh,09ah,07bh,0ffh,001h,07eh,093h,07fh,075h,0b2h,0d4h,0cbh,0d2h,0d8h	; 4beb  t.{.{..~..u.....
	defb 08ch,015h,016h,086h,0fch,0b7h,0bfh,0e1h,0bbh,0deh,0ech,08ch,012h,0aeh,0c5h,0c6h	; 4bfb  ................
	defb 08ch,03bh,023h,089h,0ffh,001h,074h,07ch,07bh,09dh,083h,0fbh,0ffh,002h,030h,07bh	; 4c0b  ..#...t|{.....0{
	defb 09ch,017h,096h,07bh,09ch,017h,096h,0e7h,0e7h,0e7h,0ffh,002h,080h,0ffh,009h,0feh	; 4c1b  ...{............
	defb 083h,0fch,09dh,096h,078h,087h,080h,0fch,09dh,09ch,096h,08ch,096h,075h,088h,075h	; 4c2b  ....x........u.u
	defb 0fbh,0ffh,002h,030h,017h,08ch,03ch,0a0h,093h,09ch,07dh,087h,096h,088h,075h,0fbh	; 4c3b  ...0..<...}...u.
	defb 0ffh,002h,030h,0ffh,001h,074h,07eh,0fch,097h,079h,088h,0b1h,0b8h,0bch,0a0h,079h	; 4c4b  ..0..t~..y.....y
	defb 0a1h,07fh,0fch,09ch,07dh,087h,096h,088h,075h,0fbh,0ffh,002h,060h,0ffh,001h,0feh	; 4c5b  ....}...u...`...
	defb 07fh,079h,07fh,0fah,082h,08dh,0fch,089h,08dh,075h,085h,096h,034h,09ah,079h,089h	; 4c6b  .y.......u..4.y.
	defb 08bh,094h,09ch,0b6h,0fch,0dch,0cah,0ech,079h,0fch,075h,083h,0fbh,0ffh,002h,060h	; 4c7b  ........y.u....`
	defb 0ffh,001h,0feh,09fh,083h,07fh,08dh,054h,050h,018h,03dh,0fah,0b6h,0fch,0dch,0cah	; 4c8b  .......TP.=.....
	defb 0ech,089h,079h,083h,09bh,079h,07ch,086h,07ah,083h,0fbh,0ffh,001h,074h,08ch,07bh	; 4c9b  ..y..y|.z....t.{
	defb 09ah,075h,0b2h,0d4h,0cbh,0d2h,0d8h,08ch,015h,016h,086h,0fch,0e7h,0e7h,0e7h,0f1h	; 4cab  .u..............
	defb 0ffh,002h,080h,0ffh,000h,0ffh,020h,003h,0ffh,01fh,001h,0ffh,009h,0f0h,074h,092h	; 4cbb  ...... .......t.
	defb 09bh,089h,096h,0e7h,0e7h,0e7h,0ffh,002h,020h,079h,088h,07fh,080h,07ah,0fch,09ch	; 4ccb  ........ y...z..
	defb 0f1h,0ffh,020h,001h,0ffh,002h,080h,0ffh,009h,0ffh,000h,0ffh,007h,001h,0ffh,01fh	; 4cdb  .. .............
	defb 002h,0ffh,00ah,000h,000h,0f0h,082h,07fh,086h,053h,018h,092h,077h,0fah,0ffh,002h	; 4ceb  .........S..w...
	defb 008h,085h,075h,089h,09fh,083h,07fh,08ch,002h,003h,08dh,031h,032h,07fh,083h,0fbh	; 4cfb  ..u........12...
	defb 0ffh,001h,0feh,09fh,083h,07fh,08dh,03eh,08dh,07fh,0fch,095h,089h,0b6h,0fch,0dch	; 4d0b  .......>........
	defb 0cah,0ech,08ch,038h,092h,09dh,07dh,07ah,0a9h,076h,086h,0fch,074h,09ch,07dh,08ch	; 4d1b  ...8..}z.v..t.}.
	defb 0ffh,001h,0ffh,020h,005h,0c2h,0afh,0e7h,0b4h,0adh,0c7h,0fch,0e7h,0b6h,0bdh,0dah	; 4d2b  ... ............
	defb 0ech,0ffh,020h,001h,0a0h,0b5h,0d8h,0c6h,0fdh,0d3h,087h,07fh,086h,077h,09ah,0a1h	; 4d3b  .. ..........w..
	defb 083h,0fch,0fbh,0ffh,002h,00ch,0ffh,001h,0feh,0b7h,0bfh,0e1h,0bbh,0deh,0ech,08ch	; 4d4b  ................
	defb 0b4h,0adh,0b0h,0a0h,093h,09ch,0bdh,0b7h,0beh,0b3h,0ech,0b7h,087h,07fh,086h,0fbh	; 4d5b  ................
	defb 0ffh,002h,010h,0ffh,009h,0feh,0c2h,0afh,0e7h,0b4h,0adh,0c7h,0fch,08dh,0fah,079h	; 4d6b  ...............y
	defb 0fch,075h,037h,079h,09ah,07fh,0a7h,083h,0fch,0a1h,07eh,09dh,086h,078h,09bh,0fah	; 4d7b  .u7y......~..x..
	defb 0ffh,001h,0cah,0c0h,03fh,040h,087h,07fh,086h,0b6h,0cah,0dfh,0d4h,0ech,0beh,080h	; 4d8b  ....?@..........
	defb 09ch,089h,08dh,041h,085h,07dh,0fch,076h,083h,0fch,0aah,083h,0fbh,0ffh,001h,0feh	; 4d9b  ...A.}.v........
	defb 0f2h,012h,0b6h,0dfh,08ch,09ch,085h,091h,0fch,0f3h,086h,0fch,074h,0aah,083h,07dh	; 4dab  ............t..}
	defb 087h,096h,0b7h,0bfh,0e1h,0bbh,08ch,07eh,092h,07eh,0fch,092h,088h,0ffh,001h,0b5h	; 4dbb  .......~.~......
	defb 0d8h,0c6h,0fdh,0d3h,0a0h,077h,09ch,0b5h,0ach,0bdh,0b1h,0b6h,0fch,0e0h,0adh,0b3h	; 4dcb  .....w..........
	defb 0d8h,083h,0fch,0aah,083h,0fbh,0ffh,002h,010h,0ffh,009h,0feh,042h,0fah,089h,0aah	; 4ddb  ............B...
	defb 091h,0fdh,0a1h,0c6h,0fch,0d8h,0b0h,082h,08ch,096h,08ch,079h,0fch,0f2h,0b5h,0ach	; 4deb  ...........y....
	defb 0b1h,0fch,043h,0f3h,08ch,085h,099h,075h,0ffh,001h,096h,08ch,086h,0fch,074h,0aah	; 4dfb  ..C....u......t.
	defb 083h,07dh,087h,096h,044h,045h,08ch,051h,085h,083h,0fch,0f1h,0ffh,002h,010h,0ffh	; 4e0b  .}..DE.Q........
	defb 009h,0ffh,007h,008h,0ffh,000h,0ffh,01fh,002h,0ffh,00ah,001h,000h,0f0h,07fh,079h	; 4e1b  ...............y
	defb 07fh,0e7h,0e7h,0e7h,0ffh,002h,030h,09fh,083h,07fh,08ch,09ch,080h,08ch,03dh,089h	; 4e2b  ......0.......=.
	defb 078h,092h,077h,083h,084h,08dh,0ffh,001h,01fh,051h,055h,020h,0bah,0d8h,0b5h,0b2h	; 4e3b  x.w......QU ....
	defb 0bah,0ach,089h,022h,0b6h,0fch,0e0h,07eh,09dh,083h,0fbh,0ffh,002h,060h,0ffh,001h	; 4e4b  ..."...~.....`..
	defb 0feh,092h,083h,07fh,086h,096h,09fh,083h,07fh,08ch,092h,077h,079h,09ah,0b6h,0fch	; 4e5b  ...........wy...
	defb 0dch,0cah,0ech,08dh,07eh,0aah,086h,075h,0aah,083h,0e7h,0e7h,0e7h,0ffh,002h,0a0h	; 4e6b  ....~..u........
	defb 0ffh,009h,0feh,0b6h,0bdh,0dah,0ech,086h,0fch,08ch,0b6h,0fch,0e1h,0b3h,0d8h,08dh	; 4e7b  ................
	defb 078h,092h,077h,09ah,096h,046h,0aah,086h,08ch,087h,076h,09bh,0ffh,001h,093h,07dh	; 4e8b  x.w..F....v....}
	defb 0fch,087h,089h,0b8h,0ach,0b4h,0adh,07fh,083h,099h,0fbh,0ffh,002h,060h,0ffh,001h	; 4e9b  .............`..
	defb 0feh,012h,0aeh,0c5h,0c6h,08ch,0b3h,0e1h,0b0h,0d8h,079h,0fch,023h,024h,07eh,09dh	; 4eab  ..........y.#$~.
	defb 083h,096h,08ch,08ch,0fah,0b7h,0bfh,0e1h,0bbh,0deh,0ech,08ch,0ffh,001h,0b4h,0adh	; 4ebb  ................
	defb 0b0h,08dh,02dh,047h,0a0h,048h,092h,09fh,09ch,096h,08ch,083h,0fch,0aah,083h,0fbh	; 4ecb  ..-G.H..........
	defb 0ffh,002h,0a0h,0ffh,009h,0feh,012h,03dh,087h,08dh,096h,09eh,075h,096h,08ch,083h	; 4edb  .......=....u...
	defb 0fch,0fbh,0ffh,002h,030h,0ffh,001h,075h,079h,089h,085h,099h,075h,0b6h,0d8h,0d1h	; 4eeb  ....0..uy...u...
	defb 0ach,0b0h,0d8h,0b3h,0ach,096h,091h,0a1h,08ch,049h,07eh,088h,0f2h,076h,083h,079h	; 4efb  .........I~..v.y
	defb 0fch,075h,0f3h,089h,0ffh,001h,099h,0aah,086h,07bh,080h,0fch,09dh,07eh,0aah,086h	; 4f0b  .u.......{...~..
	defb 07fh,092h,076h,0fbh,0ffh,002h,080h,0ffh,001h,0ffh,009h,0feh,074h,08ch,0c4h,0fch	; 4f1b  ..v.........t...
	defb 0ach,0afh,0d5h,0ach,0beh,0fch,0e7h,0c4h,0fdh,0c0h,0e1h,0b2h,0a0h,078h,096h,075h	; 4f2b  .............x.u
	defb 083h,0fch,07fh,086h,093h,09eh,0fbh,0ffh,002h,030h,0ffh,001h,0feh,007h,036h,08ch	; 4f3b  .........0....6.
	defb 0f2h,0c9h,0b6h,0fch,0e0h,079h,0fch,09bh,0f3h,087h,079h,09fh,09bh,08dh,07fh,088h	; 4f4b  .....y....y.....
	defb 075h,0fbh,0ffh,002h,030h,075h,07bh,09ah,04ah,04bh,079h,0fch,0ffh,001h,079h,0fch	; 4f5b  u...0u{.JKy...y.
	defb 0b6h,0d8h,0c8h,0fdh,07fh,099h,076h,087h,0e7h,0e7h,0e7h,09fh,09dh,09fh,09dh,0fah	; 4f6b  ......v.........
	defb 012h,03dh,08dh,0fah,076h,083h,079h,0fch,075h,0e7h,0e7h,0e7h,0ffh,001h,089h,07bh	; 4f7b  .=..v.y.u......{
	defb 07fh,093h,074h,075h,0fah,082h,07fh,086h,04ch,07fh,074h,076h,0fbh,0ffh,002h,0e0h	; 4f8b  ..tu....L.tv....
	defb 0ffh,009h,0feh,0b7h,0bfh,0e1h,0bbh,0deh,0ech,08dh,082h,09dh,09ah,0a0h,08eh,07ah	; 4f9b  ...............z
	defb 083h,0fch,080h,0beh,0fch,0adh,0b2h,0fch,089h,080h,07ah,0fch,088h,075h,0fbh,0ffh	; 4fab  ..........z..u..
	defb 002h,030h,0ffh,001h,0feh,0b7h,0bfh,0e1h,0bbh,0deh,0ech,08dh,04ch,012h,04dh,04eh	; 4fbb  .0..........L.MN
	defb 086h,0fch,096h,088h,0a1h,086h,0fch,096h,088h,075h,0fbh,012h,04fh,08ch,043h,0a0h	; 4fcb  .........u..O.C.
	defb 0ffh,001h,076h,085h,080h,0fah,0b0h,0b0h,0fch,0cah,088h,08ch,083h,0fch,0f1h,0ffh	; 4fdb  ..v.............
	defb 002h,0a0h,0ffh,009h,0ffh,000h,0ffh,020h,003h,0ffh,01fh,001h,0ffh,00ah,003h,000h	; 4feb  ....... ........
	defb 0f0h,0aeh,0d2h,0abh,0e7h,0e7h,0e7h,0b7h,0bfh,0e1h,0bbh,0deh,0ech,08dh,000h,001h	; 4ffb  ................
	defb 08ch,0b0h,0b0h,0fch,0cah,086h,0fch,074h,09ch,087h,002h,07fh,0fch,089h,0ffh,001h	; 500b  .......t........
	defb 078h,092h,077h,08ch,003h,082h,08ch,096h,08ch,086h,0fch,096h,074h,09ch,0e6h,0f1h	; 501b  x.w.........t...
	defb 0ffh,020h,001h,0ffh,002h,060h,0ffh,009h,0ffh,000h,0ffh,01fh,002h,0ffh,00ah,002h	; 502b  . ...`..........
	defb 000h,0f0h,0e7h,0e7h,0e7h,07dh,08ch,09fh,083h,07fh,089h,0b8h,0e1h,0b1h,0e0h,0adh	; 503b  .....}..........
	defb 079h,0e5h,0ffh,002h,030h,0feh,079h,09fh,09ah,0a1h,088h,0e7h,0e7h,0e7h,0ffh,001h	; 504b  y...0.y.........
	defb 055h,050h,004h,083h,0aah,086h,096h,0e7h,0e7h,0e7h,0ffh,002h,080h,0ffh,009h,0feh	; 505b  UP..............
	defb 082h,08ch,087h,076h,09bh,079h,096h,07fh,09dh,0a1h,0fbh,09fh,083h,07fh,08dh,0b7h	; 506b  ...v.y..........
	defb 0bfh,0e1h,0bbh,0deh,0ech,0a0h,085h,079h,0aah,086h,0fah,0ffh,001h,005h,006h,0a0h	; 507b  .......y........
	defb 086h,089h,075h,09dh,099h,076h,087h,07fh,083h,0fbh,0ffh,002h,030h,0ffh,001h,0feh	; 508b  ..u..v......0...
	defb 07fh,079h,07fh,0fah,09fh,083h,07fh,096h,000h,007h,083h,0fch,0f2h,07ah,0fch,08bh	; 509b  .y...........z..
	defb 0a1h,0f3h,087h,075h,076h,0b5h,0ach,0b1h,0d8h,089h,0ffh,001h,078h,079h,07eh,09dh	; 50ab  ...uv.......xy~.
	defb 09ch,000h,007h,088h,08ch,083h,0fch,0fbh,0ffh,002h,0a0h,0ffh,009h,0feh,082h,08ch	; 50bb  ................
	defb 0b5h,0ach,0b1h,0fch,003h,079h,0fch,0b7h,0bfh,0e1h,0bbh,0deh,0ech,0a0h,008h,093h	; 50cb  .....y..........
	defb 0fah,075h,092h,086h,0fch,08dh,082h,08ch,0ffh,001h,0f2h,07ah,0fch,08bh,0a1h,0f3h	; 50db  .u.........z....
	defb 089h,07eh,075h,088h,092h,09dh,086h,075h,09ch,0fbh,0ffh,002h,060h,0ffh,001h,0feh	; 50eb  .~u....u....`...
	defb 0ffh,004h,0fah,09fh,083h,07fh,08dh,000h,007h,0a0h,07fh,0a1h,07fh,0fch,088h,079h	; 50fb  ...............y
	defb 0aah,083h,0fbh,0ffh,002h,030h,0ffh,001h,0feh,0b7h,0bfh,0e1h,0bbh,0deh,0ech,096h	; 510b  .....0..........
	defb 000h,007h,0a0h,07fh,0a1h,07fh,0fch,088h,079h,0aah,083h,0fbh,009h,09ah,08ch,00ah	; 511b  ........y.......
	defb 086h,0fch,074h,09ch,0ffh,001h,07dh,08ch,09fh,083h,07fh,086h,0fch,07eh,077h,096h	; 512b  ..t...}......~w.
	defb 0e7h,0e7h,0e7h,0f1h,0ffh,002h,0a0h,0ffh,000h,0ffh,020h,003h,0ffh,01fh,001h,0ffh	; 513b  .......... .....
	defb 00ah,003h,000h,0ffh,009h,0f0h,092h,07eh,079h,0e7h,0e7h,0e7h,0e7h,0e7h,0ffh,002h	; 514b  .......~y.......
	defb 030h,0ceh,0bch,09ah,08ch,0b4h,0d8h,0beh,0d5h,0ech,0d3h,079h,0fch,07ah,079h,088h	; 515b  0..........y.zy.
	defb 07bh,0ffh,001h,088h,0aah,086h,075h,09ch,0e5h,0f1h,0ffh,020h,001h,0ffh,002h,060h	; 516b  {.....u.... ...`
	defb 0ffh,000h,0ffh,01fh,002h,0ffh,00ah,002h,000h,0ffh,009h,0f0h,0ffh,004h,0e7h,0e7h	; 517b  ................
	defb 0e7h,0b7h,0bfh,0e1h,0bbh,0deh,0ech,08dh,096h,076h,09fh,083h,07fh,08ch,0ach,0b6h	; 518b  .........v......
	defb 086h,0fch,08dh,0ffh,001h,076h,07dh,0fch,075h,086h,08dh,075h,088h,075h,0fbh,0ffh	; 519b  .....v}.u..u.u..
	defb 002h,030h,0ffh,001h,0feh,009h,09ah,00bh,00ch,08ch,00dh,07ah,087h,00eh,00fh,086h	; 51ab  .0.........z....
	defb 0fch,00dh,075h,086h,075h,09ch,08ch,083h,0fch,0fbh,0ffh,002h,0a0h,0ffh,009h,0feh	; 51bb  ..u.u...........
	defb 09fh,083h,07fh,079h,0fch,07dh,07dh,089h,0b0h,0d8h,0b1h,0d8h,07eh,09dh,086h,096h	; 51cb  ...y.}}.....~...
	defb 076h,010h,07bh,088h,09ch,0fbh,0ffh,002h,040h,0ffh,001h,0feh,009h,09ah,08dh,09fh	; 51db  v.{.....@.......
	defb 083h,07fh,08ch,0f2h,07ah,0fch,08bh,0a1h,0f3h,0a0h,079h,0a1h,07fh,0fch,087h,09bh	; 51eb  ....z.....y.....
	defb 0fah,00bh,09ah,08ch,0ffh,001h,0f2h,07ah,0fch,08bh,0a1h,0f3h,0a0h,076h,084h,07ch	; 51fb  .......z.....v.|
	defb 082h,076h,087h,07fh,083h,0fbh,0ffh,002h,030h,0ffh,001h,0feh,009h,09ah,08ch,088h	; 520b  .v......0.......
	defb 079h,089h,074h,09ch,0f2h,07ah,0fch,08bh,0a1h,0f3h,079h,0fch,0fah,09fh,083h,07fh	; 521b  y.t..z....y.....
	defb 082h,08ch,096h,08ch,083h,0fch,0aah,083h,0ffh,001h,079h,09ah,083h,0fch,0f1h,0ffh	; 522b  ..........y.....
	defb 002h,0a0h,0ffh,009h,0ffh,000h,0ffh,01fh,002h,0ffh,00ah,000h,000h,0f0h,082h,07fh	; 523b  ................
	defb 086h,0c8h,0fch,0adh,0b9h,0adh,07fh,083h,009h,09ah,08ch,00eh,00fh,08dh,011h,005h	; 524b  ................
	defb 006h,079h,09ah,0ffh,001h,0feh,0f2h,07ah,0fch,08bh,0a1h,0f3h,08ch,095h,0a0h,012h	; 525b  .y.....z........
	defb 013h,080h,09ch,07dh,087h,0f1h,0ffh,002h,080h,0ffh,009h,0ffh,000h,0ffh,020h,00ah	; 526b  ...}.......... .
	defb 0ffh,01fh,001h,0f0h,000h,001h,093h,088h,07dh,0fch,09eh,07fh,0e7h,0e7h,0e7h,0ffh	; 527b  ........}.......
	defb 002h,050h,0ffh,020h,00bh,0b6h,0fch,0dch,0c3h,0b5h,0ach,0beh,0fch,0ffh,020h,00ah	; 528b  .P. .......... .
	defb 0e6h,0e6h,0f1h,0ffh,020h,001h,0ffh,002h,080h,0ffh,000h,0ffh,01fh,002h,0ffh,009h	; 529b  .... ...........
	defb 0f0h,0f2h,07ah,0fch,08bh,0a1h,0f3h,079h,09ah,014h,008h,07fh,083h,009h,09ah,079h	; 52ab  ..z....y.......y
	defb 0fch,075h,092h,0fah,00bh,09ah,08ch,0ffh,001h,0feh,0f2h,07ah,0fch,08bh,0a1h,0f3h	; 52bb  .u.........z....
	defb 0a0h,087h,09bh,013h,07bh,083h,095h,089h,015h,00dh,07fh,086h,075h,09ch,0fbh,0ffh	; 52cb  ....{.......u...
	defb 002h,040h,0ffh,001h,0feh,075h,092h,016h,015h,07fh,086h,075h,09ch,0ffh,020h,00bh	; 52db  .@...u.....u.. .
	defb 0f2h,0d4h,0c7h,0fch,0d3h,052h,0f3h,017h,018h,0ffh,020h,001h,096h,009h,09ah,0beh	; 52eb  .....R.... .....
	defb 0fch,0b2h,0b6h,0fch,08ch,0ffh,001h,017h,018h,083h,0fch,0fbh,0ffh,002h,0a0h,0ffh	; 52fb  ................
	defb 009h,0feh,07dh,08ch,0c7h,0ceh,08ch,0c4h,0d8h,0bah,0ach,079h,0fch,09fh,089h,074h	; 530b  ..}........y...t
	defb 09ch,0c4h,0fch,0ach,0afh,019h,01ah,01bh,089h,009h,09ah,08ch,0ffh,001h,0c6h,0fch	; 531b  ................
	defb 0d4h,0ach,0d8h,079h,0fch,075h,09ch,0fbh,0ffh,001h,0feh,009h,09ah,08ch,0f2h,07ah	; 532b  ...y.u.........z
	defb 0fch,08bh,0a1h,0f3h,079h,09ah,008h,092h,09dh,083h,0e7h,0e7h,0e7h,0ffh,002h,050h	; 533b  ....y..........P
	defb 0ffh,020h,00bh,0ffh,001h,0c9h,0b7h,0bah,0ech,0e7h,0b7h,0bfh,0e1h,0bbh,0deh,0ech	; 534b  . ..............
	defb 0ffh,020h,001h,083h,0fch,0fbh,0ffh,002h,040h,0ffh,001h,0feh,009h,079h,0fch,080h	; 535b  . ......@....y..
	defb 090h,0fch,086h,08ch,016h,01ch,017h,018h,0a0h,089h,07ah,0fch,0aah,086h,075h,09ch	; 536b  ..........z...u.
	defb 0fbh,0ffh,002h,0a0h,0ffh,009h,0feh,0b6h,0b0h,0fch,0ach,01dh,089h,096h,077h,075h	; 537b  ..............wu
	defb 07ah,0a9h,076h,07eh,09dh,088h,075h,0fah,01eh,07fh,075h,000h,0aeh,0c5h,0c6h,08ch	; 538b  z.v~..u...u.....
	defb 0ffh,001h,0b4h,0d8h,0b8h,0c6h,0fdh,0beh,0a0h,01fh,077h,083h,0fch,07fh,083h,08ch	; 539b  ..........w.....
	defb 096h,082h,08ch,0c9h,0b7h,0bah,0ech,083h,0fch,0fbh,0ffh,001h,0feh,09fh,09dh,09fh	; 53ab  ................
	defb 09dh,086h,0fch,08dh,01fh,077h,096h,07fh,088h,075h,0fah,0cbh,0b1h,0bah,0ach,088h	; 53bb  .....w...u......
	defb 09ah,086h,0fch,08dh,08ch,0d2h,0d5h,0d8h,086h,0fch,0ffh,001h,000h,0aeh,0c5h,0c6h	; 53cb  ................
	defb 0a0h,020h,014h,07fh,083h,0fbh,0ffh,002h,0a0h,0ffh,009h,0feh,07dh,09dh,079h,0fch	; 53db  . ..........}.y.
	defb 021h,022h,080h,09dh,08dh,0fch,0c5h,0c6h,08ch,0ach,0b6h,0fch,0e0h,0adh,086h,0fch	; 53eb  !"..............
	defb 0f2h,07ah,0fch,08bh,0a1h,0f3h,089h,087h,09ah,0ffh,001h,09fh,09dh,09ch,0c5h,0bch	; 53fb  .z..............
	defb 0d0h,0adh,08dh,088h,07bh,088h,09ch,0f1h,0ffh,002h,0a0h,0ffh,009h,0ffh,000h,0ffh	; 540b  ....{...........
	defb 01fh,002h,0ffh,00ah,002h,000h,0f0h,085h,092h,09bh,000h,001h,079h,0fch,023h,024h	; 541b  ............y.#$
	defb 07fh,088h,07bh,088h,0aah,083h,087h,07ah,0fah,08dh,07fh,0fch,095h,086h,0ffh,001h	; 542b  ..{....z........
	defb 009h,09ah,08ch,0f2h,07ah,0fch,08bh,0a1h,0f3h,079h,0fch,08dh,09dh,0fah,07fh,0a1h	; 543b  ....z....y......
	defb 08ch,0c5h,0dfh,0ech,0c9h,0d8h,0e7h,0c5h,0fch,0ech,0ach,0d8h,0b2h,0fch,0ffh,001h	; 544b  ................
	defb 087h,088h,09bh,077h,09ch,07dh,087h,079h,0fch,086h,0fch,07ah,09ch,0fbh,0ffh,002h	; 545b  ...w.}.y...z....
	defb 040h,0ffh,001h,082h,09dh,092h,086h,0fch,0fah,009h,09ah,08dh,011h,000h,001h,0a0h	; 546b  @...............
	defb 0b7h,0bfh,0e1h,0bbh,07fh,085h,085h,0fch,07ch,09ch,083h,0fch,09eh,076h,0f1h,0ffh	; 547b  ........|....v..
	defb 002h,080h,0ffh,000h,0ffh,007h,004h,0ffh,01fh,002h,0ffh,00ah,004h,000h,0ffh,009h	; 548b  ................
	defb 0f0h,0ffh,004h,0e6h,0e6h,0e7h,0e7h,0e7h,075h,085h,092h,086h,0fch,07dh,0a1h,088h	; 549b  ........u....}..
	defb 0ceh,0bch,089h,07fh,0a7h,090h,0fch,09ah,081h,086h,0ffh,001h,078h,07bh,085h,096h	; 54ab  ............x{..
	defb 09bh,083h,0fch,0aah,0e6h,0e6h,0f1h,0ffh,002h,050h,0ffh,009h,0ffh,000h,0ffh,020h	; 54bb  .........P.....
	defb 003h,0ffh,01fh,001h,0ffh,00ah,003h,000h,0f0h,0d1h,0d8h,0bah,0fch,0cbh,0e7h,0e7h	; 54cb  ................
	defb 0e7h,078h,084h,085h,07ch,0f1h,0ffh,020h,001h,0ffh,002h,050h,0ffh,009h,0ffh,000h	; 54db  .x..|.. ...P....
	defb 0ffh,01fh,002h,0ffh,00ah,004h,000h,0f0h,07dh,0a1h,088h,078h,075h,091h,0fch,09dh	; 54eb  ........}..xu...
	defb 08ch,083h,09fh,07dh,0fch,087h,089h,0fah,085h,07ah,074h,0aah,086h,09ch,08eh,092h	; 54fb  ...}.....zt.....
	defb 08dh,08bh,0a5h,0e6h,0f1h,0ffh,002h,060h,0ffh,000h,0ffh,007h,00ah,0ffh,01fh,002h	; 550b  .......`........
	defb 0ffh,00ah,002h,000h,0ffh,009h,0f0h,0e5h,0e6h,0ffh,002h,030h,0e7h,0e7h,0e7h,078h	; 551b  ...........0...x
	defb 092h,077h,08dh,0bah,0fch,0d4h,083h,0fch,0aah,0e6h,0e6h,0f1h,0ffh,002h,050h,0ffh	; 552b  .w............P.
	defb 009h,0ffh,000h,0ffh,007h,004h,0ffh,01fh,002h,0ffh,00ah,004h,000h,0f0h,0afh,0d4h	; 553b  ................
	defb 079h,0e7h,0e7h,0e7h,0ffh,002h,030h,0afh,0d4h,08dh,0c7h,0fdh,0beh,0d5h,0c5h,0fch	; 554b  y.....0.........
	defb 0e1h,0bbh,0e7h,0c9h,0e1h,0beh,0fch,0bfh,0ech,08ch,025h,026h,0fah,0ffh,001h,0d1h	; 555b  ..........%&....
	defb 0d8h,0bah,0fch,0cbh,0e7h,0c4h,0b6h,0fch,0d3h,0e6h,0f1h,0ffh,002h,060h,0ffh,009h	; 556b  .............`..
	defb 0ffh,000h,0ffh,007h,008h,0ffh,01fh,002h,0ffh,00ah,002h,000h,0f0h,0c7h,0fdh,0beh	; 557b  ................
	defb 0d5h,0c5h,0fch,0e1h,0bbh,08ch,025h,026h,0e5h,0ffh,002h,030h,0e7h,0e7h,0e7h,0d1h	; 558b  ......%&...0....
	defb 0d8h,0bah,0fch,0cbh,0e7h,0c4h,0b6h,0fch,0d3h,0e5h,0ffh,002h,060h,0ffh,001h,0e7h	; 559b  ............`...
	defb 0e7h,0e7h,0d1h,0d8h,0bah,0fch,0cbh,0e7h,0c4h,0b6h,0fch,0d3h,079h,0e7h,0e7h,0e7h	; 55ab  ............y...
	defb 0ffh,002h,030h,0c4h,0c4h,0c4h,0d9h,0f1h,0ffh,002h,060h,0ffh,009h,0ffh,000h,0ffh	; 55bb  ..0.......`.....
	defb 007h,004h,0ffh,01fh,002h,0ffh,00ah,004h,000h,0f0h,088h,089h,079h,0fch,078h,079h	; 55cb  ............y.xy
	defb 07fh,075h,0e5h,0e5h,0f1h,0ffh,002h,050h,0ffh,009h,0ffh,000h,0ffh,007h,008h,0ffh	; 55db  .u.....P........
	defb 01fh,002h,0ffh,00ah,002h,000h,0f0h,0c4h,0c4h,0c4h,0e7h,0e7h,0e7h,0c4h,0c4h,0c4h	; 55eb  ................
	defb 0f1h,0ffh,002h,080h,0ffh,000h,0ffh,007h,004h,0ffh,01fh,002h,0ffh,00ah,004h,000h	; 55fb  ................
	defb 0ffh,009h,0f0h,0ffh,004h,0fah,0ffh,002h,030h,07dh,08ch,07fh,0fch,075h,07eh,0a1h	; 560b  ........0}...u~.
	defb 0e7h,0e7h,0e7h,0abh,0bah,0c9h,078h,079h,07fh,075h,081h,0fch,0f1h,0ffh,002h,050h	; 561b  ......xy.u.....P
	defb 0ffh,009h,0ffh,000h,0ffh,007h,008h,0ffh,01fh,002h,0ffh,00ah,002h,000h,0f0h,0e7h	; 562b  ................
	defb 0e7h,0e7h,082h,076h,079h,088h,09ch,091h,087h,0fch,0fbh,0c4h,0d9h,0c4h,0d9h,0c4h	; 563b  ...vy...........
	defb 0f1h,0ffh,002h,060h,0ffh,009h,0ffh,000h,0ffh,020h,003h,0ffh,01fh,001h,0ffh,00ah	; 564b  ...`..... ......
	defb 003h,000h,0f0h,0aeh,0d2h,0abh,0fah,0ffh,002h,030h,087h,0fch,076h,07fh,083h,0e5h	; 565b  .........0..v...
	defb 0f1h,0ffh,020h,001h,0ffh,002h,080h,0ffh,000h,0ffh,01fh,002h,0ffh,00ah,002h,000h	; 566b  .. .............
	defb 0ffh,009h,0f0h,0ffh,004h,0fah,0ffh,002h,030h,07dh,075h,085h,096h,0ffh,002h,030h	; 567b  ........0}u....0
	defb 0c4h,0fch,0ach,0afh,0d5h,0ach,0beh,0fch,083h,0fch,0e6h,0ffh,002h,040h,0ffh,001h	; 568b  .............@..
	defb 027h,08ch,0c7h,0fdh,0beh,0d5h,0c5h,0fch,0e1h,0bbh,079h,0fch,028h,0aah,083h,0f1h	; 569b  '.........y.(...
	defb 0ffh,002h,050h,0ffh,009h,0ffh,000h,0ffh,007h,004h,0ffh,020h,003h,0ffh,01fh,001h	; 56ab  ..P........ ....
	defb 0ffh,00ah,003h,000h,0f0h,088h,0a1h,083h,0fch,087h,0aah,0e6h,0f1h,0ffh,020h,001h	; 56bb  .............. .
	defb 0ffh,002h,060h,0ffh,009h,0ffh,000h,0ffh,01fh,002h,0ffh,00ah,004h,000h,0f0h,0e6h	; 56cb  ..`.............
	defb 0e6h,075h,075h,079h,07ch,0fch,0a1h,088h,07dh,087h,0a0h,075h,076h,088h,0aah,0e6h	; 56db  .uuy|...}..uv...
	defb 0e6h,0afh,0d4h,08dh,000h,007h,083h,0fch,0aah,0e6h,0f1h,0ffh,002h,080h,0ffh,000h	; 56eb  ................
	defb 0ffh,007h,008h,0ffh,01fh,002h,0ffh,00ah,002h,000h,0ffh,009h,0f0h,0ffh,004h,0fah	; 56fb  ................
	defb 0ffh,002h,030h,082h,075h,085h,08ch,0adh,0bdh,0fch,0a0h,093h,086h,093h,09eh,0aah	; 570b  ..0.u...........
	defb 0e6h,0f1h,0ffh,002h,080h,0ffh,009h,0ffh,000h,0ffh,020h,003h,0ffh,01fh,001h,0ffh	; 571b  .......... .....
	defb 00ah,000h,000h,0f0h,0e7h,0e7h,0e7h,0e7h,0d1h,0d8h,0bah,0fch,0cbh,0e5h,0ffh,002h	; 572b  ................
	defb 030h,0e7h,0e7h,0e7h,082h,09dh,08dh,0e5h,0e5h,0f1h,0ffh,020h,001h,0ffh,002h,050h	; 573b  0.......... ...P
	defb 0ffh,009h,0ffh,000h,0ffh,01fh,002h,0f0h,088h,0a1h,083h,0fch,0e6h,0ffh,002h,030h	; 574b  ...............0
	defb 07dh,09dh,08dh,0e5h,0e5h,0ffh,002h,050h,0ffh,007h,001h,0e7h,0e7h,0e7h,076h,09fh	; 575b  }......P......v.
	defb 0a2h,0e6h,0e6h,0f1h,0ffh,002h,060h,0ffh,009h,0ffh,000h,0ffh,020h,003h,0ffh,01fh	; 576b  ......`..... ...
	defb 001h,0f0h,0d1h,0d8h,0bah,0fch,0cbh,0e7h,0e7h,0e7h,0f1h,0ffh,020h,001h,0ffh,002h	; 577b  ............ ...
	defb 050h,0ffh,009h,0ffh,000h,0ffh,01fh,002h,0f0h,07dh,0a1h,088h,0c4h,0fch,0b0h,088h	; 578b  P........}......
	defb 0a2h,0e6h,0e5h,0ffh,002h,030h,0e7h,0e7h,0e7h,088h,089h,079h,08ch,092h,084h,079h	; 579b  .....0.....y...y
	defb 0fch,075h,083h,0fch,0aah,0e6h,0e6h,0f1h,0ffh,002h,080h,0ffh,000h,0ffh,007h,008h	; 57ab  .u..............
	defb 0ffh,01fh,002h,0ffh,009h,0f0h,088h,0a1h,087h,0e7h,0e7h,0e7h,075h,092h,092h,086h	; 57bb  ............u...
	defb 0fch,029h,09ah,088h,079h,0aah,083h,08ch,079h,0e5h,0e5h,0f1h,0ffh,002h,060h,0ffh	; 57cb  .)..y...y.....`.
	defb 009h,0ffh,000h,0ffh,007h,004h,0ffh,01fh,002h,0f0h,0ffh,004h,0fah,083h,0fah,0ffh	; 57db  ................
	defb 002h,020h,083h,080h,07ch,086h,07bh,09dh,0e6h,0e6h,0ffh,002h,030h,0afh,0d4h,08dh	; 57eb  . ..|.{.....0...
	defb 000h,007h,083h,0fch,0aah,0e6h,0ffh,002h,040h,0ffh,001h,07dh,09dh,08dh,0cfh,0cch	; 57fb  ........@..}....
	defb 083h,0fch,0fbh,0cfh,0cch,089h,084h,079h,0fch,075h,088h,075h,0e6h,0e6h,0f1h,0ffh	; 580b  .......y.u.u....
	defb 002h,040h,0ffh,002h,060h,0ffh,009h,0ffh,000h,0ffh,007h,008h,0ffh,020h,003h,0ffh	; 581b  .@..`........ ..
	defb 01fh,001h,0f0h,0d1h,0d8h,0bah,0fch,0cbh,0fah,078h,092h,077h,091h,0a1h,087h,076h	; 582b  .........x.w...v
	defb 089h,0e7h,0e7h,0e7h,0f1h,0ffh,020h,001h,0ffh,002h,050h,0ffh,009h,0ffh,000h,0ffh	; 583b  ...... ...P.....
	defb 01fh,002h,0f0h,0adh,0b9h,083h,0fch,0aah,0e7h,0e7h,0e7h,0ffh,002h,020h,0afh,0d4h	; 584b  ............. ..
	defb 089h,08dh,02ah,02bh,096h,074h,09ch,0e7h,0e7h,0e7h,0f1h,0ffh,002h,060h,0ffh,000h	; 585b  ..*+.t.......`..
	defb 0ffh,00ah,001h,000h,0ffh,01fh,002h,0ffh,009h,0f0h,0ffh,004h,0fah,07dh,075h,085h	; 586b  .............}u.
	defb 08dh,09fh,083h,07fh,08ch,0b4h,0c5h,0fdh,0ech,083h,0fch,0fbh,0ffh,002h,030h,0ffh	; 587b  ..............0.
	defb 001h,0feh,0c7h,0fdh,0beh,0d5h,0c5h,0fch,0e1h,0bbh,079h,0fch,09fh,083h,07fh,089h	; 588b  ..........y.....
	defb 02ch,081h,086h,028h,0aah,083h,0d5h,0c8h,0fch,0e1h,0beh,083h,0fch,0fbh,0ffh,002h	; 589b  ,..(............
	defb 030h,0ffh,001h,0feh,0ceh,0bch,08ch,02ah,02bh,08dh,09fh,083h,07fh,08ch,096h,08ch	; 58ab  0......*+.......
	defb 0a0h,076h,077h,085h,07ch,086h,075h,09ch,083h,0fch,07ch,083h,0fch,0fbh,0ffh,002h	; 58bb  .vw.|.u...|.....
	defb 060h,0ffh,001h,0e7h,0e7h,0e7h,082h,076h,083h,0fch,088h,0fah,0ffh,002h,040h,055h	; 58cb  `......v......@U
	defb 02dh,08ch,087h,07ah,0fah,0cfh,0adh,0aeh,0d8h,0bbh,086h,0fch,08ch,09bh,096h,08ch	; 58db  -..z............
	defb 089h,0ffh,001h,099h,0aah,086h,08dh,075h,083h,07dh,087h,079h,0fch,074h,09ch,083h	; 58eb  .......u.}.y.t..
	defb 0fch,09eh,076h,0f1h,0ffh,002h,0a0h,0ffh,009h,0ffh,000h,0ffh,007h,00eh,0ffh,01fh	; 58fb  ..v.............
	defb 000h,0ffh,00ah,000h,000h,0f0h,0e7h,0e7h,0e7h,0e7h,0e7h,0f1h,0ffh,002h,060h,0ffh	; 590b  ..............`.
	defb 009h,0ffh,000h,0ffh,007h,008h,0ffh,01fh,002h,0ffh,00ah,001h,000h,0f0h,082h,08ch	; 591b  ................
	defb 099h,076h,083h,0fch,088h,0e7h,0e7h,0e7h,0ffh,002h,060h,0ffh,001h,0ffh,007h,00ch	; 592b  .v........`.....
	defb 0ffh,01fh,002h,0ffh,020h,002h,0feh,06bh,05ah,067h,05dh,05ah,066h,0e7h,061h,05ah	; 593b  .... ..kZg]Zf.aZ
	defb 063h,062h,065h,05eh,0f2h,0d1h,0d8h,0bah,0fch,0cbh,0e7h,0c4h,0b6h,0fch,0d3h,0f3h	; 594b  cbe^............
	defb 0ffh,020h,001h,0fbh,0ffh,002h,060h,0ffh,001h,0ffh,020h,002h,0feh,05eh,065h,062h	; 595b  . ....`... ..^eb
	defb 063h,05ah,061h,0e7h,066h,05ah,05dh,067h,05ah,06bh,0f2h,0aeh,0d2h,0abh,0e7h,0c9h	; 596b  cZa.fZ]gZk......
	defb 0e1h,0beh,0fch,0bfh,0ech,0f3h,0ffh,020h,001h,08ch,0ffh,001h,07eh,079h,07eh,099h	; 597b  ....... ....~y~.
	defb 093h,0fbh,0ffh,002h,0ffh,0ffh,007h,008h,0ffh,009h,0feh,027h,079h,0fch,09fh,083h	; 598b  ...........'y...
	defb 07fh,08ch,017h,018h,0a0h,02eh,02fh,080h,09ch,083h,095h,089h,0fah,030h,0b7h,0bfh	; 599b  ....../......0..
	defb 0e1h,0bbh,0deh,0ech,031h,08ch,0ffh,001h,0c4h,0fch,0ach,0afh,0d5h,0ach,0beh,0fch	; 59ab  ....1...........
	defb 0a0h,020h,014h,07fh,086h,075h,083h,0e7h,0e7h,0e7h,0ffh,002h,040h,0ffh,001h,0feh	; 59bb  . ...u......@...
	defb 027h,09ah,07fh,075h,088h,0fbh,074h,08ch,078h,075h,091h,0fch,09dh,095h,0e7h,0e7h	; 59cb  '..u..t.xu......
	defb 0e7h,0ffh,002h,0a0h,0ffh,009h,0feh,09fh,083h,07fh,08dh,087h,0fch,076h,07fh,086h	; 59db  .............v..
	defb 096h,027h,0a0h,07dh,077h,083h,032h,033h,034h,089h,088h,09bh,083h,079h,0aah,083h	; 59eb  .'.}w.234....y..
	defb 0fbh,0ffh,002h,060h,0ffh,001h,0feh,026h,087h,0fch,096h,08ch,07dh,09eh,079h,09ah	; 59fb  ...`...&....}.y.
	defb 0fah,09fh,083h,07fh,08dh,027h,08ch,081h,088h,079h,08dh,0fch,079h,09bh,0a0h,093h	; 5a0b  .....'...y..y...
	defb 086h,0ffh,001h,082h,083h,0fch,0aah,083h,0fbh,09fh,083h,07fh,08dh,027h,0a0h,07dh	; 5a1b  .............'.}
	defb 077h,099h,076h,087h,079h,0fch,0a1h,08dh,0fch,0aah,083h,0fbh,0ffh,002h,0a0h,0ffh	; 5a2b  w.v.y...........
	defb 009h,0feh,083h,0fch,079h,0fch,0e7h,0e7h,0e7h,09fh,083h,07fh,08dh,054h,050h,004h	; 5a3b  ....y........TP.
	defb 079h,079h,0aah,086h,096h,0b3h,0e1h,0b0h,0d8h,08ch,074h,09ch,0ffh,001h,000h,0aeh	; 5a4b  yy........t.....
	defb 0c5h,0c6h,07fh,079h,085h,07bh,09dh,088h,079h,0aah,083h,0fbh,0ffh,002h,060h,0ffh	; 5a5b  ...y.{..y.....`.
	defb 001h,0feh,027h,08dh,0fah,0ffh,002h,030h,0c7h,0fdh,0beh,0d5h,0c5h,0fch,0e1h,0bbh	; 5a6b  ..'....0........
	defb 0e7h,0c9h,0e1h,0beh,0fch,0bfh,0ech,08dh,035h,000h,096h,07ah,085h,0fch,079h,088h	; 5a7b  ........5..z..y.
	defb 075h,0ffh,001h,091h,087h,0fch,021h,0c7h,0fdh,0b1h,088h,0c4h,0fch,0ach,0afh,0d5h	; 5a8b  u.....!.........
	defb 0ach,0beh,0fch,0a0h,0e7h,0e7h,0e7h,0ffh,002h,0a0h,0ffh,009h,0feh,09fh,083h,07fh	; 5a9b  ................
	defb 08ch,092h,07ch,083h,0fch,0e7h,0e7h,0e7h,09fh,083h,07fh,08dh,027h,0a0h,07dh,077h	; 5aab  ..|.........'.}w
	defb 09ch,07dh,087h,08dh,0ffh,001h,086h,0fch,07ah,088h,079h,0aah,083h,0f1h,0ffh,002h	; 5abb  .}......z.y.....
	defb 080h,0ffh,009h,0ffh,000h,0ffh,01fh,002h,0ffh,00ah,004h,000h,0f0h,0d1h,0d8h,0bah	; 5acb  ................
	defb 0fch,0cbh,0e7h,0c4h,0b6h,0fch,0d3h,0e7h,0e7h,0e7h,0ffh,002h,040h,0aeh,0d2h,0abh	; 5adb  ............@...
	defb 0e7h,0c9h,0e1h,0beh,0fch,0bfh,0ech,0e5h,0e5h,0ffh,001h,0ffh,007h,002h,0e7h,0e7h	; 5aeb  ................
	defb 0e7h,0adh,0b9h,083h,0fch,0e7h,0e7h,0e7h,0f1h,0ffh,002h,060h,0ffh,009h,0ffh,000h	; 5afb  ...........`....
	defb 0ffh,007h,008h,0ffh,01fh,002h,0ffh,00ah,002h,000h,0f0h,0d1h,0d8h,0bah,0fch,0cbh	; 5b0b  ................
	defb 0e7h,0c4h,0b6h,0fch,0d3h,079h,0e7h,0e7h,0e7h,0ffh,002h,030h,027h,079h,0fch,09fh	; 5b1b  .....y.....0'y..
	defb 083h,07fh,08ch,036h,0a0h,0e7h,0e7h,0e7h,0ffh,001h,0feh,0b6h,0fch,0e0h,0adh,0bah	; 5b2b  ...6............
	defb 0fch,0d8h,096h,0b2h,0bbh,089h,07fh,088h,079h,0aah,083h,074h,08ch,000h,079h,0fch	; 5b3b  ........y..t..y.
	defb 0e7h,0e7h,0e7h,0f1h,0ffh,002h,080h,0ffh,000h,0ffh,020h,003h,0ffh,01fh,001h,0ffh	; 5b4b  .......... .....
	defb 00ah,003h,000h,0ffh,009h,0f0h,0aeh,0d2h,0abh,0e6h,0e6h,0e7h,0e7h,0e7h,0c7h,0fdh	; 5b5b  ................
	defb 0beh,0d5h,0c5h,0fch,0e1h,0bbh,079h,0fch,075h,0aah,086h,075h,083h,0fbh,0ffh,002h	; 5b6b  ......y.u..u....
	defb 060h,0ffh,001h,0ffh,020h,005h,0feh,0f2h,078h,092h,077h,079h,0fch,087h,0fch,07dh	; 5b7b  `... ...x.wy...}
	defb 089h,075h,099h,076h,087h,0fah,088h,089h,0a0h,07fh,099h,076h,087h,0fah,078h,092h	; 5b8b  .u.v.......v..x.
	defb 077h,08dh,0ffh,001h,09fh,083h,07fh,08ch,025h,026h,083h,0fch,0fbh,025h,026h,08ch	; 5b9b  w.......%&...%&.
	defb 078h,079h,07fh,083h,0bch,0cah,08dh,09fh,083h,07fh,08ch,078h,079h,07fh,083h,0ffh	; 5bab  xy.........xy...
	defb 001h,0bch,0cah,0fbh,0ffh,002h,040h,09fh,083h,07fh,08dh,0abh,0b2h,0c9h,079h,09ah	; 5bbb  ......@.......y.
	defb 025h,026h,0a0h,087h,09bh,079h,077h,07eh,08bh,08dh,0fch,088h,09ah,0a1h,0f3h,0ffh	; 5bcb  %&...yw~........
	defb 020h,003h,087h,088h,0f1h,0ffh,020h,001h,0ffh,002h,060h,0ffh,000h,0ffh,020h,003h	; 5bdb   ..... ...`... .
	defb 087h,088h,0f1h,0ffh,020h,001h,0ffh,002h,080h,0ffh,000h,0ffh,007h,00eh,0ffh,01fh	; 5beb  .... ...........
	defb 002h,0ffh,00ah,002h,000h,0ffh,009h,0f0h,027h,079h,0fch,0e7h,0e7h,0e7h,082h,0a1h	; 5bfb  ........'y......
	defb 088h,07dh,087h,0a0h,0fbh,0ffh,002h,080h,0ffh,001h,0ffh,007h,00ah,0feh,0e7h,0e7h	; 5c0b  .}..............
	defb 0e7h,082h,08ch,07dh,087h,08dh,0fch,0a0h,0ffh,002h,030h,096h,076h,037h,07fh,038h	; 5c1b  ...}......0.v7.8
	defb 07bh,07ah,07ah,083h,079h,0aah,083h,0fbh,0ffh,002h,060h,0ffh,001h,0feh,0e7h,0e7h	; 5c2b  {zz.y.....`.....
	defb 0e7h,09fh,083h,07fh,08dh,085h,079h,09dh,083h,0fbh,09fh,083h,07fh,08dh,000h,0a0h	; 5c3b  ......y.........
	defb 0b7h,0bfh,0e1h,0bbh,080h,09ch,0ffh,001h,085h,096h,09bh,079h,0fch,0fah,00bh,039h	; 5c4b  ...........y...9
	defb 08ch,083h,092h,07fh,075h,0a0h,0abh,0b2h,0c9h,089h,0b7h,0bfh,0e1h,0bbh,07eh,09dh	; 5c5b  ....u.........~.
	defb 086h,0ffh,001h,075h,083h,08ch,079h,096h,07fh,09dh,088h,075h,0fbh,0ffh,002h,080h	; 5c6b  ...u..y....u....
	defb 0ffh,007h,008h,0ffh,009h,0feh,0d1h,0d8h,0bah,0fch,0cbh,099h,0fah,09fh,083h,07fh	; 5c7b  ................
	defb 08ch,0b4h,0c5h,0fdh,0ech,0fbh,0ffh,002h,030h,079h,088h,07fh,094h,07dh,087h,08dh	; 5c8b  ........0y...}..
	defb 088h,075h,0aah,0fbh,0ffh,001h,0feh,09fh,083h,07fh,079h,0fch,075h,088h,07ch,09dh	; 5c9b  .u........y.u.|.
	defb 08dh,0fch,0fah,078h,092h,077h,08dh,035h,03ah,08ch,0aeh,0d2h,0abh,0e7h,0ffh,001h	; 5cab  ...x.w.5:.......
	defb 0c9h,0e1h,0beh,0fch,0bfh,0ech,087h,088h,09ch,0fbh,0ffh,002h,040h,0ffh,001h,0feh	; 5cbb  ............@...
	defb 03bh,03ch,0a0h,096h,0aah,083h,0c9h,0b6h,0e0h,0adh,099h,09bh,0fah,083h,092h,07fh	; 5ccb  .<..............
	defb 075h,0a0h,096h,0aah,083h,07ah,079h,075h,08ch,0ffh,001h,091h,076h,079h,0fch,008h	; 5cdb  u....zyu....vy..
	defb 07ah,09ch,0b0h,0bbh,079h,0fch,074h,09ch,0fbh,0ffh,002h,0a0h,0ffh,009h,0feh,075h	; 5ceb  z...y.t........u
	defb 075h,079h,0fah,076h,083h,079h,0fch,076h,086h,0fch,08dh,088h,075h,0fbh,0ffh,002h	; 5cfb  uy.v.y.v....u...
	defb 040h,0ffh,001h,07fh,0a1h,07fh,0fch,09ch,096h,08ch,079h,0fch,080h,090h,0fch,086h	; 5d0b  @.........y.....
	defb 035h,03ah,087h,088h,09ch,0fbh,0ffh,002h,060h,0ffh,001h,0feh,09fh,083h,07fh,08ch	; 5d1b  5:......`.......
	defb 099h,076h,089h,000h,0a0h,076h,083h,079h,0fch,075h,0fah,0ffh,002h,030h,089h,07bh	; 5d2b  .v...v.y.u...0.{
	defb 093h,0fah,0ffh,002h,030h,07eh,07ch,0fch,080h,093h,0e7h,0e7h,0e7h,0f1h,0ffh,002h	; 5d3b  ....0~|.........
	defb 080h,0ffh,009h,0ffh,000h,0ffh,01fh,002h,0ffh,00ah,001h,000h,0f0h,09fh,083h,07fh	; 5d4b  ................
	defb 08ch,07fh,0a1h,07fh,0fch,083h,096h,08ch,0fah,082h,09dh,08dh,0e7h,0e7h,0e7h,0ffh	; 5d5b  ................
	defb 002h,030h,078h,08ch,09dh,08ch,0b5h,0ach,0b1h,0fch,003h,0f1h,0ffh,002h,060h,0ffh	; 5d6b  .0x...........`.
	defb 009h,0ffh,000h,0ffh,020h,003h,0ffh,01fh,001h,0ffh,00ah,000h,000h,0f0h,0aeh,0d2h	; 5d7b  .... ...........
	defb 0abh,0e7h,0e7h,0e7h,0e5h,0f1h,0ffh,020h,001h,0ffh,002h,080h,0ffh,000h,0ffh,01fh	; 5d8b  ....... ........
	defb 002h,0ffh,00ah,001h,000h,0ffh,009h,0f0h,0ffh,004h,0fah,0b6h,0fch,0dch,0cah,0ech	; 5d9b  ................
	defb 08dh,078h,07bh,08ch,0ffh,020h,005h,000h,0aeh,0c5h,0c6h,019h,01ah,01bh,0ffh,020h	; 5dab  .x{.. .........
	defb 001h,089h,0ffh,001h,087h,09ah,09fh,09dh,086h,075h,09ch,0fbh,0ffh,002h,060h,0ffh	; 5dbb  .........u....`.
	defb 001h,0feh,009h,09ah,08dh,000h,0aeh,0c5h,0c6h,0a0h,021h,022h,07eh,081h,09ch,092h	; 5dcb  ..........!"~...
	defb 086h,0fch,0fah,009h,03dh,089h,08dh,0fah,0ffh,001h,086h,0a0h,083h,0fch,07eh,088h	; 5ddb  ....=.........~.
	defb 075h,08dh,080h,0fch,083h,0fch,0fbh,0ffh,002h,050h,0ffh,001h,0feh,075h,082h,07ch	; 5deb  u........P...u.|
	defb 0fch,0aah,0e6h,0e6h,075h,092h,088h,09ah,092h,089h,074h,076h,0fbh,0ffh,002h,080h	; 5dfb  ....u.....tv....
	defb 0ffh,009h,0feh,0b6h,0fch,0dch,0cah,0ech,089h,08dh,0ffh,004h,0fah,0ffh,002h,040h	; 5e0b  ...............@
	defb 078h,092h,077h,079h,0fch,02ch,03eh,075h,083h,0fch,0fbh,0ffh,002h,080h,0ffh,009h	; 5e1b  x.wy.,>u........
	defb 0feh,0ffh,004h,0fah,075h,075h,079h,0fbh,0f2h,0c9h,0b7h,0bah,0ech,0e7h,0b7h,0bfh	; 5e2b  ....uuy.........
	defb 0e1h,0bbh,0deh,0ech,0f3h,08dh,0ffh,001h,0ffh,007h,010h,0ffh,020h,002h,0f2h,0d3h	; 5e3b  ............ ...
	defb 0b6h,0c6h,0d9h,0ech,03fh,0f3h,0ffh,020h,001h,0a0h,0ffh,007h,008h,040h,041h,080h	; 5e4b  ....?.. .....@A.
	defb 09ch,0fbh,0ffh,001h,074h,08ch,0f2h,0d3h,0b6h,0c6h,0d9h,0ech,042h,0f3h,08ch,043h	; 5e5b  ....t.......B..C
	defb 044h,045h,083h,0fch,0fbh,0ffh,002h,0a0h,0ffh,001h,0feh,046h,047h,0b5h,0fch,0ach	; 5e6b  DE.........FG...
	defb 086h,0fch,074h,09ch,0fah,0ffh,007h,010h,0ffh,020h,002h,0f2h,065h,0ech,0aeh,0d8h	; 5e7b  ..t...... ..e...
	defb 0b6h,0fch,0dch,0d3h,0f3h,0ffh,020h,001h,079h,0fch,0ffh,007h,008h,088h,07ch,09dh	; 5e8b  ...... .y.....|.
	defb 08dh,0fch,0ffh,001h,000h,007h,089h,08dh,0fah,083h,078h,081h,0a1h,082h,0fch,0aah	; 5e9b  ..........x.....
	defb 0e6h,0ffh,002h,0a0h,0ffh,007h,00ch,0ffh,020h,002h,0ffh,009h,0f2h,065h,0ech,0aeh	; 5eab  ........ ....e..
	defb 0d8h,0b6h,0fch,0dch,0d3h,0f3h,0ffh,020h,001h,08dh,0c4h,0fch,0ach,0afh,019h,01ah	; 5ebb  ....... ........
	defb 01bh,089h,074h,09ch,0fbh,0ffh,001h,0feh,09fh,079h,0aah,083h,088h,0fah,0ffh,002h	; 5ecb  ..t......y......
	defb 030h,0ffh,004h,0e7h,0e7h,0e7h,0ffh,002h,0a0h,0ffh,007h,00eh,0ffh,009h,0feh,0e7h	; 5edb  0...............
	defb 0e7h,0e7h,07dh,09dh,086h,0fch,0fah,0ffh,002h,028h,097h,0aah,087h,0ffh,002h,030h	; 5eeb  ..}......(.....0
	defb 08bh,094h,09dh,09ch,0e7h,0e7h,0e7h,0ffh,007h,012h,087h,076h,07eh,0a1h,0e7h,0e7h	; 5efb  ...........v~...
	defb 0e7h,0e7h,0f1h,0ffh,002h,080h,0ffh,007h,008h,0ffh,009h,0ffh,000h,0ffh,020h,003h	; 5f0b  .............. .
	defb 0ffh,01fh,001h,0ffh,00ah,000h,000h,0ffh,007h,002h,0f0h,0aeh,0d2h,0abh,0aah,0e6h	; 5f1b  ................
	defb 0e6h,0f1h,0ffh,020h,001h,0ffh,002h,080h,0ffh,007h,008h,0ffh,009h,0ffh,000h,0ffh	; 5f2b  ... ............
	defb 020h,002h,0ffh,01fh,004h,0f0h,0e7h,0e7h,0e7h,0aeh,0d2h,0abh,0e7h,0c9h,0e1h,0beh	; 5f3b   ...............
	defb 0fch,0bfh,0ech,08dh,0ffh,002h,030h,0e7h,0e7h,0e7h,048h,0a1h,086h,0fch,075h,092h	; 5f4b  ......0...H...u.
	defb 080h,0f1h,0ffh,002h,040h,0ffh,009h,0ffh,000h,0ffh,020h,003h,0ffh,01fh,000h,0ffh	; 5f5b  ....@..... .....
	defb 007h,00eh,0f0h,0e7h,0e7h,0e7h,0e7h,0f1h,0ffh,007h,008h,0ffh,020h,001h,0ffh,002h	; 5f6b  ............ ...
	defb 0a0h,0ffh,009h,0ffh,000h,0ffh,01fh,002h,0ffh,00ah,004h,000h,0f0h,0ffh,004h,0fah	; 5f7b  ................
	defb 0ffh,002h,050h,075h,07dh,076h,0e6h,0e6h,0f1h,0ffh,002h,050h,0ffh,009h,0ffh,000h	; 5f8b  ..Pu}v.....P....
	defb 0ffh,020h,003h,0ffh,01fh,001h,0ffh,00ah,003h,000h,0f0h,0d1h,0d8h,0bah,0fch,0cbh	; 5f9b  . ..............
	defb 0e5h,0e7h,0e7h,0e7h,0f1h,0ffh,020h,001h,0ffh,002h,060h,0ffh,009h,0ffh,000h,0ffh	; 5fab  ...... ...`.....
	defb 01fh,002h,0ffh,00ah,004h,000h,0f0h,0afh,0d4h,08dh,0ffh,002h,040h,0d1h,0d8h,0bah	; 5fbb  ............@...
	defb 0fch,0cbh,0e7h,0c4h,0b6h,0fch,0d3h,0fbh,0ffh,002h,030h,07fh,079h,0fch,088h,075h	; 5fcb  ..........0.y..u
	defb 0c4h,0fch,0adh,0d8h,0bdh,0dah,0e7h,0c4h,0d8h,0bah,0ech,0ffh,001h,0feh,082h,07fh	; 5fdb  ................
	defb 086h,0e7h,0e7h,0e7h,0ffh,002h,030h,0c7h,0fdh,0beh,0d5h,0c5h,0fch,0e1h,0bbh,08ch	; 5feb  ......0.........
	defb 0ffh,002h,030h,025h,026h,0f1h,0ffh,002h,080h,0ffh,000h,0ffh,020h,003h,0ffh,01fh	; 5ffb  ..0%&....... ...
	defb 001h,0ffh,00ah,003h,000h,0ffh,009h,0f0h,0e7h,0e7h,0e7h,09fh,079h,0aah,083h,0fah	; 600b  ............y...
	defb 0d1h,0d8h,0bah,0fch,0cbh,0fbh,0ffh,002h,030h,0ffh,001h,0feh,0b6h,0fch,0dch,0cah	; 601b  ........0.......
	defb 0ech,0a0h,083h,080h,07ch,089h,075h,07dh,076h,0fbh,0ffh,002h,030h,083h,083h,0fch	; 602b  ....|.u}v...0...
	defb 07fh,0fah,0ffh,002h,030h,0afh,0d4h,051h,000h,086h,0fch,0e7h,0e7h,0e7h,0ffh,002h	; 603b  ....0..Q........
	defb 060h,0ffh,001h,078h,092h,077h,08dh,076h,086h,0fch,0a0h,0b3h,0b0h,0fch,07fh,086h	; 604b  `..x.w.v........
	defb 075h,09ch,0fbh,0c6h,0fch,0d1h,0b7h,0bah,0ech,096h,096h,0aah,086h,075h,088h,075h	; 605b  u............u.u
	defb 0fbh,0ffh,002h,050h,0ffh,001h,0e7h,0e7h,0e7h,0b1h,0dfh,0adh,0aeh,0d8h,0a0h,099h	; 606b  ...P............
	defb 0a1h,086h,0fch,07ah,086h,07bh,09dh,0e6h,0ffh,001h,0afh,0d4h,083h,084h,083h,0fch	; 607b  ...z.{..........
	defb 07ch,086h,0fch,08dh,087h,0fch,076h,089h,096h,088h,09ah,0a1h,0fbh,0ffh,002h,080h	; 608b  |.....v.........
	defb 0ffh,009h,0feh,0afh,0d4h,079h,0fch,07fh,0aah,08dh,0fdh,075h,07fh,083h,09ah,0e7h	; 609b  .....y.....u....
	defb 0e7h,0e7h,064h,06ch,05dh,05fh,089h,09dh,0a1h,09ah,07bh,07fh,086h,07bh,09dh,0fbh	; 60ab  ..dl]_....{..{..
	defb 0ffh,001h,07dh,07dh,089h,049h,0cah,0b5h,0ach,0d3h,0a0h,04ah,04bh,080h,09ch,099h	; 60bb  ..}}.I.....JK...
	defb 076h,089h,088h,0f1h,0ffh,020h,001h,0ffh,002h,080h,0ffh,009h,0ffh,000h,0ffh,01fh	; 60cb  v.... ..........
	defb 002h,0ffh,00ah,004h,000h,0f0h,0afh,0d4h,08dh,04ch,04dh,07eh,09dh,09ch,08ch,079h	; 60db  .........LM~...y
	defb 0fch,07ah,09ah,075h,088h,0a1h,083h,0fch,081h,0fch,0f1h,0ffh,002h,060h,0ffh,009h	; 60eb  .z.u.........`..
	defb 0ffh,000h,0ffh,020h,003h,0ffh,01fh,001h,0ffh,00ah,003h,000h,0f0h,0e7h,0e7h,0e7h	; 60fb  ... ............
	defb 07fh,0fch,0a7h,0fah,0ffh,002h,040h,091h,079h,08ch,04eh,04fh,0a0h,07eh,079h,0fch	; 610b  ......@.y.NO.~y.
	defb 081h,0f1h,0ffh,020h,001h,0ffh,002h,080h,0ffh,009h,0ffh,000h	; 611b  ... ........

; ======================================================================
; CODIGO 0x6127..0x612d  (6 bytes)
; ======================================================================


L_6127:
	ld hl,0612dh		;6127   ; HL = las 80 letras que van delante (fuente_a_ram)
	jp 0161dh		;612a   ; -> nucleo fuente_a_ram

; ----------------------------------------------------------------------
; DATOS letras_612d: 80 letras de 8 x 8 a 1 bit (0x280 bytes) que 0x6127 pone
;   delante de la fuente
;   0x612d..0x63ad  (640 bytes)
DATA_letras_612d:
	defb 020h,03eh,048h,03eh,028h,07fh,008h,008h	; 612d   >H>(...
	defb 044h,05fh,0e4h,05fh,04eh,05fh,04ah,046h	; 6135  D_._N_JF
	defb 000h,008h,008h,07fh,008h,008h,008h,03eh	; 613d  .......>
	defb 020h,0f7h,001h,077h,004h,074h,055h,077h	; 6145   ..w.tUw
	defb 044h,04eh,04ah,0ffh,0eeh,04eh,055h,06fh	; 614d  DNJ..NUo
	defb 08eh,04ah,00eh,0dfh,055h,055h,051h,0bfh	; 6155  .J..UUQ.
	defb 008h,03eh,008h,07fh,010h,012h,022h,03dh	; 615d  .>...."=
	defb 021h,076h,002h,077h,002h,077h,055h,077h	; 6165  !v.w.wUw
	defb 024h,04ah,0b4h,04ah,0dfh,04ah,054h,05bh	; 616d  $J.J.JT[
	defb 050h,05fh,0e0h,0efh,055h,07fh,055h,05eh	; 6175  P_..U.U^
	defb 008h,03eh,014h,07fh,03eh,03eh,055h,04fh	; 617d  .>..>>UO
	defb 004h,0eeh,0a4h,0bfh,0a4h,0aeh,0f5h,004h	; 6185  ........
	defb 02ah,02ah,07fh,02ah,02ah,02eh,020h,01fh	; 618d  **.**. .
	defb 03eh,02ah,03eh,02ah,01ch,036h,055h,014h	; 6195  >*>*.6U.
	defb 07fh,049h,07fh,03eh,03eh,008h,07fh,008h	; 619d  .I.>>...
	defb 008h,03eh,01ch,03eh,00ah,07fh,03eh,008h	; 61a5  .>.>..>.
	defb 008h,008h,008h,00eh,008h,008h,008h,07fh	; 61ad  ........
	defb 000h,0feh,0b2h,0deh,0b0h,0bah,0d4h,09bh	; 61b5  ........
	defb 07fh,041h,05dh,05dh,04bh,05dh,041h,07fh	; 61bd  .A]]K]A.
	defb 07fh,044h,05fh,053h,05fh,044h,056h,0adh	; 61c5  .D_S_DV.
	defb 03eh,004h,008h,07fh,008h,008h,018h,008h	; 61cd  >.......
	defb 008h,010h,03eh,024h,024h,07fh,014h,063h	; 61d5  ..>$$..c
	defb 036h,036h,008h,07fh,014h,063h,036h,036h	; 61dd  66...c66
	defb 03fh,029h,03fh,029h,03fh,029h,029h,04bh	; 61e5  ?)?)?))K
	defb 024h,0ffh,024h,02ah,074h,0a5h,02ah,035h	; 61ed  $.$*t.*5
	defb 008h,014h,022h,07fh,012h,012h,022h,04ch	; 61f5  .."..."L
	defb 000h,054h,054h,0ffh,0e4h,04eh,044h,05fh	; 61fd  .TT..ND_
	defb 028h,0a8h,0ffh,0b5h,02bh,065h,0a9h,022h	; 6205  (...+e."
	defb 024h,07fh,054h,03eh,022h,03eh,03eh,063h	; 620d  $.T>">>c
	defb 028h,03eh,048h,008h,03eh,008h,008h,07fh	; 6215  (>H.>...
	defb 008h,07fh,014h,07fh,054h,07eh,044h,0bfh	; 621d  ....T~D.
	defb 024h,03fh,04eh,0dfh,051h,04eh,044h,04ch	; 6225  $?N.QNDL
	defb 000h,008h,008h,00eh,028h,028h,028h,07fh	; 622d  ....(((.
	defb 022h,073h,00fh,072h,00eh,076h,05fh,071h	; 6235  "s.r.v_q
	defb 000h,02eh,040h,01fh,022h,062h,022h,026h	; 623d  ..@."b"&
	defb 008h,008h,07fh,008h,008h,014h,022h,041h	; 6245  ......"A
	defb 020h,03fh,05ch,03eh,002h,02ah,019h,065h	; 624d   ?\>.*.e
	defb 000h,004h,074h,056h,0b5h,014h,024h,044h	; 6255  ..tV..$D
	defb 01ch,024h,03eh,00ah,07fh,03eh,008h,018h	; 625d  .$>..>..
	defb 008h,07fh,010h,01eh,012h,012h,02ah,044h	; 6265  ......*D
	defb 010h,020h,07fh,041h,05dh,055h,05dh,043h	; 626d  . .A]U]C
	defb 009h,03eh,00ch,07fh,018h,06eh,002h,00ch	; 6275  .>...n..
	defb 022h,072h,00fh,072h,002h,072h,052h,072h	; 627d  "r.r.rRr
	defb 000h,03eh,008h,05dh,05dh,05dh,041h,07fh	; 6285  .>.]]]A.
	defb 008h,02ah,01ch,07eh,002h,03eh,002h,07eh	; 628d  .*.~.>.~
	defb 004h,0efh,0a4h,0ffh,0a2h,0bfh,0eah,006h	; 6295  ........
	defb 014h,03eh,014h,014h,07fh,014h,022h,041h	; 629d  .>...."A
	defb 01eh,024h,07fh,042h,05ch,054h,051h,09fh	; 62a5  .$.B\TQ.
	defb 020h,072h,012h,027h,072h,0aah,022h,027h	; 62ad   r.'r."'
	defb 008h,014h,03eh,041h,03eh,010h,022h,03dh	; 62b5  ..>A>."=
	defb 008h,07fh,008h,008h,03eh,008h,008h,07fh	; 62bd  ....>...
	defb 010h,07fh,010h,02eh,024h,07fh,0a2h,024h	; 62c5  ....$..$
	defb 008h,008h,07fh,020h,020h,020h,020h,01eh	; 62cd  ...    .
	defb 077h,055h,077h,041h,05dh,055h,05dh,041h	; 62d5  wUwA]U]A
	defb 07fh,072h,07fh,00fh,07fh,02fh,069h,05fh	; 62dd  .r.../i_
	defb 000h,008h,008h,008h,008h,014h,022h,041h	; 62e5  ......"A
	defb 000h,0f9h,052h,0fdh,052h,055h,052h,094h	; 62ed  ..R.RUR.
	defb 004h,0f7h,02dh,035h,0a5h,0a2h,0b6h,0c9h	; 62f5  ..-5....
	defb 000h,044h,029h,04fh,020h,00fh,029h,04fh	; 62fd  .D)O .)O
	defb 000h,008h,02ah,029h,05bh,004h,018h,060h	; 6305  ..*)[..`
	defb 008h,07fh,049h,07fh,055h,07fh,055h,065h	; 630d  ..I.U.Ue
	defb 03ah,055h,022h,05dh,094h,03eh,015h,067h	; 6315  :U"].>.g
	defb 008h,008h,07fh,049h,049h,07fh,008h,008h	; 631d  ...II...
	defb 012h,066h,02ah,0f2h,02fh,072h,0a2h,022h	; 6325  .f*./r."
	defb 02ah,07fh,05dh,004h,008h,07fh,008h,018h	; 632d  *.].....
	defb 008h,03eh,00ah,07fh,010h,03eh,05ah,01eh	; 6335  .>...>Z.
	defb 008h,00eh,008h,03eh,022h,03eh,000h,055h	; 633d  ...>">.U
	defb 000h,024h,03fh,04ah,0cah,04ah,04ah,05fh	; 6345  .$?J.JJ_
	defb 03eh,03eh,008h,01eh,048h,05eh,05eh,07fh	; 634d  >>..H^^.
	defb 010h,024h,018h,0ffh,024h,0d3h,008h,030h	; 6355  .$..$..0
	defb 020h,020h,0f7h,055h,055h,055h,055h,0a7h	; 635d    .UUUU.
	defb 000h,014h,022h,055h,014h,008h,014h,063h	; 6365  .."U...c
	defb 010h,064h,0ffh,075h,075h,075h,029h,072h	; 636d  .d.uuu)r
	defb 000h,01fh,0f5h,05fh,0f5h,04eh,0e4h,01fh	; 6375  ..._.N..
	defb 004h,03fh,0a0h,07fh,024h,07fh,0bbh,051h	; 637d  .?..$..Q
	defb 000h,010h,01ah,055h,050h,050h,091h,00eh	; 6385  ...UPP..
	defb 020h,020h,07fh,015h,025h,075h,025h,02ah	; 638d    ..%u%*
	defb 000h,057h,0fdh,057h,075h,057h,0fdh,055h	; 6395  .W.WuW.U
	defb 07eh,042h,07eh,044h,07fh,044h,065h,043h	; 639d  ~B~D.DeC
	defb 000h,028h,028h,04fh,0a8h,028h,029h,027h	; 63a5  .((O.()'

; ======================================================================
; CODIGO 0x63ad..0x63b3  (6 bytes)
; ======================================================================


L_63AD:
	ld hl,063b3h		;63ad   ; HL = las 80 letras que van delante (fuente_a_ram)
	jp 0161dh		;63b0   ; -> nucleo fuente_a_ram

; ----------------------------------------------------------------------
; DATOS letras_63b3: 80 letras de 8 x 8 a 1 bit que pone 0x63AD
;   0x63b3..0x6633  (640 bytes)
DATA_letras_63b3:
	defb 008h,008h,07fh,049h,049h,07fh,008h,008h	; 63b3  ...II...
	defb 000h,0ffh,04ah,05fh,0eah,0aah,06ah,012h	; 63bb  ..J_..j.
	defb 008h,07fh,055h,024h,053h,03ch,015h,067h	; 63c3  ..U$S<.g
	defb 044h,05fh,0e4h,05fh,04eh,05fh,04ah,046h	; 63cb  D_._N_JF
	defb 000h,008h,008h,07fh,008h,008h,008h,03eh	; 63d3  .......>
	defb 008h,02ah,01ch,07eh,002h,03eh,002h,07eh	; 63db  .*.~.>.~
	defb 004h,0efh,0a4h,0ffh,0a2h,0bfh,0eah,006h	; 63e3  ........
	defb 022h,07fh,02ah,07fh,010h,03eh,052h,01eh	; 63eb  ".*..>R.
	defb 03eh,004h,008h,07fh,008h,008h,018h,008h	; 63f3  >.......
	defb 02ah,07fh,05dh,004h,008h,07fh,008h,018h	; 63fb  *.].....
	defb 028h,03eh,048h,008h,03eh,008h,008h,07fh	; 6403  (>H.>...
	defb 000h,02eh,040h,01fh,022h,062h,022h,026h	; 640b  ..@."b"&
	defb 010h,064h,0ffh,075h,075h,075h,029h,072h	; 6413  .d.uuu)r
	defb 000h,01fh,0f5h,05fh,0f5h,04eh,0e4h,01fh	; 641b  ..._.N..
	defb 008h,03eh,00ah,07fh,010h,03eh,05ah,01eh	; 6423  .>...>Z.
	defb 000h,014h,022h,055h,014h,008h,014h,063h	; 642b  .."U...c
	defb 000h,074h,05fh,075h,055h,075h,055h,0eah	; 6433  .t_uUuU.
	defb 00ch,018h,03eh,008h,07fh,008h,008h,018h	; 643b  ..>.....
	defb 014h,03eh,01ch,03eh,008h,07fh,014h,063h	; 6443  .>.>...c
	defb 024h,05fh,0b5h,05eh,0dah,054h,056h,069h	; 644b  $_.^.TVi
	defb 010h,010h,0ffh,024h,024h,014h,018h,066h	; 6453  ...$$..f
	defb 008h,07fh,02ah,03eh,02ah,01ch,02ah,049h	; 645b  ..*>*.*I
	defb 000h,010h,01ah,055h,050h,050h,091h,00eh	; 6463  ...UPP..
	defb 008h,03eh,07fh,014h,03eh,008h,03eh,008h	; 646b  .>..>.>.
	defb 000h,07eh,042h,042h,07eh,042h,042h,07eh	; 6473  .~BB~BB~
	defb 008h,07fh,010h,022h,03fh,014h,025h,047h	; 647b  ..."?.%G
	defb 008h,07fh,049h,03eh,008h,07fh,014h,063h	; 6483  ..I>...c
	defb 04ch,040h,05eh,0c0h,05eh,040h,05eh,05eh	; 648b  L@^.^@^^
	defb 02fh,0f4h,02fh,0f9h,0afh,079h,0a6h,029h	; 6493  /./..y.)
	defb 03eh,022h,03eh,022h,03eh,03eh,015h,067h	; 649b  >">">>.g
	defb 008h,07fh,05dh,000h,03fh,014h,015h,067h	; 64a3  ..].?..g
	defb 001h,004h,07fh,044h,074h,055h,052h,085h	; 64ab  ...DtUR.
	defb 05fh,0eeh,020h,05fh,0f5h,05fh,055h,05fh	; 64b3  _. _._U_
	defb 008h,014h,022h,07fh,008h,03eh,008h,07fh	; 64bb  .."..>..
	defb 01eh,022h,054h,008h,03fh,051h,011h,01fh	; 64c3  ."T.?Q..
	defb 07fh,02ah,07fh,055h,03eh,054h,018h,067h	; 64cb  .*.U>T.g
	defb 000h,008h,008h,008h,008h,014h,022h,041h	; 64d3  ......"A
	defb 010h,03eh,022h,03eh,022h,03eh,055h,04fh	; 64db  .>">">UO
	defb 000h,03eh,03eh,03eh,048h,07eh,09ch,07fh	; 64e3  .>>>H~..
	defb 008h,008h,07fh,008h,008h,014h,022h,041h	; 64eb  ......"A
	defb 020h,03eh,048h,03eh,028h,07fh,008h,008h	; 64f3   >H>(...
	defb 008h,07fh,052h,07fh,05eh,05eh,04dh,0b7h	; 64fb  ..R.^^M.
	defb 000h,054h,054h,0ffh,0e4h,04eh,044h,05fh	; 6503  .TT..ND_
	defb 000h,04fh,032h,022h,057h,032h,052h,02fh	; 650b  .O2"W2R/
	defb 020h,03fh,05ch,03eh,002h,02ah,019h,065h	; 6513   ?\>.*.e
	defb 000h,03eh,022h,03eh,022h,03eh,022h,046h	; 651b  .>">">"F
	defb 03eh,044h,03eh,01eh,03eh,00ah,055h,04eh	; 6523  >D>.>.UN
	defb 014h,014h,024h,03fh,064h,024h,024h,02eh	; 652b  ..$?d$$.
	defb 008h,03eh,01ch,03eh,00ah,07fh,03eh,008h	; 6533  .>.>..>.
	defb 022h,022h,07fh,012h,056h,032h,032h,046h	; 653b  ""..V22F
	defb 000h,03eh,02ah,042h,0ffh,052h,044h,07ch	; 6543  .>*B.RD|
	defb 07fh,041h,05dh,041h,05dh,055h,05dh,041h	; 654b  .A]A]U]A
	defb 000h,008h,07fh,020h,020h,020h,020h,01eh	; 6553  ...    .
	defb 004h,03fh,0a0h,07fh,024h,07fh,0bbh,051h	; 655b  .?..$..Q
	defb 056h,02ah,05bh,020h,07eh,02ah,074h,0abh	; 6563  V*[ ~*t.
	defb 012h,06ah,026h,0fah,026h,06fh,0b2h,022h	; 656b  .j&.&o."
	defb 004h,05fh,04eh,0ffh,06ah,04eh,04ah,0d6h	; 6573  ._N.jNJ.
	defb 008h,0deh,00ah,0cah,03fh,048h,054h,0a3h	; 657b  ....?HT.
	defb 022h,072h,00fh,072h,002h,072h,052h,072h	; 6583  "r.r.rRr
	defb 000h,03eh,008h,05dh,05dh,05dh,041h,07fh	; 658b  .>.]]]A.
	defb 008h,07fh,04ah,05fh,04eh,052h,04ch,0b3h	; 6593  ..J_NRL.
	defb 008h,03eh,008h,07fh,008h,01ch,02ah,049h	; 659b  .>....*I
	defb 020h,077h,055h,0feh,005h,075h,057h,074h	; 65a3   wU..uWt
	defb 008h,014h,022h,07fh,012h,012h,022h,04ch	; 65ab  .."..."L
	defb 044h,05fh,0e4h,05eh,06ah,0c4h,04ah,051h	; 65b3  D_.^j.JQ
	defb 008h,014h,022h,05dh,000h,03eh,022h,03eh	; 65bb  .."].>">
	defb 07fh,041h,05dh,05dh,04bh,05dh,041h,07fh	; 65c3  .A]]K]A.
	defb 028h,0f7h,025h,0feh,045h,0f5h,056h,074h	; 65cb  (.%.E.Vt
	defb 008h,07fh,008h,03eh,02ah,02ah,008h,008h	; 65d3  ...>**..
	defb 024h,03fh,044h,04eh,0d5h,05fh,044h,044h	; 65db  $?DN._DD
	defb 07eh,042h,07eh,044h,07fh,044h,065h,043h	; 65e3  ~B~D.DeC
	defb 010h,0ffh,028h,04eh,0deh,04ah,044h,05bh	; 65eb  ..(N.JD[
	defb 000h,07fh,014h,035h,05eh,034h,025h,043h	; 65f3  ...5^4%C
	defb 008h,010h,03eh,024h,024h,07fh,014h,063h	; 65fb  ..>$$..c
	defb 036h,036h,008h,07fh,014h,063h,036h,036h	; 6603  66...c66
	defb 000h,07fh,02ah,02ah,07fh,008h,008h,008h	; 660b  ..**....
	defb 008h,07fh,049h,07fh,055h,07fh,055h,065h	; 6613  ..I.U.Ue
	defb 03ah,055h,022h,05dh,094h,03eh,015h,067h	; 661b  :U"].>.g
	defb 072h,004h,07fh,05ah,07ah,04ah,04ah,092h	; 6623  r..ZzJJ.
	defb 079h,02dh,07dh,02dh,041h,03eh,008h,07fh	; 662b  y-}-A>..

; ======================================================================
; CODIGO 0x6633..0x6639  (6 bytes)
; ======================================================================


L_6633:
	ld hl,06639h		;6633   ; HL = las 80 letras que van delante (fuente_a_ram)
	jp 0161dh		;6636   ; -> nucleo fuente_a_ram

; ----------------------------------------------------------------------
; DATOS letras_6639: 80 letras de 8 x 8 a 1 bit que pone 0x6633
;   0x6639..0x68b9  (640 bytes)
DATA_letras_6639:
	defb 000h,002h,01ah,024h,044h,044h,04ch,033h	; 6639  ...$DDL3
	defb 008h,03eh,00ah,07fh,010h,03eh,05ah,01eh	; 6641  .>...>Z.
	defb 000h,0ffh,04ah,05fh,0eah,0aah,06ah,012h	; 6649  ..J_..j.
	defb 008h,07fh,055h,024h,053h,03ch,015h,067h	; 6651  ..U$S<.g
	defb 072h,004h,07fh,05ah,07ah,04ah,04ah,092h	; 6659  r..ZzJJ.
	defb 008h,008h,07fh,008h,008h,014h,022h,041h	; 6661  ......"A
	defb 020h,03fh,05ch,03eh,002h,02ah,019h,065h	; 6669   ?\>.*.e
	defb 008h,008h,07fh,049h,049h,07fh,008h,008h	; 6671  ...II...
	defb 022h,072h,00fh,072h,002h,072h,052h,072h	; 6679  "r.r.rRr
	defb 000h,03eh,008h,05dh,05dh,05dh,041h,07fh	; 6681  .>.]]]A.
	defb 03eh,022h,03eh,03eh,008h,07fh,008h,008h	; 6689  >">>....
	defb 000h,014h,022h,055h,014h,008h,014h,063h	; 6691  .."U...c
	defb 009h,076h,05fh,079h,05fh,076h,056h,05bh	; 6699  .v_y_vV[
	defb 008h,049h,049h,07fh,008h,049h,049h,07fh	; 66a1  .II..II.
	defb 07fh,02ah,07fh,055h,03eh,054h,018h,067h	; 66a9  .*.U>T.g
	defb 03eh,004h,008h,07fh,008h,008h,018h,008h	; 66b1  >.......
	defb 004h,0f7h,02dh,035h,0a5h,0a2h,0b6h,0c9h	; 66b9  ..-5....
	defb 008h,07fh,052h,07fh,052h,056h,052h,096h	; 66c1  ..R.RVR.
	defb 000h,008h,008h,008h,008h,014h,022h,041h	; 66c9  ......"A
	defb 020h,03fh,06ah,03fh,02ah,07fh,000h,055h	; 66d1   ?j?*..U
	defb 008h,07fh,049h,03eh,01ch,07fh,022h,03eh	; 66d9  ..I>..">
	defb 000h,004h,057h,0fdh,055h,074h,051h,08fh	; 66e1  ..W.UtQ.
	defb 000h,07fh,008h,00ch,00ah,008h,008h,008h	; 66e9  ........
	defb 000h,07eh,042h,042h,07eh,042h,042h,07eh	; 66f1  .~BB~BB~
	defb 020h,03eh,048h,03eh,028h,07fh,008h,008h	; 66f9   >H>(...
	defb 024h,04ah,0b4h,04ah,0dfh,04ah,054h,05bh	; 6701  $J.J.JT[
	defb 008h,03eh,022h,03eh,022h,03eh,022h,03eh	; 6709  .>">">">
	defb 035h,05fh,034h,02ah,051h,000h,055h,055h	; 6711  5_4*Q.UU
	defb 010h,064h,0ffh,075h,075h,075h,029h,072h	; 6719  .d.uuu)r
	defb 028h,02fh,058h,0eeh,048h,04eh,048h,048h	; 6721  (/X.HNHH
	defb 000h,03eh,022h,03eh,022h,03eh,022h,046h	; 6729  .>">">"F
	defb 024h,014h,07fh,00dh,016h,014h,024h,04ch	; 6731  $.....$L
	defb 000h,048h,02fh,011h,004h,024h,04ah,051h	; 6739  .H/..$JQ
	defb 044h,04ah,0f5h,04eh,0eeh,0e4h,04ah,051h	; 6741  DJ.N..JQ
	defb 028h,0ffh,02ah,0bah,06ah,074h,0aah,031h	; 6749  (.*.jt.1
	defb 03ah,055h,022h,05dh,094h,03eh,015h,067h	; 6751  :U"].>.g
	defb 03eh,022h,03eh,022h,03eh,03eh,015h,067h	; 6759  >">">>.g
	defb 03eh,020h,03eh,03ch,07fh,02ah,02ch,032h	; 6761  > ><.*,2
	defb 057h,0fdh,057h,075h,057h,0fdh,055h,089h	; 6769  W.WuW.U.
	defb 020h,0f7h,001h,077h,004h,074h,055h,077h	; 6771   ..w.tUw
	defb 044h,04eh,04ah,0ffh,0eeh,04eh,055h,06fh	; 6779  DNJ..NUo
	defb 07fh,049h,07fh,03eh,03eh,008h,07fh,008h	; 6781  .I.>>...
	defb 000h,07fh,008h,008h,02eh,028h,028h,07fh	; 6789  .....((.
	defb 024h,03fh,044h,04eh,0d5h,05fh,044h,044h	; 6791  $?DN._DD
	defb 008h,028h,03eh,048h,07fh,014h,024h,047h	; 6799  .(>H..$G
	defb 03eh,002h,014h,07fh,00ah,00ch,008h,018h	; 67a1  >.......
	defb 008h,07fh,041h,03eh,008h,02eh,028h,05fh	; 67a9  ..A>..(_
	defb 008h,07fh,008h,01ch,02ah,049h,01ch,008h	; 67b1  ....*I..
	defb 008h,02ah,01ch,07eh,002h,03eh,002h,07eh	; 67b9  .*.~.>.~
	defb 008h,07fh,05dh,000h,03fh,014h,015h,067h	; 67c1  ..].?..g
	defb 001h,004h,07fh,044h,074h,055h,052h,085h	; 67c9  ...DtUR.
	defb 018h,000h,038h,00bh,07ch,01ch,02ah,049h	; 67d1  ..8.|.*I
	defb 008h,07fh,041h,010h,07fh,014h,008h,036h	; 67d9  ..A....6
	defb 03eh,03eh,000h,07fh,02ah,03eh,01ch,07fh	; 67e1  >>..*>..
	defb 02ah,02ah,07fh,02ah,02ah,02eh,020h,01fh	; 67e9  **.**. .
	defb 03eh,02ah,03eh,02ah,01ch,036h,055h,014h	; 67f1  >*>*.6U.
	defb 028h,03eh,048h,008h,03eh,008h,008h,07fh	; 67f9  (>H.>...
	defb 001h,04eh,024h,05fh,024h,00fh,029h,04fh	; 6801  .N$_$.)O
	defb 008h,07fh,04ah,05fh,04eh,052h,04ch,0b3h	; 6809  ..J_NRL.
	defb 008h,07fh,049h,07fh,055h,07fh,055h,065h	; 6811  ..I.U.Ue
	defb 008h,02ah,01ch,07fh,014h,014h,025h,043h	; 6819  .*....%C
	defb 008h,07fh,049h,05dh,055h,05dh,05dh,041h	; 6821  ..I]U]]A
	defb 00ch,018h,03eh,008h,07fh,008h,008h,018h	; 6829  ..>.....
	defb 07fh,041h,05dh,05dh,04bh,05dh,041h,07fh	; 6831  .A]]K]A.
	defb 008h,07fh,041h,03eh,019h,06eh,016h,06dh	; 6839  ..A>.n.m
	defb 04fh,051h,0f2h,05fh,052h,022h,052h,004h	; 6841  OQ._R"R.
	defb 000h,07eh,022h,022h,014h,008h,014h,063h	; 6849  .~""...c
	defb 000h,010h,01ah,055h,050h,050h,091h,00eh	; 6851  ...UPP..
	defb 000h,01fh,0f5h,05fh,0f5h,04eh,0e4h,01fh	; 6859  ..._.N..
	defb 008h,008h,07fh,049h,07fh,049h,049h,07fh	; 6861  ...I.II.
	defb 020h,03fh,035h,055h,07dh,015h,02fh,044h	; 6869   ?5U}./D
	defb 027h,07dh,037h,06dh,027h,050h,055h,04fh	; 6871  '}7m'PUO
	defb 008h,008h,008h,00eh,008h,008h,008h,07fh	; 6879  ........
	defb 008h,008h,008h,02ah,02ah,049h,018h,008h	; 6881  ...**I..
	defb 012h,06ah,026h,0fah,026h,06fh,0b2h,022h	; 6889  .j&.&o."
	defb 02ah,07fh,05dh,004h,008h,07fh,008h,018h	; 6891  *.].....
	defb 056h,02ah,05bh,020h,07eh,02ah,074h,0abh	; 6899  V*[ ~*t.
	defb 008h,010h,03eh,024h,024h,07fh,014h,063h	; 68a1  ..>$$..c
	defb 036h,036h,008h,07fh,014h,063h,036h,036h	; 68a9  66...c66
	defb 0afh,024h,0ffh,079h,0afh,079h,026h,0d9h	; 68b1  .$.y.y&.

; ======================================================================
; CODIGO 0x68b9..0x68bf  (6 bytes)
; ======================================================================


L_68B9:
	ld hl,068bfh		;68b9   ; HL = las 80 letras que van delante (fuente_a_ram)
	jp 0161dh		;68bc   ; -> nucleo fuente_a_ram

; ----------------------------------------------------------------------
; DATOS letras_68bf: 80 letras de 8 x 8 a 1 bit que pone 0x68B9
;   0x68bf..0x6b3f  (640 bytes)
DATA_letras_68bf:
	defb 000h,008h,008h,008h,008h,014h,022h,041h	; 68bf  ......"A
	defb 0afh,024h,0ffh,079h,0afh,079h,026h,0d9h	; 68c7  .$.y.y&.
	defb 07fh,041h,05dh,041h,05dh,055h,05dh,041h	; 68cf  .A]A]U]A
	defb 000h,010h,01ah,055h,050h,050h,091h,00eh	; 68d7  ...UPP..
	defb 020h,03eh,048h,03eh,028h,07fh,008h,008h	; 68df   >H>(...
	defb 02ah,02ah,07fh,02ah,02ah,02eh,020h,01fh	; 68e7  **.**. .
	defb 03eh,02ah,03eh,02ah,01ch,036h,055h,014h	; 68ef  >*>*.6U.
	defb 008h,07fh,049h,05dh,055h,05dh,05dh,041h	; 68f7  ..I]U]]A
	defb 028h,03eh,048h,008h,03eh,008h,008h,07fh	; 68ff  (>H.>...
	defb 024h,05fh,0b5h,05eh,0dah,054h,056h,069h	; 6907  $_.^.TVi
	defb 044h,0ffh,035h,05fh,075h,0dfh,044h,044h	; 690f  D.5_u.DD
	defb 008h,03eh,022h,03eh,022h,03eh,022h,03eh	; 6917  .>">">">
	defb 008h,03eh,023h,03fh,022h,07eh,00ah,036h	; 691f  .>#?"~.6
	defb 010h,064h,0ffh,075h,075h,075h,029h,072h	; 6927  .d.uuu)r
	defb 000h,07eh,042h,07eh,042h,07eh,042h,07eh	; 692f  .~B~B~B~
	defb 008h,028h,07fh,051h,075h,051h,071h,006h	; 6937  .(.QuQq.
	defb 03eh,020h,03eh,03ch,07fh,02ah,02ch,033h	; 693f  > ><.*,3
	defb 008h,014h,022h,07fh,008h,03eh,008h,07fh	; 6947  .."..>..
	defb 000h,04ah,0fbh,04ah,05bh,06ah,0dbh,04ah	; 694f  .J.J[j.J
	defb 000h,064h,06ah,05fh,06eh,064h,055h,055h	; 6957  .dj_ndUU
	defb 03ah,055h,022h,05dh,094h,03eh,015h,067h	; 695f  :U"].>.g
	defb 000h,02eh,040h,01fh,022h,062h,022h,026h	; 6967  ..@."b"&
	defb 04ah,03fh,0d4h,05fh,054h,05fh,040h,0bfh	; 696f  J?._T_@.
	defb 022h,072h,00fh,072h,002h,072h,052h,072h	; 6977  "r.r.rRr
	defb 000h,03eh,008h,05dh,05dh,05dh,041h,07fh	; 697f  .>.]]]A.
	defb 000h,0ffh,04ah,05fh,0eah,0aah,06ah,012h	; 6987  ..J_..j.
	defb 008h,07fh,055h,024h,053h,03ch,015h,067h	; 698f  ..U$S<.g
	defb 072h,004h,07fh,05ah,07ah,04ah,04ah,092h	; 6997  r..ZzJJ.
	defb 010h,01fh,0f2h,04ah,04ah,064h,08ch,033h	; 699f  ...JJd.3
	defb 024h,05fh,029h,07fh,024h,075h,06eh,035h	; 69a7  $_).$un5
	defb 022h,0f4h,05fh,0fah,02ah,0fah,06ah,0b2h	; 69af  "._.*.j.
	defb 009h,03eh,00ch,07fh,018h,06eh,002h,00ch	; 69b7  .>...n..
	defb 008h,07fh,049h,07fh,055h,07fh,055h,065h	; 69bf  ..I.U.Ue
	defb 008h,07fh,05dh,000h,03fh,014h,015h,067h	; 69c7  ..].?..g
	defb 001h,004h,07fh,044h,074h,055h,052h,085h	; 69cf  ...DtUR.
	defb 010h,07fh,010h,02eh,024h,07fh,0a2h,024h	; 69d7  ....$..$
	defb 010h,010h,07fh,014h,03eh,024h,064h,0bfh	; 69df  ....>$d.
	defb 010h,03eh,022h,03eh,022h,03eh,055h,04fh	; 69e7  .>">">UO
	defb 03eh,004h,008h,07fh,008h,008h,018h,008h	; 69ef  >.......
	defb 000h,014h,022h,055h,014h,008h,014h,063h	; 69f7  .."U...c
	defb 000h,028h,04fh,0d8h,04eh,048h,04eh,048h	; 69ff  .(O.NHNH
	defb 020h,03fh,035h,055h,07dh,015h,02fh,044h	; 6a07   ?5U}./D
	defb 020h,077h,001h,071h,007h,074h,054h,077h	; 6a0f   w.q.tTw
	defb 044h,04eh,04ah,0ffh,0eeh,04eh,055h,06fh	; 6a17  DNJ..NUo
	defb 000h,040h,052h,056h,0d2h,05ah,056h,069h	; 6a1f  .@RV.ZVi
	defb 004h,004h,07fh,006h,00ch,014h,064h,00ch	; 6a27  ......d.
	defb 000h,0eeh,0aah,0ceh,0aah,0aeh,0cah,09fh	; 6a2f  ........
	defb 000h,008h,008h,00eh,028h,028h,028h,07fh	; 6a37  ....(((.
	defb 022h,022h,07fh,012h,056h,032h,032h,046h	; 6a3f  ""..V22F
	defb 000h,03fh,029h,03fh,029h,03fh,029h,04bh	; 6a47  .?)?)?)K
	defb 012h,06ah,026h,0fah,026h,06fh,0b2h,022h	; 6a4f  .j&.&o."
	defb 02ah,07fh,05dh,004h,008h,07fh,008h,018h	; 6a57  *.].....
	defb 008h,03eh,00ah,07fh,010h,03eh,05ah,01eh	; 6a5f  .>...>Z.
	defb 008h,07fh,008h,01ch,02ah,049h,01ch,008h	; 6a67  ....*I..
	defb 01eh,022h,054h,008h,03fh,051h,011h,01fh	; 6a6f  ."T.?Q..
	defb 000h,008h,02ah,029h,05bh,004h,018h,060h	; 6a77  ..*)[..`
	defb 03eh,022h,03eh,03eh,008h,07fh,008h,008h	; 6a7f  >">>....
	defb 008h,014h,022h,07fh,012h,012h,022h,04ch	; 6a87  .."..."L
	defb 028h,0a8h,0ffh,0b5h,02bh,065h,0a9h,022h	; 6a8f  (...+e."
	defb 008h,07fh,049h,055h,06bh,055h,063h,041h	; 6a97  ..IUkUcA
	defb 024h,03fh,044h,04eh,0d5h,05fh,044h,044h	; 6a9f  $?DN._DD
	defb 010h,010h,0ffh,024h,044h,064h,018h,064h	; 6aa7  ...$Dd.d
	defb 008h,014h,022h,05dh,000h,03eh,022h,03eh	; 6aaf  .."].>">
	defb 00ch,012h,012h,01ch,022h,022h,05ch,040h	; 6ab7  ....""\@
	defb 048h,048h,0efh,052h,06ah,0a4h,02ah,051h	; 6abf  HH.Rj.*Q
	defb 008h,049h,049h,07fh,008h,049h,049h,07fh	; 6ac7  .II..II.
	defb 000h,002h,01ah,024h,044h,044h,04ch,033h	; 6acf  ...$DDL3
	defb 008h,0efh,03ah,0eah,08ah,084h,0eah,011h	; 6ad7  ..:.....
	defb 008h,03eh,026h,03eh,021h,03ah,02ch,073h	; 6adf  .>&>!:,s
	defb 079h,02dh,07dh,02dh,041h,03eh,008h,07fh	; 6ae7  y-}-A>..
	defb 008h,008h,07fh,049h,049h,07fh,008h,008h	; 6aef  ...II...
	defb 010h,060h,02fh,0f9h,029h,079h,0a9h,02fh	; 6af7  .`/.)y./
	defb 000h,07fh,014h,035h,05eh,034h,025h,043h	; 6aff  ...5^4%C
	defb 024h,0ffh,024h,06ah,074h,0a5h,02ah,035h	; 6b07  $.$jt.*5
	defb 000h,04eh,0eah,053h,04eh,06ah,0c4h,05bh	; 6b0f  .N.SNj.[
	defb 000h,07fh,008h,00ch,00ah,008h,008h,008h	; 6b17  ........
	defb 018h,024h,07eh,081h,07eh,05ah,06ah,008h	; 6b1f  .$~.~Zj.
	defb 008h,014h,03eh,041h,03eh,00ah,00ch,008h	; 6b27  ..>A>...
	defb 014h,014h,024h,03fh,064h,024h,024h,02eh	; 6b2f  ..$?d$$.
	defb 008h,03eh,01ch,03eh,00ah,07fh,03eh,008h	; 6b37  .>.>..>.

; ----------------------------------------------------------------------
; DATOS relleno_final_a: Ceros hasta el final de los 40 sectores leidos
;   0x6b3f..0x7000  (1217 bytes)
DATA_relleno_final_a:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6baf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6bbf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6bcf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6bdf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6bef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6bff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6caf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6cbf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ccf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6cdf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6cef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6cff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6daf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6dbf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6dcf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ddf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6def  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6dff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6eaf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ebf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ecf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6edf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6eef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6eff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6faf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fbf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fcf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fdf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fef  ................
	defb 000h	; 6fff
