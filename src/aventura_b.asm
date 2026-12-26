; ==========================================================================
; CHICHEN ITZA - MSX (Dinamic) - la base de datos de la segunda parte
; ==========================================================================

	org 00100h


; ===== LA CABECERA =====
DATA_cabecera:
; version 2 de DAAD
	defb 002h	; 0100
; el ordenador (4, MSX) y el idioma (1, español)
	defb 041h	; 0101
; la palabra vacia, _
	defb 05fh	; 0102
; cuantos hay: objetos 37, localidades 75, mensajes 245, mensajes del sistema 148 y procesos 29
	defb 025h,04bh,0f5h,094h,01dh	; 0103
; donde esta: letras
	defw 00b00h	; 0108
; donde esta: procesos
	defw 06fa7h	; 010a
; donde esta: textos de objetos
	defw 0436fh	; 010c
; donde esta: textos de localidades
	defw 05027h	; 010e
; donde esta: textos de mensajes
	defw 03f4dh	; 0110
; donde esta: textos de sistema
	defw 013b9h	; 0112
; donde esta: conexiones
	defw 05244h	; 0114
; donde esta: vocabulario
	defw 0013ch	; 0116
; donde esta: donde
	defw 05393h	; 0118
; donde esta: nombres
	defw 052dah	; 011a
; donde esta: pesos
	defw 05324h	; 011c
; donde esta: extra
	defw 05349h	; 011e
; donde esta: el final
	defw 06fe1h	; 0120
DATA_rutinas_de_fuera:
; la rutina de la orden EXTERN: no la trae
	defw 00000h	; 0122
; la de la orden SFX: no la trae
	defw 00000h	; 0124
; la de las interrupciones: no la trae
	defw 00000h	; 0126
; y sitio para diez direcciones mas, sin usar
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; 0128
	defw 00000h,00000h	; 0138

; ===== EL VOCABULARIO: cinco letras (al reves de bits), numero y clase =====
DATA_vocabulario:
; áRBOL: nombre 127
	defb 0eah,0adh,0bdh,0b0h,0b3h,07fh,002h	; 013c
; AB: nombre 10
	defb 0beh,0bdh,0dfh,0dfh,0dfh,00ah,002h	; 0143
; ABAJO: nombre 10
	defb 0beh,0bdh,0beh,0b5h,0b0h,00ah,002h	; 014a
; ABRE: verbo 90
	defb 0beh,0bdh,0adh,0bah,0dfh,05ah,000h	; 0151
; ABREL: verbo 90
	defb 0beh,0bdh,0adh,0bah,0b3h,05ah,000h	; 0158
; ABRIR: verbo 90
	defb 0beh,0bdh,0adh,0b6h,0adh,05ah,000h	; 015f
; ABRO: verbo 90
	defb 0beh,0bdh,0adh,0b0h,0dfh,05ah,000h	; 0166
; ACABA: verbo 43
	defb 0beh,0bch,0beh,0bdh,0beh,02bh,000h	; 016d
; ACABO: verbo 43
	defb 0beh,0bch,0beh,0bdh,0b0h,02bh,000h	; 0174
; AGARR: verbo 75
	defb 0beh,0b8h,0beh,0adh,0adh,04bh,000h	; 017b
; AGUA: nombre 106
	defb 0beh,0b8h,0aah,0beh,0dfh,06ah,002h	; 0182
; AGUJE: nombre 109
	defb 0beh,0b8h,0aah,0b5h,0bah,06dh,002h	; 0189
; ALFOM: nombre 62
	defb 0beh,0b3h,0b9h,0b0h,0b2h,03eh,002h	; 0190
; ANALE: nombre 65
	defb 0beh,0b1h,0beh,0b3h,0bah,041h,002h	; 0197
; ANILL: nombre 53
	defb 0beh,0b1h,0b6h,0b3h,0b3h,035h,002h	; 019e
; AR: nombre 9
	defb 0beh,0adh,0dfh,0dfh,0dfh,009h,002h	; 01a5
; ARBOL: nombre 127
	defb 0beh,0adh,0bdh,0b0h,0b3h,07fh,002h	; 01ac
; ARGOL: nombre 113
	defb 0beh,0adh,0b8h,0b0h,0b3h,071h,002h	; 01b3
; ARRIB: nombre 9
	defb 0beh,0adh,0adh,0b6h,0bdh,009h,002h	; 01ba
; ARROJ: verbo 77
	defb 0beh,0adh,0adh,0b0h,0b5h,04dh,000h	; 01c1
; BéBET: verbo 69
	defb 0bdh,0e9h,0bdh,0bah,0abh,045h,000h	; 01c8
; BAJA: nombre 10
	defb 0bdh,0beh,0b5h,0beh,0dfh,00ah,002h	; 01cf
; BAJAR: nombre 10
	defb 0bdh,0beh,0b5h,0beh,0adh,00ah,002h	; 01d6
; BASTó: nombre 58
	defb 0bdh,0beh,0ach,0abh,0e7h,03ah,002h	; 01dd
; BASTO: nombre 58
	defb 0bdh,0beh,0ach,0abh,0b0h,03ah,002h	; 01e4
; BEBE: verbo 69
	defb 0bdh,0bah,0bdh,0bah,0dfh,045h,000h	; 01eb
; BEBEL: verbo 69
	defb 0bdh,0bah,0bdh,0bah,0b3h,045h,000h	; 01f2
; BEBER: verbo 69
	defb 0bdh,0bah,0bdh,0bah,0adh,045h,000h	; 01f9
; BEBET: verbo 69
	defb 0bdh,0bah,0bdh,0bah,0abh,045h,000h	; 0200
; BEBO: verbo 69
	defb 0bdh,0bah,0bdh,0b0h,0dfh,045h,000h	; 0207
; BOLóN: nombre 16
	defb 0bdh,0b0h,0b3h,0e7h,0b1h,010h,002h	; 020e
; BOLIT: nombre 72
	defb 0bdh,0b0h,0b3h,0b6h,0abh,048h,002h	; 0215
; BOLON: nombre 16
	defb 0bdh,0b0h,0b3h,0b0h,0b1h,010h,002h	; 021c
; BOTEL: nombre 80
	defb 0bdh,0b0h,0abh,0bah,0b3h,050h,002h	; 0223
; BUITR: nombre 125
	defb 0bdh,0aah,0b6h,0abh,0adh,07dh,002h	; 022a
; BULUC: nombre 20
	defb 0bdh,0aah,0b3h,0aah,0bch,014h,002h	; 0231
; CóMET: verbo 70
	defb 0bch,0e7h,0b2h,0bah,0abh,046h,000h	; 0238
; CACHI: nombre 59
	defb 0bch,0beh,0bch,0b7h,0b6h,03bh,002h	; 023f
; CACTU: nombre 118
	defb 0bch,0beh,0bch,0abh,0aah,076h,002h	; 0246
; CALAV: nombre 57
	defb 0bch,0beh,0b3h,0beh,0a9h,039h,002h	; 024d
; CANAL: nombre 105
	defb 0bch,0beh,0b1h,0beh,0b3h,069h,002h	; 0254
; CARET: nombre 74
	defb 0bch,0beh,0adh,0bah,0abh,04ah,002h	; 025b
; CARGA: verbo 86
	defb 0bch,0beh,0adh,0b8h,0beh,056h,000h	; 0262
; CARGO: verbo 86
	defb 0bch,0beh,0adh,0b8h,0b0h,056h,000h	; 0269
; CASCA: nombre 130
	defb 0bch,0beh,0ach,0bch,0beh,082h,002h	; 0270
; CAZO: nombre 51
	defb 0bch,0beh,0a5h,0b0h,0dfh,033h,002h	; 0277
; CELDI: nombre 78
	defb 0bch,0bah,0b3h,0bbh,0b6h,04eh,002h	; 027e
; CERA: nombre 72
	defb 0bch,0bah,0adh,0beh,0dfh,048h,002h	; 0285
; CERRA: verbo 91
	defb 0bch,0bah,0adh,0adh,0beh,05bh,000h	; 028c
; CESTA: nombre 52
	defb 0bch,0bah,0ach,0abh,0beh,034h,002h	; 0293
; CESTO: nombre 52
	defb 0bch,0bah,0ach,0abh,0b0h,034h,002h	; 029a
; CHILA: nombre 64
	defb 0bch,0b7h,0b6h,0b3h,0beh,040h,002h	; 02a1
; CIERR: verbo 91
	defb 0bch,0b6h,0bah,0adh,0adh,05bh,000h	; 02a8
; CLAVA: verbo 64
	defb 0bch,0b3h,0beh,0a9h,0beh,040h,000h	; 02af
; CLAVO: verbo 64
	defb 0bch,0b3h,0beh,0a9h,0b0h,040h,000h	; 02b6
; COGE: verbo 75
	defb 0bch,0b0h,0b8h,0bah,0dfh,04bh,000h	; 02bd
; COGEL: verbo 75
	defb 0bch,0b0h,0b8h,0bah,0b3h,04bh,000h	; 02c4
; COGER: verbo 75
	defb 0bch,0b0h,0b8h,0bah,0adh,04bh,000h	; 02cb
; COJO: verbo 75
	defb 0bch,0b0h,0b5h,0b0h,0dfh,04bh,000h	; 02d2
; COME: verbo 70
	defb 0bch,0b0h,0b2h,0bah,0dfh,046h,000h	; 02d9
; COMEL: verbo 70
	defb 0bch,0b0h,0b2h,0bah,0b3h,046h,000h	; 02e0
; COMER: verbo 70
	defb 0bch,0b0h,0b2h,0bah,0adh,046h,000h	; 02e7
; COMET: verbo 70
	defb 0bch,0b0h,0b2h,0bah,0abh,046h,000h	; 02ee
; COMO: verbo 70
	defb 0bch,0b0h,0b2h,0b0h,0dfh,046h,000h	; 02f5
; CONDU: nombre 105
	defb 0bch,0b0h,0b1h,0bbh,0aah,069h,002h	; 02fc
; CONO: nombre 129
	defb 0bch,0b0h,0b1h,0b0h,0dfh,081h,002h	; 0303
; COPAL: nombre 102
	defb 0bch,0b0h,0afh,0beh,0b3h,066h,002h	; 030a
; CUÑA: nombre 114
	defb 0bch,0aah,0e4h,0beh,0dfh,072h,002h	; 0311
; CUBRE: verbo 57
	defb 0bch,0aah,0bdh,0adh,0bah,039h,000h	; 0318
; CUBRI: verbo 57
	defb 0bch,0aah,0bdh,0adh,0b6h,039h,000h	; 031f
; CUBRO: verbo 57
	defb 0bch,0aah,0bdh,0adh,0b0h,039h,000h	; 0326
; CUNA: nombre 114
	defb 0bch,0aah,0b1h,0beh,0dfh,072h,002h	; 032d
; DáRSE: verbo 66
	defb 0bbh,0eah,0adh,0ach,0bah,042h,000h	; 0334
; DáSEL: verbo 66
	defb 0bbh,0eah,0ach,0bah,0b3h,042h,000h	; 033b
; DáTIL: nombre 70
	defb 0bbh,0eah,0abh,0b6h,0b3h,046h,002h	; 0342
; DA: verbo 66
	defb 0bbh,0beh,0dfh,0dfh,0dfh,042h,000h	; 0349
; DALE: verbo 66
	defb 0bbh,0beh,0b3h,0bah,0dfh,042h,000h	; 0350
; DAR: verbo 66
	defb 0bbh,0beh,0adh,0dfh,0dfh,042h,000h	; 0357
; DARSE: verbo 66
	defb 0bbh,0beh,0adh,0ach,0bah,042h,000h	; 035e
; DASEL: verbo 66
	defb 0bbh,0beh,0ach,0bah,0b3h,042h,000h	; 0365
; DATIL: nombre 70
	defb 0bbh,0beh,0abh,0b6h,0b3h,046h,002h	; 036c
; DE: preposicion 4
	defb 0bbh,0bah,0dfh,0dfh,0dfh,004h,004h	; 0373
; DECIR: verbo 89
	defb 0bbh,0bah,0bch,0b6h,0adh,059h,000h	; 037a
; DEFEN: verbo 65
	defb 0bbh,0bah,0b9h,0bah,0b1h,041h,000h	; 0381
; DEFIé: verbo 65
	defb 0bbh,0bah,0b9h,0b6h,0e9h,041h,000h	; 0388
; DEFIE: verbo 65
	defb 0bbh,0bah,0b9h,0b6h,0bah,041h,000h	; 038f
; DEJA: verbo 76
	defb 0bbh,0bah,0b5h,0beh,0dfh,04ch,000h	; 0396
; DEJAL: verbo 76
	defb 0bbh,0bah,0b5h,0beh,0b3h,04ch,000h	; 039d
; DEJAR: verbo 76
	defb 0bbh,0bah,0b5h,0beh,0adh,04ch,000h	; 03a4
; DEJO: verbo 76
	defb 0bbh,0bah,0b5h,0b0h,0dfh,04ch,000h	; 03ab
; DEL: preposicion 4
	defb 0bbh,0bah,0b3h,0dfh,0dfh,004h,004h	; 03b2
; DENTR: preposicion 2
	defb 0bbh,0bah,0b1h,0abh,0adh,002h,004h	; 03b9
; DESCR: verbo 42
	defb 0bbh,0bah,0ach,0bch,0adh,02ah,000h	; 03c0
; DESCU: verbo 58
	defb 0bbh,0bah,0ach,0bch,0aah,03ah,000h	; 03c7
; DESTA: verbo 58
	defb 0bbh,0bah,0ach,0abh,0beh,03ah,000h	; 03ce
; DI: verbo 89
	defb 0bbh,0b6h,0dfh,0dfh,0dfh,059h,000h	; 03d5
; DIBUJ: verbo 46
	defb 0bbh,0b6h,0bdh,0aah,0b5h,02eh,000h	; 03dc
; DICES: verbo 89
	defb 0bbh,0b6h,0bch,0bah,0ach,059h,000h	; 03e3
; DICIE: verbo 89
	defb 0bbh,0b6h,0bch,0b6h,0bah,059h,000h	; 03ea
; DIGO: verbo 89
	defb 0bbh,0b6h,0b8h,0b0h,0dfh,059h,000h	; 03f1
; DIJE: verbo 89
	defb 0bbh,0b6h,0b5h,0bah,0dfh,059h,000h	; 03f8
; DILE: verbo 89
	defb 0bbh,0b6h,0b3h,0bah,0dfh,059h,000h	; 03ff
; DORMI: verbo 40
	defb 0bbh,0b0h,0adh,0b2h,0b6h,028h,000h	; 0406
; DOY: verbo 66
	defb 0bbh,0b0h,0a6h,0dfh,0dfh,042h,000h	; 040d
; E: nombre 3
	defb 0bah,0dfh,0dfh,0dfh,0dfh,003h,002h	; 0414
; ECHA: verbo 56
	defb 0bah,0bch,0b7h,0beh,0dfh,038h,000h	; 041b
; ECHAL: verbo 56
	defb 0bah,0bch,0b7h,0beh,0b3h,038h,000h	; 0422
; ECHAR: verbo 56
	defb 0bah,0bch,0b7h,0beh,0adh,038h,000h	; 0429
; ECHO: verbo 56
	defb 0bah,0bch,0b7h,0b0h,0dfh,038h,000h	; 0430
; EMPUJ: verbo 81
	defb 0bah,0b2h,0afh,0aah,0b5h,051h,000h	; 0437
; EN: preposicion 2
	defb 0bah,0b1h,0dfh,0dfh,0dfh,002h,004h	; 043e
; ENSAR: verbo 64
	defb 0bah,0b1h,0ach,0beh,0adh,040h,000h	; 0445
; ENTRA: nombre 11
	defb 0bah,0b1h,0abh,0adh,0beh,00bh,002h	; 044c
; ENTRO: nombre 11
	defb 0bah,0b1h,0abh,0adh,0b0h,00bh,002h	; 0453
; ESCAL: verbo 62
	defb 0bah,0ach,0bch,0beh,0b3h,03eh,000h	; 045a
; ESFER: nombre 54
	defb 0bah,0ach,0b9h,0bah,0adh,036h,002h	; 0461
; ESPAD: nombre 71
	defb 0bah,0ach,0afh,0beh,0bbh,047h,002h	; 0468
; ESPEJ: nombre 67
	defb 0bah,0ach,0afh,0bah,0b5h,043h,002h	; 046f
; ESPER: verbo 40
	defb 0bah,0ach,0afh,0bah,0adh,028h,000h	; 0476
; ESPIN: nombre 69
	defb 0bah,0ach,0afh,0b6h,0b1h,045h,002h	; 047d
; ESQUE: nombre 15
	defb 0bah,0ach,0aeh,0aah,0bah,00fh,002h	; 0484
; ESTAN: nombre 78
	defb 0bah,0ach,0abh,0beh,0b1h,04eh,002h	; 048b
; ESTE: nombre 3
	defb 0bah,0ach,0abh,0bah,0dfh,003h,002h	; 0492
; EX: verbo 44
	defb 0bah,0a7h,0dfh,0dfh,0dfh,02ch,000h	; 0499
; EXAMI: verbo 44
	defb 0bah,0a7h,0beh,0b2h,0b6h,02ch,000h	; 04a0
; F: verbo 43
	defb 0b9h,0dfh,0dfh,0dfh,0dfh,02bh,000h	; 04a7
; FILTR: nombre 79
	defb 0b9h,0b6h,0b3h,0abh,0adh,04fh,002h	; 04ae
; FIN: verbo 43
	defb 0b9h,0b6h,0b1h,0dfh,0dfh,02bh,000h	; 04b5
; FRASC: nombre 79
	defb 0b9h,0adh,0beh,0ach,0bch,04fh,002h	; 04bc
; FRUTA: nombre 75
	defb 0b9h,0adh,0aah,0abh,0beh,04bh,002h	; 04c3
; FRUTO: nombre 75
	defb 0b9h,0adh,0aah,0abh,0b0h,04bh,002h	; 04ca
; G: verbo 46
	defb 0b8h,0dfh,0dfh,0dfh,0dfh,02eh,000h	; 04d1
; GAS: nombre 110
	defb 0b8h,0beh,0ach,0dfh,0dfh,06eh,002h	; 04d8
; GIGAN: nombre 17
	defb 0b8h,0b6h,0b8h,0beh,0b1h,011h,002h	; 04df
; GIRA: verbo 82
	defb 0b8h,0b6h,0adh,0beh,0dfh,052h,000h	; 04e6
; GIRAL: verbo 82
	defb 0b8h,0b6h,0adh,0beh,0b3h,052h,000h	; 04ed
; GIRAR: verbo 82
	defb 0b8h,0b6h,0adh,0beh,0adh,052h,000h	; 04f4
; GIRO: verbo 82
	defb 0b8h,0b6h,0adh,0b0h,0dfh,052h,000h	; 04fb
; GOLPE: verbo 60
	defb 0b8h,0b0h,0b3h,0afh,0bah,03ch,000h	; 0502
; GRáFI: verbo 46
	defb 0b8h,0adh,0eah,0b9h,0b6h,02eh,000h	; 0509
; GRABA: verbo 85
	defb 0b8h,0adh,0beh,0bdh,0beh,055h,000h	; 0510
; GRABO: verbo 85
	defb 0b8h,0adh,0beh,0bdh,0b0h,055h,000h	; 0517
; GRAFI: verbo 46
	defb 0b8h,0adh,0beh,0b9h,0b6h,02eh,000h	; 051e
; HABLA: verbo 89
	defb 0b7h,0beh,0bdh,0b3h,0beh,059h,000h	; 0525
; HACER: verbo 87
	defb 0b7h,0beh,0bch,0bah,0adh,057h,000h	; 052c
; HAGO: verbo 87
	defb 0b7h,0beh,0b8h,0b0h,0dfh,057h,000h	; 0533
; HAZ: verbo 87
	defb 0b7h,0beh,0a5h,0dfh,0dfh,057h,000h	; 053a
; HIELO: nombre 116
	defb 0b7h,0b6h,0bah,0b3h,0b0h,074h,002h	; 0541
; HONGO: nombre 55
	defb 0b7h,0b0h,0b1h,0b8h,0b0h,037h,002h	; 0548
; HUITZ: nombre 20
	defb 0b7h,0aah,0b6h,0abh,0a5h,014h,002h	; 054f
; HUMO: nombre 101
	defb 0b7h,0aah,0b2h,0b0h,0dfh,065h,002h	; 0556
; I: verbo 41
	defb 0b6h,0dfh,0dfh,0dfh,0dfh,029h,000h	; 055d
; INTEL: nombre 174
	defb 0b6h,0b1h,0abh,0bah,0b3h,0aeh,002h	; 0564
; INTRO: verbo 73
	defb 0b6h,0b1h,0abh,0adh,0b0h,049h,000h	; 056b
; INVEN: verbo 41
	defb 0b6h,0b1h,0a9h,0bah,0b1h,029h,000h	; 0572
; JARRA: nombre 73
	defb 0b5h,0beh,0adh,0adh,0beh,049h,002h	; 0579
; KAPPO: nombre 127
	defb 0b4h,0beh,0afh,0afh,0b0h,07fh,002h	; 0580
; KUILL: nombre 19
	defb 0b4h,0aah,0b6h,0b3h,0b3h,013h,002h	; 0587
; LíQUI: nombre 80
	defb 0b3h,0e8h,0aeh,0aah,0b6h,050h,002h	; 058e
; L: verbo 42
	defb 0b3h,0dfh,0dfh,0dfh,0dfh,02ah,000h	; 0595
; LAGO: nombre 117
	defb 0b3h,0beh,0b8h,0b0h,0dfh,075h,002h	; 059c
; LAGUN: nombre 117
	defb 0b3h,0beh,0b8h,0aah,0b1h,075h,002h	; 05a3
; LANZA: verbo 77
	defb 0b3h,0beh,0b1h,0a5h,0beh,04dh,000h	; 05aa
; LANZO: verbo 77
	defb 0b3h,0beh,0b1h,0a5h,0b0h,04dh,000h	; 05b1
; LEE: verbo 44
	defb 0b3h,0bah,0bah,0dfh,0dfh,02ch,000h	; 05b8
; LEELA: verbo 44
	defb 0b3h,0bah,0bah,0b3h,0beh,02ch,000h	; 05bf
; LEELO: verbo 44
	defb 0b3h,0bah,0bah,0b3h,0b0h,02ch,000h	; 05c6
; LEER: verbo 44
	defb 0b3h,0bah,0bah,0adh,0dfh,02ch,000h	; 05cd
; LEERL: verbo 44
	defb 0b3h,0bah,0bah,0adh,0b3h,02ch,000h	; 05d4
; LEO: verbo 44
	defb 0b3h,0bah,0b0h,0dfh,0dfh,02ch,000h	; 05db
; LEVAN: verbo 81
	defb 0b3h,0bah,0a9h,0beh,0b1h,051h,000h	; 05e2
; LIBRO: nombre 66
	defb 0b3h,0b6h,0bdh,0adh,0b0h,042h,002h	; 05e9
; LIQUI: nombre 80
	defb 0b3h,0b6h,0aeh,0aah,0b6h,050h,002h	; 05f0
; LLAVE: nombre 77
	defb 0b3h,0b3h,0beh,0a9h,0bah,04dh,002h	; 05f7
; LLENA: verbo 55
	defb 0b3h,0b3h,0bah,0b1h,0beh,037h,000h	; 05fe
; LLENO: verbo 55
	defb 0b3h,0b3h,0bah,0b1h,0b0h,037h,000h	; 0605
; LOAD: verbo 86
	defb 0b3h,0b0h,0beh,0bbh,0dfh,056h,000h	; 060c
; LOSA: nombre 112
	defb 0b3h,0b0h,0ach,0beh,0dfh,070h,002h	; 0613
; LR: verbo 52
	defb 0b3h,0adh,0dfh,0dfh,0dfh,034h,000h	; 061a
; LUCHA: verbo 65
	defb 0b3h,0aah,0bch,0b7h,0beh,041h,000h	; 0621
; LUCHO: verbo 65
	defb 0b3h,0aah,0bch,0b7h,0b0h,041h,000h	; 0628
; LUEGO: conjuncion 2
	defb 0b3h,0aah,0bah,0b8h,0b0h,002h,005h	; 062f
; MáSCA: nombre 74
	defb 0b2h,0eah,0ach,0bch,0beh,04ah,002h	; 0636
; MáTAL: verbo 65
	defb 0b2h,0eah,0abh,0beh,0b3h,041h,000h	; 063d
; M: verbo 42
	defb 0b2h,0dfh,0dfh,0dfh,0dfh,02ah,000h	; 0644
; MANO: nombre 124
	defb 0b2h,0beh,0b1h,0b0h,0dfh,07ch,002h	; 064b
; MASCA: nombre 74
	defb 0b2h,0beh,0ach,0bch,0beh,04ah,002h	; 0652
; MATA: verbo 65
	defb 0b2h,0beh,0abh,0beh,0dfh,041h,000h	; 0659
; MATAL: verbo 65
	defb 0b2h,0beh,0abh,0beh,0b3h,041h,000h	; 0660
; MATAR: verbo 65
	defb 0b2h,0beh,0abh,0beh,0adh,041h,000h	; 0667
; MATO: verbo 65
	defb 0b2h,0beh,0abh,0b0h,0dfh,041h,000h	; 066e
; MAZO: nombre 60
	defb 0b2h,0beh,0a5h,0b0h,0dfh,03ch,002h	; 0675
; METE: verbo 73
	defb 0b2h,0bah,0abh,0bah,0dfh,049h,000h	; 067c
; METEL: verbo 73
	defb 0b2h,0bah,0abh,0bah,0b3h,049h,000h	; 0683
; METER: verbo 73
	defb 0b2h,0bah,0abh,0bah,0adh,049h,000h	; 068a
; METO: verbo 73
	defb 0b2h,0bah,0abh,0b0h,0dfh,049h,000h	; 0691
; MIEL: nombre 73
	defb 0b2h,0b6h,0bah,0b3h,0dfh,049h,002h	; 0698
; MIRA: verbo 42
	defb 0b2h,0b6h,0adh,0beh,0dfh,02ah,000h	; 069f
; MIRAR: verbo 42
	defb 0b2h,0b6h,0adh,0beh,0adh,02ah,000h	; 06a6
; MIRO: verbo 42
	defb 0b2h,0b6h,0adh,0b0h,0dfh,02ah,000h	; 06ad
; MOVER: verbo 81
	defb 0b2h,0b0h,0a9h,0bah,0adh,051h,000h	; 06b4
; MUERT: nombre 128
	defb 0b2h,0aah,0bah,0adh,0abh,080h,002h	; 06bb
; MUEVE: verbo 81
	defb 0b2h,0aah,0bah,0a9h,0bah,051h,000h	; 06c2
; MUEVO: verbo 81
	defb 0b2h,0aah,0bah,0a9h,0b0h,051h,000h	; 06c9
; MURO: nombre 116
	defb 0b2h,0aah,0adh,0b0h,0dfh,074h,002h	; 06d0
; N: nombre 1
	defb 0b1h,0dfh,0dfh,0dfh,0dfh,001h,002h	; 06d7
; NADA: verbo 67
	defb 0b1h,0beh,0bbh,0beh,0dfh,043h,000h	; 06de
; NADAR: verbo 67
	defb 0b1h,0beh,0bbh,0beh,0adh,043h,000h	; 06e5
; NADO: verbo 67
	defb 0b1h,0beh,0bbh,0b0h,0dfh,043h,000h	; 06ec
; NE: nombre 5
	defb 0b1h,0bah,0dfh,0dfh,0dfh,005h,002h	; 06f3
; NICHO: nombre 78
	defb 0b1h,0b6h,0bch,0b7h,0b0h,04eh,002h	; 06fa
; NO: nombre 6
	defb 0b1h,0b0h,0dfh,0dfh,0dfh,006h,002h	; 0701
; NORES: nombre 5
	defb 0b1h,0b0h,0adh,0bah,0ach,005h,002h	; 0708
; NOROE: nombre 6
	defb 0b1h,0b0h,0adh,0b0h,0bah,006h,002h	; 070f
; NORTE: nombre 1
	defb 0b1h,0b0h,0adh,0abh,0bah,001h,002h	; 0716
; O: nombre 4
	defb 0b0h,0dfh,0dfh,0dfh,0dfh,004h,002h	; 071d
; OASIS: nombre 121
	defb 0b0h,0beh,0ach,0b6h,0ach,079h,002h	; 0724
; OCULT: verbo 57
	defb 0b0h,0bch,0aah,0b3h,0abh,039h,000h	; 072b
; OESTE: nombre 4
	defb 0b0h,0bah,0ach,0abh,0bah,004h,002h	; 0732
; OFF: adjetivo 50
	defb 0b0h,0b9h,0b9h,0dfh,0dfh,032h,003h	; 0739
; OIDOS: nombre 122
	defb 0b0h,0b6h,0bbh,0b0h,0ach,07ah,002h	; 0740
; OREJA: nombre 122
	defb 0b0h,0adh,0bah,0b5h,0beh,07ah,002h	; 0747
; PúA: nombre 69
	defb 0afh,0e6h,0beh,0dfh,0dfh,045h,002h	; 074e
; PúAS: nombre 69
	defb 0afh,0e6h,0beh,0ach,0dfh,045h,002h	; 0755
; P: nombre 251
	defb 0afh,0dfh,0dfh,0dfh,0dfh,0fbh,002h	; 075c
; PALME: nombre 119
	defb 0afh,0beh,0b3h,0b2h,0bah,077h,002h	; 0763
; PAPAS: nombre 156
	defb 0afh,0beh,0afh,0beh,0ach,09ch,002h	; 076a
; PARED: nombre 116
	defb 0afh,0beh,0adh,0bah,0bbh,074h,002h	; 0771
; PASA: verbo 59
	defb 0afh,0beh,0ach,0beh,0dfh,03bh,000h	; 0778
; PASAL: verbo 59
	defb 0afh,0beh,0ach,0beh,0b3h,03bh,000h	; 077f
; PASAR: verbo 59
	defb 0afh,0beh,0ach,0beh,0adh,03bh,000h	; 0786
; PASIL: nombre 104
	defb 0afh,0beh,0ach,0b6h,0b3h,068h,002h	; 078d
; PASO: verbo 59
	defb 0afh,0beh,0ach,0b0h,0dfh,03bh,000h	; 0794
; PASTA: nombre 102
	defb 0afh,0beh,0ach,0abh,0beh,066h,002h	; 079b
; PIEDR: nombre 123
	defb 0afh,0b6h,0bah,0bbh,0adh,07bh,002h	; 07a2
; PINCH: nombre 69
	defb 0afh,0b6h,0b1h,0bch,0b7h,045h,002h	; 07a9
; PISA: verbo 60
	defb 0afh,0b6h,0ach,0beh,0dfh,03ch,000h	; 07b0
; PISAL: verbo 60
	defb 0afh,0b6h,0ach,0beh,0b3h,03ch,000h	; 07b7
; PISAR: verbo 60
	defb 0afh,0b6h,0ach,0beh,0adh,03ch,000h	; 07be
; PISO: verbo 60
	defb 0afh,0b6h,0ach,0b0h,0dfh,03ch,000h	; 07c5
; PON: verbo 71
	defb 0afh,0b0h,0b1h,0dfh,0dfh,047h,000h	; 07cc
; PONER: verbo 71
	defb 0afh,0b0h,0b1h,0bah,0adh,047h,000h	; 07d3
; PONGO: verbo 71
	defb 0afh,0b0h,0b1h,0b8h,0b0h,047h,000h	; 07da
; PONLA: verbo 71
	defb 0afh,0b0h,0b1h,0b3h,0beh,047h,000h	; 07e1
; PONLO: verbo 71
	defb 0afh,0b0h,0b1h,0b3h,0b0h,047h,000h	; 07e8
; PONTE: verbo 71
	defb 0afh,0b0h,0b1h,0abh,0bah,047h,000h	; 07ef
; POPOL: nombre 63
	defb 0afh,0b0h,0afh,0b0h,0b3h,03fh,002h	; 07f6
; POR: preposicion 3
	defb 0afh,0b0h,0adh,0dfh,0dfh,003h,004h	; 07fd
; PORRA: nombre 59
	defb 0afh,0b0h,0adh,0adh,0beh,03bh,002h	; 0804
; PREGU: verbo 89
	defb 0afh,0adh,0bah,0b8h,0aah,059h,000h	; 080b
; PUÑAD: nombre 69
	defb 0afh,0aah,0e4h,0beh,0bbh,045h,002h	; 0812
; PUA: nombre 69
	defb 0afh,0aah,0beh,0dfh,0dfh,045h,002h	; 0819
; PUAS: nombre 69
	defb 0afh,0aah,0beh,0ach,0dfh,045h,002h	; 0820
; PUERT: nombre 111
	defb 0afh,0aah,0bah,0adh,0abh,06fh,002h	; 0827
; PUNAD: nombre 69
	defb 0afh,0aah,0b1h,0beh,0bbh,045h,002h	; 082e
; QUITA: verbo 72
	defb 0aeh,0aah,0b6h,0abh,0beh,048h,000h	; 0835
; QUITO: verbo 72
	defb 0aeh,0aah,0b6h,0abh,0b0h,048h,000h	; 083c
; R: verbo 42
	defb 0adh,0dfh,0dfh,0dfh,0dfh,02ah,000h	; 0843
; RACIM: nombre 70
	defb 0adh,0beh,0bch,0b6h,0b2h,046h,002h	; 084a
; RAM: nombre 176
	defb 0adh,0beh,0b2h,0dfh,0dfh,0b0h,002h	; 0851
; RAMPA: nombre 126
	defb 0adh,0beh,0b2h,0afh,0beh,07eh,002h	; 0858
; RANUR: nombre 103
	defb 0adh,0beh,0b1h,0aah,0adh,067h,002h	; 085f
; REDES: verbo 42
	defb 0adh,0bah,0bbh,0bah,0ach,02ah,000h	; 0866
; RENDI: verbo 43
	defb 0adh,0bah,0b1h,0bbh,0b6h,02bh,000h	; 086d
; RICO: verbo 92
	defb 0adh,0b6h,0bch,0b0h,0dfh,05ch,000h	; 0874
; RINDE: verbo 43
	defb 0adh,0b6h,0b1h,0bbh,0bah,02bh,000h	; 087b
; RINDO: verbo 43
	defb 0adh,0b6h,0b1h,0bbh,0b0h,02bh,000h	; 0882
; RL: verbo 52
	defb 0adh,0b3h,0dfh,0dfh,0dfh,034h,000h	; 0889
; ROCA: nombre 123
	defb 0adh,0b0h,0bch,0beh,0dfh,07bh,002h	; 0890
; ROCAS: nombre 123
	defb 0adh,0b0h,0bch,0beh,0ach,07bh,002h	; 0897
; ROMPE: verbo 83
	defb 0adh,0b0h,0b2h,0afh,0bah,053h,000h	; 089e
; ROMPO: verbo 83
	defb 0adh,0b0h,0b2h,0afh,0b0h,053h,000h	; 08a5
; ROSA: nombre 68
	defb 0adh,0b0h,0ach,0beh,0dfh,044h,002h	; 08ac
; ROSAS: nombre 68
	defb 0adh,0b0h,0ach,0beh,0ach,044h,002h	; 08b3
; RS: verbo 51
	defb 0adh,0ach,0dfh,0dfh,0dfh,033h,000h	; 08ba
; Sí: nombre 48
	defb 0ach,0e8h,0dfh,0dfh,0dfh,030h,002h	; 08c1
; S: nombre 2
	defb 0ach,0dfh,0dfh,0dfh,0dfh,002h,002h	; 08c8
; SACA: verbo 74
	defb 0ach,0beh,0bch,0beh,0dfh,04ah,000h	; 08cf
; SACAL: verbo 74
	defb 0ach,0beh,0bch,0beh,0b3h,04ah,000h	; 08d6
; SACAR: verbo 74
	defb 0ach,0beh,0bch,0beh,0adh,04ah,000h	; 08dd
; SACER: nombre 100
	defb 0ach,0beh,0bch,0bah,0adh,064h,002h	; 08e4
; SACO: verbo 74
	defb 0ach,0beh,0bch,0b0h,0dfh,04ah,000h	; 08eb
; SACUD: verbo 81
	defb 0ach,0beh,0bch,0aah,0bbh,051h,000h	; 08f2
; SAL: nombre 12
	defb 0ach,0beh,0b3h,0dfh,0dfh,00ch,002h	; 08f9
; SALGO: nombre 12
	defb 0ach,0beh,0b3h,0b8h,0b0h,00ch,002h	; 0900
; SALID: verbo 50
	defb 0ach,0beh,0b3h,0b6h,0bbh,032h,000h	; 0907
; SALIR: nombre 12
	defb 0ach,0beh,0b3h,0b6h,0adh,00ch,002h	; 090e
; SALTA: nombre 13
	defb 0ach,0beh,0b3h,0abh,0beh,00dh,002h	; 0915
; SALTO: nombre 13
	defb 0ach,0beh,0b3h,0abh,0b0h,00dh,002h	; 091c
; SAVE: verbo 85
	defb 0ach,0beh,0a9h,0bah,0dfh,055h,000h	; 0923
; SEÑOR: nombre 66
	defb 0ach,0bah,0e4h,0b0h,0adh,042h,002h	; 092a
; SE: nombre 7
	defb 0ach,0bah,0dfh,0dfh,0dfh,007h,002h	; 0931
; SEGUI: verbo 63
	defb 0ach,0bah,0b8h,0aah,0b6h,03fh,000h	; 0938
; SENOR: nombre 66
	defb 0ach,0bah,0b1h,0b0h,0adh,042h,002h	; 093f
; SI: nombre 48
	defb 0ach,0b6h,0dfh,0dfh,0dfh,030h,002h	; 0946
; SIGO: verbo 63
	defb 0ach,0b6h,0b8h,0b0h,0dfh,03fh,000h	; 094d
; SIGUE: verbo 63
	defb 0ach,0b6h,0b8h,0aah,0bah,03fh,000h	; 0954
; SIPAC: nombre 17
	defb 0ach,0b6h,0afh,0beh,0bch,011h,002h	; 095b
; SO: nombre 8
	defb 0ach,0b0h,0dfh,0dfh,0dfh,008h,002h	; 0962
; SOBRE: preposicion 2
	defb 0ach,0b0h,0bdh,0adh,0bah,002h,004h	; 0969
; SOL: nombre 115
	defb 0ach,0b0h,0b3h,0dfh,0dfh,073h,002h	; 0970
; SOLTA: verbo 76
	defb 0ach,0b0h,0b3h,0abh,0beh,04ch,000h	; 0977
; SOMBR: nombre 16
	defb 0ach,0b0h,0b2h,0bdh,0adh,010h,002h	; 097e
; SOPOR: nombre 50
	defb 0ach,0b0h,0afh,0b0h,0adh,032h,002h	; 0985
; SR: verbo 51
	defb 0ach,0adh,0dfh,0dfh,0dfh,033h,000h	; 098c
; SUBE: nombre 9
	defb 0ach,0aah,0bdh,0bah,0dfh,009h,002h	; 0993
; SUBIR: nombre 9
	defb 0ach,0aah,0bdh,0b6h,0adh,009h,002h	; 099a
; SUBO: nombre 9
	defb 0ach,0aah,0bdh,0b0h,0dfh,009h,002h	; 09a1
; SUELO: nombre 108
	defb 0ach,0aah,0bah,0b3h,0b0h,06ch,002h	; 09a8
; SUELT: verbo 76
	defb 0ach,0aah,0bah,0b3h,0abh,04ch,000h	; 09af
; SUR: nombre 2
	defb 0ach,0aah,0adh,0dfh,0dfh,002h,002h	; 09b6
; SURES: nombre 7
	defb 0ach,0aah,0adh,0bah,0ach,007h,002h	; 09bd
; SUROE: nombre 8
	defb 0ach,0aah,0adh,0b0h,0bah,008h,002h	; 09c4
; TíRAL: verbo 77
	defb 0abh,0e8h,0adh,0beh,0b3h,04dh,000h	; 09cb
; T: verbo 47
	defb 0abh,0dfh,0dfh,0dfh,0dfh,02fh,000h	; 09d2
; TAPóN: nombre 72
	defb 0abh,0beh,0afh,0e7h,0b1h,048h,002h	; 09d9
; TAPA: verbo 57
	defb 0abh,0beh,0afh,0beh,0dfh,039h,000h	; 09e0
; TAPAL: verbo 57
	defb 0abh,0beh,0afh,0beh,0b3h,039h,000h	; 09e7
; TAPAR: verbo 57
	defb 0abh,0beh,0afh,0beh,0adh,039h,000h	; 09ee
; TAPO: verbo 57
	defb 0abh,0beh,0afh,0b0h,0dfh,039h,000h	; 09f5
; TAPON: nombre 72
	defb 0abh,0beh,0afh,0b0h,0b1h,048h,002h	; 09fc
; TEN: verbo 61
	defb 0abh,0bah,0b1h,0dfh,0dfh,03dh,000h	; 0a03
; TERMI: verbo 43
	defb 0abh,0bah,0adh,0b2h,0b6h,02bh,000h	; 0a0a
; TEXTO: verbo 47
	defb 0abh,0bah,0a7h,0abh,0b0h,02fh,000h	; 0a11
; TEZCA: nombre 16
	defb 0abh,0bah,0a5h,0bch,0beh,010h,002h	; 0a18
; TIRA: verbo 77
	defb 0abh,0b6h,0adh,0beh,0dfh,04dh,000h	; 0a1f
; TIRAL: verbo 77
	defb 0abh,0b6h,0adh,0beh,0b3h,04dh,000h	; 0a26
; TIRAR: verbo 77
	defb 0abh,0b6h,0adh,0beh,0adh,04dh,000h	; 0a2d
; TIRO: verbo 77
	defb 0abh,0b6h,0adh,0b0h,0dfh,04dh,000h	; 0a34
; TOCA: verbo 61
	defb 0abh,0b0h,0bch,0beh,0dfh,03dh,000h	; 0a3b
; TOCAL: verbo 61
	defb 0abh,0b0h,0bch,0beh,0b3h,03dh,000h	; 0a42
; TOCAR: verbo 61
	defb 0abh,0b0h,0bch,0beh,0adh,03dh,000h	; 0a49
; TOCO: verbo 61
	defb 0abh,0b0h,0bch,0b0h,0dfh,03dh,000h	; 0a50
; TODO: nombre 49
	defb 0abh,0b0h,0bbh,0b0h,0dfh,031h,002h	; 0a57
; TOMA: verbo 61
	defb 0abh,0b0h,0b2h,0beh,0dfh,03dh,000h	; 0a5e
; TRAVé: preposicion 3
	defb 0abh,0adh,0beh,0a9h,0e9h,003h,004h	; 0a65
; TRAVE: preposicion 3
	defb 0abh,0adh,0beh,0a9h,0bah,003h,004h	; 0a6c
; TREPA: verbo 62
	defb 0abh,0adh,0bah,0afh,0beh,03eh,000h	; 0a73
; TRONC: nombre 56
	defb 0abh,0adh,0b0h,0b1h,0bch,038h,002h	; 0a7a
; UNTA: verbo 68
	defb 0aah,0b1h,0abh,0beh,0dfh,044h,000h	; 0a81
; UNTAL: verbo 68
	defb 0aah,0b1h,0abh,0beh,0b3h,044h,000h	; 0a88
; UNTAR: verbo 68
	defb 0aah,0b1h,0abh,0beh,0adh,044h,000h	; 0a8f
; UNTO: verbo 68
	defb 0aah,0b1h,0abh,0b0h,0dfh,044h,000h	; 0a96
; URNA: nombre 76
	defb 0aah,0adh,0b1h,0beh,0dfh,04ch,002h	; 0a9d
; V: verbo 250
	defb 0a9h,0dfh,0dfh,0dfh,0dfh,0fah,000h	; 0aa4
; VACIA: verbo 54
	defb 0a9h,0beh,0bch,0b6h,0beh,036h,000h	; 0aab
; VACIO: verbo 54
	defb 0a9h,0beh,0bch,0b6h,0b0h,036h,000h	; 0ab2
; VALE: nombre 48
	defb 0a9h,0beh,0b3h,0bah,0dfh,030h,002h	; 0ab9
; VASIJ: nombre 61
	defb 0a9h,0beh,0ach,0b6h,0b5h,03dh,002h	; 0ac0
; VERTE: verbo 56
	defb 0a9h,0bah,0adh,0abh,0bah,038h,000h	; 0ac7
; VETA: nombre 107
	defb 0a9h,0bah,0abh,0beh,0dfh,06bh,002h	; 0ace
; VIERT: verbo 56
	defb 0a9h,0b6h,0bah,0adh,0abh,038h,000h	; 0ad5
; WOHO: verbo 48
	defb 0a8h,0b0h,0b7h,0b0h,0dfh,030h,000h	; 0adc
; X: verbo 50
	defb 0a7h,0dfh,0dfh,0dfh,0dfh,032h,000h	; 0ae3
; XIUTE: nombre 18
	defb 0a7h,0b6h,0aah,0abh,0bah,012h,002h	; 0aea
; Y: conjuncion 2
	defb 0a6h,0dfh,0dfh,0dfh,0dfh,002h,005h	; 0af1
; YUM: nombre 15
	defb 0a6h,0aah,0b2h,0dfh,0dfh,00fh,002h	; 0af8
; fin del vocabulario
	defb 000h	; 0aff

; ===== LOS 128 TROZOS DE TEXTO QUE SE REPITEN: el bit 7 marca la ultima letra =====
DATA_trozos:
; el primero esta vacio
	defb 0ffh	; 0b00
; 128: "*****"
	defb 02ah,02ah,02ah,02ah,0aah	; 0b01
; 129: " que "
	defb 020h,071h,075h,065h,0a0h	; 0b06
; 130: " por "
	defb 020h,070h,06fh,072h,0a0h	; 0b0b
; 131: " una "
	defb 020h,075h,06eh,061h,0a0h	; 0b10
; 132: " de l"
	defb 020h,064h,065h,020h,0ech	; 0b15
; 133: " del "
	defb 020h,064h,065h,06ch,0a0h	; 0b1a
; 134: "     "
	defb 020h,020h,020h,020h,0a0h	; 0b1f
; 135: " con "
	defb 020h,063h,06fh,06eh,0a0h	; 0b24
; 136: "edes "
	defb 065h,064h,065h,073h,0a0h	; 0b29
; 137: " pasa"
	defb 020h,070h,061h,073h,0e1h	; 0b2e
; 138: "Oeste"
	defb 04fh,065h,073h,074h,0e5h	; 0b33
; 139: "acia "
	defb 061h,063h,069h,061h,0a0h	; 0b38
; 140: "tiene"
	defb 074h,069h,065h,06eh,0e5h	; 0b3d
; 141: " está"
	defb 020h,065h,073h,074h,095h	; 0b42
; 142: "o de "
	defb 06fh,020h,064h,065h,0a0h	; 0b47
; 143: "====="
	defb 03dh,03dh,03dh,03dh,0bdh	; 0b4c
; 144: "a la "
	defb 061h,020h,06ch,061h,0a0h	; 0b51
; 145: "s de "
	defb 073h,020h,064h,065h,0a0h	; 0b56
; 146: " se "
	defb 020h,073h,065h,0a0h	; 0b5b
; 147: " un "
	defb 020h,075h,06eh,0a0h	; 0b5f
; 148: " al "
	defb 020h,061h,06ch,0a0h	; 0b63
; 149: " en "
	defb 020h,065h,06eh,0a0h	; 0b67
; 150: " la "
	defb 020h,06ch,061h,0a0h	; 0b6b
; 151: " par"
	defb 020h,070h,061h,0f2h	; 0b6f
; 152: " el "
	defb 020h,065h,06ch,0a0h	; 0b73
; 153: " est"
	defb 020h,065h,073h,0f4h	; 0b77
; 154: " de "
	defb 020h,064h,065h,0a0h	; 0b7b
; 155: "ente"
	defb 065h,06eh,074h,0e5h	; 0b7f
; 156: " te "
	defb 020h,074h,065h,0a0h	; 0b83
; 157: "uert"
	defb 075h,065h,072h,0f4h	; 0b87
; 158: "as "
	defb 061h,073h,0a0h	; 0b8b
; 159: "ado"
	defb 061h,064h,0efh	; 0b8e
; 160: " y "
	defb 020h,079h,0a0h	; 0b91
; 161: "os "
	defb 06fh,073h,0a0h	; 0b94
; 162: "Est"
	defb 045h,073h,0f4h	; 0b97
; 163: "es "
	defb 065h,073h,0a0h	; 0b9a
; 164: "ada"
	defb 061h,064h,0e1h	; 0b9d
; 165: "a c"
	defb 061h,020h,0e3h	; 0ba0
; 166: "ndo"
	defb 06eh,064h,0efh	; 0ba3
; 167: "des"
	defb 064h,065h,0f3h	; 0ba6
; 168: "El "
	defb 045h,06ch,0a0h	; 0ba9
; 169: "el "
	defb 065h,06ch,0a0h	; 0bac
; 170: "nte"
	defb 06eh,074h,0e5h	; 0baf
; 171: " ha"
	defb 020h,068h,0e1h	; 0bb2
; 172: "a "
	defb 061h,0a0h	; 0bb5
; 173: "o "
	defb 06fh,0a0h	; 0bb7
; 174: "er"
	defb 065h,0f2h	; 0bb9
; 175: "e "
	defb 065h,0a0h	; 0bbb
; 176: "es"
	defb 065h,0f3h	; 0bbd
; 177: "en"
	defb 065h,0eeh	; 0bbf
; 178: "al"
	defb 061h,0ech	; 0bc1
; 179: "as"
	defb 061h,0f3h	; 0bc3
; 180: "ar"
	defb 061h,0f2h	; 0bc5
; 181: "an"
	defb 061h,0eeh	; 0bc7
; 182: "or"
	defb 06fh,0f2h	; 0bc9
; 183: "on"
	defb 06fh,0eeh	; 0bcb
; 184: "tr"
	defb 074h,0f2h	; 0bcd
; 185: "os"
	defb 06fh,0f3h	; 0bcf
; 186: ", "
	defb 02ch,0a0h	; 0bd1
; 187: "el"
	defb 065h,0ech	; 0bd3
; 188: "ci"
	defb 063h,0e9h	; 0bd5
; 189: "ur"
	defb 075h,0f2h	; 0bd7
; 190: "id"
	defb 069h,0e4h	; 0bd9
; 191: "ta"
	defb 074h,0e1h	; 0bdb
; 192: ". "
	defb 02eh,0a0h	; 0bdd
; 193: "in"
	defb 069h,0eeh	; 0bdf
; 194: "ca"
	defb 063h,0e1h	; 0be1
; 195: "re"
	defb 072h,0e5h	; 0be3
; 196: "o."
	defb 06fh,0aeh	; 0be5
; 197: "su"
	defb 073h,0f5h	; 0be7
; 198: "ol"
	defb 06fh,0ech	; 0be9
; 199: "de"
	defb 064h,0e5h	; 0beb
; 200: "di"
	defb 064h,0e9h	; 0bed
; 201: "a."
	defb 061h,0aeh	; 0bef
; 202: "te"
	defb 074h,0e5h	; 0bf1
; 203: "un"
	defb 075h,0eeh	; 0bf3
; 204: "qu"
	defb 071h,0f5h	; 0bf5
; 205: "ag"
	defb 061h,0e7h	; 0bf7
; 206: "ri"
	defb 072h,0e9h	; 0bf9
; 207: "to"
	defb 074h,0efh	; 0bfb
; 208: "mp"
	defb 06dh,0f0h	; 0bfd
; 209: "ti"
	defb 074h,0e9h	; 0bff
; 210: "cu"
	defb 063h,0f5h	; 0c01
; 211: "ba"
	defb 062h,0e1h	; 0c03
; 212: "br"
	defb 062h,0f2h	; 0c05
; 213: ".."
	defb 02eh,0aeh	; 0c07
; 214: "s "
	defb 073h,0a0h	; 0c09
; 215: "ll"
	defb 06ch,0ech	; 0c0b
; 216: "co"
	defb 063h,0efh	; 0c0d
; 217: "pu"
	defb 070h,0f5h	; 0c0f
; 218: "ac"
	defb 061h,0e3h	; 0c11
; 219: "um"
	defb 075h,0edh	; 0c13
; 220: "ón"
	defb 018h,0eeh	; 0c15
; 221: "ma"
	defb 06dh,0e1h	; 0c17
; 222: "ch"
	defb 063h,0e8h	; 0c19
; 223: "lo"
	defb 06ch,0efh	; 0c1b
; 224: "bi"
	defb 062h,0e9h	; 0c1d
; 225: "mi"
	defb 06dh,0e9h	; 0c1f
; 226: "si"
	defb 073h,0e9h	; 0c21
; 227: "y "
	defb 079h,0a0h	; 0c23
; 228: "ra"
	defb 072h,0e1h	; 0c25
; 229: "av"
	defb 061h,0f6h	; 0c27
; 230: "ed"
	defb 065h,0e4h	; 0c29
; 231: "ro"
	defb 072h,0efh	; 0c2b
; 232: "tu"
	defb 074h,0f5h	; 0c2d
; 233: "li"
	defb 06ch,0e9h	; 0c2f
; 234: " v"
	defb 020h,0f6h	; 0c31
; 235: "so"
	defb 073h,0efh	; 0c33
; 236: "ec"
	defb 065h,0e3h	; 0c35
; 237: "po"
	defb 070h,0efh	; 0c37
; 238: "la"
	defb 06ch,0e1h	; 0c39
; 239: "pe"
	defb 070h,0e5h	; 0c3b
; 240: "ám"
	defb 015h,0edh	; 0c3d
; 241: "l "
	defb 06ch,0a0h	; 0c3f
; 242: "om"
	defb 06fh,0edh	; 0c41
; 243: "e."
	defb 065h,0aeh	; 0c43
; 244: "n "
	defb 06eh,0a0h	; 0c45
; 245: "st"
	defb 073h,0f4h	; 0c47
; 246: "gu"
	defb 067h,0f5h	; 0c49
; 247: "ic"
	defb 069h,0e3h	; 0c4b
; 248: "ex"
	defb 065h,0f8h	; 0c4d
; 249: "ás"
	defb 015h,0f3h	; 0c4f
; 250: "ir"
	defb 069h,0f2h	; 0c51
; 251: "ja"
	defb 06ah,0e1h	; 0c53
; 252: "gr"
	defb 067h,0f2h	; 0c55
; 253: "et"
	defb 065h,0f4h	; 0c57
; 254: " l"
	defb 020h,0ech	; 0c59
; 255: "am"
	defb 061h,0edh	; 0c5b

; ===== LOS MENSAJES DEL SISTEMA: los textos, con los bits al reves =====
DATA_mensajes_del_sistema_0:
; sistema 0: Estás a oscuras. No ves nada.
	defb 0bah,08ch,08bh,0eah,08ch,0dfh,09eh,0dfh,090h,08ch,09ch,08ah,08dh,09eh,08ch,0d1h	; 0c5d
	defb 0dfh,0b1h,090h,0dfh,089h,09ah,08ch,0dfh,091h,09eh,09bh,09eh,0d1h,0f5h	; 0c6d
; sistema 1: También puedes ver 
	defb 0abh,09eh,092h,09dh,096h,0e9h,091h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,089h	; 0c7b
	defb 09ah,08dh,0dfh,0f5h	; 0c8b
; sistema 2: 
	defb 0f5h	; 0c8f
; sistema 3: ir al 
	defb 096h,08dh,0dfh,09eh,093h,0dfh,0f5h	; 0c90
; sistema 4: te dice: "
	defb 08bh,09ah,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0f5h	; 0c97
; sistema 5: Oscuro.
	defb 0b0h,08ch,09ch,08ah,08dh,090h,0d1h,0f5h	; 0ca2
; sistema 6: No es necesario en esta aventura. / 
	defb 0b1h,090h,0dfh,09ah,08ch,0dfh,091h,09ah,09ch,09ah,08ch,09eh,08dh,096h,090h,0dfh	; 0caa
	defb 09ah,091h,0dfh,09ah,08ch,08bh,09eh,0dfh,09eh,089h,09ah,091h,08bh,08ah,08dh,09eh	; 0cba
	defb 0d1h,0f2h,0f5h	; 0cca
; sistema 7: No puedes 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,0f5h	; 0ccd
; sistema 8: No puedes hacerlo. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,097h,09eh,09ch,09ah,08dh,093h	; 0cd8
	defb 090h,0d1h,0f2h,0f5h	; 0ce8
; sistema 9: Tienes 
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,0f5h	; 0cec
; sistema 10: No tienes nada. / 
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,091h,09eh,09bh,09eh,0d1h,0f2h	; 0cf4
	defb 0f5h	; 0d04
; sistema 11: Tienes puesto 
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,08fh,08ah,09ah,08ch,08bh,090h,0dfh,0f5h	; 0d05
; sistema 12: ? (Si/No)
	defb 0c0h,0dfh,0d7h,0ach,096h,0d0h,0b1h,090h,0d6h,0f5h	; 0d14
; sistema 13: / ¿Lo intentas otra vez? (Si/No)
	defb 0f2h,0edh,0b3h,090h,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,08ch,0dfh,090h,08bh	; 0d1e
	defb 08dh,09eh,0dfh,089h,09ah,085h,0c0h,0dfh,0d7h,0ach,096h,0d0h,0b1h,090h,0d6h,0f5h	; 0d2e
; sistema 14: 
	defb 0f5h	; 0d3e
; sistema 15: Vale. / 
	defb 0a9h,09eh,093h,09ah,0d1h,0f2h,0f5h	; 0d3f
; sistema 16: 
	defb 0f5h	; 0d46
; sistema 17: Turno: 
	defb 0abh,08ah,08dh,091h,090h,0c5h,0dfh,0f5h	; 0d47
; sistema 18: ¿Estás seguro
	defb 0edh,0bah,08ch,08bh,0eah,08ch,0dfh,08ch,09ah,098h,08ah,08dh,090h,0f5h	; 0d4f
; sistema 19: 
	defb 0f5h	; 0d5d
; sistema 20: 
	defb 0f5h	; 0d5e
; sistema 21: Mueres envenenado. / 
	defb 0b2h,08ah,09ah,08dh,09ah,08ch,0dfh,09ah,091h,089h,09ah,091h,09ah,091h,09eh,09bh	; 0d5f
	defb 090h,0d1h,0f2h,0f5h	; 0d6f
; sistema 22: 
	defb 0f5h	; 0d73
; sistema 23: No lo llevas puesto. / 
	defb 0b1h,090h,0dfh,093h,090h,0dfh,093h,093h,09ah,089h,09eh,08ch,0dfh,08fh,08ah,09ah	; 0d74
	defb 08ch,08bh,090h,0d1h,0f2h,0f5h	; 0d84
; sistema 24: No puedes. Llevas _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0d1h,0dfh,0b3h,093h,09ah,089h,09eh	; 0d8a
	defb 08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0d9a
; sistema 25: Ya tienes _. / 
	defb 0a6h,09eh,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0da0
; sistema 26: ¡No está a tu alcance! / 
	defb 0eeh,0b1h,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09eh,0dfh,08bh,08ah,0dfh,09eh,093h	; 0dae
	defb 09ch,09eh,091h,09ch,09ah,0deh,0f2h,0f5h	; 0dbe
; sistema 27: Llevas tantas cosas que _ se te escapa de las manos. / 
	defb 0b3h,093h,09ah,089h,09eh,08ch,0dfh,08bh,09eh,091h,08bh,09eh,08ch,0dfh,09ch,090h	; 0dc6
	defb 08ch,09eh,08ch,0dfh,08eh,08ah,09ah,0dfh,0a0h,0dfh,08ch,09ah,0dfh,08bh,09ah,0dfh	; 0dd6
	defb 09ah,08ch,09ch,09eh,08fh,09eh,0dfh,09bh,09ah,0dfh,093h,09eh,08ch,0dfh,092h,09eh	; 0de6
	defb 091h,090h,08ch,0d1h,0f2h,0f5h	; 0df6
; sistema 28: Pero... ¡si no lo tienes! / 
	defb 0afh,09ah,08dh,090h,0d1h,0d1h,0d1h,0dfh,0eeh,08ch,096h,0dfh,091h,090h,0dfh,093h	; 0dfc
	defb 090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0deh,0f2h,0f5h	; 0e0c
; sistema 29: Ya llevas _. / 
	defb 0a6h,09eh,0dfh,093h,093h,09ah,089h,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0e17
; sistema 30: S
	defb 0ach,0f5h	; 0e25
; sistema 31: N
	defb 0b1h,0f5h	; 0e27
; sistema 32: más...
	defb 092h,0eah,08ch,0d1h,0d1h,0d1h,0f5h	; 0e29
; sistema 33: / > 
	defb 0f2h,0c1h,0dfh,0f5h	; 0e30
; sistema 34: 
	defb 0f5h	; 0e34
; sistema 35: El tiempo pasa... / 
	defb 0bah,093h,0dfh,08bh,096h,09ah,092h,08fh,090h,0dfh,08fh,09eh,08ch,09eh,0d1h,0d1h	; 0e35
	defb 0d1h,0f2h,0f5h	; 0e45
; sistema 36: Coges _. / 
	defb 0bch,090h,098h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0e48
; sistema 37: Te pones _. / 
	defb 0abh,09ah,0dfh,08fh,090h,091h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0e52
; sistema 38: Te quitas _. / 
	defb 0abh,09ah,0dfh,08eh,08ah,096h,08bh,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0e5f
; sistema 39: Dejas _. / 
	defb 0bbh,09ah,095h,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0e6d
; sistema 40: No puedes ponerte _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08fh,090h,091h,09ah,08dh,08bh	; 0e77
	defb 09ah,0dfh,0a0h,0d1h,0f2h,0f5h	; 0e87
; sistema 41: No puedes quitarte _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08eh,08ah,096h,08bh,09eh,08dh	; 0e8d
	defb 08bh,09ah,0dfh,0a0h,0d1h,0f2h,0f5h	; 0e9d
; sistema 42: No puedes quitarte _, porque tienes las manos llenas. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08eh,08ah,096h,08bh,09eh,08dh	; 0ea4
	defb 08bh,09ah,0dfh,0a0h,0d3h,0dfh,08fh,090h,08dh,08eh,08ah,09ah,0dfh,08bh,096h,09ah	; 0eb4
	defb 091h,09ah,08ch,0dfh,093h,09eh,08ch,0dfh,092h,09eh,091h,090h,08ch,0dfh,093h,093h	; 0ec4
	defb 09ah,091h,09eh,08ch,0d1h,0f2h,0f5h	; 0ed4
; sistema 43: @ pesa demasiado y se te cae. / 
	defb 0bfh,0dfh,08fh,09ah,08ch,09eh,0dfh,09bh,09ah,092h,09eh,08ch,096h,09eh,09bh,090h	; 0edb
	defb 0dfh,086h,0dfh,08ch,09ah,0dfh,08bh,09ah,0dfh,09ch,09eh,09ah,0d1h,0f2h,0f5h	; 0eeb
; sistema 44: Pones _ en 
	defb 0afh,090h,091h,09ah,08ch,0dfh,0a0h,0dfh,09ah,091h,0dfh,0f5h	; 0efa
; sistema 45: @ no está en 
	defb 0bfh,0dfh,091h,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah,091h,0dfh,0f5h	; 0f06
; sistema 46: , 
	defb 0d3h,0dfh,0f5h	; 0f14
; sistema 47: y 
	defb 0dfh,086h,0dfh,0f5h	; 0f17
; sistema 48: . 
	defb 0d1h,0dfh,0f5h	; 0f1b
; sistema 49: No tienes _. / 
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0f1e
; sistema 50: ¡No seas bruto! / 
	defb 0eeh,0b1h,090h,0dfh,08ch,09ah,09eh,08ch,0dfh,09dh,08dh,08ah,08bh,090h,0deh,0f2h	; 0f2c
	defb 0f5h	; 0f3c
; sistema 51: . / 
	defb 0d1h,0f2h,0f5h	; 0f3d
; sistema 52: No hay nada de eso en 
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,09eh,09bh,09eh,0dfh,09bh,09ah,0dfh,09ah	; 0f40
	defb 08ch,090h,0dfh,09ah,091h,0dfh,0f5h	; 0f50
; sistema 53: aire. / 
	defb 09eh,096h,08dh,09ah,0d1h,0f2h,0f5h	; 0f57
; sistema 54: C
	defb 0bch,0f5h	; 0f5e
; sistema 55: D
	defb 0bbh,0f5h	; 0f60
; sistema 56: 
	defb 0f5h	; 0f62
; sistema 57: Error de entrada/salida. / 
	defb 0bah,08dh,08dh,090h,08dh,0dfh,09bh,09ah,0dfh,09ah,091h,08bh,08dh,09eh,09bh,09eh	; 0f63
	defb 0d0h,08ch,09eh,093h,096h,09bh,09eh,0d1h,0f2h,0f5h	; 0f73
; sistema 58: 
	defb 0f5h	; 0f7d
; sistema 59: Nombre erróneo. / 
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09ah,08dh,08dh,0e7h,091h,09ah,090h,0d1h,0f2h	; 0f7e
	defb 0f5h	; 0f8e
; sistema 60: Nombre del fichero:
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09bh,09ah,093h,0dfh,099h,096h,09ch,097h,09ah	; 0f8f
	defb 08dh,090h,0c5h,0f5h	; 0f9f
; sistema 61: Prepara la cinta... / 
	defb 0afh,08dh,09ah,08fh,09eh,08dh,09eh,0dfh,093h,09eh,0dfh,09ch,096h,091h,08bh,09eh	; 0fa3
	defb 0d1h,0d1h,0d1h,0f2h,0f5h	; 0fb3
; sistema 62: ¿Cinta o Disco? (C/D)
	defb 0edh,0bch,096h,091h,08bh,09eh,0dfh,090h,0dfh,0bbh,096h,08ch,09ch,090h,0c0h,0dfh	; 0fb8
	defb 0d7h,0bch,0d0h,0bbh,0d6h,0f5h	; 0fc8
; sistema 63: n
	defb 091h,0f5h	; 0fce
; sistema 64: _.
	defb 0dfh,0a0h,0d1h,0f5h	; 0fd0
; sistema 65: .
	defb 0d1h,0f5h	; 0fd4
; sistema 66: Estás hablando solo. / 
	defb 0bah,08ch,08bh,0eah,08ch,0dfh,097h,09eh,09dh,093h,09eh,091h,09bh,090h,0dfh,08ch	; 0fd6
	defb 090h,093h,090h,0d1h,0f2h,0f5h	; 0fe6
; sistema 67: s
	defb 08ch,0f5h	; 0fec
; sistema 68: ".
	defb 0ddh,0d1h,0f5h	; 0fee
; sistema 69: ". / 
	defb 0ddh,0d1h,0f2h,0f5h	; 0ff1
; sistema 70: Pero... si no está. / 
	defb 0afh,09ah,08dh,090h,0d1h,0d1h,0d1h,0dfh,08ch,096h,0dfh,091h,090h,0dfh,09ah,08ch	; 0ff5
	defb 08bh,0eah,0d1h,0f2h,0f5h	; 1005
; sistema 71: 
	defb 0f5h	; 100a
; sistema 72: 
	defb 0f5h	; 100b
; sistema 73: 
	defb 0f5h	; 100c
; sistema 74: 
	defb 0f5h	; 100d
; sistema 75: Está vací
	defb 0bah,08ch,08bh,0eah,0dfh,089h,09eh,09ch,0e8h,0f5h	; 100e
; sistema 76: Ya lo estaba. / 
	defb 0a6h,09eh,0dfh,093h,090h,0dfh,09ah,08ch,08bh,09eh,09dh,09eh,0d1h,0f2h,0f5h	; 1018
; sistema 77: Nada que destacar. / 
	defb 0b1h,09eh,09bh,09eh,0dfh,08eh,08ah,09ah,0dfh,09bh,09ah,08ch,08bh,09eh,09ch,09eh	; 1027
	defb 08dh,0d1h,0f2h,0f5h	; 1037
; sistema 78: {11}Oh, blimey! You've found the second Kinky Kipper message!{12}{11}We're not going back to football anyway so don't ask me what's happens
; now, just give my regards to Little Frank, awright?{12}{11}
	defb 0f4h,0b0h,097h,0d3h,0dfh,09dh,093h,096h,092h,09ah,086h,0deh,0dfh,0a6h,090h,08ah	; 103b
	defb 0d8h,089h,09ah,0dfh,099h,090h,08ah,091h,09bh,0dfh,08bh,097h,09ah,0dfh,08ch,09ah	; 104b
	defb 09ch,090h,091h,09bh,0dfh,0b4h,096h,091h,094h,086h,0dfh,0b4h,096h,08fh,08fh,09ah	; 105b
	defb 08dh,0dfh,092h,09ah,08ch,08ch,09eh,098h,09ah,0deh,0f3h,0f4h,0a8h,09ah,0d8h,08dh	; 106b
	defb 09ah,0dfh,091h,090h,08bh,0dfh,098h,090h,096h,091h,098h,0dfh,09dh,09eh,09ch,094h	; 107b
	defb 0dfh,08bh,090h,0dfh,099h,090h,090h,08bh,09dh,09eh,093h,093h,0dfh,09eh,091h,086h	; 108b
	defb 088h,09eh,086h,0dfh,08ch,090h,0dfh,09bh,090h,091h,0d8h,08bh,0dfh,09eh,08ch,094h	; 109b
	defb 0dfh,092h,09ah,0dfh,088h,097h,09eh,08bh,0d8h,08ch,0dfh,097h,09eh,08fh,08fh,09ah	; 10ab
	defb 091h,08ch,0dfh,091h,090h,088h,0d3h,0dfh,095h,08ah,08ch,08bh,0dfh,098h,096h,089h	; 10bb
	defb 09ah,0dfh,092h,086h,0dfh,08dh,09ah,098h,09eh,08dh,09bh,08ch,0dfh,08bh,090h,0dfh	; 10cb
	defb 0b3h,096h,08bh,08bh,093h,09ah,0dfh,0b9h,08dh,09eh,091h,094h,0d3h,0dfh,09eh,088h	; 10db
	defb 08dh,096h,098h,097h,08bh,0c0h,0f3h,0f4h,0f5h	; 10eb
; sistema 79: Dentro hay 
	defb 0bbh,09ah,091h,08bh,08dh,090h,0dfh,097h,09eh,086h,0dfh,0f5h	; 10f4
; sistema 80: Ahora las salidas se darán 
	defb 0beh,097h,090h,08dh,09eh,0dfh,093h,09eh,08ch,0dfh,08ch,09eh,093h,096h,09bh,09eh	; 1100
	defb 08ch,0dfh,08ch,09ah,0dfh,09bh,09eh,08dh,0eah,091h,0dfh,0f5h	; 1110
; sistema 81: con la descripción. / 
	defb 09ch,090h,091h,0dfh,093h,09eh,0dfh,09bh,09ah,08ch,09ch,08dh,096h,08fh,09ch,096h	; 111c
	defb 0e7h,091h,0d1h,0f2h,0f5h	; 112c
; sistema 82: sólo al teclear 'SALIDAS' o 'X'. / 
	defb 08ch,0e7h,093h,090h,0dfh,09eh,093h,0dfh,08bh,09ah,09ch,093h,09ah,09eh,08dh,0dfh	; 1131
	defb 0d8h,0ach,0beh,0b3h,0b6h,0bbh,0beh,0ach,0d8h,0dfh,090h,0dfh,0d8h,0a7h,0d8h,0d1h	; 1141
	defb 0f2h,0f5h	; 1151
; sistema 83: ¿Con qué? / 
	defb 0edh,0bch,090h,091h,0dfh,08eh,08ah,0e9h,0c0h,0f2h,0f5h	; 1153
; sistema 84: ¿En qué dirección? / 
	defb 0edh,0bah,091h,0dfh,08eh,08ah,0e9h,0dfh,09bh,096h,08dh,09ah,09ch,09ch,096h,0e7h	; 115e
	defb 091h,0c0h,0f2h,0f5h	; 116e
; sistema 85: Yum 
	defb 0a6h,08ah,092h,0dfh,0f5h	; 1172
; sistema 86: Tezca 
	defb 0abh,09ah,085h,09ch,09eh,0dfh,0f5h	; 1177
; sistema 87: Sipac 
	defb 0ach,096h,08fh,09eh,09ch,0dfh,0f5h	; 117e
; sistema 88: Xiutecutli 
	defb 0a7h,096h,08ah,08bh,09ah,09ch,08ah,08bh,093h,096h,0dfh,0f5h	; 1185
; sistema 89: Kuill 
	defb 0b4h,08ah,096h,093h,093h,0dfh,0f5h	; 1191
; sistema 90: Huitzilopochtli 
	defb 0b7h,08ah,096h,08bh,085h,096h,093h,090h,08fh,090h,09ch,097h,08bh,093h,096h,0dfh	; 1198
	defb 0f5h	; 11a8
; sistema 91: llega. / 
	defb 093h,093h,09ah,098h,09eh,0d1h,0f2h,0f5h	; 11a9
; sistema 92: está aquí. 
	defb 09ah,08ch,08bh,0eah,0dfh,09eh,08eh,08ah,0e8h,0d1h,0dfh,0f5h	; 11b1
; sistema 93: Abres _.
	defb 0beh,09dh,08dh,09ah,08ch,0dfh,0a0h,0d1h,0f5h	; 11bd
; sistema 94: No puedes meter _ en
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,092h,09ah,08bh,09ah,08dh,0dfh	; 11c6
	defb 0a0h,0dfh,09ah,091h,0f5h	; 11d6
; sistema 95: Cierras _. / 
	defb 0bch,096h,09ah,08dh,08dh,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 11db
; sistema 96: No puedes mover _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,092h,090h,089h,09ah,08dh,0dfh	; 11e7
	defb 0a0h,0d1h,0f2h,0f5h	; 11f7
; sistema 97: ¡Ya has hecho eso! / 
	defb 0eeh,0a6h,09eh,0dfh,097h,09eh,08ch,0dfh,097h,09ah,09ch,097h,090h,0dfh,09ah,08ch	; 11fb
	defb 090h,0deh,0f2h,0f5h	; 120b
; sistema 98: Está cerrad
	defb 0bah,08ch,08bh,0eah,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,0f5h	; 120f
; sistema 99: Ya has cogido. / 
	defb 0a6h,09eh,0dfh,097h,09eh,08ch,0dfh,09ch,090h,098h,096h,09bh,090h,0d1h,0f2h,0f5h	; 121b
; sistema 100: _.
	defb 0a0h,0d1h,0f5h	; 122b
; sistema 101: _. / 
	defb 0a0h,0d1h,0f2h,0f5h	; 122e
; sistema 102: a
	defb 09eh,0f5h	; 1232
; sistema 103: o
	defb 090h,0f5h	; 1234
; sistema 104: 
	defb 0f5h	; 1236
; sistema 105: 
	defb 0f5h	; 1237
; sistema 106: No pasa nada especial. / 
	defb 0b1h,090h,0dfh,08fh,09eh,08ch,09eh,0dfh,091h,09eh,09bh,09eh,0dfh,09ah,08ch,08fh	; 1238
	defb 09ah,09ch,096h,09eh,093h,0d1h,0f2h,0f5h	; 1248
; sistema 107: @ no tiene nada interesante
	defb 0bfh,0dfh,091h,090h,0dfh,08bh,096h,09ah,091h,09ah,0dfh,091h,09eh,09bh,09eh,0dfh	; 1250
	defb 096h,091h,08bh,09ah,08dh,09ah,08ch,09eh,091h,08bh,09ah,0f5h	; 1260
; sistema 108: 
	defb 0f5h	; 126c
; sistema 109: 
	defb 0f5h	; 126d
; sistema 110: @ no cabe en 
	defb 0bfh,0dfh,091h,090h,0dfh,09ch,09eh,09dh,09ah,0dfh,09ah,091h,0dfh,0f5h	; 126e
; sistema 111: 
	defb 0f5h	; 127c
; sistema 112: 
	defb 0f5h	; 127d
; sistema 113: Te dice: "
	defb 0abh,09ah,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0f5h	; 127e
; sistema 114: Está abiert
	defb 0bah,08ch,08bh,0eah,0dfh,09eh,09dh,096h,09ah,08dh,08bh,0f5h	; 1289
; sistema 115: Te zampas _. / 
	defb 0abh,09ah,0dfh,085h,09eh,092h,08fh,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 1295
; sistema 116: 
	defb 0f5h	; 12a3
; sistema 117: No hay ninguna salida
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,096h,091h,098h,08ah,091h,09eh,0dfh,08ch	; 12a4
	defb 09eh,093h,096h,09bh,09eh,0f5h	; 12b4
; sistema 118: Las salidas posibles son 
	defb 0b3h,09eh,08ch,0dfh,08ch,09eh,093h,096h,09bh,09eh,08ch,0dfh,08fh,090h,08ch,096h	; 12ba
	defb 09dh,093h,09ah,08ch,0dfh,08ch,090h,091h,0dfh,0f5h	; 12ca
; sistema 119: . / 
	defb 0d1h,0f2h,0f5h	; 12d4
; sistema 120: , 
	defb 0d3h,0dfh,0f5h	; 12d7
; sistema 121: y 
	defb 0dfh,086h,0dfh,0f5h	; 12da
; sistema 122: La única salida es 
	defb 0b3h,09eh,0dfh,0e6h,091h,096h,09ch,09eh,0dfh,08ch,09eh,093h,096h,09bh,09eh,0dfh	; 12de
	defb 09ah,08ch,0dfh,0f5h	; 12ee
; sistema 123: Norte
	defb 0b1h,090h,08dh,08bh,09ah,0f5h	; 12f2
; sistema 124: Sur
	defb 0ach,08ah,08dh,0f5h	; 12f8
; sistema 125: Este
	defb 0bah,08ch,08bh,09ah,0f5h	; 12fc
; sistema 126: Oeste
	defb 0b0h,09ah,08ch,08bh,09ah,0f5h	; 1301
; sistema 127: Noreste
	defb 0b1h,090h,08dh,09ah,08ch,08bh,09ah,0f5h	; 1307
; sistema 128: Noroeste
	defb 0b1h,090h,08dh,090h,09ah,08ch,08bh,09ah,0f5h	; 130f
; sistema 129: Sureste
	defb 0ach,08ah,08dh,09ah,08ch,08bh,09ah,0f5h	; 1318
; sistema 130: Suroeste
	defb 0ach,08ah,08dh,090h,09ah,08ch,08bh,09ah,0f5h	; 1320
; sistema 131: subir
	defb 08ch,08ah,09dh,096h,08dh,0f5h	; 1329
; sistema 132: bajar
	defb 09dh,09eh,095h,09eh,08dh,0f5h	; 132f
; sistema 133: entrar
	defb 09ah,091h,08bh,08dh,09eh,08dh,0f5h	; 1335
; sistema 134: salir
	defb 08ch,09eh,093h,096h,08dh,0f5h	; 133c
; sistema 135: Pirámide. 
	defb 0afh,096h,08dh,0eah,092h,096h,09bh,09ah,0d1h,0dfh,0f5h	; 1342
; sistema 136: Primer
	defb 0afh,08dh,096h,092h,09ah,08dh,0f5h	; 134d
; sistema 137: Segundo
	defb 0ach,09ah,098h,08ah,091h,09bh,090h,0f5h	; 1354
; sistema 138: Tercer
	defb 0abh,09ah,08dh,09ch,09ah,08dh,0f5h	; 135c
; sistema 139: Cuarto
	defb 0bch,08ah,09eh,08dh,08bh,090h,0f5h	; 1363
; sistema 140: Quinto
	defb 0aeh,08ah,096h,091h,08bh,090h,0f5h	; 136a
; sistema 141: Xibalbá
	defb 0a7h,096h,09dh,09eh,093h,09dh,0eah,0f5h	; 1371
; sistema 142: Desierto
	defb 0bbh,09ah,08ch,096h,09ah,08dh,08bh,090h,0f5h	; 1379
; sistema 143: Zona árida
	defb 0a5h,090h,091h,09eh,0dfh,0eah,08dh,096h,09bh,09eh,0f5h	; 1382
; sistema 144: Oasis
	defb 0b0h,09eh,08ch,096h,08ch,0f5h	; 138d
; sistema 145: Zona volcánica
	defb 0a5h,090h,091h,09eh,0dfh,089h,090h,093h,09ch,0eah,091h,096h,09ch,09eh,0f5h	; 1393
; sistema 146: Zona montañosa
	defb 0a5h,090h,091h,09eh,0dfh,092h,090h,091h,08bh,09eh,0e5h,090h,08ch,09eh,0f5h	; 13a2
; sistema 147: Paraíso
	defb 0afh,09eh,08dh,09eh,0e8h,08ch,090h,0f5h	; 13b1

; ===== LOS MENSAJES DEL SISTEMA: donde esta cada texto =====
DATA_mensajes_del_sistema:
; donde empieza cada uno
	defw 00c5dh,00c7bh,00c8fh,00c90h,00c97h,00ca2h,00caah,00ccdh	; 13b9
	defw 00cd8h,00cech,00cf4h,00d05h,00d14h,00d1eh,00d3eh,00d3fh	; 13c9
	defw 00d46h,00d47h,00d4fh,00d5dh,00d5eh,00d5fh,00d73h,00d74h	; 13d9
	defw 00d8ah,00da0h,00daeh,00dc6h,00dfch,00e17h,00e25h,00e27h	; 13e9
	defw 00e29h,00e30h,00e34h,00e35h,00e48h,00e52h,00e5fh,00e6dh	; 13f9
	defw 00e77h,00e8dh,00ea4h,00edbh,00efah,00f06h,00f14h,00f17h	; 1409
	defw 00f1bh,00f1eh,00f2ch,00f3dh,00f40h,00f57h,00f5eh,00f60h	; 1419
	defw 00f62h,00f63h,00f7dh,00f7eh,00f8fh,00fa3h,00fb8h,00fceh	; 1429
	defw 00fd0h,00fd4h,00fd6h,00fech,00feeh,00ff1h,00ff5h,0100ah	; 1439
	defw 0100bh,0100ch,0100dh,0100eh,01018h,01027h,0103bh,010f4h	; 1449
	defw 01100h,0111ch,01131h,01153h,0115eh,01172h,01177h,0117eh	; 1459
	defw 01185h,01191h,01198h,011a9h,011b1h,011bdh,011c6h,011dbh	; 1469
	defw 011e7h,011fbh,0120fh,0121bh,0122bh,0122eh,01232h,01234h	; 1479
	defw 01236h,01237h,01238h,01250h,0126ch,0126dh,0126eh,0127ch	; 1489
	defw 0127dh,0127eh,01289h,01295h,012a3h,012a4h,012bah,012d4h	; 1499
	defw 012d7h,012dah,012deh,012f2h,012f8h,012fch,01301h,01307h	; 14a9
	defw 0130fh,01318h,01320h,01329h,0132fh,01335h,0133ch,01342h	; 14b9
	defw 0134dh,01354h,0135ch,01363h,0136ah,01371h,01379h,01382h	; 14c9
	defw 0138dh,01393h,013a2h,013b1h	; 14d9

; ===== LOS MENSAJES: los textos, con los bits al reves =====
DATA_mensajes_0:
; mensaje 0: No hay luz, no ves.
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,093h,08ah,085h,0d3h,0dfh,091h,090h,0dfh,089h	; 14e1
	defb 09ah,08ch,0d1h,0f5h	; 14f1
; mensaje 1: Adherido a la pared, está sobre una urna. Tiene forma de anillo
	defb 0beh,09bh,097h,09ah,08dh,096h,09bh,090h,0dfh,09eh,0dfh,093h,09eh,0dfh,08fh,09eh	; 14f5
	defb 08dh,09ah,09bh,0d3h,0dfh,09ah,08ch,08bh,0eah,0dfh,08ch,090h,09dh,08dh,09ah,0dfh	; 1505
	defb 08ah,091h,09eh,0dfh,08ah,08dh,091h,09eh,0d1h,0dfh,0abh,096h,09ah,091h,09ah,0dfh	; 1515
	defb 099h,090h,08dh,092h,09eh,0dfh,09bh,09ah,0dfh,09eh,091h,096h,093h,093h,090h,0f5h	; 1525
; mensaje 2: De cerámica
	defb 0bbh,09ah,0dfh,09ch,09ah,08dh,0eah,092h,096h,09ch,09eh,0f5h	; 1535
; mensaje 3: De hoja de palma, usado para ofrendar
	defb 0bbh,09ah,0dfh,097h,090h,095h,09eh,0dfh,09bh,09ah,0dfh,08fh,09eh,093h,092h,09eh	; 1541
	defb 0d3h,0dfh,08ah,08ch,09eh,09bh,090h,0dfh,08fh,09eh,08dh,09eh,0dfh,090h,099h,08dh	; 1551
	defb 09ah,091h,09bh,09eh,08dh,0f5h	; 1561
; mensaje 4: Tallado en la pared, tiene cuatro celdillas
	defb 0abh,09eh,093h,093h,09eh,09bh,090h,0dfh,09ah,091h,0dfh,093h,09eh,0dfh,08fh,09eh	; 1567
	defb 08dh,09ah,09bh,0d3h,0dfh,08bh,096h,09ah,091h,09ah,0dfh,09ch,08ah,09eh,08bh,08dh	; 1577
	defb 090h,0dfh,09ch,09ah,093h,09bh,096h,093h,093h,09eh,08ch,0f5h	; 1587
; mensaje 5: nivel
	defb 0dfh,091h,096h,089h,09ah,093h,0f5h	; 1593
; mensaje 6: ¡ESTA VACIA!
	defb 0dfh,0eeh,0bah,0ach,0abh,0beh,0dfh,0a9h,0beh,0bch,0b6h,0beh,0deh,0f5h	; 159a
; mensaje 7: 
	defb 0f5h	; 15a8
; mensaje 8: 
	defb 0f5h	; 15a9
; mensaje 9: Grande y pesada
	defb 0b8h,08dh,09eh,091h,09bh,09ah,0dfh,086h,0dfh,08fh,09ah,08ch,09eh,09bh,09eh,0f5h	; 15aa
; mensaje 10: De cerámica. Tiene un asa y contiene pasta de Copal
	defb 0bbh,09ah,0dfh,09ch,09ah,08dh,0eah,092h,096h,09ch,09eh,0d1h,0dfh,0abh,096h,09ah	; 15ba
	defb 091h,09ah,0dfh,08ah,091h,0dfh,09eh,08ch,09eh,0dfh,086h,0dfh,09ch,090h,091h,08bh	; 15ca
	defb 096h,09ah,091h,09ah,0dfh,08fh,09eh,08ch,08bh,09eh,0dfh,09bh,09ah,0dfh,0bch,090h	; 15da
	defb 08fh,09eh,093h,0f5h	; 15ea
; mensaje 11: De oro y gemas
	defb 0bbh,09ah,0dfh,090h,08dh,090h,0dfh,086h,0dfh,098h,09ah,092h,09eh,08ch,0f5h	; 15ee
; mensaje 12: De cristal y llena de humo luminoso
	defb 0bbh,09ah,0dfh,09ch,08dh,096h,08ch,08bh,09eh,093h,0dfh,086h,0dfh,093h,093h,09ah	; 15fd
	defb 091h,09eh,0dfh,09bh,09ah,0dfh,097h,08ah,092h,090h,0dfh,093h,08ah,092h,096h,091h	; 160d
	defb 090h,08ch,090h,0f5h	; 161d
; mensaje 13: De cristal, con una ranura
	defb 0bbh,09ah,0dfh,09ch,08dh,096h,08ch,08bh,09eh,093h,0d3h,0dfh,09ch,090h,091h,0dfh	; 1621
	defb 08ah,091h,09eh,0dfh,08dh,09eh,091h,08ah,08dh,09eh,0f5h	; 1631
; mensaje 14: Stropharia Cubensis, hongo alucinógeno usado en la religión maya
	defb 0ach,08bh,08dh,090h,08fh,097h,09eh,08dh,096h,09eh,0dfh,0bch,08ah,09dh,09ah,091h	; 163c
	defb 08ch,096h,08ch,0d3h,0dfh,097h,090h,091h,098h,090h,0dfh,09eh,093h,08ah,09ch,096h	; 164c
	defb 091h,0e7h,098h,09ah,091h,090h,0dfh,08ah,08ch,09eh,09bh,090h,0dfh,09ah,091h,0dfh	; 165c
	defb 093h,09eh,0dfh,08dh,09ah,093h,096h,098h,096h,0e7h,091h,0dfh,092h,09eh,086h,09eh	; 166c
	defb 0f5h	; 167c
; mensaje 15: Grueso, cilíndrico y pesado
	defb 0b8h,08dh,08ah,09ah,08ch,090h,0d3h,0dfh,09ch,096h,093h,0e8h,091h,09bh,08dh,096h	; 167d
	defb 09ch,090h,0dfh,086h,0dfh,08fh,09ah,08ch,09eh,09bh,090h,0f5h	; 168d
; mensaje 16: De craneo muy alargado. Esta deformación maya indica que albergó las ideas de un sumo sacerdote
	defb 0bbh,09ah,0dfh,09ch,08dh,09eh,091h,09ah,090h,0dfh,092h,08ah,086h,0dfh,09eh,093h	; 1699
	defb 09eh,08dh,098h,09eh,09bh,090h,0d1h,0dfh,0bah,08ch,08bh,09eh,0dfh,09bh,09ah,099h	; 16a9
	defb 090h,08dh,092h,09eh,09ch,096h,0e7h,091h,0dfh,092h,09eh,086h,09eh,0dfh,096h,091h	; 16b9
	defb 09bh,096h,09ch,09eh,0dfh,08eh,08ah,09ah,0dfh,09eh,093h,09dh,09ah,08dh,098h,0e7h	; 16c9
	defb 0dfh,093h,09eh,08ch,0dfh,096h,09bh,09ah,09eh,08ch,0dfh,09bh,09ah,0dfh,08ah,091h	; 16d9
	defb 0dfh,08ch,08ah,092h,090h,0dfh,08ch,09eh,09ch,09ah,08dh,09bh,090h,08bh,09ah,0f5h	; 16e9
; mensaje 17: Madera de ébano muy tallada
	defb 0b2h,09eh,09bh,09ah,08dh,09eh,0dfh,09bh,09ah,0dfh,0e9h,09dh,09eh,091h,090h,0dfh	; 16f9
	defb 092h,08ah,086h,0dfh,08bh,09eh,093h,093h,09eh,09bh,09eh,0f5h	; 1709
; mensaje 18: Durísima madera de teca
	defb 0bbh,08ah,08dh,0e8h,08ch,096h,092h,09eh,0dfh,092h,09eh,09bh,09ah,08dh,09eh,0dfh	; 1715
	defb 09bh,09ah,0dfh,08bh,09ah,09ch,09eh,0f5h	; 1725
; mensaje 19: Es otro pesado mazo de obsidiana
	defb 0bah,08ch,0dfh,090h,08bh,08dh,090h,0dfh,08fh,09ah,08ch,09eh,09bh,090h,0dfh,092h	; 172d
	defb 09eh,085h,090h,0dfh,09bh,09ah,0dfh,090h,09dh,08ch,096h,09bh,096h,09eh,091h,09eh	; 173d
	defb 0f5h	; 174d
; mensaje 20: Del tamaño de un coco, muy agrietada por debajo
	defb 0bbh,09ah,093h,0dfh,08bh,09eh,092h,09eh,0e5h,090h,0dfh,09bh,09ah,0dfh,08ah,091h	; 174e
	defb 0dfh,09ch,090h,09ch,090h,0d3h,0dfh,092h,08ah,086h,0dfh,09eh,098h,08dh,096h,09ah	; 175e
	defb 08bh,09eh,09bh,09eh,0dfh,08fh,090h,08dh,0dfh,09bh,09ah,09dh,09eh,095h,090h,0f5h	; 176e
; mensaje 21: Usada por los reyes para apoyar la frente al rezar
	defb 0aah,08ch,09eh,09bh,09eh,0dfh,08fh,090h,08dh,0dfh,093h,090h,08ch,0dfh,08dh,09ah	; 177e
	defb 086h,09ah,08ch,0dfh,08fh,09eh,08dh,09eh,0dfh,09eh,08fh,090h,086h,09eh,08dh,0dfh	; 178e
	defb 093h,09eh,0dfh,099h,08dh,09ah,091h,08bh,09ah,0dfh,09eh,093h,0dfh,08dh,09ah,085h	; 179e
	defb 09eh,08dh,0f5h	; 17ae
; mensaje 22: Contiene las leyendas del Quiché
	defb 0bch,090h,091h,08bh,096h,09ah,091h,09ah,0dfh,093h,09eh,08ch,0dfh,093h,09ah,086h	; 17b1
	defb 09ah,091h,09bh,09eh,08ch,0dfh,09bh,09ah,093h,0dfh,0aeh,08ah,096h,09ch,097h,0e9h	; 17c1
	defb 0f5h	; 17d1
; mensaje 23: Libro de las profecías del Yucatán
	defb 0b3h,096h,09dh,08dh,090h,0dfh,09bh,09ah,0dfh,093h,09eh,08ch,0dfh,08fh,08dh,090h	; 17d2
	defb 099h,09ah,09ch,0e8h,09eh,08ch,0dfh,09bh,09ah,093h,0dfh,0a6h,08ah,09ch,09eh,08bh	; 17e2
	defb 0eah,091h,0f5h	; 17f2
; mensaje 24: Trata sobre la historia y mitología de los señores de Cakchiquel
	defb 0abh,08dh,09eh,08bh,09eh,0dfh,08ch,090h,09dh,08dh,09ah,0dfh,093h,09eh,0dfh,097h	; 17f5
	defb 096h,08ch,08bh,090h,08dh,096h,09eh,0dfh,086h,0dfh,092h,096h,08bh,090h,093h,090h	; 1805
	defb 098h,0e8h,09eh,0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,08ch,09ah,0e5h,090h,08dh	; 1815
	defb 09ah,08ch,0dfh,09bh,09ah,0dfh,0bch,09eh,094h,09ch,097h,096h,08eh,08ah,09ah,093h	; 1825
	defb 0f5h	; 1835
; mensaje 25: Narra la mitología de Totonicapán
	defb 0b1h,09eh,08dh,08dh,09eh,0dfh,093h,09eh,0dfh,092h,096h,08bh,090h,093h,090h,098h	; 1836
	defb 0e8h,09eh,0dfh,09bh,09ah,0dfh,0abh,090h,08bh,090h,091h,096h,09ch,09eh,08fh,0eah	; 1846
	defb 091h,0f5h	; 1856
; mensaje 26: Tontamente, lo miras y al instante tu voluntad se anula. Vagarás por siempre en Xibalbá..
	defb 0abh,090h,091h,08bh,09eh,092h,09ah,091h,08bh,09ah,0d3h,0dfh,093h,090h,0dfh,092h	; 1858
	defb 096h,08dh,09eh,08ch,0dfh,086h,0dfh,09eh,093h,0dfh,096h,091h,08ch,08bh,09eh,091h	; 1868
	defb 08bh,09ah,0dfh,08bh,08ah,0dfh,089h,090h,093h,08ah,091h,08bh,09eh,09bh,0dfh,08ch	; 1878
	defb 09ah,0dfh,09eh,091h,08ah,093h,09eh,0d1h,0dfh,0a9h,09eh,098h,09eh,08dh,0eah,08ch	; 1888
	defb 0dfh,08fh,090h,08dh,0dfh,08ch,096h,09ah,092h,08fh,08dh,09ah,0dfh,09ah,091h,0dfh	; 1898
	defb 0a7h,096h,09dh,09eh,093h,09dh,0eah,0d1h,0d1h,0f5h	; 18a8
; mensaje 27: Delicada formación cristalina natural
	defb 0bbh,09ah,093h,096h,09ch,09eh,09bh,09eh,0dfh,099h,090h,08dh,092h,09eh,09ch,096h	; 18b2
	defb 0e7h,091h,0dfh,09ch,08dh,096h,08ch,08bh,09eh,093h,096h,091h,09eh,0dfh,091h,09eh	; 18c2
	defb 08bh,08ah,08dh,09eh,093h,0f5h	; 18d2
; mensaje 28: Largas y agudas, pero frágiles
	defb 0b3h,09eh,08dh,098h,09eh,08ch,0dfh,086h,0dfh,09eh,098h,08ah,09bh,09eh,08ch,0d3h	; 18d8
	defb 0dfh,08fh,09ah,08dh,090h,0dfh,099h,08dh,0eah,098h,096h,093h,09ah,08ch,0f5h	; 18e8
; mensaje 29: Dulces y jugosos
	defb 0bbh,08ah,093h,09ch,09ah,08ch,0dfh,086h,0dfh,095h,08ah,098h,090h,08ch,090h,08ch	; 18f7
	defb 0f5h	; 1907
; mensaje 30: De bronce, para talla gigante
	defb 0bbh,09ah,0dfh,09dh,08dh,090h,091h,09ch,09ah,0d3h,0dfh,08fh,09eh,08dh,09eh,0dfh	; 1908
	defb 08bh,09eh,093h,093h,09eh,0dfh,098h,096h,098h,09eh,091h,08bh,09ah,0f5h	; 1918
; mensaje 31: Natural de abeja
	defb 0b1h,09eh,08bh,08ah,08dh,09eh,093h,0dfh,09bh,09ah,0dfh,09eh,09dh,09ah,095h,09eh	; 1926
	defb 0f5h	; 1936
; mensaje 32: Bolitas de cera
	defb 0bdh,090h,093h,096h,08bh,09eh,08ch,0dfh,09bh,09ah,0dfh,09ch,09ah,08dh,09eh,0f5h	; 1937
; mensaje 33: Pequeño frasco de estrecha boca
	defb 0afh,09ah,08eh,08ah,09ah,0e5h,090h,0dfh,099h,08dh,09eh,08ch,09ch,090h,0dfh,09bh	; 1947
	defb 09ah,0dfh,09ah,08ch,08bh,08dh,09ah,09ch,097h,09eh,0dfh,09dh,090h,09ch,09eh,0f5h	; 1957
; mensaje 34: La botella contiene un extraño líquido
	defb 0b3h,09eh,0dfh,09dh,090h,08bh,09ah,093h,093h,09eh,0dfh,09ch,090h,091h,08bh,096h	; 1967
	defb 09ah,091h,09ah,0dfh,08ah,091h,0dfh,09ah,087h,08bh,08dh,09eh,0e5h,090h,0dfh,093h	; 1977
	defb 0e8h,08eh,08ah,096h,09bh,090h,0f5h	; 1987
; mensaje 35: Contiene rica miel
	defb 0bch,090h,091h,08bh,096h,09ah,091h,09ah,0dfh,08dh,096h,09ch,09eh,0dfh,092h,096h	; 198e
	defb 09ah,093h,0f5h	; 199e
; mensaje 36: Máscara del dios de los volcanes
	defb 0b2h,0eah,08ch,09ch,09eh,08dh,09eh,0dfh,09bh,09ah,093h,0dfh,09bh,096h,090h,08ch	; 19a1
	defb 0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,089h,090h,093h,09ch,09eh,091h,09ah,08ch	; 19b1
	defb 0f5h	; 19c1
; mensaje 37: Extrañísimo fruto compendio de toda fruta. Varía constantemente de apariencia
	defb 0bah,087h,08bh,08dh,09eh,0e5h,0e8h,08ch,096h,092h,090h,0dfh,099h,08dh,08ah,08bh	; 19c2
	defb 090h,0dfh,09ch,090h,092h,08fh,09ah,091h,09bh,096h,090h,0dfh,09bh,09ah,0dfh,08bh	; 19d2
	defb 090h,09bh,09eh,0dfh,099h,08dh,08ah,08bh,09eh,0d1h,0dfh,0a9h,09eh,08dh,0e8h,09eh	; 19e2
	defb 0dfh,09ch,090h,091h,08ch,08bh,09eh,091h,08bh,09ah,092h,09ah,091h,08bh,09ah,0dfh	; 19f2
	defb 09bh,09ah,0dfh,09eh,08fh,09eh,08dh,096h,09ah,091h,09ch,096h,09eh,0f5h	; 1a02
; mensaje 38: Laguna subterránea.
	defb 0b3h,09eh,098h,08ah,091h,09eh,0dfh,08ch,08ah,09dh,08bh,09ah,08dh,08dh,0eah,091h	; 1a10
	defb 09ah,09eh,0d1h,0f5h	; 1a20
; mensaje 39: En su interior se quema algo que produce humo luminoso.
	defb 0bah,091h,0dfh,08ch,08ah,0dfh,096h,091h,08bh,09ah,08dh,096h,090h,08dh,0dfh,08ch	; 1a24
	defb 09ah,0dfh,08eh,08ah,09ah,092h,09eh,0dfh,09eh,093h,098h,090h,0dfh,08eh,08ah,09ah	; 1a34
	defb 0dfh,08fh,08dh,090h,09bh,08ah,09ch,09ah,0dfh,097h,08ah,092h,090h,0dfh,093h,08ah	; 1a44
	defb 092h,096h,091h,090h,08ch,090h,0d1h,0f5h	; 1a54
; mensaje 40: Actualmente ruinosa, se nota que tuvo bellos adornos y gran importancia ritual. 
	defb 0beh,09ch,08bh,08ah,09eh,093h,092h,09ah,091h,08bh,09ah,0dfh,08dh,08ah,096h,091h	; 1a5c
	defb 090h,08ch,09eh,0d3h,0dfh,08ch,09ah,0dfh,091h,090h,08bh,09eh,0dfh,08eh,08ah,09ah	; 1a6c
	defb 0dfh,08bh,08ah,089h,090h,0dfh,09dh,09ah,093h,093h,090h,08ch,0dfh,09eh,09bh,090h	; 1a7c
	defb 08dh,091h,090h,08ch,0dfh,086h,0dfh,098h,08dh,09eh,091h,0dfh,096h,092h,08fh,090h	; 1a8c
	defb 08dh,08bh,09eh,091h,09ch,096h,09eh,0dfh,08dh,096h,08bh,08ah,09eh,093h,0d1h,0dfh	; 1a9c
	defb 0f5h	; 1aac
; mensaje 41: Muy luminoso.
	defb 0b2h,08ah,086h,0dfh,093h,08ah,092h,096h,091h,090h,08ch,090h,0d1h,0f5h	; 1aad
; mensaje 42: Pasta de copal. Está 
	defb 0afh,09eh,08ch,08bh,09eh,0dfh,09bh,09ah,0dfh,09ch,090h,08fh,09eh,093h,0d1h,0dfh	; 1abb
	defb 0bah,08ch,08bh,0eah,0dfh,0f5h	; 1acb
; mensaje 43: blanda
	defb 09dh,093h,09eh,091h,09bh,09eh,0f5h	; 1ad1
; mensaje 44: ablandándose
	defb 09eh,09dh,093h,09eh,091h,09bh,0eah,091h,09bh,090h,08ch,09ah,0f5h	; 1ad8
; mensaje 45: endureciéndose
	defb 09ah,091h,09bh,08ah,08dh,09ah,09ch,096h,0e9h,091h,09bh,090h,08ch,09ah,0f5h	; 1ae5
; mensaje 46: dura
	defb 09bh,08ah,08dh,09eh,0f5h	; 1af4
; mensaje 47: La piedras humean. Al acercarte, tus pies arden, y al tocarlas, tus dedos se convierten en tizones. La cosa está que arde, ¿no?
	defb 0b3h,09eh,0dfh,08fh,096h,09ah,09bh,08dh,09eh,08ch,0dfh,097h,08ah,092h,09ah,09eh	; 1af9
	defb 091h,0d1h,0dfh,0beh,093h,0dfh,09eh,09ch,09ah,08dh,09ch,09eh,08dh,08bh,09ah,0d3h	; 1b09
	defb 0dfh,08bh,08ah,08ch,0dfh,08fh,096h,09ah,08ch,0dfh,09eh,08dh,09bh,09ah,091h,0d3h	; 1b19
	defb 0dfh,086h,0dfh,09eh,093h,0dfh,08bh,090h,09ch,09eh,08dh,093h,09eh,08ch,0d3h,0dfh	; 1b29
	defb 08bh,08ah,08ch,0dfh,09bh,09ah,09bh,090h,08ch,0dfh,08ch,09ah,0dfh,09ch,090h,091h	; 1b39
	defb 089h,096h,09ah,08dh,08bh,09ah,091h,0dfh,09ah,091h,0dfh,08bh,096h,085h,090h,091h	; 1b49
	defb 09ah,08ch,0d1h,0dfh,0b3h,09eh,0dfh,09ch,090h,08ch,09eh,0dfh,09ah,08ch,08bh,0eah	; 1b59
	defb 0dfh,08eh,08ah,09ah,0dfh,09eh,08dh,09bh,09ah,0d3h,0dfh,0edh,091h,090h,0c0h,0f5h	; 1b69
; mensaje 48: Parte de un antiguo acueducto. Hay un agujero del tamaño de un coco por el que escapa el agua.
	defb 0afh,09eh,08dh,08bh,09ah,0dfh,09bh,09ah,0dfh,08ah,091h,0dfh,09eh,091h,08bh,096h	; 1b79
	defb 098h,08ah,090h,0dfh,09eh,09ch,08ah,09ah,09bh,08ah,09ch,08bh,090h,0d1h,0dfh,0b7h	; 1b89
	defb 09eh,086h,0dfh,08ah,091h,0dfh,09eh,098h,08ah,095h,09ah,08dh,090h,0dfh,09bh,09ah	; 1b99
	defb 093h,0dfh,08bh,09eh,092h,09eh,0e5h,090h,0dfh,09bh,09ah,0dfh,08ah,091h,0dfh,09ch	; 1ba9
	defb 090h,09ch,090h,0dfh,08fh,090h,08dh,0dfh,09ah,093h,0dfh,08eh,08ah,09ah,0dfh,09ah	; 1bb9
	defb 08ch,09ch,09eh,08fh,09eh,0dfh,09ah,093h,0dfh,09eh,098h,08ah,09eh,0d1h,0f5h	; 1bc9
; mensaje 49: El agujero está tapado con la vasija.
	defb 0bah,093h,0dfh,09eh,098h,08ah,095h,09ah,08dh,090h,0dfh,09ah,08ch,08bh,0eah,0dfh	; 1bd8
	defb 08bh,09eh,08fh,09eh,09bh,090h,0dfh,09ch,090h,091h,0dfh,093h,09eh,0dfh,089h,09eh	; 1be8
	defb 08ch,096h,095h,09eh,0d1h,0f5h	; 1bf8
; mensaje 50: El agua se filtra hacia habitaciones inferiores.
	defb 0bah,093h,0dfh,09eh,098h,08ah,09eh,0dfh,08ch,09ah,0dfh,099h,096h,093h,08bh,08dh	; 1bfe
	defb 09eh,0dfh,097h,09eh,09ch,096h,09eh,0dfh,097h,09eh,09dh,096h,08bh,09eh,09ch,096h	; 1c0e
	defb 090h,091h,09ah,08ch,0dfh,096h,091h,099h,09ah,08dh,096h,090h,08dh,09ah,08ch,0d1h	; 1c1e
	defb 0f5h	; 1c2e
; mensaje 51: Acido cianhídrico. Sientes sus efectos.
	defb 0beh,09ch,096h,09bh,090h,0dfh,09ch,096h,09eh,091h,097h,0e8h,09bh,08dh,096h,09ch	; 1c2f
	defb 090h,0d1h,0dfh,0ach,096h,09ah,091h,08bh,09ah,08ch,0dfh,08ch,08ah,08ch,0dfh,09ah	; 1c3f
	defb 099h,09ah,09ch,08bh,090h,08ch,0d1h,0f5h	; 1c4f
; mensaje 52: La reacción del agua con la veta produce el gas.
	defb 0b3h,09eh,0dfh,08dh,09ah,09eh,09ch,09ch,096h,0e7h,091h,0dfh,09bh,09ah,093h,0dfh	; 1c57
	defb 09eh,098h,08ah,09eh,0dfh,09ch,090h,091h,0dfh,093h,09eh,0dfh,089h,09ah,08bh,09eh	; 1c67
	defb 0dfh,08fh,08dh,090h,09bh,08ah,09ch,09ah,0dfh,09ah,093h,0dfh,098h,09eh,08ch,0d1h	; 1c77
	defb 0f5h	; 1c87
; mensaje 53: Cianuro potásico.
	defb 0bch,096h,09eh,091h,08ah,08dh,090h,0dfh,08fh,090h,08bh,0eah,08ch,096h,09ch,090h	; 1c88
	defb 0d1h,0f5h	; 1c98
; mensaje 54: Lo cruza una veta.
	defb 0b3h,090h,0dfh,09ch,08dh,08ah,085h,09eh,0dfh,08ah,091h,09eh,0dfh,089h,09ah,08bh	; 1c9a
	defb 09eh,0d1h,0f5h	; 1caa
; mensaje 55: Caoba, la más dura madera. Los siglos la han cuasipetrificado. Está algo despegada del suelo y tiene una ranura.  
	defb 0bch,09eh,090h,09dh,09eh,0d3h,0dfh,093h,09eh,0dfh,092h,0eah,08ch,0dfh,09bh,08ah	; 1cad
	defb 08dh,09eh,0dfh,092h,09eh,09bh,09ah,08dh,09eh,0d1h,0dfh,0b3h,090h,08ch,0dfh,08ch	; 1cbd
	defb 096h,098h,093h,090h,08ch,0dfh,093h,09eh,0dfh,097h,09eh,091h,0dfh,09ch,08ah,09eh	; 1ccd
	defb 08ch,096h,08fh,09ah,08bh,08dh,096h,099h,096h,09ch,09eh,09bh,090h,0d1h,0dfh,0bah	; 1cdd
	defb 08ch,08bh,0eah,0dfh,09eh,093h,098h,090h,0dfh,09bh,09ah,08ch,08fh,09ah,098h,09eh	; 1ced
	defb 09bh,09eh,0dfh,09bh,09ah,093h,0dfh,08ch,08ah,09ah,093h,090h,0dfh,086h,0dfh,08bh	; 1cfd
	defb 096h,09ah,091h,09ah,0dfh,08ah,091h,09eh,0dfh,08dh,09eh,091h,08ah,08dh,09eh,0d1h	; 1d0d
	defb 0dfh,0dfh,0f5h	; 1d1d
; mensaje 56: Sobresale y es móvil.
	defb 0ach,090h,09dh,08dh,09ah,08ch,09eh,093h,09ah,0dfh,086h,0dfh,09ah,08ch,0dfh,092h	; 1d20
	defb 0e7h,089h,096h,093h,0d1h,0f5h	; 1d30
; mensaje 57: Hay dos, una a cada lado de la losa.
	defb 0b7h,09eh,086h,0dfh,09bh,090h,08ch,0d3h,0dfh,08ah,091h,09eh,0dfh,09eh,0dfh,09ch	; 1d36
	defb 09eh,09bh,09eh,0dfh,093h,09eh,09bh,090h,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,093h	; 1d46
	defb 090h,08ch,09eh,0d1h,0f5h	; 1d56
; mensaje 58: Enorme esfera que representa al sol.
	defb 0bah,091h,090h,08dh,092h,09ah,0dfh,09ah,08ch,099h,09ah,08dh,09eh,0dfh,08eh,08ah	; 1d5b
	defb 09ah,0dfh,08dh,09ah,08fh,08dh,09ah,08ch,09ah,091h,08bh,09eh,0dfh,09eh,093h,0dfh	; 1d6b
	defb 08ch,090h,093h,0d1h,0f5h	; 1d7b
; mensaje 59: Las paredes de la habitación lo retienen menos por el Oeste, donde hay una cuña.
	defb 0dfh,0b3h,09eh,08ch,0dfh,08fh,09eh,08dh,09ah,09bh,09ah,08ch,0dfh,09bh,09ah,0dfh	; 1d80
	defb 093h,09eh,0dfh,097h,09eh,09dh,096h,08bh,09eh,09ch,096h,0e7h,091h,0dfh,093h,090h	; 1d90
	defb 0dfh,08dh,09ah,08bh,096h,09ah,091h,09ah,091h,0dfh,092h,09ah,091h,090h,08ch,0dfh	; 1da0
	defb 08fh,090h,08dh,0dfh,09ah,093h,0dfh,0b0h,09ah,08ch,08bh,09ah,0d3h,0dfh,09bh,090h	; 1db0
	defb 091h,09bh,09ah,0dfh,097h,09eh,086h,0dfh,08ah,091h,09eh,0dfh,09ch,08ah,0e5h,09eh	; 1dc0
	defb 0d1h,0f5h	; 1dd0
; mensaje 60: Este muro está cubierto de advertencias sobre lo que cierra... Xibalbá, el infierno maya.
	defb 0bah,08ch,08bh,09ah,0dfh,092h,08ah,08dh,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09ch	; 1dd2
	defb 08ah,09dh,096h,09ah,08dh,08bh,090h,0dfh,09bh,09ah,0dfh,09eh,09bh,089h,09ah,08dh	; 1de2
	defb 08bh,09ah,091h,09ch,096h,09eh,08ch,0dfh,08ch,090h,09dh,08dh,09ah,0dfh,093h,090h	; 1df2
	defb 0dfh,08eh,08ah,09ah,0dfh,09ch,096h,09ah,08dh,08dh,09eh,0d1h,0d1h,0d1h,0dfh,0a7h	; 1e02
	defb 096h,09dh,09eh,093h,09dh,0eah,0d3h,0dfh,09ah,093h,0dfh,096h,091h,099h,096h,09ah	; 1e12
	defb 08dh,091h,090h,0dfh,092h,09eh,086h,09eh,0d1h,0f5h	; 1e22
; mensaje 61: El muro está roto. Puedes ver un retazo de la NADA.
	defb 0bah,093h,0dfh,092h,08ah,08dh,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,08dh,090h,08bh	; 1e2c
	defb 090h,0d1h,0dfh,0afh,08ah,09ah,09bh,09ah,08ch,0dfh,089h,09ah,08dh,0dfh,08ah,091h	; 1e3c
	defb 0dfh,08dh,09ah,08bh,09eh,085h,090h,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,0b1h,0beh	; 1e4c
	defb 0bbh,0beh,0d1h,0f5h	; 1e5c
; mensaje 62: Yum Kcimil, jefe de los Bolontikúes y dios de la muerte, es un repugnante esqueleto. A su alrededor todo queda tristemente helado. 
	defb 0a6h,08ah,092h,0dfh,0b4h,09ch,096h,092h,096h,093h,0d3h,0dfh,095h,09ah,099h,09ah	; 1e60
	defb 0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,0bdh,090h,093h,090h,091h,08bh,096h,094h	; 1e70
	defb 0e6h,09ah,08ch,0dfh,086h,0dfh,09bh,096h,090h,08ch,0dfh,09bh,09ah,0dfh,093h,09eh	; 1e80
	defb 0dfh,092h,08ah,09ah,08dh,08bh,09ah,0d3h,0dfh,09ah,08ch,0dfh,08ah,091h,0dfh,08dh	; 1e90
	defb 09ah,08fh,08ah,098h,091h,09eh,091h,08bh,09ah,0dfh,09ah,08ch,08eh,08ah,09ah,093h	; 1ea0
	defb 09ah,08bh,090h,0d1h,0dfh,0beh,0dfh,08ch,08ah,0dfh,09eh,093h,08dh,09ah,09bh,09ah	; 1eb0
	defb 09bh,090h,08dh,0dfh,08bh,090h,09bh,090h,0dfh,08eh,08ah,09ah,09bh,09eh,0dfh,08bh	; 1ec0
	defb 08dh,096h,08ch,08bh,09ah,092h,09ah,091h,08bh,09ah,0dfh,097h,09ah,093h,09eh,09bh	; 1ed0
	defb 090h,0d1h,0dfh,0f5h	; 1ee0
; mensaje 63: Bolón Dzacab es el dios de las tinieblas y, por lo tanto de Xibalbá. También conocido como Espejo Oscuro, por su escudo. 
	defb 0bdh,090h,093h,0e7h,091h,0dfh,0bbh,085h,09eh,09ch,09eh,09dh,0dfh,09ah,08ch,0dfh	; 1ee4
	defb 09ah,093h,0dfh,09bh,096h,090h,08ch,0dfh,09bh,09ah,0dfh,093h,09eh,08ch,0dfh,08bh	; 1ef4
	defb 096h,091h,096h,09ah,09dh,093h,09eh,08ch,0dfh,086h,0d3h,0dfh,08fh,090h,08dh,0dfh	; 1f04
	defb 093h,090h,0dfh,08bh,09eh,091h,08bh,090h,0dfh,09bh,09ah,0dfh,0a7h,096h,09dh,09eh	; 1f14
	defb 093h,09dh,0eah,0d1h,0dfh,0abh,09eh,092h,09dh,096h,0e9h,091h,0dfh,09ch,090h,091h	; 1f24
	defb 090h,09ch,096h,09bh,090h,0dfh,09ch,090h,092h,090h,0dfh,0bah,08ch,08fh,09ah,095h	; 1f34
	defb 090h,0dfh,0b0h,08ch,09ch,08ah,08dh,090h,0d3h,0dfh,08fh,090h,08dh,0dfh,08ch,08ah	; 1f44
	defb 0dfh,09ah,08ch,09ch,08ah,09bh,090h,0d1h,0dfh,0f5h	; 1f54
; mensaje 64: Ese Espejo ha anulado su voluntad.
	defb 0bah,08ch,09ah,0dfh,0bah,08ch,08fh,09ah,095h,090h,0dfh,097h,09eh,0dfh,09eh,091h	; 1f5e
	defb 08ah,093h,09eh,09bh,090h,0dfh,08ch,08ah,0dfh,089h,090h,093h,08ah,091h,08bh,09eh	; 1f6e
	defb 09bh,0d1h,0f5h	; 1f7e
; mensaje 65: Baja por la pared en fina capa.
	defb 0bdh,09eh,095h,09eh,0dfh,08fh,090h,08dh,0dfh,093h,09eh,0dfh,08fh,09eh,08dh,09ah	; 1f81
	defb 09bh,0dfh,09ah,091h,0dfh,099h,096h,091h,09eh,0dfh,09ch,09eh,08fh,09eh,0d1h,0f5h	; 1f91
; mensaje 66: El agua se ha helado, formando un espejo de hielo.
	defb 0bah,093h,0dfh,09eh,098h,08ah,09eh,0dfh,08ch,09ah,0dfh,097h,09eh,0dfh,097h,09ah	; 1fa1
	defb 093h,09eh,09bh,090h,0d3h,0dfh,099h,090h,08dh,092h,09eh,091h,09bh,090h,0dfh,08ah	; 1fb1
	defb 091h,0dfh,09ah,08ch,08fh,09ah,095h,090h,0dfh,09bh,09ah,0dfh,097h,096h,09ah,093h	; 1fc1
	defb 090h,0d1h,0f5h	; 1fd1
; mensaje 67: Formada por las aguas desbordadas del lago superior.
	defb 0b9h,090h,08dh,092h,09eh,09bh,09eh,0dfh,08fh,090h,08dh,0dfh,093h,09eh,08ch,0dfh	; 1fd4
	defb 09eh,098h,08ah,09eh,08ch,0dfh,09bh,09ah,08ch,09dh,090h,08dh,09bh,09eh,09bh,09eh	; 1fe4
	defb 08ch,0dfh,09bh,09ah,093h,0dfh,093h,09eh,098h,090h,0dfh,08ch,08ah,08fh,09ah,08dh	; 1ff4
	defb 096h,090h,08dh,0d1h,0f5h	; 2004
; mensaje 68: Erizados de púas.
	defb 0bah,08dh,096h,085h,09eh,09bh,090h,08ch,0dfh,09bh,09ah,0dfh,08fh,0e6h,09eh,08ch	; 2009
	defb 0d1h,0f5h	; 2019
; mensaje 69: Cargadas de dátiles.
	defb 0bch,09eh,08dh,098h,09eh,09bh,09eh,08ch,0dfh,09bh,09ah,0dfh,09bh,0eah,08bh,096h	; 201b
	defb 093h,09ah,08ch,0d1h,0f5h	; 202b
; mensaje 70: Pensabas que sólo existía en la mitología...
	defb 0afh,09ah,091h,08ch,09eh,09dh,09eh,08ch,0dfh,08eh,08ah,09ah,0dfh,08ch,0e7h,093h	; 2030
	defb 090h,0dfh,09ah,087h,096h,08ch,08bh,0e8h,09eh,0dfh,09ah,091h,0dfh,093h,09eh,0dfh	; 2040
	defb 092h,096h,08bh,090h,093h,090h,098h,0e8h,09eh,0d1h,0d1h,0d1h,0f5h	; 2050
; mensaje 71: Señor del fuego y dios de los volcanes. LLeva una máscara.
	defb 0ach,09ah,0e5h,090h,08dh,0dfh,09bh,09ah,093h,0dfh,099h,08ah,09ah,098h,090h,0dfh	; 205d
	defb 086h,0dfh,09bh,096h,090h,08ch,0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,089h,090h	; 206d
	defb 093h,09ch,09eh,091h,09ah,08ch,0d1h,0dfh,0b3h,0b3h,09ah,089h,09eh,0dfh,08ah,091h	; 207d
	defb 09eh,0dfh,092h,0eah,08ch,09ch,09eh,08dh,09eh,0d1h,0f5h	; 208d
; mensaje 72: Rapaces enlutadas que vuelan sobre tí.
	defb 0adh,09eh,08fh,09eh,09ch,09ah,08ch,0dfh,09ah,091h,093h,08ah,08bh,09eh,09bh,09eh	; 2098
	defb 08ch,0dfh,08eh,08ah,09ah,0dfh,089h,08ah,09ah,093h,09eh,091h,0dfh,08ch,090h,09dh	; 20a8
	defb 08dh,09ah,0dfh,08bh,0e8h,0d1h,0f5h	; 20b8
; mensaje 73: Molesto y cagón.
	defb 0b2h,090h,093h,09ah,08ch,08bh,090h,0dfh,086h,0dfh,09ch,09eh,098h,0e7h,091h,0d1h	; 20bf
	defb 0f5h	; 20cf
; mensaje 74: Cortado rocoso inescalable.
	defb 0bch,090h,08dh,08bh,09eh,09bh,090h,0dfh,08dh,090h,09ch,090h,08ch,090h,0dfh,096h	; 20d0
	defb 091h,09ah,08ch,09ch,09eh,093h,09eh,09dh,093h,09ah,0d1h,0f5h	; 20e0
; mensaje 75: Buluc Chabtan es el temido Huitzilopochtli azteca, dios guerrero, hijo de Coatlicue. Destronó a Kukulkán...
	defb 0bdh,08ah,093h,08ah,09ch,0dfh,0bch,097h,09eh,09dh,08bh,09eh,091h,0dfh,09ah,08ch	; 20ec
	defb 0dfh,09ah,093h,0dfh,08bh,09ah,092h,096h,09bh,090h,0dfh,0b7h,08ah,096h,08bh,085h	; 20fc
	defb 096h,093h,090h,08fh,090h,09ch,097h,08bh,093h,096h,0dfh,09eh,085h,08bh,09ah,09ch	; 210c
	defb 09eh,0d3h,0dfh,09bh,096h,090h,08ch,0dfh,098h,08ah,09ah,08dh,08dh,09ah,08dh,090h	; 211c
	defb 0d3h,0dfh,097h,096h,095h,090h,0dfh,09bh,09ah,0dfh,0bch,090h,09eh,08bh,093h,096h	; 212c
	defb 09ch,08ah,09ah,0d1h,0dfh,0bbh,09ah,08ch,08bh,08dh,090h,091h,0e7h,0dfh,09eh,0dfh	; 213c
	defb 0b4h,08ah,094h,08ah,093h,094h,0eah,091h,0d1h,0d1h,0d1h,0f5h	; 214c
; mensaje 76: Desciende hasta la puerta del palacio-prisión. 
	defb 0bbh,09ah,08ch,09ch,096h,09ah,091h,09bh,09ah,0dfh,097h,09eh,08ch,08bh,09eh,0dfh	; 2158
	defb 093h,09eh,0dfh,08fh,08ah,09ah,08dh,08bh,09eh,0dfh,09bh,09ah,093h,0dfh,08fh,09eh	; 2168
	defb 093h,09eh,09ch,096h,090h,0d2h,08fh,08dh,096h,08ch,096h,0e7h,091h,0d1h,0dfh,0f5h	; 2178
; mensaje 77: Arbol central del paraiso, cargado de frutos de la vida.
	defb 0beh,08dh,09dh,090h,093h,0dfh,09ch,09ah,091h,08bh,08dh,09eh,093h,0dfh,09bh,09ah	; 2188
	defb 093h,0dfh,08fh,09eh,08dh,09eh,096h,08ch,090h,0d3h,0dfh,09ch,09eh,08dh,098h,09eh	; 2198
	defb 09bh,090h,0dfh,09bh,09ah,0dfh,099h,08dh,08ah,08bh,090h,08ch,0dfh,09bh,09ah,0dfh	; 21a8
	defb 093h,09eh,0dfh,089h,096h,09bh,09eh,0d1h,0f5h	; 21b8
; mensaje 78: Almas de aquellos que no merecen ni un infierno.
	defb 0beh,093h,092h,09eh,08ch,0dfh,09bh,09ah,0dfh,09eh,08eh,08ah,09ah,093h,093h,090h	; 21c1
	defb 08ch,0dfh,08eh,08ah,09ah,0dfh,091h,090h,0dfh,092h,09ah,08dh,09ah,09ch,09ah,091h	; 21d1
	defb 0dfh,091h,096h,0dfh,08ah,091h,0dfh,096h,091h,099h,096h,09ah,08dh,091h,090h,0d1h	; 21e1
	defb 0f5h	; 21f1
; mensaje 79: Una tiene grabado un cono.
	defb 0aah,091h,09eh,0dfh,08bh,096h,09ah,091h,09ah,0dfh,098h,08dh,09eh,09dh,09eh,09bh	; 21f2
	defb 090h,0dfh,08ah,091h,0dfh,09ch,090h,091h,090h,0d1h,0f5h	; 2202
; mensaje 80: Como los conos de Chichén Itzá.
	defb 0bch,090h,092h,090h,0dfh,093h,090h,08ch,0dfh,09ch,090h,091h,090h,08ch,0dfh,09bh	; 220d
	defb 09ah,0dfh,0bch,097h,096h,09ch,097h,0e9h,091h,0dfh,0b6h,08bh,085h,0eah,0d1h,0f5h	; 221d
; mensaje 81: Recia y cerradísima.
	defb 0adh,09ah,09ch,096h,09eh,0dfh,086h,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,0e8h,08ch	; 222d
	defb 096h,092h,09eh,0d1h,0f5h	; 223d
; mensaje 82: La puerta está destrozada.
	defb 0b3h,09eh,0dfh,08fh,08ah,09ah,08dh,08bh,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,09bh	; 2242
	defb 09ah,08ch,08bh,08dh,090h,085h,09eh,09bh,09eh,0d1h,0f5h	; 2252
; mensaje 83: Ves el pasado, el interior de la pirámide iluminado.{12}{11}
	defb 0a9h,09ah,08ch,0dfh,09ah,093h,0dfh,08fh,09eh,08ch,09eh,09bh,090h,0d3h,0dfh,09ah	; 225d
	defb 093h,0dfh,096h,091h,08bh,09ah,08dh,096h,090h,08dh,0dfh,09bh,09ah,0dfh,093h,09eh	; 226d
	defb 0dfh,08fh,096h,08dh,0eah,092h,096h,09bh,09ah,0dfh,096h,093h,08ah,092h,096h,091h	; 227d
	defb 09eh,09bh,090h,0d1h,0f3h,0f4h,0f5h	; 228d
; mensaje 84: Ya no ves bien, el anillo se debilita.
	defb 0a6h,09eh,0dfh,091h,090h,0dfh,089h,09ah,08ch,0dfh,09dh,096h,09ah,091h,0d3h,0dfh	; 2294
	defb 09ah,093h,0dfh,09eh,091h,096h,093h,093h,090h,0dfh,08ch,09ah,0dfh,09bh,09ah,09dh	; 22a4
	defb 096h,093h,096h,08bh,09eh,0d1h,0f5h	; 22b4
; mensaje 85: {12}{11}La energia del anillo se agota y vuelves a tu tiempo.{12}{11}
	defb 0f3h,0f4h,0b3h,09eh,0dfh,09ah,091h,09ah,08dh,098h,096h,09eh,0dfh,09bh,09ah,093h	; 22bb
	defb 0dfh,09eh,091h,096h,093h,093h,090h,0dfh,08ch,09ah,0dfh,09eh,098h,090h,08bh,09eh	; 22cb
	defb 0dfh,086h,0dfh,089h,08ah,09ah,093h,089h,09ah,08ch,0dfh,09eh,0dfh,08bh,08ah,0dfh	; 22db
	defb 08bh,096h,09ah,092h,08fh,090h,0d1h,0f3h,0f4h,0f5h	; 22eb
; mensaje 86: La fuerza del tiempo te impide quitarte _.
	defb 0b3h,09eh,0dfh,099h,08ah,09ah,08dh,085h,09eh,0dfh,09bh,09ah,093h,0dfh,08bh,096h	; 22f5
	defb 09ah,092h,08fh,090h,0dfh,08bh,09ah,0dfh,096h,092h,08fh,096h,09bh,09ah,0dfh,08eh	; 2305
	defb 08ah,096h,08bh,09eh,08dh,08bh,09ah,0dfh,0a0h,0d1h,0f5h	; 2315
; mensaje 87: Está sin energía.
	defb 0bah,08ch,08bh,0eah,0dfh,08ch,096h,091h,0dfh,09ah,091h,09ah,08dh,098h,0e8h,09eh	; 2320
	defb 0d1h,0f5h	; 2330
; mensaje 88: Caes y te desnucas. ¿Aún no sabes lo que pasa al caminar a oscuras? Quizá deberías jugar la Aventura Original...
	defb 0bch,09eh,09ah,08ch,0dfh,086h,0dfh,08bh,09ah,0dfh,09bh,09ah,08ch,091h,08ah,09ch	; 2332
	defb 09eh,08ch,0d1h,0dfh,0edh,0beh,0e6h,091h,0dfh,091h,090h,0dfh,08ch,09eh,09dh,09ah	; 2342
	defb 08ch,0dfh,093h,090h,0dfh,08eh,08ah,09ah,0dfh,08fh,09eh,08ch,09eh,0dfh,09eh,093h	; 2352
	defb 0dfh,09ch,09eh,092h,096h,091h,09eh,08dh,0dfh,09eh,0dfh,090h,08ch,09ch,08ah,08dh	; 2362
	defb 09eh,08ch,0c0h,0dfh,0aeh,08ah,096h,085h,0eah,0dfh,09bh,09ah,09dh,09ah,08dh,0e8h	; 2372
	defb 09eh,08ch,0dfh,095h,08ah,098h,09eh,08dh,0dfh,093h,09eh,0dfh,0beh,089h,09ah,091h	; 2382
	defb 08bh,08ah,08dh,09eh,0dfh,0b0h,08dh,096h,098h,096h,091h,09eh,093h,0d1h,0d1h,0d1h	; 2392
	defb 0f5h	; 23a2
; mensaje 89: Estáis en mundos paralelos, no es posible la comunicación.
	defb 0bah,08ch,08bh,0eah,096h,08ch,0dfh,09ah,091h,0dfh,092h,08ah,091h,09bh,090h,08ch	; 23a3
	defb 0dfh,08fh,09eh,08dh,09eh,093h,09ah,093h,090h,08ch,0d3h,0dfh,091h,090h,0dfh,09ah	; 23b3
	defb 08ch,0dfh,08fh,090h,08ch,096h,09dh,093h,09ah,0dfh,093h,09eh,0dfh,09ch,090h,092h	; 23c3
	defb 08ah,091h,096h,09ch,09eh,09ch,096h,0e7h,091h,0d1h,0f5h	; 23d3
; mensaje 90: De la urna sale humo luminoso
	defb 0bbh,09ah,0dfh,093h,09eh,0dfh,08ah,08dh,091h,09eh,0dfh,08ch,09eh,093h,09ah,0dfh	; 23de
	defb 097h,08ah,092h,090h,0dfh,093h,08ah,092h,096h,091h,090h,08ch,090h,0f5h	; 23ee
; mensaje 91: . Unos sacerdotes están ocupados con sus ritos. 
	defb 0d1h,0dfh,0aah,091h,090h,08ch,0dfh,08ch,09eh,09ch,09ah,08dh,09bh,090h,08bh,09ah	; 23fc
	defb 08ch,0dfh,09ah,08ch,08bh,0eah,091h,0dfh,090h,09ch,08ah,08fh,09eh,09bh,090h,08ch	; 240c
	defb 0dfh,09ch,090h,091h,0dfh,08ch,08ah,08ch,0dfh,08dh,096h,08bh,090h,08ch,0d1h,0dfh	; 241c
	defb 0f5h	; 242c
; mensaje 92: Los sacerdotes ven el cazo moverse solo, hacen una torpe reverencia y huyen a escape.
	defb 0b3h,090h,08ch,0dfh,08ch,09eh,09ch,09ah,08dh,09bh,090h,08bh,09ah,08ch,0dfh,089h	; 242d
	defb 09ah,091h,0dfh,09ah,093h,0dfh,09ch,09eh,085h,090h,0dfh,092h,090h,089h,09ah,08dh	; 243d
	defb 08ch,09ah,0dfh,08ch,090h,093h,090h,0d3h,0dfh,097h,09eh,09ch,09ah,091h,0dfh,08ah	; 244d
	defb 091h,09eh,0dfh,08bh,090h,08dh,08fh,09ah,0dfh,08dh,09ah,089h,09ah,08dh,09ah,091h	; 245d
	defb 09ch,096h,09eh,0dfh,086h,0dfh,097h,08ah,086h,09ah,091h,0dfh,09eh,0dfh,09ah,08ch	; 246d
	defb 09ch,09eh,08fh,09ah,0d1h,0f5h	; 247d
; mensaje 93: sobre el que hay 
	defb 0dfh,08ch,090h,09dh,08dh,09ah,0dfh,09ah,093h,0dfh,08eh,08ah,09ah,0dfh,097h,09eh	; 2483
	defb 086h,0dfh,0f5h	; 2493
; mensaje 94: El soporte es demasiado grande.
	defb 0bah,093h,0dfh,08ch,090h,08fh,090h,08dh,08bh,09ah,0dfh,09ah,08ch,0dfh,09bh,09ah	; 2496
	defb 092h,09eh,08ch,096h,09eh,09bh,090h,0dfh,098h,08dh,09eh,091h,09bh,09ah,0d1h,0f5h	; 24a6
; mensaje 95: Sobre _ hay 
	defb 0ach,090h,09dh,08dh,09ah,0dfh,0a0h,0dfh,097h,09eh,086h,0dfh,0f5h	; 24b6
; mensaje 96: El humo entra en la esfera llenándola.
	defb 0bah,093h,0dfh,097h,08ah,092h,090h,0dfh,09ah,091h,08bh,08dh,09eh,0dfh,09ah,091h	; 24c3
	defb 0dfh,093h,09eh,0dfh,09ah,08ch,099h,09ah,08dh,09eh,0dfh,093h,093h,09ah,091h,0eah	; 24d3
	defb 091h,09bh,090h,093h,09eh,0d1h,0f5h	; 24e3
; mensaje 97: El humo escapa por la ranura.
	defb 0bah,093h,0dfh,097h,08ah,092h,090h,0dfh,09ah,08ch,09ch,09eh,08fh,09eh,0dfh,08fh	; 24ea
	defb 090h,08dh,0dfh,093h,09eh,0dfh,08dh,09eh,091h,08ah,08dh,09eh,0d1h,0f5h	; 24fa
; mensaje 98: El humo se acabó.
	defb 0bah,093h,0dfh,097h,08ah,092h,090h,0dfh,08ch,09ah,0dfh,09eh,09ch,09eh,09dh,0e7h	; 2508
	defb 0d1h,0f5h	; 2518
; mensaje 99: El tapón se ablanda con el calor y se cae.
	defb 0bah,093h,0dfh,08bh,09eh,08fh,0e7h,091h,0dfh,08ch,09ah,0dfh,09eh,09dh,093h,09eh	; 251a
	defb 091h,09bh,09eh,0dfh,09ch,090h,091h,0dfh,09ah,093h,0dfh,09ch,09eh,093h,090h,08dh	; 252a
	defb 0dfh,086h,0dfh,08ch,09ah,0dfh,09ch,09eh,09ah,0d1h,0f5h	; 253a
; mensaje 100: Tapas la ranura con pasta. Pronto se endurece.
	defb 0abh,09eh,08fh,09eh,08ch,0dfh,093h,09eh,0dfh,08dh,09eh,091h,08ah,08dh,09eh,0dfh	; 2545
	defb 09ch,090h,091h,0dfh,08fh,09eh,08ch,08bh,09eh,0d1h,0dfh,0afh,08dh,090h,091h,08bh	; 2555
	defb 090h,0dfh,08ch,09ah,0dfh,09ah,091h,09bh,08ah,08dh,09ah,09ch,09ah,0d1h,0f5h	; 2565
; mensaje 101: Echas _ al fuego, donde se carboniza.
	defb 0bah,09ch,097h,09eh,08ch,0dfh,0a0h,0dfh,09eh,093h,0dfh,099h,08ah,09ah,098h,090h	; 2574
	defb 0d3h,0dfh,09bh,090h,091h,09bh,09ah,0dfh,08ch,09ah,0dfh,09ch,09eh,08dh,09dh,090h	; 2584
	defb 091h,096h,085h,09eh,0d1h,0f5h	; 2594
; mensaje 102: No seas guarro.
	defb 0b1h,090h,0dfh,08ch,09ah,09eh,08ch,0dfh,098h,08ah,09eh,08dh,08dh,090h,0d1h,0f5h	; 259a
; mensaje 103: La pasta está muy dura.
	defb 0b3h,09eh,0dfh,08fh,09eh,08ch,08bh,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,092h,08ah	; 25aa
	defb 086h,0dfh,09bh,08ah,08dh,09eh,0d1h,0f5h	; 25ba
; mensaje 104: Tus pies se fríen...{12}{11}Retrocedes a saltos y te lames las heridas.
	defb 0abh,08ah,08ch,0dfh,08fh,096h,09ah,08ch,0dfh,08ch,09ah,0dfh,099h,08dh,0e8h,09ah	; 25c2
	defb 091h,0d1h,0d1h,0d1h,0f3h,0f4h,0adh,09ah,08bh,08dh,090h,09ch,09ah,09bh,09ah,08ch	; 25d2
	defb 0dfh,09eh,0dfh,08ch,09eh,093h,08bh,090h,08ch,0dfh,086h,0dfh,08bh,09ah,0dfh,093h	; 25e2
	defb 09eh,092h,09ah,08ch,0dfh,093h,09eh,08ch,0dfh,097h,09ah,08dh,096h,09bh,09eh,08ch	; 25f2
	defb 0d1h,0f5h	; 2602
; mensaje 105: Al comer _ quedas insensible.
	defb 0beh,093h,0dfh,09ch,090h,092h,09ah,08dh,0dfh,0a0h,0dfh,08eh,08ah,09ah,09bh,09eh	; 2604
	defb 08ch,0dfh,096h,091h,08ch,09ah,091h,08ch,096h,09dh,093h,09ah,0d1h,0f5h	; 2614
; mensaje 106: Pasas sobre las hirvientes losas sin enterarte. / 
	defb 0afh,09eh,08ch,09eh,08ch,0dfh,08ch,090h,09dh,08dh,09ah,0dfh,093h,09eh,08ch,0dfh	; 2622
	defb 097h,096h,08dh,089h,096h,09ah,091h,08bh,09ah,08ch,0dfh,093h,090h,08ch,09eh,08ch	; 2632
	defb 0dfh,08ch,096h,091h,0dfh,09ah,091h,08bh,09ah,08dh,09eh,08dh,08bh,09ah,0d1h,0f2h	; 2642
	defb 0f5h	; 2652
; mensaje 107: Poco a poco recobras la sensibilidad.
	defb 0afh,090h,09ch,090h,0dfh,09eh,0dfh,08fh,090h,09ch,090h,0dfh,08dh,09ah,09ch,090h	; 2653
	defb 09dh,08dh,09eh,08ch,0dfh,093h,09eh,0dfh,08ch,09ah,091h,08ch,096h,09dh,096h,093h	; 2663
	defb 096h,09bh,09eh,09bh,0d1h,0f5h	; 2673
; mensaje 108: Del mojado suelo surge gas que flota al oeste
	defb 0bbh,09ah,093h,0dfh,092h,090h,095h,09eh,09bh,090h,0dfh,08ch,08ah,09ah,093h,090h	; 2679
	defb 0dfh,08ch,08ah,08dh,098h,09ah,0dfh,098h,09eh,08ch,0dfh,08eh,08ah,09ah,0dfh,099h	; 2689
	defb 093h,090h,08bh,09eh,0dfh,09eh,093h,0dfh,090h,09ah,08ch,08bh,09ah,0f5h	; 2699
; mensaje 109: Ya no hay más gas.
	defb 0a6h,09eh,0dfh,091h,090h,0dfh,097h,09eh,086h,0dfh,092h,0eah,08ch,0dfh,098h,09eh	; 26a7
	defb 08ch,0d1h,0f5h	; 26b7
; mensaje 110: Sigues el rastro del gas.{12}{11}Lo respiras y...{12}{11}¡Mueres entre espasmos!
	defb 0ach,096h,098h,08ah,09ah,08ch,0dfh,09ah,093h,0dfh,08dh,09eh,08ch,08bh,08dh,090h	; 26ba
	defb 0dfh,09bh,09ah,093h,0dfh,098h,09eh,08ch,0d1h,0f3h,0f4h,0b3h,090h,0dfh,08dh,09ah	; 26ca
	defb 08ch,08fh,096h,08dh,09eh,08ch,0dfh,086h,0d1h,0d1h,0d1h,0f3h,0f4h,0eeh,0b2h,08ah	; 26da
	defb 09ah,08dh,09ah,08ch,0dfh,09ah,091h,08bh,08dh,09ah,0dfh,09ah,08ch,08fh,09eh,08ch	; 26ea
	defb 092h,090h,08ch,0deh,0f5h	; 26fa
; mensaje 111: La vasija tapa el agujero, deteniendo el agua.
	defb 0b3h,09eh,0dfh,089h,09eh,08ch,096h,095h,09eh,0dfh,08bh,09eh,08fh,09eh,0dfh,09ah	; 26ff
	defb 093h,0dfh,09eh,098h,08ah,095h,09ah,08dh,090h,0d3h,0dfh,09bh,09ah,08bh,09ah,091h	; 270f
	defb 096h,09ah,091h,09bh,090h,0dfh,09ah,093h,0dfh,09eh,098h,08ah,09eh,0d1h,0f5h	; 271f
; mensaje 112: El agua fluye de nuevo.
	defb 0bah,093h,0dfh,09eh,098h,08ah,09eh,0dfh,099h,093h,08ah,086h,09ah,0dfh,09bh,09ah	; 272e
	defb 0dfh,091h,08ah,09ah,089h,090h,0d1h,0f5h	; 273e
; mensaje 113: Has activado una trampa...{12}{11}¡Las paredes se aproximan!
	defb 0b7h,09eh,08ch,0dfh,09eh,09ch,08bh,096h,089h,09eh,09bh,090h,0dfh,08ah,091h,09eh	; 2746
	defb 0dfh,08bh,08dh,09eh,092h,08fh,09eh,0d1h,0d1h,0d1h,0f3h,0f4h,0eeh,0b3h,09eh,08ch	; 2756
	defb 0dfh,08fh,09eh,08dh,09ah,09bh,09ah,08ch,0dfh,08ch,09ah,0dfh,09eh,08fh,08dh,090h	; 2766
	defb 087h,096h,092h,09eh,091h,0deh,0f5h	; 2776
; mensaje 114: Al entretenerte, los muros se cierran y te laminan...
	defb 0beh,093h,0dfh,09ah,091h,08bh,08dh,09ah,08bh,09ah,091h,09ah,08dh,08bh,09ah,0d3h	; 277d
	defb 0dfh,093h,090h,08ch,0dfh,092h,08ah,08dh,090h,08ch,0dfh,08ch,09ah,0dfh,09ch,096h	; 278d
	defb 09ah,08dh,08dh,09eh,091h,0dfh,086h,0dfh,08bh,09ah,0dfh,093h,09eh,092h,096h,091h	; 279d
	defb 09eh,091h,0d1h,0d1h,0d1h,0f5h	; 27ad
; mensaje 115: ¡Justo a tiempo! Las paredes casi te aplastan...
	defb 0eeh,0b5h,08ah,08ch,08bh,090h,0dfh,09eh,0dfh,08bh,096h,09ah,092h,08fh,090h,0deh	; 27b3
	defb 0dfh,0b3h,09eh,08ch,0dfh,08fh,09eh,08dh,09ah,09bh,09ah,08ch,0dfh,09ch,09eh,08ch	; 27c3
	defb 096h,0dfh,08bh,09ah,0dfh,09eh,08fh,093h,09eh,08ch,08bh,09eh,091h,0d1h,0d1h,0d1h	; 27d3
	defb 0f5h	; 27e3
; mensaje 116: Oyes mecanismos y el suelo vibra debajo de tí.
	defb 0b0h,086h,09ah,08ch,0dfh,092h,09ah,09ch,09eh,091h,096h,08ch,092h,090h,08ch,0dfh	; 27e4
	defb 086h,0dfh,09ah,093h,0dfh,08ch,08ah,09ah,093h,090h,0dfh,089h,096h,09dh,08dh,09eh	; 27f4
	defb 0dfh,09bh,09ah,09dh,09eh,095h,090h,0dfh,09bh,09ah,0dfh,08bh,0e8h,0d1h,0f5h	; 2804
; mensaje 117: ¡El tronco detiene los muros!
	defb 0eeh,0bah,093h,0dfh,08bh,08dh,090h,091h,09ch,090h,0dfh,09bh,09ah,08bh,096h,09ah	; 2813
	defb 091h,09ah,0dfh,093h,090h,08ch,0dfh,092h,08ah,08dh,090h,08ch,0deh,0f5h	; 2823
; mensaje 118: . El paso hacia 
	defb 0d1h,0dfh,0bah,093h,0dfh,08fh,09eh,08ch,090h,0dfh,097h,09eh,09ch,096h,09eh,0dfh	; 2831
	defb 0f5h	; 2841
; mensaje 119: el Oeste
	defb 09ah,093h,0dfh,0b0h,09ah,08ch,08bh,09ah,0f5h	; 2842
; mensaje 120: arriba
	defb 09eh,08dh,08dh,096h,09dh,09eh,0f5h	; 284b
; mensaje 121: está bloqueado por los muros que se han cerrado
	defb 0dfh,09ah,08ch,08bh,0eah,0dfh,09dh,093h,090h,08eh,08ah,09ah,09eh,09bh,090h,0dfh	; 2852
	defb 08fh,090h,08dh,0dfh,093h,090h,08ch,0dfh,092h,08ah,08dh,090h,08ch,0dfh,08eh,08ah	; 2862
	defb 09ah,0dfh,08ch,09ah,0dfh,097h,09eh,091h,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,090h	; 2872
	defb 0f5h	; 2882
; mensaje 122: Empujas _
	defb 0bah,092h,08fh,08ah,095h,09eh,08ch,0dfh,0a0h,0f5h	; 2883
; mensaje 123: @ pesa mucho y no puedes.
	defb 0bfh,0dfh,08fh,09ah,08ch,09eh,0dfh,092h,08ah,09ch,097h,090h,0dfh,086h,0dfh,091h	; 288d
	defb 090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0d1h,0f5h	; 289d
; mensaje 124: La luz de la esfera se refleja en las paredes con tanta fuerza que te hace retroceder. / 
	defb 0b3h,09eh,0dfh,093h,08ah,085h,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,09ah,08ch,099h	; 28a7
	defb 09ah,08dh,09eh,0dfh,08ch,09ah,0dfh,08dh,09ah,099h,093h,09ah,095h,09eh,0dfh,09ah	; 28b7
	defb 091h,0dfh,093h,09eh,08ch,0dfh,08fh,09eh,08dh,09ah,09bh,09ah,08ch,0dfh,09ch,090h	; 28c7
	defb 091h,0dfh,08bh,09eh,091h,08bh,09eh,0dfh,099h,08ah,09ah,08dh,085h,09eh,0dfh,08eh	; 28d7
	defb 08ah,09ah,0dfh,08bh,09ah,0dfh,097h,09eh,09ch,09ah,0dfh,08dh,09ah,08bh,08dh,090h	; 28e7
	defb 09ch,09ah,09bh,09ah,08dh,0d1h,0f2h,0f5h	; 28f7
; mensaje 125: Cubres _ con 
	defb 0bch,08ah,09dh,08dh,09ah,08ch,0dfh,0a0h,0dfh,09ch,090h,091h,0dfh,0f5h	; 28ff
; mensaje 126: La esfera está tapada con la alfombrilla.
	defb 0b3h,09eh,0dfh,09ah,08ch,099h,09ah,08dh,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,08bh	; 290d
	defb 09eh,08fh,09eh,09bh,09eh,0dfh,09ch,090h,091h,0dfh,093h,09eh,0dfh,09eh,093h,099h	; 291d
	defb 090h,092h,09dh,08dh,096h,093h,093h,09eh,0d1h,0f5h	; 292d
; mensaje 127: Está cerrada con llave.
	defb 0bah,08ch,08bh,0eah,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,09eh,0dfh,09ch,090h,091h	; 2937
	defb 0dfh,093h,093h,09eh,089h,09ah,0d1h,0f5h	; 2947
; mensaje 128: Introduces la llave en la ranura y abres la puerta.
	defb 0b6h,091h,08bh,08dh,090h,09bh,08ah,09ch,09ah,08ch,0dfh,093h,09eh,0dfh,093h,093h	; 294f
	defb 09eh,089h,09ah,0dfh,09ah,091h,0dfh,093h,09eh,0dfh,08dh,09eh,091h,08ah,08dh,09eh	; 295f
	defb 0dfh,086h,0dfh,09eh,09dh,08dh,09ah,08ch,0dfh,093h,09eh,0dfh,08fh,08ah,09ah,08dh	; 296f
	defb 08bh,09eh,0d1h,0f5h	; 297f
; mensaje 129: Miras por la ranura 
	defb 0b2h,096h,08dh,09eh,08ch,0dfh,08fh,090h,08dh,0dfh,093h,09eh,0dfh,08dh,09eh,091h	; 2983
	defb 08ah,08dh,09eh,0dfh,0f5h	; 2993
; mensaje 130: y ves la llave puesta al otro lado.
	defb 086h,0dfh,089h,09ah,08ch,0dfh,093h,09eh,0dfh,093h,093h,09eh,089h,09ah,0dfh,08fh	; 2998
	defb 08ah,09ah,08ch,08bh,09eh,0dfh,09eh,093h,0dfh,090h,08bh,08dh,090h,0dfh,093h,09eh	; 29a8
	defb 09bh,090h,0d1h,0f5h	; 29b8
; mensaje 131: y ves una oscura cámara.
	defb 086h,0dfh,089h,09ah,08ch,0dfh,08ah,091h,09eh,0dfh,090h,08ch,09ch,08ah,08dh,09eh	; 29bc
	defb 0dfh,09ch,0eah,092h,09eh,08dh,09eh,0d1h,0f5h	; 29cc
; mensaje 132: Introduces _ en la ranura, cayendo la llave al otro lado.
	defb 0b6h,091h,08bh,08dh,090h,09bh,08ah,09ch,09ah,08ch,0dfh,0a0h,0dfh,09ah,091h,0dfh	; 29d5
	defb 093h,09eh,0dfh,08dh,09eh,091h,08ah,08dh,09eh,0d3h,0dfh,09ch,09eh,086h,09ah,091h	; 29e5
	defb 09bh,090h,0dfh,093h,09eh,0dfh,093h,093h,09eh,089h,09ah,0dfh,09eh,093h,0dfh,090h	; 29f5
	defb 08bh,08dh,090h,0dfh,093h,09eh,09bh,090h,0d1h,0f5h	; 2a05
; mensaje 133: Pasas la alfombrilla por debajo de la puerta. 
	defb 0afh,09eh,08ch,09eh,08ch,0dfh,093h,09eh,0dfh,09eh,093h,099h,090h,092h,09dh,08dh	; 2a0f
	defb 096h,093h,093h,09eh,0dfh,08fh,090h,08dh,0dfh,09bh,09ah,09dh,09eh,095h,090h,0dfh	; 2a1f
	defb 09bh,09ah,0dfh,093h,09eh,0dfh,08fh,08ah,09ah,08dh,08bh,09eh,0d1h,0dfh,0f5h	; 2a2f
; mensaje 134: Alejas la llave al empujarla con la alfombra.
	defb 0beh,093h,09ah,095h,09eh,08ch,0dfh,093h,09eh,0dfh,093h,093h,09eh,089h,09ah,0dfh	; 2a3e
	defb 09eh,093h,0dfh,09ah,092h,08fh,08ah,095h,09eh,08dh,093h,09eh,0dfh,09ch,090h,091h	; 2a4e
	defb 0dfh,093h,09eh,0dfh,09eh,093h,099h,090h,092h,09dh,08dh,09eh,0d1h,0f5h	; 2a5e
; mensaje 135: Te traes con ella la llave, que cae al suelo.
	defb 0abh,09ah,0dfh,08bh,08dh,09eh,09ah,08ch,0dfh,09ch,090h,091h,0dfh,09ah,093h,093h	; 2a6c
	defb 09eh,0dfh,093h,09eh,0dfh,093h,093h,09eh,089h,09ah,0d3h,0dfh,08eh,08ah,09ah,0dfh	; 2a7c
	defb 09ch,09eh,09ah,0dfh,09eh,093h,0dfh,08ch,08ah,09ah,093h,090h,0d1h,0f5h	; 2a8c
; mensaje 136: Bajo la puerta.
	defb 0bdh,09eh,095h,090h,0dfh,093h,09eh,0dfh,08fh,08ah,09ah,08dh,08bh,09eh,0d1h,0f5h	; 2a9a
; mensaje 137: No pierdas tiempo con eso.
	defb 0b1h,090h,0dfh,08fh,096h,09ah,08dh,09bh,09eh,08ch,0dfh,08bh,096h,09ah,092h,08fh	; 2aaa
	defb 090h,0dfh,09ch,090h,091h,0dfh,09ah,08ch,090h,0d1h,0f5h	; 2aba
; mensaje 138: La losa baja y un pasaje se abre al Este. 
	defb 0b3h,09eh,0dfh,093h,090h,08ch,09eh,0dfh,09dh,09eh,095h,09eh,0dfh,086h,0dfh,08ah	; 2ac5
	defb 091h,0dfh,08fh,09eh,08ch,09eh,095h,09ah,0dfh,08ch,09ah,0dfh,09eh,09dh,08dh,09ah	; 2ad5
	defb 0dfh,09eh,093h,0dfh,0bah,08ch,08bh,09ah,0d1h,0dfh,0f5h	; 2ae5
; mensaje 139: La cachiporra traba la losa, dejando el pasaje abierto.
	defb 0b3h,09eh,0dfh,09ch,09eh,09ch,097h,096h,08fh,090h,08dh,08dh,09eh,0dfh,08bh,08dh	; 2af0
	defb 09eh,09dh,09eh,0dfh,093h,09eh,0dfh,093h,090h,08ch,09eh,0d3h,0dfh,09bh,09ah,095h	; 2b00
	defb 09eh,091h,09bh,090h,0dfh,09ah,093h,0dfh,08fh,09eh,08ch,09eh,095h,09ah,0dfh,09eh	; 2b10
	defb 09dh,096h,09ah,08dh,08bh,090h,0d1h,0f5h	; 2b20
; mensaje 140: Te diviertes cantidad.
	defb 0abh,09ah,0dfh,09bh,096h,089h,096h,09ah,08dh,08bh,09ah,08ch,0dfh,09ch,09eh,091h	; 2b28
	defb 08bh,096h,09bh,09eh,09bh,0d1h,0f5h	; 2b38
; mensaje 141: La losa sube y el pasadizo se cierra.
	defb 0b3h,09eh,0dfh,093h,090h,08ch,09eh,0dfh,08ch,08ah,09dh,09ah,0dfh,086h,0dfh,09ah	; 2b3f
	defb 093h,0dfh,08fh,09eh,08ch,09eh,09bh,096h,085h,090h,0dfh,08ch,09ah,0dfh,09ch,096h	; 2b4f
	defb 09ah,08dh,08dh,09eh,0d1h,0f5h	; 2b5f
; mensaje 142: La losa no baja.
	defb 0b3h,09eh,0dfh,093h,090h,08ch,09eh,0dfh,091h,090h,0dfh,09dh,09eh,095h,09eh,0d1h	; 2b65
	defb 0f5h	; 2b75
; mensaje 143: La losa cede bajo el peso del tronco. 
	defb 0b3h,09eh,0dfh,093h,090h,08ch,09eh,0dfh,09ch,09ah,09bh,09ah,0dfh,09dh,09eh,095h	; 2b76
	defb 090h,0dfh,09ah,093h,0dfh,08fh,09ah,08ch,090h,0dfh,09bh,09ah,093h,0dfh,08bh,08dh	; 2b86
	defb 090h,091h,09ch,090h,0d1h,0dfh,0f5h	; 2b96
; mensaje 144: Empujas la losa y pones la porra entre las argollas. 
	defb 0bah,092h,08fh,08ah,095h,09eh,08ch,0dfh,093h,09eh,0dfh,093h,090h,08ch,09eh,0dfh	; 2b9d
	defb 086h,0dfh,08fh,090h,091h,09ah,08ch,0dfh,093h,09eh,0dfh,08fh,090h,08dh,08dh,09eh	; 2bad
	defb 0dfh,09ah,091h,08bh,08dh,09ah,0dfh,093h,09eh,08ch,0dfh,09eh,08dh,098h,090h,093h	; 2bbd
	defb 093h,09eh,08ch,0d1h,0dfh,0f5h	; 2bcd
; mensaje 145: Necesitas algo más largo.
	defb 0b1h,09ah,09ch,09ah,08ch,096h,08bh,09eh,08ch,0dfh,09eh,093h,098h,090h,0dfh,092h	; 2bd3
	defb 0eah,08ch,0dfh,093h,09eh,08dh,098h,090h,0d1h,0f5h	; 2be3
; mensaje 146: Está entre las argollas.
	defb 0bah,08ch,08bh,0eah,0dfh,09ah,091h,08bh,08dh,09ah,0dfh,093h,09eh,08ch,0dfh,09eh	; 2bed
	defb 08dh,098h,090h,093h,093h,09eh,08ch,0d1h,0f5h	; 2bfd
; mensaje 147: El peso de los libros activa un mecanismo.{12}{11}Una losa se abre y ves un pasaje descendente.
	defb 0bah,093h,0dfh,08fh,09ah,08ch,090h,0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,093h	; 2c06
	defb 096h,09dh,08dh,090h,08ch,0dfh,09eh,09ch,08bh,096h,089h,09eh,0dfh,08ah,091h,0dfh	; 2c16
	defb 092h,09ah,09ch,09eh,091h,096h,08ch,092h,090h,0d1h,0f3h,0f4h,0aah,091h,09eh,0dfh	; 2c26
	defb 093h,090h,08ch,09eh,0dfh,08ch,09ah,0dfh,09eh,09dh,08dh,09ah,0dfh,086h,0dfh,089h	; 2c36
	defb 09ah,08ch,0dfh,08ah,091h,0dfh,08fh,09eh,08ch,09eh,095h,09ah,0dfh,09bh,09ah,08ch	; 2c46
	defb 09ch,09ah,091h,09bh,09ah,091h,08bh,09ah,0d1h,0f5h	; 2c56
; mensaje 148: El pasaje se cierra.
	defb 0bah,093h,0dfh,08fh,09eh,08ch,09eh,095h,09ah,0dfh,08ch,09ah,0dfh,09ch,096h,09ah	; 2c60
	defb 08dh,08dh,09eh,0d1h,0f5h	; 2c70
; mensaje 149: . Al fondo ves un estrecho pasaje
	defb 0d1h,0dfh,0beh,093h,0dfh,099h,090h,091h,09bh,090h,0dfh,089h,09ah,08ch,0dfh,08ah	; 2c75
	defb 091h,0dfh,09ah,08ch,08bh,08dh,09ah,09ch,097h,090h,0dfh,08fh,09eh,08ch,09eh,095h	; 2c85
	defb 09ah,0f5h	; 2c95
; mensaje 150: . También ves un gran sol dorado
	defb 0d1h,0dfh,0abh,09eh,092h,09dh,096h,0e9h,091h,0dfh,089h,09ah,08ch,0dfh,08ah,091h	; 2c97
	defb 0dfh,098h,08dh,09eh,091h,0dfh,08ch,090h,093h,0dfh,09bh,090h,08dh,09eh,09bh,090h	; 2ca7
	defb 0f5h	; 2cb7
; mensaje 151: Imposible.
	defb 0b6h,092h,08fh,090h,08ch,096h,09dh,093h,09ah,0d1h,0f5h	; 2cb8
; mensaje 152: La cuña salta. 
	defb 0b3h,09eh,0dfh,09ch,08ah,0e5h,09eh,0dfh,08ch,09eh,093h,08bh,09eh,0d1h,0dfh,0f5h	; 2cc3
; mensaje 153: ¡El enorme sol se te viene encima!
	defb 0eeh,0bah,093h,0dfh,09ah,091h,090h,08dh,092h,09ah,0dfh,08ch,090h,093h,0dfh,08ch	; 2cd3
	defb 09ah,0dfh,08bh,09ah,0dfh,089h,096h,09ah,091h,09ah,0dfh,09ah,091h,09ch,096h,092h	; 2ce3
	defb 09eh,0deh,0f5h	; 2cf3
; mensaje 154: El sol pasa por tu lado y destroza el muro del fondo.
	defb 0bah,093h,0dfh,08ch,090h,093h,0dfh,08fh,09eh,08ch,09eh,0dfh,08fh,090h,08dh,0dfh	; 2cf6
	defb 08bh,08ah,0dfh,093h,09eh,09bh,090h,0dfh,086h,0dfh,09bh,09ah,08ch,08bh,08dh,090h	; 2d06
	defb 085h,09eh,0dfh,09ah,093h,0dfh,092h,08ah,08dh,090h,0dfh,09bh,09ah,093h,0dfh,099h	; 2d16
	defb 090h,091h,09bh,090h,0d1h,0f5h	; 2d26
; mensaje 155: El sol te aplastó. Pareces un sello...
	defb 0bah,093h,0dfh,08ch,090h,093h,0dfh,08bh,09ah,0dfh,09eh,08fh,093h,09eh,08ch,08bh	; 2d2c
	defb 0e7h,0d1h,0dfh,0afh,09eh,08dh,09ah,09ch,09ah,08ch,0dfh,08ah,091h,0dfh,08ch,09ah	; 2d3c
	defb 093h,093h,090h,0d1h,0d1h,0d1h,0f5h	; 2d4c
; mensaje 156: . La bola abrió un agujero en el muro
	defb 0d1h,0dfh,0b3h,09eh,0dfh,09dh,090h,093h,09eh,0dfh,09eh,09dh,08dh,096h,0e7h,0dfh	; 2d53
	defb 08ah,091h,0dfh,09eh,098h,08ah,095h,09ah,08dh,090h,0dfh,09ah,091h,0dfh,09ah,093h	; 2d63
	defb 0dfh,092h,08ah,08dh,090h,0f5h	; 2d73
; mensaje 157: . El sol dorado está atascado aquí
	defb 0d1h,0dfh,0bah,093h,0dfh,08ch,090h,093h,0dfh,09bh,090h,08dh,09eh,09bh,090h,0dfh	; 2d79
	defb 09ah,08ch,08bh,0eah,0dfh,09eh,08bh,09eh,08ch,09ch,09eh,09bh,090h,0dfh,09eh,08eh	; 2d89
	defb 08ah,0e8h,0f5h	; 2d99
; mensaje 158: El sol tapona la cascada
	defb 0bah,093h,0dfh,08ch,090h,093h,0dfh,08bh,09eh,08fh,090h,091h,09eh,0dfh,093h,09eh	; 2d9c
	defb 0dfh,09ch,09eh,08ch,09ch,09eh,09bh,09eh,0f5h	; 2dac
; mensaje 159: Sólo un dios podría.
	defb 0ach,0e7h,093h,090h,0dfh,08ah,091h,0dfh,09bh,096h,090h,08ch,0dfh,08fh,090h,09bh	; 2db5
	defb 08dh,0e8h,09eh,0d1h,0f5h	; 2dc5
; mensaje 160: El ser te mira y camina hacia tí.
	defb 0bah,093h,0dfh,08ch,09ah,08dh,0dfh,08bh,09ah,0dfh,092h,096h,08dh,09eh,0dfh,086h	; 2dca
	defb 0dfh,09ch,09eh,092h,096h,091h,09eh,0dfh,097h,09eh,09ch,096h,09eh,0dfh,08bh,0e8h	; 2dda
	defb 0d1h,0f5h	; 2dea
; mensaje 161: Mejor será guardar las distancias.
	defb 0b2h,09ah,095h,090h,08dh,0dfh,08ch,09ah,08dh,0eah,0dfh,098h,08ah,09eh,08dh,09bh	; 2dec
	defb 09eh,08dh,0dfh,093h,09eh,08ch,0dfh,09bh,096h,08ch,08bh,09eh,091h,09ch,096h,09eh	; 2dfc
	defb 08ch,0d1h,0f5h	; 2e0c
; mensaje 162: Del esqueleto emana intenso frío.
	defb 0bbh,09ah,093h,0dfh,09ah,08ch,08eh,08ah,09ah,093h,09ah,08bh,090h,0dfh,09ah,092h	; 2e0f
	defb 09eh,091h,09eh,0dfh,096h,091h,08bh,09ah,091h,08ch,090h,0dfh,099h,08dh,0e8h,090h	; 2e1f
	defb 0d1h,0f5h	; 2e2f
; mensaje 163: Te estás helando...
	defb 0abh,09ah,0dfh,09ah,08ch,08bh,0eah,08ch,0dfh,097h,09ah,093h,09eh,091h,09bh,090h	; 2e31
	defb 0d1h,0d1h,0d1h,0f5h	; 2e41
; mensaje 164: El hielo te congela.
	defb 0bah,093h,0dfh,097h,096h,09ah,093h,090h,0dfh,08bh,09ah,0dfh,09ch,090h,091h,098h	; 2e45
	defb 09ah,093h,09eh,0d1h,0f5h	; 2e55
; mensaje 165: Eres una estatua de hielo.
	defb 0bah,08dh,09ah,08ch,0dfh,08ah,091h,09eh,0dfh,09ah,08ch,08bh,09eh,08bh,08ah,09eh	; 2e5a
	defb 0dfh,09bh,09ah,0dfh,097h,096h,09ah,093h,090h,0d1h,0f5h	; 2e6a
; mensaje 166: La calavera parece detener al esqueleto, que tras recogerla queda ensimismado.
	defb 0b3h,09eh,0dfh,09ch,09eh,093h,09eh,089h,09ah,08dh,09eh,0dfh,08fh,09eh,08dh,09ah	; 2e75
	defb 09ch,09ah,0dfh,09bh,09ah,08bh,09ah,091h,09ah,08dh,0dfh,09eh,093h,0dfh,09ah,08ch	; 2e85
	defb 08eh,08ah,09ah,093h,09ah,08bh,090h,0d3h,0dfh,08eh,08ah,09ah,0dfh,08bh,08dh,09eh	; 2e95
	defb 08ch,0dfh,08dh,09ah,09ch,090h,098h,09ah,08dh,093h,09eh,0dfh,08eh,08ah,09ah,09bh	; 2ea5
	defb 09eh,0dfh,09ah,091h,08ch,096h,092h,096h,08ch,092h,09eh,09bh,090h,0d1h,0f5h	; 2eb5
; mensaje 167: Parece hipnotizado por la calavera. 
	defb 0afh,09eh,08dh,09ah,09ch,09ah,0dfh,097h,096h,08fh,091h,090h,08bh,096h,085h,09eh	; 2ec4
	defb 09bh,090h,0dfh,08fh,090h,08dh,0dfh,093h,09eh,0dfh,09ch,09eh,093h,09eh,089h,09ah	; 2ed4
	defb 08dh,09eh,0d1h,0dfh,0f5h	; 2ee4
; mensaje 168: Lo intentas, pero ante la mirada del ser retrocedes.
	defb 0b3h,090h,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,08ch,0d3h,0dfh,08fh,09ah,08dh	; 2ee9
	defb 090h,0dfh,09eh,091h,08bh,09ah,0dfh,093h,09eh,0dfh,092h,096h,08dh,09eh,09bh,09eh	; 2ef9
	defb 0dfh,09bh,09ah,093h,0dfh,08ch,09ah,08dh,0dfh,08dh,09ah,08bh,08dh,090h,09ch,09ah	; 2f09
	defb 09bh,09ah,08ch,0d1h,0f5h	; 2f19
; mensaje 169: El agua que bajaba por las paredes se congela.
	defb 0bah,093h,0dfh,09eh,098h,08ah,09eh,0dfh,08eh,08ah,09ah,0dfh,09dh,09eh,095h,09eh	; 2f1e
	defb 09dh,09eh,0dfh,08fh,090h,08dh,0dfh,093h,09eh,08ch,0dfh,08fh,09eh,08dh,09ah,09bh	; 2f2e
	defb 09ah,08ch,0dfh,08ch,09ah,0dfh,09ch,090h,091h,098h,09ah,093h,09eh,0d1h,0f5h	; 2f3e
; mensaje 170: El agua chorrea por todas las paredes
	defb 0bah,093h,0dfh,09eh,098h,08ah,09eh,0dfh,09ch,097h,090h,08dh,08dh,09ah,09eh,0dfh	; 2f4d
	defb 08fh,090h,08dh,0dfh,08bh,090h,09bh,09eh,08ch,0dfh,093h,09eh,08ch,0dfh,08fh,09eh	; 2f5d
	defb 08dh,09ah,09bh,09ah,08ch,0f5h	; 2f6d
; mensaje 171: El agua helada forma pulidos espejos
	defb 0bah,093h,0dfh,09eh,098h,08ah,09eh,0dfh,097h,09ah,093h,09eh,09bh,09eh,0dfh,099h	; 2f73
	defb 090h,08dh,092h,09eh,0dfh,08fh,08ah,093h,096h,09bh,090h,08ch,0dfh,09ah,08ch,08fh	; 2f83
	defb 09ah,095h,090h,08ch,0f5h	; 2f93
; mensaje 172: La vida te vuelve...
	defb 0b3h,09eh,0dfh,089h,096h,09bh,09eh,0dfh,08bh,09ah,0dfh,089h,08ah,09ah,093h,089h	; 2f98
	defb 09ah,0d1h,0d1h,0d1h,0f5h	; 2fa8
; mensaje 173: Eternos rivales, no pueden vencerse físicamente, por lo que Tezcatlipoca alza su escudo y Yum Kcimil es absorbido.
	defb 0bah,08bh,09ah,08dh,091h,090h,08ch,0dfh,08dh,096h,089h,09eh,093h,09ah,08ch,0d3h	; 2fad
	defb 0dfh,091h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,091h,0dfh,089h,09ah,091h,09ch,09ah	; 2fbd
	defb 08dh,08ch,09ah,0dfh,099h,0e8h,08ch,096h,09ch,09eh,092h,09ah,091h,08bh,09ah,0d3h	; 2fcd
	defb 0dfh,08fh,090h,08dh,0dfh,093h,090h,0dfh,08eh,08ah,09ah,0dfh,0abh,09ah,085h,09ch	; 2fdd
	defb 09eh,08bh,093h,096h,08fh,090h,09ch,09eh,0dfh,09eh,093h,085h,09eh,0dfh,08ch,08ah	; 2fed
	defb 0dfh,09ah,08ch,09ch,08ah,09bh,090h,0dfh,086h,0dfh,0a6h,08ah,092h,0dfh,0b4h,09ch	; 2ffd
	defb 096h,092h,096h,093h,0dfh,09ah,08ch,0dfh,09eh,09dh,08ch,090h,08dh,09dh,096h,09bh	; 300d
	defb 090h,0d1h,0f5h	; 301d
; mensaje 174: Tezcatlipoca te enfoca con su espejo oscuro, tras lo cual tu voluntad desaparece.{12}{11}Vagarás eternamente por Xibalbá...
	defb 0abh,09ah,085h,09ch,09eh,08bh,093h,096h,08fh,090h,09ch,09eh,0dfh,08bh,09ah,0dfh	; 3020
	defb 09ah,091h,099h,090h,09ch,09eh,0dfh,09ch,090h,091h,0dfh,08ch,08ah,0dfh,09ah,08ch	; 3030
	defb 08fh,09ah,095h,090h,0dfh,090h,08ch,09ch,08ah,08dh,090h,0d3h,0dfh,08bh,08dh,09eh	; 3040
	defb 08ch,0dfh,093h,090h,0dfh,09ch,08ah,09eh,093h,0dfh,08bh,08ah,0dfh,089h,090h,093h	; 3050
	defb 08ah,091h,08bh,09eh,09bh,0dfh,09bh,09ah,08ch,09eh,08fh,09eh,08dh,09ah,09ch,09ah	; 3060
	defb 0d1h,0f3h,0f4h,0a9h,09eh,098h,09eh,08dh,0eah,08ch,0dfh,09ah,08bh,09ah,08dh,091h	; 3070
	defb 09eh,092h,09ah,091h,08bh,09ah,0dfh,08fh,090h,08dh,0dfh,0a7h,096h,09dh,09eh,093h	; 3080
	defb 09dh,0eah,0d1h,0d1h,0d1h,0f5h	; 3090
; mensaje 175: ve su reflejo en el hielo, perdiendo al instante su voluntad.
	defb 089h,09ah,0dfh,08ch,08ah,0dfh,08dh,09ah,099h,093h,09ah,095h,090h,0dfh,09ah,091h	; 3096
	defb 0dfh,09ah,093h,0dfh,097h,096h,09ah,093h,090h,0d3h,0dfh,08fh,09ah,08dh,09bh,096h	; 30a6
	defb 09ah,091h,09bh,090h,0dfh,09eh,093h,0dfh,096h,091h,08ch,08bh,09eh,091h,08bh,09ah	; 30b6
	defb 0dfh,08ch,08ah,0dfh,089h,090h,093h,08ah,091h,08bh,09eh,09bh,0d1h,0f5h	; 30c6
; mensaje 176: te imita.
	defb 08bh,09ah,0dfh,096h,092h,096h,08bh,09eh,0d1h,0f5h	; 30d4
; mensaje 177: El dios te imita, y su fuerza lanza la bola precipicio abajo.
	defb 0bah,093h,0dfh,09bh,096h,090h,08ch,0dfh,08bh,09ah,0dfh,096h,092h,096h,08bh,09eh	; 30de
	defb 0d3h,0dfh,086h,0dfh,08ch,08ah,0dfh,099h,08ah,09ah,08dh,085h,09eh,0dfh,093h,09eh	; 30ee
	defb 091h,085h,09eh,0dfh,093h,09eh,0dfh,09dh,090h,093h,09eh,0dfh,08fh,08dh,09ah,09ch	; 30fe
	defb 096h,08fh,096h,09ch,096h,090h,0dfh,09eh,09dh,09eh,095h,090h,0d1h,0f5h	; 310e
; mensaje 178: La desdicha parece rodear a Tezcatlipoca, negra sombra empuñando un escudo.
	defb 0b3h,09eh,0dfh,09bh,09ah,08ch,09bh,096h,09ch,097h,09eh,0dfh,08fh,09eh,08dh,09ah	; 311c
	defb 09ch,09ah,0dfh,08dh,090h,09bh,09ah,09eh,08dh,0dfh,09eh,0dfh,0abh,09ah,085h,09ch	; 312c
	defb 09eh,08bh,093h,096h,08fh,090h,09ch,09eh,0d3h,0dfh,091h,09ah,098h,08dh,09eh,0dfh	; 313c
	defb 08ch,090h,092h,09dh,08dh,09eh,0dfh,09ah,092h,08fh,08ah,0e5h,09eh,091h,09bh,090h	; 314c
	defb 0dfh,08ah,091h,0dfh,09ah,08ch,09ch,08ah,09bh,090h,0d1h,0f5h	; 315c
; mensaje 179: El frío es la piel del enorme esqueleto Yum Kcimil.
	defb 0bah,093h,0dfh,099h,08dh,0e8h,090h,0dfh,09ah,08ch,0dfh,093h,09eh,0dfh,08fh,096h	; 3168
	defb 09ah,093h,0dfh,09bh,09ah,093h,0dfh,09ah,091h,090h,08dh,092h,09ah,0dfh,09ah,08ch	; 3178
	defb 08eh,08ah,09ah,093h,09ah,08bh,090h,0dfh,0a6h,08ah,092h,0dfh,0b4h,09ch,096h,092h	; 3188
	defb 096h,093h,0d1h,0f5h	; 3198
; mensaje 180: Tiras _ al agua.
	defb 0abh,096h,08dh,09eh,08ch,0dfh,0a0h,0dfh,09eh,093h,0dfh,09eh,098h,08ah,09eh,0d1h	; 319c
	defb 0f5h	; 31ac
; mensaje 181: La cascada no fluye, dejando ver una grieta al norte
	defb 0b3h,09eh,0dfh,09ch,09eh,08ch,09ch,09eh,09bh,09eh,0dfh,091h,090h,0dfh,099h,093h	; 31ad
	defb 08ah,086h,09ah,0d3h,0dfh,09bh,09ah,095h,09eh,091h,09bh,090h,0dfh,089h,09ah,08dh	; 31bd
	defb 0dfh,08ah,091h,09eh,0dfh,098h,08dh,096h,09ah,08bh,09eh,0dfh,09eh,093h,0dfh,091h	; 31cd
	defb 090h,08dh,08bh,09ah,0f5h	; 31dd
; mensaje 182: Caes.{12}{11}Caes por abismos de espacio y tiempo hasta Xibalbá, el infierno maya.{12}{11}
	defb 0bch,09eh,09ah,08ch,0d1h,0f3h,0f4h,0bch,09eh,09ah,08ch,0dfh,08fh,090h,08dh,0dfh	; 31e2
	defb 09eh,09dh,096h,08ch,092h,090h,08ch,0dfh,09bh,09ah,0dfh,09ah,08ch,08fh,09eh,09ch	; 31f2
	defb 096h,090h,0dfh,086h,0dfh,08bh,096h,09ah,092h,08fh,090h,0dfh,097h,09eh,08ch,08bh	; 3202
	defb 09eh,0dfh,0a7h,096h,09dh,09eh,093h,09dh,0eah,0d3h,0dfh,09ah,093h,0dfh,096h,091h	; 3212
	defb 099h,096h,09ah,08dh,091h,090h,0dfh,092h,09eh,086h,09eh,0d1h,0f3h,0f4h,0f5h	; 3222
; mensaje 183: Cruzas de nuevo a otra dimensión.{12}{11}Mas ahora notas que asciendes del tenebroso Xibalbá.{12}{11}
	defb 0bch,08dh,08ah,085h,09eh,08ch,0dfh,09bh,09ah,0dfh,091h,08ah,09ah,089h,090h,0dfh	; 3231
	defb 09eh,0dfh,090h,08bh,08dh,09eh,0dfh,09bh,096h,092h,09ah,091h,08ch,096h,0e7h,091h	; 3241
	defb 0d1h,0f3h,0f4h,0b2h,09eh,08ch,0dfh,09eh,097h,090h,08dh,09eh,0dfh,091h,090h,08bh	; 3251
	defb 09eh,08ch,0dfh,08eh,08ah,09ah,0dfh,09eh,08ch,09ch,096h,09ah,091h,09bh,09ah,08ch	; 3261
	defb 0dfh,09bh,09ah,093h,0dfh,08bh,09ah,091h,09ah,09dh,08dh,090h,08ch,090h,0dfh,0a7h	; 3271
	defb 096h,09dh,09eh,093h,09dh,0eah,0d1h,0f3h,0f4h,0f5h	; 3281
; mensaje 184: ¡Oh! ¡Ah! ¡Qué rica y refrescante!
	defb 0eeh,0b0h,097h,0deh,0dfh,0eeh,0beh,097h,0deh,0dfh,0eeh,0aeh,08ah,0e9h,0dfh,08dh	; 328b
	defb 096h,09ch,09eh,0dfh,086h,0dfh,08dh,09ah,099h,08dh,09ah,08ch,09ch,09eh,091h,08bh	; 329b
	defb 09ah,0deh,0f5h	; 32ab
; mensaje 185: ¡El agua te paraliza y congela!
	defb 0eeh,0bah,093h,0dfh,09eh,098h,08ah,09eh,0dfh,08bh,09ah,0dfh,08fh,09eh,08dh,09eh	; 32ae
	defb 093h,096h,085h,09eh,0dfh,086h,0dfh,09ch,090h,091h,098h,09ah,093h,09eh,0deh,0f5h	; 32be
; mensaje 186: Clavas una púa en cada dátil.
	defb 0bch,093h,09eh,089h,09eh,08ch,0dfh,08ah,091h,09eh,0dfh,08fh,0e6h,09eh,0dfh,09ah	; 32ce
	defb 091h,0dfh,09ch,09eh,09bh,09eh,0dfh,09bh,0eah,08bh,096h,093h,0d1h,0f5h	; 32de
; mensaje 187: Estúpidamente te comes los mortales dátiles, que tras desgarrarte el cuerpo por dentro te producen una lenta agonía y al fin la muerte.
	defb 0bah,08ch,08bh,0e6h,08fh,096h,09bh,09eh,092h,09ah,091h,08bh,09ah,0dfh,08bh,09ah	; 32ec
	defb 0dfh,09ch,090h,092h,09ah,08ch,0dfh,093h,090h,08ch,0dfh,092h,090h,08dh,08bh,09eh	; 32fc
	defb 093h,09ah,08ch,0dfh,09bh,0eah,08bh,096h,093h,09ah,08ch,0d3h,0dfh,08eh,08ah,09ah	; 330c
	defb 0dfh,08bh,08dh,09eh,08ch,0dfh,09bh,09ah,08ch,098h,09eh,08dh,08dh,09eh,08dh,08bh	; 331c
	defb 09ah,0dfh,09ah,093h,0dfh,09ch,08ah,09ah,08dh,08fh,090h,0dfh,08fh,090h,08dh,0dfh	; 332c
	defb 09bh,09ah,091h,08bh,08dh,090h,0dfh,08bh,09ah,0dfh,08fh,08dh,090h,09bh,08ah,09ch	; 333c
	defb 09ah,091h,0dfh,08ah,091h,09eh,0dfh,093h,09ah,091h,08bh,09eh,0dfh,09eh,098h,090h	; 334c
	defb 091h,0e8h,09eh,0dfh,086h,0dfh,09eh,093h,0dfh,099h,096h,091h,0dfh,093h,09eh,0dfh	; 335c
	defb 092h,08ah,09ah,08dh,08bh,09ah,0d1h,0f5h	; 336c
; mensaje 188: Rellenos de púas.
	defb 0adh,09ah,093h,093h,09ah,091h,090h,08ch,0dfh,09bh,09ah,0dfh,08fh,0e6h,09eh,08ch	; 3374
	defb 0d1h,0f5h	; 3384
; mensaje 189: De pronto, se yergue ante tí el gigante Sipac. 
	defb 0bbh,09ah,0dfh,08fh,08dh,090h,091h,08bh,090h,0d3h,0dfh,08ch,09ah,0dfh,086h,09ah	; 3386
	defb 08dh,098h,08ah,09ah,0dfh,09eh,091h,08bh,09ah,0dfh,08bh,0e8h,0dfh,09ah,093h,0dfh	; 3396
	defb 098h,096h,098h,09eh,091h,08bh,09ah,0dfh,0ach,096h,08fh,09eh,09ch,0d1h,0dfh,0f5h	; 33a6
; mensaje 190: Al sur se alza el imponente volcán Sipac. 
	defb 0beh,093h,0dfh,08ch,08ah,08dh,0dfh,08ch,09ah,0dfh,09eh,093h,085h,09eh,0dfh,09ah	; 33b6
	defb 093h,0dfh,096h,092h,08fh,090h,091h,09ah,091h,08bh,09ah,0dfh,089h,090h,093h,09ch	; 33c6
	defb 0eah,091h,0dfh,0ach,096h,08fh,09eh,09ch,0d1h,0dfh,0f5h	; 33d6
; mensaje 191: te ve y se acerca agresivo
	defb 08bh,09ah,0dfh,089h,09ah,0dfh,086h,0dfh,08ch,09ah,0dfh,09eh,09ch,09ah,08dh,09ch	; 33e1
	defb 09eh,0dfh,09eh,098h,08dh,09ah,08ch,096h,089h,090h,0f5h	; 33f1
; mensaje 192: . Se fija un momento en los dátiles del sucio suelo, pero al momento se vuelve hacia tí
	defb 0d1h,0dfh,0ach,09ah,0dfh,099h,096h,095h,09eh,0dfh,08ah,091h,0dfh,092h,090h,092h	; 33fc
	defb 09ah,091h,08bh,090h,0dfh,09ah,091h,0dfh,093h,090h,08ch,0dfh,09bh,0eah,08bh,096h	; 340c
	defb 093h,09ah,08ch,0dfh,09bh,09ah,093h,0dfh,08ch,08ah,09ch,096h,090h,0dfh,08ch,08ah	; 341c
	defb 09ah,093h,090h,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,09eh,093h,0dfh,092h,090h,092h	; 342c
	defb 09ah,091h,08bh,090h,0dfh,08ch,09ah,0dfh,089h,08ah,09ah,093h,089h,09ah,0dfh,097h	; 343c
	defb 09eh,09ch,096h,09eh,0dfh,08bh,0e8h,0f5h	; 344c
; mensaje 193: . La cesta de dátiles llama su atención, y sin soltarte se los come
	defb 0d1h,0dfh,0b3h,09eh,0dfh,09ch,09ah,08ch,08bh,09eh,0dfh,09bh,09ah,0dfh,09bh,0eah	; 3454
	defb 08bh,096h,093h,09ah,08ch,0dfh,093h,093h,09eh,092h,09eh,0dfh,08ch,08ah,0dfh,09eh	; 3464
	defb 08bh,09ah,091h,09ch,096h,0e7h,091h,0d3h,0dfh,086h,0dfh,08ch,096h,091h,0dfh,08ch	; 3474
	defb 090h,093h,08bh,09eh,08dh,08bh,09ah,0dfh,08ch,09ah,0dfh,093h,090h,08ch,0dfh,09ch	; 3484
	defb 090h,092h,09ah,0f5h	; 3494
; mensaje 194: apartando las púas
	defb 0dfh,09eh,08fh,09eh,08dh,08bh,09eh,091h,09bh,090h,0dfh,093h,09eh,08ch,0dfh,08fh	; 3498
	defb 0e6h,09eh,08ch,0f5h	; 34a8
; mensaje 195: . Acto seguido eres devorado. 
	defb 0d1h,0dfh,0beh,09ch,08bh,090h,0dfh,08ch,09ah,098h,08ah,096h,09bh,090h,0dfh,09ah	; 34ac
	defb 08dh,09ah,08ch,0dfh,09bh,09ah,089h,090h,08dh,09eh,09bh,090h,0d1h,0dfh,0f5h	; 34bc
; mensaje 196: . Al momento, te suelta y entre estertores cae al suelo, quedando incrustado en él y, como dice la mitología, "formando un nuevo volcán".
	defb 0d1h,0dfh,0beh,093h,0dfh,092h,090h,092h,09ah,091h,08bh,090h,0d3h,0dfh,08bh,09ah	; 34cb
	defb 0dfh,08ch,08ah,09ah,093h,08bh,09eh,0dfh,086h,0dfh,09ah,091h,08bh,08dh,09ah,0dfh	; 34db
	defb 09ah,08ch,08bh,09ah,08dh,08bh,090h,08dh,09ah,08ch,0dfh,09ch,09eh,09ah,0dfh,09eh	; 34eb
	defb 093h,0dfh,08ch,08ah,09ah,093h,090h,0d3h,0dfh,08eh,08ah,09ah,09bh,09eh,091h,09bh	; 34fb
	defb 090h,0dfh,096h,091h,09ch,08dh,08ah,08ch,08bh,09eh,09bh,090h,0dfh,09ah,091h,0dfh	; 350b
	defb 0e9h,093h,0dfh,086h,0d3h,0dfh,09ch,090h,092h,090h,0dfh,09bh,096h,09ch,09ah,0dfh	; 351b
	defb 093h,09eh,0dfh,092h,096h,08bh,090h,093h,090h,098h,0e8h,09eh,0d3h,0dfh,0ddh,099h	; 352b
	defb 090h,08dh,092h,09eh,091h,09bh,090h,0dfh,08ah,091h,0dfh,091h,08ah,09ah,089h,090h	; 353b
	defb 0dfh,089h,090h,093h,09ch,0eah,091h,0ddh,0d1h,0f5h	; 354b
; mensaje 197: Oyes un grito y un estruendo, por lo que Sipac ha debido comer los dátiles. Si la mitología no falla, se habrá convertido en volcán.
	defb 0b0h,086h,09ah,08ch,0dfh,08ah,091h,0dfh,098h,08dh,096h,08bh,090h,0dfh,086h,0dfh	; 3555
	defb 08ah,091h,0dfh,09ah,08ch,08bh,08dh,08ah,09ah,091h,09bh,090h,0d3h,0dfh,08fh,090h	; 3565
	defb 08dh,0dfh,093h,090h,0dfh,08eh,08ah,09ah,0dfh,0ach,096h,08fh,09eh,09ch,0dfh,097h	; 3575
	defb 09eh,0dfh,09bh,09ah,09dh,096h,09bh,090h,0dfh,09ch,090h,092h,09ah,08dh,0dfh,093h	; 3585
	defb 090h,08ch,0dfh,09bh,0eah,08bh,096h,093h,09ah,08ch,0d1h,0dfh,0ach,096h,0dfh,093h	; 3595
	defb 09eh,0dfh,092h,096h,08bh,090h,093h,090h,098h,0e8h,09eh,0dfh,091h,090h,0dfh,099h	; 35a5
	defb 09eh,093h,093h,09eh,0d3h,0dfh,08ch,09ah,0dfh,097h,09eh,09dh,08dh,0eah,0dfh,09ch	; 35b5
	defb 090h,091h,089h,09ah,08dh,08bh,096h,09bh,090h,0dfh,09ah,091h,0dfh,089h,090h,093h	; 35c5
	defb 09ch,0eah,091h,0d1h,0f5h	; 35d5
; mensaje 198: El tóxico humo quema tus pulmones.
	defb 0bah,093h,0dfh,08bh,0e7h,087h,096h,09ch,090h,0dfh,097h,08ah,092h,090h,0dfh,08eh	; 35da
	defb 08ah,09ah,092h,09eh,0dfh,08bh,08ah,08ch,0dfh,08fh,08ah,093h,092h,090h,091h,09ah	; 35ea
	defb 08ch,0d1h,0f5h	; 35fa
; mensaje 199: La máscara te protege del humo.
	defb 0b3h,09eh,0dfh,092h,0eah,08ch,09ch,09eh,08dh,09eh,0dfh,08bh,09ah,0dfh,08fh,08dh	; 35fd
	defb 090h,08bh,09ah,098h,09ah,0dfh,09bh,09ah,093h,0dfh,097h,08ah,092h,090h,0d1h,0f5h	; 360d
; mensaje 200: Ante ti está Xiutecutli. 
	defb 0beh,091h,08bh,09ah,0dfh,08bh,096h,0dfh,09ah,08ch,08bh,0eah,0dfh,0a7h,096h,08ah	; 361d
	defb 08bh,09ah,09ch,08ah,08bh,093h,096h,0d1h,0dfh,0f5h	; 362d
; mensaje 201: alza la mirada y dice "¿Puedes endulzar mi amarga vida?".
	defb 09eh,093h,085h,09eh,0dfh,093h,09eh,0dfh,092h,096h,08dh,09eh,09bh,09eh,0dfh,086h	; 3637
	defb 0dfh,09bh,096h,09ch,09ah,0dfh,0ddh,0edh,0afh,08ah,09ah,09bh,09ah,08ch,0dfh,09ah	; 3647
	defb 091h,09bh,08ah,093h,085h,09eh,08dh,0dfh,092h,096h,0dfh,09eh,092h,09eh,08dh,098h	; 3657
	defb 09eh,0dfh,089h,096h,09bh,09eh,0c0h,0ddh,0d1h,0f5h	; 3667
; mensaje 202: exclama "¡Gracias, mortal!" y cogiendo el cuenco añade: "Toma mi máscara a cambio" marchándose a continuación.
	defb 09ah,087h,09ch,093h,09eh,092h,09eh,0dfh,0ddh,0eeh,0b8h,08dh,09eh,09ch,096h,09eh	; 3671
	defb 08ch,0d3h,0dfh,092h,090h,08dh,08bh,09eh,093h,0deh,0ddh,0dfh,086h,0dfh,09ch,090h	; 3681
	defb 098h,096h,09ah,091h,09bh,090h,0dfh,09ah,093h,0dfh,09ch,08ah,09ah,091h,09ch,090h	; 3691
	defb 0dfh,09eh,0e5h,09eh,09bh,09ah,0c5h,0dfh,0ddh,0abh,090h,092h,09eh,0dfh,092h,096h	; 36a1
	defb 0dfh,092h,0eah,08ch,09ch,09eh,08dh,09eh,0dfh,09eh,0dfh,09ch,09eh,092h,09dh,096h	; 36b1
	defb 090h,0ddh,0dfh,092h,09eh,08dh,09ch,097h,0eah,091h,09bh,090h,08ch,09ah,0dfh,09eh	; 36c1
	defb 0dfh,09ch,090h,091h,08bh,096h,091h,08ah,09eh,09ch,096h,0e7h,091h,0d1h,0f5h	; 36d1
; mensaje 203: necesita un dulce estímulo para que te haga caso.
	defb 091h,09ah,09ch,09ah,08ch,096h,08bh,09eh,0dfh,08ah,091h,0dfh,09bh,08ah,093h,09ch	; 36e0
	defb 09ah,0dfh,09ah,08ch,08bh,0e8h,092h,08ah,093h,090h,0dfh,08fh,09eh,08dh,09eh,0dfh	; 36f0
	defb 08eh,08ah,09ah,0dfh,08bh,09ah,0dfh,097h,09eh,098h,09eh,0dfh,09ch,09eh,08ch,090h	; 3700
	defb 0d1h,0f5h	; 3710
; mensaje 204: Haces un par de tapones con la cera. 
	defb 0b7h,09eh,09ch,09ah,08ch,0dfh,08ah,091h,0dfh,08fh,09eh,08dh,0dfh,09bh,09ah,0dfh	; 3712
	defb 08bh,09eh,08fh,090h,091h,09ah,08ch,0dfh,09ch,090h,091h,0dfh,093h,09eh,0dfh,09ch	; 3722
	defb 09ah,08dh,09eh,0d1h,0dfh,0f5h	; 3732
; mensaje 205: Te tapas los oidos con _.
	defb 0abh,09ah,0dfh,08bh,09eh,08fh,09eh,08ch,0dfh,093h,090h,08ch,0dfh,090h,096h,09bh	; 3738
	defb 090h,08ch,0dfh,09ch,090h,091h,0dfh,0a0h,0d1h,0f5h	; 3748
; mensaje 206: Sientes que la fuerza te invade.
	defb 0ach,096h,09ah,091h,08bh,09ah,08ch,0dfh,08eh,08ah,09ah,0dfh,093h,09eh,0dfh,099h	; 3752
	defb 08ah,09ah,08dh,085h,09eh,0dfh,08bh,09ah,0dfh,096h,091h,089h,09eh,09bh,09ah,0d1h	; 3762
	defb 0f5h	; 3772
; mensaje 207: Vacías _ en el suelo.
	defb 0a9h,09eh,09ch,0e8h,09eh,08ch,0dfh,0a0h,0dfh,09ah,091h,0dfh,09ah,093h,0dfh,08ch	; 3773
	defb 08ah,09ah,093h,090h,0d1h,0f5h	; 3783
; mensaje 208: Sin contenido, el frasco se pulveriza.
	defb 0ach,096h,091h,0dfh,09ch,090h,091h,08bh,09ah,091h,096h,09bh,090h,0d3h,0dfh,09ah	; 3789
	defb 093h,0dfh,099h,08dh,09eh,08ch,09ch,090h,0dfh,08ch,09ah,0dfh,08fh,08ah,093h,089h	; 3799
	defb 09ah,08dh,096h,085h,09eh,0d1h,0f5h	; 37a9
; mensaje 209: Un suave canto te atrae.
	defb 0aah,091h,0dfh,08ch,08ah,09eh,089h,09ah,0dfh,09ch,09eh,091h,08bh,090h,0dfh,08bh	; 37b0
	defb 09ah,0dfh,09eh,08bh,08dh,09eh,09ah,0d1h,0f5h	; 37c0
; mensaje 210: El hipnótico canto de las piedras se ha apoderado de tí.{12}{11}Te has transformado en otra de las rocas que adornan el lugar.
	defb 0bah,093h,0dfh,097h,096h,08fh,091h,0e7h,08bh,096h,09ch,090h,0dfh,09ch,09eh,091h	; 37c9
	defb 08bh,090h,0dfh,09bh,09ah,0dfh,093h,09eh,08ch,0dfh,08fh,096h,09ah,09bh,08dh,09eh	; 37d9
	defb 08ch,0dfh,08ch,09ah,0dfh,097h,09eh,0dfh,09eh,08fh,090h,09bh,09ah,08dh,09eh,09bh	; 37e9
	defb 090h,0dfh,09bh,09ah,0dfh,08bh,0e8h,0d1h,0f3h,0f4h,0abh,09ah,0dfh,097h,09eh,08ch	; 37f9
	defb 0dfh,08bh,08dh,09eh,091h,08ch,099h,090h,08dh,092h,09eh,09bh,090h,0dfh,09ah,091h	; 3809
	defb 0dfh,090h,08bh,08dh,09eh,0dfh,09bh,09ah,0dfh,093h,09eh,08ch,0dfh,08dh,090h,09ch	; 3819
	defb 09eh,08ch,0dfh,08eh,08ah,09ah,0dfh,09eh,09bh,090h,08dh,091h,09eh,091h,0dfh,09ah	; 3829
	defb 093h,0dfh,093h,08ah,098h,09eh,08dh,0d1h,0f5h	; 3839
; mensaje 211: Zyanya cobra vida ante tí, y tras aceptar tu flor te entrega un nuevo filtro, tras lo cual vuelve a su estado pétreo.
	defb 0a5h,086h,09eh,091h,086h,09eh,0dfh,09ch,090h,09dh,08dh,09eh,0dfh,089h,096h,09bh	; 3842
	defb 09eh,0dfh,09eh,091h,08bh,09ah,0dfh,08bh,0e8h,0d3h,0dfh,086h,0dfh,08bh,08dh,09eh	; 3852
	defb 08ch,0dfh,09eh,09ch,09ah,08fh,08bh,09eh,08dh,0dfh,08bh,08ah,0dfh,099h,093h,090h	; 3862
	defb 08dh,0dfh,08bh,09ah,0dfh,09ah,091h,08bh,08dh,09ah,098h,09eh,0dfh,08ah,091h,0dfh	; 3872
	defb 091h,08ah,09ah,089h,090h,0dfh,099h,096h,093h,08bh,08dh,090h,0d3h,0dfh,08bh,08dh	; 3882
	defb 09eh,08ch,0dfh,093h,090h,0dfh,09ch,08ah,09eh,093h,0dfh,089h,08ah,09ah,093h,089h	; 3892
	defb 09ah,0dfh,09eh,0dfh,08ch,08ah,0dfh,09ah,08ch,08bh,09eh,09bh,090h,0dfh,08fh,0e9h	; 38a2
	defb 08bh,08dh,09ah,090h,0d1h,0f5h	; 38b2
; mensaje 212: Los tapones se derriten.
	defb 0b3h,090h,08ch,0dfh,08bh,09eh,08fh,090h,091h,09ah,08ch,0dfh,08ch,09ah,0dfh,09bh	; 38b8
	defb 09ah,08dh,08dh,096h,08bh,09ah,091h,0d1h,0f5h	; 38c8
; mensaje 213: Vaya... ése parece... ¡es Kuill! Y se está acercando... 
	defb 0dfh,0a9h,09eh,086h,09eh,0d1h,0d1h,0d1h,0dfh,0e9h,08ch,09ah,0dfh,08fh,09eh,08dh	; 38d1
	defb 09ah,09ch,09ah,0d1h,0d1h,0d1h,0dfh,0eeh,09ah,08ch,0dfh,0b4h,08ah,096h,093h,093h	; 38e1
	defb 0deh,0dfh,0a6h,0dfh,08ch,09ah,0dfh,09ah,08ch,08bh,0eah,0dfh,09eh,09ch,09ah,08dh	; 38f1
	defb 09ch,09eh,091h,09bh,090h,0d1h,0d1h,0d1h,0dfh,0f5h	; 3901
; mensaje 214: Ven... Aaark... Ven
	defb 0a9h,09ah,091h,0d1h,0d1h,0d1h,0dfh,0beh,09eh,09eh,08dh,094h,0d1h,0d1h,0d1h,0dfh	; 390b
	defb 0a9h,09ah,091h,0f5h	; 391b
; mensaje 215: insiste en que le sigas.
	defb 096h,091h,08ch,096h,08ch,08bh,09ah,0dfh,09ah,091h,0dfh,08eh,08ah,09ah,0dfh,093h	; 391f
	defb 09ah,0dfh,08ch,096h,098h,09eh,08ch,0d1h,0f5h	; 392f
; mensaje 216: Desoyendo a Kuill, vuelves a los humos. / 
	defb 0bbh,09ah,08ch,090h,086h,09ah,091h,09bh,090h,0dfh,09eh,0dfh,0b4h,08ah,096h,093h	; 3938
	defb 093h,0d3h,0dfh,089h,08ah,09ah,093h,089h,09ah,08ch,0dfh,09eh,0dfh,093h,090h,08ch	; 3948
	defb 0dfh,097h,08ah,092h,090h,08ch,0d1h,0f2h,0f5h	; 3958
; mensaje 217: se dirige hacia la montaña y te guía por senderos y caminos.{12}{11}Cuando te ve encaminado, vuelve con los suyos.
	defb 08ch,09ah,0dfh,09bh,096h,08dh,096h,098h,09ah,0dfh,097h,09eh,09ch,096h,09eh,0dfh	; 3961
	defb 093h,09eh,0dfh,092h,090h,091h,08bh,09eh,0e5h,09eh,0dfh,086h,0dfh,08bh,09ah,0dfh	; 3971
	defb 098h,08ah,0e8h,09eh,0dfh,08fh,090h,08dh,0dfh,08ch,09ah,091h,09bh,09ah,08dh,090h	; 3981
	defb 08ch,0dfh,086h,0dfh,09ch,09eh,092h,096h,091h,090h,08ch,0d1h,0f3h,0f4h,0bch,08ah	; 3991
	defb 09eh,091h,09bh,090h,0dfh,08bh,09ah,0dfh,089h,09ah,0dfh,09ah,091h,09ch,09eh,092h	; 39a1
	defb 096h,091h,09eh,09bh,090h,0d3h,0dfh,089h,08ah,09ah,093h,089h,09ah,0dfh,09ch,090h	; 39b1
	defb 091h,0dfh,093h,090h,08ch,0dfh,08ch,08ah,086h,090h,08ch,0d1h,0f5h	; 39c1
; mensaje 218: Escalas hasta alcanzar una altura mortal y, lógicamente, te despeñas.
	defb 0bah,08ch,09ch,09eh,093h,09eh,08ch,0dfh,097h,09eh,08ch,08bh,09eh,0dfh,09eh,093h	; 39ce
	defb 09ch,09eh,091h,085h,09eh,08dh,0dfh,08ah,091h,09eh,0dfh,09eh,093h,08bh,08ah,08dh	; 39de
	defb 09eh,0dfh,092h,090h,08dh,08bh,09eh,093h,0dfh,086h,0d3h,0dfh,093h,0e7h,098h,096h	; 39ee
	defb 09ch,09eh,092h,09ah,091h,08bh,09ah,0d3h,0dfh,08bh,09ah,0dfh,09bh,09ah,08ch,08fh	; 39fe
	defb 09ah,0e5h,09eh,08ch,0d1h,0f5h	; 3a0e
; mensaje 219: Sin la ayuda de Kuill sería una locura.
	defb 0ach,096h,091h,0dfh,093h,09eh,0dfh,09eh,086h,08ah,09bh,09eh,0dfh,09bh,09ah,0dfh	; 3a14
	defb 0b4h,08ah,096h,093h,093h,0dfh,08ch,09ah,08dh,0e8h,09eh,0dfh,08ah,091h,09eh,0dfh	; 3a24
	defb 093h,090h,09ch,08ah,08dh,09eh,0d1h,0f5h	; 3a34
; mensaje 220: Vagas un rato y luego vuelves aburrido.
	defb 0a9h,09eh,098h,09eh,08ch,0dfh,08ah,091h,0dfh,08dh,09eh,08bh,090h,0dfh,086h,0dfh	; 3a3c
	defb 093h,08ah,09ah,098h,090h,0dfh,089h,08ah,09ah,093h,089h,09ah,08ch,0dfh,09eh,09dh	; 3a4c
	defb 08ah,08dh,08dh,096h,09bh,090h,0d1h,0f5h	; 3a5c
; mensaje 221: Te has desnucado contra una dura roca.
	defb 0abh,09ah,0dfh,097h,09eh,08ch,0dfh,09bh,09ah,08ch,091h,08ah,09ch,09eh,09bh,090h	; 3a64
	defb 0dfh,09ch,090h,091h,08bh,08dh,09eh,0dfh,08ah,091h,09eh,0dfh,09bh,08ah,08dh,09eh	; 3a74
	defb 0dfh,08dh,090h,09ch,09eh,0d1h,0f5h	; 3a84
; mensaje 222: Guardando el paso al norte se encuentra Huitzilopochtli. 
	defb 0b8h,08ah,09eh,08dh,09bh,09eh,091h,09bh,090h,0dfh,09ah,093h,0dfh,08fh,09eh,08ch	; 3a8b
	defb 090h,0dfh,09eh,093h,0dfh,091h,090h,08dh,08bh,09ah,0dfh,08ch,09ah,0dfh,09ah,091h	; 3a9b
	defb 09ch,08ah,09ah,091h,08bh,08dh,09eh,0dfh,0b7h,08ah,096h,08bh,085h,096h,093h,090h	; 3aab
	defb 08fh,090h,09ch,097h,08bh,093h,096h,0d1h,0dfh,0f5h	; 3abb
; mensaje 223: Lo intentas, pero el gran Huitzilopochtli te alcanza
	defb 0b3h,090h,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,08ch,0d3h,0dfh,08fh,09ah,08dh	; 3ac5
	defb 090h,0dfh,09ah,093h,0dfh,098h,08dh,09eh,091h,0dfh,0b7h,08ah,096h,08bh,085h,096h	; 3ad5
	defb 093h,090h,08fh,090h,09ch,097h,08bh,093h,096h,0dfh,08bh,09ah,0dfh,09eh,093h,09ch	; 3ae5
	defb 09eh,091h,085h,09eh,0f5h	; 3af5
; mensaje 224: . Te escudas con el espejo. El dios se ve reflejado y queda desconcertado.
	defb 0d1h,0dfh,0abh,09ah,0dfh,09ah,08ch,09ch,08ah,09bh,09eh,08ch,0dfh,09ch,090h,091h	; 3afa
	defb 0dfh,09ah,093h,0dfh,09ah,08ch,08fh,09ah,095h,090h,0d1h,0dfh,0bah,093h,0dfh,09bh	; 3b0a
	defb 096h,090h,08ch,0dfh,08ch,09ah,0dfh,089h,09ah,0dfh,08dh,09ah,099h,093h,09ah,095h	; 3b1a
	defb 09eh,09bh,090h,0dfh,086h,0dfh,08eh,08ah,09ah,09bh,09eh,0dfh,09bh,09ah,08ch,09ch	; 3b2a
	defb 090h,091h,09ch,09ah,08dh,08bh,09eh,09bh,090h,0d1h,0f5h	; 3b3a
; mensaje 225: De un tremendo mandoble has decapitado a todo un inmortal dios mitológico.
	defb 0bbh,09ah,0dfh,08ah,091h,0dfh,08bh,08dh,09ah,092h,09ah,091h,09bh,090h,0dfh,092h	; 3b45
	defb 09eh,091h,09bh,090h,09dh,093h,09ah,0dfh,097h,09eh,08ch,0dfh,09bh,09ah,09ch,09eh	; 3b55
	defb 08fh,096h,08bh,09eh,09bh,090h,0dfh,09eh,0dfh,08bh,090h,09bh,090h,0dfh,08ah,091h	; 3b65
	defb 0dfh,096h,091h,092h,090h,08dh,08bh,09eh,093h,0dfh,09bh,096h,090h,08ch,0dfh,092h	; 3b75
	defb 096h,08bh,090h,093h,0e7h,098h,096h,09ch,090h,0d1h,0f5h	; 3b85
; mensaje 226: Tras un momento, Huitzilopochtli recobra sus facultades
	defb 0abh,08dh,09eh,08ch,0dfh,08ah,091h,0dfh,092h,090h,092h,09ah,091h,08bh,090h,0d3h	; 3b90
	defb 0dfh,0b7h,08ah,096h,08bh,085h,096h,093h,090h,08fh,090h,09ch,097h,08bh,093h,096h	; 3ba0
	defb 0dfh,08dh,09ah,09ch,090h,09dh,08dh,09eh,0dfh,08ch,08ah,08ch,0dfh,099h,09eh,09ch	; 3bb0
	defb 08ah,093h,08bh,09eh,09bh,09ah,08ch,0f5h	; 3bc0
; mensaje 227: y te parte en dos de un solo tajo.
	defb 0dfh,086h,0dfh,08bh,09ah,0dfh,08fh,09eh,08dh,08bh,09ah,0dfh,09ah,091h,0dfh,09bh	; 3bc8
	defb 090h,08ch,0dfh,09bh,09ah,0dfh,08ah,091h,0dfh,08ch,090h,093h,090h,0dfh,08bh,09eh	; 3bd8
	defb 095h,090h,0d1h,0f5h	; 3be8
; mensaje 228: ¡Horror! Tu interior crece más que tu exterior, y... mueres repulsivamente.
	defb 0eeh,0b7h,090h,08dh,08dh,090h,08dh,0deh,0dfh,0abh,08ah,0dfh,096h,091h,08bh,09ah	; 3bec
	defb 08dh,096h,090h,08dh,0dfh,09ch,08dh,09ah,09ch,09ah,0dfh,092h,0eah,08ch,0dfh,08eh	; 3bfc
	defb 08ah,09ah,0dfh,08bh,08ah,0dfh,09ah,087h,08bh,09ah,08dh,096h,090h,08dh,0d3h,0dfh	; 3c0c
	defb 086h,0d1h,0d1h,0d1h,0dfh,092h,08ah,09ah,08dh,09ah,08ch,0dfh,08dh,09ah,08fh,08ah	; 3c1c
	defb 093h,08ch,096h,089h,09eh,092h,09ah,091h,08bh,09ah,0d1h,0f5h	; 3c2c
; mensaje 229: Vacías la botella 
	defb 0a9h,09eh,09ch,0e8h,09eh,08ch,0dfh,093h,09eh,0dfh,09dh,090h,08bh,09ah,093h,093h	; 3c38
	defb 09eh,0dfh,0f5h	; 3c48
; mensaje 230: sobre _, que crece hasta unos 6 metros, tras lo cual vuelve a su tamaño.
	defb 08ch,090h,09dh,08dh,09ah,0dfh,0a0h,0d3h,0dfh,08eh,08ah,09ah,0dfh,09ch,08dh,09ah	; 3c4b
	defb 09ch,09ah,0dfh,097h,09eh,08ch,08bh,09eh,0dfh,08ah,091h,090h,08ch,0dfh,0c9h,0dfh	; 3c5b
	defb 092h,09ah,08bh,08dh,090h,08ch,0d3h,0dfh,08bh,08dh,09eh,08ch,0dfh,093h,090h,0dfh	; 3c6b
	defb 09ch,08ah,09eh,093h,0dfh,089h,08ah,09ah,093h,089h,09ah,0dfh,09eh,0dfh,08ch,08ah	; 3c7b
	defb 0dfh,08bh,09eh,092h,09eh,0e5h,090h,0d1h,0f5h	; 3c8b
; mensaje 231: sobre la rampa, formando un reguero en ésta.
	defb 08ch,090h,09dh,08dh,09ah,0dfh,093h,09eh,0dfh,08dh,09eh,092h,08fh,09eh,0d3h,0dfh	; 3c94
	defb 099h,090h,08dh,092h,09eh,091h,09bh,090h,0dfh,08ah,091h,0dfh,08dh,09ah,098h,08ah	; 3ca4
	defb 09ah,08dh,090h,0dfh,09ah,091h,0dfh,0e9h,08ch,08bh,09eh,0d1h,0f5h	; 3cb4
; mensaje 232: Un reguero de líquido llega casi hasta la puerta del templo.
	defb 0aah,091h,0dfh,08dh,09ah,098h,08ah,09ah,08dh,090h,0dfh,09bh,09ah,0dfh,093h,0e8h	; 3cc1
	defb 08eh,08ah,096h,09bh,090h,0dfh,093h,093h,09ah,098h,09eh,0dfh,09ch,09eh,08ch,096h	; 3cd1
	defb 0dfh,097h,09eh,08ch,08bh,09eh,0dfh,093h,09eh,0dfh,08fh,08ah,09ah,08dh,08bh,09eh	; 3ce1
	defb 0dfh,09bh,09ah,093h,0dfh,08bh,09ah,092h,08fh,093h,090h,0d1h,0f5h	; 3cf1
; mensaje 233: La esfera baja rodando por la rampa 
	defb 0b3h,09eh,0dfh,09ah,08ch,099h,09ah,08dh,09eh,0dfh,09dh,09eh,095h,09eh,0dfh,08dh	; 3cfe
	defb 090h,09bh,09eh,091h,09bh,090h,0dfh,08fh,090h,08dh,0dfh,093h,09eh,0dfh,08dh,09eh	; 3d0e
	defb 092h,08fh,09eh,0dfh,0f5h	; 3d1e
; mensaje 234: y se estrella contra la puerta del templo destrozándose.
	defb 086h,0dfh,08ch,09ah,0dfh,09ah,08ch,08bh,08dh,09ah,093h,093h,09eh,0dfh,09ch,090h	; 3d23
	defb 091h,08bh,08dh,09eh,0dfh,093h,09eh,0dfh,08fh,08ah,09ah,08dh,08bh,09eh,0dfh,09bh	; 3d33
	defb 09ah,093h,0dfh,08bh,09ah,092h,08fh,093h,090h,0dfh,09bh,09ah,08ch,08bh,08dh,090h	; 3d43
	defb 085h,0eah,091h,09bh,090h,08ch,09ah,0d1h,0f5h	; 3d53
; mensaje 235: impregnándose con el liquido y creciendo al avanzar.{12}{11}Cuando alcanza el templo se estrella contra la puerta, destrozándose ambas.
	defb 096h,092h,08fh,08dh,09ah,098h,091h,0eah,091h,09bh,090h,08ch,09ah,0dfh,09ch,090h	; 3d5c
	defb 091h,0dfh,09ah,093h,0dfh,093h,096h,08eh,08ah,096h,09bh,090h,0dfh,086h,0dfh,09ch	; 3d6c
	defb 08dh,09ah,09ch,096h,09ah,091h,09bh,090h,0dfh,09eh,093h,0dfh,09eh,089h,09eh,091h	; 3d7c
	defb 085h,09eh,08dh,0d1h,0f3h,0f4h,0bch,08ah,09eh,091h,09bh,090h,0dfh,09eh,093h,09ch	; 3d8c
	defb 09eh,091h,085h,09eh,0dfh,09ah,093h,0dfh,08bh,09ah,092h,08fh,093h,090h,0dfh,08ch	; 3d9c
	defb 09ah,0dfh,09ah,08ch,08bh,08dh,09ah,093h,093h,09eh,0dfh,09ch,090h,091h,08bh,08dh	; 3dac
	defb 09eh,0dfh,093h,09eh,0dfh,08fh,08ah,09ah,08dh,08bh,09eh,0d3h,0dfh,09bh,09ah,08ch	; 3dbc
	defb 08bh,08dh,090h,085h,0eah,091h,09bh,090h,08ch,09ah,0dfh,09eh,092h,09dh,09eh,08ch	; 3dcc
	defb 0d1h,0f5h	; 3ddc
; mensaje 236: Los muertos en muerte avanzan sobre ti.
	defb 0b3h,090h,08ch,0dfh,092h,08ah,09ah,08dh,08bh,090h,08ch,0dfh,09ah,091h,0dfh,092h	; 3dde
	defb 08ah,09ah,08dh,08bh,09ah,0dfh,09eh,089h,09eh,091h,085h,09eh,091h,0dfh,08ch,090h	; 3dee
	defb 09dh,08dh,09ah,0dfh,08bh,096h,0d1h,0f5h	; 3dfe
; mensaje 237: Los seres extienden sus garras y empiezan a tocarte.
	defb 0b3h,090h,08ch,0dfh,08ch,09ah,08dh,09ah,08ch,0dfh,09ah,087h,08bh,096h,09ah,091h	; 3e06
	defb 09bh,09ah,091h,0dfh,08ch,08ah,08ch,0dfh,098h,09eh,08dh,08dh,09eh,08ch,0dfh,086h	; 3e16
	defb 0dfh,09ah,092h,08fh,096h,09ah,085h,09eh,091h,0dfh,09eh,0dfh,08bh,090h,09ch,09eh	; 3e26
	defb 08dh,08bh,09ah,0d1h,0f5h	; 3e36
; mensaje 238: Tu energía y moral se van drenando por el contacto con los muertos en muerte.
	defb 0abh,08ah,0dfh,09ah,091h,09ah,08dh,098h,0e8h,09eh,0dfh,086h,0dfh,092h,090h,08dh	; 3e3b
	defb 09eh,093h,0dfh,08ch,09ah,0dfh,089h,09eh,091h,0dfh,09bh,08dh,09ah,091h,09eh,091h	; 3e4b
	defb 09bh,090h,0dfh,08fh,090h,08dh,0dfh,09ah,093h,0dfh,09ch,090h,091h,08bh,09eh,09ch	; 3e5b
	defb 08bh,090h,0dfh,09ch,090h,091h,0dfh,093h,090h,08ch,0dfh,092h,08ah,09ah,08dh,08bh	; 3e6b
	defb 090h,08ch,0dfh,09ah,091h,0dfh,092h,08ah,09ah,08dh,08bh,09ah,0d1h,0f5h	; 3e7b
; mensaje 239: Vacío de energía y de ilusiones, pasas a ser uno de ellos.
	defb 0a9h,09eh,09ch,0e8h,090h,0dfh,09bh,09ah,0dfh,09ah,091h,09ah,08dh,098h,0e8h,09eh	; 3e89
	defb 0dfh,086h,0dfh,09bh,09ah,0dfh,096h,093h,08ah,08ch,096h,090h,091h,09ah,08ch,0d3h	; 3e99
	defb 0dfh,08fh,09eh,08ch,09eh,08ch,0dfh,09eh,0dfh,08ch,09ah,08dh,0dfh,08ah,091h,090h	; 3ea9
	defb 0dfh,09bh,09ah,0dfh,09ah,093h,093h,090h,08ch,0d1h,0f5h	; 3eb9
; mensaje 240: Cientos de muertos en muerte te bloquean.
	defb 0bch,096h,09ah,091h,08bh,090h,08ch,0dfh,09bh,09ah,0dfh,092h,08ah,09ah,08dh,08bh	; 3ec4
	defb 090h,08ch,0dfh,09ah,091h,0dfh,092h,08ah,09ah,08dh,08bh,09ah,0dfh,08bh,09ah,0dfh	; 3ed4
	defb 09dh,093h,090h,08eh,08ah,09ah,09eh,091h,0d1h,0f5h	; 3ee4
; mensaje 241: Tras recibir lo que desean, te dejan en paz.
	defb 0abh,08dh,09eh,08ch,0dfh,08dh,09ah,09ch,096h,09dh,096h,08dh,0dfh,093h,090h,0dfh	; 3eee
	defb 08eh,08ah,09ah,0dfh,09bh,09ah,08ch,09ah,09eh,091h,0d3h,0dfh,08bh,09ah,0dfh,09bh	; 3efe
	defb 09ah,095h,09eh,091h,0dfh,09ah,091h,0dfh,08fh,09eh,085h,0d1h,0f5h	; 3f0e
; mensaje 242: Eres ignorado.
	defb 0bah,08dh,09ah,08ch,0dfh,096h,098h,091h,090h,08dh,09eh,09bh,090h,0d1h,0f5h	; 3f1b
; mensaje 243: Clave de acceso:
	defb 0bch,093h,09eh,089h,09ah,0dfh,09bh,09ah,0dfh,09eh,09ch,09ch,09ah,08ch,090h,0c5h	; 3f2a
	defb 0f5h	; 3f3a
; mensaje 244: Clave incorrecta.
	defb 0bch,093h,09eh,089h,09ah,0dfh,096h,091h,09ch,090h,08dh,08dh,09ah,09ch,08bh,09eh	; 3f3b
	defb 0d1h,0f5h	; 3f4b

; ===== LOS MENSAJES: donde esta cada texto =====
DATA_mensajes:
; donde empieza cada uno
	defw 014e1h,014f5h,01535h,01541h,01567h,01593h,0159ah,015a8h	; 3f4d
	defw 015a9h,015aah,015bah,015eeh,015fdh,01621h,0163ch,0167dh	; 3f5d
	defw 01699h,016f9h,01715h,0172dh,0174eh,0177eh,017b1h,017d2h	; 3f6d
	defw 017f5h,01836h,01858h,018b2h,018d8h,018f7h,01908h,01926h	; 3f7d
	defw 01937h,01947h,01967h,0198eh,019a1h,019c2h,01a10h,01a24h	; 3f8d
	defw 01a5ch,01aadh,01abbh,01ad1h,01ad8h,01ae5h,01af4h,01af9h	; 3f9d
	defw 01b79h,01bd8h,01bfeh,01c2fh,01c57h,01c88h,01c9ah,01cadh	; 3fad
	defw 01d20h,01d36h,01d5bh,01d80h,01dd2h,01e2ch,01e60h,01ee4h	; 3fbd
	defw 01f5eh,01f81h,01fa1h,01fd4h,02009h,0201bh,02030h,0205dh	; 3fcd
	defw 02098h,020bfh,020d0h,020ech,02158h,02188h,021c1h,021f2h	; 3fdd
	defw 0220dh,0222dh,02242h,0225dh,02294h,022bbh,022f5h,02320h	; 3fed
	defw 02332h,023a3h,023deh,023fch,0242dh,02483h,02496h,024b6h	; 3ffd
	defw 024c3h,024eah,02508h,0251ah,02545h,02574h,0259ah,025aah	; 400d
	defw 025c2h,02604h,02622h,02653h,02679h,026a7h,026bah,026ffh	; 401d
	defw 0272eh,02746h,0277dh,027b3h,027e4h,02813h,02831h,02842h	; 402d
	defw 0284bh,02852h,02883h,0288dh,028a7h,028ffh,0290dh,02937h	; 403d
	defw 0294fh,02983h,02998h,029bch,029d5h,02a0fh,02a3eh,02a6ch	; 404d
	defw 02a9ah,02aaah,02ac5h,02af0h,02b28h,02b3fh,02b65h,02b76h	; 405d
	defw 02b9dh,02bd3h,02bedh,02c06h,02c60h,02c75h,02c97h,02cb8h	; 406d
	defw 02cc3h,02cd3h,02cf6h,02d2ch,02d53h,02d79h,02d9ch,02db5h	; 407d
	defw 02dcah,02dech,02e0fh,02e31h,02e45h,02e5ah,02e75h,02ec4h	; 408d
	defw 02ee9h,02f1eh,02f4dh,02f73h,02f98h,02fadh,03020h,03096h	; 409d
	defw 030d4h,030deh,0311ch,03168h,0319ch,031adh,031e2h,03231h	; 40ad
	defw 0328bh,032aeh,032ceh,032ech,03374h,03386h,033b6h,033e1h	; 40bd
	defw 033fch,03454h,03498h,034ach,034cbh,03555h,035dah,035fdh	; 40cd
	defw 0361dh,03637h,03671h,036e0h,03712h,03738h,03752h,03773h	; 40dd
	defw 03789h,037b0h,037c9h,03842h,038b8h,038d1h,0390bh,0391fh	; 40ed
	defw 03938h,03961h,039ceh,03a14h,03a3ch,03a64h,03a8bh,03ac5h	; 40fd
	defw 03afah,03b45h,03b90h,03bc8h,03bech,03c38h,03c4bh,03c94h	; 410d
	defw 03cc1h,03cfeh,03d23h,03d5ch,03ddeh,03e06h,03e3bh,03e89h	; 411d
	defw 03ec4h,03eeeh,03f1bh,03f2ah,03f3bh	; 412d

; ===== LOS OBJETOS: los textos, con los bits al reves =====
DATA_nombres_de_objetos_0:
; objeto 0: un soporte
	defb 08ah,091h,0dfh,08ch,090h,08fh,090h,08dh,08bh,09ah,0f5h	; 4137
; objeto 1: una urna
	defb 08ah,091h,09eh,0dfh,08ah,08dh,091h,09eh,0f5h	; 4142
; objeto 2: un cesto
	defb 08ah,091h,0dfh,09ch,09ah,08ch,08bh,090h,0f5h	; 414b
; objeto 3: un estante
	defb 08ah,091h,0dfh,09ah,08ch,08bh,09eh,091h,08bh,09ah,0f5h	; 4154
; objeto 4: 
	defb 0f5h	; 415f
; objeto 5: 
	defb 0f5h	; 4160
; objeto 6: 
	defb 0f5h	; 4161
; objeto 7: 
	defb 0f5h	; 4162
; objeto 8: una llave
	defb 08ah,091h,09eh,0dfh,093h,093h,09eh,089h,09ah,0f5h	; 4163
; objeto 9: un cazo
	defb 08ah,091h,0dfh,09ch,09eh,085h,090h,0f5h	; 416d
; objeto 10: un anillo
	defb 08ah,091h,0dfh,09eh,091h,096h,093h,093h,090h,0f5h	; 4175
; objeto 11: una esfera luminosa
	defb 08ah,091h,09eh,0dfh,09ah,08ch,099h,09ah,08dh,09eh,0dfh,093h,08ah,092h,096h,091h	; 417f
	defb 090h,08ch,09eh,0f5h	; 418f
; objeto 12: una esfera
	defb 08ah,091h,09eh,0dfh,09ah,08ch,099h,09ah,08dh,09eh,0f5h	; 4193
; objeto 13: un hongo
	defb 08ah,091h,0dfh,097h,090h,091h,098h,090h,0f5h	; 419e
; objeto 14: un tronco
	defb 08ah,091h,0dfh,08bh,08dh,090h,091h,09ch,090h,0f5h	; 41a7
; objeto 15: una calavera
	defb 08ah,091h,09eh,0dfh,09ch,09eh,093h,09eh,089h,09ah,08dh,09eh,0f5h	; 41b1
; objeto 16: un bastón de mando
	defb 08ah,091h,0dfh,09dh,09eh,08ch,08bh,0e7h,091h,0dfh,09bh,09ah,0dfh,092h,09eh,091h	; 41be
	defb 09bh,090h,0f5h	; 41ce
; objeto 17: una cachiporra
	defb 08ah,091h,09eh,0dfh,09ch,09eh,09ch,097h,096h,08fh,090h,08dh,08dh,09eh,0f5h	; 41d1
; objeto 18: un mazo
	defb 08ah,091h,0dfh,092h,09eh,085h,090h,0f5h	; 41e0
; objeto 19: una vasija
	defb 08ah,091h,09eh,0dfh,089h,09eh,08ch,096h,095h,09eh,0f5h	; 41e8
; objeto 20: una alfombrilla
	defb 08ah,091h,09eh,0dfh,09eh,093h,099h,090h,092h,09dh,08dh,096h,093h,093h,09eh,0f5h	; 41f3
; objeto 21: un ejemplar del Popol Vuh
	defb 08ah,091h,0dfh,09ah,095h,09ah,092h,08fh,093h,09eh,08dh,0dfh,09bh,09ah,093h,0dfh	; 4203
	defb 0afh,090h,08fh,090h,093h,0dfh,0a9h,08ah,097h,0f5h	; 4213
; objeto 22: un ejemplar del Chilan Balam
	defb 08ah,091h,0dfh,09ah,095h,09ah,092h,08fh,093h,09eh,08dh,0dfh,09bh,09ah,093h,0dfh	; 421d
	defb 0bch,097h,096h,093h,09eh,091h,0dfh,0bdh,09eh,093h,09eh,092h,0f5h	; 422d
; objeto 23: un ejemplar de los Anales de los Cakchiqueles
	defb 08ah,091h,0dfh,09ah,095h,09ah,092h,08fh,093h,09eh,08dh,0dfh,09bh,09ah,0dfh,093h	; 423a
	defb 090h,08ch,0dfh,0beh,091h,09eh,093h,09ah,08ch,0dfh,09bh,09ah,0dfh,093h,090h,08ch	; 424a
	defb 0dfh,0bch,09eh,094h,09ch,097h,096h,08eh,08ah,09ah,093h,09ah,08ch,0f5h	; 425a
; objeto 24: un ejemplar del Libro de los Señores de Totonicapan
	defb 08ah,091h,0dfh,09ah,095h,09ah,092h,08fh,093h,09eh,08dh,0dfh,09bh,09ah,093h,0dfh	; 4268
	defb 0b3h,096h,09dh,08dh,090h,0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,0ach,09ah,0e5h	; 4278
	defb 090h,08dh,09ah,08ch,0dfh,09bh,09ah,0dfh,0abh,090h,08bh,090h,091h,096h,09ch,09eh	; 4288
	defb 08fh,09eh,091h,0f5h	; 4298
; objeto 25: un espejo
	defb 08ah,091h,0dfh,09ah,08ch,08fh,09ah,095h,090h,0f5h	; 429c
; objeto 26: una rosa del desierto
	defb 08ah,091h,09eh,0dfh,08dh,090h,08ch,09eh,0dfh,09bh,09ah,093h,0dfh,09bh,09ah,08ch	; 42a6
	defb 096h,09ah,08dh,08bh,090h,0f5h	; 42b6
; objeto 27: un puñado de púas de cactus
	defb 08ah,091h,0dfh,08fh,08ah,0e5h,09eh,09bh,090h,0dfh,09bh,09ah,0dfh,08fh,0e6h,09eh	; 42bc
	defb 08ch,0dfh,09bh,09ah,0dfh,09ch,09eh,09ch,08bh,08ah,08ch,0f5h	; 42cc
; objeto 28: un racimo de dátiles
	defb 08ah,091h,0dfh,08dh,09eh,09ch,096h,092h,090h,0dfh,09bh,09ah,0dfh,09bh,0eah,08bh	; 42d8
	defb 096h,093h,09ah,08ch,0f5h	; 42e8
; objeto 29: una espada
	defb 08ah,091h,09eh,0dfh,09ah,08ch,08fh,09eh,09bh,09eh,0f5h	; 42ed
; objeto 30: un trozo de cera
	defb 08ah,091h,0dfh,08bh,08dh,090h,085h,090h,0dfh,09bh,09ah,0dfh,09ch,09ah,08dh,09eh	; 42f8
	defb 0f5h	; 4308
; objeto 31: unos tapones de cera
	defb 08ah,091h,090h,08ch,0dfh,08bh,09eh,08fh,090h,091h,09ah,08ch,0dfh,09bh,09ah,0dfh	; 4309
	defb 09ch,09ah,08dh,09eh,0f5h	; 4319
; objeto 32: un filtro mágico
	defb 08ah,091h,0dfh,099h,096h,093h,08bh,08dh,090h,0dfh,092h,0eah,098h,096h,09ch,090h	; 431e
	defb 0f5h	; 432e
; objeto 33: una botella
	defb 08ah,091h,09eh,0dfh,09dh,090h,08bh,09ah,093h,093h,09eh,0f5h	; 432f
; objeto 34: una jarra con miel
	defb 08ah,091h,09eh,0dfh,095h,09eh,08dh,08dh,09eh,0dfh,09ch,090h,091h,0dfh,092h,096h	; 433b
	defb 09ah,093h,0f5h	; 434b
; objeto 35: una máscara
	defb 08ah,091h,09eh,0dfh,092h,0eah,08ch,09ch,09eh,08dh,09eh,0f5h	; 434e
; objeto 36: las frutas de kappok
	defb 093h,09eh,08ch,0dfh,099h,08dh,08ah,08bh,09eh,08ch,0dfh,09bh,09ah,0dfh,094h,09eh	; 435a
	defb 08fh,08fh,090h,094h,0f5h	; 436a

; ===== LOS OBJETOS: donde esta cada texto =====
DATA_nombres_de_objetos:
; donde empieza cada uno
	defw 04137h,04142h,0414bh,04154h,0415fh,04160h,04161h,04162h	; 436f
	defw 04163h,0416dh,04175h,0417fh,04193h,0419eh,041a7h,041b1h	; 437f
	defw 041beh,041d1h,041e0h,041e8h,041f3h,04203h,0421dh,0423ah	; 438f
	defw 04268h,0429ch,042a6h,042bch,042d8h,042edh,042f8h,04309h	; 439f
	defw 0431eh,0432fh,0433bh,0434eh,0435ah	; 43af

; ===== LAS LOCALIDADES: los textos, con los bits al reves =====
DATA_localidades_0:
; localidad 0: / **************************************** /  /  /         CHICHEN ITZA - II PARTE /         ======================= /  /  /       
; Dirección: Andrés Samudio /  /     Programación: Juan Manuel Medina /  /           Gráficos: Paco Zarco /  /              Carlos Marqués /  /
; Adaptación texto: Juanjo Muñoz /  /           Pruebas: Eva Samitier /  / **************************************** / {12}{11}Bajas al interior
; de la pirámide y la salida se cierra tras de ti.
	defb 0f2h,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,0f2h,0f2h,0f2h,079h,0dfh,0dfh,0dfh	; 43b9
	defb 0bch,0b7h,0b6h,0bch,0b7h,0bah,0b1h,0dfh,0b6h,0abh,0a5h,0beh,0dfh,0d2h,0dfh,0b6h	; 43c9
	defb 0b6h,0dfh,0afh,0beh,0adh,0abh,0bah,0f2h,079h,0dfh,0dfh,0dfh,070h,070h,070h,070h	; 43d9
	defb 0c2h,0c2h,0c2h,0f2h,0f2h,0f2h,079h,0dfh,0dfh,0bbh,096h,03ch,09ch,043h,023h,0c5h	; 43e9
	defb 0dfh,0beh,091h,09bh,08dh,0e9h,029h,0ach,000h,08ah,037h,090h,0f2h,0f2h,0dfh,0dfh	; 43f9
	defb 0dfh,0dfh,0afh,018h,098h,01bh,022h,043h,023h,0c5h,0dfh,0b5h,08ah,04ah,0dfh,0b2h	; 4409
	defb 04ah,08ah,056h,0b2h,019h,03eh,09eh,0f2h,0f2h,079h,079h,0b8h,08dh,0eah,099h,008h	; 4419
	defb 046h,0c5h,0dfh,0afh,025h,052h,0a5h,04bh,027h,0f2h,0f2h,079h,079h,0dfh,0dfh,0dfh	; 4429
	defb 0bch,04bh,093h,05eh,0b2h,04bh,033h,0e9h,08ch,0f2h,0f2h,079h,0beh,09bh,09eh,08fh	; 4439
	defb 040h,043h,023h,0dfh,035h,087h,030h,0c5h,0dfh,0b5h,08ah,04ah,095h,052h,0b2h,08ah	; 4449
	defb 0e5h,090h,085h,0f2h,0f2h,079h,079h,0afh,08dh,08ah,09ah,09dh,04ch,0c5h,0dfh,0bah	; 4459
	defb 089h,053h,0ach,09eh,01eh,02eh,051h,0f2h,0f2h,07fh,07fh,07fh,07fh,07fh,07fh,07fh	; 4469
	defb 07fh,0f2h,0f3h,0f4h,0bdh,09eh,095h,04ch,06bh,096h,055h,031h,049h,07bh,053h,08fh	; 4479
	defb 005h,00fh,041h,050h,086h,069h,08ch,04dh,041h,09eh,06dh,043h,051h,08dh,053h,047h	; 4489
	defb 09eh,06eh,02eh,0d1h,0f5h	; 4499
; localidad 1: Estás muerto. / 
	defb 05dh,0eah,029h,092h,062h,03bh,0f2h,0f5h	; 449e
; localidad 2: 
	defb 0f5h	; 44a6
; localidad 3: 
	defb 0f5h	; 44a7
; localidad 4: 
	defb 0f5h	; 44a8
; localidad 5: 
	defb 0f5h	; 44a9
; localidad 6: 
	defb 0f5h	; 44aa
; localidad 7: 
	defb 0f5h	; 44ab
; localidad 8: 
	defb 0f5h	; 44ac
; localidad 9: 
	defb 0f5h	; 44ad
; localidad 10: Estrecha cámara comunicada al Este y con un pasadizo en el suelo. Ves una urna en un rincón y a un metro sobre ella un soporte
	defb 05dh,03ch,021h,05ah,00fh,04bh,05ah,00dh,034h,008h,05bh,06bh,05dh,050h,086h,078h	; 44ae
	defb 034h,076h,037h,085h,090h,06ah,056h,03ah,044h,090h,03fh,0a9h,04fh,07ch,042h,091h	; 44be
	defb 053h,04eh,06ch,08dh,03eh,09ch,023h,05fh,09eh,06ch,092h,09ah,047h,052h,014h,02bh	; 44ce
	defb 050h,044h,011h,06ch,014h,08fh,049h,035h,0f5h	; 44de
; localidad 11: Cámara comunicada por sus paredes Este y Oeste y con un pasadizo descendente
	defb 0bch,00fh,04bh,05ah,00dh,034h,008h,05bh,07dh,03ah,08ch,068h,077h,05dh,09ah,05fh	; 44e7
	defb 075h,0dfh,086h,078h,034h,076h,037h,085h,052h,058h,09ch,04eh,09bh,064h,0f5h	; 44f7
; localidad 12: En este lugar hay un pasillo que baja y una salida al Oeste. Las paredes están cubiertas de hongos
	defb 0bah,091h,066h,050h,093h,08ah,098h,04bh,054h,086h,06ch,08fh,04ch,096h,028h,090h	; 4506
	defb 07eh,02ch,095h,053h,086h,07ch,08ch,04dh,041h,09eh,06bh,075h,03fh,0b3h,04ch,068h	; 4516
	defb 077h,04fh,08bh,0eah,00bh,02dh,01fh,051h,040h,06eh,097h,048h,098h,046h,0f5h	; 4526
; localidad 13: Estrecha cámara de la que puedes salir al Sur o por un  pasadizo que sigue bajando. En una pared ves un canalón por el que se distribuye agua
; a otras salas
	defb 05dh,03ch,021h,05ah,00fh,04bh,09eh,07bh,09eh,07eh,026h,077h,08ch,04dh,005h,06bh	; 4535
	defb 0ach,042h,0dfh,090h,07dh,034h,0dfh,076h,037h,085h,090h,07eh,01dh,009h,050h,02ch	; 4545
	defb 004h,059h,03fh,0bah,091h,07ch,08fh,04bh,019h,015h,04fh,06ch,09ch,04ah,04dh,023h	; 4555
	defb 07dh,044h,07eh,08ch,050h,037h,08ch,047h,096h,09dh,08ah,086h,050h,032h,08ah,053h	; 4565
	defb 053h,090h,047h,061h,08ch,04dh,04ch,0f5h	; 4575
; localidad 14: Esta sala se encuentra en medio de la escalera, que puedes usar para subir o bajar. Al Norte hay otra salida, y el suelo, por acción de algún
; volcán, está incandescente
	defb 05dh,053h,08ch,04dh,09eh,06dh,04eh,02dh,04eh,047h,09eh,06ah,092h,09ah,037h,090h	; 457d
	defb 07bh,053h,04fh,09ch,04dh,051h,09eh,0d3h,07eh,026h,077h,08ah,08ch,04bh,068h,053h	; 458d
	defb 03ah,01fh,08dh,0dfh,052h,02ch,095h,04bh,03fh,0beh,00eh,0b1h,049h,035h,054h,01ch	; 459d
	defb 090h,047h,053h,08ch,04dh,041h,09eh,045h,086h,067h,03ah,044h,090h,0d3h,07dh,025h	; 45ad
	defb 043h,023h,065h,04dh,098h,0e6h,091h,015h,039h,09ch,0eah,091h,0d3h,072h,0dfh,03eh	; 45bd
	defb 09ch,04ah,058h,09ch,064h,0f5h	; 45cd
; localidad 15: De esta estancia sólo puedes salir por el pasadizo ascendente. En una pared ves cuatro nichos
	defb 0bbh,09ah,066h,09eh,066h,04ah,043h,053h,08ch,0e7h,093h,052h,026h,077h,08ch,04dh	; 45d3
	defb 005h,07dh,044h,076h,037h,085h,052h,04ch,09ch,04eh,09bh,064h,03fh,0bah,091h,07ch	; 45e3
	defb 08fh,04bh,019h,015h,05ch,02dh,09eh,047h,052h,091h,096h,021h,046h,0f5h	; 45f3
; localidad 16: Desde esta amplia cámara puedes subir o bajar por la escalera que la cruza. Hacia el Sur hay un pasillo, bloqueado por una sólida puerta
	defb 0bbh,04fh,038h,066h,053h,09eh,02fh,016h,05ah,00fh,04bh,053h,026h,077h,03ah,01fh	; 4601
	defb 08dh,0dfh,052h,02ch,095h,04bh,07dh,093h,053h,04fh,09ch,04dh,051h,09eh,07eh,093h	; 4611
	defb 05ah,08dh,08ah,085h,09eh,03fh,0b7h,074h,056h,0ach,042h,054h,086h,06ch,08fh,04ch	; 4621
	defb 096h,028h,090h,045h,09dh,020h,033h,09ah,060h,07dh,034h,053h,08ch,0e7h,093h,041h	; 4631
	defb 053h,08fh,062h,09eh,0f5h	; 4641
; localidad 17: Cámara estrecha comunicada hacia el Norte y desde cuyo suelo baja un pasillo escalonado
	defb 0bch,00fh,04bh,09eh,066h,03ch,021h,05ah,00dh,034h,008h,05bh,0dfh,097h,074h,056h	; 4646
	defb 0b1h,049h,035h,05fh,058h,09bh,050h,02dh,086h,052h,03ah,044h,052h,02ch,004h,06ch	; 4656
	defb 08fh,04ch,096h,028h,052h,04fh,09ch,04dh,048h,060h,0f5h	; 4666
; localidad 18: Cámara comunicada al Este y hacia abajo por un pasadizo
	defb 0bch,00fh,04bh,05ah,00dh,034h,008h,05bh,06bh,05dh,09ah,05fh,097h,074h,09eh,02ch	; 4671
	defb 095h,090h,07dh,034h,076h,037h,085h,090h,0f5h	; 4681
; localidad 19: De esta sala puedes subir por el habitual pasadizo o salir al Oeste
	defb 0bbh,09ah,066h,053h,08ch,04dh,053h,026h,077h,03ah,01fh,08dh,07dh,056h,097h,09eh	; 468a
	defb 01fh,017h,04dh,076h,037h,085h,052h,052h,08ch,04dh,005h,06bh,075h,0f5h	; 469a
; localidad 20: Ves salidas arriba por un pasadizo escalonado y el Este por un pasaje. Alrededor del pasadizo ves grabados de Tezcatlipoca
	defb 0a9h,05ch,08ch,04dh,041h,061h,04bh,031h,02ch,07dh,034h,076h,037h,085h,052h,04fh	; 46a8
	defb 09ch,04dh,048h,060h,0dfh,086h,067h,05dh,09ah,07dh,034h,076h,095h,09ah,03fh,0beh	; 46b8
	defb 093h,03ch,038h,09bh,049h,07ah,08fh,04ch,09eh,037h,085h,052h,089h,05ch,098h,01bh	; 46c8
	defb 09dh,060h,06eh,0abh,09ah,085h,03dh,08bh,016h,012h,03dh,0f5h	; 46d8
; localidad 21: Esta estancia, dedicada a Tezcatlipoca, tiene las paredes formadas de pulida obsidiana. Un pasadizo escalonado conduce hacia abajo.
	defb 05dh,09eh,066h,04ah,043h,09eh,045h,038h,037h,09ch,05bh,0dfh,053h,0abh,09ah,085h	; 46e4
	defb 03dh,08bh,016h,012h,03dh,045h,073h,001h,04ch,068h,077h,099h,049h,092h,05bh,06eh	; 46f4
	defb 026h,093h,041h,053h,090h,09dh,08ch,041h,096h,04ah,09eh,03fh,0aah,091h,076h,037h	; 4704
	defb 085h,052h,04fh,09ch,04dh,048h,060h,0dfh,09ch,048h,09bh,08ah,09ch,050h,097h,074h	; 4714
	defb 09eh,02ch,095h,03bh,0f5h	; 4724
; localidad 22: Al igual que otras cámaras, esta tiene salida al Este y abajo, por un pasadizo escalonado
	defb 0beh,00eh,096h,009h,04dh,07eh,090h,047h,061h,09ch,00fh,04bh,04ch,0d3h,066h,053h	; 4729
	defb 073h,0dfh,08ch,04dh,041h,09eh,06bh,05dh,09ah,05fh,09eh,02ch,095h,090h,0d3h,07dh	; 4739
	defb 034h,076h,037h,085h,052h,04fh,09ch,04dh,048h,060h,0f5h	; 4749
; localidad 23: Estancia que puedes abandonar al Oeste o por arriba, a través de un pasadizo
	defb 05dh,04ah,043h,09eh,07eh,026h,077h,09eh,02ch,059h,091h,04bh,06bh,075h,0dfh,090h	; 4754
	defb 07dh,04bh,031h,02ch,045h,053h,047h,01ah,0e9h,06eh,034h,076h,037h,085h,090h,0f5h	; 4764
; localidad 24: Una nueva sala, pero con la particularidad de tener una losa que sobresale del suelo entre dos argollas
	defb 0aah,091h,053h,091h,08ah,09ah,089h,053h,08ch,04dh,09eh,045h,08fh,051h,090h,078h	; 4774
	defb 011h,068h,02eh,02dh,093h,04bh,041h,09eh,09bh,065h,08bh,04eh,051h,07ch,093h,046h	; 4784
	defb 09eh,07eh,014h,02bh,04fh,04dh,09ah,07ah,03ah,044h,052h,04eh,047h,050h,09bh,05eh	; 4794
	defb 04bh,098h,039h,093h,04ch,0f5h	; 47a4
; localidad 25: Esta estrecha cámara está comunicada al Oeste y hacia abajo
	defb 05dh,09eh,066h,03ch,021h,05ah,00fh,04bh,09eh,072h,0dfh,027h,092h,034h,008h,05bh	; 47aa
	defb 06bh,075h,05fh,097h,074h,09eh,02ch,095h,090h,0f5h	; 47ba
; localidad 26: Estrechísima cámara, casi un cubículo, cuya única salida es hacia arriba por una escalerilla tallada en la roca
	defb 05dh,03ch,021h,0e8h,01dh,092h,05ah,00fh,04bh,09eh,045h,09ch,04ch,096h,06ch,02dh	; 47c4
	defb 09dh,0e8h,02dh,020h,045h,02dh,086h,053h,0e6h,091h,008h,053h,08ch,04dh,041h,053h	; 47d4
	defb 05ch,097h,074h,04bh,031h,02ch,07dh,034h,053h,04fh,09ch,04dh,051h,096h,028h,053h	; 47e4
	defb 08bh,04dh,093h,05bh,06ah,093h,053h,018h,03dh,0f5h	; 47f4
; localidad 27: 
	defb 0f5h	; 47fe
; localidad 28: 
	defb 0f5h	; 47ff
; localidad 29: 
	defb 0f5h	; 4800
; localidad 30: Gran sala con salidas hacia arriba y al Este. Un muro de reciente construcción bloquea la salida Oeste
	defb 0b8h,08dh,04ah,0dfh,08ch,04dh,09eh,078h,08ch,04dh,041h,061h,097h,074h,04bh,031h	; 4801
	defb 09dh,053h,086h,06bh,05dh,09ah,03fh,0aah,00bh,092h,042h,071h,03ch,043h,064h,0dfh	; 4811
	defb 09ch,048h,08ch,047h,08ah,09ch,043h,023h,0dfh,09dh,020h,033h,09ah,06fh,08ch,04dh	; 4821
	defb 041h,053h,075h,0f5h	; 4831
; localidad 31: Conducto inclinado. La parte alta queda al Este y la baja al Oeste. Hay una derivación al Norte
	defb 0bch,048h,09bh,08ah,09ch,08bh,052h,03eh,09ch,093h,03eh,060h,03fh,0b3h,09eh,068h	; 4835
	defb 08bh,050h,04dh,08bh,053h,033h,019h,09eh,06bh,05dh,050h,086h,069h,02ch,004h,06bh	; 4845
	defb 075h,03fh,0b7h,09eh,086h,07ch,09bh,051h,096h,089h,09eh,043h,023h,06bh,0b1h,049h	; 4855
	defb 035h,0f5h	; 4865
; localidad 32: Esta cámara tiene las paredes decoradas con el recorrido solar
	defb 05dh,05ah,00fh,04bh,053h,073h,001h,04ch,068h,077h,038h,09ch,049h,05bh,08ch,078h	; 4867
	defb 056h,03ch,09ch,049h,08dh,041h,052h,08ch,039h,04bh,0f5h	; 4877
; localidad 33: Estás en una pequeñísima habitación, quizá un trastero..
	defb 05dh,0eah,029h,04eh,07ch,010h,033h,09ah,0e5h,0e8h,01dh,022h,054h,01fh,040h,043h	; 4882
	defb 023h,045h,033h,096h,085h,0eah,06ch,047h,04ch,08bh,051h,03bh,0d1h,0f5h	; 4892
; localidad 34: Gran caverna que se extiende al Oeste, hacia el Sur baja una rampa rocosa
	defb 0b8h,08dh,04ah,0dfh,03dh,089h,051h,091h,09eh,07eh,08ch,050h,007h,02eh,04eh,038h	; 48a0
	defb 06bh,075h,045h,097h,074h,056h,0ach,042h,0dfh,02ch,004h,07ch,01bh,02fh,053h,018h	; 48b0
	defb 09ch,046h,09eh,0f5h	; 48c0
; localidad 35: Gran caverna que se extiende al Sur. Una rampa sube hacia el Norte, al Oeste ves un lago interior y al Este una tenebrosa entrada
	defb 0b8h,08dh,04ah,0dfh,03dh,089h,051h,091h,09eh,07eh,08ch,050h,007h,02eh,04eh,038h	; 48c4
	defb 06bh,0ach,042h,03fh,0aah,091h,053h,01bh,02fh,053h,03ah,09dh,050h,097h,074h,056h	; 48d4
	defb 0b1h,049h,035h,0d3h,06bh,075h,015h,04fh,06ch,093h,032h,052h,096h,055h,031h,049h	; 48e4
	defb 0dfh,086h,06bh,05dh,09ah,07ch,08bh,04eh,09ah,02bh,046h,053h,04eh,047h,05bh,0f5h	; 48f4
; localidad 36: Gran caverna que se extiende de Norte a Sur y baja en pendiente al Oeste
	defb 0b8h,08dh,04ah,0dfh,03dh,089h,051h,091h,09eh,07eh,08ch,050h,007h,02eh,04eh,038h	; 4904
	defb 065h,0b1h,049h,08bh,050h,053h,0ach,042h,05fh,02ch,004h,06ah,08fh,04eh,037h,064h	; 4914
	defb 06bh,075h,0f5h	; 4924
; localidad 37: Gran caverna que se extiende al Norte y baja por una cuesta hacia el Oeste
	defb 0b8h,08dh,04ah,0dfh,03dh,089h,051h,091h,09eh,07eh,08ch,050h,007h,02eh,04eh,038h	; 4927
	defb 06bh,0b1h,049h,035h,05fh,02ch,004h,07dh,034h,05ah,08ah,04fh,08bh,053h,097h,074h	; 4937
	defb 056h,075h,0f5h	; 4947
; localidad 38: Oscuro rincón de la caverna con una estrecha rampa de subida al Sur
	defb 0b0h,08ch,09ch,042h,052h,08dh,03eh,09ch,023h,07bh,05ah,01ah,051h,091h,05ah,048h	; 494a
	defb 07ch,04fh,047h,09ah,021h,053h,01bh,02fh,09eh,065h,03ah,09dh,041h,09eh,06bh,0ach	; 495a
	defb 042h,0f5h	; 496a
; localidad 39: Gran caverna que se extiende de Este a Oeste. Al Norte un repecho baja a una zona más oscura. Al Sur, un peligroso desnivel cae hacia una
; laguna interior
	defb 0b8h,08dh,04ah,0dfh,03dh,089h,051h,091h,09eh,07eh,08ch,050h,007h,02eh,04eh,038h	; 496c
	defb 065h,05dh,050h,053h,075h,03fh,0beh,00eh,0b1h,049h,035h,06ch,03ch,010h,021h,052h	; 497c
	defb 02ch,095h,053h,09eh,07ch,085h,048h,053h,092h,0eah,029h,046h,09ch,042h,09eh,03fh	; 498c
	defb 0beh,00eh,0ach,042h,0d3h,06ch,08fh,044h,096h,003h,046h,052h,058h,091h,096h,089h	; 499c
	defb 056h,03dh,09ah,054h,043h,09eh,07ch,093h,032h,034h,053h,096h,055h,031h,049h,0f5h	; 49ac
; localidad 40: Esta gran cámara esta ocupada por un gélido lago nutrido de un manantial interior y que se prolonga hacia el Oeste. Estás en una cornisa que
; va de Este a Oeste con el lago al Norte y un peligroso cortado al Sur
	defb 05dh,053h,003h,04ah,0dfh,09ch,00fh,04bh,09eh,066h,053h,090h,02dh,08fh,05bh,07dh	; 49bc
	defb 034h,0dfh,098h,0e9h,093h,041h,052h,093h,032h,052h,091h,08ah,047h,041h,071h,034h	; 49cc
	defb 0dfh,092h,04ah,04ah,02eh,04dh,0dfh,096h,055h,031h,049h,0dfh,086h,07eh,08ch,050h	; 49dc
	defb 08fh,08dh,039h,048h,098h,053h,097h,074h,056h,075h,03fh,05dh,0eah,029h,04eh,07ch	; 49ec
	defb 09ch,049h,091h,096h,08ch,09eh,07eh,089h,09eh,065h,05dh,050h,053h,075h,078h,056h	; 49fc
	defb 093h,032h,090h,06bh,0b1h,049h,08bh,050h,086h,06ch,08fh,044h,096h,003h,046h,052h	; 4a0c
	defb 09ch,049h,08bh,060h,06bh,0ach,042h,0f5h	; 4a1c
; localidad 41: Esta parte de la caverna continúa hacia el Oeste y tiene una rampa ascendente al Este
	defb 05dh,09eh,068h,035h,07bh,05ah,01ah,051h,091h,05ah,048h,08bh,03eh,0e6h,053h,097h	; 4a24
	defb 074h,056h,075h,05fh,073h,07ch,01bh,02fh,053h,04ch,09ch,04eh,09bh,064h,06bh,05dh	; 4a34
	defb 09ah,0f5h	; 4a44
; localidad 42: Parte de la caverna muy inclinada, con una subida al Este y un fuerte declive al Noroeste
	defb 0afh,04bh,035h,07bh,05ah,01ah,051h,091h,053h,092h,08ah,01ch,03eh,09ch,093h,03eh	; 4a46
	defb 05bh,045h,09ch,048h,07ch,03ah,09dh,041h,09eh,06bh,05dh,050h,086h,06ch,099h,062h	; 4a56
	defb 050h,038h,09ch,016h,089h,09ah,06bh,0b1h,049h,090h,04fh,035h,0f5h	; 4a66
; localidad 43: Has llegado al final de la gran caverna Este-Oeste
	defb 0b7h,061h,028h,09ah,098h,060h,06bh,099h,03eh,04dh,07bh,053h,003h,04ah,0dfh,03dh	; 4a73
	defb 089h,051h,091h,053h,05dh,09ah,0d2h,075h,0f5h	; 4a83
; localidad 44: La cornisa solo alcanza hasta la mitad de esta cámara, donde la pared Oeste bloquea el gélido lago, que al Sur crea una cascada. Al otro lado
; del lago, en lo alto del cortado Norte, ves la enorme masa del sol de piedra
	defb 0b3h,05ah,049h,091h,096h,08ch,053h,08ch,039h,052h,04dh,09ch,04ah,085h,09eh,054h	; 4a8c
	defb 00ah,06fh,01eh,040h,09bh,0dfh,038h,066h,05ah,00fh,04bh,09eh,045h,09bh,048h,038h	; 4a9c
	defb 069h,08fh,04bh,019h,0dfh,075h,0dfh,09dh,020h,033h,09ah,09eh,067h,098h,0e9h,093h	; 4aac
	defb 041h,052h,093h,032h,090h,0d3h,07eh,04dh,0dfh,0ach,042h,0dfh,09ch,03ch,09eh,07ch	; 4abc
	defb 09ch,04ch,09ch,05bh,03fh,0beh,00eh,090h,047h,052h,093h,060h,07ah,093h,032h,090h	; 4acc
	defb 0d3h,06ah,093h,052h,04dh,030h,07ah,09ch,049h,08bh,060h,0dfh,0b1h,049h,035h,045h	; 4adc
	defb 089h,04fh,069h,04eh,049h,092h,050h,092h,04ch,09eh,07ah,08ch,039h,065h,08fh,096h	; 4aec
	defb 019h,01bh,0f5h	; 4afc
; localidad 45: El lago se derrama por la pared Norte, formando una cascada interior, cuyas heladas aguas se filtran hacia zonas inferiores
	defb 057h,093h,032h,090h,06dh,09bh,051h,01bh,022h,07dh,011h,068h,019h,0dfh,0b1h,049h	; 4aff
	defb 035h,045h,099h,049h,022h,059h,07ch,09ch,04ch,09ch,05bh,0dfh,096h,055h,031h,049h	; 4b0f
	defb 045h,02dh,086h,061h,097h,044h,09eh,09bh,061h,032h,08ah,04ch,06dh,099h,096h,093h	; 4b1f
	defb 047h,04ah,0dfh,097h,074h,085h,048h,061h,03eh,099h,051h,096h,049h,04fh,0f5h	; 4b2f
; localidad 46: El hielo que cubría las paredes de esta cámara se ha derretido
	defb 057h,097h,096h,044h,090h,07eh,02dh,02bh,0e8h,053h,093h,04ch,068h,077h,038h,066h	; 4b3e
	defb 05ah,00fh,04bh,09eh,06dh,097h,053h,09bh,051h,03ch,08bh,041h,090h,0f5h	; 4b4e
; localidad 47: Oscuro túnel lateral que comunica con la caverna principal por el Oeste y baja hacia el Sur
	defb 0b0h,08ch,09ch,042h,052h,08bh,0e6h,091h,056h,011h,08bh,051h,04dh,07eh,027h,092h	; 4b5c
	defb 034h,096h,03dh,078h,093h,05ah,01ah,051h,091h,053h,08fh,08dh,03eh,043h,08fh,04dh	; 4b6c
	defb 07dh,056h,075h,05fh,02ch,095h,053h,097h,074h,056h,0ach,042h,0f5h	; 4b7c
; localidad 48: En esta cueva terminal el ambiente está helado y la tristeza es infinita
	defb 0bah,091h,066h,05ah,08ah,09ah,089h,053h,08bh,051h,092h,03eh,04dh,067h,000h,01fh	; 4b89
	defb 064h,072h,0dfh,097h,044h,060h,0dfh,086h,069h,047h,096h,08ch,035h,085h,053h,05ch	; 4b99
	defb 03eh,099h,03eh,096h,040h,0f5h	; 4ba9
; localidad 49: En este tórrido purgatorio de arena y sol es en el único lugar donde puedes encontrar cactus de tan extraña especie
	defb 0bah,091h,066h,050h,08bh,0e7h,08dh,08dh,041h,052h,08fh,042h,098h,09eh,08bh,049h	; 4baf
	defb 096h,071h,04bh,04eh,09eh,05fh,08ch,039h,0dfh,04fh,06ah,056h,0e6h,091h,008h,052h	; 4bbf
	defb 093h,08ah,098h,04bh,0dfh,09bh,048h,09bh,050h,026h,077h,04eh,09ch,048h,047h,04bh	; 4bcf
	defb 0dfh,03dh,09ch,017h,06eh,08bh,04ah,0dfh,007h,047h,09eh,0e5h,053h,04fh,010h,043h	; 4bdf
	defb 09ah,0f5h	; 4bef
; localidad 50: 
	defb 0f5h	; 4bf1
; localidad 51: 
	defb 0f5h	; 4bf2
; localidad 52: Otra vez el desierto. Hacia el Oeste se ve una columna de humo
	defb 0b0h,047h,053h,089h,09ah,085h,067h,058h,096h,051h,030h,03fh,0b7h,074h,056h,075h	; 4bf3
	defb 06dh,089h,09ah,07ch,09ch,039h,024h,091h,09eh,065h,097h,024h,090h,0f5h	; 4c03
; localidad 53: Desde esta región árida y desolada, sólo las formaciones rocosas te contemplan
	defb 0bbh,04fh,038h,066h,053h,03ch,098h,096h,023h,0dfh,0eah,08dh,041h,09eh,05fh,058h	; 4c11
	defb 039h,05bh,045h,08ch,0e7h,093h,052h,093h,061h,099h,049h,022h,043h,048h,05ch,018h	; 4c21
	defb 09ch,046h,04ch,063h,027h,055h,02fh,093h,04ah,0f5h	; 4c31
; localidad 54: 
	defb 0f5h	; 4c3b
; localidad 55: . Hacia el Suroeste hay una enorme roca
	defb 03fh,0b7h,074h,056h,0ach,042h,090h,04fh,035h,054h,086h,07ch,04eh,049h,092h,050h	; 4c3c
	defb 018h,03dh,0f5h	; 4c4c
; localidad 56: Al amparo de la roca se han formado numerosas rosas del desierto
	defb 0beh,00eh,09eh,02fh,04bh,090h,07bh,053h,018h,03dh,06dh,097h,04ah,0dfh,099h,049h	; 4c4f
	defb 092h,060h,0dfh,091h,024h,051h,046h,061h,08dh,046h,04ch,07ah,058h,096h,051h,030h	; 4c5f
	defb 0f5h	; 4c6f
; localidad 57: Las datileras y la verde hierba son muestras de que en este oasis hay bastante humedad
	defb 0b3h,061h,09bh,09eh,02eh,093h,051h,061h,086h,069h,089h,051h,09bh,050h,097h,096h	; 4c70
	defb 051h,09dh,053h,08ch,048h,0dfh,092h,08ah,04fh,047h,061h,038h,07eh,04eh,066h,050h	; 4c80
	defb 090h,04ch,096h,08ch,054h,01ch,09dh,04ch,040h,055h,0dfh,097h,024h,019h,09eh,09bh	; 4c90
	defb 0f5h	; 4ca0
; localidad 58: La calzada de los Gigantes está formada por formaciones de basalto amontonadas
	defb 0b3h,05ah,04dh,085h,05bh,07bh,05eh,0b8h,096h,098h,09eh,055h,08ch,072h,0dfh,099h	; 4ca1
	defb 049h,092h,05bh,07dh,099h,049h,022h,043h,048h,09ah,06eh,09dh,04ch,04dh,08bh,052h	; 4cb1
	defb 000h,048h,08bh,048h,05bh,08ch,0f5h	; 4cc1
; localidad 59: Te hallas en el centro de la calzada
	defb 0abh,09ah,054h,028h,04ch,06ah,056h,09ch,04eh,047h,090h,07bh,05ah,04dh,085h,05bh	; 4cc8
	defb 0f5h	; 4cd8
; localidad 60: El extremo sur de la calzada presenta la misma configuración geológica
	defb 057h,007h,047h,09ah,092h,052h,08ch,042h,07bh,05ah,04dh,085h,05bh,0dfh,08fh,08dh	; 4cd9
	defb 04fh,04eh,08bh,06fh,01eh,08ch,092h,05ah,048h,099h,096h,098h,042h,09eh,043h,023h	; 4ce9
	defb 0dfh,098h,09ah,039h,0e7h,098h,096h,03dh,0f5h	; 4cf9
; localidad 61: Te has metido en la mismísima guarida de Sipac. Apesta a rancio y todo está muy desordenado
	defb 0abh,050h,097h,061h,092h,002h,041h,090h,06ah,093h,053h,01eh,08ch,092h,0e8h,01dh	; 4d02
	defb 092h,053h,009h,04bh,041h,09eh,065h,0ach,096h,08fh,025h,03fh,0beh,08fh,04fh,08bh	; 4d12
	defb 053h,053h,08dh,04ah,043h,090h,05fh,030h,09bh,090h,072h,0dfh,092h,08ah,01ch,058h	; 4d22
	defb 049h,09bh,04eh,060h,0f5h	; 4d32
; localidad 62: En este lugar hay unas extrañísimas formaciones rocosas, algunas en grupos, otras en parejas y alguna que otra solitaria
	defb 0bah,091h,066h,050h,093h,08ah,098h,04bh,054h,01ch,034h,061h,007h,047h,09eh,0e5h	; 4d37
	defb 0e8h,01dh,092h,061h,099h,049h,022h,043h,048h,05ch,018h,09ch,046h,04ch,045h,04dh	; 4d47
	defb 098h,034h,04ch,06ah,003h,08ah,08fh,046h,045h,090h,047h,04ch,06ah,08fh,04bh,09ah	; 4d57
	defb 095h,061h,01ch,04dh,098h,034h,09eh,07eh,090h,047h,053h,08ch,039h,096h,08bh,04bh	; 4d67
	defb 096h,09eh,0f5h	; 4d77
; localidad 63: Por este Lugar Humeante se escapa de la tierra la furia volcánica en forma de tóxicos gases
	defb 0afh,049h,066h,050h,0b3h,08ah,098h,04bh,0dfh,0b7h,024h,09ah,09eh,055h,06dh,04fh	; 4d7a
	defb 03dh,08fh,09eh,07bh,053h,02eh,051h,08dh,06fh,099h,042h,096h,053h,089h,039h,09ch	; 4d8a
	defb 0eah,091h,096h,03dh,06ah,099h,049h,022h,065h,08bh,0e7h,087h,008h,05eh,098h,04ch	; 4d9a
	defb 04fh,0f5h	; 4daa
; localidad 64: Toda la ladera del volcán Sipác retumba y se estremece con el profundo rugido del gigante
	defb 0abh,090h,09bh,06fh,011h,09bh,051h,09eh,07ah,089h,039h,09ch,0eah,00bh,0ach,096h	; 4dac
	defb 08fh,0eah,09ch,0dfh,03ch,08bh,024h,09dh,053h,086h,06dh,04fh,047h,09ah,092h,013h	; 4dbc
	defb 09ah,078h,056h,08fh,018h,099h,08ah,059h,0dfh,08dh,08ah,098h,041h,090h,07ah,098h	; 4dcc
	defb 096h,098h,09eh,055h,0f5h	; 4ddc
; localidad 65: Una alta muralla granítica se alza ante tí. Negros buitres giran en lo alto
	defb 0aah,091h,053h,04dh,08bh,053h,092h,042h,04dh,093h,053h,003h,04ah,0e8h,02eh,03dh	; 4de1
	defb 06dh,04dh,085h,053h,09eh,055h,0dfh,08bh,0e8h,03fh,0b1h,09ah,003h,05eh,09dh,08ah	; 4df1
	defb 096h,047h,05ch,098h,005h,04ah,06ah,093h,052h,04dh,030h,0f5h	; 4e01
; localidad 66: Estás en la localidad del paso
	defb 05dh,006h,06ah,093h,053h,020h,09ch,04dh,041h,09eh,09bh,07ah,08fh,04ch,090h,0f5h	; 4e0d
; localidad 67: Un paradisiaco valle se abre frente a ti
	defb 0aah,091h,068h,09eh,037h,01dh,025h,052h,089h,04dh,093h,09ah,06dh,09eh,02bh,050h	; 4e1d
	defb 099h,08dh,064h,0dfh,053h,02eh,0f5h	; 4e2d
; localidad 68: La imponente masa vegetal de Kappock, el Arbol de la Vida, domina todo este umbrío rincón
	defb 0b3h,053h,096h,02fh,048h,064h,0dfh,092h,04ch,053h,089h,09ah,098h,002h,04dh,065h	; 4e34
	defb 0b4h,09eh,08fh,012h,09ch,094h,0d3h,067h,0beh,08dh,09dh,039h,07bh,053h,0a9h,041h	; 4e44
	defb 09eh,045h,09bh,00dh,03eh,053h,030h,09bh,090h,066h,050h,024h,02bh,0e8h,052h,08dh	; 4e54
	defb 03eh,09ch,023h,0f5h	; 4e64
; localidad 69: Recorres un frondoso sendero
	defb 0adh,013h,049h,08dh,04fh,06ch,099h,018h,059h,08ch,052h,08ch,04eh,09bh,051h,090h	; 4e68
	defb 0f5h	; 4e78
; localidad 70: Estás en un yermo sendero
	defb 05dh,0eah,029h,04eh,06ch,086h,051h,092h,052h,08ch,04eh,09bh,051h,090h,0f5h	; 4e79
; localidad 71: Estás en el Lugar del Olvido, donde vagan los "muertos en muerte"
	defb 05dh,006h,06ah,056h,0b3h,08ah,098h,04bh,07ah,0b0h,093h,089h,041h,090h,045h,09bh	; 4e88
	defb 048h,09bh,050h,089h,032h,04ah,001h,05eh,0ddh,092h,062h,046h,06ah,092h,062h,09ah	; 4e98
	defb 0ddh,0f5h	; 4ea8
; localidad 72: Estás en lo alto de una pequeña loma desde la cual desciende una rampa hasta la puerta del palacio de Kukulkán
	defb 05dh,006h,06ah,093h,052h,04dh,08bh,052h,038h,07ch,010h,033h,09ah,0e5h,053h,020h	; 4eaa
	defb 092h,053h,058h,038h,069h,02dh,04dh,0dfh,058h,043h,04eh,038h,07ch,01bh,02fh,09eh	; 4eba
	defb 054h,00ah,06fh,08fh,062h,09eh,07ah,08fh,04dh,09eh,043h,071h,0b4h,08ah,094h,08ah	; 4eca
	defb 093h,094h,0eah,091h,0f5h	; 4eda
; localidad 73: Estás al final de la rampa, ante la puerta del palacio
	defb 05dh,006h,06bh,099h,03eh,04dh,07bh,053h,01bh,02fh,09eh,045h,09eh,055h,069h,08fh	; 4edf
	defb 062h,09eh,07ah,08fh,04dh,09eh,043h,090h,0f5h	; 4eef
; localidad 74: Te encuentras frente al más poderoso dios maya. Tu anhelo de encontrar su tumba se ve más que cumplido al encontrarlo VIVO. Terrible en su
; magnificencia, pero bondadoso, Kukulkán-Quetzacoatl, con su sonrisa agradece tu valor a lo largo de todo tu camino hasta él y te hace un
; obsequio.{12}{11}El dios te ofrece un objeto, una pequeña petaca.{12}{11}"Mortal, este objeto contiene todos los males y desdichas que te
; esperan en tu larga vida."{12}{11}Con una divina sonrisa, el dios desaparece.{12}{11}Abres la petaca con manos temblorosas para examinar su
; contenido...
	defb 0abh,050h,04eh,02dh,04eh,047h,061h,099h,08dh,064h,06bh,092h,0eah,029h,012h,09bh	; 4ef8
	defb 051h,046h,052h,037h,05eh,022h,086h,09eh,03fh,0abh,08ah,0dfh,04ah,097h,044h,071h	; 4f08
	defb 04eh,09ch,048h,047h,04bh,0dfh,03ah,0dfh,08bh,024h,02ch,06dh,089h,050h,092h,006h	; 4f18
	defb 07eh,02dh,02fh,093h,041h,090h,06bh,04eh,09ch,048h,047h,04bh,093h,052h,0a9h,0b6h	; 4f28
	defb 0a9h,0b0h,03fh,0abh,051h,031h,09dh,093h,09ah,06ah,03ah,0dfh,092h,032h,091h,096h	; 4f38
	defb 099h,008h,04eh,043h,09eh,045h,08fh,051h,052h,09dh,048h,09bh,060h,014h,045h,0b4h	; 4f48
	defb 08ah,094h,08ah,093h,094h,0eah,091h,0d2h,0aeh,08ah,002h,085h,09eh,027h,09eh,08bh	; 4f58
	defb 093h,0d3h,078h,03ah,0dfh,08ch,048h,031h,08ch,053h,032h,01bh,038h,09ch,050h,017h	; 4f68
	defb 015h,04dh,049h,0dfh,053h,093h,052h,093h,04bh,098h,071h,030h,09bh,052h,017h,0dfh	; 4f78
	defb 03dh,092h,03eh,090h,054h,00ah,053h,0e9h,00eh,086h,063h,097h,025h,09ah,06ch,090h	; 4f88
	defb 09dh,08ch,09ah,033h,096h,03bh,0f3h,0f4h,057h,037h,046h,063h,090h,099h,03ch,09ch	; 4f98
	defb 09ah,06ch,090h,09dh,095h,09ah,030h,0d3h,07ch,010h,033h,09ah,0e5h,053h,010h,040h	; 4fa8
	defb 03dh,0d1h,0f3h,0f4h,0ddh,0b2h,049h,08bh,04dh,0d3h,066h,050h,090h,09dh,095h,002h	; 4fb8
	defb 052h,09ch,048h,073h,0dfh,030h,09bh,05eh,093h,05eh,092h,04dh,04fh,05fh,058h,037h	; 4fc8
	defb 021h,04ch,07eh,08bh,050h,04fh,08fh,051h,04ah,06ah,017h,001h,04bh,098h,053h,089h	; 4fd8
	defb 041h,036h,0ddh,0f3h,0f4h,0bch,048h,07ch,037h,089h,03eh,053h,08ch,048h,031h,08ch	; 4fe8
	defb 09eh,0d3h,067h,037h,05eh,058h,09eh,08fh,04bh,013h,00ch,0f3h,0f4h,0beh,02bh,04fh	; 4ff8
	defb 069h,010h,040h,03dh,078h,092h,04ah,05eh,035h,092h,09dh,093h,049h,046h,04ch,068h	; 5008
	defb 053h,007h,000h,03eh,04bh,0dfh,03ah,0dfh,027h,055h,091h,041h,03bh,02ah,0f5h	; 5018

; ===== LAS LOCALIDADES: donde esta cada texto =====
DATA_localidades:
; donde empieza cada uno
	defw 043b9h,0449eh,044a6h,044a7h,044a8h,044a9h,044aah,044abh	; 5027
	defw 044ach,044adh,044aeh,044e7h,04506h,04535h,0457dh,045d3h	; 5037
	defw 04601h,04646h,04671h,0468ah,046a8h,046e4h,04729h,04754h	; 5047
	defw 04774h,047aah,047c4h,047feh,047ffh,04800h,04801h,04835h	; 5057
	defw 04867h,04882h,048a0h,048c4h,04904h,04927h,0494ah,0496ch	; 5067
	defw 049bch,04a24h,04a46h,04a73h,04a8ch,04affh,04b3eh,04b5ch	; 5077
	defw 04b89h,04bafh,04bf1h,04bf2h,04bf3h,04c11h,04c3bh,04c3ch	; 5087
	defw 04c4fh,04c70h,04ca1h,04cc8h,04cd9h,04d02h,04d37h,04d7ah	; 5097
	defw 04dach,04de1h,04e0dh,04e1dh,04e34h,04e68h,04e79h,04e88h	; 50a7
	defw 04eaah,04edfh,04ef8h	; 50b7
; desde 0: nada
	defb 0ffh	; 50bd
; desde 1: nada
	defb 0ffh	; 50be
; desde 2: nada
	defb 0ffh	; 50bf
; desde 3: nada
	defb 0ffh	; 50c0
; desde 4: nada
	defb 0ffh	; 50c1
; desde 5: nada
	defb 0ffh	; 50c2
; desde 6: nada
	defb 0ffh	; 50c3
; desde 7: nada
	defb 0ffh	; 50c4
; desde 8: nada
	defb 0ffh	; 50c5
; desde 9: nada
	defb 0ffh	; 50c6
; desde 10: E a 11, AB a 14
	defb 003h,00bh,00ah,00eh,0ffh	; 50c7
; desde 11: O a 10, AB a 15, E a 12
	defb 004h,00ah,00ah,00fh,003h,00ch,0ffh	; 50cc
; desde 12: O a 11, AB a 16
	defb 004h,00bh,00ah,010h,0ffh	; 50d3
; desde 13: S a 14, AB a 19
	defb 002h,00eh,00ah,013h,0ffh	; 50d8
; desde 14: N a 13, AR a 10, AB a 20
	defb 001h,00dh,009h,00ah,00ah,014h,0ffh	; 50dd
; desde 15: AR a 11, AB a 30
	defb 009h,00bh,00ah,01eh,0ffh	; 50e4
; desde 16: S a 17, ENTRA a 17, AR a 12, AB a 23
	defb 002h,011h,00bh,011h,009h,00ch,00ah,017h,0ffh	; 50e9
; desde 17: N a 16, SAL a 16, AB a 24
	defb 001h,010h,00ch,010h,00ah,018h,0ffh	; 50f2
; desde 18: E a 19, AB a 26
	defb 003h,013h,00ah,01ah,0ffh	; 50f9
; desde 19: O a 18, AR a 13
	defb 004h,012h,009h,00dh,0ffh	; 50fe
; desde 20: E a 21, AR a 14
	defb 003h,015h,009h,00eh,0ffh	; 5103
; desde 21: O a 20, AB a 27
	defb 004h,014h,00ah,01bh,0ffh	; 5108
; desde 22: E a 23, AB a 28
	defb 003h,017h,00ah,01ch,0ffh	; 510d
; desde 23: O a 22, AR a 16
	defb 004h,016h,009h,010h,0ffh	; 5112
; desde 24: E a 25, AR a 17
	defb 003h,019h,009h,011h,0ffh	; 5117
; desde 25: O a 24, AB a 29
	defb 004h,018h,00ah,01dh,0ffh	; 511c
; desde 26: AR a 18
	defb 009h,012h,0ffh	; 5121
; desde 27: AR a 21
	defb 009h,015h,0ffh	; 5124
; desde 28: AR a 22
	defb 009h,016h,0ffh	; 5127
; desde 29: AR a 25
	defb 009h,019h,0ffh	; 512a
; desde 30: E a 31, O a 34, AR a 15
	defb 003h,01fh,004h,022h,009h,00fh,0ffh	; 512d
; desde 31: E a 32, O a 30, N a 33
	defb 003h,020h,004h,01eh,001h,021h,0ffh	; 5134
; desde 32: O a 31
	defb 004h,01fh,0ffh	; 513b
; desde 33: S a 31
	defb 002h,01fh,0ffh	; 513e
; desde 34: O a 39, S a 35
	defb 004h,027h,002h,023h,0ffh	; 5141
; desde 35: E a 47, O a 40, AB a 40, N a 34, S a 36
	defb 003h,02fh,004h,028h,00ah,028h,001h,022h,002h,024h,0ffh	; 5146
; desde 36: N a 35, S a 37, O a 41, AB a 41
	defb 001h,023h,002h,025h,004h,029h,00ah,029h,0ffh	; 5151
; desde 37: N a 36, O a 42, AB a 42
	defb 001h,024h,004h,02ah,00ah,02ah,0ffh	; 515a
; desde 38: S a 39, AR a 39
	defb 002h,027h,009h,027h,0ffh	; 5161
; desde 39: E a 34, O a 43, N a 38, AB a 38
	defb 003h,022h,004h,02bh,001h,026h,00ah,026h,0ffh	; 5166
; desde 40: E a 35, AR a 35, O a 44
	defb 003h,023h,009h,023h,004h,02ch,0ffh	; 516f
; desde 41: O a 45, E a 36, AR a 36
	defb 004h,02dh,003h,024h,009h,024h,0ffh	; 5176
; desde 42: NO a 46, AB a 46, E a 37, AR a 37
	defb 006h,02eh,00ah,02eh,003h,025h,009h,025h,0ffh	; 517d
; desde 43: E a 39
	defb 003h,027h,0ffh	; 5186
; desde 44: E a 40
	defb 003h,028h,0ffh	; 5189
; desde 45: E a 41, N a 50
	defb 003h,029h,001h,032h,0ffh	; 518c
; desde 46: SE a 42, AR a 42
	defb 007h,02ah,009h,02ah,0ffh	; 5191
; desde 47: O a 35, S a 48, AB a 48
	defb 004h,023h,002h,030h,00ah,030h,0ffh	; 5196
; desde 48: N a 47, AR a 47
	defb 001h,02fh,009h,02fh,0ffh	; 519d
; desde 49: N a 49, S a 50, E a 50, O a 51
	defb 001h,031h,002h,032h,003h,032h,004h,033h,0ffh	; 51a2
; desde 50: N a 50, S a 49, E a 51, O a 49
	defb 001h,032h,002h,031h,003h,033h,004h,031h,0ffh	; 51ab
; desde 51: N a 51, S a 54, E a 49, O a 50
	defb 001h,033h,002h,036h,003h,031h,004h,032h,0ffh	; 51b4
; desde 52: N a 57, E a 58, O a 63
	defb 001h,039h,003h,03ah,004h,03fh,0ffh	; 51bd
; desde 53: N a 53, S a 57, E a 54, O a 55
	defb 001h,035h,002h,039h,003h,036h,004h,037h,0ffh	; 51c4
; desde 54: N a 51, S a 55, E a 55, O a 54
	defb 001h,033h,002h,037h,003h,037h,004h,036h,0ffh	; 51cd
; desde 55: N a 55, S a 54, E a 53, O a 54, SO a 56
	defb 001h,037h,002h,036h,003h,035h,004h,036h,008h,038h,0ffh	; 51d6
; desde 56: NE a 55
	defb 005h,037h,0ffh	; 51e1
; desde 57: N a 53, S a 52, E a 55, O a 54
	defb 001h,035h,002h,034h,003h,037h,004h,036h,0ffh	; 51e4
; desde 58: O a 52, S a 59
	defb 004h,034h,002h,03bh,0ffh	; 51ed
; desde 59: N a 58, S a 60
	defb 001h,03ah,002h,03ch,0ffh	; 51f2
; desde 60: N a 59, S a 64, E a 62, O a 61
	defb 001h,03bh,002h,040h,003h,03eh,004h,03dh,0ffh	; 51f7
; desde 61: E a 60
	defb 003h,03ch,0ffh	; 5200
; desde 62: O a 60
	defb 004h,03ch,0ffh	; 5203
; desde 63: E a 52, S a 65
	defb 003h,034h,002h,041h,0ffh	; 5206
; desde 64: N a 60
	defb 001h,03ch,0ffh	; 520b
; desde 65: N a 63, E a 65, O a 65
	defb 001h,03fh,003h,041h,004h,041h,0ffh	; 520e
; desde 66: NO a 65, SO a 67
	defb 006h,041h,008h,043h,0ffh	; 5215
; desde 67: NE a 66, E a 68, O a 69
	defb 005h,042h,003h,044h,004h,045h,0ffh	; 521a
; desde 68: O a 67
	defb 004h,043h,0ffh	; 5221
; desde 69: E a 67, O a 70
	defb 003h,043h,004h,046h,0ffh	; 5224
; desde 70: E a 69, N a 71
	defb 003h,045h,001h,047h,0ffh	; 5229
; desde 71: N a 72, S a 70
	defb 001h,048h,002h,046h,0ffh	; 522e
; desde 72: N a 73, AB a 73, S a 71
	defb 001h,049h,00ah,049h,002h,047h,0ffh	; 5233
; desde 73: N a 74, ENTRA a 74, S a 72, AR a 72
	defb 001h,04ah,00bh,04ah,002h,048h,009h,048h,0ffh	; 523a
; desde 74: nada
	defb 0ffh	; 5243

; ===== LAS CONEXIONES: palabra y localidad =====
DATA_conexiones:
; donde empieza la de cada localidad
	defw 050bdh,050beh,050bfh,050c0h,050c1h,050c2h,050c3h,050c4h	; 5244
	defw 050c5h,050c6h,050c7h,050cch,050d3h,050d8h,050ddh,050e4h	; 5254
	defw 050e9h,050f2h,050f9h,050feh,05103h,05108h,0510dh,05112h	; 5264
	defw 05117h,0511ch,05121h,05124h,05127h,0512ah,0512dh,05134h	; 5274
	defw 0513bh,0513eh,05141h,05146h,05151h,0515ah,05161h,05166h	; 5284
	defw 0516fh,05176h,0517dh,05186h,05189h,0518ch,05191h,05196h	; 5294
	defw 0519dh,051a2h,051abh,051b4h,051bdh,051c4h,051cdh,051d6h	; 52a4
	defw 051e1h,051e4h,051edh,051f2h,051f7h,05200h,05203h,05206h	; 52b4
	defw 0520bh,0520eh,05215h,0521ah,05221h,05224h,05229h,0522eh	; 52c4
	defw 05233h,0523ah,05243h	; 52d4

; ===== EL NOMBRE Y EL ADJETIVO DE CADA OBJETO =====
DATA_palabras_de_objetos:
	defb 032h,0ffh	; 52da
	defb 04ch,0ffh	; 52dc
	defb 034h,0ffh	; 52de
	defb 04eh,0ffh	; 52e0
	defb 0ffh,0ffh	; 52e2
	defb 0ffh,0ffh	; 52e4
	defb 0ffh,0ffh	; 52e6
	defb 0ffh,0ffh	; 52e8
	defb 04dh,0ffh	; 52ea
	defb 033h,0ffh	; 52ec
	defb 035h,0ffh	; 52ee
	defb 036h,0ffh	; 52f0
	defb 036h,032h	; 52f2
	defb 037h,0ffh	; 52f4
	defb 038h,0ffh	; 52f6
	defb 039h,0ffh	; 52f8
	defb 03ah,0ffh	; 52fa
	defb 03bh,0ffh	; 52fc
	defb 03ch,0ffh	; 52fe
	defb 03dh,0ffh	; 5300
	defb 03eh,0ffh	; 5302
	defb 03fh,0ffh	; 5304
	defb 040h,0ffh	; 5306
	defb 041h,0ffh	; 5308
	defb 042h,0ffh	; 530a
	defb 043h,0ffh	; 530c
	defb 044h,0ffh	; 530e
	defb 045h,0ffh	; 5310
	defb 046h,0ffh	; 5312
	defb 047h,0ffh	; 5314
	defb 048h,0ffh	; 5316
	defb 048h,032h	; 5318
	defb 04fh,0ffh	; 531a
	defb 050h,0ffh	; 531c
	defb 049h,0ffh	; 531e
	defb 04ah,0ffh	; 5320
	defb 04bh,0ffh	; 5322

; ===== LO QUE PESA: bit 6, guarda cosas; bit 7, se puede poner =====
DATA_pesos:
	defb 07ch,07ch,041h,07ch,001h,001h,001h,001h,001h,001h,081h,001h,001h,001h,03ch,001h	; 5324
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,081h	; 5334
	defb 001h,001h,081h,081h,001h	; 5344

; ===== LAS DIECISEIS CLASES DE CADA OBJETO, que pone el autor y mira HASAT (solo en la version 2) =====
DATA_clases_de_objetos:
; 0: la 3, la 15
; 1: la 15
; 2: la 3
; 3: la 3, la 15
; 8: la 6
; 9: la 3
; 10: la 3, la 6
; 13: la 0, la 3
; 14: la 3, la 15
; 16: la 3
; 18: la 3
; 21: la 3
; 22: la 3
; 23: la 3
; 24: la 3
; 25: la 3
; 28: la 0, la 3
; 31: la 3
; 32: la 3
; 36: la 0
	defb 008h,080h	; 5349
	defb 000h,080h	; 534b
	defb 008h,000h	; 534d
	defb 008h,080h	; 534f
	defb 000h,000h	; 5351
	defb 000h,000h	; 5353
	defb 000h,000h	; 5355
	defb 000h,000h	; 5357
	defb 040h,000h	; 5359
	defb 008h,000h	; 535b
	defb 048h,000h	; 535d
	defb 000h,000h	; 535f
	defb 000h,000h	; 5361
	defb 009h,000h	; 5363
	defb 008h,080h	; 5365
	defb 000h,000h	; 5367
	defb 008h,000h	; 5369
	defb 000h,000h	; 536b
	defb 008h,000h	; 536d
	defb 000h,000h	; 536f
	defb 000h,000h	; 5371
	defb 008h,000h	; 5373
	defb 008h,000h	; 5375
	defb 008h,000h	; 5377
	defb 008h,000h	; 5379
	defb 008h,000h	; 537b
	defb 000h,000h	; 537d
	defb 000h,000h	; 537f
	defb 009h,000h	; 5381
	defb 000h,000h	; 5383
	defb 000h,000h	; 5385
	defb 008h,000h	; 5387
	defb 008h,000h	; 5389
	defb 000h,000h	; 538b
	defb 000h,000h	; 538d
	defb 000h,000h	; 538f
	defb 001h,000h	; 5391

; ===== DONDE EMPIEZA CADA OBJETO: 252 en ninguna parte, 253 puesto, 254 encima =====
DATA_donde_empiezan:
; 0 un soporte: 10
; 1 una urna: 10
; 2 un cesto: 60
; 3 un estante: 15
; 4 : en ninguna parte
; 5 : en ninguna parte
; 6 : en ninguna parte
; 7 : en ninguna parte
; 8 una llave: 5
; 9 un cazo: 0
; 10 un anillo: puesto
; 11 una esfera luminosa: 5
; 12 una esfera: 12
; 13 un hongo: en ninguna parte
; 14 un tronco: 11
; 15 una calavera: 25
; 16 un bastón de mando: 13
; 17 una cachiporra: 20
; 18 un mazo: 18
; 19 una vasija: 17
; 20 una alfombrilla: 23
; 21 un ejemplar del Popol Vuh: 26
; 22 un ejemplar del Chilan Balam: 27
; 23 un ejemplar de los Anales de los Cakchiqueles: 28
; 24 un ejemplar del Libro de los Señores de Totonicapan: 29
; 25 un espejo: en ninguna parte
; 26 una rosa del desierto: en ninguna parte
; 27 un puñado de púas de cactus: en ninguna parte
; 28 un racimo de dátiles: en ninguna parte
; 29 una espada: 61
; 30 un trozo de cera: 61
; 31 unos tapones de cera: en ninguna parte
; 32 un filtro mágico: 5
; 33 una botella: 61
; 34 una jarra con miel: 61
; 35 una máscara: en ninguna parte
; 36 las frutas de kappok: en ninguna parte
	defb 00ah,00ah,03ch,00fh,0fch,0fch,0fch,0fch,005h,000h,0fdh,005h,00ch,0fch,00bh,019h	; 5393
	defb 00dh,014h,012h,011h,017h,01ah,01bh,01ch,01dh,0fch,0fch,0fch,0fch,03dh,03dh,0fch	; 53a3
	defb 005h,03dh,03dh,0fch,0fch,0ffh	; 53b3
; 0, _ _: AT 0; WINDOW 1; WINAT 0,0; WINSIZE 31,100; CLS; WINSIZE 31,53; CENTRE; DESC 0; ANYKEY; CLS; PROCESS 2; PROCESS 28; GOTO 11; PROCESS 12;
; RESTART
	defb 000h,000h,04eh,001h,052h,000h,000h,06bh,01fh,064h,01dh,06bh,01fh,035h,06dh,013h	; 53b9
	defb 000h,018h,01dh,04bh,002h,04bh,01ch,025h,00bh,04bh,00ch,075h,0ffh	; 53c9
; 0, _ _: ATGT 74; MES 0
	defb 002h,04ah,04dh,000h,0ffh	; 53d6
; 0, _ _: AT 1; ZERO 253; PICTURE 75; CLEAR 8; PROCESS 10; WINDOW 1
	defb 000h,001h,00bh,0fdh,054h,04bh,030h,008h,04bh,00ah,04eh,001h,0ffh	; 53db
; 0, _ _: AT 1; DESC 1; END
	defb 000h,001h,013h,001h,015h,0ffh	; 53e8
; 0, _ _: NOTZERO 130; CREATE 14; MES 122; SYSMESS 51; NEWLINE
	defb 00ch,082h,02ch,00eh,04dh,07ah,036h,033h,034h,0ffh	; 53ee
; 0, _ _: CLEAR 130; CLEAR 0; ATLT 34; NOTAT 14; NOTAT 13; SET 0
	defb 030h,082h,030h,000h,003h,022h,001h,00eh,001h,00dh,02fh,000h,0ffh	; 53f8
; 0, _ _: CLEAR 28; COPYFF 121,4; CLEAR 121; NOTZERO 0; ABSENT 11; SETCO 11; PROCESS 13; ISNDONE; LT 122,2; SET 28
	defb 030h,01ch,07dh,079h,004h,030h,079h,00ch,000h,005h,00bh,038h,00bh,04bh,00dh,073h	; 5405
	defb 00fh,07ah,002h,02fh,01ch,0ffh	; 5415
; 0, _ _: NOTZERO 0; ABSENT 11; SETCO 11; PROCESS 13; ISNDONE; ZERO 28; ATGT 14; SET 28
	defb 00ch,000h,005h,00bh,038h,00bh,04bh,00dh,073h,00bh,01ch,002h,00eh,02fh,01ch,0ffh	; 541b
; 0, _ _: NOTZERO 28; COPYFF 4,121; ZERO 121; LET 121,5
	defb 00ch,01ch,07dh,004h,079h,00bh,079h,033h,079h,005h,0ffh	; 542b
; 0, _ _: AT 21; CARRIED 11; ZERO 131; MESSAGE 124; GOTO @132; RESTART
	defb 000h,015h,008h,00bh,00bh,083h,026h,07ch,0a5h,084h,075h,0ffh	; 5436
; 0, _ _: COPYFF 38,2; ZERO 253; ZERO 28; PROCESS 25; NOTZERO 2; NOTSAME 2,8; PICTURE @2; PROCESS 10; WINDOW 0; DISPLAY @28; COPYFF 2,8; SKIP 2
	defb 07dh,026h,002h,00bh,0fdh,00bh,01ch,04bh,019h,00ch,002h,050h,002h,008h,0d4h,002h	; 5442
	defb 04bh,00ah,04eh,000h,09ch,01ch,07dh,002h,008h,074h,002h,0ffh	; 5452
; 0, _ _: NOTZERO 8; NOTSAME 2,8; PROCESS 11; PROCESS 12
	defb 00ch,008h,050h,002h,008h,04bh,00bh,04bh,00ch,0ffh	; 545e
; 0, _ _: NOTZERO 8; NOTZERO 28; PROCESS 11; PROCESS 12
	defb 00ch,008h,00ch,01ch,04bh,00bh,04bh,00ch,0ffh	; 5468
; 0, _ _: WINDOW 5; CLS; WINDOW 3; PRINTAT 0,0; TAB 0
	defb 04eh,005h,01dh,04eh,003h,063h,000h,000h,076h,000h,0ffh	; 5471
; 0, _ _: LET 2,136; ATGT 12; LET 2,137; ATGT 17; LET 2,138; ATGT 25; LET 2,139; ATGT 29; LET 2,140; ATGT 32; LET 2,141; ATGT 48; LET 2,142; ATGT 52;
; LET 2,143; ATGT 56; LET 2,144; ATGT 57; LET 2,145; ATGT 64; LET 2,146; ATGT 66; LET 2,147
	defb 033h,002h,088h,002h,00ch,033h,002h,089h,002h,011h,033h,002h,08ah,002h,019h,033h	; 547c
	defb 002h,08bh,002h,01dh,033h,002h,08ch,002h,020h,033h,002h,08dh,002h,030h,033h,002h	; 548c
	defb 08eh,002h,034h,033h,002h,08fh,002h,038h,033h,002h,090h,002h,039h,033h,002h,091h	; 549c
	defb 002h,040h,033h,002h,092h,002h,042h,033h,002h,093h,0ffh	; 54ac
; 0, _ _: ZERO 28; ATLT 34; SYSMESS 135
	defb 00bh,01ch,003h,022h,036h,087h,0ffh	; 54b7
; 0, _ _: ZERO 28; SYSMESS @2; ATLT 34; MES 5
	defb 00bh,01ch,0b6h,002h,003h,022h,04dh,005h,0ffh	; 54be
; 0, _ _: ZERO 28; SYSMESS 65
	defb 00bh,01ch,036h,041h,0ffh	; 54c7
; 0, _ _: NOTZERO 28; SYSMESS 5
	defb 00ch,01ch,036h,005h,0ffh	; 54cc
; 0, _ _: CLEAR 9; WINDOW 1; NOTZERO 28; SYSMESS 0
	defb 030h,009h,04eh,001h,00ch,01ch,036h,000h,0ffh	; 54d1
; 0, _ _: ZERO 28; PROCESS 24
	defb 00bh,01ch,04bh,018h,0ffh	; 54da
; 0, _ _: PROCESS 17
	defb 04bh,011h,0ffh	; 54df
; 0, _ _: PROCESS 1
	defb 04bh,001h,0ffh	; 54e2

; ----- proceso 0: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_0:
; _ _
	defb 0ffh,0ffh,0b9h,053h	; 54e5
; _ _
	defb 0ffh,0ffh,0d6h,053h	; 54e9
; _ _
	defb 0ffh,0ffh,0dbh,053h	; 54ed
; _ _
	defb 0ffh,0ffh,0e8h,053h	; 54f1
; _ _
	defb 0ffh,0ffh,0eeh,053h	; 54f5
; _ _
	defb 0ffh,0ffh,0f8h,053h	; 54f9
; _ _
	defb 0ffh,0ffh,005h,054h	; 54fd
; _ _
	defb 0ffh,0ffh,01bh,054h	; 5501
; _ _
	defb 0ffh,0ffh,02bh,054h	; 5505
; _ _
	defb 0ffh,0ffh,036h,054h	; 5509
; _ _
	defb 0ffh,0ffh,042h,054h	; 550d
; _ _
	defb 0ffh,0ffh,05eh,054h	; 5511
; _ _
	defb 0ffh,0ffh,068h,054h	; 5515
; _ _
	defb 0ffh,0ffh,071h,054h	; 5519
; _ _
	defb 0ffh,0ffh,07ch,054h	; 551d
; _ _
	defb 0ffh,0ffh,0b7h,054h	; 5521
; _ _
	defb 0ffh,0ffh,0beh,054h	; 5525
; _ _
	defb 0ffh,0ffh,0c7h,054h	; 5529
; _ _
	defb 0ffh,0ffh,0cch,054h	; 552d
; _ _
	defb 0ffh,0ffh,0d1h,054h	; 5531
; _ _
	defb 0ffh,0ffh,0dah,054h	; 5535
; _ _
	defb 0ffh,0ffh,0dfh,054h	; 5539
; _ _
	defb 0ffh,0ffh,0e2h,054h	; 553d
; fin del proceso 0
	defb 000h,000h	; 5541
; 1, _ _: PROCESS 3
	defb 04bh,003h,0ffh	; 5543
; 1, _ _: PROCESS 18
	defb 04bh,012h,0ffh	; 5546
; 1, _ _: PARSE 0; SYSMESS 6; REDO
	defb 049h,000h,036h,006h,06ch,0ffh	; 5549
; 1, _ _: NOUN2 251; LT 34,250; EQ 12,255; COPYFF 11,12; COPYFF 13,14
	defb 045h,0fbh,00fh,022h,0fah,00dh,00ch,0ffh,07dh,00bh,00ch,07dh,00dh,00eh,0ffh	; 554f
; 1, _ _: NOUN2 251; LT 34,250; COPYFF 34,11; SYNONYM 255,251
	defb 045h,0fbh,00fh,022h,0fah,07dh,022h,00bh,024h,0ffh,0fbh,0ffh	; 555e
; 1, _ _: NOUN2 251; LT 45,250; COPYFF 45,14
	defb 045h,0fbh,00fh,02dh,0fah,07dh,02dh,00eh,0ffh	; 556a
; 1, _ P: LT 33,250; COPYFF 33,10
	defb 00fh,021h,0fah,07dh,021h,00ah,0ffh	; 5573
; 1, _ P: LT 35,250; COPYFF 35,13
	defb 00fh,023h,0fah,07dh,023h,00dh,0ffh	; 557a
; 1, _ P: LT 44,250; COPYFF 44,12; LT 45,250; COPYFF 45,14
	defb 00fh,02ch,0fah,07dh,02ch,00ch,00fh,02dh,0fah,07dh,02dh,00eh,0ffh	; 5581
; 1, _ P: SYNONYM 250,255; SET 34
	defb 024h,0fah,0ffh,02fh,022h,0ffh	; 558e
; 1, V _: EQ 34,255; COPYFF 11,34; COPYFF 13,35; COPYFF 12,44; COPYFF 14,45
	defb 00dh,022h,0ffh,07dh,00bh,022h,07dh,00dh,023h,07dh,00ch,02ch,07dh,00eh,02dh,0ffh	; 5594
; 1, V _: EQ 43,255; COPYFF 16,43
	defb 00dh,02bh,0ffh,07dh,010h,02bh,0ffh	; 55a4
; 1, V _: COPYFF 10,33; EQ 36,255; COPYFF 15,36
	defb 07dh,00ah,021h,00dh,024h,0ffh,07dh,00fh,024h,0ffh	; 55ab
; 1, _ _: COPYFF 33,10; COPYFF 34,11; COPYFF 44,12; COPYFF 35,13; COPYFF 45,14; COPYFF 36,15; COPYFF 43,16
	defb 07dh,021h,00ah,07dh,022h,00bh,07dh,02ch,00ch,07dh,023h,00dh,07dh,02dh,00eh,07dh	; 55b5
	defb 024h,00fh,07dh,02bh,010h,0ffh	; 55c5
; 1, _ _: EQ 31,255; PLUS 32,1; CLEAR 31; SKIP 1
	defb 00dh,01fh,0ffh,031h,020h,001h,030h,01fh,074h,001h,0ffh	; 55cb
; 1, _ _: PLUS 31,1
	defb 031h,01fh,001h,0ffh	; 55d6
; 1, DESCR _: NOTEQ 34,255; PREP 255; SYNONYM 44,255
	defb 04fh,022h,0ffh,044h,0ffh,024h,02ch,0ffh,0ffh	; 55da
; 1, DECIR _: EQ 34,255; ISNDONE; SYSMESS 66; REDO
	defb 00dh,022h,0ffh,073h,036h,042h,06ch,0ffh	; 55e3
; 1, RS _: SYNONYM 85,176
	defb 024h,055h,0b0h,0ffh	; 55eb
; 1, LR _: SYNONYM 86,176
	defb 024h,056h,0b0h,0ffh	; 55ef
; 1, AGARR _: PREP 4; SYNONYM 74,255
	defb 044h,004h,024h,04ah,0ffh,0ffh	; 55f3
; 1, SACA _: NOUN2 255; SYNONYM 75,255
	defb 045h,0ffh,024h,04bh,0ffh,0ffh	; 55f9
; 1, DEJA _: PREP 2; SYNONYM 73,255
	defb 044h,002h,024h,049h,0ffh,0ffh	; 55ff
; 1, WOHO _: SYSMESS 78; REDO
	defb 036h,04eh,06ch,0ffh	; 5605
; 1, _ RAMPA: ATGT 71; ATLT 74; SYNONYM 255,108
	defb 002h,047h,003h,04ah,024h,0ffh,06ch,0ffh	; 5609
; 1, _ _: ATGT 71; ATLT 74; NOUN2 126; LET 44,108
	defb 002h,047h,003h,04ah,045h,07eh,033h,02ch,06ch,0ffh	; 5611
; 1, DáRSE _: PROCESS 14; NOTEQ 25,255; COPYFF 34,2; COPYFF 44,34; COPYFF 45,35; COPYFF 2,44
	defb 04bh,00eh,04fh,019h,0ffh,07dh,022h,002h,07dh,02ch,022h,07dh,02dh,023h,07dh,002h	; 561b
	defb 02ch,0ffh	; 562b
; 1, DáRSE MANO: SYNONYM 66,123
	defb 024h,042h,07bh,0ffh	; 562d
; 1, DáRSE _: NOUN2 124; LET 44,123
	defb 045h,07ch,033h,02ch,07bh,0ffh	; 5631
; 1, PON _: NOUN2 124; LET 44,123
	defb 045h,07ch,033h,02ch,07bh,0ffh	; 5637
; 1, PON _: NOUN2 123; SYNONYM 66,255
	defb 045h,07bh,024h,042h,0ffh,0ffh	; 563d
; 1, ECHA _: SYNONYM 54,255
	defb 024h,036h,0ffh,0ffh	; 5643
; 1, _ ESFER: ISAT 11,252; LET 35,50
	defb 037h,00bh,0fch,033h,023h,032h,0ffh	; 5647
; 1, _ _: NOUN2 54; ISAT 11,252; LET 35,50
	defb 045h,036h,037h,00bh,0fch,033h,023h,032h,0ffh	; 564e
; 1, _ BOLIT: ISNOTAT 31,252; LET 35,50
	defb 058h,01fh,0fch,033h,023h,032h,0ffh	; 5657
; 1, _ _: NOUN2 72; ISNOTAT 31,252; LET 45,50
	defb 045h,048h,058h,01fh,0fch,033h,02dh,032h,0ffh	; 565e
; 1, CUBRE OIDOS: NOUN2 255; LET 44,72
	defb 045h,0ffh,033h,02ch,048h,0ffh	; 5667
; 1, CUBRE OIDOS: NOUN2 72; COPYFF 34,44; SYNONYM 71,72
	defb 045h,048h,07dh,022h,02ch,024h,047h,048h,0ffh	; 566d
; 1, CUBRE RANUR: SYNONYM 57,54
	defb 024h,039h,036h,0ffh	; 5676
; 1, UNTA RANUR: SYNONYM 57,54
	defb 024h,039h,036h,0ffh	; 567a
; 1, UNTA ESFER: SYNONYM 57,54
	defb 024h,039h,036h,0ffh	; 567e
; 1, UNTA COPAL: SYNONYM 73,102
	defb 024h,049h,066h,0ffh	; 5682
; 1, ECHA COPAL: SYNONYM 73,102
	defb 024h,049h,066h,0ffh	; 5686
; 1, INTRO COPAL: NOUN2 103; SYNONYM 57,54
	defb 045h,067h,024h,039h,036h,0ffh	; 568a
; 1, INTRO COPAL: NOUN2 54; SYNONYM 57,54
	defb 045h,036h,024h,039h,036h,0ffh	; 5690
; 1, CUBRE CANAL: SYNONYM 57,109
	defb 024h,039h,06dh,0ffh	; 5696
; 1, PON VASIJ: NOTEQ 44,255; SYNONYM 73,61
	defb 04fh,02ch,0ffh,024h,049h,03dh,0ffh	; 569a
; 1, INTRO VASIJ: NOUN2 105; SYNONYM 57,109
	defb 045h,069h,024h,039h,06dh,0ffh	; 56a1
; 1, INTRO VASIJ: NOUN2 109; SYNONYM 57,109
	defb 045h,06dh,024h,039h,06dh,0ffh	; 56a7
; 1, DESCU CANAL: SYNONYM 58,109
	defb 024h,03ah,06dh,0ffh	; 56ad
; 1, QUITA VASIJ: NOTEQ 44,255; SYNONYM 74,61
	defb 04fh,02ch,0ffh,024h,04ah,03dh,0ffh	; 56b1
; 1, SACA VASIJ: NOUN2 105; SYNONYM 58,109
	defb 045h,069h,024h,03ah,06dh,0ffh	; 56b8
; 1, SACA VASIJ: NOUN2 109; SYNONYM 58,109
	defb 045h,06dh,024h,03ah,06dh,0ffh	; 56be
; 1, INTRO LLAVE: NOUN2 103; CARRIED 8; AT 16; SYNONYM 90,111
	defb 045h,067h,008h,008h,000h,010h,024h,05ah,06fh,0ffh	; 56c4
; 1, PASA ALFOM: NOUN2 111; SYNONYM 73,62
	defb 045h,06fh,024h,049h,03eh,0ffh	; 56ce
; 1, PASA _: NOUN2 113; SYNONYM 73,255
	defb 045h,071h,024h,049h,0ffh,0ffh	; 56d4
; 1, SACA ALFOM: NOUN2 111; SYNONYM 75,62
	defb 045h,06fh,024h,04bh,03eh,0ffh	; 56da
; 1, ARROJ ALFOM: NOTZERO 134; SYNONYM 75,62
	defb 00ch,086h,024h,04bh,03eh,0ffh	; 56e0
; 1, DESCR RANUR: AT 16; SYNONYM 44,103
	defb 000h,010h,024h,02ch,067h,0ffh	; 56e6
; 1, SACA _: NOUN2 113; AT 24; SYNONYM 75,255
	defb 045h,071h,000h,018h,024h,04bh,0ffh,0ffh	; 56ec
; 1, ARROJ _: NOUN2 106; NOTZERO 153; LET 44,117
	defb 045h,06ah,00ch,099h,033h,02ch,075h,0ffh	; 56f4
; 1, ARROJ _: NOUN2 117; NOTZERO 153; WHATO; CARRIED @51; DESTROY @51; MESSAGE 180; REDO
	defb 045h,075h,00ch,099h,064h,088h,033h,0abh,033h,026h,0b4h,06ch,0ffh	; 56fc
; 1, ARROJ _: SYNONYM 76,255
	defb 024h,04ch,0ffh,0ffh	; 5709
; 1, PON TRONC: NOUN2 112; SYNONYM 81,56
	defb 045h,070h,024h,051h,038h,0ffh	; 570d
; 1, QUITA TRONC: NOUN2 112; SYNONYM 81,56
	defb 045h,070h,024h,051h,038h,0ffh	; 5713
; 1, PON _: NOUN2 112; SYNONYM 76,255
	defb 045h,070h,024h,04ch,0ffh,0ffh	; 5719
; 1, EMPUJ TRONC: ABSENT 14; SYSMESS 26; REDO
	defb 005h,00eh,036h,01ah,06ch,0ffh	; 571f
; 1, EMPUJ TRONC: AT 24; EQ 136,2; CLEAR 136; WHATO; MES 122; SYSMESS 48; MESSAGE 141; REDO
	defb 000h,018h,00dh,088h,002h,030h,088h,064h,04dh,07ah,036h,030h,026h,08dh,06ch,0ffh	; 5725
; 1, EMPUJ TRONC: NOUN2 112; AT 24; NOTZERO 136; MESSAGE 140; REDO
	defb 045h,070h,000h,018h,00ch,088h,026h,08ch,06ch,0ffh	; 5735
; 1, EMPUJ TRONC: NOUN2 112; AT 24; LET 136,2; MES 143; MESSAGE 138; REDO
	defb 045h,070h,000h,018h,033h,088h,002h,04dh,08fh,026h,08ah,06ch,0ffh	; 573f
; 1, EMPUJ TRONC: GT 44,12; SYSMESS 84; REDO
	defb 00eh,02ch,00ch,036h,054h,06ch,0ffh	; 574c
; 1, EMPUJ TRONC: SET 130; COPYFF 44,33; EQ 44,9; COPYFF 38,2; MOVE 2; PROCESS 19; ISNDONE; WHATO; MESSAGE 123; CLEAR 130; REDO
	defb 02fh,082h,07dh,02ch,021h,00dh,02ch,009h,07dh,026h,002h,06ah,002h,04bh,013h,073h	; 5753
	defb 064h,026h,07bh,030h,082h,06ch,0ffh	; 5763
; 1, EMPUJ LLAVE: AT 16; ISAT 8,5; COPYFF 44,34; LET 44,103; SYNONYM 73,255
	defb 000h,010h,037h,008h,005h,07dh,02ch,022h,033h,02ch,067h,024h,049h,0ffh,0ffh	; 576a
; 1, AGARR CUÑA: SYNONYM 60,114
	defb 024h,03ch,072h,0ffh	; 5779
; 1, EMPUJ CUÑA: SYNONYM 60,114
	defb 024h,03ch,072h,0ffh	; 577d
; 1, QUITA CUÑA: SYNONYM 60,114
	defb 024h,03ch,072h,0ffh	; 5781
; 1, SACA CUÑA: SYNONYM 60,114
	defb 024h,03ch,072h,0ffh	; 5785
; 1, BéBET _: EQ 34,255; NOTZERO 153; SYNONYM 69,106
	defb 00dh,022h,0ffh,00ch,099h,024h,045h,06ah,0ffh	; 5789
; 1, HACER BOLIT: NOUN2 255; LET 44,72
	defb 045h,0ffh,033h,02ch,048h,0ffh	; 5792
; 1, N _: NOTZERO 153; SYNONYM 67,255
	defb 00ch,099h,024h,043h,0ffh,0ffh	; 5798
; 1, CLAVA _: NOUN2 69; COPYFF 34,44; SYNONYM 64,69
	defb 045h,045h,07dh,022h,02ch,024h,040h,045h,0ffh	; 579e
; 1, CLAVA ESPIN: NOUN2 70; SYNONYM 73,69
	defb 045h,046h,024h,049h,045h,0ffh	; 57a7
; 1, CLAVA ESPAD: CARRIED 29; SYNONYM 65,255
	defb 008h,01dh,024h,041h,0ffh,0ffh	; 57ad
; 1, VACIA BOTEL: NOUN2 255; LET 44,108
	defb 045h,0ffh,033h,02ch,06ch,0ffh	; 57b3
; 1, EX SUELO: AT 14; SYNONYM 44,104
	defb 000h,00eh,024h,02ch,068h,0ffh	; 57b9
; 1, EX PIEDR: AT 14; SYNONYM 44,104
	defb 000h,00eh,024h,02ch,068h,0ffh	; 57bf
; 1, EMPUJ LOSA: AT 24; SYNONYM 60,112
	defb 000h,018h,024h,03ch,070h,0ffh	; 57c5
; 1, AR _: NOUN2 112; AT 24; SYNONYM 60,112
	defb 045h,070h,000h,018h,024h,03ch,070h,0ffh	; 57cb
; 1, VACIA _: NOUN2 255; LET 44,108
	defb 045h,0ffh,033h,02ch,06ch,0ffh	; 57d3
; 1, _ _: COPYFF 34,2; PROCESS 27; ISNDONE; REDO
	defb 07dh,022h,002h,04bh,01bh,073h,06ch,0ffh	; 57d9
; 1, _ _: COPYFF 44,2; PROCESS 27; ISNDONE; REDO
	defb 07dh,02ch,002h,04bh,01bh,073h,06ch,0ffh	; 57e1
; 1, PON _: PREP 2; SYNONYM 73,255
	defb 044h,002h,024h,049h,0ffh,0ffh	; 57e9
; 1, _ _: WHATO
	defb 064h,0ffh	; 57ef
; 1, _ _: GT 33,14; LT 33,21; SYNONYM 89,255
	defb 00eh,021h,00eh,00fh,021h,015h,024h,059h,0ffh,0ffh	; 57f1
; 1, _ _: PROCESS 16; ISDONE; REDO
	defb 04bh,010h,072h,06ch,0ffh	; 57fb
; 1, _ _: COPYFF 38,2; MOVE 2; PROCESS 19; ISNDONE; COPYFF 2,38; MINUS 121,1; RESTART
	defb 07dh,026h,002h,06ah,002h,04bh,013h,073h,07dh,002h,026h,032h,079h,001h,075h,0ffh	; 5800
; 1, _ _: NEWTEXT; GT 33,12; SYSMESS 8; REDO
	defb 05ch,00eh,021h,00ch,036h,008h,06ch,0ffh	; 5810
; 1, _ _: SYSMESS 7; LT 33,9; SYSMESS 3
	defb 036h,007h,00fh,021h,009h,036h,003h,0ffh	; 5818
; 1, _ _: COPYFF 33,2; PLUS 2,122; SYSMESS @2; SYSMESS 48; PROCESS 4; CLEAR 130; REDO
	defb 07dh,021h,002h,031h,002h,07ah,0b6h,002h,036h,030h,04bh,004h,030h,082h,06ch,0ffh	; 5820

; ----- proceso 1: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_1:
; _ _
	defb 0ffh,0ffh,043h,055h	; 5830
; _ _
	defb 0ffh,0ffh,046h,055h	; 5834
; _ _
	defb 0ffh,0ffh,049h,055h	; 5838
; _ _
	defb 0ffh,0ffh,04fh,055h	; 583c
; _ _
	defb 0ffh,0ffh,05eh,055h	; 5840
; _ _
	defb 0ffh,0ffh,06ah,055h	; 5844
; _ P
	defb 0ffh,0fbh,073h,055h	; 5848
; _ P
	defb 0ffh,0fbh,07ah,055h	; 584c
; _ P
	defb 0ffh,0fbh,081h,055h	; 5850
; _ P
	defb 0ffh,0fbh,08eh,055h	; 5854
; V _
	defb 0fah,0ffh,094h,055h	; 5858
; V _
	defb 0fah,0ffh,0a4h,055h	; 585c
; V _
	defb 0fah,0ffh,0abh,055h	; 5860
; _ _
	defb 0ffh,0ffh,0b5h,055h	; 5864
; _ _
	defb 0ffh,0ffh,0cbh,055h	; 5868
; _ _
	defb 0ffh,0ffh,0d6h,055h	; 586c
; DESCR _
	defb 02ah,0ffh,0dah,055h	; 5870
; DECIR _
	defb 059h,0ffh,0e3h,055h	; 5874
; RS _
	defb 033h,0ffh,0ebh,055h	; 5878
; LR _
	defb 034h,0ffh,0efh,055h	; 587c
; AGARR _
	defb 04bh,0ffh,0f3h,055h	; 5880
; SACA _
	defb 04ah,0ffh,0f9h,055h	; 5884
; DEJA _
	defb 04ch,0ffh,0ffh,055h	; 5888
; WOHO _
	defb 030h,0ffh,005h,056h	; 588c
; _ RAMPA
	defb 0ffh,07eh,009h,056h	; 5890
; _ _
	defb 0ffh,0ffh,011h,056h	; 5894
; DáRSE _
	defb 042h,0ffh,01bh,056h	; 5898
; DáRSE MANO
	defb 042h,07ch,02dh,056h	; 589c
; DáRSE _
	defb 042h,0ffh,031h,056h	; 58a0
; PON _
	defb 047h,0ffh,037h,056h	; 58a4
; PON _
	defb 047h,0ffh,03dh,056h	; 58a8
; ECHA _
	defb 038h,0ffh,043h,056h	; 58ac
; _ ESFER
	defb 0ffh,036h,047h,056h	; 58b0
; _ _
	defb 0ffh,0ffh,04eh,056h	; 58b4
; _ BOLIT
	defb 0ffh,048h,057h,056h	; 58b8
; _ _
	defb 0ffh,0ffh,05eh,056h	; 58bc
; CUBRE OIDOS
	defb 039h,07ah,067h,056h	; 58c0
; CUBRE OIDOS
	defb 039h,07ah,06dh,056h	; 58c4
; CUBRE RANUR
	defb 039h,067h,076h,056h	; 58c8
; UNTA RANUR
	defb 044h,067h,07ah,056h	; 58cc
; UNTA ESFER
	defb 044h,036h,07eh,056h	; 58d0
; UNTA COPAL
	defb 044h,066h,082h,056h	; 58d4
; ECHA COPAL
	defb 038h,066h,086h,056h	; 58d8
; INTRO COPAL
	defb 049h,066h,08ah,056h	; 58dc
; INTRO COPAL
	defb 049h,066h,090h,056h	; 58e0
; CUBRE CANAL
	defb 039h,069h,096h,056h	; 58e4
; PON VASIJ
	defb 047h,03dh,09ah,056h	; 58e8
; INTRO VASIJ
	defb 049h,03dh,0a1h,056h	; 58ec
; INTRO VASIJ
	defb 049h,03dh,0a7h,056h	; 58f0
; DESCU CANAL
	defb 03ah,069h,0adh,056h	; 58f4
; QUITA VASIJ
	defb 048h,03dh,0b1h,056h	; 58f8
; SACA VASIJ
	defb 04ah,03dh,0b8h,056h	; 58fc
; SACA VASIJ
	defb 04ah,03dh,0beh,056h	; 5900
; INTRO LLAVE
	defb 049h,04dh,0c4h,056h	; 5904
; PASA ALFOM
	defb 03bh,03eh,0ceh,056h	; 5908
; PASA _
	defb 03bh,0ffh,0d4h,056h	; 590c
; SACA ALFOM
	defb 04ah,03eh,0dah,056h	; 5910
; ARROJ ALFOM
	defb 04dh,03eh,0e0h,056h	; 5914
; DESCR RANUR
	defb 02ah,067h,0e6h,056h	; 5918
; SACA _
	defb 04ah,0ffh,0ech,056h	; 591c
; ARROJ _
	defb 04dh,0ffh,0f4h,056h	; 5920
; ARROJ _
	defb 04dh,0ffh,0fch,056h	; 5924
; ARROJ _
	defb 04dh,0ffh,009h,057h	; 5928
; PON TRONC
	defb 047h,038h,00dh,057h	; 592c
; QUITA TRONC
	defb 048h,038h,013h,057h	; 5930
; PON _
	defb 047h,0ffh,019h,057h	; 5934
; EMPUJ TRONC
	defb 051h,038h,01fh,057h	; 5938
; EMPUJ TRONC
	defb 051h,038h,025h,057h	; 593c
; EMPUJ TRONC
	defb 051h,038h,035h,057h	; 5940
; EMPUJ TRONC
	defb 051h,038h,03fh,057h	; 5944
; EMPUJ TRONC
	defb 051h,038h,04ch,057h	; 5948
; EMPUJ TRONC
	defb 051h,038h,053h,057h	; 594c
; EMPUJ LLAVE
	defb 051h,04dh,06ah,057h	; 5950
; AGARR CUÑA
	defb 04bh,072h,079h,057h	; 5954
; EMPUJ CUÑA
	defb 051h,072h,07dh,057h	; 5958
; QUITA CUÑA
	defb 048h,072h,081h,057h	; 595c
; SACA CUÑA
	defb 04ah,072h,085h,057h	; 5960
; BéBET _
	defb 045h,0ffh,089h,057h	; 5964
; HACER BOLIT
	defb 057h,048h,092h,057h	; 5968
; N _
	defb 001h,0ffh,098h,057h	; 596c
; CLAVA _
	defb 040h,0ffh,09eh,057h	; 5970
; CLAVA ESPIN
	defb 040h,045h,0a7h,057h	; 5974
; CLAVA ESPAD
	defb 040h,047h,0adh,057h	; 5978
; VACIA BOTEL
	defb 036h,050h,0b3h,057h	; 597c
; EX SUELO
	defb 02ch,06ch,0b9h,057h	; 5980
; EX PIEDR
	defb 02ch,07bh,0bfh,057h	; 5984
; EMPUJ LOSA
	defb 051h,070h,0c5h,057h	; 5988
; AR _
	defb 009h,0ffh,0cbh,057h	; 598c
; VACIA _
	defb 036h,0ffh,0d3h,057h	; 5990
; _ _
	defb 0ffh,0ffh,0d9h,057h	; 5994
; _ _
	defb 0ffh,0ffh,0e1h,057h	; 5998
; PON _
	defb 047h,0ffh,0e9h,057h	; 599c
; _ _
	defb 0ffh,0ffh,0efh,057h	; 59a0
; _ _
	defb 0ffh,0ffh,0f1h,057h	; 59a4
; _ _
	defb 0ffh,0ffh,0fbh,057h	; 59a8
; _ _
	defb 0ffh,0ffh,000h,058h	; 59ac
; _ _
	defb 0ffh,0ffh,010h,058h	; 59b0
; _ _
	defb 0ffh,0ffh,018h,058h	; 59b4
; _ _
	defb 0ffh,0ffh,020h,058h	; 59b8
; fin del proceso 1
	defb 000h,000h	; 59bc
; 2, _ _: WINDOW 2; WINAT 1,1; WINSIZE 14,40; WINDOW 5; WINAT 0,0; WINSIZE 1,28; WINDOW 3; WINAT 0,0; WINSIZE 1,127; MODE 2; PROCESS 12
	defb 04eh,002h,052h,001h,001h,06bh,00eh,028h,04eh,005h,052h,000h,000h,06bh,001h,01ch	; 59be
	defb 04eh,003h,052h,000h,000h,06bh,001h,07fh,051h,002h,04bh,00ch,0ffh	; 59ce
; 2, _ _: CLEAR 254
	defb 030h,0feh,0ffh	; 59db
; 2, _ _: NOTEQ 254,29; NOTEQ 254,62; NOTEQ 254,165; CLEAR @254
	defb 04fh,0feh,01dh,04fh,0feh,03eh,04fh,0feh,0a5h,0b0h,0feh,0ffh	; 59de
; 2, _ _: PLUS 254,1; LT 254,254; SKIP 254
	defb 031h,0feh,001h,00fh,0feh,0feh,074h,0feh,0ffh	; 59ea
; 2, _ _: LET 17,0; LET 18,1
	defb 033h,011h,000h,033h,012h,001h,0ffh	; 59f3
; 2, _ _: RESET; LET 42,2; CLEAR 48; LET 53,64; LET 52,50; LET 37,6; LET 10,42
	defb 07fh,033h,02ah,002h,030h,030h,033h,035h,040h,033h,034h,032h,033h,025h,006h,033h	; 59fa
	defb 00ah,02ah,0ffh	; 5a0a
; 2, _ _: LET 145,70
	defb 033h,091h,046h,0ffh	; 5a0d

; ----- proceso 2: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_2:
; _ _
	defb 0ffh,0ffh,0beh,059h	; 5a11
; _ _
	defb 0ffh,0ffh,0dbh,059h	; 5a15
; _ _
	defb 0ffh,0ffh,0deh,059h	; 5a19
; _ _
	defb 0ffh,0ffh,0eah,059h	; 5a1d
; _ _
	defb 0ffh,0ffh,0f3h,059h	; 5a21
; _ _
	defb 0ffh,0ffh,0fah,059h	; 5a25
; _ _
	defb 0ffh,0ffh,00dh,05ah	; 5a29
; fin del proceso 2
	defb 000h,000h	; 5a2d
; 3, _ _: WINDOW 3; PRINTAT 0,28; HASNAT 247; TAB 44
	defb 04eh,003h,063h,000h,01ch,03bh,0f7h,076h,02ch,0ffh	; 5a2f
; 3, _ _: SYSMESS 17; DPRINT 31; WINDOW 1; NOTDONE
	defb 036h,011h,01bh,01fh,04eh,001h,067h,0ffh	; 5a39

; ----- proceso 3: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_3:
; _ _
	defb 0ffh,0ffh,02fh,05ah	; 5a41
; _ _
	defb 0ffh,0ffh,039h,05ah	; 5a45
; fin del proceso 3
	defb 000h,000h	; 5a49
; 4, _ _: NOTZERO 28; MESSAGE 0; DONE
	defb 00ch,01ch,026h,000h,016h,0ffh	; 5a4b
; 4, _ _: CLEAR 3; LET 2,117; LET 33,1; PROCESS 5; GT 3,1; SYSMESS 121
	defb 030h,003h,033h,002h,075h,033h,021h,001h,04bh,005h,00eh,003h,001h,036h,079h,0ffh	; 5a51
; 4, _ _: EQ 3,1; SYSMESS 122
	defb 00dh,003h,001h,036h,07ah,0ffh	; 5a61
; 4, _ _: SYSMESS @2; SYSMESS 119
	defb 0b6h,002h,036h,077h,0ffh	; 5a67

; ----- proceso 4: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_4:
; _ _
	defb 0ffh,0ffh,04bh,05ah	; 5a6c
; _ _
	defb 0ffh,0ffh,051h,05ah	; 5a70
; _ _
	defb 0ffh,0ffh,061h,05ah	; 5a74
; _ _
	defb 0ffh,0ffh,067h,05ah	; 5a78
; fin del proceso 4
	defb 000h,000h	; 5a7c
; 5, _ _: COPYFF 38,4; MOVE 4; PROCESS 19; ISNDONE; PROCESS 6
	defb 07dh,026h,004h,06ah,004h,04bh,013h,073h,04bh,006h,0ffh	; 5a7e
; 5, _ _: PLUS 33,1; LT 33,12; REDO
	defb 031h,021h,001h,00fh,021h,00ch,06ch,0ffh	; 5a89

; ----- proceso 5: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_5:
; _ _
	defb 0ffh,0ffh,07eh,05ah	; 5a91
; _ _
	defb 0ffh,0ffh,089h,05ah	; 5a95
; fin del proceso 5
	defb 000h,000h	; 5a99
; 6, _ _: EQ 3,1; SYSMESS 118
	defb 00dh,003h,001h,036h,076h,0ffh	; 5a9b
; 6, _ _: GT 3,1; SYSMESS 120
	defb 00eh,003h,001h,036h,078h,0ffh	; 5aa1
; 6, _ _: NOTZERO 3; SYSMESS @2
	defb 00ch,003h,0b6h,002h,0ffh	; 5aa7
; 6, _ _: COPYFF 33,2; PLUS 2,122; PLUS 3,1
	defb 07dh,021h,002h,031h,002h,07ah,031h,003h,001h,0ffh	; 5aac

; ----- proceso 6: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_6:
; _ _
	defb 0ffh,0ffh,09bh,05ah	; 5ab6
; _ _
	defb 0ffh,0ffh,0a1h,05ah	; 5aba
; _ _
	defb 0ffh,0ffh,0a7h,05ah	; 5abe
; _ _
	defb 0ffh,0ffh,0ach,05ah	; 5ac2
; fin del proceso 6
	defb 000h,000h	; 5ac6
; 7, _ _: EQ 51,255; NOTDONE
	defb 00dh,033h,0ffh,067h,0ffh	; 5ac8
; 7, _ _: ABSENT @51; PRESENT @54; SKIP 1
	defb 085h,033h,084h,036h,074h,001h,0ffh	; 5acd
; 7, _ _: ABSENT @51; SYSMESS 26; DONE
	defb 085h,033h,036h,01ah,016h,0ffh	; 5ad4
; 7, _ _: COPYFF 51,2
	defb 07dh,033h,002h,0ffh	; 5ada
; 7, EX ALFOM: NOTZERO 134; MESSAGE 136; DONE
	defb 00ch,086h,026h,088h,016h,0ffh	; 5ade
; 7, _ _: PLUS 2,1; MES @2; HASNAT 7; SYSMESS 48
	defb 031h,002h,001h,0cdh,002h,03bh,007h,036h,030h,0ffh	; 5ae4
; 7, EX ESFER: PRESENT 11; ZERO 125; MES 97
	defb 004h,00bh,00bh,07dh,04dh,061h,0ffh	; 5aee
; 7, EX ESFER: NOTZERO 131; MES 126
	defb 00ch,083h,04dh,07eh,0ffh	; 5af5
; 7, EX ALFOM: NOTZERO 131; MES 126
	defb 00ch,083h,04dh,07eh,0ffh	; 5afa
; 7, EX URNA: GT 122,1; MES 39; SKIP 6
	defb 00eh,07ah,001h,04dh,027h,074h,006h,0ffh	; 5aff
; 7, EX URNA: LT 122,2; MES 40
	defb 00fh,07ah,002h,04dh,028h,0ffh	; 5b07
; 7, EX SOPOR: WEIGH 0,2; NOTEQ 2,60; MES 95; LISTAT 0; SKIP 4
	defb 059h,000h,002h,04fh,002h,03ch,04dh,05fh,04ah,000h,074h,004h,0ffh	; 5b0d
; 7, EX CACHI: EQ 136,255; MES 146
	defb 00dh,088h,0ffh,04dh,092h,0ffh	; 5b1a
; 7, EX ESPEJ: NEWLINE; END
	defb 034h,015h,0ffh	; 5b20
; 7, EX DáTIL: NOTZERO 157; MES 188
	defb 00ch,09dh,04dh,0bch,0ffh	; 5b23
; 7, _ _: HASAT 31; PROCESS 9
	defb 03ah,01fh,04bh,009h,0ffh	; 5b28
; 7, _ _: NEWLINE
	defb 034h,0ffh	; 5b2d

; ----- proceso 7: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_7:
; _ _
	defb 0ffh,0ffh,0c8h,05ah	; 5b2f
; _ _
	defb 0ffh,0ffh,0cdh,05ah	; 5b33
; _ _
	defb 0ffh,0ffh,0d4h,05ah	; 5b37
; _ _
	defb 0ffh,0ffh,0dah,05ah	; 5b3b
; EX ALFOM
	defb 02ch,03eh,0deh,05ah	; 5b3f
; _ _
	defb 0ffh,0ffh,0e4h,05ah	; 5b43
; EX ESFER
	defb 02ch,036h,0eeh,05ah	; 5b47
; EX ESFER
	defb 02ch,036h,0f5h,05ah	; 5b4b
; EX ALFOM
	defb 02ch,03eh,0fah,05ah	; 5b4f
; EX URNA
	defb 02ch,04ch,0ffh,05ah	; 5b53
; EX URNA
	defb 02ch,04ch,007h,05bh	; 5b57
; EX SOPOR
	defb 02ch,032h,00dh,05bh	; 5b5b
; EX CACHI
	defb 02ch,03bh,01ah,05bh	; 5b5f
; EX ESPEJ
	defb 02ch,043h,020h,05bh	; 5b63
; EX DáTIL
	defb 02ch,046h,023h,05bh	; 5b67
; _ _
	defb 0ffh,0ffh,028h,05bh	; 5b6b
; _ _
	defb 0ffh,0ffh,02dh,05bh	; 5b6f
; fin del proceso 7
	defb 000h,000h	; 5b73
; 8, _ _: HASAT 3; SYSMESS 103; DONE
	defb 03ah,003h,036h,067h,016h,0ffh	; 5b75
; 8, _ _: SYSMESS 102
	defb 036h,066h,0ffh	; 5b7b

; ----- proceso 8: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_8:
; _ _
	defb 0ffh,0ffh,075h,05bh	; 5b7e
; _ _
	defb 0ffh,0ffh,07bh,05bh	; 5b82
; fin del proceso 8
	defb 000h,000h	; 5b86
; 9, _ _: LET 2,60; NOTEQ 51,0; NOTEQ 51,1; NOTEQ 51,3; LET 2,1
	defb 033h,002h,03ch,04fh,033h,000h,04fh,033h,001h,04fh,033h,003h,033h,002h,001h,0ffh	; 5b88
; 9, _ _: SAME 55,2; SYSMESS 75; PROCESS 8; SYSMESS 65; DONE
	defb 04ch,037h,002h,036h,04bh,04bh,008h,036h,041h,016h,0ffh	; 5b98
; 9, _ _: SYSMESS 79; LISTAT @51
	defb 036h,04fh,0cah,033h,0ffh	; 5ba3

; ----- proceso 9: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_9:
; _ _
	defb 0ffh,0ffh,088h,05bh	; 5ba8
; _ _
	defb 0ffh,0ffh,098h,05bh	; 5bac
; _ _
	defb 0ffh,0ffh,0a3h,05bh	; 5bb0
; fin del proceso 9
	defb 000h,000h	; 5bb4
; 10, _ _: ZERO 8; PROCESS 11; WINDOW 1; CLS; WINAT 15,0; WINSIZE 10,127
	defb 00bh,008h,04bh,00bh,04eh,001h,01dh,052h,00fh,000h,06bh,00ah,07fh,0ffh	; 5bb6

; ----- proceso 10: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_10:
; _ _
	defb 0ffh,0ffh,0b6h,05bh	; 5bc4
; fin del proceso 10
	defb 000h,000h	; 5bc8
; 11, _ _: NOTZERO 9; ANYKEY; CLEAR 9
	defb 00ch,009h,018h,030h,009h,0ffh	; 5bca

; ----- proceso 11: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_11:
; _ _
	defb 0ffh,0ffh,0cah,05bh	; 5bd0
; fin del proceso 11
	defb 000h,000h	; 5bd4
; 12, _ _: WINDOW 7; CLS; WINDOW 1; WINAT 2,0; WINSIZE 23,127; CLEAR 8; PAPER 0; INK 1
	defb 04eh,007h,01dh,04eh,001h,052h,002h,000h,06bh,017h,07fh,030h,008h,041h,000h,042h	; 5bd6
	defb 001h,0ffh	; 5be6

; ----- proceso 12: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_12:
; _ _
	defb 0ffh,0ffh,0d6h,05bh	; 5be8
; fin del proceso 12
	defb 000h,000h	; 5bec
; 13, _ _: CLEAR 2; COPYFF 51,3
	defb 030h,002h,07dh,033h,003h,0ffh	; 5bee
; 13, _ _: PRESENT @2; SETCO @2; HASAT 31; SETCO @3; SAME 54,2; DONE
	defb 084h,002h,0b8h,002h,03ah,01fh,0b8h,003h,04ch,036h,002h,016h,0ffh	; 5bf4
; 13, _ _: NOTEQ 2,36; PLUS 2,1; SKIP 254
	defb 04fh,002h,024h,031h,002h,001h,074h,0feh,0ffh	; 5c01
; 13, _ _: SETCO @3; NOTDONE
	defb 0b8h,003h,067h,0ffh	; 5c0a

; ----- proceso 13: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_13:
; _ _
	defb 0ffh,0ffh,0eeh,05bh	; 5c0e
; _ _
	defb 0ffh,0ffh,0f4h,05bh	; 5c12
; _ _
	defb 0ffh,0ffh,001h,05ch	; 5c16
; _ _
	defb 0ffh,0ffh,00ah,05ch	; 5c1a
; fin del proceso 13
	defb 000h,000h	; 5c1e
; 14, _ _: PROCESS 15; COPYFF 51,25; COPYFF 54,27; COPYFF 55,24; COPYFF 56,26; COPYFF 58,39; COPYFF 59,40; WHATO; NOTDONE
	defb 04bh,00fh,07dh,033h,019h,07dh,036h,01bh,07dh,037h,018h,07dh,038h,01ah,07dh,03ah	; 5c20
	defb 027h,07dh,03bh,028h,064h,067h,0ffh	; 5c30

; ----- proceso 14: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_14:
; _ _
	defb 0ffh,0ffh,020h,05ch	; 5c37
; fin del proceso 14
	defb 000h,000h	; 5c3b
; 15, _ _: COPYFF 34,2; COPYFF 35,3; COPYFF 44,34; COPYFF 45,35; WHATO; COPYFF 2,34; COPYFF 3,35
	defb 07dh,022h,002h,07dh,023h,003h,07dh,02ch,022h,07dh,02dh,023h,064h,07dh,002h,022h	; 5c3d
	defb 07dh,003h,023h,0ffh	; 5c4d

; ----- proceso 15: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_15:
; _ _
	defb 0ffh,0ffh,03dh,05ch	; 5c51
; fin del proceso 15
	defb 000h,000h	; 5c55
; 16, _ _: AT 32; EQ 139,32; NOTEQ 33,4; MESSAGE 155; GOTO 1; RESTART
	defb 000h,020h,00dh,08bh,020h,04fh,021h,004h,026h,09bh,025h,001h,075h,0ffh	; 5c57
; 16, _ _: AT 31; EQ 139,32; NOTEQ 33,1; MESSAGE 155; GOTO 1; RESTART
	defb 000h,01fh,00dh,08bh,020h,04fh,021h,001h,026h,09bh,025h,001h,075h,0ffh	; 5c65
; 16, DEFEN _: AT @145; NOTZERO 161; CARRIED 29; MESSAGE 225; SET 145; DONE
	defb 080h,091h,00ch,0a1h,008h,01dh,026h,0e1h,02fh,091h,016h,0ffh	; 5c73
; 16, _ _: AT @145; NOTZERO 161; MES 226; MESSAGE 227; GOTO 1; RESTART
	defb 080h,091h,00ch,0a1h,04dh,0e2h,026h,0e3h,025h,001h,075h,0ffh	; 5c7f
; 16, DIBUJ _: CLEAR 253; RESTART
	defb 030h,0fdh,075h,0ffh	; 5c8b
; 16, T _: SET 253; PROCESS 12; RESTART
	defb 02fh,0fdh,04bh,00ch,075h,0ffh	; 5c8f
; 16, GRABA RAM: RAMSAVE; SYSMESS 15; DONE
	defb 03eh,036h,00fh,016h,0ffh	; 5c95
; 16, GRABA _: SAVE 0; DONE
	defb 019h,000h,016h,0ffh	; 5c9a
; 16, CARGA RAM: RAMLOAD 255; PROCESS 12; RESTART
	defb 03fh,0ffh,04bh,00ch,075h,0ffh	; 5c9e
; 16, CARGA RAM: NOTDONE
	defb 067h,0ffh	; 5ca4
; 16, CARGA _: LOAD 0; PROCESS 12; RESTART
	defb 01ah,000h,04bh,00ch,075h,0ffh	; 5ca6
; 16, ACABA _: SYSMESS 18; QUIT; END
	defb 036h,012h,014h,015h,0ffh	; 5cac
; 16, ACABA _: DONE
	defb 016h,0ffh	; 5cb1
; 16, SALID Sí: SYSMESS 80; SYSMESS 81; SET 120; DONE
	defb 036h,050h,036h,051h,02fh,078h,016h,0ffh	; 5cb3
; 16, SALID NO: SYSMESS 80; SYSMESS 82; SET 120; DONE
	defb 036h,050h,036h,052h,02fh,078h,016h,0ffh	; 5cbb
; 16, SALID _: PROCESS 4; DONE
	defb 04bh,004h,016h,0ffh	; 5cc3
; 16, I _: ZERO 1; NOTWORN 10; NOTWORN 31; NOTWORN 35; SYSMESS 10; DONE
	defb 00bh,001h,007h,00ah,007h,01fh,007h,023h,036h,00ah,016h,0ffh	; 5cc7
; 16, I _: NOTZERO 1; SYSMESS 9; LISTAT 254
	defb 00ch,001h,036h,009h,04ah,0feh,0ffh	; 5cd3
; 16, I _: NOTWORN 10; NOTWORN 31; NOTWORN 35; NEWLINE; DONE
	defb 007h,00ah,007h,01fh,007h,023h,034h,016h,0ffh	; 5cda
; 16, I _: SYSMESS 11; LISTAT 253; NEWLINE; DONE
	defb 036h,00bh,04ah,0fdh,034h,016h,0ffh	; 5ce3
; 16, DORMI _: SYSMESS 35; DONE
	defb 036h,023h,016h,0ffh	; 5cea
; 16, SALTA _: EQ 34,255; OK
	defb 00dh,022h,0ffh,017h,0ffh	; 5cee
; 16, N _: AT 14; NOTZERO 127; MESSAGE 106; NOTDONE
	defb 000h,00eh,00ch,07fh,026h,06ah,067h,0ffh	; 5cf3
; 16, N _: AT 14; MESSAGE 104; DONE
	defb 000h,00eh,026h,068h,016h,0ffh	; 5cfb
; 16, S _: AT 13; NOTZERO 127; MESSAGE 106; NOTDONE
	defb 000h,00dh,00ch,07fh,026h,06ah,067h,0ffh	; 5d01
; 16, S _: AT 13; MESSAGE 104; DONE
	defb 000h,00dh,026h,068h,016h,0ffh	; 5d09
; 16, O _: AT 19; ZERO 128; MESSAGE 110; GOTO 1; RESTART
	defb 000h,013h,00bh,080h,026h,06eh,025h,001h,075h,0ffh	; 5d0f
; 16, E _: AT 20; LET 132,20; NOTDONE
	defb 000h,014h,033h,084h,014h,067h,0ffh	; 5d19
; 16, AR _: AT 27; LET 132,27; NOTDONE
	defb 000h,01bh,033h,084h,01bh,067h,0ffh	; 5d20
; 16, _ _: AT 24; LT 33,13; EQ 136,1; CLEAR 136; MESSAGE 141; NEWLINE; NOTDONE
	defb 000h,018h,00fh,021h,00dh,00dh,088h,001h,030h,088h,026h,08dh,034h,067h,0ffh	; 5d27
; 16, O _: AT 30; GT 139,32; MESSAGE 182; NOTDONE
	defb 000h,01eh,00eh,08bh,020h,026h,0b6h,067h,0ffh	; 5d36
; 16, N _: AT 45; EQ 139,44; CLEAR 149; CLEAR 152; CLEAR 140; MESSAGE 183; NOTDONE
	defb 000h,02dh,00dh,08bh,02ch,030h,095h,030h,098h,030h,08ch,026h,0b7h,067h,0ffh	; 5d3f
; 16, _ _: AT @142; GT 33,2; LT 33,5; PROCESS 21; NOTDONE
	defb 080h,08eh,00eh,021h,002h,00fh,021h,005h,04bh,015h,067h,0ffh	; 5d4e
; 16, NO _: AT 66; MESSAGE 219; DONE
	defb 000h,042h,026h,0dbh,016h,0ffh	; 5d5a
; 16, N _: AT @144; MESSAGE 216; LET 144,5; NOTDONE
	defb 080h,090h,026h,0d8h,033h,090h,005h,067h,0ffh	; 5d60
; 16, S _: ATGT 38; ATLT 45; NOTAT 41; NOTAT 45; MESSAGE 221; GOTO 1; RESTART
	defb 002h,026h,003h,02dh,001h,029h,001h,02dh,026h,0ddh,025h,001h,075h,0ffh	; 5d69
; 16, E _: AT 65; MESSAGE 220; DONE
	defb 000h,041h,026h,0dch,016h,0ffh	; 5d77
; 16, O _: AT 65; MESSAGE 220; DONE
	defb 000h,041h,026h,0dch,016h,0ffh	; 5d7d
; 16, N _: AT @145; SET 161; MES 223; NOTCARR 25; MESSAGE 227; GOTO 1; RESTART
	defb 080h,091h,02fh,0a1h,04dh,0dfh,009h,019h,026h,0e3h,025h,001h,075h,0ffh	; 5d83
; 16, N _: AT @145; MESSAGE 224; DONE
	defb 080h,091h,026h,0e0h,016h,0ffh	; 5d91
; 16, N _: AT 71; NOTEQ 164,255; MESSAGE 240; DONE
	defb 000h,047h,04fh,0a4h,0ffh,026h,0f0h,016h,0ffh	; 5d97
; 16, CóMET TODO: DOALL 254
	defb 055h,0feh,0ffh	; 5da0
; 16, CóMET _: NOTCARR @51; PRESENT @51; SYSMESS 49; DONE
	defb 089h,033h,084h,033h,036h,031h,016h,0ffh	; 5da3
; 16, CóMET _: NOTCARR @51; SYSMESS 26; DONE
	defb 089h,033h,036h,01ah,016h,0ffh	; 5dab
; 16, CóMET HONGO: DESTROY 13; MESSAGE 105; LET 127,8; DONE
	defb 02bh,00dh,026h,069h,033h,07fh,008h,016h,0ffh	; 5db1
; 16, CóMET DáTIL: NOTZERO 157; MESSAGE 187; GOTO 1; RESTART
	defb 00ch,09dh,026h,0bbh,025h,001h,075h,0ffh	; 5dba
; 16, CóMET _: HASAT 0; DESTROY @51; SYSMESS 115
	defb 03ah,000h,0abh,033h,036h,073h,0ffh	; 5dc2
; 16, BéBET AGUA: NOTZERO 153; MESSAGE 184; DONE
	defb 00ch,099h,026h,0b8h,016h,0ffh	; 5dc9
; 16, BéBET FILTR: CARRIED 32; MES 206; SPACE; MESSAGE 208; DESTROY 32; SET 158; DONE
	defb 008h,020h,04dh,0ceh,039h,026h,0d0h,02bh,020h,02fh,09eh,016h,0ffh	; 5dcf
; 16, BéBET BOTEL: CARRIED 33; MESSAGE 228; GOTO 1; RESTART
	defb 008h,021h,026h,0e4h,025h,001h,075h,0ffh	; 5ddc
; 16, BéBET JARRA: CARRIED 34; MESSAGE 137; DONE
	defb 008h,022h,026h,089h,016h,0ffh	; 5de4
; 16, DEJA TODO: DOALL 254
	defb 055h,0feh,0ffh	; 5dea
; 16, DEJA _: AUTOD; SET 137; DONE
	defb 020h,02fh,089h,016h,0ffh	; 5ded
; 16, QUITA TODO: DOALL 253
	defb 055h,0fdh,0ffh	; 5df2
; 16, QUITA ANILL: GT 122,1; MESSAGE 86; DONE
	defb 00eh,07ah,001h,026h,056h,016h,0ffh	; 5df5
; 16, QUITA _: AUTOR; DONE
	defb 022h,016h,0ffh	; 5dfc
; 16, PON TODO: DOALL 254
	defb 055h,0feh,0ffh	; 5dff
; 16, PON BOLIT: NOUN2 122; PROCESS 23; ISDONE; PLACE 31,253; MESSAGE 205; DONE
	defb 045h,07ah,04bh,017h,072h,02eh,01fh,0fdh,026h,0cdh,016h,0ffh	; 5e02
; 16, PON BOLIT: NOUN2 122; NOTDONE
	defb 045h,07ah,067h,0ffh	; 5e0e
; 16, PON _: AUTOW; DONE
	defb 021h,016h,0ffh	; 5e12
; 16, VACIA _: NOTCARR @51; SYSMESS 49; DONE
	defb 089h,033h,036h,031h,016h,0ffh	; 5e15
; 16, VACIA _: SAME 34,44; SYSMESS 50; DONE
	defb 04ch,022h,02ch,036h,032h,016h,0ffh	; 5e1b
; 16, VACIA CAZO: MESSAGE 102; DONE
	defb 026h,066h,016h,0ffh	; 5e22
; 16, VACIA JARRA: MESSAGE 102; DONE
	defb 026h,066h,016h,0ffh	; 5e26
; 16, VACIA FILTR: NOUN2 108; MES 207; SPACE; MESSAGE 208; DESTROY 32; DONE
	defb 045h,06ch,04dh,0cfh,039h,026h,0d0h,02bh,020h,016h,0ffh	; 5e2a
; 16, VACIA FILTR: MESSAGE 102; DONE
	defb 026h,066h,016h,0ffh	; 5e35
; 16, VACIA BOTEL: NOUN2 108; AT 72; MES 229; MESSAGE 231; SET 162; SKIP 3
	defb 045h,06ch,000h,048h,04dh,0e5h,026h,0e7h,02fh,0a2h,074h,003h,0ffh	; 5e39
; 16, VACIA BOTEL: NOUN2 108; MES 207; SPACE; SKIP 2
	defb 045h,06ch,04dh,0cfh,039h,074h,002h,0ffh	; 5e46
; 16, VACIA BOTEL: PROCESS 14; ABSENT @25; SYSMESS 26; DONE
	defb 04bh,00eh,085h,019h,036h,01ah,016h,0ffh	; 5e4e
; 16, VACIA BOTEL: MES 229; PROCESS 15; MESSAGE 230; CREATE @51
	defb 04dh,0e5h,04bh,00fh,026h,0e6h,0ach,033h,0ffh	; 5e56
; 16, VACIA BOTEL: MESSAGE 208; DESTROY 33; DONE
	defb 026h,0d0h,02bh,021h,016h,0ffh	; 5e5f
; 16, ROMPE _: PRESENT @51; SYSMESS 50; DONE
	defb 084h,033h,036h,032h,016h,0ffh	; 5e65
; 16, GIRA ANILL: WORN 10; ZERO 122; LET 122,30; MESSAGE 83; RESTART
	defb 006h,00ah,00bh,07ah,033h,07ah,01eh,026h,053h,075h,0ffh	; 5e6b
; 16, GIRA ANILL: WORN 10; MESSAGE 87; DONE
	defb 006h,00ah,026h,057h,016h,0ffh	; 5e76
; 16, GIRA _: CARRIED @51; OK
	defb 088h,033h,017h,0ffh	; 5e7c
; 16, _ _: NOTZERO 28; GT 33,12; MESSAGE 0; DONE
	defb 00ch,01ch,00eh,021h,00ch,026h,000h,016h,0ffh	; 5e80
; 16, CUBRE ESFER: ABSENT 12; ABSENT 11; SYSMESS 26; DONE
	defb 005h,00ch,005h,00bh,036h,01ah,016h,0ffh	; 5e89
; 16, CUBRE ESFER: NOUN2 255; SYSMESS 83; DONE
	defb 045h,0ffh,036h,053h,016h,0ffh	; 5e91
; 16, CUBRE ESFER: NOUN2 102; NOTZERO 125; SYSMESS 76; DONE
	defb 045h,066h,00ch,07dh,036h,04ch,016h,0ffh	; 5e97
; 16, CUBRE ESFER: NOUN2 102; ABSENT 9; SETCO 9; PROCESS 13; ISNDONE; SYSMESS 26; DONE
	defb 045h,066h,005h,009h,038h,009h,04bh,00dh,073h,036h,01ah,016h,0ffh	; 5e9f
; 16, CUBRE ESFER: NOUN2 102; EQ 126,5; MESSAGE 103; DONE
	defb 045h,066h,00dh,07eh,005h,026h,067h,016h,0ffh	; 5eac
; 16, CUBRE ESFER: NOUN2 102; SET 125; MESSAGE 100; DONE
	defb 045h,066h,02fh,07dh,026h,064h,016h,0ffh	; 5eb5
; 16, CUBRE ESFER: NOUN2 62; NOTZERO 131; SYSMESS 76; DONE
	defb 045h,03eh,00ch,083h,036h,04ch,016h,0ffh	; 5ebd
; 16, CUBRE ESFER: NOUN2 62; NOTCARR 20; SETCO 20; SYSMESS 49; DONE
	defb 045h,03eh,009h,014h,038h,014h,036h,031h,016h,0ffh	; 5ec5
; 16, CUBRE ESFER: NOUN2 62; SET 131; COPYFF 54,2; MES 125; SETCO 20; SYSMESS 101; PUTO @2; DONE
	defb 045h,03eh,02fh,083h,07dh,036h,002h,04dh,07dh,038h,014h,036h,065h,0e6h,002h,016h	; 5ecf
	defb 0ffh	; 5edf
; 16, DESCU ESFER: ABSENT 12; ABSENT 11; SYSMESS 26; DONE
	defb 005h,00ch,005h,00bh,036h,01ah,016h,0ffh	; 5ee0
; 16, DESCU ESFER: NOUN2 62; ZERO 131; SYSMESS 76; DONE
	defb 045h,03eh,00bh,083h,036h,04ch,016h,0ffh	; 5ee8
; 16, DESCU ESFER: CLEAR 131; SYSMESS 15; RESTART
	defb 030h,083h,036h,00fh,075h,0ffh	; 5ef0
; 16, CUBRE AGUJE: NOTAT 13; SYSMESS 26; DONE
	defb 001h,00dh,036h,01ah,016h,0ffh	; 5ef6
; 16, CUBRE AGUJE: NOTZERO 128; SYSMESS 76; DONE
	defb 00ch,080h,036h,04ch,016h,0ffh	; 5efc
; 16, CUBRE AGUJE: NOUN2 255; SYSMESS 83; DONE
	defb 045h,0ffh,036h,053h,016h,0ffh	; 5f02
; 16, CUBRE AGUJE: NOUN2 61; CARRIED 19; SET 128; DESTROY 19; MESSAGE 111; DONE
	defb 045h,03dh,008h,013h,02fh,080h,02bh,013h,026h,06fh,016h,0ffh	; 5f08
; 16, DESCU AGUJE: NOTAT 13; SYSMESS 26; DONE
	defb 001h,00dh,036h,01ah,016h,0ffh	; 5f14
; 16, DESCU AGUJE: ZERO 128; SYSMESS 76; DONE
	defb 00bh,080h,036h,04ch,016h,0ffh	; 5f1a
; 16, DESCU AGUJE: CREATE 19; CLEAR 128; MESSAGE 112; AUTOG; DONE
	defb 02ch,013h,030h,080h,026h,070h,01fh,016h,0ffh	; 5f20
; 16, GOLPE CUÑA: NOTAT 32; SYSMESS 26; DONE
	defb 001h,020h,036h,01ah,016h,0ffh	; 5f29
; 16, GOLPE CUÑA: NOTZERO 139; MESSAGE 137; DONE
	defb 00ch,08bh,026h,089h,016h,0ffh	; 5f2f
; 16, GOLPE CUÑA: NOTEQ 44,60; MESSAGE 151; DONE
	defb 04fh,02ch,03ch,026h,097h,016h,0ffh	; 5f35
; 16, GOLPE CUÑA: NOTCARR 18; SYSMESS 28; DONE
	defb 009h,012h,036h,01ch,016h,0ffh	; 5f3c
; 16, GOLPE CUÑA: LET 139,32; MES 152; MESSAGE 153; DONE
	defb 033h,08bh,020h,04dh,098h,026h,099h,016h,0ffh	; 5f42
; 16, INTRO _: NOUN2 51; CARRIED @51; PRESENT 9; MESSAGE 102; DONE
	defb 045h,033h,088h,033h,004h,009h,026h,066h,016h,0ffh	; 5f4b
; 16, INTRO _: NOUN2 73; CARRIED @51; PRESENT 34; MESSAGE 102; DONE
	defb 045h,049h,088h,033h,004h,022h,026h,066h,016h,0ffh	; 5f55
; 16, INTRO ESPIN: NOUN2 70; CARRIED 27; CARRIED 28; NOTZERO 157; SYSMESS 97; DONE
	defb 045h,046h,008h,01bh,008h,01ch,00ch,09dh,036h,061h,016h,0ffh	; 5f5f
; 16, INTRO ESPIN: NOUN2 70; CARRIED 27; CARRIED 28; MESSAGE 186; DESTROY 27; SET 157; DONE
	defb 045h,046h,008h,01bh,008h,01ch,026h,0bah,02bh,01bh,02fh,09dh,016h,0ffh	; 5f6b
; 16, INTRO _: NOTAT 16; SKIP 11
	defb 001h,010h,074h,00bh,0ffh	; 5f79
; 16, INTRO _: NOUN2 103; NOTCARR @51; SYSMESS 28; DONE
	defb 045h,067h,089h,033h,036h,01ch,016h,0ffh	; 5f7e
; 16, INTRO BASTó: NOUN2 103; ISNOTAT 8,5; SYSMESS 106; DONE
	defb 045h,067h,058h,008h,005h,036h,06ah,016h,0ffh	; 5f86
; 16, INTRO BASTó: NOUN2 103; MESSAGE 132; PLACE 8,25; NOTZERO 134; SET 135
	defb 045h,067h,026h,084h,02eh,008h,019h,00ch,086h,02fh,087h,0ffh	; 5f8f
; 16, INTRO BASTó: NOUN2 103; DONE
	defb 045h,067h,016h,0ffh	; 5f9b
; 16, INTRO _: NOUN2 103; NOTDONE
	defb 045h,067h,067h,0ffh	; 5f9f
; 16, INTRO _: NOUN2 111; ABSENT @51; SKIP 5
	defb 045h,06fh,085h,033h,074h,005h,0ffh	; 5fa3
; 16, INTRO ALFOM: NOUN2 111; NOTZERO 133; MESSAGE 137; DONE
	defb 045h,06fh,00ch,085h,026h,089h,016h,0ffh	; 5faa
; 16, INTRO ALFOM: NOUN2 111; NOTZERO 134; SYSMESS 76; DONE
	defb 045h,06fh,00ch,086h,036h,04ch,016h,0ffh	; 5fb2
; 16, INTRO ALFOM: NOUN2 111; CREATE 20; SET 134; MES 133; ISAT 8,25; MES 134; DESTROY 8
	defb 045h,06fh,02ch,014h,02fh,086h,04dh,085h,037h,008h,019h,04dh,086h,02bh,008h,0ffh	; 5fba
; 16, INTRO ALFOM: NOUN2 111; NEWLINE; DONE
	defb 045h,06fh,034h,016h,0ffh	; 5fca
; 16, INTRO _: NOUN2 111; NOTDONE
	defb 045h,06fh,067h,0ffh	; 5fcf
; 16, INTRO _: NOUN2 113; NOTCARR @51; SYSMESS 28; DONE
	defb 045h,071h,089h,033h,036h,01ch,016h,0ffh	; 5fd3
; 16, INTRO CACHI: NOUN2 113; AT 24; GT 136,1; MESSAGE 140; DONE
	defb 045h,071h,000h,018h,00eh,088h,001h,026h,08ch,016h,0ffh	; 5fdb
; 16, INTRO CACHI: NOUN2 113; AT 24; MES 144; CREATE 17; ZERO 136; MES 138
	defb 045h,071h,000h,018h,04dh,090h,02ch,011h,00bh,088h,04dh,08ah,0ffh	; 5fe6
; 16, INTRO CACHI: NOUN2 113; AT 24; SET 136; NEWLINE; DONE
	defb 045h,071h,000h,018h,02fh,088h,034h,016h,0ffh	; 5ff3
; 16, INTRO _: NOUN2 113; AT 24; MESSAGE 145; DONE
	defb 045h,071h,000h,018h,026h,091h,016h,0ffh	; 5ffc
; 16, INTRO _: PROCESS 14; ABSENT @25; SYSMESS 26; NEWTEXT; DONE
	defb 04bh,00eh,085h,019h,036h,01ah,05ch,016h,0ffh	; 6004
; 16, INTRO _: SAME 51,25; NOTDONE
	defb 04ch,033h,019h,067h,0ffh	; 600d
; 16, INTRO _: ZERO 26; NEWTEXT; NOTDONE
	defb 00bh,01ah,05ch,067h,0ffh	; 6012
; 16, INTRO TODO: DOALL 254
	defb 055h,0feh,0ffh	; 6017
; 16, INTRO _: NOTCARR @51; SYSMESS 28; DONE
	defb 089h,033h,036h,01ch,016h,0ffh	; 601a
; 16, INTRO _: NOUN2 50; PROCESS 14; NOTEQ 24,60; SYSMESS 110; SETCO @25; SYSMESS 101; DONE
	defb 045h,032h,04bh,00eh,04fh,018h,03ch,036h,06eh,0b8h,019h,036h,065h,016h,0ffh	; 6020
; 16, INTRO _: NOUN2 50; HASAT 6; MESSAGE 94; DONE
	defb 045h,032h,03ah,006h,026h,05eh,016h,0ffh	; 602f
; 16, INTRO _: NOUN2 76; GT 122,1; DESTROY @51; MESSAGE 101; DONE
	defb 045h,04ch,00eh,07ah,001h,0abh,033h,026h,065h,016h,0ffh	; 6037
; 16, INTRO _: AUTOP @25; DONE
	defb 0e8h,019h,016h,0ffh	; 6042
; 16, SACA ESPIN: NOUN2 70; NOTZERO 157; PRESENT 28; MESSAGE 137; DONE
	defb 045h,046h,00ch,09dh,004h,01ch,026h,089h,016h,0ffh	; 6046
; 16, SACA ESPIN: NOUN2 70; NOTZERO 157; SETCO 28; PROCESS 13; ISDONE; MESSAGE 137; DONE
	defb 045h,046h,00ch,09dh,038h,01ch,04bh,00dh,072h,026h,089h,016h,0ffh	; 6050
; 16, SACA _: PROCESS 14; ZERO 26; NEWTEXT; NOTDONE
	defb 04bh,00eh,00bh,01ah,05ch,067h,0ffh	; 605d
; 16, SACA _: ABSENT @25; SYSMESS 26; NEWTEXT; DONE
	defb 085h,019h,036h,01ah,05ch,016h,0ffh	; 6064
; 16, SACA TODO: DOALL @25
	defb 0d5h,019h,0ffh	; 606b
; 16, SACA _: AUTOT @25; DONE
	defb 0e9h,019h,016h,0ffh	; 606e
; 16, AGARR _: PROCESS 13; ISDONE; CREATE @51
	defb 04bh,00dh,072h,0ach,033h,0ffh	; 6072
; 16, AGARR HONGO: AT 12; PROCESS 26; ISDONE; DONE
	defb 000h,00ch,04bh,01ah,072h,016h,0ffh	; 6078
; 16, AGARR ROSA: AT 56; PROCESS 26; ISDONE; DONE
	defb 000h,038h,04bh,01ah,072h,016h,0ffh	; 607f
; 16, AGARR ESPIN: ATGT 48; ATLT 52; PROCESS 26; ISDONE; DONE
	defb 002h,030h,003h,034h,04bh,01ah,072h,016h,0ffh	; 6086
; 16, AGARR DáTIL: AT 57; PROCESS 26; ISDONE; DONE
	defb 000h,039h,04bh,01ah,072h,016h,0ffh	; 608f
; 16, AGARR FRUTA: AT 68; PROCESS 26; ISDONE; DONE
	defb 000h,044h,04bh,01ah,072h,016h,0ffh	; 6096
; 16, AGARR TODO: DOALL 255
	defb 055h,0ffh,0ffh	; 609d
; 16, AGARR TRONC: SYSMESS 43; DONE
	defb 036h,02bh,016h,0ffh	; 60a0
; 16, AGARR _: HASAT 15; SYSMESS 96; DONE
	defb 03ah,00fh,036h,060h,016h,0ffh	; 60a4
; 16, AGARR COPAL: PRESENT 9; MESSAGE 102; DONE
	defb 004h,009h,026h,066h,016h,0ffh	; 60aa
; 16, AGARR CALAV: ISAT 15,5; AT @140; MESSAGE 168; DONE
	defb 037h,00fh,005h,080h,08ch,026h,0a8h,016h,0ffh	; 60b0
; 16, AGARR ESPAD: ISAT 29,255; ZERO 158; SYSMESS 43; DONE
	defb 037h,01dh,0ffh,00bh,09eh,036h,02bh,016h,0ffh	; 60b9
; 16, AGARR _: AUTOG; PROCESS 20; DONE
	defb 01fh,04bh,014h,016h,0ffh	; 60c2
; 16, EMPUJ SOL: AT 32; ZERO 139; MESSAGE 159; DONE
	defb 000h,020h,00bh,08bh,026h,09fh,016h,0ffh	; 60c7
; 16, EMPUJ SOL: AT 43; EQ 139,43; ZERO 152; MESSAGE 159; DONE
	defb 000h,02bh,00dh,08bh,02bh,00bh,098h,026h,09fh,016h,0ffh	; 60cf
; 16, EMPUJ SOL: AT 43; EQ 139,43; DONE
	defb 000h,02bh,00dh,08bh,02bh,016h,0ffh	; 60da
; 16, EMPUJ SOL: AT 44; EQ 139,44; SYSMESS 26; DONE
	defb 000h,02ch,00dh,08bh,02ch,036h,01ah,016h,0ffh	; 60e1
; 16, EMPUJ _: PRESENT @51; SYSMESS 106; DONE
	defb 084h,033h,036h,06ah,016h,0ffh	; 60ea
; 16, DESCR _: PREP 2; SYNONYM 44,255
	defb 044h,002h,024h,02ch,0ffh,0ffh	; 60f0
; 16, DESCR _: RESTART
	defb 075h,0ffh	; 60f6
; 16, ABRE PUERT: AT 16; NOTZERO 133; SYSMESS 76; DONE
	defb 000h,010h,00ch,085h,036h,04ch,016h,0ffh	; 60f8
; 16, ABRE PUERT: AT 16; NOTCARR 8; MESSAGE 127; DONE
	defb 000h,010h,009h,008h,026h,07fh,016h,0ffh	; 6100
; 16, ABRE PUERT: AT 16; MESSAGE 128; SET 133; DONE
	defb 000h,010h,026h,080h,02fh,085h,016h,0ffh	; 6108
; 16, CERRA PUERT: AT 16; MESSAGE 137; DONE
	defb 000h,010h,026h,089h,016h,0ffh	; 6110
; 16, GOLPE LOSA: AT 24; ZERO 136; LET 136,1; MESSAGE 138; DONE
	defb 000h,018h,00bh,088h,033h,088h,001h,026h,08ah,016h,0ffh	; 6116
; 16, GOLPE LOSA: AT 24; MESSAGE 140; DONE
	defb 000h,018h,026h,08ch,016h,0ffh	; 6121
; 16, NADA _: NOTZERO 153; MESSAGE 185; GOTO 1; RESTART
	defb 00ch,099h,026h,0b9h,025h,001h,075h,0ffh	; 6127
; 16, HACER BOLIT: CARRIED 31; SYSMESS 25; DONE
	defb 008h,01fh,036h,019h,016h,0ffh	; 612f
; 16, HACER BOLIT: NOUN2 72; PROCESS 23; ISNDONE; SYSMESS 8; DONE
	defb 045h,048h,04bh,017h,073h,036h,008h,016h,0ffh	; 6135
; 16, ESCAL HIELO: AT 65; MESSAGE 218; GOTO 1; RESTART
	defb 000h,041h,026h,0dah,025h,001h,075h,0ffh	; 613e
; 16, SEGUI KUILL: AT @144; SYSMESS 89; MESSAGE 217; GOTO 66; RESTART
	defb 080h,090h,036h,059h,026h,0d9h,025h,042h,075h,0ffh	; 6146
; 16, CLAVA ESPAD: NOTCARR 29; SYSMESS 49; DONE
	defb 009h,01dh,036h,031h,016h,0ffh	; 6150
; 16, CLAVA ESPAD: SYSMESS 50; DONE
	defb 036h,032h,016h,0ffh	; 6156
; 16, EX TODO: SYSMESS 50; DONE
	defb 036h,032h,016h,0ffh	; 615a
; 16, EX _: PREP 2; ABSENT @51; SYSMESS 26; DONE
	defb 044h,002h,085h,033h,036h,01ah,016h,0ffh	; 615e
; 16, EX _: PREP 2; HASAT 31; PROCESS 9; NEWLINE; DONE
	defb 044h,002h,03ah,01fh,04bh,009h,034h,016h,0ffh	; 6166
; 16, EX HUMO: AT 10; GT 122,1; MESSAGE 41; DONE
	defb 000h,00ah,00eh,07ah,001h,026h,029h,016h,0ffh	; 616f
; 16, EX HUMO: PRESENT 11; MESSAGE 41; DONE
	defb 004h,00bh,026h,029h,016h,0ffh	; 6178
; 16, EX COPAL: ABSENT 9; SETCO 9; PROCESS 13; ISNDONE; SKIP 3
	defb 005h,009h,038h,009h,04bh,00dh,073h,074h,003h,0ffh	; 617e
; 16, EX COPAL: MES 42; LET 2,43; NOTZERO 126; LET 2,46; LT 126,5; LET 2,45; ISAT 9,0; GT 122,1; LET 2,44
	defb 04dh,02ah,033h,002h,02bh,00ch,07eh,033h,002h,02eh,00fh,07eh,005h,033h,002h,02dh	; 6188
	defb 037h,009h,000h,00eh,07ah,001h,033h,002h,02ch,0ffh	; 6198
; 16, EX COPAL: MES @2; SYSMESS 51; DONE
	defb 0cdh,002h,036h,033h,016h,0ffh	; 61a2
; 16, EX SACER: SKIP 59
	defb 074h,03bh,0ffh	; 61a8
; 16, EX COPAL: PRESENT 11; EQ 125,255; MES 42; MES 46; SYSMESS 51; DONE
	defb 004h,00bh,00dh,07dh,0ffh,04dh,02ah,04dh,02eh,036h,033h,016h,0ffh	; 61ab
; 16, EX PASIL: AT 14; MESSAGE 47; DONE
	defb 000h,00eh,026h,02fh,016h,0ffh	; 61b8
; 16, EX PASIL: AT 13; MESSAGE 47; DONE
	defb 000h,00dh,026h,02fh,016h,0ffh	; 61be
; 16, EX HONGO: AT 12; MES 14; SYSMESS 51; DONE
	defb 000h,00ch,04dh,00eh,036h,033h,016h,0ffh	; 61c4
; 16, EX CANAL: AT 13; ZERO 128; MESSAGE 48; DONE
	defb 000h,00dh,00bh,080h,026h,030h,016h,0ffh	; 61cc
; 16, EX CANAL: AT 13; MESSAGE 49; DONE
	defb 000h,00dh,026h,031h,016h,0ffh	; 61d4
; 16, EX AGUA: AT 13; ZERO 128; MESSAGE 50; DONE
	defb 000h,00dh,00bh,080h,026h,032h,016h,0ffh	; 61da
; 16, EX AGUA: AT 19; ZERO 128; MESSAGE 52; DONE
	defb 000h,013h,00bh,080h,026h,034h,016h,0ffh	; 61e2
; 16, EX VETA: AT 19; ZERO 128; MESSAGE 52; DONE
	defb 000h,013h,00bh,080h,026h,034h,016h,0ffh	; 61ea
; 16, EX VETA: AT 19; MESSAGE 53; DONE
	defb 000h,013h,026h,035h,016h,0ffh	; 61f2
; 16, EX GAS: AT 19; ZERO 128; MESSAGE 51; DONE
	defb 000h,013h,00bh,080h,026h,033h,016h,0ffh	; 61f8
; 16, EX SUELO: AT 19; MESSAGE 54; DONE
	defb 000h,013h,026h,036h,016h,0ffh	; 6200
; 16, EX PUERT: AT 73; ZERO 163; MESSAGE 81; DONE
	defb 000h,049h,00bh,0a3h,026h,051h,016h,0ffh	; 6206
; 16, EX PUERT: AT 73; MESSAGE 82; DONE
	defb 000h,049h,026h,052h,016h,0ffh	; 620e
; 16, EX PUERT: AT 16; MES 55; LET 2,114; ZERO 133; LET 2,98
	defb 000h,010h,04dh,037h,033h,002h,072h,00bh,085h,033h,002h,062h,0ffh	; 6214
; 16, EX PUERT: AT 16; SYSMESS @2; SYSMESS 102; SYSMESS 51; DONE
	defb 000h,010h,0b6h,002h,036h,066h,036h,033h,016h,0ffh	; 6221
; 16, EX RANUR: AT 16; MES 129; ISAT 8,5; MESSAGE 130; DONE
	defb 000h,010h,04dh,081h,037h,008h,005h,026h,082h,016h,0ffh	; 622b
; 16, EX RANUR: AT 16; MESSAGE 131; DONE
	defb 000h,010h,026h,083h,016h,0ffh	; 6236
; 16, EX LOSA: AT 24; MESSAGE 56; DONE
	defb 000h,018h,026h,038h,016h,0ffh	; 623c
; 16, EX ARGOL: AT 24; MESSAGE 57; DONE
	defb 000h,018h,026h,039h,016h,0ffh	; 6242
; 16, EX SOL: AT 32; ZERO 139; MES 58; MESSAGE 59; DONE
	defb 000h,020h,00bh,08bh,04dh,03ah,026h,03bh,016h,0ffh	; 6248
; 16, EX SOL: AT @139; MESSAGE 58; DONE
	defb 080h,08bh,026h,03ah,016h,0ffh	; 6252
; 16, EX HIELO: AT 30; LT 139,32; MESSAGE 60; DONE
	defb 000h,01eh,00fh,08bh,020h,026h,03ch,016h,0ffh	; 6258
; 16, EX AGUJE: AT 30; GT 139,32
	defb 000h,01eh,00eh,08bh,020h,0ffh	; 6261
; 16, EX HIELO: AT 30; MESSAGE 61; DONE
	defb 000h,01eh,026h,03dh,016h,0ffh	; 6267
; 16, EX AGUJE: AT 30; GT 139,32; MESSAGE 61; DONE
	defb 000h,01eh,00eh,08bh,020h,026h,03dh,016h,0ffh	; 626d
; 16, EX AGUA: AT 46; NOTEQ 139,44; LT 151,4; MESSAGE 65; DONE
	defb 000h,02eh,04fh,08bh,02ch,00fh,097h,004h,026h,041h,016h,0ffh	; 6276
; 16, EX AGUA: AT 46; SYNONYM 44,116
	defb 000h,02eh,024h,02ch,074h,0ffh	; 6282
; 16, EX HIELO: AT 46; NOTEQ 139,44; GT 151,3; MESSAGE 66; DONE
	defb 000h,02eh,04fh,08bh,02ch,00eh,097h,003h,026h,042h,016h,0ffh	; 6288
; 16, EX HIELO: AT 46; SYSMESS 26; DONE
	defb 000h,02eh,036h,01ah,016h,0ffh	; 6294
; 16, EX ESQUE: MES 62; ISAT 15,5; MES 167
	defb 04dh,03eh,037h,00fh,005h,04dh,0a7h,0ffh	; 629a
; 16, EX ESQUE: NEWLINE; DONE
	defb 034h,016h,0ffh	; 62a2
; 16, EX BOLóN: MES 63; NOTZERO 152; MES 64
	defb 04dh,03fh,00ch,098h,04dh,040h,0ffh	; 62a5
; 16, EX BOLóN: NEWLINE; DONE
	defb 034h,016h,0ffh	; 62ac
; 16, EX AGUA: NOTZERO 153; SYNONYM 44,117
	defb 00ch,099h,024h,02ch,075h,0ffh	; 62af
; 16, EX LAGO: NOTZERO 153; MESSAGE 38; DONE
	defb 00ch,099h,026h,026h,016h,0ffh	; 62b5
; 16, EX CASCA: AT 45; NOTEQ 139,44; MESSAGE 67; DONE
	defb 000h,02dh,04fh,08bh,02ch,026h,043h,016h,0ffh	; 62bb
; 16, EX CASCA: SYSMESS 26; DONE
	defb 036h,01ah,016h,0ffh	; 62c4
; 16, EX CACTU: ATGT 48; ATLT 52; MESSAGE 68; DONE
	defb 002h,030h,003h,034h,026h,044h,016h,0ffh	; 62c8
; 16, EX ESPIN: ATGT 48; ATLT 52; MES 28; SYSMESS 51; DONE
	defb 002h,030h,003h,034h,04dh,01ch,036h,033h,016h,0ffh	; 62d0
; 16, EX ROSA: AT 56; MES 27; SYSMESS 51; DONE
	defb 000h,038h,04dh,01bh,036h,033h,016h,0ffh	; 62da
; 16, EX PALME: AT 57; MESSAGE 69; DONE
	defb 000h,039h,026h,045h,016h,0ffh	; 62e2
; 16, EX DáTIL: AT 57; ABSENT 28; MESSAGE 69; DONE
	defb 000h,039h,005h,01ch,026h,045h,016h,0ffh	; 62e8
; 16, EX GIGAN: MESSAGE 70; DONE
	defb 026h,046h,016h,0ffh	; 62f0
; 16, EX XIUTE: MESSAGE 71; DONE
	defb 026h,047h,016h,0ffh	; 62f4
; 16, EX PIEDR: AT 62; MESSAGE 79; DONE
	defb 000h,03eh,026h,04fh,016h,0ffh	; 62f8
; 16, EX CONO: AT 62; MESSAGE 80; DONE
	defb 000h,03eh,026h,050h,016h,0ffh	; 62fe
; 16, EX BUITR: AT 65; MES 72; ZERO 144; LET 144,65; MES 213; SYSMESS 113; MES 214; SYSMESS 68
	defb 000h,041h,04dh,048h,00bh,090h,033h,090h,041h,04dh,0d5h,036h,071h,04dh,0d6h,036h	; 6304
	defb 044h,0ffh	; 6314
; 16, EX BUITR: AT 65; NEWLINE; DONE
	defb 000h,041h,034h,016h,0ffh	; 6316
; 16, EX KUILL: MESSAGE 73; DONE
	defb 026h,049h,016h,0ffh	; 631b
; 16, EX BULUC: MESSAGE 75; DONE
	defb 026h,04bh,016h,0ffh	; 631f
; 16, EX HIELO: AT 65; MESSAGE 74; DONE
	defb 000h,041h,026h,04ah,016h,0ffh	; 6323
; 16, EX SUELO: AT 72; MES 76; NOTZERO 162; MES 232
	defb 000h,048h,04dh,04ch,00ch,0a2h,04dh,0e8h,0ffh	; 6329
; 16, EX SUELO: AT 72; NEWLINE; DONE
	defb 000h,048h,034h,016h,0ffh	; 6332
; 16, EX áRBOL: AT 68; MESSAGE 77; DONE
	defb 000h,044h,026h,04dh,016h,0ffh	; 6337
; 16, EX FRUTA: AT 68; MES 37; SYSMESS 51; DONE
	defb 000h,044h,04dh,025h,036h,033h,016h,0ffh	; 633d
; 16, EX MUERT: AT 71; MESSAGE 78; DONE
	defb 000h,047h,026h,04eh,016h,0ffh	; 6345
; 16, EX _: PROCESS 7; ISNDONE; SYSMESS 77; DONE
	defb 04bh,007h,073h,036h,04dh,016h,0ffh	; 634b
; 16, _ COPAL: PRESENT 9; MESSAGE 102; DONE
	defb 004h,009h,026h,066h,016h,0ffh	; 6352
; 16, _ SACER: AT 10; GT 122,1; ZERO 123; MESSAGE 89; DONE
	defb 000h,00ah,00eh,07ah,001h,00bh,07bh,026h,059h,016h,0ffh	; 6358
; 16, DECIR XIUTE: PROCESS 22; ISNDONE; SYNONYM 89,18; ZERO 154; SYSMESS 88; MESSAGE 201; SET 154; DONE
	defb 04bh,016h,073h,024h,059h,012h,00bh,09ah,036h,058h,026h,0c9h,02fh,09ah,016h,0ffh	; 6363
; 16, DECIR XIUTE: SYSMESS 88; MESSAGE 203; DONE
	defb 036h,058h,026h,0cbh,016h,0ffh	; 6373
; 16, DECIR KUILL: AT @144; SYSMESS 89; MESSAGE 215; DONE
	defb 080h,090h,036h,059h,026h,0d7h,016h,0ffh	; 6379
; 16, DECIR MUERT: AT 71; MESSAGE 242; DONE
	defb 000h,047h,026h,0f2h,016h,0ffh	; 6381
; 16, DECIR _: GT 34,14; LT 34,21; MESSAGE 161; DONE
	defb 00eh,022h,00eh,00fh,022h,015h,026h,0a1h,016h,0ffh	; 6387
; 16, DáRSE _: NOTCARR @51; SYSMESS 26; DONE
	defb 089h,033h,036h,01ah,016h,0ffh	; 6391
; 16, DáRSE JARRA: NOUN2 18; SYSMESS 88; MESSAGE 202; SET 143; SWAP 34,35; DONE
	defb 045h,012h,036h,058h,026h,0cah,02fh,08fh,02dh,022h,023h,016h,0ffh	; 6397
; 16, DáRSE _: NOUN2 18; SYSMESS 88; MESSAGE 203; DONE
	defb 045h,012h,036h,058h,026h,0cbh,016h,0ffh	; 63a4
; 16, DáRSE _: GT 44,14; LT 44,21; MESSAGE 161; DONE
	defb 00eh,02ch,00eh,00fh,02ch,015h,026h,0a1h,016h,0ffh	; 63ac
; 16, TEN CONO: NOUN2 68; AT 62; CARRIED 26; ZERO 159; MESSAGE 211; SET 159; DESTROY 26; PLACE 32,254; DONE
	defb 045h,044h,000h,03eh,008h,01ah,00bh,09fh,026h,0d3h,02fh,09fh,02bh,01ah,02eh,020h	; 63b6
	defb 0feh,016h,0ffh	; 63c6
; 16, DáRSE _: NOUN2 19; AT @144; SYSMESS 89; MESSAGE 215
	defb 045h,013h,080h,090h,036h,059h,026h,0d7h,0ffh	; 63c9
; 16, DáRSE FRUTA: NOUN2 128; EQ 164,255; SYSMESS 97; DONE
	defb 045h,080h,00dh,0a4h,0ffh,036h,061h,016h,0ffh	; 63d2
; 16, DáRSE FRUTA: NOUN2 128; DESTROY 36; SET 164; MESSAGE 241; DONE
	defb 045h,080h,02bh,024h,02fh,0a4h,026h,0f1h,016h,0ffh	; 63db
; 16, DEFEN KUILL: SYSMESS 50; DONE
	defb 036h,032h,016h,0ffh	; 63e5
; 16, DEFEN _: GT 34,14; LT 34,21; MESSAGE 161; DONE
	defb 00eh,022h,00eh,00fh,022h,015h,026h,0a1h,016h,0ffh	; 63e9

; ----- proceso 16: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_16:
; _ _
	defb 0ffh,0ffh,057h,05ch	; 63f3
; _ _
	defb 0ffh,0ffh,065h,05ch	; 63f7
; DEFEN _
	defb 041h,0ffh,073h,05ch	; 63fb
; _ _
	defb 0ffh,0ffh,07fh,05ch	; 63ff
; DIBUJ _
	defb 02eh,0ffh,08bh,05ch	; 6403
; T _
	defb 02fh,0ffh,08fh,05ch	; 6407
; GRABA RAM
	defb 055h,0b0h,095h,05ch	; 640b
; GRABA _
	defb 055h,0ffh,09ah,05ch	; 640f
; CARGA RAM
	defb 056h,0b0h,09eh,05ch	; 6413
; CARGA RAM
	defb 056h,0b0h,0a4h,05ch	; 6417
; CARGA _
	defb 056h,0ffh,0a6h,05ch	; 641b
; ACABA _
	defb 02bh,0ffh,0ach,05ch	; 641f
; ACABA _
	defb 02bh,0ffh,0b1h,05ch	; 6423
; SALID Sí
	defb 032h,030h,0b3h,05ch	; 6427
; SALID NO
	defb 032h,006h,0bbh,05ch	; 642b
; SALID _
	defb 032h,0ffh,0c3h,05ch	; 642f
; I _
	defb 029h,0ffh,0c7h,05ch	; 6433
; I _
	defb 029h,0ffh,0d3h,05ch	; 6437
; I _
	defb 029h,0ffh,0dah,05ch	; 643b
; I _
	defb 029h,0ffh,0e3h,05ch	; 643f
; DORMI _
	defb 028h,0ffh,0eah,05ch	; 6443
; SALTA _
	defb 00dh,0ffh,0eeh,05ch	; 6447
; N _
	defb 001h,0ffh,0f3h,05ch	; 644b
; N _
	defb 001h,0ffh,0fbh,05ch	; 644f
; S _
	defb 002h,0ffh,001h,05dh	; 6453
; S _
	defb 002h,0ffh,009h,05dh	; 6457
; O _
	defb 004h,0ffh,00fh,05dh	; 645b
; E _
	defb 003h,0ffh,019h,05dh	; 645f
; AR _
	defb 009h,0ffh,020h,05dh	; 6463
; _ _
	defb 0ffh,0ffh,027h,05dh	; 6467
; O _
	defb 004h,0ffh,036h,05dh	; 646b
; N _
	defb 001h,0ffh,03fh,05dh	; 646f
; _ _
	defb 0ffh,0ffh,04eh,05dh	; 6473
; NO _
	defb 006h,0ffh,05ah,05dh	; 6477
; N _
	defb 001h,0ffh,060h,05dh	; 647b
; S _
	defb 002h,0ffh,069h,05dh	; 647f
; E _
	defb 003h,0ffh,077h,05dh	; 6483
; O _
	defb 004h,0ffh,07dh,05dh	; 6487
; N _
	defb 001h,0ffh,083h,05dh	; 648b
; N _
	defb 001h,0ffh,091h,05dh	; 648f
; N _
	defb 001h,0ffh,097h,05dh	; 6493
; CóMET TODO
	defb 046h,031h,0a0h,05dh	; 6497
; CóMET _
	defb 046h,0ffh,0a3h,05dh	; 649b
; CóMET _
	defb 046h,0ffh,0abh,05dh	; 649f
; CóMET HONGO
	defb 046h,037h,0b1h,05dh	; 64a3
; CóMET DáTIL
	defb 046h,046h,0bah,05dh	; 64a7
; CóMET _
	defb 046h,0ffh,0c2h,05dh	; 64ab
; BéBET AGUA
	defb 045h,06ah,0c9h,05dh	; 64af
; BéBET FILTR
	defb 045h,04fh,0cfh,05dh	; 64b3
; BéBET BOTEL
	defb 045h,050h,0dch,05dh	; 64b7
; BéBET JARRA
	defb 045h,049h,0e4h,05dh	; 64bb
; DEJA TODO
	defb 04ch,031h,0eah,05dh	; 64bf
; DEJA _
	defb 04ch,0ffh,0edh,05dh	; 64c3
; QUITA TODO
	defb 048h,031h,0f2h,05dh	; 64c7
; QUITA ANILL
	defb 048h,035h,0f5h,05dh	; 64cb
; QUITA _
	defb 048h,0ffh,0fch,05dh	; 64cf
; PON TODO
	defb 047h,031h,0ffh,05dh	; 64d3
; PON BOLIT
	defb 047h,048h,002h,05eh	; 64d7
; PON BOLIT
	defb 047h,048h,00eh,05eh	; 64db
; PON _
	defb 047h,0ffh,012h,05eh	; 64df
; VACIA _
	defb 036h,0ffh,015h,05eh	; 64e3
; VACIA _
	defb 036h,0ffh,01bh,05eh	; 64e7
; VACIA CAZO
	defb 036h,033h,022h,05eh	; 64eb
; VACIA JARRA
	defb 036h,049h,026h,05eh	; 64ef
; VACIA FILTR
	defb 036h,04fh,02ah,05eh	; 64f3
; VACIA FILTR
	defb 036h,04fh,035h,05eh	; 64f7
; VACIA BOTEL
	defb 036h,050h,039h,05eh	; 64fb
; VACIA BOTEL
	defb 036h,050h,046h,05eh	; 64ff
; VACIA BOTEL
	defb 036h,050h,04eh,05eh	; 6503
; VACIA BOTEL
	defb 036h,050h,056h,05eh	; 6507
; VACIA BOTEL
	defb 036h,050h,05fh,05eh	; 650b
; ROMPE _
	defb 053h,0ffh,065h,05eh	; 650f
; GIRA ANILL
	defb 052h,035h,06bh,05eh	; 6513
; GIRA ANILL
	defb 052h,035h,076h,05eh	; 6517
; GIRA _
	defb 052h,0ffh,07ch,05eh	; 651b
; _ _
	defb 0ffh,0ffh,080h,05eh	; 651f
; CUBRE ESFER
	defb 039h,036h,089h,05eh	; 6523
; CUBRE ESFER
	defb 039h,036h,091h,05eh	; 6527
; CUBRE ESFER
	defb 039h,036h,097h,05eh	; 652b
; CUBRE ESFER
	defb 039h,036h,09fh,05eh	; 652f
; CUBRE ESFER
	defb 039h,036h,0ach,05eh	; 6533
; CUBRE ESFER
	defb 039h,036h,0b5h,05eh	; 6537
; CUBRE ESFER
	defb 039h,036h,0bdh,05eh	; 653b
; CUBRE ESFER
	defb 039h,036h,0c5h,05eh	; 653f
; CUBRE ESFER
	defb 039h,036h,0cfh,05eh	; 6543
; DESCU ESFER
	defb 03ah,036h,0e0h,05eh	; 6547
; DESCU ESFER
	defb 03ah,036h,0e8h,05eh	; 654b
; DESCU ESFER
	defb 03ah,036h,0f0h,05eh	; 654f
; CUBRE AGUJE
	defb 039h,06dh,0f6h,05eh	; 6553
; CUBRE AGUJE
	defb 039h,06dh,0fch,05eh	; 6557
; CUBRE AGUJE
	defb 039h,06dh,002h,05fh	; 655b
; CUBRE AGUJE
	defb 039h,06dh,008h,05fh	; 655f
; DESCU AGUJE
	defb 03ah,06dh,014h,05fh	; 6563
; DESCU AGUJE
	defb 03ah,06dh,01ah,05fh	; 6567
; DESCU AGUJE
	defb 03ah,06dh,020h,05fh	; 656b
; GOLPE CUÑA
	defb 03ch,072h,029h,05fh	; 656f
; GOLPE CUÑA
	defb 03ch,072h,02fh,05fh	; 6573
; GOLPE CUÑA
	defb 03ch,072h,035h,05fh	; 6577
; GOLPE CUÑA
	defb 03ch,072h,03ch,05fh	; 657b
; GOLPE CUÑA
	defb 03ch,072h,042h,05fh	; 657f
; INTRO _
	defb 049h,0ffh,04bh,05fh	; 6583
; INTRO _
	defb 049h,0ffh,055h,05fh	; 6587
; INTRO ESPIN
	defb 049h,045h,05fh,05fh	; 658b
; INTRO ESPIN
	defb 049h,045h,06bh,05fh	; 658f
; INTRO _
	defb 049h,0ffh,079h,05fh	; 6593
; INTRO _
	defb 049h,0ffh,07eh,05fh	; 6597
; INTRO BASTó
	defb 049h,03ah,086h,05fh	; 659b
; INTRO BASTó
	defb 049h,03ah,08fh,05fh	; 659f
; INTRO BASTó
	defb 049h,03ah,09bh,05fh	; 65a3
; INTRO _
	defb 049h,0ffh,09fh,05fh	; 65a7
; INTRO _
	defb 049h,0ffh,0a3h,05fh	; 65ab
; INTRO ALFOM
	defb 049h,03eh,0aah,05fh	; 65af
; INTRO ALFOM
	defb 049h,03eh,0b2h,05fh	; 65b3
; INTRO ALFOM
	defb 049h,03eh,0bah,05fh	; 65b7
; INTRO ALFOM
	defb 049h,03eh,0cah,05fh	; 65bb
; INTRO _
	defb 049h,0ffh,0cfh,05fh	; 65bf
; INTRO _
	defb 049h,0ffh,0d3h,05fh	; 65c3
; INTRO CACHI
	defb 049h,03bh,0dbh,05fh	; 65c7
; INTRO CACHI
	defb 049h,03bh,0e6h,05fh	; 65cb
; INTRO CACHI
	defb 049h,03bh,0f3h,05fh	; 65cf
; INTRO _
	defb 049h,0ffh,0fch,05fh	; 65d3
; INTRO _
	defb 049h,0ffh,004h,060h	; 65d7
; INTRO _
	defb 049h,0ffh,00dh,060h	; 65db
; INTRO _
	defb 049h,0ffh,012h,060h	; 65df
; INTRO TODO
	defb 049h,031h,017h,060h	; 65e3
; INTRO _
	defb 049h,0ffh,01ah,060h	; 65e7
; INTRO _
	defb 049h,0ffh,020h,060h	; 65eb
; INTRO _
	defb 049h,0ffh,02fh,060h	; 65ef
; INTRO _
	defb 049h,0ffh,037h,060h	; 65f3
; INTRO _
	defb 049h,0ffh,042h,060h	; 65f7
; SACA ESPIN
	defb 04ah,045h,046h,060h	; 65fb
; SACA ESPIN
	defb 04ah,045h,050h,060h	; 65ff
; SACA _
	defb 04ah,0ffh,05dh,060h	; 6603
; SACA _
	defb 04ah,0ffh,064h,060h	; 6607
; SACA TODO
	defb 04ah,031h,06bh,060h	; 660b
; SACA _
	defb 04ah,0ffh,06eh,060h	; 660f
; AGARR _
	defb 04bh,0ffh,072h,060h	; 6613
; AGARR HONGO
	defb 04bh,037h,078h,060h	; 6617
; AGARR ROSA
	defb 04bh,044h,07fh,060h	; 661b
; AGARR ESPIN
	defb 04bh,045h,086h,060h	; 661f
; AGARR DáTIL
	defb 04bh,046h,08fh,060h	; 6623
; AGARR FRUTA
	defb 04bh,04bh,096h,060h	; 6627
; AGARR TODO
	defb 04bh,031h,09dh,060h	; 662b
; AGARR TRONC
	defb 04bh,038h,0a0h,060h	; 662f
; AGARR _
	defb 04bh,0ffh,0a4h,060h	; 6633
; AGARR COPAL
	defb 04bh,066h,0aah,060h	; 6637
; AGARR CALAV
	defb 04bh,039h,0b0h,060h	; 663b
; AGARR ESPAD
	defb 04bh,047h,0b9h,060h	; 663f
; AGARR _
	defb 04bh,0ffh,0c2h,060h	; 6643
; EMPUJ SOL
	defb 051h,073h,0c7h,060h	; 6647
; EMPUJ SOL
	defb 051h,073h,0cfh,060h	; 664b
; EMPUJ SOL
	defb 051h,073h,0dah,060h	; 664f
; EMPUJ SOL
	defb 051h,073h,0e1h,060h	; 6653
; EMPUJ _
	defb 051h,0ffh,0eah,060h	; 6657
; DESCR _
	defb 02ah,0ffh,0f0h,060h	; 665b
; DESCR _
	defb 02ah,0ffh,0f6h,060h	; 665f
; ABRE PUERT
	defb 05ah,06fh,0f8h,060h	; 6663
; ABRE PUERT
	defb 05ah,06fh,000h,061h	; 6667
; ABRE PUERT
	defb 05ah,06fh,008h,061h	; 666b
; CERRA PUERT
	defb 05bh,06fh,010h,061h	; 666f
; GOLPE LOSA
	defb 03ch,070h,016h,061h	; 6673
; GOLPE LOSA
	defb 03ch,070h,021h,061h	; 6677
; NADA _
	defb 043h,0ffh,027h,061h	; 667b
; HACER BOLIT
	defb 057h,048h,02fh,061h	; 667f
; HACER BOLIT
	defb 057h,048h,035h,061h	; 6683
; ESCAL HIELO
	defb 03eh,074h,03eh,061h	; 6687
; SEGUI KUILL
	defb 03fh,013h,046h,061h	; 668b
; CLAVA ESPAD
	defb 040h,047h,050h,061h	; 668f
; CLAVA ESPAD
	defb 040h,047h,056h,061h	; 6693
; EX TODO
	defb 02ch,031h,05ah,061h	; 6697
; EX _
	defb 02ch,0ffh,05eh,061h	; 669b
; EX _
	defb 02ch,0ffh,066h,061h	; 669f
; EX HUMO
	defb 02ch,065h,06fh,061h	; 66a3
; EX HUMO
	defb 02ch,065h,078h,061h	; 66a7
; EX COPAL
	defb 02ch,066h,07eh,061h	; 66ab
; EX COPAL
	defb 02ch,066h,088h,061h	; 66af
; EX COPAL
	defb 02ch,066h,0a2h,061h	; 66b3
; EX SACER
	defb 02ch,064h,0a8h,061h	; 66b7
; EX COPAL
	defb 02ch,066h,0abh,061h	; 66bb
; EX PASIL
	defb 02ch,068h,0b8h,061h	; 66bf
; EX PASIL
	defb 02ch,068h,0beh,061h	; 66c3
; EX HONGO
	defb 02ch,037h,0c4h,061h	; 66c7
; EX CANAL
	defb 02ch,069h,0cch,061h	; 66cb
; EX CANAL
	defb 02ch,069h,0d4h,061h	; 66cf
; EX AGUA
	defb 02ch,06ah,0dah,061h	; 66d3
; EX AGUA
	defb 02ch,06ah,0e2h,061h	; 66d7
; EX VETA
	defb 02ch,06bh,0eah,061h	; 66db
; EX VETA
	defb 02ch,06bh,0f2h,061h	; 66df
; EX GAS
	defb 02ch,06eh,0f8h,061h	; 66e3
; EX SUELO
	defb 02ch,06ch,000h,062h	; 66e7
; EX PUERT
	defb 02ch,06fh,006h,062h	; 66eb
; EX PUERT
	defb 02ch,06fh,00eh,062h	; 66ef
; EX PUERT
	defb 02ch,06fh,014h,062h	; 66f3
; EX PUERT
	defb 02ch,06fh,021h,062h	; 66f7
; EX RANUR
	defb 02ch,067h,02bh,062h	; 66fb
; EX RANUR
	defb 02ch,067h,036h,062h	; 66ff
; EX LOSA
	defb 02ch,070h,03ch,062h	; 6703
; EX ARGOL
	defb 02ch,071h,042h,062h	; 6707
; EX SOL
	defb 02ch,073h,048h,062h	; 670b
; EX SOL
	defb 02ch,073h,052h,062h	; 670f
; EX HIELO
	defb 02ch,074h,058h,062h	; 6713
; EX AGUJE
	defb 02ch,06dh,061h,062h	; 6717
; EX HIELO
	defb 02ch,074h,067h,062h	; 671b
; EX AGUJE
	defb 02ch,06dh,06dh,062h	; 671f
; EX AGUA
	defb 02ch,06ah,076h,062h	; 6723
; EX AGUA
	defb 02ch,06ah,082h,062h	; 6727
; EX HIELO
	defb 02ch,074h,088h,062h	; 672b
; EX HIELO
	defb 02ch,074h,094h,062h	; 672f
; EX ESQUE
	defb 02ch,00fh,09ah,062h	; 6733
; EX ESQUE
	defb 02ch,00fh,0a2h,062h	; 6737
; EX BOLóN
	defb 02ch,010h,0a5h,062h	; 673b
; EX BOLóN
	defb 02ch,010h,0ach,062h	; 673f
; EX AGUA
	defb 02ch,06ah,0afh,062h	; 6743
; EX LAGO
	defb 02ch,075h,0b5h,062h	; 6747
; EX CASCA
	defb 02ch,082h,0bbh,062h	; 674b
; EX CASCA
	defb 02ch,082h,0c4h,062h	; 674f
; EX CACTU
	defb 02ch,076h,0c8h,062h	; 6753
; EX ESPIN
	defb 02ch,045h,0d0h,062h	; 6757
; EX ROSA
	defb 02ch,044h,0dah,062h	; 675b
; EX PALME
	defb 02ch,077h,0e2h,062h	; 675f
; EX DáTIL
	defb 02ch,046h,0e8h,062h	; 6763
; EX GIGAN
	defb 02ch,011h,0f0h,062h	; 6767
; EX XIUTE
	defb 02ch,012h,0f4h,062h	; 676b
; EX PIEDR
	defb 02ch,07bh,0f8h,062h	; 676f
; EX CONO
	defb 02ch,081h,0feh,062h	; 6773
; EX BUITR
	defb 02ch,07dh,004h,063h	; 6777
; EX BUITR
	defb 02ch,07dh,016h,063h	; 677b
; EX KUILL
	defb 02ch,013h,01bh,063h	; 677f
; EX BULUC
	defb 02ch,014h,01fh,063h	; 6783
; EX HIELO
	defb 02ch,074h,023h,063h	; 6787
; EX SUELO
	defb 02ch,06ch,029h,063h	; 678b
; EX SUELO
	defb 02ch,06ch,032h,063h	; 678f
; EX áRBOL
	defb 02ch,07fh,037h,063h	; 6793
; EX FRUTA
	defb 02ch,04bh,03dh,063h	; 6797
; EX MUERT
	defb 02ch,080h,045h,063h	; 679b
; EX _
	defb 02ch,0ffh,04bh,063h	; 679f
; _ COPAL
	defb 0ffh,066h,052h,063h	; 67a3
; _ SACER
	defb 0ffh,064h,058h,063h	; 67a7
; DECIR XIUTE
	defb 059h,012h,063h,063h	; 67ab
; DECIR XIUTE
	defb 059h,012h,073h,063h	; 67af
; DECIR KUILL
	defb 059h,013h,079h,063h	; 67b3
; DECIR MUERT
	defb 059h,080h,081h,063h	; 67b7
; DECIR _
	defb 059h,0ffh,087h,063h	; 67bb
; DáRSE _
	defb 042h,0ffh,091h,063h	; 67bf
; DáRSE JARRA
	defb 042h,049h,097h,063h	; 67c3
; DáRSE _
	defb 042h,0ffh,0a4h,063h	; 67c7
; DáRSE _
	defb 042h,0ffh,0ach,063h	; 67cb
; TEN CONO
	defb 03dh,081h,0b6h,063h	; 67cf
; DáRSE _
	defb 042h,0ffh,0c9h,063h	; 67d3
; DáRSE FRUTA
	defb 042h,04bh,0d2h,063h	; 67d7
; DáRSE FRUTA
	defb 042h,04bh,0dbh,063h	; 67db
; DEFEN KUILL
	defb 041h,013h,0e5h,063h	; 67df
; DEFEN _
	defb 041h,0ffh,0e9h,063h	; 67e3
; fin del proceso 16
	defb 000h,000h	; 67e7
; 17, _ _: AT 74; ANYKEY; WINDOW 7; CLS; WINDOW 6; WINAT 10,0; WINSIZE 1,14; CENTRE; MES 6; SPACE; ANYKEY; WINDOW 7; CLS; END
	defb 000h,04ah,018h,04eh,007h,01dh,04eh,006h,052h,00ah,000h,06bh,001h,00eh,06dh,04dh	; 67e9
	defb 006h,039h,018h,04eh,007h,01dh,015h,0ffh	; 67f9
; 17, _ _: SET 153; NOTAT 44; NOTAT 40; CLEAR 153
	defb 02fh,099h,001h,02ch,001h,028h,030h,099h,0ffh	; 6801
; 17, _ _: NOTZERO 28; SKIP 26
	defb 00ch,01ch,074h,01ah,0ffh	; 680a
; 17, _ _: NOTAT 10; SKIP 5
	defb 001h,00ah,074h,005h,0ffh	; 680f
; 17, _ _: SETCO 0; NOTEQ 55,60; MES 93; LISTAT 0; SKIP 1
	defb 038h,000h,04fh,037h,03ch,04dh,05dh,04ah,000h,074h,001h,0ffh	; 6814
; 17, _ _: GT 122,1; SYSMESS 48
	defb 00eh,07ah,001h,036h,030h,0ffh	; 6820
; 17, _ _: GT 122,1; MES 90; ZERO 123; MES 91
	defb 00eh,07ah,001h,04dh,05ah,00bh,07bh,04dh,05bh,0ffh	; 6826
; 17, _ _: GT 122,1; NOTZERO 123; SYSMESS 48; SKIP 20
	defb 00eh,07ah,001h,00ch,07bh,036h,030h,074h,014h,0ffh	; 6830
; 17, _ _: NOTEQ 55,60; SKIP 19
	defb 04fh,037h,03ch,074h,013h,0ffh	; 683a
; 17, _ _: AT 19; ZERO 128; SYSMESS 48; MES 108
	defb 000h,013h,00bh,080h,036h,030h,04dh,06ch,0ffh	; 6840
; 17, _ _: AT 23; EQ 129,255; MES 118; MES 119; MES 121
	defb 000h,017h,00dh,081h,0ffh,04dh,076h,04dh,077h,04dh,079h,0ffh	; 6849
; 17, _ _: AT 28; EQ 129,255; MES 118; MES 120; MES 121
	defb 000h,01ch,00dh,081h,0ffh,04dh,076h,04dh,078h,04dh,079h,0ffh	; 6855
; 17, _ _: AT 15; NOTZERO 138; MES 149
	defb 000h,00fh,00ch,08ah,04dh,095h,0ffh	; 6861
; 17, _ _: AT 32; ZERO 139; MES 150
	defb 000h,020h,00bh,08bh,04dh,096h,0ffh	; 6868
; 17, _ _: AT 30; GT 139,32; MES 156
	defb 000h,01eh,00eh,08bh,020h,04dh,09ch,0ffh	; 686f
; 17, _ _: AT 43; EQ 139,43; MES 157
	defb 000h,02bh,00dh,08bh,02bh,04dh,09dh,0ffh	; 6877
; 17, _ _: NOTAT 21; SYSMESS 48; AT @140; SYSMESS 85; SYSMESS 92; ISAT 15,5; MES 167
	defb 001h,015h,036h,030h,080h,08ch,036h,055h,036h,05ch,037h,00fh,005h,04dh,0a7h,0ffh	; 687f
; 17, _ _: AT @141; SYSMESS 86; SYSMESS 92
	defb 080h,08dh,036h,056h,036h,05ch,0ffh	; 688f
; 17, _ _: AT @142; SYSMESS 87; SYSMESS 92
	defb 080h,08eh,036h,057h,036h,05ch,0ffh	; 6896
; 17, _ _: AT @143; SYSMESS 88; SYSMESS 92
	defb 080h,08fh,036h,058h,036h,05ch,0ffh	; 689d
; 17, _ _: AT @144; SYSMESS 89; SYSMESS 92
	defb 080h,090h,036h,059h,036h,05ch,0ffh	; 68a4
; 17, _ _: AT 65; EQ 144,5; SYSMESS 89; SYSMESS 91; LET 144,65
	defb 000h,041h,00dh,090h,005h,036h,059h,036h,05bh,033h,090h,041h,0ffh	; 68ab
; 17, _ _: CLEAR 155; AT 38; ZERO 141; SET 155; MES 178; LET 141,38
	defb 030h,09bh,000h,026h,00bh,08dh,02fh,09bh,04dh,0b2h,033h,08dh,026h,0ffh	; 68b8
; 17, _ _: AT 48; ZERO 140; MES 179; LET 140,48
	defb 000h,030h,00bh,08ch,04dh,0b3h,033h,08ch,030h,0ffh	; 68c6
; 17, _ _: CLEAR 156; AT 60; ZERO 142; SET 156; MES 189; LET 142,60
	defb 030h,09ch,000h,03ch,00bh,08eh,02fh,09ch,04dh,0bdh,033h,08eh,03ch,0ffh	; 68d0
; 17, _ _: AT 64; ZERO 143; MES 200; LET 143,64
	defb 000h,040h,00bh,08fh,04dh,0c8h,033h,08fh,040h,0ffh	; 68de
; 17, _ _: AT 60; EQ 142,255; MES 190
	defb 000h,03ch,00dh,08eh,0ffh,04dh,0beh,0ffh	; 68e8
; 17, _ _: AT @145; MES 222
	defb 080h,091h,04dh,0deh,0ffh	; 68f0
; 17, _ _: DESTROY 0; DESTROY 1; DESTROY 3; LISTOBJ; PLACE 0,10; PLACE 1,10; PLACE 3,15
	defb 02bh,000h,02bh,001h,02bh,003h,03ch,02eh,000h,00ah,02eh,001h,00ah,02eh,003h,00fh	; 68f5
	defb 0ffh	; 6905
; 17, _ _: NEWLINE; NOTZERO 120; ZERO 28; PROCESS 4
	defb 034h,00ch,078h,00bh,01ch,04bh,004h,0ffh	; 6906
; 17, _ _: EQ 121,1; MESSAGE 88; GOTO 1; RESTART
	defb 00dh,079h,001h,026h,058h,025h,001h,075h,0ffh	; 690e
; 17, _ _: AT 31; EQ 139,32; MESSAGE 153
	defb 000h,01fh,00dh,08bh,020h,026h,099h,0ffh	; 6917
; 17, _ _: AT 33; EQ 139,32; LET 139,43; MESSAGE 154
	defb 000h,021h,00dh,08bh,020h,033h,08bh,02bh,026h,09ah,0ffh	; 691f
; 17, _ _: AT 63; WORN 35; MESSAGE 199
	defb 000h,03fh,006h,023h,026h,0c7h,0ffh	; 692a

; ----- proceso 17: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_17:
; _ _
	defb 0ffh,0ffh,0e9h,067h	; 6931
; _ _
	defb 0ffh,0ffh,001h,068h	; 6935
; _ _
	defb 0ffh,0ffh,00ah,068h	; 6939
; _ _
	defb 0ffh,0ffh,00fh,068h	; 693d
; _ _
	defb 0ffh,0ffh,014h,068h	; 6941
; _ _
	defb 0ffh,0ffh,020h,068h	; 6945
; _ _
	defb 0ffh,0ffh,026h,068h	; 6949
; _ _
	defb 0ffh,0ffh,030h,068h	; 694d
; _ _
	defb 0ffh,0ffh,03ah,068h	; 6951
; _ _
	defb 0ffh,0ffh,040h,068h	; 6955
; _ _
	defb 0ffh,0ffh,049h,068h	; 6959
; _ _
	defb 0ffh,0ffh,055h,068h	; 695d
; _ _
	defb 0ffh,0ffh,061h,068h	; 6961
; _ _
	defb 0ffh,0ffh,068h,068h	; 6965
; _ _
	defb 0ffh,0ffh,06fh,068h	; 6969
; _ _
	defb 0ffh,0ffh,077h,068h	; 696d
; _ _
	defb 0ffh,0ffh,07fh,068h	; 6971
; _ _
	defb 0ffh,0ffh,08fh,068h	; 6975
; _ _
	defb 0ffh,0ffh,096h,068h	; 6979
; _ _
	defb 0ffh,0ffh,09dh,068h	; 697d
; _ _
	defb 0ffh,0ffh,0a4h,068h	; 6981
; _ _
	defb 0ffh,0ffh,0abh,068h	; 6985
; _ _
	defb 0ffh,0ffh,0b8h,068h	; 6989
; _ _
	defb 0ffh,0ffh,0c6h,068h	; 698d
; _ _
	defb 0ffh,0ffh,0d0h,068h	; 6991
; _ _
	defb 0ffh,0ffh,0deh,068h	; 6995
; _ _
	defb 0ffh,0ffh,0e8h,068h	; 6999
; _ _
	defb 0ffh,0ffh,0f0h,068h	; 699d
; _ _
	defb 0ffh,0ffh,0f5h,068h	; 69a1
; _ _
	defb 0ffh,0ffh,006h,069h	; 69a5
; _ _
	defb 0ffh,0ffh,00eh,069h	; 69a9
; _ _
	defb 0ffh,0ffh,017h,069h	; 69ad
; _ _
	defb 0ffh,0ffh,01fh,069h	; 69b1
; _ _
	defb 0ffh,0ffh,02ah,069h	; 69b5
; fin del proceso 17
	defb 000h,000h	; 69b9
; 18, _ _: CLEAR 2; ISAT 21,3; ISAT 22,3; ISAT 24,3; ISAT 23,3; SET 2
	defb 030h,002h,037h,015h,003h,037h,016h,003h,037h,018h,003h,037h,017h,003h,02fh,002h	; 69bb
	defb 0ffh	; 69cb
; 18, _ _: NOTZERO 2; ZERO 138; SET 138; MESSAGE 147
	defb 00ch,002h,00bh,08ah,02fh,08ah,026h,093h,0ffh	; 69cc
; 18, _ _: ZERO 2; NOTZERO 138; CLEAR 138; MESSAGE 148
	defb 00bh,002h,00ch,08ah,030h,08ah,026h,094h,0ffh	; 69d5
; 18, _ _: NOTZERO 137; CLEAR 137; NOUN2 112; AT 24; MESSAGE 142
	defb 00ch,089h,030h,089h,045h,070h,000h,018h,026h,08eh,0ffh	; 69de
; 18, _ _: EQ 122,2; MINUS 122,1; MESSAGE 85; LET 126,5; RESTART
	defb 00dh,07ah,002h,032h,07ah,001h,026h,055h,033h,07eh,005h,075h,0ffh	; 69e9
; 18, _ _: NOTEQ 122,1; MINUS 122,1; EQ 122,6; MESSAGE 84
	defb 04fh,07ah,001h,032h,07ah,001h,00dh,07ah,006h,026h,054h,0ffh	; 69f6
; 18, _ _: NOTZERO 127; MINUS 127,1; ZERO 127; MESSAGE 107
	defb 00ch,07fh,032h,07fh,001h,00bh,07fh,026h,06bh,0ffh	; 6a02
; 18, _ _: NOTEQ 129,1; SKIP 4
	defb 04fh,081h,001h,074h,004h,0ffh	; 6a0c
; 18, _ _: ISAT 14,22; SKIP 3
	defb 037h,00eh,016h,074h,003h,0ffh	; 6a12
; 18, _ _: SET 129; AT 22; MESSAGE 114; GOTO 1; RESTART
	defb 02fh,081h,000h,016h,026h,072h,025h,001h,075h,0ffh	; 6a18
; 18, _ _: AT 23; MESSAGE 115
	defb 000h,017h,026h,073h,0ffh	; 6a22
; 18, _ _: AT 28; MESSAGE 115
	defb 000h,01ch,026h,073h,0ffh	; 6a27
; 18, _ _: AT 22; ZERO 129; LET 129,1; MESSAGE 113; PRESENT 14; MESSAGE 117
	defb 000h,016h,00bh,081h,033h,081h,001h,026h,071h,004h,00eh,026h,075h,0ffh	; 6a2c
; 18, _ _: NOTZERO 129; AT 16; MESSAGE 116; CLEAR 129
	defb 00ch,081h,000h,010h,026h,074h,030h,081h,0ffh	; 6a3a
; 18, _ _: AT @140; PLUS 150,1; LET 2,161; ADD 150,2; MESSAGE @2; EQ 150,4; GOTO 1; RESTART
	defb 080h,08ch,031h,096h,001h,033h,002h,0a1h,047h,096h,002h,0a6h,002h,00dh,096h,004h	; 6a43
	defb 025h,001h,075h,0ffh	; 6a53
; 18, _ _: NOTAT @140; NOTZERO 150; CLEAR 150; MESSAGE 172
	defb 081h,08ch,00ch,096h,030h,096h,026h,0ach,0ffh	; 6a57
; 18, _ _: NOTZERO 147; AT @146; NOTSAME 140,146; SYSMESS 85; SYSMESS 91
	defb 00ch,093h,080h,092h,050h,08ch,092h,036h,055h,036h,05bh,0ffh	; 6a60
; 18, _ _: NOTZERO 147; NOTAT @140; COPYFF 146,140; COPYFF 147,146; COPYFF 38,147
	defb 00ch,093h,081h,08ch,07dh,092h,08ch,07dh,093h,092h,07dh,026h,093h,0ffh	; 6a6c
; 18, _ _: NOTZERO 149; AT @148; NOTSAME 141,148; SYSMESS 86; SYSMESS 91
	defb 00ch,095h,080h,094h,050h,08dh,094h,036h,056h,036h,05bh,0ffh	; 6a7a
; 18, _ _: NOTZERO 149; NOTAT @141; COPYFF 148,141; COPYFF 149,148; COPYFF 38,149; NOTZERO 152; COPYFF 38,141
	defb 00ch,095h,081h,08dh,07dh,094h,08dh,07dh,095h,094h,07dh,026h,095h,00ch,098h,07dh	; 6a86
	defb 026h,08dh,0ffh	; 6a96
; 18, _ _: SETCO 15; SAME 54,140; PUTO 5; CLEAR 147; AT @140; MESSAGE 166
	defb 038h,00fh,04ch,036h,08ch,066h,005h,030h,093h,080h,08ch,026h,0a6h,0ffh	; 6a99
; 18, _ _: EQ 140,46; PLUS 151,1; EQ 151,4; AT @140; MESSAGE 169
	defb 00dh,08ch,02eh,031h,097h,001h,00dh,097h,004h,080h,08ch,026h,0a9h,0ffh	; 6aa7
; 18, _ _: NOTEQ 140,46; LT 151,4; CLEAR 151
	defb 04fh,08ch,02eh,00fh,097h,004h,030h,097h,0ffh	; 6ab5
; 18, EMPUJ SOL: AT 43; EQ 139,43; NOTZERO 152; MESSAGE 177; LET 139,44; SKIP 1
	defb 000h,02bh,00dh,08bh,02bh,00ch,098h,026h,0b1h,033h,08bh,02ch,074h,001h,0ffh	; 6abe
; 18, _ _: NOTZERO 152; AT @141; NOTEQ 33,85; NOTEQ 33,47; NOTEQ 33,46; NOTEQ 33,50; SYSMESS 86; MESSAGE 176
	defb 00ch,098h,080h,08dh,04fh,021h,055h,04fh,021h,02fh,04fh,021h,02eh,04fh,021h,032h	; 6acd
	defb 036h,056h,026h,0b0h,0ffh	; 6add
; 18, _ _: SAME 141,140; ISAT 15,5; SETCO 15; PUTO @140
	defb 04ch,08dh,08ch,037h,00fh,005h,038h,00fh,0e6h,08ch,0ffh	; 6ae2
; 18, _ _: SAME 141,140; NOTZERO 140; SET 140; CLEAR 147; AT @141; MESSAGE 173
	defb 04ch,08dh,08ch,00ch,08ch,02fh,08ch,030h,093h,080h,08dh,026h,0adh,0ffh	; 6aed
; 18, _ _: EQ 141,46; GT 151,3; ZERO 152; SET 152; CLEAR 149; PLACE 25,46; AT @141; SYSMESS 86; MESSAGE 175
	defb 00dh,08dh,02eh,00eh,097h,003h,00bh,098h,02fh,098h,030h,095h,02eh,019h,02eh,080h	; 6afb
	defb 08dh,036h,056h,026h,0afh,0ffh	; 6b0b
; 18, _ _: AT @140; ZERO 147; CARRIED 15; COPYFF 38,147; COPYFF 38,146; MESSAGE 160
	defb 080h,08ch,00bh,093h,008h,00fh,07dh,026h,093h,07dh,026h,092h,026h,0a0h,0ffh	; 6b11
; 18, _ _: AT @141; ZERO 149; COPYFF 38,149; COPYFF 38,148; MESSAGE 160
	defb 080h,08dh,00bh,095h,07dh,026h,095h,07dh,026h,094h,026h,0a0h,0ffh	; 6b20
; 18, _ _: AT @141; ZERO 155; ZERO 152; CHANCE 20; MESSAGE 174; END
	defb 080h,08dh,00bh,09bh,00bh,098h,00ah,014h,026h,0aeh,015h,0ffh	; 6b2d
; 18, _ _: EQ 142,60; ZERO 156; CHANCE 20; PROCESS 21
	defb 00dh,08eh,03ch,00bh,09ch,00ah,014h,04bh,015h,0ffh	; 6b39
; 18, _ _: NOTAT 62; CLEAR 160; SKIP 3
	defb 001h,03eh,030h,0a0h,074h,003h,0ffh	; 6b43
; 18, _ _: WORN 31; CLEAR 160; SKIP 2
	defb 006h,01fh,030h,0a0h,074h,002h,0ffh	; 6b4a
; 18, _ _: NOTZERO 160; MESSAGE 210; GOTO 1; RESTART
	defb 00ch,0a0h,026h,0d2h,025h,001h,075h,0ffh	; 6b51
; 18, _ _: MESSAGE 209; SET 160
	defb 026h,0d1h,02fh,0a0h,0ffh	; 6b59
; 18, _ _: AT 63; PRESENT 30; DESTROY 30; MESSAGE 212
	defb 000h,03fh,004h,01eh,02bh,01eh,026h,0d4h,0ffh	; 6b5e
; 18, _ _: AT 63; PRESENT 31; DESTROY 31; MESSAGE 212
	defb 000h,03fh,004h,01fh,02bh,01fh,026h,0d4h,0ffh	; 6b67
; 18, _ _: AT @144; CHANCE 30; SYSMESS 89; SYSMESS 4; MES 214; SYSMESS 69
	defb 080h,090h,00ah,01eh,036h,059h,036h,004h,04dh,0d6h,036h,045h,0ffh	; 6b70
; 18, _ _: ISAT 11,72; MES 233; LET 2,234; NOTZERO 162; LET 2,235
	defb 037h,00bh,048h,04dh,0e9h,033h,002h,0eah,00ch,0a2h,033h,002h,0ebh,0ffh	; 6b7d
; 18, _ _: ISAT 11,72; MESSAGE @2; DESTROY 11; NOTZERO 162; SET 163
	defb 037h,00bh,048h,0a6h,002h,02bh,00bh,00ch,0a2h,02fh,0a3h,0ffh	; 6b8b
; 18, _ _: AT 63; NOTWORN 35; MESSAGE 198; GOTO 1; RESTART
	defb 000h,03fh,007h,023h,026h,0c6h,025h,001h,075h,0ffh	; 6b97
; 18, _ _: AT 71; ISAT 36,255; DESTROY 36; SET 164; MESSAGE 241
	defb 000h,047h,037h,024h,0ffh,02bh,024h,02fh,0a4h,026h,0f1h,0ffh	; 6ba1
; 18, _ _: AT 71; SETCO 36; PROCESS 13; ISDONE; ISAT @2,255; DESTROY 36; SET 164; MESSAGE 241
	defb 000h,047h,038h,024h,04bh,00dh,072h,0b7h,002h,0ffh,02bh,024h,02fh,0a4h,026h,0f1h	; 6bad
	defb 0ffh	; 6bbd
; 18, _ _: AT 71; NOTEQ 164,255; LET 2,236; ADD 164,2; MESSAGE @2; PLUS 164,1; EQ 164,4; GOTO 1; RESTART
	defb 000h,047h,04fh,0a4h,0ffh,033h,002h,0ech,047h,0a4h,002h,0a6h,002h,031h,0a4h,001h	; 6bbe
	defb 00dh,0a4h,004h,025h,001h,075h,0ffh	; 6bce
; 18, _ _: NOTAT 71; NOTEQ 164,255; MINUS 164,1
	defb 001h,047h,04fh,0a4h,0ffh,032h,0a4h,001h,0ffh	; 6bd5
; 18, _ _: SETCO 11; COPYFF 54,2; SETCO 20; NOTSAME 54,2; CLEAR 131
	defb 038h,00bh,07dh,036h,002h,038h,014h,050h,036h,002h,030h,083h,0ffh	; 6bde
; 18, _ _: ISAT 9,0; GT 122,1; MINUS 126,1
	defb 037h,009h,000h,00eh,07ah,001h,032h,07eh,001h,0ffh	; 6beb
; 18, _ _: ISNOTAT 9,0; ZERO 123; SET 123; MESSAGE 92
	defb 058h,009h,000h,00bh,07bh,02fh,07bh,026h,05ch,0ffh	; 6bf5
; 18, _ _: ISNOTAT 9,0; LT 126,5; PLUS 126,1
	defb 058h,009h,000h,00fh,07eh,005h,031h,07eh,001h,0ffh	; 6bff
; 18, _ _: NOTZERO 124; ISNOTAT 12,5; SWAP 12,11
	defb 00ch,07ch,058h,00ch,005h,02dh,00ch,00bh,0ffh	; 6c09
; 18, _ _: ISAT 12,0; GT 122,1; SWAP 12,11
	defb 037h,00ch,000h,00eh,07ah,001h,02dh,00ch,00bh,0ffh	; 6c12
; 18, _ _: CLEAR 2; ISAT 11,0; GT 122,1; SET 2
	defb 030h,002h,037h,00bh,000h,00eh,07ah,001h,02fh,002h,0ffh	; 6c1c
; 18, _ _: NOTZERO 2; EQ 125,255; CLEAR 125; MESSAGE 99
	defb 00ch,002h,00dh,07dh,0ffh,030h,07dh,026h,063h,0ffh	; 6c27
; 18, _ _: NOTZERO 2; LT 124,10; LET 124,10; MESSAGE 96
	defb 00ch,002h,00fh,07ch,00ah,033h,07ch,00ah,026h,060h,0ffh	; 6c31
; 18, _ _: NOTEQ 125,255; NOTZERO 124; ZERO 2; MINUS 124,1; MESSAGE 97; ZERO 124; SWAP 12,11; PRESENT 12; MESSAGE 98; LT 122,2; RESTART
	defb 04fh,07dh,0ffh,00ch,07ch,00bh,002h,032h,07ch,001h,026h,061h,00bh,07ch,02dh,00ch	; 6c3c
	defb 00bh,004h,00ch,026h,062h,00fh,07ah,002h,075h,0ffh	; 6c4c

; ----- proceso 18: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_18:
; _ _
	defb 0ffh,0ffh,0bbh,069h	; 6c56
; _ _
	defb 0ffh,0ffh,0cch,069h	; 6c5a
; _ _
	defb 0ffh,0ffh,0d5h,069h	; 6c5e
; _ _
	defb 0ffh,0ffh,0deh,069h	; 6c62
; _ _
	defb 0ffh,0ffh,0e9h,069h	; 6c66
; _ _
	defb 0ffh,0ffh,0f6h,069h	; 6c6a
; _ _
	defb 0ffh,0ffh,002h,06ah	; 6c6e
; _ _
	defb 0ffh,0ffh,00ch,06ah	; 6c72
; _ _
	defb 0ffh,0ffh,012h,06ah	; 6c76
; _ _
	defb 0ffh,0ffh,018h,06ah	; 6c7a
; _ _
	defb 0ffh,0ffh,022h,06ah	; 6c7e
; _ _
	defb 0ffh,0ffh,027h,06ah	; 6c82
; _ _
	defb 0ffh,0ffh,02ch,06ah	; 6c86
; _ _
	defb 0ffh,0ffh,03ah,06ah	; 6c8a
; _ _
	defb 0ffh,0ffh,043h,06ah	; 6c8e
; _ _
	defb 0ffh,0ffh,057h,06ah	; 6c92
; _ _
	defb 0ffh,0ffh,060h,06ah	; 6c96
; _ _
	defb 0ffh,0ffh,06ch,06ah	; 6c9a
; _ _
	defb 0ffh,0ffh,07ah,06ah	; 6c9e
; _ _
	defb 0ffh,0ffh,086h,06ah	; 6ca2
; _ _
	defb 0ffh,0ffh,099h,06ah	; 6ca6
; _ _
	defb 0ffh,0ffh,0a7h,06ah	; 6caa
; _ _
	defb 0ffh,0ffh,0b5h,06ah	; 6cae
; EMPUJ SOL
	defb 051h,073h,0beh,06ah	; 6cb2
; _ _
	defb 0ffh,0ffh,0cdh,06ah	; 6cb6
; _ _
	defb 0ffh,0ffh,0e2h,06ah	; 6cba
; _ _
	defb 0ffh,0ffh,0edh,06ah	; 6cbe
; _ _
	defb 0ffh,0ffh,0fbh,06ah	; 6cc2
; _ _
	defb 0ffh,0ffh,011h,06bh	; 6cc6
; _ _
	defb 0ffh,0ffh,020h,06bh	; 6cca
; _ _
	defb 0ffh,0ffh,02dh,06bh	; 6cce
; _ _
	defb 0ffh,0ffh,039h,06bh	; 6cd2
; _ _
	defb 0ffh,0ffh,043h,06bh	; 6cd6
; _ _
	defb 0ffh,0ffh,04ah,06bh	; 6cda
; _ _
	defb 0ffh,0ffh,051h,06bh	; 6cde
; _ _
	defb 0ffh,0ffh,059h,06bh	; 6ce2
; _ _
	defb 0ffh,0ffh,05eh,06bh	; 6ce6
; _ _
	defb 0ffh,0ffh,067h,06bh	; 6cea
; _ _
	defb 0ffh,0ffh,070h,06bh	; 6cee
; _ _
	defb 0ffh,0ffh,07dh,06bh	; 6cf2
; _ _
	defb 0ffh,0ffh,08bh,06bh	; 6cf6
; _ _
	defb 0ffh,0ffh,097h,06bh	; 6cfa
; _ _
	defb 0ffh,0ffh,0a1h,06bh	; 6cfe
; _ _
	defb 0ffh,0ffh,0adh,06bh	; 6d02
; _ _
	defb 0ffh,0ffh,0beh,06bh	; 6d06
; _ _
	defb 0ffh,0ffh,0d5h,06bh	; 6d0a
; _ _
	defb 0ffh,0ffh,0deh,06bh	; 6d0e
; _ _
	defb 0ffh,0ffh,0ebh,06bh	; 6d12
; _ _
	defb 0ffh,0ffh,0f5h,06bh	; 6d16
; _ _
	defb 0ffh,0ffh,0ffh,06bh	; 6d1a
; _ _
	defb 0ffh,0ffh,009h,06ch	; 6d1e
; _ _
	defb 0ffh,0ffh,012h,06ch	; 6d22
; _ _
	defb 0ffh,0ffh,01ch,06ch	; 6d26
; _ _
	defb 0ffh,0ffh,027h,06ch	; 6d2a
; _ _
	defb 0ffh,0ffh,031h,06ch	; 6d2e
; _ _
	defb 0ffh,0ffh,03ch,06ch	; 6d32
; fin del proceso 18
	defb 000h,000h	; 6d36
; 19, O _: AT 23; EQ 129,255; DONE
	defb 000h,017h,00dh,081h,0ffh,016h,0ffh	; 6d38
; 19, AR _: AT 28; EQ 129,255; DONE
	defb 000h,01ch,00dh,081h,0ffh,016h,0ffh	; 6d3f
; 19, S _: AT 16; ZERO 133; DONE
	defb 000h,010h,00bh,085h,016h,0ffh	; 6d46
; 19, ENTRA _: AT 16; ZERO 133; DONE
	defb 000h,010h,00bh,085h,016h,0ffh	; 6d4c
; 19, E _: AT 24; ZERO 136; DONE
	defb 000h,018h,00bh,088h,016h,0ffh	; 6d52
; 19, AB _: AT 15; ZERO 138; DONE
	defb 000h,00fh,00bh,08ah,016h,0ffh	; 6d58
; 19, O _: AT 30; LT 139,32; DONE
	defb 000h,01eh,00fh,08bh,020h,016h,0ffh	; 6d5e
; 19, N _: AT 45; NOTEQ 139,44; DONE
	defb 000h,02dh,04fh,08bh,02ch,016h,0ffh	; 6d65
; 19, S _: AT 60; NOTEQ 142,255; DONE
	defb 000h,03ch,04fh,08eh,0ffh,016h,0ffh	; 6d6c
; 19, N _: AT 73; ZERO 163; DONE
	defb 000h,049h,00bh,0a3h,016h,0ffh	; 6d73
; 19, ENTRA _: AT 73; ZERO 163; DONE
	defb 000h,049h,00bh,0a3h,016h,0ffh	; 6d79

; ----- proceso 19: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_19:
; O _
	defb 004h,0ffh,038h,06dh	; 6d7f
; AR _
	defb 009h,0ffh,03fh,06dh	; 6d83
; S _
	defb 002h,0ffh,046h,06dh	; 6d87
; ENTRA _
	defb 00bh,0ffh,04ch,06dh	; 6d8b
; E _
	defb 003h,0ffh,052h,06dh	; 6d8f
; AB _
	defb 00ah,0ffh,058h,06dh	; 6d93
; O _
	defb 004h,0ffh,05eh,06dh	; 6d97
; N _
	defb 001h,0ffh,065h,06dh	; 6d9b
; S _
	defb 002h,0ffh,06ch,06dh	; 6d9f
; N _
	defb 001h,0ffh,073h,06dh	; 6da3
; ENTRA _
	defb 00bh,0ffh,079h,06dh	; 6da7
; fin del proceso 19
	defb 000h,000h	; 6dab
; 20, AGARR ALFOM: CLEAR 134; NOTZERO 135; CLEAR 135; MESSAGE 135; CREATE 8
	defb 030h,086h,00ch,087h,030h,087h,026h,087h,02ch,008h,0ffh	; 6dad
; 20, AGARR CACHI: EQ 136,255; CLEAR 136; MESSAGE 141
	defb 00dh,088h,0ffh,030h,088h,026h,08dh,0ffh	; 6db8

; ----- proceso 20: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_20:
; AGARR ALFOM
	defb 04bh,03eh,0adh,06dh	; 6dc0
; AGARR CACHI
	defb 04bh,03bh,0b8h,06dh	; 6dc4
; fin del proceso 20
	defb 000h,000h	; 6dc8
; 21, _ _: AT 60; SETCO 2; COPYFF 54,2; CARRIED 2; CREATE 2
	defb 000h,03ch,038h,002h,07dh,036h,002h,008h,002h,02ch,002h,0ffh	; 6dca
; 21, _ _: AT 60; SYSMESS 87; MES 191; ISAT 28,255; MES 192
	defb 000h,03ch,036h,057h,04dh,0bfh,037h,01ch,0ffh,04dh,0c0h,0ffh	; 6dd6
; 21, _ _: ISAT 2,60; ISAT 28,2; NOTZERO 157; DESTROY 28; SET 142; AT 60; MES 193; MESSAGE 196; SETCO 2; PUTO @2; DONE
	defb 037h,002h,03ch,037h,01ch,002h,00ch,09dh,02bh,01ch,02fh,08eh,000h,03ch,04dh,0c1h	; 6de2
	defb 026h,0c4h,038h,002h,0e6h,002h,016h,0ffh	; 6df2
; 21, _ _: NOTAT 60; EQ 142,255; MESSAGE 197
	defb 001h,03ch,00dh,08eh,0ffh,026h,0c5h,0ffh	; 6dfa
; 21, _ _: ISAT 2,60; ISAT 28,2; DESTROY 28; AT 60; MES 193; ISAT 27,2; MES 194
	defb 037h,002h,03ch,037h,01ch,002h,02bh,01ch,000h,03ch,04dh,0c1h,037h,01bh,002h,04dh	; 6e02
	defb 0c2h,0ffh	; 6e12
; 21, _ _: AT @142; MES 195; GOTO 1; RESTART
	defb 080h,08eh,04dh,0c3h,025h,001h,075h,0ffh	; 6e14

; ----- proceso 21: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_21:
; _ _
	defb 0ffh,0ffh,0cah,06dh	; 6e1c
; _ _
	defb 0ffh,0ffh,0d6h,06dh	; 6e20
; _ _
	defb 0ffh,0ffh,0e2h,06dh	; 6e24
; _ _
	defb 0ffh,0ffh,0fah,06dh	; 6e28
; _ _
	defb 0ffh,0ffh,002h,06eh	; 6e2c
; _ _
	defb 0ffh,0ffh,014h,06eh	; 6e30
; fin del proceso 21
	defb 000h,000h	; 6e34
; 22, _ _: COPYFF 34,2; PARSE 1
	defb 07dh,022h,002h,049h,001h,0ffh	; 6e36
; 22, _ _: COPYFF 2,44; WHATO
	defb 07dh,002h,02ch,064h,0ffh	; 6e3c
; 22, TEN _: SYNONYM 66,255; DONE
	defb 024h,042h,0ffh,016h,0ffh	; 6e41
; 22, _ _: NOTDONE
	defb 067h,0ffh	; 6e46

; ----- proceso 22: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_22:
; _ _
	defb 0ffh,0ffh,036h,06eh	; 6e48
; _ _
	defb 0ffh,0ffh,03ch,06eh	; 6e4c
; TEN _
	defb 03dh,0ffh,041h,06eh	; 6e50
; _ _
	defb 0ffh,0ffh,046h,06eh	; 6e54
; fin del proceso 22
	defb 000h,000h	; 6e58
; 23, HACER BOLIT: CARRIED 31; SYSMESS 25; DONE
	defb 008h,01fh,036h,019h,016h,0ffh	; 6e5a
; 23, _ _: CARRIED 31; DONE
	defb 008h,01fh,016h,0ffh	; 6e60
; 23, _ _: CARRIED 30; MESSAGE 204; SWAP 30,31; DONE
	defb 008h,01eh,026h,0cch,02dh,01eh,01fh,016h,0ffh	; 6e64

; ----- proceso 23: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_23:
; HACER BOLIT
	defb 057h,048h,05ah,06eh	; 6e6d
; _ _
	defb 0ffh,0ffh,060h,06eh	; 6e71
; _ _
	defb 0ffh,0ffh,064h,06eh	; 6e75
; fin del proceso 23
	defb 000h,000h	; 6e79
; 24, _ _: AT 21; CARRIED 11; ZERO 125; DONE
	defb 000h,015h,008h,00bh,00bh,07dh,016h,0ffh	; 6e7b
; 24, _ _: ATGT 25; ATLT 30; DESC 26; DONE
	defb 002h,019h,003h,01eh,013h,01ah,016h,0ffh	; 6e83
; 24, _ _: AT 44; EQ 139,44; MES 158; DONE
	defb 000h,02ch,00dh,08bh,02ch,04dh,09eh,016h,0ffh	; 6e8b
; 24, _ _: AT 45; EQ 139,44; MES 181; DONE
	defb 000h,02dh,00dh,08bh,02ch,04dh,0b5h,016h,0ffh	; 6e94
; 24, _ _: AT 46; NOTEQ 139,44; LT 151,4; MES 170; DONE
	defb 000h,02eh,04fh,08bh,02ch,00fh,097h,004h,04dh,0aah,016h,0ffh	; 6e9d
; 24, _ _: AT 46; NOTEQ 139,44; GT 151,3; MES 171; DONE
	defb 000h,02eh,04fh,08bh,02ch,00eh,097h,003h,04dh,0abh,016h,0ffh	; 6ea9
; 24, _ _: ATGT 49; ATLT 52; DESC 49
	defb 002h,031h,003h,034h,013h,031h,0ffh	; 6eb5
; 24, _ _: ATGT 53; ATLT 56; DESC 53
	defb 002h,035h,003h,038h,013h,035h,0ffh	; 6ebc
; 24, _ _: DESC @38
	defb 093h,026h,0ffh	; 6ec3

; ----- proceso 24: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_24:
; _ _
	defb 0ffh,0ffh,07bh,06eh	; 6ec6
; _ _
	defb 0ffh,0ffh,083h,06eh	; 6eca
; _ _
	defb 0ffh,0ffh,08bh,06eh	; 6ece
; _ _
	defb 0ffh,0ffh,094h,06eh	; 6ed2
; _ _
	defb 0ffh,0ffh,09dh,06eh	; 6ed6
; _ _
	defb 0ffh,0ffh,0a9h,06eh	; 6eda
; _ _
	defb 0ffh,0ffh,0b5h,06eh	; 6ede
; _ _
	defb 0ffh,0ffh,0bch,06eh	; 6ee2
; _ _
	defb 0ffh,0ffh,0c3h,06eh	; 6ee6
; fin del proceso 24
	defb 000h,000h	; 6eea
; 25, _ _: ATGT 33; ATLT 49; LET 2,5
	defb 002h,021h,003h,031h,033h,002h,005h,0ffh	; 6eec
; 25, _ _: ATGT 48; ATLT 53; LET 2,2
	defb 002h,030h,003h,035h,033h,002h,002h,0ffh	; 6ef4
; 25, _ _: ATGT 66; ATLT 69; LET 2,9
	defb 002h,042h,003h,045h,033h,002h,009h,0ffh	; 6efc
; 25, _ _: ATGT 71; LET 2,6
	defb 002h,047h,033h,002h,006h,0ffh	; 6f04

; ----- proceso 25: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_25:
; _ _
	defb 0ffh,0ffh,0ech,06eh	; 6f0a
; _ _
	defb 0ffh,0ffh,0f4h,06eh	; 6f0e
; _ _
	defb 0ffh,0ffh,0fch,06eh	; 6f12
; _ _
	defb 0ffh,0ffh,004h,06fh	; 6f16
; fin del proceso 25
	defb 000h,000h	; 6f1a
; 26, AGARR _: ABSENT @51; ISNOTAT @51,252; SYSMESS 99; DONE
	defb 085h,033h,0d8h,033h,0fch,036h,063h,016h,0ffh	; 6f1c
; 26, AGARR _: ISAT @51,252; CREATE @51; NOTDONE
	defb 0b7h,033h,0fch,0ach,033h,067h,0ffh	; 6f25

; ----- proceso 26: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_26:
; AGARR _
	defb 04bh,0ffh,01ch,06fh	; 6f2c
; AGARR _
	defb 04bh,0ffh,025h,06fh	; 6f30
; fin del proceso 26
	defb 000h,000h	; 6f34
; 27, _ _: GT 2,14; LT 2,22; MINUS 2,15; LET 3,140; ADD 2,3; COPYFF @3,2; NOTAT @2; SYSMESS 70; NOTDONE
	defb 00eh,002h,00eh,00fh,002h,016h,032h,002h,00fh,033h,003h,08ch,047h,002h,003h,0fdh	; 6f36
	defb 003h,002h,081h,002h,036h,046h,067h,0ffh	; 6f46
; 27, _ _: DONE
	defb 016h,0ffh	; 6f4e

; ----- proceso 27: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_27:
; _ _
	defb 0ffh,0ffh,036h,06fh	; 6f50
; _ _
	defb 0ffh,0ffh,04eh,06fh	; 6f54
; fin del proceso 27
	defb 000h,000h	; 6f58
; 28, _ _: NOTZERO 165; DONE
	defb 00ch,0a5h,016h,0ffh	; 6f5a
; 28, _ _: COPYFF 63,19; WINDOW 7; WINAT 0,0; WINSIZE 100,100; CLS; MESSAGE 243; NEWTEXT
	defb 07dh,03fh,013h,04eh,007h,052h,000h,000h,06bh,064h,064h,01dh,026h,0f3h,05ch,0ffh	; 6f5e
; 28, _ _: PARSE 0
	defb 049h,000h,0ffh	; 6f6e
; 28, ACABA _: SYSMESS 18; QUIT; END
	defb 036h,012h,014h,015h,0ffh	; 6f71
; 28, ACABA _: WINDOW @19; REDO
	defb 0ceh,013h,06ch,0ffh	; 6f76
; 28, RICO PAPAS: SET 165; NEWTEXT; WINDOW @19; DONE
	defb 02fh,0a5h,05ch,0ceh,013h,016h,0ffh	; 6f7a
; 28, _ _: NEWLINE; MESSAGE 244; ANYKEY; WINDOW @19; REDO
	defb 034h,026h,0f4h,018h,0ceh,013h,06ch,0ffh	; 6f81

; ----- proceso 28: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_28:
; _ _
	defb 0ffh,0ffh,05ah,06fh	; 6f89
; _ _
	defb 0ffh,0ffh,05eh,06fh	; 6f8d
; _ _
	defb 0ffh,0ffh,06eh,06fh	; 6f91
; ACABA _
	defb 02bh,0ffh,071h,06fh	; 6f95
; ACABA _
	defb 02bh,0ffh,076h,06fh	; 6f99
; RICO PAPAS
	defb 05ch,09ch,07ah,06fh	; 6f9d
; _ _
	defb 0ffh,0ffh,081h,06fh	; 6fa1
; fin del proceso 28
	defb 000h,000h	; 6fa5

; ===== LOS PROCESOS =====
DATA_procesos:
; donde empieza cada uno
	defw 054e5h,05830h,05a11h,05a41h,05a6ch,05a91h,05ab6h,05b2fh	; 6fa7
	defw 05b7eh,05ba8h,05bc4h,05bd0h,05be8h,05c0eh,05c37h,05c51h	; 6fb7
	defw 063f3h,06931h,06c56h,06d7fh,06dc0h,06e1ch,06e48h,06e6dh	; 6fc7
	defw 06ec6h,06f0ah,06f2ch,06f50h,06f89h	; 6fd7
