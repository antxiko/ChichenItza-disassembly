; ==========================================================================
; CHICHEN ITZA - MSX (Dinamic) - lleva a su sitio lo ultimo de la base de datos y arranca, igual en las dos caras
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d368


; ======================================================================
; CODIGO 0xd368..0xd396  (46 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del ultimo fichero: BLOAD lo arranca, pone en su sitio lo que falta de la base de datos y salta al interprete.
; Los dibujos y el interprete no se mueven: la cinta los carga ya donde van.
; ----------------------------------------------------------------------
arranca:
	di			;d368
	ld hl,0d200h		;d369   ; lo ultimo de la base de datos de la primera parte. En la segunda cinta estan los mismos bytes, que alli no hacen falta
	ld de,08000h		;d36c   ; donde va
	ld bc,00168h		;d36f   ; cuanto: llega justo al final que dice la cabecera (0x8168)
	ldir		;d372   ; copia 360 bytes
	ld a,(0e03fh)		;d374   ; la configuracion de toda la RAM
	ld (0b009h),a		;d377   ; para el interprete
	ld a,(0e040h)		;d37a   ; la del BASIC
	ld (0b008h),a		;d37d   ; tambien
	ld a,(0e03eh)		;d380   ; y las subranuras
	ld (0ffffh),a		;d383
	ld b,a			;d386   ; si la ranura 3 esta ampliada, en 0xFFFF se lee lo contrario de lo que se ha escrito
	ld a,(0ffffh)		;d387
	cp b			;d38a
	jr z,arranca_1		;d38b   ; es RAM: no esta ampliada
	ld hl,00000h		;d38d   ; dos nop
	ld (0d025h),hl		;d390   ; encima del "im 2" del interprete: con la ranura ampliada, las interrupciones se quedan en modo 1
arranca_1:
	jp 0b000h		;d393   ; a empezar

; ----------------------------------------------------------------------
; DATOS sobra: Lo que sobra
;   0xd396..0xd399  (3 bytes)
DATA_sobra:
	defb 003h,09ah,032h	; d396
