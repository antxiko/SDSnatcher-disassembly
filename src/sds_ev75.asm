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



; ----------------------------------------------------------------------
; =====  Acontecimiento 0x75 (disco 2, banco 13): elegir dos cifras (las variables 0x209F y 0x20A0) con un menu de tres opciones  =====
; ----------------------------------------------------------------------
ev75_entra:		; Prepara (0x6119), el menu (0x600C), guarda las dos cifras (0x6107) y las tablas de bloques a 0xFF
	call ev75_prepara		;6000   ; prepara
	call ev75_menu		;6003   ; el menu
	call ev75_guarda		;6006   ; guarda las cifras
	jp 032d2h		;6009   ; -> motor bloques_borra | los bloques
ev75_menu:		; 0xC930 (modo) y 0xC931 (acabar) a 0; una vuelta por cuadro (0x6020) hasta que 0xC931 no sea 0
	xor a			;600c   ; 0
	ld (0c931h),a		;600d   ; 0xC931 = 0
	ld (0c930h),a		;6010   ; 0xC930 = 0
L_6013:
	call ev75_vuelta		;6013   ; una vuelta
	call 005bdh		;6016   ; -> motor espera_cuadro_m | un cuadro
	ld a,(0c931h)		;6019   ; 0xC931
	or a			;601c   ; 0?
	jr z,L_6013		;601d   ; si: otra
	ret			;601f   ; vuelve
ev75_vuelta:		; En el modo 1, cambiar la cifra (0x609C); si no, las opciones: arriba/abajo cambian (0x6074, 0x6082), izquierda o derecha... el disparo elige (0x603D), GRAPH acaba (0x6069)
	ld a,(0c930h)		;6020   ; el modo
	dec a			;6023   ; 1?
	jp z,ev75_cifra		;6024   ; si: la cifra
L_6027:
	call 005bdh		;6027   ; -> motor espera_cuadro_m | un cuadro
	call 00b81h		;602a   ; -> motor lee_mandos_m | los mandos
	rra			;602d   ; los bits...
	rra			;602e
	rra			;602f   ; ...de las flechas
	jr c,ev75_opcion_atras		;6030   ; izquierda: atras
	rra			;6032   ; derecha?
	jr c,ev75_opcion_adelante		;6033   ; si: adelante
	rra			;6035   ; el disparo?
	jr c,ev75_elige		;6036   ; si: elige
	rra			;6038   ; GRAPH?
	jr c,ev75_acaba		;6039   ; si: acaba
	jr L_6027		;603b   ; espera
ev75_elige:		; La opcion 2 acaba; la 0 o la 1: la cifra de 0xC932 o 0xC933 a 0xC934/0xC935, se pinta (0x61EC, 0x61FD), el sonido 0x65 y al modo 1
	ld a,(0c936h)		;603d   ; la opcion
	cp 002h		;6040   ; 2?
	jr z,ev75_acaba		;6042   ; si: acaba
	ld a,(0c936h)		;6044   ; la opcion
	or a			;6047   ; 0?
	ld a,(0c932h)		;6048   ; la primera cifra
	jr z,L_6050		;604b   ; si
	ld a,(0c933h)		;604d   ; la segunda
L_6050:
	ld (0c934h),a		;6050   ; 0xC934
	ld (0c935h),a		;6053   ; 0xC935
	call ev75_cifras		;6056   ; las cifras
	ld a,(0c934h)		;6059   ; la elegida
	call ev75_marca		;605c   ; se marca
	ld a,065h		;605f   ; el sonido 0x65
	call 00257h		;6061   ; -> motor L_0257 | se pide
	ld hl,0c930h		;6064   ; el modo...
	inc (hl)			;6067   ; ...+ 1
	ret			;6068   ; vuelve
ev75_acaba:		; 0xC931 = 1 y el sonido 0x65
	ld a,001h		;6069   ; 1
	ld (0c931h),a		;606b   ; 0xC931
	ld a,065h		;606e   ; el sonido 0x65
	call 00257h		;6070   ; -> motor L_0257 | se pide
	ret			;6073   ; vuelve
ev75_opcion_atras:		; La opcion anterior (0, 1, 2 con vuelta)
	ld a,(0c936h)		;6074   ; la opcion
	sub 001h		;6077   ; - 1
	jr nc,L_607D		;6079   ; no pasa de 0
	ld a,002h		;607b   ; 2
L_607D:
	ld (0c936h),a		;607d   ; guardada
	jr L_608E		;6080   ; y sigue
ev75_opcion_adelante:		; La opcion siguiente (0, 1, 2 con vuelta)
	ld a,(0c936h)		;6082   ; la opcion
	inc a			;6085   ; + 1
	cp 003h		;6086   ; 3?
	jr c,L_608B		;6088   ; no
	xor a			;608a   ; 0
L_608B:
	ld (0c936h),a		;608b   ; guardada
L_608E:
	ld a,064h		;608e   ; el sonido 0x64
	call 00257h		;6090   ; -> motor L_0257 | se pide
	call ev75_cifra_1		;6093   ; la primera cifra
	call ev75_cifra_2		;6096   ; la segunda
	jp ev75_textos		;6099   ; los textos
ev75_cifra:		; Cambiar la cifra: izquierda baja y derecha sube (0-9 con vuelta, 0x60B8, 0x60C2); el disparo la guarda (0x60DE); GRAPH sale sin guardar (0x60FF)
	call 005bdh		;609c   ; -> motor espera_cuadro_m | un cuadro
	call 00b81h		;609f   ; -> motor lee_mandos_m | los mandos
	ld hl,0c934h		;60a2   ; la nueva
	ld de,0c935h		;60a5   ; la de antes
	rra			;60a8   ; los bits...
	rra			;60a9
	rra			;60aa   ; ...de las flechas
	jr c,L_60B8		;60ab   ; izquierda: baja
	rra			;60ad   ; derecha?
	jr c,L_60C2		;60ae   ; si: sube
	rra			;60b0   ; el disparo?
	jr c,L_60DE		;60b1   ; si: la guarda
	rra			;60b3   ; GRAPH?
	jr c,ev75_sale		;60b4   ; si: sale
	jr ev75_cifra		;60b6   ; espera
L_60B8:
	ld a,(hl)			;60b8   ; la cifra
	ld (de),a			;60b9   ; a la de antes
	sub 001h		;60ba   ; - 1
	jr nc,L_60C0		;60bc   ; no pasa de 0
	ld a,009h		;60be   ; 9
L_60C0:
	jr L_60CB		;60c0   ; y sigue
L_60C2:
	ld a,(hl)			;60c2   ; la cifra
	ld (de),a			;60c3   ; a la de antes
	add a,001h		;60c4   ; + 1
	cp 00ah		;60c6   ; 10?
	jr c,L_60CB		;60c8   ; no
	xor a			;60ca   ; 0
L_60CB:
	ld (hl),a			;60cb   ; la nueva
	ld a,(0c935h)		;60cc   ; la de antes
	call ev75_sin_marca		;60cf   ; se desmarca
	ld a,(0c934h)		;60d2   ; la nueva
	call ev75_marca		;60d5   ; se marca
	ld a,064h		;60d8   ; el sonido 0x64
	call 00257h		;60da   ; -> motor L_0257 | se pide
	ret			;60dd   ; vuelve
L_60DE:
	ld a,065h		;60de   ; el sonido 0x65
	call 00257h		;60e0   ; -> motor L_0257 | se pide
	ld a,(0c936h)		;60e3   ; la opcion
	or a			;60e6   ; 0?
	ld hl,0c932h		;60e7   ; la primera
	jr z,L_60EF		;60ea   ; si
	ld hl,0c933h		;60ec   ; la segunda
L_60EF:
	ld a,(0c934h)		;60ef   ; la cifra
	ld (hl),a			;60f2   ; guardada
	ld a,(0c936h)		;60f3   ; la opcion
	or a			;60f6   ; 0?
	push af			;60f7   ; se guarda
	call z,ev75_cifra_1		;60f8   ; 0: la primera
	pop af			;60fb   ; A
	call nz,ev75_cifra_2		;60fc   ; 1: la segunda
ev75_sale:		; Las cifras sin marcar (0x61EC) y al modo 0
	call ev75_cifras		;60ff   ; las cifras
	xor a			;6102   ; 0
	ld (0c930h),a		;6103   ; el modo 0
	ret			;6106   ; vuelve
ev75_guarda:		; Las variables 0x209F y 0x20A0 = las dos cifras (0xC932, 0xC933)
	ld a,(0c932h)		;6107   ; A = el valor (pon_variable)
	ld de,0209fh		;610a   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;610d   ; -> motor pon_variable | a 0x209F
	ld a,(0c933h)		;6110   ; A = el valor (pon_variable)
	ld de,020a0h		;6113   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	jp 018e1h		;6116   ; -> motor pon_variable | a 0x20A0
ev75_prepara:		; 0x32AA, 0x2C65, 0xC930-0xC93F a 0, las cifras de las variables 0x209F y 0x20A0, la ventana (0x28CF) y los textos
	call 032aah		;6119   ; -> motor L_32AA | 0x32AA
	call 02c65h		;611c   ; -> motor L_2C65 | 0x2C65
	ld hl,0c930h		;611f   ; 0xC930...
	ld de,0c931h		;6122   ; DE = HL + 1
	ld bc,0000fh		;6125   ; ...16 bytes
	ld (hl),000h		;6128   ; a 0
	ldir		;612a   ; borrado
	ld de,0209fh		;612c   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;612f   ; -> motor lee_variable | su valor
	ld (0c932h),a		;6132   ; la primera cifra
	ld de,020a0h		;6135   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6138   ; -> motor lee_variable | su valor
	ld (0c933h),a		;613b   ; la segunda cifra
	ld hl,0202eh		;613e   ; el sitio
	ld bc,0c042h		;6141   ; el tamano
	ld de,00302h		;6144   ; colores
	call 028cfh		;6147   ; -> motor L_28CF | la ventana
	call ev75_textos		;614a   ; los textos
	call ev75_cifra_1		;614d   ; la primera cifra
	call ev75_cifra_2		;6150   ; la segunda
	call ev75_cifras		;6153   ; las cifras
	ret			;6156   ; vuelve
ev75_textos:		; Las tres opciones (0x6160, 0x6174, 0x6188), la elegida en otro color
	call ev75_texto_1		;6157   ; la primera
	call ev75_texto_2		;615a   ; la segunda
	jp ev75_texto_3		;615d   ; la tercera
ev75_texto_1:		; El texto 0x619A con su color (0x6169)
	call ev75_color_1		;6160   ; el color
	ld hl,0619ah		;6163   ; el texto
	jp 037d9h		;6166   ; -> motor L_37D9 | se escribe
ev75_color_1:		; BC = colores: 0x0102 si la opcion es 0; si no, 0x0F02
	ld bc,00102h		;6169   ; elegida
	ld a,(0c936h)		;616c   ; la opcion
	or a			;616f   ; 0?
	ret z			;6170   ; si: vuelve
	ld b,00fh		;6171   ; no elegida
	ret			;6173   ; vuelve
ev75_texto_2:		; El texto 0x61B5 con su color (0x617D)
	call ev75_color_2		;6174   ; el color
	ld hl,061b5h		;6177   ; el texto
	jp 037d9h		;617a   ; -> motor L_37D9 | se escribe
ev75_color_2:		; BC = colores segun la opcion 1
	ld bc,00102h		;617d   ; elegida
	ld a,(0c936h)		;6180   ; la opcion
	dec a			;6183   ; 1?
	ret z			;6184   ; si: vuelve
	ld b,00fh		;6185   ; no elegida
	ret			;6187   ; vuelve
ev75_texto_3:		; El texto 0x61CD con el color de la opcion 2
	ld hl,061cdh		;6188   ; el texto
	ld a,(0c936h)		;618b   ; la opcion
	cp 002h		;618e   ; 2?
	ld bc,00102h		;6190   ; elegida
	jr z,L_6197		;6193   ; si
	ld b,00fh		;6195   ; no elegida
L_6197:
	jp 037d9h		;6197   ; -> motor L_37D9 | se escribe

; ----------------------------------------------------------------------
; DATOS ev75_textos: Los tres textos del menu en la letra del juego
;   0x619a..0x61d3  (57 bytes)
DATA_ev75_textos:
	defb 02ah,036h,08eh,083h,0fch,09bh,08ch,0bah,0fch,0ach,0ceh,0d3h,000h,028h,040h,0e9h	; 619a  *6...........(@.
	defb 0c7h,0fch,0e1h,0beh,0fch,08ch,079h,080h,0fch,0eah,0ffh,07ah,036h,093h,07ah,0fch	; 61aa  ......y....z6.z.
	defb 08ch,0bah,0fch,0ach,0ceh,0d3h,000h,078h,040h,0e9h,0b6h,0bah,0ach,08ch,079h,080h	; 61ba  .......x@.....y.
	defb 0fch,0eah,0ffh,0c0h,03bh,05eh,067h,05dh,0ffh	; 61ca  .....^g].

; ======================================================================
; CODIGO 0x61d3..0x6212  (63 bytes)
; ======================================================================


ev75_cifra_1:		; La primera cifra (0xC932) en (0x4E, 0x48) con su color (0x38CF)
	call ev75_color_1		;61d3   ; el color
	ld a,(0c932h)		;61d6   ; la cifra
	ld de,0484eh		;61d9   ; el sitio
	jr L_61E7		;61dc   ; se escribe
ev75_cifra_2:		; La segunda cifra (0xC933) en (0x4E, 0x98)
	call ev75_color_2		;61de   ; el color
	ld a,(0c933h)		;61e1   ; la cifra
	ld de,0984eh		;61e4   ; el sitio
L_61E7:
	ld l,a			;61e7   ; L
	call 038cfh		;61e8   ; -> motor L_38CF | se escribe
	ret			;61eb   ; vuelve
ev75_cifras:		; Las 10 cifras de elegir sin marcar (0x61F8)
	xor a			;61ec   ; 0
L_61ED:
	push af			;61ed   ; se guarda
	call ev75_sin_marca		;61ee   ; sin marcar
	pop af			;61f1   ; A
	inc a			;61f2   ; la siguiente
	cp 00ah		;61f3   ; 10?
	jr c,L_61ED		;61f5   ; no: otra
	ret			;61f7   ; vuelve
ev75_sin_marca:		; La cifra A sin marcar (0x38CC)
	ld hl,038cch		;61f8   ; la rutina
	jr ev75_cifra_pinta		;61fb   ; y sigue
ev75_marca:		; La cifra A marcada (0x38C7)
	ld hl,038c7h		;61fd   ; la rutina
ev75_cifra_pinta:		; La rutina (escrita en el call de 0x620E) con la cifra A en (0x60, 0x46 + A x 12)
	ld (0620fh),hl		;6200   ; en el call
	ld l,a			;6203   ; L
	add a,a			;6204   ; x 4
	add a,a			;6205
	ld d,a			;6206   ; D
	add a,a			;6207   ; x 8...
	add a,d			;6208   ; ...+ x 4: x 12
	add a,046h		;6209   ; + 0x46
	ld d,a			;620b   ; D
	ld e,060h		;620c   ; E = 0x60
	call 00000h		;620e   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT] | la rutina (escrita)
	ret			;6211   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev75_ceros: El resto del fichero a cero
;   0x6212..0x6400  (494 bytes)
DATA_ev75_ceros:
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
