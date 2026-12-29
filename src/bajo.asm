; ==========================================================================
; MAD MIX GAME - MSX (Topo Soft) - la portada, las reglas y los mapas
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x01000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l5bbch:	equ 0x05bbc

; ======================================================================
; CODIGO 0x1000..0x10ac  (172 bytes)
; ======================================================================


ensenia_la_portada:		; Los puntos y los colores, con la pantalla apagada
	di			;1000   ; sin interrupciones mientras: registro 1
	call apaga_la_pantalla		;1001   ; registro 1
	ld hl,01800h		;1004
	ld a,l			;1007
	out (099h),a		;1008   ; al VDP
	ld a,h			;100a
	and 03fh		;100b   ; solo 14 bits de direccion
	or 040h		;100d   ; bit 6: es para escribir
	out (099h),a		;100f   ; al VDP
	ex (sp),hl			;1011   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;1012   ; tiempo muerto: el VDP no va mas deprisa
	ld bc,00000h		;1013
ensenia_la_portada_1:
	ld a,c			;1016
	out (098h),a		;1017   ; a la VRAM
	inc bc			;1019   ; BC, uno mas
	ld a,b			;101a
	cp 003h		;101b   ; 3?
	jr nz,ensenia_la_portada_1		;101d   ; no: atras, a 0x1016: a la VRAM
	ld hl,010edh		;101f   ; los tres tercios
	ld de,00000h		;1022
	ld bc,01800h		;1025
	ex de,hl			;1028   ; HL pasa a DE: los tres tercios
	ld a,l			;1029
	out (099h),a		;102a   ; al VDP
	ld a,h			;102c
	and 03fh		;102d   ; solo 14 bits de direccion
	or 040h		;102f   ; bit 6: es para escribir
	out (099h),a		;1031   ; al VDP
	ex (sp),hl			;1033   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;1034   ; tiempo muerto: el VDP no va mas deprisa
	ex de,hl			;1035   ; HL pasa a DE, y al reves
ensenia_la_portada_2:
	ld a,(hl)			;1036   ; lee el byte que toca: a la VRAM
	out (098h),a		;1037   ; a la VRAM
	inc hl			;1039   ; HL al byte siguiente, para la proxima
	dec bc			;103a   ; BC, una vuelta menos
	ld a,b			;103b   ; queda algo en BC?
	or c			;103c   ; cero si los dos bytes de BC lo son
	jr nz,ensenia_la_portada_2		;103d   ; no: atras, a 0x1036: a la VRAM
	ld a,001h		;103f
	ld b,a			;1041
	ld c,007h		;1042
	ld a,b			;1044
	out (099h),a		;1045   ; al VDP
	ld a,c			;1047
	or 080h		;1048   ; A, con los bits de 0x80 puestos
	out (099h),a		;104a   ; al VDP
	ld bc,00300h		;104c
	ld de,02000h		;104f
	ld hl,028f0h		;1052   ; 768, como los del Spectrum
ensenia_la_portada_3:
	push bc			;1055   ; guarda BC: hace falta para otra cosa
	ld a,(hl)			;1056   ; lee 768, como los del Spectrum
	and a			;1057   ; mira si A es cero
	jr z,ensenia_la_portada_4		;1058   ; si: adelante, a 0x1080
	push hl			;105a   ; guarda HL: hace falta para otra cosa
	push bc			;105b   ; guarda BC: hace falta para otra cosa
	ld b,a			;105c
	and 007h		;105d   ; A: solo los bits de 7
	ld c,a			;105f
	ld a,b			;1060
	and 078h		;1061   ; A: solo los bits de 0x78
	rrca			;1063   ; A: gira a la derecha
	rrca			;1064   ; A: gira a la derecha
	rrca			;1065   ; A: gira a la derecha
	ld l,a			;1066
	and 008h		;1067   ; A: solo los bits de 8
	or c			;1069
	ld c,a			;106a
	ld a,l			;106b
	ld hl,010ach		;106c   ; el color del MSX para cada uno
	add a,l			;106f   ; A + el color del MSX para cada uno
	ld l,a			;1070
	ld b,(hl)			;1071
	ld hl,010ach		;1072   ; el color del MSX para cada uno
	ld a,c			;1075
	add a,l			;1076   ; A + el color del MSX para cada uno
	ld l,a			;1077
	ld a,(hl)			;1078   ; lee el byte que toca
	rrca			;1079   ; A: gira a la derecha
	rrca			;107a   ; A: gira a la derecha
	rrca			;107b   ; A: gira a la derecha
	rrca			;107c   ; A: gira a la derecha
	or b			;107d
	pop bc			;107e   ; BC otra vez, como en 0x105B
	pop hl			;107f   ; HL otra vez, como en 0x105A
ensenia_la_portada_4:
	ld bc,00008h		;1080
	inc hl			;1083   ; HL al byte siguiente, para la proxima
	ex de,hl			;1084   ; HL pasa a DE, y al reves
	push bc			;1085   ; guarda BC: hace falta para otra cosa (al VDP)
	push af			;1086   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	ld a,l			;1087
	out (099h),a		;1088   ; al VDP
	ld a,h			;108a
	and 03fh		;108b   ; solo 14 bits de direccion
	or 040h		;108d   ; bit 6: es para escribir
	out (099h),a		;108f   ; al VDP
	ex (sp),hl			;1091   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;1092   ; tiempo muerto: el VDP no va mas deprisa
	pop af			;1093   ; A y banderas otra vez: a la VRAM
	inc b			;1094
ensenia_la_portada_5:
	out (098h),a		;1095   ; a la VRAM
	dec c			;1097
	jp nz,ensenia_la_portada_5		;1098   ; no: atras, a 0x1095: a la VRAM
	dec b			;109b
	jp nz,ensenia_la_portada_5		;109c   ; no: atras, a 0x1095: a la VRAM
	pop bc			;109f   ; BC otra vez, como en 0x1085
	add hl,bc			;10a0   ; HL + BC
	ex de,hl			;10a1   ; HL pasa a DE, y al reves
	pop bc			;10a2   ; BC otra vez, como en 0x1055
	dec bc			;10a3   ; BC, una vuelta menos
	ld a,b			;10a4   ; queda algo en BC?
	or c			;10a5   ; cero si los dos bytes de BC lo son
	jr nz,ensenia_la_portada_3		;10a6   ; no: atras, a 0x1055
	call enciende_la_pantalla		;10a8   ; espera a que el haz acabe la imagen
	ret			;10ab   ; fin de ensenia_la_portada

; ----------------------------------------------------------------------
; DATOS colores_del_spectrum: El color del MSX para cada uno
;   0x10ac..0x10bc  (16 bytes)
DATA_colores_del_spectrum:
	defb 001h,004h,006h,00dh,00ch,007h,00ah,00eh,001h,004h,006h,008h,002h,007h,00bh,00fh	; 10ac  ................

; ======================================================================
; CODIGO 0x10bc..0x10e4  (40 bytes)
; ======================================================================


apaga_la_pantalla:		; Registro 1
	in a,(099h)		;10bc   ; al VDP
	ld a,0a2h		;10be
	out (099h),a		;10c0   ; al VDP
	ld a,081h		;10c2
	out (099h),a		;10c4   ; al VDP
	ret			;10c6   ; fin de apaga_la_pantalla
enciende_la_pantalla:		; Espera a que el haz acabe la imagen
	in a,(099h)		;10c7   ; al VDP
	and a			;10c9   ; es cero? (al VDP)
	jp p,enciende_la_pantalla		;10ca   ; salta: espera a que el haz acabe la imagen
	in a,(099h)		;10cd   ; al VDP
	ld a,0e2h		;10cf
	out (099h),a		;10d1   ; al VDP
	ld a,081h		;10d3
	out (099h),a		;10d5   ; al VDP
	ret			;10d7   ; fin de enciende_la_pantalla
pide_pantalla_apagada:		; Lo pondra la interrupcion
	ld a,0a2h		;10d8   ; 0xA2, para el registro 1 que se quiere
	ld (010e4h),a		;10da   ; guarda el registro 1 que se quiere
	ret			;10dd   ; fin de pide_pantalla_apagada
pide_pantalla_encendida:		; Lo pondra la interrupcion
	ld a,0e2h		;10de   ; 0xE2, para el registro 1 que se quiere
	ld (010e4h),a		;10e0   ; guarda el registro 1 que se quiere
	ret			;10e3   ; fin de pide_pantalla_encendida

; ----------------------------------------------------------------------
; DATOS registro_1: El que pone la interrupcion
;   0x10e4..0x10e5  (1 bytes)
DATA_registro_1:
	defb 0e2h	; 10e4

; ----------------------------------------------------------------------
; DATOS suelto_10E5: Los registros del VDP, que nadie manda
;   0x10e5..0x10ed  (8 bytes)
DATA_suelto_10E5:
	defb 002h,0e2h,006h,080h,000h,036h,007h,011h	; 10e5  .....6..

; ----------------------------------------------------------------------
; DATOS puntos_de_la_portada: Los tres tercios
;   0x10ed..0x28ed  (6144 bytes)
DATA_puntos_de_la_portada:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 10ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 10fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 110d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,03fh,07fh,0cch,0aah	; 111d  ............?...
	defb 000h,000h,000h,000h,080h,0c0h,0c0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; 112d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 113d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 114d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 115d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 116d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 117d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 118d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 119d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 11ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 11bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 11cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 11dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 11ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 11fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 120d  ................
	defb 001h,001h,003h,002h,003h,007h,007h,007h,05bh,01ah,03ch,07ch,0feh,0ffh,09fh,063h	; 121d  ........[.<|...c
	defb 060h,060h,070h,0f0h,0f0h,070h,0f0h,090h,000h,000h,000h,000h,000h,000h,000h,000h	; 122d  ``p..p..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 123d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 124d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 125d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 126d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 127d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 128d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 129d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 12ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 12bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,00ch,010h,060h,081h	; 12cd  ..............`.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 12dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 12ed  ................
	defb 000h,000h,000h,0c0h,0b0h,008h,006h,001h,000h,000h,000h,000h,000h,000h,000h,080h	; 12fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 130d  ................
	defb 007h,00fh,00fh,00eh,00eh,00eh,00dh,007h,06dh,07dh,07dh,0feh,0feh,0feh,0ffh,0ffh	; 131d  ........m}}.....
	defb 0e0h,0b0h,0e0h,0fch,0feh,0ffh,07fh,07fh,000h,000h,000h,00fh,07fh,0ffh,0ffh,0ffh	; 132d  ................
	defb 000h,000h,000h,0c0h,0f8h,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,0c0h,0e0h	; 133d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 134d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,007h,000h,000h,000h,000h,000h,000h,000h,0ffh	; 135d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; 136d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 137d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 138d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 139d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 13ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 13bd  ................
	defb 001h,000h,004h,008h,010h,010h,020h,020h,00ah,015h,02bh,05fh,03fh,07ch,0bbh,077h	; 13cd  ......  ..+_?|.w
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 13dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 13ed  ................
	defb 080h,010h,0aah,054h,0aah,0fdh,0fah,0ffh,040h,030h,00ch,003h,008h,050h,0a8h,075h	; 13fd  ...T....@0...P.u
	defb 000h,000h,000h,000h,080h,040h,030h,00ch,000h,000h,000h,000h,000h,000h,000h,000h	; 140d  .....@0.........
	defb 017h,017h,037h,037h,037h,077h,07bh,07bh,0ffh,0ffh,0ffh,0bfh,0bfh,0dfh,0dfh,0dfh	; 141d  ..777w{{........
	defb 0c7h,0f3h,0f9h,0dch,0deh,0dfh,0efh,0efh,0d1h,0eah,0ffh,0ffh,07fh,03fh,0cfh,0e2h	; 142d  .............?..
	defb 000h,0a0h,050h,0e4h,0b0h,0f8h,0f4h,0e8h,0e0h,0c0h,0c0h,080h,080h,080h,000h,000h	; 143d  ..P.............
	defb 000h,000h,000h,000h,003h,007h,01fh,03fh,000h,007h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 144d  .......?..?.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 145d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0e0h,0fch,0ffh,0ffh,0ffh,0ffh,0ffh	; 146d  ................
	defb 000h,000h,000h,000h,0c0h,0e0h,0f8h,0fch,000h,000h,000h,000h,000h,000h,000h,000h	; 147d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 148d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 149d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 14ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h	; 14bd  ................
	defb 020h,041h,040h,041h,048h,081h,089h,014h,0efh,05fh,0dfh,0bfh,0bfh,07fh,07fh,0ffh	; 14cd   A@AH...._......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 14dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 14ed  ................
	defb 05fh,02ah,005h,020h,050h,0f5h,0ffh,0ffh,0ffh,0ffh,0afh,057h,00bh,002h,055h,0fah	; 14fd  _*. P......W..U.
	defb 0a2h,051h,0e8h,0d4h,0fah,0f5h,0fah,0ffh,000h,000h,080h,060h,018h,006h,020h,054h	; 150d  .Q.........`.. T
	defb 07bh,0fbh,0fdh,0fdh,0fdh,09dh,086h,058h,0efh,0efh,0f7h,0f7h,0fbh,0ffh,0ffh,0ffh	; 151d  {......X........
	defb 0f7h,0f7h,0f7h,0fbh,0fbh,0fdh,0fdh,0feh,0f9h,0fch,0ffh,0dfh,0e7h,0f9h,0ffh,0ffh	; 152d  ................
	defb 08fh,0e6h,0f6h,03eh,01ch,008h,00ch,004h,0c0h,0c1h,0c3h,0e7h,0efh,0dfh,0bfh,07fh	; 153d  ...>............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 154d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 155d  ................
	defb 081h,000h,000h,080h,080h,0c0h,0e0h,0f8h,0ffh,07fh,03fh,01fh,01fh,00fh,00fh,01fh	; 156d  ..........?.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,080h,0c0h,0e0h,0f0h,0f8h,0fch,0feh	; 157d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 158d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 159d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh	; 15ad  ................
	defb 000h,000h,000h,000h,000h,001h,07ch,080h,001h,002h,004h,008h,030h,0c1h,002h,015h	; 15bd  ......|.....0...
	defb 028h,014h,02eh,05eh,0beh,05eh,0beh,0ffh,0feh,0d5h,0eah,0d0h,0a0h,0d0h,0aah,0f5h	; 15cd  (..^.^..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 15dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 15ed  ................
	defb 0ebh,0c0h,0f0h,0f1h,0f8h,0fdh,0feh,0feh,07fh,02fh,015h,00bh,081h,080h,0c1h,0c4h	; 15fd  ........./......
	defb 0ffh,0feh,0feh,0feh,0fdh,0bbh,05eh,02bh,02ah,0f5h,0fah,0ffh,0bfh,07fh,0bdh,02ah	; 160d  ......^+*......*
	defb 074h,03ch,08ch,040h,0abh,0d5h,06ah,01dh,07fh,07fh,07fh,03fh,03fh,0bfh,09fh,01fh	; 161d  t<.@..j....??...
	defb 0f7h,077h,0f7h,0bbh,0dbh,0edh,0f6h,0f9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 162d  .w..............
	defb 003h,001h,001h,001h,003h,003h,007h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 163d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 164d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 165d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 166d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 167d  ................
	defb 000h,000h,080h,0c0h,0c0h,0e0h,0f0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; 168d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,006h,008h,010h,020h	; 169d  ............... 
	defb 001h,00eh,070h,080h,001h,008h,041h,0aah,0e0h,000h,005h,00ah,055h,08bh,01fh,0bfh	; 16ad  ..p...A.....U...
	defb 002h,009h,053h,0abh,05ah,0fah,0fdh,0fdh,0abh,017h,07fh,07fh,0ffh,0ffh,0fdh,0aah	; 16bd  ..S.Z...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0aah,051h,080h,07fh,07fh,07fh,0bfh,0afh,092h,005h,000h	; 16cd  ......Q.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16ed  ................
	defb 05fh,0afh,055h,00fh,005h,00ah,081h,002h,068h,064h,06ah,0a5h,0a6h,0cdh,0c6h,0cfh	; 16fd  _.U.....hdj.....
	defb 015h,02ah,004h,008h,094h,009h,080h,041h,015h,02ah,055h,08eh,035h,05fh,0bfh,05fh	; 170d  .*.....A.*U.5_._
	defb 006h,083h,051h,0a0h,0d4h,0a8h,0f4h,0fah,04fh,04fh,027h,083h,011h,020h,014h,00bh	; 171d  ..Q.....OO'.. ..
	defb 0f0h,0e0h,0e0h,0cch,081h,08ah,060h,000h,0bfh,00fh,000h,000h,001h,040h,030h,006h	; 172d  ......`......@0.
	defb 09fh,01fh,03fh,03fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 173d  ..???...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 174d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 175d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 176d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 177d  ................
	defb 0f8h,0f8h,0fch,0fch,0fch,0feh,0feh,0feh,000h,000h,000h,000h,000h,000h,080h,080h	; 178d  ................
	defb 000h,000h,000h,000h,000h,002h,000h,004h,025h,042h,005h,08bh,017h,02bh,017h,0ach	; 179d  ........%B...+..
	defb 053h,0dbh,05ah,0dah,0bdh,0bdh,01dh,0deh,0bdh,07dh,0fdh,0fch,0fch,0eah,0d4h,0a8h	; 17ad  S.Z......}......
	defb 0fdh,0fah,0d5h,0a8h,000h,001h,00ah,010h,055h,000h,000h,006h,028h,040h,000h,000h	; 17bd  ........U...(@..
	defb 000h,006h,068h,080h,000h,000h,001h,02ah,000h,0f0h,00ch,003h,000h,020h,054h,0aah	; 17cd  ..h....*..... T.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 17dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 17ed  ................
	defb 083h,055h,0aah,0f7h,0ffh,0ffh,0ffh,0ffh,0eeh,0efh,0eeh,0dfh,0dah,0d7h,09ah,095h	; 17fd  .U..............
	defb 080h,052h,0a0h,041h,0a2h,001h,084h,049h,0bfh,07fh,0bfh,05fh,0ffh,07fh,0ffh,07fh	; 180d  .R.A...I..._....
	defb 0f5h,0fah,0fdh,0fah,0fdh,0feh,0f5h,0feh,00ah,005h,00ah,080h,002h,0a4h,002h,082h	; 181d  ................
	defb 044h,030h,011h,083h,022h,003h,0a3h,051h,061h,007h,01fh,01bh,0b8h,0f2h,0e2h,084h	; 182d  D0.."..Qa.......
	defb 0ffh,0feh,0feh,0feh,0fch,07ch,0fch,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,07fh,07fh	; 183d  .....|..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 184d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d9h,099h,099h	; 185d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 186d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0feh	; 187d  ................
	defb 0ffh,0ffh,07fh,07fh,03fh,03fh,03fh,03fh,040h,068h,060h,060h,0f8h,0d8h,09dh,0afh	; 188d  ....????@h``....
	defb 020h,082h,005h,00ah,091h,0c0h,0c0h,0c0h,05fh,0beh,055h,0aah,010h,000h,000h,000h	; 189d   ......._.U.....
	defb 0c4h,0aah,040h,080h,000h,000h,00eh,060h,040h,080h,002h,00ch,020h,0c0h,001h,02bh	; 18ad  ..@....`@... ..+
	defb 0c0h,000h,005h,00ah,05fh,0bbh,07bh,0f7h,014h,02ah,057h,0ffh,0ffh,0ffh,0ffh,0ebh	; 18bd  ...._.{..*W.....
	defb 0d3h,0f7h,077h,06fh,06fh,09bh,095h,0aah,0f5h,0feh,0ffh,0ffh,0fdh,0aah,055h,0a0h	; 18cd  ..woo.........U.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 18dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 18ed  ................
	defb 03bh,090h,040h,000h,0a8h,040h,0aah,075h,00ah,015h,02ah,005h,008h,000h,000h,050h	; 18fd  ;.@..@.u..*....P
	defb 082h,001h,08ah,001h,012h,028h,015h,02ah,0bbh,0fbh,0fbh,073h,0b7h,067h,04bh,08eh	; 190d  .....(.*...s.gK.
	defb 0fdh,0fah,0fdh,0fah,0f4h,068h,0d4h,0a2h,045h,009h,046h,01ah,00dh,032h,04eh,027h	; 191d  .....h..E.F..2N'
	defb 025h,051h,0a1h,04bh,002h,057h,08eh,00fh,048h,0d1h,0c9h,091h,089h,001h,051h,001h	; 192d  %Q.K.W..H.....Q.
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f9h,07fh,09fh,09fh,08fh,08fh,087h,083h,003h	; 193d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 194d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,099h,093h,083h,083h,0c3h,0c3h,0c3h,0c7h	; 195d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 196d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0fah,0fah,0f2h,0f1h,0e1h,0c1h,0c1h	; 197d  ................
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,0cbh,0b3h,083h,0bbh,083h,089h,089h,088h	; 198d  ................
	defb 0c0h,081h,0a4h,082h,0b0h,0d0h,041h,0e0h,003h,058h,080h,000h,045h,000h,000h,015h	; 199d  ......A..X..E...
	defb 000h,002h,015h,0aah,040h,020h,00eh,039h,05fh,0bfh,0f5h,0aah,000h,003h,018h,0e1h	; 19ad  ....@ .9_.......
	defb 0f5h,0a2h,050h,000h,003h,0fch,040h,061h,055h,0aah,010h,000h,0d6h,03dh,00ah,016h	; 19bd  ..P...@aU....=..
	defb 045h,080h,002h,050h,080h,000h,000h,002h,000h,007h,090h,000h,001h,00ah,055h,0afh	; 19cd  E..P..........U.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 19dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 19ed  ................
	defb 0aah,0f5h,0eah,0fdh,0fah,0fdh,0fah,0f5h,080h,055h,0a0h,054h,0a8h,000h,0a0h,050h	; 19fd  .........U.T...P
	defb 01dh,028h,05ch,02eh,05fh,02eh,05fh,0bfh,015h,02ah,014h,000h,010h,080h,040h,081h	; 1a0d  .(\._._..*....@.
	defb 040h,0a9h,002h,085h,00ah,055h,0afh,057h,09eh,05ch,0bah,0f4h,0b8h,0f4h,0f9h,0f5h	; 1a1d  @....U.W.\......
	defb 0c7h,00bh,00fh,093h,0fch,0f2h,0c4h,04ch,001h,089h,0c0h,0c8h,0a0h,0e4h,020h,002h	; 1a2d  .......L...... .
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0fdh,07dh,07dh,001h,000h,000h,000h,000h,000h,000h,000h	; 1a3d  ......}}........
	defb 0ffh,0ffh,0ffh,07fh,03fh,01fh,02fh,037h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1a4d  ....?./7........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c7h,0e7h,0e7h,0e7h,0e7h,0e7h,0e7h,0e7h	; 1a5d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1a6d  ................
	defb 0ffh,0ffh,0ffh,0feh,0fch,0f8h,0f0h,0e0h,081h,000h,000h,000h,000h,000h,000h,010h	; 1a7d  ................
	defb 01fh,09fh,09fh,09fh,09fh,0bfh,0bfh,0beh,084h,084h,006h,001h,003h,003h,005h,006h	; 1a8d  ................
	defb 070h,0f0h,0e0h,0d0h,0f0h,0cbh,03fh,00fh,00ah,057h,02fh,09fh,02fh,05fh,02fh,09fh	; 1a9d  p.....?..W/./_/.
	defb 07fh,0f2h,0c1h,084h,08bh,085h,00bh,017h,022h,0c5h,08bh,097h,00bh,017h,00bh,017h	; 1aad  ........".......
	defb 060h,0b0h,0b0h,0b0h,0b2h,0d0h,0d0h,0e0h,02ch,014h,08ch,018h,028h,058h,028h,018h	; 1abd  `.......,...(X(.
	defb 015h,02bh,055h,02fh,057h,0afh,05fh,0bfh,0ffh,0ffh,0ffh,0ffh,0feh,0fdh,0fbh,0f7h	; 1acd  .+U/W._.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1add  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1aed  ................
	defb 0fah,0d5h,0eah,054h,0aah,055h,0aah,055h,080h,020h,080h,000h,081h,000h,040h,000h	; 1afd  ...T.U.U. ....@.
	defb 05fh,0beh,05fh,03eh,07dh,03ah,074h,038h,048h,085h,048h,094h,00ah,004h,04ah,0a5h	; 1b0d  _._>}:t8H.H...J.
	defb 0afh,05dh,0bfh,05bh,03fh,05fh,02dh,01bh,0a9h,0f4h,0a8h,0d2h,0aah,0f4h,051h,0eah	; 1b1d  .].[?_-.......Q.
	defb 08ch,096h,080h,029h,044h,094h,064h,041h,0a1h,045h,000h,014h,0a4h,071h,0a8h,070h	; 1b2d  ...)D.dA.E...q.p
	defb 07fh,03fh,03fh,03fh,01fh,01fh,00fh,06fh,000h,000h,000h,000h,000h,080h,080h,080h	; 1b3d  .???...o........
	defb 0feh,0beh,09ch,0c0h,0c0h,0e0h,0e0h,0f0h,0ffh,0ffh,03fh,01fh,007h,001h,000h,000h	; 1b4d  ..........?.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0bch,000h,0c3h,0c3h,081h,081h,000h,000h,000h,000h	; 1b5d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,07fh,03ch,000h,0ffh,0ffh,0fch,0f8h,0e0h,088h,018h,000h	; 1b6d  ......<.........
	defb 041h,0c1h,0c1h,0c3h,083h,087h,00fh,01fh,000h,020h,010h,000h,020h,040h,0a1h,041h	; 1b7d  A........ .. @.A
	defb 03eh,07eh,07ch,07ch,0fch,0fah,0f9h,0f0h,004h,020h,008h,040h,041h,0a0h,050h,020h	; 1b8d  >~||..... .@A.P 
	defb 023h,032h,031h,061h,001h,080h,000h,020h,0afh,097h,0afh,01fh,00fh,007h,04bh,007h	; 1b9d  #21a... ......K.
	defb 00ah,007h,00bh,085h,083h,0c5h,0cbh,0c5h,08bh,085h,0c2h,0a1h,0e8h,0f5h,0feh,07fh	; 1bad  ................
	defb 0e2h,0d0h,0ffh,000h,02ah,057h,0fbh,0ffh,028h,050h,0e5h,024h,0b1h,074h,0fah,0fah	; 1bbd  ....*W..(P.$.t..
	defb 05fh,0bfh,05fh,0bfh,05fh,0bch,050h,003h,0f7h,0efh,0efh,0dfh,0dfh,00fh,0f1h,0feh	; 1bcd  _._._.P.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1bdd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1bed  ................
	defb 0aah,051h,088h,055h,0a0h,004h,090h,000h,081h,000h,000h,002h,001h,000h,001h,002h	; 1bfd  .Q.U............
	defb 014h,0a8h,011h,080h,041h,082h,041h,0a2h,042h,0a1h,052h,0a9h,054h,0e8h,035h,088h	; 1c0d  ....A.A.B.R.T.5.
	defb 085h,040h,0a8h,05ch,0afh,015h,002h,080h,055h,0a8h,000h,001h,0d5h,07fh,0aah,0d5h	; 1c1d  .@.\....U.......
	defb 00bh,015h,0aeh,05ch,0fah,0d4h,0a8h,042h,0a0h,041h,003h,047h,08eh,02eh,05ch,019h	; 1c2d  ...\...B.A.G..\.
	defb 0d7h,087h,02bh,05bh,0bdh,07eh,0dfh,075h,0c0h,0c0h,0e0h,0e0h,0f0h,0f0h,078h,07ch	; 1c3d  ..+[.~.u......x|
	defb 083h,020h,040h,010h,00ah,005h,006h,003h,0feh,0f8h,001h,000h,00bh,055h,0bfh,0ffh	; 1c4d  . @..........U..
	defb 004h,009h,026h,08bh,06fh,0dfh,0ffh,0ffh,086h,05ah,0f5h,0ffh,0ffh,0ffh,0ffh,0ffh	; 1c5d  ..&.o....Z......
	defb 000h,080h,050h,08ah,0f5h,0ffh,0ffh,0ffh,0c3h,03eh,080h,050h,0aah,0fdh,0ffh,0ffh	; 1c6d  ..P......>.P....
	defb 081h,000h,003h,025h,096h,059h,0e0h,040h,003h,003h,007h,007h,00fh,01fh,03eh,03eh	; 1c7d  ...%.Y.@......>>
	defb 0f0h,0e0h,0c0h,0c0h,080h,040h,0e0h,0f0h,008h,000h,020h,041h,000h,005h,080h,081h	; 1c8d  .....@.... A....
	defb 010h,008h,084h,044h,0a2h,0a2h,0d1h,051h,00bh,025h,013h,025h,00ah,011h,004h,001h	; 1c9d  ...D...Q.%.%....
	defb 0c2h,0e1h,0e0h,0f5h,0f0h,0e8h,0efh,05fh,0ffh,05fh,0aah,055h,088h,000h,080h,0ffh	; 1cad  ......._._.U....
	defb 0ffh,0ffh,0aah,055h,0aah,005h,000h,0e0h,0feh,0ffh,0ffh,055h,0aah,015h,000h,000h	; 1cbd  ...U.......U....
	defb 00fh,00fh,017h,08bh,017h,04bh,0a5h,012h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,0f7h	; 1ccd  .....K..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1cdd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ced  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,005h,002h,001h,002h,004h,002h,004h,000h	; 1cfd  ................
	defb 045h,0a2h,044h,082h,048h,000h,001h,022h,020h,000h,008h,000h,005h,010h,06ah,0ffh	; 1d0d  E.D.H.." .....j.
	defb 000h,005h,02fh,0ffh,05eh,015h,0a0h,090h,000h,000h,0aah,0d0h,0a1h,005h,002h,000h	; 1d1d  ../.^...........
	defb 034h,0d0h,000h,012h,044h,0d0h,0e8h,094h,03ah,035h,072h,065h,06bh,0d5h,0ceh,0d7h	; 1d2d  4...D...:5rek...
	defb 0feh,0ffh,0ffh,0ffh,0abh,057h,0bfh,07fh,0beh,0dfh,0efh,077h,0dbh,0f1h,0feh,0ffh	; 1d3d  .....W.....w....
	defb 000h,000h,080h,0c0h,0f0h,0f8h,07ch,03fh,0bfh,07fh,0a5h,053h,009h,016h,001h,000h	; 1d4d  ......|?...S....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0bdh,068h,015h,0ffh,0ffh,0ffh,0ffh,0fdh,0feh,0d4h,02ah	; 1d5d  ......h........*
	defb 0ffh,0ffh,0ffh,0ffh,0bfh,055h,0a8h,000h,0feh,0fdh,0e8h,054h,0a0h,000h,000h,000h	; 1d6d  .....U.....T....
	defb 000h,000h,001h,003h,00fh,01fh,03eh,0fch,07dh,0fbh,0f7h,0e7h,0cfh,0afh,01fh,02fh	; 1d7d  ......>.}....../
	defb 0f0h,0f9h,0fdh,0fch,0fch,0feh,0feh,0feh,002h,009h,002h,001h,012h,005h,02bh,01eh	; 1d8d  ..............+.
	defb 0e8h,068h,0d8h,09ch,094h,0b4h,06ch,0d4h,080h,0f0h,0dfh,075h,0bah,055h,03ah,01fh	; 1d9d  .h....l....u.U:.
	defb 0bah,011h,083h,07eh,095h,05ah,0ach,04ah,0ffh,0beh,03fh,01eh,01fh,00fh,00fh,00fh	; 1dad  ...~.Z.J..?.....
	defb 05fh,08fh,04bh,08dh,053h,091h,052h,091h,080h,0f8h,0d7h,0eah,0fdh,0fah,0ffh,07eh	; 1dbd  _.K.S.R........~
	defb 009h,004h,082h,061h,03fh,0a0h,020h,0a0h,07fh,0bfh,057h,02bh,017h,08bh,045h,0e2h	; 1dcd  ...a?. ...W+..E.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ddd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ded  ................
	defb 000h,000h,000h,000h,000h,000h,000h,002h,004h,008h,000h,001h,00ah,015h,00bh,083h	; 1dfd  ................
	defb 087h,001h,000h,050h,0aah,0ffh,0ffh,0feh,0ffh,07ch,0abh,016h,008h,041h,0a0h,080h	; 1e0d  ...P.....|...A..
	defb 060h,083h,015h,02fh,0bfh,07fh,0bfh,05fh,0a0h,055h,0feh,0fah,0fdh,0f4h,0e8h,0a0h	; 1e1d  `../..._.U......
	defb 021h,009h,081h,081h,011h,003h,053h,08bh,08eh,097h,0abh,097h,02bh,015h,00ah,001h	; 1e2d  !.....S.....+...
	defb 0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1e3d  ......._........
	defb 09fh,047h,0a3h,0d0h,0a6h,0d3h,0e0h,0d6h,0c0h,0f0h,0bch,0ffh,03fh,087h,050h,028h	; 1e4d  .G..........?.P(
	defb 000h,000h,000h,080h,0feh,0ffh,0ffh,01fh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh	; 1e5d  ................
	defb 000h,000h,000h,001h,07fh,0ffh,0ffh,0e0h,003h,00fh,03fh,0ffh,0fch,0e2h,001h,075h	; 1e6d  ..........?....u
	defb 0f8h,0e0h,0c4h,000h,011h,020h,005h,00bh,07fh,0bfh,07fh,0ffh,07fh,0ffh,0ffh,0feh	; 1e7d  ..... ..........
	defb 0feh,0fah,0f6h,0fah,0f6h,0ech,054h,0ach,0e1h,05fh,02ah,005h,000h,000h,0c0h,000h	; 1e8d  ......T.._*.....
	defb 0aah,042h,086h,027h,007h,00bh,00ch,018h,02eh,017h,00fh,007h,00bh,017h,08bh,087h	; 1e9d  .B.'............
	defb 0a5h,056h,0a5h,056h,0a5h,056h,0a7h,056h,007h,087h,007h,007h,007h,08bh,00bh,08bh	; 1ead  .V.V.V.V........
	defb 0d2h,091h,050h,091h,0c8h,0a9h,048h,0a8h,0ffh,07eh,0ffh,07fh,0bfh,07fh,0bfh,07fh	; 1ebd  ..P...H..~......
	defb 051h,090h,051h,090h,0c0h,0a8h,0c8h,0e8h,051h,0b2h,059h,0b8h,05dh,0bch,05ch,0beh	; 1ecd  Q.Q.....Q.Y.].\.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1edd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1eed  ................
	defb 005h,02ah,055h,02fh,05fh,02fh,05fh,03fh,041h,0a8h,054h,0eah,0fdh,0fah,0fdh,0feh	; 1efd  .*U/_/_?A.T.....
	defb 07dh,0f8h,050h,021h,002h,085h,00ah,005h,00ah,055h,0afh,05fh,0ffh,0ffh,0ffh,0ffh	; 1f0d  }.P!.....U._....
	defb 013h,045h,0b0h,0f8h,0f0h,0c1h,08ah,015h,045h,00ah,015h,00ah,015h,002h,0a1h,050h	; 1f1d  .E......E......P
	defb 073h,099h,0f1h,0e2h,0f2h,0e0h,053h,0a7h,080h,0a7h,05ch,0bfh,02bh,0c5h,0f2h,05ch	; 1f2d  s.....S...\.+..\
	defb 0afh,07fh,0ffh,0fah,0cdh,0ffh,087h,071h,0ffh,0ffh,0ffh,0bbh,044h,0aah,0fdh,0ffh	; 1f3d  .......q....D...
	defb 0a2h,040h,0a2h,049h,042h,089h,060h,09bh,094h,029h,000h,070h,0e2h,065h,042h,084h	; 1f4d  .@.IB.`..).p.eB.
	defb 000h,014h,021h,000h,000h,055h,02ah,057h,000h,094h,00ah,050h,000h,000h,0ach,003h	; 1f5d  ..!..U*W...P....
	defb 008h,041h,0a8h,020h,000h,002h,089h,054h,084h,031h,08ah,009h,002h,0a4h,0d0h,0e6h	; 1f6d  .A. ...T.1......
	defb 02fh,015h,082h,050h,03bh,04fh,0fch,07fh,0ffh,058h,083h,03ch,0f3h,0cfh,03fh,0e7h	; 1f7d  /..P;O...X.<..?.
	defb 050h,0f0h,0f0h,0e0h,0f0h,0f8h,0e0h,017h,000h,001h,0ffh,02dh,050h,000h,001h,00fh	; 1f8d  P..........-P...
	defb 034h,0e9h,050h,083h,006h,01dh,0e8h,053h,083h,085h,083h,085h,082h,041h,040h,041h	; 1f9d  4.P....S.....A@A
	defb 0a3h,0d2h,0abh,0d2h,0ebh,0d3h,0ebh,073h,04bh,09fh,01bh,0b3h,037h,0f6h,0b5h,036h	; 1fad  .......sK...7..6
	defb 050h,091h,050h,0a1h,020h,0a1h,042h,081h,0bfh,07fh,0bfh,07fh,0bfh,07fh,0bfh,07fh	; 1fbd  P.P. .B.........
	defb 0c8h,0a8h,0c9h,0a8h,0c8h,0a8h,0c9h,092h,05eh,0beh,07fh,0bfh,07fh,01eh,06dh,0f3h	; 1fcd  ........^.....m.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fdd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fed  ................
	defb 05fh,02fh,01fh,00fh,007h,040h,020h,050h,0fch,0f8h,0f1h,0c2h,015h,02bh,055h,02bh	; 1ffd  _/...@ P.....+U+
	defb 002h,0a9h,054h,0feh,0ffh,0ffh,0ffh,0ffh,0feh,07ch,0a8h,001h,000h,0c1h,090h,004h	; 200d  ..T......|......
	defb 02bh,05fh,0bfh,05fh,0bfh,04fh,097h,02ah,0f8h,0feh,0ffh,0ffh,0ffh,0ffh,0feh,0feh	; 201d  +_._.O.*........
	defb 000h,005h,00eh,091h,027h,04fh,05fh,09fh,02fh,01fh,02fh,097h,0cfh,0d7h,0cfh,0a6h	; 202d  ....'O_././.....
	defb 0ffh,0f3h,0c7h,0cfh,05fh,0bch,0a0h,000h,0fch,0f1h,0f7h,0ebh,0e6h,07eh,001h,080h	; 203d  ...._........~..
	defb 079h,0e6h,081h,07ch,0feh,0ffh,0ffh,03fh,0c8h,0c7h,01fh,08fh,09ah,041h,048h,0e6h	; 204d  y..|...?.....AH.
	defb 03eh,001h,0e9h,0fbh,0fbh,07dh,00eh,0b0h,0c1h,099h,098h,000h,000h,000h,001h,083h	; 205d  >....}..........
	defb 091h,0aah,0ffh,0feh,07eh,00ch,0f1h,0fdh,0c3h,09dh,03ch,071h,0e7h,0dfh,0ffh,0beh	; 206d  ....~.....<q....
	defb 03fh,0a0h,097h,05fh,02fh,06fh,0dah,011h,09ch,039h,0f3h,0fbh,0feh,0ddh,0f6h,0f8h	; 207d  ?.._/o...9......
	defb 0aah,040h,0abh,047h,007h,073h,0cdh,0f2h,01ah,040h,0e6h,092h,0d3h,0eah,0e8h,0f6h	; 208d  .@.G.s...@......
	defb 086h,039h,092h,066h,019h,0cbh,0e7h,09fh,042h,041h,082h,081h,00bh,057h,0afh,07fh	; 209d  .9.f....BA...W..
	defb 0e8h,070h,0f9h,0f3h,0f2h,0f8h,0e8h,0d1h,06ch,0a9h,0eah,054h,02ch,0e1h,098h,0e5h	; 20ad  .p......l..T,...
	defb 082h,005h,00ah,055h,0abh,055h,0abh,05bh,0ffh,0ffh,0ffh,0feh,0ffh,0deh,0bdh,0eah	; 20bd  ...U.U.[........
	defb 051h,090h,010h,0a2h,025h,0a2h,025h,022h,077h,0fbh,07bh,0fbh,07dh,0fdh,07dh,0feh	; 20cd  Q...%.%"w.{.}.}.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20ed  ................
	defb 02ch,07ch,038h,070h,071h,062h,045h,04ah,015h,002h,041h,090h,07ah,0bfh,0ffh,0ffh	; 20fd  ,|8pqbEJ..A.z...
	defb 0feh,0fch,07ch,038h,001h,040h,0a0h,0c2h,00bh,057h,02fh,0bfh,04fh,0b5h,00ah,081h	; 210d  ..|8.@...W/.O...
	defb 005h,0c0h,0f0h,0fch,0ffh,0ffh,0bfh,05dh,07ch,0a8h,012h,000h,0e0h,0e1h,0c2h,0c5h	; 211d  .......]|.......
	defb 0b8h,0e0h,0c6h,02ch,02ch,019h,09ah,04ah,002h,000h,0a1h,0feh,086h,000h,020h,055h	; 212d  ...,,..J...... U
	defb 00ch,073h,080h,025h,004h,005h,088h,058h,010h,0c0h,038h,046h,0a1h,054h,002h,010h	; 213d  .s.%...X..8F.T..
	defb 007h,029h,004h,003h,0c1h,030h,08ch,000h,0ebh,0e7h,06fh,00fh,03fh,05fh,0bfh,057h	; 214d  .)...0....o.?_.W
	defb 0f6h,0fch,0ffh,0ffh,0feh,0ffh,0feh,0ffh,07fh,0e4h,0fbh,07fh,0ffh,07fh,041h,030h	; 215d  ..............A0
	defb 0fdh,0bch,05fh,0abh,0f5h,0feh,0ffh,07fh,041h,03fh,0ffh,0ffh,0ffh,0ffh,0bfh,0feh	; 216d  .._.....A?......
	defb 0ffh,0feh,0f5h,0abh,0ffh,0ffh,07ch,0adh,000h,0f8h,07fh,0feh,0d5h,0a0h,000h,025h	; 217d  ......|........%
	defb 0f9h,0fdh,00eh,0e1h,0fch,0ffh,0ffh,0ebh,01ch,001h,0bfh,0bfh,03fh,0feh,0ffh,0ffh	; 218d  ............?...
	defb 0edh,0edh,07ah,0ffh,05fh,0bch,0f1h,042h,0beh,07eh,0fdh,0ebh,0a3h,017h,026h,0d6h	; 219d  ..z._..B.~....&.
	defb 0a2h,001h,0f8h,0feh,0ffh,03bh,018h,018h,0c4h,002h,015h,02ah,017h,0bfh,0cch,0e9h	; 21ad  .....;.....*....
	defb 0bbh,037h,075h,0e6h,0ceh,01fh,0bdh,065h,0d5h,023h,056h,098h,064h,09eh,039h,081h	; 21bd  .7u....e.#V.d.9.
	defb 045h,04ah,045h,08ah,085h,0a2h,015h,00bh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0fch	; 21cd  EJE.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21ed  ................
	defb 005h,022h,061h,072h,078h,07ch,07fh,07fh,0ffh,0ffh,07eh,0bdh,04ah,024h,008h,0c0h	; 21fd  ."arx|....~.J$..
	defb 0c5h,08ah,015h,00bh,057h,02bh,057h,009h,050h,0aah,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh	; 220d  ....W+W.P.......
	defb 02bh,015h,08fh,064h,0d0h,0e0h,0d0h,0e0h,08ah,015h,02bh,015h,02ah,055h,02ah,005h	; 221d  +..d......+.*U*.
	defb 0f0h,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,05fh,0eah,0fdh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh	; 222d  ......._........
	defb 0a8h,059h,0b8h,051h,0b2h,051h,0b2h,071h,0aah,05fh,0bfh,07fh,0ffh,07fh,0ffh,0ffh	; 223d  .Y.Q.Q.q._......
	defb 0cch,0feh,0fch,0feh,0fch,0feh,0feh,0ffh,022h,004h,010h,042h,025h,053h,02fh,017h	; 224d  ........"..B%S/.
	defb 0beh,055h,003h,0abh,076h,0f6h,0f6h,0f6h,0c0h,080h,001h,003h,001h,000h,000h,000h	; 225d  .U..v...........
	defb 03fh,01fh,08dh,0cah,087h,007h,007h,007h,0dfh,0ffh,0ffh,0bfh,06fh,0feh,0fdh,0ffh	; 226d  ?...........o...
	defb 0f2h,0ffh,0ffh,0ffh,0ffh,0fbh,074h,0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,05eh,0ffh,0ffh	; 227d  ......t......^..
	defb 0aah,0d7h,0fch,0e0h,000h,0b2h,0ffh,0e8h,0fah,0d5h,0eah,0ffh,0feh,0feh,0fch,0fdh	; 228d  ................
	defb 00dh,054h,080h,01fh,07fh,0ffh,0bch,073h,066h,046h,013h,022h,097h,086h,00fh,06fh	; 229d  .T.....sfF."...o
	defb 059h,0ddh,05ch,03eh,0bfh,07fh,0ffh,0ffh,067h,073h,0bbh,039h,06ch,09eh,0feh,0ffh	; 22ad  Y.\>....gs.9l...
	defb 0feh,0fdh,0f3h,0feh,01fh,0c2h,054h,05dh,062h,094h,0c8h,010h,041h,080h,005h,02fh	; 22bd  ......T]b...A../
	defb 015h,02bh,017h,0abh,057h,0afh,07fh,0ffh,0fch,0fch,0fah,0fah,0f2h,0e6h,0ceh,09eh	; 22cd  .+..W...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22ed  ................
	defb 07fh,07fh,03fh,05fh,03fh,04ah,015h,002h,0f1h,0f2h,0e1h,0a2h,045h,08ah,005h,00bh	; 22fd  ..?_?J......E...
	defb 002h,0a0h,054h,0aah,055h,0feh,0ffh,0ffh,0ffh,0bfh,05eh,02fh,005h,08ah,044h,0a0h	; 230d  ..T.U.....^/..D.
	defb 0c2h,045h,08bh,017h,02fh,017h,02fh,057h,080h,0f0h,0feh,0ffh,0ffh,0ffh,0ffh,0ffh	; 231d  .E.././W........
	defb 0aah,005h,000h,0e0h,0ffh,0ffh,0ffh,0ffh,0beh,055h,02ah,000h,080h,0ffh,0ffh,0ffh	; 232d  .........U*.....
	defb 0b2h,061h,0e2h,001h,000h,000h,0e0h,0c1h,0ffh,07fh,0ffh,05dh,02ah,000h,000h,055h	; 233d  .a.........]*..U
	defb 0ffh,0feh,0ffh,0deh,0abh,002h,000h,050h,02fh,01fh,02fh,01fh,02fh,057h,017h,009h	; 234d  .......P/././W..
	defb 0fah,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,05fh,000h,000h,080h,0d4h,0efh,0d7h,0edh,0fbh	; 235d  ......._........
	defb 007h,00fh,00fh,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0fbh,0ffh,0ffh	; 236d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0d4h,0e8h,0ffh,0ffh,0fdh,0eah,0c0h,020h,040h,0afh,0fdh	; 237d  ............ @..
	defb 07fh,0ffh,0fch,0f8h,0f8h,0f8h,0f0h,0f0h,0f9h,0fbh,002h,0e5h,0f9h,0feh,0ffh,0ffh	; 238d  ................
	defb 0ach,07bh,0ffh,07fh,0ffh,07fh,09eh,0e1h,0afh,0dfh,09fh,05fh,0bfh,0bfh,07fh,0ffh	; 239d  .{........._....
	defb 0e7h,0eah,0ddh,0dfh,0dfh,0dfh,0efh,0efh,03fh,0dfh,0dfh,0efh,0efh,0efh,0ffh,0ffh	; 23ad  ........?.......
	defb 0a3h,080h,0d4h,0c2h,0e4h,0e0h,0fch,0f7h,0c7h,071h,010h,084h,055h,0ebh,03dh,008h	; 23bd  .........q..U.=.
	defb 0feh,0f0h,002h,016h,070h,0d8h,042h,005h,01eh,094h,02ch,05ch,0f0h,0e2h,0b0h,0e4h	; 23cd  ....p.B...,\....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23ed  ................
	defb 000h,028h,076h,07ah,07ch,074h,078h,068h,015h,02bh,017h,02bh,057h,0abh,057h,0abh	; 23fd  .(vz|txh.+.+W.W.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d0h,0e0h,0d0h,0e2h,0c1h,0eah,0c5h,082h	; 240d  ................
	defb 02bh,014h,041h,080h,050h,0a2h,05dh,0ffh,0ffh,0bfh,05fh,025h,00ah,000h,060h,0d5h	; 241d  +.A.P.]..._%..`.
	defb 0ffh,0ffh,0ffh,0ffh,057h,0aah,005h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,02fh,056h	; 242d  ....W........./V
	defb 082h,045h,08bh,0c5h,08bh,047h,00bh,095h,0ffh,0ffh,0efh,0d5h,0c0h,0f1h,0eah,0ffh	; 243d  .E...G..........
	defb 0ffh,0ffh,0fdh,0feh,0fdh,0feh,0ffh,0feh,080h,085h,092h,081h,0d2h,0c5h,04bh,0d5h	; 244d  ..............K.
	defb 035h,000h,056h,02fh,0bfh,0fch,0f3h,0ech,04eh,001h,0eah,0edh,0f5h,007h,081h,000h	; 245d  5.V/....N.......
	defb 013h,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cbh,0ffh,0fah,0d5h,0eah,0ffh,0ffh	; 246d  ................
	defb 0ffh,0feh,080h,004h,010h,0bah,057h,0feh,0eah,090h,020h,000h,008h,0a4h,059h,07fh	; 247d  ......W... ...Y.
	defb 0f0h,0f0h,0f0h,0f0h,0f8h,0f8h,0f8h,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 248d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0fbh,0afh,0ffh,0f7h,0ffh,0dfh,0bfh,0ffh,0ffh,0ffh	; 249d  ................
	defb 0afh,05fh,07fh,0bfh,07fh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 24ad  ._..............
	defb 007h,007h,003h,003h,003h,001h,001h,001h,0c0h,0e0h,0f8h,0fch,0feh,0feh,0ffh,0ffh	; 24bd  ................
	defb 00ah,017h,01dh,0bah,068h,030h,003h,004h,0c5h,089h,012h,025h,04bh,095h,00bh,05fh	; 24cd  ....h0.....%K.._
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24ed  ................
	defb 070h,060h,050h,060h,040h,063h,007h,042h,055h,02ah,015h,00ah,005h,082h,040h,0a0h	; 24fd  p`P`@c.BU*....@.
	defb 0ffh,0ffh,0ffh,0ffh,05fh,0aeh,05fh,02eh,045h,0abh,045h,08bh,045h,0aah,045h,082h	; 250d  ...._._.E.E.E.E.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,02fh,007h,089h,0f4h,0fdh	; 251d  .........../....
	defb 0c4h,0a8h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,009h,002h,000h,0a8h,0fah,0fdh,0feh,0fdh	; 252d  ................
	defb 00ah,095h,00bh,005h,002h,000h,000h,014h,0ffh,0ffh,0ffh,07fh,0bfh,055h,00ah,001h	; 253d  .............U..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,057h,04bh,0e7h,0ebh,0e4h,0e2h,0b5h,0b1h,055h	; 254d  .......WK......U
	defb 0d8h,0b0h,060h,0e0h,0c0h,0c0h,0c0h,080h,00ch,01eh,01fh,00fh,006h,000h,000h,000h	; 255d  ..`.............
	defb 07fh,03fh,01fh,00fh,00fh,007h,007h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 256d  .?..............
	defb 0bfh,0ffh,0ffh,0ffh,0ffh,0dfh,0bfh,0dfh,0fah,0f5h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 257d  ................
	defb 0f6h,0efh,0ffh,0ffh,0ffh,0f8h,0b4h,023h,07fh,03fh,0dfh,0dfh,00fh,08fh,00fh,0c3h	; 258d  .......#.?......
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0feh,0fdh,0f3h,0fbh,0fbh,0fbh,0f7h,0f7h,0d7h,0a6h,0ceh	; 259d  ................
	defb 0f7h,0bfh,0f7h,077h,077h,0efh,0efh,0cfh,07fh,0ffh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh	; 25ad  ...ww...........
	defb 0feh,0beh,0feh,0bfh,0bfh,0bfh,0bfh,0bfh,0ffh,0ffh,0feh,07eh,07ch,078h,0b0h,0a2h	; 25bd  ...........~|x..
	defb 018h,061h,00ah,015h,04bh,017h,0bfh,0ffh,0bfh,05fh,0bfh,0ffh,0ffh,0ffh,0feh,0feh	; 25cd  .a..K...._......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 25dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 25ed  ................
	defb 005h,04ah,005h,00ah,017h,02bh,017h,02fh,054h,0aah,055h,0fbh,0ffh,0ffh,0ffh,0ffh	; 25fd  .J...+./T.U.....
	defb 015h,00ah,041h,0a0h,0d8h,0f5h,0ffh,0ffh,045h,082h,000h,000h,000h,000h,081h,082h	; 260d  ..A.....E.......
	defb 05fh,0afh,057h,005h,002h,000h,040h,0a0h,0ffh,0ffh,0ffh,07fh,0afh,057h,00ah,005h	; 261d  _.W...@......W..
	defb 053h,0c5h,0ebh,0ffh,0ffh,0ffh,0ffh,05fh,0feh,0fdh,0feh,0ffh,0feh,0fdh,0feh,0fch	; 262d  S......_........
	defb 02ah,015h,02fh,01fh,02fh,01fh,02fh,05fh,080h,050h,0aah,0ffh,0ffh,0ffh,0ffh,0ffh	; 263d  *./././_.P......
	defb 00ah,001h,0c0h,0a8h,0fdh,0ffh,0ffh,0ffh,031h,021h,012h,002h,009h,0a5h,0fah,0fch	; 264d  ........1!......
	defb 080h,080h,080h,080h,000h,080h,0e0h,03ch,000h,000h,000h,000h,000h,000h,000h,000h	; 265d  .......<........
	defb 007h,007h,007h,007h,00fh,00fh,01ah,024h,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0bfh,076h	; 266d  .......$.......v
	defb 0dfh,0ffh,0ffh,0efh,0dfh,0efh,0bfh,06bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0f5h	; 267d  .......k........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,057h,0f8h,0ffh,0ffh,0fah,0a4h,050h,0e7h,0ffh	; 268d  .......W.....P..
	defb 037h,08bh,0c7h,0e7h,0b5h,0e2h,0c8h,093h,08eh,05fh,09dh,03dh,03dh,07dh,0fbh,0fbh	; 269d  7........_.==}..
	defb 0efh,0cfh,0efh,0cfh,0efh,0cfh,0cfh,09fh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 26ad  ................
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,03fh,03fh,01fh,01fh,01fh,01fh,00fh,00fh	; 26bd  ........??......
	defb 07fh,0ffh,0ffh,0ffh,0eeh,0a0h,0a0h,000h,0fch,0f8h,0f0h,040h,000h,002h,001h,0aah	; 26cd  ...........@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 26dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 26ed  ................
	defb 017h,02fh,017h,02fh,05fh,02fh,05fh,02fh,0abh,0c4h,0a1h,0c2h,095h,0efh,0ffh,0ffh	; 26fd  ././_/_/........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fah,085h,082h,085h,08ah,085h,082h,085h,0c2h	; 270d  ................
	defb 055h,0aah,055h,0aah,07fh,0bfh,07fh,0ffh,002h,0a0h,050h,0a8h,054h,0aah,0f5h,0eah	; 271d  U.U.......P.T...
	defb 0afh,05fh,02fh,015h,00ah,085h,042h,0a0h,0fah,0fch,0fah,0dch,0b2h,050h,0aah,054h	; 272d  ._/...B......P.T
	defb 03fh,05fh,03fh,05fh,03fh,05fh,02fh,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 273d  ?_?_?_/_........
	defb 0ffh,0ffh,0ffh,0feh,0fdh,0fbh,0f6h,0ech,0fah,0e0h,09ch,070h,0c0h,080h,000h,000h	; 274d  ...........p....
	defb 0f3h,00eh,003h,000h,000h,006h,00fh,00fh,0e0h,07fh,0ffh,0ffh,07fh,03fh,01fh,08fh	; 275d  .............?..
	defb 04fh,0bfh,0bfh,0bfh,0dfh,0dfh,0dfh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 276d  O...............
	defb 0fbh,0f5h,0fbh,0ffh,0feh,0ffh,0ffh,0feh,0ebh,0ffh,0ffh,0ffh,0ffh,07fh,07fh,0bfh	; 277d  ................
	defb 0ebh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0f8h,0f0h,0f0h,0f0h,0f0h,0f8h	; 278d  ................
	defb 00fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0f7h,0f7h,0efh,0e8h,0c0h,0c0h,080h	; 279d  ................
	defb 0dfh,09fh,09fh,03fh,0bfh,07fh,07fh,07fh,0dfh,0eeh,0eeh,0eeh,0eeh,0edh,0edh,0e8h	; 27ad  ...?............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,0e4h,0e0h,0e0h,0e0h,0e4h,0c2h,015h,02bh	; 27bd  ...............+
	defb 000h,00ah,045h,02ah,055h,0afh,076h,0ffh,055h,0abh,055h,0bfh,0feh,0dfh,0feh,0fdh	; 27cd  ..E*U.v.U.U.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 27dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 27ed  ................
	defb 055h,02ah,010h,000h,000h,000h,006h,000h,0eah,080h,000h,000h,046h,0a8h,0e8h,0a6h	; 27fd  U*..........F...
	defb 0ach,000h,000h,000h,0c0h,080h,0cch,0e0h,005h,002h,001h,002h,000h,000h,000h,000h	; 280d  ................
	defb 07fh,0ffh,03fh,0ffh,0bfh,057h,00bh,000h,0f5h,0feh,0ffh,0ffh,0ffh,0ffh,06fh,015h	; 281d  ..?..W........o.
	defb 050h,0aah,075h,0bah,0fdh,0ffh,0ffh,0ffh,008h,000h,040h,0a8h,0e5h,0fah,0fdh,0feh	; 282d  P.u.......@.....
	defb 02fh,015h,02ah,000h,015h,02ah,017h,00fh,0feh,0d5h,0a8h,055h,000h,0aah,0ddh,0ffh	; 283d  /.*..*.....U....
	defb 0ech,058h,058h,058h,030h,0b0h,0b0h,0b0h,000h,000h,000h,000h,000h,000h,000h,000h	; 284d  .XXX0...........
	defb 007h,007h,003h,001h,000h,000h,000h,000h,08fh,0c7h,0c6h,083h,002h,003h,003h,003h	; 285d  ................
	defb 0efh,0efh,0a7h,047h,037h,0ffh,0f7h,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 286d  ...G7...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,05fh,0bfh,0dfh,0efh,0f7h,0efh,0fbh	; 287d  ........?_......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0e0h,011h,0ffh,0fch,0f8h,0e0h,0c0h,008h,015h,06eh	; 288d  ...............n
	defb 0feh,0e8h,052h,0bfh,0efh,0dfh,0ffh,0ffh,004h,02ah,0d5h,0ffh,0ffh,0feh,0f5h,0e0h	; 289d  ..R......*......
	defb 07fh,03fh,0bfh,08fh,0e1h,09ch,040h,00ah,0f0h,0eah,0efh,0efh,0cch,000h,049h,0a2h	; 28ad  .?....@.......I.
	defb 00dh,0dfh,077h,0ffh,003h,085h,05fh,0ffh,07dh,0dbh,0ffh,027h,06fh,0bfh,0ffh,0ffh	; 28bd  ..w..._.}..'o...
	defb 0bfh,0ffh,0feh,0fdh,0ffh,0ffh,0ffh,0ffh,0eah,0d5h,0afh,07fh,0ffh,0ffh,0ffh,0ffh	; 28cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28dd  ................

; ----------------------------------------------------------------------
; DATOS suelto_28ED: Tres bytes que nadie usa
;   0x28ed..0x28f0  (3 bytes)
DATA_suelto_28ED:
	defb 001h,0ffh,0ffh	; 28ed

; ----------------------------------------------------------------------
; DATOS colores_de_la_portada: 768, como los del Spectrum
;   0x28f0..0x2bf0  (768 bytes)
DATA_colores_de_la_portada:
	defb 000h,000h,007h,007h,007h,007h,047h,045h,047h,007h,007h,007h,007h,007h,007h,007h	; 28f0  ......GEG.......
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,004h,000h,000h	; 2900  ................
	defb 000h,000h,007h,007h,007h,007h,045h,045h,047h,047h,007h,007h,007h,007h,007h,007h	; 2910  ......EEGG......
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,004h,004h,000h,000h	; 2920  ................
	defb 000h,000h,004h,004h,007h,007h,045h,045h,047h,047h,047h,047h,007h,007h,044h,044h	; 2930  ......EEGGGG..DD
	defb 044h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,004h,004h,044h,000h,000h	; 2940  D............D..
	defb 000h,000h,044h,044h,004h,047h,045h,04dh,07dh,07dh,07dh,047h,044h,044h,044h,044h	; 2950  ..DD.GEM}}}GDDDD
	defb 044h,044h,044h,007h,007h,007h,007h,007h,007h,007h,007h,004h,044h,044h,000h,000h	; 2960  DDD.........DD..
	defb 000h,000h,074h,074h,044h,044h,045h,04dh,07dh,07dh,06fh,044h,044h,044h,044h,044h	; 2970  ..ttDDEM}}oDDDDD
	defb 07ch,07ch,044h,044h,007h,007h,007h,007h,007h,004h,004h,044h,044h,074h,000h,000h	; 2980  ||DD.......DDt..
	defb 000h,000h,004h,044h,044h,044h,044h,045h,04dh,07dh,06ch,074h,044h,044h,044h,044h	; 2990  ...DDDDEM}ltDDDD
	defb 044h,044h,044h,044h,044h,007h,004h,004h,004h,004h,004h,044h,044h,044h,000h,000h	; 29a0  DDDDD......DDD..
	defb 000h,000h,034h,004h,004h,004h,004h,045h,045h,045h,004h,044h,044h,044h,044h,044h	; 29b0  ..4....EEE.DDDDD
	defb 044h,044h,044h,044h,044h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,000h	; 29c0  DDDDD...........
	defb 000h,000h,034h,004h,004h,004h,004h,004h,004h,004h,014h,044h,044h,044h,04ch,04ch	; 29d0  ..4........DDDLL
	defb 04ch,044h,044h,044h,054h,004h,004h,004h,004h,004h,004h,004h,044h,044h,000h,000h	; 29e0  LDDDT.......DD..
	defb 000h,000h,004h,004h,004h,004h,004h,004h,004h,004h,014h,04ch,044h,044h,04ch,04ch	; 29f0  ...........LDDLL
	defb 04ch,044h,044h,04ch,054h,004h,004h,004h,004h,004h,004h,004h,004h,044h,000h,000h	; 2a00  LDDLT........D..
	defb 000h,000h,004h,004h,004h,004h,004h,004h,003h,003h,014h,00ch,044h,044h,04ch,04ch	; 2a10  ............DDLL
	defb 04ch,044h,054h,00bh,054h,004h,003h,004h,004h,004h,004h,004h,044h,054h,000h,000h	; 2a20  LDT.T.......DT..
	defb 000h,000h,004h,004h,004h,004h,004h,004h,004h,004h,004h,00ch,051h,054h,04ch,04ch	; 2a30  ............QTLL
	defb 04ch,044h,051h,00ah,044h,004h,003h,004h,004h,004h,004h,004h,044h,054h,000h,000h	; 2a40  LDQ.D.......DT..
	defb 000h,000h,004h,004h,004h,004h,004h,004h,004h,004h,004h,00ch,00ah,00ah,00ah,00ah	; 2a50  ................
	defb 00ah,00ah,00ah,04ch,044h,004h,004h,004h,004h,004h,004h,004h,044h,054h,000h,000h	; 2a60  ...LD.......DT..
	defb 000h,000h,004h,004h,004h,006h,006h,006h,006h,004h,004h,004h,00ch,00ah,00ah,00ah	; 2a70  ................
	defb 00ah,00ah,00ch,044h,044h,004h,004h,004h,004h,004h,004h,044h,004h,044h,000h,000h	; 2a80  ...DD......D.D..
	defb 000h,000h,006h,006h,046h,006h,006h,006h,006h,004h,004h,004h,004h,00ch,00ch,00ch	; 2a90  ....F...........
	defb 00ch,00ch,004h,044h,044h,004h,004h,004h,004h,004h,004h,044h,044h,044h,000h,000h	; 2aa0  ...DD......DDD..
	defb 000h,000h,046h,046h,006h,006h,006h,006h,006h,004h,004h,004h,004h,006h,006h,006h	; 2ab0  ..FF............
	defb 006h,006h,044h,044h,044h,004h,004h,004h,004h,004h,004h,044h,044h,044h,000h,000h	; 2ac0  ..DDD......DDD..
	defb 000h,000h,046h,046h,006h,006h,006h,006h,005h,004h,004h,004h,005h,046h,046h,047h	; 2ad0  ..FF.........FFG
	defb 046h,005h,044h,044h,045h,005h,004h,044h,044h,004h,044h,044h,004h,044h,000h,000h	; 2ae0  F.DDE..DD.DD.D..
	defb 000h,000h,006h,006h,006h,006h,006h,006h,005h,005h,005h,005h,005h,046h,046h,046h	; 2af0  .............FFF
	defb 046h,046h,066h,066h,044h,044h,044h,044h,045h,044h,044h,044h,004h,044h,000h,000h	; 2b00  FFffDDDDEDDD.D..
	defb 000h,000h,006h,006h,006h,006h,006h,046h,046h,046h,046h,046h,046h,046h,046h,047h	; 2b10  .......FFFFFFFFG
	defb 046h,046h,046h,046h,066h,044h,045h,045h,045h,045h,044h,044h,044h,044h,000h,000h	; 2b20  FFFFfDEEEEDDDD..
	defb 000h,000h,006h,006h,006h,006h,006h,006h,006h,006h,046h,046h,046h,046h,046h,046h	; 2b30  ..........FFFFFF
	defb 046h,046h,066h,066h,06ch,045h,04dh,04dh,045h,045h,045h,044h,044h,004h,000h,000h	; 2b40  FFfflEMMEEEDD...
	defb 000h,000h,006h,006h,006h,006h,006h,006h,006h,006h,006h,07eh,046h,046h,046h,046h	; 2b50  ...........~FFFF
	defb 046h,066h,066h,066h,06ch,07dh,07dh,07dh,045h,045h,06fh,047h,004h,044h,000h,000h	; 2b60  Ffffl}}}EEoG.D..
	defb 000h,000h,006h,006h,006h,006h,006h,03eh,006h,006h,046h,046h,046h,046h,046h,047h	; 2b70  .......>..FFFFFG
	defb 046h,046h,046h,046h,046h,045h,07dh,04dh,04dh,07dh,04dh,047h,044h,044h,000h,000h	; 2b80  FFFFFE}MM}MGDD..
	defb 000h,000h,006h,006h,006h,006h,006h,006h,03eh,006h,046h,046h,046h,046h,046h,046h	; 2b90  ........>.FFFFFF
	defb 046h,046h,046h,046h,046h,066h,045h,04dh,04dh,07dh,04dh,06ch,044h,044h,000h,000h	; 2ba0  FFFFFfEMM}MlDD..
	defb 000h,000h,006h,03eh,006h,006h,006h,006h,006h,006h,046h,046h,046h,046h,046h,046h	; 2bb0  ...>......FFFFFF
	defb 046h,046h,046h,046h,046h,06eh,045h,045h,045h,07dh,045h,045h,044h,044h,000h,000h	; 2bc0  FFFFFnEEE}EEDD..
	defb 000h,000h,006h,006h,006h,006h,006h,006h,006h,006h,046h,046h,046h,046h,047h,046h	; 2bd0  ..........FFFFGF
	defb 046h,046h,046h,046h,066h,066h,044h,044h,045h,045h,044h,044h,044h,044h,000h,000h	; 2be0  FFFFffDDEEDDDD..

; ----------------------------------------------------------------------
; DATOS suelto_2BF0: El final de una rutina que nadie llama
;   0x2bf0..0x2bf3  (3 bytes)
DATA_suelto_2BF0:
	defb 0e1h,0fbh,0c9h	; 2bf0

; ----------------------------------------------------------------------
; DATOS variables: Primero la ficha de la fase, y luego las de la partida
;   0x2bf3..0x2c36  (67 bytes)
DATA_variables:
	defb 000h,000h,000h,000h,000h,000h,012h,001h,002h,001h,001h,0c8h,0c0h,010h,010h,001h	; 2bf3  ................
	defb 000h,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c03  .8..............
	defb 000h,000h,000h,018h,010h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c13  .....x..........
	defb 000h,078h,000h,000h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c23  .x..............
	defb 000h,000h,000h	; 2c33

; ======================================================================
; CODIGO 0x2c36..0x2c38  (2 bytes)
; ======================================================================


una_vuelta:		; Mueve a Mad Mix, mira que pisa y lo pinta todo
	jr $+106		;2c36   ; el mando, y si puede ir hacia alli

; ----------------------------------------------------------------------
; DATOS rumbo_de_cada_mando: De los cuatro bits a uno de cinco rumbos
;   0x2c38..0x2c48  (16 bytes)
DATA_rumbo_de_cada_mando:
	defb 000h,001h,002h,001h,003h,001h,002h,003h,004h,001h,002h,001h,003h,001h,002h,001h	; 2c38  ................

; ----------------------------------------------------------------------
; DATOS dibujos_de_mad_mix: Donde estan los de cada forma, con cuatro pasos
;   por rumbo; el bit 7, girado
;   0x2c48..0x2ca0  (88 bytes)
DATA_dibujos_de_mad_mix:
	defb 050h,02ch,064h,02ch,078h,02ch,08ch,02ch,0feh,0feh,0feh,0feh,000h,001h,002h,001h	; 2c48  P,d,x,.,........
	defb 080h,081h,082h,081h,003h,004h,005h,004h,006h,006h,006h,006h,0feh,0feh,0feh,0feh	; 2c58  ................
	defb 007h,008h,009h,008h,087h,088h,089h,088h,00ah,039h,00bh,039h,006h,006h,006h,006h	; 2c68  .........9.9....
	defb 0feh,0feh,0feh,0feh,010h,011h,012h,011h,090h,091h,092h,091h,013h,018h,014h,018h	; 2c78  ................
	defb 015h,019h,016h,019h,0feh,0feh,0feh,0feh,00dh,00dh,00dh,00dh,08dh,08dh,08dh,08dh	; 2c88  ................
	defb 00eh,00eh,00eh,00eh,00fh,00fh,00fh,00fh	; 2c98  ........

; ======================================================================
; CODIGO 0x2ca0..0x2e3c  (412 bytes)
; ======================================================================


mueve_a_mad_mix:		; El mando, y si puede ir hacia alli
	ld a,(02c10h)		;2ca0   ; hacia donde va
	push af			;2ca3   ; guarda A y banderas, que saldra en BC
	ld a,(060cah)		;2ca4   ; la fase de demostracion
	and a			;2ca7   ; es cero? (la fase de demostracion)
	jr z,mueve_a_mad_mix_1		;2ca8   ; si: adelante, a 0x2CAD: E, las cinco teclas y la pausa
	ld a,d			;2caa
	jr mueve_a_mad_mix_2		;2cab   ; adelante, a 0x2CB0: lo que dice el mando
mueve_a_mad_mix_1:
	call 08e3ch		;2cad   ; E, las cinco teclas y la pausa
mueve_a_mad_mix_2:
	ld (02c15h),a		;2cb0   ; guarda lo que dice el mando
	ld b,a			;2cb3
	and 010h		;2cb4   ; A: solo los bits de 0x10
	ld hl,02c1ch		;2cb6   ; el fuego de antes
	ld c,000h		;2cb9   ; 0, para C en el fuego de antes
	jr z,mueve_a_mad_mix_3		;2cbb   ; si: adelante, a 0x2CC6: el sitio de Mad Mix en la ventana
	ld a,(hl)			;2cbd   ; lee el fuego de antes
	and a			;2cbe   ; mira si A es cero
	jr nz,mueve_a_mad_mix_4		;2cbf   ; no: adelante, a 0x2CC8: el sitio de Mad Mix en la ventana
	ld c,001h		;2cc1   ; 1, para C en el fuego de antes
	ld (hl),c			;2cc3   ; guarda C en el fuego de antes
	jr mueve_a_mad_mix_4		;2cc4   ; adelante, a 0x2CC8: el sitio de Mad Mix en la ventana
mueve_a_mad_mix_3:
	ld (hl),000h		;2cc6   ; 0, en el fuego de antes
mueve_a_mad_mix_4:
	inc hl			;2cc8   ; HL al byte siguiente de el fuego de antes
	ld (hl),c			;2cc9   ; guarda C en el fuego de antes
	ld a,b			;2cca
	ld bc,(02c16h)		;2ccb   ; el sitio de Mad Mix en la ventana
	call 08cb6h		;2ccf   ; HL, la que hay en B, C
	pop bc			;2cd2   ; BC, con lo que habia en A y banderas
	and 00fh		;2cd3   ; A: solo los bits de 0x0F
	ld c,a			;2cd5
	ld a,(02c1ah)		;2cd6   ; hacia donde obliga a ir
	and a			;2cd9   ; es cero? (hacia donde obliga a ir)
	jr z,mueve_a_mad_mix_5		;2cda   ; si: adelante, a 0x2CDD
	ld c,a			;2cdc
mueve_a_mad_mix_5:
	push de			;2cdd   ; guarda DE mientras llama a se_puede_pasar
	ld a,e			;2cde
	ld e,00fh		;2cdf
	and 003h		;2ce1   ; A: solo los bits de 3
	jr z,mueve_a_mad_mix_6		;2ce3   ; si: adelante, a 0x2CE7
	ld e,003h		;2ce5
mueve_a_mad_mix_6:
	ld a,d			;2ce7
	and 003h		;2ce8   ; A: solo los bits de 3
	jr z,mueve_a_mad_mix_7		;2cea   ; si: adelante, a 0x2CEE
	ld e,00ch		;2cec
mueve_a_mad_mix_7:
	ld a,c			;2cee
	and e			;2cef
	jr nz,mira_el_paso		;2cf0   ; no: si no puede girar, sigue como iba
	ld a,b			;2cf2
mira_el_paso:		; Si no puede girar, sigue como iba
	ld c,a			;2cf3
	ld (02c10h),a		;2cf4   ; guarda hacia donde va
	call se_puede_pasar		;2cf7   ; que loseta hay en esa direccion
	jr nz,mira_el_paso_1		;2cfa   ; no: adelante, a 0x2D04: dos bytes por rutina
	ld a,b			;2cfc
	ld c,a			;2cfd
	ld (02c10h),a		;2cfe   ; guarda hacia donde va
	call se_puede_pasar		;2d01   ; que loseta hay en esa direccion
mira_el_paso_1:
	add a,a			;2d04   ; dos bytes por rutina
	push hl			;2d05   ; guarda HL: hace falta para otra cosa (los pasos de la muerte)
	ld l,a			;2d06
	ld a,(02c0fh)		;2d07   ; los pasos de la muerte
	and a			;2d0a   ; es cero? (los pasos de la muerte)
	jr z,segun_la_loseta		;2d0b   ; si: salta a la rutina de lo que este pisando
	ld l,000h		;2d0d
segun_la_loseta:		; Salta a la rutina de lo que este pisando
	ld a,l			;2d0f
	ld hl,02e3ch		;2d10   ; la rutina de cada clase
	add a,l			;2d13   ; A + la rutina de cada clase, byte bajo
	ld l,a			;2d14
	ld a,h			;2d15
	adc a,000h		;2d16   ; A + 0, con el acarreo
	ld h,a			;2d18
	ld e,(hl)			;2d19   ; E, byte bajo de la direccion leida
	inc hl			;2d1a   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;2d1b   ; D, byte alto de la direccion leida
	push de			;2d1c   ; DE pasa a IX
	pop ix		;2d1d   ; y ya esta en IX
	ld a,c			;2d1f
	and 00fh		;2d20   ; A: solo los bits de 0x0F
	ld b,c			;2d22
	ld hl,02c38h		;2d23   ; de los cuatro bits a uno de cinco rumbos
	add a,l			;2d26   ; A + de los cuatro bits a uno de cinco rumbos
	ld l,a			;2d27
	ld c,(hl)			;2d28
	pop hl			;2d29   ; HL otra vez: los pasos de la muerte
	pop de			;2d2a   ; DE otra vez: los pasos de la muerte
	ld a,(02c0fh)		;2d2b   ; los pasos de la muerte
	and a			;2d2e   ; es cero? (los pasos de la muerte)
	ld a,(02c2dh)		;2d2f   ; en que esta convertido
	jr nz,ya_lo_ha_pisado		;2d32   ; no: descuenta lo que dure el poder y elige el dibujo
	and a			;2d34   ; es cero? (en que esta convertido)
	jp (ix)		;2d35
ya_lo_ha_pisado:		; Descuenta lo que dure el poder y elige el dibujo
	and 007h		;2d37   ; en que esta convertido: solo los bits de 7
	ld e,a			;2d39   ; en que esta convertido, a E
	cp 001h		;2d3a   ; en que esta convertido: 1?
	jr nz,mira_si_es_hipopotamo		;2d3c   ; no: tambien se acaba
	ld hl,02c0eh		;2d3e   ; lo que queda de poder
	dec (hl)			;2d41   ; lo que queda de poder - 1
	jr z,se_acaba_el_poder		;2d42   ; si: calla la musica y vuelve a ser una bola
	ld a,(hl)			;2d44   ; lee lo que queda de poder
	cp 03ch		;2d45   ; lo que queda de poder: 0x3C?
	jr nc,mira_si_es_hipopotamo		;2d47   ; no: tambien se acaba
	and 001h		;2d49   ; lo que queda de poder: solo los bits de 1
	ld a,030h		;2d4b   ; 0x30, para el color de Mad Mix
	jr z,ya_lo_ha_pisado_1		;2d4d   ; si: adelante, a 0x2D52: el color de Mad Mix
	ld a,(02c18h)		;2d4f   ; el color de antes
ya_lo_ha_pisado_1:
	ld (02c24h),a		;2d52   ; guarda el color de Mad Mix
	jr mira_si_es_hipopotamo		;2d55   ; tambien se acaba
se_acaba_el_poder:		; Calla la musica y vuelve a ser una bola
	call 0cf8bh		;2d57   ; las tres, a una partitura vacia
	xor a			;2d5a   ; A a cero, para si los bichos huyen
	ld (02c0dh),a		;2d5b   ; guarda si los bichos huyen
	ld (02c2dh),a		;2d5e   ; guarda en que esta convertido
mira_si_es_hipopotamo:		; Tambien se acaba
	cp 002h		;2d61   ; en que esta convertido: 2?
	jr nz,elige_el_dibujo		;2d63   ; no: segun en que este convertido, hacia donde mire y el paso
	ld hl,02c0eh		;2d65   ; lo que queda de poder
	dec (hl)			;2d68   ; lo que queda de poder - 1
	jr z,se_acaba_el_hipopotamo		;2d69   ; si: vuelve a ser una bola
	ld a,(hl)			;2d6b   ; lee lo que queda de poder
	cp 03ch		;2d6c   ; lo que queda de poder: 0x3C?
	jr nc,elige_el_dibujo		;2d6e   ; no: segun en que este convertido, hacia donde mire y el paso
	and 001h		;2d70   ; lo que queda de poder: solo los bits de 1
	ld a,(09147h)		;2d72   ; el color de la fase
	jr nz,mira_si_es_hipopotamo_1		;2d75   ; no: adelante, a 0x2D79: el color del laberinto
	xor 040h		;2d77   ; el color de la fase, con los bits de 0x40 del reves
mira_si_es_hipopotamo_1:
	ld (02c04h),a		;2d79   ; guarda el color del laberinto
	ld (02c24h),a		;2d7c   ; guarda el color de Mad Mix
	jr elige_el_dibujo		;2d7f   ; segun en que este convertido, hacia donde mire y el paso
se_acaba_el_hipopotamo:		; Vuelve a ser una bola
	ld a,(02c18h)		;2d81   ; el color de antes
	ld (02c24h),a		;2d84   ; guarda el color de Mad Mix
	xor a			;2d87   ; A a cero, para si los bichos huyen
	ld (02c0dh),a		;2d88   ; guarda si los bichos huyen
	ld (02c2dh),a		;2d8b   ; guarda en que esta convertido
elige_el_dibujo:		; Segun en que este convertido, hacia donde mire y el paso
	ld a,e			;2d8e   ; en que esta convertido, a A
	add a,a			;2d8f   ; dos bytes por forma
	ld hl,02c48h		;2d90   ; donde estan los de cada forma, con cuatro pasos por rumbo
	add a,l			;2d93   ; lo que hay que saltar en la tabla
	ld l,a			;2d94   ; y la parte baja de la direccion
	ld a,h			;2d95
	adc a,000h		;2d96   ; A + 0, con el acarreo
	ld h,a			;2d98
	ld e,(hl)			;2d99   ; E, byte bajo: el paso de Mad Mix
	inc hl			;2d9a   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;2d9b   ; D, byte alto: el paso de Mad Mix
elige_el_dibujo_1:
	ld hl,02c14h		;2d9c   ; el paso de Mad Mix
	ld a,(hl)			;2d9f   ; lee el paso de Mad Mix
	inc a			;2da0   ; el paso de Mad Mix + 1
	and 003h		;2da1   ; el paso de Mad Mix: solo los bits de 3
	ld (hl),a			;2da3   ; lo guarda en el paso de Mad Mix
	ld l,a			;2da4   ; el paso de Mad Mix, a L
	ld a,c			;2da5
	add a,a			;2da6   ; el rumbo, por dos
	add a,a			;2da7   ; por cuatro: hay cuatro pasos por rumbo
	add a,l			;2da8   ; A + el paso de Mad Mix
	ld l,a			;2da9
	ld h,000h		;2daa
	add hl,de			;2dac   ; HL + DE
	ld a,(hl)			;2dad   ; lee el byte que toca
	cp 0ffh		;2dae   ; es 0xFF?
	jr z,elige_el_dibujo_1		;2db0   ; si: atras, a 0x2D9C: el paso de Mad Mix
	cp 0feh		;2db2   ; 0xFE?
	jr nz,elige_el_dibujo_2		;2db4   ; no: adelante, a 0x2DB9: el dibujo de Mad Mix
	ld a,(02c11h)		;2db6   ; el dibujo de Mad Mix
elige_el_dibujo_2:
	ld (02c11h),a		;2db9   ; guarda el dibujo de Mad Mix
pinta_en_el_centro:		; El dibujo D, con el fondo ya corrido
	ld d,a			;2dbc
	and 07fh		;2dbd   ; A: solo los bits de 0x7F
	ld h,b			;2dbf
	ld b,a			;2dc0
	ld a,d			;2dc1
	and 080h		;2dc2   ; A: solo los bits de 0x80
	ld d,038h		;2dc4
pinta_la_escena:		; Corre el laberinto, los bichos, Mad Mix y las balas
	ld e,040h		;2dc6
	ld l,a			;2dc8
	ld a,(02c0fh)		;2dc9   ; los pasos de la muerte
	and a			;2dcc   ; es cero? (los pasos de la muerte)
	jr z,pinta_la_escena_1		;2dcd   ; si: adelante, a 0x2DD1
	ld h,000h		;2dcf
pinta_la_escena_1:
	ld a,l			;2dd1
	push af			;2dd2   ; guarda A y banderas mientras llama a mueve_los_fantasmas y mueve_los_que_reponen
	push hl			;2dd3   ; guarda HL mientras llama a mueve_los_fantasmas y mueve_los_que_reponen
	push de			;2dd4   ; guarda DE mientras llama a mueve_los_fantasmas y mueve_los_que_reponen
	push bc			;2dd5   ; guarda BC mientras llama a mueve_los_fantasmas y mueve_los_que_reponen
	ld a,h			;2dd6
	call 089adh		;2dd7   ; cuatro puntos hacia donde ande Mad Mix
	ld a,(08ec6h)		;2dda   ; si nadie se mueve
	and a			;2ddd   ; es cero? (si nadie se mueve)
	push af			;2dde   ; guarda A y banderas mientras llama a mueve_los_fantasmas
	call z,mueve_los_fantasmas		;2ddf   ; todos los de la fase
	pop af			;2de2   ; A y banderas otra vez: los que dejan bolas nuevas en el suelo ya
	push af			;2de3   ; guarda A y banderas mientras llama a mueve_los_que_reponen
	call z,mueve_los_que_reponen		;2de4   ; los que dejan bolas nuevas en el suelo ya comido
	pop af			;2de7   ; A y banderas otra vez: los que pisan las bolas y las dejan
	call z,mueve_los_que_entierran		;2de8   ; los que pisan las bolas y las dejan enterradas
	call pinta_las_explosiones		;2deb   ; las cuatro que puede haber
	pop bc			;2dee   ; BC otra vez: 24 por 24 puntos
	pop de			;2def   ; DE otra vez: 24 por 24 puntos
	pop hl			;2df0   ; HL otra vez: 24 por 24 puntos
	pop af			;2df1   ; A y banderas otra vez: 24 por 24 puntos
	call z,08440h		;2df2   ; 24 por 24 puntos, con mascara, en cualquier punto
	ld b,003h		;2df5   ; 3 vueltas
	ld hl,02c2eh		;2df7   ; las balas
mueve_las_balas:		; Las tres que puede haber
	push bc			;2dfa   ; guarda BC: hace falta para otra cosa
	ld a,(hl)			;2dfb   ; lee las balas
	and a			;2dfc   ; mira si A es cero
	jr z,mueve_las_balas_5		;2dfd   ; si: adelante, a 0x2E36
	inc hl			;2dff   ; HL al byte siguiente de las balas
	ld d,(hl)			;2e00
	bit 0,d		;2e01   ; bit 0 de D?
	jr z,mueve_las_balas_1		;2e03   ; no: adelante, a 0x2E11
	dec hl			;2e05   ; HL, al byte de antes
	sub 010h		;2e06   ; A - 0x10
	ld d,a			;2e08
	ld e,040h		;2e09
	jr nc,mueve_las_balas_4		;2e0b   ; no: adelante, a 0x2E2F: 24 por 24 puntos
	ld (hl),000h		;2e0d
	jr mueve_las_balas_5		;2e0f   ; adelante, a 0x2E36
mueve_las_balas_1:
	bit 7,(hl)		;2e11   ; bit 7 de lo que hay en HL?
	dec hl			;2e13   ; HL, al byte de antes
	jr z,mueve_las_balas_2		;2e14   ; si: adelante, a 0x2E21
	sub 008h		;2e16   ; A - 8
	ld e,a			;2e18
	cp 008h		;2e19   ; 8?
	jr nc,mueve_las_balas_3		;2e1b   ; no: adelante, a 0x2E2C
	ld (hl),000h		;2e1d
	jr mueve_las_balas_5		;2e1f   ; adelante, a 0x2E36
mueve_las_balas_2:
	add a,008h		;2e21   ; A + 8
	ld e,a			;2e23
	cp 070h		;2e24   ; 0x70?
	jr c,mueve_las_balas_3		;2e26   ; si: adelante, a 0x2E2C
	ld (hl),000h		;2e28
	jr mueve_las_balas_5		;2e2a   ; adelante, a 0x2E36
mueve_las_balas_3:
	ld e,a			;2e2c
	ld d,038h		;2e2d
mueve_las_balas_4:
	ld (hl),a			;2e2f   ; lo guarda en las balas
	ld b,01ah		;2e30
	xor a			;2e32   ; A a cero, para 24 por 24 puntos, con mascara, en cualquier punto
	call 08440h		;2e33   ; 24 por 24 puntos, con mascara, en cualquier punto
mueve_las_balas_5:
	inc hl			;2e36   ; HL al byte siguiente, para la proxima
	inc hl			;2e37   ; HL al byte siguiente, para la proxima
	pop bc			;2e38   ; BC otra vez, como en 0x2DFA
	djnz mueve_las_balas		;2e39   ; repite desde 0x2DFA, 3 vueltas
	ret			;2e3b   ; fin de mueve_las_balas

; ----------------------------------------------------------------------
; DATOS que_hace_cada_loseta: La rutina de cada clase
;   0x2e3c..0x2e64  (40 bytes)
DATA_que_hace_cada_loseta:
	defb 0b7h,02eh,0c7h,02eh,0fch,02eh,018h,02fh,050h,02fh,088h,02fh,0c0h,02fh,0f8h,02fh	; 2e3c  ......./P/./././
	defb 0b7h,02eh,0b7h,02eh,067h,030h,0f3h,030h,01bh,031h,05dh,031h,08eh,031h,0b7h,031h	; 2e4c  ....g0.0.1]1.1.1
	defb 0b7h,031h,052h,032h,099h,032h,0e2h,032h	; 2e5c  .1R2.2.2

; ======================================================================
; CODIGO 0x2e64..0x335c  (1272 bytes)
; ======================================================================


se_puede_pasar:		; Que loseta hay en esa direccion
	push bc			;2e64   ; guarda BC: hace falta para otra cosa (el sitio de Mad Mix en la ventana)
	ld bc,(02c16h)		;2e65   ; el sitio de Mad Mix en la ventana
	rra			;2e69   ; A: a la derecha: el bit 0 sale al acarreo
	jr nc,se_puede_pasar_1		;2e6a   ; no: adelante, a 0x2E72
	ld a,c			;2e6c   ; el sitio de Mad Mix en la ventana, byte bajo, a A
	add a,004h		;2e6d   ; el sitio de Mad Mix en la ventana, byte bajo + 4
	ld c,a			;2e6f   ; el sitio de Mad Mix en la ventana, byte bajo, a C
	jr se_puede_pasar_4		;2e70   ; adelante, a 0x2E85: HL, la que hay en B, C
se_puede_pasar_1:
	rra			;2e72   ; A: a la derecha: el bit 0 sale al acarreo
	jr nc,se_puede_pasar_2		;2e73   ; no: adelante, a 0x2E78
	dec c			;2e75   ; el sitio de Mad Mix en la ventana, byte bajo - 1
	jr se_puede_pasar_4		;2e76   ; adelante, a 0x2E85: HL, la que hay en B, C
se_puede_pasar_2:
	rra			;2e78   ; A: a la derecha: el bit 0 sale al acarreo
	jr nc,se_puede_pasar_3		;2e79   ; no: adelante, a 0x2E81: HL, la que hay en B, C
	ld a,b			;2e7b   ; el sitio de Mad Mix en la ventana, byte alto, a A
	add a,004h		;2e7c   ; el sitio de Mad Mix en la ventana, byte alto + 4
	ld b,a			;2e7e   ; el sitio de Mad Mix en la ventana, byte alto, a B
	jr se_puede_pasar_4		;2e7f   ; adelante, a 0x2E85: HL, la que hay en B, C
se_puede_pasar_3:
	rra			;2e81   ; A: a la derecha: el bit 0 sale al acarreo
	jr nc,se_puede_pasar_4		;2e82   ; no: adelante, a 0x2E85: HL, la que hay en B, C
	dec b			;2e84   ; el sitio de Mad Mix en la ventana, byte alto - 1
se_puede_pasar_4:
	call 08cb6h		;2e85   ; HL, la que hay en B, C
	ld a,(02c13h)		;2e88   ; en que loseta estaba
	cp l			;2e8b   ; en que loseta estaba, contra L
	ld a,(02c12h)		;2e8c   ; la clase de la loseta que pisa
	jr z,se_puede_pasar_5		;2e8f   ; si: adelante, a 0x2E9B
	ld a,l			;2e91
	ld (02c13h),a		;2e92   ; guarda en que loseta estaba
	call 08cdah		;2e95   ; las quince que hacen algo
	ld (02c12h),a		;2e98   ; guarda la clase de la loseta que pisa
se_puede_pasar_5:
	and 01fh		;2e9b   ; A: solo los bits de 0x1F
	pop bc			;2e9d   ; BC otra vez, como en 0x2E64
	ret			;2e9e   ; fin de se_puede_pasar
cambia_la_loseta:		; En el mapa y en la pantalla
	push bc			;2e9f   ; guarda BC: hace falta para otra cosa
	ld b,a			;2ea0
	ld (hl),b			;2ea1
	push bc			;2ea2   ; guarda BC, que saldra en A y banderas
	ld a,c			;2ea3
	ld bc,00406h		;2ea4
	cp 004h		;2ea7   ; 4?
	jr nz,cambia_la_loseta_1		;2ea9   ; no: adelante, a 0x2EAC: en el bufer
	dec b			;2eab
cambia_la_loseta_1:
	cp 002h		;2eac   ; 2?
	jr nz,cambia_la_loseta_2		;2eae   ; no: adelante, a 0x2EB1: en el bufer
	dec c			;2eb0
cambia_la_loseta_2:
	pop af			;2eb1   ; A y banderas, con lo que habia en BC
	call 08d1bh		;2eb2   ; en el bufer, sin esperar a que vuelva a entrar
	pop bc			;2eb5   ; BC otra vez, como en 0x2E9F
	ret			;2eb6   ; fin de cambia_la_loseta
en_nada:		; Solo el tanque y la nave miran aqui
	cp 002h		;2eb7   ; 2?
	jr nz,en_nada_1		;2eb9   ; no: adelante, a 0x2EBD
	ld c,000h		;2ebb
en_nada_1:
	ld b,000h		;2ebd
	cp 009h		;2ebf   ; 9?
	jp z,va_en_la_nave		;2ec1   ; si: con el fuego, balas hacia arriba
	jp ya_lo_ha_pisado		;2ec4   ; descuenta lo que dure el poder y elige el dibujo
come_una_bola:		; Cien puntos; ni el hipopotamo ni la excavadora comen
	push bc			;2ec7   ; quien esta en otra forma no come
	push af			;2ec8   ; guarda A y banderas mientras llama a cambia_la_loseta
	cp 002h		;2ec9   ; 2?
	jr nc,come_una_bola_1		;2ecb   ; no: adelante, a 0x2EF7
	ld a,d			;2ecd   ; DE es cero?
	or e			;2ece   ; cero si los dos bytes de DE lo son
	and 003h		;2ecf   ; A: solo los bits de 3
	cp 002h		;2ed1   ; 2?
	jr nz,come_una_bola_1		;2ed3   ; no: adelante, a 0x2EF7
	ld a,00fh		;2ed5   ; 0x0F, para la clase de la loseta que pisa
	ld (02c12h),a		;2ed7   ; guarda la clase de la loseta que pisa
	nop			;2eda
	xor a			;2edb   ; A a cero, para el sonido pedido
	ld (06128h),a		;2edc   ; guarda el sonido pedido
	ld a,(hl)			;2edf   ; lee el byte que toca: la loseta del suelo
	ld a,(02bffh)		;2ee0   ; la loseta del suelo
	or 080h		;2ee3   ; la loseta del suelo, con los bits de 0x80 puestos
	call cambia_la_loseta		;2ee5   ; en el mapa y en la pantalla
	push hl			;2ee8   ; guarda HL: hace falta para otra cosa (DE cientos, y los escribe)
	ld hl,00001h		;2ee9
	call 08d70h		;2eec   ; DE cientos, y los escribe
	ld hl,(02c08h)		;2eef   ; las bolas comidas
	inc hl			;2ef2   ; HL al byte siguiente de las bolas comidas
	ld (02c08h),hl		;2ef3   ; guarda las bolas comidas
	pop hl			;2ef6   ; HL otra vez, como en 0x2EE8
come_una_bola_1:
	pop af			;2ef7   ; A y banderas otra vez, como en 0x2EC8
	pop bc			;2ef8   ; BC otra vez, como en 0x2EC7
	jp ya_lo_ha_pisado		;2ef9   ; descuenta lo que dure el poder y elige el dibujo
desentierra_una_bola:		; Solo la excavadora
	cp 003h		;2efc   ; 3?
	push af			;2efe   ; guarda A y banderas mientras llama a cambia_la_loseta
	jr nz,desentierra_una_bola_1		;2eff   ; no: adelante, a 0x2F14
	ld a,d			;2f01   ; DE es cero?
	or e			;2f02   ; cero si los dos bytes de DE lo son
	and 003h		;2f03   ; A: solo los bits de 3
	cp 002h		;2f05   ; 2?
	jr nz,desentierra_una_bola_1		;2f07   ; no: adelante, a 0x2F14
	ld a,001h		;2f09   ; 1, para el sonido pedido
	ld (06128h),a		;2f0b   ; guarda el sonido pedido
	ld a,(hl)			;2f0e   ; lee el byte que toca
	sub 003h		;2f0f   ; A - 3
	call cambia_la_loseta		;2f11   ; en el mapa y en la pantalla
desentierra_una_bola_1:
	pop af			;2f14   ; A y banderas otra vez, como en 0x2EFE
	jp ya_lo_ha_pisado		;2f15   ; descuenta lo que dure el poder y elige el dibujo
flecha_a_la_izquierda:		; Come, doscientos puntos, y obliga a ir hacia alli
	push af			;2f18   ; guarda A y banderas mientras llama a cambia_la_loseta
	cp 002h		;2f19   ; 2?
	jr nc,flecha_a_la_izquierda_1		;2f1b   ; no: adelante, a 0x2F4C
	ld a,d			;2f1d   ; DE es cero?
	or e			;2f1e   ; cero si los dos bytes de DE lo son
	and 003h		;2f1f   ; A: solo los bits de 3
	cp 002h		;2f21   ; 2?
	jr nz,flecha_a_la_izquierda_1		;2f23   ; no: adelante, a 0x2F4C
	bit 2,b		;2f25   ; bit 2 de B?
	ld a,b			;2f27
	ld b,000h		;2f28
	jr nz,flecha_a_la_izquierda_1		;2f2a   ; no: adelante, a 0x2F4C
	ld b,a			;2f2c
	ld a,002h		;2f2d   ; 2, para el sonido pedido
	ld (06128h),a		;2f2f   ; guarda el sonido pedido
	ld a,(02bffh)		;2f32   ; la loseta del suelo
	call cambia_la_loseta		;2f35   ; en el mapa y en la pantalla
	ld a,008h		;2f38   ; 8, para hacia donde obliga a ir
	ld (02c1ah),a		;2f3a   ; guarda hacia donde obliga a ir
	push hl			;2f3d   ; guarda HL: hace falta para otra cosa (DE cientos, y los escribe)
	ld hl,00002h		;2f3e
	call 08d70h		;2f41   ; DE cientos, y los escribe
	ld hl,(02c08h)		;2f44   ; las bolas comidas
	inc hl			;2f47   ; HL al byte siguiente de las bolas comidas
	ld (02c08h),hl		;2f48   ; guarda las bolas comidas
	pop hl			;2f4b   ; HL otra vez, como en 0x2F3D
flecha_a_la_izquierda_1:
	pop af			;2f4c   ; A y banderas otra vez, como en 0x2F18
	jp ya_lo_ha_pisado		;2f4d   ; descuenta lo que dure el poder y elige el dibujo
flecha_a_la_derecha:		; Come, doscientos puntos, y obliga a ir hacia alli
	push af			;2f50   ; guarda A y banderas mientras llama a cambia_la_loseta
	cp 002h		;2f51   ; 2?
	jr nc,flecha_a_la_derecha_1		;2f53   ; no: adelante, a 0x2F84
	ld a,d			;2f55   ; DE es cero?
	or e			;2f56   ; cero si los dos bytes de DE lo son
	and 003h		;2f57   ; A: solo los bits de 3
	cp 002h		;2f59   ; 2?
	jr nz,flecha_a_la_derecha_1		;2f5b   ; no: adelante, a 0x2F84
	bit 3,b		;2f5d   ; bit 3 de B?
	ld a,b			;2f5f
	ld b,000h		;2f60
	jr nz,flecha_a_la_derecha_1		;2f62   ; no: adelante, a 0x2F84
	ld b,a			;2f64
	ld a,002h		;2f65   ; 2, para el sonido pedido
	ld (06128h),a		;2f67   ; guarda el sonido pedido
	ld a,(02bffh)		;2f6a   ; la loseta del suelo
	call cambia_la_loseta		;2f6d   ; en el mapa y en la pantalla
	ld a,004h		;2f70   ; 4, para hacia donde obliga a ir
	ld (02c1ah),a		;2f72   ; guarda hacia donde obliga a ir
	push hl			;2f75   ; guarda HL: hace falta para otra cosa (DE cientos, y los escribe)
	ld hl,00002h		;2f76
	call 08d70h		;2f79   ; DE cientos, y los escribe
	ld hl,(02c08h)		;2f7c   ; las bolas comidas
	inc hl			;2f7f   ; HL al byte siguiente de las bolas comidas
	ld (02c08h),hl		;2f80   ; guarda las bolas comidas
	pop hl			;2f83   ; HL otra vez, como en 0x2F75
flecha_a_la_derecha_1:
	pop af			;2f84   ; A y banderas otra vez, como en 0x2F50
	jp ya_lo_ha_pisado		;2f85   ; descuenta lo que dure el poder y elige el dibujo
flecha_hacia_abajo:		; Come, doscientos puntos, y obliga a ir hacia alli
	push af			;2f88   ; guarda A y banderas mientras llama a cambia_la_loseta
	cp 002h		;2f89   ; 2?
	jr nc,flecha_hacia_abajo_1		;2f8b   ; no: adelante, a 0x2FBC
	ld a,d			;2f8d   ; DE es cero?
	or e			;2f8e   ; cero si los dos bytes de DE lo son
	and 003h		;2f8f   ; A: solo los bits de 3
	cp 002h		;2f91   ; 2?
	jr nz,flecha_hacia_abajo_1		;2f93   ; no: adelante, a 0x2FBC
	ld a,b			;2f95
	bit 0,b		;2f96   ; bit 0 de B?
	ld b,000h		;2f98
	jr nz,flecha_hacia_abajo_1		;2f9a   ; no: adelante, a 0x2FBC
	ld b,a			;2f9c
	ld a,002h		;2f9d   ; 2, para el sonido pedido
	ld (06128h),a		;2f9f   ; guarda el sonido pedido
	ld a,(02bffh)		;2fa2   ; la loseta del suelo
	call cambia_la_loseta		;2fa5   ; en el mapa y en la pantalla
	ld a,002h		;2fa8   ; 2, para hacia donde obliga a ir
	ld (02c1ah),a		;2faa   ; guarda hacia donde obliga a ir
	push hl			;2fad   ; guarda HL: hace falta para otra cosa (DE cientos, y los escribe)
	ld hl,00002h		;2fae
	call 08d70h		;2fb1   ; DE cientos, y los escribe
	ld hl,(02c08h)		;2fb4   ; las bolas comidas
	inc hl			;2fb7   ; HL al byte siguiente de las bolas comidas
	ld (02c08h),hl		;2fb8   ; guarda las bolas comidas
	pop hl			;2fbb   ; HL otra vez, como en 0x2FAD
flecha_hacia_abajo_1:
	pop af			;2fbc   ; A y banderas otra vez, como en 0x2F88
	jp ya_lo_ha_pisado		;2fbd   ; descuenta lo que dure el poder y elige el dibujo
flecha_hacia_arriba:		; Come, doscientos puntos, y obliga a ir hacia alli
	push af			;2fc0   ; guarda A y banderas mientras llama a cambia_la_loseta
	cp 002h		;2fc1   ; 2?
	jr nc,flecha_hacia_arriba_1		;2fc3   ; no: adelante, a 0x2FF4
	ld a,d			;2fc5   ; DE es cero?
	or e			;2fc6   ; cero si los dos bytes de DE lo son
	and 003h		;2fc7   ; A: solo los bits de 3
	cp 002h		;2fc9   ; 2?
	jr nz,flecha_hacia_arriba_1		;2fcb   ; no: adelante, a 0x2FF4
	ld a,b			;2fcd
	bit 1,b		;2fce   ; bit 1 de B?
	ld b,000h		;2fd0   ; 0 vueltas
	jr nz,flecha_hacia_arriba_1		;2fd2   ; no: adelante, a 0x2FF4
	ld b,a			;2fd4
	ld a,002h		;2fd5   ; 2, para el sonido pedido
	ld (06128h),a		;2fd7   ; guarda el sonido pedido
	ld a,(02bffh)		;2fda   ; la loseta del suelo
	call cambia_la_loseta		;2fdd   ; en el mapa y en la pantalla
	ld a,001h		;2fe0   ; 1, para hacia donde obliga a ir
	ld (02c1ah),a		;2fe2   ; guarda hacia donde obliga a ir
	push hl			;2fe5   ; guarda HL: hace falta para otra cosa (DE cientos, y los escribe)
	ld hl,00002h		;2fe6
	call 08d70h		;2fe9   ; DE cientos, y los escribe
	ld hl,(02c08h)		;2fec   ; las bolas comidas
	inc hl			;2fef   ; HL al byte siguiente de las bolas comidas
	ld (02c08h),hl		;2ff0   ; guarda las bolas comidas
	pop hl			;2ff3   ; HL otra vez, como en 0x2FE5
flecha_hacia_arriba_1:
	pop af			;2ff4   ; A y banderas otra vez, como en 0x2FC0
	jp ya_lo_ha_pisado		;2ff5   ; descuenta lo que dure el poder y elige el dibujo
sube_al_tanque:		; Desde la parte de arriba de su carril
	push af			;2ff8   ; guarda A y banderas: hace falta para otra cosa
	jr nz,sube_al_tanque_1		;2ff9   ; no: adelante, a 0x3005
	bit 3,b		;2ffb   ; bit 3 de B?
	jr z,sube_al_tanque_2		;2ffd   ; no: adelante, a 0x300D: el sonido pedido
	res 3,b		;2fff   ; quita el bit 3 de B
	pop af			;3001   ; A y banderas otra vez, como en 0x2FF8
	jp ya_lo_ha_pisado		;3002   ; descuenta lo que dure el poder y elige el dibujo
sube_al_tanque_1:
	cp 008h		;3005   ; 8?
	jr z,va_en_el_tanque		;3007   ; si: con el fuego, dos balas, una a cada lado
	pop af			;3009   ; saca A y banderas, que se guardo antes de llegar aqui
	jp ya_lo_ha_pisado		;300a   ; descuenta lo que dure el poder y elige el dibujo
sube_al_tanque_2:
	ld a,003h		;300d   ; 3, para el sonido pedido
	ld (06128h),a		;300f   ; guarda el sonido pedido
	ld a,(02c24h)		;3012   ; el color de Mad Mix
	ld (02c18h),a		;3015   ; guarda el color de antes
	ld (09148h),a		;3018   ; guarda el color de Mad Mix
	ld a,(02c04h)		;301b   ; el color del laberinto
	ld (02c24h),a		;301e   ; guarda el color de Mad Mix
	ld a,001h		;3021   ; 1, para si los bichos huyen
	ld (02c0dh),a		;3023   ; guarda si los bichos huyen
	ld a,008h		;3026   ; 8, para en que esta convertido
	ld (02c2dh),a		;3028   ; guarda en que esta convertido
va_en_el_tanque:		; Con el fuego, dos balas, una a cada lado
	pop af			;302b   ; saca A y banderas, que se guardo antes de llegar aqui
	ld a,(02c15h)		;302c   ; lo que dice el mando
	and 002h		;302f   ; lo que dice el mando: solo los bits de 2
	rrca			;3031   ; lo que dice el mando: gira a la derecha
	rrca			;3032   ; lo que dice el mando: gira a la derecha
	ld d,a			;3033   ; lo que dice el mando, a D
	ld a,(02c1dh)		;3034   ; si acaba de apretar el fuego
	and a			;3037   ; es cero? (si acaba de apretar el fuego)
	call nz,dispara		;3038   ; si hay hueco para otra
	ld b,004h		;303b   ; 4 vueltas
	ld a,d			;303d
	or 017h		;303e   ; A, con los bits de 0x17 puestos
	jp pinta_en_el_centro		;3040   ; el dibujo D, con el fondo ya corrido
dispara:		; Si hay hueco para otra
	ld b,003h		;3043   ; 3 vueltas
	ld hl,02c2eh		;3045   ; las balas
dispara_1:
	ld a,(hl)			;3048   ; lee las balas
	and a			;3049   ; mira si A es cero
	jr z,dispara_2		;304a   ; si: adelante, a 0x3051
	inc hl			;304c   ; HL al byte siguiente de las balas
	inc hl			;304d   ; HL al byte siguiente de las balas
	djnz dispara_1		;304e   ; repite desde 0x3048, 3 vueltas
	ret			;3050   ; fin de dispara
dispara_2:
	bit 0,d		;3051   ; bit 0 de D?
	ld (hl),068h		;3053   ; 0x68, en las balas
	jr nz,dispara_3		;3055   ; no: adelante, a 0x305F: el sonido pedido
	bit 7,d		;3057   ; bit 7 de D?
	ld (hl),040h		;3059   ; 0x40, en las balas
	jr nz,dispara_3		;305b   ; no: adelante, a 0x305F: el sonido pedido
	ld (hl),040h		;305d   ; 0x40, en las balas
dispara_3:
	inc hl			;305f   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;3060   ; guarda D en las balas
	ld a,004h		;3061   ; 4, para el sonido pedido
	ld (06128h),a		;3063   ; guarda el sonido pedido
	ret			;3066   ; fin de dispara
sube_a_la_nave:		; Baja doce pasos, hasta el carril de la nave, con el fondo parado
	jr z,sube_a_la_nave_1		;3067   ; si: adelante, a 0x3070
	cp 009h		;3069   ; 9?
	jr z,va_en_la_nave		;306b   ; si: con el fuego, balas hacia arriba
	jp ya_lo_ha_pisado		;306d   ; descuenta lo que dure el poder y elige el dibujo
sube_a_la_nave_1:
	ld a,e			;3070
	and 003h		;3071   ; A: solo los bits de 3
	ld a,000h		;3073   ; 0, para en que esta convertido
	jp nz,ya_lo_ha_pisado		;3075   ; no: descuenta lo que dure el poder y elige el dibujo
	ld a,009h		;3078   ; 9, para en que esta convertido
	ld (02c2dh),a		;307a   ; guarda en que esta convertido
	ld a,001h		;307d   ; 1, para si los bichos huyen
	ld (02c0dh),a		;307f   ; guarda si los bichos huyen
	ld a,(02c24h)		;3082   ; el color de Mad Mix
	ld (02c18h),a		;3085   ; guarda el color de antes
	ld a,(02c04h)		;3088   ; el color del laberinto
	ld (02c24h),a		;308b   ; guarda el color de Mad Mix
	ld bc,01c18h		;308e
	ld (02c16h),bc		;3091   ; guarda el sitio de Mad Mix en la ventana
	ld b,00ch		;3095   ; 12 vueltas
	ld d,038h		;3097
	ld e,040h		;3099
sube_a_la_nave_2:
	push bc			;309b   ; guarda BC mientras llama a mueve_los_fantasmas y mueve_los_que_reponen
	push de			;309c   ; guarda DE: hace falta para otra cosa
	ld h,008h		;309d
	pop de			;309f   ; DE otra vez, como en 0x309C
	ld a,d			;30a0
	add a,004h		;30a1   ; A + 4
	ld d,a			;30a3
	ld b,005h		;30a4
	xor a			;30a6   ; A a cero, para cuatro puntos hacia donde ande Mad Mix
	push af			;30a7   ; guarda A y banderas mientras llama a mueve_los_fantasmas y mueve_los_que_reponen
	push hl			;30a8   ; guarda HL mientras llama a mueve_los_fantasmas y mueve_los_que_reponen
	push de			;30a9   ; guarda DE mientras llama a mueve_los_fantasmas y mueve_los_que_reponen
	push bc			;30aa   ; guarda BC mientras llama a mueve_los_fantasmas y mueve_los_que_reponen
	ld a,h			;30ab
	call 089adh		;30ac   ; cuatro puntos hacia donde ande Mad Mix
	ld a,(08ec6h)		;30af   ; si nadie se mueve
	and a			;30b2   ; es cero? (si nadie se mueve)
	push af			;30b3   ; guarda A y banderas mientras llama a mueve_los_fantasmas
	call z,mueve_los_fantasmas		;30b4   ; todos los de la fase
	pop af			;30b7   ; A y banderas otra vez: los que dejan bolas nuevas en el suelo ya
	push af			;30b8   ; guarda A y banderas mientras llama a mueve_los_que_reponen
	call z,mueve_los_que_reponen		;30b9   ; los que dejan bolas nuevas en el suelo ya comido
	pop af			;30bc   ; A y banderas otra vez: los que pisan las bolas y las dejan
	call z,mueve_los_que_entierran		;30bd   ; los que pisan las bolas y las dejan enterradas
	call pinta_las_explosiones		;30c0   ; las cuatro que puede haber
	pop bc			;30c3   ; BC otra vez: 24 por 24 puntos
	pop de			;30c4   ; DE otra vez: 24 por 24 puntos
	pop hl			;30c5   ; HL otra vez: 24 por 24 puntos
	pop af			;30c6   ; A y banderas otra vez: 24 por 24 puntos
	call z,08440h		;30c7   ; 24 por 24 puntos, con mascara, en cualquier punto
	call 089a0h		;30ca   ; avisa de que la escena esta lista y espera a que se vea
	pop bc			;30cd   ; BC otra vez: el sonido pedido
	djnz sube_a_la_nave_2		;30ce   ; repite desde 0x309B, 12 vueltas
	ld a,003h		;30d0   ; 3, para el sonido pedido
	ld (06128h),a		;30d2   ; guarda el sonido pedido
va_en_la_nave:		; Con el fuego, balas hacia arriba
	ld a,b			;30d5
	and 002h		;30d6   ; A: solo los bits de 2
	rrca			;30d8   ; A: gira a la derecha
	rrca			;30d9   ; A: gira a la derecha
	ld d,a			;30da
	ld a,(02c1dh)		;30db   ; si acaba de apretar el fuego
	and a			;30de   ; es cero? (si acaba de apretar el fuego)
	ld h,b			;30df
	jr z,va_en_la_nave_1		;30e0   ; si: adelante, a 0x30EB
	set 0,d		;30e2   ; pone el bit 0 de D
	push hl			;30e4   ; guarda HL mientras llama a dispara
	call dispara		;30e5   ; si hay hueco para otra
	pop hl			;30e8   ; HL otra vez, como en 0x30E4
	res 0,d		;30e9   ; quita el bit 0 de D
va_en_la_nave_1:
	ld a,d			;30eb
	ld b,00ch		;30ec
	ld d,068h		;30ee
	jp pinta_la_escena		;30f0   ; corre el laberinto, los bichos, Mad Mix y las balas
vuelve_a_ser_bola:		; Deja lo que fuera
	push af			;30f3   ; guarda A y banderas: hace falta para otra cosa
	jr z,vuelve_a_ser_bola_1		;30f4   ; si: adelante, a 0x3117
	ld a,d			;30f6   ; DE es cero?
	or e			;30f7   ; cero si los dos bytes de DE lo son
	and 003h		;30f8   ; A: solo los bits de 3
	cp 002h		;30fa   ; 2?
	jr nz,vuelve_a_ser_bola_1		;30fc   ; no: adelante, a 0x3117
	ld a,003h		;30fe   ; 3, para el sonido pedido
	ld (06128h),a		;3100   ; guarda el sonido pedido
	ld a,(02c18h)		;3103   ; el color de antes
	ld (02c24h),a		;3106   ; guarda el color de Mad Mix
	xor a			;3109   ; A a cero, para si los bichos huyen
	ld (02c0dh),a		;310a   ; guarda si los bichos huyen
	ld (02c2dh),a		;310d   ; guarda en que esta convertido
	pop af			;3110   ; A y banderas otra vez: en el mapa y en la pantalla
	push af			;3111   ; guarda A y banderas mientras llama a cambia_la_loseta
	add a,03bh		;3112   ; A + 0x3B
	call cambia_la_loseta		;3114   ; en el mapa y en la pantalla
vuelve_a_ser_bola_1:
	pop af			;3117   ; A y banderas otra vez, como en 0x3111
	jp ya_lo_ha_pisado		;3118   ; descuenta lo que dure el poder y elige el dibujo
come_un_coco:		; Los fantasmas huyen mientras dure
	push af			;311b   ; guarda A y banderas mientras llama a cambia_la_loseta
	jr nz,come_un_coco_1		;311c   ; no: adelante, a 0x3159
	ld a,d			;311e   ; DE es cero?
	or e			;311f   ; cero si los dos bytes de DE lo son
	and 003h		;3120   ; A: solo los bits de 3
	cp 002h		;3122   ; 2?
	jr nz,come_un_coco_1		;3124   ; no: adelante, a 0x3159
	ld a,003h		;3126   ; 3, para el sonido pedido
	ld (06128h),a		;3128   ; guarda el sonido pedido
	ld a,001h		;312b   ; 1, para si los bichos huyen
	ld (02c0dh),a		;312d   ; guarda si los bichos huyen
	ld a,(02bfeh)		;3130   ; lo que dura el poder
	ld (02c0eh),a		;3133   ; guarda lo que queda de poder
	ld a,(02c24h)		;3136   ; el color de Mad Mix
	ld (02c18h),a		;3139   ; guarda el color de antes
	ld a,030h		;313c   ; 0x30, para el color de Mad Mix
	ld (02c24h),a		;313e   ; guarda el color de Mad Mix
	ld a,001h		;3141   ; 1, para en que esta convertido
	ld (02c2dh),a		;3143   ; guarda en que esta convertido
	ld a,(02bffh)		;3146   ; la loseta del suelo
	call cambia_la_loseta		;3149   ; en el mapa y en la pantalla
	push hl			;314c   ; guarda HL: hace falta para otra cosa (DE cientos, y los escribe)
	ld hl,00002h		;314d
	call 08d70h		;3150   ; DE cientos, y los escribe
	ld a,00bh		;3153   ; 0x0B, para el sonido pedido
	ld (06128h),a		;3155   ; guarda el sonido pedido
	pop hl			;3158   ; HL otra vez, como en 0x314C
come_un_coco_1:
	pop af			;3159   ; A y banderas otra vez, como en 0x311B
	jp ya_lo_ha_pisado		;315a   ; descuenta lo que dure el poder y elige el dibujo
se_hace_hipopotamo:		; Aplasta a los bichos, pero no come
	push af			;315d   ; guarda A y banderas mientras llama a cambia_la_loseta
	jr nz,se_hace_hipopotamo_1		;315e   ; no: adelante, a 0x318A
	ld a,d			;3160   ; DE es cero?
	or e			;3161   ; cero si los dos bytes de DE lo son
	and 003h		;3162   ; A: solo los bits de 3
	cp 002h		;3164   ; 2?
	jr nz,se_hace_hipopotamo_1		;3166   ; no: adelante, a 0x318A
	ld a,003h		;3168   ; 3, para el sonido pedido
	ld (06128h),a		;316a   ; guarda el sonido pedido
	ld a,(02bfeh)		;316d   ; lo que dura el poder
	ld (02c0eh),a		;3170   ; guarda lo que queda de poder
	ld a,(02c24h)		;3173   ; el color de Mad Mix
	ld (02c18h),a		;3176   ; guarda el color de antes
	ld a,(02c04h)		;3179   ; el color del laberinto
	ld (02c24h),a		;317c   ; guarda el color de Mad Mix
	ld a,002h		;317f   ; 2, para en que esta convertido
	ld (02c2dh),a		;3181   ; guarda en que esta convertido
	ld a,(02bffh)		;3184   ; la loseta del suelo
	call cambia_la_loseta		;3187   ; en el mapa y en la pantalla
se_hace_hipopotamo_1:
	pop af			;318a   ; A y banderas otra vez, como en 0x315D
	jp ya_lo_ha_pisado		;318b   ; descuenta lo que dure el poder y elige el dibujo
se_hace_excavadora:		; Desentierra bolas; no se acaba sola
	push af			;318e   ; guarda A y banderas mientras llama a cambia_la_loseta
	jr nz,se_hace_excavadora_1		;318f   ; no: adelante, a 0x31B3
	ld a,d			;3191   ; DE es cero?
	or e			;3192   ; cero si los dos bytes de DE lo son
	and 003h		;3193   ; A: solo los bits de 3
	cp 002h		;3195   ; 2?
	jr nz,se_hace_excavadora_1		;3197   ; no: adelante, a 0x31B3
	ld a,003h		;3199   ; 3, para el sonido pedido
	ld (06128h),a		;319b   ; guarda el sonido pedido
	ld a,(02c24h)		;319e   ; el color de Mad Mix
	ld (02c18h),a		;31a1   ; guarda el color de antes
	ld a,068h		;31a4   ; 0x68, para el color de Mad Mix
	ld (02c24h),a		;31a6   ; guarda el color de Mad Mix
	ld a,003h		;31a9   ; 3, para en que esta convertido
	ld (02c2dh),a		;31ab   ; guarda en que esta convertido
	ld a,03bh		;31ae
	call cambia_la_loseta		;31b0   ; en el mapa y en la pantalla
se_hace_excavadora_1:
	pop af			;31b3   ; A y banderas otra vez, como en 0x318E
	jp ya_lo_ha_pisado		;31b4   ; descuenta lo que dure el poder y elige el dibujo
sale_del_tanque_o_de_la_nave:		; Al llegar a una loseta normal
	push bc			;31b7   ; guarda BC: se saca mas adelante, en otra parte
	push af			;31b8   ; guarda A y banderas: se saca mas adelante, en otra parte
	jp z,suelta_la_direccion		;31b9   ; si: cuando deja atras la flecha o la puerta
	cp 008h		;31bc   ; 8?
	jr nz,sale_del_tanque_o_de_la_nave_1		;31be   ; no: adelante, a 0x31D7
	ld a,003h		;31c0   ; 3, para el sonido pedido
	ld (06128h),a		;31c2   ; guarda el sonido pedido
	ld a,(02c18h)		;31c5   ; el color de antes
	ld (02c24h),a		;31c8   ; guarda el color de Mad Mix
	xor a			;31cb   ; A a cero, para en que esta convertido
	ld (02c2dh),a		;31cc   ; guarda en que esta convertido
	ld (02c0dh),a		;31cf   ; guarda si los bichos huyen
	call quita_solo_las_balas		;31d2   ; los tres huecos
	jr suelta_la_direccion		;31d5   ; cuando deja atras la flecha o la puerta
sale_del_tanque_o_de_la_nave_1:
	cp 009h		;31d7   ; 9?
	jr nz,suelta_la_direccion		;31d9   ; no: cuando deja atras la flecha o la puerta
	ld a,e			;31db
	and 003h		;31dc   ; A: solo los bits de 3
	jr nz,suelta_la_direccion		;31de   ; no: cuando deja atras la flecha o la puerta
	xor a			;31e0   ; A a cero, para si los bichos huyen
	ld (02c0dh),a		;31e1   ; guarda si los bichos huyen
	ld b,00ch		;31e4   ; 12 vueltas
	ld d,068h		;31e6
	ld e,040h		;31e8
baja_de_la_nave:		; Vuelve seis pasos hacia arriba, a la pista
	push bc			;31ea   ; guarda BC mientras llama a mueve_los_fantasmas y mueve_los_que_reponen
	push de			;31eb   ; guarda DE: hace falta para otra cosa
	ld h,004h		;31ec
	pop de			;31ee   ; DE otra vez, como en 0x31EB
	ld a,d			;31ef
	add a,0fch		;31f0   ; A + 0xFC
	ld d,a			;31f2
	ld b,006h		;31f3
	xor a			;31f5   ; A a cero, para cuatro puntos hacia donde ande Mad Mix
	push af			;31f6   ; guarda A y banderas mientras llama a mueve_los_fantasmas y mueve_los_que_reponen
	push hl			;31f7   ; guarda HL mientras llama a mueve_los_fantasmas y mueve_los_que_reponen
	push de			;31f8   ; guarda DE mientras llama a mueve_los_fantasmas y mueve_los_que_reponen
	push bc			;31f9   ; guarda BC mientras llama a mueve_los_fantasmas y mueve_los_que_reponen
	ld a,h			;31fa
	call 089adh		;31fb   ; cuatro puntos hacia donde ande Mad Mix
	ld a,(08ec6h)		;31fe   ; si nadie se mueve
	and a			;3201   ; es cero? (si nadie se mueve)
	push af			;3202   ; guarda A y banderas mientras llama a mueve_los_fantasmas
	call z,mueve_los_fantasmas		;3203   ; todos los de la fase
	pop af			;3206   ; A y banderas otra vez: los que dejan bolas nuevas en el suelo ya
	push af			;3207   ; guarda A y banderas mientras llama a mueve_los_que_reponen
	call z,mueve_los_que_reponen		;3208   ; los que dejan bolas nuevas en el suelo ya comido
	pop af			;320b   ; A y banderas otra vez: los que pisan las bolas y las dejan
	call z,mueve_los_que_entierran		;320c   ; los que pisan las bolas y las dejan enterradas
	call pinta_las_explosiones		;320f   ; las cuatro que puede haber
	pop bc			;3212   ; BC otra vez: 24 por 24 puntos
	pop de			;3213   ; DE otra vez: 24 por 24 puntos
	pop hl			;3214   ; HL otra vez: 24 por 24 puntos
	pop af			;3215   ; A y banderas otra vez: 24 por 24 puntos
	call z,08440h		;3216   ; 24 por 24 puntos, con mascara, en cualquier punto
	call 089a0h		;3219   ; avisa de que la escena esta lista y espera a que se vea
	pop bc			;321c   ; BC otra vez: los tres huecos
	djnz baja_de_la_nave		;321d   ; repite desde 0x31EA, 12 vueltas
	call quita_solo_las_balas		;321f   ; los tres huecos
	ld a,003h		;3222   ; 3, para el sonido pedido
	ld (06128h),a		;3224   ; guarda el sonido pedido
	xor a			;3227   ; A a cero, para en que esta convertido
	ld (02c2dh),a		;3228   ; guarda en que esta convertido
	ld a,(02c18h)		;322b   ; el color de antes
	ld (02c24h),a		;322e   ; guarda el color de Mad Mix
	ld bc,01018h		;3231
	ld (02c16h),bc		;3234   ; guarda el sitio de Mad Mix en la ventana
	jr suelta_la_direccion		;3238   ; cuando deja atras la flecha o la puerta
suelta_la_direccion:		; Cuando deja atras la flecha o la puerta
	push hl			;323a   ; guarda HL: hace falta para otra cosa (lo que queda de esa obligacion)
	ld hl,02c1bh		;323b   ; lo que queda de esa obligacion
	ld a,(hl)			;323e   ; lee lo que queda de esa obligacion
	and a			;323f   ; mira si A es cero
	jr z,suelta_la_direccion_1		;3240   ; si: adelante, a 0x3245: hacia donde obliga a ir
	dec (hl)			;3242   ; lo que queda de esa obligacion - 1
	jr suelta_la_direccion_2		;3243   ; adelante, a 0x324C
suelta_la_direccion_1:
	ld (02c1ah),a		;3245   ; guarda hacia donde obliga a ir
	xor a			;3248   ; A a cero, para si esta en una puerta
	ld (02c1eh),a		;3249   ; guarda si esta en una puerta
suelta_la_direccion_2:
	pop hl			;324c   ; HL otra vez, como en 0x323A
	pop af			;324d   ; saca A y banderas, que se guardo antes de llegar aqui
	pop bc			;324e   ; saca BC, que se guardo antes de llegar aqui
	jp ya_lo_ha_pisado		;324f   ; descuenta lo que dure el poder y elige el dibujo
puerta_a_la_derecha:		; La gira: cambia sus cuatro losetas
	push af			;3252   ; guarda A y banderas: hace falta para otra cosa (hacia donde obliga a ir)
	ld a,002h		;3253   ; 2, para hacia donde obliga a ir
	ld (02c1ah),a		;3255   ; guarda hacia donde obliga a ir
	ld (02c1eh),a		;3258   ; guarda si esta en una puerta
	ld a,e			;325b
	and 003h		;325c   ; A: solo los bits de 3
	cp 002h		;325e   ; 2?
	jr nz,puerta_a_la_derecha_1		;3260   ; no: adelante, a 0x3295
	ld a,009h		;3262   ; 9, para el sonido pedido
	ld (06128h),a		;3264   ; guarda el sonido pedido
	push hl			;3267   ; guarda HL: hace falta para otra cosa (en el bufer)
	push bc			;3268   ; guarda BC: hace falta para otra cosa (en el bufer)
	ld a,04fh		;3269   ; 0x4F, para guardarloa donde apunta HL
	ld (hl),a			;326b   ; lo guarda donde apunta HL
	ld bc,00405h		;326c
	call 08d1bh		;326f   ; en el bufer, sin esperar a que vuelva a entrar
	dec hl			;3272   ; HL, al byte de antes
	ld a,04eh		;3273   ; 0x4E, para guardarloa donde apunta HL
	ld bc,00404h		;3275
	ld (hl),a			;3278   ; lo guarda donde apunta HL
	call 08d1bh		;3279   ; en el bufer, sin esperar a que vuelva a entrar
	ld bc,0ffe0h		;327c   ; 32 menos, al sumarlo
	add hl,bc			;327f   ; HL + 32 menos, al sumarlo
	ld a,04ch		;3280   ; 0x4C, para guardarloa donde apunta HL
	ld (hl),a			;3282   ; lo guarda donde apunta HL
	ld bc,00304h		;3283
	call 08d1bh		;3286   ; en el bufer, sin esperar a que vuelva a entrar
	inc hl			;3289   ; HL al byte siguiente, que es el que toca
	ld a,04dh		;328a   ; 0x4D, para guardarloa donde apunta HL: en el bufer
	ld (hl),a			;328c   ; lo guarda donde apunta HL: en el bufer
	ld bc,00305h		;328d
	call 08d1bh		;3290   ; en el bufer, sin esperar a que vuelva a entrar
	pop bc			;3293   ; BC otra vez, como en 0x3268
	pop hl			;3294   ; HL otra vez, como en 0x3267
puerta_a_la_derecha_1:
	pop af			;3295   ; A y banderas otra vez, como en 0x3252
	jp ya_lo_ha_pisado		;3296   ; descuenta lo que dure el poder y elige el dibujo
puerta_a_la_izquierda:		; La gira: cambia sus cuatro losetas
	push af			;3299   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld a,(02c1ah)		;329a   ; hacia donde obliga a ir
	and a			;329d   ; es cero? (hacia donde obliga a ir)
	ld a,001h		;329e   ; 1, para hacia donde obliga a ir
	ld (02c1ah),a		;32a0   ; guarda hacia donde obliga a ir
	ld (02c1eh),a		;32a3   ; guarda si esta en una puerta
	ld a,e			;32a6
	and 003h		;32a7   ; A: solo los bits de 3
	cp 002h		;32a9   ; 2?
	jr nz,puerta_a_la_derecha_1		;32ab   ; no: atras, a 0x3295
	ld a,009h		;32ad   ; 9, para el sonido pedido
	ld (06128h),a		;32af   ; guarda el sonido pedido
	push hl			;32b2   ; guarda HL: hace falta para otra cosa (en el bufer)
	ld a,04eh		;32b3   ; 0x4E, para guardarloa donde apunta HL: el sonido pedido
	ld (hl),a			;32b5   ; lo guarda donde apunta HL: el sonido pedido
	ld bc,00406h		;32b6
	call 08d1bh		;32b9   ; en el bufer, sin esperar a que vuelva a entrar
	inc hl			;32bc   ; HL al byte siguiente, que es el que toca
	ld a,04fh		;32bd   ; 0x4F, para guardarloa donde apunta HL
	ld bc,00407h		;32bf
	ld (hl),a			;32c2   ; lo guarda donde apunta HL
	call 08d1bh		;32c3   ; en el bufer, sin esperar a que vuelva a entrar
	ld bc,0ffe0h		;32c6   ; 32 menos, al sumarlo
	add hl,bc			;32c9   ; HL + 32 menos, al sumarlo
	ld a,04dh		;32ca   ; 0x4D, para guardarloa donde apunta HL
	ld (hl),a			;32cc   ; lo guarda donde apunta HL
	ld bc,00307h		;32cd
	call 08d1bh		;32d0   ; en el bufer, sin esperar a que vuelva a entrar
	dec hl			;32d3   ; HL, al byte de antes
	ld a,04ch		;32d4   ; 0x4C, para guardarloa donde apunta HL: en el bufer
	ld (hl),a			;32d6   ; lo guarda donde apunta HL: en el bufer
	ld bc,00306h		;32d7
	call 08d1bh		;32da   ; en el bufer, sin esperar a que vuelva a entrar
	pop hl			;32dd   ; HL otra vez, como en 0x32B2
	ld b,001h		;32de
	jr puerta_a_la_derecha_1		;32e0   ; atras, a 0x3295
puerta_de_lado:		; La gira: cambia sus cuatro losetas
	push af			;32e2   ; guarda A y banderas: hace falta para otra cosa (si esta en una puerta)
	ld a,(02c1eh)		;32e3   ; si esta en una puerta
	ld b,a			;32e6   ; si esta en una puerta, a B
	ld a,e			;32e7
	and 003h		;32e8   ; A: solo los bits de 3
	cp 002h		;32ea   ; 2?
	jr nz,puerta_a_la_derecha_1		;32ec   ; no: atras, a 0x3295
	ld a,003h		;32ee   ; 3, para lo que queda de esa obligacion
	ld (02c1bh),a		;32f0   ; guarda lo que queda de esa obligacion
	ld a,b			;32f3   ; si esta en una puerta, a A
	cp 002h		;32f4   ; si esta en una puerta: 2?
	jr z,puerta_de_lado_1		;32f6   ; si: adelante, a 0x332A: en el bufer
	push hl			;32f8   ; guarda HL: hace falta para otra cosa (en el bufer)
	ld a,044h		;32f9   ; 0x44, para guardarloa donde apunta HL
	ld bc,00406h		;32fb
	ld (hl),a			;32fe   ; lo guarda donde apunta HL
	call 08d1bh		;32ff   ; en el bufer, sin esperar a que vuelva a entrar
	dec hl			;3302   ; HL, al byte de antes
	ld a,043h		;3303   ; 0x43, para guardarloa donde apunta HL
	ld bc,00405h		;3305
	ld (hl),a			;3308   ; lo guarda donde apunta HL
	call 08d1bh		;3309   ; en el bufer, sin esperar a que vuelva a entrar
	ld bc,0ffe0h		;330c   ; 32 menos, al sumarlo
	add hl,bc			;330f   ; HL + 32 menos, al sumarlo
	ld a,04ah		;3310   ; 0x4A, para guardarloa donde apunta HL
	ld (hl),a			;3312   ; lo guarda donde apunta HL
	ld bc,00305h		;3313
	call 08d1bh		;3316   ; en el bufer, sin esperar a que vuelva a entrar
	inc hl			;3319   ; HL al byte siguiente, que es el que toca
	ld a,04bh		;331a   ; 0x4B, para guardarloa donde apunta HL: en el bufer
	ld (hl),a			;331c   ; lo guarda donde apunta HL: en el bufer
	ld bc,00306h		;331d
	call 08d1bh		;3320   ; en el bufer, sin esperar a que vuelva a entrar
	ld b,001h		;3323
	pop hl			;3325   ; HL otra vez, como en 0x32F8
	pop af			;3326   ; A y banderas otra vez, como en 0x32E2
	jp ya_lo_ha_pisado		;3327   ; descuenta lo que dure el poder y elige el dibujo
puerta_de_lado_1:
	push hl			;332a   ; guarda HL: hace falta para otra cosa (en el bufer)
	ld a,049h		;332b   ; 0x49, para guardarloa donde apunta HL
	ld bc,00405h		;332d
	ld (hl),a			;3330   ; lo guarda donde apunta HL
	call 08d1bh		;3331   ; en el bufer, sin esperar a que vuelva a entrar
	inc hl			;3334   ; HL al byte siguiente, que es el que toca
	ld a,045h		;3335   ; 0x45, para guardarloa donde apunta HL
	ld bc,00406h		;3337
	ld (hl),a			;333a   ; lo guarda donde apunta HL
	call 08d1bh		;333b   ; en el bufer, sin esperar a que vuelva a entrar
	ld bc,0ffe0h		;333e   ; 32 menos, al sumarlo
	add hl,bc			;3341   ; HL + 32 menos, al sumarlo
	ld a,048h		;3342   ; 0x48, para guardarloa donde apunta HL
	ld (hl),a			;3344   ; lo guarda donde apunta HL
	ld bc,00306h		;3345
	call 08d1bh		;3348   ; en el bufer, sin esperar a que vuelva a entrar
	dec hl			;334b   ; HL, al byte de antes
	ld a,047h		;334c   ; 0x47, para guardarloa donde apunta HL: en el bufer
	ld (hl),a			;334e   ; lo guarda donde apunta HL: en el bufer
	ld bc,00305h		;334f
	call 08d1bh		;3352   ; en el bufer, sin esperar a que vuelva a entrar
	pop hl			;3355   ; HL otra vez, como en 0x332A
	ld b,002h		;3356
	pop af			;3358   ; saca A y banderas, que se guardo antes de llegar aqui
	jp ya_lo_ha_pisado		;3359   ; descuenta lo que dure el poder y elige el dibujo

; ----------------------------------------------------------------------
; DATOS mapa_de_la_fase_1: 22 filas de 32 losetas
;   0x335c..0x361c  (704 bytes)
DATA_mapa_de_la_fase_1:
	defb 009h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,00bh,005h,005h,005h	; 335c  ................
	defb 005h,005h,005h,005h,005h,005h,005h,005h,00ah,042h,042h,042h,042h,042h,042h,042h	; 336c  .........BBBBBBB
	defb 002h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,002h,02dh,0bfh,02dh	; 337c  .-.-.-.-.-.-.-.-
	defb 0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,002h,042h,042h,042h,042h,042h,042h,042h	; 338c  .-.-.-.-.BBBBBBB
	defb 002h,0bfh,009h,005h,00ah,0bfh,009h,005h,005h,005h,00ah,0bfh,002h,0bfh,009h,005h	; 339c  ................
	defb 005h,005h,00ah,0bfh,009h,005h,00ah,0bfh,002h,042h,042h,042h,054h,055h,042h,042h	; 33ac  .........BBBTUBB
	defb 002h,03ch,007h,005h,008h,02dh,007h,005h,005h,005h,008h,02dh,003h,02dh,007h,005h	; 33bc  .<...-.....-.-..
	defb 005h,005h,008h,02dh,007h,005h,008h,03ch,002h,042h,042h,042h,056h,057h,042h,042h	; 33cc  ...-...<.BBBVWBB
	defb 002h,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh	; 33dc  ..-.-.-.-.-.-.-.
	defb 02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,002h,042h,042h,042h,042h,042h,042h,042h	; 33ec  -.-.-.-..BBBBBBB
	defb 002h,02dh,004h,005h,006h,02dh,009h,00ah,0bfh,004h,005h,005h,00bh,005h,005h,006h	; 33fc  .-...-..........
	defb 0bfh,009h,00ah,02dh,004h,005h,006h,02dh,002h,042h,042h,042h,042h,042h,042h,042h	; 340c  ...-...-.BBBBBBB
	defb 002h,0bfh,02dh,0bfh,02dh,0bfh,002h,002h,02dh,0bfh,02dh,0bfh,002h,0bfh,02dh,0bfh	; 341c  ..-.-...-.-...-.
	defb 02dh,002h,002h,0bfh,02dh,0bfh,02dh,0bfh,002h,042h,042h,042h,042h,042h,042h,042h	; 342c  -...-.-..BBBBBBB
	defb 007h,005h,005h,005h,00ah,02dh,002h,00dh,005h,005h,006h,02dh,003h,02dh,004h,005h	; 343c  .....-.....-.-..
	defb 005h,00eh,002h,02dh,009h,005h,005h,005h,008h,042h,009h,005h,005h,005h,00ah,042h	; 344c  ...-.....B.....B
	defb 042h,042h,042h,042h,002h,0bfh,002h,002h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh	; 345c  BBBB....-.-.-.-.
	defb 02dh,002h,002h,0bfh,002h,042h,042h,042h,042h,042h,002h,0bfh,0bfh,0bfh,002h,042h	; 346c  -....BBBBB.....B
	defb 005h,005h,005h,005h,008h,02dh,007h,008h,0bfh,009h,005h,050h,038h,051h,005h,00ah	; 347c  .....-.....P8Q..
	defb 0bfh,007h,008h,02dh,007h,005h,005h,005h,005h,005h,008h,0bfh,000h,0bfh,007h,005h	; 348c  ...-............
	defb 0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,02dh,0bfh,02dh,002h,0bfh,0bfh,0bfh,0bfh,0bfh,002h	; 349c  ......-.-.......
	defb 02dh,0bfh,02dh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh	; 34ac  -.-.............
	defb 005h,005h,005h,005h,00ah,02dh,009h,00ah,0bfh,007h,005h,005h,005h,005h,005h,008h	; 34bc  .....-..........
	defb 0bfh,009h,00ah,02dh,009h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 34cc  ...-............
	defb 042h,042h,042h,042h,002h,0bfh,002h,002h,02dh,0bfh,02dh,0bfh,0bfh,0bfh,02dh,0bfh	; 34dc  BBBB....-.-...-.
	defb 02dh,002h,002h,0bfh,002h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h	; 34ec  -....BBBBBBBBBBB
	defb 009h,005h,005h,005h,008h,02dh,007h,008h,0bfh,004h,005h,005h,00bh,005h,005h,006h	; 34fc  .....-..........
	defb 0bfh,007h,008h,02dh,007h,005h,005h,005h,00ah,042h,042h,042h,042h,042h,042h,042h	; 350c  ...-.....BBBBBBB
	defb 002h,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,002h,0bfh,02dh,0bfh	; 351c  ..-.-.-.-.-...-.
	defb 02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,002h,042h,042h,042h,042h,042h,042h,042h	; 352c  -.-.-.-..BBBBBBB
	defb 002h,02dh,004h,005h,00ah,02dh,004h,005h,005h,005h,006h,02dh,003h,02dh,004h,005h	; 353c  .-...-.....-.-..
	defb 005h,005h,006h,02dh,009h,005h,006h,02dh,002h,042h,042h,042h,042h,042h,042h,042h	; 354c  ...-...-.BBBBBBB
	defb 002h,03ch,02dh,0bfh,002h,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh	; 355c  .<-...-.-.-.-.-.
	defb 02dh,0bfh,02dh,0bfh,002h,0bfh,02dh,03ch,002h,042h,042h,042h,042h,042h,042h,042h	; 356c  -.-...-<.BBBBBBB
	defb 00dh,005h,006h,02dh,003h,02dh,009h,00ah,0bfh,004h,005h,005h,00bh,005h,005h,006h	; 357c  ...-.-..........
	defb 0bfh,009h,00ah,02dh,003h,02dh,004h,005h,00eh,042h,042h,042h,042h,042h,042h,042h	; 358c  ...-.-...BBBBBBB
	defb 002h,0bfh,02dh,0bfh,02dh,0bfh,002h,002h,02dh,0bfh,02dh,0bfh,002h,0bfh,02dh,0bfh	; 359c  ..-.-...-.-...-.
	defb 02dh,002h,002h,0bfh,02dh,0bfh,02dh,0bfh,002h,042h,042h,042h,054h,055h,042h,042h	; 35ac  -...-.-..BBBTUBB
	defb 002h,02dh,004h,005h,005h,005h,008h,007h,005h,005h,006h,02dh,003h,02dh,004h,005h	; 35bc  .-.........-.-..
	defb 005h,008h,007h,005h,005h,005h,006h,02dh,002h,042h,042h,042h,056h,057h,042h,042h	; 35cc  .......-.BBBVWBB
	defb 002h,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh	; 35dc  ..-.-.-.-.-.-.-.
	defb 02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,002h,042h,042h,042h,042h,042h,042h,042h	; 35ec  -.-.-.-..BBBBBBB
	defb 007h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 35fc  ................
	defb 005h,005h,005h,005h,005h,005h,005h,005h,008h,042h,042h,042h,042h,042h,042h,042h	; 360c  .........BBBBBBB

; ----------------------------------------------------------------------
; DATOS mapa_de_la_fase_2: 15 filas de 32 losetas
;   0x361c..0x37fc  (480 bytes)
DATA_mapa_de_la_fase_2:
	defb 02bh,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h	; 361c  +%%%%%%%%%%%%%%%
	defb 025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h	; 362c  %%%%%%%%%%%%%%%%
	defb 022h,034h,035h,035h,035h,02eh,03dh,02eh,0c0h,02eh,034h,035h,035h,035h,02eh,0c0h	; 363c  "4555.=...4555..
	defb 0c0h,0c0h,02eh,036h,036h,036h,034h,0c0h,02eh,0c0h,02eh,03dh,034h,035h,035h,035h	; 364c  ...6664....=4555
	defb 022h,034h,029h,02ah,033h,029h,02ah,0c0h,029h,02ah,034h,029h,02ah,02eh,029h,02ah	; 365c  "4)*3)*.)*4)*.)*
	defb 0c0h,029h,02ah,02eh,029h,02ah,034h,029h,02ah,02eh,029h,02ah,034h,029h,02ah,033h	; 366c  .)*.)*4)*.)*4)*3
	defb 022h,034h,027h,028h,033h,027h,028h,02eh,027h,028h,034h,027h,028h,0c0h,027h,028h	; 367c  "4'(3'(.'(4'(.'(
	defb 02eh,027h,028h,0c0h,027h,028h,034h,027h,028h,0c0h,027h,028h,034h,027h,028h,033h	; 368c  .'(.'(4'(.'(4'(3
	defb 022h,036h,036h,036h,033h,0c0h,02eh,034h,035h,035h,035h,02eh,0c0h,02eh,0c0h,02eh	; 369c  "6663..4555.....
	defb 0c0h,02eh,0c0h,02eh,0c0h,02eh,036h,036h,036h,034h,0c0h,02eh,036h,036h,036h,033h	; 36ac  ......6664..6663
	defb 022h,02eh,029h,02ah,0c0h,029h,02ah,034h,029h,02ah,02eh,029h,02ah,0c0h,029h,02ah	; 36bc  ".)*.)*4)*.)*.)*
	defb 02eh,029h,02ah,0c0h,029h,02ah,02eh,029h,02ah,034h,029h,02ah,02eh,029h,02ah,0c0h	; 36cc  .)*.)*.)*4)*.)*.
	defb 022h,0c0h,027h,028h,02eh,027h,028h,034h,027h,028h,0c0h,027h,028h,02eh,027h,028h	; 36dc  ".'(.'(4'(.'(.'(
	defb 0c0h,027h,028h,02eh,027h,028h,0c0h,027h,028h,034h,027h,028h,0c0h,027h,028h,02eh	; 36ec  .'(.'(.'(4'(.'(.
	defb 022h,02eh,0c0h,02eh,03ch,035h,035h,035h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h	; 36fc  "...<555........
	defb 02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,036h,036h,036h,03ch,0c0h,02eh,0c0h	; 370c  .........666<...
	defb 022h,0c0h,029h,02ah,02eh,029h,02ah,02eh,029h,02ah,0c0h,029h,02ah,02eh,029h,02ah	; 371c  ".)*.)*.)*.)*.)*
	defb 0c0h,029h,02ah,02eh,029h,02ah,0c0h,029h,02ah,02eh,029h,02ah,0c0h,029h,02ah,02eh	; 372c  .)*.)*.)*.)*.)*.
	defb 022h,02eh,027h,028h,0c0h,027h,028h,0c0h,027h,028h,02eh,027h,028h,0c0h,027h,028h	; 373c  ".'(.'(.'(.'(.'(
	defb 02eh,027h,028h,0c0h,027h,028h,02eh,027h,028h,0c0h,027h,028h,02eh,027h,028h,0c0h	; 374c  .'(.'(.'(.'(.'(.
	defb 022h,036h,036h,036h,034h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh	; 375c  "6664...........
	defb 03ch,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,034h,035h,035h,035h	; 376c  <...........4555
	defb 022h,033h,029h,02ah,0c0h,024h,025h,025h,025h,025h,025h,025h,026h,0c0h,029h,050h	; 377c  "3)*.$%%%%%%&.)P
	defb 038h,051h,02ah,0c0h,029h,02ah,02eh,029h,02ah,0c0h,029h,02ah,034h,029h,02ah,033h	; 378c  8Q*.)*.)*.)*4)*3
	defb 022h,033h,027h,028h,0c0h,052h,03ah,03ah,03ah,03ah,03ah,03ah,053h,0c0h,022h,0bfh	; 379c  "3'(.R::::::S.".
	defb 0bfh,0bfh,022h,02eh,027h,028h,0c0h,027h,028h,02eh,027h,028h,034h,027h,028h,033h	; 37ac  ..".'(.'(.'(4'(3
	defb 022h,033h,035h,035h,035h,029h,025h,025h,025h,025h,025h,025h,025h,026h,022h,0bfh	; 37bc  "3555)%%%%%%%&".
	defb 0bfh,0bfh,022h,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,036h,036h,036h,033h	; 37cc  ..".........6663
	defb 02ch,025h,025h,025h,025h,028h,042h,042h,042h,042h,042h,042h,042h,042h,027h,025h	; 37dc  ,%%%%(BBBBBBBB'%
	defb 025h,025h,02ch,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h	; 37ec  %%,%%%%%%%%%%%%%

; ----------------------------------------------------------------------
; DATOS mapa_de_la_fase_3: 16 filas de 32 losetas
;   0x37fc..0x39fc  (512 bytes)
DATA_mapa_de_la_fase_3:
	defb 02bh,025h,025h,025h,047h,048h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h	; 37fc  +%%%GH%%%%%%%%%%
	defb 02bh,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,04ah,04bh,025h,025h,025h	; 380c  +%%%%%%%%%%JK%%%
	defb 022h,02dh,0bfh,0bfh,049h,045h,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh	; 381c  "-..IE.-.-.-.-.-
	defb 022h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,043h,044h,0bfh,0bfh,02dh	; 382c  "-.-.-.-.-.CD..-
	defb 022h,0bfh,029h,025h,025h,025h,025h,025h,025h,025h,026h,0bfh,024h,025h,026h,0bfh	; 383c  ".)%%%%%%%&.$%&.
	defb 023h,0bfh,024h,025h,026h,0bfh,024h,025h,025h,025h,025h,025h,025h,025h,02ah,0bfh	; 384c  #.$%&.$%%%%%%%*.
	defb 022h,02dh,022h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh	; 385c  "-"-.-.-.-.-.-.-
	defb 0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,022h,02dh	; 386c  .-.-.-.-.-.-.-"-
	defb 022h,0bfh,022h,0bfh,029h,025h,026h,0bfh,024h,025h,025h,025h,025h,025h,025h,025h	; 387c  ".".)%&.$%%%%%%%
	defb 025h,025h,025h,025h,025h,025h,025h,025h,026h,0bfh,024h,025h,02ah,0bfh,022h,0bfh	; 388c  %%%%%%%%&.$%*.".
	defb 022h,02dh,022h,02dh,022h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh	; 389c  "-"-"-.-.-.-.-.-
	defb 0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,022h,02dh,022h,02dh	; 38ac  .-.-.-.-.-.-"-"-
	defb 022h,0bfh,022h,0bfh,022h,0bfh,029h,026h,02dh,024h,025h,026h,0bfh,024h,02bh,050h	; 38bc  ".".".)&-$%&.$+P
	defb 038h,051h,02bh,026h,02dh,024h,025h,026h,02dh,024h,02ah,0bfh,022h,0bfh,022h,0bfh	; 38cc  8Q+&-$%&-$*.".".
	defb 023h,02dh,023h,02dh,022h,02dh,022h,03ch,0bfh,02dh,0bfh,02dh,0bfh,02dh,022h,0bfh	; 38dc  #-#-"-"<.-.-.-".
	defb 0bfh,0bfh,022h,02dh,0bfh,02dh,0bfh,02dh,0bfh,03ch,022h,02dh,022h,02dh,023h,02dh	; 38ec  .."-.-.-.<"-"-#-
	defb 02dh,0bfh,02dh,0bfh,022h,0bfh,027h,026h,02dh,024h,047h,048h,026h,0bfh,027h,025h	; 38fc  -.-.".'&-$GH&.'%
	defb 025h,025h,028h,0bfh,024h,04ah,04bh,026h,02dh,024h,028h,0bfh,022h,0bfh,02dh,0bfh	; 390c  %%(.$JK&-$(.".-.
	defb 025h,025h,026h,02dh,022h,02dh,0bfh,02dh,0bfh,0bfh,049h,045h,0bfh,02dh,0bfh,02dh	; 391c  %%&-"-.-..IE.-.-
	defb 0bfh,02dh,0bfh,02dh,0bfh,043h,044h,0bfh,0bfh,02dh,0bfh,02dh,022h,02dh,024h,025h	; 392c  .-.-.CD..-.-"-$%
	defb 02dh,0bfh,02dh,0bfh,022h,03dh,024h,025h,025h,025h,025h,025h,025h,025h,025h,025h	; 393c  -.-."=$%%%%%%%%%
	defb 025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,026h,03dh,022h,0bfh,02dh,0bfh	; 394c  %%%%%%%%%%&=".-.
	defb 021h,02dh,021h,02dh,027h,026h,03ch,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,036h	; 395c  !-!-'&<-.-.-.-.6
	defb 036h,034h,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,03ch,024h,028h,02dh,021h,02dh	; 396c  64.-.-.-.-<$(-!-
	defb 022h,0bfh,022h,0bfh,02dh,0bfh,02dh,029h,025h,02ah,02dh,029h,025h,025h,02ah,033h	; 397c  ".".-.-)%*-)%%*3
	defb 021h,034h,029h,025h,025h,02ah,02dh,029h,025h,02ah,02dh,0bfh,02dh,0bfh,022h,0bfh	; 398c  !4)%%*-)%*-.-.".
	defb 022h,02dh,027h,025h,025h,026h,0bfh,027h,025h,028h,0bfh,027h,025h,025h,028h,033h	; 399c  "-'%%&.'%(.'%%(3
	defb 022h,034h,027h,025h,025h,028h,0bfh,027h,025h,028h,0bfh,024h,025h,025h,028h,02dh	; 39ac  "4'%%(.'%(.$%%(-
	defb 022h,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,036h,033h	; 39bc  ".-.-.-.-.-.-.63
	defb 022h,036h,036h,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh	; 39cc  "66.-.-.-.-.-.-.
	defb 02ch,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h	; 39dc  ,%%%%%%%%%%%%%%%
	defb 02ch,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h	; 39ec  ,%%%%%%%%%%%%%%%

; ----------------------------------------------------------------------
; DATOS mapa_de_la_fase_9: 18 filas de 32 losetas
;   0x39fc..0x3c3c  (576 bytes)
DATA_mapa_de_la_fase_9:
	defb 00bh,005h,005h,005h,005h,005h,005h,005h,005h,005h,00bh,005h,005h,005h,005h,005h	; 39fc  ................
	defb 005h,005h,005h,005h,005h,005h,00bh,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 3a0c  ................
	defb 002h,03ch,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,002h,0c0h,02eh,0c0h,02eh,0c0h	; 3a1c  .<..............
	defb 000h,0c0h,02eh,0c0h,02eh,0c0h,002h,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,03ch	; 3a2c  ...............<
	defb 002h,02eh,009h,005h,005h,00ah,0c0h,009h,00ah,02eh,003h,02eh,004h,006h,0c0h,000h	; 3a3c  ................
	defb 03ch,000h,0c0h,004h,006h,02eh,003h,02eh,009h,00ah,0c0h,009h,005h,005h,00ah,02eh	; 3a4c  <...............
	defb 003h,0c0h,007h,005h,005h,008h,02eh,007h,008h,0c0h,02eh,0c0h,02eh,0c0h,02eh,000h	; 3a5c  ................
	defb 02eh,000h,02eh,0c0h,02eh,0c0h,02eh,0c0h,007h,008h,02eh,007h,005h,005h,008h,0c0h	; 3a6c  ................
	defb 034h,035h,035h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,004h,005h,005h,00ah,0c0h,02eh	; 3a7c  455.............
	defb 0c0h,02eh,0c0h,009h,005h,005h,006h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh	; 3a8c  ................
	defb 037h,001h,033h,004h,005h,005h,006h,0c0h,001h,0c0h,02eh,0c0h,02eh,003h,02eh,004h	; 3a9c  7.3.............
	defb 005h,006h,02eh,003h,02eh,0c0h,02eh,0c0h,001h,0c0h,004h,005h,005h,006h,02eh,001h	; 3aac  ................
	defb 037h,002h,033h,02eh,0c0h,02eh,0c0h,02eh,002h,02eh,004h,006h,0c0h,02eh,0c0h,02eh	; 3abc  7.3.............
	defb 0c0h,02eh,0c0h,02eh,0c0h,004h,006h,02eh,002h,02eh,0c0h,02eh,0c0h,02eh,0c0h,002h	; 3acc  ................
	defb 037h,002h,033h,004h,005h,005h,006h,0c0h,003h,0c0h,02eh,0c0h,001h,0c0h,009h,050h	; 3adc  7.3............P
	defb 038h,051h,00ah,0c0h,001h,0c0h,02eh,0c0h,003h,0c0h,004h,005h,005h,006h,02eh,002h	; 3aec  8Q..............
	defb 037h,002h,033h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,001h,02eh,003h,02eh,002h,0bfh	; 3afc  7.3.............
	defb 0bfh,0bfh,002h,02eh,003h,02eh,001h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,002h	; 3b0c  ................
	defb 037h,00dh,006h,0c0h,004h,006h,0c0h,004h,006h,0c0h,002h,034h,035h,035h,007h,005h	; 3b1c  7..........455..
	defb 005h,005h,008h,036h,036h,034h,002h,0c0h,004h,006h,0c0h,004h,006h,0c0h,004h,00eh	; 3b2c  ...664..........
	defb 037h,002h,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,002h,034h,001h,033h,035h,035h	; 3b3c  7..........4.355
	defb 0c0h,036h,036h,033h,001h,034h,002h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,035h,002h	; 3b4c  .663.4........5.
	defb 037h,002h,02eh,004h,005h,005h,006h,0c0h,001h,0c0h,003h,034h,007h,006h,0c0h,004h	; 3b5c  7..........4....
	defb 005h,006h,0c0h,004h,008h,034h,003h,0c0h,001h,0c0h,004h,005h,005h,006h,033h,002h	; 3b6c  .....4........3.
	defb 037h,002h,0c0h,02eh,0c0h,02eh,0c0h,02eh,002h,034h,035h,035h,0c0h,02eh,0c0h,02eh	; 3b7c  7........455....
	defb 0c0h,02eh,0c0h,02eh,0c0h,036h,036h,034h,002h,02eh,0c0h,02eh,0c0h,02eh,033h,002h	; 3b8c  .....664......3.
	defb 037h,003h,02eh,004h,005h,005h,006h,0c0h,003h,034h,009h,005h,00ah,0c0h,009h,00ah	; 3b9c  7........4......
	defb 033h,009h,00ah,0c0h,009h,005h,00ah,034h,003h,0c0h,004h,005h,005h,006h,033h,003h	; 3bac  3......4......3.
	defb 0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,034h,002h,000h,002h,02eh,007h,008h	; 3bbc  .........4......
	defb 033h,007h,008h,02eh,002h,000h,002h,034h,0c0h,02eh,0c0h,02eh,0c0h,02eh,033h,035h	; 3bcc  3......4......35
	defb 001h,0c0h,004h,005h,005h,006h,02eh,004h,006h,034h,007h,005h,008h,036h,036h,036h	; 3bdc  .........4...666
	defb 033h,035h,035h,035h,007h,005h,008h,034h,004h,006h,0c0h,004h,005h,005h,006h,0c0h	; 3bec  3555...4........
	defb 002h,03ch,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,036h,036h,036h,036h,033h,009h,005h	; 3bfc  .<.......66663..
	defb 005h,005h,00ah,033h,035h,035h,035h,035h,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,03ch	; 3c0c  ...35555.......<
	defb 00ch,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,00ch,005h	; 3c1c  ................
	defb 005h,005h,00ch,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 3c2c  ................

; ----------------------------------------------------------------------
; DATOS mapa_de_la_fase_5: 16 filas de 32 losetas
;   0x3c3c..0x3e3c  (512 bytes)
DATA_mapa_de_la_fase_5:
	defb 019h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,01bh,015h,015h,015h	; 3c3c  ................
	defb 015h,015h,01bh,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,01ah,042h	; 3c4c  ...............B
	defb 012h,02dh,0bfh,02dh,03fh,02dh,03fh,02dh,0bfh,02dh,0bfh,02dh,013h,02dh,03dh,03eh	; 3c5c  .-.-?-?-.-.-.-=>
	defb 03dh,02dh,013h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,012h,058h	; 3c6c  =-.-.-.-.-.-.-.X
	defb 012h,0bfh,019h,01ah,03fh,019h,01ah,0bfh,019h,015h,01ah,0bfh,02dh,0bfh,014h,015h	; 3c7c  ....?.......-...
	defb 016h,0bfh,02dh,0bfh,019h,015h,01ah,0bfh,019h,01ah,02dh,019h,01ah,0bfh,012h,059h	; 3c8c  ..-.......-....Y
	defb 018h,02dh,012h,012h,02dh,017h,018h,02dh,012h,0bfh,012h,02dh,011h,02dh,0bfh,03fh	; 3c9c  .-..-..-...-.-.?
	defb 0bfh,02dh,011h,02dh,012h,0bfh,012h,02dh,017h,018h,0bfh,012h,012h,02dh,017h,015h	; 3cac  .-.-...-.....-..
	defb 02dh,0bfh,017h,018h,02dh,0bfh,02dh,0bfh,017h,015h,018h,0bfh,013h,0bfh,014h,015h	; 3cbc  -...-.-.........
	defb 016h,0bfh,013h,0bfh,017h,015h,018h,0bfh,02dh,0bfh,02dh,017h,018h,0bfh,02dh,0bfh	; 3ccc  ........-.-...-.
	defb 01ah,02dh,0bfh,02dh,0bfh,019h,01ah,03ch,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh	; 3cdc  .-.-...<.-.-.-.-
	defb 0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,03ch,019h,01ah,0bfh,02dh,0bfh,02dh,019h,015h	; 3cec  .-.-.-.<...-.-..
	defb 017h,015h,015h,015h,015h,01ch,01ch,015h,015h,015h,015h,015h,015h,015h,01ah,034h	; 3cfc  ...............4
	defb 019h,015h,015h,015h,015h,015h,015h,015h,01ch,01ch,015h,015h,015h,015h,018h,058h	; 3d0c  ...............X
	defb 042h,058h,042h,058h,05ah,058h,042h,042h,059h,042h,042h,042h,058h,042h,012h,034h	; 3d1c  BXBXZXBBYBBBXB.4
	defb 012h,042h,042h,059h,058h,042h,042h,05ah,042h,042h,058h,042h,042h,059h,058h,042h	; 3d2c  .BBYXBBZBBXBBYXB
	defb 042h,042h,058h,042h,042h,042h,042h,042h,042h,058h,042h,05ah,042h,059h,012h,034h	; 3d3c  BBXBBBBBBXBZBY.4
	defb 012h,058h,042h,042h,042h,058h,042h,042h,058h,042h,042h,042h,058h,042h,042h,05ah	; 3d4c  .XBBBXBBXBBBXBBZ
	defb 019h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,018h,034h	; 3d5c  ...............4
	defb 017h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,01ah,058h	; 3d6c  ...............X
	defb 012h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,036h,036h,036h,036h	; 3d7c  .-.-.-.-.-.-6666
	defb 036h,036h,034h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,012h,042h	; 3d8c  664-.-.-.-.-.-.B
	defb 012h,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,033h,019h,050h,038h	; 3d9c  ............3.P8
	defb 051h,01ah,034h,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,012h,058h	; 3dac  Q.4............X
	defb 018h,02dh,054h,055h,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,033h,012h,0bfh,0bfh	; 3dbc  .-TU.-.-.-.-3...
	defb 0bfh,012h,034h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,054h,055h,02dh,017h,015h	; 3dcc  ..4-.-.-.-.TU-..
	defb 03dh,0bfh,056h,057h,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,033h,017h,015h,015h	; 3ddc  =.VW........3...
	defb 015h,018h,034h,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,056h,057h,0bfh,0bfh,03dh	; 3dec  ..4........VW..=
	defb 01ah,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,033h,035h,035h,035h	; 3dfc  .-.-.-.-.-.-3555
	defb 035h,035h,035h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,019h,015h	; 3e0c  555-.-.-.-.-.-..
	defb 017h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h	; 3e1c  ................
	defb 015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,018h,058h	; 3e2c  ...............X

; ----------------------------------------------------------------------
; DATOS mapa_de_la_fase_6: 18 filas de 32 losetas
;   0x3e3c..0x407c  (576 bytes)
DATA_mapa_de_la_fase_6:
	defb 00bh,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,00bh,005h,005h,005h	; 3e3c  ................
	defb 005h,005h,005h,005h,00bh,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 3e4c  ................
	defb 002h,03ch,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,002h,034h,035h,035h	; 3e5c  .<...........455
	defb 035h,035h,035h,035h,002h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,03dh,02eh	; 3e6c  5555..........=.
	defb 002h,0c0h,000h,0c0h,004h,00bh,006h,0c0h,001h,0c0h,001h,0c0h,003h,034h,009h,050h	; 3e7c  .............4.P
	defb 039h,051h,00ah,033h,003h,0c0h,001h,0c0h,001h,0c0h,004h,00bh,006h,0c0h,000h,0c0h	; 3e8c  9Q.3............
	defb 002h,02eh,000h,02eh,0c0h,002h,0c0h,02eh,002h,02eh,002h,02eh,034h,035h,002h,0bfh	; 3e9c  ............45..
	defb 0bfh,0bfh,002h,033h,035h,02eh,002h,02eh,002h,02eh,0c0h,002h,0c0h,02eh,000h,02eh	; 3eac  ...35...........
	defb 002h,0c0h,000h,000h,02eh,003h,02eh,004h,008h,0c0h,007h,006h,034h,004h,00ch,005h	; 3ebc  ............4...
	defb 005h,005h,00ch,006h,033h,004h,008h,0c0h,007h,006h,02eh,003h,02eh,000h,000h,0c0h	; 3ecc  ....3...........
	defb 002h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,036h,036h,036h,034h	; 3edc  ............6664
	defb 0c0h,036h,036h,036h,033h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh	; 3eec  .6663...........
	defb 002h,0c0h,004h,00ah,02eh,004h,005h,005h,00ah,0c0h,001h,0c0h,004h,005h,00ah,0c0h	; 3efc  ................
	defb 000h,0c0h,009h,005h,006h,0c0h,001h,0c0h,009h,005h,005h,006h,02eh,009h,006h,0c0h	; 3f0c  ................
	defb 002h,02eh,0c0h,002h,0c0h,02eh,0c0h,02eh,003h,02eh,002h,02eh,0c0h,02eh,003h,02eh	; 3f1c  ................
	defb 03ch,02eh,003h,02eh,0c0h,02eh,002h,02eh,003h,02eh,0c0h,02eh,0c0h,002h,0c0h,02eh	; 3f2c  <...............
	defb 00ch,006h,02eh,002h,02eh,004h,006h,0c0h,02eh,0c0h,003h,0c0h,001h,0c0h,02eh,0c0h	; 3f3c  ................
	defb 000h,0c0h,02eh,0c0h,001h,0c0h,003h,0c0h,02eh,0c0h,004h,006h,02eh,002h,02eh,004h	; 3f4c  ................
	defb 02eh,0c0h,0c0h,002h,0c0h,02eh,0c0h,02eh,000h,02eh,0c0h,02eh,007h,005h,006h,02eh	; 3f5c  ................
	defb 03eh,02eh,004h,005h,008h,02eh,0c0h,02eh,000h,02eh,0c0h,02eh,0c0h,002h,0c0h,0c0h	; 3f6c  >...............
	defb 00bh,006h,02eh,002h,02eh,004h,006h,0c0h,02eh,0c0h,001h,0c0h,02eh,0c0h,02eh,0c0h	; 3f7c  ................
	defb 001h,0c0h,02eh,0c0h,02eh,0c0h,001h,0c0h,02eh,0c0h,004h,006h,02eh,002h,02eh,004h	; 3f8c  ................
	defb 002h,0c0h,0c0h,002h,0c0h,02eh,0c0h,02eh,001h,02eh,002h,02eh,000h,0c0h,004h,005h	; 3f9c  ................
	defb 00ch,005h,006h,0c0h,000h,02eh,002h,02eh,001h,02eh,0c0h,02eh,0c0h,002h,0c0h,0c0h	; 3fac  ................
	defb 002h,02eh,004h,008h,02eh,004h,005h,005h,008h,0c0h,003h,0c0h,02eh,0c0h,052h,03ah	; 3fbc  ..............R:
	defb 03ah,03ah,053h,0c0h,02eh,0c0h,003h,0c0h,007h,005h,005h,006h,02eh,007h,006h,02eh	; 3fcc  ::S.............
	defb 002h,0c0h,02eh,0c0h,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,004h,005h,005h,00bh	; 3fdc  ................
	defb 005h,00bh,005h,005h,006h,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h	; 3fec  ................
	defb 002h,02eh,000h,000h,000h,0c0h,000h,000h,000h,0c0h,001h,0c0h,0c0h,02eh,0c0h,007h	; 3ffc  ................
	defb 00bh,008h,0c0h,02eh,0c0h,02eh,001h,0c0h,000h,000h,000h,0c0h,000h,000h,000h,02eh	; 400c  ................
	defb 002h,03dh,000h,000h,000h,0c0h,000h,000h,000h,0c0h,007h,005h,005h,006h,02eh,0c0h	; 401c  .=..............
	defb 003h,0c0h,02eh,004h,005h,005h,008h,0c0h,000h,000h,000h,0c0h,000h,000h,000h,0c0h	; 402c  ................
	defb 002h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh	; 403c  ................
	defb 0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,02eh,0c0h,03ch	; 404c  ...............<
	defb 007h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 405c  ................
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 406c  ................

; ----------------------------------------------------------------------
; DATOS mapa_de_la_fase_4: 15 filas de 32 losetas
;   0x407c..0x425c  (480 bytes)
DATA_mapa_de_la_fase_4:
	defb 02bh,025h,025h,04ah,04bh,025h,025h,025h,047h,048h,025h,025h,025h,04ah,04bh,025h	; 407c  +%%JK%%%GH%%%JK%
	defb 025h,025h,047h,048h,025h,025h,025h,04ah,04bh,025h,025h,025h,047h,048h,025h,025h	; 408c  %%GH%%%JK%%%GH%%
	defb 022h,0bfh,03fh,043h,044h,03fh,0bfh,03fh,049h,045h,03fh,0bfh,03fh,043h,044h,03fh	; 409c  ".?CD?.?IE?.?CD?
	defb 0bfh,03fh,049h,045h,03fh,0bfh,03fh,043h,044h,02dh,0bfh,03fh,049h,045h,03fh,0bfh	; 40ac  .?IE?.?CD-.?IE?.
	defb 022h,02dh,029h,025h,025h,02ah,02dh,029h,025h,025h,02ah,02dh,029h,025h,025h,02ah	; 40bc  "-)%%*-)%%*-)%%*
	defb 02dh,029h,025h,025h,02ah,02dh,029h,025h,025h,02ah,02dh,029h,025h,025h,02ah,02dh	; 40cc  -)%%*-)%%*-)%%*-
	defb 023h,0bfh,027h,025h,025h,028h,03fh,027h,025h,025h,028h,0bfh,027h,025h,025h,028h	; 40dc  #.'%%(?'%%(.'%%(
	defb 0bfh,027h,025h,025h,028h,0bfh,027h,025h,025h,028h,0bfh,027h,025h,025h,028h,0bfh	; 40ec  .'%%(.'%%(.'%%(.
	defb 0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh	; 40fc  .-.-.-.-.-.-.-.-
	defb 0bfh,02dh,0bfh,02dh,0bfh,02dh,03fh,02dh,0bfh,02dh,0bfh,02dh,03ch,034h,035h,035h	; 410c  .-.-.-?-.-.-<455
	defb 029h,025h,025h,025h,025h,026h,037h,024h,025h,025h,025h,025h,025h,02ah,0bfh,021h	; 411c  )%%%%&7$%%%%%*.!
	defb 054h,055h,021h,0bfh,029h,025h,025h,02ah,02dh,029h,025h,025h,02ah,034h,020h,033h	; 412c  TU!.)%%*-)%%*4 3
	defb 027h,025h,025h,025h,025h,02ah,037h,029h,025h,025h,025h,025h,025h,028h,0bfh,023h	; 413c  '%%%%*7)%%%%%(.#
	defb 056h,057h,023h,0bfh,027h,025h,025h,028h,0bfh,027h,025h,025h,028h,034h,020h,033h	; 414c  VW#.'%%(.'%%(4 3
	defb 02dh,0bfh,02dh,0bfh,03dh,022h,037h,022h,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh	; 415c  -.-.="7".-.-.-.-
	defb 0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,034h,035h,035h,036h,033h	; 416c  .-.-.-.-.-.45563
	defb 025h,02ah,0bfh,029h,026h,022h,037h,022h,024h,025h,025h,02ah,0bfh,029h,025h,025h	; 417c  %*.)&"7"$%%*.)%%
	defb 02ah,0bfh,029h,025h,025h,02ah,0bfh,029h,025h,025h,02ah,034h,020h,033h,029h,025h	; 418c  *.)%%*.)%%*4 3)%
	defb 025h,028h,02dh,027h,025h,028h,037h,027h,025h,025h,025h,028h,0bfh,027h,025h,025h	; 419c  %(-'%(7'%%%(.'%%
	defb 028h,0bfh,027h,025h,025h,028h,0bfh,027h,025h,025h,028h,034h,020h,033h,027h,025h	; 41ac  (.'%%(.'%%(4 3'%
	defb 02dh,0bfh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh	; 41bc  -..-.-.-.-.-.-.-
	defb 0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,036h,036h,034h,036h,033h,0bfh,02dh	; 41cc  .-.-.-.-.66463.-
	defb 0bfh,029h,025h,025h,02ah,0bfh,029h,025h,025h,02ah,0bfh,029h,025h,050h,038h,038h	; 41dc  .)%%*.)%%*.)%P88
	defb 038h,051h,025h,02ah,0bfh,029h,025h,025h,02ah,033h,021h,034h,029h,025h,025h,02ah	; 41ec  8Q%*.)%%*3!4)%%*
	defb 02dh,027h,047h,048h,028h,02dh,027h,04ah,04bh,028h,02dh,022h,0bfh,0bfh,0bfh,0bfh	; 41fc  -'GH(-'JK(-"....
	defb 0bfh,0bfh,0bfh,022h,02dh,027h,047h,048h,028h,033h,022h,034h,027h,047h,048h,028h	; 420c  ..."-'GH(3"4'GH(
	defb 0bfh,03fh,049h,045h,03fh,0bfh,03fh,043h,044h,0bfh,0bfh,022h,0bfh,0bfh,0bfh,0bfh	; 421c  .?IE?.?CD.."....
	defb 0bfh,0bfh,0bfh,022h,0bfh,0bfh,049h,045h,0bfh,033h,022h,036h,0bfh,049h,045h,0bfh	; 422c  ..."..IE.3"6.IE.
	defb 025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,02ch,025h,025h,025h,025h	; 423c  %%%%%%%%%%%,%%%%
	defb 025h,025h,025h,02ch,025h,025h,025h,025h,025h,025h,02ch,025h,025h,025h,025h,025h	; 424c  %%%,%%%%%%,%%%%%

; ----------------------------------------------------------------------
; DATOS mapa_de_la_fase_8: 15 filas de 32 losetas
;   0x425c..0x443c  (480 bytes)
DATA_mapa_de_la_fase_8:
	defb 01bh,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h	; 425c  ................
	defb 015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h	; 426c  ................
	defb 012h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,03dh	; 427c  .-.-.-.-.-.-.-.=
	defb 03fh,03eh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh	; 428c  ?>.-.-.-.-.-.-.-
	defb 012h,0bfh,014h,016h,0bfh,011h,0bfh,014h,016h,0bfh,011h,0bfh,014h,016h,0bfh,011h	; 429c  ................
	defb 0bfh,014h,016h,0bfh,011h,0bfh,014h,016h,0bfh,011h,0bfh,014h,016h,0bfh,011h,0bfh	; 42ac  ................
	defb 012h,02dh,0bfh,02dh,0bfh,012h,02dh,0bfh,02dh,0bfh,012h,02dh,0bfh,02dh,0bfh,012h	; 42bc  .-.-..-.-..-.-..
	defb 02dh,0bfh,02dh,0bfh,012h,02dh,0bfh,02dh,0bfh,012h,02dh,0bfh,02dh,0bfh,012h,02dh	; 42cc  -.-..-.-..-.-..-
	defb 012h,0bfh,014h,015h,015h,018h,0bfh,014h,015h,015h,018h,0bfh,014h,015h,015h,018h	; 42dc  ................
	defb 0bfh,014h,015h,015h,018h,0bfh,014h,015h,015h,018h,0bfh,014h,015h,015h,018h,0bfh	; 42ec  ................
	defb 012h,03dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh	; 42fc  .=.-.-.-.-.-.-.-
	defb 0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,03dh	; 430c  .-.-.-.-.-.-.-.=
	defb 01fh,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,016h	; 431c  ................
	defb 0bfh,014h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h	; 432c  ................
	defb 012h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh	; 433c  .-.-.-.-.-.-.-.-
	defb 0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh	; 434c  .-.-.-.-.-.-.-.-
	defb 012h,0bfh,014h,016h,0bfh,011h,0bfh,011h,03fh,014h,016h,0bfh,014h,016h,0bfh,011h	; 435c  ........?.......
	defb 0bfh,011h,0bfh,014h,016h,0bfh,014h,016h,0bfh,011h,0bfh,011h,0bfh,014h,016h,0bfh	; 436c  ................
	defb 012h,03ch,02dh,0bfh,02dh,012h,02dh,012h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,012h	; 437c  .<-.-.-.-.-.-.-.
	defb 0bfh,012h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,012h,02dh,012h,02dh,0bfh,02dh,03ch	; 438c  ..-.-.-.-.-.-.-<
	defb 012h,02dh,014h,015h,015h,018h,0bfh,017h,015h,015h,016h,02dh,014h,015h,015h,018h	; 439c  .-.........-....
	defb 0bfh,017h,015h,015h,016h,0bfh,014h,015h,015h,018h,0bfh,017h,015h,015h,016h,0bfh	; 43ac  ................
	defb 012h,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh	; 43bc  ..-.-.-.-.-.-.-.
	defb 0bfh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,03fh,02dh,0bfh,02dh,0bfh	; 43cc  ..-.-.-.-.-?-.-.
	defb 01ch,015h,015h,015h,015h,015h,015h,015h,015h,015h,016h,02dh,024h,047h,048h,050h	; 43dc  ...........-$GHP
	defb 038h,051h,04ah,04bh,026h,02dh,014h,015h,015h,015h,015h,015h,015h,015h,015h,015h	; 43ec  8QJK&-..........
	defb 03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah,053h,03fh,0bfh,03fh,049h,045h,0bfh	; 43fc  :::::::::S?.?IE.
	defb 02dh,0bfh,043h,044h,0bfh,0bfh,0bfh,052h,03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah	; 440c  -.CD...R::::::::
	defb 015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h	; 441c  ................
	defb 015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h	; 442c  ................

; ----------------------------------------------------------------------
; DATOS mapa_de_la_fase_7: 19 filas de 32 losetas
;   0x443c..0x469c  (608 bytes)
DATA_mapa_de_la_fase_7:
	defb 019h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h	; 443c  ................
	defb 015h,015h,01ah,042h,058h,019h,015h,015h,015h,015h,015h,015h,015h,015h,01ah,042h	; 444c  ...BX..........B
	defb 012h,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,03fh,02dh,0bfh,02dh,0bfh,02dh,0bfh	; 445c  ..-.-.-.-?-.-.-.
	defb 02dh,0bfh,012h,042h,042h,012h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,012h,042h	; 446c  -..BB.-.-.-.-..B
	defb 012h,03fh,011h,02dh,011h,02dh,019h,015h,01ah,02dh,014h,015h,015h,01bh,015h,015h	; 447c  .?.-.-...-......
	defb 016h,02dh,012h,05ah,042h,012h,0bfh,019h,016h,02dh,014h,015h,01ah,02dh,012h,042h	; 448c  .-.ZB....-...-.B
	defb 012h,037h,012h,0bfh,013h,0bfh,012h,03fh,012h,0bfh,036h,036h,034h,013h,036h,036h	; 449c  .7.....?..664.66
	defb 036h,03fh,012h,042h,042h,012h,02dh,012h,02dh,0bfh,02dh,0bfh,012h,0bfh,012h,042h	; 44ac  6?.BB.-.-.-....B
	defb 012h,037h,012h,02dh,03fh,02dh,017h,015h,018h,02dh,014h,016h,034h,03eh,033h,014h	; 44bc  .7.-?-...-..4>3.
	defb 016h,02dh,012h,042h,058h,012h,0bfh,017h,015h,016h,0bfh,014h,018h,02dh,012h,042h	; 44cc  .-.BX........-.B
	defb 012h,037h,012h,0bfh,011h,0bfh,02dh,0bfh,02dh,0bfh,035h,035h,035h,011h,033h,035h	; 44dc  .7....-.-.555.35
	defb 035h,03fh,012h,042h,042h,012h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,012h,042h	; 44ec  5?.BB.-.-.-.-..B
	defb 012h,037h,012h,02dh,013h,02dh,011h,019h,016h,0bfh,014h,015h,015h,01ch,015h,015h	; 44fc  .7.-.-..........
	defb 016h,02dh,012h,042h,042h,012h,011h,02dh,011h,02dh,014h,01ah,0bfh,011h,012h,042h	; 450c  .-.BB..-.-.....B
	defb 012h,037h,012h,0bfh,02dh,0bfh,012h,012h,02dh,0bfh,052h,03ah,03ah,03ah,03ah,03ah	; 451c  .7..-...-.R:::::
	defb 053h,0bfh,012h,059h,042h,012h,012h,0bfh,012h,0bfh,02dh,012h,02dh,012h,012h,042h	; 452c  S..YB.....-.-..B
	defb 012h,037h,012h,02dh,011h,02dh,012h,012h,0bfh,019h,015h,015h,015h,015h,015h,015h	; 453c  .7.-.-..........
	defb 015h,015h,018h,042h,042h,012h,013h,02dh,017h,016h,0bfh,013h,0bfh,013h,012h,042h	; 454c  ...BB..-.......B
	defb 012h,0bfh,013h,0bfh,013h,0bfh,017h,018h,02dh,012h,042h,042h,042h,05ah,042h,042h	; 455c  ........-.BBBZBB
	defb 042h,059h,042h,042h,05ah,012h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,012h,042h	; 456c  BYBBZ.-.-.-.-..B
	defb 012h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,012h,058h,042h,019h,015h,015h,015h	; 457c  .-.-.-.-..XB....
	defb 015h,015h,015h,015h,015h,018h,0bfh,011h,0bfh,014h,015h,015h,01ah,02dh,012h,042h	; 458c  .............-.B
	defb 01ch,015h,015h,015h,015h,016h,02dh,011h,02dh,012h,042h,042h,012h,0bfh,02dh,0bfh	; 459c  ......-.-.BB..-.
	defb 02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,012h,02dh,034h,035h,035h,013h,0bfh,017h,015h	; 45ac  -.-.-.-.-455....
	defb 03fh,02dh,0bfh,02dh,0bfh,02dh,0bfh,012h,0bfh,012h,042h,059h,012h,02dh,014h,015h	; 45bc  ?-.-.-....BY.-..
	defb 015h,01bh,015h,015h,016h,02dh,014h,01ch,016h,034h,011h,033h,035h,02dh,03fh,02dh	; 45cc  .....-...4.35-?-
	defb 01bh,015h,015h,015h,015h,016h,02dh,013h,02dh,012h,05ah,042h,012h,0bfh,02dh,03fh	; 45dc  ......-.-.ZB..-?
	defb 02dh,013h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,034h,01dh,015h,016h,0bfh,019h,015h	; 45ec  -.-.-.-.-4......
	defb 012h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,012h,042h,058h,012h,02dh,014h,016h	; 45fc  .-.-.-.-..BX.-..
	defb 0bfh,02dh,0bfh,014h,016h,02dh,014h,01bh,016h,034h,013h,036h,036h,0bfh,012h,042h	; 460c  .-...-...4.66..B
	defb 01dh,050h,038h,051h,01ah,0bfh,019h,01ah,02dh,012h,042h,042h,012h,0bfh,02dh,0bfh	; 461c  .P8Q....-.BB..-.
	defb 02dh,011h,02dh,0bfh,02dh,0bfh,02dh,012h,02dh,036h,036h,033h,011h,0bfh,012h,042h	; 462c  -.-.-.-.-663...B
	defb 012h,0bfh,0bfh,0bfh,012h,02dh,017h,018h,03dh,012h,05ah,042h,012h,0bfh,014h,015h	; 463c  .....-..=.ZB....
	defb 015h,01ch,015h,015h,016h,0bfh,0bfh,013h,0bfh,014h,015h,015h,018h,02dh,012h,042h	; 464c  .............-.B
	defb 012h,0bfh,0bfh,0bfh,012h,0bfh,02dh,0bfh,02dh,012h,042h,05ah,012h,0bfh,052h,03ah	; 465c  ......-.-.BZ..R:
	defb 03ah,03ah,03ah,03ah,053h,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,03dh,012h,042h	; 466c  ::::S.-.-.-.-=.B
	defb 017h,015h,015h,015h,01ch,015h,015h,015h,015h,018h,042h,042h,017h,015h,015h,015h	; 467c  ..........BB....
	defb 015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,018h,042h	; 468c  ...............B

; ----------------------------------------------------------------------
; DATOS mapa_de_la_fase_10: 17 filas de 32 losetas
;   0x469c..0x48bc  (544 bytes)
DATA_mapa_de_la_fase_10:
	defb 025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h	; 469c  %%%%%%%%%%%%%%%%
	defb 02bh,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h	; 46ac  +%%%%%%%%%%%%%%%
	defb 020h,03ch,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh	; 46bc   <.-.-.-.-.-.-.-
	defb 022h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,03ch	; 46cc  "-.-.-.-.-.-.-.<
	defb 025h,026h,02dh,020h,02dh,021h,037h,029h,025h,026h,02dh,024h,026h,0bfh,02dh,0bfh	; 46dc  %&- -!7)%&-$&.-.
	defb 022h,0bfh,029h,025h,026h,0bfh,024h,026h,02dh,021h,037h,021h,02dh,020h,02dh,024h	; 46ec  ".)%&.$&-!7!- -$
	defb 020h,03dh,03fh,02dh,0bfh,022h,037h,022h,0bfh,02dh,0bfh,02dh,0bfh,02dh,021h,02dh	; 46fc   =?-."7".-.-.-!-
	defb 022h,02dh,023h,02dh,0bfh,02dh,0bfh,02dh,0bfh,022h,037h,022h,0bfh,0bfh,0bfh,03eh	; 470c  "-#-.-.-."7"...>
	defb 025h,026h,02dh,020h,02dh,022h,037h,022h,02dh,024h,026h,0bfh,024h,025h,028h,0bfh	; 471c  %&- -"7"-$&.$%(.
	defb 022h,0bfh,02dh,0bfh,024h,026h,02dh,024h,026h,022h,037h,022h,02dh,020h,02dh,024h	; 472c  ".-.$&-$&"7"- -$
	defb 020h,03eh,0bfh,02dh,0bfh,022h,037h,022h,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh	; 473c   >.-."7".-.-.-.-
	defb 022h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,022h,037h,022h,0bfh,0bfh,0bfh,03dh	; 474c  "-.-.-.-."7"...=
	defb 025h,026h,02dh,020h,02dh,022h,037h,022h,029h,025h,025h,025h,02ah,03fh,02dh,0bfh	; 475c  %&- -"7")%%%*?-.
	defb 023h,0bfh,02dh,0bfh,029h,025h,025h,025h,02ah,022h,037h,022h,02dh,020h,02dh,024h	; 476c  #.-.)%%%*"7"- -$
	defb 020h,03ch,0bfh,02dh,0bfh,022h,037h,022h,022h,021h,021h,021h,022h,02dh,0bfh,02dh	; 477c   <.-."7""!!!"-.-
	defb 0bfh,02dh,0bfh,02dh,022h,021h,021h,021h,022h,022h,037h,022h,0bfh,0bfh,0bfh,03ch	; 478c  .-.-"!!!""7"...<
	defb 025h,026h,02dh,020h,02dh,023h,037h,023h,023h,022h,022h,022h,022h,0bfh,029h,050h	; 479c  %&- -#7##"""".)P
	defb 038h,051h,02ah,0bfh,022h,022h,022h,022h,023h,023h,037h,023h,02dh,020h,02dh,024h	; 47ac  8Q*.""""##7#- -$
	defb 0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,023h,022h,022h,022h,02dh,022h,0bfh	; 47bc  .-.-.-.-.#"""-".
	defb 0bfh,0bfh,022h,02dh,022h,022h,022h,023h,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,03fh	; 47cc  .."-"""#.-.-.-.?
	defb 025h,026h,02dh,020h,02dh,021h,02dh,021h,02dh,0bfh,023h,022h,022h,0bfh,027h,025h	; 47dc  %&- -!-!-.#"".'%
	defb 02bh,025h,028h,0bfh,022h,022h,023h,0bfh,02dh,021h,02dh,021h,02dh,020h,02dh,024h	; 47ec  +%(.""#.-!-!- -$
	defb 020h,03dh,0bfh,02dh,0bfh,022h,0bfh,022h,021h,02dh,0bfh,023h,022h,02dh,0bfh,02dh	; 47fc   =.-."."!-.#"-.-
	defb 022h,02dh,0bfh,02dh,022h,023h,0bfh,02dh,021h,022h,0bfh,022h,0bfh,0bfh,0bfh,03eh	; 480c  "-.-"#.-!"."...>
	defb 025h,026h,02dh,020h,02dh,023h,02dh,022h,022h,021h,02dh,0bfh,023h,0bfh,021h,0bfh	; 481c  %&- -#-""!-.#.!.
	defb 022h,0bfh,021h,0bfh,023h,0bfh,02dh,021h,022h,022h,02dh,023h,02dh,020h,02dh,024h	; 482c  ".!.#.-!""-#- -$
	defb 020h,03eh,0bfh,02dh,0bfh,02dh,0bfh,022h,023h,023h,020h,02dh,0bfh,02dh,022h,02dh	; 483c   >.-.-."## -.-"-
	defb 022h,02dh,022h,02dh,0bfh,02dh,020h,023h,023h,022h,0bfh,02dh,0bfh,0bfh,0bfh,03dh	; 484c  "-"-.- ##".-...=
	defb 025h,026h,02dh,020h,02dh,021h,02dh,027h,025h,047h,048h,025h,026h,0bfh,023h,0bfh	; 485c  %&- -!-'%GH%&.#.
	defb 022h,0bfh,023h,0bfh,024h,025h,04ah,04bh,025h,028h,02dh,021h,02dh,020h,02dh,024h	; 486c  ".#.$%JK%(-!- -$
	defb 020h,03ch,0bfh,02dh,0bfh,022h,0bfh,02dh,0bfh,049h,045h,03fh,0bfh,02dh,0bfh,02dh	; 487c   <.-.".-.IE?.-.-
	defb 022h,02dh,0bfh,02dh,0bfh,03fh,043h,044h,0bfh,02dh,0bfh,022h,0bfh,02dh,0bfh,03ch	; 488c  "-.-.?CD.-.".-.<
	defb 025h,025h,025h,025h,025h,02ch,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h	; 489c  %%%%%,%%%%%%%%%%
	defb 02ch,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,02ch,025h,025h,025h,025h	; 48ac  ,%%%%%%%%%%,%%%%

; ----------------------------------------------------------------------
; DATOS mapa_de_la_fase_15: 18 filas de 32 losetas
;   0x48bc..0x4afc  (576 bytes)
DATA_mapa_de_la_fase_15:
	defb 042h,042h,042h,009h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 48bc  BBB.............
	defb 005h,005h,005h,005h,005h,005h,005h,00bh,005h,005h,005h,005h,00bh,00ah,042h,042h	; 48cc  ..............BB
	defb 042h,042h,042h,002h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,036h,036h,036h	; 48dc  BBB.-.-.-.-.-666
	defb 036h,036h,036h,034h,02dh,0bfh,02dh,007h,00bh,005h,00bh,005h,00eh,002h,042h,042h	; 48ec  6664-.-.......BB
	defb 042h,042h,042h,002h,0bfh,009h,005h,00bh,006h,02dh,0bfh,036h,036h,033h,009h,005h	; 48fc  BBB......-.663..
	defb 00bh,005h,00ah,036h,036h,034h,0bfh,02dh,002h,02dh,002h,02dh,003h,002h,042h,042h	; 490c  ...664.-.-.-..BB
	defb 042h,042h,042h,002h,02dh,002h,03ch,002h,02dh,0bfh,036h,033h,009h,00bh,008h,0bfh	; 491c  BBB.-.<.-.63....
	defb 003h,0bfh,007h,005h,00ah,036h,034h,0bfh,002h,0bfh,003h,0bfh,02dh,002h,042h,042h	; 492c  .....64.....-.BB
	defb 042h,042h,042h,002h,0bfh,002h,0bfh,003h,0bfh,036h,033h,009h,008h,002h,0bfh,02dh	; 493c  BBB......63....-
	defb 0bfh,02dh,0bfh,02dh,00dh,006h,034h,02dh,003h,02dh,0bfh,02dh,009h,00eh,042h,042h	; 494c  .-.-..4-.-.-..BB
	defb 042h,042h,042h,002h,02dh,003h,02dh,0bfh,02dh,033h,009h,008h,02dh,003h,02dh,009h	; 495c  BBB.-.-.-3..-.-.
	defb 006h,0bfh,02dh,009h,008h,034h,035h,0bfh,02dh,0bfh,02dh,004h,00eh,002h,042h,042h	; 496c  ..-..45.-.-...BB
	defb 042h,042h,042h,002h,0bfh,02dh,03fh,02dh,036h,033h,002h,02dh,0bfh,02dh,0bfh,003h	; 497c  BBB..-?-63.-.-..
	defb 000h,02dh,009h,008h,034h,035h,0bfh,02dh,000h,02dh,0bfh,02dh,007h,00eh,042h,042h	; 498c  .-..45.-.-.-..BB
	defb 042h,042h,042h,007h,00ah,0bfh,001h,0bfh,033h,009h,008h,0bfh,009h,006h,02dh,0bfh	; 499c  BBB.....3.....-.
	defb 02dh,009h,008h,034h,035h,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,002h,042h,042h	; 49ac  -..45.-.-.-.-.BB
	defb 005h,005h,005h,005h,008h,02dh,002h,02dh,0bfh,002h,0bfh,02dh,002h,02dh,0bfh,02dh	; 49bc  .....-.-...-.-.-
	defb 004h,008h,034h,035h,0bfh,02dh,009h,050h,038h,051h,00ah,02dh,084h,08ch,085h,085h	; 49cc  ..45.-.P8Q.-....
	defb 02dh,03fh,02dh,03fh,02dh,0bfh,002h,0bfh,02dh,002h,02dh,0bfh,002h,0bfh,02dh,0bfh	; 49dc  -?-?-...-.-...-.
	defb 02dh,0bfh,034h,0bfh,02dh,0bfh,002h,0bfh,0bfh,0bfh,002h,0bfh,02dh,0bfh,02dh,0bfh	; 49ec  -.4.-.......-.-.
	defb 005h,005h,005h,005h,00ah,02dh,002h,02dh,033h,007h,00ah,02dh,007h,006h,0bfh,02dh	; 49fc  .....-.-3..-...-
	defb 004h,00ah,036h,034h,0bfh,02dh,007h,005h,005h,005h,088h,02dh,004h,00bh,005h,085h	; 4a0c  ..64.-.....-....
	defb 042h,042h,042h,009h,008h,0bfh,003h,0bfh,033h,035h,002h,0bfh,02dh,0bfh,02dh,0bfh	; 4a1c  BBB.....35..-.-.
	defb 02dh,007h,00ah,036h,034h,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,002h,042h,042h	; 4a2c  -..64.-.-.-.-.BB
	defb 042h,042h,042h,002h,0bfh,02dh,0bfh,02dh,0bfh,033h,007h,00ah,0bfh,02dh,004h,006h	; 4a3c  BBB..-.-.3...-..
	defb 0bfh,02dh,007h,00ah,036h,036h,034h,02dh,081h,02dh,081h,02dh,004h,00eh,042h,042h	; 4a4c  .-..664-.-.-..BB
	defb 042h,042h,042h,002h,02dh,001h,02dh,001h,02dh,033h,035h,007h,00ah,0bfh,02dh,0bfh	; 4a5c  BBB.-.-.-35...-.
	defb 000h,03fh,02dh,007h,00bh,006h,034h,0bfh,082h,0bfh,082h,0bfh,02dh,002h,042h,042h	; 4a6c  .?-...4.....-.BB
	defb 042h,042h,042h,002h,0bfh,002h,004h,008h,0bfh,02dh,033h,035h,007h,005h,00ah,02dh	; 4a7c  BBB......-35...-
	defb 0bfh,02dh,009h,005h,008h,034h,035h,02dh,082h,02dh,00dh,08ah,0bfh,002h,042h,042h	; 4a8c  .-...45-.-....BB
	defb 042h,042h,042h,002h,02dh,007h,005h,005h,006h,0bfh,02dh,033h,035h,035h,007h,005h	; 4a9c  BBB.-.....-355..
	defb 005h,005h,008h,034h,035h,035h,02dh,0bfh,082h,02dh,082h,082h,02dh,002h,042h,042h	; 4aac  ...455-..-..-.BB
	defb 042h,042h,042h,002h,03eh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,033h,035h,035h	; 4abc  BBB.>-.-.-.-.355
	defb 035h,035h,035h,035h,0bfh,02dh,0bfh,084h,08ch,085h,088h,082h,02dh,002h,042h,042h	; 4acc  5555.-......-.BB
	defb 042h,042h,042h,007h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 4adc  BBB.............
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,00ch,005h,008h,042h,042h	; 4aec  ..............BB

; ----------------------------------------------------------------------
; DATOS borde_1: Tres filas de 32 losetas, para arriba y para abajo
;   0x4afc..0x4b5c  (96 bytes)
DATA_borde_1:
	defb 042h,058h,059h,042h,042h,042h,058h,042h,042h,058h,042h,059h,042h,042h,058h,059h	; 4afc  BXYBBBXBBXBYBBXY
	defb 042h,042h,042h,059h,042h,042h,058h,058h,042h,042h,042h,05ah,042h,058h,042h,059h	; 4b0c  BBBYBBXXBBBZBXBY
	defb 058h,042h,042h,042h,05ah,042h,042h,042h,058h,042h,042h,042h,042h,042h,042h,042h	; 4b1c  XBBBZBBBXBBBBBBB
	defb 042h,05ah,042h,042h,042h,042h,042h,042h,059h,042h,058h,042h,042h,042h,058h,042h	; 4b2c  BZBBBBBBYBXBBBXB
	defb 042h,059h,042h,042h,058h,042h,042h,042h,042h,059h,042h,05ah,042h,058h,042h,042h	; 4b3c  BYBBXBBBBYBZBXBB
	defb 042h,042h,058h,042h,042h,042h,059h,042h,042h,05ah,042h,042h,058h,059h,042h,042h	; 4b4c  BBXBBBYBBZBBXYBB

; ----------------------------------------------------------------------
; DATOS borde_2: Tres filas de 32 losetas, para arriba y para abajo
;   0x4b5c..0x4bbc  (96 bytes)
DATA_borde_2:
	defb 020h,054h,055h,020h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,020h,054h	; 4b5c   TU FFFFFFFFFF T
	defb 055h,020h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,020h,054h,055h,020h	; 4b6c  U FFFFFFFFFF TU 
	defb 020h,056h,057h,020h,046h,046h,046h,046h,046h,046h,046h,046h,046h,024h,026h,056h	; 4b7c   VW FFFFFFFFF$&V
	defb 057h,024h,026h,046h,046h,046h,046h,046h,046h,046h,046h,046h,020h,056h,057h,020h	; 4b8c  W$&FFFFFFFFF VW 
	defb 020h,020h,020h,020h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,020h,020h	; 4b9c      FFFFFFFFFF  
	defb 020h,020h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,020h,020h,020h,020h	; 4bac    FFFFFFFFFF    

; ----------------------------------------------------------------------
; DATOS mapa_de_la_fase_11: 21 filas de 32 losetas
;   0x4bbc..0x4e5c  (672 bytes)
DATA_mapa_de_la_fase_11:
	defb 00bh,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 4bbc  ................
	defb 005h,00bh,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 4bcc  ................
	defb 002h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh	; 4bdc  ..@.@.@.@.@.@.@.
	defb 040h,003h,03ch,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh	; 4bec  @.<.@.@.@.@.@.@.
	defb 002h,040h,009h,005h,005h,00ah,02eh,009h,005h,005h,00ah,040h,009h,005h,005h,00ah	; 4bfc  .@.........@....
	defb 02eh,040h,001h,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h	; 4c0c  .@.@.@.@.@.@.@.@
	defb 002h,02eh,002h,040h,040h,002h,040h,002h,040h,02eh,003h,02eh,002h,0bfh,0bfh,002h	; 4c1c  ...@@.@.@.......
	defb 040h,02eh,002h,02eh,040h,02eh,009h,006h,050h,038h,051h,004h,00ah,02eh,040h,02eh	; 4c2c  @...@...P8Q...@.
	defb 002h,040h,00dh,005h,00bh,008h,02eh,002h,02eh,040h,02eh,040h,00dh,005h,00bh,008h	; 4c3c  .@.......@.@....
	defb 02eh,040h,002h,040h,02eh,040h,002h,0bfh,0bfh,0bfh,0bfh,0bfh,002h,040h,02eh,040h	; 4c4c  .@.@.@.......@.@
	defb 002h,02eh,002h,02eh,003h,040h,040h,002h,040h,004h,00ah,02eh,002h,02eh,003h,02eh	; 4c5c  .....@@.@.......
	defb 040h,02eh,002h,02eh,040h,02eh,007h,005h,005h,005h,005h,005h,008h,02eh,040h,02eh	; 4c6c  @...@.........@.
	defb 002h,040h,003h,040h,02eh,000h,02eh,007h,005h,005h,008h,040h,003h,040h,02eh,000h	; 4c7c  .@.@.......@.@..
	defb 02eh,040h,003h,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h	; 4c8c  .@.@.@.@.@.@.@.@
	defb 002h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh	; 4c9c  ..@.@.@.@.@.@.@.
	defb 040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh	; 4cac  @.@.@.@.@.@.@.@.
	defb 002h,040h,009h,005h,005h,00ah,02eh,040h,02eh,036h,034h,040h,02eh,040h,036h,034h	; 4cbc  .@.....@.64@.@64
	defb 02eh,034h,035h,035h,035h,035h,035h,040h,02eh,040h,035h,035h,035h,035h,035h,040h	; 4ccc  .455555@.@55555@
	defb 002h,02eh,002h,040h,040h,002h,040h,001h,040h,033h,036h,034h,040h,036h,033h,034h	; 4cdc  ...@@.@.@364@634
	defb 040h,036h,040h,040h,040h,040h,033h,035h,040h,034h,040h,040h,040h,040h,033h,035h	; 4cec  @6@@@@35@4@@@@35
	defb 002h,040h,00dh,005h,005h,008h,02eh,002h,02eh,033h,02eh,036h,036h,033h,02eh,034h	; 4cfc  .@.......3.663.4
	defb 02eh,036h,036h,036h,036h,036h,034h,033h,02eh,034h,040h,040h,040h,040h,036h,033h	; 4d0c  .6666643.4@@@@63
	defb 002h,02eh,002h,02eh,040h,02eh,040h,002h,040h,033h,040h,02eh,040h,02eh,040h,034h	; 4d1c  ....@.@.@3@.@.@4
	defb 040h,033h,040h,02eh,040h,02eh,034h,033h,040h,034h,040h,040h,040h,040h,033h,035h	; 4d2c  @3@.@.43@4@@@@35
	defb 002h,040h,003h,040h,02eh,040h,02eh,002h,03ch,033h,02eh,040h,02eh,040h,02eh,036h	; 4d3c  .@.@.@..<3.@.@.6
	defb 02eh,033h,02eh,040h,02eh,040h,036h,033h,02eh,036h,036h,036h,036h,036h,036h,033h	; 4d4c  .3.@.@63.6666663
	defb 002h,02eh,040h,02eh,040h,02eh,040h,002h,040h,02eh,040h,02eh,040h,02eh,040h,02eh	; 4d5c  ..@.@.@.@.@.@.@.
	defb 040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh	; 4d6c  @.@.@.@.@.@.@.@.
	defb 002h,040h,02eh,004h,006h,040h,02eh,002h,02eh,036h,034h,040h,02eh,040h,036h,034h	; 4d7c  .@...@...64@.@64
	defb 02eh,040h,02eh,034h,035h,040h,02eh,040h,02eh,034h,035h,040h,02eh,040h,035h,035h	; 4d8c  .@.45@.@.45@.@55
	defb 002h,02eh,001h,040h,040h,001h,040h,002h,040h,033h,036h,034h,040h,036h,033h,034h	; 4d9c  ...@@.@.@364@634
	defb 040h,02eh,040h,034h,033h,02eh,040h,02eh,040h,036h,036h,036h,034h,036h,036h,033h	; 4dac  @.@43.@.@6664663
	defb 002h,040h,00dh,005h,005h,00eh,02eh,002h,02eh,033h,02eh,036h,036h,033h,02eh,034h	; 4dbc  .@.......3.663.4
	defb 02eh,040h,02eh,034h,033h,040h,02eh,040h,02eh,040h,02eh,036h,036h,033h,02eh,040h	; 4dcc  .@.43@.@.@.663.@
	defb 002h,02eh,002h,02eh,040h,002h,040h,002h,040h,033h,040h,02eh,040h,02eh,040h,034h	; 4ddc  ....@.@.@3@.@.@4
	defb 040h,02eh,040h,036h,033h,02eh,040h,02eh,040h,034h,036h,033h,036h,036h,034h,033h	; 4dec  @.@63.@.@4636643
	defb 002h,040h,003h,040h,02eh,003h,02eh,002h,03ch,033h,02eh,040h,02eh,040h,02eh,036h	; 4dfc  .@.@....<3.@.@.6
	defb 02eh,040h,02eh,036h,033h,040h,02eh,040h,02eh,036h,033h,040h,02eh,040h,036h,033h	; 4e0c  .@.63@.@.63@.@63
	defb 002h,02eh,040h,02eh,040h,02eh,040h,002h,040h,02eh,040h,02eh,040h,02eh,040h,02eh	; 4e1c  ..@.@.@.@.@.@.@.
	defb 040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh,040h,02eh	; 4e2c  @.@.@.@.@.@.@.@.
	defb 00ch,005h,005h,005h,005h,005h,005h,00ch,005h,005h,005h,005h,005h,005h,005h,005h	; 4e3c  ................
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 4e4c  ................

; ----------------------------------------------------------------------
; DATOS mapa_de_la_fase_12: 19 filas de 32 losetas
;   0x4e5c..0x50bc  (608 bytes)
DATA_mapa_de_la_fase_12:
	defb 029h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h	; 4e5c  )%%%%%%%%%%%%%%%
	defb 025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,02ah	; 4e6c  %%%%%%%%%%%%%%%*
	defb 022h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh	; 4e7c  "/./././././././
	defb 0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,022h	; 4e8c  ./././././././."
	defb 022h,0c1h,02fh,0c1h,02fh,0c1h,02fh,041h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h	; 4e9c  "./././A/./././.
	defb 02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,022h	; 4eac  /./././././././"
	defb 022h,02fh,0c1h,02fh,021h,037h,021h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh	; 4ebc  "/./!7!/././././
	defb 0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,021h,037h,021h,041h,02fh,041h,022h	; 4ecc  ././././.!7!A/A"
	defb 022h,041h,02fh,041h,022h,037h,022h,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h	; 4edc  "A/A"7"././././.
	defb 02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,022h,037h,022h,02fh,041h,02fh,022h	; 4eec  /././././"7"/A/"
	defb 022h,02fh,041h,02fh,022h,037h,022h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh	; 4efc  "/A/"7"/././././
	defb 0c1h,0c1h,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,022h,037h,022h,041h,02fh,041h,022h	; 4f0c  .../././."7"A/A"
	defb 022h,041h,02fh,041h,022h,037h,022h,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,024h	; 4f1c  "A/A"7"././././$
	defb 02ah,038h,029h,026h,02fh,0c1h,02fh,0c1h,02fh,022h,037h,022h,02fh,041h,02fh,022h	; 4f2c  *8)&/././"7"/A/"
	defb 022h,02fh,041h,02fh,022h,037h,022h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh	; 4f3c  "/A/"7"/././././
	defb 023h,03fh,023h,02fh,0c1h,02fh,0c1h,02fh,0c1h,022h,037h,022h,041h,02fh,041h,022h	; 4f4c  #?#/././."7"A/A"
	defb 022h,041h,02fh,041h,022h,037h,022h,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,023h	; 4f5c  "A/A"7"././././#
	defb 03fh,03fh,03fh,023h,02fh,0c1h,02fh,0c1h,02fh,022h,037h,022h,02fh,041h,02fh,022h	; 4f6c  ???#/././"7"/A/"
	defb 022h,02fh,041h,02fh,022h,037h,022h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,021h,03fh	; 4f7c  "/A/"7"/./././!?
	defb 03fh,03fh,03fh,03fh,021h,02fh,0c1h,02fh,0c1h,022h,037h,022h,041h,02fh,041h,022h	; 4f8c  ????!/./."7"A/A"
	defb 022h,041h,02fh,041h,022h,037h,022h,041h,02fh,0c1h,02fh,0c1h,02fh,0c1h,023h,03fh	; 4f9c  "A/A"7"A/././.#?
	defb 03fh,03fh,03fh,03fh,023h,0c1h,02fh,0c1h,02fh,022h,037h,022h,02fh,041h,02fh,022h	; 4fac  ????#././"7"/A/"
	defb 022h,02fh,041h,02fh,022h,037h,022h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,020h	; 4fbc  "/A/"7"/./././. 
	defb 03fh,03fh,03fh,020h,0c1h,02fh,0c1h,02fh,0c1h,022h,037h,022h,041h,02fh,041h,022h	; 4fcc  ??? ././."7"A/A"
	defb 022h,041h,02fh,041h,022h,037h,022h,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h	; 4fdc  "A/A"7"././././.
	defb 024h,025h,026h,0c1h,02fh,0c1h,02fh,0c1h,02fh,022h,037h,022h,02fh,041h,02fh,022h	; 4fec  $%&./././"7"/A/"
	defb 022h,02fh,041h,02fh,022h,037h,022h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh	; 4ffc  "/A/"7"/././././
	defb 0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,022h,037h,022h,041h,02fh,041h,022h	; 500c  ././././."7"A/A"
	defb 022h,041h,02fh,041h,023h,037h,023h,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h	; 501c  "A/A#7#././././.
	defb 02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,023h,037h,023h,02fh,0c1h,02fh,022h	; 502c  /././././#7#/./"
	defb 023h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh	; 503c  #/./././././././
	defb 0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,023h	; 504c  ./././././././.#
	defb 025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,026h,0c1h	; 505c  %%%%%%%%%%%%%%&.
	defb 02fh,03eh,02fh,0c1h,024h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h	; 506c  />/.$%%%%%%%%%%%
	defb 03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah,053h,0c1h,02fh	; 507c  :::::::::::::S./
	defb 0c1h,02fh,0c1h,02fh,0c1h,052h,03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah	; 508c  ././.R::::::::::
	defb 025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h	; 509c  %%%%%%%%%%%%%%%%
	defb 025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h	; 50ac  %%%%%%%%%%%%%%%%

; ----------------------------------------------------------------------
; DATOS borde_3: Tres filas de 32 losetas, para arriba y para abajo
;   0x50bc..0x511c  (96 bytes)
DATA_borde_3:
	defb 042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h	; 50bc  BBBBBBBBBBBBBBBB
	defb 042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h	; 50cc  BBBBBBBBBBBBBBBB
	defb 042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h	; 50dc  BBBBBBBBBBBBBBBB
	defb 042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h	; 50ec  BBBBBBBBBBBBBBBB
	defb 042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h	; 50fc  BBBBBBBBBBBBBBBB
	defb 042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h	; 510c  BBBBBBBBBBBBBBBB

; ----------------------------------------------------------------------
; DATOS fichas_de_los_fantasmas: Ocho, de siete bytes
;   0x511c..0x5154  (56 bytes)
DATA_fichas_de_los_fantasmas:
	defb 020h,010h,000h,001h,000h,000h,001h,010h,010h,000h,001h,000h,000h,002h,010h,010h	; 511c   ...............
	defb 000h,001h,000h,000h,003h,010h,010h,000h,001h,000h,000h,001h,010h,010h,000h,001h	; 512c  ................
	defb 000h,000h,002h,010h,010h,000h,001h,000h,000h,001h,010h,010h,000h,001h,000h,000h	; 513c  ................
	defb 000h,010h,010h,000h,001h,000h,000h,001h	; 514c  ........

; ----------------------------------------------------------------------
; DATOS dibujos_del_fantasma: Cuatro pasos por rumbo, y los mismos asustado;
;   el bit 7, girado
;   0x5154..0x517e  (42 bytes)
DATA_dibujos_del_fantasma:
	defb 056h,051h,01bh,01bh,01ch,01ch,01bh,01bh,01ch,01ch,09bh,09bh,09ch,09ch,01dh,01dh	; 5154  VQ..............
	defb 01eh,01eh,01fh,01fh,020h,020h,021h,021h,022h,022h,021h,021h,022h,022h,0a1h,0a1h	; 5164  ....  !!""!!""..
	defb 0a2h,0a2h,023h,023h,024h,024h,01fh,01fh,020h,020h	; 5174  ..##$$..  

; ----------------------------------------------------------------------
; DATOS que_salida_toma: Por cada juego de salidas libres, ocho rumbos a
;   elegir
;   0x517e..0x51fe  (128 bytes)
DATA_que_salida_toma:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 517e  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,001h,001h,002h,002h,001h,001h,001h,001h	; 518e  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,001h,001h,004h,004h,004h,004h,001h,001h	; 519e  ................
	defb 004h,004h,002h,002h,004h,004h,002h,002h,001h,004h,002h,004h,001h,002h,001h,002h	; 51ae  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,001h,001h,008h,008h,001h,001h,008h,008h	; 51be  ................
	defb 008h,008h,002h,002h,002h,002h,008h,008h,001h,008h,002h,008h,001h,002h,008h,008h	; 51ce  ................
	defb 008h,004h,008h,004h,004h,004h,008h,008h,001h,001h,008h,004h,004h,001h,008h,001h	; 51de  ................
	defb 008h,004h,002h,002h,004h,002h,008h,002h,001h,001h,002h,002h,004h,004h,008h,008h	; 51ee  ................

; ======================================================================
; CODIGO 0x51fe..0x5487  (649 bytes)
; ======================================================================


mueve_los_fantasmas:		; Todos los de la fase
	ld hl,(02c02h)		;51fe   ; el sitio de la ventana
	ld a,010h		;5201
	add a,h			;5203   ; A + el sitio de la ventana, byte alto
	and 07fh		;5204   ; A: solo los bits de 0x7F
	ld h,a			;5206
	ld a,018h		;5207
	add a,l			;5209
	and 07fh		;520a   ; A: solo los bits de 0x7F
	ld l,a			;520c
	ld (02c1fh),hl		;520d   ; guarda a donde van los bichos
	ld a,(02bfbh)		;5210   ; cuantos fantasmas hay
	and a			;5213   ; es cero? (cuantos fantasmas hay)
	jp z,mueve_los_fantasmas_5		;5214   ; si: adelante, a 0x5277: su columna en el laberinto
	ld b,a			;5217
	ld ix,0511ch		;5218   ; ocho, de siete bytes
mueve_los_fantasmas_1:
	push bc			;521c   ; guarda BC mientras llama a mueve_un_bicho y mira_si_se_tocan
	call mueve_un_bicho		;521d   ; persigue o huye en los cruces, y anda
	jr c,mueve_los_fantasmas_4		;5220   ; si: adelante, a 0x526D
	push de			;5222   ; guarda DE: hace falta para otra cosa (que bicho es)
	ld a,(ix+002h)		;5223   ; que bicho es: 0 fantasma, 1 repone, 2 entierra
	and 00fh		;5226   ; que bicho es: 0 fantasma, 1 repone, 2 entierra: solo los bits de 0x0F
	add a,a			;5228   ; dos bytes por clase de dibujo
	ld hl,05154h		;5229   ; cuatro pasos por rumbo, y los mismos asustado
	add a,l			;522c   ; lo que hay que saltar en la tabla
	ld l,a			;522d   ; y la parte baja de la direccion
	ld e,(hl)			;522e   ; E, byte bajo: si los bichos huyen
	inc hl			;522f   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;5230   ; D, byte alto: si los bichos huyen
	ld a,(02c0dh)		;5231   ; si los bichos huyen
	and a			;5234   ; es cero? (si los bichos huyen)
	jr z,mueve_los_fantasmas_3		;5235   ; si: adelante, a 0x5248: su paso
	ld a,(02c0eh)		;5237   ; lo que queda de poder
	cp 032h		;523a   ; lo que queda de poder: 0x32?
	jr nc,mueve_los_fantasmas_2		;523c   ; no: adelante, a 0x5242: su paso
	bit 0,a		;523e   ; bit 0 de lo que queda de poder?
	jr z,mueve_los_fantasmas_3		;5240   ; no: adelante, a 0x5248: su paso
mueve_los_fantasmas_2:
	ex de,hl			;5242   ; HL pasa a DE, y al reves
	ld de,00014h		;5243   ; 20: para sumarlo
	add hl,de			;5246   ; HL + 20: para sumarlo
	ex de,hl			;5247   ; HL pasa a DE, y al reves
mueve_los_fantasmas_3:
	ld a,(ix+006h)		;5248   ; su paso
	inc a			;524b   ; su paso + 1
	and 003h		;524c   ; su paso: solo los bits de 3
	ld (ix+006h),a		;524e   ; guarda su paso
	ld l,a			;5251   ; su paso, a L
	ld a,c			;5252
	add a,a			;5253   ; el rumbo, por dos
	add a,a			;5254   ; por cuatro: hay cuatro pasos por rumbo
	add a,l			;5255   ; A + su paso
	ld l,a			;5256
	ld h,000h		;5257
	add hl,de			;5259   ; HL + 20: para sumarlo
	ld a,(hl)			;525a   ; lee el byte que toca
	ld d,a			;525b   ; 20: para sumarlo, a D
	and 07fh		;525c   ; 20: para sumarlo: solo los bits de 0x7F
	ld b,a			;525e   ; 20: para sumarlo, a B
	ld a,d			;525f   ; 20: para sumarlo, a A
	and 080h		;5260   ; 20: para sumarlo: solo los bits de 0x80
	pop de			;5262   ; DE otra vez: 24 por 24 puntos
	push ix		;5263   ; guarda IX: hace falta para otra cosa (24 por 24 puntos)
	call 08440h		;5265   ; 24 por 24 puntos, con mascara, en cualquier punto
	pop ix		;5268   ; IX otra vez: mad Mix y este bicho
	call mira_si_se_tocan		;526a   ; mad Mix y este bicho
mueve_los_fantasmas_4:
	ld bc,00007h		;526d   ; 7: para sumarlo
	add ix,bc		;5270   ; IX, 7 mas: a lo que sigue
	pop bc			;5272   ; BC otra vez, como en 0x521C
	dec b			;5273
	jp nz,mueve_los_fantasmas_1		;5274   ; no: atras, a 0x521C: persigue o huye en los cruces, y anda
mueve_los_fantasmas_5:
	ret			;5277   ; fin de mueve_los_fantasmas
mueve_un_bicho:		; Persigue o huye en los cruces, y anda
	ld d,000h		;5278
	ld c,(ix+000h)		;527a   ; su columna en el laberinto
	ld b,(ix+001h)		;527d   ; su fila en el laberinto
	ld hl,(02c1fh)		;5280   ; a donde van los bichos
	ld a,(02c0dh)		;5283   ; si los bichos huyen
	and a			;5286   ; es cero? (si los bichos huyen)
	jr z,mueve_un_bicho_1		;5287   ; si: adelante, a 0x5293: que bicho es
	ld a,h			;5289   ; a donde van los bichos, byte alto, a A
	neg		;528a   ; a donde van los bichos, byte alto, con el signo cambiado
	ld h,a			;528c   ; a donde van los bichos, byte alto, a H
	ld a,l			;528d
	neg		;528e   ; A, con el signo cambiado
	ld l,a			;5290
	jr mueve_un_bicho_2		;5291   ; adelante, a 0x529F
mueve_un_bicho_1:
	ld a,(ix+002h)		;5293   ; que bicho es: 0 fantasma, 1 repone, 2 entierra
	and a			;5296   ; es cero? (que bicho es: 0 fantasma, 1 repone, 2 entierra)
	jr nz,elige_el_rumbo		;5297   ; no: de las cuatro salidas, las que esten libres
	ld a,(02c0fh)		;5299   ; los pasos de la muerte
	and a			;529c   ; es cero? (los pasos de la muerte)
	jr nz,elige_el_rumbo		;529d   ; no: de las cuatro salidas, las que esten libres
mueve_un_bicho_2:
	ld a,l			;529f   ; a donde van los bichos, byte bajo, a A
	and 0fch		;52a0   ; a donde van los bichos, byte bajo: solo los bits de 0xFC
	ld l,a			;52a2   ; a donde van los bichos, byte bajo, a L
	ld a,c			;52a3   ; su columna en el laberinto, a A
	and 0fch		;52a4   ; su columna en el laberinto: solo los bits de 0xFC
	cp l			;52a6   ; su columna en el laberinto, contra a donde van los bichos, byte bajo
	jr nz,mira_si_esta_en_la_fila		;52a7   ; no: para ir derecho hacia Mad Mix
	ld a,b			;52a9   ; su fila en el laberinto, a A
	cp h			;52aa   ; su fila en el laberinto, contra H
	ld d,008h		;52ab
	jr nc,elige_el_rumbo		;52ad   ; no: de las cuatro salidas, las que esten libres
	ld d,004h		;52af
	jr elige_el_rumbo		;52b1   ; de las cuatro salidas, las que esten libres
mira_si_esta_en_la_fila:		; Para ir derecho hacia Mad Mix
	ld a,h			;52b3
	and 0fch		;52b4   ; A: solo los bits de 0xFC
	ld h,a			;52b6
	ld a,b			;52b7   ; su fila en el laberinto, a A
	and 0fch		;52b8   ; su fila en el laberinto: solo los bits de 0xFC
	cp h			;52ba   ; su fila en el laberinto, contra H
	jr nz,elige_el_rumbo		;52bb   ; no: de las cuatro salidas, las que esten libres
	ld a,c			;52bd   ; su columna en el laberinto, a A
	cp l			;52be   ; su columna en el laberinto, contra a donde van los bichos, byte bajo
	ld d,002h		;52bf
	jr nc,elige_el_rumbo		;52c1   ; no: de las cuatro salidas, las que esten libres
	ld d,001h		;52c3
elige_el_rumbo:		; De las cuatro salidas, las que esten libres
	ld a,(ix+000h)		;52c5   ; su columna en el laberinto
	or (ix+001h)		;52c8   ; su fila en el laberinto
	and 003h		;52cb   ; su columna en el laberinto: solo los bits de 3
	ld a,(ix+003h)		;52cd   ; hacia donde va
	jr nz,da_el_paso		;52d0   ; no: mas despacio si hay poder
	ld b,d			;52d2
	ld d,000h		;52d3
	ld a,001h		;52d5
	call mira_esa_salida		;52d7   ; si por ahi no hay pared
	or d			;52da
	ld d,a			;52db
	ld a,002h		;52dc
	call mira_esa_salida		;52de   ; si por ahi no hay pared
	or d			;52e1
	ld d,a			;52e2
	ld a,004h		;52e3
	call mira_esa_salida		;52e5   ; si por ahi no hay pared
	or d			;52e8
	ld d,a			;52e9
	ld a,008h		;52ea
	call mira_esa_salida		;52ec   ; si por ahi no hay pared
	or d			;52ef
	ld d,a			;52f0
	and b			;52f1
	jr z,rumbo_al_azar		;52f2   ; si: entre las salidas que haya
	ld a,(02c0dh)		;52f4   ; si los bichos huyen
	and a			;52f7   ; es cero? (si los bichos huyen)
	ld a,b			;52f8
	jr nz,da_el_paso		;52f9   ; no: mas despacio si hay poder
	call numero_al_azar		;52fb   ; con el registro R y la memoria
	and 001h		;52fe   ; A: solo los bits de 1
	ld a,b			;5300
	jr z,da_el_paso		;5301   ; si: mas despacio si hay poder
rumbo_al_azar:		; Entre las salidas que haya
	ld a,d			;5303
	add a,a			;5304   ; las salidas libres, por dos
	add a,a			;5305   ; por cuatro
	add a,a			;5306   ; por ocho: ocho rumbos a elegir por cada juego de salidas
	ld d,a			;5307
	ld a,(ix+002h)		;5308   ; que bicho es: 0 fantasma, 1 repone, 2 entierra
	and a			;530b   ; es cero? (que bicho es: 0 fantasma, 1 repone, 2 entierra)
	ld a,(ix+003h)		;530c   ; hacia donde va
	jr z,rumbo_al_azar_1		;530f   ; si: adelante, a 0x531E: de los cuatro bits a uno de cinco rumbos
	ld a,(ix+004h)		;5311   ; su columna, la fraccion
	or (ix+005h)		;5314   ; su fila, la fraccion
	bit 7,a		;5317   ; bit 7 de su columna, la fraccion?
	ld a,(ix+003h)		;5319   ; hacia donde va
	jr nz,da_el_paso		;531c   ; no: mas despacio si hay poder
rumbo_al_azar_1:
	ld hl,02c38h		;531e   ; de los cuatro bits a uno de cinco rumbos
	add a,l			;5321   ; hacia donde va + de los cuatro bits a uno de cinco rumbos
	ld l,a			;5322   ; hacia donde va + de los cuatro bits a uno de, a L
	ld a,h			;5323
	adc a,000h		;5324   ; A + 0, con el acarreo
	ld h,a			;5326
	ld a,(hl)			;5327   ; lee el byte que toca
	sub 001h		;5328   ; A - 1
	jr nc,rumbo_al_azar_2		;532a   ; no: adelante, a 0x532D: el rumbo que mas le acerca, por dos
	xor a			;532c   ; A a cero, para con el registro R y la memoria
rumbo_al_azar_2:
	add a,a			;532d   ; el rumbo que mas le acerca, por dos
	ld e,a			;532e
	call numero_al_azar		;532f   ; con el registro R y la memoria
	and 001h		;5332   ; A: solo los bits de 1
	or e			;5334
	or d			;5335
	ld hl,0517eh		;5336   ; por cada juego de salidas libres, ocho rumbos a elegir
	add a,l			;5339   ; A + por cada juego de salidas libres
	ld l,a			;533a
	ld a,h			;533b
	adc a,000h		;533c   ; A + 0, con el acarreo
	ld h,a			;533e
	ld a,(hl)			;533f   ; lee el byte que toca: hacia donde va
da_el_paso:		; Mas despacio si hay poder
	ld (ix+003h),a		;5340   ; guarda hacia donde va
	ld c,a			;5343   ; hacia donde va, a C
	ld a,c			;5344   ; hacia donde va, a A
	and 00fh		;5345   ; hacia donde va: solo los bits de 0x0F
	ld hl,02c38h		;5347   ; de los cuatro bits a uno de cinco rumbos
	add a,l			;534a   ; hacia donde va + de los cuatro bits a uno de cinco rumbos
	ld l,a			;534b   ; hacia donde va + de los cuatro bits a uno de, a L
	ld c,(hl)			;534c
	ld a,(ix+002h)		;534d   ; que bicho es: 0 fantasma, 1 repone, 2 entierra
	and a			;5350   ; es cero? (que bicho es: 0 fantasma, 1 repone, 2 entierra)
	ld a,c			;5351
	ld h,(ix+000h)		;5352   ; su columna en el laberinto
	ld l,(ix+004h)		;5355   ; su columna, la fraccion
	ld de,00100h		;5358
	jr z,da_el_paso_1		;535b   ; si: adelante, a 0x5360: si los bichos huyen
	ld de,00080h		;535d
da_el_paso_1:
	ld a,(02c0dh)		;5360   ; si los bichos huyen
	and a			;5363   ; es cero? (si los bichos huyen)
	jr z,da_el_paso_2		;5364   ; si: adelante, a 0x5369: su fila, la fraccion, a cero
	ld de,00080h		;5366   ; 128: para sumarlo
da_el_paso_2:
	ld a,c			;5369
	cp 001h		;536a   ; 1?
	jr nz,da_el_paso_3		;536c   ; no: adelante, a 0x5373: su fila, la fraccion, a cero
	ld (ix+005h),000h		;536e   ; su fila, la fraccion, a cero
	add hl,de			;5372   ; HL + 128: para sumarlo
da_el_paso_3:
	cp 002h		;5373   ; 2?
	jr nz,da_el_paso_4		;5375   ; no: adelante, a 0x537D: su columna, la fraccion
	ld (ix+005h),000h		;5377   ; su fila, la fraccion, a cero
	sbc hl,de		;537b   ; 128: para sumarlo - 128: para sumarlo
da_el_paso_4:
	ld (ix+004h),l		;537d   ; guarda su columna, la fraccion
	ld (ix+000h),h		;5380   ; guarda su columna en el laberinto
	ld h,(ix+001h)		;5383   ; su fila en el laberinto
	ld l,(ix+005h)		;5386   ; su fila, la fraccion
	cp 003h		;5389   ; 3?
	jr nz,da_el_paso_5		;538b   ; no: adelante, a 0x5392: su columna, la fraccion, a cero
	ld (ix+004h),000h		;538d   ; su columna, la fraccion, a cero
	add hl,de			;5391   ; HL + 128: para sumarlo
da_el_paso_5:
	cp 004h		;5392   ; 4?
	jr nz,da_el_paso_6		;5394   ; no: adelante, a 0x539C: su fila, la fraccion
	ld (ix+004h),000h		;5396   ; su columna, la fraccion, a cero
	sbc hl,de		;539a   ; 128: para sumarlo - 128: para sumarlo
da_el_paso_6:
	ld (ix+005h),l		;539c   ; guarda su fila, la fraccion
	ld (ix+001h),h		;539f   ; guarda su fila en el laberinto
donde_se_ve_el_bicho:		; Su sitio en la pantalla, con acarreo si no se ve
	push bc			;53a2   ; guarda BC: hace falta para otra cosa (el sitio de la ventana)
	ld bc,00000h		;53a3
	ld de,(02c02h)		;53a6   ; el sitio de la ventana
	res 7,e		;53aa   ; quita el bit 7 del sitio de la ventana, byte bajo
	res 7,d		;53ac   ; quita el bit 7 del sitio de la ventana, byte alto
	ld a,e			;53ae   ; el sitio de la ventana, byte bajo, a A
	sub 008h		;53af   ; el sitio de la ventana, byte bajo - 8
	res 7,a		;53b1   ; quita el bit 7 del sitio de la ventana, byte bajo
	cp 040h		;53b3   ; el sitio de la ventana, byte bajo: 0x40?
	jr c,donde_se_ve_el_bicho_1		;53b5   ; si: adelante, a 0x53BA
	ld c,040h		;53b7
	sub c			;53b9   ; el sitio de la ventana, byte bajo - C
donde_se_ve_el_bicho_1:
	ld e,a			;53ba
	ld a,d			;53bb
	sub 008h		;53bc   ; A - 8
	res 7,a		;53be   ; quita el bit 7 de A
	cp 040h		;53c0   ; 0x40?
	jr c,donde_se_ve_el_bicho_2		;53c2   ; si: adelante, a 0x53C7: su fila en el laberinto
	ld b,040h		;53c4
	sub b			;53c6
donde_se_ve_el_bicho_2:
	ld d,a			;53c7
	ld a,(ix+001h)		;53c8   ; su fila en el laberinto
	res 7,a		;53cb   ; quita el bit 7 de su fila en el laberinto
	add a,b			;53cd   ; su fila en el laberinto + B
	res 7,a		;53ce   ; quita el bit 7 de A
	sub d			;53d0
	res 7,a		;53d1   ; quita el bit 7 de A
	jr c,donde_se_ve_el_bicho_3		;53d3   ; si: adelante, a 0x5411
	cp 02ch		;53d5   ; 0x2C?
	jr nc,donde_se_ve_el_bicho_3		;53d7   ; no: adelante, a 0x5411
	sub 008h		;53d9   ; A - 8
	res 7,a		;53db   ; quita el bit 7 de A
	ld h,a			;53dd
	ld a,(ix+000h)		;53de   ; su columna en el laberinto
	res 7,a		;53e1   ; quita el bit 7 de su columna en el laberinto
	add a,c			;53e3   ; su columna en el laberinto + C
	res 7,a		;53e4   ; quita el bit 7 de A
	sub e			;53e6
	res 7,a		;53e7   ; quita el bit 7 de A
	jr c,donde_se_ve_el_bicho_3		;53e9   ; si: adelante, a 0x5411
	cp 038h		;53eb   ; 0x38?
	jr nc,donde_se_ve_el_bicho_3		;53ed   ; no: adelante, a 0x5411
	sub 008h		;53ef   ; A - 8
	res 7,a		;53f1   ; quita el bit 7 de A
	ld l,a			;53f3
	add a,a			;53f4   ; dos columnas de cuatro puntos
	add a,00eh		;53f5   ; A + 0x0E
	ld e,a			;53f7
	ld a,h			;53f8
	add a,a			;53f9   ; la fila, por dos
	add a,a			;53fa   ; por cuatro lineas
	add a,0f8h		;53fb   ; A + 0xF8
	ld d,a			;53fd
	ld a,(ix+004h)		;53fe   ; su columna, la fraccion
	rlca			;5401   ; los bits altos, abajo: su columna, la fraccion
	ld a,e			;5402
	adc a,000h		;5403   ; A + 0, con el acarreo
	ld e,a			;5405
	ld a,(ix+005h)		;5406   ; su fila, la fraccion
	rlca			;5409   ; los bits altos, abajo: su fila, la fraccion
	ld a,d			;540a
	adc a,000h		;540b   ; A + 0, con el acarreo
	ld d,a			;540d
	pop bc			;540e   ; BC otra vez, como en 0x53A2
	and a			;540f   ; sale sin acarreo, y con Z si A es cero
	ret			;5410   ; sale con Z si A es cero, y sin acarreo de donde_se_ve_el_bicho
donde_se_ve_el_bicho_3:
	pop bc			;5411   ; saca BC, que se guardo antes de llegar aqui
	scf			;5412   ; acarreo: donde_se_ve_el_bicho dice que no
	ret			;5413   ; sale con acarreo de donde_se_ve_el_bicho
mira_esa_salida:		; Si por ahi no hay pared
	push bc			;5414   ; guarda BC mientras llama a loseta_de_ese_sitio
	push de			;5415   ; guarda DE mientras llama a loseta_de_ese_sitio
	ld c,(ix+000h)		;5416   ; su columna en el laberinto
	ld b,(ix+001h)		;5419   ; su fila en el laberinto
	rra			;541c   ; A: a la derecha: el bit 0 sale al acarreo
	jr nc,mira_esa_salida_1		;541d   ; no: adelante, a 0x5427
	inc c			;541f   ; su columna en el laberinto + 1
	inc c			;5420   ; su columna en el laberinto + 1
	inc c			;5421   ; su columna en el laberinto + 1
	inc c			;5422   ; su columna en el laberinto + 1
	ld a,001h		;5423
	jr mira_esa_salida_4		;5425   ; adelante, a 0x5440: HL, la del mapa
mira_esa_salida_1:
	rra			;5427   ; A: a la derecha: el bit 0 sale al acarreo
	jr nc,mira_esa_salida_2		;5428   ; no: adelante, a 0x542F
	dec c			;542a   ; su columna en el laberinto - 1
	ld a,002h		;542b
	jr mira_esa_salida_4		;542d   ; adelante, a 0x5440: HL, la del mapa
mira_esa_salida_2:
	rra			;542f   ; A: a la derecha: el bit 0 sale al acarreo
	jr nc,mira_esa_salida_3		;5430   ; no: adelante, a 0x543A
	inc b			;5432   ; su fila en el laberinto + 1
	inc b			;5433   ; su fila en el laberinto + 1
	inc b			;5434   ; su fila en el laberinto + 1
	inc b			;5435   ; su fila en el laberinto + 1
	ld a,004h		;5436
	jr mira_esa_salida_4		;5438   ; adelante, a 0x5440: HL, la del mapa
mira_esa_salida_3:
	rra			;543a   ; A: a la derecha: el bit 0 sale al acarreo
	jr nc,mira_esa_salida_4		;543b   ; no: adelante, a 0x5440: HL, la del mapa
	dec b			;543d   ; su fila en el laberinto - 1
	ld a,008h		;543e
mira_esa_salida_4:
	ld d,a			;5440
	call loseta_de_ese_sitio		;5441   ; HL, la del mapa
	call 08cdah		;5444   ; las quince que hacen algo
	and a			;5447   ; es cero? (las quince que hacen algo)
	jr z,mira_esa_salida_5		;5448   ; si: adelante, a 0x5456
	cp 008h		;544a   ; 8?
	jr z,mira_esa_salida_5		;544c   ; si: adelante, a 0x5456
	cp 007h		;544e   ; 7?
	jr z,mira_esa_salida_5		;5450   ; si: adelante, a 0x5456
	cp 00ah		;5452   ; 0x0A?
	jr nz,mira_esa_salida_6		;5454   ; no: adelante, a 0x545A
mira_esa_salida_5:
	xor a			;5456   ; A a cero, y sin acarreo
	scf			;5457   ; acarreo: mira_esa_salida dice que no
	jr mira_esa_salida_7		;5458   ; adelante, a 0x545C
mira_esa_salida_6:
	ld a,d			;545a
	and a			;545b   ; mira si A es cero
mira_esa_salida_7:
	pop de			;545c   ; DE otra vez, como en 0x5415
	pop bc			;545d   ; BC otra vez, como en 0x5414
	ret			;545e   ; fin de mira_esa_salida
loseta_de_ese_sitio:		; HL, la del mapa
	ld a,b			;545f
	and 07ch		;5460   ; A: solo los bits de 0x7C
	rrca			;5462   ; A: gira a la derecha
	rrca			;5463   ; A: gira a la derecha
	ld b,a			;5464
	ld a,c			;5465
	and 07ch		;5466   ; A: solo los bits de 0x7C
	rlca			;5468   ; A: gira a la izquierda
	rr b		;5469   ; B: a la derecha, con el acarreo
	rra			;546b   ; A: a la derecha: el bit 0 sale al acarreo
	rr b		;546c   ; B: a la derecha, con el acarreo
	rra			;546e   ; A: a la derecha: el bit 0 sale al acarreo
	rr b		;546f   ; B: a la derecha, con el acarreo
	rra			;5471   ; A: a la derecha: el bit 0 sale al acarreo
	ld c,a			;5472
	ld hl,0fc60h		;5473   ; el mapa de la fase, en la memoria
	add hl,bc			;5476   ; el mapa de la fase, en la memoria + BC
	ret			;5477   ; fin de loseta_de_ese_sitio
numero_al_azar:		; Con el registro R y la memoria
	push hl			;5478   ; guarda HL: hace falta para otra cosa (la semilla del azar)
	ld hl,(02c22h)		;5479   ; la semilla del azar
	ld a,r		;547c   ; un numero al azar: el registro R
	rrca			;547e   ; un numero al azar: gira a la derecha
	adc a,l			;547f   ; un numero al azar + la semilla del azar, byte bajo
	xor (hl)			;5480   ; un numero al azar + la semilla del, comparado, bit a bit, con la semilla del azar
	ld l,a			;5481   ; un numero al azar + la semilla del azar, byte bajo, a L
	ld (02c22h),hl		;5482   ; guarda la semilla del azar
	pop hl			;5485   ; HL otra vez, como en 0x5478
	ret			;5486   ; fin de numero_al_azar

; ----------------------------------------------------------------------
; DATOS dibujos_del_que_repone: Cuatro pasos por rumbo
;   0x5487..0x549b  (20 bytes)
DATA_dibujos_del_que_repone:
	defb 027h,027h,027h,027h,027h,027h,027h,027h,0a7h,0a7h,0a7h,0a7h,025h,025h,025h,025h	; 5487  ''''''''....%%%%
	defb 026h,026h,026h,026h	; 5497

; ----------------------------------------------------------------------
; DATOS fichas_de_los_que_reponen: Dos, de siete bytes
;   0x549b..0x54a9  (14 bytes)
DATA_fichas_de_los_que_reponen:
	defb 020h,010h,001h,001h,000h,000h,001h,020h,010h,001h,001h,000h,000h,001h	; 549b   ...... ......

; ======================================================================
; CODIGO 0x54a9..0x5556  (173 bytes)
; ======================================================================


mueve_los_que_reponen:		; Los que dejan bolas nuevas en el suelo ya comido
	ld a,(02bfch)		;54a9   ; cuantos reponen bolas
	and a			;54ac   ; es cero? (cuantos reponen bolas)
	ret z			;54ad   ; sale de mueve_los_que_reponen si es cero: cuantos reponen bolas
	ld b,a			;54ae
	ld ix,0549bh		;54af   ; dos, de siete bytes
mueve_los_que_reponen_1:
	push bc			;54b3   ; guarda BC mientras llama a loseta_donde_esta y mueve_un_bicho
	ld c,(ix+000h)		;54b4   ; su columna en el laberinto
	ld b,(ix+001h)		;54b7   ; su fila en el laberinto
	ld hl,(02c02h)		;54ba   ; el sitio de la ventana
	ld a,b			;54bd   ; BC es cero? (el sitio de la ventana)
	or c			;54be   ; cero si los dos bytes de BC lo son
	or h			;54bf   ; su fila en el laberinto, junto con el sitio de la ventana, byte alto
	or l			;54c0   ; su fila en el laberinto, junto con el sitio de la ventana, byte bajo
	and 003h		;54c1   ; su fila en el laberinto: solo los bits de 3
	jr nz,mueve_los_que_reponen_2		;54c3   ; no: adelante, a 0x54DB: la bola que repone
	call loseta_donde_esta		;54c5   ; HL, la del mapa
	ld a,(hl)			;54c8   ; lee el byte que toca
	bit 7,a		;54c9   ; bit 7 de A?
	jr z,mueve_los_que_reponen_2		;54cb   ; no: adelante, a 0x54DB: la bola que repone
	res 7,a		;54cd   ; quita el bit 7 de A
	sub 03fh		;54cf   ; A - 0x3F
	jr c,mueve_los_que_reponen_2		;54d1   ; si: adelante, a 0x54DB: la bola que repone
	cp 003h		;54d3   ; 3?
	jr nc,mueve_los_que_reponen_2		;54d5   ; no: adelante, a 0x54DB: la bola que repone
	add a,02dh		;54d7   ; A + 0x2D
	jr mueve_los_que_reponen_3		;54d9   ; adelante, a 0x54DC: la bola que repone
mueve_los_que_reponen_2:
	xor a			;54db   ; A a cero, para la bola que repone
mueve_los_que_reponen_3:
	ld (05556h),a		;54dc   ; guarda la bola que repone
	ld (05557h),hl		;54df   ; guarda la loseta donde la repone
	push bc			;54e2   ; guarda BC, que saldra en HL
	call mueve_un_bicho		;54e3   ; persigue o huye en los cruces, y anda
	pop hl			;54e6   ; HL, con lo que habia en BC
	jr c,mueve_los_que_reponen_4		;54e7   ; si: adelante, a 0x554B
	push hl			;54e9   ; guarda HL, que saldra en DE
	push de			;54ea   ; guarda DE: hace falta para otra cosa (cuatro pasos por rumbo)
	ld de,05487h		;54eb   ; cuatro pasos por rumbo
	ld a,(ix+006h)		;54ee   ; su paso
	inc a			;54f1   ; su paso + 1
	and 003h		;54f2   ; su paso: solo los bits de 3
	ld (ix+006h),a		;54f4   ; guarda su paso
	ld l,a			;54f7   ; su paso, a L
	ld a,c			;54f8
	add a,a			;54f9   ; el rumbo, por dos
	add a,a			;54fa   ; por cuatro: hay cuatro pasos por rumbo
	add a,l			;54fb   ; A + su paso
	ld l,a			;54fc
	ld h,000h		;54fd
	add hl,de			;54ff   ; HL + cuatro pasos por rumbo
	ld a,(hl)			;5500   ; lee el byte que toca
	ld d,a			;5501   ; cuatro pasos por rumbo, a D
	and 07fh		;5502   ; cuatro pasos por rumbo: solo los bits de 0x7F
	ld b,a			;5504   ; cuatro pasos por rumbo, a B
	ld a,d			;5505   ; cuatro pasos por rumbo, a A
	and 080h		;5506   ; cuatro pasos por rumbo: solo los bits de 0x80
	pop de			;5508   ; DE otra vez: 24 por 24 puntos
	push ix		;5509   ; guarda IX: hace falta para otra cosa (24 por 24 puntos)
	call 08440h		;550b   ; 24 por 24 puntos, con mascara, en cualquier punto
	pop ix		;550e   ; IX otra vez: que bicho es
	ld (ix+002h),001h		;5510   ; que bicho es: 0 fantasma, 1 repone, 2 entierra: 1
	call mira_si_se_tocan		;5514   ; mad Mix y este bicho
	pop de			;5517   ; DE, con lo que habia en HL
	ld hl,(02c02h)		;5518   ; el sitio de la ventana
	res 7,h		;551b   ; quita el bit 7 del sitio de la ventana, byte alto
	res 7,l		;551d   ; quita el bit 7 del sitio de la ventana, byte bajo
	ld a,e			;551f
	sub l			;5520   ; A - el sitio de la ventana, byte bajo
	and 07ch		;5521   ; A: solo los bits de 0x7C
	rrca			;5523   ; A: gira a la derecha
	rrca			;5524   ; A: gira a la derecha
	ld c,a			;5525
	cp 00ch		;5526   ; 0x0C?
	jr nc,mueve_los_que_reponen_4		;5528   ; no: adelante, a 0x554B
	ld a,d			;552a
	sub h			;552b   ; A - el sitio de la ventana, byte alto
	and 07ch		;552c   ; A: solo los bits de 0x7C
	rrca			;552e   ; A: gira a la derecha
	rrca			;552f   ; A: gira a la derecha
	ld b,a			;5530
	cp 009h		;5531   ; 9?
	jr nc,mueve_los_que_reponen_4		;5533   ; no: adelante, a 0x554B
	ld a,(05556h)		;5535   ; la bola que repone
	and a			;5538   ; es cero? (la bola que repone)
	jr z,mueve_los_que_reponen_4		;5539   ; si: adelante, a 0x554B
	ld hl,02c08h		;553b   ; las bolas comidas
	dec (hl)			;553e   ; las bolas comidas - 1
	ld hl,(05557h)		;553f   ; la loseta donde la repone
	ld (hl),a			;5542   ; lo guarda en la loseta donde la repone
	call 08ceeh		;5543   ; para pintarla luego
	ld a,005h		;5546   ; 5, para el sonido pedido
	ld (06128h),a		;5548   ; guarda el sonido pedido
mueve_los_que_reponen_4:
	ld bc,00007h		;554b   ; 7: para sumarlo
	add ix,bc		;554e   ; IX, 7 mas: a lo que sigue
	pop bc			;5550   ; BC otra vez, como en 0x54B3
	dec b			;5551
	jp nz,mueve_los_que_reponen_1		;5552   ; no: atras, a 0x54B3: su columna en el laberinto
	ret			;5555   ; fin de mueve_los_que_reponen

; ----------------------------------------------------------------------
; DATOS lo_que_repone: La bola y su loseta
;   0x5556..0x5559  (3 bytes)
DATA_lo_que_repone:
	defb 000h,000h,000h	; 5556

; ======================================================================
; CODIGO 0x5559..0x5574  (27 bytes)
; ======================================================================


loseta_donde_esta:		; HL, la del mapa
	push bc			;5559   ; guarda BC: hace falta para otra cosa
	ld a,b			;555a
	and 07ch		;555b   ; A: solo los bits de 0x7C
	rrca			;555d   ; A: gira a la derecha
	rrca			;555e   ; A: gira a la derecha
	ld b,a			;555f
	ld a,c			;5560
	and 07ch		;5561   ; A: solo los bits de 0x7C
	rlca			;5563   ; A: gira a la izquierda
	rr b		;5564   ; B: a la derecha, con el acarreo
	rra			;5566   ; A: a la derecha: el bit 0 sale al acarreo
	rr b		;5567   ; B: a la derecha, con el acarreo
	rra			;5569   ; A: a la derecha: el bit 0 sale al acarreo
	rr b		;556a   ; B: a la derecha, con el acarreo
	rra			;556c   ; A: a la derecha: el bit 0 sale al acarreo
	ld c,a			;556d
	ld hl,0fc60h		;556e   ; el mapa de la fase, en la memoria
	add hl,bc			;5571   ; el mapa de la fase, en la memoria + BC
	pop bc			;5572   ; BC otra vez, como en 0x5559
	ret			;5573   ; fin de loseta_donde_esta

; ----------------------------------------------------------------------
; DATOS dibujos_del_que_entierra: Cuatro pasos por rumbo
;   0x5574..0x5588  (20 bytes)
DATA_dibujos_del_que_entierra:
	defb 02fh,02eh,02dh,02eh,02fh,02eh,02dh,02eh,0afh,0aeh,0adh,0aeh,032h,031h,030h,031h	; 5574  /.-./.-.....2101
	defb 033h,034h,035h,034h	; 5584

; ----------------------------------------------------------------------
; DATOS fichas_de_los_que_entierran: Ocho, de siete bytes
;   0x5588..0x55c0  (56 bytes)
DATA_fichas_de_los_que_entierran:
	defb 020h,010h,002h,001h,000h,000h,001h,020h,010h,002h,001h,000h,000h,001h,020h,010h	; 5588   ...... ...... .
	defb 002h,001h,000h,000h,001h,020h,010h,002h,001h,000h,000h,001h,020h,010h,002h,001h	; 5598  ..... ...... ...
	defb 000h,000h,001h,020h,010h,002h,001h,000h,000h,001h,020h,010h,002h,001h,000h,000h	; 55a8  ... ...... .....
	defb 001h,020h,010h,002h,001h,000h,000h,001h	; 55b8  . ......

; ======================================================================
; CODIGO 0x55c0..0x5667  (167 bytes)
; ======================================================================


mueve_los_que_entierran:		; Los que pisan las bolas y las dejan enterradas
	ld a,(02bfdh)		;55c0   ; cuantos entierran bolas
	and a			;55c3   ; es cero? (cuantos entierran bolas)
	ret z			;55c4   ; sale de mueve_los_que_entierran si es cero: cuantos entierran bolas
	ld b,a			;55c5
	ld ix,05588h		;55c6   ; ocho, de siete bytes
mueve_los_que_entierran_1:
	push bc			;55ca   ; guarda BC mientras llama a loseta_donde_esta y mueve_un_bicho
	ld (ix+002h),002h		;55cb   ; que bicho es: 0 fantasma, 1 repone, 2 entierra: 2
	ld c,(ix+000h)		;55cf   ; su columna en el laberinto
	ld b,(ix+001h)		;55d2   ; su fila en el laberinto
	ld hl,(02c02h)		;55d5   ; el sitio de la ventana
	ld a,b			;55d8   ; BC es cero? (el sitio de la ventana)
	or c			;55d9   ; cero si los dos bytes de BC lo son
	or h			;55da   ; su fila en el laberinto, junto con el sitio de la ventana, byte alto
	or l			;55db   ; su fila en el laberinto, junto con el sitio de la ventana, byte bajo
	and 003h		;55dc   ; su fila en el laberinto: solo los bits de 3
	jr nz,mueve_los_que_entierran_2		;55de   ; no: adelante, a 0x55F4: la bola que entierra
	call loseta_donde_esta		;55e0   ; HL, la del mapa
	ld a,(hl)			;55e3   ; lee el byte que toca
	bit 7,a		;55e4   ; bit 7 de A?
	jr nz,mueve_los_que_entierran_2		;55e6   ; si: adelante, a 0x55F4: la bola que entierra
	sub 02dh		;55e8   ; A - 0x2D
	jr c,mueve_los_que_entierran_2		;55ea   ; si: adelante, a 0x55F4: la bola que entierra
	cp 003h		;55ec   ; 3?
	jr nc,mueve_los_que_entierran_2		;55ee   ; no: adelante, a 0x55F4: la bola que entierra
	add a,030h		;55f0   ; A + 0x30
	jr mueve_los_que_entierran_3		;55f2   ; adelante, a 0x55F5: la bola que entierra
mueve_los_que_entierran_2:
	xor a			;55f4   ; A a cero, para la bola que entierra
mueve_los_que_entierran_3:
	ld (05667h),a		;55f5   ; guarda la bola que entierra
	ld (05668h),hl		;55f8   ; guarda la loseta donde la entierra
	push bc			;55fb   ; guarda BC, que saldra en HL
	call mueve_un_bicho		;55fc   ; persigue o huye en los cruces, y anda
	pop hl			;55ff   ; HL, con lo que habia en BC
	jr c,mueve_los_que_entierran_4		;5600   ; si: adelante, a 0x565C
	push hl			;5602   ; guarda HL, que saldra en DE
	push de			;5603   ; guarda DE: hace falta para otra cosa (cuatro pasos por rumbo)
	ld de,05574h		;5604   ; cuatro pasos por rumbo
	ld a,(ix+006h)		;5607   ; su paso
	inc a			;560a   ; su paso + 1
	and 003h		;560b   ; su paso: solo los bits de 3
	ld (ix+006h),a		;560d   ; guarda su paso
	ld l,a			;5610   ; su paso, a L
	ld a,c			;5611
	add a,a			;5612   ; el rumbo, por dos
	add a,a			;5613   ; por cuatro: hay cuatro pasos por rumbo
	add a,l			;5614   ; A + su paso
	ld l,a			;5615
	ld h,000h		;5616
	add hl,de			;5618   ; HL + cuatro pasos por rumbo
	ld a,(hl)			;5619   ; lee el byte que toca
	ld d,a			;561a   ; cuatro pasos por rumbo, a D
	and 07fh		;561b   ; cuatro pasos por rumbo: solo los bits de 0x7F
	ld b,a			;561d   ; cuatro pasos por rumbo, a B
	ld a,d			;561e   ; cuatro pasos por rumbo, a A
	and 080h		;561f   ; cuatro pasos por rumbo: solo los bits de 0x80
	pop de			;5621   ; DE otra vez: 24 por 24 puntos
	push ix		;5622   ; guarda IX: hace falta para otra cosa (24 por 24 puntos)
	call 08440h		;5624   ; 24 por 24 puntos, con mascara, en cualquier punto
	pop ix		;5627   ; IX otra vez: mad Mix y este bicho
	call mira_si_se_tocan		;5629   ; mad Mix y este bicho
	pop de			;562c   ; DE, con lo que habia en HL
	ld hl,(02c02h)		;562d   ; el sitio de la ventana
	res 7,h		;5630   ; quita el bit 7 del sitio de la ventana, byte alto
	res 7,l		;5632   ; quita el bit 7 del sitio de la ventana, byte bajo
	ld a,e			;5634
	sub l			;5635   ; A - el sitio de la ventana, byte bajo
	and 07ch		;5636   ; A: solo los bits de 0x7C
	rrca			;5638   ; A: gira a la derecha
	rrca			;5639   ; A: gira a la derecha
	ld c,a			;563a
	cp 00ch		;563b   ; 0x0C?
	jr nc,mueve_los_que_entierran_4		;563d   ; no: adelante, a 0x565C
	ld a,d			;563f
	sub h			;5640   ; A - el sitio de la ventana, byte alto
	and 07ch		;5641   ; A: solo los bits de 0x7C
	rrca			;5643   ; A: gira a la derecha
	rrca			;5644   ; A: gira a la derecha
	ld b,a			;5645
	cp 009h		;5646   ; 9?
	jr nc,mueve_los_que_entierran_4		;5648   ; no: adelante, a 0x565C
	ld a,(05667h)		;564a   ; la bola que entierra
	and a			;564d   ; es cero? (la bola que entierra)
	jr z,mueve_los_que_entierran_4		;564e   ; si: adelante, a 0x565C
	ld hl,(05668h)		;5650   ; la loseta donde la entierra
	ld (hl),a			;5653   ; lo guarda en la loseta donde la entierra
	call 08ceeh		;5654   ; para pintarla luego
	ld a,006h		;5657   ; 6, para el sonido pedido
	ld (06128h),a		;5659   ; guarda el sonido pedido
mueve_los_que_entierran_4:
	ld bc,00007h		;565c   ; 7: para sumarlo
	add ix,bc		;565f   ; IX, 7 mas: a lo que sigue
	pop bc			;5661   ; BC otra vez, como en 0x55CA
	dec b			;5662
	jp nz,mueve_los_que_entierran_1		;5663   ; no: atras, a 0x55CA: que bicho es
	ret			;5666   ; fin de mueve_los_que_entierran

; ----------------------------------------------------------------------
; DATOS lo_que_entierra: La bola y su loseta
;   0x5667..0x566a  (3 bytes)
DATA_lo_que_entierra:
	defb 000h,000h,000h	; 5667

; ======================================================================
; CODIGO 0x566a..0x56f5  (139 bytes)
; ======================================================================


mira_las_balas:		; Si alguna le da a este bicho
	push ix		;566a   ; guarda IX mientras llama a rompe_al_bicho
	push de			;566c   ; guarda DE: hace falta para otra cosa (3 vueltas)
	exx			;566d   ; cambia al otro juego de registros: 3 vueltas
	pop de			;566e   ; DE otra vez: 3 vueltas
	exx			;566f   ; vuelve a los de antes: 3 vueltas
	ld b,003h		;5670   ; 3 vueltas
	ld hl,02c2eh		;5672   ; las balas
mira_las_balas_1:
	push bc			;5675   ; guarda BC mientras llama a rompe_al_bicho
	ld a,(hl)			;5676   ; lee las balas
	and a			;5677   ; mira si A es cero
	jr z,mira_las_balas_6		;5678   ; si: adelante, a 0x56C2
	inc hl			;567a   ; HL al byte siguiente de las balas
	ld d,(hl)			;567b   ; D, de las balas
	bit 0,d		;567c   ; bit 0 de las balas?
	jr z,mira_las_balas_2		;567e   ; no: adelante, a 0x568A
	dec hl			;5680   ; HL, al byte de antes de las balas
	sub 010h		;5681   ; A - 0x10
	ld d,a			;5683
	ld e,040h		;5684
	jr nc,mira_las_balas_5		;5686   ; no: adelante, a 0x569C
	jr mira_las_balas_6		;5688   ; adelante, a 0x56C2
mira_las_balas_2:
	bit 7,(hl)		;568a   ; bit 7 de las balas?
	dec hl			;568c   ; HL, al byte de antes de las balas
	jr z,mira_las_balas_3		;568d   ; si: adelante, a 0x5694
	sub 008h		;568f   ; A - 8
	ld e,a			;5691
	jr mira_las_balas_4		;5692   ; adelante, a 0x5699
mira_las_balas_3:
	add a,008h		;5694   ; A + 8
	ld e,a			;5696
	jr mira_las_balas_4		;5697   ; adelante, a 0x5699
mira_las_balas_4:
	ld e,a			;5699
	ld d,038h		;569a
mira_las_balas_5:
	exx			;569c   ; cambia al otro juego de registros
	push de			;569d   ; guarda DE, que saldra en BC
	exx			;569e   ; vuelve a los de antes
	pop bc			;569f   ; BC, con lo que habia en DE
	ld a,c			;56a0
	add a,0fch		;56a1   ; A + 0xFC
	cp e			;56a3
	jr nc,mira_las_balas_6		;56a4   ; no: adelante, a 0x56C2
	add a,00ch		;56a6   ; A + 0x0C
	cp e			;56a8
	jr c,mira_las_balas_6		;56a9   ; si: adelante, a 0x56C2
	ld a,b			;56ab
	add a,0f8h		;56ac   ; A + 0xF8
	cp d			;56ae
	jr nc,mira_las_balas_6		;56af   ; no: adelante, a 0x56C2
	add a,014h		;56b1   ; A + 0x14
	cp d			;56b3
	jr c,mira_las_balas_6		;56b4   ; si: adelante, a 0x56C2
	push hl			;56b6   ; guarda HL mientras llama a rompe_al_bicho
	ld c,04dh		;56b7
	call rompe_al_bicho		;56b9   ; lo cambia por una explosion o por sus puntos, y lo devuelve a su casa
	ld a,007h		;56bc   ; 7, para el sonido pedido
	ld (06128h),a		;56be   ; guarda el sonido pedido
	pop hl			;56c1   ; HL otra vez, como en 0x56B6
mira_las_balas_6:
	inc hl			;56c2   ; HL al byte siguiente, para la proxima
	inc hl			;56c3   ; HL al byte siguiente, para la proxima
	pop bc			;56c4   ; BC otra vez, como en 0x5675
	djnz mira_las_balas_1		;56c5   ; repite desde 0x5675, 3 vueltas
	pop ix		;56c7   ; IX otra vez, como en 0x566A
	ret			;56c9   ; fin de mira_las_balas
rompe_al_bicho:		; Lo cambia por una explosion o por sus puntos, y lo devuelve a su casa
	ld hl,05773h		;56ca   ; las explosiones
	ld b,004h		;56cd   ; 4 vueltas
rompe_al_bicho_1:
	ld a,(hl)			;56cf   ; lee las explosiones
	and a			;56d0   ; mira si A es cero
	jr nz,rompe_al_bicho_2		;56d1   ; no: adelante, a 0x56EF
	ld (hl),c			;56d3   ; guarda C en las explosiones
	bit 7,c		;56d4   ; bit 7 de C?
	ret nz			;56d6   ; sale de rompe_al_bicho si no es cero
	inc hl			;56d7   ; HL al byte siguiente de las explosiones
	ld a,(ix+000h)		;56d8   ; su columna en el laberinto
	ld (hl),a			;56db   ; lo guarda en las explosiones
	inc hl			;56dc   ; HL al byte siguiente de las explosiones
	ld a,(ix+001h)		;56dd   ; su fila en el laberinto
	ld (hl),a			;56e0   ; lo guarda en las explosiones
	ld hl,(02c00h)		;56e1   ; la casa de los bichos
	ld (ix+000h),l		;56e4   ; guarda su columna en el laberinto
	ld (ix+001h),h		;56e7   ; guarda su fila en el laberinto
	xor a			;56ea   ; A a cero, para el parpadeo de la puerta
	ld (02c0ch),a		;56eb   ; guarda el parpadeo de la puerta
	ret			;56ee   ; fin de rompe_al_bicho
rompe_al_bicho_2:
	inc hl			;56ef   ; HL al byte siguiente, para la proxima
	inc hl			;56f0   ; HL al byte siguiente, para la proxima
	inc hl			;56f1   ; HL al byte siguiente, para la proxima
	djnz rompe_al_bicho_1		;56f2   ; repite desde 0x56CF, 4 vueltas
	ret			;56f4   ; fin de rompe_al_bicho

; ----------------------------------------------------------------------
; DATOS explosiones: Los dibujos de cada una, uno tras otro, hasta el 255
;   0x56f5..0x5773  (126 bytes)
DATA_explosiones:
	defb 000h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h	; 56f5  .666666666666666
	defb 036h,036h,036h,036h,036h,036h,036h,028h,028h,029h,029h,02ah,02bh,038h,038h,038h	; 5705  6666666(())*+888
	defb 038h,038h,038h,038h,038h,038h,038h,0ffh,00fh,08dh,00eh,00dh,00fh,003h,000h,006h	; 5715  8888888.........
	defb 080h,003h,000h,006h,080h,003h,000h,006h,080h,003h,000h,006h,080h,003h,000h,006h	; 5725  ................
	defb 080h,003h,000h,006h,080h,03ah,03ah,03bh,03bh,03ch,03ch,03dh,03dh,028h,028h,029h	; 5735  .....::;;<<==(()
	defb 029h,02ah,02bh,02ch,0ffh,03eh,03eh,03eh,03eh,03eh,03eh,03eh,03eh,03eh,03eh,03eh	; 5745  )*+,.>>>>>>>>>>>
	defb 03eh,03eh,03eh,03eh,03eh,03eh,03eh,03eh,03eh,03eh,03eh,03eh,03eh,028h,028h,029h	; 5755  >>>>>>>>>>>>>(()
	defb 029h,02ah,02bh,037h,037h,037h,037h,037h,037h,037h,037h,037h,037h,0ffh	; 5765  )*+7777777777.

; ----------------------------------------------------------------------
; DATOS fichas_de_las_explosiones: Cuatro, de tres bytes
;   0x5773..0x5782  (15 bytes)
DATA_fichas_de_las_explosiones:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5773  ...............

; ======================================================================
; CODIGO 0x5782..0x59a9  (551 bytes)
; ======================================================================


pinta_las_explosiones:		; Las cuatro que puede haber
	ld b,004h		;5782   ; 4 vueltas
	ld ix,05773h		;5784   ; las explosiones
pinta_las_explosiones_1:
	push bc			;5788   ; guarda BC mientras llama a donde_se_ve_el_bicho
	ld a,(ix+000h)		;5789   ; el paso de la explosion
	inc ix		;578c   ; IX al byte siguiente: el paso de la explosion, uno mas
	and a			;578e   ; es cero? (el paso de la explosion)
	jp z,pinta_las_explosiones_4		;578f   ; si: adelante, a 0x57D0
	inc (ix-001h)		;5792   ; el paso de la explosion, uno mas
	and 07fh		;5795   ; A: solo los bits de 0x7F
	ld c,a			;5797
	ld a,(02c0fh)		;5798   ; los pasos de la muerte
	and a			;579b   ; es cero? (los pasos de la muerte)
	jr z,pinta_las_explosiones_2		;579c   ; si: adelante, a 0x57A8: su sitio en la pantalla
	bit 7,(ix-001h)		;579e   ; mira el bit 7: el paso de la explosion
	ld d,038h		;57a2
	ld e,040h		;57a4
	jr nz,pinta_las_explosiones_3		;57a6   ; no: adelante, a 0x57AD: los dibujos de cada
pinta_las_explosiones_2:
	call donde_se_ve_el_bicho		;57a8   ; su sitio en la pantalla, con acarreo si no se ve
	rr b		;57ab   ; B: a la derecha, con el acarreo
pinta_las_explosiones_3:
	ld hl,056f5h		;57ad   ; los dibujos de cada una, uno tras otro, hasta el 255
	ld a,c			;57b0
	add a,l			;57b1   ; A + los dibujos de cada una, byte bajo
	ld l,a			;57b2
	ld a,h			;57b3
	adc a,000h		;57b4   ; A + 0, con el acarreo
	ld h,a			;57b6
	ld a,(hl)			;57b7   ; lee el byte que toca
	and 080h		;57b8   ; A: solo los bits de 0x80
	rl b		;57ba   ; B: a la izquierda, con el acarreo
	ld b,(hl)			;57bc
	res 7,b		;57bd   ; quita el bit 7 de B
	push ix		;57bf   ; guarda IX: hace falta para otra cosa (24 por 24 puntos)
	call nc,08440h		;57c1   ; 24 por 24 puntos, con mascara, en cualquier punto
	pop ix		;57c4   ; IX otra vez, como en 0x57BF
	inc hl			;57c6   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;57c7   ; lee el byte que toca
	cp 0ffh		;57c8   ; es 0xFF?
	jr nz,pinta_las_explosiones_4		;57ca   ; no: adelante, a 0x57D0
	ld (ix-001h),000h		;57cc   ; el paso de la explosion, a cero
pinta_las_explosiones_4:
	inc ix		;57d0   ; IX al byte siguiente
	inc ix		;57d2   ; IX al byte siguiente
	pop bc			;57d4   ; BC otra vez, como en 0x5788
	djnz pinta_las_explosiones_1		;57d5   ; repite desde 0x5788, 4 vueltas: el paso de la explosion
	ret			;57d7   ; fin de pinta_las_explosiones
mira_si_se_tocan:		; Mad Mix y este bicho
	ld a,(02c0fh)		;57d8   ; los pasos de la muerte
	and a			;57db   ; es cero? (los pasos de la muerte)
	ret nz			;57dc   ; sale de mira_si_se_tocan si no es cero: los pasos de la muerte
	ld a,d			;57dd
	cp 032h		;57de   ; 0x32?
	jp c,sigue_vivo		;57e0   ; si: pero puede darle una bala
	cp 03eh		;57e3   ; 0x3E?
	jp nc,sigue_vivo		;57e5   ; no: pero puede darle una bala
	ld a,e			;57e8
	cp 03ch		;57e9   ; 0x3C?
	jp c,sigue_vivo		;57eb   ; si: pero puede darle una bala
	cp 044h		;57ee   ; 0x44?
	jp nc,sigue_vivo		;57f0   ; no: pero puede darle una bala
	ld h,(ix+002h)		;57f3   ; que bicho es: 0 fantasma, 1 repone, 2 entierra
	ld a,(02c2dh)		;57f6   ; en que esta convertido
	ld l,a			;57f9   ; en que esta convertido, a L
	and a			;57fa   ; es cero? (en que esta convertido)
	jr nz,come_al_bicho		;57fb   ; no: con poder
mad_mix_muere:		; Salvo que este cruzando una puerta, o que sea el que repone, que no mata
	ld a,h			;57fd
	cp 001h		;57fe   ; 1?
	jr z,sigue_vivo		;5800   ; si: pero puede darle una bala
	ld a,(02c1eh)		;5802   ; si esta en una puerta
	and a			;5805   ; es cero? (si esta en una puerta)
	jr nz,sigue_vivo		;5806   ; no: pero puede darle una bala
	ld a,(060cah)		;5808   ; la fase de demostracion
	and a			;580b   ; es cero? (la fase de demostracion)
	jr nz,sigue_vivo		;580c   ; no: pero puede darle una bala
	ld a,l			;580e
	cp 003h		;580f   ; 3?
	ld a,028h		;5811   ; 0x28, para los pasos de la muerte
	ld c,0adh		;5813
	jr nz,mad_mix_muere_1		;5815   ; no: adelante, a 0x581B: los pasos de la muerte
	ld a,02dh		;5817   ; 0x2D, para los pasos de la muerte
	ld c,0a7h		;5819
mad_mix_muere_1:
	ld (02c0fh),a		;581b   ; guarda los pasos de la muerte
	call rompe_al_bicho		;581e   ; lo cambia por una explosion o por sus puntos, y lo devuelve a su casa
	ld a,008h		;5821   ; 8, para el sonido pedido
	ld (06128h),a		;5823   ; guarda el sonido pedido
espera_el_sonido:		; Hasta que lo haya cogido la interrupcion
	ld a,(06128h)		;5826   ; el sonido pedido
	cp 0ffh		;5829   ; es 0xFF? (el sonido pedido)
	jr nz,espera_el_sonido		;582b   ; no: hasta que lo haya cogido la interrupcion
	ld a,00dh		;582d   ; 0x0D, para el sonido pedido
	ld (06128h),a		;582f   ; guarda el sonido pedido
	ret			;5832   ; fin de espera_el_sonido
come_al_bicho:		; Con poder: 400 puntos el fantasma y 600 el que repone; al que entierra no le hace nada
	cp 001h		;5833   ; 1?
	jr nz,aplasta_al_bicho		;5835   ; no: el hipopotamo, a los tres
	ld a,h			;5837   ; que bicho es: 0 fantasma, 1 repone, 2 entierra, a A
	cp 002h		;5838   ; que bicho es: 0 fantasma, 1 repone, 2 entierra: 2?
	jr nc,sigue_vivo		;583a   ; no: pero puede darle una bala
	cp 001h		;583c   ; que bicho es: 0 fantasma, 1 repone, 2 entierra: 1?
	ld hl,00004h		;583e
	ld c,06dh		;5841
	jr nz,come_al_bicho_1		;5843   ; no: adelante, a 0x584A: DE cientos, y los escribe
	ld hl,00006h		;5845
	ld c,017h		;5848
come_al_bicho_1:
	call 08d70h		;584a   ; DE cientos, y los escribe
	call rompe_al_bicho		;584d   ; lo cambia por una explosion o por sus puntos, y lo devuelve a su casa
	ld a,007h		;5850   ; 7, para el sonido pedido
	ld (06128h),a		;5852   ; guarda el sonido pedido
	ret			;5855   ; fin de come_al_bicho
aplasta_al_bicho:		; El hipopotamo, a los tres: 400 puntos el fantasma y 600 los demas
	cp 002h		;5856   ; 2?
	jr nz,aplasta_al_bicho_2		;5858   ; no: adelante, a 0x587C: si alguna le da a este bicho
	ld a,h			;585a   ; que bicho es: 0 fantasma, 1 repone, 2 entierra, a A
	cp 001h		;585b   ; que bicho es: 0 fantasma, 1 repone, 2 entierra: 1?
	ld hl,00006h		;585d
	ld c,017h		;5860
	jr z,aplasta_al_bicho_1		;5862   ; si: adelante, a 0x5870: DE cientos, y los escribe
	ld c,055h		;5864
	ld hl,00004h		;5866
	jr c,aplasta_al_bicho_1		;5869   ; si: adelante, a 0x5870: DE cientos, y los escribe
	ld hl,00006h		;586b
	ld c,001h		;586e
aplasta_al_bicho_1:
	call 08d70h		;5870   ; DE cientos, y los escribe
	call rompe_al_bicho		;5873   ; lo cambia por una explosion o por sus puntos, y lo devuelve a su casa
	ld a,007h		;5876   ; 7, para el sonido pedido
	ld (06128h),a		;5878   ; guarda el sonido pedido
	ret			;587b   ; fin de aplasta_al_bicho
aplasta_al_bicho_2:
	cp 003h		;587c   ; 3?
	jp z,mad_mix_muere		;587e   ; si: salvo que este cruzando una puerta, o que sea el que repone, que no mata
sigue_vivo:		; Pero puede darle una bala
	call mira_las_balas		;5881   ; si alguna le da a este bicho
	ret			;5884   ; fin de sigue_vivo
coloca_a_los_bichos:		; Todos en su casa
	ld ix,0511ch		;5885   ; ocho, de siete bytes
	ld bc,(02c00h)		;5889   ; la casa de los bichos
	ld de,00007h		;588d   ; 7: para sumarlo
	ld a,008h		;5890
coloca_a_los_bichos_1:
	ld (ix+000h),c		;5892   ; guarda su columna en el laberinto
	ld (ix+001h),b		;5895   ; guarda su fila en el laberinto
	ld (ix+004h),000h		;5898   ; su columna, la fraccion, a cero
	ld (ix+005h),000h		;589c   ; su fila, la fraccion, a cero
	add ix,de		;58a0   ; IX, 7 mas: a lo que sigue
	dec a			;58a2
	jr nz,coloca_a_los_bichos_1		;58a3   ; no: atras, a 0x5892: su columna en el laberinto
	ld ix,0549bh		;58a5   ; dos, de siete bytes
	ld a,002h		;58a9
coloca_a_los_bichos_2:
	ld (ix+000h),c		;58ab   ; guarda su columna en el laberinto
	ld (ix+001h),b		;58ae   ; guarda su fila en el laberinto
	ld (ix+004h),000h		;58b1   ; su columna, la fraccion, a cero
	ld (ix+005h),000h		;58b5   ; su fila, la fraccion, a cero
	add ix,de		;58b9   ; IX + DE
	dec a			;58bb
	jr nz,coloca_a_los_bichos_2		;58bc   ; no: atras, a 0x58AB: su columna en el laberinto
	ld ix,05588h		;58be   ; ocho, de siete bytes
	ld a,008h		;58c2
coloca_a_los_bichos_3:
	ld (ix+000h),c		;58c4   ; guarda su columna en el laberinto
	ld (ix+001h),b		;58c7   ; guarda su fila en el laberinto
	ld (ix+004h),000h		;58ca   ; su columna, la fraccion, a cero
	ld (ix+005h),000h		;58ce   ; su fila, la fraccion, a cero
	add ix,de		;58d2   ; IX + DE
	dec a			;58d4
	jr nz,coloca_a_los_bichos_3		;58d5   ; no: atras, a 0x58C4: su columna en el laberinto
	ld b,004h		;58d7   ; 4 vueltas
	ld hl,05773h		;58d9   ; las explosiones
coloca_a_los_bichos_4:
	ld (hl),000h		;58dc   ; 0, en las explosiones
	inc hl			;58de   ; HL al byte siguiente de las explosiones
	inc hl			;58df   ; HL al byte siguiente de las explosiones
	djnz coloca_a_los_bichos_4		;58e0   ; repite desde 0x58DC, 4 vueltas: en que esta convertido
	ld a,(02c2dh)		;58e2   ; en que esta convertido
	cp 003h		;58e5   ; en que esta convertido: 3?
	ld a,00eh		;58e7   ; 0x0E, para hacia donde va
	jr z,quita_las_balas		;58e9   ; si: Y los avisos
	xor a			;58eb   ; A a cero, para hacia donde va
quita_las_balas:		; Y los avisos
	ld (02c10h),a		;58ec   ; guarda hacia donde va
	ld (02c1ah),a		;58ef   ; guarda hacia donde obliga a ir
	ld (02c1bh),a		;58f2   ; guarda lo que queda de esa obligacion
	ld (02c0ch),a		;58f5   ; guarda el parpadeo de la puerta
quita_solo_las_balas:		; Los tres huecos
	ld b,003h		;58f8   ; 3 vueltas
	ld hl,02c2eh		;58fa   ; las balas
quita_solo_las_balas_1:
	ld (hl),000h		;58fd   ; 0, en las balas
	inc hl			;58ff   ; HL al byte siguiente de las balas
	inc hl			;5900   ; HL al byte siguiente de las balas
	djnz quita_solo_las_balas_1		;5901   ; repite desde 0x58FD, 3 vueltas
	ret			;5903   ; fin de quita_solo_las_balas
prepara_la_fase:		; Copia su ficha y su mapa a 0xFC60
	ld a,(02c07h)		;5904   ; la fase
	ld hl,059a9h		;5907   ; dieciseis, de veinte bytes
	ld bc,00014h		;590a   ; 20: para sumarlo
	and a			;590d   ; es cero? (la fase)
	jr z,prepara_la_fase_2		;590e   ; si: adelante, a 0x5914: el mapa de la fase
prepara_la_fase_1:
	add hl,bc			;5910   ; dieciseis, de veinte bytes + 20: para sumarlo
	dec a			;5911
	jr nz,prepara_la_fase_1		;5912   ; no: atras, a 0x5910: el mapa de la fase
prepara_la_fase_2:
	ld de,02bf3h		;5914   ; el mapa de la fase
	ldir		;5917   ; copia dieciseis, de veinte bytes en: el mapa de la fase
	ld de,0fc60h		;5919   ; el mapa de la fase, en la memoria
	ld hl,(02bf5h)		;591c   ; las filas de arriba
	ld bc,00060h		;591f   ; 96 bytes
	ldir		;5922   ; copia las filas de arriba en: el mapa de la fase, en la memoria
	ld a,(02bf9h)		;5924   ; las filas del mapa
	ld l,a			;5927   ; las filas del mapa, a L
	ld h,000h		;5928   ; H a cero, para multiplicar solo L
	add hl,hl			;592a   ; x 32: las filas del mapa
	add hl,hl			;592b   ; x 32: las filas del mapa
	add hl,hl			;592c   ; x 32: las filas del mapa
	add hl,hl			;592d   ; x 32: las filas del mapa
	add hl,hl			;592e   ; HL x 2, y ya esta
	ld c,l			;592f   ; las filas del mapa, a C
	ld b,h			;5930   ; H a cero, para multiplicar solo L, a B
	ld hl,(02bf3h)		;5931   ; el mapa de la fase
	ld a,(02c2ch)		;5934   ; las pasadas al juego entero
	and a			;5937   ; en la primera pasada, el mapa tal cual
	exx			;5938   ; cambia al otro juego de registros
	ld d,a			;5939
	ld e,000h		;593a
	exx			;593c   ; vuelve a los de antes
	jr nz,quita_cocos		;593d   ; no: en la segunda pasada, uno de cada dos
prepara_la_fase_3:
	res 7,(hl)		;593f   ; quita el bit 7 del mapa de la fase
	ldi		;5941   ; copia un byte del mapa de la fase
	ld a,b			;5943   ; BC es cero?
	or c			;5944   ; cero si los dos bytes de BC lo son
	jr nz,prepara_la_fase_3		;5945   ; no: atras, a 0x593F
	jr pon_las_filas_de_abajo		;5947   ; Y deja a cero lo de la fase
quita_cocos:		; En la segunda pasada, uno de cada dos; desde la tercera, todos
	res 7,(hl)		;5949   ; quita el bit 7 del mapa de la fase
	ld a,(hl)			;594b   ; lee el byte que toca
	ldi		;594c   ; copia un byte del mapa de la fase
	cp 03ch		;594e   ; el mapa de la fase: 0x3C?
	jr nz,quita_cocos_1		;5950   ; no: adelante, a 0x5961: las filas de abajo
	exx			;5952   ; cambia al otro juego de registros
	ld a,e			;5953
	and 001h		;5954   ; A: solo los bits de 1
	inc e			;5956
	cp d			;5957
	exx			;5958   ; vuelve a los de antes: la loseta del suelo
	jr z,quita_cocos_1		;5959   ; si: adelante, a 0x5961: las filas de abajo
	ld a,(02bffh)		;595b   ; la loseta del suelo
	dec de			;595e   ; DE, al byte de antes
	ld (de),a			;595f   ; lo guarda donde apunta DE: la loseta del suelo
	inc de			;5960   ; DE al byte siguiente, para la proxima
quita_cocos_1:
	ld a,b			;5961   ; queda algo en BC?
	or c			;5962   ; cero si los dos bytes de BC lo son
	jr nz,quita_cocos		;5963   ; no: en la segunda pasada, uno de cada dos
pon_las_filas_de_abajo:		; Y deja a cero lo de la fase
	ld hl,(02bf7h)		;5965   ; las filas de abajo
	ld bc,00060h		;5968   ; 96 bytes
	ldir		;596b   ; copia las filas de abajo
	ld hl,00000h		;596d
	ld (02c08h),hl		;5970   ; guarda las bolas comidas
	ld bc,(02c00h)		;5973   ; la casa de los bichos
	dec b			;5977   ; la casa de los bichos, byte alto - 1
	call loseta_de_ese_sitio		;5978   ; HL, la del mapa
	ld (02c0ah),hl		;597b   ; guarda la puerta de los fantasmas
	xor a			;597e   ; A a cero, para los pasos de la muerte
	ld (02c0fh),a		;597f   ; guarda los pasos de la muerte
	ld (02c2dh),a		;5982   ; guarda en que esta convertido
	ld (02c11h),a		;5985   ; guarda el dibujo de Mad Mix
	ld (02c0eh),a		;5988   ; guarda lo que queda de poder
	ld (02c0dh),a		;598b   ; guarda si los bichos huyen
	ld a,078h		;598e   ; 0x78, para el color de Mad Mix
	ld (02c24h),a		;5990   ; guarda el color de Mad Mix
	ld (02c18h),a		;5993   ; guarda el color de antes
	ld (09148h),a		;5996   ; guarda el color de Mad Mix
	ld a,(02c04h)		;5999   ; el color del laberinto
	ld (09147h),a		;599c   ; guarda el color de la fase
	ld hl,01018h		;599f
	ld (02c16h),hl		;59a2   ; guarda el sitio de Mad Mix en la ventana
	call coloca_a_los_bichos		;59a5   ; todos en su casa
	ret			;59a8   ; fin de pon_las_filas_de_abajo

; ----------------------------------------------------------------------
; DATOS fichas_de_las_fases: Dieciseis, de veinte bytes; la 0 repite la 1
;   0x59a9..0x5ae9  (320 bytes)
DATA_fichas_de_las_fases:
	defb 05ch,033h,0bch,050h,0bch,050h,016h,000h,005h,000h,000h,0fah,03fh,030h,034h,018h	; 59a9  \3.P.P......?04.
	defb 02ch,070h,072h,000h,05ch,033h,0bch,050h,0bch,050h,016h,000h,005h,000h,000h,0fah	; 59b9  ,pr.\3.P.P......
	defb 03fh,030h,034h,018h,02ch,070h,072h,000h,01ch,036h,0bch,050h,0bch,050h,00fh,001h	; 59c9  ?04.,pr..6.P.P..
	defb 004h,000h,000h,0fah,040h,040h,03ch,028h,000h,038h,093h,000h,0fch,037h,0bch,050h	; 59d9  ....@@<(.8...7.P
	defb 0bch,050h,010h,000h,004h,001h,000h,0fah,03fh,040h,028h,028h,008h,030h,078h,000h	; 59e9  .P......?@((.0x.
	defb 07ch,040h,0fch,04ah,0fch,04ah,00fh,000h,003h,001h,000h,0fah,03fh,03ch,03ch,028h	; 59f9  |@.J.J......?<<(
	defb 018h,070h,04fh,000h,03ch,03ch,0fch,04ah,0fch,04ah,010h,001h,003h,000h,001h,0fah	; 5a09  .pO.<<.J.J......
	defb 03fh,03ch,03ch,024h,008h,038h,065h,000h,03ch,03eh,0bch,050h,0bch,050h,012h,000h	; 5a19  ?<<$.8e.<>.P.P..
	defb 003h,000h,001h,0fah,040h,040h,018h,028h,010h,038h,097h,000h,03ch,044h,0fch,04ah	; 5a29  ....@@.(.8..<D.J
	defb 0fch,04ah,013h,000h,003h,000h,001h,0c8h,03fh,008h,04ch,0f0h,034h,060h,07eh,000h	; 5a39  .J......?.L.4`~.
	defb 05ch,042h,05ch,04bh,05ch,04bh,00fh,000h,003h,000h,001h,0fah,03fh,040h,040h,028h	; 5a49  \B\K\K......?@@(
	defb 018h,070h,05ah,000h,0fch,039h,0bch,050h,0bch,050h,012h,000h,003h,002h,000h,0fah	; 5a59  .pZ..9.P.P......
	defb 040h,040h,02ch,028h,024h,038h,0a8h,000h,09ch,046h,0bch,050h,0bch,050h,011h,000h	; 5a69  @@,($8...F.P.P..
	defb 003h,000h,002h,032h,03fh,040h,030h,028h,018h,060h,074h,000h,0bch,04bh,0bch,050h	; 5a79  ...2?@0(.`t..K.P
	defb 0bch,050h,015h,000h,003h,001h,000h,0ffh,040h,064h,01ch,008h,028h,070h,01fh,001h	; 5a89  .P......@d..(p..
	defb 05ch,04eh,0fch,04ah,0fch,04ah,013h,001h,003h,001h,001h,0fah,041h,044h,028h,02ch	; 5a99  \N.J.J......AD(,
	defb 010h,070h,0b0h,000h,0a4h,0cfh,0fch,04ah,0fch,04ah,015h,000h,002h,000h,003h,050h	; 5aa9  .p.....J.J.....P
	defb 03fh,040h,03ch,028h,024h,070h,069h,000h,044h,0d2h,0bch,050h,0bch,050h,017h,001h	; 5ab9  ?@<($pi.D..P.P..
	defb 002h,001h,002h,0fah,03fh,044h,060h,064h,050h,070h,00bh,001h,0bch,048h,0bch,050h	; 5ac9  ....?D`dPp...H.P
	defb 0bch,050h,012h,001h,003h,001h,001h,096h,03fh,060h,030h,048h,010h,070h,0a5h,000h	; 5ad9  .P......?`0H.p..

; ======================================================================
; CODIGO 0x5ae9..0x5bf9  (272 bytes)
; ======================================================================


ensenia_los_creditos:		; Y si nadie toca nada, la portada
	call pide_pantalla_apagada		;5ae9   ; lo pondra la interrupcion
	call escribe_los_creditos		;5aec   ; ocho lineas
	call pide_pantalla_encendida		;5aef   ; lo pondra la interrupcion
	ld b,046h		;5af2   ; 70 vueltas
ensenia_los_creditos_1:
	push bc			;5af4   ; guarda BC: el bucle lo gasta
	ld hl,04000h		;5af5
	ld e,l			;5af8
	ld d,h			;5af9
	ld c,l			;5afa
	ld b,h			;5afb
	ldir		;5afc   ; copia BC bytes de HL a DE
	pop bc			;5afe   ; BC otra vez: A, la fila leida, y C, cual es
	xor a			;5aff   ; A a cero, para A, la fila leida, y C, cual es
	call hay_alguna_tecla		;5b00   ; A, la fila leida, y C, cual es
	jr nz,mira_el_truco		;5b03   ; no: ESC y STOP a la vez, con los creditos en pantalla
	djnz ensenia_los_creditos_1		;5b05   ; repite desde 0x5AF4, 70 vueltas
	call ensenia_la_portada		;5b07   ; los puntos y los colores, con la pantalla apagada
	call 0cf8bh		;5b0a   ; las tres, a una partitura vacia
	xor a			;5b0d   ; A a cero, para la que se pida, o la primera que este callada
	ld de,0cdcbh		;5b0e
	call 0c4a0h		;5b11   ; la que se pida, o la primera que este callada
	ld a,001h		;5b14
	ld de,0cdffh		;5b16
	call 0c4a0h		;5b19   ; la que se pida, o la primera que este callada
	ld a,002h		;5b1c
	ld de,0ce0ch		;5b1e
	call 0c4a0h		;5b21   ; la que se pida, o la primera que este callada
	ld bc,02710h		;5b24
ensenia_los_creditos_2:
	push bc			;5b27   ; guarda BC mientras llama a hay_alguna_tecla
	call hay_alguna_tecla		;5b28   ; A, la fila leida, y C, cual es
	pop bc			;5b2b   ; BC otra vez, como en 0x5B27
	jr nz,vuelve_al_menu		;5b2c   ; no: con el marco puesto
	dec bc			;5b2e   ; BC, al byte de antes
	ei			;5b2f   ; vuelven las interrupciones, y con ellas la musica
	halt			;5b30
	ld a,b			;5b31   ; queda algo en BC?
	or c			;5b32   ; cero si los dos bytes de BC lo son
	jr nz,ensenia_los_creditos_2		;5b33   ; no: atras, a 0x5B27: A, la fila leida, y C, cual es
mira_el_truco:		; ESC y STOP a la vez, con los creditos en pantalla
	cp 0ebh		;5b35   ; la fila del teclado con dos teclas apretadas: los bits 2 y 4, ESC y STOP
	jr nz,vuelve_al_menu		;5b37   ; no: con el marco puesto
	ld a,c			;5b39   ; en la fila 7
	cp 007h		;5b3a   ; 7?
	jr nz,vuelve_al_menu		;5b3c   ; no: con el marco puesto
	xor a			;5b3e   ; el uno que se resta a las vidas pasa a ser un cero
	ld (0909ah),a		;5b3f   ; guarda lo que se resta a las vidas
	ld a,006h		;5b42
	call 0888ah		;5b44   ; registro 7
	halt			;5b47
	halt			;5b48
	halt			;5b49
	halt			;5b4a
	ld a,001h		;5b4b
	call 0888ah		;5b4d   ; registro 7
vuelve_al_menu:		; Con el marco puesto
	call espera_que_suelten		;5b50   ; hasta que no haya ninguna
	call pinta_el_marco		;5b53   ; los caramelos, desde su version comprimida
menu:		; Cinco opciones
	call 0cf8bh		;5b56   ; las tres, a una partitura vacia
	call pide_pantalla_apagada		;5b59   ; lo pondra la interrupcion
	call borra_la_pantalla		;5b5c   ; los colores a negro
	call apaga_y_colorea		;5b5f   ; sin la ultima fila
menu_1:
	ld bc,001f4h		;5b62
una_vuelta_del_menu:		; Hasta que se cansa y ensenia los creditos
	ld (06043h),bc		;5b65   ; guarda la espera del menu
	call escribe_el_menu		;5b69   ; cinco lineas
	call pide_pantalla_encendida		;5b6c   ; lo pondra la interrupcion
	call lee_las_opciones		;5b6f   ; E, una por bit
	ld a,e			;5b72
	push af			;5b73   ; guarda A y banderas: hace falta para otra cosa
	ld hl,l5bbch		;5b74
	push hl			;5b77   ; guarda HL: hace falta para otra cosa (en la memoria)
	bit 0,a		;5b78   ; bit 0 de A?
	jr z,limpia_la_ventana_2		;5b7a   ; no: adelante, a 0x5BA7
	pop hl			;5b7c   ; HL otra vez: en la memoria
	pop af			;5b7d   ; A y banderas otra vez: en la memoria
	call limpia_la_ventana		;5b7e   ; en la memoria
	xor a			;5b81   ; A a cero, para el color del laberinto
	ld (02c04h),a		;5b82   ; guarda el color del laberinto
	ld (02c24h),a		;5b85   ; guarda el color de Mad Mix
	call 089a0h		;5b88   ; avisa de que la escena esta lista y espera a que se vea
	ret			;5b8b   ; fin de una_vuelta_del_menu
limpia_la_ventana:		; En la memoria
	ld de,0de04h		;5b8c   ; la ventana, en la memoria
	ld b,090h		;5b8f   ; 144 vueltas
limpia_la_ventana_1:
	push bc			;5b91   ; guarda BC: el bucle lo gasta
	push de			;5b92   ; guarda DE, que saldra en HL
	ld h,d			;5b93   ; la ventana, en la memoria, byte alto, a H
	ld l,e			;5b94   ; la ventana, en la memoria, byte bajo, a L
	inc de			;5b95   ; DE al byte siguiente de la ventana, en la memoria
	ld (hl),0ffh		;5b96
	ld bc,00017h		;5b98   ; 23 bytes
	ldir		;5b9b   ; copia BC bytes de HL a DE en: la ventana, en la memoria
	pop hl			;5b9d   ; HL, con lo que habia en DE
	ld bc,00020h		;5b9e   ; 32: para sumarlo
	add hl,bc			;5ba1   ; HL + 32: para sumarlo
	ex de,hl			;5ba2   ; HL pasa a DE, y al reves
	pop bc			;5ba3   ; BC otra vez, como en 0x5B91
	djnz limpia_la_ventana_1		;5ba4   ; repite desde 0x5B91, 144 vueltas
	ret			;5ba6   ; fin de limpia_la_ventana
limpia_la_ventana_2:
	bit 5,a		;5ba7   ; bit 5 de A?
	jp nz,demostracion		;5ba9   ; si: juega solo cuatro fases
	bit 1,a		;5bac   ; bit 1 de A?
	jp nz,redefine_y_elige		;5bae   ; si: pregunta las teclas y deja puesto el teclado
	bit 3,a		;5bb1   ; bit 3 de A?
	jp nz,elige_la_palanca		;5bb3   ; si: cambia de donde se lee
	bit 4,a		;5bb6   ; bit 4 de A?
	jp nz,elige_el_teclado		;5bb8   ; si: cambia de donde se lee
	pop hl			;5bbb   ; saca HL, que se guardo antes de llegar aqui
L_5BBC:
	pop af			;5bbc   ; saca A y banderas, que se guardo antes de llegar aqui
	and a			;5bbd   ; mira si A es cero
	jr nz,menu_1		;5bbe   ; no: atras, a 0x5B62: la espera del menu
	ld bc,(06043h)		;5bc0   ; la espera del menu
	dec bc			;5bc4   ; BC, una vuelta menos
	ld a,b			;5bc5   ; queda algo en BC?
	or c			;5bc6   ; cero si los dos bytes de BC lo son
	jp z,ensenia_los_creditos		;5bc7   ; si: Y si nadie toca nada, la portada
	jr una_vuelta_del_menu		;5bca   ; hasta que se cansa y ensenia los creditos
escribe_el_menu:		; Cinco lineas
	ld hl,00548h		;5bcc
	ld de,05bf9h		;5bcf   ; cuantas letras, su color y las letras
	call escribe		;5bd2   ; un texto
	ld hl,00748h		;5bd5
	ld de,05c06h		;5bd8
	call escribe		;5bdb   ; un texto
	ld hl,00b48h		;5bde
	ld de,05c14h		;5be1
	call escribe		;5be4   ; un texto
	ld hl,00d48h		;5be7
	ld de,05c27h		;5bea
	call escribe		;5bed   ; un texto
	ld hl,01048h		;5bf0
	ld de,05c2fh		;5bf3
	jp escribe		;5bf6   ; un texto

; ----------------------------------------------------------------------
; DATOS texto_del_menu: Cuantas letras, su color y las letras
;   0x5bf9..0x5c3a  (65 bytes)
DATA_texto_del_menu:
	defb 00bh,0f1h,031h,020h,054h,045h,043h,04ch,041h,044h,04fh,020h,020h,00ch,091h,032h	; 5bf9  ..1 TECLADO  ..2
	defb 020h,04ah,04fh,059h,053h,054h,049h,043h,04bh,020h,020h,011h,031h,033h,020h,052h	; 5c09   JOYSTICK  .13 R
	defb 045h,044h,045h,046h,049h,04eh,045h,020h,054h,045h,043h,04ch,041h,053h,006h,0c1h	; 5c19  EDEFINE TECLAS..
	defb 034h,020h,044h,045h,04dh,04fh,009h,0b1h,030h,020h,04ah,055h,047h,041h,052h,020h	; 5c29  4 DEMO..0 JUGAR 
	defb 020h	; 5c39

; ======================================================================
; CODIGO 0x5c3a..0x5c93  (89 bytes)
; ======================================================================


redefine_y_elige:		; Pregunta las teclas y deja puesto el teclado
	call redefine_las_teclas		;5c3a   ; las seis
	ld a,0f1h		;5c3d
	ld (05bfah),a		;5c3f
	ld a,091h		;5c42
	ld (05c07h),a		;5c44
	ld a,000h		;5c47   ; 0, para si se juega con la palanca
	ld (08427h),a		;5c49   ; guarda si se juega con la palanca
	call borra_la_pantalla		;5c4c   ; los colores a negro
	call apaga_y_colorea		;5c4f   ; sin la ultima fila
	ret			;5c52   ; fin de redefine_y_elige
demostracion:		; Juega solo cuatro fases
	call empieza_la_demostracion		;5c53   ; desde la primera
	call 0cf8bh		;5c56   ; las tres, a una partitura vacia
	call borra_la_pantalla		;5c59   ; los colores a negro
	call apaga_y_colorea		;5c5c   ; sin la ultima fila
	ret			;5c5f   ; fin de demostracion
elige_la_palanca:		; Cambia de donde se lee
	ld a,001h		;5c60   ; 1, para si se juega con la palanca
	ld (08427h),a		;5c62   ; guarda si se juega con la palanca
	ld a,0f1h		;5c65
	ld (05c07h),a		;5c67
	ld a,091h		;5c6a
	ld (05bfah),a		;5c6c
	ret			;5c6f   ; fin de elige_la_palanca
elige_el_teclado:		; Cambia de donde se lee
	ld a,000h		;5c70   ; 0, para si se juega con la palanca
	ld (08427h),a		;5c72   ; guarda si se juega con la palanca
	ld a,0f1h		;5c75
	ld (05bfah),a		;5c77
	ld a,091h		;5c7a
	ld (05c07h),a		;5c7c
	ret			;5c7f   ; fin de elige_el_teclado
lee_las_opciones:		; E, una por bit
	ld ix,05c93h		;5c80   ; fila y bit del 0, el 1, el 2, el 3 y el 4
	push hl			;5c84   ; guarda HL: hace falta para otra cosa (de cinco)
	ld hl,05c9fh		;5c85
	ld (hl),000h		;5c88
	ld e,000h		;5c8a
	ld b,006h		;5c8c
	call 08e5ah		;5c8e   ; de cinco
	pop hl			;5c91   ; HL otra vez, como en 0x5C84
	ret			;5c92   ; fin de lee_las_opciones

; ----------------------------------------------------------------------
; DATOS teclas_del_menu: Fila y bit del 0, el 1, el 2, el 3 y el 4
;   0x5c93..0x5ca0  (13 bytes)
DATA_teclas_del_menu:
	defb 0f0h,010h,0f0h,002h,0f0h,004h,0f0h,008h,0f0h,008h,0f0h,001h,000h	; 5c93  .............

; ======================================================================
; CODIGO 0x5ca0..0x5e03  (355 bytes)
; ======================================================================


borra_la_pantalla:		; Los colores a negro
	call limpia_la_ventana		;5ca0   ; en la memoria
	ld hl,02000h		;5ca3
	ld bc,01800h		;5ca6
	ld a,001h		;5ca9
	call 08931h		;5cab   ; BC veces A
	ret			;5cae   ; fin de borra_la_pantalla
pinta_una_letra:		; Ocho lineas y su color
	push bc			;5caf   ; guarda BC: hace falta para otra cosa
	push hl			;5cb0   ; guarda HL, que saldra en DE
	ld l,a			;5cb1
	ld h,000h		;5cb2   ; H a cero, para multiplicar solo L
	add hl,hl			;5cb4   ; HL x 2, y quedan 2
	add hl,hl			;5cb5   ; HL x 2, y quedan 1
	add hl,hl			;5cb6   ; HL x 2, y ya esta
	ld de,0925bh		;5cb7   ; 28069 menos, al sumarlo
	add hl,de			;5cba   ; HL + 28069 menos, al sumarlo
	pop de			;5cbb   ; DE, con lo que habia en HL
	ld bc,00008h		;5cbc
	call 08942h		;5cbf   ; BC bytes de DE en HL
	ex de,hl			;5cc2   ; HL pasa a DE: BC bytes de DE en HL
	set 5,h		;5cc3   ; pone el bit 5 de H
	ex af,af'			;5cc5   ; guarda A en el otro juego: BC veces A
	push af			;5cc6   ; guarda A y banderas: hace falta para otra cosa (BC veces A)
	ld bc,00008h		;5cc7
	call 08931h		;5cca   ; BC veces A
	pop af			;5ccd   ; A y banderas otra vez, como en 0x5CC6
	ex af,af'			;5cce   ; recupera el A guardado
	pop bc			;5ccf   ; BC otra vez, como en 0x5CAF
	ret			;5cd0   ; fin de pinta_una_letra
escribe:		; Un texto: cuantas letras, su color y las letras
	di			;5cd1   ; sin interrupciones: va a usar la pila o el VDP
	ld a,(de)			;5cd2   ; lee el byte que toca
	ld c,a			;5cd3
	inc de			;5cd4   ; DE al byte siguiente, que es el que toca
	ex af,af'			;5cd5   ; guarda A en el otro juego
	ld a,(de)			;5cd6   ; lee el byte que toca
	ex af,af'			;5cd7   ; recupera el A guardado
	inc de			;5cd8   ; DE al byte siguiente, que es el que toca
escribe_1:
	ld a,(de)			;5cd9   ; lee el byte que toca
	cp 020h		;5cda   ; 0x20?
	jr c,escribe_3		;5cdc   ; si: adelante, a 0x5CF3
	push hl			;5cde   ; guarda HL mientras llama a pinta_una_letra
	push de			;5cdf   ; guarda DE mientras llama a pinta_una_letra
	call pinta_una_letra		;5ce0   ; ocho lineas y su color
	pop de			;5ce3   ; DE otra vez, como en 0x5CDF
	pop hl			;5ce4   ; HL otra vez, como en 0x5CDE
	ld a,008h		;5ce5
	add a,l			;5ce7
	ld l,a			;5ce8
	ld a,h			;5ce9
	adc a,000h		;5cea   ; A + 0, con el acarreo
	ld h,a			;5cec
escribe_2:
	inc de			;5ced   ; DE al byte siguiente, para la proxima
	dec c			;5cee
	jr nz,escribe_1		;5cef   ; no: atras, a 0x5CD9
	ei			;5cf1   ; vuelven las interrupciones, y con ellas la musica
	ret			;5cf2   ; fin de escribe
escribe_3:
	push af			;5cf3   ; guarda A y banderas: hace falta para otra cosa
	ld a,008h		;5cf4
	add a,l			;5cf6
	ld l,a			;5cf7
	pop af			;5cf8   ; A y banderas otra vez, como en 0x5CF3
	dec a			;5cf9
	jr nz,escribe_3		;5cfa   ; no: atras, a 0x5CF3
	jr escribe_2		;5cfc   ; atras, a 0x5CED
espera_una_tecla:		; Hasta que haya alguna
	call hay_alguna_tecla		;5cfe   ; A, la fila leida, y C, cual es
	jr z,espera_una_tecla		;5d01   ; si: hasta que haya alguna
	ret			;5d03   ; fin de espera_una_tecla
espera_que_suelten:		; Hasta que no haya ninguna
	call hay_alguna_tecla		;5d04   ; A, la fila leida, y C, cual es
	jr nz,espera_que_suelten		;5d07   ; no: hasta que no haya ninguna
	ret			;5d09   ; fin de espera_que_suelten
hay_alguna_tecla:		; A, la fila leida, y C, cual es
	ld c,000h		;5d0a
hay_alguna_tecla_1:
	in a,(0aah)		;5d0c
	and 0f0h		;5d0e   ; A: solo los bits de 0xF0
	add a,c			;5d10
	out (0aah),a		;5d11
	in a,(0a9h)		;5d13
	cp 0ffh		;5d15   ; es 0xFF?
	ret nz			;5d17   ; sale de hay_alguna_tecla si no es igual
	inc c			;5d18
	ld a,009h		;5d19
	cp c			;5d1b
	ret z			;5d1c   ; sale de hay_alguna_tecla si es igual
	jr hay_alguna_tecla_1		;5d1d   ; atras, a 0x5D0C
redefine_las_teclas:		; Las seis: las cinco del mando y la pausa
	call borra_la_pantalla		;5d1f   ; los colores a negro
	call olvida_las_teclas		;5d22   ; ninguna usada
	ld hl,00448h		;5d25
	ld de,05e0ah		;5d28
	call escribe		;5d2b   ; un texto
	call pide_una_tecla		;5d2e   ; que no este usada
	ld a,0f1h		;5d31
	ex af,af'			;5d33   ; guarda A en el otro juego: que tecla ha sido
	ld a,(05f76h)		;5d34   ; que tecla ha sido
	ld hl,004a8h		;5d37
	cp 024h		;5d3a   ; que tecla ha sido: 0x24?
	push af			;5d3c   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;5d3d   ; si no es una letra
	pop af			;5d40   ; A y banderas otra vez: ocho lineas y su color
	jr c,redefine_las_teclas_1		;5d41   ; si: adelante, a 0x5D46: un texto
	call pinta_una_letra		;5d43   ; ocho lineas y su color
redefine_las_teclas_1:
	ld hl,00648h		;5d46
	ld de,05e11h		;5d49
	call escribe		;5d4c   ; un texto
	call pide_una_tecla		;5d4f   ; que no este usada
	ld a,0f1h		;5d52
	ex af,af'			;5d54   ; recupera el A guardado: que tecla ha sido
	ld a,(05f76h)		;5d55   ; que tecla ha sido
	ld hl,006a8h		;5d58
	cp 024h		;5d5b   ; que tecla ha sido: 0x24?
	push af			;5d5d   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;5d5e   ; si no es una letra
	pop af			;5d61   ; A y banderas otra vez: ocho lineas y su color
	jr c,redefine_las_teclas_2		;5d62   ; si: adelante, a 0x5D67: un texto
	call pinta_una_letra		;5d64   ; ocho lineas y su color
redefine_las_teclas_2:
	ld hl,00848h		;5d67
	ld de,05e19h		;5d6a
	call escribe		;5d6d   ; un texto
	call pide_una_tecla		;5d70   ; que no este usada
	ld a,0f1h		;5d73
	ex af,af'			;5d75   ; guarda A en el otro juego: que tecla ha sido
	ld a,(05f76h)		;5d76   ; que tecla ha sido
	ld hl,008a8h		;5d79
	cp 024h		;5d7c   ; que tecla ha sido: 0x24?
	push af			;5d7e   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;5d7f   ; si no es una letra
	pop af			;5d82   ; A y banderas otra vez: ocho lineas y su color
	jr c,redefine_las_teclas_3		;5d83   ; si: adelante, a 0x5D88: un texto
	call pinta_una_letra		;5d85   ; ocho lineas y su color
redefine_las_teclas_3:
	ld hl,00a48h		;5d88
	ld de,05e20h		;5d8b
	call escribe		;5d8e   ; un texto
	call pide_una_tecla		;5d91   ; que no este usada
	ld a,0f1h		;5d94
	ex af,af'			;5d96   ; recupera el A guardado: que tecla ha sido
	ld a,(05f76h)		;5d97   ; que tecla ha sido
	ld hl,00aa8h		;5d9a
	cp 024h		;5d9d   ; que tecla ha sido: 0x24?
	push af			;5d9f   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;5da0   ; si no es una letra
	pop af			;5da3   ; A y banderas otra vez: ocho lineas y su color
	jr c,redefine_las_teclas_4		;5da4   ; si: adelante, a 0x5DA9: un texto
	call pinta_una_letra		;5da6   ; ocho lineas y su color
redefine_las_teclas_4:
	ld hl,00c48h		;5da9
	ld de,05e2bh		;5dac
	call escribe		;5daf   ; un texto
	call pide_una_tecla		;5db2   ; que no este usada
	ld a,0f1h		;5db5
	ex af,af'			;5db7   ; guarda A en el otro juego: que tecla ha sido
	ld a,(05f76h)		;5db8   ; que tecla ha sido
	ld hl,00ca8h		;5dbb
	cp 024h		;5dbe   ; que tecla ha sido: 0x24?
	push af			;5dc0   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;5dc1   ; si no es una letra
	pop af			;5dc4   ; A y banderas otra vez: ocho lineas y su color
	jr c,redefine_las_teclas_5		;5dc5   ; si: adelante, a 0x5DCA: PAUSA
	call pinta_una_letra		;5dc7   ; ocho lineas y su color
redefine_las_teclas_5:
	ld hl,00e48h		;5dca
	ld de,05e03h		;5dcd   ; PAUSA, FUEGO, ARRIBA, ABAJO, IZQUIERDA y DERECHA
	call escribe		;5dd0   ; un texto
	call pide_una_tecla		;5dd3   ; que no este usada
	ld a,0f1h		;5dd6
	ex af,af'			;5dd8   ; recupera el A guardado: que tecla ha sido
	ld a,(05f76h)		;5dd9   ; que tecla ha sido
	ld hl,00ea8h		;5ddc
	cp 024h		;5ddf   ; que tecla ha sido: 0x24?
	push af			;5de1   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;5de2   ; si no es una letra
	pop af			;5de5   ; A y banderas otra vez: ocho lineas y su color
	jr c,redefine_las_teclas_6		;5de6   ; si: adelante, a 0x5DEB: hasta que no haya ninguna
	call pinta_una_letra		;5de8   ; ocho lineas y su color
redefine_las_teclas_6:
	call espera_que_suelten		;5deb   ; hasta que no haya ninguna
	jp espera_una_tecla		;5dee   ; hasta que haya alguna
nombre_de_la_tecla:		; Si no es una letra
	ld d,000h		;5df1   ; D a cero: solo cuenta E
	push hl			;5df3   ; guarda HL: el bucle lo gasta
	ld b,a			;5df4
	ld hl,05e56h		;5df5   ; las que no tienen letra
nombre_de_la_tecla_1:
	ld e,(hl)			;5df8   ; E, de las que no tienen letra
	inc e			;5df9   ; las que no tienen letra + 1
	inc e			;5dfa   ; las que no tienen letra + 1
	add hl,de			;5dfb   ; las que no tienen letra + DE
	djnz nombre_de_la_tecla_1		;5dfc   ; repite desde 0x5DF8, B vueltas
	ex de,hl			;5dfe   ; HL pasa a DE: las que no tienen letra
	pop hl			;5dff   ; HL otra vez, como en 0x5DF3
	jp escribe		;5e00   ; un texto

; ----------------------------------------------------------------------
; DATOS lo_que_se_pide: PAUSA, FUEGO, ARRIBA, ABAJO, IZQUIERDA y DERECHA
;   0x5e03..0x5e56  (83 bytes)
DATA_lo_que_se_pide:
	defb 005h,051h,050h,041h,055h,053h,041h,005h,061h,046h,055h,045h,047h,04fh,006h,021h	; 5e03  .QPAUSA.aFUEGO.!
	defb 041h,052h,052h,049h,042h,041h,005h,021h,041h,042h,041h,04ah,04fh,009h,021h,049h	; 5e13  ARRIBA.!ABAJO.!I
	defb 05ah,051h,055h,049h,045h,052h,044h,041h,007h,021h,044h,045h,052h,045h,043h,048h	; 5e23  ZQUIERDA.!DERECH
	defb 041h,007h,0f1h,045h,053h,050h,041h,043h,049h,04fh,007h,0f1h,053h,02eh,053h,048h	; 5e33  A..ESPACIO..S.SH
	defb 049h,046h,054h,007h,0f1h,043h,02eh,053h,048h,049h,046h,054h,005h,0f1h,045h,04eh	; 5e43  IFT..C.SHIFT..EN
	defb 054h,045h,052h	; 5e53

; ----------------------------------------------------------------------
; DATOS nombres_de_teclas: Las que no tienen letra
;   0x5e56..0x5eda  (132 bytes)
DATA_nombres_de_teclas:
	defb 001h,001h,001h,005h,0f1h,053h,048h,049h,046h,054h,004h,0f1h,043h,054h,052h,04ch	; 5e56  .....SHIFT..CTRL
	defb 005h,0f1h,047h,052h,041h,050h,048h,004h,0f1h,043h,041h,050h,053h,001h,0f1h,020h	; 5e66  ..GRAPH..CAPS.. 
	defb 003h,0f1h,046h,020h,031h,003h,0f1h,046h,020h,032h,003h,0f1h,046h,020h,033h,003h	; 5e76  ..F 1..F 2..F 3.
	defb 0f1h,046h,020h,034h,003h,0f1h,046h,020h,035h,006h,0f1h,045h,053h,043h,041h,050h	; 5e86  .F 4..F 5..ESCAP
	defb 045h,003h,0f1h,054h,041h,042h,004h,0f1h,053h,054h,04fh,050h,002h,0f1h,042h,053h	; 5e96  E..TAB..STOP..BS
	defb 006h,0f1h,053h,045h,04ch,045h,043h,054h,005h,0f1h,045h,04eh,054h,045h,052h,007h	; 5ea6  ..SELECT..ENTER.
	defb 0f1h,045h,053h,050h,041h,043h,049h,04fh,004h,0f1h,048h,04fh,04dh,045h,003h,0f1h	; 5eb6  .ESPACIO..HOME..
	defb 049h,04eh,053h,003h,0f1h,044h,045h,04ch,001h,0f1h,021h,001h,0f1h,022h,001h,0f1h	; 5ec6  INS..DEL..!.."..
	defb 023h,001h,0f1h,024h	; 5ed6

; ======================================================================
; CODIGO 0x5eda..0x5f2c  (82 bytes)
; ======================================================================


olvida_las_teclas:		; Ninguna usada
	ld hl,08e88h		;5eda
	ld (05f74h),hl		;5edd   ; guarda la tecla que se pide
	ld hl,05f2ch		;5ee0   ; la letra de cada tecla
	ld b,048h		;5ee3   ; 72 vueltas
olvida_las_teclas_1:
	res 7,(hl)		;5ee5   ; quita el bit 7 de la letra de cada tecla
	inc hl			;5ee7   ; HL al byte siguiente de la letra de cada tecla
	djnz olvida_las_teclas_1		;5ee8   ; repite desde 0x5EE5, 72 vueltas
	ret			;5eea   ; fin de olvida_las_teclas
pide_una_tecla:		; Que no este usada
	ld hl,(05f74h)		;5eeb   ; la tecla que se pide
	call espera_que_suelten		;5eee   ; hasta que no haya ninguna
busca_tecla_pulsada:		; Recorre las nueve filas del teclado
	ld de,0f000h		;5ef1
busca_tecla_pulsada_1:
	ld a,d			;5ef4
	out (0aah),a		;5ef5
	in a,(0a9h)		;5ef7
	ld b,008h		;5ef9   ; 8 vueltas
busca_tecla_pulsada_2:
	rrca			;5efb   ; A: gira a la derecha
	jr nc,apunta_la_tecla		;5efc   ; no: su fila y su bit
	inc e			;5efe
	djnz busca_tecla_pulsada_2		;5eff   ; repite desde 0x5EFB, 8 vueltas
	inc d			;5f01
	ld a,d			;5f02
	cp 0f9h		;5f03   ; 0xF9?
	jr nz,busca_tecla_pulsada_1		;5f05   ; no: atras, a 0x5EF4: 8 vueltas
	jr busca_tecla_pulsada		;5f07   ; recorre las nueve filas del teclado
apunta_la_tecla:		; Su fila y su bit
	ld a,000h		;5f09   ; 0, para guardarloa donde apunta HL
	scf			;5f0b   ; acarreo: apunta_la_tecla dice que no
apunta_la_tecla_1:
	rra			;5f0c   ; 0, para guardarloa donde apunta HL: a la derecha: el bit 0 sale al acarreo
	djnz apunta_la_tecla_1		;5f0d   ; repite desde 0x5F0C, B vueltas
	ld (hl),d			;5f0f
	inc hl			;5f10   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;5f11   ; lo guarda donde apunta HL
	inc hl			;5f12   ; HL al byte siguiente, para la proxima
	push hl			;5f13   ; guarda HL: hace falta para otra cosa (la letra de cada tecla)
	ld d,000h		;5f14   ; D a cero: solo cuenta E
	ld hl,05f2ch		;5f16   ; la letra de cada tecla
	add hl,de			;5f19   ; la letra de cada tecla + DE
	ld a,(hl)			;5f1a   ; lee la letra de cada tecla
	bit 7,a		;5f1b   ; bit 7 de la letra de cada tecla?
	jr z,apunta_la_tecla_2		;5f1d   ; no: adelante, a 0x5F22: que tecla ha sido
	pop hl			;5f1f   ; HL otra vez, como en 0x5F13
	jr pide_una_tecla		;5f20   ; que no este usada
apunta_la_tecla_2:
	ld (05f76h),a		;5f22   ; guarda que tecla ha sido
	set 7,(hl)		;5f25   ; pone el bit 7 de la letra de cada tecla
	pop hl			;5f27   ; saca HL, que se guardo antes de llegar aqui
	ld (05f74h),hl		;5f28   ; guarda la tecla que se pide
	ret			;5f2b   ; fin de apunta_la_tecla

; ----------------------------------------------------------------------
; DATOS letras_del_teclado: La letra de cada tecla; el bit 7 dice que ya esta
;   usada
;   0x5f2c..0x5f74  (72 bytes)
DATA_letras_del_teclado:
	defb 030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,02dh,03dh,05ch,07bh,07dh,03bh	; 5f2c  0123456789-=\{};
	defb 03ah,020h,02ch,02eh,02fh,05eh,041h,042h,043h,044h,045h,046h,047h,048h,049h,04ah	; 5f3c  : ,./^ABCDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h,054h,055h,056h,057h,058h,059h,05ah	; 5f4c  KLMNOPQRSTUVWXYZ
	defb 001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh,010h	; 5f5c  ................
	defb 011h,012h,013h,014h,015h,016h,017h,018h	; 5f6c  ........

; ----------------------------------------------------------------------
; DATOS tecla_que_se_pide: Donde se guarda y cual ha sido
;   0x5f74..0x5f77  (3 bytes)
DATA_tecla_que_se_pide:
	defb 000h,000h,000h	; 5f74

; ======================================================================
; CODIGO 0x5f77..0x5fc2  (75 bytes)
; ======================================================================


escribe_los_creditos:		; Ocho lineas
	call borra_la_pantalla		;5f77   ; los textos van en broma: POGRAMADO, GRAPHICOS, COMILONAS
	ld de,06035h		;5f7a
	ld hl,00248h		;5f7d
	call escribe		;5f80   ; un texto
	ld de,05fc2h		;5f83   ; ocho lineas
	ld hl,00520h		;5f86
	call escribe		;5f89   ; un texto
	ld de,05fd4h		;5f8c
	ld hl,00760h		;5f8f
	call escribe		;5f92   ; un texto
	ld de,05fe8h		;5f95
	ld hl,00920h		;5f98
	call escribe		;5f9b   ; un texto
	ld de,05ffah		;5f9e
	ld hl,00b60h		;5fa1
	call escribe		;5fa4   ; un texto
	ld de,0600ch		;5fa7
	ld hl,00d20h		;5faa
	call escribe		;5fad   ; un texto
	ld de,06019h		;5fb0
	ld hl,00f60h		;5fb3
	call escribe		;5fb6   ; un texto
	ld de,06024h		;5fb9
	ld hl,01240h		;5fbc
	jp escribe		;5fbf   ; un texto

; ----------------------------------------------------------------------
; DATOS creditos: Ocho lineas: cuantas letras, su color y las letras
;   0x5fc2..0x6043  (129 bytes)
DATA_creditos:
	defb 00fh,061h,050h,04fh,047h,052h,041h,04dh,041h,044h,04fh,020h,042h,059h,03ah,020h	; 5fc2  .aPOGRAMADO BY: 
	defb 020h,020h,00fh,0f1h,052h,041h,050h,048h,041h,045h,04ch,020h,047h,04fh,04dh,045h	; 5fd2    ..RAPHAEL GOME
	defb 05ah,05ah,05ah,02eh,02eh,020h,00dh,061h,047h,052h,041h,050h,048h,049h,043h,04fh	; 5fe2  ZZZ.. .aGRAPHICO
	defb 053h,020h,042h,059h,020h,03ah,020h,020h,011h,0f1h,052h,04fh,042h,045h,052h,054h	; 5ff2  S BY :  ..ROBERT
	defb 04fh,020h,050h,02eh,041h,043h,045h,042h,045h,053h,00bh,061h,04dh,055h,053h,049h	; 6002  O P.ACEBES.aMUSI
	defb 043h,02dh,041h,020h,042h,059h,03ah,009h,0f1h,043h,04fh,04dh,049h,04ch,04fh,04eh	; 6012  C-A BY:..COMILON
	defb 041h,053h,00fh,021h,054h,04fh,050h,04fh,053h,048h,04fh,057h,020h,02dh,031h,039h	; 6022  AS.!TOPOSHOW -19
	defb 038h,038h,02dh,00ch,0a1h,04dh,041h,044h,024h,04dh,049h,058h,020h,047h,041h,04dh	; 6032  88-..MAD$MIX GAM
	defb 045h	; 6042

; ----------------------------------------------------------------------
; DATOS espera_del_menu: Quinientas vueltas hasta los creditos
;   0x6043..0x6045  (2 bytes)
DATA_espera_del_menu:
	defb 000h,000h	; 6043

; ======================================================================
; CODIGO 0x6045..0x60ca  (133 bytes)
; ======================================================================


empieza_la_demostracion:		; Desde la primera
	xor a			;6045   ; A a cero, para la fase de demostracion
	ld (060cah),a		;6046   ; guarda la fase de demostracion
	ld (0fc01h),a		;6049
	ld (0fc00h),a		;604c
siguiente_fase_de_demostracion:		; Cuatro, y al menu
	ld hl,060cah		;604f   ; la fase de demostracion
	ld a,(hl)			;6052   ; lee la fase de demostracion
	inc (hl)			;6053   ; la fase de demostracion + 1
	cp 004h		;6054   ; la fase de demostracion: 4?
	jp z,acaba_la_demostracion		;6056   ; si: al menu
	ld l,a			;6059   ; la fase de demostracion, a L
	add a,a			;605a   ; x 2: la fase de demostracion
	add a,l			;605b   ; tres bytes por fase de demostracion
	ld hl,060d0h		;605c   ; cuatro
	add a,l			;605f   ; lo que hay que saltar en la tabla
	ld l,a			;6060   ; y la parte baja de la direccion
	ld a,h			;6061
	adc a,000h		;6062   ; A + 0, con el acarreo
	ld h,a			;6064
	ld a,(hl)			;6065   ; lee el byte que toca: la fase
	ld (02c07h),a		;6066   ; guarda la fase
	inc hl			;6069   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;606a   ; C, byte bajo: por donde va el guion
	inc hl			;606b   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;606c   ; B, byte alto: por donde va el guion
	ld (060cbh),bc		;606d   ; guarda por donde va el guion
	xor a			;6071   ; A a cero, para las vidas
	ld (02c27h),a		;6072   ; guarda las vidas
	ld (02c0fh),a		;6075   ; guarda los pasos de la muerte
	call prepara_la_fase		;6078   ; copia su ficha y su mapa a 0xFC60
	call coloca_a_los_bichos		;607b   ; todos en su casa
	call 08c34h		;607e   ; entera, y el marcador
	call colorea_el_marco		;6081   ; un color por casilla
	xor a			;6084   ; A a cero, para lo que lleva en ese paso
	ld (060cdh),a		;6085   ; guarda lo que lleva en ese paso
vuelta_de_demostracion:		; Lee el guion en vez del mando
	call 08e3ch		;6088   ; E, las cinco teclas y la pausa
	xor a			;608b   ; A a cero, para los pasos de la muerte
	ld (02c0fh),a		;608c   ; guarda los pasos de la muerte
	ld ix,(060cbh)		;608f   ; por donde va el guion
	ld hl,060cdh		;6093   ; lo que lleva en ese paso
	inc (hl)			;6096   ; lo que lleva en ese paso + 1
	ld a,(hl)			;6097   ; lee lo que lleva en ese paso
	cp (ix+000h)		;6098   ; cuantas vueltas
	ld a,(ix+001h)		;609b   ; que teclas
	jr c,vuelta_de_demostracion_1		;609e   ; si: adelante, a 0x60AD: mueve a Mad Mix
	inc ix		;60a0   ; IX al byte siguiente: que teclas
	inc ix		;60a2   ; IX al byte siguiente: que teclas
	ld (hl),000h		;60a4   ; 0, en lo que lleva en ese paso
	ld a,(ix+001h)		;60a6   ; que teclas
	ld (060cbh),ix		;60a9   ; guarda por donde va el guion
vuelta_de_demostracion_1:
	cp 0ffh		;60ad   ; es 0xFF?
	jp z,siguiente_fase_de_demostracion		;60af   ; si: cuatro, y al menu
	and 01fh		;60b2   ; que teclas: solo los bits de 0x1F
	ld d,a			;60b4   ; que teclas, a D
	call una_vuelta		;60b5   ; mueve a Mad Mix, mira que pisa y lo pinta todo
	call 089a0h		;60b8   ; avisa de que la escena esta lista y espera a que se vea
	call 09106h		;60bb   ; de la casa de los fantasmas
	call hay_alguna_tecla		;60be   ; A, la fila leida, y C, cual es
	jr nz,acaba_la_demostracion		;60c1   ; no: al menu
	jr vuelta_de_demostracion		;60c3   ; lee el guion en vez del mando
acaba_la_demostracion:		; Al menu
	xor a			;60c5   ; A a cero, para la fase de demostracion
	ld (060cah),a		;60c6   ; guarda la fase de demostracion
	ret			;60c9   ; fin de acaba_la_demostracion

; ----------------------------------------------------------------------
; DATOS variables_de_la_demostracion: Que fase es, por donde va el guion y lo
;   que lleva
;   0x60ca..0x60d0  (6 bytes)
DATA_variables_de_la_demostracion:
	defb 000h,000h,000h,001h,000h,0fch	; 60ca

; ----------------------------------------------------------------------
; DATOS fases_de_la_demostracion: Cuatro: la fase y su guion
;   0x60d0..0x60dc  (12 bytes)
DATA_fases_de_la_demostracion:
	defb 001h,024h,0d5h,002h,064h,0d5h,004h,0d4h,0d5h,005h,044h,0d6h	; 60d0  .$..d.....D.

; ======================================================================
; CODIGO 0x60dc..0x60fe  (34 bytes)
; ======================================================================


sonido_de_la_interrupcion:		; Pone el que se haya pedido y toca la musica
	ld hl,06128h		;60dc   ; el sonido pedido
	ld a,(hl)			;60df   ; lee el sonido pedido
	cp 0ffh		;60e0   ; es 0xFF?
	jr z,sonido_de_la_interrupcion_1		;60e2   ; si: adelante, a 0x60FA: las tres voces
	ld (hl),0ffh		;60e4   ; 0xFF, en el sonido pedido
	ld hl,060feh		;60e6   ; catorce
	ld b,a			;60e9   ; el sonido pedido, a B
	add a,a			;60ea   ; x 2: el sonido pedido
	add a,b			;60eb   ; tres bytes por sonido
	add a,l			;60ec   ; lo que hay que saltar en la tabla
	ld l,a			;60ed   ; y la parte baja de la direccion
	ld a,h			;60ee
	adc a,000h		;60ef   ; A + 0, con el acarreo
	ld h,a			;60f1
	ld a,(hl)			;60f2   ; lee el byte que toca
	inc hl			;60f3   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;60f4   ; E, byte bajo: la que se pida, o la primera que este callada
	inc hl			;60f5   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;60f6   ; D, byte alto: la que se pida, o la primera que este callada
	call 0c4a0h		;60f7   ; la que se pida, o la primera que este callada
sonido_de_la_interrupcion_1:
	call 0c4ebh		;60fa   ; las tres voces, la envolvente del ruido y al PSG
	ret			;60fd   ; fin de sonido_de_la_interrupcion

; ----------------------------------------------------------------------
; DATOS sonidos: Catorce: la voz y la partitura
;   0x60fe..0x6128  (42 bytes)
DATA_sonidos:
	defb 000h,0e2h,0ceh,000h,08bh,0ceh,000h,062h,0cfh,001h,070h,0cfh,000h,072h,0ceh,001h	; 60fe  .......b..p..r..
	defb 044h,0cfh,001h,0ach,0ceh,001h,07eh,0ceh,000h,007h,0cfh,000h,05ah,0ceh,000h,0f0h	; 610e  D.....~.....Z...
	defb 0ceh,002h,09ch,0ceh,000h,0cbh,0cdh,002h,027h,0cfh	; 611e  ........'.

; ----------------------------------------------------------------------
; DATOS sonido_pedido: 255, ninguno
;   0x6128..0x6129  (1 bytes)
DATA_sonido_pedido:
	defb 000h	; 6128

; ----------------------------------------------------------------------
; DATOS colores_del_marco: 768, como los del Spectrum
;   0x6129..0x6429  (768 bytes)
DATA_colores_del_marco:
	defb 007h,007h,007h,047h,047h,007h,03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah	; 6129  ...GG.::::::::::
	defb 03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah,007h,047h,047h,007h,007h,007h	; 6139  ::::::::::.GG...
	defb 007h,007h,047h,047h,047h,007h,07ah,07ah,07ah,07ah,07ah,07ah,07ah,07ah,07ah,07ah	; 6149  ..GGG.zzzzzzzzzz
	defb 07ah,07ah,07ah,07ah,07ah,07ah,07ah,07ah,07ah,07ah,007h,047h,047h,047h,007h,007h	; 6159  zzzzzzzzzz.GGG..
	defb 007h,007h,047h,047h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6169  ..GG............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,047h,047h,007h,007h	; 6179  ............GG..
	defb 007h,007h,007h,007h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6189  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,007h,007h,007h	; 6199  ................
	defb 007h,007h,03ah,07ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 61a9  ..:z............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07ah,03ah,007h,007h	; 61b9  ............z:..
	defb 007h,007h,03ah,07ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 61c9  ..:z............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07ah,03ah,007h,007h	; 61d9  ............z:..
	defb 007h,007h,03ah,07ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 61e9  ..:z............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07ah,03ah,007h,007h	; 61f9  ............z:..
	defb 007h,007h,03ah,07ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6209  ..:z............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07ah,03ah,007h,007h	; 6219  ............z:..
	defb 007h,007h,03ah,07ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6229  ..:z............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07ah,03ah,007h,007h	; 6239  ............z:..
	defb 007h,007h,03ah,07ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6249  ..:z............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07ah,03ah,007h,007h	; 6259  ............z:..
	defb 007h,007h,03ah,07ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6269  ..:z............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07ah,03ah,007h,007h	; 6279  ............z:..
	defb 007h,007h,03ah,07ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6289  ..:z............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07ah,03ah,007h,007h	; 6299  ............z:..
	defb 007h,007h,03ah,07ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 62a9  ..:z............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07ah,03ah,007h,007h	; 62b9  ............z:..
	defb 007h,002h,03ah,07ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 62c9  ..:z............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07ah,03ah,002h,007h	; 62d9  ............z:..
	defb 007h,007h,03ah,07ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 62e9  ..:z............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07ah,03ah,007h,007h	; 62f9  ............z:..
	defb 007h,007h,03ah,07ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6309  ..:z............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07ah,03ah,007h,007h	; 6319  ............z:..
	defb 007h,007h,03ah,07ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6329  ..:z............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07ah,03ah,007h,007h	; 6339  ............z:..
	defb 007h,007h,03ah,07ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6349  ..:z............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07ah,03ah,007h,007h	; 6359  ............z:..
	defb 007h,007h,007h,047h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6369  ...G............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,047h,007h,007h,007h	; 6379  ............G...
	defb 007h,007h,047h,047h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6389  ..GG............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,047h,047h,007h,007h	; 6399  ............GG..
	defb 007h,007h,047h,047h,047h,007h,07ah,07ah,07ah,07ah,07ah,07ah,07ah,07ah,07ah,07ah	; 63a9  ..GGG.zzzzzzzzzz
	defb 07ah,07ah,07ah,07ah,07ah,07ah,07ah,07ah,07ah,07ah,007h,047h,047h,047h,007h,007h	; 63b9  zzzzzzzzzz.GGG..
	defb 007h,007h,047h,047h,047h,007h,03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah	; 63c9  ..GGG.::::::::::
	defb 03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah,007h,047h,047h,047h,007h,007h	; 63d9  ::::::::::.GGG..
	defb 028h,028h,028h,028h,028h,028h,028h,078h,038h,030h,030h,030h,030h,030h,030h,030h	; 63e9  (((((((x80000000
	defb 030h,030h,030h,030h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 63f9  0000            
	defb 068h,068h,068h,068h,068h,068h,068h,078h,068h,070h,070h,070h,070h,070h,070h,070h	; 6409  hhhhhhhxhppppppp
	defb 070h,070h,070h,070h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h	; 6419  pppp````````````

; ======================================================================
; CODIGO 0x6429..0x64ab  (130 bytes)
; ======================================================================


pinta_el_marco:		; Los caramelos, desde su version comprimida
	di			;6429   ; sin interrupciones mientras: BC veces A
	ld hl,02000h		;642a
	ld bc,017f8h		;642d
	ld a,001h		;6430
	call 08931h		;6432   ; BC veces A
	ld de,00000h		;6435
	ld hl,0d6b6h		;6438
	ld bc,00366h		;643b
pinta_el_marco_1:
	push bc			;643e   ; guarda BC: hace falta para otra cosa
	ld a,(hl)			;643f   ; lee el byte que toca
	inc hl			;6440   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;6441
	ld b,000h		;6442
	inc hl			;6444   ; HL al byte siguiente, para la proxima
	ex de,hl			;6445   ; HL pasa a DE, y al reves
	push bc			;6446   ; guarda BC: hace falta para otra cosa (BC veces A)
	call 08931h		;6447   ; BC veces A
	pop bc			;644a   ; BC otra vez, como en 0x6446
	add hl,bc			;644b   ; HL + BC
	ex de,hl			;644c   ; HL pasa a DE, y al reves
	pop bc			;644d   ; BC otra vez, como en 0x643E
	dec bc			;644e   ; BC, una vuelta menos
	ld a,b			;644f   ; queda algo en BC?
	or c			;6450   ; cero si los dos bytes de BC lo son
	jr nz,pinta_el_marco_1		;6451   ; no: atras, a 0x643E
	ret			;6453   ; fin de pinta_el_marco
colorea_el_marco:		; Un color por casilla
	ld bc,00300h		;6454
colorea_el_marco_1:
	ld de,02000h		;6457
	ld hl,06129h		;645a   ; 768, como los del Spectrum
	xor a			;645d   ; A a cero, para el color que se ve
	ld (08888h),a		;645e   ; guarda el color que se ve
colorea_el_marco_2:
	push bc			;6461   ; guarda BC mientras llama a color_del_msx
	ld a,(hl)			;6462   ; lee 768, como los del Spectrum
	call color_del_msx		;6463   ; el del Spectrum, con la tabla
	inc hl			;6466   ; HL al byte siguiente, para la proxima
	ld bc,00008h		;6467
	ex de,hl			;646a   ; HL pasa a DE, y al reves
	push bc			;646b   ; guarda BC: hace falta para otra cosa (BC veces A)
	call 08931h		;646c   ; BC veces A
	pop bc			;646f   ; BC otra vez, como en 0x646B
	add hl,bc			;6470   ; HL + BC
	ex de,hl			;6471   ; HL pasa a DE, y al reves
	pop bc			;6472   ; BC otra vez, como en 0x6461
	dec bc			;6473   ; BC, una vuelta menos
	ld a,b			;6474   ; queda algo en BC?
	or c			;6475   ; cero si los dos bytes de BC lo son
	jr nz,colorea_el_marco_2		;6476   ; no: atras, a 0x6461: el del Spectrum, con la tabla
	call pide_pantalla_encendida		;6478   ; lo pondra la interrupcion
	ret			;647b   ; fin de colorea_el_marco
apaga_y_colorea:		; Sin la ultima fila
	call pide_pantalla_apagada		;647c   ; lo pondra la interrupcion
	ld bc,002c0h		;647f
	jr colorea_el_marco_1		;6482   ; atras, a 0x6457: 768, como los del Spectrum
color_del_msx:		; El del Spectrum, con la tabla
	push hl			;6484   ; guarda HL: hace falta para otra cosa
	push bc			;6485   ; guarda BC: hace falta para otra cosa
	ld b,a			;6486
	and 007h		;6487   ; A: solo los bits de 7
	ld c,a			;6489
	ld a,b			;648a
	and 078h		;648b   ; A: solo los bits de 0x78
	rrca			;648d   ; A: gira a la derecha
	rrca			;648e   ; A: gira a la derecha
	rrca			;648f   ; A: gira a la derecha
	ld l,a			;6490
	and 008h		;6491   ; A: solo los bits de 8
	or c			;6493
	ld c,a			;6494
	ld a,l			;6495
	ld hl,08978h		;6496
	add a,l			;6499
	ld l,a			;649a
	ld b,(hl)			;649b
	ld hl,08978h		;649c
	ld a,c			;649f
	add a,l			;64a0
	ld l,a			;64a1
	ld a,(hl)			;64a2   ; lee el byte que toca
	rlca			;64a3   ; A: gira a la izquierda
	rlca			;64a4   ; A: gira a la izquierda
	rlca			;64a5   ; A: gira a la izquierda
	rlca			;64a6   ; A: gira a la izquierda
	or b			;64a7
	pop bc			;64a8   ; BC otra vez, como en 0x6485
	pop hl			;64a9   ; HL otra vez, como en 0x6484
	ret			;64aa   ; fin de color_del_msx

; ----------------------------------------------------------------------
; DATOS resto_64AB: Lo que hubiera en la memoria al grabar la cinta: aun lleva
;   un cargador de pruebas
;   0x64ab..0x6500  (85 bytes)
DATA_resto_64AB:
	defb 0f3h,03eh,055h,0d3h,0a8h,021h,000h,084h,011h,000h,010h,001h,0abh,054h,0edh,0b0h	; 64ab  .>U..!.......T..
	defb 0cdh,000h,010h,03eh,050h,0d3h,0a8h,0fbh,0c9h,0ffh,0ffh,000h,000h,000h,0ffh,000h	; 64bb  ...>P...........
	defb 000h,0ffh,000h,000h,0ffh,000h,000h,0ffh,000h,000h,0ffh,000h,000h,0ffh,000h,000h	; 64cb  ................
	defb 0ffh,08ch,000h,0ffh,000h,000h,0ffh,000h,000h,0ffh,000h,000h,0ffh,000h,000h,0ffh	; 64db  ................
	defb 000h,0d3h,0ffh,000h,000h,0ffh,000h,000h,0ffh,000h,000h,0ffh,000h,000h,0ffh,000h	; 64eb  ................
	defb 000h,0ffh,000h,000h,0ffh	; 64fb
