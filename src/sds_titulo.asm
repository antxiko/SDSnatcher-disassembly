; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - titulo (se ejecuta en 0x2000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x02000


; ======================================================================
; CODIGO 0x2000..0x2080  (128 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  El programa del titulo: puesta en marcha  =====
; ----------------------------------------------------------------------
titulo:		; Entrada (el arranque salta aqui): prepara la maquina, busca el cartucho de sonido y entra en el bucle del titulo
	di			;2000
	ld a,0c9h		;2001   ; 0x38 = ret mientras se prepara
	ld (00038h),a		;2003   ; ...mientras se usa el disco
	ld sp,0dd00h		;2006   ; la pila bajo 0xDD00
	call registros_vdp		;2009   ; los registros del VDP de la tabla 0x20B0
	call borra_variables		;200c   ; borra las variables 0xC000-0xDAFF
	call bios_a_cero		;200f   ; variables de la BIOS a cero
	call 00c6fh		;2012   ; -> nucleo busca_cartucho | busca el cartucho de sonido
	ld a,(0dd00h)		;2015   ; 0xFF: no hay
	cp 0ffh		;2018
	jr z,sin_cartucho		;201a   ; sin cartucho: aviso y se para
	call borra_bancos		;201c   ; borra la RAM de los bancos 8-15
	call borra_vram		;201f   ; las 4 paginas de la VRAM a cero
	call espera_orden_t		;2022   ; espera a que acabe la orden
	call paleta_titulo		;2025   ; la paleta de 0x2184
	call carga_sonido		;2028   ; carga el controlador de sonido y sus datos
	call 009dch		;202b   ; -> nucleo lee_480 | lee 0x480 x16 al banco 11
	call carga_escenas		;202e   ; carga los graficos del titulo
	call 009d2h		;2031   ; -> nucleo espera_256_ganchos | 256 cuadros de espera
	ld hl,021bch		;2034   ; la interrupcion: jp 0x21BC en 0x38
	ld (00039h),hl		;2037
	ld a,0c3h		;203a   ; 0x38 = jp: la interrupcion otra vez
	ld (00038h),a		;203c
	im 1		;203f   ; modo de interrupcion 1
	ei			;2041
	xor a			;2042   ; el titulo empieza en el estado 0
	ld (0c93eh),a		;2043   ; 0xC93E escena = A (escena del titulo)
	ld (0c90ch),a		;2046   ; 0xC90C c90c = A (a 0 al empezar)
	ld (0c900h),a		;2049   ; 0xC900 c900 = A (a 0 al empezar)
	ld (0c94eh),a		;204c   ; 0xC94E retrato_habla = A (que retrato mueve la boca (0: ninguno, 1-4))
bucle_titulo:		; Bucle del titulo: un paso cada vez (0x314C)
	call presentacion		;204f
	jr bucle_titulo		;2052
sin_cartucho:		; Sin cartucho de sonido: limpia, pone la fuente y la paleta, escribe el aviso de 0x2080 en una ventana y se queda parado
	call borra_vram		;2054
	call espera_orden_t		;2057
	call paleta_titulo		;205a
	call 009d2h		;205d   ; -> nucleo espera_256_ganchos
	call 01625h		;2060   ; -> nucleo fuente_a_7280 | la fuente a 0x7280
	call 00eb0h		;2063   ; -> nucleo paleta_eb7 | la paleta de 0x0EB7
	ld hl,04c44h		;2066   ; la ventana: posicion...
	ld bc,0681ch		;2069   ; ...tamano
	ld de,00302h		;206c
	call 0142ch		;206f   ; -> nucleo ventana | con su marco
	ld hl,02080h		;2072   ; el aviso
	ld bc,00102h		;2075
	call 014b8h		;2078   ; -> nucleo cadena
	call 00473h		;207b   ; -> nucleo pantalla_on | se enciende la pantalla
parado:		; Bucle sin fin: sin el cartucho no se puede jugar
	jr parado		;207e

; ----------------------------------------------------------------------
; DATOS aviso_cartucho: El aviso de que falta el cartucho de sonido: cadena
;   para escribe_cadena (posicion y letras)
;   0x2080..0x209d  (29 bytes)
DATA_aviso_cartucho:
	defb 050h,048h,0b5h,0adh,0d8h,0beh,0fch,0b0h,0ech,0beh,0d2h,0e1h,0b6h,0fch,0a0h,000h	; 2080  PH..............
	defb 058h,054h,0b8h,0e1h,0beh,07fh,086h,07bh,083h,0fch,07eh,075h,0ffh	; 2090  XT.....{..~u.

; ======================================================================
; CODIGO 0x209d..0x20b0  (19 bytes)
; ======================================================================


registros_vdp:		; Escribe en el VDP las 10 parejas (registro, valor) de 0x20B0
	ld b,00ah		;209d   ; 10 registros
	ld hl,020b0h		;209f
L_20A2:
	push bc			;20a2
	ld c,(hl)			;20a3   ; C = el registro...
	inc hl			;20a4
	ld b,(hl)			;20a5   ; ...B = el valor
	inc hl			;20a6
	push hl			;20a7
	call vdp_registro_t		;20a8   ; al VDP (y a su copia de la BIOS)
	pop hl			;20ab
	pop bc			;20ac
	djnz L_20A2		;20ad
	ret			;20af

; ----------------------------------------------------------------------
; DATOS tabla_vdp: 10 parejas (registro, valor) para registros_vdp
;   0x20b0..0x20c4  (20 bytes)
DATA_tabla_vdp:
	defb 000h,006h	; 20b0
	defb 001h,022h	; 20b2
	defb 008h,00ah	; 20b4
	defb 009h,080h	; 20b6
	defb 007h,000h	; 20b8
	defb 002h,01fh	; 20ba
	defb 005h,0dfh	; 20bc
	defb 00bh,000h	; 20be
	defb 006h,00fh	; 20c0
	defb 017h,000h	; 20c2

; ======================================================================
; CODIGO 0x20c4..0x2184  (192 bytes)
; ======================================================================


borra_variables:		; Pone a cero 0xC000-0xDAFF
	ld hl,0c000h		;20c4   ; 0xC000...
	ld de,0c001h		;20c7   ; ...arrastrando el cero...
	ld bc,01affh		;20ca   ; ...0x1AFF bytes
	ld (hl),000h		;20cd   ; el primero a cero
	ldir		;20cf
	ret			;20d1
borra_bancos:		; Pone a cero la RAM de los bancos 8-15 del cartucho (8 KB cada uno, por 0x4000)
	call 00800h		;20d2   ; -> nucleo cartucho_en_1_y_2 | el cartucho en las paginas 1 y 2
	ld a,008h		;20d5   ; desde el banco 8...
	ld b,008h		;20d7   ; ...8 bancos
L_20D9:
	push bc			;20d9   ; los que quedan
	push af			;20da
	call 00878h		;20db   ; -> nucleo banco_4000 | el banco A en 0x4000
	ld hl,04000h		;20de   ; sus 8 KB a cero
	ld de,04001h		;20e1   ; 8 KB...
	ld bc,01fffh		;20e4
	ld (hl),000h		;20e7   ; ...a cero
	ldir		;20e9
	pop af			;20eb
	inc a			;20ec   ; el siguiente
	pop bc			;20ed   ; de vuelta
	djnz L_20D9		;20ee   ; 8 bancos
	call 00810h		;20f0   ; -> nucleo ram_en_1_y_2 | la RAM otra vez
	ret			;20f3
borra_vram:		; Las 4 paginas de la VRAM a cero (rect_lleno de 256 x 256 en cada una)
	ld d,000h		;20f4   ; D = la pagina (borra_pagina)
	call borra_pagina		;20f6
	ld d,001h		;20f9   ; D = la pagina (borra_pagina)
	call borra_pagina		;20fb
	ld d,002h		;20fe   ; D = la pagina (borra_pagina)
	call borra_pagina		;2100
	ld d,003h		;2103   ; D = la pagina (borra_pagina)
	call borra_pagina		;2105
	ret			;2108
borra_pagina:		; La pagina D a cero
	xor a			;2109   ; desde (0, 0), 256 x 256 (0 = 256), color 0
	ld h,a			;210a   ; H = x (rect_lleno)
	ld l,a			;210b   ; L = y (rect_lleno)
	ld b,a			;210c   ; B = ancho (rect_lleno)
	ld c,a			;210d   ; C = alto (rect_lleno)
	call 006c3h		;210e   ; -> nucleo rect_lleno
	ret			;2111
bios_a_cero:		; 0xF3DB, 0xC010, 0xFAF6 y el color del borde a 0; H.KEYI (0xFD9A) = ret
	xor a			;2112
	ld (0f3dbh),a		;2113
	ld (0c010h),a		;2116   ; 0xC010 c010 = A (a 0 al empezar el titulo)
	ld (0faf6h),a		;2119   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	xor a			;211c
	ld (0f3ebh),a		;211d
	ld a,0c9h		;2120
	ld (0fd9ah),a		;2122
	ret			;2125
espera_orden_t:		; Espera a que acabe la orden del VDP (S#2 bit 0)
	ld a,002h		;2126
	call lee_estado_t		;2128
	rra			;212b
	jp c,espera_orden_t		;212c
	ret			;212f
lee_estado_t:		; A = el registro de estado A del VDP
	push bc			;2130   ; BC y HL se guardan
	push hl			;2131
	ld hl,(00006h)		;2132   ; los puertos del VDP de la BIOS...
	inc h			;2135   ; ...+ 1: H = el de control
	inc l			;2136   ; + 1: L = el de estado
	ld c,h			;2137   ; C = el de control
	out (c),a		;2138   ; R#15 = A
	ld a,08fh		;213a
	out (c),a		;213c   ; al registro R#15 puntero de estado
	ld c,l			;213e   ; el de datos/estado
	in a,(c)		;213f   ; se lee el estado
	push af			;2141   ; se guarda
	xor a			;2142   ; R#15 = 0 otra vez
	ld c,h			;2143   ; C = el de control
	out (c),a		;2144
	ld a,08fh		;2146   ; R#15...
	out (c),a		;2148   ; al registro R#15 puntero de estado
	pop af			;214a   ; el estado leido
	pop hl			;214b
	pop bc			;214c
	ret			;214d
vdp_registro_t:		; Escribe B en el registro C del VDP y en su copia de la BIOS
	ld l,c			;214e   ; L = el registro
	ld a,(00007h)		;214f   ; el puerto de control
	inc a			;2152
	ld c,a			;2153
	out (c),b		;2154   ; el valor
	set 7,l		;2156   ; bit 7: es un registro
	out (c),l		;2158
	ld h,000h		;215a   ; H = 0
	res 7,l		;215c
	ld a,l			;215e
	cp 020h		;215f   ; del 32 en adelante no hay copia
	ret nc			;2161
	cp 008h		;2162   ; menos de 8: RG0SAV
	ld a,b			;2164
	ld bc,0f3dfh		;2165
	jr c,L_216D		;2168
	ld bc,0ffdfh		;216a   ; si no, RG8SAV - 8
L_216D:
	add hl,bc			;216d
	ld (hl),a			;216e
	ret			;216f
paleta_titulo:		; Pone los 16 colores de 0x2184
	ld hl,02184h		;2170
	ld b,010h		;2173
	ld a,000h		;2175
L_2177:
	ld d,(hl)			;2177   ; rojo y azul
	inc hl			;2178
	ld e,(hl)			;2179   ; verde
	inc hl			;217a
	push af			;217b   ; se guarda
	call color_t		;217c   ; al VDP
	pop af			;217f
	inc a			;2180   ; el siguiente
	djnz L_2177		;2181   ; 16 colores
	ret			;2183

; ----------------------------------------------------------------------
; DATOS paleta_2184: 16 colores de 2 bytes (0RRR0BBB, 00000GGG)
;   0x2184..0x21a4  (32 bytes)
DATA_paleta_2184:
	defb 000h,000h,000h,000h,011h,006h,033h,007h,017h,001h,027h,003h,051h,001h,027h,006h	; 2184  ......3...'.Q.'.
	defb 071h,001h,073h,003h,061h,006h,064h,006h,011h,004h,065h,002h,055h,005h,077h,007h	; 2194  q.s.a.d...e.U.w.

; ======================================================================
; CODIGO 0x21a4..0x2385  (481 bytes)
; ======================================================================


color_t:		; El color A = D, E
	push bc			;21a4   ; se guardan
	push hl			;21a5
	ld b,a			;21a6   ; B = el color
	ld a,(00007h)		;21a7   ; el puerto de control
	inc a			;21aa
	ld c,a			;21ab
	out (c),b		;21ac   ; R#16 = el color
	ld a,090h		;21ae   ; R#16 con...
	out (c),a		;21b0   ; al registro R#16 puntero de paleta
	inc c			;21b2   ; el puerto de la paleta
	out (c),d		;21b3   ; rojo y azul
	push af			;21b5   ; pausa
	pop af			;21b6   ; pausa para el VDP
	out (c),e		;21b7   ; verde
	pop hl			;21b9
	pop bc			;21ba   ; de vuelta
	ret			;21bb
interrupcion:		; La interrupcion del titulo (0x38 salta aqui): guarda todos los registros y llama a 0x21E9
	di			;21bc   ; sin interrupciones
	push af			;21bd   ; AF...
	ex af,af'			;21be   ; ...y su alterno
	push af			;21bf
	push bc			;21c0   ; BC, DE, HL
	push de			;21c1
	push hl			;21c2
	exx			;21c3   ; los alternos
	push bc			;21c4   ; BC'
	push de			;21c5
	push hl			;21c6
	push ix		;21c7   ; IX, IY
	push iy		;21c9   ; IY
	call cada_cuadro		;21cb   ; lo de cada cuadro
	pop iy		;21ce   ; todo como estaba
	pop ix		;21d0   ; IX
	pop hl			;21d2
	pop de			;21d3
	pop bc			;21d4
	exx			;21d5   ; los alternos
	pop hl			;21d6   ; los normales
	pop de			;21d7   ; DE
	pop bc			;21d8
	pop af			;21d9
	ex af,af'			;21da   ; AF alterno
	pop af			;21db   ; AF
	ei			;21dc   ; interrupciones otra vez
	ret			;21dd   ; fuera
salto_libre:		; jp a una direccion que se escribe en marcha. Ningun call ni jp la nombra (buscado en todos los modulos)
	jp 00000h		;21de   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
lee_s0:		; Lee el S#0 del VDP (borra la peticion de interrupcion)
	ld a,(00006h)		;21e1
	inc a			;21e4
	ld c,a			;21e5
	in a,(c)		;21e6
	ret			;21e8
cada_cuadro:		; Cada interrupcion: sonido_cuadro; y si no esta ya dentro, los contadores (0x0200) y la salida con teclas (0x2209)
	call lee_s0		;21e9   ; el S#0
	call 00260h		;21ec   ; -> nucleo sonido_cuadro | un cuadro de sonido
	ld hl,0c018h		;21ef   ; 0xC018: ya dentro
	ld a,(hl)			;21f2
	and a			;21f3
	ret nz			;21f4
	inc (hl)			;21f5
	call 00200h		;21f6   ; -> nucleo cuenta_cuadro | contadores de cuadros
	call teclas_salir		;21f9   ; mira las teclas de salir
	xor a			;21fc
	ld (0c018h),a		;21fd   ; 0xC018 en_interrupcion = A (1 mientras la interrupcion hace sus cosas (no se reentra))
	inc a			;2200
	ld (0c805h),a		;2201   ; 0xC805 = 1: paso un cuadro
	ld hl,0c92ah		;2204   ; 0xC92A + 1
	inc (hl)			;2207
	ret			;2208
teclas_salir:		; Con 0xC937 a 0: espacio (fila 8 bit 0), RETURN (fila 7 bit 7) o los dos disparos del mando 1 saltan a 0x3024
	ld a,(0c937h)		;2209   ; A = 0xC937 sin_salida (si no es 0, las teclas no saltan la presentacion)
	and a			;220c   ; ya no
	ret nz			;220d
	ld a,008h		;220e   ; fila 8
	call 003ceh		;2210   ; -> nucleo fila_teclado_di | la fila
	bit 0,a		;2213   ; bit 0: espacio
	jp z,menu		;2215
	ld a,007h		;2218   ; fila 7
	call 003ceh		;221a   ; -> nucleo fila_teclado_di | la fila
	bit 7,a		;221d   ; bit 7: RETURN
	jp z,menu		;221f
	ld e,08fh		;2222   ; PSG R15 = 0x8F: mando 1
	ld a,00fh		;2224   ; R15
	call 003b5h		;2226   ; -> nucleo psg_escribe_di | al PSG
	ld a,00eh		;2229   ; R14
	call 003c3h		;222b   ; -> nucleo psg_lee_di | leido
	ld b,a			;222e   ; B = el mando
	bit 4,b		;222f   ; bit 4: disparo A
	jp z,menu		;2231
	bit 5,b		;2234   ; bit 5: disparo B
	jp z,menu		;2236
	ret			;2239
carga_sonido:		; Lee el controlador de sonido (0x80 x14) al banco 8 + 0x400 y sus datos (0x8E y 0x9E x16) a los bancos 9 y 10; lo pone en marcha (0x4400)
	call 00800h		;223a   ; -> nucleo cartucho_en_1_y_2 | el cartucho en las paginas 1 y 2
	call 007d5h		;223d   ; -> nucleo cartucho_8_11 | cartucho con los bancos 8-11
	call 008c0h		;2240   ; -> nucleo modo_3f | modo 0x3F
	ld hl,04000h		;2243   ; borra 0x4000-0x43FF (el principio del banco 8)
	ld de,04001h		;2246   ; 0x4000-0x43FF...
	ld bc,003ffh		;2249   ; ...a cero
	ld (hl),000h		;224c
	ldir		;224e
	ld a,008h		;2250   ; banco 8 en 0x8000
	call 00894h		;2252   ; -> nucleo banco_8000 | en 0x8000
	ld de,08400h		;2255   ; DTA = 0x8400
	ld c,01ah		;2258   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;225a   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,00e00h		;225d   ; H = 14 sectores
	ld de,00080h		;2260   ; desde 0x80: el controlador
	ld c,02fh		;2263   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;2265   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld a,009h		;2268   ; banco 9
	call 00894h		;226a   ; -> nucleo banco_8000 | en 0x8000
	ld de,08000h		;226d   ; DE = el DTA (1Ah) o el primer sector (2Fh) (BDOS)
	ld c,01ah		;2270   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;2272   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,01000h		;2275   ; 16 sectores desde 0x8E
	ld de,0008eh		;2278   ; DE = el DTA (1Ah) o el primer sector (2Fh) (BDOS)
	ld c,02fh		;227b   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;227d   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld a,00ah		;2280   ; banco 10
	call 00894h		;2282   ; -> nucleo banco_8000 | en 0x8000
	ld de,08000h		;2285   ; DE = el DTA (1Ah) o el primer sector (2Fh) (BDOS)
	ld c,01ah		;2288   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;228a   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,01000h		;228d   ; 16 sectores desde 0x9E
	ld de,0009eh		;2290   ; DE = el DTA (1Ah) o el primer sector (2Fh) (BDOS)
	ld c,02fh		;2293   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;2295   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	call 00831h		;2298   ; -> nucleo bancos_8_11 | bancos 8-11 en las 4 ventanas
	call 04400h		;229b   ; -> sonido sonido_arranca | el controlador: arranque
	jp 00810h		;229e   ; -> nucleo ram_en_1_y_2 | la RAM otra vez

; ----------------------------------------------------------------------
; =====  Empezar la partida: cargar todo lo del juego y saltar al motor  =====
; ----------------------------------------------------------------------
empieza_partida:		; Prepara la partida (nueva o cargada, segun 0xDD1E), lee graficos, el codigo de la partida, el directorio y salta al cargador del motor (0xDB00)
	di			;22a1   ; sin interrupciones
	ld a,0c9h		;22a2   ; 0x38 = ret mientras se carga
	ld (00038h),a		;22a4   ; ...mientras se usa el disco
	call 0047fh		;22a7   ; -> nucleo pantalla_off | pantalla apagada
	call 0048eh		;22aa   ; -> nucleo sprites_off | sin sprites
	ld a,(0dd1eh)		;22ad   ; 0xDD1E: 0 partida nueva
	or a			;22b0   ; Z si es partida nueva
	push af			;22b1   ; se guarda
	call z,00c1ch		;22b2   ; -> nucleo paleta_negra | nueva: paleta negra
	pop af			;22b5   ; 0xDD1E otra vez
	call nz,004c7h		;22b6   ; -> nucleo paleta_titulo | cargada: la paleta de 0x04CC
	call 00450h		;22b9   ; -> nucleo limpia_pantalla | la pagina 0 a negro
	xor a			;22bc   ; A = el color del borde (color_borde)
	call 004a4h		;22bd   ; -> nucleo color_borde | borde negro
	ld a,(0dd1eh)		;22c0   ; A = 0xDD1E continua (distinto de 0: se viene de una partida cargada)
	or a			;22c3   ; Z: nueva
	call z,borra_variables_p		;22c4   ; nueva: borra las variables
	call borra_bancos_p		;22c7   ; borra los bancos 8-15
	xor a			;22ca   ; a cero:
	ld (0c1a0h),a		;22cb   ; 0xC1A0
	ld (0c1b6h),a		;22ce   ; 0xC1B6
	ld (0c1a1h),a		;22d1   ; 0xC1A1
	ld (0c0d8h),a		;22d4   ; 0xC0D8
	ld sp,0dd00h		;22d7   ; la pila otra vez arriba
	ld a,001h		;22da   ; 0xC1B5 = 1
	ld (0c1b5h),a		;22dc
	call lee_fichero1		;22df   ; el fichero 1 del disco 1 al cartucho (bancos 14-15)
	call combate_a_vram		;22e2   ; graficos 0x40 x23 a la VRAM
	call 0160bh		;22e5   ; -> nucleo fuente_a_vram | la fuente a la VRAM
	ld de,0d700h		;22e8   ; DTA = 0xD700
	ld c,01ah		;22eb   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;22ed   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,00100h		;22f0   ; 1 sector...
	ld de,0007fh		;22f3   ; ...el 0x7F
	ld c,02fh		;22f6   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;22f8   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,0d700h		;22fb   ; a la VRAM 0x6A00 (512 bytes)
	ld de,06a00h		;22fe   ; DE = a (VRAM) (ram_a_vram)
	ld bc,00200h		;2301   ; BC = cuantos bytes (ram_a_vram)
	xor a			;2304
	ld (0faf6h),a		;2305   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	call 003e1h		;2308   ; -> nucleo ram_a_vram
	ld de,0d700h		;230b   ; DTA = 0xD700
	ld c,01ah		;230e   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;2310   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,00100h		;2313   ; HL = H sectores y L la unidad (2Fh) (BDOS)
	ld de,0007eh		;2316   ; el sector 0x7E
	ld c,02fh		;2319   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;231b   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,0d700h		;231e   ; a la VRAM 0xEA00
	ld de,0ea00h		;2321   ; DE = a (VRAM) (ram_a_vram)
	ld bc,00200h		;2324   ; BC = cuantos bytes (ram_a_vram)
	xor a			;2327
	ld (0faf6h),a		;2328   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	call 003e1h		;232b   ; -> nucleo ram_a_vram
	ld de,08000h		;232e   ; DTA = 0x8000
	ld c,01ah		;2331   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;2333   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,01800h		;2336   ; 24 sectores...
	ld de,00058h		;2339   ; ...desde 0x58: el codigo de la partida (fichero 0)
	ld c,02fh		;233c   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;233e   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld de,0d900h		;2341   ; DTA = 0xD900
	ld c,01ah		;2344   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;2346   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,00100h		;2349   ; HL = H sectores y L la unidad (2Fh) (BDOS)
	ld de,00005h		;234c   ; el sector 5: los grupos de carga
	ld c,02fh		;234f   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;2351   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld de,0d700h		;2354   ; DTA = 0xD700
	ld c,01ah		;2357   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;2359   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,00100h		;235c   ; HL = H sectores y L la unidad (2Fh) (BDOS)
	ld de,00001h		;235f   ; el sector 1: la primera parte del directorio
	ld c,02fh		;2362   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;2364   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	xor a			;2367   ; 0xDD08, 0xC02C y 0xDD1B-0xDD1D a cero
	ld (0dd08h),a		;2368
	ld (0c02ch),a		;236b
	ld (0dd1bh),a		;236e
	ld (0dd1ch),a		;2371
	ld (0dd1dh),a		;2374
	ld hl,02385h		;2377   ; el cargador del motor (31 bytes)...
	ld de,0db00h		;237a   ; ...a 0xDB00
	ld bc,0001fh		;237d
	ldir		;2380
	jp 0db00h		;2382   ; -> carga_motor carga_motor | y alli: lee el motor encima del nucleo y salta a 0x0200

; ----------------------------------------------------------------------
; DATOS carga_motor: Los 31 bytes que 0x2377 copia a 0xDB00 y ejecuta alli: su
;   listado es sds_carga_motor.asm
;   0x2385..0x23a4  (31 bytes)
DATA_carga_motor:
	defb 011h,000h,002h,00eh,01ah,0cdh,07dh,0f3h,021h,000h,01fh,011h,0e1h,001h,00eh,02fh	; 2385  ......}.!....../
	defb 0cdh,07dh,0f3h,006h,000h,0c5h,0cdh,09fh,0fdh,0c1h,010h,0f9h,0c3h,000h,002h	; 2395  .}.............

; ======================================================================
; CODIGO 0x23a4..0x23d6  (50 bytes)
; ======================================================================


borra_variables_p:		; La RAM en las paginas 1 y 2 y 0xC000-0xDAFF a cero
	call 00810h		;23a4   ; -> nucleo ram_en_1_y_2 | la RAM en las paginas 1 y 2
	ld hl,0c000h		;23a7   ; 0xC000...
	ld de,0c001h		;23aa
	ld bc,01affh		;23ad   ; ...0x1AFF bytes...
	ld (hl),000h		;23b0   ; ...a cero
	ldir		;23b2
	ret			;23b4
borra_bancos_p:		; La RAM de los bancos 8-15 a cero
	call 00800h		;23b5   ; -> nucleo cartucho_en_1_y_2
	ld a,008h		;23b8   ; desde el 8
	ld b,008h		;23ba   ; 8 bancos
L_23BC:
	push bc			;23bc   ; los que quedan
	push af			;23bd
	call 00878h		;23be   ; -> nucleo banco_4000 | el banco en 0x4000
	ld hl,04000h		;23c1   ; sus 8 KB a cero
	ld de,04001h		;23c4   ; 8 KB...
	ld bc,01fffh		;23c7
	ld (hl),000h		;23ca   ; ...a cero
	ldir		;23cc
	pop af			;23ce
	inc a			;23cf   ; el banco siguiente
	pop bc			;23d0
	djnz L_23BC		;23d1   ; 8 bancos
	jp 00810h		;23d3   ; -> nucleo ram_en_1_y_2 | la RAM otra vez

; ----------------------------------------------------------------------
; DATOS banderas_f1: 0x2C: las banderas del fichero 1 que lee_fichero1 pasa en
;   IX (bits 2, 3 y 5)
;   0x23d6..0x23d7  (1 bytes)
DATA_banderas_f1:
	defb 02ch	; 23d6

; ======================================================================
; CODIGO 0x23d7..0x2426  (79 bytes)
; ======================================================================


lee_fichero1:		; El fichero 1 del disco 1 (0x20 x32) al cartucho por lee_al_cartucho, con banderas 0x2C (bancos 14-15)
	call 00800h		;23d7   ; -> nucleo cartucho_en_1_y_2
	ld ix,023d6h		;23da   ; IX apunta a 0x23D6: el byte 0x2C (el inc l de 0x23D6) hace de banderas del directorio
	ld a,020h		;23de   ; 32 sectores
	ld bc,00020h		;23e0   ; desde el 0x20
	ld de,04000h		;23e3   ; direccion virtual 0x4000
	jp 008dfh		;23e6   ; -> nucleo lee_al_cartucho
combate_a_vram:		; Lee el programa del combate (0x40 x23) en 0x8000 y lo aparca en la VRAM: 4 KB a 0x0F000 y 8 KB a 0x28000 (el motor 0x1024 lo cambia por la RAM al entrar en combate)
	call 00810h		;23e9   ; -> nucleo ram_en_1_y_2
	ld de,08000h		;23ec   ; DTA = 0x8000
	ld c,01ah		;23ef   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;23f1   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,01700h		;23f4   ; 23 sectores
	ld de,00040h		;23f7   ; desde 0x40
	ld c,02fh		;23fa   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;23fc   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,08000h		;23ff   ; 0x8000-0x8FFF...
	ld de,0f000h		;2402   ; ...a la VRAM 0xF000
	ld bc,01000h		;2405   ; BC = cuantos bytes (ram_a_vram)
	xor a			;2408
	ld (0faf6h),a		;2409   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	call 003e1h		;240c   ; -> nucleo ram_a_vram
	ld hl,09000h		;240f   ; 0x9000-0xAFFF...
	ld de,08000h		;2412   ; ...a la VRAM 0x8000 de la parte alta...
	ld bc,02000h		;2415   ; BC = cuantos bytes (ram_a_vram)
	ld a,002h		;2418   ; ...(0xFAF6 = 2: 0x28000)
	ld (0faf6h),a		;241a   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	jp 003e1h		;241d   ; -> nucleo ram_a_vram
fuente_escena_a:		; Fuente con las 80 letras de 0x2426 delante (fuente_a_ram)
	ld hl,02426h		;2420   ; HL = las 80 letras que van delante (fuente_a_ram)
	jp 0161dh		;2423   ; -> nucleo fuente_a_ram

; ----------------------------------------------------------------------
; DATOS letras_a: 80 letras de 8 x 8 a 1 bit (0x280 bytes) para
;   fuente_escena_a
;   0x2426..0x26a6  (640 bytes)
DATA_letras_a:
	defb 020h,03eh,048h,03eh,028h,07fh,008h,008h	; 2426   >H>(...
	defb 000h,03eh,022h,03eh,022h,03eh,022h,046h	; 242e  .>">">"F
	defb 000h,03eh,022h,022h,03eh,022h,022h,03eh	; 2436  .>"">"">
	defb 03ah,055h,022h,05dh,094h,03eh,015h,067h	; 243e  :U"].>.g
	defb 000h,02eh,040h,01fh,022h,062h,022h,026h	; 2446  ..@."b"&
	defb 05fh,044h,05fh,0dfh,054h,04ch,04ah,051h	; 244e  _D_.TLJQ
	defb 000h,008h,07fh,000h,014h,014h,022h,041h	; 2456  ......"A
	defb 000h,07fh,049h,07fh,049h,07fh,008h,008h	; 245e  ..I.I...
	defb 000h,008h,008h,008h,049h,049h,049h,07fh	; 2466  ....III.
	defb 008h,008h,07fh,049h,049h,07fh,008h,008h	; 246e  ...II...
	defb 008h,03eh,01ch,03eh,00ah,07fh,03eh,008h	; 2476  .>.>..>.
	defb 000h,024h,077h,02ah,072h,056h,076h,019h	; 247e  .$w*rVv.
	defb 000h,07eh,048h,05ch,05ch,048h,0aah,059h	; 2486  .~H\\H.Y
	defb 000h,07fh,049h,07fh,049h,05dh,063h,07fh	; 248e  ..I.I]c.
	defb 008h,008h,07fh,010h,03fh,031h,051h,09fh	; 2496  ....?1Q.
	defb 008h,07fh,008h,008h,03eh,008h,008h,07fh	; 249e  ....>...
	defb 05fh,051h,0eeh,04ah,06eh,0cah,04eh,051h	; 24a6  _Q.Jn.NQ
	defb 050h,05fh,06ah,0ceh,05fh,06dh,055h,06ah	; 24ae  P_j._mUj
	defb 000h,07fh,008h,018h,02ch,04bh,008h,008h	; 24b6  ....,K..
	defb 024h,057h,0fch,057h,074h,057h,074h,053h	; 24be  $W.WtWtS
	defb 000h,07fh,014h,035h,05eh,034h,025h,043h	; 24c6  ...5^4%C
	defb 008h,03eh,00ah,07fh,010h,03eh,05ah,01eh	; 24ce  .>...>Z.
	defb 00fh,011h,02ah,004h,01fh,071h,011h,01fh	; 24d6  ..*..q..
	defb 028h,03eh,048h,008h,03eh,008h,008h,07fh	; 24de  (>H.>...
	defb 010h,07fh,010h,02eh,024h,07fh,0a2h,024h	; 24e6  ....$..$
	defb 018h,06ch,018h,016h,06bh,006h,004h,018h	; 24ee  .l..k...
	defb 024h,03fh,044h,04eh,0d5h,05fh,044h,044h	; 24f6  $?DN._DD
	defb 000h,07fh,008h,008h,02eh,028h,028h,07fh	; 24fe  .....((.
	defb 000h,077h,055h,077h,055h,077h,005h,009h	; 2506  .wUwUw..
	defb 000h,03eh,022h,03eh,022h,03eh,015h,067h	; 250e  .>">">.g
	defb 017h,065h,055h,07fh,02ah,03eh,02ah,03eh	; 2516  .eU.*>*>
	defb 000h,01ch,014h,01ch,000h,077h,055h,077h	; 251e  .....wUw
	defb 000h,09eh,052h,09eh,058h,014h,054h,0a2h	; 2526  ..R.X.T.
	defb 000h,042h,0efh,042h,066h,0d6h,042h,046h	; 252e  .B.Bf.BF
	defb 000h,02eh,0aah,0aah,0a4h,0e4h,02ah,031h	; 2536  ......*1
	defb 024h,03eh,06ch,03eh,008h,07fh,01ch,06bh	; 253e  $>l>...k
	defb 000h,07fh,002h,03ah,02ah,03ah,006h,002h	; 2546  ...:*:..
	defb 008h,03eh,008h,07fh,008h,01ch,02ah,049h	; 254e  .>....*I
	defb 020h,03fh,035h,055h,07dh,015h,02dh,047h	; 2556   ?5U}.-G
	defb 000h,04fh,0f1h,059h,055h,052h,026h,059h	; 255e  .O.YUR&Y
	defb 01ch,034h,008h,014h,06bh,004h,018h,004h	; 2566  .4..k...
	defb 000h,008h,008h,008h,008h,014h,022h,041h	; 256e  ......"A
	defb 008h,07fh,008h,01ch,02ah,049h,01ch,008h	; 2576  ....*I..
	defb 022h,072h,012h,027h,072h,022h,022h,02fh	; 257e  "r.'r""/
	defb 008h,014h,03eh,041h,03eh,010h,022h,07fh	; 2586  ..>A>.".
	defb 000h,04fh,022h,042h,02fh,002h,022h,042h	; 258e  .O"B/."B
	defb 000h,010h,020h,07eh,06ah,06ah,06ah,0ffh	; 2596  .. ~jjj.
	defb 010h,07fh,010h,03eh,052h,01eh,01eh,022h	; 259e  ...>R.."
	defb 008h,028h,07fh,051h,075h,053h,071h,006h	; 25a6  .(.QuSq.
	defb 040h,07fh,06ah,0bfh,02ah,07fh,000h,055h	; 25ae  @.j.*..U
	defb 000h,014h,022h,07fh,012h,012h,022h,04ch	; 25b6  .."..."L
	defb 022h,022h,07fh,012h,056h,032h,032h,046h	; 25be  ""..V22F
	defb 000h,03fh,029h,03fh,029h,03fh,029h,04bh	; 25c6  .?)?)?)K
	defb 01ch,024h,07fh,020h,03eh,052h,051h,09fh	; 25ce  .$. >RQ.
	defb 064h,05ah,075h,05eh,05eh,064h,04ah,051h	; 25d6  dZu^^dJQ
	defb 000h,051h,0f5h,015h,0f5h,055h,0b5h,0e1h	; 25de  .Q...U..
	defb 000h,014h,077h,014h,077h,014h,077h,024h	; 25e6  ..w.w.w$
	defb 004h,05fh,04eh,0ffh,06ah,04eh,04ah,0d6h	; 25ee  ._N.jNJ.
	defb 03eh,02ah,03eh,03eh,008h,07fh,011h,066h	; 25f6  >*>>...f
	defb 000h,018h,034h,018h,039h,066h,066h,039h	; 25fe  ..4.9ff9
	defb 020h,077h,001h,071h,007h,074h,054h,077h	; 2606   w.q.tTw
	defb 044h,04eh,0eah,0ffh,04eh,04eh,055h,06fh	; 260e  DN..NNUo
	defb 03ch,03ch,000h,0ffh,06eh,06ah,0e4h,02ah	; 2616  <<..nj.*
	defb 022h,07fh,000h,075h,055h,075h,055h,053h	; 261e  "..uUuUS
	defb 024h,05fh,029h,07fh,024h,075h,0aeh,035h	; 2626  $_).$u.5
	defb 008h,03eh,023h,03fh,022h,07eh,00ah,036h	; 262e  .>#?"~.6
	defb 008h,07fh,000h,03eh,000h,03eh,022h,03eh	; 2636  ...>.>">
	defb 022h,07fh,02ah,07fh,016h,07fh,01ch,06bh	; 263e  ".*....k
	defb 000h,04eh,00ah,0dfh,051h,055h,051h,0bfh	; 2646  .N..QUQ.
	defb 000h,008h,03eh,008h,07fh,010h,022h,07dh	; 264e  ..>..."}
	defb 00ah,06fh,05ah,05fh,06ah,06fh,00ah,00fh	; 2656  .oZ_jo..
	defb 00ch,018h,03eh,008h,07fh,008h,008h,018h	; 265e  ..>.....
	defb 008h,07fh,049h,05dh,055h,05dh,05dh,041h	; 2666  ..I]U]]A
	defb 008h,03eh,022h,03eh,022h,03eh,022h,03eh	; 266e  .>">">">
	defb 020h,03fh,05ch,03eh,002h,02ah,019h,065h	; 2676   ?\>.*.e
	defb 000h,057h,0b8h,057h,0fah,052h,07ah,046h	; 267e  .W.W.RzF
	defb 000h,048h,02fh,011h,004h,024h,04ah,051h	; 2686  .H/..$JQ
	defb 020h,03fh,062h,0dah,05ah,05ah,042h,046h	; 268e   ?b.ZZBF
	defb 008h,07fh,01ch,06bh,03eh,022h,03eh,07fh	; 2696  ...k>">.
	defb 000h,044h,0e9h,05fh,050h,05fh,029h,05fh	; 269e  .D._P_)_

; ======================================================================
; CODIGO 0x26a6..0x26ac  (6 bytes)
; ======================================================================


fuente_escena_b:		; Fuente con las 80 letras de 0x26AC delante
	ld hl,026ach		;26a6   ; HL = las 80 letras que van delante (fuente_a_ram)
	jp 0161dh		;26a9   ; -> nucleo fuente_a_ram

; ----------------------------------------------------------------------
; DATOS letras_b: 80 letras de 8 x 8 a 1 bit para fuente_escena_b
;   0x26ac..0x28bc  (528 bytes)
DATA_letras_b:
	defb 020h,03eh,048h,03eh,028h,07fh,008h,008h	; 26ac   >H>(...
	defb 000h,03eh,022h,03eh,022h,03eh,022h,046h	; 26b4  .>">">"F
	defb 000h,03eh,022h,022h,03eh,022h,022h,03eh	; 26bc  .>"">"">
	defb 000h,004h,057h,0fdh,055h,074h,051h,08fh	; 26c4  ..W.UtQ.
	defb 000h,07fh,008h,00ch,00ah,008h,008h,008h	; 26cc  ........
	defb 000h,0ffh,04ah,05fh,0eah,0aah,06ah,012h	; 26d4  ..J_..j.
	defb 008h,07fh,055h,024h,053h,03ch,015h,067h	; 26dc  ..U$S<.g
	defb 072h,004h,07fh,07ah,04ah,04ah,04ah,092h	; 26e4  r..zJJJ.
	defb 008h,008h,07fh,008h,008h,014h,022h,041h	; 26ec  ......"A
	defb 008h,07fh,049h,07fh,055h,07fh,055h,065h	; 26f4  ..I.U.Ue
	defb 03ah,055h,022h,05dh,094h,03eh,015h,067h	; 26fc  :U"].>.g
	defb 008h,008h,07fh,049h,049h,07fh,008h,008h	; 2704  ...II...
	defb 028h,03eh,048h,008h,03eh,008h,008h,07fh	; 270c  (>H.>...
	defb 028h,0afh,0f3h,0a5h,02bh,065h,0a9h,022h	; 2714  (...+e."
	defb 008h,010h,03eh,024h,024h,07fh,014h,063h	; 271c  ..>$$..c
	defb 036h,036h,008h,07fh,014h,063h,036h,036h	; 2724  66...c66
	defb 000h,002h,01ah,024h,044h,044h,04ch,033h	; 272c  ...$DDL3
	defb 020h,03fh,05ch,03eh,002h,02ah,019h,065h	; 2734   ?\>.*.e
	defb 008h,03eh,01ch,03eh,00ah,07fh,03eh,008h	; 273c  .>.>..>.
	defb 008h,008h,008h,00eh,008h,008h,008h,07fh	; 2744  ........
	defb 000h,03eh,022h,03eh,054h,07fh,014h,024h	; 274c  .>">T..$
	defb 084h,05fh,08ah,05eh,001h,05ah,05ah,0a3h	; 2754  ._.^.ZZ.
	defb 008h,07fh,008h,03eh,03eh,01ch,02ah,049h	; 275c  ...>>.*I
	defb 010h,0ffh,091h,0a4h,0d4h,084h,0eah,011h	; 2764  ........
	defb 004h,06eh,05fh,06ah,055h,06eh,044h,05fh	; 276c  .n_jUnD_
	defb 008h,07fh,040h,048h,048h,052h,052h,0bdh	; 2774  ..@HHRR.
	defb 008h,014h,022h,07fh,008h,03eh,008h,07fh	; 277c  .."..>..
	defb 02ah,02ah,07fh,02ah,02ah,02eh,020h,01fh	; 2784  **.**. .
	defb 03eh,02ah,03eh,02ah,01ch,036h,055h,014h	; 278c  >*>*.6U.
	defb 008h,02ah,008h,03eh,008h,07fh,008h,008h	; 2794  .*.>....
	defb 008h,014h,022h,07fh,012h,012h,022h,04ch	; 279c  .."..."L
	defb 000h,07fh,014h,035h,05eh,034h,025h,043h	; 27a4  ...5^4%C
	defb 020h,057h,021h,051h,077h,004h,0ach,057h	; 27ac   W!Qw..W
	defb 008h,07fh,03eh,022h,03eh,000h,07fh,022h	; 27b4  ..>">.."
	defb 024h,04fh,0a4h,05fh,0c2h,05fh,04ah,046h	; 27bc  $O._._JF
	defb 07eh,034h,0ffh,081h,0bdh,024h,018h,0e7h	; 27c4  ~4...$..
	defb 03eh,014h,008h,07fh,00ah,008h,018h,008h	; 27cc  >.......
	defb 027h,0fdh,077h,0adh,027h,055h,052h,04fh	; 27d4  '.w.'URO
	defb 020h,05fh,0f5h,055h,0ffh,055h,0f5h,05fh	; 27dc   _.U.U._
	defb 004h,077h,059h,076h,052h,076h,055h,057h	; 27e4  .wYvRvUW
	defb 04ah,0efh,05ah,04fh,06ah,0cfh,04ah,04fh	; 27ec  J.ZOj.JO
	defb 008h,07fh,041h,03eh,008h,02eh,028h,05fh	; 27f4  ..A>..(_
	defb 004h,004h,07fh,006h,00ch,014h,064h,00ch	; 27fc  ......d.
	defb 07fh,049h,07fh,03eh,03eh,008h,07fh,008h	; 2804  .I.>>...
	defb 008h,008h,07fh,022h,022h,022h,014h,07fh	; 280c  ..."""..
	defb 04fh,044h,0afh,049h,0efh,02fh,042h,049h	; 2814  OD.I./BI
	defb 000h,008h,008h,03eh,008h,008h,008h,07fh	; 281c  ...>....
	defb 0dfh,015h,0dfh,015h,0dfh,011h,0d5h,0d1h	; 2824  ........
	defb 008h,07fh,01ch,06bh,03eh,022h,03eh,07fh	; 282c  ...k>">.
	defb 069h,056h,06fh,054h,05bh,056h,06bh,044h	; 2834  iVoT[VkD
	defb 000h,03eh,022h,03eh,022h,03eh,015h,067h	; 283c  .>">">.g
	defb 03eh,020h,03eh,03ch,07fh,02ah,02ch,033h	; 2844  > ><.*,3
	defb 067h,065h,0f7h,065h,067h,0f5h,065h,099h	; 284c  ge.eg.e.
	defb 008h,03fh,020h,07fh,024h,077h,034h,05fh	; 2854  .? .$w4_
	defb 08eh,04ah,00eh,0dfh,051h,055h,051h,0bfh	; 285c  .J..QUQ.
	defb 008h,03eh,008h,07fh,010h,012h,022h,0bdh	; 2864  .>....".
	defb 01eh,012h,0feh,052h,0feh,05eh,0ech,016h	; 286c  ...R.^..
	defb 010h,010h,07fh,014h,03eh,024h,064h,0bfh	; 2874  ....>$d.
	defb 020h,077h,001h,071h,007h,074h,054h,077h	; 287c   w.q.tTw
	defb 044h,04eh,0eah,0ffh,04eh,04eh,055h,06fh	; 2884  DN..NNUo
	defb 008h,07fh,02ah,008h,07fh,02ah,06ch,033h	; 288c  ..*..*l3
	defb 008h,028h,03eh,048h,07fh,008h,014h,063h	; 2894  .(>H...c
	defb 008h,07fh,05dh,000h,03eh,014h,025h,047h	; 289c  ..].>.%G
	defb 004h,044h,029h,05fh,020h,00fh,029h,04fh	; 28a4  .D)_ .)O
	defb 024h,04ah,0b4h,04ah,0dfh,04ah,054h,05bh	; 28ac  $J.J.JT[
	defb 008h,07fh,008h,01ch,02ah,049h,01ch,008h	; 28b4  ....*I..

; ======================================================================
; CODIGO 0x28bc..0x28c2  (6 bytes)
; ======================================================================


fuente_escena_c:		; Fuente con las letras de 0x28C2 delante
	ld hl,028c2h		;28bc   ; HL = las 80 letras que van delante (fuente_a_ram)
	jp 0161dh		;28bf   ; -> nucleo fuente_a_ram

; ----------------------------------------------------------------------
; DATOS letras_c: 4 letras de 8 x 8 a 1 bit para fuente_escena_c
;   0x28c2..0x28e2  (32 bytes)
DATA_letras_c:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 28c2  ........
	defb 03ch,03ch,000h,0ffh,06eh,06ah,0e4h,02ah	; 28ca  <<..nj.*
	defb 020h,020h,0ffh,015h,03dh,065h,0a5h,02bh	; 28d2    ..=e.+
	defb 000h,044h,0e9h,05fh,050h,05fh,029h,05fh	; 28da  .D._P_)_

; ======================================================================
; CODIGO 0x28e2..0x29b7  (213 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  El logotipo: bloques de 8 x 8 y barrido  =====
; ----------------------------------------------------------------------
logotipo:		; Pinta los bloques del logotipo (de 1 bit a la pagina 1), lo monta con la lista de 0x29C7 y lo descubre de un barrido; espera 300 cuadros y funde a negro
	call 0047fh		;28e2   ; -> nucleo pantalla_off | pantalla apagada
	call 00450h		;28e5   ; -> nucleo limpia_pantalla | limpia
	call 004ech		;28e8   ; -> nucleo paleta_b | paleta de 0x0500
	ld hl,029b7h		;28eb   ; y los colores de 0x29B7
	call 00520h		;28ee   ; -> nucleo paleta_lista | al VDP
	ld a,00fh		;28f1   ; borde 15
	call 004a4h		;28f3   ; -> nucleo color_borde | el borde
	call 00e74h		;28f6   ; -> nucleo copia_paleta_b | la copia de la paleta
	ld hl,029b7h		;28f9   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;28fc   ; -> nucleo copia_paleta_lista | a la copia
	ld hl,02840h		;28ff   ; la zona del logotipo (0x28, 0x40)...
	ld bc,0a848h		;2902   ; ...0x48 x 0xA8 en la pagina 1, a cero
	xor a			;2905   ; A = byte de color (rect_lleno)
	ld d,001h		;2906   ; D = pagina (rect_lleno)
	call 006c3h		;2908   ; -> nucleo rect_lleno | a cero
	ld a,001h		;290b   ; la VRAM alta (pagina 2-3)
	ld (0faf6h),a		;290d   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	ld hl,02a08h		;2910   ; 13 bloques de 1 bit de 0x2A08...
	ld de,00800h		;2913   ; ...en la VRAM 0x0800...
	ld bc,00d01h		;2916   ; ...con colores 1
	call 0052eh		;2919   ; -> nucleo letras | a la VRAM
	ld hl,02a70h		;291c   ; 13 de 0x2A70 con colores 2
	ld de,07000h		;291f   ; DE = donde (y, x) (letras)
	ld bc,00d02h		;2922
	call 0052eh		;2925   ; -> nucleo letras | a la VRAM
	ld hl,02ad8h		;2928   ; 26 de 0x2AD8 con colores 3
	ld de,0d800h		;292b   ; DE = donde (y, x) (letras)
	ld bc,01a03h		;292e
	call 0052eh		;2931   ; -> nucleo letras | a la VRAM
	ld de,04040h		;2934   ; el logotipo en (0x40, 0x40)
	ld hl,029c7h		;2937   ; la lista de bloques de 0x29C7
	call dibuja_bloques		;293a
	call 00473h		;293d   ; -> nucleo pantalla_on | pantalla encendida
	ld hl,0c029h		;2940   ; 0xC029 = 49 pasos de barrido
	ld (hl),031h		;2943
	call barrido		;2945   ; el barrido
	ld hl,0012ch		;2948   ; 300 cuadros
	call 0023dh		;294b   ; -> nucleo espera_hl
	ld a,006h		;294e   ; fundido a negro, 6 cuadros por paso
	call 00d20h		;2950   ; -> nucleo fundido_salida
	call 00450h		;2953   ; -> nucleo limpia_pantalla
	call 0045dh		;2956   ; -> nucleo limpia_pagina1
	ret			;2959
barrido:		; Cada 2 cuadros copia una columna mas del logotipo de la pagina 1 a la 0 (HMMM): 49 pasos
	ld a,002h		;295a   ; 2 cuadros
	call 00233h		;295c   ; -> nucleo espera_n
	ld hl,0c029h		;295f   ; un paso menos
	dec (hl)			;2962
	ret z			;2963
	ld a,031h		;2964   ; el ancho que ya se ve
	sub (hl)			;2966
	ld c,a			;2967
	ld b,0a8h		;2968   ; 168 lineas de alto
	ld hl,02840h		;296a   ; desde (0x40, 0x28) de la pagina 1...
	ld de,02840h		;296d   ; DE = a (x, y) (copia_hmmm)
	ld a,001h		;2970   ; ...a la pagina 0
	call 006ffh		;2972   ; -> nucleo copia_hmmm
	jr barrido		;2975
dibuja_bloques:		; Lista de bloques en DE (D = x, E = y): 0xFF fin; 0xFE + n = fila nueva (x + n, y + 8); si no, el bloque
	push de			;2977
L_2978:
	ld a,(hl)			;2978   ; el siguiente
	inc hl			;2979   ; el siguiente
	ld c,a			;297a   ; C = el byte
	inc a			;297b   ; 0xFF: fin
	jr z,L_2995		;297c
	inc a			;297e   ; 0xFE?
	jr nz,L_298C		;297f   ; 0xFE: fila nueva
	pop de			;2981   ; la x del principio de fila
	ld a,(hl)			;2982   ; x + n
	inc hl			;2983
	add a,d			;2984   ; + el desplazamiento
	ld d,a			;2985
	ld a,008h		;2986   ; y + 8
	add a,e			;2988   ; y la y + 8
	ld e,a			;2989
	jr dibuja_bloques		;298a
L_298C:
	ld a,c			;298c   ; A = el bloque (pon_bloque)
	call pon_bloque		;298d   ; el bloque...
	call 00595h		;2990   ; -> nucleo siguiente_letra | ...y 8 puntos a la derecha
	jr L_2978		;2993
L_2995:
	pop de			;2995
	ret			;2996
pon_bloque:		; Copia el bloque A (8 x 8) de la pagina 1 a DE de la pagina 1 (HMMM, paginas 0x05)
	push bc			;2997
	push hl			;2998
	push de			;2999
	call bloque_xy		;299a   ; donde esta el bloque
	ld bc,00808h		;299d   ; 8 x 8
	ld a,005h		;29a0   ; de la pagina 1 a la 1
	call 006ffh		;29a2   ; -> nucleo copia_hmmm
	pop de			;29a5
	pop hl			;29a6
	pop bc			;29a7
	ret			;29a8
bloque_xy:		; HL = el bloque A: x = (A y 0x1F) * 8, y = (A y 0xE0) / 4
	ld b,a			;29a9
	and 01fh		;29aa   ; la columna
	add a,a			;29ac
	add a,a			;29ad
	add a,a			;29ae   ; * 8: la x
	ld h,a			;29af
	ld a,b			;29b0
	and 0e0h		;29b1   ; la fila
	rrca			;29b3
	rrca			;29b4
	ld l,a			;29b5   ; L = la y
	ret			;29b6

; ----------------------------------------------------------------------
; DATOS colores_logo: Lista de colores del logotipo (numero, RB, G hasta 0xFF)
;   0x29b7..0x29c7  (16 bytes)
DATA_colores_logo:
	defb 000h,000h,000h,001h,070h,003h,002h,060h,001h,003h,044h,004h,00fh,077h,007h,0ffh	; 29b7  ....p..`..D..w..

; ----------------------------------------------------------------------
; DATOS bloques_logo: Lista de bloques del logotipo para dibuja_bloques:
;   numeros de bloque, 0xFE + desplazamiento = fila nueva, 0xFF fin
;   0x29c7..0x2a08  (65 bytes)
DATA_bloques_logo:
	defb 001h,002h,003h,0feh,0f8h,004h,005h,006h,007h,0feh,0f0h,008h,009h,00ah,00bh,00eh	; 29c7  ................
	defb 00fh,010h,011h,01bh,01ch,01dh,01eh,01fh,020h,021h,022h,023h,024h,025h,026h,0feh	; 29d7  ........ !"#$%&.
	defb 000h,00ch,002h,00dh,012h,013h,014h,015h,027h,028h,029h,02ah,02bh,02ch,02dh,02eh	; 29e7  ........'()*+,-.
	defb 02fh,030h,031h,032h,033h,034h,0feh,010h,016h,019h,017h,0feh,0f8h,018h,019h,01ah	; 29f7  /01234..........
	defb 0ffh	; 2a07

; ----------------------------------------------------------------------
; DATOS logo_1bit_a: 13 bloques de 8 x 8 a 1 bit del logotipo (colores 1)
;   0x2a08..0x2a70  (104 bytes)
DATA_logo_1bit_a:
	defb 007h,007h,00fh,00fh,00fh,01fh,01fh,03fh	; 2a08  .......?
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2a10  ........
	defb 0f8h,0f8h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h	; 2a18  ........
	defb 000h,000h,000h,000h,001h,003h,00fh,07fh	; 2a20  ........
	defb 03fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2a28  ?.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0f0h,0c0h	; 2a30  ........
	defb 0c0h,0c0h,080h,080h,000h,000h,000h,000h	; 2a38  ........
	defb 000h,000h,000h,001h,003h,007h,00fh,00fh	; 2a40  ........
	defb 00fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2a48  .?......
	defb 0ffh,0ffh,0ffh,0feh,0fch,0f8h,0f8h,0f0h	; 2a50  ........
	defb 0f8h,0c0h,000h,000h,000h,000h,000h,000h	; 2a58  ........
	defb 01fh,01fh,01fh,03fh,03fh,03fh,07fh,07fh	; 2a60  ...???..
	defb 0f0h,0e0h,0e0h,0c0h,0c0h,0c0h,080h,080h	; 2a68  ........

; ----------------------------------------------------------------------
; DATOS logo_1bit_b: 13 bloques de 8 x 8 a 1 bit (colores 2)
;   0x2a70..0x2ad8  (104 bytes)
DATA_logo_1bit_b:
	defb 000h,000h,000h,000h,000h,001h,001h,003h	; 2a70  ........
	defb 07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2a78  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0fch	; 2a80  ........
	defb 080h,080h,000h,000h,000h,000h,000h,000h	; 2a88  ........
	defb 000h,000h,000h,000h,000h,000h,000h,007h	; 2a90  ........
	defb 003h,007h,007h,00fh,01fh,03fh,0ffh,0ffh	; 2a98  .....?..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h	; 2aa0  ........
	defb 0fch,0f8h,0f8h,0f0h,0e0h,0c0h,000h,000h	; 2aa8  ........
	defb 000h,003h,00fh,01fh,03fh,07fh,0ffh,0ffh	; 2ab0  ....?...
	defb 0ffh,0fch,0f0h,0e0h,0c0h,080h,080h,000h	; 2ab8  ........
	defb 001h,001h,001h,003h,003h,003h,007h,007h	; 2ac0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2ac8  ........
	defb 0ffh,0feh,0feh,0fch,0fch,0fch,0f8h,0f8h	; 2ad0  ........

; ----------------------------------------------------------------------
; DATOS logo_1bit_c: 26 bloques de 8 x 8 a 1 bit (colores 3)
;   0x2ad8..0x2ba8  (208 bytes)
DATA_logo_1bit_c:
	defb 03ch,03ch,078h,078h,079h,0f3h,0f7h,0ffh	; 2ad8  <<xxy...
	defb 01fh,03eh,07ch,0f9h,0f3h,0e3h,0c3h,087h	; 2ae0  .>|.....
	defb 01fh,07fh,0f8h,0f0h,0e0h,0e0h,0c0h,0c0h	; 2ae8  ........
	defb 0c0h,0f0h,0f8h,078h,078h,079h,079h,079h	; 2af0  ...xxyyy
	defb 07fh,07fh,0ffh,0f7h,0f7h,0e7h,0e7h,0e7h	; 2af8  ........
	defb 00fh,00fh,01eh,01eh,01eh,03ch,03ch,03ch	; 2b00  .....<<<
	defb 003h,007h,00fh,00eh,01eh,03ch,038h,078h	; 2b08  .....<8x
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e1h,0e1h,0e1h	; 2b10  ........
	defb 07eh,07eh,0feh,0f6h,0f6h,0eeh,0eeh,0eeh	; 2b18  ~~......
	defb 00fh,00fh,01fh,01dh,03dh,03bh,07bh,073h	; 2b20  ....=.{s
	defb 0f1h,0f1h,0e3h,0e3h,0e3h,0c7h,0c7h,0c7h	; 2b28  ........
	defb 0e0h,0e0h,0c0h,0c0h,0c0h,080h,080h,080h	; 2b30  ........
	defb 001h,001h,001h,003h,003h,003h,007h,007h	; 2b38  ........
	defb 0efh,0e7h,0e7h,0c7h,0c7h,0c3h,083h,083h	; 2b40  ........
	defb 087h,087h,087h,0c7h,0c7h,0c7h,0e3h,0e0h	; 2b48  ........
	defb 080h,080h,081h,081h,083h,0c7h,0ffh,0feh	; 2b50  ........
	defb 0fbh,0f3h,0f3h,0f7h,0e7h,0c7h,08fh,00fh	; 2b58  ........
	defb 0c7h,0c7h,0c7h,087h,087h,087h,007h,007h	; 2b60  ........
	defb 078h,078h,079h,0f1h,0f3h,0f7h,0e7h,0efh	; 2b68  xxy.....
	defb 070h,0f0h,0ffh,0ffh,0ffh,080h,080h,000h	; 2b70  p.......
	defb 0e3h,0e3h,0e3h,0e7h,0e7h,0e7h,0efh,0efh	; 2b78  ........
	defb 0ceh,0ceh,0cfh,08fh,08fh,08fh,00fh,00fh	; 2b80  ........
	defb 0f7h,0e7h,0c7h,0cfh,08fh,08fh,01eh,01eh	; 2b88  ........
	defb 08fh,08fh,08fh,01eh,01eh,01eh,03ch,03ch	; 2b90  ......<<
	defb 007h,008h,017h,014h,017h,014h,008h,007h	; 2b98  ........
	defb 080h,040h,020h,0a0h,020h,0a0h,040h,080h	; 2ba0  .@ . .@.

; ----------------------------------------------------------------------
; DATOS secuencias_figura: Secuencias de cuadros de la figura animada (numeros
;   de cuadro de la tabla 0x2E58) que leen los estados con siguiente_cuadro:
;   0x2BA8, 0x2BAF, 0x2BB8, 0x2BC1
;   0x2ba8..0x2bc5  (29 bytes)
DATA_secuencias_figura:
	defb 00ah,009h,00ah,009h,00ah,009h,00ah,00ch,00bh,00ch,00dh,00ch,00bh,00ch,00dh,00ch	; 2ba8  ................
	defb 00fh,00eh,00fh,010h,00fh,00eh,00fh,010h,00fh,001h,000h,001h,002h	; 2bb8  .............

; ======================================================================
; CODIGO 0x2bc5..0x2bd2  (13 bytes)
; ======================================================================


escena_cuadro:		; Un cuadro de la escena: su estado (0xC92E) y luego 0x2DEF
	call escena_estado		;2bc5
	call pinta_escena		;2bc8
	ret			;2bcb
escena_estado:		; Salta por la tabla de 0x2BD2 segun el estado 0xC92E
	ld a,(0c92eh)		;2bcc   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;2bcf   ; -> nucleo salta_tabla

; ----------------------------------------------------------------------
; DATOS saltos_2BD2: Tabla de saltos (19 destinos de codigo), tras el call de
;   0x2BCF
;   0x2bd2..0x2bf8  (38 bytes)
DATA_saltos_2BD2:
	defw 02bf8h,02c3ah,02c65h,02c73h,02c8ah,02c98h,02cafh,02cbdh	; 2bd2
	defw 02cdah,02ce2h,02cfbh,02d03h,02d2ch,02d44h,02d51h,02d6ah	; 2be2
	defw 02d76h,02da1h,02dbch	; 2bf2  -> escena_sube_b escena_fin escena_acaba

; ======================================================================
; CODIGO 0x2bf8..0x2e58  (608 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  La escena animada: una figura que se mueve por estados (0xC92E), cuadros de la tabla 0x2E58  =====
; ----------------------------------------------------------------------
escena_0:		; Estado 0: paleta gris 7, borde negro, carga los graficos (0x2E9C), copia el fondo de la pagina 1, fundido desde negro y el sonido 6
	xor a			;2bf8   ; 0
	ld (0c91fh),a		;2bf9   ; 0xC91F = 0: aun no se pinta la figura
	ld a,007h		;2bfc   ; todos los colores a gris 7
	call 00e96h		;2bfe   ; -> nucleo paleta_gris
	xor a			;2c01   ; A = el color del borde (color_borde)
	call 004a4h		;2c02   ; -> nucleo color_borde
	call graficos_escena		;2c05   ; los graficos de la escena
	call 00461h		;2c08   ; -> nucleo limpia_pagina0 | paginas 0 y 1 a negro
	call 0045dh		;2c0b   ; -> nucleo limpia_pagina1
	ld hl,03820h		;2c0e   ; el fondo: (0x20, 0x38)...
	ld de,03820h		;2c11   ; DE = a (x, y) (copia_hmmm)
	ld bc,0a080h		;2c14   ; ...0x80 x 0xA0, de la pagina 2 a la 0
	ld a,002h		;2c17   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;2c19   ; -> nucleo copia_hmmm
	ld hl,02f0eh		;2c1c   ; la paleta de la escena
	call 00e88h		;2c1f   ; -> nucleo copia_paleta_lista
	ld a,005h		;2c22   ; desde negro, 5 cuadros por paso
	call 00d4bh		;2c24   ; -> nucleo fundido_desde_blanco
	ld a,006h		;2c27   ; el sonido 6
	call 002f0h		;2c29   ; -> nucleo pide_sonido
	xor a			;2c2c
	ld (0c936h),a		;2c2d   ; 0xC936 escena_paso = A (paso de la animacion)
	ld a,001h		;2c30   ; espera 1
	ld (0c935h),a		;2c32   ; 0xC935 escena_cuenta = A (cuadros que quedan de espera)
escena_sigue:		; El estado siguiente (0xC92E + 1)
	ld hl,0c92eh		;2c35   ; HL apunta a 0xC92E escena_estado (el estado de la escena animada)
	inc (hl)			;2c38
	ret			;2c39
escena_1:		; Estado 1: cada 5 cuadros cambia la paleta (12 paletas de 0x2EB3 seguidas); al acabar, la de 0x2F0E
	ld hl,0c935h		;2c3a   ; HL apunta a 0xC935 escena_cuenta (cuadros que quedan de espera)
	dec (hl)			;2c3d   ; cada 5 cuadros
	ret nz			;2c3e
	ld (hl),005h		;2c3f
	ld hl,0c936h		;2c41   ; la paleta siguiente
	ld a,(hl)			;2c44
	inc (hl)			;2c45
	cp 00ch		;2c46   ; a las 12, acabado
	jr nc,L_2C5C		;2c48
L_2C4A:
	cp 00ch		;2c4a
	jr c,L_2C52		;2c4c
	sub 00ch		;2c4e
	jr L_2C4A		;2c50
L_2C52:
	ld hl,02eb3h		;2c52   ; la tabla de paletas
	call 0033dh		;2c55   ; -> nucleo palabra_de_tabla
	call 00520h		;2c58   ; -> nucleo paleta_lista
	ret			;2c5b
L_2C5C:
	ld hl,02f0eh		;2c5c   ; HL = la lista de colores (paleta_lista)
	call 00520h		;2c5f   ; -> nucleo paleta_lista
	jp escena_sigue		;2c62
escena_2:		; Estado 2: la figura se ve (0xC91F = 1), empieza en (0x30, 0x58)
	ld a,001h		;2c65
	ld (0c91fh),a		;2c67   ; 0xC91F se_ve_figura = A (1: la figura de la escena se pinta)
	ld hl,03058h		;2c6a   ; HL = la posicion (x, y) (figura_en)
	call figura_en		;2c6d
	jp escena_sigue		;2c70
escena_3:		; Estado 3: la secuencia de 0x2BA8 (7 cuadros de 3 cuadros de pantalla)
	ld bc,00307h		;2c73
	ld de,02ba8h		;2c76   ; DE = la secuencia (siguiente_cuadro)
	call siguiente_cuadro		;2c79
	ret nz			;2c7c
	ld a,0ffh		;2c7d
	ld (0c932h),a		;2c7f   ; 0xC932 figura_cuadro = A (el cuadro de la figura (0xFF: ninguno))
	ld a,007h		;2c82
	ld (0c935h),a		;2c84   ; 0xC935 escena_cuenta = A (cuadros que quedan de espera)
	jp escena_sigue		;2c87
escena_4:		; Estado 4: espera y la figura pasa a (0x50, 0x90)
	ld hl,0c935h		;2c8a   ; HL apunta a 0xC935 escena_cuenta (cuadros que quedan de espera)
	dec (hl)			;2c8d
	ret nz			;2c8e
	ld hl,09050h		;2c8f   ; HL = la posicion (x, y) (figura_en)
	call figura_en		;2c92
	jp escena_sigue		;2c95
escena_5:		; Estado 5: la secuencia de 0x2BB8
	ld bc,00209h		;2c98
	ld de,02bb8h		;2c9b   ; DE = la secuencia (siguiente_cuadro)
	call siguiente_cuadro		;2c9e
	ret nz			;2ca1
	ld a,0ffh		;2ca2
	ld (0c932h),a		;2ca4   ; 0xC932 figura_cuadro = A (el cuadro de la figura (0xFF: ninguno))
	ld a,007h		;2ca7
	ld (0c935h),a		;2ca9   ; 0xC935 escena_cuenta = A (cuadros que quedan de espera)
	jp escena_sigue		;2cac
escena_6:		; Estado 6: espera y a (0x68, 0x78)
	ld hl,0c935h		;2caf   ; HL apunta a 0xC935 escena_cuenta (cuadros que quedan de espera)
	dec (hl)			;2cb2
	ret nz			;2cb3
	ld hl,07868h		;2cb4   ; HL = la posicion (x, y) (figura_en)
	call figura_en		;2cb7
	jp escena_sigue		;2cba
escena_7:		; Estado 7: la secuencia de 0x2BAF; luego el cuadro 6 en (0x60, 0x70)
	ld bc,00209h		;2cbd
	ld de,02bafh		;2cc0   ; DE = la secuencia (siguiente_cuadro)
	call siguiente_cuadro		;2cc3
	ret nz			;2cc6
	ld a,006h		;2cc7
	ld (0c932h),a		;2cc9   ; 0xC932 figura_cuadro = A (el cuadro de la figura (0xFF: ninguno))
	ld hl,07060h		;2ccc
	ld (0c933h),hl		;2ccf   ; 0xC933 figura_xy = HL (donde se pinta la figura (x, y))
	ld a,001h		;2cd2
	ld (0c935h),a		;2cd4   ; 0xC935 escena_cuenta = A (cuadros que quedan de espera)
	jp escena_sigue		;2cd7
escena_espera:		; Espera a que acabe 0xC935 y sigue
	ld hl,0c935h		;2cda   ; HL apunta a 0xC935 escena_cuenta (cuadros que quedan de espera)
	dec (hl)			;2cdd
	ret nz			;2cde
	jp escena_sigue		;2cdf
escena_baja:		; La figura baja 16 lineas cada cuadro hasta y = 0x98; luego el cuadro 7
	ld hl,0c933h		;2ce2   ; HL apunta a 0xC933 figura_xy (donde se pinta la figura (x, y))
	ld a,(hl)			;2ce5   ; la y
	add a,010h		;2ce6   ; + 16
	ld (hl),a			;2ce8
	cp 098h		;2ce9   ; 0x98: abajo del todo
	ret c			;2ceb
	ld (hl),098h		;2cec   ; se queda en 0x98
	ld a,007h		;2cee   ; cuadro 7
	ld (0c932h),a		;2cf0   ; 0xC932 figura_cuadro = A (el cuadro de la figura (0xFF: ninguno))
	ld a,005h		;2cf3   ; 5 cuadros
	ld (0c935h),a		;2cf5   ; 0xC935 escena_cuenta = A (cuadros que quedan de espera)
	jp escena_sigue		;2cf8
escena_espera_b:		; Espera y sigue
	ld hl,0c935h		;2cfb   ; HL apunta a 0xC935 escena_cuenta (cuadros que quedan de espera)
	dec (hl)			;2cfe
	ret nz			;2cff
	jp escena_sigue		;2d00
escena_sube:		; La figura sube 4 lineas cada cuadro alternando los cuadros 7 y 8 hasta salir por arriba
	ld hl,0c934h		;2d03
	ld a,(hl)			;2d06   ; la y
	sub 004h		;2d07   ; - 4
	ld (hl),a			;2d09
	push af			;2d0a   ; se guarda
	ld a,(0c932h)		;2d0b   ; A = 0xC932 figura_cuadro (el cuadro de la figura (0xFF: ninguno))
	cp 007h		;2d0e   ; alterna 7 y 8
	ld a,008h		;2d10
	jr z,L_2D16		;2d12
	ld a,007h		;2d14
L_2D16:
	ld (0c932h),a		;2d16   ; 0xC932 figura_cuadro = A (el cuadro de la figura (0xFF: ninguno))
	pop af			;2d19
	sub 0d0h		;2d1a
	cp 011h		;2d1c
	ret nc			;2d1e
	ld a,0ffh		;2d1f
	ld (0c932h),a		;2d21   ; 0xC932 figura_cuadro = A (el cuadro de la figura (0xFF: ninguno))
	ld a,006h		;2d24
	ld (0c935h),a		;2d26   ; 0xC935 escena_cuenta = A (cuadros que quedan de espera)
	jp escena_sigue		;2d29
escena_8:		; Espera; luego el cuadro 5 en (0x18, 0x70)
	ld hl,0c935h		;2d2c   ; HL apunta a 0xC935 escena_cuenta (cuadros que quedan de espera)
	dec (hl)			;2d2f
	ret nz			;2d30
	ld a,005h		;2d31
	ld (0c932h),a		;2d33   ; 0xC932 figura_cuadro = A (el cuadro de la figura (0xFF: ninguno))
	ld hl,07018h		;2d36
	ld (0c933h),hl		;2d39   ; 0xC933 figura_xy = HL (donde se pinta la figura (x, y))
	ld a,003h		;2d3c
	ld (0c935h),a		;2d3e   ; 0xC935 escena_cuenta = A (cuadros que quedan de espera)
	jp escena_sigue		;2d41
escena_9:		; Espera; luego el cuadro 3
	ld hl,0c935h		;2d44   ; HL apunta a 0xC935 escena_cuenta (cuadros que quedan de espera)
	dec (hl)			;2d47
	ret nz			;2d48
	ld a,003h		;2d49
	ld (0c932h),a		;2d4b   ; 0xC932 figura_cuadro = A (el cuadro de la figura (0xFF: ninguno))
	jp escena_sigue		;2d4e
escena_baja_b:		; Baja 16 lineas cada cuadro hasta 0x98; luego el cuadro 4
	ld hl,0c933h		;2d51   ; HL apunta a 0xC933 figura_xy (donde se pinta la figura (x, y))
	ld a,(hl)			;2d54   ; la y
	add a,010h		;2d55   ; + 16
	ld (hl),a			;2d57
	cp 098h		;2d58   ; 0x98
	ret c			;2d5a
	ld (hl),098h		;2d5b   ; se queda
	ld a,004h		;2d5d   ; cuadro 4
	ld (0c932h),a		;2d5f   ; 0xC932 figura_cuadro = A (el cuadro de la figura (0xFF: ninguno))
	ld a,005h		;2d62   ; 5 cuadros
	ld (0c935h),a		;2d64   ; 0xC935 escena_cuenta = A (cuadros que quedan de espera)
	jp escena_sigue		;2d67
escena_10:		; Espera y vuelve a contar la animacion
	ld hl,0c935h		;2d6a   ; HL apunta a 0xC935 escena_cuenta (cuadros que quedan de espera)
	dec (hl)			;2d6d
	ret nz			;2d6e
	xor a			;2d6f
	ld (0c936h),a		;2d70   ; 0xC936 escena_paso = A (paso de la animacion)
	jp escena_sigue		;2d73
escena_sube_b:		; Sube 6 lineas cada cuadro con los cuadros de 0x2BC1 en bucle hasta salir
	ld hl,0c934h		;2d76   ; la y de la figura...
	ld a,(hl)			;2d79
	sub 006h		;2d7a   ; ...6 lineas arriba
	ld (hl),a			;2d7c
	push af			;2d7d   ; se guarda
	ld hl,0c936h		;2d7e   ; HL apunta a 0xC936 escena_paso (paso de la animacion)
	ld a,(hl)			;2d81   ; el paso de la animacion
	inc (hl)			;2d82
	and 003h		;2d83   ; A = la entrada (byte_de_tabla)
	ld hl,02bc1h		;2d85   ; HL = la tabla de bytes (byte_de_tabla)
	call 00348h		;2d88   ; -> nucleo byte_de_tabla | el cuadro de la secuencia de 0x2BC1
	ld (0c932h),a		;2d8b   ; 0xC932 figura_cuadro = A (el cuadro de la figura (0xFF: ninguno))
	pop af			;2d8e
	sub 0d0h		;2d8f   ; por encima de 0xD0...
	cp 011h		;2d91   ; ...ya salio
	ret nc			;2d93
	ld a,0ffh		;2d94   ; sin cuadro
	ld (0c932h),a		;2d96   ; 0xC932 figura_cuadro = A (el cuadro de la figura (0xFF: ninguno))
	ld a,00ah		;2d99   ; 10 cuadros
	ld (0c935h),a		;2d9b   ; 0xC935 escena_cuenta = A (cuadros que quedan de espera)
	jp escena_sigue		;2d9e
escena_fin:		; Paleta de 0x2F0E, fundido a negro y pantalla limpia
	ld hl,0c935h		;2da1   ; HL apunta a 0xC935 escena_cuenta (cuadros que quedan de espera)
	dec (hl)			;2da4
	ret nz			;2da5
	ld hl,02f0eh		;2da6   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;2da9   ; -> nucleo copia_paleta_lista
	ld a,005h		;2dac   ; A = cuadros por paso (fundido_salida)
	call 00d20h		;2dae   ; -> nucleo fundido_salida
	call 00450h		;2db1   ; -> nucleo limpia_pantalla
	ld a,00ah		;2db4
	ld (0c935h),a		;2db6   ; 0xC935 escena_cuenta = A (cuadros que quedan de espera)
	jp escena_sigue		;2db9
escena_acaba:		; Espera y 0xC92D = 0: acabo la escena
	ld hl,0c935h		;2dbc   ; HL apunta a 0xC935 escena_cuenta (cuadros que quedan de espera)
	dec (hl)			;2dbf
	ret nz			;2dc0
	xor a			;2dc1
	ld (0c92dh),a		;2dc2   ; 0xC92D escena_marcha = A (0: la escena acabo)
	ret			;2dc5
figura_en:		; La figura en HL (x, y), sin cuadro (0xFF), espera 1
	ld (0c933h),hl		;2dc6   ; 0xC933 figura_xy = HL (donde se pinta la figura (x, y))
	ld a,0ffh		;2dc9
	ld (0c932h),a		;2dcb   ; 0xC932 figura_cuadro = A (el cuadro de la figura (0xFF: ninguno))
	ld a,001h		;2dce
	ld (0c935h),a		;2dd0   ; 0xC935 escena_cuenta = A (cuadros que quedan de espera)
	xor a			;2dd3
	ld (0c936h),a		;2dd4   ; 0xC936 escena_paso = A (paso de la animacion)
	ret			;2dd7
siguiente_cuadro:		; Cada B cuadros de pantalla el cuadro siguiente de la secuencia DE (C cuadros); NZ mientras queda
	ld hl,0c935h		;2dd8   ; HL apunta a 0xC935 escena_cuenta (cuadros que quedan de espera)
	dec (hl)			;2ddb   ; espera
	ret nz			;2ddc
	ld (hl),b			;2ddd   ; otra vez B
	ld hl,0c936h		;2dde   ; HL apunta a 0xC936 escena_paso (paso de la animacion)
	ld a,(hl)			;2de1   ; el siguiente de la secuencia
	inc (hl)			;2de2
	cp c			;2de3   ; C: acabada (Z)
	ret z			;2de4
	ex de,hl			;2de5
	call 00348h		;2de6   ; -> nucleo byte_de_tabla | el numero de cuadro
	ld (0c932h),a		;2de9   ; 0xC932 figura_cuadro = A (el cuadro de la figura (0xFF: ninguno))
	or 001h		;2dec
	ret			;2dee
pinta_escena:		; Si se ve la figura: fondo, la figura y todo a la pantalla
	ld a,(0c91fh)		;2def   ; A = 0xC91F se_ve_figura (1: la figura de la escena se pinta)
	or a			;2df2
	ret z			;2df3
	call fondo_escena		;2df4
	call pinta_figura		;2df7
	call escena_a_pantalla		;2dfa
	ret			;2dfd
escena_a_pantalla:		; Copia (0x18, 0..) de la pagina 1 a la 0: 160 lineas
	ld hl,00018h		;2dfe   ; HL = desde (x, y) (copia_hmmm)
	ld de,00018h		;2e01   ; DE = a (x, y) (copia_hmmm)
	ld bc,000a0h		;2e04   ; BC = ancho x alto (copia_hmmm)
	ld a,001h		;2e07   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;2e09   ; -> nucleo copia_hmmm
	ret			;2e0c
fondo_escena:		; Borra la franja de la figura y copia el fondo de la pagina 2 a la 1
	ld hl,00098h		;2e0d
	ld bc,00020h		;2e10
	xor a			;2e13   ; A = byte de color (rect_lleno)
	ld d,001h		;2e14   ; D = pagina (rect_lleno)
	call 006c3h		;2e16   ; -> nucleo rect_lleno
	ld hl,03018h		;2e19   ; HL = desde (x, y) (copia_hmmm)
	ld de,03018h		;2e1c   ; DE = a (x, y) (copia_hmmm)
	ld bc,0a888h		;2e1f   ; BC = ancho x alto (copia_hmmm)
	ld a,006h		;2e22   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;2e24   ; -> nucleo copia_hmmm
	ret			;2e27
pinta_figura:		; El cuadro 0xC932 (ancho, alto, x, y en la tabla 0x2E58) en 0xC933 con LMMM transparente (0x98)
	ld a,(0c932h)		;2e28   ; A = 0xC932 figura_cuadro (el cuadro de la figura (0xFF: ninguno))
	cp 0ffh		;2e2b
	ret z			;2e2d
	add a,a			;2e2e   ; 4 bytes por cuadro
	add a,a			;2e2f   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,02e58h		;2e30
	call 00329h		;2e33   ; -> nucleo suma_a_hl
	ld c,(hl)			;2e36   ; C = ancho
	inc hl			;2e37
	ld b,(hl)			;2e38   ; B = alto
	inc hl			;2e39
	ld a,(hl)			;2e3a   ; HL = de donde sale
	inc hl			;2e3b
	ld h,(hl)			;2e3c
	ld l,a			;2e3d
	ld de,(0c933h)		;2e3e   ; DE = donde va
	call recorta		;2e42   ; recorta por abajo
	ld a,098h		;2e45   ; LMMM de la pagina 2 a la 1, TIMP (transparente)
	call 00743h		;2e47   ; -> nucleo copia_lmmm
	ret			;2e4a
recorta:		; Si la figura pasa de y = 0xE0, recorta su alto
	ld a,d			;2e4b   ; la y de abajo de la figura
	sub 0e0h		;2e4c   ; por encima de 0xE0: nada
	ret c			;2e4e
	ld d,b			;2e4f   ; lo que sobra...
	ld b,a			;2e50
	ld a,d			;2e51
	sub b			;2e52   ; ...se quita del alto...
	add a,h			;2e53   ; ...y se suma a la y de la fuente
	ld h,a			;2e54
	ld d,000h		;2e55   ; D = 0
	ret			;2e57

; ----------------------------------------------------------------------
; DATOS cuadros_figura: Los cuadros de la figura animada: 4 bytes cada uno
;   (ancho, alto, x e y de donde sale en la pagina 2); pinta_figura
;   0x2e58..0x2e9c  (68 bytes)
DATA_cuadros_figura:
	defb 020h,020h,0a0h,000h	; 2e58
	defb 020h,020h,0a0h,020h	; 2e5c
	defb 020h,020h,0a0h,040h	; 2e60
	defb 020h,020h,0a0h,060h	; 2e64
	defb 020h,020h,0a0h,080h	; 2e68
	defb 020h,020h,0a0h,0a0h	; 2e6c
	defb 020h,020h,0a0h,0c0h	; 2e70
	defb 020h,020h,0a0h,0e0h	; 2e74
	defb 020h,020h,0c0h,000h	; 2e78
	defb 020h,018h,0c0h,020h	; 2e7c
	defb 020h,018h,0c0h,038h	; 2e80
	defb 018h,018h,0c0h,050h	; 2e84
	defb 018h,018h,0c0h,068h	; 2e88
	defb 018h,018h,0c0h,080h	; 2e8c
	defb 018h,018h,0c0h,098h	; 2e90
	defb 018h,018h,0c0h,0b0h	; 2e94
	defb 018h,018h,0c0h,0c8h	; 2e98

; ======================================================================
; CODIGO 0x2e9c..0x2eb3  (23 bytes)
; ======================================================================


graficos_escena:		; El cartucho con los bancos 12 y 13 en 0x8000 y descomprime 0x8000 a la VRAM
	call 00804h		;2e9c   ; -> nucleo cartucho_en_2
	ld a,00ch		;2e9f   ; A = el banco del cartucho (banco_8000)
	call 00894h		;2ea1   ; -> nucleo banco_8000
	ld a,00dh		;2ea4   ; A = el banco del cartucho (banco_a000)
	call 008a2h		;2ea6   ; -> nucleo banco_a000
	ld hl,08000h		;2ea9   ; HL = los graficos comprimidos (descomprime_vram)
	call 00a30h		;2eac   ; -> nucleo descomprime_vram
	call 00810h		;2eaf   ; -> nucleo ram_en_1_y_2
	ret			;2eb2

; ----------------------------------------------------------------------
; DATOS paletas_escena: Las 12 paletas que escena_1 pone seguidas (palabras al
;   principio y listas de colores numero, RB, G con 0xFF) y la paleta final de
;   0x2F0E
;   0x2eb3..0x2f3f  (140 bytes)
DATA_paletas_escena:
	defb 0cbh,02eh,0cfh,02eh,0d6h,02eh,0ddh,02eh,0e4h,02eh,00eh,02fh,0ebh,02eh,0f2h,02eh	; 2eb3  .........../....
	defb 0f9h,02eh,000h,02fh,007h,02fh,00eh,02fh,008h,077h,007h,0ffh,008h,004h,000h,002h	; 2ec3  .../././.w......
	defb 077h,007h,0ffh,002h,006h,006h,003h,077h,007h,0ffh,003h,007h,003h,005h,077h,007h	; 2ed3  w......w......w.
	defb 0ffh,005h,007h,005h,006h,077h,007h,0ffh,006h,047h,007h,00fh,077h,007h,0ffh,00fh	; 2ee3  .....w...G..w...
	defb 000h,000h,009h,077h,007h,0ffh,009h,030h,002h,00ah,077h,007h,0ffh,00ah,040h,003h	; 2ef3  ...w...0..w...@.
	defb 00bh,077h,007h,0ffh,00bh,060h,005h,00ch,077h,007h,0ffh,000h,000h,000h,001h,077h	; 2f03  .w...`..w......w
	defb 007h,002h,006h,000h,003h,007h,003h,004h,000h,000h,005h,007h,005h,006h,047h,007h	; 2f13  ..............G.
	defb 007h,070h,004h,008h,004h,000h,009h,030h,002h,00ah,040h,003h,00bh,060h,005h,00ch	; 2f23  .p.....0..@..`..
	defb 073h,007h,00dh,074h,005h,00eh,044h,004h,00fh,000h,000h,0ffh	; 2f33  s..t..D.....

; ======================================================================
; CODIGO 0x2f3f..0x2fc7  (136 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Pantalla de presentacion: tres lineas que aparecen de una en una  =====
; ----------------------------------------------------------------------
presenta:		; Tres cadenas (0x2FE1, 0x2FF3, 0x3015) con los colores 1, 2 y 3 en negro; cada color se funde a blanco (0x7707) y se esperan 180 cuadros; luego fundido a negro
	call 0047fh		;2f3f   ; -> nucleo pantalla_off | pantalla apagada
	call 00450h		;2f42   ; -> nucleo limpia_pantalla | limpia
	xor a			;2f45   ; A = el color del borde (color_borde)
	call 004a4h		;2f46   ; -> nucleo color_borde | borde negro
	call 00c1ch		;2f49   ; -> nucleo paleta_negra | paleta negra
	call 00e57h		;2f4c   ; -> nucleo copia_paleta_negra | la copia tambien
	call 0059fh		;2f4f   ; -> nucleo espera_orden | que acabe la orden
	ld hl,07008h		;2f52   ; cambia 8 bytes de la fuente (0x7008)...
	ld de,02fc7h		;2f55   ; ...guardando los de antes en 0x2FC7
	ld bc,00008h		;2f58   ; 8 bytes
	ldir		;2f5b   ; 8 bytes
	ld hl,02fcfh		;2f5d   ; y pone los de 0x2FCF
	ld de,07008h		;2f60   ; a 0x7008
	ld bc,00008h		;2f63
	ldir		;2f66   ; de 0x2FCF
	ld hl,02fe1h		;2f68   ; la primera linea, colores 1
	call 014abh		;2f6b   ; -> nucleo cadena_1
	ld hl,02ff3h		;2f6e   ; la segunda, colores 2
	call 014b0h		;2f71   ; -> nucleo cadena_2
	ld hl,03015h		;2f74   ; la tercera, colores 3
	call 014b5h		;2f77   ; -> nucleo cadena_3
	call 00473h		;2f7a   ; -> nucleo pantalla_on | pantalla encendida
	ld c,001h		;2f7d   ; el color 1...
	ld de,07707h		;2f7f   ; ...hasta blanco...
	ld a,006h		;2f82   ; ...6 cuadros por paso
	call 00dc3h		;2f84   ; -> nucleo fundido_color
	ld hl,000b4h		;2f87   ; 180 cuadros
	call 0023dh		;2f8a   ; -> nucleo espera_hl
	ld c,002h		;2f8d   ; el color 2
	ld de,07707h		;2f8f   ; DE = su valor final (fundido_color)
	ld a,006h		;2f92   ; A = cuadros por paso (fundido_color)
	call 00dc3h		;2f94   ; -> nucleo fundido_color
	ld hl,000b4h		;2f97   ; HL = cuadros que se espera (espera_hl)
	call 0023dh		;2f9a   ; -> nucleo espera_hl
	ld c,003h		;2f9d   ; el color 3
	ld de,07707h		;2f9f   ; DE = su valor final (fundido_color)
	ld a,006h		;2fa2   ; A = cuadros por paso (fundido_color)
	call 00dc3h		;2fa4   ; -> nucleo fundido_color
	ld hl,000b4h		;2fa7   ; HL = cuadros que se espera (espera_hl)
	call 0023dh		;2faa   ; -> nucleo espera_hl
	ld hl,02fd7h		;2fad   ; la paleta de 0x2FD7 a la copia
	call 00e88h		;2fb0   ; -> nucleo copia_paleta_lista
	ld a,006h		;2fb3   ; fundido a negro
	call 00d20h		;2fb5   ; -> nucleo fundido_salida
	call 00450h		;2fb8   ; -> nucleo limpia_pantalla
	ld hl,02fc7h		;2fbb   ; la fuente como estaba
	ld de,07008h		;2fbe
	ld bc,00008h		;2fc1
	ldir		;2fc4
	ret			;2fc6

; ----------------------------------------------------------------------
; DATOS textos_presenta: 8 bytes de la fuente guardados, 8 que se ponen
;   (0x2FCF), la paleta de 0x2FD7 y las tres cadenas de la presentacion
;   (0x2FE1, 0x2FF3, 0x3015)
;   0x2fc7..0x3024  (93 bytes)
DATA_textos_presenta:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,01ch,022h,04dh,051h,04dh,022h,01ch	; 2fc7  .........."MQM".
	defb 001h,077h,007h,002h,077h,007h,003h,077h,007h,0ffh,044h,020h,064h,068h,067h,05ah	; 2fd7  .w..w..w..D dhgZ
	defb 066h,062h,0feh,069h,06bh,05eh,06ch,05eh,067h,06dh,06ch,0ffh,040h,048h,080h,0ech	; 2fe7  fb.ik^l^gml.@H..
	defb 08dh,0fdh,0ech,086h,0fch,08fh,0a6h,09ch,095h,0b7h,0bfh,0e1h,0bbh,0deh,0ech,000h	; 2ff7  ................
	defb 054h,058h,06ch,05dh,0ech,06ch,067h,05ah,06dh,05ch,061h,05eh,06bh,0ffh,050h,0a0h	; 3007  TXl].lgZm\a^k.P.
	defb 001h,064h,068h,067h,05ah,066h,062h,0feh,051h,059h,059h,050h,0ffh	; 3017  .dhgZfb.QYYP.

; ======================================================================
; CODIGO 0x3024..0x3132  (270 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  El menu: empezar o cargar  =====
; ----------------------------------------------------------------------
menu:		; Menu de dos opciones (0xC938: 0 empezar, 1 cargar); arriba y abajo cambian, el disparo elige
	di			;3024   ; sin interrupciones
	ld a,001h		;3025   ; 0xC937 = 1: las teclas ya no saltan
	ld (0c937h),a		;3027   ; 0xC937 sin_salida = A (si no es 0, las teclas no saltan la presentacion)
	xor a			;302a
	ld (0c018h),a		;302b   ; 0xC018 en_interrupcion = A (1 mientras la interrupcion hace sus cosas (no se reentra))
	ld (0c219h),a		;302e   ; 0xC219 fundido = A (0 sin fundido, 1 oscurecer, 2 aclarar)
	ld sp,0dd00h		;3031   ; la pila arriba
	ei			;3034   ; interrupciones
	call 002d7h		;3035   ; -> nucleo sonido_f5_y_1 | el sonido 0xF5 y el 1
	xor a			;3038   ; opcion 0
	ld (0c938h),a		;3039   ; 0xC938 opcion = A (opcion del menu (0 empezar, 1 cargar))
	ld (0c939h),a		;303c   ; 0xC939 opcion_antes = A (la opcion de antes)
	call 0047fh		;303f   ; -> nucleo pantalla_off | pantalla apagada
	call 00450h		;3042   ; -> nucleo limpia_pantalla | limpia
	xor a			;3045   ; A = el color del borde (color_borde)
	call 004a4h		;3046   ; -> nucleo color_borde
	call fuente_escena_c		;3049   ; la fuente con las letras de la escena c
	call 00eb0h		;304c   ; -> nucleo paleta_eb7 | paleta
	call ventana_menu		;304f   ; la ventana del menu
	call 00473h		;3052   ; -> nucleo pantalla_on
	call 0035ch		;3055   ; -> nucleo lee_mandos
menu_bucle:		; Cada cuadro mira el mando
	call 00227h		;3058   ; -> nucleo espera_cuadro
	call menu_tecla		;305b
	jr menu_bucle		;305e
menu_tecla:		; Arriba o abajo cambian de opcion; los disparos (bits 4 y 5) eligen
	call 0035ch		;3060   ; -> nucleo lee_mandos | lee el mando
	ld a,(0c01ah)		;3063   ; lo recien pulsado
	rrca			;3066   ; bit 0: arriba
	jr c,menu_arriba		;3067
	rrca			;3069   ; bit 1: abajo
	jr c,menu_abajo		;306a
	rrca			;306c   ; bits 4 y 5: disparo
	rrca			;306d   ; bit 4 al acarreo
	rrca			;306e
	jr c,menu_elige		;306f
	rrca			;3071   ; bit 5
	jr c,menu_elige		;3072
	ret			;3074
menu_arriba:		; Cambia de opcion (la de antes en 0xC939) y suena el 0x64
	ld a,(0c938h)		;3075   ; A = 0xC938 opcion (opcion del menu (0 empezar, 1 cargar))
	ld (0c939h),a		;3078   ; 0xC939 opcion_antes = A (la opcion de antes)
	xor 001h		;307b
L_307D:
	ld (0c938h),a		;307d   ; 0xC938 opcion = A (opcion del menu (0 empezar, 1 cargar))
	call marca_opcion		;3080
	ld a,064h		;3083   ; A = el sonido que se pide (pide_sonido)
	call 002f0h		;3085   ; -> nucleo pide_sonido
	ret			;3088
menu_abajo:		; Igual que menu_arriba
	ld a,(0c938h)		;3089   ; A = 0xC938 opcion (opcion del menu (0 empezar, 1 cargar))
	ld (0c939h),a		;308c   ; 0xC939 opcion_antes = A (la opcion de antes)
	xor 001h		;308f
	jr L_307D		;3091
menu_elige:		; Suena el 0x65, espera 60 cuadros, apunta la opcion en 0xDD19 y sigue: empezar pide el nombre; cargar deja el nombre vacio
	ld a,065h		;3093   ; A = el sonido que se pide (pide_sonido)
	call 002f0h		;3095   ; -> nucleo pide_sonido
	ld a,03ch		;3098   ; A = cuadros que se espera (espera_n)
	call 00233h		;309a   ; -> nucleo espera_n
	ld a,(0c938h)		;309d   ; A = 0xC938 opcion (opcion del menu (0 empezar, 1 cargar))
	bit 0,a		;30a0
	ld a,000h		;30a2
	jr z,L_30A8		;30a4
	ld a,001h		;30a6
L_30A8:
	ld (0dd19h),a		;30a8   ; 0xDD19: 0 empezar, 1 cargar
	ld a,(0c938h)		;30ab   ; A = 0xC938 opcion (opcion del menu (0 empezar, 1 cargar))
	cp 001h		;30ae
	jr z,menu_cargar		;30b0
	call nombre_y_prologo		;30b2   ; empezar: el nombre y el prologo
a_la_partida:		; Borra variables y bancos y empieza_partida (0xDD1E = 0)
	call 002d7h		;30b5   ; -> nucleo sonido_f5_y_1
	di			;30b8
	ld a,0c9h		;30b9   ; 0x38 = ret: la interrupcion no hace nada...
	ld (00038h),a		;30bb   ; ...mientras se usa el disco
	call borra_variables		;30be
	call borra_bancos		;30c1
	xor a			;30c4
	ld (0dd1eh),a		;30c5   ; 0xDD1E continua = A (distinto de 0: se viene de una partida cargada)
	jp empieza_partida		;30c8
menu_cargar:		; Cargar: el nombre (0xDD11) vacio y a la partida
	ld a,0ffh		;30cb
	ld (0dd11h),a		;30cd   ; 0xDD11 nombre_jugador = A (el nombre del jugador (orden de texto 0x04), acabado en 0xFF)
	jr a_la_partida		;30d0
nombre_y_prologo:		; Pide el nombre (0x4DFB) y el prologo (0x3479)
	call 002d7h		;30d2   ; -> nucleo sonido_f5_y_1
	xor a			;30d5
	ld (0c018h),a		;30d6   ; 0xC018 en_interrupcion = A (1 mientras la interrupcion hace sus cosas (no se reentra))
	ld (0c800h),a		;30d9   ; 0xC800 estado = A (estado del titulo)
	ld (0c801h),a		;30dc   ; 0xC801 subestado = A (subestado del titulo)
	call L_4DFB		;30df
	call prologo		;30e2
	ret			;30e5
ventana_menu:		; Ventana de 0x1E x 0x60 en (0x53, 0x50) con su marco y las dos opciones (0x3136 en colores 1, 0x3140 en 15)
	ld hl,05053h		;30e6
	ld bc,0601eh		;30e9
	ld a,022h		;30ec   ; A = byte de color (rect_lleno)
	ld d,000h		;30ee   ; D = pagina (rect_lleno)
	call 006c3h		;30f0   ; -> nucleo rect_lleno
	ld hl,05053h		;30f3
	ld de,0601eh		;30f6
	ld c,003h		;30f9   ; C = color (marco)
	ld a,000h		;30fb   ; A = la pagina (marco)
	call 00644h		;30fd   ; -> nucleo marco
	ld hl,03136h		;3100   ; HL = la cadena (cadena)
	ld bc,00102h		;3103
	call 014b8h		;3106   ; -> nucleo cadena
	ld hl,03140h		;3109   ; HL = la cadena (cadena)
	ld bc,00f02h		;310c
	call 014b8h		;310f   ; -> nucleo cadena
	ret			;3112
marca_opcion:		; La opcion de antes con colores 15 y la nueva con 1 (cadenas de la tabla 0x3132)
	ld a,(0c939h)		;3113   ; A = la entrada (palabra_de_tabla)
	ld hl,03132h		;3116   ; HL = la tabla de palabras (palabra_de_tabla)
	call 0033dh		;3119   ; -> nucleo palabra_de_tabla
	ld bc,00f02h		;311c
	call 014b8h		;311f   ; -> nucleo cadena
	ld a,(0c938h)		;3122   ; A = la entrada (palabra_de_tabla)
	ld hl,03132h		;3125   ; HL = la tabla de palabras (palabra_de_tabla)
	call 0033dh		;3128   ; -> nucleo palabra_de_tabla
	ld bc,00102h		;312b
	call 014b8h		;312e   ; -> nucleo cadena
	ret			;3131

; ----------------------------------------------------------------------
; DATOS opciones: Tabla de 2 punteros y las dos cadenas del menu: 最初から始める
;   (empezar desde el principio) y ロードして始める (empezar cargando)
;   0x3132..0x314c  (26 bytes)
DATA_opciones:
	defb 036h,031h,040h,031h,060h,058h,001h,002h,079h,09ah,003h,095h,09ch,0ffh,060h,064h	; 3132  61@1`X..y.....`d
	defb 0d5h,0ech,0beh,0fch,07fh,086h,003h,095h,09ch,0ffh	; 3142  ..........

; ======================================================================
; CODIGO 0x314c..0x3179  (45 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  La presentacion: estados (0xC800) uno tras otro hasta que 0xC817 diga basta  =====
; ----------------------------------------------------------------------
presentacion:		; Pone la fuente y repite cada cuadro: texto_cuadro y el estado de 0xC800, hasta que 0xC817 no sea 0
	call presentacion_empieza		;314c
L_314F:
	xor a			;314f
	ld (0c805h),a		;3150   ; 0xC805 = 0
	ei			;3153
	call presentacion_cuadro		;3154   ; el estado
	ei			;3157
	call 00227h		;3158   ; -> nucleo espera_cuadro | un cuadro
	ld a,(0c817h)		;315b   ; 0xC817: acabo
	or a			;315e
	jr z,L_314F		;315f
	ret			;3161
presentacion_empieza:		; La fuente con las letras de la escena a, estado 0
	call fuente_escena_a		;3162
	xor a			;3165
	ld (0c800h),a		;3166   ; 0xC800 estado = A (estado del titulo)
	ld (0c801h),a		;3169   ; 0xC801 subestado = A (subestado del titulo)
	ld (0c817h),a		;316c   ; 0xC817 fin_presentacion = A (distinto de 0: acaba la presentacion)
	ret			;316f
presentacion_cuadro:		; El texto y salta por la tabla de 0x3179 segun 0xC800
	call 00f51h		;3170   ; -> nucleo texto_cuadro
	ld a,(0c800h)		;3173   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;3176   ; -> nucleo salta_tabla | salta segun el estado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_3179: Tabla de saltos (11 destinos de codigo), tras el call de
;   0x3176
;   0x3179..0x318f  (22 bytes)
DATA_saltos_3179:
	defw 0318fh,031a8h,031aeh,031b4h,031feh,032a4h,032eeh,0334ch	; 3179
	defw 0338ah,033a7h,033beh	; 3189  -> estado_8 estado_9 estado_10

; ======================================================================
; CODIGO 0x318f..0x3204  (117 bytes)
; ======================================================================


estado_0:		; Pantalla negra, paletas a cero y en marcha; cuenta de cuadros a cero; al estado 1
	call 0047fh		;318f   ; -> nucleo pantalla_off
	call 00450h		;3192   ; -> nucleo limpia_pantalla
	xor a			;3195   ; A = el color del borde (color_borde)
	call 004a4h		;3196   ; -> nucleo color_borde
	call 004ech		;3199   ; -> nucleo paleta_b
	call 00e74h		;319c   ; -> nucleo copia_paleta_b
	call 00473h		;319f   ; -> nucleo pantalla_on
	call 00252h		;31a2   ; -> nucleo pon_cuenta_a_cero
	jp 00c56h		;31a5   ; -> nucleo estado_a_cero
estado_1:		; El logotipo (barrido) y al estado 2
	call logotipo		;31a8
	jp 00c5bh		;31ab   ; -> nucleo estado_siguiente
estado_2:		; La presentacion de tres lineas y al estado 3
	call presenta		;31ae
	jp 00c5bh		;31b1   ; -> nucleo estado_siguiente
estado_3:		; Texto de 0x5830 en una ventana (subestados: escribir, esperar, fundir a negro)
	ld a,(0c801h)		;31b4   ; A = 0xC801 subestado (subestado del titulo)
	dec a			;31b7   ; subestado 1: esperar el texto
	jr z,L_31E1		;31b8
	dec a			;31ba   ; subestado 2: fundir
	jr z,L_31EE		;31bb
	ld a,004h		;31bd   ; el sonido 4
	call 002f0h		;31bf   ; -> nucleo pide_sonido
	call 0047fh		;31c2   ; -> nucleo pantalla_off | pantalla apagada
	call 00450h		;31c5   ; -> nucleo limpia_pantalla | limpia
	xor a			;31c8   ; A = el color del borde (color_borde)
	call 004a4h		;31c9   ; -> nucleo color_borde
	call 00eb0h		;31cc   ; -> nucleo paleta_eb7 | paleta de 0x0EB7
	call 00ea9h		;31cf   ; -> nucleo copia_paleta_eb7 | y su copia
	call 00473h		;31d2   ; -> nucleo pantalla_on | pantalla encendida
	ld hl,05830h		;31d5   ; los parametros de la ventana y el texto
	call 00edch		;31d8   ; -> nucleo lee_ventana | la ventana
	call 00f04h		;31db   ; -> nucleo texto_empieza | empieza a escribirlo
	jp 00c66h		;31de   ; -> nucleo subestado_siguiente | al subestado 1
L_31E1:
	ld a,(0ca10h)		;31e1   ; hasta que acabe el texto
	or a			;31e4   ; el texto aun se escribe?
	ret nz			;31e5   ; si: nada este cuadro
	ld a,001h		;31e6
	ld (0c807h),a		;31e8   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;31eb   ; -> nucleo subestado_siguiente
L_31EE:
	ld hl,0c807h		;31ee   ; una espera...
	dec (hl)			;31f1   ; un cuadro menos de espera
	ret nz			;31f2   ; aun no
	ld a,006h		;31f3   ; ...y fundido a negro
	call 00d20h		;31f5   ; -> nucleo fundido_salida
	call 00450h		;31f8   ; -> nucleo limpia_pantalla
	jp 00c5bh		;31fb   ; -> nucleo estado_siguiente
estado_4:		; Salta por la tabla de 0x3204 segun el subestado 0xC801
	ld a,(0c801h)		;31fe   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;3201   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_3204: Tabla de saltos (8 destinos de codigo), tras el call de
;   0x3201
;   0x3204..0x3214  (16 bytes)
DATA_saltos_3204:
	defw 03214h,0321ch,03236h,03245h,0325bh,03272h,03284h,03299h	; 3204

; ======================================================================
; CODIGO 0x3214..0x32aa  (150 bytes)
; ======================================================================


sub_espera_30:		; 0xC807 = 30 cuadros
	ld a,01eh		;3214
	ld (0c807h),a		;3216   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;3219   ; -> nucleo subestado_siguiente
sub_texto_583a:		; Graficos de la escena, color 1 a blanco y el texto de 0x583A
	call prepara_fondo_t		;321c
	ld a,001h		;321f   ; A = el color (paleta_color)
	ld de,07707h		;3221
	call 004adh		;3224   ; -> nucleo paleta_color
	ld hl,0583ah		;3227   ; HL = los 11 bytes de la ventana y el texto (lee_ventana)
	call 00edch		;322a   ; -> nucleo lee_ventana
	call 00f04h		;322d   ; -> nucleo texto_empieza
	call 00252h		;3230   ; -> nucleo pon_cuenta_a_cero
	jp 00c66h		;3233   ; -> nucleo subestado_siguiente
sub_espera_texto:		; Mientras se escribe el texto, la animacion (0x3AF3)
	ld a,(0ca10h)		;3236   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	and a			;3239
	jp nz,anima_texto		;323a
	ld a,001h		;323d
	ld (0c807h),a		;323f   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;3242   ; -> nucleo subestado_siguiente
sub_anima:		; Animacion hasta que acabe la espera; luego borra
	call anima_texto		;3245
	ld hl,0c807h		;3248   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;324b   ; un cuadro menos de espera
	ret nz			;324c   ; aun no
	call L_3B39		;324d
	call 00450h		;3250   ; -> nucleo limpia_pantalla
	ld a,001h		;3253
	ld (0c807h),a		;3255   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;3258   ; -> nucleo subestado_siguiente
sub_texto_5844:		; El texto de 0x5844
	ld hl,0c807h		;325b   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;325e   ; un cuadro menos de espera
	ret nz			;325f   ; aun no
	call 00eb0h		;3260   ; -> nucleo paleta_eb7
	call 00ea9h		;3263   ; -> nucleo copia_paleta_eb7
	ld hl,05844h		;3266   ; HL = los 11 bytes de la ventana y el texto (lee_ventana)
	call 00edch		;3269   ; -> nucleo lee_ventana
	call 00f04h		;326c   ; -> nucleo texto_empieza
	jp 00c66h		;326f   ; -> nucleo subestado_siguiente
sub_fin_texto:		; Cuando acaba el texto: sonido 0xF5 y 120 cuadros de espera
	ld a,(0ca10h)		;3272   ; el texto sigue: nada
	or a			;3275   ; el texto aun se escribe?
	ret nz			;3276   ; si: nada este cuadro
	ld a,0f5h		;3277   ; el sonido 0xF5
	call 002f0h		;3279   ; -> nucleo pide_sonido
	ld a,078h		;327c   ; 120 cuadros
	ld (0c807h),a		;327e   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;3281   ; -> nucleo subestado_siguiente
sub_funde:		; Al acabar la espera, fundido a negro (6 cuadros por paso), borra y otros 120 cuadros
	ld hl,0c807h		;3284   ; espera
	dec (hl)			;3287   ; un cuadro menos de espera
	ret nz			;3288   ; aun no
	ld a,006h		;3289   ; fundido a negro
	call 00d20h		;328b   ; -> nucleo fundido_salida
	call 00450h		;328e   ; -> nucleo limpia_pantalla | pantalla limpia
	ld a,078h		;3291
	ld (0c807h),a		;3293   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;3296   ; -> nucleo subestado_siguiente
sub_acaba:		; Al acabar la espera, el sonido 1 y al estado siguiente
	ld hl,0c807h		;3299   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;329c   ; un cuadro menos de espera
	ret nz			;329d   ; aun no
	call 002e1h		;329e   ; -> nucleo sonido_1
	jp 00c5bh		;32a1   ; -> nucleo estado_siguiente
estado_5:		; Salta por la tabla de 0x32AA segun el subestado
	ld a,(0c801h)		;32a4   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;32a7   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS tabla_estado_5: 5 subestados de estado_5
;   0x32aa..0x32b4  (10 bytes)
DATA_tabla_estado_5:
	defw 032b4h,032bfh,032ceh,032d9h,032e6h	; 32aa

; ======================================================================
; CODIGO 0x32b4..0x32f4  (64 bytes)
; ======================================================================


sub5_0:		; El sonido 5 y prepara la escena (0x3EEA)
	ld a,005h		;32b4   ; A = el sonido que se pide (pide_sonido)
	call 002f0h		;32b6   ; -> nucleo pide_sonido
	call L_3EEA		;32b9
	jp 00c66h		;32bc   ; -> nucleo subestado_siguiente
sub5_1:		; Pinta la escena (0x3F07) y el texto de 0x584E
	call L_3F07		;32bf
	ld hl,0584eh		;32c2   ; HL = los 11 bytes de la ventana y el texto (lee_ventana)
	call 00edch		;32c5   ; -> nucleo lee_ventana
	call 00f04h		;32c8   ; -> nucleo texto_empieza
	jp 00c66h		;32cb   ; -> nucleo subestado_siguiente
sub5_2:		; Anima la escena (0x3F12) hasta que 0xC804 lo diga
	call L_3F12		;32ce
	ld a,(0c804h)		;32d1   ; A = 0xC804 paso_estado (contador del estado)
	and a			;32d4
	ret z			;32d5
	jp 00c66h		;32d6   ; -> nucleo subestado_siguiente
sub5_3:		; Espera a que acabe el texto
	ld a,(0ca10h)		;32d9   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;32dc   ; el texto aun se escribe?
	ret nz			;32dd   ; si: nada este cuadro
	ld a,001h		;32de
	ld (0c807h),a		;32e0   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;32e3   ; -> nucleo subestado_siguiente
sub5_4:		; Espera y al estado siguiente
	ld hl,0c807h		;32e6   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;32e9   ; un cuadro menos de espera
	ret nz			;32ea   ; aun no
	jp 00c5bh		;32eb   ; -> nucleo estado_siguiente
estado_6:		; Salta por la tabla de 0x32F4 segun el subestado
	ld a,(0c801h)		;32ee   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;32f1   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS tabla_estado_6: 5 subestados de estado_6
;   0x32f4..0x32fe  (10 bytes)
DATA_tabla_estado_6:
	defw 032feh,0330dh,03321h,03331h,03344h	; 32f4

; ======================================================================
; CODIGO 0x32fe..0x33c4  (198 bytes)
; ======================================================================


sub6_0:		; Prepara (0x3B7E) y el texto de 0x5858
	call prepara_escena_b		;32fe
	ld hl,05858h		;3301   ; HL = los 11 bytes de la ventana y el texto (lee_ventana)
	call 00edch		;3304   ; -> nucleo lee_ventana
	call 00f04h		;3307   ; -> nucleo texto_empieza
	jp 00c66h		;330a   ; -> nucleo subestado_siguiente
sub6_1:		; Anima (0x3BB3) hasta que acaben el texto y 0xC952
	call anima_partes		;330d
	ld a,(0c952h)		;3310
	ld b,a			;3313
	ld a,(0ca10h)		;3314   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or b			;3317
	ret nz			;3318
	ld a,001h		;3319
	ld (0c807h),a		;331b   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;331e   ; -> nucleo subestado_siguiente
sub6_2:		; Anima un cuadro mas
	call anima_partes		;3321
	ld hl,0c807h		;3324   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;3327   ; un cuadro menos de espera
	ret nz			;3328   ; aun no
	ld a,001h		;3329
	ld (0c807h),a		;332b   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;332e   ; -> nucleo subestado_siguiente
sub6_3:		; Anima, y al acabar 0x3CC6 y 20 cuadros
	call anima_partes		;3331
	ld hl,0c807h		;3334   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;3337   ; un cuadro menos de espera
	ret nz			;3338   ; aun no
	call L_3CC6		;3339
	ld a,014h		;333c
	ld (0c807h),a		;333e   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;3341   ; -> nucleo subestado_siguiente
sub6_4:		; Espera y al estado siguiente
	ld hl,0c807h		;3344   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;3347   ; un cuadro menos de espera
	ret nz			;3348   ; aun no
	jp 00c5bh		;3349   ; -> nucleo estado_siguiente
estado_7:		; Subestados: sonido 0x3F y 0x3CDD; 0x3D00 hasta 0xC804; 0x3D88 hasta 0xC804 y 30 cuadros; espera
	ld a,(0c801h)		;334c   ; A = 0xC801 subestado (subestado del titulo)
	dec a			;334f   ; subestado 1
	jr z,L_3363		;3350
	dec a			;3352   ; 2
	jr z,L_3372		;3353
	dec a			;3355   ; 3
	jr z,L_3382		;3356
	ld a,03fh		;3358   ; el sonido 0x3F
	call 002f0h		;335a   ; -> nucleo pide_sonido
	call L_3CDD		;335d   ; la escena
	jp 00c66h		;3360   ; -> nucleo subestado_siguiente | al siguiente
L_3363:
	call parte_tiempo		;3363   ; subestado 1
	ld a,(0c804h)		;3366   ; A = 0xC804 paso_estado (contador del estado)
	and a			;3369
	ret z			;336a
	xor a			;336b
	ld (0c807h),a		;336c   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;336f   ; -> nucleo subestado_siguiente
L_3372:
	call L_3D88		;3372   ; subestado 2
	ld a,(0c804h)		;3375   ; A = 0xC804 paso_estado (contador del estado)
	and a			;3378
	ret z			;3379
	ld a,01eh		;337a
	ld (0c807h),a		;337c   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;337f   ; -> nucleo subestado_siguiente
L_3382:
	ld hl,0c807h		;3382   ; subestado 3: espera
	dec (hl)			;3385   ; un cuadro menos de espera
	ret nz			;3386   ; aun no
	jp 00c5bh		;3387   ; -> nucleo estado_siguiente
estado_8:		; La escena animada de la figura (escena_cuadro) hasta que acabe (0xC92D)
	ld a,(0c801h)		;338a   ; A = 0xC801 subestado (subestado del titulo)
	dec a			;338d
	jr z,L_339C		;338e
	ld a,001h		;3390   ; 0xC92D = 1: la escena en marcha
	ld (0c92dh),a		;3392   ; 0xC92D escena_marcha = A (0: la escena acabo)
	xor a			;3395
	ld (0c92eh),a		;3396   ; desde su estado 0
	jp 00c66h		;3399   ; -> nucleo subestado_siguiente
L_339C:
	call escena_cuadro		;339c
	ld a,(0c92dh)		;339f   ; A = 0xC92D escena_marcha (0: la escena acabo)
	or a			;33a2
	ret nz			;33a3
	jp 00c5bh		;33a4   ; -> nucleo estado_siguiente
estado_9:		; 0x3F65 y luego 0x3F72 hasta que 0xC961 sea 0
	ld a,(0c801h)		;33a7   ; A = 0xC801 subestado (subestado del titulo)
	dec a			;33aa
	jr z,L_33B3		;33ab
	call capas_prepara		;33ad
	jp 00c66h		;33b0   ; -> nucleo subestado_siguiente
L_33B3:
	call L_3F72		;33b3
	ld a,(0c961h)		;33b6
	or a			;33b9
	ret nz			;33ba
	jp 00c5bh		;33bb   ; -> nucleo estado_siguiente
estado_10:		; Salta por la tabla de 0x33C4 segun el subestado
	ld a,(0c801h)		;33be   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;33c1   ; -> nucleo salta_tabla | salta segun el subestado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS tabla_estado_10: 7 subestados de estado_10
;   0x33c4..0x33d2  (14 bytes)
DATA_tabla_estado_10:
	defw 033d2h,033e2h,033f6h,033feh,03423h,03435h,03452h	; 33c4

; ======================================================================
; CODIGO 0x33d2..0x34a2  (208 bytes)
; ======================================================================


sub10_0:		; 0xC93A y 0xC931 a 0; 0x4606 y 0x4197
	xor a			;33d2   ; 0
	ld (0c93ah),a		;33d3   ; parte 0
	ld (0c931h),a		;33d6   ; vuelta 0
	call L_4606		;33d9   ; prepara
	call figuras_empiezan		;33dc   ; las figuras
	jp 00c66h		;33df   ; -> nucleo subestado_siguiente | al subestado 1
sub10_1:		; 0x4643 hasta que 0xC984 sea 0; luego 0xC93A + 1 y 10 cuadros
	call L_4643		;33e2
	ld a,(0c984h)		;33e5
	and a			;33e8
	ret nz			;33e9
	ld hl,0c93ah		;33ea
	inc (hl)			;33ed
	ld a,00ah		;33ee
	ld (0c807h),a		;33f0   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;33f3   ; -> nucleo subestado_siguiente
sub10_2:		; Espera
	ld hl,0c807h		;33f6   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;33f9   ; un cuadro menos de espera
	ret nz			;33fa   ; aun no
	jp 00c66h		;33fb   ; -> nucleo subestado_siguiente
sub10_3:		; 0x41AC hasta que 0xC985 sea 0; 8 vueltas (0xC931) al subestado 1; luego 60 cuadros
	call L_41AC		;33fe   ; la pieza siguiente
	ld a,(0c985h)		;3401   ; acabo?
	and a			;3404
	ret nz			;3405
	ld hl,0c931h		;3406   ; una vuelta mas
	inc (hl)			;3409
	ld a,(hl)			;340a
	cp 008h		;340b   ; 8 vueltas
	jr nc,L_341B		;340d
	ld a,001h		;340f   ; otra vez al subestado 1
	ld (0c801h),a		;3411   ; 0xC801 subestado = A (subestado del titulo)
	ld (0c984h),a		;3414
	ld (0c985h),a		;3417
	ret			;341a
L_341B:
	ld a,03ch		;341b   ; 60 cuadros
	ld (0c807h),a		;341d   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;3420   ; -> nucleo subestado_siguiente
sub10_4:		; Al acabar la espera, el sonido 0xF5 y 110 cuadros
	ld hl,0c807h		;3423   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;3426   ; un cuadro menos de espera
	ret nz			;3427   ; aun no
	ld a,0f5h		;3428   ; A = el sonido que se pide (pide_sonido)
	call 002f0h		;342a   ; -> nucleo pide_sonido
	ld a,06eh		;342d
	ld (0c807h),a		;342f   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;3432   ; -> nucleo subestado_siguiente
sub10_5:		; Fundido a negro (8 cuadros por paso), 50 cuadros, sonido 1 y 40 cuadros
	ld hl,0c807h		;3435   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;3438   ; un cuadro menos de espera
	ret nz			;3439   ; aun no
	ld a,008h		;343a   ; A = cuadros por paso (fundido_salida)
	call 00d20h		;343c   ; -> nucleo fundido_salida
	call 00450h		;343f   ; -> nucleo limpia_pantalla
	ld a,032h		;3442   ; A = cuadros que se espera (espera_n)
	call 00233h		;3444   ; -> nucleo espera_n
	call 002e1h		;3447   ; -> nucleo sonido_1
	ld a,028h		;344a
	ld (0c807h),a		;344c   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;344f   ; -> nucleo subestado_siguiente
sub10_6:		; Al acabar la espera, 0xC817 = 1: fin de la presentacion
	ld hl,0c807h		;3452   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;3455   ; un cuadro menos de espera
	ret nz			;3456   ; aun no
	ld a,001h		;3457
	ld (0c817h),a		;3459   ; 0xC817 fin_presentacion = A (distinto de 0: acaba la presentacion)
	ret			;345c

; ----------------------------------------------------------------------
; =====  El prologo (tras pedir el nombre)  =====
; ----------------------------------------------------------------------
prologo_prepara:		; Lee 0x50A x14 (graficos del prologo), la fuente con las letras de la escena b, lee 0x470 x16 al banco 11 y todo a cero
	ld de,0050ah		;345d   ; desde el sector 0x50A...
	ld h,00eh		;3460   ; ...14 sectores
	call lee_y_descomprime		;3462
	call fuente_escena_b		;3465
	call 009eeh		;3468   ; -> nucleo lee_470
	xor a			;346b
	ld (0c800h),a		;346c   ; 0xC800 estado = A (estado del titulo)
	ld (0c801h),a		;346f   ; 0xC801 subestado = A (subestado del titulo)
	ld (0c817h),a		;3472   ; 0xC817 fin_presentacion = A (distinto de 0: acaba la presentacion)
	ld (0ca10h),a		;3475   ; 0xCA10 texto_estado = A (0 sin texto, 1 escribiendo, 2 orden)
	ret			;3478
prologo:		; 0xC93E = 1, prepara, 256 cuadros, y los estados del prologo (tabla 0x34A2) hasta que 0xC817 lo diga
	ld a,001h		;3479
	ld (0c93eh),a		;347b   ; 0xC93E escena = A (escena del titulo)
	call prologo_prepara		;347e
	call 009d2h		;3481   ; -> nucleo espera_256_ganchos
L_3484:
	ei			;3484
	xor a			;3485
	ld (0c805h),a		;3486   ; 0xC805 = 0
	call prologo_cuadro		;3489   ; un paso
L_348C:
	ld a,(0c805h)		;348c   ; espera a la interrupcion
	and a			;348f
	jr z,L_348C		;3490
	ld a,(0c817h)		;3492   ; acabo?
	or a			;3495
	jr z,L_3484		;3496
	ret			;3498
prologo_cuadro:		; El texto y el estado 0xC800 por la tabla de 0x34A2
	call 00f51h		;3499   ; -> nucleo texto_cuadro
	ld a,(0c800h)		;349c   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;349f   ; -> nucleo salta_tabla | salta segun el estado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_34A2: Tabla de saltos (4 destinos de codigo), tras el call de
;   0x349F
;   0x34a2..0x34aa  (8 bytes)
DATA_saltos_34A2:
	defw 034aah,034cah,034fbh,03548h	; 34a2  -> prologo_0 prologo_1 prologo_2 prologo_3

; ======================================================================
; CODIGO 0x34aa..0x35fd  (339 bytes)
; ======================================================================


prologo_0:		; 0x542D y el texto de 0x586C; luego 0x5437 hasta que 0xC92F sea 0
	ld a,(0c801h)		;34aa   ; A = 0xC801 subestado (subestado del titulo)
	dec a			;34ad
	jr z,L_34BF		;34ae
	call L_542D		;34b0
	ld hl,0586ch		;34b3   ; HL = los 11 bytes de la ventana y el texto (lee_ventana)
	call 00edch		;34b6   ; -> nucleo lee_ventana
	call 00f04h		;34b9   ; -> nucleo texto_empieza
	jp 00c66h		;34bc   ; -> nucleo subestado_siguiente
L_34BF:
	call L_5437		;34bf
	ld a,(0c92fh)		;34c2
	or a			;34c5
	ret nz			;34c6
	jp 00c5bh		;34c7   ; -> nucleo estado_siguiente
prologo_1:		; Pantalla negra, paleta y el texto de 0x5876; espera a que acabe
	ld a,(0c801h)		;34ca   ; A = 0xC801 subestado (subestado del titulo)
	dec a			;34cd   ; subestado 1
	jr z,L_34EE		;34ce
	call 0047fh		;34d0   ; -> nucleo pantalla_off | pantalla apagada
	call 00450h		;34d3   ; -> nucleo limpia_pantalla | limpia
	call 0059fh		;34d6   ; -> nucleo espera_orden | que acabe la orden
	call 00eb0h		;34d9   ; -> nucleo paleta_eb7 | paleta de 0x0EB7
	call 00ea9h		;34dc   ; -> nucleo copia_paleta_eb7 | y su copia
	call 00473h		;34df   ; -> nucleo pantalla_on | pantalla encendida
	ld hl,05876h		;34e2   ; HL = los 11 bytes de la ventana y el texto (lee_ventana)
	call 00edch		;34e5   ; -> nucleo lee_ventana | la ventana
	call 00f04h		;34e8   ; -> nucleo texto_empieza
	jp 00c66h		;34eb   ; -> nucleo subestado_siguiente | al subestado 1
L_34EE:
	ld a,(0ca10h)		;34ee   ; el texto sigue: nada
	or a			;34f1   ; el texto aun se escribe?
	ret nz			;34f2   ; si: nada este cuadro
	ld a,005h		;34f3   ; fundido a negro, 5 cuadros por paso
	call 00d20h		;34f5   ; -> nucleo fundido_salida
	jp 00c5bh		;34f8   ; -> nucleo estado_siguiente
prologo_2:		; Paleta de 0x385D, copia un dibujo de la pagina 3 (0x80, 0) a (0x20, 0x30) de la pagina 0 y el texto de 0x5880; al acabar, fundido y prepara el desplazamiento
	ld a,(0c801h)		;34fb   ; A = 0xC801 subestado (subestado del titulo)
	dec a			;34fe   ; subestado 1: esperar el texto
	jr z,L_352F		;34ff
	call 0047fh		;3501   ; -> nucleo pantalla_off | pantalla apagada
	call 00450h		;3504   ; -> nucleo limpia_pantalla | limpia
	ld hl,0385dh		;3507   ; la paleta de la escena
	push hl			;350a
	call 00520h		;350b   ; -> nucleo paleta_lista | al VDP
	pop hl			;350e
	call 00e88h		;350f   ; -> nucleo copia_paleta_lista | a la copia
	ld hl,08000h		;3512   ; de (0x80, 0x00)...
	ld de,02030h		;3515   ; ...a (0x20, 0x30)...
	ld bc,03860h		;3518   ; ...0x38 x 0x60...
	ld a,003h		;351b   ; ...de la pagina 3 a la 0
	call 006ffh		;351d   ; -> nucleo copia_hmmm
	call 00473h		;3520   ; -> nucleo pantalla_on | pantalla encendida
	ld hl,05880h		;3523   ; el texto
	call 00edch		;3526   ; -> nucleo lee_ventana | la ventana
	call 00f04h		;3529   ; -> nucleo texto_empieza
	jp 00c66h		;352c   ; -> nucleo subestado_siguiente | al subestado 1
L_352F:
	ld a,(0ca10h)		;352f   ; espera a que acabe el texto
	and a			;3532   ; el texto aun se escribe?
	ret nz			;3533   ; si: nada este cuadro
	ld a,005h		;3534   ; A = cuadros por paso (fundido_salida)
	call 00d20h		;3536   ; -> nucleo fundido_salida
	ld hl,00000h		;3539   ; la posicion del desplazamiento (0x35FD) a 0...
	ld (035fdh),hl		;353c
	ld hl,00100h		;353f   ; ...y la velocidad (0x35FF) a 0x100
	ld (035ffh),hl		;3542
	jp 00c5bh		;3545   ; -> nucleo estado_siguiente
prologo_3:		; La escena con sprites y desplazamiento: prepara (paleta 0x3882, fondos, sprites) y cada cuadro mueve, pinta y pone los sprites hasta que 0xC804 lo diga
	ld a,(0c801h)		;3548   ; A = 0xC801 subestado (subestado del titulo)
	dec a			;354b   ; subestado 1: la escena en marcha
	jr z,L_3587		;354c
	ld a,001h		;354e   ; hoja de bloques 1
	ld (0c802h),a		;3550   ; 0xC802 hoja_bloques = A (que hoja de bloques de 8 x 8 (tabla 0x0BB9))
	call 0047fh		;3553   ; -> nucleo pantalla_off | pantalla apagada
	call 00450h		;3556   ; -> nucleo limpia_pantalla | limpia
	ld hl,03882h		;3559   ; la paleta de la escena
	push hl			;355c
	call 00520h		;355d   ; -> nucleo paleta_lista | al VDP
	pop hl			;3560
	call 00e88h		;3561   ; -> nucleo copia_paleta_lista | a la copia
	call L_37FC		;3564   ; fondos
	call L_384B		;3567   ; mas fondos
	call prepara_sprites		;356a   ; los sprites
	call 00473h		;356d   ; -> nucleo pantalla_on | pantalla encendida
	call 00499h		;3570   ; -> nucleo sprites_on | con sprites
	xor a			;3573
	ld (0c804h),a		;3574   ; 0xC804 paso_estado = A (contador del estado)
	ld (0c940h),a		;3577   ; animacion parada
	inc a			;357a   ; 1
	ld (0c941h),a		;357b
	ld hl,00000h		;357e   ; la cuenta de cuadros de la escena (0xC807) a 0
	ld (0c807h),hl		;3581   ; 0xC807 cuenta_c807 = HL (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c66h		;3584   ; -> nucleo subestado_siguiente | al subestado 1
L_3587:
	call guion_escena		;3587   ; lo que toca segun el cuadro
	call L_37E6		;358a
	call avanza		;358d   ; el desplazamiento avanza
	call pinta_fondo		;3590   ; pinta el fondo
	call mueve_piezas		;3593   ; mueve las piezas
	call anima		;3596   ; anima
	call sprites_a_vram		;3599   ; los sprites a la VRAM
	ld a,(0c804h)		;359c   ; acabo?
	and a			;359f
	ret z			;35a0
	call 0048eh		;35a1   ; -> nucleo sprites_off | sin sprites
	ld a,005h		;35a4   ; fundido a negro
	call 00d20h		;35a6   ; -> nucleo fundido_salida
	ld a,001h		;35a9   ; fin de la presentacion
	ld (0c817h),a		;35ab   ; 0xC817 fin_presentacion = A (distinto de 0: acaba la presentacion)
	ret			;35ae
guion_escena:		; Segun el cuadro de la escena (0xC807): en 0x40 y 0xE8 se para, en 0xC8 va a 0x400 por cuadro, en 0xC2 empieza la animacion, en 0xF8 acaba
	ld hl,(0c807h)		;35af   ; HL = 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	inc hl			;35b2   ; un cuadro mas
	ld (0c807h),hl		;35b3   ; 0xC807 cuenta_c807 = HL (cuenta de 16 bits que baja (cuenta_c807))
	ld de,00040h		;35b6   ; cuadro 0x40
	call 00b84h		;35b9   ; -> nucleo compara_hl_de | iguales?
	jr z,velocidad_0		;35bc   ; parar
	ld de,000c2h		;35be   ; cuadro 0xC2
	call 00b84h		;35c1   ; -> nucleo compara_hl_de | iguales?
	jr z,$+61		;35c4
	ld de,000c8h		;35c6   ; cuadro 0xC8
	call 00b84h		;35c9   ; -> nucleo compara_hl_de | iguales?
	jr z,velocidad_400		;35cc   ; 0x400 por cuadro
	ld de,000e8h		;35ce   ; cuadro 0xE8
	call 00b84h		;35d1   ; -> nucleo compara_hl_de | iguales?
	jr z,velocidad_0		;35d4
	ld de,000f8h		;35d6   ; cuadro 0xF8: fin
	call 00b84h		;35d9   ; -> nucleo compara_hl_de | iguales?
	jr z,fin_escena		;35dc
	ret			;35de
fin_escena:		; 0xC804 = 1
	ld a,001h		;35df
	ld (0c804h),a		;35e1   ; 0xC804 paso_estado = A (contador del estado)
	ret			;35e4
velocidad_400:		; Velocidad del desplazamiento 0x400
	ld hl,00400h		;35e5
	jr L_35ED		;35e8
velocidad_0:		; Velocidad 0: parado
	ld hl,00000h		;35ea
L_35ED:
	ld (035ffh),hl		;35ed
	ret			;35f0
avanza:		; Posicion (0x35FD) + velocidad (0x35FF)
	ld hl,(035fdh)		;35f1
	ld de,(035ffh)		;35f4
	add hl,de			;35f8
	ld (035fdh),hl		;35f9
	ret			;35fc

; ----------------------------------------------------------------------
; DATOS desplazamiento: Dos palabras dentro del codigo: la posicion del
;   desplazamiento (0x35FD, 8.8) y su velocidad (0x35FF)
;   0x35fd..0x3601  (4 bytes)
DATA_desplazamiento:
	defw 00000h,000c0h	; 35fd

; ======================================================================
; CODIGO 0x3601..0x3640  (63 bytes)
; ======================================================================


anima_empieza:		; Animacion en marcha: paso 0 (0xC942), modo 1 (0xC940), cada cuadro (0xC941)
	xor a			;3601   ; 0
	ld (0c942h),a		;3602   ; paso 0
	inc a			;3605
	ld (0c940h),a		;3606   ; modo 1
	ld (0c941h),a		;3609   ; cada cuadro
	ret			;360c
anima:		; Cada 2 cuadros: modo 1, los 3 cuadros de 0x3640 en 0xC944; luego modo 2, que alterna 0 y 1
	ld hl,0c941h		;360d   ; la cuenta
	dec (hl)			;3610
	ret nz			;3611
	ld (hl),002h		;3612   ; otra vez 2
	ld a,(0c940h)		;3614   ; el modo
	dec a			;3617   ; modo 1: los cuadros de 0x3640
	jr z,L_3622		;3618
	ld hl,0c944h		;361a   ; modo 2: alterna...
	ld a,(hl)			;361d
	xor 001h		;361e   ; ...0 y 1
	ld (hl),a			;3620
	ret			;3621
L_3622:
	ld hl,0c942h		;3622   ; el paso
	ld a,(hl)			;3625
	inc (hl)			;3626
	cp 003h		;3627   ; 3: acabo
	jr z,L_3636		;3629
	ld hl,03640h		;362b   ; el cuadro del paso...
	call 00329h		;362e   ; -> nucleo suma_a_hl
	ld a,(hl)			;3631   ; ...a 0xC944
	ld (0c944h),a		;3632
	ret			;3635
L_3636:
	ld a,002h		;3636
	ld (0c940h),a		;3638
	xor a			;363b
	ld (0c944h),a		;363c
	ret			;363f

; ----------------------------------------------------------------------
; DATOS anima_cuadros: Los 3 cuadros de la animacion
;   0x3640..0x3643  (3 bytes)
DATA_anima_cuadros:
	defb 002h,003h,002h	; 3640

; ======================================================================
; CODIGO 0x3643..0x36a3  (96 bytes)
; ======================================================================


mueve_piezas:		; 10 piezas de la tabla 0x38B2: copia cada posicion nueva sobre la vieja (6 bytes por pieza)
	ld b,00ah		;3643
	ld hl,038b2h		;3645
L_3648:
	ld e,(hl)			;3648   ; la posicion nueva
	inc hl			;3649
	ld d,(hl)			;364a
	inc hl			;364b
	ld (hl),e			;364c   ; sobre la vieja
	inc hl			;364d
	ld (hl),d			;364e
	inc hl			;364f
	inc hl			;3650   ; la pieza siguiente
	inc hl			;3651
	djnz L_3648		;3652   ; B piezas
	ret			;3654
sprites_a_vram:		; Monta los 4 sprites en 0xD600 y copia los 128 bytes a la tabla de atributos (VRAM 0x6E00)
	call monta_sprites		;3655
L_3658:
	ld hl,0d600h		;3658   ; 0xD600...
	ld de,06e00h		;365b   ; ...a la VRAM 0x6E00 (atributos de los sprites)
	ld bc,00080h		;365e   ; BC = cuantos bytes (ram_a_vram)
	call 003e1h		;3661   ; -> nucleo ram_a_vram
	ret			;3664
monta_sprites:		; Los 4 sprites (y, x, patron) de la tabla de 0x36A3 o de 0x36AF segun la posicion y el cuadro 0xC944, con la y movida por el desplazamiento
	ld hl,035feh		;3665   ; la y de los sprites: 0xC0 - la posicion + 0x1A
	ld a,0c0h		;3668   ; 0xC0 - la posicion...
	sub (hl)			;366a
	add a,01ah		;366b   ; ...+ 0x1A
	ld (0c943h),a		;366d   ; 0xC943: la y de los sprites
	ld hl,036a3h		;3670   ; fuera de la zona: la tabla de 0x36A3
	cp 040h		;3673   ; por encima de 0x40...
	jr c,L_3689		;3675
	cp 0b8h		;3677   ; ...o por debajo de 0xB8: escondidos
	jr nc,L_3689		;3679
	ld a,(0c944h)		;367b   ; dentro: segun el cuadro de la animacion (12 bytes por cuadro)
	ld hl,036afh		;367e
	add a,a			;3681   ; cuadro * 12
	add a,a			;3682
	ld c,a			;3683
	add a,a			;3684
	add a,c			;3685   ; A = lo que se suma a HL (suma_a_hl)
	call 00329h		;3686   ; -> nucleo suma_a_hl
L_3689:
	ld de,0d600h		;3689   ; 4 sprites a 0xD600
	ld b,004h		;368c
L_368E:
	ld a,(hl)			;368e   ; la x
	ld (de),a			;368f   ; al sprite
	inc de			;3690
	inc hl			;3691
	ld a,(0c943h)		;3692   ; la y de los sprites
	add a,(hl)			;3695   ; la y, desplazada
	ld (de),a			;3696   ; al sprite
	inc de			;3697
	inc hl			;3698
	ld a,(hl)			;3699   ; el patron
	ld (de),a			;369a   ; al sprite
	inc de			;369b
	inc hl			;369c
	xor a			;369d   ; el color (atributo) a 0
	ld (de),a			;369e   ; al sprite
	inc de			;369f
	djnz L_368E		;36a0   ; 4 sprites
	ret			;36a2

; ----------------------------------------------------------------------
; DATOS sprites_escena: Los 4 sprites (y, x, patron) de la escena: 12 bytes
;   con todos escondidos (y = 0xE0) y 12 por cada cuadro de la animacion
;   0x36a3..0x36df  (60 bytes)
DATA_sprites_escena:
	defb 0e0h,000h,000h,0e0h,000h,000h,0e0h,000h,000h,0e0h,000h,000h,048h,000h,000h,048h	; 36a3  ............H..H
	defb 000h,004h,0e0h,000h,000h,0e0h,000h,000h,048h,002h,008h,048h,002h,00ch,0e0h,000h	; 36b3  ........H..H....
	defb 000h,0e0h,000h,000h,048h,00bh,010h,048h,00bh,014h,0e0h,000h,000h,0e0h,000h,000h	; 36c3  ....H..H........
	defb 048h,008h,018h,048h,008h,01ch,048h,018h,020h,048h,018h,024h	; 36d3  H..H..H. H.$

; ======================================================================
; CODIGO 0x36df..0x3729  (74 bytes)
; ======================================================================


prepara_sprites:		; Los patrones de 0x38EC (0x140 bytes) a la VRAM 0x7800, los colores de los sprites (0x6C00, lineas de 0x01 y 0x42) y todos los sprites escondidos (y = 0xE0)
	xor a			;36df
	ld (0faf6h),a		;36e0   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	ld hl,038ech		;36e3   ; los patrones...
	ld de,07800h		;36e6   ; ...a 0x7800
	ld bc,00140h		;36e9   ; BC = cuantos bytes (ram_a_vram)
	call 003e1h		;36ec   ; -> nucleo ram_a_vram
	ld hl,06c00h		;36ef   ; colores del sprite 0: 0x01
	ld bc,00010h		;36f2   ; BC = cuantos (vram_relleno)
	ld a,001h		;36f5   ; A = el byte (vram_relleno)
	call 00c33h		;36f7   ; -> nucleo vram_relleno
	ld hl,06c10h		;36fa   ; del 1: 0x42
	ld bc,00010h		;36fd   ; BC = cuantos (vram_relleno)
	ld a,042h		;3700   ; A = el byte (vram_relleno)
	call 00c33h		;3702   ; -> nucleo vram_relleno
	ld hl,06c20h		;3705   ; HL = desde (vram_relleno)
	ld bc,00010h		;3708   ; BC = cuantos (vram_relleno)
	ld a,001h		;370b   ; A = el byte (vram_relleno)
	call 00c33h		;370d   ; -> nucleo vram_relleno
	ld hl,06c30h		;3710   ; HL = desde (vram_relleno)
	ld bc,00010h		;3713   ; BC = cuantos (vram_relleno)
	ld a,042h		;3716   ; A = el byte (vram_relleno)
	call 00c33h		;3718   ; -> nucleo vram_relleno
	ld hl,0d600h		;371b   ; los 32 sprites con y = 0xE0: escondidos
	ld b,080h		;371e
	ld a,0e0h		;3720
L_3722:
	ld (hl),a			;3722
	inc hl			;3723
	djnz L_3722		;3724
	jp L_3658		;3726

; ----------------------------------------------------------------------
; DATOS byte_3729: Un byte suelto entre dos rutinas (0x00)
;   0x3729..0x372a  (1 bytes)
DATA_byte_3729:
	defb 0c9h	; 3729

; ======================================================================
; CODIGO 0x372a..0x3837  (269 bytes)
; ======================================================================


pinta_fondo:		; Monta el fondo de la escena con piezas (0x377E) desde las tablas 0x38B3, 0x38DD y 0x38C5, y lo copia con LMMM/HMMM segun la posicion
	ld a,001h		;372a   ; las piezas, en la pagina 1...
	ld (0d700h),a		;372c   ; 0xD700 bufer_sector = A (el sector leido para comprobar el disco (sector 0, "NO.n" en +0x1A))
	ld hl,04020h		;372f   ; ...desde (0x20, 0x40)
	ld (0d701h),hl		;3732
	ld bc,00300h		;3735   ; BC = tamano (pon_piezas)
	ld hl,038b3h		;3738   ; HL = la lista de piezas (pon_piezas)
	call pon_piezas		;373b   ; una tira de piezas
	ld bc,00338h		;373e   ; BC = tamano (pon_piezas)
	ld hl,038ddh		;3741   ; HL = la lista de piezas (pon_piezas)
	call pon_piezas		;3744   ; otra
	ld a,005h		;3747   ; en la pagina 5 (0x05: de la 1 a la 1)
	ld (0d700h),a		;3749   ; 0xD700 bufer_sector = A (el sector leido para comprobar el disco (sector 0, "NO.n" en +0x1A))
	ld hl,05038h		;374c   ; desde (0x38, 0x50)
	ld (0d701h),hl		;374f
	ld bc,00418h		;3752   ; BC = tamano (pon_piezas)
	ld hl,038c5h		;3755   ; HL = la lista de piezas (pon_piezas)
	call pon_piezas		;3758   ; otra tira
	ld hl,035feh		;375b   ; la posicion del desplazamiento...
	ld a,0c0h		;375e
	sub (hl)			;3760   ; ...da la y
	ld d,a			;3761
	ld e,050h		;3762   ; DE = a (x, y) (copia_lmmm)
	ld hl,0c000h		;3764   ; HL = desde (x, y) (copia_lmmm)
	ld bc,04020h		;3767   ; BC = ancho x alto (copia_lmmm)
	ld a,0d8h		;376a   ; A = paginas y operacion logica (copia_lmmm)
	call 00743h		;376c   ; -> nucleo copia_lmmm
	ld hl,05050h		;376f   ; HL = desde (x, y) (copia_hmmm)
	ld de,04038h		;3772   ; DE = a (x, y) (copia_hmmm)
	ld bc,08020h		;3775   ; BC = ancho x alto (copia_hmmm)
	ld a,001h		;3778   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;377a   ; -> nucleo copia_hmmm
	ret			;377d
pon_piezas:		; Pone las piezas de la lista HL (pares de coordenadas) en la pagina 0xD700, B por C
	push bc			;377e   ; el tamano se guarda
	ld a,(hl)			;377f   ; la x de una pieza (par)...
	and 0feh		;3780   ; sin el bit 0
	ld b,a			;3782   ; B = la primera
	inc hl			;3783   ; ...y la de la siguiente
	inc hl			;3784   ; la de la siguiente pieza
	ld a,(hl)			;3785
	and 0feh		;3786   ; sin el bit 0
	cp b			;3788   ; distintas: hay que copiar
	push hl			;3789   ; se guarda
	ld a,b			;378a   ; A = la primera
	call nz,L_379B		;378b   ; copia
	pop hl			;378e   ; de vuelta
	pop bc			;378f
	ld a,c			;3790   ; 8 lineas mas abajo
	add a,008h		;3791   ; 8 lineas mas abajo
	ld c,a			;3793
	inc hl			;3794   ; la pieza siguiente (4 bytes)
	inc hl			;3795
	inc hl			;3796
	inc hl			;3797
	djnz pon_piezas		;3798   ; B piezas
	ret			;379a
L_379B:
	cp 082h		;379b   ; 0x82 o mas: da la vuelta
	jr nc,copia_ciclica		;379d
	ld h,a			;379f   ; H = x de la fuente
	ld l,c			;37a0   ; HL = desde (x, y) (copia_hmmm)
	ld a,(0d701h)		;37a1
	add a,c			;37a4   ; + la x de la ventana
	ld e,a			;37a5
	ld a,(0d702h)		;37a6   ; la y
	ld d,a			;37a9   ; DE = a (x, y) (copia_hmmm)
	ld bc,08008h		;37aa   ; BC = ancho x alto (copia_hmmm)
	ld a,(0d700h)		;37ad   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;37b0   ; -> nucleo copia_hmmm | copia
	ret			;37b3
copia_ciclica:		; Copia una tira de 8 lineas que da la vuelta en x (dos HMMM: hasta el borde y el resto desde 0)
	ld h,a			;37b4   ; H = x de la fuente
	ld l,c			;37b5   ; L = y de la fuente
	ld c,a			;37b6   ; C = x
	ld a,(0d701h)		;37b7   ; la x del destino + la posicion
	add a,l			;37ba   ; + la x de la ventana
	ld e,a			;37bb
	ld a,(0d702h)		;37bc   ; la y del destino
	ld d,a			;37bf   ; D = la y de destino
	ld a,c			;37c0   ; lo que cabe hasta el borde
	neg		;37c1   ; lo que queda hasta el borde
	ld b,a			;37c3
	ld c,008h		;37c4   ; BC = ancho x alto (copia_hmmm)
	ld a,001h		;37c6   ; paginas
	push hl			;37c8   ; se guardan
	push de			;37c9
	push bc			;37ca
	ld a,(0d700h)		;37cb   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;37ce   ; -> nucleo copia_hmmm | la parte de la derecha
	pop bc			;37d1
	pop de			;37d2
	pop hl			;37d3
	ld h,000h		;37d4   ; HL = desde (x, y) (copia_hmmm)
	ld a,(0d702h)		;37d6   ; lo que queda...
	add a,b			;37d9   ; + lo copiado
	ld d,a			;37da   ; DE = a (x, y) (copia_hmmm)
	ld a,080h		;37db   ; ...desde x = 0
	sub b			;37dd   ; 128 - lo copiado
	ld b,a			;37de   ; BC = ancho x alto (copia_hmmm)
	ld a,(0d700h)		;37df   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;37e2   ; -> nucleo copia_hmmm | la parte de la izquierda
	ret			;37e5
L_37E6:
	ld hl,038b0h		;37e6
	ld b,00ah		;37e9
suma_velocidades:		; B piezas de 6 bytes: a la posicion (palabra +2) le suma la velocidad (palabra +0)
	ld e,(hl)			;37eb   ; la velocidad
	inc hl			;37ec
	ld d,(hl)			;37ed
	inc hl			;37ee
	ld a,(hl)			;37ef   ; + la posicion baja
	add a,e			;37f0
	ld (hl),a			;37f1
	inc hl			;37f2
	ld a,(hl)			;37f3   ; + la alta con el acarreo
	adc a,d			;37f4
	ld (hl),a			;37f5
	inc hl			;37f6   ; la pieza siguiente
	inc hl			;37f7
	inc hl			;37f8
	djnz suma_velocidades		;37f9   ; B piezas
	ret			;37fb
L_37FC:
	ld bc,00a00h		;37fc
	ld hl,03837h		;37ff
tiras:		; B tiras de bloques (pon_tira), una por fila
	push hl			;3802   ; se guardan
	push bc			;3803
	call pon_tira		;3804   ; una tira
	pop bc			;3807
	pop hl			;3808
	inc hl			;3809   ; la siguiente lista
	inc hl			;380a
	inc c			;380b   ; la fila siguiente
	djnz tiras		;380c   ; B tiras
	ret			;380e
pon_tira:		; Pone una tira de bloques: B bloques de la lista HL en la fila C (a 0xC000 + 0x20 + C * 8)
	ld b,(hl)			;380f   ; cuantos
	inc l			;3810
	ld a,(hl)			;3811   ; el primero, al B alterno
	exx			;3812
	ld b,a			;3813
	exx			;3814
	ld a,c			;3815   ; la fila * 8...
	add a,a			;3816
	add a,a			;3817
	add a,a			;3818
	ld e,a			;3819
	add a,020h		;381a   ; ...+ 0x20
	ld l,a			;381c
	ld h,0c0h		;381d   ; en 0xC000
	ld d,000h		;381f
	ld c,008h		;3821   ; 8 lineas
	exx			;3823
tira_bloques:		; B bloques (HMMM con paginas 7) uno al lado de otro
	exx			;3824
	push bc			;3825   ; se guardan
	push hl			;3826   ; HL, DE
	push de			;3827
	ld a,007h		;3828   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;382a   ; -> nucleo copia_hmmm | el bloque
	pop de			;382d   ; de vuelta
	pop hl			;382e
	pop bc			;382f
	ld a,d			;3830   ; x + ancho
	add a,b			;3831   ; + el ancho
	ld d,a			;3832
	exx			;3833   ; los normales
	djnz tira_bloques		;3834   ; B bloques
	ret			;3836

; ----------------------------------------------------------------------
; DATOS tiras_fondo: Tablas de la tira de bloques (pon_tira): 0x3837 desde
;   0x37FF y 0x3840 desde 0x3D41
;   0x3837..0x384b  (20 bytes)
DATA_tiras_fondo:
	defb 010h,010h,010h,010h,008h,020h,020h,008h,008h,020h,020h,008h,008h,020h,008h,020h	; 3837  .....  ..  .. .
	defb 040h,004h,008h,020h	; 3847

; ======================================================================
; CODIGO 0x384b..0x385d  (18 bytes)
; ======================================================================


L_384B:
	ld hl,038b4h		;384b
	ld b,00ah		;384e
piezas_quietas:		; B piezas de 6 bytes: velocidad 0x8080 (parada)
	ld (hl),080h		;3850   ; 0x80
	inc hl			;3852
	ld (hl),080h		;3853   ; 0x80
	inc hl			;3855
	inc hl			;3856   ; la siguiente
	inc hl			;3857
	inc hl			;3858
	inc hl			;3859
	djnz piezas_quietas		;385a   ; B piezas
	ret			;385c

; ----------------------------------------------------------------------
; DATOS escena_prologo: Datos de las escenas del prologo: paleta de 0x385D
;   (lista), paleta de 0x3882, piezas de 0x38B2-0x38EC (6 bytes: velocidad y
;   posicion), y los patrones de sprites de 0x38EC (0x140 bytes)
;   0x385d..0x3a2c  (463 bytes)
DATA_escena_prologo:
	defb 001h,077h,007h,003h,027h,005h,004h,006h,002h,005h,023h,004h,008h,030h,002h,009h	; 385d  .w..'.....#..0..
	defb 052h,004h,00ah,021h,001h,00bh,075h,006h,00ch,063h,004h,00dh,041h,003h,00eh,031h	; 386d  R..!..u..c..A..1
	defb 002h,00fh,000h,000h,0ffh,001h,077h,007h,002h,006h,004h,003h,005h,000h,004h,006h	; 387d  ......w.........
	defb 002h,005h,001h,000h,006h,074h,006h,007h,070h,005h,008h,065h,005h,009h,043h,003h	; 388d  .....t..p..e..C.
	defb 00ah,032h,002h,00bh,020h,000h,00ch,030h,000h,00dh,040h,001h,00eh,060h,002h,00fh	; 389d  .2.. ..0..@..`..
	defb 000h,000h,0ffh,000h,0ffh,000h,000h,000h,000h,080h,0feh,000h,000h,000h,000h,000h	; 38ad  ................
	defb 000h,000h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,000h,0fdh,000h,000h,000h	; 38bd  ................
	defb 000h,000h,0fch,000h,000h,000h,000h,000h,0fah,000h,000h,000h,000h,000h,000h,000h	; 38cd  ................
	defb 000h,000h,000h,000h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 38dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 38ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,002h,006h,016h,08ch,07ah,014h,000h,000h,000h	; 38fd  ...........z....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 390d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,002h,006h,08eh,0fch,0feh,034h,000h,000h,000h	; 391d  ............4...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,003h,000h,000h,000h,000h	; 392d  ................
	defb 000h,000h,000h,000h,002h,004h,000h,00eh,016h,075h,06eh,09ch,0f4h,000h,000h,000h	; 393d  .........un.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,003h,003h,000h,001h,000h,000h	; 394d  ................
	defb 000h,000h,000h,000h,002h,004h,004h,00eh,00eh,00fh,09eh,0fch,0f4h,000h,000h,000h	; 395d  ................
	defb 000h,000h,000h,000h,001h,007h,006h,00dh,01bh,017h,057h,059h,00eh,047h,001h,000h	; 396d  ..........WY.G..
	defb 000h,000h,000h,000h,0c0h,0f0h,038h,0ceh,0e7h,0f7h,0e7h,0ceh,019h,0f4h,0a5h,000h	; 397d  ......8.........
	defb 000h,000h,000h,000h,001h,007h,007h,00eh,01ch,018h,058h,05eh,00fh,047h,001h,000h	; 398d  ..........X^.G..
	defb 000h,000h,000h,000h,0c2h,0f0h,0f8h,03eh,01fh,00fh,01fh,03eh,0fdh,0f4h,0a5h,000h	; 399d  .......>...>....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 39ad  ................
	defb 000h,000h,000h,000h,001h,000h,001h,003h,003h,003h,039h,033h,00ch,007h,00bh,000h	; 39bd  ..........93....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 39cd  ................
	defb 000h,000h,000h,000h,001h,001h,000h,000h,004h,01ch,03eh,03ch,00fh,007h,00bh,000h	; 39dd  ..........><....
	defb 000h,000h,078h,07eh,087h,031h,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,002h,0ffh,000h	; 39ed  ..x~.1..........
	defb 000h,000h,000h,000h,000h,0c0h,0e0h,07ch,087h,0f9h,0c3h,0beh,078h,0c0h,000h,000h	; 39fd  .......|....x...
	defb 000h,000h,078h,07eh,0ffh,0cfh,001h,000h,000h,000h,000h,000h,002h,0ffh,0ffh,000h	; 3a0d  ..x~............
	defb 000h,000h,000h,000h,000h,0c0h,060h,0fch,07fh,007h,03fh,07eh,0f8h,0c0h,000h	; 3a1d  ......`...?~...

; ======================================================================
; CODIGO 0x3a2c..0x3b52  (294 bytes)
; ======================================================================


carga_escenas:		; Lee los graficos de la presentacion: 0x4E0 x23 y 0x4F8 x16 descomprimidos a la VRAM, 0x4D0 x15, 0x4B6 x25 a los bancos 14-15 y 0x51A x28 a los 12-13
	call paleta_vram		;3a2c   ; la paleta de 0x621F a la VRAM 0x7800
	ld de,004e0h		;3a2f   ; 23 sectores desde 0x4E0...
	ld h,017h		;3a32   ; H = cuantos sectores (lee_y_descomprime)
	call lee_y_descomprime		;3a34   ; ...al banco y descomprimidos a la VRAM
	ld de,004f8h		;3a37   ; 16 desde 0x4F8
	ld h,010h		;3a3a   ; H = cuantos sectores (lee_8000)
	call lee_8000		;3a3c
	ld a,080h		;3a3f   ; 0x80 en 0x8002: la cabecera dice "tipo 0x80"
	ld (08002h),a		;3a41
	ld hl,08000h		;3a44   ; HL = los graficos comprimidos (descomprime_vram)
	call 00a30h		;3a47   ; -> nucleo descomprime_vram | descomprime
	ld de,004d0h		;3a4a   ; 15 desde 0x4D0
	ld h,00fh		;3a4d   ; H = cuantos sectores (lee_8000)
	call lee_8000		;3a4f
	call 00804h		;3a52   ; -> nucleo cartucho_en_2 | el cartucho en la pagina 2
	ld a,00eh		;3a55   ; A = el banco del cartucho (banco_8000)
	call 00894h		;3a57   ; -> nucleo banco_8000
	ld a,00fh		;3a5a   ; A = el banco del cartucho (banco_a000)
	call 008a2h		;3a5c   ; -> nucleo banco_a000
	call 008c0h		;3a5f   ; -> nucleo modo_3f | modo 0x3F
	ld de,004b6h		;3a62   ; 25 desde 0x4B6 (a los bancos 14-15)
	ld h,019h		;3a65   ; H = cuantos sectores (lee_8000)
	call lee_8000		;3a67
	ld a,00ch		;3a6a   ; A = el banco del cartucho (banco_8000)
	call 00894h		;3a6c   ; -> nucleo banco_8000
	ld a,00dh		;3a6f   ; A = el banco del cartucho (banco_a000)
	call 008a2h		;3a71   ; -> nucleo banco_a000
	call 008c0h		;3a74   ; -> nucleo modo_3f
	ld de,0051ah		;3a77   ; 28 desde 0x51A (a los bancos 12-13)
	ld h,01ch		;3a7a   ; H = cuantos sectores (lee_8000)
	call lee_8000		;3a7c
	call 00810h		;3a7f   ; -> nucleo ram_en_1_y_2 | la RAM otra vez
	ret			;3a82
lee_y_descomprime:		; Lee H sectores desde DE en 0x8000 y los descomprime a la VRAM
	call lee_8000		;3a83
	ld hl,08000h		;3a86   ; HL = los graficos comprimidos (descomprime_vram)
	jp 00a30h		;3a89   ; -> nucleo descomprime_vram
lee_8000:		; Lee H sectores desde DE en 0x8000 con la interrupcion parada (0x38 = ret)
	push hl			;3a8c   ; se guardan
	push de			;3a8d
	ld a,0c9h		;3a8e   ; 0x38 = ret
	ld (00038h),a		;3a90   ; ...mientras se usa el disco
	ld de,08000h		;3a93   ; DTA = 0x8000
	ld c,01ah		;3a96   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;3a98   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	pop de			;3a9b   ; de vuelta
	pop hl			;3a9c
	ld l,000h		;3a9d   ; L = 0: la unidad
	ld c,02fh		;3a9f   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;3aa1   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	call 009d2h		;3aa4   ; -> nucleo espera_256_ganchos | 256 cuadros de H.TIMI
	ld a,0c3h		;3aa7   ; 0x38 = jp otra vez
	ld (00038h),a		;3aa9
	ret			;3aac
paleta_vram:		; 0xFAF6 = 0 y 0x120 bytes de 0x621F a la VRAM 0x7800
	xor a			;3aad
	ld (0faf6h),a		;3aae   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	ld hl,0621fh		;3ab1   ; HL = desde (RAM) (ram_a_vram)
	ld de,07800h		;3ab4   ; DE = a (VRAM) (ram_a_vram)
	ld bc,00120h		;3ab7   ; BC = cuantos bytes (ram_a_vram)
	call 003e1h		;3aba   ; -> nucleo ram_a_vram
	ret			;3abd
prepara_fondo_t:		; En la parte 2 (0xC93E) el fondo de la escena extra (0x6428); paletas a negro y copia el fondo (0x20, 0x40) de 0x80 x 0x50 desde la pagina 1 o 3
	ld a,(0c93eh)		;3abe   ; A = 0xC93E escena (escena del titulo)
	cp 002h		;3ac1   ; parte 2?
	call z,L_6428		;3ac3
	call 00c1ch		;3ac6   ; -> nucleo paleta_negra | paleta negra
	call 00e57h		;3ac9   ; -> nucleo copia_paleta_negra | y su copia
	ld hl,08000h		;3acc   ; desde (0, 0x80)...
	ld de,04020h		;3acf   ; ...a (0x20, 0x40)...
	ld bc,08050h		;3ad2   ; ...0x80 x 0x50
	ld a,(0c93eh)		;3ad5   ; A = 0xC93E escena (escena del titulo)
	cp 002h		;3ad8   ; parte 2: de la pagina 1; si no, de la 3
	ld a,001h		;3ada
	jr z,L_3AE0		;3adc
	ld a,003h		;3ade
L_3AE0:
	call 006ffh		;3ae0   ; -> nucleo copia_hmmm
	ld hl,03b52h		;3ae3   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;3ae6   ; -> nucleo copia_paleta_lista
	ld a,006h		;3ae9   ; A = cuadros por paso (fundido_entrada)
	call 00d4fh		;3aeb   ; -> nucleo fundido_entrada
	xor a			;3aee
	ld (0c91eh),a		;3aef
	ret			;3af2
anima_texto:		; Segun 0xC91E (1-2) una animacion mientras se escribe; si no, 0x3B25
	ld a,(0c91eh)		;3af3   ; el paso
	dec a			;3af6   ; 1
	jr z,L_3B04		;3af7
	dec a			;3af9   ; 2
	jr z,L_3B13		;3afa
	call L_3B25		;3afc   ; el resto
L_3AFF:
	ld hl,0c91eh		;3aff
	inc (hl)			;3b02
	ret			;3b03
L_3B04:
	ld hl,03b77h		;3b04   ; HL = la paleta (fundido_desde_negro)
	call 00bdeh		;3b07   ; -> nucleo fundido_desde_negro
	call cuenta_92b		;3b0a
	ret nz			;3b0d
	call L_3B25		;3b0e
	jr L_3AFF		;3b11
L_3B13:
	ld hl,03b77h		;3b13   ; HL = la paleta (fundido_a_negro)
	call 00bcah		;3b16   ; -> nucleo fundido_a_negro
	call cuenta_92b		;3b19
	ret nz			;3b1c
	call L_3B25		;3b1d
	ld hl,0c91eh		;3b20
	dec (hl)			;3b23
	ret			;3b24
L_3B25:
	call 00bc3h		;3b25   ; -> nucleo fundido_empieza
	ld hl,00058h		;3b28
	ld (0c92bh),hl		;3b2b
	ret			;3b2e
cuenta_92b:		; Baja la palabra 0xC92B; Z al llegar a cero
	ld hl,(0c92bh)		;3b2f   ; la cuenta
	dec hl			;3b32   ; uno menos
	ld (0c92bh),hl		;3b33
	ld a,l			;3b36   ; cero?
	or h			;3b37
	ret			;3b38
L_3B39:
	ld hl,03b52h		;3b39   ; HL = la lista de colores (paleta_lista)
	push hl			;3b3c
	call 00520h		;3b3d   ; -> nucleo paleta_lista
	pop hl			;3b40
	call 00e88h		;3b41   ; -> nucleo copia_paleta_lista
	ld a,001h		;3b44   ; A = el color (copia_paleta_color)
	ld de,07707h		;3b46
	call 00e65h		;3b49   ; -> nucleo copia_paleta_color
	ld a,006h		;3b4c   ; A = cuadros por paso (fundido_salida)
	call 00d20h		;3b4e   ; -> nucleo fundido_salida
	ret			;3b51

; ----------------------------------------------------------------------
; DATOS paletas_texto: Paletas de la escena del texto: 0x3B52 (lista para la
;   animacion) y 0x3B77
;   0x3b52..0x3b7e  (44 bytes)
DATA_paletas_texto:
	defb 001h,077h,007h,002h,000h,000h,003h,010h,000h,004h,021h,000h,005h,031h,000h,006h	; 3b52  .w........!..1..
	defb 042h,000h,007h,000h,000h,008h,010h,000h,009h,077h,007h,00ah,007h,007h,00bh,070h	; 3b62  B........w.....p
	defb 007h,00fh,000h,000h,0ffh,007h,060h,000h,008h,070h,000h,0ffh	; 3b72  ......`..p..

; ======================================================================
; CODIGO 0x3b7e..0x3d70  (498 bytes)
; ======================================================================


prepara_escena_b:		; Copia el fondo (0x40, 0x20) de la pagina 0 a la 1 y pone en marcha las cuatro partes de la escena (0xC953-0xC959)
	ld hl,04020h		;3b7e   ; HL = desde (x, y) (copia_hmmm)
	ld de,00000h		;3b81   ; DE = a (x, y) (copia_hmmm)
	ld bc,08050h		;3b84   ; BC = ancho x alto (copia_hmmm)
	ld a,004h		;3b87   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;3b89   ; -> nucleo copia_hmmm
	xor a			;3b8c   ; las cuatro partes a 0:
	ld (0c953h),a		;3b8d   ; parte 0: cuentas a 0
	ld (0c955h),a		;3b90
	ld (0c957h),a		;3b93
	ld (0c959h),a		;3b96
	ld a,002h		;3b99   ; la parte 1: paso 2
	ld (0c954h),a		;3b9b   ; 0xC954 = 2
	ld a,003h		;3b9e   ; la 2: paso 3
	ld (0c956h),a		;3ba0   ; 0xC956 = 3
	ld a,001h		;3ba3   ; la 3: paso 1
	ld (0c958h),a		;3ba5   ; 0xC958 = 1
	ld a,001h		;3ba8   ; 0xC952 = 1: en marcha
	ld (0c952h),a		;3baa
	ld a,080h		;3bad   ; 0xC951 = 0x80
	ld (0c951h),a		;3baf
	ret			;3bb2
anima_partes:		; Las cinco partes de la escena (0x3BD6-0x3C16); cuando 0xC951 baja de 9, 0xC952 = 0 (acabo)
	xor a			;3bb3   ; 0xC950 = 0
	ld (0c950h),a		;3bb4
	call parte_1_anima		;3bb7   ; parte 1
	call parte_2_anima		;3bba   ; parte 2
	call parte_3_anima		;3bbd   ; parte 3
	call parte_4_anima		;3bc0   ; parte 4
	call parte_5_anima		;3bc3   ; parte 5
	ld a,(0c952h)		;3bc6   ; en marcha?
	or a			;3bc9
	ret z			;3bca
	ld a,(0c951h)		;3bcb   ; la cuenta
	cp 009h		;3bce
	ret nc			;3bd0
	xor a			;3bd1   ; acabo
	ld (0c952h),a		;3bd2
	ret			;3bd5
parte_1_anima:		; Si la escena esta en marcha, cada 3 cuadros 0xC951 baja uno
	ld a,(0c952h)		;3bd6   ; en marcha?
	or a			;3bd9
	ret z			;3bda
	ld hl,0c953h		;3bdb   ; 0xC953: cuenta de cuadros
	inc (hl)			;3bde
	ld a,(hl)			;3bdf
	cp 003h		;3be0   ; 3
	ret c			;3be2
	ld (hl),000h		;3be3   ; otra vez 0
	ld hl,0c951h		;3be5   ; la cuenta grande
	dec (hl)			;3be8
L_3BE9:
	ld a,001h		;3be9
	ld (0c950h),a		;3beb
	ret			;3bee
parte_2_anima:		; Cada 2 cuadros el paso siguiente de la parte 2
	ld hl,0c954h		;3bef   ; la cuenta
	dec (hl)			;3bf2
	ret nz			;3bf3
	ld (hl),002h		;3bf4   ; otra vez 2
	ld hl,0c955h		;3bf6   ; el paso
	inc (hl)			;3bf9
	jr L_3BE9		;3bfa
parte_3_anima:		; Cada 3 cuadros el paso siguiente de la parte 3
	ld hl,0c956h		;3bfc   ; la cuenta
	dec (hl)			;3bff
	ret nz			;3c00
	ld (hl),003h		;3c01   ; otra vez 3
	ld hl,0c957h		;3c03   ; el paso
	inc (hl)			;3c06
	jr L_3BE9		;3c07
parte_4_anima:		; Cada cuadro el paso siguiente de la parte 4
	ld hl,0c958h		;3c09   ; la cuenta
	dec (hl)			;3c0c
	ret nz			;3c0d
	ld (hl),001h		;3c0e   ; otra vez 1
	ld hl,0c959h		;3c10   ; el paso
	inc (hl)			;3c13
	jr L_3BE9		;3c14
parte_5_anima:		; Las seis piezas de la parte 5
	call L_3C38		;3c16   ; una
	call L_3C47		;3c19   ; otra
	call L_3C5B		;3c1c   ; otra
	call L_3C79		;3c1f   ; otra
	call L_3C97		;3c22   ; otra
	call L_3C29		;3c25   ; la ultima
	ret			;3c28
L_3C29:
	ld hl,00050h		;3c29   ; HL = desde (x, y) (copia_hmmm)
	ld de,04020h		;3c2c   ; DE = a (x, y) (copia_hmmm)
	ld bc,08050h		;3c2f   ; BC = ancho x alto (copia_hmmm)
	ld a,001h		;3c32   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;3c34   ; -> nucleo copia_hmmm
	ret			;3c37
L_3C38:
	ld hl,00000h		;3c38   ; HL = desde (x, y) (copia_hmmm)
	ld de,00050h		;3c3b   ; DE = a (x, y) (copia_hmmm)
	ld bc,08050h		;3c3e   ; BC = ancho x alto (copia_hmmm)
	ld a,005h		;3c41   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;3c43   ; -> nucleo copia_hmmm
	ret			;3c46
L_3C47:
	ld hl,000a0h		;3c47   ; HL = desde (x, y) (copia_lmmm)
	ld a,(0c951h)		;3c4a
	add a,018h		;3c4d
	ld d,a			;3c4f
	ld e,050h		;3c50   ; DE = a (x, y) (copia_lmmm)
	ld bc,05850h		;3c52   ; BC = ancho x alto (copia_lmmm)
	ld a,0d8h		;3c55   ; A = paginas y operacion logica (copia_lmmm)
	call 00743h		;3c57   ; -> nucleo copia_lmmm
	ret			;3c5a
L_3C5B:
	ld a,(0c955h)		;3c5b
	bit 0,a		;3c5e
	ld hl,058d0h		;3c60
	jr z,L_3C68		;3c63
	ld hl,070d0h		;3c65
L_3C68:
	ld a,(0c951h)		;3c68
	add a,018h		;3c6b
	ld d,a			;3c6d
	ld e,050h		;3c6e   ; DE = a (x, y) (copia_lmmm)
	ld bc,01828h		;3c70   ; BC = ancho x alto (copia_lmmm)
	ld a,0d8h		;3c73   ; A = paginas y operacion logica (copia_lmmm)
	call 00743h		;3c75   ; -> nucleo copia_lmmm
	ret			;3c78
L_3C79:
	ld a,(0c955h)		;3c79
	bit 0,a		;3c7c
	ld hl,088d0h		;3c7e
	jr z,L_3C86		;3c81
	ld hl,090d0h		;3c83
L_3C86:
	ld a,(0c951h)		;3c86
	add a,060h		;3c89
	ld d,a			;3c8b
	ld e,060h		;3c8c   ; DE = a (x, y) (copia_lmmm)
	ld bc,00818h		;3c8e   ; BC = ancho x alto (copia_lmmm)
	ld a,0d8h		;3c91   ; A = paginas y operacion logica (copia_lmmm)
	call 00743h		;3c93   ; -> nucleo copia_lmmm
	ret			;3c96
L_3C97:
	ld a,(0c955h)		;3c97
	bit 0,a		;3c9a
	jr nz,L_3CB2		;3c9c
	ld a,(0c951h)		;3c9e
	add a,010h		;3ca1
	ld d,a			;3ca3
	ld e,090h		;3ca4   ; DE = a (x, y) (copia_lmmm)
	ld hl,088e8h		;3ca6   ; HL = desde (x, y) (copia_lmmm)
	ld bc,01810h		;3ca9   ; BC = ancho x alto (copia_lmmm)
	ld a,0d8h		;3cac   ; A = paginas y operacion logica (copia_lmmm)
	call 00743h		;3cae   ; -> nucleo copia_lmmm
	ret			;3cb1
L_3CB2:
	ld a,(0c951h)		;3cb2
	add a,008h		;3cb5
	ld d,a			;3cb7
	ld e,098h		;3cb8   ; DE = a (x, y) (copia_lmmm)
	ld hl,088f8h		;3cba   ; HL = desde (x, y) (copia_lmmm)
	ld bc,02008h		;3cbd   ; BC = ancho x alto (copia_lmmm)
	ld a,0d8h		;3cc0   ; A = paginas y operacion logica (copia_lmmm)
	call 00743h		;3cc2   ; -> nucleo copia_lmmm
	ret			;3cc5
L_3CC6:
	ld hl,058a0h		;3cc6   ; HL = desde (x, y) (copia_lmmm)
	ld a,(0c951h)		;3cc9
	add a,020h		;3ccc
	ld d,a			;3cce
	ld e,058h		;3ccf   ; DE = a (x, y) (copia_lmmm)
	ld bc,02028h		;3cd1   ; BC = ancho x alto (copia_lmmm)
	ld a,0d8h		;3cd4   ; A = paginas y operacion logica (copia_lmmm)
	call 00743h		;3cd6   ; -> nucleo copia_lmmm
	call L_3C29		;3cd9
	ret			;3cdc
L_3CDD:
	xor a			;3cdd
	ld (0c815h),a		;3cde
	call 0047fh		;3ce1   ; -> nucleo pantalla_off
	call 00450h		;3ce4   ; -> nucleo limpia_pantalla
	ld hl,03ebfh		;3ce7   ; HL = la lista de colores (paleta_lista)
	call 00520h		;3cea   ; -> nucleo paleta_lista
	call L_3D32		;3ced
	call 00473h		;3cf0   ; -> nucleo pantalla_on
	ld a,008h		;3cf3
	ld (0c807h),a		;3cf5   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	xor a			;3cf8
	ld (0c904h),a		;3cf9
	ld (0c816h),a		;3cfc
	ret			;3cff
parte_tiempo:		; Cada 16 cuadros un paso (0xC815): en el 1 prepara (0x3D4A) y en todos pinta (0x3D32); al 2, acaba
	ld hl,0c807h		;3d00   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;3d03   ; la cuenta
	ret nz			;3d04   ; aun no
	ld (hl),010h		;3d05   ; otra vez 16
	ld hl,0c815h		;3d07   ; el paso
	inc (hl)			;3d0a
	ld a,(hl)			;3d0b
	cp 002h		;3d0c   ; 2: acaba
	jr z,L_3D18		;3d0e
	dec a			;3d10
	call z,L_3D4A		;3d11   ; el 1: prepara
	call L_3D32		;3d14   ; pinta
	ret			;3d17
L_3D18:
	ld hl,04020h		;3d18   ; HL = desde (x, y) (copia_hmmm)
	ld de,00050h		;3d1b   ; DE = a (x, y) (copia_hmmm)
	ld bc,08050h		;3d1e   ; BC = ancho x alto (copia_hmmm)
	ld a,004h		;3d21   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;3d23   ; -> nucleo copia_hmmm
	call 0048eh		;3d26   ; -> nucleo sprites_off
	xor a			;3d29
	ld (0c816h),a		;3d2a
	inc a			;3d2d
	ld (0c804h),a		;3d2e   ; 0xC804 paso_estado = A (contador del estado)
	ret			;3d31
L_3D32:
	ld a,(0c815h)		;3d32
	ld h,090h		;3d35
	and a			;3d37
	jr z,L_3D3C		;3d38
	ld h,0c8h		;3d3a
L_3D3C:
	ld l,050h		;3d3c   ; HL = desde (x, y) (copia_hmmm)
	ld de,06030h		;3d3e   ; DE = a (x, y) (copia_hmmm)
	ld bc,03840h		;3d41   ; BC = ancho x alto (copia_hmmm)
	ld a,003h		;3d44   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;3d46   ; -> nucleo copia_hmmm
	ret			;3d49
L_3D4A:
	ld hl,06c00h		;3d4a   ; HL = desde (vram_relleno)
	ld a,001h		;3d4d   ; A = el byte (vram_relleno)
	ld bc,00060h		;3d4f   ; BC = cuantos (vram_relleno)
	call 00c33h		;3d52   ; -> nucleo vram_relleno
	ld hl,03d70h		;3d55   ; HL = desde (RAM) (ram_a_vram)
	ld de,06e00h		;3d58   ; DE = a (VRAM) (ram_a_vram)
	ld bc,00018h		;3d5b   ; BC = cuantos bytes (ram_a_vram)
	call 003e1h		;3d5e   ; -> nucleo ram_a_vram
	ld hl,06e18h		;3d61   ; HL = desde (vram_relleno)
	ld bc,00068h		;3d64   ; BC = cuantos (vram_relleno)
	ld a,0e0h		;3d67   ; A = el byte (vram_relleno)
	call 00c33h		;3d69   ; -> nucleo vram_relleno
	call 00499h		;3d6c   ; -> nucleo sprites_on
	ret			;3d6f

; ----------------------------------------------------------------------
; DATOS rectangulos_d70: 6 rectangulos de 4 bytes (x, y, ancho, alto) que
;   pinta 0x3D55
;   0x3d70..0x3d88  (24 bytes)
DATA_rectangulos_d70:
	defb 040h,060h,00ch,000h	; 3d70
	defb 040h,070h,010h,000h	; 3d74
	defb 050h,060h,014h,000h	; 3d78
	defb 050h,070h,018h,000h	; 3d7c
	defb 060h,060h,01ch,000h	; 3d80
	defb 060h,070h,020h,000h	; 3d84

; ======================================================================
; CODIGO 0x3d88..0x3e23  (155 bytes)
; ======================================================================


L_3D88:
	ld hl,0c807h		;3d88   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	inc (hl)			;3d8b   ; un cuadro mas
	bit 0,(hl)		;3d8c   ; uno si y otro no
	ret z			;3d8e
	call borra_parte		;3d8f   ; borra la parte de antes
	call pon_parte		;3d92   ; pone la nueva
	call parte_siguiente		;3d95   ; la siguiente
	ret nz			;3d98
	call L_3D9D		;3d99   ; acabo
	ret			;3d9c
L_3D9D:
	ld hl,(03e23h)		;3d9d   ; HL = desde (x, y) (copia_lmmm)
	ld de,(03e27h)		;3da0   ; DE = a (x, y) (copia_lmmm)
	ld bc,(03e25h)		;3da4   ; BC = ancho x alto (copia_lmmm)
	ld a,0c8h		;3da8   ; A = paginas y operacion logica (copia_lmmm)
	call 00743h		;3daa   ; -> nucleo copia_lmmm
	ret			;3dad
entrada_parte:		; HL = 0x3E29 + A * 6: la entrada de la parte A
	ld l,a			;3dae
	ld h,000h		;3daf
	ld l,a			;3db1
	ld h,000h		;3db2
	add hl,hl			;3db4   ; * 2
	ld e,l			;3db5
	ld d,h			;3db6
	add hl,hl			;3db7   ; * 4...
	add hl,de			;3db8   ; ...+ * 2 = * 6
	ld de,03e29h		;3db9   ; la tabla
	add hl,de			;3dbc
	ret			;3dbd
borra_parte:		; La parte 0xC816 (1-22) de la escena: borra su rectangulo (LMMM con la operacion 0x40) de su tabla (0x3DAE)
	ld a,(0c816h)		;3dbe   ; la parte
	cp 017h		;3dc1   ; de 23 en adelante: nada
	ret nc			;3dc3
	dec a			;3dc4   ; la 0: nada
	ret m			;3dc5
	call entrada_parte		;3dc6   ; su entrada en la tabla
	inc hl			;3dc9   ; tamano...
	inc hl			;3dca
	ld c,(hl)			;3dcb
	inc hl			;3dcc
	ld b,(hl)			;3dcd   ; BC = ancho x alto (copia_lmmm)
	inc hl			;3dce
	ld e,(hl)			;3dcf   ; ...y sitio
	inc hl			;3dd0
	ld d,(hl)			;3dd1   ; DE = a (x, y) (copia_lmmm)
	ld hl,00000h		;3dd2   ; HL = desde (x, y) (copia_lmmm)
	ld a,040h		;3dd5   ; A = paginas y operacion logica (copia_lmmm)
	call 00743h		;3dd7   ; -> nucleo copia_lmmm
	ret			;3dda
pon_parte:		; La parte 0xC816 de la escena copiada (LMMM, operacion 0x10) desde su sitio a (0, 0)
	ld a,(0c816h)		;3ddb   ; la parte
	cp 017h		;3dde   ; de 23 en adelante: nada
	ret nc			;3de0
	call entrada_parte		;3de1   ; su entrada
	inc hl			;3de4
	inc hl			;3de5
	ld c,(hl)			;3de6   ; tamano
	inc hl			;3de7
	ld b,(hl)			;3de8   ; BC = ancho x alto (copia_lmmm)
	inc hl			;3de9
	ld e,(hl)			;3dea   ; sitio
	inc hl			;3deb
	ld d,(hl)			;3dec
	ex de,hl			;3ded   ; HL = desde
	ld de,00000h		;3dee   ; DE = a (x, y) (copia_lmmm)
	ld a,010h		;3df1   ; A = paginas y operacion logica (copia_lmmm)
	call 00743h		;3df3   ; -> nucleo copia_lmmm
	ret			;3df6
parte_siguiente:		; 0xC816 + 1: hasta la 0x17 copia los 6 bytes de 0x3E23 a su entrada; despues, otra cosa
	ld hl,0c816h		;3df7   ; la parte
	ld a,(hl)			;3dfa
	inc (hl)			;3dfb
	cp 01ah		;3dfc   ; de 26 en adelante
	jr nc,L_3E14		;3dfe
	cp 018h		;3e00   ; 24 y 25
	jr nc,L_3E11		;3e02
	call entrada_parte		;3e04   ; su entrada
	ld de,03e23h		;3e07   ; 6 bytes de 0x3E23
	ld bc,00006h		;3e0a
	ldir		;3e0d
	xor a			;3e0f
	ret			;3e10
L_3E11:
	or 0ffh		;3e11
	ret			;3e13
L_3E14:
	ld a,001h		;3e14   ; A = el color del borde (color_borde)
	call 004a4h		;3e16   ; -> nucleo color_borde
	call 00450h		;3e19   ; -> nucleo limpia_pantalla
	ld a,001h		;3e1c
	ld (0c804h),a		;3e1e   ; 0xC804 paso_estado = A (contador del estado)
	or a			;3e21
	ret			;3e22

; ----------------------------------------------------------------------
; DATOS partes_escena: La entrada vacia de 6 bytes (0x3E23) y las 22 partes de
;   la escena (entrada_parte: 6 bytes cada una desde 0x3E29: tamano y sitio),
;   mas la lista de 0x3EBF
;   0x3e23..0x3eea  (199 bytes)
DATA_partes_escena:
	defb 000h,000h,000h,000h,000h,000h,0f8h,0e0h,008h,008h,054h,064h,0f8h,0e0h,008h,008h	; 3e23  ..........Td....
	defb 055h,063h,0f8h,0e0h,008h,008h,056h,062h,0f8h,0e0h,008h,008h,057h,061h,0f8h,0e0h	; 3e33  Uc....Vb....Wa..
	defb 008h,008h,058h,060h,0f8h,0e8h,008h,008h,059h,05eh,0f8h,0e8h,008h,008h,05ah,05dh	; 3e43  ..X`....Y^....Z]
	defb 0f8h,0e8h,008h,008h,05bh,05ch,0f8h,0e8h,008h,008h,05ch,05bh,0f8h,0f0h,008h,008h	; 3e53  ....[\....\[....
	defb 05dh,059h,0f8h,0f0h,008h,008h,05eh,058h,0f8h,0f0h,008h,008h,05fh,057h,0f8h,0f0h	; 3e63  ]Y....^X...._W..
	defb 008h,008h,060h,056h,0f8h,0f8h,008h,008h,061h,054h,0f8h,0f8h,008h,008h,062h,052h	; 3e73  ..`V....aT....bR
	defb 0f8h,0f8h,008h,008h,063h,050h,0e8h,0c8h,010h,008h,05fh,04bh,0e8h,0c8h,010h,008h	; 3e83  ....cP...._K....
	defb 064h,047h,0e8h,0d0h,010h,010h,06ch,03dh,0e8h,0e0h,010h,010h,074h,032h,0e8h,0f0h	; 3e93  dG....l=....t2..
	defb 010h,010h,07bh,02bh,0e8h,0f0h,010h,010h,07eh,028h,0e8h,0b0h,018h,018h,078h,028h	; 3ea3  ..{+....~(....x(
	defb 0a0h,078h,030h,030h,068h,028h,090h,0a8h,058h,058h,04dh,028h,001h,077h,007h,003h	; 3eb3  .x00h(..XXM(.w..
	defb 027h,005h,004h,006h,002h,005h,023h,004h,006h,077h,007h,007h,077h,004h,008h,030h	; 3ec3  '.....#..w..w..0
	defb 002h,009h,052h,004h,00ah,021h,001h,00bh,075h,006h,00ch,063h,004h,00dh,041h,003h	; 3ed3  ..R..!..u..c..A.
	defb 00eh,031h,002h,00fh,000h,000h,0ffh	; 3ee3

; ======================================================================
; CODIGO 0x3eea..0x3f37  (77 bytes)
; ======================================================================


L_3EEA:
	call 00c1ch		;3eea   ; -> nucleo paleta_negra
	ld hl,00000h		;3eed   ; HL = desde (x, y) (copia_hmmm)
	ld de,04020h		;3ef0   ; DE = a (x, y) (copia_hmmm)
	ld bc,08050h		;3ef3   ; BC = ancho x alto (copia_hmmm)
	ld a,003h		;3ef6   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;3ef8   ; -> nucleo copia_hmmm
	ld hl,03f37h		;3efb   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;3efe   ; -> nucleo copia_paleta_lista
	ld a,010h		;3f01   ; A = cuadros por paso (fundido_entrada)
	call 00d4fh		;3f03   ; -> nucleo fundido_entrada
	ret			;3f06
L_3F07:
	ld hl,0000ch		;3f07
	ld (0c807h),hl		;3f0a   ; 0xC807 cuenta_c807 = HL (cuenta de 16 bits que baja (cuenta_c807))
	xor a			;3f0d
	ld (0c804h),a		;3f0e   ; 0xC804 paso_estado = A (contador del estado)
	ret			;3f11
L_3F12:
	ld hl,0c807h		;3f12   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;3f15   ; un cuadro menos de espera
	ret nz			;3f16   ; aun no
	ld (hl),00ch		;3f17
	inc hl			;3f19
	inc (hl)			;3f1a
	ld a,(hl)			;3f1b
	cp 051h		;3f1c
	jr nc,L_3F31		;3f1e
	add a,000h		;3f20
	ld l,a			;3f22
	ld h,000h		;3f23   ; HL = desde (x, y) (copia_hmmm)
	ld de,04020h		;3f25   ; DE = a (x, y) (copia_hmmm)
	ld bc,08050h		;3f28   ; BC = ancho x alto (copia_hmmm)
	ld a,003h		;3f2b   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;3f2d   ; -> nucleo copia_hmmm
	ret			;3f30
L_3F31:
	ld a,001h		;3f31
	ld (0c804h),a		;3f33   ; 0xC804 paso_estado = A (contador del estado)
	ret			;3f36

; ----------------------------------------------------------------------
; DATOS paleta_f37: Lista de colores (numero, RB, G hasta 0xFF) que pone
;   0x3EFB
;   0x3f37..0x3f65  (46 bytes)
DATA_paleta_f37:
	defb 001h,077h,007h,002h,002h,000h,003h,027h,005h,004h,016h,003h,005h,023h,004h,006h	; 3f37  .w.....'.....#..
	defb 005h,001h,007h,073h,007h,008h,060h,004h,009h,070h,000h,00ah,021h,001h,00bh,075h	; 3f47  ...s..`..p..!..u
	defb 006h,00ch,063h,004h,00dh,041h,003h,00eh,031h,002h,00fh,000h,000h,0ffh	; 3f57  ..c..A..1.....

; ======================================================================
; CODIGO 0x3f65..0x3f78  (19 bytes)
; ======================================================================


capas_prepara:		; 0xC962 y 0xC964 a 0, 0xC961 = 1
	xor a			;3f65   ; 0
	ld (0c962h),a		;3f66   ; 0xC962
	ld (0c964h),a		;3f69   ; 0xC964
	ld a,001h		;3f6c
	ld (0c961h),a		;3f6e   ; 0xC961 = 1
	ret			;3f71
L_3F72:
	ld a,(0c962h)		;3f72   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;3f75   ; -> nucleo salta_tabla

; ----------------------------------------------------------------------
; DATOS saltos_3F78: Tabla de saltos (7 destinos de codigo), tras el call de
;   0x3F75
;   0x3f78..0x3f86  (14 bytes)
DATA_saltos_3F78:
	defw 03f86h,03f93h,03f9ah,03fa8h,03fb5h,03fc2h,03fd5h	; 3f78

; ======================================================================
; CODIGO 0x3f86..0x4169  (483 bytes)
; ======================================================================


L_3F86:
	call prepara_capas		;3f86
	ld a,03ch		;3f89
	ld (0c963h),a		;3f8b
L_3F8E:
	ld hl,0c962h		;3f8e
	inc (hl)			;3f91
	ret			;3f92
L_3F93:
	ld hl,0c963h		;3f93
	dec (hl)			;3f96
	ret nz			;3f97
	jr L_3F8E		;3f98
L_3F9A:
	call capas_empiezan		;3f9a
	ld hl,05862h		;3f9d   ; HL = los 11 bytes de la ventana y el texto (lee_ventana)
	call 00edch		;3fa0   ; -> nucleo lee_ventana
	call 00f04h		;3fa3   ; -> nucleo texto_empieza
	jr L_3F8E		;3fa6
L_3FA8:
	call desplaza_capas		;3fa8
	call capas		;3fab
	ld a,(0ca10h)		;3fae   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;3fb1   ; el texto aun se escribe?
	ret nz			;3fb2   ; si: nada este cuadro
	jr L_3F8E		;3fb3
L_3FB5:
	call desplaza_capas		;3fb5
	call capas		;3fb8
	ld a,001h		;3fbb
	ld (0c964h),a		;3fbd
	jr L_3F8E		;3fc0
capas_cuadro:		; Mueve y pinta las capas; en el estado 2 (0xC961), 30 cuadros y 0x3F8E
	call desplaza_capas		;3fc2   ; mueve
	call capas		;3fc5   ; pinta
	ld a,(0c961h)		;3fc8   ; el estado
	cp 002h		;3fcb
	ret nz			;3fcd
	ld a,01eh		;3fce   ; 30 cuadros
	ld (0c963h),a		;3fd0
	jr L_3F8E		;3fd3
capas_espera:		; Baja 0xC963; al acabar, 0xC961 = 0
	ld hl,0c963h		;3fd5   ; la cuenta
	dec (hl)			;3fd8
	ret nz			;3fd9
	xor a			;3fda   ; acabo:
	ld (0c961h),a		;3fdb   ; 0xC961 = 0
	ret			;3fde
capas_empiezan:		; Capas del fondo: 0xC809 = 0, 0xC80B = 0x3300, velocidades 0xFD00 y 0xFF00 (hacia la izquierda, a distinta velocidad)
	xor a			;3fdf
	ld (0c965h),a		;3fe0   ; 0xC965 = 0
	ld hl,00000h		;3fe3
	ld (0c809h),hl		;3fe6   ; capa 1 en 0
	ld l,033h		;3fe9   ; capa 2 en 0x33
	ld (0c80bh),hl		;3feb
	ld hl,0fd00h		;3fee   ; velocidad de la capa 1: -3
	ld (0c811h),hl		;3ff1
	ld hl,0ff00h		;3ff4   ; velocidad de la capa 2: -1
	ld (0c813h),hl		;3ff7
	ret			;3ffa
desplaza_capas:		; Una cuenta menos (0xC965), mueve si toca (0x401D) y suma las velocidades de las capas: 0xC809 += 0xC811, 0xC80B += 0xC813
	ld hl,0c965h		;3ffb   ; la cuenta
	dec (hl)			;3ffe
	ld a,(0c964h)		;3fff   ; toca mover?
	or a			;4002
	call nz,capa_2_frena		;4003
	ld hl,(0c809h)		;4006   ; la capa 1...
	ld de,(0c811h)		;4009   ; ...+ su velocidad
	add hl,de			;400d
	ld (0c809h),hl		;400e
	ld hl,(0c80bh)		;4011   ; la capa 2
	ld de,(0c813h)		;4014   ; + su velocidad
	add hl,de			;4018
	ld (0c80bh),hl		;4019
	ret			;401c
capa_2_frena:		; La velocidad de la capa 2 sube 3 hasta llegar a 0
	ld hl,(0c813h)		;401d   ; la velocidad
	ld de,00003h		;4020   ; + 3
	add hl,de			;4023
	bit 7,h		;4024   ; aun negativa: sigue
	jr nz,frena_capa		;4026
	ld hl,00000h		;4028   ; parada
frena_capa:		; Capa 2 con velocidad HL; la de la capa 1 sube 12 hasta pasar de cero
	ld (0c813h),hl		;402b   ; la velocidad de la capa 2
	ld hl,(0c811h)		;402e   ; la de la capa 1
	ld de,0000ch		;4031   ; + 12
	add hl,de			;4034
	jr c,L_403B		;4035   ; paso de 0: parada
	ld (0c811h),hl		;4037
	ret			;403a
L_403B:
	ld a,002h		;403b
	ld (0c961h),a		;403d
	ret			;4040
capas:		; Pinta las capas del fondo, cada una desplazada su x (0xC80C, 0xC80A): desplazamiento a varias velocidades
	ld a,(0c80ch)		;4041   ; la x de la capa 1
	ld h,a			;4044   ; H = la x
	ld l,028h		;4045   ; y = 0x28
	ld e,080h		;4047   ; 128 de ancho...
	ld c,020h		;4049   ; ...32 de alto
	xor a			;404b   ; capa 0
	call L_408B		;404c
	ld a,(0c80ah)		;404f   ; la x de la capa 2
	ld h,a			;4052   ; H = la x
	ld l,048h		;4053   ; y = 0x48
	ld e,080h		;4055
	ld c,020h		;4057   ; 32 de alto
	ld a,001h		;4059   ; capa 1
	call L_408B		;405b
	ld a,(0c80ch)		;405e   ; capa 1 otra vez
	ld h,a			;4061   ; H = la x
	ld l,000h		;4062   ; y = 0
	ld e,018h		;4064   ; 24 de ancho, 40 de alto
	ld c,028h		;4066   ; 40 de alto
	ld a,002h		;4068   ; capa 2
	call L_408B		;406a
	ld hl,00080h		;406d   ; HL = desde (x, y) (copia_hmmm)
	ld de,02040h		;4070   ; DE = a (x, y) (copia_hmmm)
	ld bc,0c020h		;4073   ; BC = ancho x alto (copia_hmmm)
	ld a,001h		;4076   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;4078   ; -> nucleo copia_hmmm
	ld a,(0c80ah)		;407b   ; la capa 2
	ld h,a			;407e   ; H = la x
	ld l,068h		;407f   ; y = 0x68
	ld e,060h		;4081   ; 96 x 24
	ld c,018h		;4083   ; 24 de alto
	ld a,002h		;4085   ; capa 2
	call L_408B		;4087
	ret			;408a
L_408B:
	ld (0d700h),a		;408b   ; 0xD700 bufer_sector = A (el sector leido para comprobar el disco (sector 0, "NO.n" en +0x1A))
	ld d,000h		;408e
	cp 002h		;4090
	jr nz,copia_vuelta		;4092
	ld d,020h		;4094
copia_vuelta:		; Copia una franja que da la vuelta por el borde (dos copias)
	ld a,h			;4096   ; la x
	ld h,a			;4097
	cp 041h		;4098   ; menos de 0x41: cabe entera
	jr c,L_40B5		;409a
	neg		;409c   ; lo que falta hasta el borde
	ld b,a			;409e
	push hl			;409f   ; HL, DE y BC se guardan
	push de			;40a0
	push bc			;40a1
	call L_40BB		;40a2   ; la parte de la derecha
	pop bc			;40a5   ; de vuelta
	pop de			;40a6
	pop hl			;40a7
	ld a,d			;40a8   ; x del destino + lo copiado
	add a,b			;40a9
	ld d,a			;40aa
	ld a,0c0h		;40ab   ; el resto...
	sub b			;40ad
	ld b,a			;40ae
	ld h,000h		;40af   ; ...desde x = 0
	call L_40BB		;40b1   ; la parte de la izquierda
	ret			;40b4
L_40B5:
	ld b,0c0h		;40b5
	call L_40BB		;40b7
	ret			;40ba
L_40BB:
	ld a,(0d700h)		;40bb   ; A = 0xD700 bufer_sector (el sector leido para comprobar el disco (sector 0, "NO.n" en +0x1A))
	dec a			;40be
	jr z,L_40C9		;40bf
	dec a			;40c1
	jr z,L_40CE		;40c2
	ld a,050h		;40c4   ; A = paginas y operacion logica (copia_lmmm)
	jp 00743h		;40c6   ; -> nucleo copia_lmmm
L_40C9:
	ld a,058h		;40c9   ; A = paginas y operacion logica (copia_lmmm)
	jp 00743h		;40cb   ; -> nucleo copia_lmmm
L_40CE:
	ld a,040h		;40ce   ; A = paginas y operacion logica (copia_lmmm)
	jp 00743h		;40d0   ; -> nucleo copia_lmmm
L_40D3:
	ld hl,00000h		;40d3   ; HL = desde (x, y) (copia_hmmm)
	ld de,02018h		;40d6   ; DE = a (x, y) (copia_hmmm)
	ld bc,0c048h		;40d9   ; BC = ancho x alto (copia_hmmm)
	ld a,002h		;40dc   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;40de   ; -> nucleo copia_hmmm
	ld hl,00048h		;40e1   ; HL = desde (x, y) (copia_lmmm)
	ld de,02040h		;40e4   ; DE = a (x, y) (copia_lmmm)
	ld bc,0c038h		;40e7   ; BC = ancho x alto (copia_lmmm)
	ld a,088h		;40ea   ; A = paginas y operacion logica (copia_lmmm)
	call 00743h		;40ec   ; -> nucleo copia_lmmm
	ret			;40ef
L_40F0:
	ld hl,00000h		;40f0   ; HL = desde (x, y) (copia_hmmm)
	ld de,00000h		;40f3   ; DE = a (x, y) (copia_hmmm)
	ld bc,00048h		;40f6   ; BC = ancho x alto (copia_hmmm)
	ld a,006h		;40f9   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;40fb   ; -> nucleo copia_hmmm
	ld hl,00048h		;40fe   ; HL = desde (x, y) (copia_hmmm)
	ld de,00048h		;4101   ; DE = a (x, y) (copia_hmmm)
	ld bc,00038h		;4104   ; BC = ancho x alto (copia_hmmm)
	ld a,006h		;4107   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;4109   ; -> nucleo copia_hmmm
	ret			;410c
L_410D:
	call 00450h		;410d   ; -> nucleo limpia_pantalla
	call 00c1ch		;4110   ; -> nucleo paleta_negra
	call L_40D3		;4113
	call L_40F0		;4116
	call 00e57h		;4119   ; -> nucleo copia_paleta_negra
	ld hl,04169h		;411c   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;411f   ; -> nucleo copia_paleta_lista
	ld a,005h		;4122   ; A = cuadros por paso (fundido_entrada)
	call 00d4fh		;4124   ; -> nucleo fundido_entrada
	ret			;4127
prepara_capas:		; Pantalla limpia, piezas (0x414C), paleta negra, capas (0x40D3, 0x40F0), y fundido desde negro (5 cuadros) con la paleta de 0x4169
	call 0047fh		;4128   ; -> nucleo pantalla_off | pantalla apagada
	call 00450h		;412b   ; -> nucleo limpia_pantalla | limpia
	call L_414C		;412e   ; las piezas
	call 00c1ch		;4131   ; -> nucleo paleta_negra | paleta negra
	call L_40D3		;4134   ; una capa
	call L_40F0		;4137   ; la otra
	call 00473h		;413a   ; -> nucleo pantalla_on | pantalla encendida
	call 00e57h		;413d   ; -> nucleo copia_paleta_negra | la copia a negro
	ld hl,04169h		;4140   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;4143   ; -> nucleo copia_paleta_lista | la paleta de destino
	ld a,005h		;4146   ; A = cuadros por paso (fundido_entrada)
	call 00d4fh		;4148   ; -> nucleo fundido_entrada | desde negro
	ret			;414b
L_414C:
	call 00804h		;414c   ; -> nucleo cartucho_en_2
	ld a,00eh		;414f   ; A = el banco del cartucho (banco_8000)
	call 00894h		;4151   ; -> nucleo banco_8000
	ld a,00fh		;4154   ; A = el banco del cartucho (banco_a000)
	call 008a2h		;4156   ; -> nucleo banco_a000
	ld hl,08000h		;4159   ; HL = los graficos comprimidos (descomprime_vram)
	call 00a30h		;415c   ; -> nucleo descomprime_vram
	call 00810h		;415f   ; -> nucleo ram_en_1_y_2
	ld hl,08000h		;4162   ; HL = los graficos comprimidos (descomprime_vram)
	call 00a30h		;4165   ; -> nucleo descomprime_vram
	ret			;4168

; ----------------------------------------------------------------------
; DATOS paleta_capas: Lista de colores del fundido de las capas
;   (prepara_capas)
;   0x4169..0x4197  (46 bytes)
DATA_paleta_capas:
	defb 001h,077h,007h,002h,006h,000h,003h,006h,005h,004h,006h,003h,005h,070h,000h,006h	; 4169  .w...........p..
	defb 074h,005h,007h,055h,005h,008h,070h,004h,009h,022h,002h,00ah,033h,003h,00bh,072h	; 4179  t..U..p.."..3..r
	defb 005h,00ch,060h,003h,00dh,050h,002h,00eh,040h,001h,00fh,000h,000h,0ffh	; 4189  ..`..P..@.....

; ======================================================================
; CODIGO 0x4197..0x41ce  (55 bytes)
; ======================================================================


figuras_empiezan:		; 0xC90B = 8; estados y piezas (0xC930, 0xC910, 0xC920) a 0; 0xC985 = 1
	ld a,008h		;4197   ; 8
	ld (0c90bh),a		;4199
	xor a			;419c   ; a cero:
	ld (0c930h),a		;419d   ; el estado
	ld (0c910h),a		;41a0   ; la pieza 1
	ld (0c920h),a		;41a3   ; la pieza 2
	ld a,001h		;41a6   ; 1
	ld (0c985h),a		;41a8   ; 0xC985 = 1
	ret			;41ab
L_41AC:
	xor a			;41ac
	ld (0c93dh),a		;41ad   ; 0xC93D cuadros_c = A (contador de cuadros del titulo)
	call L_41C4		;41b0
	call L_4446		;41b3
	call mueve_pieza_2		;41b6
	call pinta_piezas		;41b9
L_41BC:
	ld a,(0c93dh)		;41bc   ; A = 0xC93D cuadros_c (contador de cuadros del titulo)
	cp 001h		;41bf
	jr c,L_41BC		;41c1
	ret			;41c3
L_41C4:
	call cuenta_figuras		;41c4
	ret nz			;41c7
	ld a,(0c931h)		;41c8   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;41cb   ; -> nucleo salta_tabla

; ----------------------------------------------------------------------
; DATOS saltos_41CE: Tabla de saltos (8 destinos de codigo), tras el call de
;   0x41CB
;   0x41ce..0x41de  (16 bytes)
DATA_saltos_41CE:
	defw 041eah,0420fh,0425eh,04296h,042aah,042f1h,0433bh,04384h	; 41ce

; ======================================================================
; CODIGO 0x41de..0x42f7  (281 bytes)
; ======================================================================


cuenta_figuras:		; 0xC93C + 1 y 0xC90B baja hasta 0
	ld hl,0c93ch		;41de   ; un cuadro
	inc (hl)			;41e1
	ld hl,0c90bh		;41e2   ; la cuenta
	ld a,(hl)			;41e5
	and a			;41e6
	ret z			;41e7
	dec (hl)			;41e8   ; uno menos
	ret			;41e9
figura_estado_e:		; Segun 0xC930 (1-2); si no, 0x43ED y se pinta
	ld a,(0c930h)		;41ea   ; el estado
	dec a			;41ed
	jr z,figura_e1		;41ee
	dec a			;41f0
	jr z,L_4207		;41f1
	call L_43ED		;41f3
	jp L_43A9		;41f6
figura_e1:		; Si la pieza 2 (0xC924) llego a 0x60: 0x4420
	ld a,(0c924h)		;41f9   ; la x
	add a,a			;41fc
	ret c			;41fd
	cp 060h		;41fe
	ret c			;4200
	call L_4420		;4201
	jp L_43A9		;4204
L_4207:
	ld a,(0c910h)		;4207
	and a			;420a
	ret nz			;420b
	jp L_43AE		;420c
figura_estado_a:		; Segun 0xC930 (1-4) una de cuatro rutinas; si no, 0x43E5 y 0x43A9
	ld a,(0c930h)		;420f   ; el estado
	dec a			;4212   ; 1
	jr z,figura_a1		;4213
	dec a			;4215   ; 2
	jr z,L_4232		;4216
	dec a			;4218   ; 3
	jr z,figura_a3		;4219
	dec a			;421b   ; 4
	jr z,L_4256		;421c
	call L_43E5		;421e   ; otro: el comun
	jp L_43A9		;4221
figura_a1:		; Antes de 0xC0: 0x4410
	ld a,(0c924h)		;4224   ; la x
	add a,a			;4227
	ret c			;4228
	cp 0c0h		;4229
	ret nc			;422b
	call L_4410		;422c
	jp L_43A9		;422f
L_4232:
	ld a,(0c914h)		;4232   ; el estado de la figura...
	add a,a			;4235   ; * 2: bit 7 al acarreo
	ret c			;4236   ; negativo: nada
	cp 080h		;4237   ; 0x40 o mas: nada
	ret nc			;4239
	ld a,003h		;423a
	call figura_cuadro		;423c   ; con el cuadro 3
	ld de,0fe40h		;423f   ; en (0x40, 0xFE)
	call L_4406		;4242
	jp L_43A9		;4245   ; y se pinta
figura_a3:		; Si la pieza no esta en marcha (0xC911), arranca a -0x1C0
	ld a,(0c911h)		;4248   ; en marcha?
	and a			;424b
	ret nz			;424c
	ld de,0fe40h		;424d   ; velocidad -0x1C0
	call L_4439		;4250   ; arranca
	jp L_43A9		;4253   ; se pinta
L_4256:
	ld a,(0c910h)		;4256
	and a			;4259
	ret nz			;425a
	jp L_43B3		;425b
figura_estado_d:		; Segun 0xC930 (1-3) una de tres rutinas; si no, 0x4430 y 0x43A9
	ld a,(0c930h)		;425e   ; el estado
	dec a			;4261
	jr z,figura_d1		;4262
	dec a			;4264
	jr z,figura_d2		;4265
	dec a			;4267
	jr z,L_428E		;4268
	call L_4430		;426a
	jp L_43A9		;426d
figura_d1:		; Si la pieza (0xC914) llego a 0x80: el cuadro 6 (0x43C6) y se pinta
	ld a,(0c914h)		;4270   ; la x
	add a,a			;4273   ; * 2
	ret c			;4274
	cp 080h		;4275   ; 0x80?
	ret c			;4277
	ld a,006h		;4278   ; cuadro 6
	call figura_cuadro_b		;427a
	jp L_43A9		;427d   ; se pinta
figura_d2:		; Si no esta en marcha, arranca a +0x1C0
	ld a,(0c911h)		;4280   ; en marcha?
	and a			;4283
	ret nz			;4284
	ld de,001c0h		;4285   ; velocidad +0x1C0
	call L_4439		;4288   ; arranca
	jp L_43A9		;428b
L_428E:
	ld a,(0c911h)		;428e
	and a			;4291
	ret nz			;4292
	jp L_43AE		;4293
L_4296:
	ld a,(0c930h)		;4296
	dec a			;4299
	jr z,L_42A2		;429a
	call L_43F5		;429c
	jp L_43A9		;429f
L_42A2:
	ld a,(0c920h)		;42a2
	and a			;42a5
	ret nz			;42a6
	jp L_43B3		;42a7
figura_estado_b:		; Igual que figura_estado_a con otras cuatro rutinas
	ld a,(0c930h)		;42aa   ; el estado
	dec a			;42ad   ; 1
	jr z,figura_b1		;42ae
	dec a			;42b0   ; 2
	jr z,figura_b2b		;42b1
	dec a			;42b3   ; 3
	jr z,figura_b3b		;42b4
	dec a			;42b6   ; 4
	jr z,L_42E9		;42b7
	call L_43E5		;42b9
	jp L_43A9		;42bc
figura_b1:		; Antes de 0xC0: 0x4418
	ld a,(0c924h)		;42bf   ; la x
	add a,a			;42c2
	ret c			;42c3
	cp 0c0h		;42c4
	ret nc			;42c6
	call L_4418		;42c7
	jp L_43A9		;42ca
figura_b2b:		; Antes de 0x80: 0x43BB
	ld a,(0c914h)		;42cd   ; la x
	add a,a			;42d0
	ret c			;42d1
	cp 080h		;42d2
	ret nc			;42d4
	call L_43BB		;42d5
	jp L_43A9		;42d8
figura_b3b:		; Si no esta en marcha, arranca a -0x1C0
	ld a,(0c911h)		;42db   ; en marcha?
	and a			;42de
	ret nz			;42df
	ld de,0fe40h		;42e0   ; -0x1C0
	call L_4439		;42e3   ; arranca
	jp L_43A9		;42e6
L_42E9:
	ld a,(0c910h)		;42e9
	and a			;42ec
	ret nz			;42ed
	jp L_43AE		;42ee
L_42F1:
	ld a,(0c930h)		;42f1   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;42f4   ; -> nucleo salta_tabla

; ----------------------------------------------------------------------
; DATOS saltos_42F7: Tabla de saltos (5 destinos de codigo), tras el call de
;   0x42F4
;   0x42f7..0x4301  (10 bytes)
DATA_saltos_42F7:
	defw 04301h,04307h,04317h,04325h,04333h	; 42f7

; ======================================================================
; CODIGO 0x4301..0x4455  (340 bytes)
; ======================================================================


L_4301:
	call L_4420		;4301
	jp L_43A9		;4304
figura_b2:		; Igual: desde 0x80, cuadro 6
	ld a,(0c914h)		;4307   ; la x de la pieza
	add a,a			;430a   ; * 2
	ret c			;430b
	cp 080h		;430c   ; 0x80?
	ret c			;430e
	ld a,006h		;430f   ; cuadro 6
	call figura_cuadro_b		;4311
	jp L_43A9		;4314   ; se pinta
figura_b4:		; Si no esta en marcha, arranca a +0xE0
	ld a,(0c911h)		;4317   ; en marcha?
	and a			;431a
	ret nz			;431b
	ld de,000e0h		;431c   ; +0xE0
	call L_4439		;431f   ; arranca
	jp L_43A9		;4322
figura_b3:		; Desde 0x98: 0x43F5
	ld a,(0c914h)		;4325   ; la x
	add a,a			;4328
	ret c			;4329
	cp 098h		;432a
	ret c			;432c
	call L_43F5		;432d
	jp L_43A9		;4330
L_4333:
	ld a,(0c920h)		;4333
	and a			;4336
	ret nz			;4337
	jp L_43AE		;4338
figura_estado_c:		; Igual que figura_estado_a con otras cuatro rutinas
	ld a,(0c930h)		;433b   ; el estado
	dec a			;433e   ; 1
	jr z,figura_c1		;433f
	dec a			;4341   ; 2
	jr z,figura_c2		;4342
	dec a			;4344   ; 3
	jr z,figura_c3		;4345
	dec a			;4347   ; 4
	jr z,L_437C		;4348
	call L_43E5		;434a
	jp L_43A9		;434d
figura_c1:		; Antes de 0xC0: 0x4410
	ld a,(0c924h)		;4350   ; la x
	add a,a			;4353
	ret c			;4354
	cp 0c0h		;4355
	ret nc			;4357
	call L_4410		;4358
	jp L_43A9		;435b
figura_c2:		; Antes de 0x90: el cuadro 6 (0x43D4)
	ld a,(0c914h)		;435e   ; la x
	add a,a			;4361   ; * 2
	ret c			;4362
	cp 090h		;4363   ; 0x90?
	ret nc			;4365
	ld a,006h		;4366   ; cuadro 6
	call figura_cuadro		;4368
	jp L_43A9		;436b   ; se pinta
figura_c3:		; Si no esta en marcha, arranca a -0x1C0
	ld a,(0c911h)		;436e   ; en marcha?
	and a			;4371
	ret nz			;4372
	ld de,0fe40h		;4373   ; -0x1C0
	call L_4439		;4376   ; arranca
	jp L_43A9		;4379
L_437C:
	ld a,(0c910h)		;437c
	and a			;437f
	ret nz			;4380
	jp L_43B3		;4381
figura_estado_f:		; Segun 0xC930 (1-2); si no, 0x43ED
	ld a,(0c930h)		;4384   ; el estado
	dec a			;4387
	jr z,figura_f1		;4388
	dec a			;438a
	jr z,L_43A1		;438b
	call L_43ED		;438d
	jp L_43A9		;4390
figura_f1:		; Desde 0x90: 0x4430
	ld a,(0c924h)		;4393   ; la x
	add a,a			;4396
	ret c			;4397
	cp 090h		;4398
	ret c			;439a
	call L_4430		;439b
	jp L_43A9		;439e
L_43A1:
	ld a,(0c910h)		;43a1
	and a			;43a4
	ret nz			;43a5
	jp L_43AE		;43a6
L_43A9:
	ld hl,0c930h		;43a9
	inc (hl)			;43ac
	ret			;43ad
L_43AE:
	ld a,006h		;43ae
	ld (0c90bh),a		;43b0
L_43B3:
	xor a			;43b3
	ld (0c930h),a		;43b4
	ld (0c985h),a		;43b7
	ret			;43ba
L_43BB:
	ld a,002h		;43bb
	ld (0c911h),a		;43bd
	ld a,001h		;43c0
	ld (0c912h),a		;43c2
	ret			;43c5
figura_cuadro_b:		; 0xC918 = A, 0xC911 = 3, 0xC912 = 1
	ld (0c918h),a		;43c6   ; el cuadro
	ld a,003h		;43c9   ; 3
	ld (0c911h),a		;43cb
	ld a,001h		;43ce   ; 1
	ld (0c912h),a		;43d0
	ret			;43d3
figura_cuadro:		; 0xC918 = A * 2, 0xC911 = 5, 0xC912 y 0xC919 a 0
	add a,a			;43d4   ; * 2
	ld (0c918h),a		;43d5
	ld a,005h		;43d8   ; 5
	ld (0c911h),a		;43da
	xor a			;43dd   ; a cero
	ld (0c912h),a		;43de
	ld (0c919h),a		;43e1
	ret			;43e4
L_43E5:
	ld hl,07fffh		;43e5
	ld de,0ff20h		;43e8
	jr L_4403		;43eb
L_43ED:
	ld hl,0f000h		;43ed
	ld de,000e0h		;43f0
	jr L_4403		;43f3
L_43F5:
	ld hl,0f000h		;43f5
	ld de,001c0h		;43f8
	jr L_4403		;43fb
figura_salta:		; HL = 0x7FFF, DE = 0xFE40 y sigue en 0x4403. Ningun call ni jp la nombra (buscado en todos los modulos)
	ld hl,07fffh		;43fd
	ld de,0fe40h		;4400
L_4403:
	ld (0c923h),hl		;4403
L_4406:
	ld (0c925h),de		;4406
	ld a,001h		;440a
	ld (0c920h),a		;440c
	ret			;440f
L_4410:
	ld hl,07fffh		;4410
	ld de,0ff20h		;4413
	jr L_4436		;4416
L_4418:
	ld hl,07fffh		;4418
	ld de,0ff00h		;441b
	jr L_4436		;441e
L_4420:
	ld hl,0f000h		;4420
	ld de,000e0h		;4423
	jr L_4436		;4426
L_4428:
	ld hl,07fffh		;4428
	ld de,0fe40h		;442b
	jr L_4436		;442e
L_4430:
	ld hl,0f000h		;4430
	ld de,001c0h		;4433
L_4436:
	ld (0c913h),hl		;4436
L_4439:
	ld (0c915h),de		;4439
	ld a,001h		;443d
	ld (0c911h),a		;443f
	ld (0c910h),a		;4442
	ret			;4445
L_4446:
	ld ix,0c910h		;4446
	ld a,(ix+000h)		;444a
	and a			;444d
	ret z			;444e
	ld a,(ix+001h)		;444f   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;4452   ; -> nucleo salta_tabla

; ----------------------------------------------------------------------
; DATOS saltos_4455: Tabla de saltos (6 destinos de codigo), tras el call de
;   0x4452
;   0x4455..0x4461  (12 bytes)
DATA_saltos_4455:
	defw 04461h,04462h,04468h,0448fh,044abh,044afh	; 4455

; ======================================================================
; CODIGO 0x4461..0x44d3  (114 bytes)
; ======================================================================


L_4461:
	ret			;4461
L_4462:
	ld c,000h		;4462
	call mueve_y_anima		;4464
	ret			;4467
anima_figura_a:		; Pieza IX: al acabar su cuenta cambia de cuadro (6 -> 7, con 48 cuadros de espera)
	dec (ix+002h)		;4468   ; la cuenta
	ret nz			;446b
	ld a,(ix+007h)		;446c   ; el cuadro
	cp 007h		;446f   ; 7: otra cosa
	jr z,L_448A		;4471
	cp 006h		;4473   ; 6?
	ld a,006h		;4475
	jr nz,L_4482		;4477
	inc a			;4479
	ld (ix+007h),a		;447a   ; el cuadro nuevo
	ld (ix+002h),030h		;447d   ; 48 cuadros
	ret			;4481
L_4482:
	ld (ix+007h),a		;4482
	ld (ix+002h),001h		;4485
	ret			;4489
L_448A:
	ld (ix+001h),000h		;448a
	ret			;448e
anima_figura_b:		; Cada 16 cuadros alterna los cuadros 0x12 y 0x13
	dec (ix+002h)		;448f   ; la cuenta
	ret nz			;4492
	ld (ix+002h),010h		;4493   ; 16
	ld a,012h		;4497   ; 0x12...
	cp (ix+007h)		;4499
	jr nz,L_449F		;449c
	inc a			;449e
L_449F:
	ld (ix+007h),a		;449f
	dec (ix+008h)		;44a2
	ret nz			;44a5
	ld (ix+001h),000h		;44a6
	ret			;44aa
L_44AB:
	ld c,008h		;44ab
	jr anima_pieza_b		;44ad
L_44AF:
	ld c,00ah		;44af
anima_pieza_b:		; Cada 4 cuadros el cuadro siguiente (alterna dos desde C); al acabar su cuenta (+8) se para
	inc (ix+002h)		;44b1   ; cuenta de cuadros
	ld a,(ix+002h)		;44b4
	cp 004h		;44b7   ; 4
	ret c			;44b9
	ld (ix+002h),000h		;44ba
	ld a,(ix+009h)		;44be   ; alterna...
	inc (ix+009h)		;44c1
	and 001h		;44c4
	add a,c			;44c6   ; ...dos cuadros desde C
	ld (ix+007h),a		;44c7
	dec (ix+008h)		;44ca   ; la cuenta de vida
	ret nz			;44cd
	ld (ix+001h),000h		;44ce   ; se para
	ret			;44d2

; ----------------------------------------------------------------------
; DATOS cuadros_pieza: 8 cuadros de animacion de una pieza (8, 9, 8, 9, 10,
;   11, 10, 11)
;   0x44d3..0x44db  (8 bytes)
DATA_cuadros_pieza:
	defb 008h,009h,008h,009h,00ah,00bh,00ah,00bh	; 44d3  ........

; ======================================================================
; CODIGO 0x44db..0x4535  (90 bytes)
; ======================================================================


mueve_pieza_2:		; La pieza 2 (0xC920), si esta en marcha, se mueve y anima desde el cuadro 12
	ld a,(0c920h)		;44db   ; en marcha?
	and a			;44de
	ret z			;44df
	ld ix,0c920h		;44e0   ; la pieza 2
	ld c,00ch		;44e4   ; cuadros desde el 12
	call mueve_y_anima		;44e6
	ret			;44e9
mueve_y_anima:		; Pieza IX: x += velocidad; cada 4 cuadros el cuadro siguiente de la tabla 0x4535 (3 mas si va hacia la izquierda)
	ld a,(ix+003h)		;44ea   ; la x (8.8)...
	add a,(ix+005h)		;44ed   ; ...+ la velocidad
	ld (ix+003h),a		;44f0
	ld a,(ix+004h)		;44f3   ; parte alta con el acarreo
	adc a,(ix+006h)		;44f6
	ld (ix+004h),a		;44f9
	ld a,(0c93ch)		;44fc   ; cada 4 cuadros...
	and 003h		;44ff
	jr nz,pieza_sale		;4501
	inc (ix+008h)		;4503   ; ...el cuadro siguiente
	ld a,(ix+008h)		;4506
	and 003h		;4509   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,04535h		;450b   ; de la tabla de 0x4535
	call 00329h		;450e   ; -> nucleo suma_a_hl
	ld a,(hl)			;4511
	bit 7,(ix+006h)		;4512   ; hacia la izquierda...
	jr z,L_451A		;4516
	add a,003h		;4518   ; ...los cuadros de 3 en adelante
L_451A:
	add a,c			;451a
	ld (ix+007h),a		;451b
pieza_sale:		; Pieza IX: si su x pasa de 0x10 y no llega a 0xD0, sigue; si no, se apaga
	ld h,(ix+004h)		;451e   ; la x
	ld l,(ix+003h)		;4521
	add hl,hl			;4524   ; * 2
	ret nc			;4525
	ld a,h			;4526
	cp 010h		;4527   ; menos de 0x10: fuera
	ret c			;4529
	cp 0d0h		;452a   ; 0xD0 o mas: fuera
	ret nc			;452c
	xor a			;452d   ; se apaga
	ld (ix+000h),a		;452e
	ld (ix+001h),a		;4531
	ret			;4534

; ----------------------------------------------------------------------
; DATOS cuadros_mueve: 4 cuadros de mueve_y_anima
;   0x4535..0x4539  (4 bytes)
DATA_cuadros_mueve:
	defb 000h,001h,002h,001h	; 4535

; ======================================================================
; CODIGO 0x4539..0x45de  (165 bytes)
; ======================================================================


pinta_piezas:		; Pinta las dos piezas (0xC910 y 0xC920) y sus sombras (0x459E)
	ld ix,0c910h		;4539   ; la pieza 1
	call pinta_pieza_t		;453d
	ld ix,0c920h		;4540   ; la pieza 2
	call pinta_pieza_t		;4544
	ld ix,0c910h		;4547   ; la sombra de la 1
	call sombra_pieza		;454b
	ld ix,0c920h		;454e   ; la de la 2
	call sombra_pieza		;4552
	ret			;4555
pinta_pieza_t:		; Pieza IX: si esta en marcha y su x pasa de 0xE0 se pinta con el cuadro de la tabla 0x45DE recortado por la izquierda
	ld a,(ix+000h)		;4556   ; en marcha?
	and a			;4559
	ret z			;455a
	ld l,(ix+003h)		;455b   ; la x
	ld h,(ix+004h)		;455e
	bit 7,h		;4561   ; negativa: entera
	jr z,recorta_izquierda		;4563
	add hl,hl			;4565   ; * 2
	ld a,h			;4566
	cp 0e1h		;4567   ; todavia no entra
	ret c			;4569
	add a,020h		;456a   ; lo que se ve
	ld b,a			;456c
	ld hl,045deh		;456d   ; HL = la tabla de palabras (palabra_de_tabla)
	ld a,(ix+007h)		;4570   ; A = la entrada (palabra_de_tabla)
	call 0033dh		;4573   ; -> nucleo palabra_de_tabla
	ld a,020h		;4576   ; recorta
	sub b			;4578
	add a,h			;4579   ; la x recortada
	ld h,a			;457a
	ld d,000h		;457b   ; D = 0
	jr L_4594		;457d
recorta_izquierda:		; Pieza que entra por la izquierda: lo que se ve de ella (B) y su x
	add hl,hl			;457f   ; * 2
	ld d,h			;4580
	ld a,h			;4581
	ld b,020h		;4582   ; 32 de ancho
	cp 0e0h		;4584   ; por debajo de 0xE0
	jr c,L_458B		;4586
	neg		;4588   ; lo que se ve
	ld b,a			;458a
L_458B:
	ld hl,045deh		;458b   ; HL = la tabla de palabras (palabra_de_tabla)
	ld a,(ix+007h)		;458e   ; A = la entrada (palabra_de_tabla)
	call 0033dh		;4591   ; -> nucleo palabra_de_tabla
L_4594:
	ld c,020h		;4594   ; BC = ancho x alto (copia_lmmm)
	ld e,0a0h		;4596   ; DE = a (x, y) (copia_lmmm)
	ld a,080h		;4598   ; A = paginas y operacion logica (copia_lmmm)
	call 00743h		;459a   ; -> nucleo copia_lmmm
	ret			;459d
sombra_pieza:		; Pieza IX en marcha: segun su sentido, su posicion menos 0x1400 o mas...
	ld a,(ix+000h)		;459e
	and a			;45a1   ; en marcha?
	ret z			;45a2
	ld l,(ix+003h)		;45a3   ; la x
	ld h,(ix+004h)		;45a6
	bit 7,(ix+006h)		;45a9   ; el sentido
	jr nz,L_45B3		;45ad
	ld de,0ec00h		;45af   ; hacia la derecha: - 0x1400
	add hl,de			;45b2
L_45B3:
	ld de,01000h		;45b3   ; hacia la izquierda: + 0x1000
	add hl,de			;45b6
	add hl,hl			;45b7   ; * 2
	jr nc,recorta_derecha		;45b8
	ld a,h			;45ba   ; la x
	cp 0f9h		;45bb   ; menos de 0xF9: nada
	ret c			;45bd
	ld a,008h		;45be   ; lo que se ve
	add a,h			;45c0
	ld b,a			;45c1
	ld d,000h		;45c2   ; D = 0
	jr L_45D1		;45c4
recorta_derecha:		; Pieza que sale por la derecha: lo que se ve de ella
	ld a,h			;45c6   ; la x
	ld d,a			;45c7
	ld b,008h		;45c8   ; 8 de ancho
	cp 0f8h		;45ca   ; por debajo de 0xF8
	jr c,L_45D1		;45cc
	neg		;45ce   ; lo que se ve
	ld b,a			;45d0
L_45D1:
	ld e,0a0h		;45d1   ; DE = a (x, y) (copia_lmmm)
	ld c,020h		;45d3   ; BC = ancho x alto (copia_lmmm)
	ld hl,080c0h		;45d5   ; HL = desde (x, y) (copia_lmmm)
	ld a,080h		;45d8   ; A = paginas y operacion logica (copia_lmmm)
	call 00743h		;45da   ; -> nucleo copia_lmmm
	ret			;45dd

; ----------------------------------------------------------------------
; DATOS cuadros_piezas: Los cuadros de las piezas (palabras: de donde salen)
;   para pinta_pieza_t
;   0x45de..0x4606  (40 bytes)
DATA_cuadros_piezas:
	defb 080h,000h,080h,020h,080h,040h,080h,060h,080h,080h,080h,0a0h,080h,0c0h,080h,0e0h	; 45de  ... .@.`........
	defb 0a0h,000h,0a0h,020h,0a0h,040h,0a0h,060h,0a0h,080h,0a0h,0a0h,0a0h,0c0h,0a0h,0e0h	; 45ee  ... .@.`........
	defb 0c0h,000h,0c0h,020h,0c0h,040h,0c0h,060h	; 45fe  ... .@.`

; ======================================================================
; CODIGO 0x4606..0x4649  (67 bytes)
; ======================================================================


L_4606:
	xor a			;4606
	ld (0faf6h),a		;4607   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	xor a			;460a   ; A = el byte (vram_relleno)
	ld hl,08000h		;460b   ; HL = desde (vram_relleno)
	ld bc,08000h		;460e   ; BC = cuantos (vram_relleno)
	call 00c33h		;4611   ; -> nucleo vram_relleno
	ld hl,02030h		;4614   ; HL = desde (x, y) (copia_hmmm)
	ld de,02018h		;4617   ; DE = a (x, y) (copia_hmmm)
	ld bc,0c016h		;461a   ; BC = ancho x alto (copia_hmmm)
	ld a,004h		;461d   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;461f   ; -> nucleo copia_hmmm
	ld hl,02020h		;4622   ; HL = desde (x, y) (copia_hmmm)
	ld de,020a0h		;4625   ; DE = a (x, y) (copia_hmmm)
	ld bc,0c008h		;4628   ; BC = ancho x alto (copia_hmmm)
	ld a,004h		;462b   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;462d   ; -> nucleo copia_hmmm
	xor a			;4630
	ld (0c80dh),a		;4631
	ld (0c810h),a		;4634
	ld (0c93bh),a		;4637
	ld (0c80fh),a		;463a
	ld a,001h		;463d
	ld (0c984h),a		;463f
	ret			;4642
L_4643:
	ld a,(0c80dh)		;4643   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;4646   ; -> nucleo salta_tabla

; ----------------------------------------------------------------------
; DATOS saltos_4649: Tabla de saltos (4 destinos de codigo), tras el call de
;   0x4646
;   0x4649..0x4651  (8 bytes)
DATA_saltos_4649:
	defw 04651h,0465dh,04663h,04675h	; 4649  -> L_4651 L_465D rotulo_cuadro rotulo_paso

; ======================================================================
; CODIGO 0x4651..0x46c2  (113 bytes)
; ======================================================================


L_4651:
	call rotulo		;4651
	xor a			;4654
	ld (0c80eh),a		;4655
L_4658:
	ld hl,0c80dh		;4658
	inc (hl)			;465b
	ret			;465c
L_465D:
	call monta_escena_t		;465d
	jp L_4658		;4660
rotulo_cuadro:		; Un cuadro del rotulo: si toca (0x4696), prepara y pinta las tres partes
	call rotulo_espera		;4663   ; toca?
	jr nc,L_4672		;4666
	call L_46D4		;4668   ; prepara
	call L_471F		;466b   ; una parte
	call L_473E		;466e   ; otra
	ret			;4671
L_4672:
	jp L_4658		;4672
rotulo_paso:		; 0xC80E + 1; si la palabra de 0x47EA no acabo, 0xC80D = 1 y 0xC810 = 0
	ld hl,0c80eh		;4675   ; un paso mas
	inc (hl)			;4678
	call L_47EA		;4679   ; la palabra
	inc hl			;467c
	ld a,l			;467d   ; acabo?
	or h			;467e
	jr z,L_468B		;467f
	ld a,001h		;4681   ; 0xC80D = 1
	ld (0c80dh),a		;4683
	xor a			;4686   ; 0xC810 = 0
	ld (0c810h),a		;4687
	ret			;468a
L_468B:
	call L_483D		;468b
	xor a			;468e
	ld (0c80dh),a		;468f
	ld (0c984h),a		;4692
	ret			;4695
rotulo_espera:		; 0xC80F: si no es 0 baja; al llegar a 0, paso siguiente
	ld hl,0c80fh		;4696   ; la espera
	ld a,(hl)			;4699
	or a			;469a
	jr z,L_46A0		;469b
	dec (hl)			;469d   ; uno menos
	jr nz,L_46B7		;469e
L_46A0:
	ld hl,0c810h		;46a0   ; el paso
	ld a,(hl)			;46a3
	inc (hl)			;46a4
	cp 009h		;46a5   ; 9: acabo
	jr nc,L_46B9		;46a7
	ld hl,046c2h		;46a9   ; HL = la tabla de palabras (palabra_de_tabla)
	call 0033dh		;46ac   ; -> nucleo palabra_de_tabla
	ld a,l			;46af
	ld (0c93bh),a		;46b0   ; 0xC93B
	ld a,h			;46b3
	ld (0c80fh),a		;46b4   ; 0xC80F
L_46B7:
	scf			;46b7
	ret			;46b8
L_46B9:
	xor a			;46b9
	ld (0c810h),a		;46ba
	ld (0c80fh),a		;46bd
	or a			;46c0
	ret			;46c1

; ----------------------------------------------------------------------
; DATOS tabla_rotulo: 9 palabras del rotulo (rotulo_paso: 0xC93B y 0xC80F)
;   0x46c2..0x46d4  (18 bytes)
DATA_tabla_rotulo:
	defw 00504h,00100h,02001h,00402h,00403h,00402h,02001h,00100h,00104h	; 46c2

; ======================================================================
; CODIGO 0x46d4..0x473a  (102 bytes)
; ======================================================================


L_46D4:
	ld hl,02018h		;46d4   ; HL = desde (x, y) (copia_hmmm)
	ld de,02000h		;46d7   ; DE = a (x, y) (copia_hmmm)
	ld bc,0c016h		;46da   ; BC = ancho x alto (copia_hmmm)
	ld a,005h		;46dd   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	jp 006ffh		;46df   ; -> nucleo copia_hmmm
monta_escena_t:		; Monta las cuatro partes de la escena desde 0x9800, 0xA400, 0xB000 y 0xBC00 (en el cartucho)
	call borra_patrones		;46e2   ; prepara
	ld hl,09800h		;46e5   ; desde 0x9800
	call L_4796		;46e8   ; una parte
	ld e,002h		;46eb   ; 2 veces
	call L_474D		;46ed   ; pausa
	ld hl,0a400h		;46f0   ; desde 0xA400
	call L_4796		;46f3   ; otra parte
	ld de,00204h		;46f6   ; 0x0204
	call L_482B		;46f9   ; piezas
	ld e,002h		;46fc
	call L_474D		;46fe   ; pausa
	ld hl,0b000h		;4701   ; desde 0xB000
	call L_4796		;4704   ; otra parte
	ld de,00403h		;4707
	call L_482B		;470a   ; piezas
	ld de,00204h		;470d
	call L_482B		;4710   ; piezas
	ld e,002h		;4713
	call L_474D		;4715   ; pausa
	ld hl,0bc00h		;4718   ; desde 0xBC00
	call L_4796		;471b   ; la ultima
	ret			;471e
L_471F:
	ld a,(0c93bh)		;471f
	cp 004h		;4722
	ret nc			;4724
	ld hl,0473ah		;4725
	call 00329h		;4728   ; -> nucleo suma_a_hl
	ld l,(hl)			;472b
	ld h,020h		;472c   ; HL = desde (x, y) (copia_lmmm)
	ld de,02000h		;472e   ; DE = a (x, y) (copia_lmmm)
	ld bc,0c016h		;4731   ; BC = ancho x alto (copia_lmmm)
	ld a,058h		;4734   ; A = paginas y operacion logica (copia_lmmm)
	call 00743h		;4736   ; -> nucleo copia_lmmm
	ret			;4739

; ----------------------------------------------------------------------
; DATOS filas_y: 4 y (0x30, 0x48, 0x60, 0x78) que usa 0x4725
;   0x473a..0x473e  (4 bytes)
DATA_filas_y:
	defb 030h,048h,060h,078h	; 473a

; ======================================================================
; CODIGO 0x473e..0x48a6  (360 bytes)
; ======================================================================


L_473E:
	ld hl,02000h		;473e   ; HL = desde (x, y) (copia_hmmm)
	ld de,02030h		;4741   ; DE = a (x, y) (copia_hmmm)
	ld bc,0c016h		;4744   ; BC = ancho x alto (copia_hmmm)
	ld a,001h		;4747   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;4749   ; -> nucleo copia_hmmm
	ret			;474c
L_474D:
	ld hl,0a100h		;474d
	ld bc,01400h		;4750
recorre_tabla:		; BC bytes desde HL: los que no son 0 pasan por 0x475F
	ld a,(hl)			;4753   ; el byte
	and a			;4754
	call nz,cambia_byte		;4755   ; no es 0: se trata
	inc hl			;4758
	dec bc			;4759   ; BC - 1
	ld a,c			;475a
	or b			;475b
	jr nz,recorre_tabla		;475c   ; hasta el final
	ret			;475e
cambia_byte:		; Si (HL) es E no hace nada; si el siguiente es 0 lo pone a E
	cp e			;475f   ; igual: nada
	ret z			;4760
	inc hl			;4761
	ld a,(hl)			;4762   ; el siguiente
	and a			;4763
	jr nz,cambia_byte_arriba		;4764
	ld (hl),e			;4766   ; 0: E
cambia_byte_arriba:		; Si el byte 2 posiciones atras es 0, lo pone a E
	dec hl			;4767   ; dos atras
	dec hl			;4768
	ld a,(hl)			;4769   ; 0?
	and a			;476a
	jr nz,L_476E		;476b
	ld (hl),e			;476d   ; E
L_476E:
	dec h			;476e
	ld a,(hl)			;476f
	and a			;4770
	jr nz,L_4774		;4771
	ld (hl),e			;4773
L_4774:
	inc hl			;4774
	ld a,(hl)			;4775
	and a			;4776
	jr nz,L_477A		;4777
	ld (hl),e			;4779
L_477A:
	inc hl			;477a
	ld a,(hl)			;477b
	and a			;477c
	jr nz,cambia_byte_abajo		;477d
	ld (hl),e			;477f
cambia_byte_abajo:		; Si el byte 512 posiciones adelante es 0, lo pone a E
	inc h			;4780   ; 512 adelante
	inc h			;4781
	ld a,(hl)			;4782   ; 0?
	and a			;4783
	jr nz,L_4787		;4784
	ld (hl),e			;4786   ; E
L_4787:
	dec hl			;4787
	ld a,(hl)			;4788
	and a			;4789
	jr nz,L_478D		;478a
	ld (hl),e			;478c
L_478D:
	dec hl			;478d
	ld a,(hl)			;478e
	and a			;478f
	jr nz,L_4793		;4790
	ld (hl),e			;4792
L_4793:
	dec h			;4793
	inc hl			;4794
	ret			;4795
L_4796:
	call 00402h		;4796   ; -> nucleo vram_dir_escribe
	ld a,(00007h)		;4799
	ld c,a			;479c
	ld hl,0a000h		;479d
	ld de,00b00h		;47a0
pon_pares:		; Escribe por el puerto C bytes hechos de dos nibbles de HL (alto, bajo), DE veces
	ld a,(hl)			;47a3   ; el nibble alto
	add a,a			;47a4   ; * 16
	add a,a			;47a5
	add a,a			;47a6
	add a,a			;47a7
	inc hl			;47a8   ; el siguiente
	or (hl)			;47a9   ; con el bajo
	inc hl			;47aa
	out (c),a		;47ab   ; al VDP
	dec de			;47ad   ; DE veces
	ld a,e			;47ae   ; DE a cero?
	or d			;47af
	jr nz,pon_pares		;47b0
	ret			;47b2
borra_patrones:		; 0xA000-0xB5FF a cero y la palabra de 0x47EA
	ld hl,0a000h		;47b3   ; 0xA000...
	ld de,0a001h		;47b6
	ld (hl),000h		;47b9
	ld bc,015ffh		;47bb   ; ...0x1600 bytes a cero
	ldir		;47be
	call L_47EA		;47c0   ; la palabra
letras_sprite:		; Lista de letras (0xFF fin): cada una (menos 4) en 4 patrones de sprite de 0xA300 (arriba izquierda, derecha, abajo...)
	ld a,(hl)			;47c3   ; la letra
	cp 0ffh		;47c4
	ret z			;47c6   ; 0xFF: fin
	sub 004h		;47c7   ; - 4
	inc hl			;47c9
	ld de,0a300h		;47ca   ; los patrones de 0xA300...
	call 0032eh		;47cd   ; -> nucleo suma_a_de | ...+ la letra
	ld bc,00000h		;47d0   ; arriba a la izquierda
	call pon_letra_sprite		;47d3
	ld bc,00008h		;47d6   ; arriba a la derecha
	call pon_letra_sprite		;47d9
	ld bc,00800h		;47dc   ; abajo a la izquierda
	call pon_letra_sprite		;47df
	ld bc,00808h		;47e2   ; abajo a la derecha
	call pon_letra_sprite		;47e5
	jr letras_sprite		;47e8
L_47EA:
	ld a,(0c93ah)		;47ea   ; A = la entrada (palabra_de_tabla)
	ld hl,04ac7h		;47ed   ; HL = la tabla de palabras (palabra_de_tabla)
	call 0033dh		;47f0   ; -> nucleo palabra_de_tabla
	ld a,(0c80eh)		;47f3   ; A = la entrada (palabra_de_tabla)
	call 0033dh		;47f6   ; -> nucleo palabra_de_tabla
	ret			;47f9
pon_letra_sprite:		; Una letra (8 x 8) de la tabla de 0x4927 en el patron DE + BC; la letra 0 (o negativa) no se pone
	push de			;47fa
	ex de,hl			;47fb   ; DE + BC: el sitio
	add hl,bc			;47fc
	ex de,hl			;47fd
	ld a,(hl)			;47fe   ; la letra
	inc hl			;47ff
	push hl			;4800
	dec a			;4801   ; 0: nada
	jp m,L_4828		;4802
	ld l,a			;4805   ; (letra - 1) * 8
	ld h,000h		;4806
	add hl,hl			;4808
	add hl,hl			;4809
	add hl,hl			;480a
	ld bc,04927h		;480b   ; en la tabla de 0x4927
	add hl,bc			;480e
	ex de,hl			;480f
	ld c,008h		;4810   ; 8 bytes
L_4812:
	ld a,(de)			;4812
	ld b,008h		;4813
L_4815:
	add a,a			;4815
	jr nc,siguiente_patron		;4816
	ld (hl),001h		;4818
siguiente_patron:		; HL a la fila siguiente del patron (8 atras y...)
	inc hl			;481a
	djnz L_4815		;481b   ; B veces
	ld a,0f8h		;481d   ; - 8
	add a,l			;481f
	ld l,a			;4820
	jr nc,L_4824		;4821
	inc h			;4823
L_4824:
	inc de			;4824
	dec c			;4825
	jr nz,L_4812		;4826
L_4828:
	pop hl			;4828
	pop de			;4829
	ret			;482a
L_482B:
	ld hl,0a100h		;482b
	ld bc,01400h		;482e
L_4831:
	ld a,(hl)			;4831
	cp d			;4832
	jr nz,L_4836		;4833
	ld (hl),e			;4835
L_4836:
	inc hl			;4836   ; el siguiente
	dec bc			;4837   ; uno menos
	ld a,b			;4838
	or c			;4839
	jr nz,L_4831		;483a   ; hasta el final
	ret			;483c
L_483D:
	ld hl,020a0h		;483d   ; HL = desde (x, y) (copia_hmmm)
	ld de,02020h		;4840   ; DE = a (x, y) (copia_hmmm)
	ld bc,0c008h		;4843   ; BC = ancho x alto (copia_hmmm)
	ld a,001h		;4846   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;4848   ; -> nucleo copia_hmmm
	ret			;484b
rotulo:		; Borra la franja del rotulo y escribe el de la parte 0xC93A (cadena de la tabla 0x48A6, x de 0x491F) con barrido
	call L_633F		;484c   ; prepara
	ld hl,020a0h		;484f   ; HL = desde (x, y) (copia_hmmm)
	ld de,02090h		;4852   ; DE = a (x, y) (copia_hmmm)
	ld bc,0c008h		;4855   ; BC = ancho x alto (copia_hmmm)
	ld a,005h		;4858   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;485a   ; -> nucleo copia_hmmm
	ld hl,02098h		;485d   ; la franja...
	ld bc,0c008h		;4860   ; ...0xC0 x 8...
	ld d,001h		;4863   ; D = pagina (rect_lleno)
	xor a			;4865   ; A = byte de color (rect_lleno)
	call 006c3h		;4866   ; -> nucleo rect_lleno | a cero
	ld a,(0c93ah)		;4869   ; A = la entrada (byte_de_tabla)
	ld hl,0491fh		;486c   ; HL = la tabla de bytes (byte_de_tabla)
	call 00348h		;486f   ; -> nucleo byte_de_tabla | la x del rotulo
	ld d,a			;4872   ; D = la x
	ld e,098h		;4873   ; y = 0x98
	ld a,(0c93ah)		;4875   ; A = la entrada (palabra_de_tabla)
	ld hl,048a6h		;4878   ; HL = la tabla de palabras (palabra_de_tabla)
	call 0033dh		;487b   ; -> nucleo palabra_de_tabla | la cadena
	ld bc,00100h		;487e
	ld a,001h		;4881
	call 014c8h		;4883   ; -> nucleo cadena_c | escrita
	ld hl,02098h		;4886   ; HL = desde (x, y) (copia_lmmm)
	ld de,02090h		;4889   ; DE = a (x, y) (copia_lmmm)
	ld bc,0c008h		;488c   ; BC = ancho x alto (copia_lmmm)
	ld a,058h		;488f   ; A = paginas y operacion logica (copia_lmmm)
	call 00743h		;4891   ; -> nucleo copia_lmmm
	ld hl,02090h		;4894   ; HL = desde (x, y) (copia_hmmm)
	ld de,02020h		;4897   ; DE = a (x, y) (copia_hmmm)
	ld bc,0c008h		;489a   ; BC = ancho x alto (copia_hmmm)
	ld a,001h		;489d   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;489f   ; -> nucleo copia_hmmm
	call L_634B		;48a2
	ret			;48a5

; ----------------------------------------------------------------------
; DATOS textos_rotulos: Rotulos de la presentacion: tabla de punteros (0x48A6)
;   a cadenas acabadas en 0xFF, la tabla de x (0x491F), las letras de sprite
;   (0x4927, 8 bytes cada una) y los textos de 0x4AC7 y 0x4C44 (el aviso de
;   falta de cartucho)
;   0x48a6..0x4dfb  (1365 bytes)
DATA_textos_rotulos:
	defb 0b6h,048h,0beh,048h,0c7h,048h,0d7h,048h,0e8h,048h,0f7h,048h,004h,049h,011h,049h	; 48a6  .H.H.H.H.H.H.I.I
	defb 069h,06bh,068h,05dh,06eh,05ch,05eh,0ffh,069h,065h,05ah,067h,067h,062h,067h,060h	; 48b6  ikh]n\^.ieZggbg`
	defb 0ffh,066h,05eh,05ch,061h,05ah,067h,062h,05ch,0feh,05dh,05eh,06ch,062h,060h,067h	; 48c6  .f^\aZgb\.]^lb`g
	defb 0ffh,05ch,061h,05ah,06bh,05ah,05ch,06dh,05eh,06bh,0feh,05dh,05eh,06ch,062h,060h	; 48d6  .\aZkZ\m^k.]^lb`
	defb 067h,0ffh,06ch,072h,06ch,06dh,05eh,066h,0feh,069h,06bh,068h,060h,06bh,05ah,066h	; 48e6  g.lrlm^f.ikh`kZf
	defb 0ffh,060h,05ah,066h,05eh,0feh,069h,06bh,068h,060h,06bh,05ah,066h,0ffh,06ch,068h	; 48f6  .`Zf^.ikh`kZf.lh
	defb 06eh,067h,05dh,0feh,05eh,05fh,05fh,05eh,05ch,06dh,0ffh,066h,06eh,06ch,062h,05ch	; 4906  ng].^__^\m.fnlb\
	defb 0feh,05ch,068h,066h,069h,068h,06ch,05eh,0ffh,064h,060h,044h,040h,048h,050h,050h	; 4916  .\hfihl^.d`D@HPP
	defb 04ch,00eh,01fh,01bh,01bh,033h,033h,033h,063h,07fh,07fh,0c3h,0c3h,0c3h,083h,083h	; 4926  L....333c.......
	defb 083h,03eh,03fh,033h,033h,063h,066h,07eh,07ch,0fch,0ceh,0c6h,0c6h,086h,08eh,0fch	; 4936  .>?33cf~|.......
	defb 0f8h,01eh,03fh,033h,063h,060h,060h,0c0h,0c0h,0c0h,0c0h,080h,08ch,08ch,098h,0f8h	; 4946  ..?3c``.........
	defb 0f0h,03ch,03eh,036h,033h,063h,063h,063h,063h,0c3h,0c6h,0c6h,0c6h,08ch,09ch,0f8h	; 4956  .<>63cccc.......
	defb 0e0h,03fh,03fh,030h,030h,060h,060h,060h,07ch,0fch,0c0h,0c0h,0c0h,080h,080h,0f8h	; 4966  .??00```|.......
	defb 0f8h,03fh,03fh,030h,030h,060h,060h,060h,07ch,0fch,0c0h,0c0h,0c0h,080h,080h,080h	; 4976  .??00```|.......
	defb 080h,01eh,03fh,033h,063h,060h,060h,0c0h,0c0h,0c0h,0deh,086h,08ch,08ch,098h,0f8h	; 4986  ..?3c``.........
	defb 0f0h,063h,063h,063h,063h,0c6h,0c6h,0c6h,0feh,0fch,08ch,08ch,08ch,018h,018h,018h	; 4996  .cccc...........
	defb 018h,00ch,00ch,00ch,00ch,018h,018h,018h,018h,030h,030h,030h,030h,060h,060h,060h	; 49a6  .........0000```
	defb 060h,003h,003h,003h,003h,006h,006h,006h,006h,00ch,00ch,00ch,00ch,098h,098h,0f8h	; 49b6  `...............
	defb 0f0h,063h,063h,066h,066h,0cch,0cch,0d8h,0f8h,0f0h,0b0h,0b0h,098h,018h,018h,00ch	; 49c6  .ccff...........
	defb 00ch,0c7h,0c7h,0c7h,0cfh,0ceh,0deh,0d6h,0f6h,06ch,06ch,04ch,04ch,018h,018h,018h	; 49d6  .........llLL...
	defb 018h,063h,063h,063h,063h,0e6h,0e6h,0e6h,0e6h,0ach,0ach,0ach,0ach,038h,038h,038h	; 49e6  .cccc........888
	defb 038h,01eh,03fh,033h,063h,063h,063h,0c6h,0c6h,0c6h,0c6h,08ch,08ch,08ch,098h,0f8h	; 49f6  8.?3ccc.........
	defb 0f0h,03eh,03fh,033h,033h,063h,063h,066h,07ch,0fch,0c6h,0c6h,0c6h,08ch,08ch,08fh	; 4a06  .>?33ccf|.......
	defb 087h,00eh,01fh,03bh,031h,030h,030h,030h,018h,018h,00ch,00ch,00ch,00ch,09ch,0f8h	; 4a16  ....1000........
	defb 0f0h,07fh,07fh,018h,018h,018h,030h,030h,030h,030h,060h,060h,060h,060h,0c0h,0c0h	; 4a26  ......0000````..
	defb 0c0h,063h,063h,063h,063h,0c6h,0c6h,0c6h,0c6h,08ch,08ch,08ch,08ch,018h,018h,0f8h	; 4a36  .cccc...........
	defb 0f0h,001h,001h,001h,001h,001h,003h,003h,003h,09bh,09bh,09bh,09bh,0b6h,036h,036h	; 4a46  ..............66
	defb 06ch,003h,003h,006h,006h,007h,007h,007h,007h,06ch,06ch,0d8h,0d8h,0f8h,0f0h,070h	; 4a56  l........ll....p
	defb 070h,001h,001h,001h,000h,000h,000h,000h,000h,083h,083h,086h,0c6h,0cch,0cch,078h	; 4a66  p..............x
	defb 078h,070h,030h,060h,060h,060h,0c0h,0c0h,0c0h,03fh,03fh,007h,006h,00eh,00ch,01ch	; 4a76  xp0```...??.....
	defb 018h,038h,030h,070h,060h,0e0h,0c0h,0fch,0fch,000h,000h,000h,000h,000h,001h,001h	; 4a86  .80p`...........
	defb 001h,000h,000h,000h,000h,001h,001h,001h,001h,000h,000h,001h,001h,001h,001h,001h	; 4a96  ................
	defb 000h,001h,001h,001h,001h,003h,003h,003h,003h,000h,000h,000h,000h,001h,001h,001h	; 4aa6  ................
	defb 000h,001h,001h,001h,001h,003h,003h,003h,001h,000h,000h,000h,000h,000h,000h,001h	; 4ab6  ................
	defb 001h,0d7h,04ah,0dbh,04ah,0e1h,04ah,0e5h,04ah,0ebh,04ah,0efh,04ah,0f5h,04ah,0f9h	; 4ac6  ..J.J.J.J.J.J.J.
	defb 04ah,077h,04bh,0ffh,0ffh,0fdh,04ah,03fh,04bh,0ffh,0ffh,089h,04ch,0ffh,0ffh,012h	; 4ad6  JwK...J?K...L...
	defb 04dh,0d0h,04ch,0ffh,0ffh,0b4h,04bh,0ffh,0ffh,0f6h,04bh,038h,04ch,0ffh,0ffh,068h	; 4ae6  M.L...K...K8L..h
	defb 04dh,0ffh,0ffh,0afh,04dh,0ffh,0ffh,043h,029h,02ah,000h,02bh,04bh,000h,01bh,030h	; 4af6  M...M..C)*.+K..0
	defb 01ch,053h,000h,01fh,032h,020h,05dh,000h,00fh,031h,010h,065h,000h,011h,000h,012h	; 4b06  .S..2 ]..1.e....
	defb 06dh,000h,00fh,031h,010h,075h,000h,011h,000h,012h,07dh,000h,015h,031h,016h,085h	; 4b16  m..1.u....}..1..
	defb 000h,01bh,030h,01ch,094h,000h,01bh,030h,01ch,09fh,000h,00fh,031h,010h,0a9h,000h	; 4b26  ..0....0....1...
	defb 021h,000h,022h,0b1h,000h,001h,02eh,002h,0ffh,048h,000h,00fh,031h,010h,050h,000h	; 4b36  !."......H..1.P.
	defb 011h,000h,012h,058h,000h,007h,02fh,008h,062h,000h,009h,02fh,00ah,06ah,000h,01bh	; 4b46  ...X../.b../.j..
	defb 030h,01ch,07ah,000h,015h,031h,016h,084h,000h,01bh,030h,01ch,08ch,000h,013h,032h	; 4b56  0.z..1....0....2
	defb 014h,094h,000h,011h,000h,012h,09eh,02fh,017h,013h,018h,0a8h,000h,001h,02eh,002h	; 4b66  ......./........
	defb 0ffh,03fh,029h,02ah,000h,02bh,048h,000h,023h,033h,024h,052h,000h,021h,000h,022h	; 4b76  .?)*.+H.#3$R.!."
	defb 05ah,000h,001h,02eh,002h,066h,000h,015h,031h,016h,06eh,000h,001h,02eh,002h,080h	; 4b86  Z....f..1.n.....
	defb 000h,00fh,031h,010h,089h,000h,001h,02eh,002h,094h,000h,01dh,02fh,01eh,0a0h,000h	; 4b96  ..1........./...
	defb 023h,033h,024h,0aah,000h,015h,031h,016h,0b2h,000h,011h,000h,012h,0ffh,044h,000h	; 4ba6  #3$...1.......D.
	defb 00fh,031h,010h,04ch,000h,011h,000h,012h,054h,000h,007h,02fh,008h,05eh,000h,009h	; 4bb6  .1.L....T../.^..
	defb 02fh,00ah,066h,000h,01bh,030h,01ch,074h,000h,01fh,032h,020h,07eh,000h,00fh,031h	; 4bc6  /.f..0.t..2 ~..1
	defb 010h,086h,000h,011h,000h,012h,08eh,000h,01bh,030h,01ch,096h,000h,02ch,034h,02dh	; 4bd6  .........0...,4-
	defb 09eh,000h,001h,02eh,002h,0aah,000h,015h,031h,016h,0b2h,000h,011h,000h,012h,0ffh	; 4be6  ........1.......
	defb 03eh,000h,021h,000h,022h,046h,000h,01bh,030h,01ch,04eh,000h,01fh,032h,020h,058h	; 4bf6  >.!."F..0.N..2 X
	defb 000h,00fh,031h,010h,060h,000h,011h,000h,012h,06ah,029h,02ah,000h,02bh,072h,000h	; 4c06  ..1.`....j)*.+r.
	defb 001h,02eh,002h,083h,000h,001h,02eh,002h,08eh,000h,007h,02fh,008h,098h,000h,001h	; 4c16  .........../....
	defb 02eh,002h,0a4h,000h,005h,030h,006h,0aeh,000h,00fh,031h,010h,0b6h,000h,011h,000h	; 4c26  .....0....1.....
	defb 012h,0ffh,031h,000h,021h,000h,022h,039h,000h,01bh,030h,01ch,044h,02fh,017h,013h	; 4c36  ..1.!."9..0.D/..
	defb 018h,04dh,000h,01bh,030h,01ch,057h,000h,00fh,031h,010h,05fh,000h,011h,000h,012h	; 4c46  .M..0.W..1._....
	defb 067h,000h,01dh,02fh,01eh,072h,000h,01bh,030h,01ch,080h,000h,011h,000h,012h,087h	; 4c56  g../.r..0.......
	defb 000h,01fh,032h,020h,091h,000h,00fh,031h,010h,098h,000h,011h,000h,012h,0a2h,02fh	; 4c66  ..2 ...1......./
	defb 017h,013h,018h,0abh,000h,01bh,030h,01ch,0b4h,000h,021h,000h,022h,0bch,000h,01bh	; 4c76  ......0...!."...
	defb 030h,01ch,0ffh,03bh,02fh,017h,013h,018h,044h,000h,001h,02eh,002h,04eh,000h,01fh	; 4c86  0.../...D....N..
	defb 032h,020h,056h,000h,001h,02eh,002h,060h,000h,01fh,032h,020h,06ah,000h,00fh,031h	; 4c96  2 V....`..2 j..1
	defb 010h,072h,000h,011h,000h,012h,07eh,000h,01fh,032h,020h,086h,000h,001h,02eh,002h	; 4ca6  .r....~..2 .....
	defb 092h,000h,015h,031h,016h,09ch,000h,023h,033h,024h,0a4h,000h,01dh,02fh,01eh,0aeh	; 4cb6  ...1...#3$.../..
	defb 000h,001h,02eh,002h,0b7h,000h,011h,000h,012h,0ffh,040h,000h,015h,031h,016h,049h	; 4cc6  ..........@..1.I
	defb 000h,001h,02eh,002h,055h,029h,02ah,000h,02bh,05dh,000h,01bh,030h,01ch,06dh,029h	; 4cd6  ....U)*.+]..0.m)
	defb 02ah,000h,02bh,075h,000h,01bh,030h,01ch,07dh,000h,01fh,032h,020h,087h,000h,00fh	; 4ce6  *.+u..0.}..2 ...
	defb 031h,010h,08fh,000h,011h,000h,012h,099h,02fh,017h,013h,018h,0a3h,000h,01bh,030h	; 4cf6  1......./......0
	defb 01ch,0ach,000h,021h,000h,022h,0b4h,000h,01bh,030h,01ch,0ffh,02eh,000h,021h,000h	; 4d06  ...!."...0....!.
	defb 022h,036h,000h,01bh,030h,01ch,042h,02fh,017h,013h,018h,04ah,000h,011h,000h,012h	; 4d16  "6..0.B/...J....
	defb 052h,000h,00fh,031h,010h,05ah,000h,001h,02eh,002h,065h,000h,01dh,02fh,01eh,071h	; 4d26  R..1.Z....e../.q
	defb 000h,023h,033h,024h,080h,000h,015h,031h,016h,088h,000h,011h,000h,012h,090h,000h	; 4d36  .#3$...1........
	defb 019h,031h,01ah,09ah,000h,01bh,030h,01ch,0a2h,000h,01fh,032h,020h,0ach,000h,00fh	; 4d46  .1....0....2 ...
	defb 031h,010h,0b4h,000h,011h,000h,012h,0bch,000h,021h,000h,022h,0c4h,000h,001h,02eh	; 4d56  1........!."....
	defb 002h,0ffh,03ah,000h,015h,031h,016h,043h,000h,001h,02eh,002h,04dh,000h,02ch,034h	; 4d66  ..:..1.C....M.,4
	defb 02dh,057h,000h,023h,033h,024h,061h,000h,00fh,031h,010h,069h,000h,011h,000h,012h	; 4d76  -W.#3$a..1.i....
	defb 071h,000h,015h,031h,016h,079h,000h,01bh,030h,01ch,089h,000h,023h,033h,024h,092h	; 4d86  q..1.y..0...#3$.
	defb 000h,009h,02fh,00ah,09ch,000h,00fh,031h,010h,0a4h,000h,001h,02eh,002h,0aeh,000h	; 4d96  ../....1........
	defb 01dh,02fh,01eh,0b8h,000h,001h,02eh,002h,0ffh,033h,02fh,017h,013h,018h,03ch,000h	; 4da6  ./.......3/...<.
	defb 001h,02eh,002h,046h,000h,01fh,032h,020h,050h,000h,001h,02eh,002h,05ch,000h,00fh	; 4db6  ...F..2 P....\..
	defb 031h,010h,064h,000h,011h,000h,012h,06ch,000h,01dh,02fh,01eh,076h,000h,01bh,030h	; 4dc6  1.d....l../.v..0
	defb 01ch,085h,000h,011h,000h,012h,08eh,000h,015h,031h,016h,098h,000h,001h,02eh,002h	; 4dd6  .........1......
	defb 0a4h,000h,01dh,02fh,01eh,0aeh,000h,011h,000h,012h,0b7h,000h,015h,031h,016h,0c1h	; 4de6  .../.........1..
	defb 000h,01bh,030h,01ch,0ffh	; 4df6

; ======================================================================
; CODIGO 0x4dfb..0x4e1b  (32 bytes)
; ======================================================================


L_4DFB:
	xor a			;4dfb
	ld (0c805h),a		;4dfc   ; 0xC805 paso_cuadro = A (1: paso un cuadro (la interrupcion lo pone))
	ld (0c817h),a		;4dff   ; 0xC817 fin_presentacion = A (distinto de 0: acaba la presentacion)
	call 0035ch		;4e02   ; -> nucleo lee_mandos
	call L_4E15		;4e05
L_4E08:
	ld a,(0c805h)		;4e08   ; A = 0xC805 paso_cuadro (1: paso un cuadro (la interrupcion lo pone))
	and a			;4e0b
	jr z,L_4E08		;4e0c
	ld a,(0c817h)		;4e0e   ; A = 0xC817 fin_presentacion (distinto de 0: acaba la presentacion)
	and a			;4e11
	ret nz			;4e12
	jr L_4DFB		;4e13
L_4E15:
	ld a,(0c800h)		;4e15   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;4e18   ; -> nucleo salta_tabla | salta segun el estado (tabla de detras)

; ----------------------------------------------------------------------
; DATOS saltos_4E1B: Tabla de saltos (5 destinos de codigo), tras el call de
;   0x4E18
;   0x4e1b..0x4e25  (10 bytes)
DATA_saltos_4E1B:
	defw 04e25h,04e9dh,04ebch,04f13h,04f8ch	; 4e1b

; ======================================================================
; CODIGO 0x4e25..0x4efd  (216 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  El nombre del jugador: rejilla de letras  =====
; ----------------------------------------------------------------------
nombre_prepara:		; Pantalla del nombre: fuente pintada en tres colores, los dos marcos (0x5096, 0x505F), los textos de la cabecera y de la rejilla, cursor a 0 y el nombre vacio (0xDD11 = 7 x 0xFF... )
	call 0047fh		;4e25   ; -> nucleo pantalla_off | pantalla apagada
	xor a			;4e28   ; A = el color del borde (color_borde)
	call 004a4h		;4e29   ; -> nucleo color_borde
	call 00450h		;4e2c   ; -> nucleo limpia_pantalla | la pagina 0 a negro
	call 00eb0h		;4e2f   ; -> nucleo paleta_eb7 | paleta
	call 01631h		;4e32   ; -> nucleo fuente_pintada | la fuente pintada en la VRAM en tres colores
	call L_5096		;4e35   ; un marco
	call L_505F		;4e38   ; el otro
	ld hl,050bdh		;4e3b   ; "ENTRY YOUR NAME"...
	ld de,04858h		;4e3e   ; ...en (0x58, 0x48)
	ld a,002h		;4e41
	ld (0c802h),a		;4e43   ; 0xC802 hoja_bloques = A (que hoja de bloques de 8 x 8 (tabla 0x0BB9))
	call L_53ED		;4e46   ; escrito con letras pintadas
	ld hl,050e7h		;4e49   ; la rejilla de letras...
	ld de,08858h		;4e4c   ; ...en (0x58, 0x88)
	call L_53ED		;4e4f
	ld hl,0515bh		;4e52   ; la fila de END y las flechas
	ld de,08894h		;4e55   ; en (0x94, 0x88)
	call L_53F1		;4e58
	ld a,004h		;4e5b
	ld (0c802h),a		;4e5d   ; 0xC802 hoja_bloques = A (que hoja de bloques de 8 x 8 (tabla 0x0BB9))
	ld hl,05155h		;4e60   ; la otra parte
	ld de,08838h		;4e63
	call L_53F1		;4e66
	ld a,004h		;4e69
	ld (0c802h),a		;4e6b   ; 0xC802 hoja_bloques = A (que hoja de bloques de 8 x 8 (tabla 0x0BB9))
	ld hl,0515fh		;4e6e   ; el nombre que trae por defecto...
	ld de,03c28h		;4e71   ; ...en (0x28, 0x3C)
	call L_53F1		;4e74
	xor a			;4e77   ; cursor a la casilla 0
	ld (0c819h),a		;4e78
	ld (0c81ch),a		;4e7b
	ld l,a			;4e7e   ; fila y columna a 0
	ld h,a			;4e7f
	ld (0c81ah),hl		;4e80
	ld (0c81ch),a		;4e83
	ld hl,0dd11h		;4e86   ; HL apunta a 0xDD11 nombre_jugador (el nombre del jugador (orden de texto 0x04), acabado en 0xFF)
	ld b,007h		;4e89   ; 7 letras...
	ld a,0ffh		;4e8b   ; ...de 0xFF: el nombre vacio
rellena_y_empieza:		; Rellena B bytes con A; pone el cursor; con sprites, pantalla encendida y al estado siguiente
	ld (hl),a			;4e8d   ; el byte
	inc hl			;4e8e
	djnz rellena_y_empieza		;4e8f   ; B veces
	call cursor_pon		;4e91   ; el cursor
	call 00499h		;4e94   ; -> nucleo sprites_on | con sprites
	call 00473h		;4e97   ; -> nucleo pantalla_on | pantalla encendida
	jp 00c5bh		;4e9a   ; -> nucleo estado_siguiente | al estado siguiente
nombre_cuadro:		; Un cuadro de la pantalla del nombre: mueve el cursor (0x52F5) y, si cambio de casilla, lo redibuja (0x4F97, 0x4FD6)
	ld hl,0c807h		;4e9d   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	inc (hl)			;4ea0   ; un cuadro mas
	ld a,(0c819h)		;4ea1   ; la casilla de antes
	push af			;4ea4
	call cursor_mueve		;4ea5   ; mueve
	pop af			;4ea8
	ld hl,0c819h		;4ea9   ; la de ahora
	cp (hl)			;4eac
	jr z,L_4EB5		;4ead   ; la misma: nada
	call cursor_borra		;4eaf   ; borra el cursor viejo
	call cursor_pon		;4eb2   ; pone el nuevo
L_4EB5:
	call L_5191		;4eb5
	call L_4FAD		;4eb8
	ret			;4ebb
L_4EBC:
	call 0048eh		;4ebc   ; -> nucleo sprites_off
	call L_507C		;4ebf
	xor a			;4ec2
	ld (0c81dh),a		;4ec3
	ld (0c81eh),a		;4ec6
	ld a,008h		;4ec9
	ld (0c807h),a		;4ecb   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	call L_4ED4		;4ece
	jp 00c5bh		;4ed1   ; -> nucleo estado_siguiente
L_4ED4:
	ld hl,0dd11h		;4ed4   ; HL apunta a 0xDD11 nombre_jugador (el nombre del jugador (orden de texto 0x04), acabado en 0xFF)
	ld de,0c820h		;4ed7
	ld b,000h		;4eda
copia_hasta_ff:		; Copia de HL a DE hasta 0xFF (B = cuantos)
	ld a,(hl)			;4edc   ; el byte
	cp 0ffh		;4edd
	jr z,nombre_por_defecto		;4edf   ; fin
	ld (de),a			;4ee1   ; se copia
	inc de			;4ee2
	inc hl			;4ee3
	inc b			;4ee4   ; uno mas
	jr copia_hasta_ff		;4ee5
nombre_por_defecto:		; Si el nombre quedo vacio (B = 0), se pone el de 0x4F02 (17 bytes)
	ld a,b			;4ee7   ; cuantas letras
	and a			;4ee8
	jr z,L_4EF4		;4ee9
	ld hl,04f02h		;4eeb   ; el de por defecto
	ld bc,00011h		;4eee   ; 17 bytes
	ldir		;4ef1
	ret			;4ef3
L_4EF4:
	ld hl,04efdh		;4ef4
	ld bc,00016h		;4ef7
	ldir		;4efa
	ret			;4efc

; ----------------------------------------------------------------------
; DATOS nombre_defecto: El nombre que se pone si se deja vacio (0x4F02, 17
;   bytes) y la cadena de 0x4EFD
;   0x4efd..0x4f13  (22 bytes)
DATA_nombre_defecto:
	defb 0b1h,0fch,0d2h,0abh,0d8h,0e7h,0b6h,0ech,0beh,0fch,0ffh,000h,087h,076h,09eh,07bh	; 4efd  .............v.{
	defb 07fh,092h,07fh,083h,0ffh,000h	; 4f0d

; ======================================================================
; CODIGO 0x4f13..0x4f78  (101 bytes)
; ======================================================================


L_4F13:
	xor a			;4f13
	ld (0ca10h),a		;4f14   ; 0xCA10 texto_estado = A (0 sin texto, 1 escribiendo, 2 orden)
	ld a,004h		;4f17
	call 01314h		;4f19   ; -> nucleo L_1314
	call L_4F55		;4f1c
	ld hl,04f78h		;4f1f   ; HL = los 11 bytes de la ventana y el texto (lee_ventana)
	call 00edch		;4f22   ; -> nucleo lee_ventana
	call 00f04h		;4f25   ; -> nucleo texto_empieza
L_4F28:
	call 00f51h		;4f28   ; -> nucleo texto_cuadro
	call 00227h		;4f2b   ; -> nucleo espera_cuadro
	ld a,(0ca10h)		;4f2e   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;4f31
	jr nz,L_4F28		;4f32
	ld hl,04f82h		;4f34   ; HL = los 11 bytes de la ventana y el texto (lee_ventana)
	call 00edch		;4f37   ; -> nucleo lee_ventana
	call 00f04h		;4f3a   ; -> nucleo texto_empieza
L_4F3D:
	call 00f51h		;4f3d   ; -> nucleo texto_cuadro
	call 00227h		;4f40   ; -> nucleo espera_cuadro
	ld a,(0ca10h)		;4f43   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;4f46
	jr nz,L_4F3D		;4f47
	xor a			;4f49
	call 01314h		;4f4a   ; -> nucleo L_1314
	ld a,0b4h		;4f4d
	ld (0c807h),a		;4f4f   ; 0xC807 cuenta_c807 = A (cuenta de 16 bits que baja (cuenta_c807))
	jp 00c5bh		;4f52   ; -> nucleo estado_siguiente
L_4F55:
	ld hl,0c820h		;4f55
	ld b,000h		;4f58
ancho_cadena:		; Recorre la cadena (0xFF fin): 4 puntos por marca (0xFC/0xFD) y 8 por letra
	ld a,(hl)			;4f5a   ; la letra
	inc hl			;4f5b
	cp 0ffh		;4f5c   ; fin
	jr z,centra		;4f5e
	sub 0fch		;4f60   ; marca?
	cp 002h		;4f62
	ld a,004h		;4f64   ; 4
	jr c,L_4F6A		;4f66
	ld a,008h		;4f68   ; 8
L_4F6A:
	add a,b			;4f6a
	ld b,a			;4f6b
	jr ancho_cadena		;4f6c
centra:		; 0x4F79 = 0x80 - ancho / 2 (la x para que la cadena quede centrada)
	ld a,b			;4f6e   ; el ancho
	rrca			;4f6f   ; / 2
	sub 080h		;4f70   ; - 0x80...
	neg		;4f72   ; ...en positivo
	ld (04f79h),a		;4f74   ; escrito en el codigo de 0x4F78
	ret			;4f77

; ----------------------------------------------------------------------
; DATOS cadenas_centradas: Dos cadenas con su posicion (0x4F78 y 0x4F82); la x
;   de la primera (0x4F79) la escribe centra
;   0x4f78..0x4f8c  (20 bytes)
DATA_cadenas_centradas:
	defb 028h,000h,002h,001h,001h,080h,008h,008h,020h,0c8h,038h,060h,002h,001h,001h,080h	; 4f78  (....... .8`....
	defb 008h,008h,009h,04fh	; 4f88

; ======================================================================
; CODIGO 0x4f8c..0x50bd  (305 bytes)
; ======================================================================


L_4F8C:
	ld hl,0c807h		;4f8c   ; HL apunta a 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec (hl)			;4f8f   ; un cuadro menos de espera
	ret nz			;4f90   ; aun no
	ld a,001h		;4f91
	ld (0c817h),a		;4f93   ; 0xC817 fin_presentacion = A (distinto de 0: acaba la presentacion)
	ret			;4f96
cursor_borra:		; La casilla A sin el cursor (colores 1)
	push af			;4f97
	call sitio_especial		;4f98   ; donde esta
	pop af			;4f9b
	call L_4FA5		;4f9c   ; que letra es
	ld c,001h		;4f9f   ; colores 1
	call letra_ancha		;4fa1   ; pintada
	ret			;4fa4
L_4FA5:
	ld hl,05111h		;4fa5
	call 00329h		;4fa8   ; -> nucleo suma_a_hl
	ld a,(hl)			;4fab
	ret			;4fac
L_4FAD:
	ld hl,0d600h		;4fad
	ld a,(0c807h)		;4fb0   ; A = 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	and 020h		;4fb3
	ld a,03ah		;4fb5
	jr z,L_4FBB		;4fb7
	ld a,0d8h		;4fb9
L_4FBB:
	ld (hl),a			;4fbb
	inc hl			;4fbc
	ld a,(0c81ch)		;4fbd
	add a,a			;4fc0
	add a,a			;4fc1
	add a,a			;4fc2
	add a,058h		;4fc3
	ld (hl),a			;4fc5
	inc l			;4fc6
	ld (hl),000h		;4fc7
	ld hl,0d600h		;4fc9   ; HL = desde (RAM) (ram_a_vram)
	ld de,06e00h		;4fcc   ; DE = a (VRAM) (ram_a_vram)
	ld bc,00004h		;4fcf   ; BC = cuantos bytes (ram_a_vram)
	call 003e1h		;4fd2   ; -> nucleo ram_a_vram
	ret			;4fd5
cursor_pon:		; La casilla 0xC819 con el cursor (colores 2)
	ld a,(0c819h)		;4fd6   ; la casilla
	call sitio_especial		;4fd9   ; donde esta
	ld a,(0c819h)		;4fdc
	call L_4FA5		;4fdf   ; que letra es
	ld c,002h		;4fe2   ; colores 2
	call letra_ancha		;4fe4   ; pintada
	ret			;4fe7
sitio_especial:		; La posicion de END (0x41), de la flecha izquierda (0x42) o de la derecha (0x43) en la pantalla
	ld c,058h		;4fe8   ; la y
	cp 041h		;4fea   ; una letra: casilla_xy
	jr c,L_4FFA		;4fec
	ld de,08894h		;4fee   ; END en (0x94, 0x88)
	ret z			;4ff1
	cp 042h		;4ff2
	ld d,0a6h		;4ff4   ; la flecha izquierda: x = 0xA6
	ret z			;4ff6
	ld d,0b0h		;4ff7   ; la derecha: x = 0xB0
	ret			;4ff9
L_4FFA:
	ld b,000h		;4ffa
casilla_xy:		; De la casilla A (fila * 10 + columna) a la posicion del cursor en la pantalla
	inc b			;4ffc   ; decenas: B + 1 por cada 10
	sub 00ah		;4ffd   ; menos 10...
	jr nc,casilla_xy		;4fff   ; ...hasta pasarse
	add a,00ah		;5001   ; C = las unidades
	ld c,a			;5003   ; C = la columna
	ld a,b			;5004   ; B * 10...
	add a,a			;5005
	ld b,a			;5006   ; fila * 2...
	add a,a			;5007
	add a,a			;5008
	add a,b			;5009   ; ...* 5 = * 10
	add a,04eh		;500a   ; ...+ 0x4E: la y en la pantalla
	ld e,a			;500c   ; E = la y
	ld a,c			;500d   ; las unidades * 10
	add a,a			;500e
	ld c,a			;500f   ; columna * 2
	add a,a			;5010
	add a,a			;5011
	add a,c			;5012   ; * 10
	cp 032h		;5013   ; a partir de la 5...
	jr c,L_5019		;5015   ; primera mitad
	add a,00eh		;5017   ; ...14 puntos mas (el hueco entre las dos mitades)
L_5019:
	add a,048h		;5019
	ld d,a			;501b
	ret			;501c
letra_ancha:		; Algunas letras (0x5E) se pintan con tres piezas: la letra, 0x67 y 0x5D, 8 puntos mas abajo cada una
	cp 05eh		;501d   ; la letra 0x5E
	jr nz,letra_pintada		;501f
	push bc			;5021   ; se guardan
	push de			;5022
	call letra_pintada		;5023   ; su primera pieza
	pop de			;5026   ; de vuelta
	pop bc			;5027
	ld a,d			;5028   ; 8 lineas mas abajo
	add a,008h		;5029   ; 8 lineas mas abajo
	ld d,a			;502b
	ld a,067h		;502c   ; la pieza 0x67
	push bc			;502e
	push de			;502f
	call letra_pintada		;5030   ; la segunda
	pop de			;5033
	pop bc			;5034
	ld a,d			;5035   ; 8 mas
	add a,008h		;5036   ; 8 mas
	ld d,a			;5038
	ld a,05dh		;5039   ; la pieza 0x5D
letra_pintada:		; HL = la letra A en la fuente pintada (x = (A y 0x1F) * 8; y = (A y 0xE0) / 4 + 0xC0, 0x90 o 0x60 segun el color C)
	ld b,a			;503b
	and 01fh		;503c   ; columna
	add a,a			;503e
	add a,a			;503f
	add a,a			;5040
	ld h,a			;5041   ; H = x
	ld a,b			;5042   ; el bloque otra vez
	and 0e0h		;5043   ; fila
	rra			;5045   ; / 4: la y
	rra			;5046
	ld l,a			;5047   ; L = y dentro de la fuente
	dec c			;5048   ; color 1: la de y = 0xC0
	ld a,0c0h		;5049
	jr z,L_5054		;504b
	dec c			;504d   ; color 2: y = 0x90
	ld a,090h		;504e   ; color 2
	jr z,L_5054		;5050
	ld a,060h		;5052   ; color 3: y = 0x60
L_5054:
	add a,l			;5054
	ld l,a			;5055   ; HL = desde (x, y) (copia_hmmm)
	ld a,003h		;5056   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	ld bc,00808h		;5058   ; BC = ancho x alto (copia_hmmm)
	call 006ffh		;505b   ; -> nucleo copia_hmmm
	ret			;505e
L_505F:
	call L_507C		;505f
	ld hl,03050h		;5062
	ld bc,0a058h		;5065
	ld a,022h		;5068   ; A = byte de color (rect_lleno)
	ld d,000h		;506a   ; D = pagina (rect_lleno)
	call 006c3h		;506c   ; -> nucleo rect_lleno
	ld hl,03050h		;506f
	ld de,0a058h		;5072
	ld c,003h		;5075   ; C = color (marco)
	xor a			;5077   ; A = la pagina (marco)
	call 00644h		;5078   ; -> nucleo marco
	ret			;507b
L_507C:
	ld hl,03020h		;507c
	ld bc,0a028h		;507f
	ld a,022h		;5082   ; A = byte de color (rect_lleno)
	ld d,000h		;5084   ; D = pagina (rect_lleno)
	call 006c3h		;5086   ; -> nucleo rect_lleno
	ld hl,03020h		;5089
	ld de,0a028h		;508c
	ld c,003h		;508f   ; C = color (marco)
	xor a			;5091   ; A = la pagina (marco)
	call 00644h		;5092   ; -> nucleo marco
	ret			;5095
L_5096:
	xor a			;5096
	ld (0faf6h),a		;5097   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	ld hl,05171h		;509a   ; HL = desde (RAM) (ram_a_vram)
	ld de,07800h		;509d   ; DE = a (VRAM) (ram_a_vram)
	ld bc,00020h		;50a0   ; BC = cuantos bytes (ram_a_vram)
	call 003e1h		;50a3   ; -> nucleo ram_a_vram
	ld hl,06c00h		;50a6   ; HL = desde (vram_relleno)
	ld a,001h		;50a9   ; A = el byte (vram_relleno)
	ld bc,00020h		;50ab   ; BC = cuantos (vram_relleno)
	call 00c33h		;50ae   ; -> nucleo vram_relleno
	ld hl,06e00h		;50b1   ; HL = desde (vram_relleno)
	ld a,0d8h		;50b4   ; A = el byte (vram_relleno)
	ld bc,00080h		;50b6   ; BC = cuantos (vram_relleno)
	call 00c33h		;50b9   ; -> nucleo vram_relleno
	ret			;50bc

; ----------------------------------------------------------------------
; DATOS rejilla_letras: La pantalla del nombre: "ENTRY YOUR NAME" (0x50BD), la
;   rejilla de letras (0x50E7), END y las flechas (0x5155, 0x515B) y el nombre
;   de partida (0x515F)
;   0x50bd..0x5191  (212 bytes)
DATA_rejilla_letras:
	defb 0abh,0ach,0adh,0aeh,0afh,0f4h,0b0h,0b1h,0b2h,0b3h,0b4h,0f4h,0b5h,0b6h,0b7h,0b8h	; 50bd  ................
	defb 0b9h,0f4h,0bah,0bbh,0bch,0bdh,0beh,0f4h,0bfh,0c0h,0c1h,0c2h,0c3h,0f4h,0c4h,0c5h	; 50cd  ................
	defb 0c6h,0c7h,0c8h,0f4h,0c9h,0cah,0cbh,0cch,0cdh,0ffh,0ceh,0feh,0cfh,0feh,0d0h,0f4h	; 50dd  ................
	defb 0d1h,0d2h,0d3h,0d4h,0d5h,0f4h,0d6h,0d7h,0d8h,0feh,0feh,0f4h,0d9h,0dah,0dbh,0dch	; 50ed  ................
	defb 0ddh,0f4h,0deh,0feh,0dfh,0feh,0e0h,0f4h,0e1h,0feh,0fdh,0fch,0ech,0f4h,0feh,0feh	; 50fd  ................
	defb 0feh,0f9h,0f8h,0ffh,0abh,0ach,0adh,0aeh,0afh,0ceh,0feh,0cfh,0feh,0d0h,0b0h,0b1h	; 510d  ................
	defb 0b2h,0b3h,0b4h,0d1h,0d2h,0d3h,0d4h,0d5h,0b5h,0b6h,0b7h,0b8h,0b9h,0d6h,0d7h,0d8h	; 511d  ................
	defb 0feh,0feh,0bah,0bbh,0bch,0bdh,0beh,0d9h,0dah,0dbh,0dch,0ddh,0bfh,0c0h,0c1h,0c2h	; 512d  ................
	defb 0c3h,0deh,0feh,0dfh,0feh,0e0h,0c4h,0c5h,0c6h,0c7h,0c8h,0e1h,0feh,0fdh,0fch,0ech	; 513d  ................
	defb 0c9h,0cah,0cbh,0cch,0cdh,05eh,0f9h,0f8h,0e7h,0b6h,0ech,0beh,0fch,0ffh,05eh,067h	; 514d  .....^........^g
	defb 05dh,0ffh,0ech,05eh,067h,06dh,06bh,072h,0feh,072h,068h,06eh,06bh,0feh,067h,05ah	; 515d  ]..^gmkr.rhnk.gZ
	defb 066h,05eh,0ech,0ffh,000h,000h,000h,000h,000h,000h,0ffh,0ffh,000h,000h,000h,000h	; 516d  f^..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 517d  ................
	defb 000h,000h,000h,000h	; 518d

; ======================================================================
; CODIGO 0x5191..0x51d5  (68 bytes)
; ======================================================================


L_5191:
	ld a,(0c01ah)		;5191   ; A = 0xC01A recien_pulsado (lo que se acaba de pulsar (lee_mandos))
	bit 4,a		;5194
	jr nz,L_51CA		;5196
	bit 5,a		;5198
	jp nz,salta_especiales		;519a
	ret			;519d
salta_especiales:		; Avanza el nombre (0x51B3) mientras la letra sea de 4 (marca)
	call L_51B3		;519e   ; la siguiente
	call letra_especial		;51a1   ; que clase
	cp 004h		;51a4   ; 4: otra
	jr z,salta_especiales		;51a6
	ld hl,0c81ch		;51a8   ; 0xC81C...
	ld a,(hl)			;51ab
	and a			;51ac
	jr z,L_51B0		;51ad
	dec (hl)			;51af   ; ...uno menos
L_51B0:
	jp L_522D		;51b0
L_51B3:
	ld a,(0c81ch)		;51b3   ; A = lo que se suma a HL (suma_a_hl)
	ld c,a			;51b6
	ld hl,0dd11h		;51b7   ; HL apunta a 0xDD11 nombre_jugador (el nombre del jugador (orden de texto 0x04), acabado en 0xFF)
	call 00329h		;51ba   ; -> nucleo suma_a_hl
	ld e,l			;51bd
	ld d,h			;51be
	inc hl			;51bf
	ld a,006h		;51c0
	sub c			;51c2
	ld c,a			;51c3
	ld b,000h		;51c4
	ld a,(hl)			;51c6
	ldir		;51c7
	ret			;51c9
L_51CA:
	ld a,065h		;51ca   ; A = el sonido que se pide (pide_sonido)
	call 002f0h		;51cc   ; -> nucleo pide_sonido
	call L_5249		;51cf
	call 00333h		;51d2   ; -> nucleo salta_tabla

; ----------------------------------------------------------------------
; DATOS saltos_51D5: Tabla de saltos (5 destinos de codigo), tras el call de
;   0x51D2
;   0x51d5..0x51df  (10 bytes)
DATA_saltos_51D5:
	defw 051dfh,051fah,05203h,0520bh,0522ch	; 51d5

; ======================================================================
; CODIGO 0x51df..0x5226  (71 bytes)
; ======================================================================


L_51DF:
	ld a,(0c819h)		;51df
	call L_4FA5		;51e2
	ld c,a			;51e5
	ld hl,0dd11h		;51e6   ; HL apunta a 0xDD11 nombre_jugador (el nombre del jugador (orden de texto 0x04), acabado en 0xFF)
	ld de,0c81ch		;51e9
	ld a,(de)			;51ec   ; A = lo que se suma a HL (suma_a_hl)
	call 00329h		;51ed   ; -> nucleo suma_a_hl
	ld (hl),c			;51f0
	ld a,(de)			;51f1
	cp 005h		;51f2
	jr nc,$+57		;51f4
	inc a			;51f6
	ld (de),a			;51f7
	jr $+53		;51f8
nombre_mas:		; 0xC81C + 1 hasta 5
	ld hl,0c81ch		;51fa   ; la posicion
	ld a,(hl)			;51fd
	cp 005h		;51fe   ; 5: no mas
	ret nc			;5200
	inc (hl)			;5201   ; una mas
	ret			;5202
nombre_menos:		; 0xC81C - 1 hasta 0
	ld hl,0c81ch		;5203   ; la posicion
	ld a,(hl)			;5206
	and a			;5207   ; 0: no menos
	ret z			;5208
	dec (hl)			;5209   ; una menos
	ret			;520a
L_520B:
	ld a,078h		;520b   ; A = cuadros que se espera (espera_n)
	call 00233h		;520d   ; -> nucleo espera_n
	ld de,0dd11h		;5210   ; DE apunta a 0xDD11 nombre_jugador (el nombre del jugador (orden de texto 0x04), acabado en 0xFF)
	ld a,(de)			;5213
	inc a			;5214
	jp nz,00c5bh		;5215   ; -> nucleo estado_siguiente
	ld hl,05226h		;5218
	ld bc,00006h		;521b
	ldir		;521e
	call L_522D		;5220
	jp 00c5bh		;5223   ; -> nucleo estado_siguiente

; ----------------------------------------------------------------------
; DATOS tabla_5226: 6 bytes que lee 0x5218
;   0x5226..0x522c  (6 bytes)
DATA_tabla_5226:
	defb 0b1h,0fch,0d2h,0abh,0d8h,0ffh	; 5226

; ======================================================================
; CODIGO 0x522c..0x52d9  (173 bytes)
; ======================================================================


L_522C:
	ret			;522c
L_522D:
	ld hl,0dd11h		;522d   ; HL apunta a 0xDD11 nombre_jugador (el nombre del jugador (orden de texto 0x04), acabado en 0xFF)
	ld de,05838h		;5230
	ld b,006h		;5233
cadena_ancha:		; B letras de HL con letra_ancha, en color 2, una debajo de otra (8 lineas)
	ld a,(hl)			;5235   ; la letra
	inc hl			;5236   ; la siguiente
	ld c,002h		;5237   ; color 2
	push bc			;5239   ; se guardan
	push hl			;523a
	push de			;523b
	call letra_ancha		;523c   ; la pinta
	pop de			;523f   ; de vuelta
	pop hl			;5240
	pop bc			;5241
	ld a,d			;5242   ; 8 lineas mas abajo
	add a,008h		;5243   ; 8 lineas mas abajo
	ld d,a			;5245
	djnz cadena_ancha		;5246   ; B letras
	ret			;5248
L_5249:
	ld a,(0c819h)		;5249
	call L_4FA5		;524c
letra_especial:		; Las letras que se pintan distinto: 0x5E (tres piezas), 0xF8, 0xF9, 0xFD, 0xFC (marcas de sonoridad), 0xE1, 0xEC y 0xD9-0xE0; A = 0 para las normales
	cp 05eh		;524f   ; 0x5E
	jr z,L_5273		;5251   ; tres piezas
	cp 0f8h		;5253   ; 0xF8
	jr z,L_5282		;5255   ; una pieza
	cp 0f9h		;5257   ; 0xF9
	jr z,L_5276		;5259   ; una pieza
	cp 0fdh		;525b   ; 0xFD: marca
	jr z,L_52B7		;525d   ; marca
	cp 0fch		;525f   ; 0xFC: marca
	jr z,L_52B2		;5261   ; marca
	cp 0e1h		;5263   ; 0xE1
	jr z,L_529E		;5265   ; una pieza
	cp 0ech		;5267   ; 0xEC
	jr z,L_5296		;5269   ; una pieza
	sub 0d9h		;526b   ; 0xD9-0xE0
	cp 008h		;526d
	jr c,L_5296		;526f
	xor a			;5271   ; una normal: A = 0
	ret			;5272
L_5273:
	ld a,003h		;5273
	ret			;5275
L_5276:
	ld a,(0c81ch)		;5276
	and a			;5279
	jr z,L_527F		;527a
	ld a,002h		;527c
	ret			;527e
L_527F:
	ld a,004h		;527f
	ret			;5281
L_5282:
	ld a,(0c81ch)		;5282
	cp 005h		;5285
	jr z,L_527F		;5287
	ld hl,0dd11h		;5289   ; HL apunta a 0xDD11 nombre_jugador (el nombre del jugador (orden de texto 0x04), acabado en 0xFF)
	call 00329h		;528c   ; -> nucleo suma_a_hl
	ld a,(hl)			;528f
	inc a			;5290
	jr z,L_527F		;5291
	ld a,001h		;5293
	ret			;5295
L_5296:
	ld a,(0c81ch)		;5296
	and a			;5299
	jr z,L_527F		;529a
	xor a			;529c
	ret			;529d
L_529E:
	ld a,(0c81ch)		;529e
	and a			;52a1
	jr z,L_527F		;52a2
	dec a			;52a4   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,0dd11h		;52a5   ; HL apunta a 0xDD11 nombre_jugador (el nombre del jugador (orden de texto 0x04), acabado en 0xFF)
	call 00329h		;52a8   ; -> nucleo suma_a_hl
	ld a,(hl)			;52ab
	cp 0e1h		;52ac
	jr z,L_527F		;52ae
	xor a			;52b0
	ret			;52b1
L_52B2:
	ld de,052d9h		;52b2
	jr L_52BA		;52b5
L_52B7:
	ld de,052efh		;52b7
L_52BA:
	ld a,(0c81ch)		;52ba
	and a			;52bd
	jr z,L_527F		;52be
	dec a			;52c0   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,0dd11h		;52c1   ; HL apunta a 0xDD11 nombre_jugador (el nombre del jugador (orden de texto 0x04), acabado en 0xFF)
	call 00329h		;52c4   ; -> nucleo suma_a_hl
	ld c,(hl)			;52c7
	call busca_letra		;52c8
	jr c,L_527F		;52cb
	xor a			;52cd
	ret			;52ce
busca_letra:		; Busca C en la lista DE (0 fin): Z si esta, acarreo si no
	ld a,(de)			;52cf   ; el siguiente
	and a			;52d0
	scf			;52d1   ; 0: no esta
	ret z			;52d2
	inc de			;52d3
	cp c			;52d4   ; es la C?
	jr nz,busca_letra		;52d5
	xor a			;52d7   ; si: Z
	ret			;52d8

; ----------------------------------------------------------------------
; DATOS listas_letras: Dos listas de letras acabadas en 0 (0x52D9 y 0x52EF)
;   para busca_letra
;   0x52d9..0x52f5  (28 bytes)
DATA_listas_letras:
	defb 0adh,0b0h,0b1h,0b2h,0b3h,0b4h,0b5h,0b6h,0b7h,0b8h,0b9h,0bah,0bbh,0bch,0bdh,0beh	; 52d9  ................
	defb 0c4h,0c5h,0c6h,0c7h,0c8h,000h,0c4h,0c5h,0c6h,0c7h,0c8h,000h	; 52e9  ............

; ======================================================================
; CODIGO 0x52f5..0x543d  (328 bytes)
; ======================================================================


cursor_mueve:		; Mueve el cursor y repite mientras caiga en una casilla vacia (0xFE)
	call nombre_mueve		;52f5   ; mueve
	ld a,(0c819h)		;52f8   ; la casilla
	call L_4FA5		;52fb   ; su letra
	cp 0feh		;52fe   ; vacia?
	ret nz			;5300
	jr cursor_mueve		;5301   ; otra vez
nombre_mueve:		; Mueve el cursor de la rejilla de letras con las direcciones (sonido 0x64); en la fila 6, columnas 6-9 son END y las flechas
	ld a,(0c01ah)		;5303   ; lo recien pulsado
	ld c,a			;5306   ; C = lo pulsado
	bit 4,a		;5307   ; disparo A: fuera (lo mira quien llama)
	ret nz			;5309
	bit 5,a		;530a   ; disparo B: fuera
	ret nz			;530c
	and 00fh		;530d   ; una direccion...
	ld a,064h		;530f   ; ...suena el 0x64
	call nz,002f0h		;5311   ; -> nucleo pide_sonido
	bit 0,c		;5314   ; arriba
	call nz,cursor_arriba		;5316
	bit 1,c		;5319   ; abajo
	call nz,cursor_abajo		;531b
	bit 2,c		;531e   ; izquierda
	call nz,L_53D2		;5320
	bit 3,c		;5323   ; derecha
	call nz,cursor_derecha		;5325
	ld hl,(0c81ah)		;5328   ; la casilla (columna, fila)
	ld a,l			;532b
	cp 006h		;532c   ; fila 6?
	jr nz,casilla_de		;532e
	ld a,h			;5330   ; columna...
	cp 006h		;5331
	jr c,casilla_de		;5333   ; columnas 0-5 de la fila 6: letras
	cp 008h		;5335   ; 6-7: END (0x41), 8: flecha (0x42), 9: la otra (0x43)
	ld a,041h		;5337   ; 0x41: END
	jr c,L_5349		;5339
	ld a,042h		;533b   ; 0x42: la flecha izquierda
	jr z,L_5349		;533d
	inc a			;533f   ; 0x43: la derecha
	jr L_5349		;5340
casilla_de:		; A = fila * 10 + columna
	ld a,l			;5342
	add a,a			;5343   ; * 8...
	add a,a			;5344
	add a,a			;5345
	add a,l			;5346   ; ...+ 2 = * 10
	add a,l			;5347
	add a,h			;5348   ; + la columna
L_5349:
	ld (0c819h),a		;5349
	ret			;534c
cursor_arriba:		; Una fila mas arriba; de la primera a la ultima; desde las flechas a END
	ld hl,0c81ah		;534d   ; la fila
	ld a,(hl)			;5350
	cp 006h		;5351   ; la 6: otra cosa
	jr z,L_5385		;5353
	and a			;5355   ; la 0: a la 6
	jr nz,L_538C		;5356
	ld a,(0c81bh)		;5358   ; la columna
	cp 005h		;535b
	jr c,L_538C		;535d   ; menos de 5
	cp 008h		;535f
	jr c,L_536A		;5361   ; 5-7
	jr z,L_536F		;5363   ; 8
L_5365:
	ld hl,00906h		;5365
	jr L_5381		;5368
L_536A:
	ld hl,00606h		;536a
	jr L_5381		;536d
L_536F:
	ld hl,00806h		;536f
	jr L_5381		;5372
L_5374:
	ld hl,00406h		;5374
	jr L_5381		;5377
L_5379:
	ld hl,00500h		;5379
	jr L_5381		;537c
L_537E:
	ld hl,00505h		;537e
L_5381:
	ld (0c81ah),hl		;5381
	ret			;5384
L_5385:
	ld a,(0c81bh)		;5385
	cp 006h		;5388
	jr z,L_537E		;538a
L_538C:
	dec (hl)			;538c
	ret p			;538d
	ld (hl),006h		;538e
	ret			;5390
cursor_abajo:		; Una fila mas abajo; de la ultima a la primera; en la fila 6 salta a END
	ld hl,0c81ah		;5391   ; la fila
	ld a,(hl)			;5394
	cp 005h		;5395   ; menos de 5: baja
	jr c,L_53B4		;5397   ; la 5: a la 6
	jr z,cursor_abajo_fila6		;5399
	ld (hl),000h		;539b   ; la 6: a la 0
	ld a,(0c81bh)		;539d   ; la columna
	cp 006h		;53a0
	jr z,L_5379		;53a2
	ret			;53a4
cursor_abajo_fila6:		; Bajar desde la fila 5: segun la columna, a una letra, a END o a las flechas
	ld a,(0c81bh)		;53a5   ; la columna
	cp 005h		;53a8   ; menos de 5
	jr c,L_53B4		;53aa
	cp 008h		;53ac   ; 5-7
	jr c,L_536A		;53ae
	jr z,L_536F		;53b0   ; 8
	jr L_5365		;53b2
L_53B4:
	inc (hl)			;53b4
	ret			;53b5
cursor_derecha:		; Una columna a la derecha; en la fila 6 salta de END a las flechas
	ld hl,0c81bh		;53b6   ; la columna
	ld a,(hl)			;53b9
	ld a,(0c81ah)		;53ba   ; la fila
	cp 006h		;53bd   ; fila 6?
	jr nz,columna_mas		;53bf
	ld a,(hl)			;53c1
	cp 004h		;53c2   ; columna 4
	jr z,L_536A		;53c4
	cp 006h		;53c6   ; columna 6
	jr z,L_536F		;53c8
columna_mas:		; Columna + 1; de la 9 a la 0
	inc (hl)			;53ca   ; una mas
	ld a,(hl)			;53cb
	cp 00ah		;53cc   ; 10
	ret c			;53ce
	ld (hl),000h		;53cf   ; a la 0
	ret			;53d1
L_53D2:
	ld hl,0c81bh		;53d2   ; la fila
	ld a,(hl)			;53d5
	ld a,(0c81ah)		;53d6   ; la columna
	cp 006h		;53d9   ; fila 6?
	jr nz,L_53E8		;53db
	ld a,(hl)			;53dd   ; la columna
	cp 005h		;53de   ; menos de 5: letra
	jr c,L_53E8		;53e0
	cp 008h		;53e2   ; la 8
	jr z,L_536A		;53e4
	jr c,L_5374		;53e6   ; 6-7
L_53E8:
	dec (hl)			;53e8
	ret p			;53e9
	ld (hl),009h		;53ea
	ret			;53ec
L_53ED:
	ld a,001h		;53ed
	jr L_53F2		;53ef
L_53F1:
	xor a			;53f1
L_53F2:
	ld (0d702h),a		;53f2
L_53F5:
	ld (0d700h),de		;53f5   ; 0xD700 bufer_sector = DE (el sector leido para comprobar el disco (sector 0, "NO.n" en +0x1A))
escribe_pintada:		; Cadena (0xFF fin; 0xF4 = otra cosa) con letras pintadas (copia_bloque); el ancho es 8 o 10 segun 0xD702
	ld a,(hl)			;53f9   ; la letra
	inc hl			;53fa
	cp 0ffh		;53fb   ; 0xFF: fin
	ret z			;53fd
	cp 0f4h		;53fe   ; 0xF4
	jr z,L_5419		;5400
	call 00b8ah		;5402   ; -> nucleo copia_bloque | copia la letra
	ld a,(0d702h)		;5405   ; la separacion
	ld b,008h		;5408   ; 8...
	and a			;540a
	jr z,siguiente_letra_p		;540b
	ld b,00ah		;540d   ; ...o 10
siguiente_letra_p:		; x + ancho; si se pasa, y + ancho
	ld a,d			;540f
	add a,b			;5410   ; + el ancho
	ld d,a			;5411
	jr nc,escribe_pintada		;5412
	ld a,e			;5414   ; la y
	add a,b			;5415   ; + el ancho
	ld e,a			;5416
	jr escribe_pintada		;5417
L_5419:
	ld de,(0d700h)		;5419   ; DE = 0xD700 bufer_sector (el sector leido para comprobar el disco (sector 0, "NO.n" en +0x1A))
	ld a,(0c802h)		;541d   ; A = 0xC802 hoja_bloques (que hoja de bloques de 8 x 8 (tabla 0x0BB9))
	ld b,008h		;5420
	cp 002h		;5422
	jr nz,L_5428		;5424
	ld b,00ah		;5426
L_5428:
	ld a,b			;5428
	add a,e			;5429
	ld e,a			;542a
	jr L_53F5		;542b
L_542D:
	ld a,001h		;542d
	ld (0c92fh),a		;542f
	xor a			;5432
	ld (0c93fh),a		;5433
	ret			;5436
L_5437:
	ld a,(0c93fh)		;5437   ; A = la entrada de la tabla (salta_tabla)
	call 00333h		;543a   ; -> nucleo salta_tabla

; ----------------------------------------------------------------------
; DATOS saltos_543D: Tabla de saltos (8 destinos de codigo), tras el call de
;   0x543A
;   0x543d..0x544d  (16 bytes)
DATA_saltos_543D:
	defw 0544dh,0547eh,0548fh,054aah,054d3h,054d6h,054e8h,054f5h	; 543d

; ======================================================================
; CODIGO 0x544d..0x5530  (227 bytes)
; ======================================================================


L_544D:
	call 00450h		;544d   ; -> nucleo limpia_pantalla
	call 00e57h		;5450   ; -> nucleo copia_paleta_negra
	call 00c1ch		;5453   ; -> nucleo paleta_negra
	ld hl,0563dh		;5456   ; HL = la lista de colores (copia_paleta_lista)
	call 00e88h		;5459   ; -> nucleo copia_paleta_lista
	ld hl,00000h		;545c   ; HL = desde (x, y) (copia_hmmm)
	ld de,04020h		;545f   ; DE = a (x, y) (copia_hmmm)
	ld bc,08050h		;5462   ; BC = ancho x alto (copia_hmmm)
	ld a,003h		;5465   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 006ffh		;5467   ; -> nucleo copia_hmmm
	ld a,00ch		;546a   ; A = cuadros por paso (fundido_entrada)
	call 00d4fh		;546c   ; -> nucleo fundido_entrada
	ld a,03eh		;546f   ; A = el sonido que se pide (pide_sonido)
	call 002f0h		;5471   ; -> nucleo pide_sonido
	ld a,0b4h		;5474
	ld (0c946h),a		;5476
L_5479:
	ld hl,0c93fh		;5479
	inc (hl)			;547c
	ret			;547d
L_547E:
	ld hl,0c946h		;547e
	dec (hl)			;5481
	ret nz			;5482
	xor a			;5483
	ld (0c902h),a		;5484   ; 0xC902 fundido_paso+1 = A (cuadros por paso (12) y paso del fundido de paleta_tope)
	ld a,009h		;5487
	ld (0c901h),a		;5489   ; 0xC901 fundido_paso = A (cuadros por paso (12) y paso del fundido de paleta_tope)
	jp L_5479		;548c
L_548F:
	call destello		;548f
	ret nc			;5492
	call piezas_borra		;5493
	call 00499h		;5496   ; -> nucleo sprites_on
	ld a,032h		;5499
	ld (0c946h),a		;549b
	xor a			;549e
	ld (0c902h),a		;549f   ; 0xC902 fundido_paso+1 = A (cuadros por paso (12) y paso del fundido de paleta_tope)
	ld a,009h		;54a2
	ld (0c901h),a		;54a4   ; 0xC901 fundido_paso = A (cuadros por paso (12) y paso del fundido de paleta_tope)
	jp L_5479		;54a7
destello_espera:		; Baja 0xC946; al llegar a 0, destello_b
	ld hl,0c946h		;54aa   ; la espera
	ld a,(hl)			;54ad
	and a			;54ae
	jr z,destello_b		;54af   ; 0: destello
	dec (hl)			;54b1   ; uno menos
	ret			;54b2
destello_b:		; Cada 9 llamadas un paso (hasta 6) con las paletas de 0x5553; al acabar, 0x5479
	ld hl,0c901h		;54b3   ; HL apunta a 0xC901 fundido_paso (cuadros por paso (12) y paso del fundido de paleta_tope)
	dec (hl)			;54b6   ; cuenta de 9
	ret nz			;54b7
	ld (hl),009h		;54b8   ; otra vez 9
	ld hl,0c902h		;54ba
	ld a,(hl)			;54bd   ; el paso
	cp 006h		;54be
	jp nc,L_5479		;54c0
	inc (hl)			;54c3   ; el siguiente
	ld hl,05553h		;54c4   ; HL = la tabla de palabras (palabra_de_tabla)
	call 0033dh		;54c7   ; -> nucleo palabra_de_tabla | su paleta
	push hl			;54ca
	call 00520h		;54cb   ; -> nucleo paleta_lista | al VDP
	pop hl			;54ce
	call 00e88h		;54cf   ; -> nucleo copia_paleta_lista | a la copia
	ret			;54d2
L_54D3:
	jp L_5479		;54d3
L_54D6:
	ld a,(0ca10h)		;54d6   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;54d9
	jr z,L_54E0		;54da
	call L_5676		;54dc
	ret			;54df
L_54E0:
	ld a,001h		;54e0
	ld (0c946h),a		;54e2
	jp L_5479		;54e5
L_54E8:
	ld hl,0c946h		;54e8
	dec (hl)			;54eb
	jr z,L_54F2		;54ec
	call L_5676		;54ee
	ret			;54f1
L_54F2:
	jp L_5479		;54f2
L_54F5:
	ld a,005h		;54f5   ; A = cuadros por paso (fundido_salida)
	call 00d20h		;54f7   ; -> nucleo fundido_salida
	call 00450h		;54fa   ; -> nucleo limpia_pantalla
	ld a,0d8h		;54fd   ; A = el byte (vram_pon_byte)
	ld hl,06e00h		;54ff   ; HL = la direccion de la VRAM (vram_pon_byte)
	call 003f4h		;5502   ; -> nucleo vram_pon_byte
	call 0048eh		;5505   ; -> nucleo sprites_off
	xor a			;5508
	ld (0c92fh),a		;5509
	ret			;550c
destello:		; Cada 9 llamadas un paso (hasta 5): la paleta del paso (7 bytes cada una desde 0x5530) al VDP y a la copia; acarreo al acabar
	ld hl,0c901h		;550d   ; HL apunta a 0xC901 fundido_paso (cuadros por paso (12) y paso del fundido de paleta_tope)
	dec (hl)			;5510   ; cuenta de 9
	ret nz			;5511
	ld (hl),009h		;5512
	inc hl			;5514   ; el paso
	ld a,(hl)			;5515
	cp 005h		;5516   ; 5 pasos
	ccf			;5518
	ret c			;5519   ; acabado: acarreo
	inc (hl)			;551a
	ld c,a			;551b   ; paso * 7
	add a,a			;551c
	add a,a			;551d
	add a,a			;551e
	sub c			;551f   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,05530h		;5520   ; la tabla de paletas
	call 00329h		;5523   ; -> nucleo suma_a_hl
	push hl			;5526
	call 00520h		;5527   ; -> nucleo paleta_lista | al VDP
	pop hl			;552a
	call 00e88h		;552b   ; -> nucleo copia_paleta_lista | a la copia
	and a			;552e
	ret			;552f

; ----------------------------------------------------------------------
; DATOS paletas_destello: Las paletas de destello (7 bytes por paso desde
;   0x5530), las de destello_b (0x5553) y la de 0x563D
;   0x5530..0x5665  (309 bytes)
DATA_paletas_destello:
	defb 002h,036h,003h,003h,057h,006h,0ffh,002h,047h,004h,003h,067h,006h,0ffh,002h,057h	; 5530  .6..W...G..g...W
	defb 005h,003h,077h,007h,0ffh,002h,067h,006h,003h,077h,007h,0ffh,002h,077h,007h,003h	; 5540  ..w...g..w...w..
	defb 077h,007h,0ffh,061h,055h,086h,055h,0abh,055h,0cah,055h,0e9h,055h,005h,056h,021h	; 5550  w..aU.U.U.U.U.V!
	defb 056h,002h,066h,006h,003h,066h,006h,004h,053h,005h,005h,040h,003h,006h,054h,004h	; 5560  V.f..f..S..@..T.
	defb 007h,031h,001h,008h,011h,001h,009h,013h,003h,00ah,066h,006h,00bh,030h,001h,00dh	; 5570  .1........f..0..
	defb 070h,007h,00fh,010h,000h,0ffh,002h,055h,005h,003h,055h,005h,004h,052h,004h,005h	; 5580  p......U..U..R..
	defb 040h,002h,006h,053h,003h,007h,030h,000h,008h,020h,000h,009h,022h,002h,00ah,065h	; 5590  @..S..0.. .."..e
	defb 005h,00bh,030h,000h,00dh,070h,007h,00fh,020h,000h,0ffh,002h,044h,004h,003h,054h	; 55a0  ..0..p.. ...D..T
	defb 004h,004h,051h,003h,005h,040h,001h,006h,052h,002h,007h,030h,000h,009h,031h,001h	; 55b0  ..Q..@..R..0..1.
	defb 00ah,064h,004h,00bh,030h,000h,00dh,070h,007h,0ffh,002h,043h,003h,003h,053h,003h	; 55c0  .d..0..p...C..S.
	defb 004h,050h,002h,005h,040h,000h,006h,051h,001h,007h,030h,000h,009h,030h,000h,00ah	; 55d0  .P..@..Q..0..0..
	defb 063h,003h,00bh,030h,000h,00dh,070h,007h,0ffh,002h,042h,002h,003h,052h,002h,004h	; 55e0  c..0..p...B..R..
	defb 050h,001h,005h,040h,000h,006h,050h,000h,007h,030h,000h,00ah,062h,002h,00bh,030h	; 55f0  P..@..P..0..b..0
	defb 000h,00dh,070h,007h,0ffh,002h,041h,001h,003h,051h,001h,004h,050h,000h,005h,040h	; 5600  ..p...A..Q..P..@
	defb 000h,006h,050h,000h,007h,030h,000h,00ah,061h,001h,00bh,030h,000h,00dh,070h,007h	; 5610  ..P..0..a..0..p.
	defb 0ffh,002h,040h,000h,003h,050h,000h,004h,050h,000h,005h,040h,000h,006h,050h,000h	; 5620  ..@..P..P..@..P.
	defb 007h,030h,000h,00ah,060h,000h,00bh,030h,000h,00dh,070h,007h,0ffh,001h,077h,007h	; 5630  .0..`..0..p...w.
	defb 002h,025h,002h,003h,046h,005h,004h,064h,006h,005h,050h,004h,006h,065h,005h,007h	; 5640  .%..F..d..P..e..
	defb 032h,002h,008h,002h,002h,009h,004h,004h,00ah,077h,007h,00bh,030h,002h,00dh,070h	; 5650  2........w..0..p
	defb 007h,00fh,000h,000h,0ffh	; 5660

; ======================================================================
; CODIGO 0x5665..0x57f0  (395 bytes)
; ======================================================================


piezas_borra:		; Las 32 piezas de 0xD800 (512 bytes) a cero y sus sprites (0x57D4)
	ld hl,0d800h		;5665   ; 0xD800...
	ld de,0d801h		;5668
	ld (hl),000h		;566b
	ld bc,001ffh		;566d   ; ...512 bytes a cero
	ldir		;5670
	call L_57D4		;5672   ; los sprites
	ret			;5675
L_5676:
	call bajan_piezas		;5676
	call L_56C4		;5679
	call L_576E		;567c
	call L_57A8		;567f
	ret			;5682
bajan_piezas:		; Cada 8 cuadros (0xC945) recorre las 32 piezas de 0xD800
	ld hl,0c945h		;5683   ; un cuadro
	inc (hl)			;5686
	ld a,(hl)			;5687
	and 007h		;5688   ; cada 8
	ret nz			;568a
	ld hl,0d800h		;568b   ; las piezas
	ld de,00010h		;568e   ; 16 bytes cada una
	ld b,020h		;5691   ; 32
pieza_libre:		; Busca una pieza libre (byte 0) entre B y la pone en marcha al azar
	ld a,(hl)			;5693   ; en marcha?
	and a			;5694
	jr z,pieza_azar		;5695   ; libre: al azar
	add hl,de			;5697   ; la siguiente
	djnz pieza_libre		;5698   ; B piezas
	ret			;569a
pieza_azar:		; Rellena una pieza (11 bytes en HL): campos fijos, una posicion al azar (R) entre 0x40 y 0xBF y un sentido al azar
	ld (hl),001h		;569b   ; 1
	inc l			;569d   ; el siguiente campo
	ld c,000h		;569e   ; C = 0 para los campos a cero
	ld (hl),001h		;56a0   ; 1
	inc l			;56a2   ; el campo siguiente
	ld (hl),c			;56a3   ; 0
	inc l			;56a4
	ld (hl),020h		;56a5   ; 0x20
	inc l			;56a7
	ld (hl),c			;56a8   ; 0
	inc l			;56a9
	ld a,r		;56aa   ; un numero al azar (registro R)...
	and 07fh		;56ac
	add a,040h		;56ae   ; ...entre 0x40 y 0xBF
	ld (hl),a			;56b0   ; la posicion al azar
	inc l			;56b1
	ld (hl),c			;56b2   ; cuatro campos a 0
	inc l			;56b3
	ld (hl),c			;56b4   ; 0
	inc l			;56b5
	ld (hl),c			;56b6
	inc l			;56b7
	ld (hl),c			;56b8
	inc l			;56b9
	ld a,r		;56ba   ; otro bit al azar (0 o 4)
	and 004h		;56bc
	ld (hl),a			;56be   ; el sentido al azar
	inc l			;56bf
	ld a,001h		;56c0   ; 1
	ld (hl),a			;56c2   ; 1: la pieza en marcha
	ret			;56c3
L_56C4:
	ld ix,0d800h		;56c4
	ld b,020h		;56c8
anima_piezas:		; B piezas desde IX: anima y mueve cada una (16 bytes)
	push bc			;56ca
	call anima_pieza		;56cb   ; anima
	call mueve_pieza		;56ce   ; mueve
	pop bc			;56d1
	ld de,00010h		;56d2   ; 16 bytes
	add ix,de		;56d5
	djnz anima_piezas		;56d7   ; B piezas
	ret			;56d9
anima_pieza:		; Pieza IX en marcha: se mueve y, al acabar su cuenta, nueva cuenta (16-31) y nueva velocidad al azar
	ld a,(ix+000h)		;56da
	and a			;56dd   ; en marcha?
	ret z			;56de
	call cuenta_pieza		;56df   ; se mueve
	dec (ix+001h)		;56e2   ; la cuenta
	ret nz			;56e5
	ld a,r		;56e6   ; al azar...
	and 00fh		;56e8
	add a,010h		;56ea   ; ...entre 16 y 31
	ld (ix+001h),a		;56ec
	ld e,(ix+008h)		;56ef   ; la velocidad x
	ld d,(ix+009h)		;56f2
	ld h,000h		;56f5   ; H = 0
	ld a,r		;56f7   ; al azar entre 4 y 19
	and 00fh		;56f9   ; 0-15...
	add a,004h		;56fb
	bit 0,a		;56fd   ; impar: hacia la izquierda
	jr z,velocidad_azar		;56ff
	neg		;5701   ; negativa
	dec h			;5703   ; H = 0xFF
velocidad_azar:		; La velocidad x nueva y una velocidad y al azar (0x60 + 0-15)
	ld l,a			;5704
	add hl,de			;5705   ; + la de antes
	ld (ix+008h),l		;5706   ; la velocidad x
	ld (ix+009h),h		;5709
	ld a,r		;570c   ; al azar
	and 00fh		;570e   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,00060h		;5710   ; 0x60 +
	call 00329h		;5713   ; -> nucleo suma_a_hl
	ld (ix+006h),l		;5716   ; la velocidad y
	ld (ix+007h),h		;5719
	ret			;571c
cuenta_pieza:		; Al acabar la cuenta (+0x0B) otra al azar (2-5); el cuadro +0x0C pasa a 1 o a 0x0D
	dec (ix+00bh)		;571d   ; la cuenta
	ret nz			;5720
	ld a,r		;5721   ; al azar...
	and 003h		;5723
	add a,002h		;5725   ; ...2-5
	ld (ix+00bh),a		;5727
	ld a,(ix+00ch)		;572a   ; el cuadro
	dec a			;572d
	ld a,001h		;572e   ; 1...
	jr nz,L_5734		;5730
	ld a,00dh		;5732   ; ...o 0x0D
L_5734:
	ld (ix+00ch),a		;5734
	ret			;5737
mueve_pieza:		; Pieza IX: si esta en marcha, x += velocidad x; si no pasa de 0x68, y += velocidad y
	ld a,(ix+000h)		;5738   ; la pieza en marcha?
	and a			;573b   ; en marcha?
	ret z			;573c
	ld e,(ix+002h)		;573d   ; la x (8.8)
	ld d,(ix+003h)		;5740
	ld l,(ix+006h)		;5743   ; + su velocidad
	ld h,(ix+007h)		;5746
	add hl,de			;5749   ; + la velocidad
	ld (ix+002h),l		;574a   ; guardada
	ld (ix+003h),h		;574d
	ld a,h			;5750   ; 0x68 o mas: no se mueve en y
	cp 068h		;5751   ; 0x68
	jr nc,L_5769		;5753
	ld e,(ix+004h)		;5755   ; la y
	ld d,(ix+005h)		;5758
	ld l,(ix+008h)		;575b   ; + su velocidad
	ld h,(ix+009h)		;575e
	add hl,de			;5761   ; + la velocidad
	ld (ix+004h),l		;5762   ; guardada
	ld (ix+005h),h		;5765
	ret			;5768
L_5769:
	ld (ix+000h),000h		;5769
	ret			;576d
L_576E:
	ld ix,0d800h		;576e
	ld de,00010h		;5772
	ld hl,0d600h		;5775
	ld b,020h		;5778
sprite_de_pieza:		; Pieza IX en marcha y con la y entre 0x40 y 0xB8: su sprite (y, x, patron) en HL
	ld a,(ix+000h)		;577a   ; en marcha?
	and a			;577d
	jr z,L_57A2		;577e
	ld a,(ix+005h)		;5780   ; la y
	cp 040h		;5783   ; por encima: fuera
	jr c,L_57A2		;5785
	cp 0b8h		;5787   ; por debajo: fuera
	jr nc,L_57A2		;5789
	ld c,a			;578b
	ld a,(ix+003h)		;578c   ; la x
	ld (hl),a			;578f   ; al sprite
	inc hl			;5790
	ld (hl),c			;5791
	inc hl			;5792
	ld a,(ix+00ah)		;5793   ; el patron
	ld (hl),a			;5796
L_5797:
	inc hl			;5797   ; el byte siguiente
	ld a,(ix+00ch)		;5798   ; el color
	ld (hl),a			;579b
	inc hl			;579c
	add ix,de		;579d   ; la pieza siguiente
	djnz sprite_de_pieza		;579f   ; B piezas
	ret			;57a1
L_57A2:
	ld (hl),0e0h		;57a2
	inc hl			;57a4
	inc hl			;57a5
	jr L_5797		;57a6
L_57A8:
	ld hl,0d600h		;57a8   ; HL = desde (RAM) (ram_a_vram)
	ld de,06e00h		;57ab   ; DE = a (VRAM) (ram_a_vram)
	ld bc,00080h		;57ae   ; BC = cuantos bytes (ram_a_vram)
	call 003e1h		;57b1   ; -> nucleo ram_a_vram
	ld hl,06c00h		;57b4
	call 00402h		;57b7   ; -> nucleo vram_dir_escribe
	ld a,(00007h)		;57ba
	ld c,a			;57bd
	ld hl,0d603h		;57be
	ld b,020h		;57c1
sprites_de_piezas:		; Escribe en el VDP B grupos de 4 bytes desde HL (atributos de sprites)
	push bc			;57c3
	ld b,010h		;57c4
	ld a,(hl)			;57c6
L_57C7:
	out (c),a		;57c7   ; el byte
	nop			;57c9   ; pausa
	djnz L_57C7		;57ca   ; los del grupo
	inc hl			;57cc   ; el siguiente grupo
	inc hl			;57cd
	inc hl			;57ce
	inc hl			;57cf
	pop bc			;57d0
	djnz sprites_de_piezas		;57d1   ; B grupos
	ret			;57d3
L_57D4:
	xor a			;57d4
	ld (0faf6h),a		;57d5   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	ld hl,057f0h		;57d8   ; HL = desde (RAM) (ram_a_vram)
	ld de,07800h		;57db   ; DE = a (VRAM) (ram_a_vram)
	ld bc,00040h		;57de   ; BC = cuantos bytes (ram_a_vram)
	call 003e1h		;57e1   ; -> nucleo ram_a_vram
	ld hl,06e00h		;57e4   ; HL = desde (vram_relleno)
	ld a,0d8h		;57e7   ; A = el byte (vram_relleno)
	ld bc,00080h		;57e9   ; BC = cuantos (vram_relleno)
	call 00c33h		;57ec   ; -> nucleo vram_relleno
	ret			;57ef

; ----------------------------------------------------------------------
; DATOS ventanas_textos: Ventanas y textos de la presentacion y del prologo:
;   bloques de 11 bytes para lee_ventana (0x5830, 0x583A, 0x5844, 0x584E,
;   0x5858, 0x586C, 0x5876, 0x5880...) y los textos con sus ordenes 0xFF;
;   0x601E es la posicion y tamano de la ventana del menu
;   0x57f0..0x633f  (2895 bytes)
DATA_ventanas_textos:
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,000h,000h,000h,000h,000h,000h	; 57f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,080h,080h,000h,000h,000h,000h,000h,000h,000h	; 5800  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5810  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h	; 5820  ................
	defb 018h,020h,000h,001h,010h,0c8h,003h,002h,08ah,058h,090h,010h,000h,001h,004h,0e8h	; 5830  . .......X......
	defb 008h,004h,0f2h,059h,038h,010h,000h,001h,00dh,0e8h,008h,002h,0deh,05ah,090h,010h	; 5840  ...Y8........Z..
	defb 000h,001h,004h,0e8h,008h,004h,0e1h,05bh,090h,010h,000h,001h,004h,0e8h,001h,004h	; 5850  .......[........
	defb 084h,05ch,090h,010h,000h,001h,004h,0e8h,001h,004h,009h,05eh,090h,010h,000h,001h	; 5860  .\.........^....
	defb 004h,0e8h,006h,004h,0f6h,05eh,038h,010h,000h,001h,00dh,0e8h,006h,004h,002h,060h	; 5870  .....^8........`
	defb 038h,060h,000h,001h,007h,098h,006h,004h,0cah,060h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h	; 5880  8`.......`......
	defb 0c6h,0d9h,0ech,0b7h,0beh,0e7h,0b4h,0d8h,0bah,0b2h,0beh,0ffh,002h,080h,0ffh,001h	; 5890  ................
	defb 0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,052h,050h,053h,059h,000h,051h,052h,001h	; 58a0  ........RPSY.QR.
	defb 052h,052h,002h,0ffh,002h,050h,0ffh,001h,0e4h,0c2h,0afh,0e7h,0b4h,0adh,0c7h,0fch	; 58b0  RR...P..........
	defb 003h,0beh,0adh,0b1h,0e0h,0adh,004h,06ch,068h,06ch,054h,050h,050h,053h,005h,0ffh	; 58c0  .......lhlTPPS..
	defb 001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,006h,007h,008h,009h,089h,085h,075h,09ah	; 58d0  ..............u.
	defb 07bh,0ffh,002h,050h,0ffh,001h,0ffh,001h,0e4h,0e4h,00ah,00bh,00ch,00dh,0ech,0ffh	; 58e0  {..P............
	defb 002h,050h,00eh,00fh,099h,07bh,08ch,0cch,0ach,0d8h,0aeh,0d8h,0b6h,0fch,0d8h,052h	; 58f0  .P...{.........R
	defb 0b1h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,010h,011h,089h,099h,09ch,0b9h	; 5900  ................
	defb 0adh,0bah,0fch,012h,013h,0ffh,002h,050h,0ffh,001h,0e4h,0e4h,014h,015h,0feh,0feh	; 5910  .......P........
	defb 0ech,0ffh,002h,050h,052h,059h,056h,016h,0ffh,002h,050h,0ffh,001h,0e4h,0e4h,017h	; 5920  ...PRYV...P.....
	defb 018h,015h,0feh,0ech,0ffh,002h,050h,0b8h,0fch,0d5h,0ffh,002h,0a0h,0ffh,001h,0ffh	; 5930  ......P.........
	defb 001h,0ffh,007h,008h,0e4h,0e4h,0e4h,0e4h,0e4h,019h,080h,076h,08ch,097h,07ch,07dh	; 5940  ...........v..|}
	defb 07ch,0fch,083h,0ach,01ah,08ch,009h,079h,09ah,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h	; 5950  |......y........
	defb 01bh,01ah,012h,01ch,08ch,0c4h,0fch,0ach,0afh,0d5h,0ach,0beh,0fch,0a0h,003h,01dh	; 5960  ................
	defb 0ffh,002h,060h,0ffh,001h,0e4h,0ach,01ah,08dh,0ach,01eh,01fh,079h,09ah,0fah,0b4h	; 5970  ..`.........y...
	defb 0d8h,0c5h,0fdh,0dfh,0ech,0bah,0ech,0aeh,0d8h,0b6h,0fch,0c0h,0abh,0ffh,001h,0e4h	; 5980  ................
	defb 0e4h,0e4h,0e4h,0d2h,0e1h,0b2h,0e7h,020h,021h,087h,079h,07bh,089h,0a1h,07eh,09dh	; 5990  ....... !.y{..~.
	defb 083h,079h,0fch,0ffh,002h,060h,0ffh,001h,0e4h,0e4h,010h,011h,079h,0fch,08dh,07ch	; 59a0  .y...`......y..|
	defb 0fch,07fh,07bh,0bdh,0fch,0ech,0bah,08ch,022h,023h,08dh,012h,024h,013h,0e7h,0e7h	; 59b0  ..{....."#..$...
	defb 0e7h,0ffh,002h,0ffh,0ffh,009h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h	; 59c0  ................
	defb 0ffh,001h,0ffh,007h,010h,0e4h,0e4h,0e7h,0e7h,0e7h,01bh,01ah,012h,01ch,08ch,025h	; 59d0  ...............%
	defb 026h,08ch,0c4h,0fch,0ach,0afh,0d5h,0ach,0beh,0fch,0e7h,0e7h,0e7h,0ffh,002h,080h	; 59e0  &...............
	defb 0ffh,000h,0ffh,007h,008h,0e4h,0e4h,0e4h,027h,09ah,08dh,092h,075h,000h,028h,089h	; 59f0  ........'...u.(.
	defb 088h,09ch,087h,074h,09ah,09fh,09dh,0fah,029h,0a0h,07eh,085h,079h,0fch,075h,0ffh	; 5a00  ...t....).~.y.u.
	defb 001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,08eh,082h,079h,089h,02ah,029h,087h	; 5a10  ...........y.*).
	defb 080h,09bh,079h,09fh,09bh,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,02bh,02ch	; 5a20  ..y...........+,
	defb 089h,07fh,0a1h,087h,076h,07fh,086h,075h,07bh,0e7h,0e7h,0e7h,0ffh,002h,0c0h,0ffh	; 5a30  ....v..u{.......
	defb 001h,0ffh,009h,0e4h,029h,0aeh,08ch,08eh,08fh,0a0h,092h,087h,075h,02dh,0a0h,079h	; 5a40  ....).......u-.y
	defb 07ah,0fah,02eh,0a0h,088h,079h,0fch,080h,07dh,087h,096h,086h,0fch,07ah,09ch,0ffh	; 5a50  z....y..}....z..
	defb 001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,07ah,09fh,095h,086h,02fh,0b1h,030h,079h,085h	; 5a60  .......z.../.0y.
	defb 031h,0b1h,01ah,082h,08ch,096h,08ch,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0afh,0d2h,0b6h	; 5a70  1...............
	defb 0fch,0bfh,0d3h,087h,08ch,0fah,093h,032h,07ch,08dh,091h,087h,0a1h,087h,0fch,085h	; 5a80  .......2|.......
	defb 079h,088h,075h,0ffh,002h,050h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,029h,08ch	; 5a90  y.u..P........).
	defb 01ah,087h,080h,09bh,079h,09fh,09ch,07dh,087h,079h,09ah,0ffh,007h,018h,0e7h,0e7h	; 5aa0  ....y..}.y......
	defb 0e7h,0ffh,002h,080h,0ffh,007h,010h,0ffh,009h,0ffh,001h,0ffh,001h,0e7h,0e7h,0e7h	; 5ab0  ................
	defb 06ch,067h,05ah,06dh,05ch,061h,05eh,06bh,0e9h,0b7h,0bfh,0e1h,0bbh,0deh,0ech,0eah	; 5ac0  lgZm\a^k........
	defb 087h,099h,08dh,0fch,09dh,083h,0e7h,0e7h,0e7h,0ffh,002h,080h,0ffh,000h,0ffh,007h	; 5ad0  ................
	defb 00dh,0e4h,0e4h,0b7h,0bfh,0e1h,0bbh,0deh,0ech,089h,099h,09ch,0fah,07ah,0a9h,07bh	; 5ae0  .............z.{
	defb 07ch,0fch,0a1h,08ch,07ah,0a9h,076h,08fh,0ffh,007h,016h,0e7h,0e7h,0e7h,0ffh,002h	; 5af0  |...z.v.........
	defb 030h,0ffh,001h,0ffh,007h,008h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,07fh,079h,07fh	; 5b00  0.............y.
	defb 082h,09dh,08dh,033h,0b7h,0bfh,0e1h,0bbh,0deh,0ech,034h,0ffh,001h,0e4h,0e4h,0e4h	; 5b10  ...3......4.....
	defb 0e4h,0e4h,0e4h,087h,07bh,07fh,0a8h,07ch,075h,07eh,085h,0a0h,096h,076h,093h,083h	; 5b20  ....{..|u~...v..
	defb 0fch,07fh,083h,0ffh,002h,040h,0ffh,001h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,035h,036h	; 5b30  .....@........56
	defb 0a0h,079h,076h,037h,09dh,0a1h,07eh,09dh,083h,038h,039h,08ch,03ah,083h,084h,0e7h	; 5b40  .yv7..~..89.:...
	defb 0e7h,0e7h,0ffh,002h,080h,0ffh,001h,0ffh,001h,0ffh,007h,003h,0e4h,0e4h,0e4h,0e4h	; 5b50  ................
	defb 063h,06eh,05dh,060h,05eh,066h,05eh,067h,06dh,0feh,0ffh,002h,010h,06eh,067h,062h	; 5b60  cn]`^f^gm....ngb
	defb 067h,05fh,05eh,05ch,06dh,05eh,05dh,0ffh,002h,010h,0ffh,001h,0e4h,0e4h,0e4h,0e4h	; 5b70  g_^\m^].........
	defb 0e4h,0e4h,0e4h,0e4h,0e4h,067h,05ah,064h,05eh,05dh,0feh,0ffh,002h,010h,064h,062h	; 5b80  .....gZd^]....db
	defb 067h,05dh,0ffh,002h,010h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,03bh,0feh,0ffh	; 5b90  g]..............
	defb 002h,010h,05eh,071h,05eh,05ch,06eh,06dh,05eh,0feh,0ffh,002h,010h,06bh,05ah,067h	; 5ba0  ..^q^\nm^....kZg
	defb 060h,05eh,06bh,0ffh,002h,080h,0ffh,009h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h	; 5bb0  `^k.............
	defb 0ffh,020h,003h,0ffh,007h,008h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,063h,0e7h	; 5bc0  . ............c.
	defb 06eh,0e7h,067h,0e7h,064h,0e7h,05eh,0e7h,06bh,0ffh,002h,0e0h,0ffh,020h,001h,0ffh	; 5bd0  n.g.d.^.k.... ..
	defb 000h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,08eh,087h,09bh,08ch,03ah,079h,0fch,063h,06eh	; 5be0  ...........:y.cn
	defb 067h,064h,05eh,06bh,089h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,08dh,075h,082h,0fch	; 5bf0  gd^k.........u..
	defb 07bh,07eh,09dh,099h,076h,087h,07fh,086h,075h,09ch,0e7h,0e7h,0e7h,0ffh,002h,060h	; 5c00  {~..v...u......`
	defb 0ffh,001h,0e4h,076h,07fh,088h,09fh,09dh,083h,03ch,03dh,08ch,009h,089h,076h,0aah	; 5c10  ...v.....<=...v.
	defb 080h,09ah,087h,076h,079h,08fh,0fch,0f2h,0b0h,0b3h,0fch,0f3h,089h,0ffh,001h,0e4h	; 5c20  ...vy...........
	defb 0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,08eh,07ah,080h,0fch,09ah,09dh,09ch,099h,076h,089h	; 5c30  .......z......v.
	defb 0e7h,0e7h,0e7h,0ffh,002h,0c0h,0ffh,009h,0e4h,0e4h,0e4h,0e4h,0e4h,03eh,03fh,040h	; 5c40  .............>?@
	defb 089h,041h,0a0h,087h,076h,07fh,0fch,099h,076h,087h,07fh,086h,075h,09ch,03ah,0ffh	; 5c50  .A..v...v...u.:.
	defb 002h,040h,0ffh,001h,0ffh,001h,0ffh,007h,004h,0ffh,020h,007h,0e4h,0e4h,0e4h,0e4h	; 5c60  .@........ .....
	defb 0e4h,0e4h,0e4h,0e4h,0e4h,0b1h,0fch,0d2h,0abh,0d8h,0e7h,0b6h,0ech,0beh,0fch,0ffh	; 5c70  ................
	defb 002h,0c0h,0ffh,000h,0ffh,009h,0ffh,002h,050h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0f0h	; 5c80  ........P.......
	defb 078h,09dh,08ch,03ch,03dh,08ch,079h,083h,080h,093h,089h,08ch,07dh,09ch,0ffh,001h	; 5c90  x..<=.y.....}...
	defb 0ffh,020h,007h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0feh,0f2h,0b7h,0bfh,0e1h,0bbh,0deh	; 5ca0  . ..............
	defb 0ech,0f3h,0ffh,020h,001h,087h,075h,076h,042h,043h,0f1h,0ffh,002h,024h,0ffh,009h	; 5cb0  ... ..uvBC...$..
	defb 0e4h,0f0h,0e7h,0e7h,0e7h,0afh,0d4h,087h,0b6h,0fch,0dch,0cah,0ech,08ch,076h,07fh	; 5cc0  ..............v.
	defb 088h,09fh,09dh,083h,044h,045h,0a0h,0b6h,0b5h,080h,09ch,0ffh,001h,0e4h,0e4h,0e4h	; 5cd0  ....DE..........
	defb 0e4h,0e4h,0e4h,0e4h,0e4h,046h,0ech,08ch,047h,079h,0fch,079h,09bh,0fbh,0f1h,0ffh	; 5ce0  .....F..Gy.y....
	defb 002h,024h,0ffh,009h,0e4h,0e4h,0f0h,0ech,01ah,0fah,0e7h,0e7h,0e7h,0afh,0d4h,083h	; 5cf0  .$..............
	defb 084h,087h,0b7h,0bfh,0e1h,0bbh,0deh,0ech,08ch,048h,089h,087h,0fch,0a1h,088h,0ffh	; 5d00  .........H......
	defb 001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,085h,088h,079h,0fch,09bh,079h,0fch,074h	; 5d10  ..........y..y.t
	defb 09ch,08ch,079h,0e5h,0e7h,0e7h,0e7h,0ffh,002h,008h,0ffh,001h,0e4h,0e4h,0e4h,0e4h	; 5d20  ..y.............
	defb 0e4h,0e4h,0afh,0d4h,083h,084h,08ch,044h,045h,089h,088h,089h,079h,0fch,0e5h,0e7h	; 5d30  .......DE...y...
	defb 0e7h,0e7h,0f1h,0ffh,002h,024h,0ffh,009h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0f0h,087h	; 5d40  .....$..........
	defb 0fch,076h,097h,09ah,0fah,082h,08ch,07dh,083h,077h,08dh,049h,032h,086h,0fch,0ffh	; 5d50  .v.....}.w.I2...
	defb 001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,083h,0fch,080h,099h,09bh,07fh,079h,083h	; 5d60  ..............y.
	defb 088h,075h,09ah,07fh,075h,0fbh,0ffh,002h,008h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,063h	; 5d70  .u..u..........c
	defb 06eh,067h,064h,05eh,06bh,079h,0e7h,0e7h,0e7h,04ah,08dh,080h,080h,092h,0a1h,079h	; 5d80  ngd^ky...J.....y
	defb 0fch,0ffh,001h,0e4h,0e4h,0e4h,0e4h,044h,045h,0a0h,088h,07bh,07fh,083h,03ah,089h	; 5d90  .......DE..{..:.
	defb 08dh,089h,074h,075h,079h,096h,07fh,09dh,0a1h,0f1h,0ffh,002h,024h,0ffh,009h,0e4h	; 5da0  ..tuy.......$...
	defb 0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0f0h,0ffh,020h,007h,0f2h,0b7h,0bfh,0e1h,0bbh	; 5db0  ......... ......
	defb 0deh,0ech,0f3h,0ffh,020h,001h,0e7h,0e7h,0e7h,0ffh,002h,00ch,0ffh,001h,0e4h,0e4h	; 5dc0  .... ...........
	defb 0e4h,0e4h,0e4h,0e4h,027h,09ah,08dh,07dh,08ch,0b6h,0bdh,0dah,08ch,087h,0fch,07dh	; 5dd0  ....'..}.......}
	defb 079h,089h,075h,09ch,0fbh,0ffh,002h,010h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,082h	; 5de0  y.u.............
	defb 07fh,086h,0e7h,0e7h,0e7h,0ffh,002h,005h,0afh,0d4h,083h,084h,08ch,044h,045h,096h	; 5df0  .............DE.
	defb 0e7h,0e7h,0e7h,0f1h,0ffh,002h,024h,0ffh,000h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h	; 5e00  ......$.........
	defb 0e4h,0e4h,052h,050h,054h,052h,000h,051h,052h,001h,0ffh,001h,0ffh,001h,0ffh,002h	; 5e10  ..RPTR.QR.......
	defb 018h,0e4h,0e4h,0e4h,083h,075h,08dh,075h,08ch,04bh,0e7h,0e7h,0e7h,0ffh,002h,010h	; 5e20  .....u.u.K......
	defb 0ffh,007h,002h,067h,05eh,068h,0e7h,064h,068h,05bh,05eh,0e7h,05ch,062h,06dh,072h	; 5e30  ...g^h.dh[^.\bmr
	defb 0ffh,002h,028h,0ffh,007h,001h,0ffh,009h,0e4h,0e4h,0e4h,0e4h,0e4h,04ch,0f4h,087h	; 5e40  ..(..........L..
	defb 029h,0a0h,07eh,085h,079h,0fch,075h,0fah,080h,09bh,079h,09fh,0aah,086h,075h,07bh	; 5e50  ).~.y.u...y...u{
	defb 0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,0bfh,0b9h,0fch,08ch,0c4h,0fch,0ach,0afh,0d5h	; 5e60  ................
	defb 0ach,0beh,0fch,0e7h,0b7h,0bfh,0e1h,0bbh,0deh,0ech,0ffh,002h,028h,0ffh,001h,0ffh	; 5e70  ............(...
	defb 009h,0e4h,0e4h,0e4h,0e4h,08dh,083h,07fh,086h,0b7h,0bfh,0e1h,0bbh,0deh,0ech,087h	; 5e80  ................
	defb 08dh,04dh,015h,088h,08ch,079h,0e5h,0ffh,001h,0ffh,002h,008h,0e4h,0e4h,0b1h,0fch	; 5e90  .M...y..........
	defb 0d2h,0abh,0d8h,0e7h,0b6h,0ech,0beh,0fch,08ch,03ch,03dh,089h,079h,07bh,07eh,09dh	; 5ea0  .........<=.y{~.
	defb 083h,096h,08ch,087h,08dh,0e5h,0ffh,001h,0ffh,002h,008h,0e4h,0e4h,0e4h,0e4h,0b7h	; 5eb0  ................
	defb 0d2h,0d3h,087h,0b5h,0b7h,0c7h,0fdh,0d8h,0b7h,089h,093h,084h,083h,082h,076h,04eh	; 5ec0  ..............vN
	defb 079h,0fch,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,075h,092h,0ffh,002h,005h,04fh,092h	; 5ed0  y........u....O.
	defb 09eh,076h,087h,07fh,086h,075h,09ch,0ffh,007h,003h,0e7h,0e7h,0e7h,0e7h,0e7h,0ffh	; 5ee0  .v...u..........
	defb 002h,020h,0ffh,009h,0ffh,000h,0ffh,007h,003h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h	; 5ef0  . ..............
	defb 051h,059h,059h,051h,000h,056h,001h,056h,002h,0feh,0cdh,0b7h,0b2h,0d6h,0ffh,002h	; 5f00  QYYQ.V.V........
	defb 060h,0ffh,001h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0b2h	; 5f10  `...............
	defb 0d4h,0cbh,0d2h,0d8h,003h,004h,0ffh,002h,0f0h,0ffh,002h,0f0h,0ffh,002h,0c0h,0ffh	; 5f20  ................
	defb 009h,0ffh,007h,006h,0e4h,0e4h,0bbh,0dch,0d3h,0c3h,0ech,0beh,0d8h,005h,006h,007h	; 5f30  ................
	defb 089h,078h,075h,086h,0fah,0bfh,0b9h,0fch,08ch,008h,0c4h,0fch,0b2h,0c4h,0bch,0ffh	; 5f40  .xu.............
	defb 002h,060h,0ffh,001h,0e4h,0e4h,009h,00ah,00bh,08ch,00ch,00dh,0e9h,0c4h,0fch,0ach	; 5f50  .`..............
	defb 0afh,0eah,00eh,00fh,0f2h,0d3h,0b6h,0c6h,0d9h,0ech,010h,0f3h,079h,0fch,0ffh,001h	; 5f60  ............y...
	defb 0e4h,0e4h,008h,011h,00bh,089h,096h,09dh,09ch,008h,07eh,0a1h,012h,0e9h,0c4h,0fch	; 5f70  ..........~.....
	defb 0ach,0afh,0e7h,0c4h,0b5h,0fch,0ech,0beh,0fch,0eah,00ah,00ch,0ffh,002h,0c0h,0ffh	; 5f80  ................
	defb 009h,0e4h,0e4h,0e4h,0e4h,0e4h,013h,014h,011h,015h,089h,08ch,0aah,083h,0f2h,0d3h	; 5f90  ................
	defb 0b6h,0c6h,0d9h,0ech,010h,0f3h,08dh,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,0ech,011h	; 5fa0  ................
	defb 089h,016h,017h,0e7h,0cfh,0ech,0d1h,0b6h,0abh,008h,018h,089h,019h,079h,0fch,09bh	; 5fb0  .............y..
	defb 0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,082h,08ch,0ffh,002h,030h	; 5fc0  ...............0
	defb 058h,050h,0e3h,079h,0fch,079h,075h,095h,085h,0ffh,002h,0c0h,0ffh,009h,0ffh,001h	; 5fd0  XP.y.yu.........
	defb 0ffh,007h,008h,0e4h,0e4h,0e7h,0e7h,0e7h,07dh,08ch,087h,07ah,0fah,01ah,01bh,01ch	; 5fe0  ........}..z....
	defb 08ch,01dh,01eh,079h,0fch,01fh,095h,085h,07fh,083h,0e7h,0e7h,0e7h,0ffh,002h,0c0h	; 5ff0  ...y............
	defb 0ffh,000h,0ffh,007h,008h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,07fh,079h	; 6000  ...............y
	defb 07fh,0ffh,002h,038h,082h,08ch,01dh,01bh,020h,07dh,0fch,089h,0ffh,002h,030h,0ffh	; 6010  ...8.... }....0.
	defb 001h,0e4h,0e4h,0e4h,021h,08ch,0c4h,0fch,0ach,0afh,0e7h,0c4h,0b5h,0fch,0ech,0beh	; 6020  ....!...........
	defb 0fch,079h,0fch,022h,084h,023h,07ch,086h,075h,09ch,07dh,087h,0a0h,0ffh,002h,038h	; 6030  .y.".#|.u.}....8
	defb 0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,083h,0fch,09dh,079h,0fch,024h,025h,07fh,077h	; 6040  ..........y.$%.w
	defb 083h,086h,0fch,074h,09eh,076h,079h,0e7h,0e7h,0e7h,0ffh,002h,0c8h,0ffh,001h,0ffh	; 6050  ...t.vy.........
	defb 001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,021h,08ch,0ffh,002h,038h,0c4h,0fch,0ach	; 6060  ........!...8...
	defb 0afh,0e7h,0c4h,0b5h,0fch,0ech,0beh,0fch,0e7h,0e7h,0e7h,0ffh,002h,0d0h,0ffh,001h	; 6070  ................
	defb 0ffh,001h,0e4h,0e4h,0e4h,0e4h,0b0h,0fch,0d8h,026h,027h,08ch,099h,076h,089h,019h	; 6080  .........&'..v..
	defb 079h,0fch,09bh,094h,07fh,08dh,0fch,0a1h,086h,0fch,075h,07bh,0ffh,002h,040h,0ffh	; 6090  y.........u{..@.
	defb 001h,0ffh,007h,00ah,0e4h,0e4h,0e4h,0bfh,0b9h,0fch,08ch,0ffh,002h,030h,0c4h,0fch	; 60a0  .............0..
	defb 0ach,0afh,0d5h,0ach,0beh,0fch,0e7h,0ffh,002h,028h,0b7h,0bfh,0e1h,0bbh,0deh,0ech	; 60b0  .........(......
	defb 0e7h,0e7h,0e7h,0e7h,0e7h,0ffh,002h,0e0h,0ffh,000h,0ffh,007h,007h,0e4h,0e4h,0ffh	; 60c0  ................
	defb 004h,0e7h,0b6h,0ech,0beh,0fch,0feh,028h,029h,0feh,053h,051h,02ah,0ffh,002h,060h	; 60d0  .......().SQ*..`
	defb 0ffh,001h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,052h,050h,053h,059h,000h,056h	; 60e0  ..........RPSY.V
	defb 001h,0ffh,002h,030h,0ffh,001h,0e4h,0e4h,067h,05ah,06dh,068h,02bh,00bh,02ch,02dh	; 60f0  ...0....gZmh+.,-
	defb 02eh,02fh,030h,031h,089h,099h,09bh,0ffh,002h,028h,0ffh,001h,0e4h,0e4h,0e4h,0e4h	; 6100  ./01.....(......
	defb 0e4h,0b6h,0c7h,0fch,0d2h,0ceh,003h,004h,086h,0fch,0ffh,001h,0e4h,0e4h,0e4h,0b4h	; 6110  ................
	defb 0ech,0d3h,0beh,0fch,0e7h,0b7h,0d2h,0ech,0c6h,0fdh,00bh,0a0h,0ffh,001h,0e4h,0e4h	; 6120  ................
	defb 0e4h,0e4h,0e4h,00ah,032h,0fah,0c8h,0b4h,0fch,07eh,09dh,09ch,0fbh,0ffh,002h,0e0h	; 6130  ....2....~......
	defb 0ffh,009h,0e4h,0e4h,0e4h,0e4h,0e4h,033h,034h,087h,024h,025h,07eh,09dh,09ch,0ffh	; 6140  .......34.$%~...
	defb 001h,0e4h,0e4h,0e4h,0e4h,0b4h,0ech,0d3h,0beh,0fch,0e7h,0b7h,0d2h,0ech,0c6h,0fdh	; 6150  ................
	defb 08ch,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0b4h,0adh,0ach,035h,08ch,083h,095h	; 6160  ............5...
	defb 0ffh,002h,040h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,036h,037h,08dh,08fh,079h,075h	; 6170  ..@.......67..yu
	defb 0bfh,0b9h,0fch,089h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,087h,07eh,0fch,07eh,09dh,086h	; 6180  ...........~.~..
	defb 075h,09ch,0e7h,0e7h,0e7h,0ffh,002h,080h,0ffh,001h,0e4h,0e4h,0e4h,0e4h,0e4h,053h	; 6190  u..............S
	defb 000h,07dh,0fch,08ch,038h,039h,086h,0fch,096h,0ffh,001h,0e4h,0e4h,03ah,03bh,03ch	; 61a0  .}..89.......:.<
	defb 03dh,08dh,03eh,03fh,07fh,086h,075h,088h,075h,0e7h,0e7h,0e7h,0ffh,002h,0e0h,0ffh	; 61b0  =.>?..u.u.......
	defb 009h,0e4h,0e4h,0e4h,0e4h,052h,000h,056h,0b0h,001h,08ch,02bh,086h,0fch,08ch,0ffh	; 61c0  .....R.V...+....
	defb 001h,0e4h,0e4h,0e4h,0e4h,087h,07bh,07fh,0a8h,07bh,0a1h,09dh,0a1h,08ch,040h,0ffh	; 61d0  ......{..{....@.
	defb 002h,050h,0ffh,001h,0e4h,0e4h,052h,050h,054h,052h,000h,051h,052h,001h,052h,050h	; 61e0  .P....RPTR.QR.RP
	defb 002h,0e9h,041h,002h,0eah,0ffh,002h,038h,0ffh,001h,0e4h,0e4h,0d1h,0d8h,0bfh,0ech	; 61f0  ..A....8........
	defb 087h,07fh,086h,063h,06eh,067h,064h,05eh,06bh,089h,0ffh,001h,0e4h,0e4h,0e4h,0e4h	; 6200  ...cngd^k.......
	defb 0e4h,08dh,075h,082h,0fch,07bh,07eh,09dh,09ch,0fbh,0ffh,002h,0e8h,0ffh,000h,001h	; 6210  ..u..{~.........
	defb 001h,003h,003h,007h,0ffh,07fh,03fh,01fh,01fh,01fh,03fh,03ch,070h,040h,000h,000h	; 6220  ......?...?<p@..
	defb 000h,080h,080h,0c0h,0feh,0fch,0f8h,0f0h,0f0h,0f0h,0f8h,078h,01ch,004h,000h,004h	; 6230  ...........x....
	defb 004h,00eh,00eh,0ffh,07fh,03fh,01fh,03fh,03fh,071h,040h,000h,000h,000h,000h,000h	; 6240  .....?.??q@.....
	defb 000h,000h,000h,0e0h,0c0h,080h,000h,080h,080h,0c0h,040h,000h,000h,000h,000h,010h	; 6250  ..........@.....
	defb 010h,0feh,07ch,038h,07ch,0c6h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6260  ..|8|...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6270  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,040h,060h,070h,030h,038h,000h	; 6280  ..........@`p08.
	defb 040h,040h,040h,040h,040h,060h,060h,060h,070h,070h,078h,078h,0f8h,0fch,0fch,000h	; 6290  @@@@@```ppxx....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,020h,060h,060h,000h	; 62a0  ............ ``.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03dh	; 62b0  ...............=
	defb 03fh,03fh,01fh,01fh,01fh,01fh,01fh,07fh,07fh,03fh,01fh,01fh,03fh,01fh,00fh,0ffh	; 62c0  ??.......?..?...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h	; 62d0  ................
	defb 0c0h,0c0h,0c0h,0e0h,0e0h,0fch,0f8h,0f8h,0f0h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,000h	; 62e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh	; 62f0  ................
	defb 00fh,01fh,01fh,01fh,03fh,061h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh	; 6300  ....?a..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,01fh,00fh,006h,006h,010h,000h,000h,000h,000h,0fch	; 6310  ................
	defb 0fch,0ffh,0ffh,0f0h,0e0h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6320  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6330  ...............

; ======================================================================
; CODIGO 0x633f..0x6350  (17 bytes)
; ======================================================================


L_633F:
	ld a,001h		;633f
	ld (0c986h),a		;6341   ; 0xC986 fuente_doble = A (0: una fuente; si no, las letras 0x5A-0x73 salen de la segunda)
	ld hl,06080h		;6344
	ld (0c987h),hl		;6347   ; 0xC987 segunda_fuente = HL (donde esta la segunda fuente)
	ret			;634a
L_634B:
	xor a			;634b
	ld (0c986h),a		;634c   ; 0xC986 fuente_doble = A (0: una fuente; si no, las letras 0x5A-0x73 salen de la segunda)
	ret			;634f

; ----------------------------------------------------------------------
; DATOS letras_6350: 27 letras de 8 x 8 a 1 bit (las de 0x633F)
;   0x6350..0x6428  (216 bytes)
DATA_letras_6350:
	defb 03ch,01ch,02ch,04ch,0fch,08ch,08eh,000h	; 6350  <.,L....
	defb 07ch,026h,026h,07ch,046h,0c6h,0fch,000h	; 6358  |&&|F...
	defb 01ch,032h,062h,0e0h,0c0h,0c6h,07ch,000h	; 6360  .2b...|.
	defb 078h,02ch,026h,066h,046h,0cch,0f8h,000h	; 6368  x,&fF...
	defb 07eh,020h,020h,07ch,060h,0e0h,0fch,000h	; 6370  ~  |`...
	defb 07eh,020h,020h,07ch,060h,0e0h,0c0h,000h	; 6378  ~  |`...
	defb 01ch,022h,060h,0ceh,0c6h,0cch,076h,000h	; 6380  ."`...v.
	defb 026h,026h,04ch,07ch,04ch,098h,098h,000h	; 6388  &&L|L...
	defb 03eh,018h,018h,030h,030h,070h,0f8h,000h	; 6390  >..00p..
	defb 03eh,00ch,00ch,018h,018h,0b0h,0e0h,000h	; 6398  >.......
	defb 032h,034h,068h,078h,0d8h,0cch,0c6h,000h	; 63a0  24hx....
	defb 070h,030h,030h,060h,060h,0c2h,0feh,000h	; 63a8  p00``...
	defb 024h,024h,06ch,07ch,0b4h,0b6h,096h,000h	; 63b0  $$l|....
	defb 022h,022h,074h,074h,0bch,098h,098h,000h	; 63b8  ""tt....
	defb 03ch,066h,046h,0c6h,0c6h,0cch,078h,000h	; 63c0  <fF...x.
	defb 07ch,036h,022h,066h,07ch,0c0h,0c0h,000h	; 63c8  |6"f|...
	defb 03ch,066h,046h,0c6h,0dch,0cch,076h,000h	; 63d0  <fF...v.
	defb 07ch,026h,026h,07ch,058h,0cch,0cch,000h	; 63d8  |&&|X...
	defb 03ah,064h,070h,03ch,00eh,046h,0bch,000h	; 63e0  :dp<.F..
	defb 07eh,018h,030h,030h,030h,060h,060h,000h	; 63e8  ~.000``.
	defb 0f2h,032h,064h,064h,0c8h,0c8h,070h,000h	; 63f0  .2dd..p.
	defb 0e2h,064h,064h,068h,068h,070h,060h,000h	; 63f8  .ddhhp`.
	defb 0dah,0dah,05ch,07ch,06ch,048h,048h,000h	; 6400  ..\|lHH.
	defb 062h,034h,038h,010h,038h,05ch,08ch,000h	; 6408  b48.8\..
	defb 062h,062h,034h,018h,018h,030h,030h,000h	; 6410  bb4..00.
	defb 07eh,04ch,018h,030h,060h,0c4h,0fch,000h	; 6418  ~L.0`...
	defb 000h,000h,000h,000h,000h,000h,018h,018h	; 6420  ........

; ======================================================================
; CODIGO 0x6428..0x642a  (2 bytes)
; ======================================================================


L_6428:
	jr L_6428		;6428

; ----------------------------------------------------------------------
; DATOS relleno_titulo: Ceros hasta el final de los 36 sectores leidos
;   0x642a..0x6800  (982 bytes)
DATA_relleno_titulo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 642a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 643a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 644a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 645a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 646a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 647a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 648a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 649a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64fa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 650a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 651a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 652a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 653a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 654a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 655a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 656a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 657a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 658a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 659a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65fa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 660a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 661a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 662a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 663a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 664a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 665a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 666a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 667a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 668a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 669a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66fa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 670a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 671a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 672a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 673a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 674a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 675a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 676a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 677a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 678a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 679a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67ea  ................
	defb 000h,000h,000h,000h,000h,000h	; 67fa
