; ==========================================================================
; MAD MIX GAME - MSX (Topo Soft) - el cargador
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0dda0


; ======================================================================
; CODIGO 0xdda0..0xde84  (228 bytes)
; ======================================================================


carga_los_dos_bloques:		; Busca la RAM, ensenia la portada y salta al juego. No mira si se han leido bien
	call 0c350h		;dda0
	call ranura_de_la_pagina_0		;dda3   ; la que encontro ranuras
	call ranura_de_la_pagina_1		;dda6   ; la que encontro ranuras
	call ranura_de_la_pagina_2		;dda9   ; la que encontro ranuras
	ld ix,01000h		;ddac
	ld de,05500h		;ddb0
	ld a,0ffh		;ddb3
	scf			;ddb5   ; acarreo: carga_los_dos_bloques dice que no
	call lee_un_bloque		;ddb6   ; la LD-BYTES del Spectrum, con los puertos del MSX
	call 01000h		;ddb9
	ld ix,08400h		;ddbc
	ld de,059a0h		;ddc0
	ld a,0ffh		;ddc3
	scf			;ddc5   ; acarreo: carga_los_dos_bloques dice que no
	call lee_un_bloque		;ddc6   ; la LD-BYTES del Spectrum, con los puertos del MSX
	jp 08400h		;ddc9
lee_un_bloque:		; La LD-BYTES del Spectrum, con los puertos del MSX
	ld hl,fin_de_lectura		;ddcc   ; la rutina: apaga el motor y repone el borde
	push hl			;ddcf   ; guarda HL: se saca mas adelante, en otra parte
	push af			;ddd0   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,008h		;ddd1
	out (0abh),a		;ddd3
	ld a,00eh		;ddd5
	out (0a0h),a		;ddd7   ; elige el registro del PSG
	pop af			;ddd9   ; A y banderas otra vez, como en 0xDDD0
	inc d			;ddda
	ex af,af'			;dddb   ; guarda A en el otro juego
	dec d			;dddc
	di			;dddd   ; sin interrupciones mientras: mide medio pulso y cambia el borde
	ld a,005h		;ddde
	ld c,a			;dde0
	cp a			;dde1
espera_el_tono:		; Hasta oirlo
	call un_flanco		;dde2   ; mide medio pulso y cambia el borde
	jr nc,espera_el_tono		;dde5   ; no: hasta oirlo
	ld hl,00415h		;dde7
espera_el_tono_1:
	djnz espera_el_tono_1		;ddea   ; repite desde 0xDDEA, B vueltas
	dec hl			;ddec
	ld a,h			;dded   ; queda algo en HL?
	or l			;ddee   ; cero si los dos bytes de HL lo son
	jr nz,espera_el_tono_1		;ddef   ; no: atras, a 0xDDEA
	call dos_flancos		;ddf1   ; mide un pulso entero
	jr nc,espera_el_tono		;ddf4   ; no: hasta oirlo
espera_el_tono_2:
	ld b,09ch		;ddf6
	call dos_flancos		;ddf8   ; mide un pulso entero
	jr nc,espera_el_tono		;ddfb   ; no: hasta oirlo
	ld a,0c6h		;ddfd
	cp b			;ddff
	jr nc,espera_el_tono		;de00   ; no: hasta oirlo
	inc h			;de02
	jr nz,espera_el_tono_2		;de03   ; no: atras, a 0xDDF6: mide un pulso entero
busca_el_sincronismo:		; El pulso corto
	ld b,0c9h		;de05
	call un_flanco		;de07   ; mide medio pulso y cambia el borde
	jr nc,espera_el_tono		;de0a   ; no: hasta oirlo
	ld a,b			;de0c
	cp 0d4h		;de0d
	jr nc,busca_el_sincronismo		;de0f   ; no: el pulso corto
	call un_flanco		;de11   ; mide medio pulso y cambia el borde
	ret nc			;de14   ; sale de busca_el_sincronismo si un_flanco vuelve con NC
	ld h,000h		;de15
	ld b,0b0h		;de17
	jr busca_el_sincronismo_5		;de19   ; adelante, a 0xDE33: mide un pulso entero
busca_el_sincronismo_1:
	ex af,af'			;de1b   ; guarda A en el otro juego
	jr nz,busca_el_sincronismo_2		;de1c   ; no: adelante, a 0xDE23
	ld (ix+000h),l		;de1e
	jr busca_el_sincronismo_3		;de21   ; adelante, a 0xDE2D
busca_el_sincronismo_2:
	rr c		;de23
	xor l			;de25
	ret nz			;de26   ; sale de busca_el_sincronismo si no es cero
	ld a,c			;de27
	rla			;de28
	ld c,a			;de29
	inc de			;de2a   ; DE al byte siguiente, para la proxima
	jr busca_el_sincronismo_4		;de2b   ; adelante, a 0xDE2F: mide un pulso entero
busca_el_sincronismo_3:
	inc ix		;de2d   ; IX al byte siguiente
busca_el_sincronismo_4:
	dec de			;de2f
	ex af,af'			;de30   ; recupera el A guardado: mide un pulso entero
	ld b,0b2h		;de31
busca_el_sincronismo_5:
	ld l,001h		;de33
busca_el_sincronismo_6:
	call dos_flancos		;de35   ; mide un pulso entero
	ret nc			;de38   ; sale de busca_el_sincronismo si dos_flancos vuelve con NC
	ld a,0cbh		;de39
	cp b			;de3b
	rl l		;de3c
	ld b,0b0h		;de3e
	jp nc,busca_el_sincronismo_6		;de40   ; no: atras, a 0xDE35: mide un pulso entero
	ld a,h			;de43
	xor l			;de44
	ld h,a			;de45
	ld a,d			;de46   ; DE es cero?
	or e			;de47   ; cero si los dos bytes de DE lo son
	jr nz,busca_el_sincronismo_1		;de48   ; no: atras, a 0xDE1B
	ld a,h			;de4a
	cp 001h		;de4b
	ret			;de4d   ; sale con las banderas de esa comparacion de busca_el_sincronismo
dos_flancos:		; Mide un pulso entero
	call un_flanco		;de4e   ; mide medio pulso y cambia el borde
	ret nc			;de51   ; sale de dos_flancos si un_flanco vuelve con NC
un_flanco:		; Mide medio pulso y cambia el borde
	ld a,016h		;de52
un_flanco_1:
	dec a			;de54
	jr nz,un_flanco_1		;de55   ; no: atras, a 0xDE54
	and a			;de57   ; mira si A es cero
un_flanco_2:
	inc b			;de58
	nop			;de59
	ret z			;de5a   ; sale de un_flanco si es cero
	ld a,000h		;de5b
	in a,(0a2h)		;de5d
	cpl			;de5f
	xor c			;de60
	and 080h		;de61
	jp z,un_flanco_2		;de63   ; si: atras, a 0xDE58
	ld a,c			;de66
	cpl			;de67
	ld c,a			;de68
	ld a,r		;de69
	and 00fh		;de6b
	out (099h),a		;de6d   ; al VDP
	ld a,087h		;de6f
	out (099h),a		;de71   ; al VDP
	scf			;de73   ; acarreo: un_flanco dice que no
	ret			;de74   ; sale con acarreo de un_flanco
fin_de_lectura:		; Apaga el motor y repone el borde
	ld e,013h		;de75
	ld a,009h		;de77
	out (0abh),a		;de79
	ld a,001h		;de7b
	out (099h),a		;de7d   ; al VDP
	ld a,087h		;de7f
	out (099h),a		;de81   ; al VDP
	ret			;de83   ; fin de fin_de_lectura

; ----------------------------------------------------------------------
; DATOS suelto_DE84: Las otras tres entradas de lo que sigue, para las ranuras
;   de antes
;   0xde84..0xde93  (15 bytes)
DATA_suelto_DE84:
	defb 021h,091h,0e2h,018h,019h,021h,091h,0e2h,018h,01ah,021h,091h,0e2h,018h,01bh	; de84  !....!....!....

; ======================================================================
; CODIGO 0xde93..0xdeca  (55 bytes)
; ======================================================================


ranura_de_la_pagina_0:		; La que encontro ranuras.asm
	ld hl,0e293h		;de93
	jr ranura_de_la_pagina_2_1		;de96   ; adelante, a 0xDEA2
ranura_de_la_pagina_1:		; La que encontro ranuras.asm
	ld hl,0e293h		;de98
	jr ranura_de_la_pagina_2_2		;de9b   ; adelante, a 0xDEA8
ranura_de_la_pagina_2:		; La que encontro ranuras.asm
	ld hl,0e293h		;de9d
	jr ranura_de_la_pagina_2_3		;dea0   ; adelante, a 0xDEAE
ranura_de_la_pagina_2_1:
	ld d,003h		;dea2
	ld e,0fch		;dea4
	jr cambia_esa_ranura		;dea6   ; con su subranura
ranura_de_la_pagina_2_2:
	ld d,00ch		;dea8
	ld e,0f3h		;deaa
	jr cambia_esa_ranura		;deac   ; con su subranura
ranura_de_la_pagina_2_3:
	ld d,030h		;deae
	ld e,0cfh		;deb0
cambia_esa_ranura:		; Con su subranura
	di			;deb2   ; sin interrupciones: va a usar la pila o el VDP
	ld a,(hl)			;deb3   ; lee el byte que toca
	and d			;deb4
	ld b,a			;deb5
	ld a,(0ffffh)		;deb6
	cpl			;deb9
	and e			;deba
	or b			;debb
	ld (0ffffh),a		;debc
	dec hl			;debf
	ld a,(hl)			;dec0   ; lee el byte que toca
	and d			;dec1
	ld b,a			;dec2
	in a,(0a8h)		;dec3   ; las ranuras de las cuatro paginas
	and e			;dec5
	or b			;dec6
	out (0a8h),a		;dec7   ; las ranuras de las cuatro paginas
	ret			;dec9   ; fin de cambia_esa_ranura

; ----------------------------------------------------------------------
; DATOS suelto_DECA: Un cero
;   0xdeca..0xdecb  (1 bytes)
DATA_suelto_DECA:
	defb 000h	; deca
