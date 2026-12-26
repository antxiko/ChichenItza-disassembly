; ==========================================================================
; CHICHEN ITZA - MSX (Dinamic) - la base de datos de la primera parte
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
; cuantos hay: objetos 73, localidades 57, mensajes 239, mensajes del sistema 241 y procesos 36
	defb 049h,039h,0efh,0f1h,024h	; 0103
; donde esta: letras
	defw 00c62h	; 0108
; donde esta: procesos
	defw 08120h	; 010a
; donde esta: textos de objetos
	defw 051cdh	; 010c
; donde esta: textos de localidades
	defw 05eedh	; 010e
; donde esta: textos de mensajes
	defw 04bcbh	; 0110
; donde esta: textos de sistema
	defw 01c2ch	; 0112
; donde esta: conexiones
	defw 06066h	; 0114
; donde esta: vocabulario
	defw 0019bh	; 0116
; donde esta: donde
	defw 06245h	; 0118
; donde esta: nombres
	defw 060d8h	; 011a
; donde esta: pesos
	defw 0616ah	; 011c
; donde esta: extra
	defw 061b3h	; 011e
; donde esta: el final
	defw 08168h	; 0120
DATA_rutinas_de_fuera:
; la rutina de la orden EXTERN: 0x018F, aqui mismo
	defw 0018fh	; 0122
; la de la orden SFX: no la trae
	defw 00000h	; 0124
; la de las interrupciones: no la trae
	defw 00000h	; 0126
; y sitio para diez direcciones mas, sin usar
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; 0128
	defw 00000h,00000h	; 0138
DATA_marcas_del_principio:
; Lo que copia la rutina de fuera a las marcas, de la 131 a la 213, al empezar: los liquidos de cada recipiente (la cantidad, cual es y cuanto cabe)
; y, de cada aparicion, el sitio, lo que pide y lo que da
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh	; 013c
	defb 01eh,050h,000h,000h,000h,000h,000h,000h	; 0144
	defb 000h,040h,03fh,041h,041h,000h,03ch,01eh	; 014c
	defb 01eh,01eh,03ch,00ah,0ffh,0ffh,01eh,050h	; 0154
	defb 01eh,000h,000h,000h,000h,000h,001h,000h	; 015c
	defb 001h,014h,01fh,022h,02dh,025h,000h,034h	; 0164
	defb 000h,01ch,01dh,01eh,01fh,020h,000h,000h	; 016c
	defb 000h,016h,020h,023h,02eh,026h,01dh,035h	; 0174
	defb 037h,043h,02fh,02ch,036h,013h,038h,032h	; 017c
	defb 03ch,01bh,016h,000h,037h,003h,000h,033h	; 0184
	defb 03dh,0ffh,0ffh	; 018c

; ===== LA RUTINA QUE LLAMA EXTERN: con EXTERN 131, HL trae la direccion de la marca 131 =====
DATA_rutina_externa:
; push bc; ex de,hl; ld bc,83; ld hl,DATA_marcas_del_principio; ldir; pop bc; ret
	defb 0c5h,0ebh,001h,053h,000h,021h,03ch,001h,0edh,0b0h,0c1h,0c9h	; 018f

; ===== EL VOCABULARIO: cinco letras (al reves de bits), numero y clase =====
DATA_vocabulario:
; áRBOL: nombre 140
	defb 0eah,0adh,0bdh,0b0h,0b3h,08ch,002h	; 019b
; óNICE: nombre 83
	defb 0e7h,0b1h,0b6h,0bch,0bah,053h,002h	; 01a2
; 0: nombre 151
	defb 0cfh,0dfh,0dfh,0dfh,0dfh,097h,002h	; 01a9
; 1: nombre 152
	defb 0ceh,0dfh,0dfh,0dfh,0dfh,098h,002h	; 01b0
; 2: nombre 153
	defb 0cdh,0dfh,0dfh,0dfh,0dfh,099h,002h	; 01b7
; 3: nombre 154
	defb 0cch,0dfh,0dfh,0dfh,0dfh,09ah,002h	; 01be
; 4: nombre 155
	defb 0cbh,0dfh,0dfh,0dfh,0dfh,09bh,002h	; 01c5
; 5: nombre 156
	defb 0cah,0dfh,0dfh,0dfh,0dfh,09ch,002h	; 01cc
; 6: nombre 157
	defb 0c9h,0dfh,0dfh,0dfh,0dfh,09dh,002h	; 01d3
; 7: nombre 158
	defb 0c8h,0dfh,0dfh,0dfh,0dfh,09eh,002h	; 01da
; 8: nombre 159
	defb 0c7h,0dfh,0dfh,0dfh,0dfh,09fh,002h	; 01e1
; 9: nombre 160
	defb 0c6h,0dfh,0dfh,0dfh,0dfh,0a0h,002h	; 01e8
; AB: nombre 10
	defb 0beh,0bdh,0dfh,0dfh,0dfh,00ah,002h	; 01ef
; ABAJO: nombre 10
	defb 0beh,0bdh,0beh,0b5h,0b0h,00ah,002h	; 01f6
; ABAND: adjetivo 57
	defb 0beh,0bdh,0beh,0b1h,0bbh,039h,003h	; 01fd
; ABEJA: nombre 176
	defb 0beh,0bdh,0bah,0b5h,0beh,0b0h,002h	; 0204
; ABRE: verbo 90
	defb 0beh,0bdh,0adh,0bah,0dfh,05ah,000h	; 020b
; ABREL: verbo 90
	defb 0beh,0bdh,0adh,0bah,0b3h,05ah,000h	; 0212
; ABRIR: verbo 90
	defb 0beh,0bdh,0adh,0b6h,0adh,05ah,000h	; 0219
; ABRO: verbo 90
	defb 0beh,0bdh,0adh,0b0h,0dfh,05ah,000h	; 0220
; ACABA: verbo 43
	defb 0beh,0bch,0beh,0bdh,0beh,02bh,000h	; 0227
; ACABO: verbo 43
	defb 0beh,0bch,0beh,0bdh,0b0h,02bh,000h	; 022e
; ACEIT: nombre 114
	defb 0beh,0bch,0bah,0b6h,0abh,072h,002h	; 0235
; AGARR: verbo 75
	defb 0beh,0b8h,0beh,0adh,0adh,04bh,000h	; 023c
; AGUA: nombre 111
	defb 0beh,0b8h,0aah,0beh,0dfh,06fh,002h	; 0243
; AGUAM: nombre 120
	defb 0beh,0b8h,0aah,0beh,0b2h,078h,002h	; 024a
; AKAB: nombre 166
	defb 0beh,0b4h,0beh,0bdh,0dfh,0a6h,002h	; 0251
; ALTAR: nombre 55
	defb 0beh,0b3h,0abh,0beh,0adh,037h,002h	; 0258
; AMARI: adjetivo 52
	defb 0beh,0b2h,0beh,0adh,0b6h,034h,003h	; 025f
; AMPOL: nombre 73
	defb 0beh,0b2h,0afh,0b0h,0b3h,049h,002h	; 0266
; ANILL: nombre 80
	defb 0beh,0b1h,0b6h,0b3h,0b3h,050h,002h	; 026d
; APAGA: verbo 94
	defb 0beh,0afh,0beh,0b8h,0beh,05eh,000h	; 0274
; APAGO: verbo 94
	defb 0beh,0afh,0beh,0b8h,0b0h,05eh,000h	; 027b
; AR: nombre 9
	defb 0beh,0adh,0dfh,0dfh,0dfh,009h,002h	; 0282
; ARAÑA: nombre 74
	defb 0beh,0adh,0beh,0e4h,0beh,04ah,002h	; 0289
; ARANA: nombre 74
	defb 0beh,0adh,0beh,0b1h,0beh,04ah,002h	; 0290
; ARBOL: nombre 140
	defb 0beh,0adh,0bdh,0b0h,0b3h,08ch,002h	; 0297
; ARBUS: nombre 140
	defb 0beh,0adh,0bdh,0aah,0ach,08ch,002h	; 029e
; ARRAN: verbo 64
	defb 0beh,0adh,0adh,0beh,0b1h,040h,000h	; 02a5
; ARRIB: nombre 9
	defb 0beh,0adh,0adh,0b6h,0bdh,009h,002h	; 02ac
; ARROJ: verbo 77
	defb 0beh,0adh,0adh,0b0h,0b5h,04dh,000h	; 02b3
; BéBET: verbo 69
	defb 0bdh,0e9h,0bdh,0bah,0abh,045h,000h	; 02ba
; BAJA: nombre 10
	defb 0bdh,0beh,0b5h,0beh,0dfh,00ah,002h	; 02c1
; BAJAR: nombre 10
	defb 0bdh,0beh,0b5h,0beh,0adh,00ah,002h	; 02c8
; BAJO: nombre 10
	defb 0bdh,0beh,0b5h,0b0h,0dfh,00ah,002h	; 02cf
; BANCA: nombre 52
	defb 0bdh,0beh,0b1h,0bch,0beh,034h,002h	; 02d6
; BEBE: verbo 69
	defb 0bdh,0bah,0bdh,0bah,0dfh,045h,000h	; 02dd
; BEBEL: verbo 69
	defb 0bdh,0bah,0bdh,0bah,0b3h,045h,000h	; 02e4
; BEBER: verbo 69
	defb 0bdh,0bah,0bdh,0bah,0adh,045h,000h	; 02eb
; BEBET: verbo 69
	defb 0bdh,0bah,0bdh,0bah,0abh,045h,000h	; 02f2
; BEBO: verbo 69
	defb 0bdh,0bah,0bdh,0b0h,0dfh,045h,000h	; 02f9
; BELCH: nombre 118
	defb 0bdh,0bah,0b3h,0bch,0b7h,076h,002h	; 0300
; BORLA: nombre 50
	defb 0bdh,0b0h,0adh,0b3h,0beh,032h,002h	; 0307
; BOTóN: nombre 110
	defb 0bdh,0b0h,0abh,0e7h,0b1h,06eh,002h	; 030e
; BOTON: nombre 110
	defb 0bdh,0b0h,0abh,0b0h,0b1h,06eh,002h	; 0315
; BRILL: nombre 86
	defb 0bdh,0adh,0b6h,0b3h,0b3h,056h,002h	; 031c
; CóDIC: nombre 79
	defb 0bch,0e7h,0bbh,0b6h,0bch,04fh,002h	; 0323
; CóMET: verbo 70
	defb 0bch,0e7h,0b2h,0bah,0abh,046h,000h	; 032a
; CACAO: nombre 88
	defb 0bch,0beh,0bch,0beh,0b0h,058h,002h	; 0331
; CACTU: nombre 143
	defb 0bch,0beh,0bch,0abh,0aah,08fh,002h	; 0338
; CALAB: nombre 70
	defb 0bch,0beh,0b3h,0beh,0bdh,046h,002h	; 033f
; CANEL: nombre 89
	defb 0bch,0beh,0b1h,0bah,0b3h,059h,002h	; 0346
; CARBó: nombre 82
	defb 0bch,0beh,0adh,0bdh,0e7h,052h,002h	; 034d
; CARBO: nombre 82
	defb 0bch,0beh,0adh,0bdh,0b0h,052h,002h	; 0354
; CARGA: verbo 86
	defb 0bch,0beh,0adh,0b8h,0beh,056h,000h	; 035b
; CARGO: verbo 86
	defb 0bch,0beh,0adh,0b8h,0b0h,056h,000h	; 0362
; CAUCH: adjetivo 55
	defb 0bch,0beh,0aah,0bch,0b7h,037h,003h	; 0369
; CAZO: nombre 61
	defb 0bch,0beh,0a5h,0b0h,0dfh,03dh,002h	; 0370
; CAZUE: nombre 63
	defb 0bch,0beh,0a5h,0aah,0bah,03fh,002h	; 0377
; CERO: nombre 151
	defb 0bch,0bah,0adh,0b0h,0dfh,097h,002h	; 037e
; CERRA: verbo 91
	defb 0bch,0bah,0adh,0adh,0beh,05bh,000h	; 0385
; CHAC: nombre 142
	defb 0bch,0b7h,0beh,0bch,0dfh,08eh,002h	; 038c
; CHAPA: nombre 150
	defb 0bch,0b7h,0beh,0afh,0beh,096h,002h	; 0393
; CHICH: nombre 117
	defb 0bch,0b7h,0b6h,0bch,0b7h,075h,002h	; 039a
; CHOCO: nombre 109
	defb 0bch,0b7h,0b0h,0bch,0b0h,06dh,002h	; 03a1
; CIERR: verbo 91
	defb 0bch,0b6h,0bah,0adh,0adh,05bh,000h	; 03a8
; CIGAR: nombre 98
	defb 0bch,0b6h,0b8h,0beh,0adh,062h,002h	; 03af
; CILIN: nombre 53
	defb 0bch,0b6h,0b3h,0b6h,0b1h,035h,002h	; 03b6
; CINCO: nombre 156
	defb 0bch,0b6h,0b1h,0bch,0b0h,09ch,002h	; 03bd
; CODIC: nombre 79
	defb 0bch,0b0h,0bbh,0b6h,0bch,04fh,002h	; 03c4
; COGE: verbo 75
	defb 0bch,0b0h,0b8h,0bah,0dfh,04bh,000h	; 03cb
; COGEL: verbo 75
	defb 0bch,0b0h,0b8h,0bah,0b3h,04bh,000h	; 03d2
; COGER: verbo 75
	defb 0bch,0b0h,0b8h,0bah,0adh,04bh,000h	; 03d9
; COJO: verbo 75
	defb 0bch,0b0h,0b5h,0b0h,0dfh,04bh,000h	; 03e0
; COLUM: nombre 171
	defb 0bch,0b0h,0b3h,0aah,0b2h,0abh,002h	; 03e7
; COME: verbo 70
	defb 0bch,0b0h,0b2h,0bah,0dfh,046h,000h	; 03ee
; COMEL: verbo 70
	defb 0bch,0b0h,0b2h,0bah,0b3h,046h,000h	; 03f5
; COMER: verbo 70
	defb 0bch,0b0h,0b2h,0bah,0adh,046h,000h	; 03fc
; COMET: verbo 70
	defb 0bch,0b0h,0b2h,0bah,0abh,046h,000h	; 0403
; COMO: verbo 70
	defb 0bch,0b0h,0b2h,0b0h,0dfh,046h,000h	; 040a
; CONO: nombre 162
	defb 0bch,0b0h,0b1h,0b0h,0dfh,0a2h,002h	; 0411
; CONOS: nombre 162
	defb 0bch,0b0h,0b1h,0b0h,0ach,0a2h,002h	; 0418
; COPAL: adjetivo 54
	defb 0bch,0b0h,0afh,0beh,0b3h,036h,003h	; 041f
; CORTE: nombre 100
	defb 0bch,0b0h,0adh,0abh,0bah,064h,002h	; 0426
; CRIST: nombre 77
	defb 0bch,0adh,0b6h,0ach,0abh,04dh,002h	; 042d
; CS: nombre 66
	defb 0bch,0ach,0dfh,0dfh,0dfh,042h,002h	; 0434
; CUARZ: nombre 78
	defb 0bch,0aah,0beh,0adh,0a5h,04eh,002h	; 043b
; CUATR: nombre 155
	defb 0bch,0aah,0beh,0abh,0adh,09bh,002h	; 0442
; CUBRE: verbo 57
	defb 0bch,0aah,0bdh,0adh,0bah,039h,000h	; 0449
; CUBRI: verbo 57
	defb 0bch,0aah,0bdh,0adh,0b6h,039h,000h	; 0450
; CUBRO: verbo 57
	defb 0bch,0aah,0bdh,0adh,0b0h,039h,000h	; 0457
; CUCHI: nombre 96
	defb 0bch,0aah,0bch,0b7h,0b6h,060h,002h	; 045e
; CUENC: nombre 51
	defb 0bch,0aah,0bah,0b1h,0bch,033h,002h	; 0465
; CX: nombre 67
	defb 0bch,0a7h,0dfh,0dfh,0dfh,043h,002h	; 046c
; DE: preposicion 4
	defb 0bbh,0bah,0dfh,0dfh,0dfh,004h,004h	; 0473
; DEJA: verbo 76
	defb 0bbh,0bah,0b5h,0beh,0dfh,04ch,000h	; 047a
; DEJAL: verbo 76
	defb 0bbh,0bah,0b5h,0beh,0b3h,04ch,000h	; 0481
; DEJAR: verbo 76
	defb 0bbh,0bah,0b5h,0beh,0adh,04ch,000h	; 0488
; DEJO: verbo 76
	defb 0bbh,0bah,0b5h,0b0h,0dfh,04ch,000h	; 048f
; DEL: preposicion 4
	defb 0bbh,0bah,0b3h,0dfh,0dfh,004h,004h	; 0496
; DENTR: preposicion 2
	defb 0bbh,0bah,0b1h,0abh,0adh,002h,004h	; 049d
; DESCR: verbo 42
	defb 0bbh,0bah,0ach,0bch,0adh,02ah,000h	; 04a4
; DESCU: verbo 58
	defb 0bbh,0bah,0ach,0bch,0aah,03ah,000h	; 04ab
; DESTA: verbo 58
	defb 0bbh,0bah,0ach,0abh,0beh,03ah,000h	; 04b2
; DIAMA: nombre 86
	defb 0bbh,0b6h,0beh,0b2h,0beh,056h,002h	; 04b9
; DIBUJ: verbo 46
	defb 0bbh,0b6h,0bdh,0aah,0b5h,02eh,000h	; 04c0
; DISCO: nombre 141
	defb 0bbh,0b6h,0ach,0bch,0b0h,08dh,002h	; 04c7
; DISOL: nombre 115
	defb 0bbh,0b6h,0ach,0b0h,0b3h,073h,002h	; 04ce
; DORMI: verbo 40
	defb 0bbh,0b0h,0adh,0b2h,0b6h,028h,000h	; 04d5
; DOS: nombre 153
	defb 0bbh,0b0h,0ach,0dfh,0dfh,099h,002h	; 04dc
; E: nombre 3
	defb 0bah,0dfh,0dfh,0dfh,0dfh,003h,002h	; 04e3
; ECHA: verbo 56
	defb 0bah,0bch,0b7h,0beh,0dfh,038h,000h	; 04ea
; ECHAL: verbo 56
	defb 0bah,0bch,0b7h,0beh,0b3h,038h,000h	; 04f1
; ECHAR: verbo 56
	defb 0bah,0bch,0b7h,0beh,0adh,038h,000h	; 04f8
; ECHO: verbo 56
	defb 0bah,0bch,0b7h,0b0h,0dfh,038h,000h	; 04ff
; EMPUJ: verbo 81
	defb 0bah,0b2h,0afh,0aah,0b5h,051h,000h	; 0506
; EN: preposicion 2
	defb 0bah,0b1h,0dfh,0dfh,0dfh,002h,004h	; 050d
; ENCEN: verbo 93
	defb 0bah,0b1h,0bch,0bah,0b1h,05dh,000h	; 0514
; ENCIE: verbo 93
	defb 0bah,0b1h,0bch,0b6h,0bah,05dh,000h	; 051b
; ENREJ: nombre 169
	defb 0bah,0b1h,0adh,0bah,0b5h,0a9h,002h	; 0522
; ENTRA: nombre 11
	defb 0bah,0b1h,0abh,0adh,0beh,00bh,002h	; 0529
; ENTRO: nombre 11
	defb 0bah,0b1h,0abh,0adh,0b0h,00bh,002h	; 0530
; ESCOP: nombre 94
	defb 0bah,0ach,0bch,0b0h,0afh,05eh,002h	; 0537
; ESCUD: nombre 62
	defb 0bah,0ach,0bch,0aah,0bbh,03eh,002h	; 053e
; ESMER: nombre 87
	defb 0bah,0ach,0b2h,0bah,0adh,057h,002h	; 0545
; ESPER: verbo 40
	defb 0bah,0ach,0afh,0bah,0adh,028h,000h	; 054c
; ESTAT: nombre 142
	defb 0bah,0ach,0abh,0beh,0abh,08eh,002h	; 0553
; ESTE: nombre 3
	defb 0bah,0ach,0abh,0bah,0dfh,003h,002h	; 055a
; EX: verbo 44
	defb 0bah,0a7h,0dfh,0dfh,0dfh,02ch,000h	; 0561
; EXAMI: verbo 44
	defb 0bah,0a7h,0beh,0b2h,0b6h,02ch,000h	; 0568
; FúMAT: verbo 62
	defb 0b9h,0e6h,0b2h,0beh,0abh,03eh,000h	; 056f
; F: verbo 43
	defb 0b9h,0dfh,0dfh,0dfh,0dfh,02bh,000h	; 0576
; FACHA: nombre 148
	defb 0b9h,0beh,0bch,0b7h,0beh,094h,002h	; 057d
; FIGUR: nombre 74
	defb 0b9h,0b6h,0b8h,0aah,0adh,04ah,002h	; 0584
; FIN: verbo 43
	defb 0b9h,0b6h,0b1h,0dfh,0dfh,02bh,000h	; 058b
; FLOR: nombre 122
	defb 0b9h,0b3h,0b0h,0adh,0dfh,07ah,002h	; 0592
; FOSA: nombre 147
	defb 0b9h,0b0h,0ach,0beh,0dfh,093h,002h	; 0599
; FOSO: nombre 147
	defb 0b9h,0b0h,0ach,0b0h,0dfh,093h,002h	; 05a0
; FRASC: nombre 71
	defb 0b9h,0adh,0beh,0ach,0bch,047h,002h	; 05a7
; FUMA: verbo 62
	defb 0b9h,0aah,0b2h,0beh,0dfh,03eh,000h	; 05ae
; FUMAL: verbo 62
	defb 0b9h,0aah,0b2h,0beh,0b3h,03eh,000h	; 05b5
; FUMAR: verbo 62
	defb 0b9h,0aah,0b2h,0beh,0adh,03eh,000h	; 05bc
; FUMAT: verbo 62
	defb 0b9h,0aah,0b2h,0beh,0abh,03eh,000h	; 05c3
; FUMO: verbo 62
	defb 0b9h,0aah,0b2h,0b0h,0dfh,03eh,000h	; 05ca
; G: verbo 46
	defb 0b8h,0dfh,0dfh,0dfh,0dfh,02eh,000h	; 05d1
; GIRA: verbo 82
	defb 0b8h,0b6h,0adh,0beh,0dfh,052h,000h	; 05d8
; GIRAL: verbo 82
	defb 0b8h,0b6h,0adh,0beh,0b3h,052h,000h	; 05df
; GIRAR: verbo 82
	defb 0b8h,0b6h,0adh,0beh,0adh,052h,000h	; 05e6
; GIRO: verbo 82
	defb 0b8h,0b6h,0adh,0b0h,0dfh,052h,000h	; 05ed
; GOLPE: verbo 63
	defb 0b8h,0b0h,0b3h,0afh,0bah,03fh,000h	; 05f4
; GRáFI: verbo 46
	defb 0b8h,0adh,0eah,0b9h,0b6h,02eh,000h	; 05fb
; GRABA: verbo 85
	defb 0b8h,0adh,0beh,0bdh,0beh,055h,000h	; 0602
; GRABO: verbo 85
	defb 0b8h,0adh,0beh,0bdh,0b0h,055h,000h	; 0609
; GRADA: nombre 163
	defb 0b8h,0adh,0beh,0bbh,0beh,0a3h,002h	; 0610
; GRADE: nombre 163
	defb 0b8h,0adh,0beh,0bbh,0bah,0a3h,002h	; 0617
; GRAFI: verbo 46
	defb 0b8h,0adh,0beh,0b9h,0b6h,02eh,000h	; 061e
; GUAMA: nombre 175
	defb 0b8h,0aah,0beh,0b2h,0beh,0afh,002h	; 0625
; GUAMO: nombre 164
	defb 0b8h,0aah,0beh,0b2h,0b0h,0a4h,002h	; 062c
; HACER: verbo 87
	defb 0b7h,0beh,0bch,0bah,0adh,057h,000h	; 0633
; HAGO: verbo 87
	defb 0b7h,0beh,0b8h,0b0h,0dfh,057h,000h	; 063a
; HAZ: verbo 87
	defb 0b7h,0beh,0a5h,0dfh,0dfh,057h,000h	; 0641
; HOJA: nombre 97
	defb 0b7h,0b0h,0b5h,0beh,0dfh,061h,002h	; 0648
; HOJAS: nombre 97
	defb 0b7h,0b0h,0b5h,0beh,0ach,061h,002h	; 064f
; I: verbo 41
	defb 0b6h,0dfh,0dfh,0dfh,0dfh,029h,000h	; 0656
; INSCR: nombre 174
	defb 0b6h,0b1h,0ach,0bch,0adh,0aeh,002h	; 065d
; INTEL: nombre 174
	defb 0b6h,0b1h,0abh,0bah,0b3h,0aeh,002h	; 0664
; INTRO: verbo 73
	defb 0b6h,0b1h,0abh,0adh,0b0h,049h,000h	; 066b
; INVEN: verbo 41
	defb 0b6h,0b1h,0a9h,0bah,0b1h,029h,000h	; 0672
; JARRA: nombre 64
	defb 0b5h,0beh,0adh,0adh,0beh,040h,002h	; 0679
; LáTEX: nombre 123
	defb 0b3h,0eah,0abh,0bah,0a7h,07bh,002h	; 0680
; LíA: verbo 87
	defb 0b3h,0e8h,0beh,0dfh,0dfh,057h,000h	; 0687
; LíALA: verbo 87
	defb 0b3h,0e8h,0beh,0b3h,0beh,057h,000h	; 068e
; LíALO: verbo 87
	defb 0b3h,0e8h,0beh,0b3h,0b0h,057h,000h	; 0695
; LíO: verbo 87
	defb 0b3h,0e8h,0b0h,0dfh,0dfh,057h,000h	; 069c
; LíQUI: nombre 108
	defb 0b3h,0e8h,0aeh,0aah,0b6h,06ch,002h	; 06a3
; L: verbo 42
	defb 0b3h,0dfh,0dfh,0dfh,0dfh,02ah,000h	; 06aa
; LANCE: nombre 92
	defb 0b3h,0beh,0b1h,0bch,0bah,05ch,002h	; 06b1
; LANZA: verbo 77
	defb 0b3h,0beh,0b1h,0a5h,0beh,04dh,000h	; 06b8
; LANZO: verbo 77
	defb 0b3h,0beh,0b1h,0a5h,0b0h,04dh,000h	; 06bf
; LATEX: nombre 123
	defb 0b3h,0beh,0abh,0bah,0a7h,07bh,002h	; 06c6
; LEE: verbo 44
	defb 0b3h,0bah,0bah,0dfh,0dfh,02ch,000h	; 06cd
; LEELA: verbo 44
	defb 0b3h,0bah,0bah,0b3h,0beh,02ch,000h	; 06d4
; LEELO: verbo 44
	defb 0b3h,0bah,0bah,0b3h,0b0h,02ch,000h	; 06db
; LEER: verbo 44
	defb 0b3h,0bah,0bah,0adh,0dfh,02ch,000h	; 06e2
; LEERL: verbo 44
	defb 0b3h,0bah,0bah,0adh,0b3h,02ch,000h	; 06e9
; LEO: verbo 44
	defb 0b3h,0bah,0b0h,0dfh,0dfh,02ch,000h	; 06f0
; LEVAN: verbo 81
	defb 0b3h,0bah,0a9h,0beh,0b1h,051h,000h	; 06f7
; LIA: verbo 87
	defb 0b3h,0b6h,0beh,0dfh,0dfh,057h,000h	; 06fe
; LIALA: verbo 87
	defb 0b3h,0b6h,0beh,0b3h,0beh,057h,000h	; 0705
; LIALO: verbo 87
	defb 0b3h,0b6h,0beh,0b3h,0b0h,057h,000h	; 070c
; LIAR: verbo 87
	defb 0b3h,0b6h,0beh,0adh,0dfh,057h,000h	; 0713
; LIARL: verbo 87
	defb 0b3h,0b6h,0beh,0adh,0b3h,057h,000h	; 071a
; LIMPI: adjetivo 60
	defb 0b3h,0b6h,0b2h,0afh,0b6h,03ch,003h	; 0721
; LIO: verbo 87
	defb 0b3h,0b6h,0b0h,0dfh,0dfh,057h,000h	; 0728
; LIQUI: nombre 108
	defb 0b3h,0b6h,0aeh,0aah,0b6h,06ch,002h	; 072f
; LLAVE: nombre 107
	defb 0b3h,0b3h,0beh,0a9h,0bah,06bh,002h	; 0736
; LLENA: verbo 55
	defb 0b3h,0b3h,0bah,0b1h,0beh,037h,000h	; 073d
; LLENO: verbo 55
	defb 0b3h,0b3h,0bah,0b1h,0b0h,037h,000h	; 0744
; LOAD: verbo 86
	defb 0b3h,0b0h,0beh,0bbh,0dfh,056h,000h	; 074b
; LOSA: nombre 161
	defb 0b3h,0b0h,0ach,0beh,0dfh,0a1h,002h	; 0752
; LOSAS: nombre 161
	defb 0b3h,0b0h,0ach,0beh,0ach,0a1h,002h	; 0759
; LR: verbo 52
	defb 0b3h,0adh,0dfh,0dfh,0dfh,034h,000h	; 0760
; LUEGO: conjuncion 2
	defb 0b3h,0aah,0bah,0b8h,0b0h,002h,005h	; 0767
; M: verbo 42
	defb 0b2h,0dfh,0dfh,0dfh,0dfh,02ah,000h	; 076e
; MAíZ: nombre 105
	defb 0b2h,0beh,0e8h,0a5h,0dfh,069h,002h	; 0775
; MACHA: verbo 63
	defb 0b2h,0beh,0bch,0b7h,0beh,03fh,000h	; 077c
; MAHIS: nombre 105
	defb 0b2h,0beh,0b7h,0b6h,0ach,069h,002h	; 0783
; MAIZ: nombre 105
	defb 0b2h,0beh,0b6h,0a5h,0dfh,069h,002h	; 078a
; MANTA: nombre 103
	defb 0b2h,0beh,0b1h,0abh,0beh,067h,002h	; 0791
; MARCO: nombre 177
	defb 0b2h,0beh,0adh,0bch,0b0h,0b1h,002h	; 0798
; MARRó: adjetivo 50
	defb 0b2h,0beh,0adh,0adh,0e7h,032h,003h	; 079f
; MARRO: adjetivo 50
	defb 0b2h,0beh,0adh,0adh,0b0h,032h,003h	; 07a6
; MASCA: nombre 168
	defb 0b2h,0beh,0ach,0bch,0beh,0a8h,002h	; 07ad
; MAZO: nombre 95
	defb 0b2h,0beh,0a5h,0b0h,0dfh,05fh,002h	; 07b4
; MAZOR: nombre 105
	defb 0b2h,0beh,0a5h,0b0h,0adh,069h,002h	; 07bb
; MEDIC: nombre 116
	defb 0b2h,0bah,0bbh,0b6h,0bch,074h,002h	; 07c2
; MESCA: nombre 110
	defb 0b2h,0bah,0ach,0bch,0beh,06eh,002h	; 07c9
; METE: verbo 73
	defb 0b2h,0bah,0abh,0bah,0dfh,049h,000h	; 07d0
; METEL: verbo 73
	defb 0b2h,0bah,0abh,0bah,0b3h,049h,000h	; 07d7
; METER: verbo 73
	defb 0b2h,0bah,0abh,0bah,0adh,049h,000h	; 07de
; METO: verbo 73
	defb 0b2h,0bah,0abh,0b0h,0dfh,049h,000h	; 07e5
; MIEL: nombre 112
	defb 0b2h,0b6h,0bah,0b3h,0dfh,070h,002h	; 07ec
; MIRA: verbo 42
	defb 0b2h,0b6h,0adh,0beh,0dfh,02ah,000h	; 07f3
; MIRAR: verbo 42
	defb 0b2h,0b6h,0adh,0beh,0adh,02ah,000h	; 07fa
; MIRO: verbo 42
	defb 0b2h,0b6h,0adh,0b0h,0dfh,02ah,000h	; 0801
; MOLDE: nombre 70
	defb 0b2h,0b0h,0b3h,0bbh,0bah,046h,002h	; 0808
; MOVER: verbo 81
	defb 0b2h,0b0h,0a9h,0bah,0adh,051h,000h	; 080f
; MUCíL: nombre 108
	defb 0b2h,0aah,0bch,0e8h,0b3h,06ch,002h	; 0816
; MUCIL: nombre 108
	defb 0b2h,0aah,0bch,0b6h,0b3h,06ch,002h	; 081d
; MUEVE: verbo 81
	defb 0b2h,0aah,0bah,0a9h,0bah,051h,000h	; 0824
; MUEVO: verbo 81
	defb 0b2h,0aah,0bah,0a9h,0b0h,051h,000h	; 082b
; MURO: nombre 145
	defb 0b2h,0aah,0adh,0b0h,0dfh,091h,002h	; 0832
; MUROS: nombre 145
	defb 0b2h,0aah,0adh,0b0h,0ach,091h,002h	; 0839
; N: nombre 1
	defb 0b1h,0dfh,0dfh,0dfh,0dfh,001h,002h	; 0840
; NE: nombre 5
	defb 0b1h,0bah,0dfh,0dfh,0dfh,005h,002h	; 0847
; NO: nombre 6
	defb 0b1h,0b0h,0dfh,0dfh,0dfh,006h,002h	; 084e
; NORES: nombre 5
	defb 0b1h,0b0h,0adh,0bah,0ach,005h,002h	; 0855
; NOROE: nombre 6
	defb 0b1h,0b0h,0adh,0b0h,0bah,006h,002h	; 085c
; NORTE: nombre 1
	defb 0b1h,0b0h,0adh,0abh,0bah,001h,002h	; 0863
; NUEVE: nombre 160
	defb 0b1h,0aah,0bah,0a9h,0bah,0a0h,002h	; 086a
; NUEVO: adjetivo 58
	defb 0b1h,0aah,0bah,0a9h,0b0h,03ah,003h	; 0871
; O: nombre 4
	defb 0b0h,0dfh,0dfh,0dfh,0dfh,004h,002h	; 0878
; OBSER: nombre 121
	defb 0b0h,0bdh,0ach,0bah,0adh,079h,002h	; 087f
; OCHO: nombre 159
	defb 0b0h,0bch,0b7h,0b0h,0dfh,09fh,002h	; 0886
; OESTE: nombre 4
	defb 0b0h,0bah,0ach,0abh,0bah,004h,002h	; 088d
; OFF: adjetivo 59
	defb 0b0h,0b9h,0b9h,0dfh,0dfh,03bh,003h	; 0894
; ONICE: nombre 83
	defb 0b0h,0b1h,0b6h,0bch,0bah,053h,002h	; 089b
; PóRTI: nombre 167
	defb 0afh,0e7h,0adh,0abh,0b6h,0a7h,002h	; 08a2
; P: nombre 251
	defb 0afh,0dfh,0dfh,0dfh,0dfh,0fbh,002h	; 08a9
; PANA2: nombre 69
	defb 0afh,0beh,0b1h,0beh,0cdh,045h,002h	; 08b0
; PANAL: nombre 68
	defb 0afh,0beh,0b1h,0beh,0b3h,044h,002h	; 08b7
; PARED: nombre 145
	defb 0afh,0beh,0adh,0bah,0bbh,091h,002h	; 08be
; PASTA: nombre 115
	defb 0afh,0beh,0ach,0abh,0beh,073h,002h	; 08c5
; PECTO: nombre 93
	defb 0afh,0bah,0bch,0abh,0b0h,05dh,002h	; 08cc
; PELOT: nombre 106
	defb 0afh,0bah,0b3h,0b0h,0abh,06ah,002h	; 08d3
; PEYOT: nombre 143
	defb 0afh,0bah,0a6h,0b0h,0abh,08fh,002h	; 08da
; PICA: verbo 59
	defb 0afh,0b6h,0bch,0beh,0dfh,03bh,000h	; 08e1
; PICAL: verbo 59
	defb 0afh,0b6h,0bch,0beh,0b3h,03bh,000h	; 08e8
; PICAR: verbo 59
	defb 0afh,0b6h,0bch,0beh,0adh,03bh,000h	; 08ef
; PICO: verbo 59
	defb 0afh,0b6h,0bch,0b0h,0dfh,03bh,000h	; 08f6
; PIEDR: nombre 81
	defb 0afh,0b6h,0bah,0bbh,0adh,051h,002h	; 08fd
; PILAR: nombre 144
	defb 0afh,0b6h,0b3h,0beh,0adh,090h,002h	; 0904
; PIPA: nombre 99
	defb 0afh,0b6h,0afh,0beh,0dfh,063h,002h	; 090b
; PLANT: nombre 140
	defb 0afh,0b3h,0beh,0b1h,0abh,08ch,002h	; 0912
; PLATO: nombre 65
	defb 0afh,0b3h,0beh,0abh,0b0h,041h,002h	; 0919
; PON: verbo 71
	defb 0afh,0b0h,0b1h,0dfh,0dfh,047h,000h	; 0920
; PONER: verbo 71
	defb 0afh,0b0h,0b1h,0bah,0adh,047h,000h	; 0927
; PONGO: verbo 71
	defb 0afh,0b0h,0b1h,0b8h,0b0h,047h,000h	; 092e
; PONLA: verbo 71
	defb 0afh,0b0h,0b1h,0b3h,0beh,047h,000h	; 0935
; PONLO: verbo 71
	defb 0afh,0b0h,0b1h,0b3h,0b0h,047h,000h	; 093c
; PONTE: verbo 71
	defb 0afh,0b0h,0b1h,0abh,0bah,047h,000h	; 0943
; POR: preposicion 3
	defb 0afh,0b0h,0adh,0dfh,0dfh,003h,004h	; 094a
; PORTI: nombre 167
	defb 0afh,0b0h,0adh,0abh,0b6h,0a7h,002h	; 0951
; PRISM: nombre 76
	defb 0afh,0adh,0b6h,0ach,0b2h,04ch,002h	; 0958
; PUERT: nombre 146
	defb 0afh,0aah,0bah,0adh,0abh,092h,002h	; 095f
; PURIF: verbo 92
	defb 0afh,0aah,0adh,0b6h,0b9h,05ch,000h	; 0966
; PURO: nombre 98
	defb 0afh,0aah,0adh,0b0h,0dfh,062h,002h	; 096d
; QUITA: verbo 72
	defb 0aeh,0aah,0b6h,0abh,0beh,048h,000h	; 0974
; QUITO: verbo 72
	defb 0aeh,0aah,0b6h,0abh,0b0h,048h,000h	; 097b
; R: verbo 42
	defb 0adh,0dfh,0dfh,0dfh,0dfh,02ah,000h	; 0982
; RAM: nombre 176
	defb 0adh,0beh,0b2h,0dfh,0dfh,0b0h,002h	; 0989
; RAMA: nombre 89
	defb 0adh,0beh,0b2h,0beh,0dfh,059h,002h	; 0990
; RANUR: nombre 150
	defb 0adh,0beh,0b1h,0aah,0adh,096h,002h	; 0997
; REDES: verbo 42
	defb 0adh,0bah,0bbh,0bah,0ach,02ah,000h	; 099e
; RENDI: verbo 43
	defb 0adh,0bah,0b1h,0bbh,0b6h,02bh,000h	; 09a5
; RESIN: nombre 113
	defb 0adh,0bah,0ach,0b6h,0b1h,071h,002h	; 09ac
; RINDE: verbo 43
	defb 0adh,0b6h,0b1h,0bbh,0bah,02bh,000h	; 09b3
; RINDO: verbo 43
	defb 0adh,0b6h,0b1h,0bbh,0b0h,02bh,000h	; 09ba
; RL: verbo 52
	defb 0adh,0b3h,0dfh,0dfh,0dfh,034h,000h	; 09c1
; ROJA: adjetivo 51
	defb 0adh,0b0h,0b5h,0beh,0dfh,033h,003h	; 09c8
; ROMPE: verbo 83
	defb 0adh,0b0h,0b2h,0afh,0bah,053h,000h	; 09cf
; ROMPO: verbo 83
	defb 0adh,0b0h,0b2h,0afh,0b0h,053h,000h	; 09d6
; ROSA: nombre 101
	defb 0adh,0b0h,0ach,0beh,0dfh,065h,002h	; 09dd
; RS: verbo 51
	defb 0adh,0ach,0dfh,0dfh,0dfh,033h,000h	; 09e4
; RUBí: nombre 84
	defb 0adh,0aah,0bdh,0e8h,0dfh,054h,002h	; 09eb
; RUBI: nombre 84
	defb 0adh,0aah,0bdh,0b6h,0dfh,054h,002h	; 09f2
; Sí: nombre 48
	defb 0ach,0e8h,0dfh,0dfh,0dfh,030h,002h	; 09f9
; SíMBO: nombre 148
	defb 0ach,0e8h,0b2h,0bdh,0b0h,094h,002h	; 0a00
; S: nombre 2
	defb 0ach,0dfh,0dfh,0dfh,0dfh,002h,002h	; 0a07
; SACA: verbo 74
	defb 0ach,0beh,0bch,0beh,0dfh,04ah,000h	; 0a0e
; SACAL: verbo 74
	defb 0ach,0beh,0bch,0beh,0b3h,04ah,000h	; 0a15
; SACAR: verbo 74
	defb 0ach,0beh,0bch,0beh,0adh,04ah,000h	; 0a1c
; SACO: verbo 74
	defb 0ach,0beh,0bch,0b0h,0dfh,04ah,000h	; 0a23
; SACUD: verbo 81
	defb 0ach,0beh,0bch,0aah,0bbh,051h,000h	; 0a2a
; SAL: nombre 12
	defb 0ach,0beh,0b3h,0dfh,0dfh,00ch,002h	; 0a31
; SALGO: nombre 12
	defb 0ach,0beh,0b3h,0b8h,0b0h,00ch,002h	; 0a38
; SALID: verbo 50
	defb 0ach,0beh,0b3h,0b6h,0bbh,032h,000h	; 0a3f
; SALIR: nombre 12
	defb 0ach,0beh,0b3h,0b6h,0adh,00ch,002h	; 0a46
; SALTA: nombre 13
	defb 0ach,0beh,0b3h,0abh,0beh,00dh,002h	; 0a4d
; SALTO: nombre 13
	defb 0ach,0beh,0b3h,0abh,0b0h,00dh,002h	; 0a54
; SANGR: verbo 60
	defb 0ach,0beh,0b1h,0b8h,0adh,03ch,000h	; 0a5b
; SAVE: verbo 85
	defb 0ach,0beh,0a9h,0bah,0dfh,055h,000h	; 0a62
; SE: nombre 7
	defb 0ach,0bah,0dfh,0dfh,0dfh,007h,002h	; 0a69
; SEIS: nombre 157
	defb 0ach,0bah,0b6h,0ach,0dfh,09dh,002h	; 0a70
; SELLO: nombre 165
	defb 0ach,0bah,0b3h,0b3h,0b0h,0a5h,002h	; 0a77
; SERPI: nombre 104
	defb 0ach,0bah,0adh,0afh,0b6h,068h,002h	; 0a7e
; SI: nombre 48
	defb 0ach,0b6h,0dfh,0dfh,0dfh,030h,002h	; 0a85
; SIETE: nombre 158
	defb 0ach,0b6h,0bah,0abh,0bah,09eh,002h	; 0a8c
; SIMBO: nombre 148
	defb 0ach,0b6h,0b2h,0bdh,0b0h,094h,002h	; 0a93
; SO: nombre 8
	defb 0ach,0b0h,0dfh,0dfh,0dfh,008h,002h	; 0a9a
; SOBRE: preposicion 2
	defb 0ach,0b0h,0bdh,0adh,0bah,002h,004h	; 0aa1
; SOL: nombre 102
	defb 0ach,0b0h,0b3h,0dfh,0dfh,066h,002h	; 0aa8
; SOLTA: verbo 76
	defb 0ach,0b0h,0b3h,0abh,0beh,04ch,000h	; 0aaf
; SR: verbo 51
	defb 0ach,0adh,0dfh,0dfh,0dfh,033h,000h	; 0ab6
; SUBE: nombre 9
	defb 0ach,0aah,0bdh,0bah,0dfh,009h,002h	; 0abd
; SUBIR: nombre 9
	defb 0ach,0aah,0bdh,0b6h,0adh,009h,002h	; 0ac4
; SUBO: nombre 9
	defb 0ach,0aah,0bdh,0b0h,0dfh,009h,002h	; 0acb
; SUCIA: adjetivo 61
	defb 0ach,0aah,0bch,0b6h,0beh,03dh,003h	; 0ad2
; SUELO: nombre 149
	defb 0ach,0aah,0bah,0b3h,0b0h,095h,002h	; 0ad9
; SUELT: verbo 76
	defb 0ach,0aah,0bah,0b3h,0abh,04ch,000h	; 0ae0
; SUR: nombre 2
	defb 0ach,0aah,0adh,0dfh,0dfh,002h,002h	; 0ae7
; SURES: nombre 7
	defb 0ach,0aah,0adh,0bah,0ach,007h,002h	; 0aee
; SUROE: nombre 8
	defb 0ach,0aah,0adh,0b0h,0bah,008h,002h	; 0af5
; SUSTA: nombre 119
	defb 0ach,0aah,0ach,0abh,0beh,077h,002h	; 0afc
; TíRAL: verbo 77
	defb 0abh,0e8h,0adh,0beh,0b3h,04dh,000h	; 0b03
; T: verbo 47
	defb 0abh,0dfh,0dfh,0dfh,0dfh,02fh,000h	; 0b0a
; TABAC: nombre 97
	defb 0abh,0beh,0bdh,0beh,0bch,061h,002h	; 0b11
; TAPA: nombre 165
	defb 0abh,0beh,0afh,0beh,0dfh,0a5h,002h	; 0b18
; TAPAL: verbo 57
	defb 0abh,0beh,0afh,0beh,0b3h,039h,000h	; 0b1f
; TAPAR: verbo 57
	defb 0abh,0beh,0afh,0beh,0adh,039h,000h	; 0b26
; TAPO: verbo 57
	defb 0abh,0beh,0afh,0b0h,0dfh,039h,000h	; 0b2d
; TARRO: nombre 72
	defb 0abh,0beh,0adh,0adh,0b0h,048h,002h	; 0b34
; TERMI: verbo 43
	defb 0abh,0bah,0adh,0b2h,0b6h,02bh,000h	; 0b3b
; TEXTO: verbo 47
	defb 0abh,0bah,0a7h,0abh,0b0h,02fh,000h	; 0b42
; TIRA: verbo 77
	defb 0abh,0b6h,0adh,0beh,0dfh,04dh,000h	; 0b49
; TIRAL: verbo 77
	defb 0abh,0b6h,0adh,0beh,0b3h,04dh,000h	; 0b50
; TIRAR: verbo 77
	defb 0abh,0b6h,0adh,0beh,0adh,04dh,000h	; 0b57
; TIRO: verbo 77
	defb 0abh,0b6h,0adh,0b0h,0dfh,04dh,000h	; 0b5e
; TOCA: verbo 61
	defb 0abh,0b0h,0bch,0beh,0dfh,03dh,000h	; 0b65
; TOCAL: verbo 61
	defb 0abh,0b0h,0bch,0beh,0b3h,03dh,000h	; 0b6c
; TOCAR: verbo 61
	defb 0abh,0b0h,0bch,0beh,0adh,03dh,000h	; 0b73
; TOCO: verbo 61
	defb 0abh,0b0h,0bch,0b0h,0dfh,03dh,000h	; 0b7a
; TODO: nombre 49
	defb 0abh,0b0h,0bbh,0b0h,0dfh,031h,002h	; 0b81
; TRAVé: preposicion 3
	defb 0abh,0adh,0beh,0a9h,0e9h,003h,004h	; 0b88
; TRAVE: preposicion 3
	defb 0abh,0adh,0beh,0a9h,0bah,003h,004h	; 0b8f
; TRES: nombre 154
	defb 0abh,0adh,0bah,0ach,0dfh,09ah,002h	; 0b96
; TRITU: verbo 63
	defb 0abh,0adh,0b6h,0abh,0aah,03fh,000h	; 0b9d
; TUBO: nombre 53
	defb 0abh,0aah,0bdh,0b0h,0dfh,035h,002h	; 0ba4
; TUMBA: nombre 172
	defb 0abh,0aah,0b2h,0bdh,0beh,0ach,002h	; 0bab
; UNO: nombre 152
	defb 0aah,0b1h,0b0h,0dfh,0dfh,098h,002h	; 0bb2
; UNTA: verbo 68
	defb 0aah,0b1h,0abh,0beh,0dfh,044h,000h	; 0bb9
; UNTAL: verbo 68
	defb 0aah,0b1h,0abh,0beh,0b3h,044h,000h	; 0bc0
; UNTAR: verbo 68
	defb 0aah,0b1h,0abh,0beh,0adh,044h,000h	; 0bc7
; UNTAT: verbo 68
	defb 0aah,0b1h,0abh,0beh,0abh,044h,000h	; 0bce
; UNTO: verbo 68
	defb 0aah,0b1h,0abh,0b0h,0dfh,044h,000h	; 0bd5
; URNA: nombre 54
	defb 0aah,0adh,0b1h,0beh,0dfh,036h,002h	; 0bdc
; V: verbo 250
	defb 0a9h,0dfh,0dfh,0dfh,0dfh,0fah,000h	; 0be3
; VACIA: verbo 54
	defb 0a9h,0beh,0bch,0b6h,0beh,036h,000h	; 0bea
; VACIO: verbo 54
	defb 0a9h,0beh,0bch,0b6h,0b0h,036h,000h	; 0bf1
; VAINA: nombre 75
	defb 0a9h,0beh,0b6h,0b1h,0beh,04bh,002h	; 0bf8
; VAINI: nombre 90
	defb 0a9h,0beh,0b6h,0b1h,0b6h,05ah,002h	; 0bff
; VALE: nombre 48
	defb 0a9h,0beh,0b3h,0bah,0dfh,030h,002h	; 0c06
; VASIJ: nombre 60
	defb 0a9h,0beh,0ach,0b6h,0b5h,03ch,002h	; 0c0d
; VENTA: nombre 173
	defb 0a9h,0bah,0b1h,0abh,0beh,0adh,002h	; 0c14
; VERDE: adjetivo 53
	defb 0a9h,0bah,0adh,0bbh,0bah,035h,003h	; 0c1b
; VERTE: verbo 56
	defb 0a9h,0bah,0adh,0abh,0bah,038h,000h	; 0c22
; VETA: nombre 170
	defb 0a9h,0bah,0abh,0beh,0dfh,0aah,002h	; 0c29
; VETAS: nombre 170
	defb 0a9h,0bah,0abh,0beh,0ach,0aah,002h	; 0c30
; VIEJO: adjetivo 57
	defb 0a9h,0b6h,0bah,0b5h,0b0h,039h,003h	; 0c37
; VIERT: verbo 56
	defb 0a9h,0b6h,0bah,0adh,0abh,038h,000h	; 0c3e
; WOHO: verbo 48
	defb 0a8h,0b0h,0b7h,0b0h,0dfh,030h,000h	; 0c45
; X: verbo 50
	defb 0a7h,0dfh,0dfh,0dfh,0dfh,032h,000h	; 0c4c
; Y: conjuncion 2
	defb 0a6h,0dfh,0dfh,0dfh,0dfh,002h,005h	; 0c53
; ZAFIR: nombre 85
	defb 0a5h,0beh,0b9h,0b6h,0adh,055h,002h	; 0c5a
; fin del vocabulario
	defb 000h	; 0c61

; ===== LOS 128 TROZOS DE TEXTO QUE SE REPITEN: el bit 7 marca la ultima letra =====
DATA_trozos:
; el primero esta vacio
	defb 0ffh	; 0c62
; 128: "*****"
	defb 02ah,02ah,02ah,02ah,0aah	; 0c63
; 129: " una "
	defb 020h,075h,06eh,061h,0a0h	; 0c68
; 130: " del "
	defb 020h,064h,065h,06ch,0a0h	; 0c6d
; 131: " de l"
	defb 020h,064h,065h,020h,0ech	; 0c72
; 132: "     "
	defb 020h,020h,020h,020h,0a0h	; 0c77
; 133: " está"
	defb 020h,065h,073h,074h,095h	; 0c7c
; 134: " que "
	defb 020h,071h,075h,065h,0a0h	; 0c81
; 135: "tiene"
	defb 074h,069h,065h,06eh,0e5h	; 0c86
; 136: " con "
	defb 020h,063h,06fh,06eh,0a0h	; 0c8b
; 137: "a de "
	defb 061h,020h,064h,065h,0a0h	; 0c90
; 138: "o de "
	defb 06fh,020h,064h,065h,0a0h	; 0c95
; 139: "====="
	defb 03dh,03dh,03dh,03dh,0bdh	; 0c9a
; 140: " la "
	defb 020h,06ch,061h,0a0h	; 0c9f
; 141: " el "
	defb 020h,065h,06ch,0a0h	; 0ca3
; 142: " de "
	defb 020h,064h,065h,0a0h	; 0ca7
; 143: " un "
	defb 020h,075h,06eh,0a0h	; 0cab
; 144: "ente"
	defb 065h,06eh,074h,0e5h	; 0caf
; 145: "as "
	defb 061h,073h,0a0h	; 0cb3
; 146: "es "
	defb 065h,073h,0a0h	; 0cb6
; 147: "ada"
	defb 061h,064h,0e1h	; 0cb9
; 148: " en"
	defb 020h,065h,0eeh	; 0cbc
; 149: "ado"
	defb 061h,064h,0efh	; 0cbf
; 150: "os "
	defb 06fh,073h,0a0h	; 0cc2
; 151: "est"
	defb 065h,073h,0f4h	; 0cc5
; 152: "ent"
	defb 065h,06eh,0f4h	; 0cc8
; 153: " se"
	defb 020h,073h,0e5h	; 0ccb
; 154: "a "
	defb 061h,0a0h	; 0cce
; 155: "o "
	defb 06fh,0a0h	; 0cd0
; 156: "er"
	defb 065h,0f2h	; 0cd2
; 157: "an"
	defb 061h,0eeh	; 0cd4
; 158: "e "
	defb 065h,0a0h	; 0cd6
; 159: "ar"
	defb 061h,0f2h	; 0cd8
; 160: "or"
	defb 06fh,0f2h	; 0cda
; 161: "al"
	defb 061h,0ech	; 0cdc
; 162: "es"
	defb 065h,0f3h	; 0cde
; 163: "on"
	defb 06fh,0eeh	; 0ce0
; 164: "ci"
	defb 063h,0e9h	; 0ce2
; 165: "en"
	defb 065h,0eeh	; 0ce4
; 166: "as"
	defb 061h,0f3h	; 0ce6
; 167: "os"
	defb 06fh,0f3h	; 0ce8
; 168: "ue"
	defb 075h,0e5h	; 0cea
; 169: "in"
	defb 069h,0eeh	; 0cec
; 170: "y "
	defb 079h,0a0h	; 0cee
; 171: "ol"
	defb 06fh,0ech	; 0cf0
; 172: "re"
	defb 072h,0e5h	; 0cf2
; 173: "ur"
	defb 075h,0f2h	; 0cf4
; 174: "l "
	defb 06ch,0a0h	; 0cf6
; 175: "un"
	defb 075h,0eeh	; 0cf8
; 176: "id"
	defb 069h,0e4h	; 0cfa
; 177: "ac"
	defb 061h,0e3h	; 0cfc
; 178: "ic"
	defb 069h,0e3h	; 0cfe
; 179: "st"
	defb 073h,0f4h	; 0d00
; 180: " p"
	defb 020h,0f0h	; 0d02
; 181: "ll"
	defb 06ch,0ech	; 0d04
; 182: "de"
	defb 064h,0e5h	; 0d06
; 183: "am"
	defb 061h,0edh	; 0d08
; 184: "gr"
	defb 067h,0f2h	; 0d0a
; 185: "s "
	defb 073h,0a0h	; 0d0c
; 186: "ad"
	defb 061h,0e4h	; 0d0e
; 187: "pl"
	defb 070h,0ech	; 0d10
; 188: "ón"
	defb 018h,0eeh	; 0d12
; 189: "a."
	defb 061h,0aeh	; 0d14
; 190: "su"
	defb 073h,0f5h	; 0d16
; 191: ", "
	defb 02ch,0a0h	; 0d18
; 192: "um"
	defb 075h,0edh	; 0d1a
; 193: "ab"
	defb 061h,0e2h	; 0d1c
; 194: "di"
	defb 064h,0e9h	; 0d1e
; 195: "tr"
	defb 074h,0f2h	; 0d20
; 196: " c"
	defb 020h,0e3h	; 0d22
; 197: "at"
	defb 061h,0f4h	; 0d24
; 198: "o."
	defb 06fh,0aeh	; 0d26
; 199: "te"
	defb 074h,0e5h	; 0d28
; 200: "gu"
	defb 067h,0f5h	; 0d2a
; 201: "ul"
	defb 075h,0ech	; 0d2c
; 202: "om"
	defb 06fh,0edh	; 0d2e
; 203: "ha"
	defb 068h,0e1h	; 0d30
; 204: "it"
	defb 069h,0f4h	; 0d32
; 205: " n"
	defb 020h,0eeh	; 0d34
; 206: "il"
	defb 069h,0ech	; 0d36
; 207: "qu"
	defb 071h,0f5h	; 0d38
; 208: "ed"
	defb 065h,0e4h	; 0d3a
; 209: "ir"
	defb 069h,0f2h	; 0d3c
; 210: "br"
	defb 062h,0f2h	; 0d3e
; 211: "ev"
	defb 065h,0f6h	; 0d40
; 212: ". "
	defb 02eh,0a0h	; 0d42
; 213: "ch"
	defb 063h,0e8h	; 0d44
; 214: "ca"
	defb 063h,0e1h	; 0d46
; 215: "em"
	defb 065h,0edh	; 0d48
; 216: "el"
	defb 065h,0ech	; 0d4a
; 217: "ot"
	defb 06fh,0f4h	; 0d4c
; 218: " l"
	defb 020h,0ech	; 0d4e
; 219: " t"
	defb 020h,0f4h	; 0d50
; 220: " d"
	defb 020h,0e4h	; 0d52
; 221: "cu"
	defb 063h,0f5h	; 0d54
; 222: "fi"
	defb 066h,0e9h	; 0d56
; 223: "ro"
	defb 072h,0efh	; 0d58
; 224: "sc"
	defb 073h,0e3h	; 0d5a
; 225: "ra"
	defb 072h,0e1h	; 0d5c
; 226: "pi"
	defb 070h,0e9h	; 0d5e
; 227: " m"
	defb 020h,0edh	; 0d60
; 228: "od"
	defb 06fh,0e4h	; 0d62
; 229: "vi"
	defb 076h,0e9h	; 0d64
; 230: "ex"
	defb 065h,0f8h	; 0d66
; 231: "av"
	defb 061h,0f6h	; 0d68
; 232: "u "
	defb 075h,0a0h	; 0d6a
; 233: "si"
	defb 073h,0e9h	; 0d6c
; 234: "yo"
	defb 079h,0efh	; 0d6e
; 235: "En"
	defb 045h,0eeh	; 0d70
; 236: "ta"
	defb 074h,0e1h	; 0d72
; 237: "ti"
	defb 074h,0e9h	; 0d74
; 238: "ob"
	defb 06fh,0e2h	; 0d76
; 239: "  "
	defb 020h,0a0h	; 0d78
; 240: "bi"
	defb 062h,0e9h	; 0d7a
; 241: "la"
	defb 06ch,0e1h	; 0d7c
; 242: "co"
	defb 063h,0efh	; 0d7e
; 243: "li"
	defb 06ch,0e9h	; 0d80
; 244: "ib"
	defb 069h,0e2h	; 0d82
; 245: " h"
	defb 020h,0e8h	; 0d84
; 246: "pe"
	defb 070h,0e5h	; 0d86
; 247: "us"
	defb 075h,0f3h	; 0d88
; 248: "ej"
	defb 065h,0eah	; 0d8a
; 249: "fr"
	defb 066h,0f2h	; 0d8c
; 250: " y"
	defb 020h,0f9h	; 0d8e
; 251: "fl"
	defb 066h,0ech	; 0d90
; 252: "ár"
	defb 015h,0f2h	; 0d92
; 253: " s"
	defb 020h,0f3h	; 0d94
; 254: "ól"
	defb 018h,0ech	; 0d96
; 255: "do"
	defb 064h,0efh	; 0d98

; ===== LOS MENSAJES DEL SISTEMA: los textos, con los bits al reves =====
DATA_mensajes_del_sistema_0:
; sistema 0: 
	defb 0f5h	; 0d9a
; sistema 1: También puedes ver 
	defb 0abh,09eh,092h,09dh,096h,0e9h,091h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,089h	; 0d9b
	defb 09ah,08dh,0dfh,0f5h	; 0dab
; sistema 2: 
	defb 0f5h	; 0daf
; sistema 3: ir al 
	defb 096h,08dh,0dfh,09eh,093h,0dfh,0f5h	; 0db0
; sistema 4: "
	defb 0ddh,0f5h	; 0db7
; sistema 5: 
	defb 0f5h	; 0db9
; sistema 6: No es necesario en esta aventura. / 
	defb 0b1h,090h,0dfh,09ah,08ch,0dfh,091h,09ah,09ch,09ah,08ch,09eh,08dh,096h,090h,0dfh	; 0dba
	defb 09ah,091h,0dfh,09ah,08ch,08bh,09eh,0dfh,09eh,089h,09ah,091h,08bh,08ah,08dh,09eh	; 0dca
	defb 0d1h,0f2h,0f5h	; 0dda
; sistema 7: No puedes 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,0f5h	; 0ddd
; sistema 8: No puedes hacerlo. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,097h,09eh,09ch,09ah,08dh,093h	; 0de8
	defb 090h,0d1h,0f2h,0f5h	; 0df8
; sistema 9: Tienes 
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,0f5h	; 0dfc
; sistema 10: No tienes nada. / 
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,091h,09eh,09bh,09eh,0d1h,0f2h	; 0e04
	defb 0f5h	; 0e14
; sistema 11: Tienes puesto 
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,08fh,08ah,09ah,08ch,08bh,090h,0dfh,0f5h	; 0e15
; sistema 12: ? (Si/No)
	defb 0c0h,0dfh,0d7h,0ach,096h,0d0h,0b1h,090h,0d6h,0f5h	; 0e24
; sistema 13: / ¿Lo intentas otra vez? (Si/No)
	defb 0f2h,0edh,0b3h,090h,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,08ch,0dfh,090h,08bh	; 0e2e
	defb 08dh,09eh,0dfh,089h,09ah,085h,0c0h,0dfh,0d7h,0ach,096h,0d0h,0b1h,090h,0d6h,0f5h	; 0e3e
; sistema 14: 
	defb 0f5h	; 0e4e
; sistema 15: Vale. / 
	defb 0a9h,09eh,093h,09ah,0d1h,0f2h,0f5h	; 0e4f
; sistema 16: 
	defb 0f5h	; 0e56
; sistema 17: Turno: 
	defb 0abh,08ah,08dh,091h,090h,0c5h,0dfh,0f5h	; 0e57
; sistema 18: ¿Estás seguro
	defb 0edh,0bah,08ch,08bh,0eah,08ch,0dfh,08ch,09ah,098h,08ah,08dh,090h,0f5h	; 0e5f
; sistema 19: Bebes un trago de _. / 
	defb 0bdh,09ah,09dh,09ah,08ch,0dfh,08ah,091h,0dfh,08bh,08dh,09eh,098h,090h,0dfh,09bh	; 0e6d
	defb 09ah,0dfh,0a0h,0d1h,0f2h,0f5h	; 0e7d
; sistema 20: ¡Hombre! Sólo con tus manos, ni hablar. / 
	defb 0eeh,0b7h,090h,092h,09dh,08dh,09ah,0deh,0dfh,0ach,0e7h,093h,090h,0dfh,09ch,090h	; 0e83
	defb 091h,0dfh,08bh,08ah,08ch,0dfh,092h,09eh,091h,090h,08ch,0d3h,0dfh,091h,096h,0dfh	; 0e93
	defb 097h,09eh,09dh,093h,09eh,08dh,0d1h,0f2h,0f5h	; 0ea3
; sistema 21: Mueres envenenado. / 
	defb 0b2h,08ah,09ah,08dh,09ah,08ch,0dfh,09ah,091h,089h,09ah,091h,09ah,091h,09eh,09bh	; 0eac
	defb 090h,0d1h,0f2h,0f5h	; 0ebc
; sistema 22: 
	defb 0f5h	; 0ec0
; sistema 23: No lo llevas puesto. / 
	defb 0b1h,090h,0dfh,093h,090h,0dfh,093h,093h,09ah,089h,09eh,08ch,0dfh,08fh,08ah,09ah	; 0ec1
	defb 08ch,08bh,090h,0d1h,0f2h,0f5h	; 0ed1
; sistema 24: No puedes. Llevas _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0d1h,0dfh,0b3h,093h,09ah,089h,09eh	; 0ed7
	defb 08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0ee7
; sistema 25: Ya tienes _. / 
	defb 0a6h,09eh,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0eed
; sistema 26: ¡No está a tu alcance! / 
	defb 0eeh,0b1h,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09eh,0dfh,08bh,08ah,0dfh,09eh,093h	; 0efb
	defb 09ch,09eh,091h,09ch,09ah,0deh,0f2h,0f5h	; 0f0b
; sistema 27: Llevas tantas cosas que _ se te escapa de las manos. / 
	defb 0b3h,093h,09ah,089h,09eh,08ch,0dfh,08bh,09eh,091h,08bh,09eh,08ch,0dfh,09ch,090h	; 0f13
	defb 08ch,09eh,08ch,0dfh,08eh,08ah,09ah,0dfh,0a0h,0dfh,08ch,09ah,0dfh,08bh,09ah,0dfh	; 0f23
	defb 09ah,08ch,09ch,09eh,08fh,09eh,0dfh,09bh,09ah,0dfh,093h,09eh,08ch,0dfh,092h,09eh	; 0f33
	defb 091h,090h,08ch,0d1h,0f2h,0f5h	; 0f43
; sistema 28: Pero... ¡si no lo tienes! / 
	defb 0afh,09ah,08dh,090h,0d1h,0d1h,0d1h,0dfh,0eeh,08ch,096h,0dfh,091h,090h,0dfh,093h	; 0f49
	defb 090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0deh,0f2h,0f5h	; 0f59
; sistema 29: Ya llevas _. / 
	defb 0a6h,09eh,0dfh,093h,093h,09ah,089h,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0f64
; sistema 30: S
	defb 0ach,0f5h	; 0f72
; sistema 31: N
	defb 0b1h,0f5h	; 0f74
; sistema 32: más...
	defb 092h,0eah,08ch,0d1h,0d1h,0d1h,0f5h	; 0f76
; sistema 33: / > 
	defb 0f2h,0c1h,0dfh,0f5h	; 0f7d
; sistema 34: 
	defb 0f5h	; 0f81
; sistema 35: El tiempo pasa... / 
	defb 0bah,093h,0dfh,08bh,096h,09ah,092h,08fh,090h,0dfh,08fh,09eh,08ch,09eh,0d1h,0d1h	; 0f82
	defb 0d1h,0f2h,0f5h	; 0f92
; sistema 36: Coges _. / 
	defb 0bch,090h,098h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0f95
; sistema 37: Te pones _. / 
	defb 0abh,09ah,0dfh,08fh,090h,091h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0f9f
; sistema 38: Te quitas _. / 
	defb 0abh,09ah,0dfh,08eh,08ah,096h,08bh,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0fac
; sistema 39: Dejas _. / 
	defb 0bbh,09ah,095h,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0fba
; sistema 40: No puedes ponerte _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08fh,090h,091h,09ah,08dh,08bh	; 0fc4
	defb 09ah,0dfh,0a0h,0d1h,0f2h,0f5h	; 0fd4
; sistema 41: No puedes quitarte _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08eh,08ah,096h,08bh,09eh,08dh	; 0fda
	defb 08bh,09ah,0dfh,0a0h,0d1h,0f2h,0f5h	; 0fea
; sistema 42: No puedes quitarte _, porque tienes las manos llenas. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08eh,08ah,096h,08bh,09eh,08dh	; 0ff1
	defb 08bh,09ah,0dfh,0a0h,0d3h,0dfh,08fh,090h,08dh,08eh,08ah,09ah,0dfh,08bh,096h,09ah	; 1001
	defb 091h,09ah,08ch,0dfh,093h,09eh,08ch,0dfh,092h,09eh,091h,090h,08ch,0dfh,093h,093h	; 1011
	defb 09ah,091h,09eh,08ch,0d1h,0f2h,0f5h	; 1021
; sistema 43: @ pesa demasiado y se te cae. / 
	defb 0bfh,0dfh,08fh,09ah,08ch,09eh,0dfh,09bh,09ah,092h,09eh,08ch,096h,09eh,09bh,090h	; 1028
	defb 0dfh,086h,0dfh,08ch,09ah,0dfh,08bh,09ah,0dfh,09ch,09eh,09ah,0d1h,0f2h,0f5h	; 1038
; sistema 44: Pones _ en 
	defb 0afh,090h,091h,09ah,08ch,0dfh,0a0h,0dfh,09ah,091h,0dfh,0f5h	; 1047
; sistema 45: @ no está en 
	defb 0bfh,0dfh,091h,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah,091h,0dfh,0f5h	; 1053
; sistema 46: , 
	defb 0d3h,0dfh,0f5h	; 1061
; sistema 47: y 
	defb 0dfh,086h,0dfh,0f5h	; 1064
; sistema 48: . 
	defb 0d1h,0dfh,0f5h	; 1068
; sistema 49: No tienes _. / 
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 106b
; sistema 50: ¡No seas bruto! / 
	defb 0eeh,0b1h,090h,0dfh,08ch,09ah,09eh,08ch,0dfh,09dh,08dh,08ah,08bh,090h,0deh,0f2h	; 1079
	defb 0f5h	; 1089
; sistema 51: . / 
	defb 0d1h,0f2h,0f5h	; 108a
; sistema 52: No hay nada de eso en 
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,09eh,09bh,09eh,0dfh,09bh,09ah,0dfh,09ah	; 108d
	defb 08ch,090h,0dfh,09ah,091h,0dfh,0f5h	; 109d
; sistema 53: aire. / 
	defb 09eh,096h,08dh,09ah,0d1h,0f2h,0f5h	; 10a4
; sistema 54: C
	defb 0bch,0f5h	; 10ab
; sistema 55: D
	defb 0bbh,0f5h	; 10ad
; sistema 56: 
	defb 0f5h	; 10af
; sistema 57: Error de entrada/salida. / 
	defb 0bah,08dh,08dh,090h,08dh,0dfh,09bh,09ah,0dfh,09ah,091h,08bh,08dh,09eh,09bh,09eh	; 10b0
	defb 0d0h,08ch,09eh,093h,096h,09bh,09eh,0d1h,0f2h,0f5h	; 10c0
; sistema 58: 
	defb 0f5h	; 10ca
; sistema 59: Nombre erróneo. / 
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09ah,08dh,08dh,0e7h,091h,09ah,090h,0d1h,0f2h	; 10cb
	defb 0f5h	; 10db
; sistema 60: Nombre del fichero:
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09bh,09ah,093h,0dfh,099h,096h,09ch,097h,09ah	; 10dc
	defb 08dh,090h,0c5h,0f5h	; 10ec
; sistema 61: Prepara la cinta... / 
	defb 0afh,08dh,09ah,08fh,09eh,08dh,09eh,0dfh,093h,09eh,0dfh,09ch,096h,091h,08bh,09eh	; 10f0
	defb 0d1h,0d1h,0d1h,0f2h,0f5h	; 1100
; sistema 62: ¿Cinta o Disco? (C/D)
	defb 0edh,0bch,096h,091h,08bh,09eh,0dfh,090h,0dfh,0bbh,096h,08ch,09ch,090h,0c0h,0dfh	; 1105
	defb 0d7h,0bch,0d0h,0bbh,0d6h,0f5h	; 1115
; sistema 63: n
	defb 091h,0f5h	; 111b
; sistema 64: _.
	defb 0dfh,0a0h,0d1h,0f5h	; 111d
; sistema 65: .
	defb 0d1h,0f5h	; 1121
; sistema 66: Estás hablando solo. / 
	defb 0bah,08ch,08bh,0eah,08ch,0dfh,097h,09eh,09dh,093h,09eh,091h,09bh,090h,0dfh,08ch	; 1123
	defb 090h,093h,090h,0d1h,0f2h,0f5h	; 1133
; sistema 67: s
	defb 08ch,0f5h	; 1139
; sistema 68: ".
	defb 0ddh,0d1h,0f5h	; 113b
; sistema 69: ". / 
	defb 0ddh,0d1h,0f2h,0f5h	; 113e
; sistema 70: Pero... si no está. / 
	defb 0afh,09ah,08dh,090h,0d1h,0d1h,0d1h,0dfh,08ch,096h,0dfh,091h,090h,0dfh,09ah,08ch	; 1142
	defb 08bh,0eah,0d1h,0f2h,0f5h	; 1152
; sistema 71: 
	defb 0f5h	; 1157
; sistema 72: 
	defb 0f5h	; 1158
; sistema 73: 
	defb 0f5h	; 1159
; sistema 74: 
	defb 0f5h	; 115a
; sistema 75: Está vací
	defb 0bah,08ch,08bh,0eah,0dfh,089h,09eh,09ch,0e8h,0f5h	; 115b
; sistema 76: Ya lo estaba. / 
	defb 0a6h,09eh,0dfh,093h,090h,0dfh,09ah,08ch,08bh,09eh,09dh,09eh,0d1h,0f2h,0f5h	; 1165
; sistema 77: Nada que destacar. / 
	defb 0b1h,09eh,09bh,09eh,0dfh,08eh,08ah,09ah,0dfh,09bh,09ah,08ch,08bh,09eh,09ch,09eh	; 1174
	defb 08dh,0d1h,0f2h,0f5h	; 1184
; sistema 78: {11}Congratulations, you have found the secret Kinky Kipper message. Tell your family, friends and neighbors at 11. By the way, have you ever
; made noise at 4 a.m.? Have you ever played tubular balls? Have you ever danced with the Kinky Kippers in the pale moonlight? Have you ever
; eaten a noodle omelette? Have you ever had a dream or two? If you have then you surely are Kinky but, are you a Kipper? (or
; Kiperette?){12}{11}
	defb 0f4h,0bch,090h,091h,098h,08dh,09eh,08bh,08ah,093h,09eh,08bh,096h,090h,091h,08ch	; 1188
	defb 0d3h,0dfh,086h,090h,08ah,0dfh,097h,09eh,089h,09ah,0dfh,099h,090h,08ah,091h,09bh	; 1198
	defb 0dfh,08bh,097h,09ah,0dfh,08ch,09ah,09ch,08dh,09ah,08bh,0dfh,0b4h,096h,091h,094h	; 11a8
	defb 086h,0dfh,0b4h,096h,08fh,08fh,09ah,08dh,0dfh,092h,09ah,08ch,08ch,09eh,098h,09ah	; 11b8
	defb 0d1h,0dfh,0abh,09ah,093h,093h,0dfh,086h,090h,08ah,08dh,0dfh,099h,09eh,092h,096h	; 11c8
	defb 093h,086h,0d3h,0dfh,099h,08dh,096h,09ah,091h,09bh,08ch,0dfh,09eh,091h,09bh,0dfh	; 11d8
	defb 091h,09ah,096h,098h,097h,09dh,090h,08dh,08ch,0dfh,09eh,08bh,0dfh,0ceh,0ceh,0d1h	; 11e8
	defb 0dfh,0bdh,086h,0dfh,08bh,097h,09ah,0dfh,088h,09eh,086h,0d3h,0dfh,097h,09eh,089h	; 11f8
	defb 09ah,0dfh,086h,090h,08ah,0dfh,09ah,089h,09ah,08dh,0dfh,092h,09eh,09bh,09ah,0dfh	; 1208
	defb 091h,090h,096h,08ch,09ah,0dfh,09eh,08bh,0dfh,0cbh,0dfh,09eh,0d1h,092h,0d1h,0c0h	; 1218
	defb 0dfh,0b7h,09eh,089h,09ah,0dfh,086h,090h,08ah,0dfh,09ah,089h,09ah,08dh,0dfh,08fh	; 1228
	defb 093h,09eh,086h,09ah,09bh,0dfh,08bh,08ah,09dh,08ah,093h,09eh,08dh,0dfh,09dh,09eh	; 1238
	defb 093h,093h,08ch,0c0h,0dfh,0b7h,09eh,089h,09ah,0dfh,086h,090h,08ah,0dfh,09ah,089h	; 1248
	defb 09ah,08dh,0dfh,09bh,09eh,091h,09ch,09ah,09bh,0dfh,088h,096h,08bh,097h,0dfh,08bh	; 1258
	defb 097h,09ah,0dfh,0b4h,096h,091h,094h,086h,0dfh,0b4h,096h,08fh,08fh,09ah,08dh,08ch	; 1268
	defb 0dfh,096h,091h,0dfh,08bh,097h,09ah,0dfh,08fh,09eh,093h,09ah,0dfh,092h,090h,090h	; 1278
	defb 091h,093h,096h,098h,097h,08bh,0c0h,0dfh,0b7h,09eh,089h,09ah,0dfh,086h,090h,08ah	; 1288
	defb 0dfh,09ah,089h,09ah,08dh,0dfh,09ah,09eh,08bh,09ah,091h,0dfh,09eh,0dfh,091h,090h	; 1298
	defb 090h,09bh,093h,09ah,0dfh,090h,092h,09ah,093h,09ah,08bh,08bh,09ah,0c0h,0dfh,0b7h	; 12a8
	defb 09eh,089h,09ah,0dfh,086h,090h,08ah,0dfh,09ah,089h,09ah,08dh,0dfh,097h,09eh,09bh	; 12b8
	defb 0dfh,09eh,0dfh,09bh,08dh,09ah,09eh,092h,0dfh,090h,08dh,0dfh,08bh,088h,090h,0c0h	; 12c8
	defb 0dfh,0b6h,099h,0dfh,086h,090h,08ah,0dfh,097h,09eh,089h,09ah,0dfh,08bh,097h,09ah	; 12d8
	defb 091h,0dfh,086h,090h,08ah,0dfh,08ch,08ah,08dh,09ah,093h,086h,0dfh,09eh,08dh,09ah	; 12e8
	defb 0dfh,0b4h,096h,091h,094h,086h,0dfh,09dh,08ah,08bh,0d3h,0dfh,09eh,08dh,09ah,0dfh	; 12f8
	defb 086h,090h,08ah,0dfh,09eh,0dfh,0b4h,096h,08fh,08fh,09ah,08dh,0c0h,0dfh,0d7h,090h	; 1308
	defb 08dh,0dfh,0b4h,096h,08fh,09ah,08dh,09ah,08bh,08bh,09ah,0c0h,0d6h,0f3h,0f4h,0f5h	; 1318
; sistema 79: Dentro hay 
	defb 0bbh,09ah,091h,08bh,08dh,090h,0dfh,097h,09eh,086h,0dfh,0f5h	; 1328
; sistema 80: Ahora las salidas se darán 
	defb 0beh,097h,090h,08dh,09eh,0dfh,093h,09eh,08ch,0dfh,08ch,09eh,093h,096h,09bh,09eh	; 1334
	defb 08ch,0dfh,08ch,09ah,0dfh,09bh,09eh,08dh,0eah,091h,0dfh,0f5h	; 1344
; sistema 81: con la descripción. / 
	defb 09ch,090h,091h,0dfh,093h,09eh,0dfh,09bh,09ah,08ch,09ch,08dh,096h,08fh,09ch,096h	; 1350
	defb 0e7h,091h,0d1h,0f2h,0f5h	; 1360
; sistema 82: sólo al teclear 'SALIDAS' o 'X'. / 
	defb 08ch,0e7h,093h,090h,0dfh,09eh,093h,0dfh,08bh,09ah,09ch,093h,09ah,09eh,08dh,0dfh	; 1365
	defb 0d8h,0ach,0beh,0b3h,0b6h,0bbh,0beh,0ach,0d8h,0dfh,090h,0dfh,0d8h,0a7h,0d8h,0d1h	; 1375
	defb 0f2h,0f5h	; 1385
; sistema 83: Viertes unas gotas de 
	defb 0a9h,096h,09ah,08dh,08bh,09ah,08ch,0dfh,08ah,091h,09eh,08ch,0dfh,098h,090h,08bh	; 1387
	defb 09eh,08ch,0dfh,09bh,09ah,0dfh,0f5h	; 1397
; sistema 84: No te queda 
	defb 0b1h,090h,0dfh,08bh,09ah,0dfh,08eh,08ah,09ah,09bh,09eh,0dfh,0f5h	; 139e
; sistema 85: aceite sagrado
	defb 09eh,09ch,09ah,096h,08bh,09ah,0dfh,08ch,09eh,098h,08dh,09eh,09bh,090h,0f5h	; 13ab
; sistema 86: disolvente
	defb 09bh,096h,08ch,090h,093h,089h,09ah,091h,08bh,09ah,0f5h	; 13ba
; sistema 87: que inmediatamente se volatiliza. / 
	defb 0dfh,08eh,08ah,09ah,0dfh,096h,091h,092h,09ah,09bh,096h,09eh,08bh,09eh,092h,09ah	; 13c5
	defb 091h,08bh,09ah,0dfh,08ch,09ah,0dfh,089h,090h,093h,09eh,08bh,096h,093h,096h,085h	; 13d5
	defb 09eh,0d1h,0f2h,0f5h	; 13e5
; sistema 88: Viertes todo su contenido,
	defb 0a9h,096h,09ah,08dh,08bh,09ah,08ch,0dfh,08bh,090h,09bh,090h,0dfh,08ch,08ah,0dfh	; 13e9
	defb 09ch,090h,091h,08bh,09ah,091h,096h,09bh,090h,0d3h,0f5h	; 13f9
; sistema 89: 
	defb 0f5h	; 1404
; sistema 90: 
	defb 0f5h	; 1405
; sistema 91: 
	defb 0f5h	; 1406
; sistema 92: 
	defb 0f5h	; 1407
; sistema 93: Abres _.
	defb 0beh,09dh,08dh,09ah,08ch,0dfh,0a0h,0d1h,0f5h	; 1408
; sistema 94: No puedes meter _ en
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,092h,09ah,08bh,09ah,08dh,0dfh	; 1411
	defb 0a0h,0dfh,09ah,091h,0f5h	; 1421
; sistema 95: Cierras _. / 
	defb 0bch,096h,09ah,08dh,08dh,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 1426
; sistema 96: No puedes mover _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,092h,090h,089h,09ah,08dh,0dfh	; 1432
	defb 0a0h,0d1h,0f2h,0f5h	; 1442
; sistema 97: @ se resiste. / 
	defb 0bfh,0dfh,08ch,09ah,0dfh,08dh,09ah,08ch,096h,08ch,08bh,09ah,0d1h,0f2h,0f5h	; 1446
; sistema 98: Está cerrad
	defb 0bah,08ch,08bh,0eah,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,0f5h	; 1455
; sistema 99: Ya has cogido. / 
	defb 0a6h,09eh,0dfh,097h,09eh,08ch,0dfh,09ch,090h,098h,096h,09bh,090h,0d1h,0f2h,0f5h	; 1461
; sistema 100: _.
	defb 0a0h,0d1h,0f5h	; 1471
; sistema 101: _. / 
	defb 0a0h,0d1h,0f2h,0f5h	; 1474
; sistema 102: a
	defb 09eh,0f5h	; 1478
; sistema 103: o
	defb 090h,0f5h	; 147a
; sistema 104: @ está cerrad
	defb 0bfh,0dfh,09ah,08ch,08bh,0eah,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,0f5h	; 147c
; sistema 105: @ no sirve para líquidos.
	defb 0bfh,0dfh,091h,090h,0dfh,08ch,096h,08dh,089h,09ah,0dfh,08fh,09eh,08dh,09eh,0dfh	; 148a
	defb 093h,0e8h,08eh,08ah,096h,09bh,090h,08ch,0d1h,0f5h	; 149a
; sistema 106: No pasa nada especial. / 
	defb 0b1h,090h,0dfh,08fh,09eh,08ch,09eh,0dfh,091h,09eh,09bh,09eh,0dfh,09ah,08ch,08fh	; 14a4
	defb 09ah,09ch,096h,09eh,093h,0d1h,0f2h,0f5h	; 14b4
; sistema 107: @ no tiene nada interesante
	defb 0bfh,0dfh,091h,090h,0dfh,08bh,096h,09ah,091h,09ah,0dfh,091h,09eh,09bh,09eh,0dfh	; 14bc
	defb 096h,091h,08bh,09ah,08dh,09ah,08ch,09eh,091h,08bh,09ah,0f5h	; 14cc
; sistema 108: 
	defb 0f5h	; 14d8
; sistema 109: 
	defb 0f5h	; 14d9
; sistema 110: @ no cabe en 
	defb 0bfh,0dfh,091h,090h,0dfh,09ch,09eh,09dh,09ah,0dfh,09ah,091h,0dfh,0f5h	; 14da
; sistema 111: 
	defb 0f5h	; 14e8
; sistema 112: ¿Cuál? / 
	defb 0edh,0bch,08ah,0eah,093h,0c0h,0f2h,0f5h	; 14e9
; sistema 113: Te dice: "
	defb 0abh,09ah,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0f5h	; 14f1
; sistema 114: Está abiert
	defb 0bah,08ch,08bh,0eah,0dfh,09eh,09dh,096h,09ah,08dh,08bh,0f5h	; 14fc
; sistema 115: Te zampas _. / 
	defb 0abh,09ah,0dfh,085h,09eh,092h,08fh,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 1508
; sistema 116: ¡Iaahg! Vaya porquería. / 
	defb 0eeh,0b6h,09eh,09eh,097h,098h,0deh,0dfh,0a9h,09eh,086h,09eh,0dfh,08fh,090h,08dh	; 1516
	defb 08eh,08ah,09ah,08dh,0e8h,09eh,0d1h,0f2h,0f5h	; 1526
; sistema 117: la
	defb 093h,09eh,0f5h	; 152f
; sistema 118: el
	defb 09ah,093h,0f5h	; 1532
; sistema 119: las
	defb 093h,09eh,08ch,0f5h	; 1535
; sistema 120: los
	defb 093h,090h,08ch,0f5h	; 1539
; sistema 121: La
	defb 0b3h,09eh,0f5h	; 153d
; sistema 122: El
	defb 0bah,093h,0f5h	; 1540
; sistema 123: Las
	defb 0b3h,09eh,08ch,0f5h	; 1543
; sistema 124: Los
	defb 0b3h,090h,08ch,0f5h	; 1547
; sistema 125: @ ya tiene 
	defb 0bfh,0dfh,086h,09eh,0dfh,08bh,096h,09ah,091h,09ah,0dfh,0f5h	; 154b
; sistema 126: @ ya esta llen
	defb 0bfh,0dfh,086h,09eh,0dfh,09ah,08ch,08bh,09eh,0dfh,093h,093h,09ah,091h,0f5h	; 1557
; sistema 127: Llenas _ desde 
	defb 0b3h,093h,09ah,091h,09eh,08ch,0dfh,0a0h,0dfh,09bh,09ah,08ch,09bh,09ah,0dfh,0f5h	; 1566
; sistema 128: Vacías _ en 
	defb 0a9h,09eh,09ch,0e8h,09eh,08ch,0dfh,0a0h,0dfh,09ah,091h,0dfh,0f5h	; 1576
; sistema 129: @ no contiene ningún líquido. / 
	defb 0bfh,0dfh,091h,090h,0dfh,09ch,090h,091h,08bh,096h,09ah,091h,09ah,0dfh,091h,096h	; 1583
	defb 091h,098h,0e6h,091h,0dfh,093h,0e8h,08eh,08ah,096h,09bh,090h,0d1h,0f2h,0f5h	; 1593
; sistema 130: No puedes llenar _ con 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,093h,093h,09ah,091h,09eh,08dh	; 15a2
	defb 0dfh,0a0h,0dfh,09ch,090h,091h,0dfh,0f5h	; 15b2
; sistema 131: él
	defb 0e9h,093h,0f5h	; 15ba
; sistema 132: ella
	defb 09ah,093h,093h,09eh,0f5h	; 15bd
; sistema 133: mism
	defb 0dfh,092h,096h,08ch,092h,0f5h	; 15c2
; sistema 134: ¿Con qué?
	defb 0edh,0bch,090h,091h,0dfh,08eh,08ah,0e9h,0c0h,0f5h	; 15c8
; sistema 135: el suelo.
	defb 09ah,093h,0dfh,08ch,08ah,09ah,093h,090h,0d1h,0f5h	; 15d2
; sistema 136: No hay ninguna salida
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,096h,091h,098h,08ah,091h,09eh,0dfh,08ch	; 15dc
	defb 09eh,093h,096h,09bh,09eh,0f5h	; 15ec
; sistema 137: Las salidas posibles son 
	defb 0b3h,09eh,08ch,0dfh,08ch,09eh,093h,096h,09bh,09eh,08ch,0dfh,08fh,090h,08ch,096h	; 15f2
	defb 09dh,093h,09ah,08ch,0dfh,08ch,090h,091h,0dfh,0f5h	; 1602
; sistema 138: . / 
	defb 0d1h,0f2h,0f5h	; 160c
; sistema 139: , 
	defb 0d3h,0dfh,0f5h	; 160f
; sistema 140: y 
	defb 0dfh,086h,0dfh,0f5h	; 1612
; sistema 141: La única salida es 
	defb 0b3h,09eh,0dfh,0e6h,091h,096h,09ch,09eh,0dfh,08ch,09eh,093h,096h,09bh,09eh,0dfh	; 1616
	defb 09ah,08ch,0dfh,0f5h	; 1626
; sistema 142: Norte
	defb 0b1h,090h,08dh,08bh,09ah,0f5h	; 162a
; sistema 143: Sur
	defb 0ach,08ah,08dh,0f5h	; 1630
; sistema 144: Este
	defb 0bah,08ch,08bh,09ah,0f5h	; 1634
; sistema 145: Oeste
	defb 0b0h,09ah,08ch,08bh,09ah,0f5h	; 1639
; sistema 146: Noreste
	defb 0b1h,090h,08dh,09ah,08ch,08bh,09ah,0f5h	; 163f
; sistema 147: Noroeste
	defb 0b1h,090h,08dh,090h,09ah,08ch,08bh,09ah,0f5h	; 1647
; sistema 148: Sureste
	defb 0ach,08ah,08dh,09ah,08ch,08bh,09ah,0f5h	; 1650
; sistema 149: Suroeste
	defb 0ach,08ah,08dh,090h,09ah,08ch,08bh,09ah,0f5h	; 1658
; sistema 150: subir
	defb 08ch,08ah,09dh,096h,08dh,0f5h	; 1661
; sistema 151: bajar
	defb 09dh,09eh,095h,09eh,08dh,0f5h	; 1667
; sistema 152: entrar
	defb 09ah,091h,08bh,08dh,09eh,08dh,0f5h	; 166d
; sistema 153: salir
	defb 08ch,09eh,093h,096h,08dh,0f5h	; 1674
; sistema 154: Puerta de las Arañas
	defb 0afh,08ah,09ah,08dh,08bh,09eh,0dfh,09bh,09ah,0dfh,093h,09eh,08ch,0dfh,0beh,08dh	; 167a
	defb 09eh,0e5h,09eh,08ch,0f5h	; 168a
; sistema 155: Bosque
	defb 0bdh,090h,08ch,08eh,08ah,09ah,0f5h	; 168f
; sistema 156: Bosque
	defb 0bdh,090h,08ch,08eh,08ah,09ah,0f5h	; 1696
; sistema 157: Mil columnas central
	defb 0b2h,096h,093h,0dfh,09ch,090h,093h,08ah,092h,091h,09eh,08ch,0dfh,09ch,09ah,091h	; 169d
	defb 08bh,08dh,09eh,093h,0f5h	; 16ad
; sistema 158: Explanada de Ucyabnal
	defb 0bah,087h,08fh,093h,09eh,091h,09eh,09bh,09eh,0dfh,09bh,09ah,0dfh,0aah,09ch,086h	; 16b2
	defb 09eh,09dh,091h,09eh,093h,0f5h	; 16c2
; sistema 159: 
	defb 0f5h	; 16c8
; sistema 160: Templo Superior
	defb 0abh,09ah,092h,08fh,093h,090h,0dfh,0ach,08ah,08fh,09ah,08dh,096h,090h,08dh,0f5h	; 16c9
; sistema 161: Explanada Sur del Castillo
	defb 0bah,087h,08fh,093h,09eh,091h,09eh,09bh,09eh,0dfh,0ach,08ah,08dh,0dfh,09bh,09ah	; 16d9
	defb 093h,0dfh,0bch,09eh,08ch,08bh,096h,093h,093h,090h,0f5h	; 16e9
; sistema 162: Explanada de los Conos
	defb 0bah,087h,08fh,093h,09eh,091h,09eh,09bh,09eh,0dfh,09bh,09ah,0dfh,093h,090h,08ch	; 16f4
	defb 0dfh,0bch,090h,091h,090h,08ch,0f5h	; 1704
; sistema 163: Tzompantli
	defb 0abh,085h,090h,092h,08fh,09eh,091h,08bh,093h,096h,0f5h	; 170b
; sistema 164: Fosa
	defb 0b9h,090h,08ch,09eh,0f5h	; 1716
; sistema 165: Explanada de las Aguilas
	defb 0bah,087h,08fh,093h,09eh,091h,09eh,09bh,09eh,0dfh,09bh,09ah,0dfh,093h,09eh,08ch	; 171b
	defb 0dfh,0beh,098h,08ah,096h,093h,09eh,08ch,0f5h	; 172b
; sistema 166: Antiguo Mercado
	defb 0beh,091h,08bh,096h,098h,08ah,090h,0dfh,0b2h,09ah,08dh,09ch,09eh,09bh,090h,0f5h	; 1734
; sistema 167: Camino del agua
	defb 0bch,09eh,092h,096h,091h,090h,0dfh,09bh,09ah,093h,0dfh,09eh,098h,08ah,09eh,0f5h	; 1744
; sistema 168: Cenote de Xtloloc
	defb 0bch,09ah,091h,090h,08bh,09ah,0dfh,09bh,09ah,0dfh,0a7h,08bh,093h,090h,093h,090h	; 1754
	defb 09ch,0f5h	; 1764
; sistema 169: Templo de los Guerreros
	defb 0abh,09ah,092h,08fh,093h,090h,0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,0b8h,08ah	; 1766
	defb 09ah,08dh,08dh,09ah,08dh,090h,08ch,0f5h	; 1776
; sistema 170: Plataforma Superior
	defb 0afh,093h,09eh,08bh,09eh,099h,090h,08dh,092h,09eh,0dfh,0ach,08ah,08fh,09ah,08dh	; 177e
	defb 096h,090h,08dh,0f5h	; 178e
; sistema 171: Interior del Templo
	defb 0b6h,091h,08bh,09ah,08dh,096h,090h,08dh,0dfh,09bh,09ah,093h,0dfh,0abh,09ah,092h	; 1792
	defb 08fh,093h,090h,0f5h	; 17a2
; sistema 172: Frente al Sepulcro
	defb 0b9h,08dh,09ah,091h,08bh,09ah,0dfh,09eh,093h,0dfh,0ach,09ah,08fh,08ah,093h,09ch	; 17a6
	defb 08dh,090h,0f5h	; 17b6
; sistema 173: Sepulcro
	defb 0ach,09ah,08fh,08ah,093h,09ch,08dh,090h,0f5h	; 17b9
; sistema 174: Gruta
	defb 0b8h,08dh,08ah,08bh,09eh,0f5h	; 17c2
; sistema 175: Frente al Chichanchob
	defb 0b9h,08dh,09ah,091h,08bh,09ah,0dfh,09eh,093h,0dfh,0bch,097h,096h,09ch,097h,09eh	; 17c8
	defb 091h,09ch,097h,090h,09dh,0f5h	; 17d8
; sistema 176: Chichanchob
	defb 0bch,097h,096h,09ch,097h,09eh,091h,09ch,097h,090h,09dh,0f5h	; 17de
; sistema 177: Explanada del Observatorio
	defb 0bah,087h,08fh,093h,09eh,091h,09eh,09bh,09eh,0dfh,09bh,09ah,093h,0dfh,0b0h,09dh	; 17ea
	defb 08ch,09ah,08dh,089h,09eh,08bh,090h,08dh,096h,090h,0f5h	; 17fa
; sistema 178: Escalera Interior
	defb 0bah,08ch,09ch,09eh,093h,09ah,08dh,09eh,0dfh,0b6h,091h,08bh,09ah,08dh,096h,090h	; 1805
	defb 08dh,0f5h	; 1815
; sistema 179: Cúpula del Observatorio
	defb 0bch,0e6h,08fh,08ah,093h,09eh,0dfh,09bh,09ah,093h,0dfh,0b0h,09dh,08ch,09ah,08dh	; 1817
	defb 089h,09eh,08bh,090h,08dh,096h,090h,0f5h	; 1827
; sistema 180: Antiguo Jardin
	defb 0beh,091h,08bh,096h,098h,08ah,090h,0dfh,0b5h,09eh,08dh,09bh,096h,091h,0f5h	; 182f
; sistema 181: Piedras Viejas
	defb 0afh,096h,09ah,09bh,08dh,09eh,08ch,0dfh,0a9h,096h,09ah,095h,09eh,08ch,0f5h	; 183e
; sistema 182: Frente al Akab D'zib
	defb 0b9h,08dh,09ah,091h,08bh,09ah,0dfh,09eh,093h,0dfh,0beh,094h,09eh,09dh,0dfh,0bbh	; 184d
	defb 0d8h,085h,096h,09dh,0f5h	; 185d
; sistema 183: Explanada de las Doncellas
	defb 0bah,087h,08fh,093h,09eh,091h,09eh,09bh,09eh,0dfh,09bh,09ah,0dfh,093h,09eh,08ch	; 1862
	defb 0dfh,0bbh,090h,091h,09ch,09ah,093h,093h,09eh,08ch,0f5h	; 1872
; sistema 184: Casa de las doncellas
	defb 0bch,09eh,08ch,09eh,0dfh,09bh,09ah,0dfh,093h,09eh,08ch,0dfh,09bh,090h,091h,09ch	; 187d
	defb 09ah,093h,093h,09eh,08ch,0f5h	; 188d
; sistema 185: Frente a los Tres Dinteles
	defb 0b9h,08dh,09ah,091h,08bh,09ah,0dfh,09eh,0dfh,093h,090h,08ch,0dfh,0abh,08dh,09ah	; 1893
	defb 08ch,0dfh,0bbh,096h,091h,08bh,09ah,093h,09ah,08ch,0f5h	; 18a3
; sistema 186: Altar de Chac Mool
	defb 0beh,093h,08bh,09eh,08dh,0dfh,09bh,09ah,0dfh,0bch,097h,09eh,09ch,0dfh,0b2h,090h	; 18ae
	defb 090h,093h,0f5h	; 18be
; sistema 187: Via Sagrada
	defb 0a9h,096h,09eh,0dfh,0ach,09eh,098h,08dh,09eh,09bh,09eh,0f5h	; 18c1
; sistema 188: Cenote Sagrado
	defb 0bch,09ah,091h,090h,08bh,09ah,0dfh,0ach,09eh,098h,08dh,09eh,09bh,090h,0f5h	; 18cd
; sistema 189: Al borde del agua
	defb 0beh,093h,0dfh,09dh,090h,08dh,09bh,09ah,0dfh,09bh,09ah,093h,0dfh,09eh,098h,08ah	; 18dc
	defb 09eh,0f5h	; 18ec
; sistema 190: El Templo del Jaguar
	defb 0bah,093h,0dfh,0abh,09ah,092h,08fh,093h,090h,0dfh,09bh,09ah,093h,0dfh,0b5h,09eh	; 18ee
	defb 098h,08ah,09eh,08dh,0f5h	; 18fe
; sistema 191: Interior del Templo
	defb 0b6h,091h,08bh,09ah,08dh,096h,090h,08dh,0dfh,09bh,09ah,093h,0dfh,0abh,09ah,092h	; 1903
	defb 08fh,093h,090h,0f5h	; 1913
; sistema 192: Altar Superior
	defb 0beh,093h,08bh,09eh,08dh,0dfh,0ach,08ah,08fh,09ah,08dh,096h,090h,08dh,0f5h	; 1917
; sistema 193: Estadio
	defb 0bah,08ch,08bh,09eh,09bh,096h,090h,0f5h	; 1926
; sistema 194: @ se transforma en 
	defb 0bfh,0dfh,08ch,09ah,0dfh,08bh,08dh,09eh,091h,08ch,099h,090h,08dh,092h,09eh,0dfh	; 192e
	defb 09ah,091h,0dfh,0f5h	; 193e
; sistema 195: Ves todo de color 
	defb 0a9h,09ah,08ch,0dfh,08bh,090h,09bh,090h,0dfh,09bh,09ah,0dfh,09ch,090h,093h,090h	; 1942
	defb 08dh,0dfh,0f5h	; 1952
; sistema 196: marrón
	defb 092h,09eh,08dh,08dh,0e7h,091h,0f5h	; 1955
; sistema 197: rojo
	defb 08dh,090h,095h,090h,0f5h	; 195c
; sistema 198: amarillo
	defb 09eh,092h,09eh,08dh,096h,093h,093h,090h,0f5h	; 1961
; sistema 199: azul
	defb 09eh,085h,08ah,093h,0f5h	; 196a
; sistema 200: verde
	defb 089h,09ah,08dh,09bh,09ah,0f5h	; 196f
; sistema 201: Hermosa vista 
	defb 0b7h,09ah,08dh,092h,090h,08ch,09eh,0dfh,089h,096h,08ch,08bh,09eh,0dfh,0f5h	; 1975
; sistema 202: ampliada 
	defb 09eh,092h,08fh,093h,096h,09eh,09bh,09eh,0dfh,0f5h	; 1984
; sistema 203: del Juego de Pelota y el Muro
	defb 09bh,09ah,093h,0dfh,0b5h,08ah,09ah,098h,090h,0dfh,09bh,09ah,0dfh,0afh,09ah,093h	; 198e
	defb 090h,08bh,09eh,0dfh,086h,0dfh,09ah,093h,0dfh,0b2h,08ah,08dh,090h,0f5h	; 199e
; sistema 204: de la jungla
	defb 09bh,09ah,0dfh,093h,09eh,0dfh,095h,08ah,091h,098h,093h,09eh,0f5h	; 19ac
; sistema 205: de la Explanada del Observatorio
	defb 09bh,09ah,0dfh,093h,09eh,0dfh,0bah,087h,08fh,093h,09eh,091h,09eh,09bh,09eh,0dfh	; 19b9
	defb 09bh,09ah,093h,0dfh,0b0h,09dh,08ch,09ah,08dh,089h,09eh,08bh,090h,08dh,096h,090h	; 19c9
	defb 0f5h	; 19d9
; sistema 206: de la jungla
	defb 09bh,09ah,0dfh,093h,09eh,0dfh,095h,08ah,091h,098h,093h,09eh,0f5h	; 19da
; sistema 207: del castillo de Kukulkan
	defb 09bh,09ah,093h,0dfh,09ch,09eh,08ch,08bh,096h,093h,093h,090h,0dfh,09bh,09ah,0dfh	; 19e7
	defb 0b4h,08ah,094h,08ah,093h,094h,09eh,091h,0f5h	; 19f7
; sistema 208: de la jungla
	defb 09bh,09ah,0dfh,093h,09eh,0dfh,095h,08ah,091h,098h,093h,09eh,0f5h	; 1a00
; sistema 209: del Akab D'zib
	defb 09bh,09ah,093h,0dfh,0beh,094h,09eh,09dh,0dfh,0bbh,0d8h,085h,096h,09dh,0f5h	; 1a0d
; sistema 210: ¡No hay ventana! / 
	defb 0eeh,0b1h,090h,0dfh,097h,09eh,086h,0dfh,089h,09ah,091h,08bh,09eh,091h,09eh,0deh	; 1a1c
	defb 0f2h,0f5h	; 1a2c
; sistema 211: una serpiente
	defb 08ah,091h,09eh,0dfh,08ch,09ah,08dh,08fh,096h,09ah,091h,08bh,09ah,0f5h	; 1a2e
; sistema 212: un águila
	defb 08ah,091h,0dfh,0eah,098h,08ah,096h,093h,09eh,0f5h	; 1a3c
; sistema 213: un jaguar
	defb 08ah,091h,0dfh,095h,09eh,098h,08ah,09eh,08dh,0f5h	; 1a46
; sistema 214: un mono
	defb 08ah,091h,0dfh,092h,090h,091h,090h,0f5h	; 1a50
; sistema 215: un cocodrilo
	defb 08ah,091h,0dfh,09ch,090h,09ch,090h,09bh,08dh,096h,093h,090h,0f5h	; 1a58
; sistema 216: una araña
	defb 08ah,091h,09eh,0dfh,09eh,08dh,09eh,0e5h,09eh,0f5h	; 1a65
; sistema 217: un escorpión
	defb 08ah,091h,0dfh,09ah,08ch,09ch,090h,08dh,08fh,096h,0e7h,091h,0f5h	; 1a6f
; sistema 218: un loro
	defb 08ah,091h,0dfh,093h,090h,08dh,090h,0f5h	; 1a7c
; sistema 219: una ovejita
	defb 08ah,091h,09eh,0dfh,090h,089h,09ah,095h,096h,08bh,09eh,0f5h	; 1a84
; sistema 220: un tiburón
	defb 08ah,091h,0dfh,08bh,096h,09dh,08ah,08dh,0e7h,091h,0f5h	; 1a90
; sistema 221: .- 
	defb 0dfh,0d1h,0d2h,0dfh,0f5h	; 1a9b
; sistema 222: Es Quetzalcoatl-Kukulkan
	defb 0bah,08ch,0dfh,0aeh,08ah,09ah,08bh,085h,09eh,093h,09ch,090h,09eh,08bh,093h,0d2h	; 1aa0
	defb 0b4h,08ah,094h,08ah,093h,094h,09eh,091h,0f5h	; 1ab0
; sistema 223: Es Xochiyaoyotl
	defb 0bah,08ch,0dfh,0a7h,090h,09ch,097h,096h,086h,09eh,090h,086h,090h,08bh,093h,0f5h	; 1ab9
; sistema 224: Son dos Tlamatimine
	defb 0ach,090h,091h,0dfh,09bh,090h,08ch,0dfh,0abh,093h,09eh,092h,09eh,08bh,096h,092h	; 1ac9
	defb 096h,091h,09ah,0f5h	; 1ad9
; sistema 225: Es Xochiquétzal
	defb 0bah,08ch,0dfh,0a7h,090h,09ch,097h,096h,08eh,08ah,0e9h,08bh,085h,09eh,093h,0f5h	; 1add
; sistema 226: Es Ipoc Klatex
	defb 0bah,08ch,0dfh,0b6h,08fh,090h,09ch,0dfh,0b4h,093h,09eh,08bh,09ah,087h,0f5h	; 1aed
; sistema 227: Es el dios Tlaloc
	defb 0bah,08ch,0dfh,09ah,093h,0dfh,09bh,096h,090h,08ch,0dfh,0abh,093h,09eh,093h,090h	; 1afc
	defb 09ch,0f5h	; 1b0c
; sistema 228: Son Nokon Zibolab y Dazin Likor
	defb 0ach,090h,091h,0dfh,0b1h,090h,094h,090h,091h,0dfh,0a5h,096h,09dh,090h,093h,09eh	; 1b0e
	defb 09dh,0dfh,086h,0dfh,0bbh,09eh,085h,096h,091h,0dfh,0b3h,096h,094h,090h,08dh,0f5h	; 1b1e
; sistema 229: Es Hunhun-Ahpu
	defb 0bah,08ch,0dfh,0b7h,08ah,091h,097h,08ah,091h,0d2h,0beh,097h,08fh,08ah,0f5h	; 1b2e
; sistema 230: Es Coatlicue
	defb 0bah,08ch,0dfh,0bch,090h,09eh,08bh,093h,096h,09ch,08ah,09ah,0f5h	; 1b3d
; sistema 231: dios mesoamericano
	defb 09bh,096h,090h,08ch,0dfh,092h,09ah,08ch,090h,09eh,092h,09ah,08dh,096h,09ch,09eh	; 1b4a
	defb 091h,090h,0f5h	; 1b5a
; sistema 232: jefe del Clan Aguila
	defb 095h,09ah,099h,09ah,0dfh,09bh,09ah,093h,0dfh,0bch,093h,09eh,091h,0dfh,0beh,098h	; 1b5d
	defb 08ah,096h,093h,09eh,0f5h	; 1b6d
; sistema 233: altos sacerdotes Mayas
	defb 09eh,093h,08bh,090h,08ch,0dfh,08ch,09eh,09ch,09ah,08dh,09bh,090h,08bh,09ah,08ch	; 1b72
	defb 0dfh,0b2h,09eh,086h,09eh,08ch,0f5h	; 1b82
; sistema 234: diosa de las flores
	defb 09bh,096h,090h,08ch,09eh,0dfh,09bh,09ah,0dfh,093h,09eh,08ch,0dfh,099h,093h,090h	; 1b89
	defb 08dh,09ah,08ch,0f5h	; 1b99
; sistema 235: el más afamado médico Maya
	defb 09ah,093h,0dfh,092h,0eah,08ch,0dfh,09eh,099h,09eh,092h,09eh,09bh,090h,0dfh,092h	; 1b9d
	defb 0e9h,09bh,096h,09ch,090h,0dfh,0b2h,09eh,086h,09eh,0f5h	; 1bad
; sistema 236: señor de la lluvia
	defb 08ch,09ah,0e5h,090h,08dh,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,093h,093h,08ah,089h	; 1bb8
	defb 096h,09eh,0f5h	; 1bc8
; sistema 237: los juerguistas borrachos
	defb 093h,090h,08ch,0dfh,095h,08ah,09ah,08dh,098h,08ah,096h,08ch,08bh,09eh,08ch,0dfh	; 1bcb
	defb 09dh,090h,08dh,08dh,09eh,09ch,097h,090h,08ch,0f5h	; 1bdb
; sistema 238: gran jugador de Tlachtli
	defb 098h,08dh,09eh,091h,0dfh,095h,08ah,098h,09eh,09bh,090h,08dh,0dfh,09bh,09ah,0dfh	; 1be5
	defb 0abh,093h,09eh,09ch,097h,08bh,093h,096h,0f5h	; 1bf5
; sistema 239: la Madre Loca de las Serpientes
	defb 093h,09eh,0dfh,0b2h,09eh,09bh,08dh,09ah,0dfh,0b3h,090h,09ch,09eh,0dfh,09bh,09ah	; 1bfe
	defb 0dfh,093h,09eh,08ch,0dfh,0ach,09ah,08dh,08fh,096h,09ah,091h,08bh,09ah,08ch,0f5h	; 1c0e
; sistema 240: Oyes su voz: 
	defb 0b0h,086h,09ah,08ch,0dfh,08ch,08ah,0dfh,089h,090h,085h,0c5h,0dfh,0f5h	; 1c1e

; ===== LOS MENSAJES DEL SISTEMA: donde esta cada texto =====
DATA_mensajes_del_sistema:
; donde empieza cada uno
	defw 00d9ah,00d9bh,00dafh,00db0h,00db7h,00db9h,00dbah,00dddh	; 1c2c
	defw 00de8h,00dfch,00e04h,00e15h,00e24h,00e2eh,00e4eh,00e4fh	; 1c3c
	defw 00e56h,00e57h,00e5fh,00e6dh,00e83h,00each,00ec0h,00ec1h	; 1c4c
	defw 00ed7h,00eedh,00efbh,00f13h,00f49h,00f64h,00f72h,00f74h	; 1c5c
	defw 00f76h,00f7dh,00f81h,00f82h,00f95h,00f9fh,00fach,00fbah	; 1c6c
	defw 00fc4h,00fdah,00ff1h,01028h,01047h,01053h,01061h,01064h	; 1c7c
	defw 01068h,0106bh,01079h,0108ah,0108dh,010a4h,010abh,010adh	; 1c8c
	defw 010afh,010b0h,010cah,010cbh,010dch,010f0h,01105h,0111bh	; 1c9c
	defw 0111dh,01121h,01123h,01139h,0113bh,0113eh,01142h,01157h	; 1cac
	defw 01158h,01159h,0115ah,0115bh,01165h,01174h,01188h,01328h	; 1cbc
	defw 01334h,01350h,01365h,01387h,0139eh,013abh,013bah,013c5h	; 1ccc
	defw 013e9h,01404h,01405h,01406h,01407h,01408h,01411h,01426h	; 1cdc
	defw 01432h,01446h,01455h,01461h,01471h,01474h,01478h,0147ah	; 1cec
	defw 0147ch,0148ah,014a4h,014bch,014d8h,014d9h,014dah,014e8h	; 1cfc
	defw 014e9h,014f1h,014fch,01508h,01516h,0152fh,01532h,01535h	; 1d0c
	defw 01539h,0153dh,01540h,01543h,01547h,0154bh,01557h,01566h	; 1d1c
	defw 01576h,01583h,015a2h,015bah,015bdh,015c2h,015c8h,015d2h	; 1d2c
	defw 015dch,015f2h,0160ch,0160fh,01612h,01616h,0162ah,01630h	; 1d3c
	defw 01634h,01639h,0163fh,01647h,01650h,01658h,01661h,01667h	; 1d4c
	defw 0166dh,01674h,0167ah,0168fh,01696h,0169dh,016b2h,016c8h	; 1d5c
	defw 016c9h,016d9h,016f4h,0170bh,01716h,0171bh,01734h,01744h	; 1d6c
	defw 01754h,01766h,0177eh,01792h,017a6h,017b9h,017c2h,017c8h	; 1d7c
	defw 017deh,017eah,01805h,01817h,0182fh,0183eh,0184dh,01862h	; 1d8c
	defw 0187dh,01893h,018aeh,018c1h,018cdh,018dch,018eeh,01903h	; 1d9c
	defw 01917h,01926h,0192eh,01942h,01955h,0195ch,01961h,0196ah	; 1dac
	defw 0196fh,01975h,01984h,0198eh,019ach,019b9h,019dah,019e7h	; 1dbc
	defw 01a00h,01a0dh,01a1ch,01a2eh,01a3ch,01a46h,01a50h,01a58h	; 1dcc
	defw 01a65h,01a6fh,01a7ch,01a84h,01a90h,01a9bh,01aa0h,01ab9h	; 1ddc
	defw 01ac9h,01addh,01aedh,01afch,01b0eh,01b2eh,01b3dh,01b4ah	; 1dec
	defw 01b5dh,01b72h,01b89h,01b9dh,01bb8h,01bcbh,01be5h,01bfeh	; 1dfc
	defw 01c1eh	; 1e0c

; ===== LOS MENSAJES: los textos, con los bits al reves =====
DATA_mensajes_0:
; mensaje 0: Está oscuro
	defb 0bah,08ch,08bh,0eah,0dfh,090h,08ch,09ch,08ah,08dh,090h,0f5h	; 1e0e
; mensaje 1: Su luz destaca nuevos relieves en las piedras
	defb 0ach,08ah,0dfh,093h,08ah,085h,0dfh,09bh,09ah,08ch,08bh,09eh,09ch,09eh,0dfh,091h	; 1e1a
	defb 08ah,09ah,089h,090h,08ch,0dfh,08dh,09ah,093h,096h,09ah,089h,09ah,08ch,0dfh,09ah	; 1e2a
	defb 091h,0dfh,093h,09eh,08ch,0dfh,08fh,096h,09ah,09bh,08dh,09eh,08ch,0f5h	; 1e3a
; mensaje 2: Depresión en el vientre del dios. Muy usada y cargada de energía
	defb 0bbh,09ah,08fh,08dh,09ah,08ch,096h,0e7h,091h,0dfh,09ah,091h,0dfh,09ah,093h,0dfh	; 1e48
	defb 089h,096h,09ah,091h,08bh,08dh,09ah,0dfh,09bh,09ah,093h,0dfh,09bh,096h,090h,08ch	; 1e58
	defb 0d1h,0dfh,0b2h,08ah,086h,0dfh,08ah,08ch,09eh,09bh,09eh,0dfh,086h,0dfh,09ch,09eh	; 1e68
	defb 08dh,098h,09eh,09bh,09eh,0dfh,09bh,09ah,0dfh,09ah,091h,09ah,08dh,098h,0e8h,09eh	; 1e78
	defb 0f5h	; 1e88
; mensaje 3: Es un lugar ideal para esconder cosas (siempre que no haya un espectador sentado encima)
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,093h,08ah,098h,09eh,08dh,0dfh,096h,09bh,09ah,09eh	; 1e89
	defb 093h,0dfh,08fh,09eh,08dh,09eh,0dfh,09ah,08ch,09ch,090h,091h,09bh,09ah,08dh,0dfh	; 1e99
	defb 09ch,090h,08ch,09eh,08ch,0dfh,0d7h,08ch,096h,09ah,092h,08fh,08dh,09ah,0dfh,08eh	; 1ea9
	defb 08ah,09ah,0dfh,091h,090h,0dfh,097h,09eh,086h,09eh,0dfh,08ah,091h,0dfh,09ah,08ch	; 1eb9
	defb 08fh,09ah,09ch,08bh,09eh,09bh,090h,08dh,0dfh,08ch,09ah,091h,08bh,09eh,09bh,090h	; 1ec9
	defb 0dfh,09ah,091h,09ch,096h,092h,09eh,0d6h,0f5h	; 1ed9
; mensaje 4: Cilindro artificial muy pulido
	defb 0bch,096h,093h,096h,091h,09bh,08dh,090h,0dfh,09eh,08dh,08bh,096h,099h,096h,09ch	; 1ee2
	defb 096h,09eh,093h,0dfh,092h,08ah,086h,0dfh,08fh,08ah,093h,096h,09bh,090h,0f5h	; 1ef2
; mensaje 5: Pequeña y destinada a transmutaciones mágicas
	defb 0afh,09ah,08eh,08ah,09ah,0e5h,09eh,0dfh,086h,0dfh,09bh,09ah,08ch,08bh,096h,091h	; 1f01
	defb 09eh,09bh,09eh,0dfh,09eh,0dfh,08bh,08dh,09eh,091h,08ch,092h,08ah,08bh,09eh,09ch	; 1f11
	defb 096h,090h,091h,09ah,08ch,0dfh,092h,0eah,098h,096h,09ch,09eh,08ch,0f5h	; 1f21
; mensaje 6: Copita pétrea de un metro de altura. Muy chamuscada
	defb 0bch,090h,08fh,096h,08bh,09eh,0dfh,08fh,0e9h,08bh,08dh,09ah,09eh,0dfh,09bh,09ah	; 1f2f
	defb 0dfh,08ah,091h,0dfh,092h,09ah,08bh,08dh,090h,0dfh,09bh,09ah,0dfh,09eh,093h,08bh	; 1f3f
	defb 08ah,08dh,09eh,0d1h,0dfh,0b2h,08ah,086h,0dfh,09ch,097h,09eh,092h,08ah,08ch,09ch	; 1f4f
	defb 09eh,09bh,09eh,0f5h	; 1f5f
; mensaje 7: Para fermentar bebidas
	defb 0afh,09eh,08dh,09eh,0dfh,099h,09ah,08dh,092h,09ah,091h,08bh,09eh,08dh,0dfh,09dh	; 1f63
	defb 09ah,09dh,096h,09bh,09eh,08ch,0f5h	; 1f73
; mensaje 8: Es una vasija de barro
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,089h,09eh,08ch,096h,095h,09eh,0dfh,09bh,09ah	; 1f7a
	defb 0dfh,09dh,09eh,08dh,08dh,090h,0f5h	; 1f8a
; mensaje 9: Largas hileras de piedra escalonadas formando gradas para el sufrido público.
	defb 0b3h,09eh,08dh,098h,09eh,08ch,0dfh,097h,096h,093h,09ah,08dh,09eh,08ch,0dfh,09bh	; 1f91
	defb 09ah,0dfh,08fh,096h,09ah,09bh,08dh,09eh,0dfh,09ah,08ch,09ch,09eh,093h,090h,091h	; 1fa1
	defb 09eh,09bh,09eh,08ch,0dfh,099h,090h,08dh,092h,09eh,091h,09bh,090h,0dfh,098h,08dh	; 1fb1
	defb 09eh,09bh,09eh,08ch,0dfh,08fh,09eh,08dh,09eh,0dfh,09ah,093h,0dfh,08ch,08ah,099h	; 1fc1
	defb 08dh,096h,09bh,090h,0dfh,08fh,0e6h,09dh,093h,096h,09ch,090h,0d1h,0f5h	; 1fd1
; mensaje 10: Animado por tu visión, te armas de paciencia y comienzas a buscar la bancada hueca. Tras decorar con la piel de tus nudillos un par de filas,
; das al fin con ella.
	defb 0beh,091h,096h,092h,09eh,09bh,090h,0dfh,08fh,090h,08dh,0dfh,08bh,08ah,0dfh,089h	; 1fdf
	defb 096h,08ch,096h,0e7h,091h,0d3h,0dfh,08bh,09ah,0dfh,09eh,08dh,092h,09eh,08ch,0dfh	; 1fef
	defb 09bh,09ah,0dfh,08fh,09eh,09ch,096h,09ah,091h,09ch,096h,09eh,0dfh,086h,0dfh,09ch	; 1fff
	defb 090h,092h,096h,09ah,091h,085h,09eh,08ch,0dfh,09eh,0dfh,09dh,08ah,08ch,09ch,09eh	; 200f
	defb 08dh,0dfh,093h,09eh,0dfh,09dh,09eh,091h,09ch,09eh,09bh,09eh,0dfh,097h,08ah,09ah	; 201f
	defb 09ch,09eh,0d1h,0dfh,0abh,08dh,09eh,08ch,0dfh,09bh,09ah,09ch,090h,08dh,09eh,08dh	; 202f
	defb 0dfh,09ch,090h,091h,0dfh,093h,09eh,0dfh,08fh,096h,09ah,093h,0dfh,09bh,09ah,0dfh	; 203f
	defb 08bh,08ah,08ch,0dfh,091h,08ah,09bh,096h,093h,093h,090h,08ch,0dfh,08ah,091h,0dfh	; 204f
	defb 08fh,09eh,08dh,0dfh,09bh,09ah,0dfh,099h,096h,093h,09eh,08ch,0d3h,0dfh,09bh,09eh	; 205f
	defb 08ch,0dfh,09eh,093h,0dfh,099h,096h,091h,0dfh,09ch,090h,091h,0dfh,09ah,093h,093h	; 206f
	defb 09eh,0d1h,0f5h	; 207f
; mensaje 11: Su elegante diseño y decoración indican que fué usada para ofrendas a los dioses
	defb 0ach,08ah,0dfh,09ah,093h,09ah,098h,09eh,091h,08bh,09ah,0dfh,09bh,096h,08ch,09ah	; 2082
	defb 0e5h,090h,0dfh,086h,0dfh,09bh,09ah,09ch,090h,08dh,09eh,09ch,096h,0e7h,091h,0dfh	; 2092
	defb 096h,091h,09bh,096h,09ch,09eh,091h,0dfh,08eh,08ah,09ah,0dfh,099h,08ah,0e9h,0dfh	; 20a2
	defb 08ah,08ch,09eh,09bh,09eh,0dfh,08fh,09eh,08dh,09eh,0dfh,090h,099h,08dh,09ah,091h	; 20b2
	defb 09bh,09eh,08ch,0dfh,09eh,0dfh,093h,090h,08ch,0dfh,09bh,096h,090h,08ch,09ah,08ch	; 20c2
	defb 0f5h	; 20d2
; mensaje 12: De durísima obsidiana. Su uso principal estaba destinado a la preparación de diversas sustancias para ritos religiosos. Usarlo para algo tan
; vulgar como comer era un sacrilegio castigado con la muerte
	defb 0bbh,09ah,0dfh,09bh,08ah,08dh,0e8h,08ch,096h,092h,09eh,0dfh,090h,09dh,08ch,096h	; 20d3
	defb 09bh,096h,09eh,091h,09eh,0d1h,0dfh,0ach,08ah,0dfh,08ah,08ch,090h,0dfh,08fh,08dh	; 20e3
	defb 096h,091h,09ch,096h,08fh,09eh,093h,0dfh,09ah,08ch,08bh,09eh,09dh,09eh,0dfh,09bh	; 20f3
	defb 09ah,08ch,08bh,096h,091h,09eh,09bh,090h,0dfh,09eh,0dfh,093h,09eh,0dfh,08fh,08dh	; 2103
	defb 09ah,08fh,09eh,08dh,09eh,09ch,096h,0e7h,091h,0dfh,09bh,09ah,0dfh,09bh,096h,089h	; 2113
	defb 09ah,08dh,08ch,09eh,08ch,0dfh,08ch,08ah,08ch,08bh,09eh,091h,09ch,096h,09eh,08ch	; 2123
	defb 0dfh,08fh,09eh,08dh,09eh,0dfh,08dh,096h,08bh,090h,08ch,0dfh,08dh,09ah,093h,096h	; 2133
	defb 098h,096h,090h,08ch,090h,08ch,0d1h,0dfh,0aah,08ch,09eh,08dh,093h,090h,0dfh,08fh	; 2143
	defb 09eh,08dh,09eh,0dfh,09eh,093h,098h,090h,0dfh,08bh,09eh,091h,0dfh,089h,08ah,093h	; 2153
	defb 098h,09eh,08dh,0dfh,09ch,090h,092h,090h,0dfh,09ch,090h,092h,09ah,08dh,0dfh,09ah	; 2163
	defb 08dh,09eh,0dfh,08ah,091h,0dfh,08ch,09eh,09ch,08dh,096h,093h,09ah,098h,096h,090h	; 2173
	defb 0dfh,09ch,09eh,08ch,08bh,096h,098h,09eh,09bh,090h,0dfh,09ch,090h,091h,0dfh,093h	; 2183
	defb 09eh,0dfh,092h,08ah,09ah,08dh,08bh,09ah,0f5h	; 2193
; mensaje 13: . Un pasadizo descendente se abre en una de las paredes
	defb 0d1h,0dfh,0aah,091h,0dfh,08fh,09eh,08ch,09eh,09bh,096h,085h,090h,0dfh,09bh,09ah	; 219c
	defb 08ch,09ch,09ah,091h,09bh,09ah,091h,08bh,09ah,0dfh,08ch,09ah,0dfh,09eh,09dh,08dh	; 21ac
	defb 09ah,0dfh,09ah,091h,0dfh,08ah,091h,09eh,0dfh,09bh,09ah,0dfh,093h,09eh,08ch,0dfh	; 21bc
	defb 08fh,09eh,08dh,09ah,09bh,09ah,08ch,0f5h	; 21cc
; mensaje 14: Sin la ayuda de un mazo, el escoplo es inútil.
	defb 0ach,096h,091h,0dfh,093h,09eh,0dfh,09eh,086h,08ah,09bh,09eh,0dfh,09bh,09ah,0dfh	; 21d4
	defb 08ah,091h,0dfh,092h,09eh,085h,090h,0d3h,0dfh,09ah,093h,0dfh,09ah,08ch,09ch,090h	; 21e4
	defb 08fh,093h,090h,0dfh,09ah,08ch,0dfh,096h,091h,0e6h,08bh,096h,093h,0d1h,0f5h	; 21f4
; mensaje 15: Ha sido abandonado recientemente y está empezando a deteriorarse
	defb 0b7h,09eh,0dfh,08ch,096h,09bh,090h,0dfh,09eh,09dh,09eh,091h,09bh,090h,091h,09eh	; 2203
	defb 09bh,090h,0dfh,08dh,09ah,09ch,096h,09ah,091h,08bh,09ah,092h,09ah,091h,08bh,09ah	; 2213
	defb 0dfh,086h,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah,092h,08fh,09ah,085h,09eh,091h,09bh	; 2223
	defb 090h,0dfh,09eh,0dfh,09bh,09ah,08bh,09ah,08dh,096h,090h,08dh,09eh,08dh,08ch,09ah	; 2233
	defb 0f5h	; 2243
; mensaje 16: Se ve que es reciente y, aunque algo ahumado, está en perfecto estado
	defb 0ach,09ah,0dfh,089h,09ah,0dfh,08eh,08ah,09ah,0dfh,09ah,08ch,0dfh,08dh,09ah,09ch	; 2244
	defb 096h,09ah,091h,08bh,09ah,0dfh,086h,0d3h,0dfh,09eh,08ah,091h,08eh,08ah,09ah,0dfh	; 2254
	defb 09eh,093h,098h,090h,0dfh,09eh,097h,08ah,092h,09eh,09bh,090h,0d3h,0dfh,09ah,08ch	; 2264
	defb 08bh,0eah,0dfh,09ah,091h,0dfh,08fh,09ah,08dh,099h,09ah,09ch,08bh,090h,0dfh,09ah	; 2274
	defb 08ch,08bh,09eh,09bh,090h,0f5h	; 2284
; mensaje 17: Del tamaño de una pelota y tiene un agujero
	defb 0bbh,09ah,093h,0dfh,08bh,09eh,092h,09eh,0e5h,090h,0dfh,09bh,09ah,0dfh,08ah,091h	; 228a
	defb 09eh,0dfh,08fh,09ah,093h,090h,08bh,09eh,0dfh,086h,0dfh,08bh,096h,09ah,091h,09ah	; 229a
	defb 0dfh,08ah,091h,0dfh,09eh,098h,08ah,095h,09ah,08dh,090h,0f5h	; 22aa
; mensaje 18: Estos pequeños frasquitos, de estrechísima boca, contienen aceites destinados, como uso sagrado, a la purificación de utensilios y, como uso
; profano, para facilitar el rodamiento de las muchas superficies pétreas
	defb 0bah,08ch,08bh,090h,08ch,0dfh,08fh,09ah,08eh,08ah,09ah,0e5h,090h,08ch,0dfh,099h	; 22b6
	defb 08dh,09eh,08ch,08eh,08ah,096h,08bh,090h,08ch,0d3h,0dfh,09bh,09ah,0dfh,09ah,08ch	; 22c6
	defb 08bh,08dh,09ah,09ch,097h,0e8h,08ch,096h,092h,09eh,0dfh,09dh,090h,09ch,09eh,0d3h	; 22d6
	defb 0dfh,09ch,090h,091h,08bh,096h,09ah,091h,09ah,091h,0dfh,09eh,09ch,09ah,096h,08bh	; 22e6
	defb 09ah,08ch,0dfh,09bh,09ah,08ch,08bh,096h,091h,09eh,09bh,090h,08ch,0d3h,0dfh,09ch	; 22f6
	defb 090h,092h,090h,0dfh,08ah,08ch,090h,0dfh,08ch,09eh,098h,08dh,09eh,09bh,090h,0d3h	; 2306
	defb 0dfh,09eh,0dfh,093h,09eh,0dfh,08fh,08ah,08dh,096h,099h,096h,09ch,09eh,09ch,096h	; 2316
	defb 0e7h,091h,0dfh,09bh,09ah,0dfh,08ah,08bh,09ah,091h,08ch,096h,093h,096h,090h,08ch	; 2326
	defb 0dfh,086h,0d3h,0dfh,09ch,090h,092h,090h,0dfh,08ah,08ch,090h,0dfh,08fh,08dh,090h	; 2336
	defb 099h,09eh,091h,090h,0d3h,0dfh,08fh,09eh,08dh,09eh,0dfh,099h,09eh,09ch,096h,093h	; 2346
	defb 096h,08bh,09eh,08dh,0dfh,09ah,093h,0dfh,08dh,090h,09bh,09eh,092h,096h,09ah,091h	; 2356
	defb 08bh,090h,0dfh,09bh,09ah,0dfh,093h,09eh,08ch,0dfh,092h,08ah,09ch,097h,09eh,08ch	; 2366
	defb 0dfh,08ch,08ah,08fh,09ah,08dh,099h,096h,09ch,096h,09ah,08ch,0dfh,08fh,0e9h,08bh	; 2376
	defb 08dh,09ah,09eh,08ch,0f5h	; 2386
; mensaje 19: Contiene una pasta usada como disolvente
	defb 0bch,090h,091h,08bh,096h,09ah,091h,09ah,0dfh,08ah,091h,09eh,0dfh,08fh,09eh,08ch	; 238b
	defb 08bh,09eh,0dfh,08ah,08ch,09eh,09bh,09eh,0dfh,09ch,090h,092h,090h,0dfh,09bh,096h	; 239b
	defb 08ch,090h,093h,089h,09ah,091h,08bh,09ah,0f5h	; 23ab
; mensaje 20: Estas ampollas eran usadas como contenedores de filtros medicinales
	defb 0bah,08ch,08bh,09eh,08ch,0dfh,09eh,092h,08fh,090h,093h,093h,09eh,08ch,0dfh,09ah	; 23b4
	defb 08dh,09eh,091h,0dfh,08ah,08ch,09eh,09bh,09eh,08ch,0dfh,09ch,090h,092h,090h,0dfh	; 23c4
	defb 09ch,090h,091h,08bh,09ah,091h,09ah,09bh,090h,08dh,09ah,08ch,0dfh,09bh,09ah,0dfh	; 23d4
	defb 099h,096h,093h,08bh,08dh,090h,08ch,0dfh,092h,09ah,09bh,096h,09ch,096h,091h,09eh	; 23e4
	defb 093h,09ah,08ch,0f5h	; 23f4
; mensaje 21: Bella obra de obsidiana  de problable uso como objeto contundente en la preparación de pociones mágico-protectoras
	defb 0bdh,09ah,093h,093h,09eh,0dfh,090h,09dh,08dh,09eh,0dfh,09bh,09ah,0dfh,090h,09dh	; 23f8
	defb 08ch,096h,09bh,096h,09eh,091h,09eh,0dfh,0dfh,09bh,09ah,0dfh,08fh,08dh,090h,09dh	; 2408
	defb 093h,09eh,09dh,093h,09ah,0dfh,08ah,08ch,090h,0dfh,09ch,090h,092h,090h,0dfh,090h	; 2418
	defb 09dh,095h,09ah,08bh,090h,0dfh,09ch,090h,091h,08bh,08ah,091h,09bh,09ah,091h,08bh	; 2428
	defb 09ah,0dfh,09ah,091h,0dfh,093h,09eh,0dfh,08fh,08dh,09ah,08fh,09eh,08dh,09eh,09ch	; 2438
	defb 096h,0e7h,091h,0dfh,09bh,09ah,0dfh,08fh,090h,09ch,096h,090h,091h,09ah,08ch,0dfh	; 2448
	defb 092h,0eah,098h,096h,09ch,090h,0d2h,08fh,08dh,090h,08bh,09ah,09ch,08bh,090h,08dh	; 2458
	defb 09eh,08ch,0f5h	; 2468
; mensaje 22: Parece una habichuela hipertrofiada recubierta por una durísima cáscara protectora
	defb 0afh,09eh,08dh,09ah,09ch,09ah,0dfh,08ah,091h,09eh,0dfh,097h,09eh,09dh,096h,09ch	; 246b
	defb 097h,08ah,09ah,093h,09eh,0dfh,097h,096h,08fh,09ah,08dh,08bh,08dh,090h,099h,096h	; 247b
	defb 09eh,09bh,09eh,0dfh,08dh,09ah,09ch,08ah,09dh,096h,09ah,08dh,08bh,09eh,0dfh,08fh	; 248b
	defb 090h,08dh,0dfh,08ah,091h,09eh,0dfh,09bh,08ah,08dh,0e8h,08ch,096h,092h,09eh,0dfh	; 249b
	defb 09ch,0eah,08ch,09ch,09eh,08dh,09eh,0dfh,08fh,08dh,090h,08bh,09ah,09ch,08bh,090h	; 24ab
	defb 08dh,09eh,0f5h	; 24bb
; mensaje 23: Es de plata, hexagonal y hueco
	defb 0bah,08ch,0dfh,09bh,09ah,0dfh,08fh,093h,09eh,08bh,09eh,0d3h,0dfh,097h,09ah,087h	; 24be
	defb 09eh,098h,090h,091h,09eh,093h,0dfh,086h,0dfh,097h,08ah,09ah,09ch,090h,0f5h	; 24ce
; mensaje 24: De plata, hexagonal y con un nucleo de cuarzo
	defb 0bbh,09ah,0dfh,08fh,093h,09eh,08bh,09eh,0d3h,0dfh,097h,09ah,087h,09eh,098h,090h	; 24dd
	defb 091h,09eh,093h,0dfh,086h,0dfh,09ch,090h,091h,0dfh,08ah,091h,0dfh,091h,08ah,09ch	; 24ed
	defb 093h,09ah,090h,0dfh,09bh,09ah,0dfh,09ch,08ah,09eh,08dh,085h,090h,0f5h	; 24fd
; mensaje 25: Es un trozo de cristal de roca todavía mezclado con muchos residuos minerales
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,08bh,08dh,090h,085h,090h,0dfh,09bh,09ah,0dfh,09ch	; 250b
	defb 08dh,096h,08ch,08bh,09eh,093h,0dfh,09bh,09ah,0dfh,08dh,090h,09ch,09eh,0dfh,08bh	; 251b
	defb 090h,09bh,09eh,089h,0e8h,09eh,0dfh,092h,09ah,085h,09ch,093h,09eh,09bh,090h,0dfh	; 252b
	defb 09ch,090h,091h,0dfh,092h,08ah,09ch,097h,090h,08ch,0dfh,08dh,09ah,08ch,096h,09bh	; 253b
	defb 08ah,090h,08ch,0dfh,092h,096h,091h,09ah,08dh,09eh,093h,09ah,08ch,0f5h	; 254b
; mensaje 26: Es un trozo de cuarzo de gran pureza, en forma de prisma hexagonal
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,08bh,08dh,090h,085h,090h,0dfh,09bh,09ah,0dfh,09ch	; 2559
	defb 08ah,09eh,08dh,085h,090h,0dfh,09bh,09ah,0dfh,098h,08dh,09eh,091h,0dfh,08fh,08ah	; 2569
	defb 08dh,09ah,085h,09eh,0d3h,0dfh,09ah,091h,0dfh,099h,090h,08dh,092h,09eh,0dfh,09bh	; 2579
	defb 09ah,0dfh,08fh,08dh,096h,08ch,092h,09eh,0dfh,097h,09ah,087h,09eh,098h,090h,091h	; 2589
	defb 09eh,093h,0f5h	; 2599
; mensaje 27: Sólo queda una zona con nombres:
	defb 0ach,0e7h,093h,090h,0dfh,08eh,08ah,09ah,09bh,09eh,0dfh,08ah,091h,09eh,0dfh,085h	; 259c
	defb 090h,091h,09eh,0dfh,09ch,090h,091h,0dfh,091h,090h,092h,09dh,08dh,09ah,08ch,0c5h	; 25ac
	defb 0f5h	; 25bc
; mensaje 28: De oro
	defb 0bbh,09ah,0dfh,090h,08dh,090h,0f5h	; 25bd
; mensaje 29: Roca con mucho cristal
	defb 0adh,090h,09ch,09eh,0dfh,09ch,090h,091h,0dfh,092h,08ah,09ch,097h,090h,0dfh,09ch	; 25c4
	defb 08dh,096h,08ch,08bh,09eh,093h,0f5h	; 25d4
; mensaje 30: En el cuenco queda una pelota de caucho.
	defb 0bah,091h,0dfh,09ah,093h,0dfh,09ch,08ah,09ah,091h,09ch,090h,0dfh,08eh,08ah,09ah	; 25db
	defb 09bh,09eh,0dfh,08ah,091h,09eh,0dfh,08fh,09ah,093h,090h,08bh,09eh,0dfh,09bh,09ah	; 25eb
	defb 0dfh,09ch,09eh,08ah,09ch,097h,090h,0d1h,0f5h	; 25fb
; mensaje 31: Está sellado herméticamente con una sustancia serosa endurecida.
	defb 0bah,08ch,08bh,0eah,0dfh,08ch,09ah,093h,093h,09eh,09bh,090h,0dfh,097h,09ah,08dh	; 2604
	defb 092h,0e9h,08bh,096h,09ch,09eh,092h,09ah,091h,08bh,09ah,0dfh,09ch,090h,091h,0dfh	; 2614
	defb 08ah,091h,09eh,0dfh,08ch,08ah,08ch,08bh,09eh,091h,09ch,096h,09eh,0dfh,08ch,09ah	; 2624
	defb 08dh,090h,08ch,09eh,0dfh,09ah,091h,09bh,08ah,08dh,09ah,09ch,096h,09bh,09eh,0d1h	; 2634
	defb 0f5h	; 2644
; mensaje 32: Negro y sucio
	defb 0b1h,09ah,098h,08dh,090h,0dfh,086h,0dfh,08ch,08ah,09ch,096h,090h,0f5h	; 2645
; mensaje 33: Golpeas la pared con el mazo sin ningún efecto.
	defb 0b8h,090h,093h,08fh,09ah,09eh,08ch,0dfh,093h,09eh,0dfh,08fh,09eh,08dh,09ah,09bh	; 2653
	defb 0dfh,09ch,090h,091h,0dfh,09ah,093h,0dfh,092h,09eh,085h,090h,0dfh,08ch,096h,091h	; 2663
	defb 0dfh,091h,096h,091h,098h,0e6h,091h,0dfh,09ah,099h,09ah,09ch,08bh,090h,0d1h,0f5h	; 2673
; mensaje 34: De gran transparencia
	defb 0bbh,09ah,0dfh,098h,08dh,09eh,091h,0dfh,08bh,08dh,09eh,091h,08ch,08fh,09eh,08dh	; 2683
	defb 09ah,091h,09ch,096h,09eh,0f5h	; 2693
; mensaje 35: Antes tendrás que abrir el panal.
	defb 0beh,091h,08bh,09ah,08ch,0dfh,08bh,09ah,091h,09bh,08dh,0eah,08ch,0dfh,08eh,08ah	; 2699
	defb 09ah,0dfh,09eh,09dh,08dh,096h,08dh,0dfh,09ah,093h,0dfh,08fh,09eh,091h,09eh,093h	; 26a9
	defb 0d1h,0f5h	; 26b9
; mensaje 36: Es el árbol herido por el rayo, su tronco está chamuscado.
	defb 0bah,08ch,0dfh,09ah,093h,0dfh,0eah,08dh,09dh,090h,093h,0dfh,097h,09ah,08dh,096h	; 26bb
	defb 09bh,090h,0dfh,08fh,090h,08dh,0dfh,09ah,093h,0dfh,08dh,09eh,086h,090h,0d3h,0dfh	; 26cb
	defb 08ch,08ah,0dfh,08bh,08dh,090h,091h,09ch,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09ch	; 26db
	defb 097h,09eh,092h,08ah,08ch,09ch,09eh,09bh,090h,0d1h,0f5h	; 26eb
; mensaje 37: La droga te pone en trance.{12}{11}
	defb 0b3h,09eh,0dfh,09bh,08dh,090h,098h,09eh,0dfh,08bh,09ah,0dfh,08fh,090h,091h,09ah	; 26f6
	defb 0dfh,09ah,091h,0dfh,08bh,08dh,09eh,091h,09ch,09ah,0d1h,0f3h,0f4h,0f5h	; 2706
; mensaje 38: Usando el mazo y el escoplo arrancas un trozo de cristal.
	defb 0aah,08ch,09eh,091h,09bh,090h,0dfh,09ah,093h,0dfh,092h,09eh,085h,090h,0dfh,086h	; 2714
	defb 0dfh,09ah,093h,0dfh,09ah,08ch,09ch,090h,08fh,093h,090h,0dfh,09eh,08dh,08dh,09eh	; 2724
	defb 091h,09ch,09eh,08ch,0dfh,08ah,091h,0dfh,08bh,08dh,090h,085h,090h,0dfh,09bh,09ah	; 2734
	defb 0dfh,09ch,08dh,096h,08ch,08bh,09eh,093h,0d1h,0f5h	; 2744
; mensaje 39: Semiesférico y con cáscara
	defb 0ach,09ah,092h,096h,09ah,08ch,099h,0e9h,08dh,096h,09ch,090h,0dfh,086h,0dfh,09ch	; 274e
	defb 090h,091h,0dfh,09ch,0eah,08ch,09ch,09eh,08dh,09eh,0f5h	; 275e
; mensaje 40: Es una flexible rama de corteza muy olorosa
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,099h,093h,09ah,087h,096h,09dh,093h,09ah,0dfh	; 2769
	defb 08dh,09eh,092h,09eh,0dfh,09bh,09ah,0dfh,09ch,090h,08dh,08bh,09ah,085h,09eh,0dfh	; 2779
	defb 092h,08ah,086h,0dfh,090h,093h,090h,08dh,090h,08ch,09eh,0f5h	; 2789
; mensaje 41: Es capsular, en forma de vaina alargada y contiene gran cantidad de simientes muy olorosas empleadas para aromatizar
	defb 0bah,08ch,0dfh,09ch,09eh,08fh,08ch,08ah,093h,09eh,08dh,0d3h,0dfh,09ah,091h,0dfh	; 2795
	defb 099h,090h,08dh,092h,09eh,0dfh,09bh,09ah,0dfh,089h,09eh,096h,091h,09eh,0dfh,09eh	; 27a5
	defb 093h,09eh,08dh,098h,09eh,09bh,09eh,0dfh,086h,0dfh,09ch,090h,091h,08bh,096h,09ah	; 27b5
	defb 091h,09ah,0dfh,098h,08dh,09eh,091h,0dfh,09ch,09eh,091h,08bh,096h,09bh,09eh,09bh	; 27c5
	defb 0dfh,09bh,09ah,0dfh,08ch,096h,092h,096h,09ah,091h,08bh,09ah,08ch,0dfh,092h,08ah	; 27d5
	defb 086h,0dfh,090h,093h,090h,08dh,090h,08ch,09eh,08ch,0dfh,09ah,092h,08fh,093h,09ah	; 27e5
	defb 09eh,09bh,09eh,08ch,0dfh,08fh,09eh,08dh,09eh,0dfh,09eh,08dh,090h,092h,09eh,08bh	; 27f5
	defb 096h,085h,09eh,08dh,0f5h	; 2805
; mensaje 42: Pequeña y blanca
	defb 0afh,09ah,08eh,08ah,09ah,0e5h,09eh,0dfh,086h,0dfh,09dh,093h,09eh,091h,09ch,09eh	; 280a
	defb 0f5h	; 281a
; mensaje 43: Alucinógeno desecado del peyote
	defb 0beh,093h,08ah,09ch,096h,091h,0e7h,098h,09ah,091h,090h,0dfh,09bh,09ah,08ch,09ah	; 281b
	defb 09ch,09eh,09bh,090h,0dfh,09bh,09ah,093h,0dfh,08fh,09ah,086h,090h,08bh,09ah,0f5h	; 282b
; mensaje 44: Muy afilada en sus bordes para pelar y sangrar árboles
	defb 0b2h,08ah,086h,0dfh,09eh,099h,096h,093h,09eh,09bh,09eh,0dfh,09ah,091h,0dfh,08ch	; 283b
	defb 08ah,08ch,0dfh,09dh,090h,08dh,09bh,09ah,08ch,0dfh,08fh,09eh,08dh,09eh,0dfh,08fh	; 284b
	defb 09ah,093h,09eh,08dh,0dfh,086h,0dfh,08ch,09eh,091h,098h,08dh,09eh,08dh,0dfh,0eah	; 285b
	defb 08dh,09dh,090h,093h,09ah,08ch,0f5h	; 286b
; mensaje 45: De plata maciza incrustado con piedras preciosas. Debe valer una fortuna
	defb 0bbh,09ah,0dfh,08fh,093h,09eh,08bh,09eh,0dfh,092h,09eh,09ch,096h,085h,09eh,0dfh	; 2872
	defb 096h,091h,09ch,08dh,08ah,08ch,08bh,09eh,09bh,090h,0dfh,09ch,090h,091h,0dfh,08fh	; 2882
	defb 096h,09ah,09bh,08dh,09eh,08ch,0dfh,08fh,08dh,09ah,09ch,096h,090h,08ch,09eh,08ch	; 2892
	defb 0d1h,0dfh,0bbh,09ah,09dh,09ah,0dfh,089h,09eh,093h,09ah,08dh,0dfh,08ah,091h,09eh	; 28a2
	defb 0dfh,099h,090h,08dh,08bh,08ah,091h,09eh,0f5h	; 28b2
; mensaje 46: Tiene un mango de obsidiana y la punta de durísimo diamante. Muy usado por los Mayas para picar piedra en las minas
	defb 0abh,096h,09ah,091h,09ah,0dfh,08ah,091h,0dfh,092h,09eh,091h,098h,090h,0dfh,09bh	; 28bb
	defb 09ah,0dfh,090h,09dh,08ch,096h,09bh,096h,09eh,091h,09eh,0dfh,086h,0dfh,093h,09eh	; 28cb
	defb 0dfh,08fh,08ah,091h,08bh,09eh,0dfh,09bh,09ah,0dfh,09bh,08ah,08dh,0e8h,08ch,096h	; 28db
	defb 092h,090h,0dfh,09bh,096h,09eh,092h,09eh,091h,08bh,09ah,0d1h,0dfh,0b2h,08ah,086h	; 28eb
	defb 0dfh,08ah,08ch,09eh,09bh,090h,0dfh,08fh,090h,08dh,0dfh,093h,090h,08ch,0dfh,0b2h	; 28fb
	defb 09eh,086h,09eh,08ch,0dfh,08fh,09eh,08dh,09eh,0dfh,08fh,096h,09ch,09eh,08dh,0dfh	; 290b
	defb 08fh,096h,09ah,09bh,08dh,09eh,0dfh,09ah,091h,0dfh,093h,09eh,08ch,0dfh,092h,096h	; 291b
	defb 091h,09eh,08ch,0f5h	; 292b
; mensaje 47: Es un pesado mazo de obsidiana
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,08fh,09ah,08ch,09eh,09bh,090h,0dfh,092h,09eh,085h	; 292f
	defb 090h,0dfh,09bh,09ah,0dfh,090h,09dh,08ch,096h,09bh,096h,09eh,091h,09eh,0f5h	; 293f
; mensaje 48: Bella arma de la Orden del Aguila
	defb 0bdh,09ah,093h,093h,09eh,0dfh,09eh,08dh,092h,09eh,0dfh,09bh,09ah,0dfh,093h,09eh	; 294e
	defb 0dfh,0b0h,08dh,09bh,09ah,091h,0dfh,09bh,09ah,093h,0dfh,0beh,098h,08ah,096h,093h	; 295e
	defb 09eh,0f5h	; 296e
; mensaje 49: Alargada y flexible
	defb 0beh,093h,09eh,08dh,098h,09eh,09bh,09eh,0dfh,086h,0dfh,099h,093h,09ah,087h,096h	; 2970
	defb 09dh,093h,09ah,0f5h	; 2980
; mensaje 50: Seca y bien curada
	defb 0ach,09ah,09ch,09eh,0dfh,086h,0dfh,09dh,096h,09ah,091h,0dfh,09ch,08ah,08dh,09eh	; 2984
	defb 09bh,09eh,0f5h	; 2994
; mensaje 51: Magnífico puro
	defb 0b2h,09eh,098h,091h,0e8h,099h,096h,09ch,090h,0dfh,08fh,08ah,08dh,090h,0f5h	; 2997
; mensaje 52: Del Fuego Eterno
	defb 0bbh,09ah,093h,0dfh,0b9h,08ah,09ah,098h,090h,0dfh,0bah,08bh,09ah,08dh,091h,090h	; 29a6
	defb 0f5h	; 29b6
; mensaje 53: Marrón y de fuerte olor
	defb 0b2h,09eh,08dh,08dh,0e7h,091h,0dfh,086h,0dfh,09bh,09ah,0dfh,099h,08ah,09ah,08dh	; 29b7
	defb 08bh,09ah,0dfh,090h,093h,090h,08dh,0f5h	; 29c7
; mensaje 54: De vivos colores tropicales
	defb 0bbh,09ah,0dfh,089h,096h,089h,090h,08ch,0dfh,09ch,090h,093h,090h,08dh,09ah,08ch	; 29cf
	defb 0dfh,08bh,08dh,090h,08fh,096h,09ch,09eh,093h,09ah,08ch,0f5h	; 29df
; mensaje 55: De duro pedernal
	defb 0bbh,09ah,0dfh,09bh,08ah,08dh,090h,0dfh,08fh,09ah,09bh,09ah,08dh,091h,09eh,093h	; 29eb
	defb 0f5h	; 29fb
; mensaje 56: De gran calidad e impregnada de una sustancia oleosa
	defb 0bbh,09ah,0dfh,098h,08dh,09eh,091h,0dfh,09ch,09eh,093h,096h,09bh,09eh,09bh,0dfh	; 29fc
	defb 09ah,0dfh,096h,092h,08fh,08dh,09ah,098h,091h,09eh,09bh,09eh,0dfh,09bh,09ah,0dfh	; 2a0c
	defb 08ah,091h,09eh,0dfh,08ch,08ah,08ch,08bh,09eh,091h,09ch,096h,09eh,0dfh,090h,093h	; 2a1c
	defb 09ah,090h,08ch,09eh,0f5h	; 2a2c
; mensaje 57: Artesanía en oro representando al disco solar
	defb 0beh,08dh,08bh,09ah,08ch,09eh,091h,0e8h,09eh,0dfh,09ah,091h,0dfh,090h,08dh,090h	; 2a31
	defb 0dfh,08dh,09ah,08fh,08dh,09ah,08ch,09ah,091h,08bh,09eh,091h,09bh,090h,0dfh,09eh	; 2a41
	defb 093h,0dfh,09bh,096h,08ch,09ch,090h,0dfh,08ch,090h,093h,09eh,08dh,0f5h	; 2a51
; mensaje 58: Grande, pero está muy deteriorada
	defb 0b8h,08dh,09eh,091h,09bh,09ah,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,09ah,08ch,08bh	; 2a5f
	defb 0eah,0dfh,092h,08ah,086h,0dfh,09bh,09ah,08bh,09ah,08dh,096h,090h,08dh,09eh,09bh	; 2a6f
	defb 09eh,0f5h	; 2a7f
; mensaje 59: De jade y con dos cabezas
	defb 0bbh,09ah,0dfh,095h,09eh,09bh,09ah,0dfh,086h,0dfh,09ch,090h,091h,0dfh,09bh,090h	; 2a81
	defb 08ch,0dfh,09ch,09eh,09dh,09ah,085h,09eh,08ch,0f5h	; 2a91
; mensaje 60: Como todas las mazorcas
	defb 0bch,090h,092h,090h,0dfh,08bh,090h,09bh,09eh,08ch,0dfh,093h,09eh,08ch,0dfh,092h	; 2a9b
	defb 09eh,085h,090h,08dh,09ch,09eh,08ch,0f5h	; 2aab
; mensaje 61: De capas de caucho
	defb 0bbh,09ah,0dfh,09ch,09eh,08fh,09eh,08ch,0dfh,09bh,09ah,0dfh,09ch,09eh,08ah,09ch	; 2ab3
	defb 097h,090h,0f5h	; 2ac3
; mensaje 62: Enorme y de alabastro
	defb 0bah,091h,090h,08dh,092h,09ah,0dfh,086h,0dfh,09bh,09ah,0dfh,09eh,093h,09eh,09dh	; 2ac6
	defb 09eh,08ch,08bh,08dh,090h,0f5h	; 2ad6
; mensaje 63: Es mucílago espeso
	defb 0bah,08ch,0dfh,092h,08ah,09ch,0e8h,093h,09eh,098h,090h,0dfh,09ah,08ch,08fh,09ah	; 2adc
	defb 08ch,090h,0f5h	; 2aec
; mensaje 64: Pura y cristalina
	defb 0afh,08ah,08dh,09eh,0dfh,086h,0dfh,09ch,08dh,096h,08ch,08bh,09eh,093h,096h,091h	; 2aef
	defb 09eh,0f5h	; 2aff
; mensaje 65: Turbia, aceitosa y de un asqueroso color
	defb 0abh,08ah,08dh,09dh,096h,09eh,0d3h,0dfh,09eh,09ch,09ah,096h,08bh,090h,08ch,09eh	; 2b01
	defb 0dfh,086h,0dfh,09bh,09ah,0dfh,08ah,091h,0dfh,09eh,08ch,08eh,08ah,09ah,08dh,090h	; 2b11
	defb 08ch,090h,0dfh,09ch,090h,093h,090h,08dh,0f5h	; 2b21
; mensaje 66: Dulce y ambarina
	defb 0bbh,08ah,093h,09ch,09ah,0dfh,086h,0dfh,09eh,092h,09dh,09eh,08dh,096h,091h,09eh	; 2b2a
	defb 0f5h	; 2b3a
; mensaje 67: Es miel diluida en agua para facilitar su acción fermentadora
	defb 0bah,08ch,0dfh,092h,096h,09ah,093h,0dfh,09bh,096h,093h,08ah,096h,09bh,09eh,0dfh	; 2b3b
	defb 09ah,091h,0dfh,09eh,098h,08ah,09eh,0dfh,08fh,09eh,08dh,09eh,0dfh,099h,09eh,09ch	; 2b4b
	defb 096h,093h,096h,08bh,09eh,08dh,0dfh,08ch,08ah,0dfh,09eh,09ch,09ch,096h,0e7h,091h	; 2b5b
	defb 0dfh,099h,09ah,08dh,092h,09ah,091h,08bh,09eh,09bh,090h,08dh,09eh,0f5h	; 2b6b
; mensaje 68: Bebida nacional a base de cacao
	defb 0bdh,09ah,09dh,096h,09bh,09eh,0dfh,091h,09eh,09ch,096h,090h,091h,09eh,093h,0dfh	; 2b79
	defb 09eh,0dfh,09dh,09eh,08ch,09ah,0dfh,09bh,09ah,0dfh,09ch,09eh,09ch,09eh,090h,0f5h	; 2b89
; mensaje 69: De fuerte olor, aspecto vidrioso y color amarillento
	defb 0bbh,09ah,0dfh,099h,08ah,09ah,08dh,08bh,09ah,0dfh,090h,093h,090h,08dh,0d3h,0dfh	; 2b99
	defb 09eh,08ch,08fh,09ah,09ch,08bh,090h,0dfh,089h,096h,09bh,08dh,096h,090h,08ch,090h	; 2ba9
	defb 0dfh,086h,0dfh,09ch,090h,093h,090h,08dh,0dfh,09eh,092h,09eh,08dh,096h,093h,093h	; 2bb9
	defb 09ah,091h,08bh,090h,0f5h	; 2bc9
; mensaje 70: Es látex, secreción lechosa
	defb 0bah,08ch,0dfh,093h,0eah,08bh,09ah,087h,0d3h,0dfh,08ch,09ah,09ch,08dh,09ah,09ch	; 2bce
	defb 096h,0e7h,091h,0dfh,093h,09ah,09ch,097h,090h,08ch,09eh,0f5h	; 2bde
; mensaje 71: Líquido fermentado muy alcohólico
	defb 0b3h,0e8h,08eh,08ah,096h,09bh,090h,0dfh,099h,09ah,08dh,092h,09ah,091h,08bh,09eh	; 2bea
	defb 09bh,090h,0dfh,092h,08ah,086h,0dfh,09eh,093h,09ch,090h,097h,0e7h,093h,096h,09ch	; 2bfa
	defb 090h,0f5h	; 2c0a
; mensaje 72: Inútil sustancia viscosa
	defb 0b6h,091h,0e6h,08bh,096h,093h,0dfh,08ch,08ah,08ch,08bh,09eh,091h,09ch,096h,09eh	; 2c0c
	defb 0dfh,089h,096h,08ch,09ch,090h,08ch,09eh,0f5h	; 2c1c
; mensaje 73: Bebida de maíz fermentado, de fuerte olor alcohólico
	defb 0bdh,09ah,09dh,096h,09bh,09eh,0dfh,09bh,09ah,0dfh,092h,09eh,0e8h,085h,0dfh,099h	; 2c25
	defb 09ah,08dh,092h,09ah,091h,08bh,09eh,09bh,090h,0d3h,0dfh,09bh,09ah,0dfh,099h,08ah	; 2c35
	defb 09ah,08dh,08bh,09ah,0dfh,090h,093h,090h,08dh,0dfh,09eh,093h,09ch,090h,097h,0e7h	; 2c45
	defb 093h,096h,09ch,090h,0f5h	; 2c55
; mensaje 74: Arbol de alto tronco delgado y amplias ramas cargadas de enormes vainas.
	defb 0beh,08dh,09dh,090h,093h,0dfh,09bh,09ah,0dfh,09eh,093h,08bh,090h,0dfh,08bh,08dh	; 2c5a
	defb 090h,091h,09ch,090h,0dfh,09bh,09ah,093h,098h,09eh,09bh,090h,0dfh,086h,0dfh,09eh	; 2c6a
	defb 092h,08fh,093h,096h,09eh,08ch,0dfh,08dh,09eh,092h,09eh,08ch,0dfh,09ch,09eh,08dh	; 2c7a
	defb 098h,09eh,09bh,09eh,08ch,0dfh,09bh,09ah,0dfh,09ah,091h,090h,08dh,092h,09ah,08ch	; 2c8a
	defb 0dfh,089h,09eh,096h,091h,09eh,08ch,0d1h,0f5h	; 2c9a
; mensaje 75: Arbol americano cargado de frutos.
	defb 0beh,08dh,09dh,090h,093h,0dfh,09eh,092h,09ah,08dh,096h,09ch,09eh,091h,090h,0dfh	; 2ca3
	defb 09ch,09eh,08dh,098h,09eh,09bh,090h,0dfh,09bh,09ah,0dfh,099h,08dh,08ah,08bh,090h	; 2cb3
	defb 08ch,0d1h,0f5h	; 2cc3
; mensaje 76: Es un arbusto pequeño con ramas recubiertas por una fuerte corteza.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,09eh,08dh,09dh,08ah,08ch,08bh,090h,0dfh,08fh,09ah	; 2cc6
	defb 08eh,08ah,09ah,0e5h,090h,0dfh,09ch,090h,091h,0dfh,08dh,09eh,092h,09eh,08ch,0dfh	; 2cd6
	defb 08dh,09ah,09ch,08ah,09dh,096h,09ah,08dh,08bh,09eh,08ch,0dfh,08fh,090h,08dh,0dfh	; 2ce6
	defb 08ah,091h,09eh,0dfh,099h,08ah,09ah,08dh,08bh,09ah,0dfh,09ch,090h,08dh,08bh,09ah	; 2cf6
	defb 085h,09eh,0d1h,0f5h	; 2d06
; mensaje 77: Es una planta orquidácea de grandes flores y fruto en forma de vaina.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,08fh,093h,09eh,091h,08bh,09eh,0dfh,090h,08dh	; 2d0a
	defb 08eh,08ah,096h,09bh,0eah,09ch,09ah,09eh,0dfh,09bh,09ah,0dfh,098h,08dh,09eh,091h	; 2d1a
	defb 09bh,09ah,08ch,0dfh,099h,093h,090h,08dh,09ah,08ch,0dfh,086h,0dfh,099h,08dh,08ah	; 2d2a
	defb 08bh,090h,0dfh,09ah,091h,0dfh,099h,090h,08dh,092h,09eh,0dfh,09bh,09ah,0dfh,089h	; 2d3a
	defb 09eh,096h,091h,09eh,0d1h,0f5h	; 2d4a
; mensaje 78: De grandes hojas.
	defb 0bbh,09ah,0dfh,098h,08dh,09eh,091h,09bh,09ah,08ch,0dfh,097h,090h,095h,09eh,08ch	; 2d50
	defb 0d1h,0f5h	; 2d60
; mensaje 79: Planta de tallo sin ramas, largas y puntiagudas hojas y con espigas o mazorcas envueltas en una vaina foliáceas.
	defb 0afh,093h,09eh,091h,08bh,09eh,0dfh,09bh,09ah,0dfh,08bh,09eh,093h,093h,090h,0dfh	; 2d62
	defb 08ch,096h,091h,0dfh,08dh,09eh,092h,09eh,08ch,0d3h,0dfh,093h,09eh,08dh,098h,09eh	; 2d72
	defb 08ch,0dfh,086h,0dfh,08fh,08ah,091h,08bh,096h,09eh,098h,08ah,09bh,09eh,08ch,0dfh	; 2d82
	defb 097h,090h,095h,09eh,08ch,0dfh,086h,0dfh,09ch,090h,091h,0dfh,09ah,08ch,08fh,096h	; 2d92
	defb 098h,09eh,08ch,0dfh,090h,0dfh,092h,09eh,085h,090h,08dh,09ch,09eh,08ch,0dfh,09ah	; 2da2
	defb 091h,089h,08ah,09ah,093h,08bh,09eh,08ch,0dfh,09ah,091h,0dfh,08ah,091h,09eh,0dfh	; 2db2
	defb 089h,09eh,096h,091h,09eh,0dfh,099h,090h,093h,096h,0eah,09ch,09ah,09eh,08ch,0d1h	; 2dc2
	defb 0f5h	; 2dd2
; mensaje 80: Son cactus enanos de peyotl, sin espinas y con una flor.
	defb 0ach,090h,091h,0dfh,09ch,09eh,09ch,08bh,08ah,08ch,0dfh,09ah,091h,09eh,091h,090h	; 2dd3
	defb 08ch,0dfh,09bh,09ah,0dfh,08fh,09ah,086h,090h,08bh,093h,0d3h,0dfh,08ch,096h,091h	; 2de3
	defb 0dfh,09ah,08ch,08fh,096h,091h,09eh,08ch,0dfh,086h,0dfh,09ch,090h,091h,0dfh,08ah	; 2df3
	defb 091h,09eh,0dfh,099h,093h,090h,08dh,0d1h,0f5h	; 2e03
; mensaje 81: Réplica en piedra del disco solar.
	defb 0adh,0e9h,08fh,093h,096h,09ch,09eh,0dfh,09ah,091h,0dfh,08fh,096h,09ah,09bh,08dh	; 2e0c
	defb 09eh,0dfh,09bh,09ah,093h,0dfh,09bh,096h,08ch,09ch,090h,0dfh,08ch,090h,093h,09eh	; 2e1c
	defb 08dh,0d1h,0f5h	; 2e2c
; mensaje 82: El disco está tapado con la manta
	defb 0bah,093h,0dfh,09bh,096h,08ch,09ch,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,08bh,09eh	; 2e2f
	defb 08fh,09eh,09bh,090h,0dfh,09ch,090h,091h,0dfh,093h,09eh,0dfh,092h,09eh,091h,08bh	; 2e3f
	defb 09eh,0f5h	; 2e4f
; mensaje 83: De tamaño natural. Está recostado y con un cuenco en su regazo. 
	defb 0bbh,09ah,0dfh,08bh,09eh,092h,09eh,0e5h,090h,0dfh,091h,09eh,08bh,08ah,08dh,09eh	; 2e51
	defb 093h,0d1h,0dfh,0bah,08ch,08bh,0eah,0dfh,08dh,09ah,09ch,090h,08ch,08bh,09eh,09bh	; 2e61
	defb 090h,0dfh,086h,0dfh,09ch,090h,091h,0dfh,08ah,091h,0dfh,09ch,08ah,09ah,091h,09ch	; 2e71
	defb 090h,0dfh,09ah,091h,0dfh,08ch,08ah,0dfh,08dh,09ah,098h,09eh,085h,090h,0d1h,0dfh	; 2e81
	defb 0f5h	; 2e91
; mensaje 84: De grueso tronco recubierto de corteza
	defb 0bbh,09ah,0dfh,098h,08dh,08ah,09ah,08ch,090h,0dfh,08bh,08dh,090h,091h,09ch,090h	; 2e92
	defb 0dfh,08dh,09ah,09ch,08ah,09dh,096h,09ah,08dh,08bh,090h,0dfh,09bh,09ah,0dfh,09ch	; 2ea2
	defb 090h,08dh,08bh,09ah,085h,09eh,0f5h	; 2eb2
; mensaje 85: Las gradas están compuestas de varias bancadas de piedra utilizadas como sillas por los expectadores.
	defb 0b3h,09eh,08ch,0dfh,098h,08dh,09eh,09bh,09eh,08ch,0dfh,09ah,08ch,08bh,0eah,091h	; 2eb9
	defb 0dfh,09ch,090h,092h,08fh,08ah,09ah,08ch,08bh,09eh,08ch,0dfh,09bh,09ah,0dfh,089h	; 2ec9
	defb 09eh,08dh,096h,09eh,08ch,0dfh,09dh,09eh,091h,09ch,09eh,09bh,09eh,08ch,0dfh,09bh	; 2ed9
	defb 09ah,0dfh,08fh,096h,09ah,09bh,08dh,09eh,0dfh,08ah,08bh,096h,093h,096h,085h,09eh	; 2ee9
	defb 09bh,09eh,08ch,0dfh,09ch,090h,092h,090h,0dfh,08ch,096h,093h,093h,09eh,08ch,0dfh	; 2ef9
	defb 08fh,090h,08dh,0dfh,093h,090h,08ch,0dfh,09ah,087h,08fh,09ah,09ch,08bh,09eh,09bh	; 2f09
	defb 090h,08dh,09ah,08ch,0d1h,0f5h	; 2f19
; mensaje 86: De piedra. La flor grabada es un simbolismo femenino ligado a la fertilidad.
	defb 0bbh,09ah,0dfh,08fh,096h,09ah,09bh,08dh,09eh,0d1h,0dfh,0b3h,09eh,0dfh,099h,093h	; 2f1f
	defb 090h,08dh,0dfh,098h,08dh,09eh,09dh,09eh,09bh,09eh,0dfh,09ah,08ch,0dfh,08ah,091h	; 2f2f
	defb 0dfh,08ch,096h,092h,09dh,090h,093h,096h,08ch,092h,090h,0dfh,099h,09ah,092h,09ah	; 2f3f
	defb 091h,096h,091h,090h,0dfh,093h,096h,098h,09eh,09bh,090h,0dfh,09eh,0dfh,093h,09eh	; 2f4f
	defb 0dfh,099h,09ah,08dh,08bh,096h,093h,096h,09bh,09eh,09bh,0d1h,0f5h	; 2f5f
; mensaje 87: Muestran actos quirúrgicos.
	defb 0b2h,08ah,09ah,08ch,08bh,08dh,09eh,091h,0dfh,09eh,09ch,08bh,090h,08ch,0dfh,08eh	; 2f6c
	defb 08ah,096h,08dh,0e6h,08dh,098h,096h,09ch,090h,08ch,0d1h,0f5h	; 2f7c
; mensaje 88: del cual brota una resina
	defb 0dfh,09bh,09ah,093h,0dfh,09ch,08ah,09eh,093h,0dfh,09dh,08dh,090h,08bh,09eh,0dfh	; 2f88
	defb 08ah,091h,09eh,0dfh,08dh,09ah,08ch,096h,091h,09eh,0f5h	; 2f98
; mensaje 89: Cierra el juego por el Norte y tiene grabados de animales.
	defb 0bch,096h,09ah,08dh,08dh,09eh,0dfh,09ah,093h,0dfh,095h,08ah,09ah,098h,090h,0dfh	; 2fa3
	defb 08fh,090h,08dh,0dfh,09ah,093h,0dfh,0b1h,090h,08dh,08bh,09ah,0dfh,086h,0dfh,08bh	; 2fb3
	defb 096h,09ah,091h,09ah,0dfh,098h,08dh,09eh,09dh,09eh,09bh,090h,08ch,0dfh,09bh,09ah	; 2fc3
	defb 0dfh,09eh,091h,096h,092h,09eh,093h,09ah,08ch,0d1h,0f5h	; 2fd3
; mensaje 90: En una grieta hay un panal del que entran y salen multitud de atareadas abejas. Por un momento consideras la posibilidad que abandonar la
; arquelología y dedicarte a la apicultura, pero consigues sobreponerte y continuar con la aventura.
	defb 0dfh,0bah,091h,0dfh,08ah,091h,09eh,0dfh,098h,08dh,096h,09ah,08bh,09eh,0dfh,097h	; 2fde
	defb 09eh,086h,0dfh,08ah,091h,0dfh,08fh,09eh,091h,09eh,093h,0dfh,09bh,09ah,093h,0dfh	; 2fee
	defb 08eh,08ah,09ah,0dfh,09ah,091h,08bh,08dh,09eh,091h,0dfh,086h,0dfh,08ch,09eh,093h	; 2ffe
	defb 09ah,091h,0dfh,092h,08ah,093h,08bh,096h,08bh,08ah,09bh,0dfh,09bh,09ah,0dfh,09eh	; 300e
	defb 08bh,09eh,08dh,09ah,09eh,09bh,09eh,08ch,0dfh,09eh,09dh,09ah,095h,09eh,08ch,0d1h	; 301e
	defb 0dfh,0afh,090h,08dh,0dfh,08ah,091h,0dfh,092h,090h,092h,09ah,091h,08bh,090h,0dfh	; 302e
	defb 09ch,090h,091h,08ch,096h,09bh,09ah,08dh,09eh,08ch,0dfh,093h,09eh,0dfh,08fh,090h	; 303e
	defb 08ch,096h,09dh,096h,093h,096h,09bh,09eh,09bh,0dfh,08eh,08ah,09ah,0dfh,09eh,09dh	; 304e
	defb 09eh,091h,09bh,090h,091h,09eh,08dh,0dfh,093h,09eh,0dfh,09eh,08dh,08eh,08ah,09ah	; 305e
	defb 093h,090h,093h,090h,098h,0e8h,09eh,0dfh,086h,0dfh,09bh,09ah,09bh,096h,09ch,09eh	; 306e
	defb 08dh,08bh,09ah,0dfh,09eh,0dfh,093h,09eh,0dfh,09eh,08fh,096h,09ch,08ah,093h,08bh	; 307e
	defb 08ah,08dh,09eh,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,09ch,090h,091h,08ch,096h,098h	; 308e
	defb 08ah,09ah,08ch,0dfh,08ch,090h,09dh,08dh,09ah,08fh,090h,091h,09ah,08dh,08bh,09ah	; 309e
	defb 0dfh,086h,0dfh,09ch,090h,091h,08bh,096h,091h,08ah,09eh,08dh,0dfh,09ch,090h,091h	; 30ae
	defb 0dfh,093h,09eh,0dfh,09eh,089h,09ah,091h,08bh,08ah,08dh,09eh,0d1h,0f5h	; 30be
; mensaje 91: El marco está muy deteriorado. Las figuras de arácnidos que lo decoraban están muy estropeadas.
	defb 0bah,093h,0dfh,092h,09eh,08dh,09ch,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,092h,08ah	; 30cc
	defb 086h,0dfh,09bh,09ah,08bh,09ah,08dh,096h,090h,08dh,09eh,09bh,090h,0d1h,0dfh,0b3h	; 30dc
	defb 09eh,08ch,0dfh,099h,096h,098h,08ah,08dh,09eh,08ch,0dfh,09bh,09ah,0dfh,09eh,08dh	; 30ec
	defb 0eah,09ch,091h,096h,09bh,090h,08ch,0dfh,08eh,08ah,09ah,0dfh,093h,090h,0dfh,09bh	; 30fc
	defb 09ah,09ch,090h,08dh,09eh,09dh,09eh,091h,0dfh,09ah,08ch,08bh,0eah,091h,0dfh,092h	; 310c
	defb 08ah,086h,0dfh,09ah,08ch,08bh,08dh,090h,08fh,09ah,09eh,09bh,09eh,08ch,0d1h,0f5h	; 311c
; mensaje 92: Hay una bien conservada que está casi suelta. 
	defb 0dfh,0b7h,09eh,086h,0dfh,08ah,091h,09eh,0dfh,09dh,096h,09ah,091h,0dfh,09ch,090h	; 312c
	defb 091h,08ch,09ah,08dh,089h,09eh,09bh,09eh,0dfh,08eh,08ah,09ah,0dfh,09ah,08ch,08bh	; 313c
	defb 0eah,0dfh,09ch,09eh,08ch,096h,0dfh,08ch,08ah,09ah,093h,08bh,09eh,0d1h,0dfh,0f5h	; 314c
; mensaje 93: Hoy sólo quedan los muros del marco llenos de telarañas.
	defb 0b7h,090h,086h,0dfh,08ch,0e7h,093h,090h,0dfh,08eh,08ah,09ah,09bh,09eh,091h,0dfh	; 315c
	defb 093h,090h,08ch,0dfh,092h,08ah,08dh,090h,08ch,0dfh,09bh,09ah,093h,0dfh,092h,09eh	; 316c
	defb 08dh,09ch,090h,0dfh,093h,093h,09ah,091h,090h,08ch,0dfh,09bh,09ah,0dfh,08bh,09ah	; 317c
	defb 093h,09eh,08dh,09eh,0e5h,09eh,08ch,0d1h,0f5h	; 318c
; mensaje 94: Espeluznante y oscuro pozo lleno de serpientes.
	defb 0bah,08ch,08fh,09ah,093h,08ah,085h,091h,09eh,091h,08bh,09ah,0dfh,086h,0dfh,090h	; 3195
	defb 08ch,09ch,08ah,08dh,090h,0dfh,08fh,090h,085h,090h,0dfh,093h,093h,09ah,091h,090h	; 31a5
	defb 0dfh,09bh,09ah,0dfh,08ch,09ah,08dh,08fh,096h,09ah,091h,08bh,09ah,08ch,0d1h,0f5h	; 31b5
; mensaje 95: Con alargadas ventanas.
	defb 0bch,090h,091h,0dfh,09eh,093h,09eh,08dh,098h,09eh,09bh,09eh,08ch,0dfh,089h,09ah	; 31c5
	defb 091h,08bh,09eh,091h,09eh,08ch,0d1h,0f5h	; 31d5
; mensaje 96: En vez de ventana hay una imagen de Kukulkan.
	defb 0bah,091h,0dfh,089h,09ah,085h,0dfh,09bh,09ah,0dfh,089h,09ah,091h,08bh,09eh,091h	; 31dd
	defb 09eh,0dfh,097h,09eh,086h,0dfh,08ah,091h,09eh,0dfh,096h,092h,09eh,098h,09ah,091h	; 31ed
	defb 0dfh,09bh,09ah,0dfh,0b4h,08ah,094h,08ah,093h,094h,09eh,091h,0d1h,0f5h	; 31fd
; mensaje 97: Lineas y tramas se entremezclan en una confusa amalgama.
	defb 0b3h,096h,091h,09ah,09eh,08ch,0dfh,086h,0dfh,08bh,08dh,09eh,092h,09eh,08ch,0dfh	; 320b
	defb 08ch,09ah,0dfh,09ah,091h,08bh,08dh,09ah,092h,09ah,085h,09ch,093h,09eh,091h,0dfh	; 321b
	defb 09ah,091h,0dfh,08ah,091h,09eh,0dfh,09ch,090h,091h,099h,08ah,08ch,09eh,0dfh,09eh	; 322b
	defb 092h,09eh,093h,098h,09eh,092h,09eh,0d1h,0f5h	; 323b
; mensaje 98: La luz de la borla resalta unos símbolos, pero estás muy cerca.
	defb 0b3h,09eh,0dfh,093h,08ah,085h,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,09dh,090h,08dh	; 3244
	defb 093h,09eh,0dfh,08dh,09ah,08ch,09eh,093h,08bh,09eh,0dfh,08ah,091h,090h,08ch,0dfh	; 3254
	defb 08ch,0e8h,092h,09dh,090h,093h,090h,08ch,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,09ah	; 3264
	defb 08ch,08bh,0eah,08ch,0dfh,092h,08ah,086h,0dfh,09ch,09ah,08dh,09ch,09eh,0d1h,0f5h	; 3274
; mensaje 99: Las losas forman un tablero.
	defb 0b3h,09eh,08ch,0dfh,093h,090h,08ch,09eh,08ch,0dfh,099h,090h,08dh,092h,09eh,091h	; 3284
	defb 0dfh,08ah,091h,0dfh,08bh,09eh,09dh,093h,09ah,08dh,090h,0d1h,0f5h	; 3294
; mensaje 100: Grande y oxidada.
	defb 0b8h,08dh,09eh,091h,09bh,09ah,0dfh,086h,0dfh,090h,087h,096h,09bh,09eh,09bh,09eh	; 32a1
	defb 0d1h,0f5h	; 32b1
; mensaje 101: Decoradas con bajorrelieves de las órdenes del águila.
	defb 0bbh,09ah,09ch,090h,08dh,09eh,09bh,09eh,08ch,0dfh,09ch,090h,091h,0dfh,09dh,09eh	; 32b3
	defb 095h,090h,08dh,08dh,09ah,093h,096h,09ah,089h,09ah,08ch,0dfh,09bh,09ah,0dfh,093h	; 32c3
	defb 09eh,08ch,0dfh,0e7h,08dh,09bh,09ah,091h,09ah,08ch,0dfh,09bh,09ah,093h,0dfh,0eah	; 32d3
	defb 098h,08ah,096h,093h,09eh,0d1h,0f5h	; 32e3
; mensaje 102: Son serpientes emplumadas apoyadas en las cabezas.
	defb 0ach,090h,091h,0dfh,08ch,09ah,08dh,08fh,096h,09ah,091h,08bh,09ah,08ch,0dfh,09ah	; 32ea
	defb 092h,08fh,093h,08ah,092h,09eh,09bh,09eh,08ch,0dfh,09eh,08fh,090h,086h,09eh,09bh	; 32fa
	defb 09eh,08ch,0dfh,09ah,091h,0dfh,093h,09eh,08ch,0dfh,09ch,09eh,09dh,09ah,085h,09eh	; 330a
	defb 08ch,0d1h,0f5h	; 331a
; mensaje 103: Flanqueado por dos grandes columnas.
	defb 0b9h,093h,09eh,091h,08eh,08ah,09ah,09eh,09bh,090h,0dfh,08fh,090h,08dh,0dfh,09bh	; 331d
	defb 090h,08ch,0dfh,098h,08dh,09eh,091h,09bh,09ah,08ch,0dfh,09ch,090h,093h,08ah,092h	; 332d
	defb 091h,09eh,08ch,0d1h,0f5h	; 333d
; mensaje 104: Es una estatua yacente del Chac-Mool.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,09ah,08ch,08bh,09eh,08bh,08ah,09eh,0dfh,086h	; 3342
	defb 09eh,09ch,09ah,091h,08bh,09ah,0dfh,09bh,09ah,093h,0dfh,0bch,097h,09eh,09ch,0d2h	; 3352
	defb 0b2h,090h,090h,093h,0d1h,0f5h	; 3362
; mensaje 105: 
	defb 0f5h	; 3368
; mensaje 106: 
	defb 0f5h	; 3369
; mensaje 107: Adornadas por vetas.
	defb 0beh,09bh,090h,08dh,091h,09eh,09bh,09eh,08ch,0dfh,08fh,090h,08dh,0dfh,089h,09ah	; 336a
	defb 08bh,09eh,08ch,0d1h,0f5h	; 337a
; mensaje 108: De cristal.
	defb 0bbh,09ah,0dfh,09ch,08dh,096h,08ch,08bh,09eh,093h,0d1h,0f5h	; 337f
; mensaje 109: 
	defb 0f5h	; 338b
; mensaje 110: 
	defb 0f5h	; 338c
; mensaje 111: Con una interesante vista hacia varios edificios.
	defb 0bch,090h,091h,0dfh,08ah,091h,09eh,0dfh,096h,091h,08bh,09ah,08dh,09ah,08ch,09eh	; 338d
	defb 091h,08bh,09ah,0dfh,089h,096h,08ch,08bh,09eh,0dfh,097h,09eh,09ch,096h,09eh,0dfh	; 339d
	defb 089h,09eh,08dh,096h,090h,08ch,0dfh,09ah,09bh,096h,099h,096h,09ch,096h,090h,08ch	; 33ad
	defb 0d1h,0f5h	; 33bd
; mensaje 112: Forman dos hileras adyacentes de 10 columnas marcadas del cero al nueve en maya.
	defb 0b9h,090h,08dh,092h,09eh,091h,0dfh,09bh,090h,08ch,0dfh,097h,096h,093h,09ah,08dh	; 33bf
	defb 09eh,08ch,0dfh,09eh,09bh,086h,09eh,09ch,09ah,091h,08bh,09ah,08ch,0dfh,09bh,09ah	; 33cf
	defb 0dfh,0ceh,0cfh,0dfh,09ch,090h,093h,08ah,092h,091h,09eh,08ch,0dfh,092h,09eh,08dh	; 33df
	defb 09ch,09eh,09bh,09eh,08ch,0dfh,09bh,09ah,093h,0dfh,09ch,09ah,08dh,090h,0dfh,09eh	; 33ef
	defb 093h,0dfh,091h,08ah,09ah,089h,09ah,0dfh,09ah,091h,0dfh,092h,09eh,086h,09eh,0d1h	; 33ff
	defb 0f5h	; 340f
; mensaje 113: Una tiene una chapa con una ranura.
	defb 0aah,091h,09eh,0dfh,08bh,096h,09ah,091h,09ah,0dfh,08ah,091h,09eh,0dfh,09ch,097h	; 3410
	defb 09eh,08fh,09eh,0dfh,09ch,090h,091h,0dfh,08ah,091h,09eh,0dfh,08dh,09eh,091h,08ah	; 3420
	defb 08dh,09eh,0d1h,0f5h	; 3430
; mensaje 114: Destruidas y vacías.
	defb 0bbh,09ah,08ch,08bh,08dh,08ah,096h,09bh,09eh,08ch,0dfh,086h,0dfh,089h,09eh,09ch	; 3434
	defb 0e8h,09eh,08ch,0d1h,0f5h	; 3444
; mensaje 115: El color del cristal destaca una escena en la que se ve:
	defb 0bah,093h,0dfh,09ch,090h,093h,090h,08dh,0dfh,09bh,09ah,093h,0dfh,09ch,08dh,096h	; 3449
	defb 08ch,08bh,09eh,093h,0dfh,09bh,09ah,08ch,08bh,09eh,09ch,09eh,0dfh,08ah,091h,09eh	; 3459
	defb 0dfh,09ah,08ch,09ch,09ah,091h,09eh,0dfh,09ah,091h,0dfh,093h,09eh,0dfh,08eh,08ah	; 3469
	defb 09ah,0dfh,08ch,09ah,0dfh,089h,09ah,0c5h,0f5h	; 3479
; mensaje 116: A un personaje 
	defb 0beh,0dfh,08ah,091h,0dfh,08fh,09ah,08dh,08ch,090h,091h,09eh,095h,09ah,0dfh,0f5h	; 3482
; mensaje 117: A Chac Mool recostado irradiando energía.
	defb 0beh,0dfh,0bch,097h,09eh,09ch,0dfh,0b2h,090h,090h,093h,0dfh,08dh,09ah,09ch,090h	; 3492
	defb 08ch,08bh,09eh,09bh,090h,0dfh,096h,08dh,08dh,09eh,09bh,096h,09eh,091h,09bh,090h	; 34a2
	defb 0dfh,09ah,091h,09ah,08dh,098h,0e8h,09eh,0d1h,0f5h	; 34b2
; mensaje 118: cogiendo 
	defb 09ch,090h,098h,096h,09ah,091h,09bh,090h,0dfh,0f5h	; 34bc
; mensaje 119: sangrando 
	defb 08ch,09eh,091h,098h,08dh,09eh,091h,09bh,090h,0dfh,0f5h	; 34c6
; mensaje 120: arrancando la corteza d
	defb 09eh,08dh,08dh,09eh,091h,09ch,09eh,091h,09bh,090h,0dfh,093h,09eh,0dfh,09ch,090h	; 34d1
	defb 08dh,08bh,09ah,085h,09eh,0dfh,09bh,0f5h	; 34e1
; mensaje 121: entrando en trance por la 
	defb 09ah,091h,08bh,08dh,09eh,091h,09bh,090h,0dfh,09ah,091h,0dfh,08bh,08dh,09eh,091h	; 34e9
	defb 09ch,09ah,0dfh,08fh,090h,08dh,0dfh,093h,09eh,0dfh,0f5h	; 34f9
; mensaje 122: aromatizando la bebida con un pequeño fruto y finas cortezas.
	defb 09eh,08dh,090h,092h,09eh,08bh,096h,085h,09eh,091h,09bh,090h,0dfh,093h,09eh,0dfh	; 3504
	defb 09dh,09ah,09dh,096h,09bh,09eh,0dfh,09ch,090h,091h,0dfh,08ah,091h,0dfh,08fh,09ah	; 3514
	defb 08eh,08ah,09ah,0e5h,090h,0dfh,099h,08dh,08ah,08bh,090h,0dfh,086h,0dfh,099h,096h	; 3524
	defb 091h,09eh,08ch,0dfh,09ch,090h,08dh,08bh,09ah,085h,09eh,08ch,0d1h,0f5h	; 3534
; mensaje 123: un fruto de cacao.
	defb 08ah,091h,0dfh,099h,08dh,08ah,08bh,090h,0dfh,09bh,09ah,0dfh,09ch,09eh,09ch,09eh	; 3542
	defb 090h,0d1h,0f5h	; 3552
; mensaje 124: una mazorca de mahis.
	defb 08ah,091h,09eh,0dfh,092h,09eh,085h,090h,08dh,09ch,09eh,0dfh,09bh,09ah,0dfh,092h	; 3555
	defb 09eh,097h,096h,08ch,0d1h,0f5h	; 3565
; mensaje 125: una flor de peyotl
	defb 08ah,091h,09eh,0dfh,099h,093h,090h,08dh,0dfh,09bh,09ah,0dfh,08fh,09ah,086h,090h	; 356b
	defb 08bh,093h,0f5h	; 357b
; mensaje 126: desecada.
	defb 0dfh,09bh,09ah,08ch,09ah,09ch,09eh,09bh,09eh,0d1h,0f5h	; 357e
; mensaje 127: aspiración de un humo espeso.
	defb 09eh,08ch,08fh,096h,08dh,09eh,09ch,096h,0e7h,091h,0dfh,09bh,09ah,0dfh,08ah,091h	; 3589
	defb 0dfh,097h,08ah,092h,090h,0dfh,09ah,08ch,08fh,09ah,08ch,090h,0d1h,0f5h	; 3599
; mensaje 128: ingestión de 
	defb 096h,091h,098h,09ah,08ch,08bh,096h,0e7h,091h,0dfh,09bh,09ah,0dfh,0f5h	; 35a7
; mensaje 129: una bebida fermentada con aguamiel.
	defb 08ah,091h,09eh,0dfh,09dh,09ah,09dh,096h,09bh,09eh,0dfh,099h,09ah,08dh,092h,09ah	; 35b5
	defb 091h,08bh,09eh,09bh,09eh,0dfh,09ch,090h,091h,0dfh,09eh,098h,08ah,09eh,092h,096h	; 35c5
	defb 09ah,093h,0d1h,0f5h	; 35d5
; mensaje 130: A un dios bebiendo.
	defb 0beh,0dfh,08ah,091h,0dfh,09bh,096h,090h,08ch,0dfh,09dh,09ah,09dh,096h,09ah,091h	; 35d9
	defb 09bh,090h,0d1h,0f5h	; 35e9
; mensaje 131: el tronco de un árbol.
	defb 09ah,093h,0dfh,08bh,08dh,090h,091h,09ch,090h,0dfh,09bh,09ah,0dfh,08ah,091h,0dfh	; 35ed
	defb 0eah,08dh,09dh,090h,093h,0d1h,0f5h	; 35fd
; mensaje 132: miel.
	defb 092h,096h,09ah,093h,0d1h,0f5h	; 3604
; mensaje 133: Visiones del vivo pasado irrumpen súbitamente.{12}{11}Pero pronto vuelves a las solitarias ruinas.
	defb 0a9h,096h,08ch,096h,090h,091h,09ah,08ch,0dfh,09bh,09ah,093h,0dfh,089h,096h,089h	; 360a
	defb 090h,0dfh,08fh,09eh,08ch,09eh,09bh,090h,0dfh,096h,08dh,08dh,08ah,092h,08fh,09ah	; 361a
	defb 091h,0dfh,08ch,0e6h,09dh,096h,08bh,09eh,092h,09ah,091h,08bh,09ah,0d1h,0f3h,0f4h	; 362a
	defb 0afh,09ah,08dh,090h,0dfh,08fh,08dh,090h,091h,08bh,090h,0dfh,089h,08ah,09ah,093h	; 363a
	defb 089h,09ah,08ch,0dfh,09eh,0dfh,093h,09eh,08ch,0dfh,08ch,090h,093h,096h,08bh,09eh	; 364a
	defb 08dh,096h,09eh,08ch,0dfh,08dh,08ah,096h,091h,09eh,08ch,0d1h,0f5h	; 365a
; mensaje 134: Encuentra mi lugar de reposo
	defb 0bah,091h,09ch,08ah,09ah,091h,08bh,08dh,09eh,0dfh,092h,096h,0dfh,093h,08ah,098h	; 3667
	defb 09eh,08dh,0dfh,09bh,09ah,0dfh,08dh,09ah,08fh,090h,08ch,090h,0f5h	; 3677
; mensaje 135: Trae la bebida de los dioses y te ayudaré
	defb 0abh,08dh,09eh,09ah,0dfh,093h,09eh,0dfh,09dh,09ah,09dh,096h,09bh,09eh,0dfh,09bh	; 3684
	defb 09ah,0dfh,093h,090h,08ch,0dfh,09bh,096h,090h,08ch,09ah,08ch,0dfh,086h,0dfh,08bh	; 3694
	defb 09ah,0dfh,09eh,086h,08ah,09bh,09eh,08dh,0e9h,0f5h	; 36a4
; mensaje 136: Toma mi Presente, gíralo y vive el Pasado
	defb 0abh,090h,092h,09eh,0dfh,092h,096h,0dfh,0afh,08dh,09ah,08ch,09ah,091h,08bh,09ah	; 36ae
	defb 0d3h,0dfh,098h,0e8h,08dh,09eh,093h,090h,0dfh,086h,0dfh,089h,096h,089h,09ah,0dfh	; 36be
	defb 09ah,093h,0dfh,0afh,09eh,08ch,09eh,09bh,090h,0f5h	; 36ce
; mensaje 137: Encuentra mi arma
	defb 0bah,091h,09ch,08ah,09ah,091h,08bh,08dh,09eh,0dfh,092h,096h,0dfh,09eh,08dh,092h	; 36d8
	defb 09eh,0f5h	; 36e8
; mensaje 138: Debo purificar mi cuchillo profanado
	defb 0bbh,09ah,09dh,090h,0dfh,08fh,08ah,08dh,096h,099h,096h,09ch,09eh,08dh,0dfh,092h	; 36ea
	defb 096h,0dfh,09ch,08ah,09ch,097h,096h,093h,093h,090h,0dfh,08fh,08dh,090h,099h,09eh	; 36fa
	defb 091h,09eh,09bh,090h,0f5h	; 370a
; mensaje 139: En agradecimiento te doy protección contra el exceso de luz
	defb 0bah,091h,0dfh,09eh,098h,08dh,09eh,09bh,09ah,09ch,096h,092h,096h,09ah,091h,08bh	; 370f
	defb 090h,0dfh,08bh,09ah,0dfh,09bh,090h,086h,0dfh,08fh,08dh,090h,08bh,09ah,09ch,09ch	; 371f
	defb 096h,0e7h,091h,0dfh,09ch,090h,091h,08bh,08dh,09eh,0dfh,09ah,093h,0dfh,09ah,087h	; 372f
	defb 09ch,09ah,08ch,090h,0dfh,09bh,09ah,0dfh,093h,08ah,085h,0f5h	; 373f
; mensaje 140: Encuentra nuestro tesoro
	defb 0bah,091h,09ch,08ah,09ah,091h,08bh,08dh,09eh,0dfh,091h,08ah,09ah,08ch,08bh,08dh	; 374b
	defb 090h,0dfh,08bh,09ah,08ch,090h,08dh,090h,0f5h	; 375b
; mensaje 141: En este arcón descansaba el pectoral real que robamos. Ayúdanos a reponerlo y te mostraremos el camino a las minas reales
	defb 0bah,091h,0dfh,09ah,08ch,08bh,09ah,0dfh,09eh,08dh,09ch,0e7h,091h,0dfh,09bh,09ah	; 3764
	defb 08ch,09ch,09eh,091h,08ch,09eh,09dh,09eh,0dfh,09ah,093h,0dfh,08fh,09ah,09ch,08bh	; 3774
	defb 090h,08dh,09eh,093h,0dfh,08dh,09ah,09eh,093h,0dfh,08eh,08ah,09ah,0dfh,08dh,090h	; 3784
	defb 09dh,09eh,092h,090h,08ch,0d1h,0dfh,0beh,086h,0e6h,09bh,09eh,091h,090h,08ch,0dfh	; 3794
	defb 09eh,0dfh,08dh,09ah,08fh,090h,091h,09ah,08dh,093h,090h,0dfh,086h,0dfh,08bh,09ah	; 37a4
	defb 0dfh,092h,090h,08ch,08bh,08dh,09eh,08dh,09ah,092h,090h,08ch,0dfh,09ah,093h,0dfh	; 37b4
	defb 09ch,09eh,092h,096h,091h,090h,0dfh,09eh,0dfh,093h,09eh,08ch,0dfh,092h,096h,091h	; 37c4
	defb 09eh,08ch,0dfh,08dh,09ah,09eh,093h,09ah,08ch,0f5h	; 37d4
; mensaje 142: El tesoro ha vuelto a su sitio. El paso hacia la mina de Cristal Mágico te ha sido abierto
	defb 0bah,093h,0dfh,08bh,09ah,08ch,090h,08dh,090h,0dfh,097h,09eh,0dfh,089h,08ah,09ah	; 37de
	defb 093h,08bh,090h,0dfh,09eh,0dfh,08ch,08ah,0dfh,08ch,096h,08bh,096h,090h,0d1h,0dfh	; 37ee
	defb 0bah,093h,0dfh,08fh,09eh,08ch,090h,0dfh,097h,09eh,09ch,096h,09eh,0dfh,093h,09eh	; 37fe
	defb 0dfh,092h,096h,091h,09eh,0dfh,09bh,09ah,0dfh,0bch,08dh,096h,08ch,08bh,09eh,093h	; 380e
	defb 0dfh,0b2h,0eah,098h,096h,09ch,090h,0dfh,08bh,09ah,0dfh,097h,09eh,0dfh,08ch,096h	; 381e
	defb 09bh,090h,0dfh,09eh,09dh,096h,09ah,08dh,08bh,090h,0f5h	; 382e
; mensaje 143: Dame un objeto de amor
	defb 0bbh,09eh,092h,09ah,0dfh,08ah,091h,0dfh,090h,09dh,095h,09ah,08bh,090h,0dfh,09bh	; 3839
	defb 09ah,0dfh,09eh,092h,090h,08dh,0f5h	; 3849
; mensaje 144: No debe ser valioso, pero si hermoso
	defb 0b1h,090h,0dfh,09bh,09ah,09dh,09ah,0dfh,08ch,09ah,08dh,0dfh,089h,09eh,093h,096h	; 3850
	defb 090h,08ch,090h,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,08ch,096h,0dfh,097h,09ah,08dh	; 3860
	defb 092h,090h,08ch,090h,0f5h	; 3870
; mensaje 145: Toma la borla e ilumina la oscura losa
	defb 0abh,090h,092h,09eh,0dfh,093h,09eh,0dfh,09dh,090h,08dh,093h,09eh,0dfh,09ah,0dfh	; 3875
	defb 096h,093h,08ah,092h,096h,091h,09eh,0dfh,093h,09eh,0dfh,090h,08ch,09ch,08ah,08dh	; 3885
	defb 09eh,0dfh,093h,090h,08ch,09eh,0f5h	; 3895
; mensaje 146: Tráeme la medicina que no usé
	defb 0abh,08dh,0eah,09ah,092h,09ah,0dfh,093h,09eh,0dfh,092h,09ah,09bh,096h,09ch,096h	; 389c
	defb 091h,09eh,0dfh,08eh,08ah,09ah,0dfh,091h,090h,0dfh,08ah,08ch,0e9h,0f5h	; 38ac
; mensaje 147: Por no curar al príncipe estoy condenado a verlo sufrir por toda la eternidad. Tráeme la poción que aliviará su pena
	defb 0afh,090h,08dh,0dfh,091h,090h,0dfh,09ch,08ah,08dh,09eh,08dh,0dfh,09eh,093h,0dfh	; 38ba
	defb 08fh,08dh,0e8h,091h,09ch,096h,08fh,09ah,0dfh,09ah,08ch,08bh,090h,086h,0dfh,09ch	; 38ca
	defb 090h,091h,09bh,09ah,091h,09eh,09bh,090h,0dfh,09eh,0dfh,089h,09ah,08dh,093h,090h	; 38da
	defb 0dfh,08ch,08ah,099h,08dh,096h,08dh,0dfh,08fh,090h,08dh,0dfh,08bh,090h,09bh,09eh	; 38ea
	defb 0dfh,093h,09eh,0dfh,09ah,08bh,09ah,08dh,091h,096h,09bh,09eh,09bh,0d1h,0dfh,0abh	; 38fa
	defb 08dh,0eah,09ah,092h,09ah,0dfh,093h,09eh,0dfh,08fh,090h,09ch,096h,0e7h,091h,0dfh	; 390a
	defb 08eh,08ah,09ah,0dfh,09eh,093h,096h,089h,096h,09eh,08dh,0eah,0dfh,08ch,08ah,0dfh	; 391a
	defb 08fh,09ah,091h,09eh,0f5h	; 392a
; mensaje 148: La sabiduría que buscas flota sobre el agua sagrada
	defb 0b3h,09eh,0dfh,08ch,09eh,09dh,096h,09bh,08ah,08dh,0e8h,09eh,0dfh,08eh,08ah,09ah	; 392f
	defb 0dfh,09dh,08ah,08ch,09ch,09eh,08ch,0dfh,099h,093h,090h,08bh,09eh,0dfh,08ch,090h	; 393f
	defb 09dh,08dh,09ah,0dfh,09ah,093h,0dfh,09eh,098h,08ah,09eh,0dfh,08ch,09eh,098h,08dh	; 394f
	defb 09eh,09bh,09eh,0f5h	; 395f
; mensaje 149: Indigno es el recipiente en que me ofreces esta bebida
	defb 0b6h,091h,09bh,096h,098h,091h,090h,0dfh,09ah,08ch,0dfh,09ah,093h,0dfh,08dh,09ah	; 3963
	defb 09ch,096h,08fh,096h,09ah,091h,08bh,09ah,0dfh,09ah,091h,0dfh,08eh,08ah,09ah,0dfh	; 3973
	defb 092h,09ah,0dfh,090h,099h,08dh,09ah,09ch,09ah,08ch,0dfh,09ah,08ch,08bh,09eh,0dfh	; 3983
	defb 09dh,09ah,09dh,096h,09bh,09eh,0f5h	; 3993
; mensaje 150: Trae el Sudor del Sol
	defb 0abh,08dh,09eh,09ah,0dfh,09ah,093h,0dfh,0ach,08ah,09bh,090h,08dh,0dfh,09bh,09ah	; 399a
	defb 093h,0dfh,0ach,090h,093h,0f5h	; 39aa
; mensaje 151: Cubre el sol y vendrá la tormenta
	defb 0bch,08ah,09dh,08dh,09ah,0dfh,09ah,093h,0dfh,08ch,090h,093h,0dfh,086h,0dfh,089h	; 39b0
	defb 09ah,091h,09bh,08dh,0eah,0dfh,093h,09eh,0dfh,08bh,090h,08dh,092h,09ah,091h,08bh	; 39c0
	defb 09eh,0f5h	; 39d0
; mensaje 152: Mort-tal, danoss humo, ¡Hics!
	defb 0b2h,090h,08dh,08bh,0d2h,08bh,09eh,093h,0d3h,0dfh,09bh,09eh,091h,090h,08ch,08ch	; 39d2
	defb 0dfh,097h,08ah,092h,090h,0d3h,0dfh,0eeh,0b7h,096h,09ch,08ch,0deh,0f5h	; 39e2
; mensaje 153: Por un figarro te daremos el poder del pfuego
	defb 0afh,090h,08dh,0dfh,08ah,091h,0dfh,099h,096h,098h,09eh,08dh,08dh,090h,0dfh,08bh	; 39f0
	defb 09ah,0dfh,09bh,09eh,08dh,09ah,092h,090h,08ch,0dfh,09ah,093h,0dfh,08fh,090h,09bh	; 3a00
	defb 09ah,08dh,0dfh,09bh,09ah,093h,0dfh,08fh,099h,08ah,09ah,098h,090h,0f5h	; 3a10
; mensaje 154: Ten la pfipa del pfuego et-terno
	defb 0abh,09ah,091h,0dfh,093h,09eh,0dfh,08fh,099h,096h,08fh,09eh,0dfh,09bh,09ah,093h	; 3a1e
	defb 0dfh,08fh,099h,08ah,09ah,098h,090h,0dfh,09ah,08bh,0d2h,08bh,09ah,08dh,091h,090h	; 3a2e
	defb 0f5h	; 3a3e
; mensaje 155: ¡Mortal! ¿Donde te enseñaron a hacer tan mal el chocolatl? Los ingredientes no son los exactos para un dios
	defb 0eeh,0b2h,090h,08dh,08bh,09eh,093h,0deh,0dfh,0edh,0bbh,090h,091h,09bh,09ah,0dfh	; 3a3f
	defb 08bh,09ah,0dfh,09ah,091h,08ch,09ah,0e5h,09eh,08dh,090h,091h,0dfh,09eh,0dfh,097h	; 3a4f
	defb 09eh,09ch,09ah,08dh,0dfh,08bh,09eh,091h,0dfh,092h,09eh,093h,0dfh,09ah,093h,0dfh	; 3a5f
	defb 09ch,097h,090h,09ch,090h,093h,09eh,08bh,093h,0c0h,0dfh,0b3h,090h,08ch,0dfh,096h	; 3a6f
	defb 091h,098h,08dh,09ah,09bh,096h,09ah,091h,08bh,09ah,08ch,0dfh,091h,090h,0dfh,08ch	; 3a7f
	defb 090h,091h,0dfh,093h,090h,08ch,0dfh,09ah,087h,09eh,09ch,08bh,090h,08ch,0dfh,08fh	; 3a8f
	defb 09eh,08dh,09eh,0dfh,08ah,091h,0dfh,09bh,096h,090h,08ch,0f5h	; 3a9f
; mensaje 156: Trae una pelota de caucho
	defb 0abh,08dh,09eh,09ah,0dfh,08ah,091h,09eh,0dfh,08fh,09ah,093h,090h,08bh,09eh,0dfh	; 3aab
	defb 09bh,09ah,0dfh,09ch,09eh,08ah,09ch,097h,090h,0f5h	; 3abb
; mensaje 157: Toma la llave de tu destino
	defb 0abh,090h,092h,09eh,0dfh,093h,09eh,0dfh,093h,093h,09eh,089h,09ah,0dfh,09bh,09ah	; 3ac5
	defb 0dfh,08bh,08ah,0dfh,09bh,09ah,08ch,08bh,096h,091h,090h,0f5h	; 3ad5
; mensaje 158: Se va reuniendo una bruma que se condensa en una figura.
	defb 0ach,09ah,0dfh,089h,09eh,0dfh,08dh,09ah,08ah,091h,096h,09ah,091h,09bh,090h,0dfh	; 3ae1
	defb 08ah,091h,09eh,0dfh,09dh,08dh,08ah,092h,09eh,0dfh,08eh,08ah,09ah,0dfh,08ch,09ah	; 3af1
	defb 0dfh,09ch,090h,091h,09bh,09ah,091h,08ch,09eh,0dfh,09ah,091h,0dfh,08ah,091h,09eh	; 3b01
	defb 0dfh,099h,096h,098h,08ah,08dh,09eh,0d1h,0f5h	; 3b11
; mensaje 159: La aparición se esfuma.{12}{11}
	defb 0b3h,09eh,0dfh,09eh,08fh,09eh,08dh,096h,09ch,096h,0e7h,091h,0dfh,08ch,09ah,0dfh	; 3b1a
	defb 09ah,08ch,099h,08ah,092h,09eh,0d1h,0f3h,0f4h,0f5h	; 3b2a
; mensaje 160: Donde el Norte se encuentra con el Sureste está mi lugar de reposo
	defb 0bbh,090h,091h,09bh,09ah,0dfh,09ah,093h,0dfh,0b1h,090h,08dh,08bh,09ah,0dfh,08ch	; 3b34
	defb 09ah,0dfh,09ah,091h,09ch,08ah,09ah,091h,08bh,08dh,09eh,0dfh,09ch,090h,091h,0dfh	; 3b44
	defb 09ah,093h,0dfh,0ach,08ah,08dh,09ah,08ch,08bh,09ah,0dfh,09ah,08ch,08bh,0eah,0dfh	; 3b54
	defb 092h,096h,0dfh,093h,08ah,098h,09eh,08dh,0dfh,09bh,09ah,0dfh,08dh,09ah,08fh,090h	; 3b64
	defb 08ch,090h,0f5h	; 3b74
; mensaje 161: No tienes todo lo necesario para entrar a Xibalbá
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,08bh,090h,09bh,090h,0dfh,093h	; 3b77
	defb 090h,0dfh,091h,09ah,09ch,09ah,08ch,09eh,08dh,096h,090h,0dfh,08fh,09eh,08dh,09eh	; 3b87
	defb 0dfh,09ah,091h,08bh,08dh,09eh,08dh,0dfh,09eh,0dfh,0a7h,096h,09dh,09eh,093h,09dh	; 3b97
	defb 0eah,0f5h	; 3ba7
; mensaje 162: Quédate sólo con la Rueda del Destino
	defb 0aeh,08ah,0e9h,09bh,09eh,08bh,09ah,0dfh,08ch,0e7h,093h,090h,0dfh,09ch,090h,091h	; 3ba9
	defb 0dfh,093h,09eh,0dfh,0adh,08ah,09ah,09bh,09eh,0dfh,09bh,09ah,093h,0dfh,0bbh,09ah	; 3bb9
	defb 08ch,08bh,096h,091h,090h,0f5h	; 3bc9
; mensaje 163: Está purificado.
	defb 0bah,08ch,08bh,0eah,0dfh,08fh,08ah,08dh,096h,099h,096h,09ch,09eh,09bh,090h,0d1h	; 3bcf
	defb 0f5h	; 3bdf
; mensaje 164: Aún no está purificado
	defb 0beh,0e6h,091h,0dfh,091h,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,08fh,08ah,08dh,096h	; 3be0
	defb 099h,096h,09ch,09eh,09bh,090h,0f5h	; 3bf0
; mensaje 165: Estalla una tormenta sobre el cenote sagrado y un rayo derriba un árbol.
	defb 0bah,08ch,08bh,09eh,093h,093h,09eh,0dfh,08ah,091h,09eh,0dfh,08bh,090h,08dh,092h	; 3bf7
	defb 09ah,091h,08bh,09eh,0dfh,08ch,090h,09dh,08dh,09ah,0dfh,09ah,093h,0dfh,09ch,09ah	; 3c07
	defb 091h,090h,08bh,09ah,0dfh,08ch,09eh,098h,08dh,09eh,09bh,090h,0dfh,086h,0dfh,08ah	; 3c17
	defb 091h,0dfh,08dh,09eh,086h,090h,0dfh,09bh,09ah,08dh,08dh,096h,09dh,09eh,0dfh,08ah	; 3c27
	defb 091h,0dfh,0eah,08dh,09dh,090h,093h,0d1h,0f5h	; 3c37
; mensaje 166: . Un árbol abatido por la tormenta llega hasta el agua del cenote
	defb 0d1h,0dfh,0aah,091h,0dfh,0eah,08dh,09dh,090h,093h,0dfh,09eh,09dh,09eh,08bh,096h	; 3c40
	defb 09bh,090h,0dfh,08fh,090h,08dh,0dfh,093h,09eh,0dfh,08bh,090h,08dh,092h,09ah,091h	; 3c50
	defb 08bh,09eh,0dfh,093h,093h,09ah,098h,09eh,0dfh,097h,09eh,08ch,08bh,09eh,0dfh,09ah	; 3c60
	defb 093h,0dfh,09eh,098h,08ah,09eh,0dfh,09bh,09ah,093h,0dfh,09ch,09ah,091h,090h,08bh	; 3c70
	defb 09ah,0f5h	; 3c80
; mensaje 167: La tapa se disuelve.
	defb 0b3h,09eh,0dfh,08bh,09eh,08fh,09eh,0dfh,08ch,09ah,0dfh,09bh,096h,08ch,08ah,09ah	; 3c82
	defb 093h,089h,09ah,0d1h,0f5h	; 3c92
; mensaje 168: El cuchillo ha sido purificado.
	defb 0bah,093h,0dfh,09ch,08ah,09ch,097h,096h,093h,093h,090h,0dfh,097h,09eh,0dfh,08ch	; 3c97
	defb 096h,09bh,090h,0dfh,08fh,08ah,08dh,096h,099h,096h,09ch,09eh,09bh,090h,0d1h,0f5h	; 3ca7
; mensaje 169: La tapa está sellada.
	defb 0b3h,09eh,0dfh,08bh,09eh,08fh,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,08ch,09ah,093h	; 3cb7
	defb 093h,09eh,09bh,09eh,0d1h,0f5h	; 3cc7
; mensaje 170: Has roto la ampolla, su contenido se derrama en el suelo.
	defb 0b7h,09eh,08ch,0dfh,08dh,090h,08bh,090h,0dfh,093h,09eh,0dfh,09eh,092h,08fh,090h	; 3ccd
	defb 093h,093h,09eh,0d3h,0dfh,08ch,08ah,0dfh,09ch,090h,091h,08bh,09ah,091h,096h,09bh	; 3cdd
	defb 090h,0dfh,08ch,09ah,0dfh,09bh,09ah,08dh,08dh,09eh,092h,09eh,0dfh,09ah,091h,0dfh	; 3ced
	defb 09ah,093h,0dfh,08ch,08ah,09ah,093h,090h,0d1h,0f5h	; 3cfd
; mensaje 171: La energía actúa sobre _ y se desintegra.
	defb 0b3h,09eh,0dfh,09ah,091h,09ah,08dh,098h,0e8h,09eh,0dfh,09eh,09ch,08bh,0e6h,09eh	; 3d07
	defb 0dfh,08ch,090h,09dh,08dh,09ah,0dfh,0a0h,0dfh,086h,0dfh,08ch,09ah,0dfh,09bh,09ah	; 3d17
	defb 08ch,096h,091h,08bh,09ah,098h,08dh,09eh,0d1h,0f5h	; 3d27
; mensaje 172: El cuenco humea.
	defb 0bah,093h,0dfh,09ch,08ah,09ah,091h,09ch,090h,0dfh,097h,08ah,092h,09ah,09eh,0d1h	; 3d31
	defb 0f5h	; 3d41
; mensaje 173: {12}{11}El espeso humo llena la estancia.{12}{11}Te duermes, y en tu sueño, ves a los Sacerdotes  abriendo la tapa falsa de una de las
; bancadas del graderío del juego de pelota y ocultando un valioso objeto dentro.
	defb 0f3h,0f4h,0bah,093h,0dfh,09ah,08ch,08fh,09ah,08ch,090h,0dfh,097h,08ah,092h,090h	; 3d42
	defb 0dfh,093h,093h,09ah,091h,09eh,0dfh,093h,09eh,0dfh,09ah,08ch,08bh,09eh,091h,09ch	; 3d52
	defb 096h,09eh,0d1h,0f3h,0f4h,0abh,09ah,0dfh,09bh,08ah,09ah,08dh,092h,09ah,08ch,0d3h	; 3d62
	defb 0dfh,086h,0dfh,09ah,091h,0dfh,08bh,08ah,0dfh,08ch,08ah,09ah,0e5h,090h,0d3h,0dfh	; 3d72
	defb 089h,09ah,08ch,0dfh,09eh,0dfh,093h,090h,08ch,0dfh,0ach,09eh,09ch,09ah,08dh,09bh	; 3d82
	defb 090h,08bh,09ah,08ch,0dfh,0dfh,09eh,09dh,08dh,096h,09ah,091h,09bh,090h,0dfh,093h	; 3d92
	defb 09eh,0dfh,08bh,09eh,08fh,09eh,0dfh,099h,09eh,093h,08ch,09eh,0dfh,09bh,09ah,0dfh	; 3da2
	defb 08ah,091h,09eh,0dfh,09bh,09ah,0dfh,093h,09eh,08ch,0dfh,09dh,09eh,091h,09ch,09eh	; 3db2
	defb 09bh,09eh,08ch,0dfh,09bh,09ah,093h,0dfh,098h,08dh,09eh,09bh,09ah,08dh,0e8h,090h	; 3dc2
	defb 0dfh,09bh,09ah,093h,0dfh,095h,08ah,09ah,098h,090h,0dfh,09bh,09ah,0dfh,08fh,09ah	; 3dd2
	defb 093h,090h,08bh,09eh,0dfh,086h,0dfh,090h,09ch,08ah,093h,08bh,09eh,091h,09bh,090h	; 3de2
	defb 0dfh,08ah,091h,0dfh,089h,09eh,093h,096h,090h,08ch,090h,0dfh,090h,09dh,095h,09ah	; 3df2
	defb 08bh,090h,0dfh,09bh,09ah,091h,08bh,08dh,090h,0d1h,0f5h	; 3e02
; mensaje 174: Mezclas el agua con la miel.
	defb 0b2h,09ah,085h,09ch,093h,09eh,08ch,0dfh,09ah,093h,0dfh,09eh,098h,08ah,09eh,0dfh	; 3e0d
	defb 09ch,090h,091h,0dfh,093h,09eh,0dfh,092h,096h,09ah,093h,0d1h,0f5h	; 3e1d
; mensaje 175: Te detienes en el hace siglos bullicioso mercado para comprar una preciosa ampolla. Te vuelves para salir y la ampolla se desvanece entre tus
; manos mientras la voz de Kukulkan te susurra: "En el mismo lugar en el futuro lejano".
	defb 0abh,09ah,0dfh,09bh,09ah,08bh,096h,09ah,091h,09ah,08ch,0dfh,09ah,091h,0dfh,09ah	; 3e2a
	defb 093h,0dfh,097h,09eh,09ch,09ah,0dfh,08ch,096h,098h,093h,090h,08ch,0dfh,09dh,08ah	; 3e3a
	defb 093h,093h,096h,09ch,096h,090h,08ch,090h,0dfh,092h,09ah,08dh,09ch,09eh,09bh,090h	; 3e4a
	defb 0dfh,08fh,09eh,08dh,09eh,0dfh,09ch,090h,092h,08fh,08dh,09eh,08dh,0dfh,08ah,091h	; 3e5a
	defb 09eh,0dfh,08fh,08dh,09ah,09ch,096h,090h,08ch,09eh,0dfh,09eh,092h,08fh,090h,093h	; 3e6a
	defb 093h,09eh,0d1h,0dfh,0abh,09ah,0dfh,089h,08ah,09ah,093h,089h,09ah,08ch,0dfh,08fh	; 3e7a
	defb 09eh,08dh,09eh,0dfh,08ch,09eh,093h,096h,08dh,0dfh,086h,0dfh,093h,09eh,0dfh,09eh	; 3e8a
	defb 092h,08fh,090h,093h,093h,09eh,0dfh,08ch,09ah,0dfh,09bh,09ah,08ch,089h,09eh,091h	; 3e9a
	defb 09ah,09ch,09ah,0dfh,09ah,091h,08bh,08dh,09ah,0dfh,08bh,08ah,08ch,0dfh,092h,09eh	; 3eaa
	defb 091h,090h,08ch,0dfh,092h,096h,09ah,091h,08bh,08dh,09eh,08ch,0dfh,093h,09eh,0dfh	; 3eba
	defb 089h,090h,085h,0dfh,09bh,09ah,0dfh,0b4h,08ah,094h,08ah,093h,094h,09eh,091h,0dfh	; 3eca
	defb 08bh,09ah,0dfh,08ch,08ah,08ch,08ah,08dh,08dh,09eh,0c5h,0dfh,0ddh,0bah,091h,0dfh	; 3eda
	defb 09ah,093h,0dfh,092h,096h,08ch,092h,090h,0dfh,093h,08ah,098h,09eh,08dh,0dfh,09ah	; 3eea
	defb 091h,0dfh,09ah,093h,0dfh,099h,08ah,08bh,08ah,08dh,090h,0dfh,093h,09ah,095h,09eh	; 3efa
	defb 091h,090h,0ddh,0d1h,0f5h	; 3f0a
; mensaje 176: Ves una flor natural convertirse en piedra al tocar una flor tallada.
	defb 0a9h,09ah,08ch,0dfh,08ah,091h,09eh,0dfh,099h,093h,090h,08dh,0dfh,091h,09eh,08bh	; 3f0f
	defb 08ah,08dh,09eh,093h,0dfh,09ch,090h,091h,089h,09ah,08dh,08bh,096h,08dh,08ch,09ah	; 3f1f
	defb 0dfh,09ah,091h,0dfh,08fh,096h,09ah,09bh,08dh,09eh,0dfh,09eh,093h,0dfh,08bh,090h	; 3f2f
	defb 09ch,09eh,08dh,0dfh,08ah,091h,09eh,0dfh,099h,093h,090h,08dh,0dfh,08bh,09eh,093h	; 3f3f
	defb 093h,09eh,09bh,09eh,0d1h,0f5h	; 3f4f
; mensaje 177: Eres un águila que recoge un cuchillo de lo alto de una de las Mil Columnas y desciende.
	defb 0bah,08dh,09ah,08ch,0dfh,08ah,091h,0dfh,0eah,098h,08ah,096h,093h,09eh,0dfh,08eh	; 3f55
	defb 08ah,09ah,0dfh,08dh,09ah,09ch,090h,098h,09ah,0dfh,08ah,091h,0dfh,09ch,08ah,09ch	; 3f65
	defb 097h,096h,093h,093h,090h,0dfh,09bh,09ah,0dfh,093h,090h,0dfh,09eh,093h,08bh,090h	; 3f75
	defb 0dfh,09bh,09ah,0dfh,08ah,091h,09eh,0dfh,09bh,09ah,0dfh,093h,09eh,08ch,0dfh,0b2h	; 3f85
	defb 096h,093h,0dfh,0bch,090h,093h,08ah,092h,091h,09eh,08ch,0dfh,086h,0dfh,09bh,09ah	; 3f95
	defb 08ch,09ch,096h,09ah,091h,09bh,09ah,0d1h,0f5h	; 3fa5
; mensaje 178: Eres un pájaro Chouí sin fuerzas para recoger un objeto sobre una de las Mil Columnas.
	defb 0bah,08dh,09ah,08ch,0dfh,08ah,091h,0dfh,08fh,0eah,095h,09eh,08dh,090h,0dfh,0bch	; 3fae
	defb 097h,090h,08ah,0e8h,0dfh,08ch,096h,091h,0dfh,099h,08ah,09ah,08dh,085h,09eh,08ch	; 3fbe
	defb 0dfh,08fh,09eh,08dh,09eh,0dfh,08dh,09ah,09ch,090h,098h,09ah,08dh,0dfh,08ah,091h	; 3fce
	defb 0dfh,090h,09dh,095h,09ah,08bh,090h,0dfh,08ch,090h,09dh,08dh,09ah,0dfh,08ah,091h	; 3fde
	defb 09eh,0dfh,09bh,09ah,0dfh,093h,09eh,08ch,0dfh,0b2h,096h,093h,0dfh,0bch,090h,093h	; 3fee
	defb 08ah,092h,091h,09eh,08ch,0d1h,0f5h	; 3ffe
; mensaje 179: El águila ya no tiene necesidad de volar.
	defb 0bah,093h,0dfh,0eah,098h,08ah,096h,093h,09eh,0dfh,086h,09eh,0dfh,091h,090h,0dfh	; 4005
	defb 08bh,096h,09ah,091h,09ah,0dfh,091h,09ah,09ch,09ah,08ch,096h,09bh,09eh,09bh,0dfh	; 4015
	defb 09bh,09ah,0dfh,089h,090h,093h,09eh,08dh,0d1h,0f5h	; 4025
; mensaje 180: La hoja está verde.
	defb 0b3h,09eh,0dfh,097h,090h,095h,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,089h,09ah,08dh	; 402f
	defb 09bh,09ah,0d1h,0f5h	; 403f
; mensaje 181: Lías un puro.
	defb 0b3h,0e8h,09eh,08ch,0dfh,08ah,091h,0dfh,08fh,08ah,08dh,090h,0d1h,0f5h	; 4043
; mensaje 182: Alquitranas tus pulmones.
	defb 0beh,093h,08eh,08ah,096h,08bh,08dh,09eh,091h,09eh,08ch,0dfh,08bh,08ah,08ch,0dfh	; 4051
	defb 08fh,08ah,093h,092h,090h,091h,09ah,08ch,0d1h,0f5h	; 4061
; mensaje 183: Una de las enormes vainas cae al suelo.
	defb 0aah,091h,09eh,0dfh,09bh,09ah,0dfh,093h,09eh,08ch,0dfh,09ah,091h,090h,08dh,092h	; 406b
	defb 09ah,08ch,0dfh,089h,09eh,096h,091h,09eh,08ch,0dfh,09ch,09eh,09ah,0dfh,09eh,093h	; 407b
	defb 0dfh,08ch,08ah,09ah,093h,090h,0d1h,0f5h	; 408b
; mensaje 184: La vaina es demasiado dura. Necesitarás golpearla con algo contundente.
	defb 0b3h,09eh,0dfh,089h,09eh,096h,091h,09eh,0dfh,09ah,08ch,0dfh,09bh,09ah,092h,09eh	; 4093
	defb 08ch,096h,09eh,09bh,090h,0dfh,09bh,08ah,08dh,09eh,0d1h,0dfh,0b1h,09ah,09ch,09ah	; 40a3
	defb 08ch,096h,08bh,09eh,08dh,0eah,08ch,0dfh,098h,090h,093h,08fh,09ah,09eh,08dh,093h	; 40b3
	defb 09eh,0dfh,09ch,090h,091h,0dfh,09eh,093h,098h,090h,0dfh,09ch,090h,091h,08bh,08ah	; 40c3
	defb 091h,09bh,09ah,091h,08bh,09ah,0d1h,0f5h	; 40d3
; mensaje 185: Machacas la vaina
	defb 0b2h,09eh,09ch,097h,09eh,09ch,09eh,08ch,0dfh,093h,09eh,0dfh,089h,09eh,096h,091h	; 40db
	defb 09eh,0f5h	; 40eb
; mensaje 186: , cargándote de paso _,
	defb 0d3h,0dfh,09ch,09eh,08dh,098h,0eah,091h,09bh,090h,08bh,09ah,0dfh,09bh,09ah,0dfh	; 40ed
	defb 08fh,09eh,08ch,090h,0dfh,0a0h,0d3h,0f5h	; 40fd
; mensaje 187: y un líquido espeso brota de ella 
	defb 0dfh,086h,0dfh,08ah,091h,0dfh,093h,0e8h,08eh,08ah,096h,09bh,090h,0dfh,09ah,08ch	; 4105
	defb 08fh,09ah,08ch,090h,0dfh,09dh,08dh,090h,08bh,09eh,0dfh,09bh,09ah,0dfh,09ah,093h	; 4115
	defb 093h,09eh,0dfh,0f5h	; 4125
; mensaje 188: derramándose.
	defb 09bh,09ah,08dh,08dh,09eh,092h,0eah,091h,09bh,090h,08ch,09ah,0d1h,0f5h	; 4129
; mensaje 189: llenando _.
	defb 093h,093h,09ah,091h,09eh,091h,09bh,090h,0dfh,0a0h,0d1h,0f5h	; 4137
; mensaje 190: Sangras el árbol y brota una resina.
	defb 0ach,09eh,091h,098h,08dh,09eh,08ch,0dfh,09ah,093h,0dfh,0eah,08dh,09dh,090h,093h	; 4143
	defb 0dfh,086h,0dfh,09dh,08dh,090h,08bh,09eh,0dfh,08ah,091h,09eh,0dfh,08dh,09ah,08ch	; 4153
	defb 096h,091h,09eh,0d1h,0f5h	; 4163
; mensaje 191: Llenas _ de 
	defb 0b3h,093h,09ah,091h,09eh,08ch,0dfh,0a0h,0dfh,09bh,09ah,0dfh,0f5h	; 4168
; mensaje 192: Las abejas te atacan impidiéndote acercarte al panal.
	defb 0b3h,09eh,08ch,0dfh,09eh,09dh,09ah,095h,09eh,08ch,0dfh,08bh,09ah,0dfh,09eh,08bh	; 4175
	defb 09eh,09ch,09eh,091h,0dfh,096h,092h,08fh,096h,09bh,096h,0e9h,091h,09bh,090h,08bh	; 4185
	defb 09ah,0dfh,09eh,09ch,09ah,08dh,09ch,09eh,08dh,08bh,09ah,0dfh,09eh,093h,0dfh,08fh	; 4195
	defb 09eh,091h,09eh,093h,0d1h,0f5h	; 41a5
; mensaje 193: Las abejas se lanzan al ataque pero el apestoso humo de la pipa las pone en retirada.
	defb 0b3h,09eh,08ch,0dfh,09eh,09dh,09ah,095h,09eh,08ch,0dfh,08ch,09ah,0dfh,093h,09eh	; 41ab
	defb 091h,085h,09eh,091h,0dfh,09eh,093h,0dfh,09eh,08bh,09eh,08eh,08ah,09ah,0dfh,08fh	; 41bb
	defb 09ah,08dh,090h,0dfh,09ah,093h,0dfh,09eh,08fh,09ah,08ch,08bh,090h,08ch,090h,0dfh	; 41cb
	defb 097h,08ah,092h,090h,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,08fh,096h,08fh,09eh,0dfh	; 41db
	defb 093h,09eh,08ch,0dfh,08fh,090h,091h,09ah,0dfh,09ah,091h,0dfh,08dh,09ah,08bh,096h	; 41eb
	defb 08dh,09eh,09bh,09eh,0d1h,0f5h	; 41fb
; mensaje 194: Tapas el disco solar con
	defb 0abh,09eh,08fh,09eh,08ch,0dfh,09ah,093h,0dfh,09bh,096h,08ch,09ch,090h,0dfh,08ch	; 4201
	defb 090h,093h,09eh,08dh,0dfh,09ch,090h,091h,0f5h	; 4211
; mensaje 195: Sientes el roce de varias telarañas.{12}{11}Las peludas Viudas Negras caen sobre ti y te inoculan sus toxinas.{12}{11}
	defb 0ach,096h,09ah,091h,08bh,09ah,08ch,0dfh,09ah,093h,0dfh,08dh,090h,09ch,09ah,0dfh	; 421a
	defb 09bh,09ah,0dfh,089h,09eh,08dh,096h,09eh,08ch,0dfh,08bh,09ah,093h,09eh,08dh,09eh	; 422a
	defb 0e5h,09eh,08ch,0d1h,0f3h,0f4h,0b3h,09eh,08ch,0dfh,08fh,09ah,093h,08ah,09bh,09eh	; 423a
	defb 08ch,0dfh,0a9h,096h,08ah,09bh,09eh,08ch,0dfh,0b1h,09ah,098h,08dh,09eh,08ch,0dfh	; 424a
	defb 09ch,09eh,09ah,091h,0dfh,08ch,090h,09dh,08dh,09ah,0dfh,08bh,096h,0dfh,086h,0dfh	; 425a
	defb 08bh,09ah,0dfh,096h,091h,090h,09ch,08ah,093h,09eh,091h,0dfh,08ch,08ah,08ch,0dfh	; 426a
	defb 08bh,090h,087h,096h,091h,09eh,08ch,0d1h,0f3h,0f4h,0f5h	; 427a
; mensaje 196: Los fuertes efluvios del mucílago de guama mantienen las Viudas Negras a raya.{12}{11}
	defb 0b3h,090h,08ch,0dfh,099h,08ah,09ah,08dh,08bh,09ah,08ch,0dfh,09ah,099h,093h,08ah	; 4285
	defb 089h,096h,090h,08ch,0dfh,09bh,09ah,093h,0dfh,092h,08ah,09ch,0e8h,093h,09eh,098h	; 4295
	defb 090h,0dfh,09bh,09ah,0dfh,098h,08ah,09eh,092h,09eh,0dfh,092h,09eh,091h,08bh,096h	; 42a5
	defb 09ah,091h,09ah,091h,0dfh,093h,09eh,08ch,0dfh,0a9h,096h,08ah,09bh,09eh,08ch,0dfh	; 42b5
	defb 0b1h,09ah,098h,08dh,09eh,08ch,0dfh,09eh,0dfh,08dh,09eh,086h,09eh,0d1h,0f3h,0f4h	; 42c5
	defb 0f5h	; 42d5
; mensaje 197: Te untas el espeso mucílago de guama.
	defb 0abh,09ah,0dfh,08ah,091h,08bh,09eh,08ch,0dfh,09ah,093h,0dfh,09ah,08ch,08fh,09ah	; 42d6
	defb 08ch,090h,0dfh,092h,08ah,09ch,0e8h,093h,09eh,098h,090h,0dfh,09bh,09ah,0dfh,098h	; 42e6
	defb 08ah,09eh,092h,09eh,0d1h,0f5h	; 42f6
; mensaje 198: El escozor en la piel y el malestar que empezabas a sentir se alivian inmediatamente.
	defb 0dfh,0bah,093h,0dfh,09ah,08ch,09ch,090h,085h,090h,08dh,0dfh,09ah,091h,0dfh,093h	; 42fc
	defb 09eh,0dfh,08fh,096h,09ah,093h,0dfh,086h,0dfh,09ah,093h,0dfh,092h,09eh,093h,09ah	; 430c
	defb 08ch,08bh,09eh,08dh,0dfh,08eh,08ah,09ah,0dfh,09ah,092h,08fh,09ah,085h,09eh,09dh	; 431c
	defb 09eh,08ch,0dfh,09eh,0dfh,08ch,09ah,091h,08bh,096h,08dh,0dfh,08ch,09ah,0dfh,09eh	; 432c
	defb 093h,096h,089h,096h,09eh,091h,0dfh,096h,091h,092h,09ah,09bh,096h,09eh,08bh,09eh	; 433c
	defb 092h,09ah,091h,08bh,09ah,0d1h,0f5h	; 434c
; mensaje 199: Te escuecen las picaduras de araña.
	defb 0abh,09ah,0dfh,09ah,08ch,09ch,08ah,09ah,09ch,09ah,091h,0dfh,093h,09eh,08ch,0dfh	; 4353
	defb 08fh,096h,09ch,09eh,09bh,08ah,08dh,09eh,08ch,0dfh,09bh,09ah,0dfh,09eh,08dh,09eh	; 4363
	defb 0e5h,09eh,0d1h,0f5h	; 4373
; mensaje 200: Estás realmente mal, con fiebre y vómitos.
	defb 0bah,08ch,08bh,0eah,08ch,0dfh,08dh,09ah,09eh,093h,092h,09ah,091h,08bh,09ah,0dfh	; 4377
	defb 092h,09eh,093h,0d3h,0dfh,09ch,090h,091h,0dfh,099h,096h,09ah,09dh,08dh,09ah,0dfh	; 4387
	defb 086h,0dfh,089h,0e7h,092h,096h,08bh,090h,08ch,0d1h,0f5h	; 4397
; mensaje 201: Caes al suelo presa de horribles convulsiones.
	defb 0bch,09eh,09ah,08ch,0dfh,09eh,093h,0dfh,08ch,08ah,09ah,093h,090h,0dfh,08fh,08dh	; 43a2
	defb 09ah,08ch,09eh,0dfh,09bh,09ah,0dfh,097h,090h,08dh,08dh,096h,09dh,093h,09ah,08ch	; 43b2
	defb 0dfh,09ch,090h,091h,089h,08ah,093h,08ch,096h,090h,091h,09ah,08ch,0d1h,0f5h	; 43c2
; mensaje 202: Hacia ese lado, juega Los Templos Sagrados.
	defb 0b7h,09eh,09ch,096h,09eh,0dfh,09ah,08ch,09ah,0dfh,093h,09eh,09bh,090h,0d3h,0dfh	; 43d1
	defb 095h,08ah,09ah,098h,09eh,0dfh,0b3h,090h,08ch,0dfh,0abh,09ah,092h,08fh,093h,090h	; 43e1
	defb 08ch,0dfh,0ach,09eh,098h,08dh,09eh,09bh,090h,08ch,0d1h,0f5h	; 43f1
; mensaje 203: Mortal", aulla la aparición, "Nos confiscamos lo que lleváis vos
	defb 0b2h,090h,08dh,08bh,09eh,093h,0ddh,0d3h,0dfh,09eh,08ah,093h,093h,09eh,0dfh,093h	; 43fd
	defb 09eh,0dfh,09eh,08fh,09eh,08dh,096h,09ch,096h,0e7h,091h,0d3h,0dfh,0ddh,0b1h,090h	; 440d
	defb 08ch,0dfh,09ch,090h,091h,099h,096h,08ch,09ch,09eh,092h,090h,08ch,0dfh,093h,090h	; 441d
	defb 0dfh,08eh,08ah,09ah,0dfh,093h,093h,09ah,089h,0eah,096h,08ch,0dfh,089h,090h,08ch	; 442d
	defb 0f5h	; 443d
; mensaje 204: Tiras _ a la fosa.
	defb 0abh,096h,08dh,09eh,08ch,0dfh,0a0h,0dfh,09eh,0dfh,093h,09eh,0dfh,099h,090h,08ch	; 443e
	defb 09eh,0d1h,0f5h	; 444e
; mensaje 205: Una luz azulada brota de la serpiente de jade. Las otras jadean y se adormecen.
	defb 0aah,091h,09eh,0dfh,093h,08ah,085h,0dfh,09eh,085h,08ah,093h,09eh,09bh,09eh,0dfh	; 4451
	defb 09dh,08dh,090h,08bh,09eh,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,08ch,09ah,08dh,08fh	; 4461
	defb 096h,09ah,091h,08bh,09ah,0dfh,09bh,09ah,0dfh,095h,09eh,09bh,09ah,0d1h,0dfh,0b3h	; 4471
	defb 09eh,08ch,0dfh,090h,08bh,08dh,09eh,08ch,0dfh,095h,09eh,09bh,09ah,09eh,091h,0dfh	; 4481
	defb 086h,0dfh,08ch,09ah,0dfh,09eh,09bh,090h,08dh,092h,09ah,09ch,09ah,091h,0d1h,0f5h	; 4491
; mensaje 206: Hay un ondulante nudo de adormecidos reptiles
	defb 0b7h,09eh,086h,0dfh,08ah,091h,0dfh,090h,091h,09bh,08ah,093h,09eh,091h,08bh,09ah	; 44a1
	defb 0dfh,091h,08ah,09bh,090h,0dfh,09bh,09ah,0dfh,09eh,09bh,090h,08dh,092h,09ah,09ch	; 44b1
	defb 096h,09bh,090h,08ch,0dfh,08dh,09ah,08fh,08bh,096h,093h,09ah,08ch,0f5h	; 44c1
; mensaje 207: Nos estamos enfadadas, mis serpientes has dormido, mortalillo despreciable, la de jade tú has perdido
	defb 0b1h,090h,08ch,0dfh,09ah,08ch,08bh,09eh,092h,090h,08ch,0dfh,09ah,091h,099h,09eh	; 44cf
	defb 09bh,09eh,09bh,09eh,08ch,0d3h,0dfh,092h,096h,08ch,0dfh,08ch,09ah,08dh,08fh,096h	; 44df
	defb 09ah,091h,08bh,09ah,08ch,0dfh,097h,09eh,08ch,0dfh,09bh,090h,08dh,092h,096h,09bh	; 44ef
	defb 090h,0d3h,0dfh,092h,090h,08dh,08bh,09eh,093h,096h,093h,093h,090h,0dfh,09bh,09ah	; 44ff
	defb 08ch,08fh,08dh,09ah,09ch,096h,09eh,09dh,093h,09ah,0d3h,0dfh,093h,09eh,0dfh,09bh	; 450f
	defb 09ah,0dfh,095h,09eh,09bh,09ah,0dfh,08bh,0e6h,0dfh,097h,09eh,08ch,0dfh,08fh,09ah	; 451f
	defb 08dh,09bh,096h,09bh,090h,0f5h	; 452f
; mensaje 208: Varias víboras reptan raudas hacia ti y te clavan sus letales colmillos.{12}{11}Una gran laxitud te invade.{12}{11}Tus músculos empiezan a
; paralizarse... Y cuando el tóxico ataca los que controlan tu sistema respiratorio...{12}{11}¡Pasas a formar parte, para siempre, del
; yacimiento arqueológico!
	defb 0a9h,09eh,08dh,096h,09eh,08ch,0dfh,089h,0e8h,09dh,090h,08dh,09eh,08ch,0dfh,08dh	; 4535
	defb 09ah,08fh,08bh,09eh,091h,0dfh,08dh,09eh,08ah,09bh,09eh,08ch,0dfh,097h,09eh,09ch	; 4545
	defb 096h,09eh,0dfh,08bh,096h,0dfh,086h,0dfh,08bh,09ah,0dfh,09ch,093h,09eh,089h,09eh	; 4555
	defb 091h,0dfh,08ch,08ah,08ch,0dfh,093h,09ah,08bh,09eh,093h,09ah,08ch,0dfh,09ch,090h	; 4565
	defb 093h,092h,096h,093h,093h,090h,08ch,0d1h,0f3h,0f4h,0aah,091h,09eh,0dfh,098h,08dh	; 4575
	defb 09eh,091h,0dfh,093h,09eh,087h,096h,08bh,08ah,09bh,0dfh,08bh,09ah,0dfh,096h,091h	; 4585
	defb 089h,09eh,09bh,09ah,0d1h,0f3h,0f4h,0abh,08ah,08ch,0dfh,092h,0e6h,08ch,09ch,08ah	; 4595
	defb 093h,090h,08ch,0dfh,09ah,092h,08fh,096h,09ah,085h,09eh,091h,0dfh,09eh,0dfh,08fh	; 45a5
	defb 09eh,08dh,09eh,093h,096h,085h,09eh,08dh,08ch,09ah,0d1h,0d1h,0d1h,0dfh,0a6h,0dfh	; 45b5
	defb 09ch,08ah,09eh,091h,09bh,090h,0dfh,09ah,093h,0dfh,08bh,0e7h,087h,096h,09ch,090h	; 45c5
	defb 0dfh,09eh,08bh,09eh,09ch,09eh,0dfh,093h,090h,08ch,0dfh,08eh,08ah,09ah,0dfh,09ch	; 45d5
	defb 090h,091h,08bh,08dh,090h,093h,09eh,091h,0dfh,08bh,08ah,0dfh,08ch,096h,08ch,08bh	; 45e5
	defb 09ah,092h,09eh,0dfh,08dh,09ah,08ch,08fh,096h,08dh,09eh,08bh,090h,08dh,096h,090h	; 45f5
	defb 0d1h,0d1h,0d1h,0f3h,0f4h,0eeh,0afh,09eh,08ch,09eh,08ch,0dfh,09eh,0dfh,099h,090h	; 4605
	defb 08dh,092h,09eh,08dh,0dfh,08fh,09eh,08dh,08bh,09ah,0d3h,0dfh,08fh,09eh,08dh,09eh	; 4615
	defb 0dfh,08ch,096h,09ah,092h,08fh,08dh,09ah,0d3h,0dfh,09bh,09ah,093h,0dfh,086h,09eh	; 4625
	defb 09ch,096h,092h,096h,09ah,091h,08bh,090h,0dfh,09eh,08dh,08eh,08ah,09ah,090h,093h	; 4635
	defb 0e7h,098h,096h,09ch,090h,0deh,0f5h	; 4645
; mensaje 209: Las serpientes despiertan muy contentas de ver que tienen su almuerzo dispuesto.
	defb 0b3h,09eh,08ch,0dfh,08ch,09ah,08dh,08fh,096h,09ah,091h,08bh,09ah,08ch,0dfh,09bh	; 464c
	defb 09ah,08ch,08fh,096h,09ah,08dh,08bh,09eh,091h,0dfh,092h,08ah,086h,0dfh,09ch,090h	; 465c
	defb 091h,08bh,09ah,091h,08bh,09eh,08ch,0dfh,09bh,09ah,0dfh,089h,09ah,08dh,0dfh,08eh	; 466c
	defb 08ah,09ah,0dfh,08bh,096h,09ah,091h,09ah,091h,0dfh,08ch,08ah,0dfh,09eh,093h,092h	; 467c
	defb 08ah,09ah,08dh,085h,090h,0dfh,09bh,096h,08ch,08fh,08ah,09ah,08ch,08bh,090h,0d1h	; 468c
	defb 0f5h	; 469c
; mensaje 210: La descarada y desafiante risa que brota de la fosa te indica que Coatlicue ha neutralizado tu encantamiento.
	defb 0b3h,09eh,0dfh,09bh,09ah,08ch,09ch,09eh,08dh,09eh,09bh,09eh,0dfh,086h,0dfh,09bh	; 469d
	defb 09ah,08ch,09eh,099h,096h,09eh,091h,08bh,09ah,0dfh,08dh,096h,08ch,09eh,0dfh,08eh	; 46ad
	defb 08ah,09ah,0dfh,09dh,08dh,090h,08bh,09eh,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,099h	; 46bd
	defb 090h,08ch,09eh,0dfh,08bh,09ah,0dfh,096h,091h,09bh,096h,09ch,09eh,0dfh,08eh,08ah	; 46cd
	defb 09ah,0dfh,0bch,090h,09eh,08bh,093h,096h,09ch,08ah,09ah,0dfh,097h,09eh,0dfh,091h	; 46dd
	defb 09ah,08ah,08bh,08dh,09eh,093h,096h,085h,09eh,09bh,090h,0dfh,08bh,08ah,0dfh,09ah	; 46ed
	defb 091h,09ch,09eh,091h,08bh,09eh,092h,096h,09ah,091h,08bh,090h,0d1h,0f5h	; 46fd
; mensaje 211: La rosa se petrifica al contacto con el cono. 
	defb 0b3h,09eh,0dfh,08dh,090h,08ch,09eh,0dfh,08ch,09ah,0dfh,08fh,09ah,08bh,08dh,096h	; 470b
	defb 099h,096h,09ch,09eh,0dfh,09eh,093h,0dfh,09ch,090h,091h,08bh,09eh,09ch,08bh,090h	; 471b
	defb 0dfh,09ch,090h,091h,0dfh,09ah,093h,0dfh,09ch,090h,091h,090h,0d1h,0dfh,0f5h	; 472b
; mensaje 212: Sobre _ hay 
	defb 0ach,090h,09dh,08dh,09ah,0dfh,0a0h,0dfh,097h,09eh,086h,0dfh,0f5h	; 473a
; mensaje 213: No tienes fuego.
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,099h,08ah,09ah,098h,090h,0d1h	; 4747
	defb 0f5h	; 4757
; mensaje 214: Enciendes _.
	defb 0bah,091h,09ch,096h,09ah,091h,09bh,09ah,08ch,0dfh,0a0h,0d1h,0f5h	; 4758
; mensaje 215: Te quemas con _ y la dejas caer.
	defb 0abh,09ah,0dfh,08eh,08ah,09ah,092h,09eh,08ch,0dfh,09ch,090h,091h,0dfh,0a0h,0dfh	; 4765
	defb 086h,0dfh,093h,09eh,0dfh,09bh,09ah,095h,09eh,08ch,0dfh,09ch,09eh,09ah,08dh,0d1h	; 4775
	defb 0f5h	; 4785
; mensaje 216: Apagas _.
	defb 0beh,08fh,09eh,098h,09eh,08ch,0dfh,0a0h,0d1h,0f5h	; 4786
; mensaje 217: Es del Fuego Eterno...
	defb 0bah,08ch,0dfh,09bh,09ah,093h,0dfh,0b9h,08ah,09ah,098h,090h,0dfh,0bah,08bh,09ah	; 4790
	defb 08dh,091h,090h,0d1h,0d1h,0d1h,0f5h	; 47a0
; mensaje 218: Aspiras con fruición, y el Humo Eterno ensucia tus pulmones.
	defb 0beh,08ch,08fh,096h,08dh,09eh,08ch,0dfh,09ch,090h,091h,0dfh,099h,08dh,08ah,096h	; 47a7
	defb 09ch,096h,0e7h,091h,0d3h,0dfh,086h,0dfh,09ah,093h,0dfh,0b7h,08ah,092h,090h,0dfh	; 47b7
	defb 0bah,08bh,09ah,08dh,091h,090h,0dfh,09ah,091h,08ch,08ah,09ch,096h,09eh,0dfh,08bh	; 47c7
	defb 08ah,08ch,0dfh,08fh,08ah,093h,092h,090h,091h,09ah,08ch,0d1h,0f5h	; 47d7
; mensaje 219: @ ilumina los simbolos del Akab destacando relieves antes desapercibidos
	defb 0bfh,0dfh,096h,093h,08ah,092h,096h,091h,09eh,0dfh,093h,090h,08ch,0dfh,08ch,096h	; 47e4
	defb 092h,09dh,090h,093h,090h,08ch,0dfh,09bh,09ah,093h,0dfh,0beh,094h,09eh,09dh,0dfh	; 47f4
	defb 09bh,09ah,08ch,08bh,09eh,09ch,09eh,091h,09bh,090h,0dfh,08dh,09ah,093h,096h,09ah	; 4804
	defb 089h,09ah,08ch,0dfh,09eh,091h,08bh,09ah,08ch,0dfh,09bh,09ah,08ch,09eh,08fh,09ah	; 4814
	defb 08dh,09ch,096h,09dh,096h,09bh,090h,08ch,0f5h	; 4824
; mensaje 220: @ no encaja en el prisma y cae al suelo por el otro lado.
	defb 0bfh,0dfh,091h,090h,0dfh,09ah,091h,09ch,09eh,095h,09eh,0dfh,09ah,091h,0dfh,09ah	; 482d
	defb 093h,0dfh,08fh,08dh,096h,08ch,092h,09eh,0dfh,086h,0dfh,09ch,09eh,09ah,0dfh,09eh	; 483d
	defb 093h,0dfh,08ch,08ah,09ah,093h,090h,0dfh,08fh,090h,08dh,0dfh,09ah,093h,0dfh,090h	; 484d
	defb 08bh,08dh,090h,0dfh,093h,09eh,09bh,090h,0d1h,0f5h	; 485d
; mensaje 221: Tienes una hermosa visión hexagonal de tu entorno.
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,08ah,091h,09eh,0dfh,097h,09ah,08dh,092h,090h	; 4867
	defb 08ch,09eh,0dfh,089h,096h,08ch,096h,0e7h,091h,0dfh,097h,09ah,087h,09eh,098h,090h	; 4877
	defb 091h,09eh,093h,0dfh,09bh,09ah,0dfh,08bh,08ah,0dfh,09ah,091h,08bh,090h,08dh,091h	; 4887
	defb 090h,0d1h,0f5h	; 4897
; mensaje 222: El cristal sin protección absorbe la luz con la máxima intensidad, devolviéndote un espectro de caleidoscópicos colores que te dejan medio
; cegato.
	defb 0bah,093h,0dfh,09ch,08dh,096h,08ch,08bh,09eh,093h,0dfh,08ch,096h,091h,0dfh,08fh	; 489a
	defb 08dh,090h,08bh,09ah,09ch,09ch,096h,0e7h,091h,0dfh,09eh,09dh,08ch,090h,08dh,09dh	; 48aa
	defb 09ah,0dfh,093h,09eh,0dfh,093h,08ah,085h,0dfh,09ch,090h,091h,0dfh,093h,09eh,0dfh	; 48ba
	defb 092h,0eah,087h,096h,092h,09eh,0dfh,096h,091h,08bh,09ah,091h,08ch,096h,09bh,09eh	; 48ca
	defb 09bh,0d3h,0dfh,09bh,09ah,089h,090h,093h,089h,096h,0e9h,091h,09bh,090h,08bh,09ah	; 48da
	defb 0dfh,08ah,091h,0dfh,09ah,08ch,08fh,09ah,09ch,08bh,08dh,090h,0dfh,09bh,09ah,0dfh	; 48ea
	defb 09ch,09eh,093h,09ah,096h,09bh,090h,08ch,09ch,0e7h,08fh,096h,09ch,090h,08ch,0dfh	; 48fa
	defb 09ch,090h,093h,090h,08dh,09ah,08ch,0dfh,08eh,08ah,09ah,0dfh,08bh,09ah,0dfh,09bh	; 490a
	defb 09ah,095h,09eh,091h,0dfh,092h,09ah,09bh,096h,090h,0dfh,09ch,09ah,098h,09eh,08bh	; 491a
	defb 090h,0d1h,0f5h	; 492a
; mensaje 223: El trozo de cuarzo encaja a la perfección en el prisma. Te has construido un observador.
	defb 0bah,093h,0dfh,08bh,08dh,090h,085h,090h,0dfh,09bh,09ah,0dfh,09ch,08ah,09eh,08dh	; 492d
	defb 085h,090h,0dfh,09ah,091h,09ch,09eh,095h,09eh,0dfh,09eh,0dfh,093h,09eh,0dfh,08fh	; 493d
	defb 09ah,08dh,099h,09ah,09ch,09ch,096h,0e7h,091h,0dfh,09ah,091h,0dfh,09ah,093h,0dfh	; 494d
	defb 08fh,08dh,096h,08ch,092h,09eh,0d1h,0dfh,0abh,09ah,0dfh,097h,09eh,08ch,0dfh,09ch	; 495d
	defb 090h,091h,08ch,08bh,08dh,08ah,096h,09bh,090h,0dfh,08ah,091h,0dfh,090h,09dh,08ch	; 496d
	defb 09ah,08dh,089h,09eh,09bh,090h,08dh,0d1h,0f5h	; 497d
; mensaje 224: El observador te da una visión ampliada de la zona apuntada.
	defb 0bah,093h,0dfh,090h,09dh,08ch,09ah,08dh,089h,09eh,09bh,090h,08dh,0dfh,08bh,09ah	; 4986
	defb 0dfh,09bh,09eh,0dfh,08ah,091h,09eh,0dfh,089h,096h,08ch,096h,0e7h,091h,0dfh,09eh	; 4996
	defb 092h,08fh,093h,096h,09eh,09bh,09eh,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,085h,090h	; 49a6
	defb 091h,09eh,0dfh,09eh,08fh,08ah,091h,08bh,09eh,09bh,09eh,0d1h,0f5h	; 49b6
; mensaje 225: ¿En qué dirección?
	defb 0edh,0bah,091h,0dfh,08eh,08ah,0e9h,0dfh,09bh,096h,08dh,09ah,09ch,09ch,096h,0e7h	; 49c3
	defb 091h,0c0h,0f5h	; 49d3
; mensaje 226: en el centro se destaca la figura de 
	defb 09ah,091h,0dfh,09ah,093h,0dfh,09ch,09ah,091h,08bh,08dh,090h,0dfh,08ch,09ah,0dfh	; 49d6
	defb 09bh,09ah,08ch,08bh,09eh,09ch,09eh,0dfh,093h,09eh,0dfh,099h,096h,098h,08ah,08dh	; 49e6
	defb 09eh,0dfh,09bh,09ah,0dfh,0f5h	; 49f6
; mensaje 227: sin que ninguno destaque en particular.
	defb 08ch,096h,091h,0dfh,08eh,08ah,09ah,0dfh,091h,096h,091h,098h,08ah,091h,090h,0dfh	; 49fc
	defb 09bh,09ah,08ch,08bh,09eh,08eh,08ah,09ah,0dfh,09ah,091h,0dfh,08fh,09eh,08dh,08bh	; 4a0c
	defb 096h,09ch,08ah,093h,09eh,08dh,0d1h,0f5h	; 4a1c
; mensaje 228: Distingues un grupo de bajorrelieves, pero 
	defb 0bbh,096h,08ch,08bh,096h,091h,098h,08ah,09ah,08ch,0dfh,08ah,091h,0dfh,098h,08dh	; 4a24
	defb 08ah,08fh,090h,0dfh,09bh,09ah,0dfh,09dh,09eh,095h,090h,08dh,08dh,09ah,093h,096h	; 4a34
	defb 09ah,089h,09ah,08ch,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,0f5h	; 4a44
; mensaje 229: Metes la llave en la ranura 
	defb 0b2h,09ah,08bh,09ah,08ch,0dfh,093h,09eh,0dfh,093h,093h,09eh,089h,09ah,0dfh,09ah	; 4a50
	defb 091h,0dfh,093h,09eh,0dfh,08dh,09eh,091h,08ah,08dh,09eh,0dfh,0f5h	; 4a60
; mensaje 230: pero no consigues girarla.
	defb 08fh,09ah,08dh,090h,0dfh,091h,090h,0dfh,09ch,090h,091h,08ch,096h,098h,08ah,09ah	; 4a6d
	defb 08ch,0dfh,098h,096h,08dh,09eh,08dh,093h,09eh,0d1h,0f5h	; 4a7d
; mensaje 231: y la giras 
	defb 086h,0dfh,093h,09eh,0dfh,098h,096h,08dh,09eh,08ch,0dfh,0f5h	; 4a88
; mensaje 232: pero nada ocurre
	defb 08fh,09ah,08dh,090h,0dfh,091h,09eh,09bh,09eh,0dfh,090h,09ch,08ah,08dh,08dh,09ah	; 4a94
	defb 0f5h	; 4aa4
; mensaje 233: y oyes un roce de piedras
	defb 086h,0dfh,090h,086h,09ah,08ch,0dfh,08ah,091h,0dfh,08dh,090h,09ch,09ah,0dfh,09bh	; 4aa5
	defb 09ah,0dfh,08fh,096h,09ah,09bh,08dh,09eh,08ch,0f5h	; 4ab5
; mensaje 234: Para referirte a una losa determinada usa "ABRIR CIFRA1 CIFRA2".
	defb 0afh,09eh,08dh,09eh,0dfh,08dh,09ah,099h,09ah,08dh,096h,08dh,08bh,09ah,0dfh,09eh	; 4abf
	defb 0dfh,08ah,091h,09eh,0dfh,093h,090h,08ch,09eh,0dfh,09bh,09ah,08bh,09ah,08dh,092h	; 4acf
	defb 096h,091h,09eh,09bh,09eh,0dfh,08ah,08ch,09eh,0dfh,0ddh,0beh,0bdh,0adh,0b6h,0adh	; 4adf
	defb 0dfh,0bch,0b6h,0b9h,0adh,0beh,0ceh,0dfh,0bch,0b6h,0b9h,0adh,0beh,0cdh,0ddh,0d1h	; 4aef
	defb 0f5h	; 4aff
; mensaje 235: Algo traba la losa.
	defb 0beh,093h,098h,090h,0dfh,08bh,08dh,09eh,09dh,09eh,0dfh,093h,09eh,0dfh,093h,090h	; 4b00
	defb 08ch,09eh,0d1h,0f5h	; 4b10
; mensaje 236: Levantas la losa y descubres un pasadizo hacia las entrañas de la pirámide.
	defb 0b3h,09ah,089h,09eh,091h,08bh,09eh,08ch,0dfh,093h,09eh,0dfh,093h,090h,08ch,09eh	; 4b14
	defb 0dfh,086h,0dfh,09bh,09ah,08ch,09ch,08ah,09dh,08dh,09ah,08ch,0dfh,08ah,091h,0dfh	; 4b24
	defb 08fh,09eh,08ch,09eh,09bh,096h,085h,090h,0dfh,097h,09eh,09ch,096h,09eh,0dfh,093h	; 4b34
	defb 09eh,08ch,0dfh,09ah,091h,08bh,08dh,09eh,0e5h,09eh,08ch,0dfh,09bh,09ah,0dfh,093h	; 4b44
	defb 09eh,0dfh,08fh,096h,08dh,0eah,092h,096h,09bh,09ah,0d1h,0f5h	; 4b54
; mensaje 237: Pones la losa en su sitio.
	defb 0afh,090h,091h,09ah,08ch,0dfh,093h,09eh,0dfh,093h,090h,08ch,09eh,0dfh,09ah,091h	; 4b60
	defb 0dfh,08ch,08ah,0dfh,08ch,096h,08bh,096h,090h,0d1h,0f5h	; 4b70
; mensaje 238: Te sumerges en el caótico nucleo del Más Allá Maya.{12}{11}La clave es RICO PAPASITO.
	defb 0abh,09ah,0dfh,08ch,08ah,092h,09ah,08dh,098h,09ah,08ch,0dfh,09ah,091h,0dfh,09ah	; 4b7b
	defb 093h,0dfh,09ch,09eh,0e7h,08bh,096h,09ch,090h,0dfh,091h,08ah,09ch,093h,09ah,090h	; 4b8b
	defb 0dfh,09bh,09ah,093h,0dfh,0b2h,0eah,08ch,0dfh,0beh,093h,093h,0eah,0dfh,0b2h,09eh	; 4b9b
	defb 086h,09eh,0d1h,0f3h,0f4h,0b3h,09eh,0dfh,09ch,093h,09eh,089h,09ah,0dfh,09ah,08ch	; 4bab
	defb 0dfh,0adh,0b6h,0bch,0b0h,0dfh,0afh,0beh,0afh,0beh,0ach,0b6h,0abh,0b0h,0d1h,0f5h	; 4bbb

; ===== LOS MENSAJES: donde esta cada texto =====
DATA_mensajes:
; donde empieza cada uno
	defw 01e0eh,01e1ah,01e48h,01e89h,01ee2h,01f01h,01f2fh,01f63h	; 4bcb
	defw 01f7ah,01f91h,01fdfh,02082h,020d3h,0219ch,021d4h,02203h	; 4bdb
	defw 02244h,0228ah,022b6h,0238bh,023b4h,023f8h,0246bh,024beh	; 4beb
	defw 024ddh,0250bh,02559h,0259ch,025bdh,025c4h,025dbh,02604h	; 4bfb
	defw 02645h,02653h,02683h,02699h,026bbh,026f6h,02714h,0274eh	; 4c0b
	defw 02769h,02795h,0280ah,0281bh,0283bh,02872h,028bbh,0292fh	; 4c1b
	defw 0294eh,02970h,02984h,02997h,029a6h,029b7h,029cfh,029ebh	; 4c2b
	defw 029fch,02a31h,02a5fh,02a81h,02a9bh,02ab3h,02ac6h,02adch	; 4c3b
	defw 02aefh,02b01h,02b2ah,02b3bh,02b79h,02b99h,02bceh,02beah	; 4c4b
	defw 02c0ch,02c25h,02c5ah,02ca3h,02cc6h,02d0ah,02d50h,02d62h	; 4c5b
	defw 02dd3h,02e0ch,02e2fh,02e51h,02e92h,02eb9h,02f1fh,02f6ch	; 4c6b
	defw 02f88h,02fa3h,02fdeh,030cch,0312ch,0315ch,03195h,031c5h	; 4c7b
	defw 031ddh,0320bh,03244h,03284h,032a1h,032b3h,032eah,0331dh	; 4c8b
	defw 03342h,03368h,03369h,0336ah,0337fh,0338bh,0338ch,0338dh	; 4c9b
	defw 033bfh,03410h,03434h,03449h,03482h,03492h,034bch,034c6h	; 4cab
	defw 034d1h,034e9h,03504h,03542h,03555h,0356bh,0357eh,03589h	; 4cbb
	defw 035a7h,035b5h,035d9h,035edh,03604h,0360ah,03667h,03684h	; 4ccb
	defw 036aeh,036d8h,036eah,0370fh,0374bh,03764h,037deh,03839h	; 4cdb
	defw 03850h,03875h,0389ch,038bah,0392fh,03963h,0399ah,039b0h	; 4ceb
	defw 039d2h,039f0h,03a1eh,03a3fh,03aabh,03ac5h,03ae1h,03b1ah	; 4cfb
	defw 03b34h,03b77h,03ba9h,03bcfh,03be0h,03bf7h,03c40h,03c82h	; 4d0b
	defw 03c97h,03cb7h,03ccdh,03d07h,03d31h,03d42h,03e0dh,03e2ah	; 4d1b
	defw 03f0fh,03f55h,03faeh,04005h,0402fh,04043h,04051h,0406bh	; 4d2b
	defw 04093h,040dbh,040edh,04105h,04129h,04137h,04143h,04168h	; 4d3b
	defw 04175h,041abh,04201h,0421ah,04285h,042d6h,042fch,04353h	; 4d4b
	defw 04377h,043a2h,043d1h,043fdh,0443eh,04451h,044a1h,044cfh	; 4d5b
	defw 04535h,0464ch,0469dh,0470bh,0473ah,04747h,04758h,04765h	; 4d6b
	defw 04786h,04790h,047a7h,047e4h,0482dh,04867h,0489ah,0492dh	; 4d7b
	defw 04986h,049c3h,049d6h,049fch,04a24h,04a50h,04a6dh,04a88h	; 4d8b
	defw 04a94h,04aa5h,04abfh,04b00h,04b14h,04b60h,04b7bh	; 4d9b

; ===== LOS OBJETOS: los textos, con los bits al reves =====
DATA_nombres_de_objetos_0:
; objeto 0: una borla encendida
	defb 08ah,091h,09eh,0dfh,09dh,090h,08dh,093h,09eh,0dfh,09ah,091h,09ch,09ah,091h,09bh	; 4da9
	defb 096h,09bh,09eh,0f5h	; 4db9
; objeto 1: un cuenco del Chac Mool
	defb 08ah,091h,0dfh,09ch,08ah,09ah,091h,09ch,090h,0dfh,09bh,09ah,093h,0dfh,0bch,097h	; 4dbd
	defb 09eh,09ch,0dfh,0b2h,090h,090h,093h,0f5h	; 4dcd
; objeto 2: una bancada
	defb 08ah,091h,09eh,0dfh,09dh,09eh,091h,09ch,09eh,09bh,09eh,0f5h	; 4dd5
; objeto 3: un cilindro de madera
	defb 08ah,091h,0dfh,09ch,096h,093h,096h,091h,09bh,08dh,090h,0dfh,09bh,09ah,0dfh,092h	; 4de1
	defb 09eh,09bh,09ah,08dh,09eh,0f5h	; 4df1
; objeto 4: una urna
	defb 08ah,091h,09eh,0dfh,08ah,08dh,091h,09eh,0f5h	; 4df7
; objeto 5: un altar
	defb 08ah,091h,0dfh,09eh,093h,08bh,09eh,08dh,0f5h	; 4e00
; objeto 6: una vasija
	defb 08ah,091h,09eh,0dfh,089h,09eh,08ch,096h,095h,09eh,0f5h	; 4e09
; objeto 7: un cazo
	defb 08ah,091h,0dfh,09ch,09eh,085h,090h,0f5h	; 4e14
; objeto 8: una escudilla
	defb 08ah,091h,09eh,0dfh,09ah,08ch,09ch,08ah,09bh,096h,093h,093h,09eh,0f5h	; 4e1c
; objeto 9: una cazuela
	defb 08ah,091h,09eh,0dfh,09ch,09eh,085h,08ah,09ah,093h,09eh,0f5h	; 4e2a
; objeto 10: una jarra
	defb 08ah,091h,09eh,0dfh,095h,09eh,08dh,08dh,09eh,0f5h	; 4e36
; objeto 11: un plato
	defb 08ah,091h,0dfh,08fh,093h,09eh,08bh,090h,0f5h	; 4e40
; objeto 12: el cenote
	defb 09ah,093h,0dfh,09ch,09ah,091h,090h,08bh,09ah,0f5h	; 4e49
; objeto 13: el cenote
	defb 09ah,093h,0dfh,09ch,09ah,091h,090h,08bh,09ah,0f5h	; 4e53
; objeto 14: un panal abandonado
	defb 08ah,091h,0dfh,08fh,09eh,091h,09eh,093h,0dfh,09eh,09dh,09eh,091h,09bh,090h,091h	; 4e5d
	defb 09eh,09bh,090h,0f5h	; 4e6d
; objeto 15: un panal nuevo
	defb 08ah,091h,0dfh,08fh,09eh,091h,09eh,093h,0dfh,091h,08ah,09ah,089h,090h,0f5h	; 4e71
; objeto 16: una calabaza
	defb 08ah,091h,09eh,0dfh,09ch,09eh,093h,09eh,09dh,09eh,085h,09eh,0f5h	; 4e80
; objeto 17: un frasco
	defb 08ah,091h,0dfh,099h,08dh,09eh,08ch,09ch,090h,0f5h	; 4e8d
; objeto 18: un tarro
	defb 08ah,091h,0dfh,08bh,09eh,08dh,08dh,090h,0f5h	; 4e97
; objeto 19: una ampolla
	defb 08ah,091h,09eh,0dfh,09eh,092h,08fh,090h,093h,093h,09eh,0f5h	; 4ea0
; objeto 20: una araña tallada
	defb 08ah,091h,09eh,0dfh,09eh,08dh,09eh,0e5h,09eh,0dfh,08bh,09eh,093h,093h,09eh,09bh	; 4eac
	defb 09eh,0f5h	; 4ebc
; objeto 21: una vaina de guama
	defb 08ah,091h,09eh,0dfh,089h,09eh,096h,091h,09eh,0dfh,09bh,09ah,0dfh,098h,08ah,09eh	; 4ebe
	defb 092h,09eh,0f5h	; 4ece
; objeto 22: un prisma de metal
	defb 08ah,091h,0dfh,08fh,08dh,096h,08ch,092h,09eh,0dfh,09bh,09ah,0dfh,092h,09ah,08bh	; 4ed1
	defb 09eh,093h,0f5h	; 4ee1
; objeto 23: un observador
	defb 08ah,091h,0dfh,090h,09dh,08ch,09ah,08dh,089h,09eh,09bh,090h,08dh,0f5h	; 4ee4
; objeto 24: un trozo de cristal
	defb 08ah,091h,0dfh,08bh,08dh,090h,085h,090h,0dfh,09bh,09ah,0dfh,09ch,08dh,096h,08ch	; 4ef2
	defb 08bh,09eh,093h,0f5h	; 4f02
; objeto 25: un trozo de cuarzo
	defb 08ah,091h,0dfh,08bh,08dh,090h,085h,090h,0dfh,09bh,09ah,0dfh,09ch,08ah,09eh,08dh	; 4f06
	defb 085h,090h,0f5h	; 4f16
; objeto 26: un códice
	defb 08ah,091h,0dfh,09ch,0e7h,09bh,096h,09ch,09ah,0f5h	; 4f19
; objeto 27: un anillo
	defb 08ah,091h,0dfh,09eh,091h,096h,093h,093h,090h,0f5h	; 4f23
; objeto 28: una piedra marrón
	defb 08ah,091h,09eh,0dfh,08fh,096h,09ah,09bh,08dh,09eh,0dfh,092h,09eh,08dh,08dh,0e7h	; 4f2d
	defb 091h,0f5h	; 4f3d
; objeto 29: una piedra roja
	defb 08ah,091h,09eh,0dfh,08fh,096h,09ah,09bh,08dh,09eh,0dfh,08dh,090h,095h,09eh,0f5h	; 4f3f
; objeto 30: una piedra amarillenta
	defb 08ah,091h,09eh,0dfh,08fh,096h,09ah,09bh,08dh,09eh,0dfh,09eh,092h,09eh,08dh,096h	; 4f4f
	defb 093h,093h,09ah,091h,08bh,09eh,0f5h	; 4f5f
; objeto 31: un trozo de carbón
	defb 08ah,091h,0dfh,08bh,08dh,090h,085h,090h,0dfh,09bh,09ah,0dfh,09ch,09eh,08dh,09dh	; 4f66
	defb 0e7h,091h,0f5h	; 4f76
; objeto 32: una piedra verde
	defb 08ah,091h,09eh,0dfh,08fh,096h,09ah,09bh,08dh,09eh,0dfh,089h,09ah,08dh,09bh,09ah	; 4f79
	defb 0f5h	; 4f89
; objeto 33: un ónice
	defb 08ah,091h,0dfh,0e7h,091h,096h,09ch,09ah,0f5h	; 4f8a
; objeto 34: un rubí
	defb 08ah,091h,0dfh,08dh,08ah,09dh,0e8h,0f5h	; 4f93
; objeto 35: un zafiro
	defb 08ah,091h,0dfh,085h,09eh,099h,096h,08dh,090h,0f5h	; 4f9b
; objeto 36: un brillante
	defb 08ah,091h,0dfh,09dh,08dh,096h,093h,093h,09eh,091h,08bh,09ah,0f5h	; 4fa5
; objeto 37: una esmeralda
	defb 08ah,091h,09eh,0dfh,09ah,08ch,092h,09ah,08dh,09eh,093h,09bh,09eh,0f5h	; 4fb2
; objeto 38: un fruto de cacao
	defb 08ah,091h,0dfh,099h,08dh,08ah,08bh,090h,0dfh,09bh,09ah,0dfh,09ch,09eh,09ch,09eh	; 4fc0
	defb 090h,0f5h	; 4fd0
; objeto 39: una rama de canela
	defb 08ah,091h,09eh,0dfh,08dh,09eh,092h,09eh,0dfh,09bh,09ah,0dfh,09ch,09eh,091h,09ah	; 4fd2
	defb 093h,09eh,0f5h	; 4fe2
; objeto 40: un fruto de vainilla
	defb 08ah,091h,0dfh,099h,08dh,08ah,08bh,090h,0dfh,09bh,09ah,0dfh,089h,09eh,096h,091h	; 4fe5
	defb 096h,093h,093h,09eh,0f5h	; 4ff5
; objeto 41: una flor de peyotl
	defb 08ah,091h,09eh,0dfh,099h,093h,090h,08dh,0dfh,09bh,09ah,0dfh,08fh,09ah,086h,090h	; 4ffa
	defb 08bh,093h,0f5h	; 500a
; objeto 42: un botón de mescal
	defb 08ah,091h,0dfh,09dh,090h,08bh,0e7h,091h,0dfh,09bh,09ah,0dfh,092h,09ah,08ch,09ch	; 500d
	defb 09eh,093h,0f5h	; 501d
; objeto 43: una lanceta
	defb 08ah,091h,09eh,0dfh,093h,09eh,091h,09ch,09ah,08bh,09eh,0f5h	; 5020
; objeto 44: un pectoral real
	defb 08ah,091h,0dfh,08fh,09ah,09ch,08bh,090h,08dh,09eh,093h,0dfh,08dh,09ah,09eh,093h	; 502c
	defb 0f5h	; 503c
; objeto 45: un escoplo
	defb 08ah,091h,0dfh,09ah,08ch,09ch,090h,08fh,093h,090h,0f5h	; 503d
; objeto 46: un mazo
	defb 08ah,091h,0dfh,092h,09eh,085h,090h,0f5h	; 5048
; objeto 47: un cuchillo
	defb 08ah,091h,0dfh,09ch,08ah,09ch,097h,096h,093h,093h,090h,0f5h	; 5050
; objeto 48: una hoja de tabaco
	defb 08ah,091h,09eh,0dfh,097h,090h,095h,09eh,0dfh,09bh,09ah,0dfh,08bh,09eh,09dh,09eh	; 505c
	defb 09ch,090h,0f5h	; 506c
; objeto 49: una hoja seca de tabaco
	defb 08ah,091h,09eh,0dfh,097h,090h,095h,09eh,0dfh,08ch,09ah,09ch,09eh,0dfh,09bh,09ah	; 506f
	defb 0dfh,08bh,09eh,09dh,09eh,09ch,090h,0f5h	; 507f
; objeto 50: un cigarro
	defb 08ah,091h,0dfh,09ch,096h,098h,09eh,08dh,08dh,090h,0f5h	; 5087
; objeto 51: una pipa
	defb 08ah,091h,09eh,0dfh,08fh,096h,08fh,09eh,0f5h	; 5092
; objeto 52: una corteza de belché
	defb 08ah,091h,09eh,0dfh,09ch,090h,08dh,08bh,09ah,085h,09eh,0dfh,09bh,09ah,0dfh,09dh	; 509b
	defb 09ah,093h,09ch,097h,0e9h,0f5h	; 50ab
; objeto 53: una rosa
	defb 08ah,091h,09eh,0dfh,08dh,090h,08ch,09eh,0f5h	; 50b1
; objeto 54: una rosa de piedra
	defb 08ah,091h,09eh,0dfh,08dh,090h,08ch,09eh,0dfh,09bh,09ah,0dfh,08fh,096h,09ah,09bh	; 50ba
	defb 08dh,09eh,0f5h	; 50ca
; objeto 55: una borla de algodón
	defb 08ah,091h,09eh,0dfh,09dh,090h,08dh,093h,09eh,0dfh,09bh,09ah,0dfh,09eh,093h,098h	; 50cd
	defb 090h,09bh,0e7h,091h,0f5h	; 50dd
; objeto 56: un sol de oro
	defb 08ah,091h,0dfh,08ch,090h,093h,0dfh,09bh,09ah,0dfh,090h,08dh,090h,0f5h	; 50e2
; objeto 57: una manta
	defb 08ah,091h,09eh,0dfh,092h,09eh,091h,08bh,09eh,0f5h	; 50f0
; objeto 58: una serpiente de jade
	defb 08ah,091h,09eh,0dfh,08ch,09ah,08dh,08fh,096h,09ah,091h,08bh,09ah,0dfh,09bh,09ah	; 50fa
	defb 0dfh,095h,09eh,09bh,09ah,0f5h	; 510a
; objeto 59: una mazorca de maíz
	defb 08ah,091h,09eh,0dfh,092h,09eh,085h,090h,08dh,09ch,09eh,0dfh,09bh,09ah,0dfh,092h	; 5110
	defb 09eh,0e8h,085h,0f5h	; 5120
; objeto 60: una pelota
	defb 08ah,091h,09eh,0dfh,08fh,09ah,093h,090h,08bh,09eh,0f5h	; 5124
; objeto 61: una llave
	defb 08ah,091h,09eh,0dfh,093h,093h,09eh,089h,09ah,0f5h	; 512f
; objeto 62: líquido de guama
	defb 093h,0e8h,08eh,08ah,096h,09bh,090h,0dfh,09bh,09ah,0dfh,098h,08ah,09eh,092h,09eh	; 5139
	defb 0f5h	; 5149
; objeto 63: agua limpia
	defb 09eh,098h,08ah,09eh,0dfh,093h,096h,092h,08fh,096h,09eh,0f5h	; 514a
; objeto 64: agua sucia
	defb 09eh,098h,08ah,09eh,0dfh,08ch,08ah,09ch,096h,09eh,0f5h	; 5156
; objeto 65: miel
	defb 092h,096h,09ah,093h,0f5h	; 5161
; objeto 66: aguamiel
	defb 09eh,098h,08ah,09eh,092h,096h,09ah,093h,0f5h	; 5166
; objeto 67: chocolate caliente
	defb 09ch,097h,090h,09ch,090h,093h,09eh,08bh,09ah,0dfh,09ch,09eh,093h,096h,09ah,091h	; 516f
	defb 08bh,09ah,0f5h	; 517f
; objeto 68: resina de copal
	defb 08dh,09ah,08ch,096h,091h,09eh,0dfh,09bh,09ah,0dfh,09ch,090h,08fh,09eh,093h,0f5h	; 5182
; objeto 69: resina de caucho
	defb 08dh,09ah,08ch,096h,091h,09eh,0dfh,09bh,09ah,0dfh,09ch,09eh,08ah,09ch,097h,090h	; 5192
	defb 0f5h	; 51a2
; objeto 70: bebida de belché
	defb 09dh,09ah,09dh,096h,09bh,09eh,0dfh,09bh,09ah,0dfh,09dh,09ah,093h,09ch,097h,0e9h	; 51a3
	defb 0f5h	; 51b3
; objeto 71: sustancia viscosa
	defb 08ch,08ah,08ch,08bh,09eh,091h,09ch,096h,09eh,0dfh,089h,096h,08ch,09ch,090h,08ch	; 51b4
	defb 09eh,0f5h	; 51c4
; objeto 72: chicha
	defb 09ch,097h,096h,09ch,097h,09eh,0f5h	; 51c6

; ===== LOS OBJETOS: donde esta cada texto =====
DATA_nombres_de_objetos:
; donde empieza cada uno
	defw 04da9h,04dbdh,04dd5h,04de1h,04df7h,04e00h,04e09h,04e14h	; 51cd
	defw 04e1ch,04e2ah,04e36h,04e40h,04e49h,04e53h,04e5dh,04e71h	; 51dd
	defw 04e80h,04e8dh,04e97h,04ea0h,04each,04ebeh,04ed1h,04ee4h	; 51ed
	defw 04ef2h,04f06h,04f19h,04f23h,04f2dh,04f3fh,04f4fh,04f66h	; 51fd
	defw 04f79h,04f8ah,04f93h,04f9bh,04fa5h,04fb2h,04fc0h,04fd2h	; 520d
	defw 04fe5h,04ffah,0500dh,05020h,0502ch,0503dh,05048h,05050h	; 521d
	defw 0505ch,0506fh,05087h,05092h,0509bh,050b1h,050bah,050cdh	; 522d
	defw 050e2h,050f0h,050fah,05110h,05124h,0512fh,05139h,0514ah	; 523d
	defw 05156h,05161h,05166h,0516fh,05182h,05192h,051a3h,051b4h	; 524d
	defw 051c6h	; 525d

; ===== LAS LOCALIDADES: los textos, con los bits al reves =====
DATA_localidades_0:
; localidad 0: / **************************************** /  /  /          CHICHEN ITZA - I PARTE /         ======================== /  /  /       
; Dirección: Andrés Samudio /  /     Programación: Juan Manuel Medina /  /           Gráficos: Paco Zarco /  /              Carlos Marqués /  /
; Pruebas: Eva Samitier /  / **************************************** / {12}{11}El Sabke Sagrado que serpentea entre la densa vegetación
; tropical haciendo de puente sobre torrentosos ríos te ha conducido a salvo hasta la meta de tu viaje: La mítica Chichén Itzá.
	defb 0f2h,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,0f2h,0f2h,0f2h,07bh,010h,010h,0bch	; 525f
	defb 0b7h,0b6h,0bch,0b7h,0bah,0b1h,0dfh,0b6h,0abh,0a5h,0beh,0dfh,0d2h,0dfh,0b6h,0dfh	; 526f
	defb 0afh,0beh,0adh,0abh,0bah,0f2h,07bh,010h,0dfh,074h,074h,074h,074h,0c2h,0c2h,0c2h	; 527f
	defb 0c2h,0f2h,0f2h,0f2h,07bh,010h,0bbh,096h,053h,09ch,05bh,043h,0c5h,0dfh,0beh,091h	; 528f
	defb 09bh,08dh,0e9h,046h,0ach,048h,08ah,03dh,090h,0f2h,0f2h,010h,010h,0afh,020h,047h	; 529f
	defb 048h,09eh,05bh,043h,0c5h,0dfh,0b5h,08ah,062h,0dfh,0b2h,062h,057h,051h,0b2h,02fh	; 52af
	defb 056h,09eh,0f2h,0f2h,07bh,07bh,0b8h,08dh,0eah,099h,04dh,058h,0c5h,0dfh,0afh,04eh	; 52bf
	defb 064h,0a5h,060h,00dh,0f2h,0f2h,07bh,07bh,010h,0dfh,0bch,060h,093h,069h,0b2h,060h	; 52cf
	defb 030h,0e9h,08ch,0f2h,0f2h,07bh,07bh,0afh,08dh,057h,09dh,059h,0c5h,0dfh,0bah,089h	; 52df
	defb 065h,0ach,048h,033h,096h,063h,0f2h,0f2h,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh	; 52ef
	defb 0f2h,0f3h,0f4h,0bah,051h,0ach,03eh,094h,061h,0ach,09eh,047h,06ah,079h,08ch,063h	; 52ff
	defb 08fh,06fh,09eh,06bh,08bh,053h,073h,09bh,05ah,08ch,065h,089h,09ah,098h,09ah,013h	; 530f
	defb 05bh,043h,0dfh,03ch,090h,08fh,04dh,05eh,0dfh,034h,05bh,05ah,09bh,075h,08fh,08ah	; 531f
	defb 06fh,002h,090h,02dh,061h,08bh,05fh,08dh,067h,058h,069h,08dh,0e8h,069h,08bh,061h	; 532f
	defb 097h,065h,09ch,05ch,09bh,08ah,05bh,09bh,064h,065h,08ch,05eh,089h,064h,097h,059h	; 533f
	defb 013h,073h,092h,09ah,08bh,076h,08bh,017h,01ah,09eh,095h,09ah,0c5h,0dfh,0b3h,065h	; 534f
	defb 092h,0e8h,08bh,04dh,065h,0bch,097h,04dh,097h,0e9h,091h,0dfh,0b6h,08bh,085h,0eah	; 535f
	defb 0d1h,0f5h	; 536f
; localidad 1: Estás muerto. / 
	defb 0bah,04ch,0eah,046h,092h,08ah,063h,08bh,039h,0f2h,0f5h	; 5371
; localidad 2: 
	defb 0f5h	; 537c
; localidad 3: 
	defb 0f5h	; 537d
; localidad 4: 
	defb 0f5h	; 537e
; localidad 5: 
	defb 0f5h	; 537f
; localidad 6: 
	defb 0f5h	; 5380
; localidad 7: 
	defb 0f5h	; 5381
; localidad 8: 
	defb 0f5h	; 5382
; localidad 9: 
	defb 0f5h	; 5383
; localidad 10: 
	defb 0f5h	; 5384
; localidad 11: 
	defb 0f5h	; 5385
; localidad 12: 
	defb 0f5h	; 5386
; localidad 13: 
	defb 0f5h	; 5387
; localidad 14: 
	defb 0f5h	; 5388
; localidad 15: 
	defb 0f5h	; 5389
; localidad 16: Este claro ante la Puerta de las Arañas está casi invadido por la selva. Hacia el Sur todavía queda un poco de bosque limítrofe y hacia el
; Este el Sabke se aleja hacia los Templos Sagrados
	defb 0bah,04ch,061h,09ch,093h,060h,064h,062h,038h,073h,0afh,08ah,063h,013h,07ch,06eh	; 538a
	defb 0beh,01eh,0e5h,059h,07ah,03bh,059h,096h,0dfh,056h,089h,045h,04fh,064h,08fh,05fh	; 539a
	defb 073h,08ch,027h,089h,042h,0dfh,0b7h,09eh,05bh,09eh,072h,0ach,052h,024h,01bh,018h	; 53aa
	defb 0e8h,065h,08eh,057h,09bh,09eh,070h,08fh,090h,09ch,075h,09dh,058h,030h,061h,00ch	; 53ba
	defb 092h,0e8h,03ch,090h,099h,061h,055h,034h,05bh,09eh,072h,0bah,04ch,09ah,072h,0ach	; 53ca
	defb 03eh,094h,09ah,066h,0dfh,05eh,007h,065h,034h,05bh,065h,093h,069h,0abh,028h,044h	; 53da
	defb 069h,0ach,09eh,047h,06ah,08ch,0f5h	; 53ea
; localidad 17: Es una zona boscosa que por el Norte y Este empieza a ser ahogada por el avance de la intrincada maleza selvática y en la que aún resisten,
; entre las especies cultivadas antaño, algunos elegantes guamos
	defb 0bah,08ch,07eh,085h,05ch,065h,09dh,058h,09ch,058h,09eh,079h,08fh,05fh,072h,0b1h	; 53f1
	defb 05fh,08bh,061h,055h,0bah,04ch,061h,028h,01dh,09ah,085h,065h,09eh,066h,08dh,0dfh	; 5401
	defb 09eh,097h,090h,098h,06ch,04bh,05fh,072h,018h,062h,09ch,09ah,07ch,065h,056h,03ch	; 5411
	defb 056h,09ch,06ch,01ch,05eh,09ah,085h,09eh,066h,093h,089h,0eah,08bh,04dh,065h,086h	; 5421
	defb 06bh,025h,09eh,079h,09eh,0e6h,091h,0dfh,08dh,05dh,096h,04ch,05ah,0d3h,06bh,03ch	; 5431
	defb 061h,093h,06eh,05dh,009h,05bh,06dh,09ch,036h,012h,089h,045h,06eh,062h,013h,0e5h	; 5441
	defb 090h,040h,05eh,098h,050h,069h,027h,09ah,098h,062h,08bh,06dh,037h,048h,058h,0f5h	; 5451
; localidad 18: Antigua zona de cultivo casi ahogada por el espeso monte y donde subsisten árboles de belché y cacao
	defb 0beh,091h,012h,037h,065h,085h,05ch,076h,09ch,036h,012h,089h,064h,09ch,059h,096h	; 5461
	defb 0dfh,09eh,097h,090h,098h,06ch,04bh,05fh,072h,05dh,08fh,05dh,064h,092h,05ch,08bh	; 5471
	defb 061h,055h,09bh,05ch,09bh,061h,041h,09dh,016h,04ch,05ah,0dfh,003h,09dh,054h,05dh	; 5481
	defb 071h,09dh,027h,02ah,0e9h,0dfh,055h,09ch,04eh,09eh,090h,0f5h	; 5491
; localidad 19: Esta zona llena de columnas era el sitio de reunión de las órdenes militares y zona de entrada hacia la ciudad
	defb 0bah,04ch,065h,085h,05ch,065h,04ah,05ah,076h,09ch,054h,03fh,091h,06eh,063h,09eh	; 549d
	defb 072h,08ch,033h,096h,075h,053h,050h,096h,043h,07ch,06eh,0e7h,08dh,09bh,05ah,06dh	; 54ad
	defb 092h,031h,033h,060h,06dh,055h,085h,05ch,076h,067h,08dh,06ch,0dfh,034h,05bh,09eh	; 54bd
	defb 073h,05bh,08ah,09bh,045h,0f5h	; 54cd
; localidad 20: La explanada de Ucyabnal es una terraza que une las Mil Columnas con la imponente Pirámide central
	defb 0b3h,065h,019h,044h,062h,045h,076h,0aah,09ch,086h,03eh,091h,05eh,0dfh,05dh,07eh	; 54d3
	defb 08bh,063h,01eh,085h,09eh,079h,050h,061h,093h,06eh,0b2h,096h,051h,0bch,054h,03fh	; 54e3
	defb 091h,059h,077h,093h,065h,096h,092h,08fh,05ch,06fh,0dfh,0afh,02eh,0eah,092h,04fh	; 54f3
	defb 061h,09ch,067h,08dh,05eh,0f5h	; 5503
; localidad 21: 
	defb 0f5h	; 5509
; localidad 22: La hábil distribución de la luz resalta el volumen de los pilares, la penumbra de las paredes y el extraño suelo
	defb 0b3h,065h,097h,0eah,00fh,051h,03dh,04ch,08dh,00bh,08ah,05bh,043h,07ch,065h,093h	; 550a
	defb 08ah,085h,0dfh,08dh,05dh,05eh,013h,072h,089h,054h,03fh,05ah,07ch,069h,08fh,031h	; 551a
	defb 060h,05dh,0d3h,073h,08fh,05ah,03fh,02dh,09eh,07ch,06eh,08fh,060h,02fh,06dh,086h	; 552a
	defb 072h,019h,03ch,09eh,0e5h,064h,08ch,057h,093h,090h,0f5h	; 553a
; localidad 23: La explanada del Castillo, dominada al norte por la colosal Pirámide, es un amplio patio desde el que arranca la ruta Sur
	defb 0b3h,065h,019h,044h,062h,06ch,07dh,0bch,059h,012h,04ah,090h,040h,09bh,035h,056h	; 5545
	defb 06ch,0dfh,05eh,032h,05fh,08bh,061h,08fh,05fh,073h,09ch,054h,058h,05eh,0dfh,0afh	; 5555
	defb 02eh,0eah,092h,04fh,09ah,040h,05dh,070h,048h,044h,096h,064h,08fh,03ah,096h,064h	; 5565
	defb 09bh,05dh,09bh,061h,027h,079h,060h,08dh,062h,029h,073h,08dh,08ah,08bh,065h,0ach	; 5575
	defb 052h,0f5h	; 5585
; localidad 24: La explanada de los Conos, al Norte de la Pirámide, tiene cientos de conos de piedra semienterrados
	defb 0b3h,065h,019h,044h,062h,06ch,07ch,069h,0bch,05ch,058h,040h,05eh,0dfh,0b1h,05fh	; 5587
	defb 038h,07ch,065h,0afh,02eh,0eah,092h,04fh,09ah,040h,078h,0dfh,05bh,067h,058h,071h	; 5597
	defb 09ch,05ch,058h,071h,01dh,02fh,01eh,066h,092h,096h,06fh,08dh,08dh,06ah,08ch,0f5h	; 55a7
; localidad 25: El Tzompantli, o zona de las calaveras, es llamada así por la multitud de craneos encontrados, tanto de piedra como de hueso. En uno de sus
; lados hay una fosa
	defb 0bah,051h,0abh,085h,035h,08fh,062h,08bh,00ch,040h,064h,085h,05ch,09eh,07ch,06eh	; 55b7
	defb 09ch,05eh,018h,063h,059h,040h,06dh,04ah,048h,06ch,0dfh,059h,0e8h,04bh,05fh,073h	; 55c7
	defb 092h,036h,08bh,033h,08ah,09bh,071h,09ch,08dh,062h,09ah,058h,06bh,09ch,05ch,03ch	; 55d7
	defb 06ah,08ch,040h,08bh,062h,08bh,075h,01dh,02fh,08dh,065h,09ch,035h,075h,097h,08ah	; 55e7
	defb 05dh,039h,0dfh,014h,0dfh,050h,075h,041h,046h,093h,06ah,046h,034h,086h,07eh,099h	; 55f7
	defb 058h,09eh,0f5h	; 5607
; localidad 26: La fosa de las Serpientes es un desagradable, oscuro y maloliente agujero de unos dos metros cuadrados excavado en el duro suelo yucatano
	defb 0b3h,065h,099h,058h,09eh,07ch,06eh,0ach,063h,01dh,06fh,046h,05dh,070h,09bh,05dh	; 560a
	defb 09eh,047h,06ch,09dh,093h,09ah,040h,058h,09ch,052h,064h,055h,092h,05eh,054h,096h	; 561a
	defb 06fh,0dfh,09eh,037h,095h,063h,075h,050h,069h,09bh,069h,092h,09ah,03ch,069h,022h	; 562a
	defb 045h,08dh,06ah,046h,019h,029h,089h,06ah,06bh,072h,09bh,052h,064h,08ch,057h,093h	; 563a
	defb 064h,086h,08ah,09ch,03ah,062h,090h,0f5h	; 564a
; localidad 27: La explanada de las Aguilas está al Oeste de la Pirámide. Es llamada así porque en ella hay varias representaciones de estas veneradas
; rapaces
	defb 0b3h,065h,019h,044h,062h,06ch,07ch,06eh,0beh,037h,031h,059h,07ah,0dfh,05eh,0dfh	; 5652
	defb 0b0h,068h,09ah,07ch,065h,0afh,02eh,0eah,092h,04fh,09ah,02bh,0bah,046h,04ah,048h	; 5662
	defb 06ch,0dfh,059h,0e8h,04bh,05fh,08eh,057h,06bh,0dfh,09ah,04ah,065h,034h,055h,089h	; 5672
	defb 060h,096h,06eh,053h,08fh,08dh,05dh,067h,09eh,05bh,05ch,05dh,071h,068h,06eh,089h	; 5682
	defb 05ah,063h,045h,06eh,01eh,08fh,04eh,05dh,0f5h	; 5692
; localidad 28: El antaño bullicioso mercado no es hoy más que un amplio recinto vacío. Su suelo ha revelado restos de granos, tintes y especias
	defb 0bah,051h,062h,013h,0e5h,064h,09dh,08ah,04ah,096h,05bh,058h,064h,092h,063h,09ch	; 569b
	defb 06ah,032h,064h,06dh,097h,090h,055h,092h,0eah,08ch,079h,050h,0dfh,048h,044h,096h	; 56ab
	defb 064h,053h,05bh,091h,08bh,064h,089h,04eh,0e8h,039h,0dfh,0ach,017h,08ch,057h,093h	; 56bb
	defb 064h,097h,065h,053h,089h,027h,06ah,0dfh,08dh,068h,058h,071h,047h,062h,058h,040h	; 56cb
	defb 08bh,056h,08bh,06dh,055h,05dh,009h,05bh,059h,0f5h	; 56db
; localidad 29: Este sendero unía el centro comercial con el agua
	defb 0bah,04ch,09ah,066h,091h,09bh,063h,064h,050h,0e8h,09eh,072h,09ch,067h,08dh,064h	; 56e5
	defb 09ch,035h,063h,05bh,05eh,077h,09ah,051h,09eh,037h,09eh,0f5h	; 56f5
; localidad 30: El cenote de Xtloloc es hoy una apacible laguna rodeada de árboles de copalli, pero antaño cumplía una importantísima función pública y sus
; cristalinas aguas tenían una merecida fama en toda la región debido al excelente sabor que daban a las ofrendas
	defb 0bah,051h,09ch,05ah,090h,038h,071h,0a7h,08bh,093h,054h,090h,09ch,0dfh,06dh,097h	; 5701
	defb 090h,086h,07eh,09eh,08fh,09eh,05bh,09dh,093h,061h,00eh,098h,050h,065h,020h,049h	; 5711
	defb 045h,076h,003h,09dh,054h,05dh,071h,00dh,08fh,05eh,00ch,0d3h,04bh,063h,064h,062h	; 5721
	defb 013h,0e5h,064h,09ch,03fh,044h,0e8h,09eh,07eh,096h,092h,08fh,05fh,08bh,062h,08bh	; 5731
	defb 0e8h,016h,092h,065h,099h,050h,05bh,043h,04bh,0e6h,09dh,093h,04dh,065h,055h,041h	; 5741
	defb 046h,09ch,08dh,096h,04ch,05eh,056h,06eh,09eh,037h,06eh,08bh,05ah,0e8h,062h,07eh	; 5751
	defb 092h,063h,09ah,05bh,09bh,065h,099h,048h,09eh,06bh,024h,01bh,09eh,073h,053h,098h	; 5761
	defb 096h,043h,0dfh,049h,09dh,04fh,064h,05eh,0dfh,019h,09ch,027h,06fh,002h,03eh,05fh	; 5771
	defb 079h,09bh,03eh,062h,0dfh,065h,093h,06eh,090h,006h,05ah,09bh,059h,0f5h	; 5781
; localidad 31: El Templo de los Guerreros tiene una escalinata de acceso flanqueada por columnas. Forma la esquina Nororiental del complejo arquitectónico
	defb 0bah,051h,0abh,028h,044h,090h,07ch,069h,0b8h,08ah,063h,08dh,063h,069h,078h,07eh	; 578f
	defb 05dh,09ch,05eh,056h,03ah,076h,04eh,09ch,05dh,064h,004h,062h,08eh,057h,06ch,04bh	; 579f
	defb 05fh,03bh,054h,03fh,091h,059h,02bh,0b9h,05fh,092h,09eh,073h,05dh,030h,056h,065h	; 57af
	defb 0b1h,05fh,05fh,096h,067h,05eh,07dh,09ch,035h,044h,007h,064h,060h,030h,096h,038h	; 57bf
	defb 09ch,08bh,043h,04dh,090h,0f5h	; 57cf
; localidad 32: La Terraza Superior del Templo de los Guerreros está adornada con una estatua yacente. Al Este está el pórtico que lleva al interior
	defb 0b3h,065h,0abh,063h,01eh,085h,065h,0ach,08ah,08fh,063h,096h,05fh,07dh,0abh,028h	; 57d5
	defb 044h,090h,07ch,069h,0b8h,08ah,063h,08dh,063h,058h,07ah,0dfh,06ah,08dh,091h,06ch	; 57e5
	defb 03bh,05ch,07eh,068h,03ah,08ah,065h,086h,04eh,06fh,02bh,0beh,051h,0bah,04ch,09ah	; 57f5
	defb 07ah,072h,08fh,0e7h,08dh,08bh,04dh,090h,079h,04ah,02ch,065h,05eh,0dfh,056h,08bh	; 5805
	defb 063h,096h,05fh,0f5h	; 5815
; localidad 33: El interior del Templo es una amplia estancia en semipenumbra en la que destacan varias columnas con evidente función simbólica
	defb 0bah,051h,056h,08bh,063h,096h,05fh,07dh,0abh,028h,044h,064h,05dh,07eh,048h,044h	; 5819
	defb 096h,065h,068h,062h,05bh,09eh,06bh,066h,092h,096h,08fh,05ah,03fh,02dh,09eh,06bh	; 5829
	defb 025h,09eh,079h,09bh,068h,04eh,062h,0dfh,089h,060h,096h,06eh,09ch,054h,03fh,091h	; 5839
	defb 059h,077h,02ch,04fh,06fh,0dfh,099h,050h,05bh,043h,0dfh,016h,092h,09dh,001h,04dh	; 5849
	defb 09eh,0f5h	; 5859
; localidad 34: La Ruta Sur pasa frente al Sepulcro del Gran Sacerdote, edificio construido alrededor de un nucleo macizo que es lo único que hoy dia puede
; visitarse
	defb 0b3h,065h,0adh,08ah,08bh,065h,0ach,052h,04bh,059h,065h,006h,06fh,0dfh,05eh,0dfh	; 585b
	defb 0ach,09ah,08fh,036h,09ch,020h,07dh,0b8h,08dh,062h,0dfh,0ach,04eh,063h,000h,038h	; 586b
	defb 040h,09ah,03dh,021h,05bh,064h,09ch,05ch,04ch,08dh,08ah,04fh,064h,05eh,053h,049h	; 587b
	defb 09bh,05fh,071h,050h,032h,08ah,09ch,093h,09ah,064h,092h,09eh,05bh,085h,090h,079h	; 588b
	defb 06dh,093h,064h,0e6h,091h,04dh,090h,079h,097h,090h,055h,03dh,065h,08fh,057h,09bh	; 589b
	defb 061h,01ah,08ch,033h,060h,08ch,09ah,0f5h	; 58ab
; localidad 35: Esta estancia de bajo techo y empedradas paredes ha sido llamada el Sepulcro porque en ella se han encontrado algunas tumbas sacerdotales
	defb 0bah,04ch,065h,068h,062h,05bh,076h,09dh,09eh,095h,064h,038h,02ah,064h,055h,028h	; 58b3
	defb 08fh,02fh,08dh,045h,06eh,08fh,060h,02fh,06dh,097h,065h,08ch,04fh,064h,04ah,048h	; 58c3
	defb 06ch,072h,0ach,09ah,08fh,036h,09ch,08dh,064h,08fh,05fh,08eh,057h,06bh,0dfh,09ah	; 58d3
	defb 04ah,09eh,066h,00ah,062h,06bh,09ch,05ch,03ch,06ah,0dfh,05eh,098h,050h,06eh,08bh	; 58e3
	defb 03fh,09dh,06eh,08ch,04eh,063h,09bh,026h,05eh,05dh,0f5h	; 58f3
; localidad 36: En esta gruta, de paredes enriquecidas por brillantes vetas de cristal de roca, se encontró a principios de siglo un enterramiento con
; ofrendas de tal calidad que demostraron la importancia que tenía el gran Sacerdote. Posteriormente la entrada fue cegada y, a pesar de varios
; intentos, no se había vuelto a encontrar
	defb 014h,0dfh,068h,065h,047h,08ah,013h,0d3h,071h,08fh,060h,02fh,06dh,05ah,08dh,096h	; 58fe
	defb 08eh,057h,05bh,09bh,06eh,08fh,05fh,0dfh,02dh,096h,04ah,062h,08bh,06dh,089h,09ah	; 590e
	defb 08bh,059h,071h,09ch,08dh,096h,04ch,05eh,071h,020h,029h,0d3h,066h,06bh,09ch,05ch	; 591e
	defb 03ch,0e7h,0dfh,065h,08fh,08dh,056h,05bh,01dh,058h,071h,016h,098h,093h,090h,070h	; 592e
	defb 06fh,08dh,08dh,048h,096h,067h,090h,077h,090h,006h,05ah,09bh,059h,071h,08bh,05eh	; 593e
	defb 03bh,05eh,04fh,045h,079h,049h,092h,058h,03ch,060h,05ch,073h,096h,092h,08fh,05fh	; 594e
	defb 08bh,062h,05bh,09eh,079h,08bh,05ah,0e8h,09eh,072h,047h,062h,0dfh,0ach,04eh,063h	; 595e
	defb 000h,038h,02bh,0afh,058h,08bh,063h,096h,05fh,092h,06fh,073h,067h,08dh,06ch,0dfh	; 596e
	defb 099h,08ah,061h,09ch,09ah,098h,06ch,005h,040h,065h,08fh,05dh,060h,071h,089h,060h	; 597e
	defb 096h,069h,056h,08bh,067h,058h,040h,091h,090h,066h,00ah,03eh,0e8h,065h,089h,057h	; 598e
	defb 093h,08bh,064h,09eh,06bh,09ch,05ch,03ch,060h,0f5h	; 599e
; localidad 37: La Ruta Sur pasa frente al Chichanchob o Casa Colorada. Algunas inscripciones en sus paredes sugieren que fue un lugar de curación
	defb 0b3h,065h,0adh,08ah,08bh,065h,0ach,052h,04bh,059h,065h,006h,06fh,0dfh,05eh,0dfh	; 59a8
	defb 0bch,097h,04dh,097h,062h,02ah,011h,0dfh,064h,0bch,059h,065h,0bch,054h,05fh,06ch	; 59b8
	defb 02bh,0beh,093h,098h,050h,06eh,056h,01fh,08dh,096h,08fh,05bh,05ch,06dh,05ah,0dfh	; 59c8
	defb 041h,08ch,04bh,060h,02fh,06dh,041h,098h,096h,063h,05ah,079h,099h,057h,070h,093h	; 59d8
	defb 08ah,098h,060h,071h,09ch,052h,09eh,05bh,043h,0f5h	; 59e8
; localidad 38: En las excavaciones hechas en el interior se han descubierto instrumentos que confirman que fue una especie de hospital
	defb 014h,025h,06eh,019h,029h,089h,09eh,05bh,05ch,06dh,097h,09ah,02ah,06eh,05ah,072h	; 59f2
	defb 056h,08bh,063h,096h,05fh,066h,00ah,062h,023h,05dh,022h,00fh,063h,08bh,064h,056h	; 5a02
	defb 04ch,08dh,03fh,067h,058h,079h,09ch,05ch,099h,02eh,092h,062h,079h,099h,057h,07eh	; 5a12
	defb 05dh,009h,05bh,09ah,071h,097h,058h,08fh,033h,05eh,0f5h	; 5a22
; localidad 39: Las explanadas reciben nombre según el edificio frente al que se encuentran. Desde la del Observatorio vemos el Caracol, gran torreón
; circular dedicado a la observación de los astros
	defb 0b3h,06eh,019h,044h,062h,045h,06eh,053h,05bh,09dh,05ah,032h,035h,09dh,053h,066h	; 5a2d
	defb 098h,0e6h,091h,072h,09ah,03dh,021h,05bh,064h,006h,06fh,0dfh,05eh,079h,08ch,09ah	; 5a3d
	defb 06bh,022h,067h,08dh,062h,02bh,0bbh,05dh,09bh,061h,00eh,07dh,0b0h,09dh,08ch,063h	; 5a4d
	defb 089h,03ah,05fh,096h,064h,089h,028h,058h,072h,0bch,060h,04eh,054h,040h,047h,062h	; 5a5d
	defb 024h,05fh,053h,043h,0dfh,05bh,08dh,09ch,036h,060h,0dfh,049h,09bh,04dh,06ah,0dfh	; 5a6d
	defb 09eh,073h,011h,08ch,063h,089h,09eh,05bh,043h,07ch,069h,059h,03ch,058h,0f5h	; 5a7d
; localidad 40: El oscuro interior está dominado por una escalera helicoidal a la que se debe el sobrenombre del caracol
	defb 0bah,051h,058h,09ch,052h,064h,056h,08bh,063h,096h,05fh,07ah,023h,035h,056h,06ah	; 5a8c
	defb 04bh,05fh,07eh,05dh,09ch,05eh,063h,065h,097h,027h,04dh,090h,04fh,05eh,0dfh,065h	; 5a9c
	defb 00eh,079h,08ch,061h,049h,09dh,09ah,072h,08ch,090h,02dh,05ah,035h,09dh,053h,07dh	; 5aac
	defb 09ch,060h,04eh,054h,0f5h	; 5abc
; localidad 41: La Cúpula tiene paredes semicirculares con ventanas alargadas que permiten una mejor observación
	defb 0b3h,065h,0bch,0e6h,08fh,036h,065h,078h,04bh,060h,02fh,06dh,08ch,028h,096h,05bh	; 5ac1
	defb 08dh,09ch,036h,060h,05dh,077h,089h,067h,062h,06eh,05eh,060h,098h,06ch,08ch,079h	; 5ad1
	defb 08fh,063h,092h,033h,05ah,07eh,092h,007h,05fh,0dfh,011h,08ch,063h,089h,09eh,05bh	; 5ae1
	defb 043h,0f5h	; 5af1
; localidad 42: Aunque la maleza tropical lo ha invadido todo, se sabe que esta zona fue un antiguo vivero, orgullo de los sabios que trabajaban en el
; Observatorio. Hoy dia han vuelto a nacer, quizá provenientes de antiguas semillas, algunos arbustos de canela y vainilla, así como algunas
; plantas de tabacl y mahis
	defb 0beh,050h,08eh,057h,073h,092h,05eh,09ah,085h,065h,03ch,090h,08fh,04dh,05eh,025h	; 5af3
	defb 064h,097h,065h,056h,089h,045h,04fh,064h,08bh,01bh,090h,0d3h,066h,002h,03eh,09ah	; 5b03
	defb 079h,068h,065h,085h,05ch,065h,099h,057h,070h,062h,012h,037h,064h,01ah,089h,063h	; 5b13
	defb 090h,040h,05fh,037h,04ah,090h,07ch,069h,08ch,03eh,096h,058h,079h,03ch,03eh,09eh	; 5b23
	defb 095h,03eh,062h,06bh,072h,0b0h,09dh,08ch,063h,089h,03ah,05fh,096h,039h,0dfh,0b7h	; 5b33
	defb 090h,055h,03dh,065h,097h,062h,0dfh,089h,057h,093h,08bh,064h,065h,091h,04eh,063h	; 5b43
	defb 040h,030h,096h,085h,0eah,04bh,020h,089h,05ah,096h,06fh,08ch,071h,062h,012h,037h	; 5b53
	defb 06eh,08ch,028h,096h,04ah,059h,040h,05eh,098h,050h,069h,060h,09dh,08ah,04ch,058h	; 5b63
	defb 071h,09ch,062h,027h,065h,055h,089h,09eh,056h,096h,04ah,09eh,040h,059h,0e8h,03bh	; 5b73
	defb 035h,064h,05eh,098h,050h,06eh,044h,062h,08bh,059h,071h,08bh,03eh,04eh,051h,055h	; 5b83
	defb 092h,09eh,097h,096h,08ch,0f5h	; 5b93
; localidad 43: La explanada de las Piedras Viejas tiene en el centro una pequeña urna
	defb 0b3h,065h,019h,044h,062h,06ch,07ch,06eh,0afh,096h,02fh,08dh,06eh,0a9h,096h,007h	; 5b99
	defb 06eh,078h,06bh,072h,09ch,067h,020h,07eh,009h,08eh,057h,0e5h,065h,052h,091h,09eh	; 5ba9
	defb 0f5h	; 5bb9
; localidad 44: Del Akab D'zib o edificio de las Escrituras Oscuras sólo queda su imponente fachada cubierta de símbolos y un pequeño altar frente a ella
	defb 0bbh,09ah,051h,0beh,094h,03eh,0dfh,0bbh,0d8h,085h,00bh,0dfh,064h,09ah,03dh,021h	; 5bba
	defb 05bh,090h,07ch,06eh,0bah,01fh,08dh,033h,052h,06eh,0b0h,01fh,052h,06eh,08ch,001h	; 5bca
	defb 064h,08eh,057h,09bh,065h,041h,0dfh,096h,092h,08fh,05ch,06fh,0dfh,099h,04eh,097h	; 5bda
	defb 06ch,03bh,08ah,00fh,063h,08bh,076h,08ch,0e8h,092h,09dh,054h,069h,086h,070h,009h	; 5bea
	defb 08eh,057h,0e5h,064h,05eh,08bh,060h,0dfh,006h,06fh,0dfh,065h,09ah,04ah,09eh,0f5h	; 5bfa
; localidad 45: La última explanada del sur es la de las Doncellas, pequeño patio dominado por el edificio "de las monjas". Su parte superior se ha
; derrumbado
	defb 0b3h,065h,0e6h,093h,012h,092h,065h,019h,044h,062h,06ch,07dh,08ch,052h,0dfh,06dh	; 5c0a
	defb 00eh,07ch,06eh,0bbh,05ch,09ch,09ah,04ah,059h,0d3h,04bh,09ah,08eh,057h,0e5h,064h	; 5c1a
	defb 08fh,03ah,096h,064h,09bh,035h,056h,06ah,04bh,05fh,072h,09ah,03dh,021h,05bh,064h	; 5c2a
	defb 0ddh,09bh,061h,093h,06eh,092h,05ch,095h,059h,0ddh,02bh,0ach,08ah,04bh,060h,08bh	; 5c3a
	defb 061h,041h,08fh,063h,096h,05fh,066h,00ah,065h,09bh,063h,08dh,03fh,09dh,06ah,0f5h	; 5c4a
; localidad 46: Un ruinoso interior es todo lo que queda del elegante palacio que antaño albergó a las vírgenes del sol
	defb 0aah,091h,0dfh,08dh,08ah,056h,058h,064h,056h,08bh,063h,096h,05fh,0dfh,06dh,08bh	; 5c5a
	defb 01bh,064h,093h,090h,079h,08eh,057h,09bh,09eh,07dh,027h,09ah,098h,062h,08bh,061h	; 5c6a
	defb 08fh,05eh,09eh,05bh,090h,079h,062h,013h,0e5h,064h,05eh,09dh,063h,098h,0e7h,0dfh	; 5c7a
	defb 065h,093h,06eh,089h,0e8h,08dh,098h,05ah,05dh,07dh,08ch,054h,0f5h	; 5c8a
; localidad 47: En el inicio de la Vía Sagrada está el templo de los Tres Dinteles, copia del de Labná
	defb 014h,072h,056h,096h,05bh,090h,07ch,065h,0a9h,0e8h,065h,0ach,09eh,047h,06ch,07ah	; 5c97
	defb 072h,038h,092h,044h,090h,07ch,069h,0abh,08dh,06dh,0bbh,056h,038h,093h,05dh,040h	; 5ca7
	defb 00dh,01dh,09eh,07dh,09bh,061h,0b3h,03eh,091h,0eah,0f5h	; 5cb7
; localidad 48: El altar de Chac Mool está dominado por la estatua de su dios. En todo el lugar se percibe una sensación de energía contenida
	defb 0bah,051h,05eh,08bh,060h,071h,0bch,097h,04eh,0dfh,0b2h,090h,054h,07ah,023h,035h	; 5cc2
	defb 056h,06ah,04bh,05fh,073h,068h,03ah,08ah,076h,041h,0dfh,03dh,058h,02bh,014h,024h	; 5cd2
	defb 01bh,090h,072h,093h,08ah,098h,060h,066h,04bh,063h,05bh,09dh,09ah,07eh,08ch,05ah	; 5ce2
	defb 08ch,09eh,05bh,043h,071h,05ah,063h,098h,0e8h,065h,09ch,05ch,08bh,05ah,04fh,09eh	; 5cf2
	defb 0f5h	; 5d02
; localidad 49: La Via Sagrada, arteria principal de Chichén Itzá es todavía bastante amplia y está flanqueada por árboles de cahuchtl
	defb 0b3h,065h,0a9h,096h,065h,0ach,09eh,047h,06ch,040h,060h,08bh,063h,096h,065h,08fh	; 5d03
	defb 08dh,056h,05bh,08fh,05eh,071h,0bch,097h,04dh,097h,0e9h,091h,0dfh,0b6h,08bh,085h	; 5d13
	defb 0eah,0dfh,06dh,08bh,01bh,018h,0e8h,065h,09dh,059h,08bh,062h,08bh,061h,048h,044h	; 5d23
	defb 096h,065h,086h,07ah,0dfh,004h,062h,08eh,057h,06ch,04bh,05fh,0dfh,003h,09dh,054h	; 5d33
	defb 05dh,071h,029h,097h,08ah,02ah,08bh,093h,0f5h	; 5d43
; localidad 50: Las turbias aguas del Cenote Sagrado quedan al fondo de un profundo semicírculo arbolado. En la zona alta hay un monumento al disco solar
	defb 0b3h,06eh,08bh,052h,00fh,06eh,09eh,037h,059h,07dh,0bch,05ah,026h,061h,0ach,09eh	; 5d4c
	defb 047h,06ah,0dfh,08eh,057h,09bh,062h,0dfh,05eh,0dfh,099h,05ch,09bh,075h,050h,04bh	; 5d5c
	defb 020h,099h,050h,000h,066h,092h,04dh,0e8h,08dh,09ch,036h,064h,060h,09dh,054h,06ah	; 5d6c
	defb 02bh,014h,073h,085h,05ch,065h,05eh,08bh,065h,034h,086h,070h,092h,05ch,03fh,067h	; 5d7c
	defb 064h,05eh,0dfh,03dh,01fh,064h,08ch,054h,060h,0f5h	; 5d8c
; localidad 51: Las sucias aguas del cenote son bastante desagradables si se piensa cual ha podido ser la causa (sacrificios) de la polución
	defb 0b3h,06eh,041h,05bh,06eh,09eh,037h,059h,07dh,09ch,05ah,026h,061h,08ch,05ch,0dfh	; 5d96
	defb 09dh,059h,08bh,062h,08bh,061h,09bh,05dh,09eh,047h,06ch,09dh,093h,06dh,016h,066h	; 5da6
	defb 04bh,096h,05ah,08ch,065h,022h,05eh,00ah,065h,08fh,01bh,04fh,090h,066h,08dh,073h	; 5db6
	defb 029h,008h,065h,0d7h,08ch,04eh,08dh,096h,021h,05bh,058h,0d6h,07ch,065h,08fh,054h	; 5dc6
	defb 08ah,05bh,043h,0f5h	; 5dd6
; localidad 52: El Templo del Jaguar tiene dos pisos bien conservados y está situado al Noroeste del complejo
	defb 0bah,051h,0abh,028h,044h,090h,07dh,0b5h,09eh,037h,060h,0dfh,078h,023h,069h,01dh	; 5dda
	defb 08ch,069h,00fh,05ah,03bh,05ch,08ch,063h,089h,06ah,046h,086h,07ah,002h,033h,08ah	; 5dea
	defb 06ah,0dfh,05eh,0dfh,0b1h,05fh,090h,068h,09ah,07dh,09ch,035h,044h,007h,090h,0f5h	; 5dfa
; localidad 53: El piso inferior era un almacén profano donde se guardaban animales y ofrendas para los ritos de la zona superior
	defb 0bah,051h,01dh,08ch,064h,056h,099h,063h,096h,05fh,0dfh,063h,09eh,070h,05eh,092h	; 5e0a
	defb 04eh,0e9h,091h,04bh,020h,099h,062h,064h,09bh,05ch,049h,066h,0dfh,037h,060h,09bh	; 5e1a
	defb 03eh,062h,0dfh,062h,096h,092h,05eh,06dh,055h,090h,006h,05ah,09bh,06eh,08fh,060h	; 5e2a
	defb 065h,093h,069h,08dh,033h,058h,07ch,065h,085h,05ch,065h,041h,08fh,063h,096h,05fh	; 5e3a
	defb 0f5h	; 5e4a
; localidad 54: El misterioso recinto superior era una zona favorable a todo tipo de experiencias místicas
	defb 0bah,051h,092h,096h,04ch,063h,096h,058h,064h,053h,05bh,091h,08bh,064h,041h,08fh	; 5e4b
	defb 063h,096h,05fh,0dfh,063h,09eh,07eh,085h,05ch,065h,099h,018h,05fh,03eh,093h,061h	; 5e5b
	defb 065h,08bh,01bh,064h,012h,08fh,075h,019h,08fh,063h,096h,05ah,05bh,06eh,092h,0e8h	; 5e6b
	defb 04ch,04dh,059h,0f5h	; 5e7b
; localidad 55: El estadio del juego de la pelota o Campo de Tlachtli tiene una cancha en forma de doble T y bancadas laterales formando gradas. Al Norte hay
; un alto muro y en su árido suelo crecen algunos cactus
	defb 0bah,051h,068h,045h,096h,090h,07dh,095h,057h,098h,090h,07ch,065h,08fh,027h,026h	; 5e7f
	defb 065h,064h,0bch,048h,08fh,075h,0abh,093h,04eh,097h,08bh,00ch,0dfh,078h,07eh,09ch	; 5e8f
	defb 062h,09ch,034h,06bh,0dfh,099h,05fh,092h,076h,09bh,011h,093h,061h,0abh,0dfh,055h	; 5e9f
	defb 09dh,062h,09ch,045h,06eh,093h,03ah,063h,05eh,06dh,099h,05fh,092h,062h,09bh,064h	; 5eaf
	defb 047h,06ch,08ch,02bh,0beh,051h,0b1h,05fh,08bh,061h,034h,086h,070h,05eh,08bh,064h	; 5ebf
	defb 092h,052h,064h,086h,06bh,0dfh,041h,0dfh,003h,04fh,064h,08ch,057h,093h,064h,09ch	; 5ecf
	defb 053h,09ch,05ah,0dfh,05eh,098h,050h,069h,09ch,04eh,08bh,008h,0f5h	; 5edf
; localidad 56: 
	defb 0f5h	; 5eec

; ===== LAS LOCALIDADES: donde esta cada texto =====
DATA_localidades:
; donde empieza cada uno
	defw 0525fh,05371h,0537ch,0537dh,0537eh,0537fh,05380h,05381h	; 5eed
	defw 05382h,05383h,05384h,05385h,05386h,05387h,05388h,05389h	; 5efd
	defw 0538ah,053f1h,05461h,0549dh,054d3h,05509h,0550ah,05545h	; 5f0d
	defw 05587h,055b7h,0560ah,05652h,0569bh,056e5h,05701h,0578fh	; 5f1d
	defw 057d5h,05819h,0585bh,058b3h,058feh,059a8h,059f2h,05a2dh	; 5f2d
	defw 05a8ch,05ac1h,05af3h,05b99h,05bbah,05c0ah,05c5ah,05c97h	; 5f3d
	defw 05cc2h,05d03h,05d4ch,05d96h,05ddah,05e0ah,05e4bh,05e7fh	; 5f4d
	defw 05eech	; 5f5d
; desde 0: nada
	defb 0ffh	; 5f5f
; desde 1: nada
	defb 0ffh	; 5f60
; desde 2: nada
	defb 0ffh	; 5f61
; desde 3: nada
	defb 0ffh	; 5f62
; desde 4: nada
	defb 0ffh	; 5f63
; desde 5: nada
	defb 0ffh	; 5f64
; desde 6: nada
	defb 0ffh	; 5f65
; desde 7: nada
	defb 0ffh	; 5f66
; desde 8: nada
	defb 0ffh	; 5f67
; desde 9: nada
	defb 0ffh	; 5f68
; desde 10: nada
	defb 0ffh	; 5f69
; desde 11: nada
	defb 0ffh	; 5f6a
; desde 12: nada
	defb 0ffh	; 5f6b
; desde 13: nada
	defb 0ffh	; 5f6c
; desde 14: nada
	defb 0ffh	; 5f6d
; desde 15: nada
	defb 0ffh	; 5f6e
; desde 16: N a 17, S a 18, O a 19, E a 16
	defb 001h,011h,002h,012h,004h,013h,003h,010h,0ffh	; 5f6f
; desde 17: S a 16
	defb 002h,010h,0ffh	; 5f78
; desde 18: N a 16
	defb 001h,010h,0ffh	; 5f7b
; desde 19: E a 16, O a 20
	defb 003h,010h,004h,014h,0ffh	; 5f7e
; desde 20: N a 31, E a 19, S a 28, AR a 22, O a 22
	defb 001h,01fh,003h,013h,002h,01ch,009h,016h,004h,016h,0ffh	; 5f83
; desde 21: nada
	defb 0ffh	; 5f8e
; desde 22: N a 24, E a 20, S a 23, O a 27, AB a 22
	defb 001h,018h,003h,014h,002h,017h,004h,01bh,00ah,016h,0ffh	; 5f8f
; desde 23: E a 28, S a 34, AR a 22, N a 22
	defb 003h,01ch,002h,022h,009h,016h,001h,016h,0ffh	; 5f9a
; desde 24: N a 47, E a 31, O a 25, AR a 22, S a 22
	defb 001h,02fh,003h,01fh,004h,019h,009h,016h,002h,016h,0ffh	; 5fa3
; desde 25: E a 24, S a 27, O a 52, AB a 26
	defb 003h,018h,002h,01bh,004h,034h,00ah,01ah,0ffh	; 5fae
; desde 26: AR a 25
	defb 009h,019h,0ffh	; 5fb7
; desde 27: N a 25, AR a 22, E a 22
	defb 001h,019h,009h,016h,003h,016h,0ffh	; 5fba
; desde 28: N a 20, S a 29, O a 23
	defb 001h,014h,002h,01dh,004h,017h,0ffh	; 5fc1
; desde 29: N a 28, S a 30
	defb 001h,01ch,002h,01eh,0ffh	; 5fc8
; desde 30: N a 29
	defb 001h,01dh,0ffh	; 5fcd
; desde 31: S a 20, O a 24, AR a 32
	defb 002h,014h,004h,018h,009h,020h,0ffh	; 5fd0
; desde 32: E a 33, ENTRA a 33, AB a 31
	defb 003h,021h,00bh,021h,00ah,01fh,0ffh	; 5fd7
; desde 33: O a 32, SAL a 32
	defb 004h,020h,00ch,020h,0ffh	; 5fde
; desde 34: N a 23, S a 37, O a 35, ENTRA a 35
	defb 001h,017h,002h,025h,004h,023h,00bh,023h,0ffh	; 5fe3
; desde 35: E a 34, SAL a 34, AB a 36
	defb 003h,022h,00ch,022h,00ah,024h,0ffh	; 5fec
; desde 36: AR a 35
	defb 009h,023h,0ffh	; 5ff3
; desde 37: N a 34, S a 39, O a 38, ENTRA a 38
	defb 001h,022h,002h,027h,004h,026h,00bh,026h,0ffh	; 5ff6
; desde 38: E a 37, SAL a 37
	defb 003h,025h,00ch,025h,0ffh	; 5fff
; desde 39: N a 37, O a 40, SO a 42, S a 43, ENTRA a 40
	defb 001h,025h,004h,028h,008h,02ah,002h,02bh,00bh,028h,0ffh	; 6004
; desde 40: AR a 41, E a 39, SAL a 39
	defb 009h,029h,003h,027h,00ch,027h,0ffh	; 600f
; desde 41: AB a 40, SAL a 40
	defb 00ah,028h,00ch,028h,0ffh	; 6016
; desde 42: E a 43, NE a 39
	defb 003h,02bh,005h,027h,0ffh	; 601b
; desde 43: N a 39, E a 44, S a 45, O a 42
	defb 001h,027h,003h,02ch,002h,02dh,004h,02ah,0ffh	; 6020
; desde 44: O a 43
	defb 004h,02bh,0ffh	; 6029
; desde 45: N a 43, S a 46, ENTRA a 46
	defb 001h,02bh,002h,02eh,00bh,02eh,0ffh	; 602c
; desde 46: N a 45, SAL a 45
	defb 001h,02dh,00ch,02dh,0ffh	; 6033
; desde 47: N a 49, E a 48, S a 24, ENTRA a 48
	defb 001h,031h,003h,030h,002h,018h,00bh,030h,0ffh	; 6038
; desde 48: O a 47, SAL a 47
	defb 004h,02fh,00ch,02fh,0ffh	; 6041
; desde 49: S a 47, N a 50
	defb 002h,02fh,001h,032h,0ffh	; 6046
; desde 50: S a 49, AB a 51
	defb 002h,031h,00ah,033h,0ffh	; 604b
; desde 51: AR a 50
	defb 009h,032h,0ffh	; 6050
; desde 52: N a 55, E a 25, S a 53
	defb 001h,037h,003h,019h,002h,035h,0ffh	; 6053
; desde 53: N a 52, AR a 54
	defb 001h,034h,009h,036h,0ffh	; 605a
; desde 54: AB a 53
	defb 00ah,035h,0ffh	; 605f
; desde 55: S a 52
	defb 002h,034h,0ffh	; 6062
; desde 56: nada
	defb 0ffh	; 6065

; ===== LAS CONEXIONES: palabra y localidad =====
DATA_conexiones:
; donde empieza la de cada localidad
	defw 05f5fh,05f60h,05f61h,05f62h,05f63h,05f64h,05f65h,05f66h	; 6066
	defw 05f67h,05f68h,05f69h,05f6ah,05f6bh,05f6ch,05f6dh,05f6eh	; 6076
	defw 05f6fh,05f78h,05f7bh,05f7eh,05f83h,05f8eh,05f8fh,05f9ah	; 6086
	defw 05fa3h,05faeh,05fb7h,05fbah,05fc1h,05fc8h,05fcdh,05fd0h	; 6096
	defw 05fd7h,05fdeh,05fe3h,05fech,05ff3h,05ff6h,05fffh,06004h	; 60a6
	defw 0600fh,06016h,0601bh,06020h,06029h,0602ch,06033h,06038h	; 60b6
	defw 06041h,06046h,0604bh,06050h,06053h,0605ah,0605fh,06062h	; 60c6
	defw 06065h	; 60d6

; ===== EL NOMBRE Y EL ADJETIVO DE CADA OBJETO =====
DATA_palabras_de_objetos:
	defb 032h,0ffh	; 60d8
	defb 033h,0ffh	; 60da
	defb 034h,0ffh	; 60dc
	defb 035h,0ffh	; 60de
	defb 036h,0ffh	; 60e0
	defb 037h,0ffh	; 60e2
	defb 03ch,0ffh	; 60e4
	defb 03dh,0ffh	; 60e6
	defb 03eh,0ffh	; 60e8
	defb 03fh,0ffh	; 60ea
	defb 040h,0ffh	; 60ec
	defb 041h,0ffh	; 60ee
	defb 042h,0ffh	; 60f0
	defb 043h,0ffh	; 60f2
	defb 044h,039h	; 60f4
	defb 045h,03ah	; 60f6
	defb 046h,0ffh	; 60f8
	defb 047h,0ffh	; 60fa
	defb 048h,0ffh	; 60fc
	defb 049h,0ffh	; 60fe
	defb 04ah,0ffh	; 6100
	defb 04bh,0ffh	; 6102
	defb 04ch,0ffh	; 6104
	defb 079h,0ffh	; 6106
	defb 04dh,0ffh	; 6108
	defb 04eh,0ffh	; 610a
	defb 04fh,0ffh	; 610c
	defb 050h,0ffh	; 610e
	defb 051h,032h	; 6110
	defb 051h,033h	; 6112
	defb 051h,034h	; 6114
	defb 052h,0ffh	; 6116
	defb 051h,035h	; 6118
	defb 053h,0ffh	; 611a
	defb 054h,0ffh	; 611c
	defb 055h,0ffh	; 611e
	defb 056h,0ffh	; 6120
	defb 057h,0ffh	; 6122
	defb 058h,0ffh	; 6124
	defb 059h,0ffh	; 6126
	defb 05ah,0ffh	; 6128
	defb 07ah,0ffh	; 612a
	defb 06eh,0ffh	; 612c
	defb 05ch,0ffh	; 612e
	defb 05dh,0ffh	; 6130
	defb 05eh,0ffh	; 6132
	defb 05fh,0ffh	; 6134
	defb 060h,0ffh	; 6136
	defb 061h,0ffh	; 6138
	defb 061h,03bh	; 613a
	defb 062h,0ffh	; 613c
	defb 063h,0ffh	; 613e
	defb 064h,0ffh	; 6140
	defb 065h,0ffh	; 6142
	defb 065h,0ffh	; 6144
	defb 032h,03bh	; 6146
	defb 066h,0ffh	; 6148
	defb 067h,0ffh	; 614a
	defb 068h,0ffh	; 614c
	defb 069h,0ffh	; 614e
	defb 06ah,0ffh	; 6150
	defb 06bh,0ffh	; 6152
	defb 06ch,0ffh	; 6154
	defb 06fh,0ffh	; 6156
	defb 06fh,0ffh	; 6158
	defb 070h,0ffh	; 615a
	defb 078h,0ffh	; 615c
	defb 06dh,0ffh	; 615e
	defb 071h,036h	; 6160
	defb 071h,037h	; 6162
	defb 076h,0ffh	; 6164
	defb 077h,0ffh	; 6166
	defb 075h,0ffh	; 6168

; ===== LO QUE PESA: bit 6, guarda cosas; bit 7, se puede poner =====
DATA_pesos:
	defb 001h,07ch,07ch,041h,07ch,07ch,041h,041h,041h,041h,041h,041h,001h,001h,001h,001h	; 616a
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,081h,001h,001h,001h,001h	; 617a
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 618a
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 619a
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h	; 61aa

; ===== LAS DIECISEIS CLASES DE CADA OBJETO, que pone el autor y mira HASAT (solo en la version 2) =====
DATA_clases_de_objetos:
; 0: la 6
; 1: la 3, la 14, la 15
; 2: la 12, la 13, la 15
; 3: la 2, la 3, la 12, la 14
; 4: la 2, la 13, la 15
; 5: la 2, la 3, la 13, la 15
; 6: la 2, la 5, la 13, la 14
; 7: la 2, la 3, la 5, la 13, la 14
; 8: la 2, la 5, la 13, la 14
; 9: la 2, la 5, la 13, la 14
; 10: la 2, la 5, la 13, la 14
; 11: la 3, la 5, la 13
; 12: la 5
; 13: la 5
; 14: la 3, la 5, la 12
; 15: la 3, la 5, la 12
; 16: la 5
; 17: la 3, la 6, la 13
; 18: la 3, la 6, la 13
; 19: la 6, la 13
; 20: la 6, la 13
; 21: la 6
; 22: la 3, la 6, la 13
; 23: la 3, la 6, la 13
; 24: la 3, la 6
; 25: la 3, la 6, la 13
; 26: la 3, la 6, la 7
; 27: la 3, la 6, la 13
; 28: la 6, la 13
; 29: la 6, la 13
; 30: la 6, la 13
; 31: la 3, la 6, la 13
; 32: la 6, la 13
; 33: la 3, la 6, la 11, la 13
; 34: la 3, la 6, la 11, la 13
; 35: la 3, la 6, la 11, la 13
; 36: la 3, la 6, la 11, la 13
; 37: la 6, la 11, la 13
; 38: la 3, la 6, la 9
; 39: la 0, la 6, la 9, la 10
; 40: la 0, la 6, la 9, la 10
; 41: la 0, la 3, la 6
; 42: la 0, la 3, la 6
; 43: la 6, la 13
; 44: la 3, la 13
; 45: la 3, la 6, la 13
; 46: la 3, la 13
; 47: la 3, la 6, la 13
; 48: la 6, la 9, la 10
; 49: la 6
; 50: la 3, la 6
; 51: la 13
; 52: la 6
; 53: la 6
; 54: la 6
; 55: la 6
; 56: la 3, la 13
; 57: la 13
; 58: la 6, la 13
; 59: la 6, la 9, la 10
; 60: la 13
; 61: la 6, la 13
; 62: la 0, la 1, la 4
; 63: la 0, la 4
; 64: la 0, la 1, la 4
; 65: la 0, la 4
; 66: la 0, la 4
; 67: la 0, la 3, la 4
; 68: la 0, la 1, la 4
; 69: la 0, la 1, la 4
; 70: la 0, la 3, la 4, la 9
; 71: la 0, la 1, la 4
; 72: la 0, la 4
	defb 040h,000h	; 61b3
	defb 008h,0c0h	; 61b5
	defb 000h,0b0h	; 61b7
	defb 00ch,050h	; 61b9
	defb 004h,0a0h	; 61bb
	defb 00ch,0a0h	; 61bd
	defb 024h,060h	; 61bf
	defb 02ch,060h	; 61c1
	defb 024h,060h	; 61c3
	defb 024h,060h	; 61c5
	defb 024h,060h	; 61c7
	defb 028h,020h	; 61c9
	defb 020h,000h	; 61cb
	defb 020h,000h	; 61cd
	defb 028h,010h	; 61cf
	defb 028h,010h	; 61d1
	defb 020h,000h	; 61d3
	defb 048h,020h	; 61d5
	defb 048h,020h	; 61d7
	defb 040h,020h	; 61d9
	defb 040h,020h	; 61db
	defb 040h,000h	; 61dd
	defb 048h,020h	; 61df
	defb 048h,020h	; 61e1
	defb 048h,000h	; 61e3
	defb 048h,020h	; 61e5
	defb 0c8h,000h	; 61e7
	defb 048h,020h	; 61e9
	defb 040h,020h	; 61eb
	defb 040h,020h	; 61ed
	defb 040h,020h	; 61ef
	defb 048h,020h	; 61f1
	defb 040h,020h	; 61f3
	defb 048h,028h	; 61f5
	defb 048h,028h	; 61f7
	defb 048h,028h	; 61f9
	defb 048h,028h	; 61fb
	defb 040h,028h	; 61fd
	defb 048h,002h	; 61ff
	defb 041h,006h	; 6201
	defb 041h,006h	; 6203
	defb 049h,000h	; 6205
	defb 049h,000h	; 6207
	defb 040h,020h	; 6209
	defb 008h,020h	; 620b
	defb 048h,020h	; 620d
	defb 008h,020h	; 620f
	defb 048h,020h	; 6211
	defb 040h,006h	; 6213
	defb 040h,000h	; 6215
	defb 048h,000h	; 6217
	defb 000h,020h	; 6219
	defb 040h,000h	; 621b
	defb 040h,000h	; 621d
	defb 040h,000h	; 621f
	defb 040h,000h	; 6221
	defb 008h,020h	; 6223
	defb 000h,020h	; 6225
	defb 040h,020h	; 6227
	defb 040h,006h	; 6229
	defb 000h,020h	; 622b
	defb 040h,020h	; 622d
	defb 013h,000h	; 622f
	defb 011h,000h	; 6231
	defb 013h,000h	; 6233
	defb 011h,000h	; 6235
	defb 011h,000h	; 6237
	defb 019h,000h	; 6239
	defb 013h,000h	; 623b
	defb 013h,000h	; 623d
	defb 019h,002h	; 623f
	defb 013h,000h	; 6241
	defb 011h,000h	; 6243

; ===== DONDE EMPIEZA CADA OBJETO: 252 en ninguna parte, 253 puesto, 254 encima =====
DATA_donde_empiezan:
; 0 una borla encendida: en ninguna parte
; 1 un cuenco del Chac Mool: 48
; 2 una bancada: en ninguna parte
; 3 un cilindro de madera: en ninguna parte
; 4 una urna: 43
; 5 un altar: 44
; 6 una vasija: 46
; 7 un cazo: 54
; 8 una escudilla: 33
; 9 una cazuela: 28
; 10 una jarra: 52
; 11 un plato: 16
; 12 el cenote: en ninguna parte
; 13 el cenote: en ninguna parte
; 14 un panal abandonado: 19
; 15 un panal nuevo: 56
; 16 una calabaza: 42
; 17 un frasco: en ninguna parte
; 18 un tarro: 56
; 19 una ampolla: en ninguna parte
; 20 una araña tallada: 56
; 21 una vaina de guama: en ninguna parte
; 22 un prisma de metal: en ninguna parte
; 23 un observador: en ninguna parte
; 24 un trozo de cristal: 56
; 25 un trozo de cuarzo: en ninguna parte
; 26 un códice: 3
; 27 un anillo: en ninguna parte
; 28 una piedra marrón: en ninguna parte
; 29 una piedra roja: en ninguna parte
; 30 una piedra amarillenta: en ninguna parte
; 31 un trozo de carbón: en ninguna parte
; 32 una piedra verde: en ninguna parte
; 33 un ónice: en ninguna parte
; 34 un rubí: en ninguna parte
; 35 un zafiro: en ninguna parte
; 36 un brillante: en ninguna parte
; 37 una esmeralda: en ninguna parte
; 38 un fruto de cacao: en ninguna parte
; 39 una rama de canela: en ninguna parte
; 40 un fruto de vainilla: en ninguna parte
; 41 una flor de peyotl: en ninguna parte
; 42 un botón de mescal: en ninguna parte
; 43 una lanceta: 32
; 44 un pectoral real: 2
; 45 un escoplo: 54
; 46 un mazo: 33
; 47 un cuchillo: 56
; 48 una hoja de tabaco: en ninguna parte
; 49 una hoja seca de tabaco: en ninguna parte
; 50 un cigarro: en ninguna parte
; 51 una pipa: en ninguna parte
; 52 una corteza de belché: en ninguna parte
; 53 una rosa: 49
; 54 una rosa de piedra: en ninguna parte
; 55 una borla de algodón: en ninguna parte
; 56 un sol de oro: 41
; 57 una manta: 38
; 58 una serpiente de jade: 41
; 59 una mazorca de maíz: en ninguna parte
; 60 una pelota: en ninguna parte
; 61 una llave: en ninguna parte
; 62 líquido de guama: en ninguna parte
; 63 agua limpia: en ninguna parte
; 64 agua sucia: en ninguna parte
; 65 miel: en ninguna parte
; 66 aguamiel: en ninguna parte
; 67 chocolate caliente: en ninguna parte
; 68 resina de copal: en ninguna parte
; 69 resina de caucho: en ninguna parte
; 70 bebida de belché: en ninguna parte
; 71 sustancia viscosa: en ninguna parte
; 72 chicha: en ninguna parte
	defb 0fch,030h,0fch,0fch,02bh,02ch,02eh,036h,021h,01ch,034h,010h,0fch,0fch,013h,038h	; 6245
	defb 02ah,0fch,038h,0fch,038h,0fch,0fch,0fch,038h,0fch,003h,0fch,0fch,0fch,0fch,0fch	; 6255
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,020h,002h,036h,021h,038h	; 6265
	defb 0fch,0fch,0fch,0fch,0fch,031h,0fch,0fch,029h,026h,029h,0fch,0fch,0fch,0fch,0fch	; 6275
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0ffh	; 6285
; 0, _ _: AT 0; WINDOW 1; WINAT 0,0; WINSIZE 31,100; CLS; WINSIZE 31,53; CENTRE; DESC 0; ANYKEY; CLS; PROCESS 2; GOTO 16; RESTART
	defb 000h,000h,04eh,001h,052h,000h,000h,06bh,01fh,064h,01dh,06bh,01fh,035h,06dh,013h	; 628f
	defb 000h,018h,01dh,04bh,002h,025h,010h,075h,0ffh	; 629f
; 0, _ _: ATGT 55; MES 0
	defb 002h,037h,04dh,000h,0ffh	; 62a8
; 0, _ _: AT 1; ZERO 253; PICTURE 75; CLEAR 8; PROCESS 13; WINDOW 1
	defb 000h,001h,00bh,0fdh,054h,04bh,030h,008h,04bh,00dh,04eh,001h,0ffh	; 62ad
; 0, _ _: AT 1; DESC 1; END
	defb 000h,001h,013h,001h,015h,0ffh	; 62ba
; 0, _ _: COPYFF 38,2; ZERO 253; PROCESS 35; NOTZERO 2; NOTSAME 2,8; PICTURE @2; PROCESS 13; WINDOW 0; DISPLAY @28; COPYFF 2,8; SKIP 1
	defb 07dh,026h,002h,00bh,0fdh,04bh,023h,00ch,002h,050h,002h,008h,0d4h,002h,04bh,00dh	; 62c0
	defb 04eh,000h,09ch,01ch,07dh,002h,008h,074h,001h,0ffh	; 62d0
; 0, _ _: NOTZERO 8; NOTSAME 2,8; PROCESS 14; PROCESS 15
	defb 00ch,008h,050h,002h,008h,04bh,00eh,04bh,00fh,0ffh	; 62da
; 0, _ _: WINDOW 5; CLS; WINDOW 3; PRINTAT 0,0; TAB 0
	defb 04eh,005h,01dh,04eh,003h,063h,000h,000h,076h,000h,0ffh	; 62e4
; 0, _ _: LET 2,138; ADD 38,2; SYSMESS @2; SYSMESS 65
	defb 033h,002h,08ah,047h,026h,002h,0b6h,002h,036h,041h,0ffh	; 62ef
; 0, _ _: CLEAR 9; WINDOW 1; NOTZERO 238; CLEAR 238; MES 159
	defb 030h,009h,04eh,001h,00ch,0eeh,030h,0eeh,04dh,09fh,0ffh	; 62fa
; 0, _ _: ZERO 28; DESC @38
	defb 00bh,01ch,093h,026h,0ffh	; 6305
; 0, _ _: PROCESS 24
	defb 04bh,018h,0ffh	; 630a
; 0, _ _: PROCESS 1
	defb 04bh,001h,0ffh	; 630d

; ----- proceso 0: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_0:
; _ _
	defb 0ffh,0ffh,08fh,062h	; 6310
; _ _
	defb 0ffh,0ffh,0a8h,062h	; 6314
; _ _
	defb 0ffh,0ffh,0adh,062h	; 6318
; _ _
	defb 0ffh,0ffh,0bah,062h	; 631c
; _ _
	defb 0ffh,0ffh,0c0h,062h	; 6320
; _ _
	defb 0ffh,0ffh,0dah,062h	; 6324
; _ _
	defb 0ffh,0ffh,0e4h,062h	; 6328
; _ _
	defb 0ffh,0ffh,0efh,062h	; 632c
; _ _
	defb 0ffh,0ffh,0fah,062h	; 6330
; _ _
	defb 0ffh,0ffh,005h,063h	; 6334
; _ _
	defb 0ffh,0ffh,00ah,063h	; 6338
; _ _
	defb 0ffh,0ffh,00dh,063h	; 633c
; fin del proceso 0
	defb 000h,000h	; 6340
; 1, _ _: PROCESS 3; NOTEQ 232,255; MINUS 232,1; EQ 232,1; MESSAGE 201; GOTO 1; SET 9; RESTART
	defb 04bh,003h,04fh,0e8h,0ffh,032h,0e8h,001h,00dh,0e8h,001h,026h,0c9h,025h,001h,02fh	; 6342
	defb 009h,075h,0ffh	; 6352
; 1, _ _: EQ 232,7; MESSAGE 199
	defb 00dh,0e8h,007h,026h,0c7h,0ffh	; 6355
; 1, _ _: NOTZERO 232; EQ 232,3; MESSAGE 200
	defb 00ch,0e8h,00dh,0e8h,003h,026h,0c8h,0ffh	; 635b
; 1, _ _: PROCESS 25
	defb 04bh,019h,0ffh	; 6363
; 1, _ _: PARSE 0; SYSMESS 6; REDO
	defb 049h,000h,036h,006h,06ch,0ffh	; 6366
; 1, _ _: NOUN2 251; LT 34,250; EQ 12,255; COPYFF 11,12; COPYFF 13,14
	defb 045h,0fbh,00fh,022h,0fah,00dh,00ch,0ffh,07dh,00bh,00ch,07dh,00dh,00eh,0ffh	; 636c
; 1, _ _: NOUN2 251; LT 34,250; COPYFF 34,11; SYNONYM 255,251
	defb 045h,0fbh,00fh,022h,0fah,07dh,022h,00bh,024h,0ffh,0fbh,0ffh	; 637b
; 1, _ _: NOUN2 251; LT 45,250; COPYFF 45,14
	defb 045h,0fbh,00fh,02dh,0fah,07dh,02dh,00eh,0ffh	; 6387
; 1, _ P: LT 33,250; COPYFF 33,10
	defb 00fh,021h,0fah,07dh,021h,00ah,0ffh	; 6390
; 1, _ P: LT 35,250; COPYFF 35,13
	defb 00fh,023h,0fah,07dh,023h,00dh,0ffh	; 6397
; 1, _ P: LT 44,250; COPYFF 44,12; LT 45,250; COPYFF 45,14
	defb 00fh,02ch,0fah,07dh,02ch,00ch,00fh,02dh,0fah,07dh,02dh,00eh,0ffh	; 639e
; 1, _ P: SYNONYM 250,255; SET 34
	defb 024h,0fah,0ffh,02fh,022h,0ffh	; 63ab
; 1, V _: EQ 34,255; COPYFF 11,34; COPYFF 13,35; COPYFF 12,44; COPYFF 14,45
	defb 00dh,022h,0ffh,07dh,00bh,022h,07dh,00dh,023h,07dh,00ch,02ch,07dh,00eh,02dh,0ffh	; 63b1
; 1, V _: EQ 43,255; COPYFF 16,43
	defb 00dh,02bh,0ffh,07dh,010h,02bh,0ffh	; 63c1
; 1, V _: COPYFF 10,33; EQ 36,255; COPYFF 15,36
	defb 07dh,00ah,021h,00dh,024h,0ffh,07dh,00fh,024h,0ffh	; 63c8
; 1, _ _: COPYFF 33,10; COPYFF 34,11; COPYFF 44,12; COPYFF 35,13; COPYFF 45,14; COPYFF 36,15; COPYFF 43,16
	defb 07dh,021h,00ah,07dh,022h,00bh,07dh,02ch,00ch,07dh,023h,00dh,07dh,02dh,00eh,07dh	; 63d2
	defb 024h,00fh,07dh,02bh,010h,0ffh	; 63e2
; 1, _ _: EQ 31,255; PLUS 32,1; CLEAR 31; SKIP 1
	defb 00dh,01fh,0ffh,031h,020h,001h,030h,01fh,074h,001h,0ffh	; 63e8
; 1, _ _: PLUS 31,1
	defb 031h,01fh,001h,0ffh	; 63f3
; 1, _ LáTEX: LET 34,113; LET 35,55
	defb 033h,022h,071h,033h,023h,037h,0ffh	; 63f7
; 1, _ _: EQ 44,123; LET 44,113; LET 45,55
	defb 00dh,02ch,07bh,033h,02ch,071h,033h,02dh,037h,0ffh	; 63fe
; 1, _ CORTE: NOUN2 118; SET 44
	defb 045h,076h,02fh,02ch,0ffh	; 6408
; 1, EX _: PREP 3; SYNONYM 42,255
	defb 044h,003h,024h,02ah,0ffh,0ffh	; 640d
; 1, DESCR VENTA: GT 44,8; SYSMESS 112; REDO
	defb 00eh,02ch,008h,036h,070h,06ch,0ffh	; 6413
; 1, DESCR VENTA: SYNONYM 44,173
	defb 024h,02ch,0adh,0ffh	; 641a
; 1, DESCR _: NOUN2 121; LT 34,9; COPYFF 34,44; LET 43,3; SYNONYM 42,121
	defb 045h,079h,00fh,022h,009h,07dh,022h,02ch,033h,02bh,003h,024h,02ah,079h,0ffh	; 641e
; 1, DESCR _: AT 41; LT 34,9; COPYFF 34,44; LET 43,3; SYNONYM 44,173
	defb 000h,029h,00fh,022h,009h,07dh,022h,02ch,033h,02bh,003h,024h,02ch,0adh,0ffh	; 642d
; 1, DESCR _: NOTEQ 44,255; GT 44,8; PREP 3; COPYFF 44,34; SET 44
	defb 04fh,02ch,0ffh,00eh,02ch,008h,044h,003h,07dh,02ch,022h,02fh,02ch,0ffh	; 643c
; 1, DESCR _: NOTEQ 34,255; PREP 255; SYNONYM 44,255
	defb 04fh,022h,0ffh,044h,0ffh,024h,02ch,0ffh,0ffh	; 644a
; 1, RS _: SYNONYM 85,176
	defb 024h,055h,0b0h,0ffh	; 6453
; 1, LR _: SYNONYM 86,176
	defb 024h,056h,0b0h,0ffh	; 6457
; 1, AGARR _: PREP 4; SYNONYM 74,255
	defb 044h,004h,024h,04ah,0ffh,0ffh	; 645b
; 1, SACA _: NOUN2 255; SYNONYM 75,255
	defb 045h,0ffh,024h,04bh,0ffh,0ffh	; 6461
; 1, DEJA _: PREP 2; SYNONYM 73,255
	defb 044h,002h,024h,049h,0ffh,0ffh	; 6467
; 1, WOHO _: SYSMESS 78; REDO
	defb 036h,04eh,06ch,0ffh	; 646d
; 1, _ GUAMA: LET 34,75; ABSENT 21; SETCO 21; PROCESS 16; ISNDONE; LET 34,108
	defb 033h,022h,04bh,005h,015h,038h,015h,04bh,010h,073h,033h,022h,06ch,0ffh	; 6471
; 1, _ _: EQ 44,175; LET 44,75; ABSENT 21; SETCO 21; PROCESS 16; ISNDONE; LET 44,108
	defb 00dh,02ch,0afh,033h,02ch,04bh,005h,015h,038h,015h,04bh,010h,073h,033h,02ch,06ch	; 647f
	defb 0ffh	; 648f
; 1, _ GUAMO: AT 17; SYNONYM 255,140
	defb 000h,011h,024h,0ffh,08ch,0ffh	; 6490
; 1, ARROJ _: NOTAT 25; SYNONYM 76,255
	defb 001h,019h,024h,04ch,0ffh,0ffh	; 6496
; 1, EX MARCO: AT 16; SYNONYM 44,145
	defb 000h,010h,024h,02ch,091h,0ffh	; 649c
; 1, PON MANTA: NOUN2 141; COPYFF 34,44; SYNONYM 57,141
	defb 045h,08dh,07dh,022h,02ch,024h,039h,08dh,0ffh	; 64a2
; 1, CUBRE DISCO: NOUN2 255; LET 44,103
	defb 045h,0ffh,033h,02ch,067h,0ffh	; 64ab
; 1, DESCU DISCO: SYNONYM 75,103
	defb 024h,04bh,067h,0ffh	; 64b1
; 1, PON _: WHATO; HASAT 4; NOTEQ 44,255; COPYFF 34,2; COPYFF 35,3; COPYFF 44,34; COPYFF 45,35; COPYFF 2,44; COPYFF 3,45; SYNONYM 55,255
	defb 064h,03ah,004h,04fh,02ch,0ffh,07dh,022h,002h,07dh,023h,003h,07dh,02ch,022h,07dh	; 64b5
	defb 02dh,023h,07dh,002h,02ch,07dh,003h,02dh,024h,037h,0ffh,0ffh	; 64c5
; 1, VACIA ACEIT: SYNONYM 54,71
	defb 024h,036h,047h,0ffh	; 64d1
; 1, VACIA FRASC: SYNONYM 56,114
	defb 024h,038h,072h,0ffh	; 64d5
; 1, PON ACEIT: SYNONYM 56,114
	defb 024h,038h,072h,0ffh	; 64d9
; 1, VACIA DISOL: SYNONYM 54,72
	defb 024h,036h,048h,0ffh	; 64dd
; 1, VACIA TARRO: SYNONYM 56,115
	defb 024h,038h,073h,0ffh	; 64e1
; 1, PON DISOL: SYNONYM 56,115
	defb 024h,038h,073h,0ffh	; 64e5
; 1, ECHA DISOL: NOUN2 165; AT 55; PRESENT 2; EQ 218,255; LET 44,52
	defb 045h,0a5h,000h,037h,004h,002h,00dh,0dah,0ffh,033h,02ch,034h,0ffh	; 64e9
; 1, ECHA DISOL: NOUN2 165; LET 44,53
	defb 045h,0a5h,033h,02ch,035h,0ffh	; 64f6
; 1, PURIF CUCHI: COPYFF 34,44; SYNONYM 56,114
	defb 07dh,022h,02ch,024h,038h,072h,0ffh	; 64fc
; 1, ECHA _: WHATO; HASAT 4; SYNONYM 54,255
	defb 064h,03ah,004h,024h,036h,0ffh,0ffh	; 6503
; 1, ROMPE AMPOL: SYNONYM 90,73
	defb 024h,05ah,049h,0ffh	; 650a
; 1, HACER HOJA: SYNONYM 87,98
	defb 024h,057h,062h,0ffh	; 650e
; 1, FúMAT CIGAR: SYNONYM 93,98
	defb 024h,05dh,062h,0ffh	; 6512
; 1, ARRAN CORTE: SYNONYM 75,100
	defb 024h,04bh,064h,0ffh	; 6516
; 1, PICA VETA: SYNONYM 59,145
	defb 024h,03bh,091h,0ffh	; 651a
; 1, PON LíQUI: NOUN2 255; SYNONYM 68,108
	defb 045h,0ffh,024h,044h,06ch,0ffh	; 651e
; 1, EMPUJ LOSA: SYNONYM 90,161
	defb 024h,05ah,0a1h,0ffh	; 6524
; 1, EMPUJ _: GT 34,150; LT 34,161; SYNONYM 90,161
	defb 00eh,022h,096h,00fh,022h,0a1h,024h,05ah,0a1h,0ffh	; 6528
; 1, CERRA _: GT 34,150; LT 34,161; GT 44,150; LT 44,161; MINUS 34,151; MINUS 44,151; SAME 34,212; SAME 44,213; SYNONYM 90,161
	defb 00eh,022h,096h,00fh,022h,0a1h,00eh,02ch,096h,00fh,02ch,0a1h,032h,022h,097h,032h	; 6532
	defb 02ch,097h,04ch,022h,0d4h,04ch,02ch,0d5h,024h,05ah,0a1h,0ffh	; 6542
; 1, CERRA PANAL: SYSMESS 8; REDO
	defb 036h,008h,06ch,0ffh	; 654e
; 1, _ PANAL: LET 4,34; LET 5,35; PROCESS 28
	defb 033h,004h,022h,033h,005h,023h,04bh,01ch,0ffh	; 6552
; 1, _ _: NOUN2 68; LET 4,44; LET 5,45; PROCESS 28
	defb 045h,044h,033h,004h,02ch,033h,005h,02dh,04bh,01ch,0ffh	; 655b
; 1, _ BORLA: ISAT 0,252; LET 35,59
	defb 037h,000h,0fch,033h,023h,03bh,0ffh	; 6566
; 1, _ _: NOUN2 50; ISAT 0,252; LET 45,59
	defb 045h,032h,037h,000h,0fch,033h,02dh,03bh,0ffh	; 656d
; 1, _ HOJA: ISNOTAT 49,252; LET 35,59
	defb 058h,031h,0fch,033h,023h,03bh,0ffh	; 6576
; 1, _ _: NOUN2 97; ISNOTAT 49,252; LET 45,59
	defb 045h,061h,058h,031h,0fch,033h,02dh,03bh,0ffh	; 657d
; 1, TOCA ROSA: NOUN2 162; COPYFF 34,44; SYNONYM 61,162
	defb 045h,0a2h,07dh,022h,02ch,024h,03dh,0a2h,0ffh	; 6586
; 1, PON _: PREP 2; SYNONYM 73,255
	defb 044h,002h,024h,049h,0ffh,0ffh	; 658f
; 1, _ _: WHATO
	defb 064h,0ffh	; 6595
; 1, _ _: PROCESS 23; ISDONE; REDO
	defb 04bh,017h,072h,06ch,0ffh	; 6597
; 1, _ _: COPYFF 38,2; MOVE 2; PROCESS 26; ISNDONE; COPYFF 2,38; RESTART
	defb 07dh,026h,002h,06ah,002h,04bh,01ah,073h,07dh,002h,026h,075h,0ffh	; 659c
; 1, _ _: NEWTEXT; GT 33,12; SYSMESS 8; REDO
	defb 05ch,00eh,021h,00ch,036h,008h,06ch,0ffh	; 65a9
; 1, _ _: SYSMESS 7; LT 33,9; SYSMESS 3
	defb 036h,007h,00fh,021h,009h,036h,003h,0ffh	; 65b1
; 1, _ _: COPYFF 33,2; PLUS 2,141; SYSMESS @2; SYSMESS 48; PROCESS 4; REDO
	defb 07dh,021h,002h,031h,002h,08dh,0b6h,002h,036h,030h,04bh,004h,06ch,0ffh	; 65b9

; ----- proceso 1: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_1:
; _ _
	defb 0ffh,0ffh,042h,063h	; 65c7
; _ _
	defb 0ffh,0ffh,055h,063h	; 65cb
; _ _
	defb 0ffh,0ffh,05bh,063h	; 65cf
; _ _
	defb 0ffh,0ffh,063h,063h	; 65d3
; _ _
	defb 0ffh,0ffh,066h,063h	; 65d7
; _ _
	defb 0ffh,0ffh,06ch,063h	; 65db
; _ _
	defb 0ffh,0ffh,07bh,063h	; 65df
; _ _
	defb 0ffh,0ffh,087h,063h	; 65e3
; _ P
	defb 0ffh,0fbh,090h,063h	; 65e7
; _ P
	defb 0ffh,0fbh,097h,063h	; 65eb
; _ P
	defb 0ffh,0fbh,09eh,063h	; 65ef
; _ P
	defb 0ffh,0fbh,0abh,063h	; 65f3
; V _
	defb 0fah,0ffh,0b1h,063h	; 65f7
; V _
	defb 0fah,0ffh,0c1h,063h	; 65fb
; V _
	defb 0fah,0ffh,0c8h,063h	; 65ff
; _ _
	defb 0ffh,0ffh,0d2h,063h	; 6603
; _ _
	defb 0ffh,0ffh,0e8h,063h	; 6607
; _ _
	defb 0ffh,0ffh,0f3h,063h	; 660b
; _ LáTEX
	defb 0ffh,07bh,0f7h,063h	; 660f
; _ _
	defb 0ffh,0ffh,0feh,063h	; 6613
; _ CORTE
	defb 0ffh,064h,008h,064h	; 6617
; EX _
	defb 02ch,0ffh,00dh,064h	; 661b
; DESCR VENTA
	defb 02ah,0adh,013h,064h	; 661f
; DESCR VENTA
	defb 02ah,0adh,01ah,064h	; 6623
; DESCR _
	defb 02ah,0ffh,01eh,064h	; 6627
; DESCR _
	defb 02ah,0ffh,02dh,064h	; 662b
; DESCR _
	defb 02ah,0ffh,03ch,064h	; 662f
; DESCR _
	defb 02ah,0ffh,04ah,064h	; 6633
; RS _
	defb 033h,0ffh,053h,064h	; 6637
; LR _
	defb 034h,0ffh,057h,064h	; 663b
; AGARR _
	defb 04bh,0ffh,05bh,064h	; 663f
; SACA _
	defb 04ah,0ffh,061h,064h	; 6643
; DEJA _
	defb 04ch,0ffh,067h,064h	; 6647
; WOHO _
	defb 030h,0ffh,06dh,064h	; 664b
; _ GUAMA
	defb 0ffh,0afh,071h,064h	; 664f
; _ _
	defb 0ffh,0ffh,07fh,064h	; 6653
; _ GUAMO
	defb 0ffh,0a4h,090h,064h	; 6657
; ARROJ _
	defb 04dh,0ffh,096h,064h	; 665b
; EX MARCO
	defb 02ch,0b1h,09ch,064h	; 665f
; PON MANTA
	defb 047h,067h,0a2h,064h	; 6663
; CUBRE DISCO
	defb 039h,08dh,0abh,064h	; 6667
; DESCU DISCO
	defb 03ah,08dh,0b1h,064h	; 666b
; PON _
	defb 047h,0ffh,0b5h,064h	; 666f
; VACIA ACEIT
	defb 036h,072h,0d1h,064h	; 6673
; VACIA FRASC
	defb 036h,047h,0d5h,064h	; 6677
; PON ACEIT
	defb 047h,072h,0d9h,064h	; 667b
; VACIA DISOL
	defb 036h,073h,0ddh,064h	; 667f
; VACIA TARRO
	defb 036h,048h,0e1h,064h	; 6683
; PON DISOL
	defb 047h,073h,0e5h,064h	; 6687
; ECHA DISOL
	defb 038h,073h,0e9h,064h	; 668b
; ECHA DISOL
	defb 038h,073h,0f6h,064h	; 668f
; PURIF CUCHI
	defb 05ch,060h,0fch,064h	; 6693
; ECHA _
	defb 038h,0ffh,003h,065h	; 6697
; ROMPE AMPOL
	defb 053h,049h,00ah,065h	; 669b
; HACER HOJA
	defb 057h,061h,00eh,065h	; 669f
; FúMAT CIGAR
	defb 03eh,062h,012h,065h	; 66a3
; ARRAN CORTE
	defb 040h,064h,016h,065h	; 66a7
; PICA VETA
	defb 03bh,0aah,01ah,065h	; 66ab
; PON LíQUI
	defb 047h,06ch,01eh,065h	; 66af
; EMPUJ LOSA
	defb 051h,0a1h,024h,065h	; 66b3
; EMPUJ _
	defb 051h,0ffh,028h,065h	; 66b7
; CERRA _
	defb 05bh,0ffh,032h,065h	; 66bb
; CERRA PANAL
	defb 05bh,044h,04eh,065h	; 66bf
; _ PANAL
	defb 0ffh,044h,052h,065h	; 66c3
; _ _
	defb 0ffh,0ffh,05bh,065h	; 66c7
; _ BORLA
	defb 0ffh,032h,066h,065h	; 66cb
; _ _
	defb 0ffh,0ffh,06dh,065h	; 66cf
; _ HOJA
	defb 0ffh,061h,076h,065h	; 66d3
; _ _
	defb 0ffh,0ffh,07dh,065h	; 66d7
; TOCA ROSA
	defb 03dh,065h,086h,065h	; 66db
; PON _
	defb 047h,0ffh,08fh,065h	; 66df
; _ _
	defb 0ffh,0ffh,095h,065h	; 66e3
; _ _
	defb 0ffh,0ffh,097h,065h	; 66e7
; _ _
	defb 0ffh,0ffh,09ch,065h	; 66eb
; _ _
	defb 0ffh,0ffh,0a9h,065h	; 66ef
; _ _
	defb 0ffh,0ffh,0b1h,065h	; 66f3
; _ _
	defb 0ffh,0ffh,0b9h,065h	; 66f7
; fin del proceso 1
	defb 000h,000h	; 66fb
; 2, _ _: WINDOW 2; WINAT 1,1; WINSIZE 14,40; WINDOW 5; WINAT 0,0; WINSIZE 1,28; WINDOW 3; WINAT 0,0; WINSIZE 1,127; MODE 2; PROCESS 15
	defb 04eh,002h,052h,001h,001h,06bh,00eh,028h,04eh,005h,052h,000h,000h,06bh,001h,01ch	; 66fd
	defb 04eh,003h,052h,000h,000h,06bh,001h,07fh,051h,002h,04bh,00fh,0ffh	; 670d
; 2, _ _: CLEAR 254
	defb 030h,0feh,0ffh	; 671a
; 2, _ _: NOTEQ 254,29; NOTEQ 254,62; CLEAR @254
	defb 04fh,0feh,01dh,04fh,0feh,03eh,0b0h,0feh,0ffh	; 671d
; 2, _ _: PLUS 254,1; LT 254,254; SKIP 254
	defb 031h,0feh,001h,00fh,0feh,0feh,074h,0feh,0ffh	; 6726
; 2, _ _: LET 17,0; LET 18,1
	defb 033h,011h,000h,033h,012h,001h,0ffh	; 672f
; 2, _ _: RESET; LET 42,2; CLEAR 48; LET 53,64; LET 52,50; LET 37,6; LET 10,42; EXTERN 131,0
	defb 07fh,033h,02ah,002h,030h,030h,033h,035h,040h,033h,034h,032h,033h,025h,006h,033h	; 6736
	defb 00ah,02ah,03dh,083h,000h,0ffh	; 6746
; 2, _ _: LET 225,5; LET 224,3; SET 218; LET 226,227; LET 227,17; LET 228,18; LET 229,19; CHANCE 60; LET 228,19; LET 229,18; CHANCE 60; LET 227,18; LET
; 229,17
	defb 033h,0e1h,005h,033h,0e0h,003h,02fh,0dah,033h,0e2h,0e3h,033h,0e3h,011h,033h,0e4h	; 674c
	defb 012h,033h,0e5h,013h,00ah,03ch,033h,0e4h,013h,033h,0e5h,012h,00ah,03ch,033h,0e3h	; 675c
	defb 012h,033h,0e5h,011h,0ffh	; 676c

; ----- proceso 2: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_2:
; _ _
	defb 0ffh,0ffh,0fdh,066h	; 6771
; _ _
	defb 0ffh,0ffh,01ah,067h	; 6775
; _ _
	defb 0ffh,0ffh,01dh,067h	; 6779
; _ _
	defb 0ffh,0ffh,026h,067h	; 677d
; _ _
	defb 0ffh,0ffh,02fh,067h	; 6781
; _ _
	defb 0ffh,0ffh,036h,067h	; 6785
; _ _
	defb 0ffh,0ffh,04ch,067h	; 6789
; fin del proceso 2
	defb 000h,000h	; 678d
; 3, _ _: WINDOW 3; PRINTAT 0,28; HASNAT 247; TAB 44
	defb 04eh,003h,063h,000h,01ch,03bh,0f7h,076h,02ch,0ffh	; 678f
; 3, _ _: SYSMESS 17; DPRINT 31; WINDOW 1; NOTDONE
	defb 036h,011h,01bh,01fh,04eh,001h,067h,0ffh	; 6799

; ----- proceso 3: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_3:
; _ _
	defb 0ffh,0ffh,08fh,067h	; 67a1
; _ _
	defb 0ffh,0ffh,099h,067h	; 67a5
; fin del proceso 3
	defb 000h,000h	; 67a9
; 4, _ _: CLEAR 3; LET 2,136; LET 33,1; PROCESS 5; GT 3,1; SYSMESS 140
	defb 030h,003h,033h,002h,088h,033h,021h,001h,04bh,005h,00eh,003h,001h,036h,08ch,0ffh	; 67ab
; 4, _ _: EQ 3,1; SYSMESS 141
	defb 00dh,003h,001h,036h,08dh,0ffh	; 67bb
; 4, _ _: SYSMESS @2; SYSMESS 138
	defb 0b6h,002h,036h,08ah,0ffh	; 67c1

; ----- proceso 4: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_4:
; _ _
	defb 0ffh,0ffh,0abh,067h	; 67c6
; _ _
	defb 0ffh,0ffh,0bbh,067h	; 67ca
; _ _
	defb 0ffh,0ffh,0c1h,067h	; 67ce
; fin del proceso 4
	defb 000h,000h	; 67d2
; 5, _ _: COPYFF 38,4; MOVE 4; PROCESS 26; ISNDONE; PROCESS 6
	defb 07dh,026h,004h,06ah,004h,04bh,01ah,073h,04bh,006h,0ffh	; 67d4
; 5, _ _: PLUS 33,1; LT 33,12; REDO
	defb 031h,021h,001h,00fh,021h,00ch,06ch,0ffh	; 67df

; ----- proceso 5: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_5:
; _ _
	defb 0ffh,0ffh,0d4h,067h	; 67e7
; _ _
	defb 0ffh,0ffh,0dfh,067h	; 67eb
; fin del proceso 5
	defb 000h,000h	; 67ef
; 6, _ _: EQ 3,1; SYSMESS 137
	defb 00dh,003h,001h,036h,089h,0ffh	; 67f1
; 6, _ _: GT 3,1; SYSMESS 139
	defb 00eh,003h,001h,036h,08bh,0ffh	; 67f7
; 6, _ _: NOTZERO 3; SYSMESS @2
	defb 00ch,003h,0b6h,002h,0ffh	; 67fd
; 6, _ _: COPYFF 33,2; PLUS 2,141; PLUS 3,1
	defb 07dh,021h,002h,031h,002h,08dh,031h,003h,001h,0ffh	; 6802

; ----- proceso 6: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_6:
; _ _
	defb 0ffh,0ffh,0f1h,067h	; 680c
; _ _
	defb 0ffh,0ffh,0f7h,067h	; 6810
; _ _
	defb 0ffh,0ffh,0fdh,067h	; 6814
; _ _
	defb 0ffh,0ffh,002h,068h	; 6818
; fin del proceso 6
	defb 000h,000h	; 681c
; 7, _ _: EQ 51,255; NOTDONE
	defb 00dh,033h,0ffh,067h,0ffh	; 681e
; 7, _ _: ABSENT @51; PRESENT @54; NOTEQ 54,3; NOTEQ 54,6; NOTEQ 54,10; NOTEQ 54,2; SKIP 3
	defb 085h,033h,084h,036h,04fh,036h,003h,04fh,036h,006h,04fh,036h,00ah,04fh,036h,002h	; 6823
	defb 074h,003h,0ffh	; 6833
; 7, _ _: EQ 54,2; ZERO 218; SKIP 2
	defb 00dh,036h,002h,00bh,0dah,074h,002h,0ffh	; 6836
; 7, _ _: HASAT 4; PROCESS 19; ISDONE; PRESENT @121; SKIP 1
	defb 03ah,004h,04bh,013h,072h,084h,079h,074h,001h,0ffh	; 683e
; 7, _ _: ABSENT @51; SYSMESS 26; DONE
	defb 085h,033h,036h,01ah,016h,0ffh	; 6848
; 7, _ _: COPYFF 51,2
	defb 07dh,033h,002h,0ffh	; 684e
; 7, _ _: GT 51,27; LT 51,33; NOTEQ 51,31; LET 2,28
	defb 00eh,033h,01bh,00fh,033h,021h,04fh,033h,01fh,033h,002h,01ch,0ffh	; 6852
; 7, _ _: GT 51,32; LT 51,38; LET 2,33
	defb 00eh,033h,020h,00fh,033h,026h,033h,002h,021h,0ffh	; 685f
; 7, _ _: GT 51,6; LT 51,10; LET 2,7
	defb 00eh,033h,006h,00fh,033h,00ah,033h,002h,007h,0ffh	; 6869
; 7, _ _: PLUS 2,1; MES @2; HASNAT 7; SYSMESS 48
	defb 031h,002h,001h,0cdh,002h,03bh,007h,036h,030h,0ffh	; 6873
; 7, EX CUCHI: NOTZERO 214; MES 163
	defb 00ch,0d6h,04dh,0a3h,0ffh	; 687d
; 7, EX CóDIC: NEWLINE; CLEAR 2
	defb 034h,030h,002h,0ffh	; 6882
; 7, EX CóDIC: PRINT 2; SYSMESS 221; LET 3,211; ADD 2,3; SYSMESS @3; SYSMESS 51; NOTEQ 2,9; PLUS 2,1; SKIP 255
	defb 035h,002h,036h,0ddh,033h,003h,0d3h,047h,002h,003h,0b6h,003h,036h,033h,04fh,002h	; 6886
	defb 009h,031h,002h,001h,074h,0ffh,0ffh	; 6896
; 7, EX CILIN: NOTZERO 217; PROCESS 9
	defb 00ch,0d9h,04bh,009h,0ffh	; 689d
; 7, EX CILIN: ZERO 217; MESSAGE 31; DONE
	defb 00bh,0d9h,026h,01fh,016h,0ffh	; 68a2
; 7, EX BANCA: ZERO 218; PROCESS 9
	defb 00bh,0dah,04bh,009h,0ffh	; 68a8
; 7, EX BANCA: NOTZERO 218; PROCESS 8; SKIP 5
	defb 00ch,0dah,04bh,008h,074h,005h,0ffh	; 68ad
; 7, EX ALTAR: WEIGH 5,2; NOTEQ 2,60; MES 212; LISTAT 5; SKIP 4
	defb 059h,005h,002h,04fh,002h,03ch,04dh,0d4h,04ah,005h,074h,004h,0ffh	; 68b4
; 7, EX PANAL: ZERO 60; PROCESS 8; SKIP 3
	defb 00bh,03ch,04bh,008h,074h,003h,0ffh	; 68c1
; 7, EX PANA2: ZERO 61; PROCESS 8; SKIP 2
	defb 00bh,03dh,04bh,008h,074h,002h,0ffh	; 68c8
; 7, _ _: HASAT 31; PROCESS 11
	defb 03ah,01fh,04bh,00bh,0ffh	; 68cf
; 7, _ _: HASAT 5; HASNAT 31; PROCESS 12
	defb 03ah,005h,03bh,01fh,04bh,00ch,0ffh	; 68d4
; 7, _ _: NEWLINE
	defb 034h,0ffh	; 68db

; ----- proceso 7: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_7:
; _ _
	defb 0ffh,0ffh,01eh,068h	; 68dd
; _ _
	defb 0ffh,0ffh,023h,068h	; 68e1
; _ _
	defb 0ffh,0ffh,036h,068h	; 68e5
; _ _
	defb 0ffh,0ffh,03eh,068h	; 68e9
; _ _
	defb 0ffh,0ffh,048h,068h	; 68ed
; _ _
	defb 0ffh,0ffh,04eh,068h	; 68f1
; _ _
	defb 0ffh,0ffh,052h,068h	; 68f5
; _ _
	defb 0ffh,0ffh,05fh,068h	; 68f9
; _ _
	defb 0ffh,0ffh,069h,068h	; 68fd
; _ _
	defb 0ffh,0ffh,073h,068h	; 6901
; EX CUCHI
	defb 02ch,060h,07dh,068h	; 6905
; EX CóDIC
	defb 02ch,04fh,082h,068h	; 6909
; EX CóDIC
	defb 02ch,04fh,086h,068h	; 690d
; EX CILIN
	defb 02ch,035h,09dh,068h	; 6911
; EX CILIN
	defb 02ch,035h,0a2h,068h	; 6915
; EX BANCA
	defb 02ch,034h,0a8h,068h	; 6919
; EX BANCA
	defb 02ch,034h,0adh,068h	; 691d
; EX ALTAR
	defb 02ch,037h,0b4h,068h	; 6921
; EX PANAL
	defb 02ch,044h,0c1h,068h	; 6925
; EX PANA2
	defb 02ch,045h,0c8h,068h	; 6929
; _ _
	defb 0ffh,0ffh,0cfh,068h	; 692d
; _ _
	defb 0ffh,0ffh,0d4h,068h	; 6931
; _ _
	defb 0ffh,0ffh,0dbh,068h	; 6935
; fin del proceso 7
	defb 000h,000h	; 6939
; 8, _ _: SYSMESS 98; PROCESS 10; SYSMESS 48
	defb 036h,062h,04bh,00ah,036h,030h,0ffh	; 693b

; ----- proceso 8: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_8:
; _ _
	defb 0ffh,0ffh,03bh,069h	; 6942
; fin del proceso 8
	defb 000h,000h	; 6946
; 9, _ _: SYSMESS 114; PROCESS 10; SYSMESS 48
	defb 036h,072h,04bh,00ah,036h,030h,0ffh	; 6948

; ----- proceso 9: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_9:
; _ _
	defb 0ffh,0ffh,048h,069h	; 694f
; fin del proceso 9
	defb 000h,000h	; 6953
; 10, _ _: HASAT 3; SYSMESS 103; DONE
	defb 03ah,003h,036h,067h,016h,0ffh	; 6955
; 10, _ _: SYSMESS 102
	defb 036h,066h,0ffh	; 695b

; ----- proceso 10: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_10:
; _ _
	defb 0ffh,0ffh,055h,069h	; 695e
; _ _
	defb 0ffh,0ffh,05bh,069h	; 6962
; fin del proceso 10
	defb 000h,000h	; 6966
; 11, _ BANCA: NOTZERO 218; PROCESS 8; DONE
	defb 00ch,0dah,04bh,008h,016h,0ffh	; 6968
; 11, _ CILIN: ZERO 217; PROCESS 8; DONE
	defb 00bh,0d9h,04bh,008h,016h,0ffh	; 696e
; 11, _ _: HASAT 5; PROCESS 20; NOTZERO @123; COPYFF 51,2; COPYFF @124,3; SETCO @3; PUTO @2; SETCO @2; SKIP 2
	defb 03ah,005h,04bh,014h,08ch,07bh,07dh,033h,002h,0fdh,07ch,003h,0b8h,003h,0e6h,002h	; 6974
	defb 0b8h,002h,074h,002h,0ffh	; 6984
; 11, _ _: LET 2,60; NOTEQ 51,2; NOTEQ 51,1; NOTEQ 51,4; NOTEQ 51,5; LET 2,1
	defb 033h,002h,03ch,04fh,033h,002h,04fh,033h,001h,04fh,033h,004h,04fh,033h,005h,033h	; 6989
	defb 002h,001h,0ffh	; 6999
; 11, _ _: SAME 55,2; SYSMESS 75; PROCESS 10; SYSMESS 65; DONE
	defb 04ch,037h,002h,036h,04bh,04bh,00ah,036h,041h,016h,0ffh	; 699c
; 11, _ _: SYSMESS 79; LISTAT @51
	defb 036h,04fh,0cah,033h,0ffh	; 69a7
; 11, _ _: HASAT 5; NOTZERO @123; DESTROY @3
	defb 03ah,005h,08ch,07bh,0abh,003h,0ffh	; 69ac

; ----- proceso 11: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_11:
; _ BANCA
	defb 0ffh,034h,068h,069h	; 69b3
; _ CILIN
	defb 0ffh,035h,06eh,069h	; 69b7
; _ _
	defb 0ffh,0ffh,074h,069h	; 69bb
; _ _
	defb 0ffh,0ffh,089h,069h	; 69bf
; _ _
	defb 0ffh,0ffh,09ch,069h	; 69c3
; _ _
	defb 0ffh,0ffh,0a7h,069h	; 69c7
; _ _
	defb 0ffh,0ffh,0ach,069h	; 69cb
; fin del proceso 11
	defb 000h,000h	; 69cf
; 12, _ PANAL: ZERO 60; PROCESS 8; DONE
	defb 00bh,03ch,04bh,008h,016h,0ffh	; 69d1
; 12, _ PANA2: ZERO 61; PROCESS 8; DONE
	defb 00bh,03dh,04bh,008h,016h,0ffh	; 69d7
; 12, _ _: PROCESS 20; ZERO @123; SYSMESS 75; PROCESS 10; SYSMESS 65; DONE
	defb 04bh,014h,08bh,07bh,036h,04bh,04bh,00ah,036h,041h,016h,0ffh	; 69dd
; 12, _ _: SYSMESS 79; PLUS 51,136; COPYFF @51,51; SYSMESS 100
	defb 036h,04fh,031h,033h,088h,0fdh,033h,033h,036h,064h,0ffh	; 69e9

; ----- proceso 12: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_12:
; _ PANAL
	defb 0ffh,044h,0d1h,069h	; 69f4
; _ PANA2
	defb 0ffh,045h,0d7h,069h	; 69f8
; _ _
	defb 0ffh,0ffh,0ddh,069h	; 69fc
; _ _
	defb 0ffh,0ffh,0e9h,069h	; 6a00
; fin del proceso 12
	defb 000h,000h	; 6a04
; 13, _ _: ZERO 8; PROCESS 14; WINDOW 1; CLS; WINAT 15,0; WINSIZE 10,127
	defb 00bh,008h,04bh,00eh,04eh,001h,01dh,052h,00fh,000h,06bh,00ah,07fh,0ffh	; 6a06

; ----- proceso 13: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_13:
; _ _
	defb 0ffh,0ffh,006h,06ah	; 6a14
; fin del proceso 13
	defb 000h,000h	; 6a18
; 14, _ _: NOTZERO 9; ANYKEY; CLEAR 9
	defb 00ch,009h,018h,030h,009h,0ffh	; 6a1a

; ----- proceso 14: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_14:
; _ _
	defb 0ffh,0ffh,01ah,06ah	; 6a20
; fin del proceso 14
	defb 000h,000h	; 6a24
; 15, _ _: WINDOW 7; CLS; WINDOW 1; WINAT 2,0; WINSIZE 23,127; CLEAR 8; PAPER 0; INK 1
	defb 04eh,007h,01dh,04eh,001h,052h,002h,000h,06bh,017h,07fh,030h,008h,041h,000h,042h	; 6a26
	defb 001h,0ffh	; 6a36

; ----- proceso 15: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_15:
; _ _
	defb 0ffh,0ffh,026h,06ah	; 6a38
; fin del proceso 15
	defb 000h,000h	; 6a3c
; 16, _ _: CLEAR 2; COPYFF 51,3
	defb 030h,002h,07dh,033h,003h,0ffh	; 6a3e
; 16, _ _: EQ 2,3; ZERO 217; SKIP 2
	defb 00dh,002h,003h,00bh,0d9h,074h,002h,0ffh	; 6a44
; 16, _ _: EQ 2,2; NOTZERO 218; SKIP 1
	defb 00dh,002h,002h,00ch,0dah,074h,001h,0ffh	; 6a4c
; 16, _ _: PRESENT @2; SETCO @2; HASAT 31; SETCO @3; SAME 54,2; DONE
	defb 084h,002h,0b8h,002h,03ah,01fh,0b8h,003h,04ch,036h,002h,016h,0ffh	; 6a54
; 16, _ _: NOTEQ 2,72; PLUS 2,1; SKIP 252
	defb 04fh,002h,048h,031h,002h,001h,074h,0fch,0ffh	; 6a61
; 16, _ _: SETCO @3; NOTDONE
	defb 0b8h,003h,067h,0ffh	; 6a6a

; ----- proceso 16: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_16:
; _ _
	defb 0ffh,0ffh,03eh,06ah	; 6a6e
; _ _
	defb 0ffh,0ffh,044h,06ah	; 6a72
; _ _
	defb 0ffh,0ffh,04ch,06ah	; 6a76
; _ _
	defb 0ffh,0ffh,054h,06ah	; 6a7a
; _ _
	defb 0ffh,0ffh,061h,06ah	; 6a7e
; _ _
	defb 0ffh,0ffh,06ah,06ah	; 6a82
; fin del proceso 16
	defb 000h,000h	; 6a86
; 17, _ _: PROCESS 18; COPYFF 51,25; COPYFF 54,27; COPYFF 55,24; COPYFF 56,26; COPYFF 58,39; COPYFF 59,40; WHATO; NOTDONE
	defb 04bh,012h,07dh,033h,019h,07dh,036h,01bh,07dh,037h,018h,07dh,038h,01ah,07dh,03ah	; 6a88
	defb 027h,07dh,03bh,028h,064h,067h,0ffh	; 6a98

; ----- proceso 17: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_17:
; _ _
	defb 0ffh,0ffh,088h,06ah	; 6a9f
; fin del proceso 17
	defb 000h,000h	; 6aa3
; 18, _ _: COPYFF 34,2; COPYFF 35,3; COPYFF 44,34; COPYFF 45,35; WHATO; COPYFF 2,34; COPYFF 3,35
	defb 07dh,022h,002h,07dh,023h,003h,07dh,02ch,022h,07dh,02dh,023h,064h,07dh,002h,022h	; 6aa5
	defb 07dh,003h,023h,0ffh	; 6ab5

; ----- proceso 18: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_18:
; _ _
	defb 0ffh,0ffh,0a5h,06ah	; 6ab9
; fin del proceso 18
	defb 000h,000h	; 6abd
; 19, _ _: HASAT 5; PROCESS 20; DONE
	defb 03ah,005h,04bh,014h,016h,0ffh	; 6abf
; 19, _ _: HASNAT 4; SET 121; NOTDONE
	defb 03bh,004h,02fh,079h,067h,0ffh	; 6ac5
; 19, _ _: CLEAR 2; COPYFF 51,3
	defb 030h,002h,07dh,033h,003h,0ffh	; 6acb
; 19, _ _: SETCO @2; HASAT 5; PROCESS 20; NOTZERO @123; SAME @124,3; WHATO; DONE
	defb 0b8h,002h,03ah,005h,04bh,014h,08ch,07bh,0cch,07ch,003h,064h,016h,0ffh	; 6ad1
; 19, _ _: PLUS 2,1; LT 2,17; SKIP 254
	defb 031h,002h,001h,00fh,002h,011h,074h,0feh,0ffh	; 6adf
; 19, _ _: WHATO; NOTDONE
	defb 064h,067h,0ffh	; 6ae8

; ----- proceso 19: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_19:
; _ _
	defb 0ffh,0ffh,0bfh,06ah	; 6aeb
; _ _
	defb 0ffh,0ffh,0c5h,06ah	; 6aef
; _ _
	defb 0ffh,0ffh,0cbh,06ah	; 6af3
; _ _
	defb 0ffh,0ffh,0d1h,06ah	; 6af7
; _ _
	defb 0ffh,0ffh,0dfh,06ah	; 6afb
; _ _
	defb 0ffh,0ffh,0e8h,06ah	; 6aff
; fin del proceso 19
	defb 000h,000h	; 6b03
; 20, _ _: HASNAT 5; NOTDONE
	defb 03bh,005h,067h,0ffh	; 6b05
; 20, _ _: COPYFF 51,121; COPYFF 54,122; COPYFF 51,124; PLUS 124,136; COPYFF 51,123; PLUS 123,125; COPYFF 51,125; PLUS 125,147
	defb 07dh,033h,079h,07dh,036h,07ah,07dh,033h,07ch,031h,07ch,088h,07dh,033h,07bh,031h	; 6b09
	defb 07bh,07dh,07dh,033h,07dh,031h,07dh,093h,0ffh	; 6b19

; ----- proceso 20: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_20:
; _ _
	defb 0ffh,0ffh,005h,06bh	; 6b22
; _ _
	defb 0ffh,0ffh,009h,06bh	; 6b26
; fin del proceso 20
	defb 000h,000h	; 6b2a
; 21, _ _: COPYFF 121,126; COPYFF 122,127; COPYFF 124,129; COPYFF 123,128; COPYFF 125,130
	defb 07dh,079h,07eh,07dh,07ah,07fh,07dh,07ch,081h,07dh,07bh,080h,07dh,07dh,082h,0ffh	; 6b2c

; ----- proceso 21: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_21:
; _ _
	defb 0ffh,0ffh,02ch,06bh	; 6b3c
; fin del proceso 21
	defb 000h,000h	; 6b40
; 22, _ _: SETCO @121; NOTSAME 121,126; SKIP 3
	defb 0b8h,079h,050h,079h,07eh,074h,003h,0ffh	; 6b42
; 22, _ _: SYSMESS 130; HASAT 3; SYSMESS 131; SKIP 1
	defb 036h,082h,03ah,003h,036h,083h,074h,001h,0ffh	; 6b4a
; 22, _ _: SYSMESS 132
	defb 036h,084h,0ffh	; 6b53
; 22, _ _: SYSMESS 133; PROCESS 10; SYSMESS 51; DONE
	defb 036h,085h,04bh,00ah,036h,033h,016h,0ffh	; 6b56
; 22, _ _: EQ 121,14; ZERO 60; MESSAGE 35; DONE
	defb 00dh,079h,00eh,00bh,03ch,026h,023h,016h,0ffh	; 6b5e
; 22, _ _: EQ 121,15; ZERO 61; MESSAGE 35; DONE
	defb 00dh,079h,00fh,00bh,03dh,026h,023h,016h,0ffh	; 6b67
; 22, _ _: ZERO @123; SYSMESS 129; DONE
	defb 08bh,07bh,036h,081h,016h,0ffh	; 6b70
; 22, _ _: EQ 126,255; CLEAR @123; SYSMESS 128; SYSMESS 135; NEWLINE; DONE
	defb 00dh,07eh,0ffh,0b0h,07bh,036h,080h,036h,087h,034h,016h,0ffh	; 6b76
; 22, _ _: SETCO @126; GT 51,13; LT 51,16; SYSMESS 8; DONE
	defb 0b8h,07eh,00eh,033h,00dh,00fh,033h,010h,036h,008h,016h,0ffh	; 6b82
; 22, _ _: NOTZERO @128; EQ @129,65; EQ @124,63; MINUS @123,30; COPYFF @130,2; COPYBF @128,2; LET @129,66; MESSAGE 174; DONE
	defb 08ch,080h,08dh,081h,041h,08dh,07ch,03fh,0b2h,07bh,01eh,0fdh,082h,002h,0feh,080h	; 6b8e
	defb 002h,0b3h,081h,042h,026h,0aeh,016h,0ffh	; 6b9e
; 22, _ _: NOTZERO @128; EQ @129,63; EQ @124,65; MINUS @123,30; COPYFF @130,2; COPYBF @128,2; LET @129,66; MESSAGE 174; DONE
	defb 08ch,080h,08dh,081h,03fh,08dh,07ch,041h,0b2h,07bh,01eh,0fdh,082h,002h,0feh,080h	; 6ba6
	defb 002h,0b3h,081h,042h,026h,0aeh,016h,0ffh	; 6bb6
; 22, _ _: NOTZERO @128; COPYFF @129,2; SYSMESS 125; SETCO @2; SYSMESS 101; DONE
	defb 08ch,080h,0fdh,081h,002h,036h,07dh,0b8h,002h,036h,065h,016h,0ffh	; 6bbe
; 22, _ _: COPYFF @130,2; SAME @128,2; SYSMESS 126; PROCESS 10; SYSMESS 51; DONE
	defb 0fdh,082h,002h,0cch,080h,002h,036h,07eh,04bh,00ah,036h,033h,016h,0ffh	; 6bcb
; 22, _ _: COPYFF @124,2; COPYBF @129,2; COPYFF @123,3; COPYFF @130,4; SUB @128,4; SMALLER 4,3; COPYBF @128,4; SUB 4,3; COPYBF @123,3; COPYFF 126,51;
; SYSMESS 127; COPYFF 121,51; SYSMESS 101; DONE
	defb 0fdh,07ch,002h,0feh,081h,002h,0fdh,07bh,003h,0fdh,082h,004h,0c8h,080h,004h,071h	; 6bd9
	defb 004h,003h,0feh,080h,004h,048h,004h,003h,0feh,07bh,003h,07dh,07eh,033h,036h,07fh	; 6be9
	defb 07dh,079h,033h,036h,065h,016h,0ffh	; 6bf9
; 22, _ _: COPYBF @128,3; CLEAR @123; COPYFF 121,51; SYSMESS 128; COPYFF 126,51; SYSMESS 101
	defb 0feh,080h,003h,0b0h,07bh,07dh,079h,033h,036h,080h,07dh,07eh,033h,036h,065h,0ffh	; 6c00

; ----- proceso 22: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_22:
; _ _
	defb 0ffh,0ffh,042h,06bh	; 6c10
; _ _
	defb 0ffh,0ffh,04ah,06bh	; 6c14
; _ _
	defb 0ffh,0ffh,053h,06bh	; 6c18
; _ _
	defb 0ffh,0ffh,056h,06bh	; 6c1c
; _ _
	defb 0ffh,0ffh,05eh,06bh	; 6c20
; _ _
	defb 0ffh,0ffh,067h,06bh	; 6c24
; _ _
	defb 0ffh,0ffh,070h,06bh	; 6c28
; _ _
	defb 0ffh,0ffh,076h,06bh	; 6c2c
; _ _
	defb 0ffh,0ffh,082h,06bh	; 6c30
; _ _
	defb 0ffh,0ffh,08eh,06bh	; 6c34
; _ _
	defb 0ffh,0ffh,0a6h,06bh	; 6c38
; _ _
	defb 0ffh,0ffh,0beh,06bh	; 6c3c
; _ _
	defb 0ffh,0ffh,0cbh,06bh	; 6c40
; _ _
	defb 0ffh,0ffh,0d9h,06bh	; 6c44
; _ _
	defb 0ffh,0ffh,000h,06ch	; 6c48
; fin del proceso 22
	defb 000h,000h	; 6c4c
; 23, DIBUJ _: CLEAR 253; RESTART
	defb 030h,0fdh,075h,0ffh	; 6c4e
; 23, T _: SET 253; PROCESS 15; RESTART
	defb 02fh,0fdh,04bh,00fh,075h,0ffh	; 6c52
; 23, GRABA ABEJA: RAMSAVE; SYSMESS 15; DONE
	defb 03eh,036h,00fh,016h,0ffh	; 6c58
; 23, GRABA _: SAVE 0; DONE
	defb 019h,000h,016h,0ffh	; 6c5d
; 23, CARGA ABEJA: RAMLOAD 255; PROCESS 15; RESTART
	defb 03fh,0ffh,04bh,00fh,075h,0ffh	; 6c61
; 23, CARGA ABEJA: NOTDONE
	defb 067h,0ffh	; 6c67
; 23, CARGA _: LOAD 0; PROCESS 15; RESTART
	defb 01ah,000h,04bh,00fh,075h,0ffh	; 6c69
; 23, ACABA _: SYSMESS 18; QUIT; END
	defb 036h,012h,014h,015h,0ffh	; 6c6f
; 23, ACABA _: DONE
	defb 016h,0ffh	; 6c74
; 23, SALID Sí: SYSMESS 80; SYSMESS 81; SET 120; DONE
	defb 036h,050h,036h,051h,02fh,078h,016h,0ffh	; 6c76
; 23, SALID NO: SYSMESS 80; SYSMESS 82; SET 120; DONE
	defb 036h,050h,036h,052h,02fh,078h,016h,0ffh	; 6c7e
; 23, SALID _: PROCESS 4; DONE
	defb 04bh,004h,016h,0ffh	; 6c86
; 23, I _: ZERO 1; NOTWORN 27; SYSMESS 10; DONE
	defb 00bh,001h,007h,01bh,036h,00ah,016h,0ffh	; 6c8a
; 23, I _: NOTZERO 1; SYSMESS 9; LISTAT 254
	defb 00ch,001h,036h,009h,04ah,0feh,0ffh	; 6c92
; 23, I _: NOTWORN 27; NEWLINE; DONE
	defb 007h,01bh,034h,016h,0ffh	; 6c99
; 23, I _: SYSMESS 11; LISTAT 253; NEWLINE; DONE
	defb 036h,00bh,04ah,0fdh,034h,016h,0ffh	; 6c9e
; 23, DORMI _: SYSMESS 35; DONE
	defb 036h,023h,016h,0ffh	; 6ca5
; 23, SALTA _: EQ 34,255; OK
	defb 00dh,022h,0ffh,017h,0ffh	; 6ca9
; 23, E _: AT 16; MESSAGE 202; DONE
	defb 000h,010h,026h,0cah,016h,0ffh	; 6cae
; 23, O _: AT 16; ZERO 232; LET 232,10
	defb 000h,010h,00bh,0e8h,033h,0e8h,00ah,0ffh	; 6cb4
; 23, O _: AT 16; NOTEQ 232,255; MESSAGE 195; NOTDONE
	defb 000h,010h,04fh,0e8h,0ffh,026h,0c3h,067h,0ffh	; 6cbc
; 23, O _: AT 16; MESSAGE 196; NOTDONE
	defb 000h,010h,026h,0c4h,067h,0ffh	; 6cc5
; 23, SAL _: AT 19; SYNONYM 3,255
	defb 000h,013h,024h,003h,0ffh,0ffh	; 6ccb
; 23, E _: AT 19; NOTEQ 232,255; MESSAGE 195; NOTDONE
	defb 000h,013h,04fh,0e8h,0ffh,026h,0c3h,067h,0ffh	; 6cd1
; 23, E _: AT 19; MESSAGE 196; NOTDONE
	defb 000h,013h,026h,0c4h,067h,0ffh	; 6cda
; 23, AB _: AT 22; EQ 223,255; ZERO 235; LET 236,2; SET 2; PROCESS 32; RESTART
	defb 000h,016h,00dh,0dfh,0ffh,00bh,0ebh,033h,0ech,002h,02fh,002h,04bh,020h,075h,0ffh	; 6ce0
; 23, AB _: AT 22; EQ 223,255; WEIGHT 2; NOTEQ 2,1; LET 236,3; SET 2; PROCESS 32; RESTART
	defb 000h,016h,00dh,0dfh,0ffh,05eh,002h,04fh,002h,001h,033h,0ech,003h,02fh,002h,04bh	; 6cf0
	defb 020h,075h,0ffh	; 6d00
; 23, AB _: AT 22; EQ 223,255; NOTWORN 27; NOTCARR 27; LET 236,3; SET 2; PROCESS 32; RESTART
	defb 000h,016h,00dh,0dfh,0ffh,007h,01bh,009h,01bh,033h,0ech,003h,02fh,002h,04bh,020h	; 6d03
	defb 075h,0ffh	; 6d13
; 23, AB _: AT 22; EQ 223,255; MESSAGE 238; END
	defb 000h,016h,00dh,0dfh,0ffh,026h,0eeh,015h,0ffh	; 6d15
; 23, CóMET TODO: DOALL 254
	defb 055h,0feh,0ffh	; 6d1e
; 23, CóMET _: NOTCARR @51; PRESENT @51; SYSMESS 49; DONE
	defb 089h,033h,084h,033h,036h,031h,016h,0ffh	; 6d21
; 23, CóMET _: NOTCARR @51; SYSMESS 26; DONE
	defb 089h,033h,036h,01ah,016h,0ffh	; 6d29
; 23, CóMET _: HASAT 0; DESTROY @51; SYSMESS 115; HASAT 1; SYSMESS 116; SYSMESS 21; GOTO 1; RESTART
	defb 03ah,000h,0abh,033h,036h,073h,03ah,001h,036h,074h,036h,015h,025h,001h,075h,0ffh	; 6d2f
; 23, CóMET BOTóN: ISNOTAT 47,56; MESSAGE 179; DONE
	defb 058h,02fh,038h,026h,0b3h,016h,0ffh	; 6d3f
; 23, CóMET BOTóN: AT 27; MES 37; MESSAGE 177; GOTO 19; CREATE 47; RESTART
	defb 000h,01bh,04dh,025h,026h,0b1h,025h,013h,02ch,02fh,075h,0ffh	; 6d46
; 23, CóMET BOTóN: MES 37; MESSAGE 178; RESTART
	defb 04dh,025h,026h,0b2h,075h,0ffh	; 6d52
; 23, BéBET _: PROCESS 19; ISNDONE; NOTDONE
	defb 04bh,013h,073h,067h,0ffh	; 6d58
; 23, BéBET _: EQ @121,14; ZERO 60; NOTDONE
	defb 08dh,079h,00eh,00bh,03ch,067h,0ffh	; 6d5d
; 23, BéBET _: EQ @121,15; ZERO 61; NOTDONE
	defb 08dh,079h,00fh,00bh,03dh,067h,0ffh	; 6d64
; 23, BéBET _: NOTCARR @121; PRESENT @121; SETCO @121; SYSMESS 49; DONE
	defb 089h,079h,084h,079h,0b8h,079h,036h,031h,016h,0ffh	; 6d6b
; 23, BéBET _: NOTCARR @121; SYSMESS 26; DONE
	defb 089h,079h,036h,01ah,016h,0ffh	; 6d75
; 23, BéBET _: ZERO @123; SETCO @121; SYSMESS 129; DONE
	defb 08bh,07bh,0b8h,079h,036h,081h,016h,0ffh	; 6d7b
; 23, BéBET _: MINUS @123,1; COPYFF @124,2; SETCO @2; SYSMESS 19; HASAT 1; SYSMESS 116; SYSMESS 21; GOTO 1; RESTART
	defb 0b2h,07bh,001h,0fdh,07ch,002h,0b8h,002h,036h,013h,03ah,001h,036h,074h,036h,015h	; 6d83
	defb 025h,001h,075h,0ffh	; 6d93
; 23, BéBET CHICH: MES 37; MESSAGE 175; CLEAR @123; DONE
	defb 04dh,025h,026h,0afh,0b0h,07bh,016h,0ffh	; 6d97
; 23, BéBET BELCH: MES 37; MESSAGE 176; CLEAR @123; DONE
	defb 04dh,025h,026h,0b0h,0b0h,07bh,016h,0ffh	; 6d9f
; 23, ECHA ACEIT: NOUN2 255; CARRIED 17; NOTZERO 224; CLEAR 224; SYSMESS 88; SYSMESS 87; DONE
	defb 045h,0ffh,008h,011h,00ch,0e0h,030h,0e0h,036h,058h,036h,057h,016h,0ffh	; 6da7
; 23, ECHA DISOL: NOUN2 255; CARRIED 18; NOTZERO 225; CLEAR 225; SYSMESS 88; SYSMESS 87; DONE
	defb 045h,0ffh,008h,012h,00ch,0e1h,030h,0e1h,036h,058h,036h,057h,016h,0ffh	; 6db5
; 23, ECHA ACEIT: NOUN2 96; NOTCARR 47; SETCO 47; SYSMESS 49; DONE
	defb 045h,060h,009h,02fh,038h,02fh,036h,031h,016h,0ffh	; 6dc3
; 23, ECHA ACEIT: NOUN2 96; NOTCARR 17; NOTDONE
	defb 045h,060h,009h,011h,067h,0ffh	; 6dcd
; 23, ECHA ACEIT: NOUN2 96; CLEAR 2; PROCESS 29; ISDONE; SET 214; MESSAGE 168; DONE
	defb 045h,060h,030h,002h,04bh,01dh,072h,02fh,0d6h,026h,0a8h,016h,0ffh	; 6dd3
; 23, ECHA ACEIT: NOUN2 96; DONE
	defb 045h,060h,016h,0ffh	; 6de0
; 23, ECHA ACEIT: NOUN2 150; NOTAT 22; SYSMESS 26; DONE
	defb 045h,096h,001h,016h,036h,01ah,016h,0ffh	; 6de4
; 23, ECHA ACEIT: NOUN2 150; CLEAR 2; PROCESS 29; ISDONE; LET 223,1; DONE
	defb 045h,096h,030h,002h,04bh,01dh,072h,033h,0dfh,001h,016h,0ffh	; 6dec
; 23, ECHA ACEIT: NOUN2 150; DONE
	defb 045h,096h,016h,0ffh	; 6df8
; 23, ECHA ACEIT: CLEAR 2; PROCESS 29; DONE
	defb 030h,002h,04bh,01dh,016h,0ffh	; 6dfc
; 23, ECHA DISOL: NOUN2 53; ABSENT 3; SYSMESS 26; DONE
	defb 045h,035h,005h,003h,036h,01ah,016h,0ffh	; 6e02
; 23, ECHA DISOL: NOUN2 53; SET 2; PROCESS 29; ISDONE; ZERO 217; SET 217; MESSAGE 167
	defb 045h,035h,02fh,002h,04bh,01dh,072h,00bh,0d9h,02fh,0d9h,026h,0a7h,0ffh	; 6e0a
; 23, ECHA DISOL: NOUN2 53; DONE
	defb 045h,035h,016h,0ffh	; 6e18
; 23, ECHA DISOL: NOUN2 52; ABSENT 2; SYSMESS 26; DONE
	defb 045h,034h,005h,002h,036h,01ah,016h,0ffh	; 6e1c
; 23, ECHA DISOL: NOUN2 52; SET 2; PROCESS 29; ISDONE; MINUS 218,1; DONE
	defb 045h,034h,02fh,002h,04bh,01dh,072h,032h,0dah,001h,016h,0ffh	; 6e24
; 23, ECHA DISOL: NOUN2 52; DONE
	defb 045h,034h,016h,0ffh	; 6e30
; 23, ECHA DISOL: SET 2; PROCESS 29; DONE
	defb 02fh,002h,04bh,01dh,016h,0ffh	; 6e34
; 23, VACIA _: NOUN2 255; PROCESS 19; ISDONE; CARRIED @121; SET 126; PROCESS 22; DONE
	defb 045h,0ffh,04bh,013h,072h,088h,079h,02fh,07eh,04bh,016h,016h,0ffh	; 6e3a
; 23, VACIA _: LT 44,255; PROCESS 18; PROCESS 19; ISDONE; PRESENT @121; PROCESS 21; WHATO; PROCESS 19; ISDONE; PRESENT @121; PROCESS 22; DONE
	defb 00fh,02ch,0ffh,04bh,012h,04bh,013h,072h,084h,079h,04bh,015h,064h,04bh,013h,072h	; 6e47
	defb 084h,079h,04bh,016h,016h,0ffh	; 6e57
; 23, VACIA _: HASAT 4; SYSMESS 26; DONE
	defb 03ah,004h,036h,01ah,016h,0ffh	; 6e5d
; 23, VACIA _: HASAT 5; SYSMESS 26; DONE
	defb 03ah,005h,036h,01ah,016h,0ffh	; 6e63
; 23, VACIA _: NOTEQ 51,255; PRESENT @51; SYSMESS 105; NEWLINE; DONE
	defb 04fh,033h,0ffh,084h,033h,036h,069h,034h,016h,0ffh	; 6e69
; 23, VACIA _: NOTDONE
	defb 067h,0ffh	; 6e73
; 23, LLENA _: NOUN2 255; SYSMESS 134; NEWLINE; DONE
	defb 045h,0ffh,036h,086h,034h,016h,0ffh	; 6e75
; 23, LLENA _: NOUN2 113; AT 30; NOTZERO 220; PROCESS 19; PRESENT @121; ZERO @123; COPYFF @125,2; COPYBF @123,2; LET @124,68; MES 191; SETCO 68; SYSMESS
; 101; DONE
	defb 045h,071h,000h,01eh,00ch,0dch,04bh,013h,084h,079h,08bh,07bh,0fdh,07dh,002h,0feh	; 6e7c
	defb 07bh,002h,0b3h,07ch,044h,04dh,0bfh,038h,044h,036h,065h,016h,0ffh	; 6e8c
; 23, LLENA _: NOUN2 113; AT 49; NOTZERO 221; PROCESS 19; PRESENT @121; ZERO @123; COPYFF @125,2; COPYBF @123,2; LET @124,69; MES 191; SETCO 69; SYSMESS
; 101; DONE
	defb 045h,071h,000h,031h,00ch,0ddh,04bh,013h,084h,079h,08bh,07bh,0fdh,07dh,002h,0feh	; 6e99
	defb 07bh,002h,0b3h,07ch,045h,04dh,0bfh,038h,045h,036h,065h,016h,0ffh	; 6ea9
; 23, LLENA _: NOUN2 111; LET 44,66; COPYFF 51,2; CREATE 12; SETCO @2; SET 137; NOTAT 51; DESTROY 12; LET 44,67; CREATE 13; SETCO @2; SET 138; NOTAT 30;
; DESTROY 13; SETCO @2; LET 44,111
	defb 045h,06fh,033h,02ch,042h,07dh,033h,002h,02ch,00ch,0b8h,002h,02fh,089h,001h,033h	; 6eb6
	defb 02bh,00ch,033h,02ch,043h,02ch,00dh,0b8h,002h,02fh,08ah,001h,01eh,02bh,00dh,0b8h	; 6ec6
	defb 002h,033h,02ch,06fh,0ffh	; 6ed6
; 23, LLENA _: PROCESS 19; ISDONE; PRESENT @121; PROCESS 21; PROCESS 18; PROCESS 19; ISDONE; PRESENT @121; PROCESS 22; DONE
	defb 04bh,013h,072h,084h,079h,04bh,015h,04bh,012h,04bh,013h,072h,084h,079h,04bh,016h	; 6edb
	defb 016h,0ffh	; 6eeb
; 23, LLENA _: HASAT 4; SYSMESS 26; DONE
	defb 03ah,004h,036h,01ah,016h,0ffh	; 6eed
; 23, LLENA _: HASAT 5; SYSMESS 26; DONE
	defb 03ah,005h,036h,01ah,016h,0ffh	; 6ef3
; 23, LLENA _: NOTEQ 51,255; NOTEQ 51,18; NOTEQ 51,17; NOTEQ 51,19; SYSMESS 105; NEWLINE; DONE
	defb 04fh,033h,0ffh,04fh,033h,012h,04fh,033h,011h,04fh,033h,013h,036h,069h,034h,016h	; 6ef9
	defb 0ffh	; 6f09
; 23, LLENA _: NOTDONE
	defb 067h,0ffh	; 6f0a
; 23, ABRE _: NOTAT 22; SKIP 8
	defb 001h,016h,074h,008h,0ffh	; 6f0c
; 23, ABRE LOSA: AT 22; MESSAGE 234; DONE
	defb 000h,016h,026h,0eah,016h,0ffh	; 6f11
; 23, ABRE _: GT 34,150; LT 34,161; SKIP 1
	defb 00eh,022h,096h,00fh,022h,0a1h,074h,001h,0ffh	; 6f17
; 23, ABRE _: SKIP 5
	defb 074h,005h,0ffh	; 6f20
; 23, ABRE _: GT 44,150; LT 44,161; SKIP 1
	defb 00eh,02ch,096h,00fh,02ch,0a1h,074h,001h,0ffh	; 6f23
; 23, ABRE _: MESSAGE 234; DONE
	defb 026h,0eah,016h,0ffh	; 6f2c
; 23, ABRE _: MINUS 34,151; MINUS 44,151; SAME 34,212; SAME 44,213; EQ 223,2; SET 223; MESSAGE 236; DONE
	defb 032h,022h,097h,032h,02ch,097h,04ch,022h,0d4h,04ch,02ch,0d5h,00dh,0dfh,002h,02fh	; 6f30
	defb 0dfh,026h,0ech,016h,0ffh	; 6f40
; 23, ABRE _: SAME 34,212; SAME 44,213; EQ 223,255; SYSMESS 76; DONE
	defb 04ch,022h,0d4h,04ch,02ch,0d5h,00dh,0dfh,0ffh,036h,04ch,016h,0ffh	; 6f45
; 23, ABRE _: MESSAGE 235; DONE
	defb 026h,0ebh,016h,0ffh	; 6f52
; 23, ABRE AMPOL: PRESENT 19; MESSAGE 170; DESTROY 19; DONE
	defb 004h,013h,026h,0aah,02bh,013h,016h,0ffh	; 6f56
; 23, ABRE _: PROCESS 27
	defb 04bh,01bh,0ffh	; 6f5e
; 23, CERRA LOSA: EQ 223,255; LET 223,2; MESSAGE 237; DONE
	defb 00dh,0dfh,0ffh,033h,0dfh,002h,026h,0edh,016h,0ffh	; 6f61
; 23, CERRA _: PROCESS 27
	defb 04bh,01bh,0ffh	; 6f6b
; 23, DEJA TODO: DOALL 254
	defb 055h,0feh,0ffh	; 6f6e
; 23, DEJA _: AUTOD; DONE
	defb 020h,016h,0ffh	; 6f71
; 23, QUITA TODO: DOALL 253
	defb 055h,0fdh,0ffh	; 6f74
; 23, QUITA _: AUTOR; DONE
	defb 022h,016h,0ffh	; 6f77
; 23, PON TODO: DOALL 254
	defb 055h,0feh,0ffh	; 6f7a
; 23, PON _: AUTOW
	defb 021h,0ffh	; 6f7d
; 23, PON _: DONE
	defb 016h,0ffh	; 6f7f
; 23, INTRO LLAVE: NOUN2 150; CARRIED 61; AT 22; MES 229; ZERO 223; MESSAGE 230; DONE
	defb 045h,096h,008h,03dh,000h,016h,04dh,0e5h,00bh,0dfh,026h,0e6h,016h,0ffh	; 6f81
; 23, INTRO LLAVE: NOUN2 150; CARRIED 61; AT 22; MES 231; LET 2,232; EQ 223,1; LET 2,233; LET 223,2
	defb 045h,096h,008h,03dh,000h,016h,04dh,0e7h,033h,002h,0e8h,00dh,0dfh,001h,033h,002h	; 6f8f
	defb 0e9h,033h,0dfh,002h,0ffh	; 6f9f
; 23, INTRO LLAVE: NOUN2 150; CARRIED 61; AT 22; MES @2; SYSMESS 51; DONE
	defb 045h,096h,008h,03dh,000h,016h,0cdh,002h,036h,033h,016h,0ffh	; 6fa4
; 23, INTRO _: PROCESS 17; ABSENT @25; SYSMESS 26; NEWTEXT; DONE
	defb 04bh,011h,085h,019h,036h,01ah,05ch,016h,0ffh	; 6fb0
; 23, INTRO _: SAME 51,25; NOTDONE
	defb 04ch,033h,019h,067h,0ffh	; 6fb9
; 23, INTRO _: ZERO 26; NOTEQ 25,22; NEWTEXT; NOTDONE
	defb 00bh,01ah,04fh,019h,016h,05ch,067h,0ffh	; 6fbe
; 23, INTRO _: NOUN2 53; ZERO 217; SETCO 3; SYSMESS 104; PROCESS 10; SYSMESS 51; DONE
	defb 045h,035h,00bh,0d9h,038h,003h,036h,068h,04bh,00ah,036h,033h,016h,0ffh	; 6fc6
; 23, INTRO _: NOUN2 52; NOTZERO 218; SETCO 2; SYSMESS 104; PROCESS 10; SYSMESS 51; DONE
	defb 045h,034h,00ch,0dah,038h,002h,036h,068h,04bh,00ah,036h,033h,016h,0ffh	; 6fd4
; 23, INTRO TODO: DOALL 254
	defb 055h,0feh,0ffh	; 6fe2
; 23, INTRO _: NOTCARR @51; SYSMESS 28; DONE
	defb 089h,033h,036h,01ch,016h,0ffh	; 6fe5
; 23, INTRO _: HASNAT 6; HASAT 154; SYSMESS 110; SETCO @25; SYSMESS 101; DONE
	defb 03bh,006h,03ah,09ah,036h,06eh,0b8h,019h,036h,065h,016h,0ffh	; 6feb
; 23, INTRO MANTA: SYSMESS 110; SETCO @25; SYSMESS 101; DONE
	defb 036h,06eh,0b8h,019h,036h,065h,016h,0ffh	; 6ff7
; 23, INTRO CUARZ: NOUN2 76; DESTROY 25; SWAP 22,23; MESSAGE 223; DONE
	defb 045h,04ch,02bh,019h,02dh,016h,017h,026h,0dfh,016h,0ffh	; 6fff
; 23, INTRO _: NOUN2 76; CARRIED 22; HASAT 6; NOTEQ 51,20; NOTEQ 51,59; NOTEQ 51,58; MESSAGE 220; CREATE @51; DONE
	defb 045h,04ch,008h,016h,03ah,006h,04fh,033h,014h,04fh,033h,03bh,04fh,033h,03ah,026h	; 700a
	defb 0dch,0ach,033h,016h,0ffh	; 701a
; 23, INTRO _: NOUN2 76; CARRIED 22; SYSMESS 94; COPYFF 25,51; SYSMESS 64; NEWLINE; DONE
	defb 045h,04ch,008h,016h,036h,05eh,07dh,019h,033h,036h,040h,034h,016h,0ffh	; 701f
; 23, INTRO _: NOUN2 76; CARRIED 23; SYSMESS 94; COPYFF 25,51; SYSMESS 64; NEWLINE; DONE
	defb 045h,04ch,008h,017h,036h,05eh,07dh,019h,033h,036h,040h,034h,016h,0ffh	; 702d
; 23, INTRO _: NOTEQ 25,4; NOTEQ 25,5; NOTEQ 25,1; SKIP 1
	defb 04fh,019h,004h,04fh,019h,005h,04fh,019h,001h,074h,001h,0ffh	; 703b
; 23, INTRO _: PROCESS 17; NOTEQ 24,60; SYSMESS 110; SETCO @25; SYSMESS 101; DONE
	defb 04bh,011h,04fh,018h,03ch,036h,06eh,0b8h,019h,036h,065h,016h,0ffh	; 7047
; 23, INTRO _: NOUN2 51; AUTOP @25; PROCESS 30; DONE
	defb 045h,033h,0e8h,019h,04bh,01eh,016h,0ffh	; 7054
; 23, INTRO _: AUTOP @25; DONE
	defb 0e8h,019h,016h,0ffh	; 705c
; 23, SACA _: PROCESS 17; ZERO 26; NEWTEXT; NOTDONE
	defb 04bh,011h,00bh,01ah,05ch,067h,0ffh	; 7060
; 23, SACA _: ABSENT @25; SYSMESS 26; NEWTEXT; DONE
	defb 085h,019h,036h,01ah,05ch,016h,0ffh	; 7067
; 23, SACA _: NOUN2 53; ZERO 217; SETCO 3; SYSMESS 104; PROCESS 10; SYSMESS 51; DONE
	defb 045h,035h,00bh,0d9h,038h,003h,036h,068h,04bh,00ah,036h,033h,016h,0ffh	; 706e
; 23, SACA _: NOUN2 52; NOTZERO 218; SETCO 2; SYSMESS 104; PROCESS 10; SYSMESS 51; DONE
	defb 045h,034h,00ch,0dah,038h,002h,036h,068h,04bh,00ah,036h,033h,016h,0ffh	; 707c
; 23, SACA TODO: DOALL @25
	defb 0d5h,019h,0ffh	; 708a
; 23, SACA _: AUTOT @25; DONE
	defb 0e9h,019h,016h,0ffh	; 708d
; 23, AGARR _: PROCESS 16; ISDONE; CREATE @51; SETCO @51
	defb 04bh,010h,072h,0ach,033h,0b8h,033h,0ffh	; 7091
; 23, AGARR ARAÑA: AT 16; ISAT 20,56; CREATE 20
	defb 000h,010h,037h,014h,038h,02ch,014h,0ffh	; 7099
; 23, AGARR PANA2: AT 55; ISAT 15,56; NOTCARR 51; MESSAGE 192; DONE
	defb 000h,037h,037h,00fh,038h,009h,033h,026h,0c0h,016h,0ffh	; 70a1
; 23, AGARR PANA2: AT 55; ISAT 15,56; CARRIED 51; MESSAGE 193; CREATE 15
	defb 000h,037h,037h,00fh,038h,008h,033h,026h,0c1h,02ch,00fh,0ffh	; 70ac
; 23, AGARR FLOR: AT 55; ISAT 41,252; ISAT 42,252; CREATE 41; SKIP 11
	defb 000h,037h,037h,029h,0fch,037h,02ah,0fch,02ch,029h,074h,00bh,0ffh	; 70b8
; 23, AGARR FLOR: AT 55; ABSENT 41; SYSMESS 99; DONE
	defb 000h,037h,005h,029h,036h,063h,016h,0ffh	; 70c5
; 23, AGARR TODO: DOALL 255
	defb 055h,0ffh,0ffh	; 70cd
; 23, AGARR _: HASAT 15; SYSMESS 96; DONE
	defb 03ah,00fh,036h,060h,016h,0ffh	; 70d0
; 23, AGARR CORTE: PRESENT 52; SKIP 7
	defb 004h,034h,074h,007h,0ffh	; 70d6
; 23, AGARR CORTE: AT 18; NOUN2 92; CARRIED 43; COPYFF 54,2; CREATE 52; NOTEQ 2,252; NOTSAME 2,38; PUTO @2; SYSMESS 99; DONE
	defb 000h,012h,045h,05ch,008h,02bh,07dh,036h,002h,02ch,034h,04fh,002h,0fch,050h,002h	; 70db
	defb 026h,0e6h,002h,036h,063h,016h,0ffh	; 70eb
; 23, AGARR CORTE: AT 18; NOTEQ 44,92; SYSMESS 97; DONE
	defb 000h,012h,04fh,02ch,05ch,036h,061h,016h,0ffh	; 70f2
; 23, AGARR CACAO: AT 18; COPYFF 54,2; CREATE 38; NOTEQ 2,252; NOTSAME 2,38; PUTO @2; SYSMESS 99; DONE
	defb 000h,012h,07dh,036h,002h,02ch,026h,04fh,002h,0fch,050h,002h,026h,0e6h,002h,036h	; 70fb
	defb 063h,016h,0ffh	; 710b
; 23, AGARR BORLA: PRESENT 0; MESSAGE 215; DONE
	defb 004h,000h,026h,0d7h,016h,0ffh	; 710e
; 23, AGARR _: AT 42; HASAT 10; COPYFF 54,2; CREATE @51; NOTEQ 2,252; NOTSAME 2,38; PUTO @2; SYSMESS 99; DONE
	defb 000h,02ah,03ah,00ah,07dh,036h,002h,0ach,033h,04fh,002h,0fch,050h,002h,026h,0e6h	; 7114
	defb 002h,036h,063h,016h,0ffh	; 7124
; 23, AGARR HOJA: AT 42; ISAT 49,252; ISAT 50,252; SKIP 1
	defb 000h,02ah,037h,031h,0fch,037h,032h,0fch,074h,001h,0ffh	; 7129
; 23, AGARR HOJA: AT 42; ABSENT 49; SYSMESS 99; DESTROY 48; DONE
	defb 000h,02ah,005h,031h,036h,063h,02bh,030h,016h,0ffh	; 7134
; 23, AGARR _: AUTOG; DONE
	defb 01fh,016h,0ffh	; 713e
; 23, EMPUJ áRBOL: AT 17; ISNOTAT 21,252; SETCO 21; SYSMESS 25; DONE
	defb 000h,011h,058h,015h,0fch,038h,015h,036h,019h,016h,0ffh	; 7141
; 23, EMPUJ áRBOL: AT 17; CREATE 21; MESSAGE 183; DONE
	defb 000h,011h,02ch,015h,026h,0b7h,016h,0ffh	; 714c
; 23, EMPUJ _: PRESENT @51; SYSMESS 106; DONE
	defb 084h,033h,036h,06ah,016h,0ffh	; 7154
; 23, DESCR _: NOTEQ 43,3; SKIP 18
	defb 04fh,02bh,003h,074h,012h,0ffh	; 715a
; 23, DESCR _: NOTCARR @51; NOTDONE
	defb 089h,033h,067h,0ffh	; 7160
; 23, DESCR _: HASNAT 11; SKIP 6
	defb 03bh,00bh,074h,006h,0ffh	; 7164
; 23, DESCR _: NOTAT 44; SYSMESS 195; COPYFF 51,2; MINUS 2,33; PLUS 2,196; SYSMESS @2; SYSMESS 51; DONE
	defb 001h,02ch,036h,0c3h,07dh,033h,002h,032h,002h,021h,031h,002h,0c4h,0b6h,002h,036h	; 7169
	defb 033h,016h,0ffh	; 7179
; 23, DESCR _: MESSAGE 115; MES 116; EQ 51,33; MES 118; MESSAGE 123; MES 116; MES 118; MESSAGE 132; MES 116; MESSAGE 122; MESSAGE 117; MESSAGE 130; DONE
	defb 026h,073h,04dh,074h,00dh,033h,021h,04dh,076h,026h,07bh,04dh,074h,04dh,076h,026h	; 717c
	defb 084h,04dh,074h,026h,07ah,026h,075h,026h,082h,016h,0ffh	; 718c
; 23, DESCR RUBí: MES 118; MES 125; SYSMESS 51; MESSAGE 117; MES 116; MES 121; MES 128; MES 125; MESSAGE 126; DONE
	defb 04dh,076h,04dh,07dh,036h,033h,026h,075h,04dh,074h,04dh,079h,04dh,080h,04dh,07dh	; 7197
	defb 026h,07eh,016h,0ffh	; 71a7
; 23, DESCR ZAFIR: MES 119; MESSAGE 131; MESSAGE 117; MES 116; MES 121; MESSAGE 127; DONE
	defb 04dh,077h,026h,083h,026h,075h,04dh,074h,04dh,079h,026h,07fh,016h,0ffh	; 71ab
; 23, DESCR BRILL: MES 120; MESSAGE 131; MES 116; MES 118; MESSAGE 132; MESSAGE 117; MES 116; MES 121; MES 128; MESSAGE 129; DONE
	defb 04dh,078h,026h,083h,04dh,074h,04dh,076h,026h,084h,026h,075h,04dh,074h,04dh,079h	; 71b9
	defb 04dh,080h,026h,081h,016h,0ffh	; 71c9
; 23, DESCR ESMER: MES 118; MESSAGE 124; MES 116; MES 118; MESSAGE 132; MESSAGE 117; MES 116; MES 121; MES 128; MESSAGE 129; DONE
	defb 04dh,076h,026h,07ch,04dh,074h,04dh,076h,026h,084h,026h,075h,04dh,074h,04dh,079h	; 71cf
	defb 04dh,080h,026h,081h,016h,0ffh	; 71df
; 23, DESCR PRISM: MESSAGE 221; DONE
	defb 026h,0ddh,016h,0ffh	; 71e5
; 23, DESCR CUARZ: MESSAGE 222; DONE
	defb 026h,0deh,016h,0ffh	; 71e9
; 23, DESCR OBSER: NOTAT 41; MESSAGE 224; DONE
	defb 001h,029h,026h,0e0h,016h,0ffh	; 71ed
; 23, DESCR OBSER: GT 44,8; MESSAGE 225; DONE
	defb 00eh,02ch,008h,026h,0e1h,016h,0ffh	; 71f3
; 23, DESCR OBSER: NOUN2 1; SYSMESS 201; SYSMESS 202; SYSMESS 203; SYSMESS 48; EQ 212,255; LET 2,9; PROCESS 34; COPYFF 3,212
	defb 045h,001h,036h,0c9h,036h,0cah,036h,0cbh,036h,030h,00dh,0d4h,0ffh,033h,002h,009h	; 71fa
	defb 04bh,022h,07dh,003h,0d4h,0ffh	; 720a
; 23, DESCR OBSER: NOUN2 1; MES 228; MES 226; LET 3,211; ADD 212,3; SYSMESS @3; SYSMESS 51; DONE
	defb 045h,001h,04dh,0e4h,04dh,0e2h,033h,003h,0d3h,047h,0d4h,003h,0b6h,003h,036h,033h	; 7210
	defb 016h,0ffh	; 7220
; 23, DESCR OBSER: NOUN2 7; SYSMESS 201; SYSMESS 202; SYSMESS 209; ISAT 0,5; EQ 213,255; LET 2,9; PROCESS 34; COPYFF 3,213
	defb 045h,007h,036h,0c9h,036h,0cah,036h,0d1h,037h,000h,005h,00dh,0d5h,0ffh,033h,002h	; 7222
	defb 009h,04bh,022h,07dh,003h,0d5h,0ffh	; 7232
; 23, DESCR OBSER: NOUN2 7; SYSMESS 51; MES 228; ISAT 0,5; MES 226; LET 3,211; ADD 213,3; SYSMESS @3; SYSMESS 51; DONE
	defb 045h,007h,036h,033h,04dh,0e4h,037h,000h,005h,04dh,0e2h,033h,003h,0d3h,047h,0d5h	; 7239
	defb 003h,0b6h,003h,036h,033h,016h,0ffh	; 7249
; 23, DESCR OBSER: NOUN2 7; MESSAGE 227; DONE
	defb 045h,007h,026h,0e3h,016h,0ffh	; 7250
; 23, DESCR OBSER: SET 222; SYNONYM 44,173
	defb 02fh,0deh,024h,02ch,0adh,0ffh	; 7256
; 23, DESCR _: PREP 2; SYNONYM 44,255
	defb 044h,002h,024h,02ch,0ffh,0ffh	; 725c
; 23, DESCR _: RESTART
	defb 075h,0ffh	; 7262
; 23, EX TODO: SYSMESS 50; DONE
	defb 036h,032h,016h,0ffh	; 7264
; 23, EX FOSA: AT 26; DESC 26; DONE
	defb 000h,01ah,013h,01ah,016h,0ffh	; 7268
; 23, EX FOSA: AT 25; MES 94; SPACE; ISAT 58,26; MES 206; SYSMESS 48
	defb 000h,019h,04dh,05eh,039h,037h,03ah,01ah,04dh,0ceh,036h,030h,0ffh	; 726e
; 23, EX FOSA: AT 25; GOTO 26; LISTOBJ; GOTO 25
	defb 000h,019h,025h,01ah,03ch,025h,019h,0ffh	; 727b
; 23, EX FOSA: AT 25; NEWLINE; DONE
	defb 000h,019h,034h,016h,0ffh	; 7283
; 23, EX _: PREP 2; ABSENT @51; SYSMESS 26; DONE
	defb 044h,002h,085h,033h,036h,01ah,016h,0ffh	; 7288
; 23, EX _: PREP 2; HASAT 31; PROCESS 11; NEWLINE; DONE
	defb 044h,002h,03ah,01fh,04bh,00bh,034h,016h,0ffh	; 7290
; 23, EX _: PREP 2; HASAT 5; PROCESS 12; NEWLINE; DONE
	defb 044h,002h,03ah,005h,04bh,00ch,034h,016h,0ffh	; 7299
; 23, EX _: ABSENT @51; HASAT 9; HASAT 4; PROCESS 19; ISDONE; PRESENT @121; SKIP 1
	defb 085h,033h,03ah,009h,03ah,004h,04bh,013h,072h,084h,079h,074h,001h,0ffh	; 72a2
; 23, EX _: ABSENT @51; HASAT 9; PROCESS 16; ISNDONE; COPYFF 34,44; SYNONYM 44,140; WHATO
	defb 085h,033h,03ah,009h,04bh,010h,073h,07dh,022h,02ch,024h,02ch,08ch,064h,0ffh	; 72b0
; 23, EX VAINA: AT 17; MES 22; SYSMESS 51; DONE
	defb 000h,011h,04dh,016h,036h,033h,016h,0ffh	; 72bf
; 23, EX áRBOL: AT 17; MESSAGE 74; DONE
	defb 000h,011h,026h,04ah,016h,0ffh	; 72c7
; 23, EX áRBOL: AT 18; NOUN2 88; MESSAGE 75; DONE
	defb 000h,012h,045h,058h,026h,04bh,016h,0ffh	; 72cd
; 23, EX áRBOL: AT 18; NOUN2 118; MES 84; SYSMESS 51; DONE
	defb 000h,012h,045h,076h,04dh,054h,036h,033h,016h,0ffh	; 72d5
; 23, EX áRBOL: AT 18; SYSMESS 112; DONE
	defb 000h,012h,036h,070h,016h,0ffh	; 72df
; 23, EX CORTE: AT 18; MES 53; SYSMESS 51; DONE
	defb 000h,012h,04dh,035h,036h,033h,016h,0ffh	; 72e5
; 23, EX áRBOL: AT 42; NOUN2 89; MESSAGE 76; DONE
	defb 000h,02ah,045h,059h,026h,04ch,016h,0ffh	; 72ed
; 23, EX áRBOL: AT 42; NOUN2 90; MESSAGE 77; DONE
	defb 000h,02ah,045h,05ah,026h,04dh,016h,0ffh	; 72f5
; 23, EX áRBOL: AT 42; NOUN2 97; MESSAGE 78; DONE
	defb 000h,02ah,045h,061h,026h,04eh,016h,0ffh	; 72fd
; 23, EX áRBOL: AT 42; NOUN2 105; MESSAGE 79; DONE
	defb 000h,02ah,045h,069h,026h,04fh,016h,0ffh	; 7305
; 23, EX áRBOL: AT 42; SYSMESS 112; DONE
	defb 000h,02ah,036h,070h,016h,0ffh	; 730d
; 23, EX áRBOL: AT 30; MES 84; NOTZERO 220; MES 88
	defb 000h,01eh,04dh,054h,00ch,0dch,04dh,058h,0ffh	; 7313
; 23, EX áRBOL: AT 30; SYSMESS 51; DONE
	defb 000h,01eh,036h,033h,016h,0ffh	; 731c
; 23, EX CORTE: AT 30; SYSMESS 77; DONE
	defb 000h,01eh,036h,04dh,016h,0ffh	; 7322
; 23, EX áRBOL: AT 49; MES 84; NOTZERO 221; MES 88
	defb 000h,031h,04dh,054h,00ch,0ddh,04dh,058h,0ffh	; 7328
; 23, EX áRBOL: AT 49; SYSMESS 51; DONE
	defb 000h,031h,036h,033h,016h,0ffh	; 7331
; 23, EX áRBOL: AT 50; NOTZERO 215; MESSAGE 36; DONE
	defb 000h,032h,00ch,0d7h,026h,024h,016h,0ffh	; 7337
; 23, EX áRBOL: NOTDONE
	defb 067h,0ffh	; 733f
; 23, EX CORTE: AT 49; SYSMESS 77; DONE
	defb 000h,031h,036h,04dh,016h,0ffh	; 7341
; 23, EX RESIN: AT 30; NOTZERO 220; MES 69; SYSMESS 51; DONE
	defb 000h,01eh,00ch,0dch,04dh,045h,036h,033h,016h,0ffh	; 7347
; 23, EX RESIN: AT 49; NOTZERO 221; MES 70; SYSMESS 51; DONE
	defb 000h,031h,00ch,0ddh,04dh,046h,036h,033h,016h,0ffh	; 7351
; 23, EX CACTU: AT 55; MESSAGE 80; DONE
	defb 000h,037h,026h,050h,016h,0ffh	; 735b
; 23, EX FLOR: AT 55; MES 42; SYSMESS 51; DONE
	defb 000h,037h,04dh,02ah,036h,033h,016h,0ffh	; 7361
; 23, EX FACHA: AT 44; ISAT 0,5; MESSAGE 98; DONE
	defb 000h,02ch,037h,000h,005h,026h,062h,016h,0ffh	; 7369
; 23, EX FACHA: AT 44; MESSAGE 97; DONE
	defb 000h,02ch,026h,061h,016h,0ffh	; 7372
; 23, EX DISCO: AT 50; ZERO 216; MESSAGE 81; DONE
	defb 000h,032h,00bh,0d8h,026h,051h,016h,0ffh	; 7378
; 23, EX DISCO: AT 50; MES 82; SYSMESS 51; DONE
	defb 000h,032h,04dh,052h,036h,033h,016h,0ffh	; 7380
; 23, EX CHAC: AT 48; MESSAGE 83; DONE
	defb 000h,030h,026h,053h,016h,0ffh	; 7388
; 23, EX CHAC: AT 32; MESSAGE 104; DONE
	defb 000h,020h,026h,068h,016h,0ffh	; 738e
; 23, EX PUERT: AT 16; MESSAGE 93; DONE
	defb 000h,010h,026h,05dh,016h,0ffh	; 7394
; 23, EX ARAÑA: AT 16; ISAT 20,56; MES 21; SYSMESS 51; DONE
	defb 000h,010h,037h,014h,038h,04dh,015h,036h,033h,016h,0ffh	; 739a
; 23, EX CONO: AT 24; MESSAGE 86; DONE
	defb 000h,018h,026h,056h,016h,0ffh	; 73a5
; 23, EX MURO: AT 16; MES 91; ISAT 20,56; MES 92
	defb 000h,010h,04dh,05bh,037h,014h,038h,04dh,05ch,0ffh	; 73ab
; 23, EX MURO: AT 16; NEWLINE; DONE
	defb 000h,010h,034h,016h,0ffh	; 73b5
; 23, EX MURO: AT 55; MES 89; ISAT 15,56; MES 90
	defb 000h,037h,04dh,059h,037h,00fh,038h,04dh,05ah,0ffh	; 73ba
; 23, EX MURO: AT 55; NEWLINE; DONE
	defb 000h,037h,034h,016h,0ffh	; 73c4
; 23, EX PANA2: AT 55; ISAT 15,56; CARRIED 51; MES 193; SPACE; MES 16; SYSMESS 51; DONE
	defb 000h,037h,037h,00fh,038h,008h,033h,04dh,0c1h,039h,04dh,010h,036h,033h,016h,0ffh	; 73c9
; 23, EX PANA2: AT 55; ISAT 15,56; MESSAGE 192; DONE
	defb 000h,037h,037h,00fh,038h,026h,0c0h,016h,0ffh	; 73d9
; 23, EX ABEJA: AT 55; ISAT 15,56; NOTCARR 51; MESSAGE 192; DONE
	defb 000h,037h,037h,00fh,038h,009h,033h,026h,0c0h,016h,0ffh	; 73e2
; 23, EX ABEJA: AT 55; ISAT 15,56; CARRIED 51; MESSAGE 193; DONE
	defb 000h,037h,037h,00fh,038h,008h,033h,026h,0c1h,016h,0ffh	; 73ed
; 23, EX _: NOTAT 41; SKIP 7
	defb 001h,029h,074h,007h,0ffh	; 73f8
; 23, EX MURO: GT 44,8; SYSMESS 112; DONE
	defb 00eh,02ch,008h,036h,070h,016h,0ffh	; 73fd
; 23, EX MURO: NOUN2 8; MESSAGE 96; DONE
	defb 045h,008h,026h,060h,016h,0ffh	; 7404
; 23, EX MURO: MESSAGE 95; DONE
	defb 026h,05fh,016h,0ffh	; 740a
; 23, EX VENTA: GT 44,8; MESSAGE 111; DONE
	defb 00eh,02ch,008h,026h,06fh,016h,0ffh	; 740e
; 23, EX VENTA: EQ 44,8; SYSMESS 210; DONE
	defb 00dh,02ch,008h,036h,0d2h,016h,0ffh	; 7415
; 23, EX VENTA: SYSMESS 201; NOTZERO 222; CLEAR 222; SYSMESS 202
	defb 036h,0c9h,00ch,0deh,030h,0deh,036h,0cah,0ffh	; 741c
; 23, EX VENTA: LET 2,202; ADD 44,2; SYSMESS @2; SYSMESS 51; DONE
	defb 033h,002h,0cah,047h,02ch,002h,0b6h,002h,036h,033h,016h,0ffh	; 7425
; 23, EX MURO: AT 22; MESSAGE 113; DONE
	defb 000h,016h,026h,071h,016h,0ffh	; 7431
; 23, EX SUELO: AT 22; MESSAGE 99; DONE
	defb 000h,016h,026h,063h,016h,0ffh	; 7437
; 23, EX CHAPA: AT 22; MESSAGE 100; DONE
	defb 000h,016h,026h,064h,016h,0ffh	; 743d
; 23, EX LOSA: AT 22; MESSAGE 234; DONE
	defb 000h,016h,026h,0eah,016h,0ffh	; 7443
; 23, EX PILAR: AT 22; MESSAGE 112; DONE
	defb 000h,016h,026h,070h,016h,0ffh	; 7449
; 23, EX COLUM: AT 19; MESSAGE 101; DONE
	defb 000h,013h,026h,065h,016h,0ffh	; 744f
; 23, EX COLUM: AT 31; MESSAGE 101; DONE
	defb 000h,01fh,026h,065h,016h,0ffh	; 7455
; 23, EX COLUM: AT 32; NOTAT 33; MESSAGE 102; DONE
	defb 000h,020h,001h,021h,026h,066h,016h,0ffh	; 745b
; 23, EX COLUM: AT 32; NOTAT 33; MESSAGE 103; DONE
	defb 000h,020h,001h,021h,026h,067h,016h,0ffh	; 7463
; 23, EX MURO: AT 36; MESSAGE 107; DONE
	defb 000h,024h,026h,06bh,016h,0ffh	; 746b
; 23, EX VETA: AT 36; MESSAGE 108; DONE
	defb 000h,024h,026h,06ch,016h,0ffh	; 7471
; 23, EX GRADA: AT 55; MESSAGE 85; DONE
	defb 000h,037h,026h,055h,016h,0ffh	; 7477
; 23, EX BANCA: AT 55; ABSENT 2; MESSAGE 9; ISAT 2,56; MESSAGE 10; CREATE 2; DONE
	defb 000h,037h,005h,002h,026h,009h,037h,002h,038h,026h,00ah,02ch,002h,016h,0ffh	; 747d
; 23, EX BANCA: AT 55; ABSENT 2; DONE
	defb 000h,037h,005h,002h,016h,0ffh	; 748c
; 23, EX INSCR: AT 37; MESSAGE 87; DONE
	defb 000h,025h,026h,057h,016h,0ffh	; 7492
; 23, EX TUMBA: AT 35; MESSAGE 114; DONE
	defb 000h,023h,026h,072h,016h,0ffh	; 7498
; 23, EX AKAB: NEWTEXT; AT 44; RESTART
	defb 05ch,000h,02ch,075h,0ffh	; 749e
; 23, EX _: PROCESS 7; ISNDONE; SYSMESS 77
	defb 04bh,007h,073h,036h,04dh,0ffh	; 74a3
; 23, GIRA ANILL: WORN 27; AT 28; ZERO 230; LET 230,30; MESSAGE 133; COPYFF @226,2; CREATE @2; PLUS 226,1; ANYKEY; CLS; RESTART
	defb 006h,01bh,000h,01ch,00bh,0e6h,033h,0e6h,01eh,026h,085h,0fdh,0e2h,002h,0ach,002h	; 74a9
	defb 031h,0e2h,001h,018h,01dh,075h,0ffh	; 74b9
; 23, GIRA ANILL: WORN 27; PROCESS 31; MESSAGE 133; DONE
	defb 006h,01bh,04bh,01fh,026h,085h,016h,0ffh	; 74c0
; 23, GIRA _: CARRIED @51; OK
	defb 088h,033h,017h,0ffh	; 74c8
; 23, CUBRE DISCO: NOUN2 103; AT 50; CARRIED 57; CREATE 57; SET 216; MES 194; SYSMESS 64; NEWLINE; DONE
	defb 045h,067h,000h,032h,008h,039h,02ch,039h,02fh,0d8h,04dh,0c2h,036h,040h,034h,016h	; 74cc
	defb 0ffh	; 74dc
; 23, ROMPE _: PRESENT @51; SYSMESS 50; DONE
	defb 084h,033h,036h,032h,016h,0ffh	; 74dd
; 23, SANGR áRBOL: AT 30; CARRIED 43; ZERO 220; SET 220; MESSAGE 190; DONE
	defb 000h,01eh,008h,02bh,00bh,0dch,02fh,0dch,026h,0beh,016h,0ffh	; 74e3
; 23, SANGR áRBOL: AT 30; NOTZERO 220; SYSMESS 76; DONE
	defb 000h,01eh,00ch,0dch,036h,04ch,016h,0ffh	; 74ef
; 23, SANGR áRBOL: AT 49; CARRIED 43; ZERO 221; SET 221; MESSAGE 190; DONE
	defb 000h,031h,008h,02bh,00bh,0ddh,02fh,0ddh,026h,0beh,016h,0ffh	; 74f7
; 23, SANGR áRBOL: AT 49; NOTZERO 221; SYSMESS 76; DONE
	defb 000h,031h,00ch,0ddh,036h,04ch,016h,0ffh	; 7503
; 23, PICA MURO: AT 36; ISAT 24,56; CARRIED 45; NOTCARR 46; MESSAGE 14; DONE
	defb 000h,024h,037h,018h,038h,008h,02dh,009h,02eh,026h,00eh,016h,0ffh	; 750b
; 23, PICA MURO: AT 36; ISAT 24,56; NOTCARR 45; CARRIED 46; MESSAGE 33; DONE
	defb 000h,024h,037h,018h,038h,009h,02dh,008h,02eh,026h,021h,016h,0ffh	; 7518
; 23, PICA MURO: AT 36; ISAT 24,56; CARRIED 45; CARRIED 46; MESSAGE 38; CREATE 24; DONE
	defb 000h,024h,037h,018h,038h,008h,02dh,008h,02eh,026h,026h,02ch,018h,016h,0ffh	; 7525
; 23, PICA _: SYSMESS 50; DONE
	defb 036h,032h,016h,0ffh	; 7534
; 23, UNTA LíQUI: PROCESS 19; ISDONE; PRESENT @121; MES 197; MINUS @123,10; NOTZERO 232; NOTEQ 232,255; MES 198
	defb 04bh,013h,072h,084h,079h,04dh,0c5h,0b2h,07bh,00ah,00ch,0e8h,04fh,0e8h,0ffh,04dh	; 7538
	defb 0c6h,0ffh	; 7548
; 23, UNTA LíQUI: PRESENT @121; SET 232; NEWLINE; DONE
	defb 084h,079h,02fh,0e8h,034h,016h,0ffh	; 754a
; 23, UNTA LíQUI: SYSMESS 26; DONE
	defb 036h,01ah,016h,0ffh	; 7551
; 23, GOLPE VAINA: PROCESS 17; NOTEQ 25,255; NOTCARR @25; SETCO @25; SYSMESS 49; DONE
	defb 04bh,011h,04fh,019h,0ffh,089h,019h,0b8h,019h,036h,031h,016h,0ffh	; 7555
; 23, GOLPE VAINA: ABSENT 21; PROCESS 16; ISNDONE; SYSMESS 26; DONE
	defb 005h,015h,04bh,010h,073h,036h,01ah,016h,0ffh	; 7562
; 23, GOLPE VAINA: NOTEQ 25,46; NOTEQ 25,20; MESSAGE 184; DONE
	defb 04fh,019h,02eh,04fh,019h,014h,026h,0b8h,016h,0ffh	; 756b
; 23, GOLPE VAINA: MES 185; ABSENT 21; DESTROY 21; SETCO @2; HASAT 14; DESTROY @2; MES 186; MES 187; MESSAGE 188; DONE
	defb 04dh,0b9h,005h,015h,02bh,015h,0b8h,002h,03ah,00eh,0abh,002h,04dh,0bah,04dh,0bbh	; 7575
	defb 026h,0bch,016h,0ffh	; 7585
; 23, GOLPE VAINA: MES 187; ABSENT 21; MESSAGE 189; PROCESS 19; ISDONE; LET @124,62; COPYFF @125,2; COPYBF @123,2; DONE
	defb 04dh,0bbh,005h,015h,026h,0bdh,04bh,013h,072h,0b3h,07ch,03eh,0fdh,07dh,002h,0feh	; 7589
	defb 07bh,002h,016h,0ffh	; 7599
; 23, GOLPE VAINA: DESTROY 21; MESSAGE 188; DONE
	defb 02bh,015h,026h,0bch,016h,0ffh	; 759d
; 23, GOLPE _: SYSMESS 50; DONE
	defb 036h,032h,016h,0ffh	; 75a3
; 23, ARROJ TODO: DOALL 254
	defb 055h,0feh,0ffh	; 75a7
; 23, ARROJ _: CARRIED @51; MESSAGE 204; PUTO 26; DONE
	defb 088h,033h,026h,0cch,066h,01ah,016h,0ffh	; 75aa
; 23, HACER CIGAR: CARRIED 48; MESSAGE 180; DONE
	defb 008h,030h,026h,0b4h,016h,0ffh	; 75b2
; 23, HACER CIGAR: CARRIED 49; MESSAGE 181; SWAP 50,49; DONE
	defb 008h,031h,026h,0b5h,02dh,032h,031h,016h,0ffh	; 75b8
; 23, FúMAT PIPA: CARRIED 51; MESSAGE 218; DONE
	defb 008h,033h,026h,0dah,016h,0ffh	; 75c1
; 23, ENCEN _: ABSENT 51; ABSENT 0; SETCO 0; COPYFF 51,4; SETCO 0; PROCESS 16; SETCO @4; MESSAGE 213; DONE
	defb 005h,033h,005h,000h,038h,000h,07dh,033h,004h,038h,000h,04bh,010h,0b8h,004h,026h	; 75c7
	defb 0d5h,016h,0ffh	; 75d7
; 23, ENCEN _: ABSENT @51; PROCESS 16; ISNDONE; SYSMESS 26; DONE
	defb 085h,033h,04bh,010h,073h,036h,01ah,016h,0ffh	; 75da
; 23, ENCEN BORLA: ISAT 55,3; SYSMESS 26; DONE
	defb 037h,037h,003h,036h,01ah,016h,0ffh	; 75e3
; 23, ENCEN BORLA: ISNOTAT 0,252; SYSMESS 76; DONE
	defb 058h,000h,0fch,036h,04ch,016h,0ffh	; 75ea
; 23, ENCEN BORLA: MESSAGE 214; SWAP 55,0; CARRIED 0; MESSAGE 215; SETCO 55; CREATE 0
	defb 026h,0d6h,02dh,037h,000h,008h,000h,026h,0d7h,038h,037h,02ch,000h,0ffh	; 75f1
; 23, ENCEN BORLA: ISAT 0,5; MES 219; SYSMESS 51; DONE
	defb 037h,000h,005h,04dh,0dbh,036h,033h,016h,0ffh	; 75ff
; 23, ENCEN BORLA: DONE
	defb 016h,0ffh	; 7608
; 23, ENCEN CIGAR: MESSAGE 182; DESTROY 50; DONE
	defb 026h,0b6h,02bh,032h,016h,0ffh	; 760a
; 23, ENCEN _: SYSMESS 50; DONE
	defb 036h,032h,016h,0ffh	; 7610
; 23, APAGA _: ABSENT @51; PROCESS 16; ISNDONE; SYSMESS 26; DONE
	defb 085h,033h,04bh,010h,073h,036h,01ah,016h,0ffh	; 7614
; 23, APAGA BORLA: ISNOTAT 0,252; SWAP 55,0; MESSAGE 216; DONE
	defb 058h,000h,0fch,02dh,037h,000h,026h,0d8h,016h,0ffh	; 761d
; 23, APAGA PIPA: MESSAGE 217; DONE
	defb 026h,0d9h,016h,0ffh	; 7627
; 23, APAGA _: SYSMESS 76; DONE
	defb 036h,04ch,016h,0ffh	; 762b
; 23, TOCA CONO: NOUN2 101; AT 24; CARRIED 53; MESSAGE 211; SWAP 54,53; DONE
	defb 045h,065h,000h,018h,008h,035h,026h,0d3h,02dh,036h,035h,016h,0ffh	; 762f
; 23, TOCA CONO: NOUN2 101; SYSMESS 26; DONE
	defb 045h,065h,036h,01ah,016h,0ffh	; 763c
; 23, TOCA _: PRESENT @51; OK
	defb 084h,033h,017h,0ffh	; 7642
; 23, TOCA _: SYSMESS 6; DONE
	defb 036h,006h,016h,0ffh	; 7646

; ----- proceso 23: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_23:
; DIBUJ _
	defb 02eh,0ffh,04eh,06ch	; 764a
; T _
	defb 02fh,0ffh,052h,06ch	; 764e
; GRABA ABEJA
	defb 055h,0b0h,058h,06ch	; 7652
; GRABA _
	defb 055h,0ffh,05dh,06ch	; 7656
; CARGA ABEJA
	defb 056h,0b0h,061h,06ch	; 765a
; CARGA ABEJA
	defb 056h,0b0h,067h,06ch	; 765e
; CARGA _
	defb 056h,0ffh,069h,06ch	; 7662
; ACABA _
	defb 02bh,0ffh,06fh,06ch	; 7666
; ACABA _
	defb 02bh,0ffh,074h,06ch	; 766a
; SALID Sí
	defb 032h,030h,076h,06ch	; 766e
; SALID NO
	defb 032h,006h,07eh,06ch	; 7672
; SALID _
	defb 032h,0ffh,086h,06ch	; 7676
; I _
	defb 029h,0ffh,08ah,06ch	; 767a
; I _
	defb 029h,0ffh,092h,06ch	; 767e
; I _
	defb 029h,0ffh,099h,06ch	; 7682
; I _
	defb 029h,0ffh,09eh,06ch	; 7686
; DORMI _
	defb 028h,0ffh,0a5h,06ch	; 768a
; SALTA _
	defb 00dh,0ffh,0a9h,06ch	; 768e
; E _
	defb 003h,0ffh,0aeh,06ch	; 7692
; O _
	defb 004h,0ffh,0b4h,06ch	; 7696
; O _
	defb 004h,0ffh,0bch,06ch	; 769a
; O _
	defb 004h,0ffh,0c5h,06ch	; 769e
; SAL _
	defb 00ch,0ffh,0cbh,06ch	; 76a2
; E _
	defb 003h,0ffh,0d1h,06ch	; 76a6
; E _
	defb 003h,0ffh,0dah,06ch	; 76aa
; AB _
	defb 00ah,0ffh,0e0h,06ch	; 76ae
; AB _
	defb 00ah,0ffh,0f0h,06ch	; 76b2
; AB _
	defb 00ah,0ffh,003h,06dh	; 76b6
; AB _
	defb 00ah,0ffh,015h,06dh	; 76ba
; CóMET TODO
	defb 046h,031h,01eh,06dh	; 76be
; CóMET _
	defb 046h,0ffh,021h,06dh	; 76c2
; CóMET _
	defb 046h,0ffh,029h,06dh	; 76c6
; CóMET _
	defb 046h,0ffh,02fh,06dh	; 76ca
; CóMET BOTóN
	defb 046h,06eh,03fh,06dh	; 76ce
; CóMET BOTóN
	defb 046h,06eh,046h,06dh	; 76d2
; CóMET BOTóN
	defb 046h,06eh,052h,06dh	; 76d6
; BéBET _
	defb 045h,0ffh,058h,06dh	; 76da
; BéBET _
	defb 045h,0ffh,05dh,06dh	; 76de
; BéBET _
	defb 045h,0ffh,064h,06dh	; 76e2
; BéBET _
	defb 045h,0ffh,06bh,06dh	; 76e6
; BéBET _
	defb 045h,0ffh,075h,06dh	; 76ea
; BéBET _
	defb 045h,0ffh,07bh,06dh	; 76ee
; BéBET _
	defb 045h,0ffh,083h,06dh	; 76f2
; BéBET CHICH
	defb 045h,075h,097h,06dh	; 76f6
; BéBET BELCH
	defb 045h,076h,09fh,06dh	; 76fa
; ECHA ACEIT
	defb 038h,072h,0a7h,06dh	; 76fe
; ECHA DISOL
	defb 038h,073h,0b5h,06dh	; 7702
; ECHA ACEIT
	defb 038h,072h,0c3h,06dh	; 7706
; ECHA ACEIT
	defb 038h,072h,0cdh,06dh	; 770a
; ECHA ACEIT
	defb 038h,072h,0d3h,06dh	; 770e
; ECHA ACEIT
	defb 038h,072h,0e0h,06dh	; 7712
; ECHA ACEIT
	defb 038h,072h,0e4h,06dh	; 7716
; ECHA ACEIT
	defb 038h,072h,0ech,06dh	; 771a
; ECHA ACEIT
	defb 038h,072h,0f8h,06dh	; 771e
; ECHA ACEIT
	defb 038h,072h,0fch,06dh	; 7722
; ECHA DISOL
	defb 038h,073h,002h,06eh	; 7726
; ECHA DISOL
	defb 038h,073h,00ah,06eh	; 772a
; ECHA DISOL
	defb 038h,073h,018h,06eh	; 772e
; ECHA DISOL
	defb 038h,073h,01ch,06eh	; 7732
; ECHA DISOL
	defb 038h,073h,024h,06eh	; 7736
; ECHA DISOL
	defb 038h,073h,030h,06eh	; 773a
; ECHA DISOL
	defb 038h,073h,034h,06eh	; 773e
; VACIA _
	defb 036h,0ffh,03ah,06eh	; 7742
; VACIA _
	defb 036h,0ffh,047h,06eh	; 7746
; VACIA _
	defb 036h,0ffh,05dh,06eh	; 774a
; VACIA _
	defb 036h,0ffh,063h,06eh	; 774e
; VACIA _
	defb 036h,0ffh,069h,06eh	; 7752
; VACIA _
	defb 036h,0ffh,073h,06eh	; 7756
; LLENA _
	defb 037h,0ffh,075h,06eh	; 775a
; LLENA _
	defb 037h,0ffh,07ch,06eh	; 775e
; LLENA _
	defb 037h,0ffh,099h,06eh	; 7762
; LLENA _
	defb 037h,0ffh,0b6h,06eh	; 7766
; LLENA _
	defb 037h,0ffh,0dbh,06eh	; 776a
; LLENA _
	defb 037h,0ffh,0edh,06eh	; 776e
; LLENA _
	defb 037h,0ffh,0f3h,06eh	; 7772
; LLENA _
	defb 037h,0ffh,0f9h,06eh	; 7776
; LLENA _
	defb 037h,0ffh,00ah,06fh	; 777a
; ABRE _
	defb 05ah,0ffh,00ch,06fh	; 777e
; ABRE LOSA
	defb 05ah,0a1h,011h,06fh	; 7782
; ABRE _
	defb 05ah,0ffh,017h,06fh	; 7786
; ABRE _
	defb 05ah,0ffh,020h,06fh	; 778a
; ABRE _
	defb 05ah,0ffh,023h,06fh	; 778e
; ABRE _
	defb 05ah,0ffh,02ch,06fh	; 7792
; ABRE _
	defb 05ah,0ffh,030h,06fh	; 7796
; ABRE _
	defb 05ah,0ffh,045h,06fh	; 779a
; ABRE _
	defb 05ah,0ffh,052h,06fh	; 779e
; ABRE AMPOL
	defb 05ah,049h,056h,06fh	; 77a2
; ABRE _
	defb 05ah,0ffh,05eh,06fh	; 77a6
; CERRA LOSA
	defb 05bh,0a1h,061h,06fh	; 77aa
; CERRA _
	defb 05bh,0ffh,06bh,06fh	; 77ae
; DEJA TODO
	defb 04ch,031h,06eh,06fh	; 77b2
; DEJA _
	defb 04ch,0ffh,071h,06fh	; 77b6
; QUITA TODO
	defb 048h,031h,074h,06fh	; 77ba
; QUITA _
	defb 048h,0ffh,077h,06fh	; 77be
; PON TODO
	defb 047h,031h,07ah,06fh	; 77c2
; PON _
	defb 047h,0ffh,07dh,06fh	; 77c6
; PON _
	defb 047h,0ffh,07fh,06fh	; 77ca
; INTRO LLAVE
	defb 049h,06bh,081h,06fh	; 77ce
; INTRO LLAVE
	defb 049h,06bh,08fh,06fh	; 77d2
; INTRO LLAVE
	defb 049h,06bh,0a4h,06fh	; 77d6
; INTRO _
	defb 049h,0ffh,0b0h,06fh	; 77da
; INTRO _
	defb 049h,0ffh,0b9h,06fh	; 77de
; INTRO _
	defb 049h,0ffh,0beh,06fh	; 77e2
; INTRO _
	defb 049h,0ffh,0c6h,06fh	; 77e6
; INTRO _
	defb 049h,0ffh,0d4h,06fh	; 77ea
; INTRO TODO
	defb 049h,031h,0e2h,06fh	; 77ee
; INTRO _
	defb 049h,0ffh,0e5h,06fh	; 77f2
; INTRO _
	defb 049h,0ffh,0ebh,06fh	; 77f6
; INTRO MANTA
	defb 049h,067h,0f7h,06fh	; 77fa
; INTRO CUARZ
	defb 049h,04eh,0ffh,06fh	; 77fe
; INTRO _
	defb 049h,0ffh,00ah,070h	; 7802
; INTRO _
	defb 049h,0ffh,01fh,070h	; 7806
; INTRO _
	defb 049h,0ffh,02dh,070h	; 780a
; INTRO _
	defb 049h,0ffh,03bh,070h	; 780e
; INTRO _
	defb 049h,0ffh,047h,070h	; 7812
; INTRO _
	defb 049h,0ffh,054h,070h	; 7816
; INTRO _
	defb 049h,0ffh,05ch,070h	; 781a
; SACA _
	defb 04ah,0ffh,060h,070h	; 781e
; SACA _
	defb 04ah,0ffh,067h,070h	; 7822
; SACA _
	defb 04ah,0ffh,06eh,070h	; 7826
; SACA _
	defb 04ah,0ffh,07ch,070h	; 782a
; SACA TODO
	defb 04ah,031h,08ah,070h	; 782e
; SACA _
	defb 04ah,0ffh,08dh,070h	; 7832
; AGARR _
	defb 04bh,0ffh,091h,070h	; 7836
; AGARR ARAÑA
	defb 04bh,04ah,099h,070h	; 783a
; AGARR PANA2
	defb 04bh,045h,0a1h,070h	; 783e
; AGARR PANA2
	defb 04bh,045h,0ach,070h	; 7842
; AGARR FLOR
	defb 04bh,07ah,0b8h,070h	; 7846
; AGARR FLOR
	defb 04bh,07ah,0c5h,070h	; 784a
; AGARR TODO
	defb 04bh,031h,0cdh,070h	; 784e
; AGARR _
	defb 04bh,0ffh,0d0h,070h	; 7852
; AGARR CORTE
	defb 04bh,064h,0d6h,070h	; 7856
; AGARR CORTE
	defb 04bh,064h,0dbh,070h	; 785a
; AGARR CORTE
	defb 04bh,064h,0f2h,070h	; 785e
; AGARR CACAO
	defb 04bh,058h,0fbh,070h	; 7862
; AGARR BORLA
	defb 04bh,032h,00eh,071h	; 7866
; AGARR _
	defb 04bh,0ffh,014h,071h	; 786a
; AGARR HOJA
	defb 04bh,061h,029h,071h	; 786e
; AGARR HOJA
	defb 04bh,061h,034h,071h	; 7872
; AGARR _
	defb 04bh,0ffh,03eh,071h	; 7876
; EMPUJ áRBOL
	defb 051h,08ch,041h,071h	; 787a
; EMPUJ áRBOL
	defb 051h,08ch,04ch,071h	; 787e
; EMPUJ _
	defb 051h,0ffh,054h,071h	; 7882
; DESCR _
	defb 02ah,0ffh,05ah,071h	; 7886
; DESCR _
	defb 02ah,0ffh,060h,071h	; 788a
; DESCR _
	defb 02ah,0ffh,064h,071h	; 788e
; DESCR _
	defb 02ah,0ffh,069h,071h	; 7892
; DESCR _
	defb 02ah,0ffh,07ch,071h	; 7896
; DESCR RUBí
	defb 02ah,054h,097h,071h	; 789a
; DESCR ZAFIR
	defb 02ah,055h,0abh,071h	; 789e
; DESCR BRILL
	defb 02ah,056h,0b9h,071h	; 78a2
; DESCR ESMER
	defb 02ah,057h,0cfh,071h	; 78a6
; DESCR PRISM
	defb 02ah,04ch,0e5h,071h	; 78aa
; DESCR CUARZ
	defb 02ah,04eh,0e9h,071h	; 78ae
; DESCR OBSER
	defb 02ah,079h,0edh,071h	; 78b2
; DESCR OBSER
	defb 02ah,079h,0f3h,071h	; 78b6
; DESCR OBSER
	defb 02ah,079h,0fah,071h	; 78ba
; DESCR OBSER
	defb 02ah,079h,010h,072h	; 78be
; DESCR OBSER
	defb 02ah,079h,022h,072h	; 78c2
; DESCR OBSER
	defb 02ah,079h,039h,072h	; 78c6
; DESCR OBSER
	defb 02ah,079h,050h,072h	; 78ca
; DESCR OBSER
	defb 02ah,079h,056h,072h	; 78ce
; DESCR _
	defb 02ah,0ffh,05ch,072h	; 78d2
; DESCR _
	defb 02ah,0ffh,062h,072h	; 78d6
; EX TODO
	defb 02ch,031h,064h,072h	; 78da
; EX FOSA
	defb 02ch,093h,068h,072h	; 78de
; EX FOSA
	defb 02ch,093h,06eh,072h	; 78e2
; EX FOSA
	defb 02ch,093h,07bh,072h	; 78e6
; EX FOSA
	defb 02ch,093h,083h,072h	; 78ea
; EX _
	defb 02ch,0ffh,088h,072h	; 78ee
; EX _
	defb 02ch,0ffh,090h,072h	; 78f2
; EX _
	defb 02ch,0ffh,099h,072h	; 78f6
; EX _
	defb 02ch,0ffh,0a2h,072h	; 78fa
; EX _
	defb 02ch,0ffh,0b0h,072h	; 78fe
; EX VAINA
	defb 02ch,04bh,0bfh,072h	; 7902
; EX áRBOL
	defb 02ch,08ch,0c7h,072h	; 7906
; EX áRBOL
	defb 02ch,08ch,0cdh,072h	; 790a
; EX áRBOL
	defb 02ch,08ch,0d5h,072h	; 790e
; EX áRBOL
	defb 02ch,08ch,0dfh,072h	; 7912
; EX CORTE
	defb 02ch,064h,0e5h,072h	; 7916
; EX áRBOL
	defb 02ch,08ch,0edh,072h	; 791a
; EX áRBOL
	defb 02ch,08ch,0f5h,072h	; 791e
; EX áRBOL
	defb 02ch,08ch,0fdh,072h	; 7922
; EX áRBOL
	defb 02ch,08ch,005h,073h	; 7926
; EX áRBOL
	defb 02ch,08ch,00dh,073h	; 792a
; EX áRBOL
	defb 02ch,08ch,013h,073h	; 792e
; EX áRBOL
	defb 02ch,08ch,01ch,073h	; 7932
; EX CORTE
	defb 02ch,064h,022h,073h	; 7936
; EX áRBOL
	defb 02ch,08ch,028h,073h	; 793a
; EX áRBOL
	defb 02ch,08ch,031h,073h	; 793e
; EX áRBOL
	defb 02ch,08ch,037h,073h	; 7942
; EX áRBOL
	defb 02ch,08ch,03fh,073h	; 7946
; EX CORTE
	defb 02ch,064h,041h,073h	; 794a
; EX RESIN
	defb 02ch,071h,047h,073h	; 794e
; EX RESIN
	defb 02ch,071h,051h,073h	; 7952
; EX CACTU
	defb 02ch,08fh,05bh,073h	; 7956
; EX FLOR
	defb 02ch,07ah,061h,073h	; 795a
; EX FACHA
	defb 02ch,094h,069h,073h	; 795e
; EX FACHA
	defb 02ch,094h,072h,073h	; 7962
; EX DISCO
	defb 02ch,08dh,078h,073h	; 7966
; EX DISCO
	defb 02ch,08dh,080h,073h	; 796a
; EX CHAC
	defb 02ch,08eh,088h,073h	; 796e
; EX CHAC
	defb 02ch,08eh,08eh,073h	; 7972
; EX PUERT
	defb 02ch,092h,094h,073h	; 7976
; EX ARAÑA
	defb 02ch,04ah,09ah,073h	; 797a
; EX CONO
	defb 02ch,0a2h,0a5h,073h	; 797e
; EX MURO
	defb 02ch,091h,0abh,073h	; 7982
; EX MURO
	defb 02ch,091h,0b5h,073h	; 7986
; EX MURO
	defb 02ch,091h,0bah,073h	; 798a
; EX MURO
	defb 02ch,091h,0c4h,073h	; 798e
; EX PANA2
	defb 02ch,045h,0c9h,073h	; 7992
; EX PANA2
	defb 02ch,045h,0d9h,073h	; 7996
; EX ABEJA
	defb 02ch,0b0h,0e2h,073h	; 799a
; EX ABEJA
	defb 02ch,0b0h,0edh,073h	; 799e
; EX _
	defb 02ch,0ffh,0f8h,073h	; 79a2
; EX MURO
	defb 02ch,091h,0fdh,073h	; 79a6
; EX MURO
	defb 02ch,091h,004h,074h	; 79aa
; EX MURO
	defb 02ch,091h,00ah,074h	; 79ae
; EX VENTA
	defb 02ch,0adh,00eh,074h	; 79b2
; EX VENTA
	defb 02ch,0adh,015h,074h	; 79b6
; EX VENTA
	defb 02ch,0adh,01ch,074h	; 79ba
; EX VENTA
	defb 02ch,0adh,025h,074h	; 79be
; EX MURO
	defb 02ch,091h,031h,074h	; 79c2
; EX SUELO
	defb 02ch,095h,037h,074h	; 79c6
; EX CHAPA
	defb 02ch,096h,03dh,074h	; 79ca
; EX LOSA
	defb 02ch,0a1h,043h,074h	; 79ce
; EX PILAR
	defb 02ch,090h,049h,074h	; 79d2
; EX COLUM
	defb 02ch,0abh,04fh,074h	; 79d6
; EX COLUM
	defb 02ch,0abh,055h,074h	; 79da
; EX COLUM
	defb 02ch,0abh,05bh,074h	; 79de
; EX COLUM
	defb 02ch,0abh,063h,074h	; 79e2
; EX MURO
	defb 02ch,091h,06bh,074h	; 79e6
; EX VETA
	defb 02ch,0aah,071h,074h	; 79ea
; EX GRADA
	defb 02ch,0a3h,077h,074h	; 79ee
; EX BANCA
	defb 02ch,034h,07dh,074h	; 79f2
; EX BANCA
	defb 02ch,034h,08ch,074h	; 79f6
; EX INSCR
	defb 02ch,0aeh,092h,074h	; 79fa
; EX TUMBA
	defb 02ch,0ach,098h,074h	; 79fe
; EX AKAB
	defb 02ch,0a6h,09eh,074h	; 7a02
; EX _
	defb 02ch,0ffh,0a3h,074h	; 7a06
; GIRA ANILL
	defb 052h,050h,0a9h,074h	; 7a0a
; GIRA ANILL
	defb 052h,050h,0c0h,074h	; 7a0e
; GIRA _
	defb 052h,0ffh,0c8h,074h	; 7a12
; CUBRE DISCO
	defb 039h,08dh,0cch,074h	; 7a16
; ROMPE _
	defb 053h,0ffh,0ddh,074h	; 7a1a
; SANGR áRBOL
	defb 03ch,08ch,0e3h,074h	; 7a1e
; SANGR áRBOL
	defb 03ch,08ch,0efh,074h	; 7a22
; SANGR áRBOL
	defb 03ch,08ch,0f7h,074h	; 7a26
; SANGR áRBOL
	defb 03ch,08ch,003h,075h	; 7a2a
; PICA MURO
	defb 03bh,091h,00bh,075h	; 7a2e
; PICA MURO
	defb 03bh,091h,018h,075h	; 7a32
; PICA MURO
	defb 03bh,091h,025h,075h	; 7a36
; PICA _
	defb 03bh,0ffh,034h,075h	; 7a3a
; UNTA LíQUI
	defb 044h,06ch,038h,075h	; 7a3e
; UNTA LíQUI
	defb 044h,06ch,04ah,075h	; 7a42
; UNTA LíQUI
	defb 044h,06ch,051h,075h	; 7a46
; GOLPE VAINA
	defb 03fh,04bh,055h,075h	; 7a4a
; GOLPE VAINA
	defb 03fh,04bh,062h,075h	; 7a4e
; GOLPE VAINA
	defb 03fh,04bh,06bh,075h	; 7a52
; GOLPE VAINA
	defb 03fh,04bh,075h,075h	; 7a56
; GOLPE VAINA
	defb 03fh,04bh,089h,075h	; 7a5a
; GOLPE VAINA
	defb 03fh,04bh,09dh,075h	; 7a5e
; GOLPE _
	defb 03fh,0ffh,0a3h,075h	; 7a62
; ARROJ TODO
	defb 04dh,031h,0a7h,075h	; 7a66
; ARROJ _
	defb 04dh,0ffh,0aah,075h	; 7a6a
; HACER CIGAR
	defb 057h,062h,0b2h,075h	; 7a6e
; HACER CIGAR
	defb 057h,062h,0b8h,075h	; 7a72
; FúMAT PIPA
	defb 03eh,063h,0c1h,075h	; 7a76
; ENCEN _
	defb 05dh,0ffh,0c7h,075h	; 7a7a
; ENCEN _
	defb 05dh,0ffh,0dah,075h	; 7a7e
; ENCEN BORLA
	defb 05dh,032h,0e3h,075h	; 7a82
; ENCEN BORLA
	defb 05dh,032h,0eah,075h	; 7a86
; ENCEN BORLA
	defb 05dh,032h,0f1h,075h	; 7a8a
; ENCEN BORLA
	defb 05dh,032h,0ffh,075h	; 7a8e
; ENCEN BORLA
	defb 05dh,032h,008h,076h	; 7a92
; ENCEN CIGAR
	defb 05dh,062h,00ah,076h	; 7a96
; ENCEN _
	defb 05dh,0ffh,010h,076h	; 7a9a
; APAGA _
	defb 05eh,0ffh,014h,076h	; 7a9e
; APAGA BORLA
	defb 05eh,032h,01dh,076h	; 7aa2
; APAGA PIPA
	defb 05eh,063h,027h,076h	; 7aa6
; APAGA _
	defb 05eh,0ffh,02bh,076h	; 7aaa
; TOCA CONO
	defb 03dh,0a2h,02fh,076h	; 7aae
; TOCA CONO
	defb 03dh,0a2h,03ch,076h	; 7ab2
; TOCA _
	defb 03dh,0ffh,042h,076h	; 7ab6
; TOCA _
	defb 03dh,0ffh,046h,076h	; 7aba
; fin del proceso 23
	defb 000h,000h	; 7abe
; 24, _ _: AT 44; ISAT 0,5; SETCO 0; SYSMESS 48; MES 219
	defb 000h,02ch,037h,000h,005h,038h,000h,036h,030h,04dh,0dbh,0ffh	; 7ac0
; 24, _ _: AT 50; NOTZERO 215; MES 166
	defb 000h,032h,00ch,0d7h,04dh,0a6h,0ffh	; 7acc
; 24, _ _: AT 35; EQ 166,255; MES 13
	defb 000h,023h,00dh,0a6h,0ffh,04dh,00dh,0ffh	; 7ad3
; 24, _ _: AT 26; ISAT 58,26; SYSMESS 48; MES 206
	defb 000h,01ah,037h,03ah,01ah,036h,030h,04dh,0ceh,0ffh	; 7adb
; 24, _ _: AT 50; NOTZERO 216; SYSMESS 48; MES 82; DESTROY 57
	defb 000h,032h,00ch,0d8h,036h,030h,04dh,052h,02bh,039h,0ffh	; 7ae5
; 24, _ _: DESTROY 1; DESTROY 5; DESTROY 4; DESTROY 2; SYSMESS 48; LISTOBJ; NEWLINE; PUTO @54; PLACE 1,48; PLACE 5,44; PLACE 4,43; NOTZERO 120; PROCESS
; 4
	defb 02bh,001h,02bh,005h,02bh,004h,02bh,002h,036h,030h,03ch,034h,0e6h,036h,02eh,001h	; 7af0
	defb 030h,02eh,005h,02ch,02eh,004h,02bh,00ch,078h,04bh,004h,0ffh	; 7b00
; 24, _ _: AT 50; NOTZERO 216; CREATE 57
	defb 000h,032h,00ch,0d8h,02ch,039h,0ffh	; 7b0c
; 24, _ _: NOTAT 22; EQ 164,127; LET 164,2
	defb 001h,016h,00dh,0a4h,07fh,033h,0a4h,002h,0ffh	; 7b13
; 24, _ _: NOTAT 22; NOTAT 29; NOTAT 55; NOTAT 53; SKIP 1
	defb 001h,016h,001h,01dh,001h,037h,001h,035h,074h,001h,0ffh	; 7b1c
; 24, _ _: NOTEQ 164,127; SYNONYM 82,80; AT 22; NOTEQ 164,255; CLEAR 231
	defb 04fh,0a4h,07fh,024h,052h,050h,000h,016h,04fh,0a4h,0ffh,030h,0e7h,0ffh	; 7b27
; 24, _ _: EQ 235,1; CHANCE 50; NOTAT 39; NOTAT 26; SET 235; LET 236,1; SET 2; PROCESS 32; RESTART
	defb 00dh,0ebh,001h,00ah,032h,001h,027h,001h,01ah,02fh,0ebh,033h,0ech,001h,02fh,002h	; 7b35
	defb 04bh,020h,075h,0ffh	; 7b45
; 24, _ _: ZERO 231; PROCESS 31
	defb 00bh,0e7h,04bh,01fh,0ffh	; 7b49

; ----- proceso 24: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_24:
; _ _
	defb 0ffh,0ffh,0c0h,07ah	; 7b4e
; _ _
	defb 0ffh,0ffh,0cch,07ah	; 7b52
; _ _
	defb 0ffh,0ffh,0d3h,07ah	; 7b56
; _ _
	defb 0ffh,0ffh,0dbh,07ah	; 7b5a
; _ _
	defb 0ffh,0ffh,0e5h,07ah	; 7b5e
; _ _
	defb 0ffh,0ffh,0f0h,07ah	; 7b62
; _ _
	defb 0ffh,0ffh,00ch,07bh	; 7b66
; _ _
	defb 0ffh,0ffh,013h,07bh	; 7b6a
; _ _
	defb 0ffh,0ffh,01ch,07bh	; 7b6e
; _ _
	defb 0ffh,0ffh,027h,07bh	; 7b72
; _ _
	defb 0ffh,0ffh,035h,07bh	; 7b76
; _ _
	defb 0ffh,0ffh,049h,07bh	; 7b7a
; fin del proceso 24
	defb 000h,000h	; 7b7e
; 25, _ _: DESTROY 12; DESTROY 13
	defb 02bh,00ch,02bh,00dh,0ffh	; 7b80
; 25, _ _: EQ 164,255; EQ 165,255; EQ 167,255; EQ 166,255; EQ 168,255; EQ 169,255; EQ 170,255; EQ 171,255; ZERO 235; LET 235,1
	defb 00dh,0a4h,0ffh,00dh,0a5h,0ffh,00dh,0a7h,0ffh,00dh,0a6h,0ffh,00dh,0a8h,0ffh,00dh	; 7b85
	defb 0a9h,0ffh,00dh,0aah,0ffh,00dh,0abh,0ffh,00bh,0ebh,033h,0ebh,001h,0ffh	; 7b95
; 25, _ _: ISNOTAT 57,50; CLEAR 216
	defb 058h,039h,032h,030h,0d8h,0ffh	; 7ba3
; 25, _ _: LET 2,28; CLEAR 51; MINUS 231,1; NOTEQ 226,230; MINUS 230,1
	defb 033h,002h,01ch,030h,033h,032h,0e7h,001h,04fh,0e2h,0e6h,032h,0e6h,001h,0ffh	; 7ba9
; 25, _ _: ISAT @2,4; DESTROY @2; SYSMESS 194; PLUS 51,5; PLACE @51,4; SYSMESS 101
	defb 0b7h,002h,004h,0abh,002h,036h,0c2h,031h,033h,005h,0aeh,033h,004h,036h,065h,0ffh	; 7bb8
; 25, _ _: NOTEQ 2,32; PLUS 2,1; SKIP 254
	defb 04fh,002h,020h,031h,002h,001h,074h,0feh,0ffh	; 7bc8
; 25, _ _: AT 50; NOTZERO 216; ZERO 215; EQ 169,255; MESSAGE 165; SET 215
	defb 000h,032h,00ch,0d8h,00bh,0d7h,00dh,0a9h,0ffh,026h,0a5h,02fh,0d7h,0ffh	; 7bd1
; 25, _ _: ISAT 58,26; NOTEQ 233,26; MESSAGE 205
	defb 037h,03ah,01ah,04fh,0e9h,01ah,026h,0cdh,0ffh	; 7bdf
; 25, _ _: AT 26; ISNOTAT 58,26; EQ 233,26; MESSAGE 209
	defb 000h,01ah,058h,03ah,01ah,00dh,0e9h,01ah,026h,0d1h,0ffh	; 7be8
; 25, _ _: SETCO 58; COPYFF 54,233
	defb 038h,03ah,07dh,036h,0e9h,0ffh	; 7bf3
; 25, _ _: AT 26; ISNOTAT 58,26; MESSAGE 208; GOTO 1; RESTART
	defb 000h,01ah,058h,03ah,01ah,026h,0d0h,025h,001h,075h,0ffh	; 7bf9
; 25, _ _: CLEAR 2; ISAT 58,26; CHANCE 20; SET 2; PLACE 58,41; AT 26; PROCESS 32; RESTART
	defb 030h,002h,037h,03ah,01ah,00ah,014h,02fh,002h,02eh,03ah,029h,000h,01ah,04bh,020h	; 7c04
	defb 075h,0ffh	; 7c14
; 25, _ _: NOTZERO 2; AT 25; MESSAGE 210; DONE
	defb 00ch,002h,000h,019h,026h,0d2h,016h,0ffh	; 7c16
; 25, _ _: LT 234,40; PLUS 234,1
	defb 00fh,0eah,028h,031h,0eah,001h,0ffh	; 7c1e
; 25, _ _: AT 39; WEIGHT 2; NOTZERO 2; CHANCE @234; CLEAR 234; ABSENT 58; SETCO 58; PROCESS 16; ISNDONE; SET 2; PROCESS 32; LET 2,254; LET 3,26; SET 4;
; PROCESS 33; LET 2,253; PROCESS 33; RESTART
	defb 000h,027h,05eh,002h,00ch,002h,08ah,0eah,030h,0eah,005h,03ah,038h,03ah,04bh,010h	; 7c25
	defb 073h,02fh,002h,04bh,020h,033h,002h,0feh,033h,003h,01ah,02fh,004h,04bh,021h,033h	; 7c35
	defb 002h,0fdh,04bh,021h,075h,0ffh	; 7c45

; ----- proceso 25: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_25:
; _ _
	defb 0ffh,0ffh,080h,07bh	; 7c4b
; _ _
	defb 0ffh,0ffh,085h,07bh	; 7c4f
; _ _
	defb 0ffh,0ffh,0a3h,07bh	; 7c53
; _ _
	defb 0ffh,0ffh,0a9h,07bh	; 7c57
; _ _
	defb 0ffh,0ffh,0b8h,07bh	; 7c5b
; _ _
	defb 0ffh,0ffh,0c8h,07bh	; 7c5f
; _ _
	defb 0ffh,0ffh,0d1h,07bh	; 7c63
; _ _
	defb 0ffh,0ffh,0dfh,07bh	; 7c67
; _ _
	defb 0ffh,0ffh,0e8h,07bh	; 7c6b
; _ _
	defb 0ffh,0ffh,0f3h,07bh	; 7c6f
; _ _
	defb 0ffh,0ffh,0f9h,07bh	; 7c73
; _ _
	defb 0ffh,0ffh,004h,07ch	; 7c77
; _ _
	defb 0ffh,0ffh,016h,07ch	; 7c7b
; _ _
	defb 0ffh,0ffh,01eh,07ch	; 7c7f
; _ _
	defb 0ffh,0ffh,025h,07ch	; 7c83
; fin del proceso 25
	defb 000h,000h	; 7c87
; 26, AB _: AT 50; ZERO 215; DONE
	defb 000h,032h,00bh,0d7h,016h,0ffh	; 7c89
; 26, AB _: AT 35; NOTEQ 166,255; DONE
	defb 000h,023h,04fh,0a6h,0ffh,016h,0ffh	; 7c8f
; 26, AB _: AT 22; NOTEQ 223,255; DONE
	defb 000h,016h,04fh,0dfh,0ffh,016h,0ffh	; 7c96

; ----- proceso 26: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_26:
; AB _
	defb 00ah,0ffh,089h,07ch	; 7c9d
; AB _
	defb 00ah,0ffh,08fh,07ch	; 7ca1
; AB _
	defb 00ah,0ffh,096h,07ch	; 7ca5
; fin del proceso 26
	defb 000h,000h	; 7ca9
; 27, _ _: EQ 51,255; SYSMESS 8; DONE
	defb 00dh,033h,0ffh,036h,008h,016h,0ffh	; 7cab
; 27, _ _: GT 55,59; ABSENT @51; SYSMESS 26; DONE
	defb 00eh,037h,03bh,085h,033h,036h,01ah,016h,0ffh	; 7cb2
; 27, _ _: LT 55,60; NOTCARR @51; SYSMESS 49; DONE
	defb 00fh,037h,03ch,089h,033h,036h,031h,016h,0ffh	; 7cbb
; 27, ABRE PANAL: ZERO 60; SET 60; OK
	defb 00bh,03ch,02fh,03ch,017h,0ffh	; 7cc4
; 27, ABRE PANA2: ZERO 61; SET 61; OK
	defb 00bh,03dh,02fh,03dh,017h,0ffh	; 7cca
; 27, ABRE CILIN: ZERO 217; MESSAGE 169; DONE
	defb 00bh,0d9h,026h,0a9h,016h,0ffh	; 7cd0
; 27, CERRA CILIN: NOTZERO 217; SYSMESS 8; DONE
	defb 00ch,0d9h,036h,008h,016h,0ffh	; 7cd6
; 27, ABRE BANCA: EQ 218,255; MESSAGE 169; DONE
	defb 00dh,0dah,0ffh,026h,0a9h,016h,0ffh	; 7cdc
; 27, ABRE BANCA: NOTZERO 218; CLEAR 218; OK
	defb 00ch,0dah,030h,0dah,017h,0ffh	; 7ce3
; 27, CERRA BANCA: ZERO 218; LET 218,1; OK
	defb 00bh,0dah,033h,0dah,001h,017h,0ffh	; 7ce9
; 27, _ _: HASAT 12; SYSMESS 76; DONE
	defb 03ah,00ch,036h,04ch,016h,0ffh	; 7cf0

; ----- proceso 27: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_27:
; _ _
	defb 0ffh,0ffh,0abh,07ch	; 7cf6
; _ _
	defb 0ffh,0ffh,0b2h,07ch	; 7cfa
; _ _
	defb 0ffh,0ffh,0bbh,07ch	; 7cfe
; ABRE PANAL
	defb 05ah,044h,0c4h,07ch	; 7d02
; ABRE PANA2
	defb 05ah,045h,0cah,07ch	; 7d06
; ABRE CILIN
	defb 05ah,035h,0d0h,07ch	; 7d0a
; CERRA CILIN
	defb 05bh,035h,0d6h,07ch	; 7d0e
; ABRE BANCA
	defb 05ah,034h,0dch,07ch	; 7d12
; ABRE BANCA
	defb 05ah,034h,0e3h,07ch	; 7d16
; CERRA BANCA
	defb 05bh,034h,0e9h,07ch	; 7d1a
; _ _
	defb 0ffh,0ffh,0f0h,07ch	; 7d1e
; fin del proceso 27
	defb 000h,000h	; 7d22
; 28, _ _: EQ @5,57; DONE
	defb 08dh,005h,039h,016h,0ffh	; 7d24
; 28, _ _: EQ @5,58; LET @4,69; DONE
	defb 08dh,005h,03ah,0b3h,004h,045h,016h,0ffh	; 7d29
; 28, AGARR _: EQ @5,255; ISNOTAT 14,255; SETCO 14; PROCESS 16; ISNDONE; LET @4,69; DONE
	defb 08dh,005h,0ffh,058h,00eh,0ffh,038h,00eh,04bh,010h,073h,0b3h,004h,045h,016h,0ffh	; 7d31
; 28, DEJA _: EQ @5,255; NOTCARR 14; LET @4,69; DONE
	defb 08dh,005h,0ffh,009h,00eh,0b3h,004h,045h,016h,0ffh	; 7d41
; 28, _ _: EQ @5,255; ABSENT 14; SETCO 14; PROCESS 16; ISNDONE; LET @4,69; DONE
	defb 08dh,005h,0ffh,005h,00eh,038h,00eh,04bh,010h,073h,0b3h,004h,045h,016h,0ffh	; 7d4b

; ----- proceso 28: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_28:
; _ _
	defb 0ffh,0ffh,024h,07dh	; 7d5a
; _ _
	defb 0ffh,0ffh,029h,07dh	; 7d5e
; AGARR _
	defb 04bh,0ffh,031h,07dh	; 7d62
; DEJA _
	defb 04ch,0ffh,041h,07dh	; 7d66
; _ _
	defb 0ffh,0ffh,04bh,07dh	; 7d6a
; fin del proceso 28
	defb 000h,000h	; 7d6e
; 29, _ _: LET 3,18; LET 4,225; LET 5,86; ZERO 2; LET 3,17; LET 4,224; LET 5,85
	defb 033h,003h,012h,033h,004h,0e1h,033h,005h,056h,00bh,002h,033h,003h,011h,033h,004h	; 7d70
	defb 0e0h,033h,005h,055h,0ffh	; 7d80
; 29, _ _: SETCO @3; NOTCARR @3; NOTCARR @3; SYSMESS 49; NOTDONE
	defb 0b8h,003h,089h,003h,089h,003h,036h,031h,067h,0ffh	; 7d85
; 29, _ _: ZERO @4; SYSMESS 84; SYSMESS @5; SYSMESS 51; NOTDONE
	defb 08bh,004h,036h,054h,0b6h,005h,036h,033h,067h,0ffh	; 7d8f
; 29, _ _: MINUS @4,1; SYSMESS 83; SYSMESS @5; SYSMESS 87
	defb 0b2h,004h,001h,036h,053h,0b6h,005h,036h,057h,0ffh	; 7d99

; ----- proceso 29: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_29:
; _ _
	defb 0ffh,0ffh,070h,07dh	; 7da3
; _ _
	defb 0ffh,0ffh,085h,07dh	; 7da7
; _ _
	defb 0ffh,0ffh,08fh,07dh	; 7dab
; _ _
	defb 0ffh,0ffh,099h,07dh	; 7daf
; fin del proceso 29
	defb 000h,000h	; 7db3
; 30, _ _: HASAT 13; HASNAT 5; DONE
	defb 03ah,00dh,03bh,005h,016h,0ffh	; 7db5
; 30, _ _: HASNAT 13; MESSAGE 171; DESTROY @51; NOTEQ 51,16; DONE
	defb 03bh,00dh,026h,0abh,0abh,033h,04fh,033h,010h,016h,0ffh	; 7dbb
; 30, _ _: PROCESS 20; ZERO @123; SET @124
	defb 04bh,014h,08bh,07bh,0afh,07ch,0ffh	; 7dc6
; 30, _ _: COPYFF 55,2; MINUS 2,1; CLEAR 4; EQ @124,69; LET 4,71; EQ 121,16; ZERO 2; LET 4,60
	defb 07dh,037h,002h,032h,002h,001h,030h,004h,08dh,07ch,045h,033h,004h,047h,00dh,079h	; 7dcd
	defb 010h,00bh,002h,033h,004h,03ch,0ffh	; 7ddd
; 30, _ _: EQ @124,69; SKIP 8
	defb 08dh,07ch,045h,074h,008h,0ffh	; 7de4
; 30, _ _: EQ @124,68; SET 4; SKIP 7
	defb 08dh,07ch,044h,02fh,004h,074h,007h,0ffh	; 7dea
; 30, _ _: EQ @124,65; LET 4,71; COPYOF 38,5; SAME 121,5; LET 4,67; CLEAR 219; COPYOF 40,5; SAME 121,5; COPYOF 39,5; SAME 121,5; EQ 2,3; SET 219
	defb 08dh,07ch,041h,033h,004h,047h,077h,026h,005h,04ch,079h,005h,033h,004h,043h,030h	; 7df2
	defb 0dbh,077h,028h,005h,04ch,079h,005h,077h,027h,005h,04ch,079h,005h,00dh,002h,003h	; 7e02
	defb 02fh,0dbh,0ffh	; 7e12
; 30, _ _: EQ @124,65; SKIP 5
	defb 08dh,07ch,041h,074h,005h,0ffh	; 7e15
; 30, _ _: EQ @124,66; LET 4,71; EQ 121,6; EQ 2,1; LET 4,72; COPYOF 59,5; NOTSAME 121,5; LET 4,70; COPYOF 52,5; NOTSAME 121,5; LET 4,71
	defb 08dh,07ch,042h,033h,004h,047h,00dh,079h,006h,00dh,002h,001h,033h,004h,048h,077h	; 7e1b
	defb 03bh,005h,050h,079h,005h,033h,004h,046h,077h,034h,005h,050h,079h,005h,033h,004h	; 7e2b
	defb 047h,0ffh	; 7e3b
; 30, _ _: EQ @124,66; SKIP 3
	defb 08dh,07ch,042h,074h,003h,0ffh	; 7e3d
; 30, _ _: COPYOF 41,3; SAME 121,3; LET 4,42
	defb 077h,029h,003h,04ch,079h,003h,033h,004h,02ah,0ffh	; 7e43
; 30, _ _: COPYOF 48,3; SAME 121,3; LET 4,49
	defb 077h,030h,003h,04ch,079h,003h,033h,004h,031h,0ffh	; 7e4d
; 30, _ _: COPYOF 24,3; SAME 121,3; LET 4,25
	defb 077h,018h,003h,04ch,079h,003h,033h,004h,019h,0ffh	; 7e57
; 30, _ _: CLEAR 2; CLEAR @123; CLEAR @124
	defb 030h,002h,0b0h,07bh,0b0h,07ch,0ffh	; 7e61
; 30, _ _: COPYOF @2,3; SAME 121,3; DESTROY @2
	defb 0f7h,002h,003h,04ch,079h,003h,0abh,002h,0ffh	; 7e68
; 30, _ _: NOTEQ 2,72; PLUS 2,1; SKIP 254
	defb 04fh,002h,048h,031h,002h,001h,074h,0feh,0ffh	; 7e71
; 30, _ _: EQ 4,60; PLACE 60,1; MESSAGE 30; DONE
	defb 00dh,004h,03ch,02eh,03ch,001h,026h,01eh,016h,0ffh	; 7e7a
; 30, _ _: MESSAGE 172; ZERO 4; DONE
	defb 026h,0ach,00bh,004h,016h,0ffh	; 7e84
; 30, _ _: EQ 4,255; MESSAGE 173; PLACE 2,56; DONE
	defb 00dh,004h,0ffh,026h,0adh,02eh,002h,038h,016h,0ffh	; 7e8a
; 30, _ _: SETCO @4; HASNAT 4; COPYFF 121,4; PUTO @4; DONE
	defb 0b8h,004h,03bh,004h,07dh,079h,004h,0e6h,004h,016h,0ffh	; 7e94
; 30, _ _: COPYBF @124,4; COPYFF @125,4; COPYBF @123,4
	defb 0feh,07ch,004h,0fdh,07dh,004h,0feh,07bh,004h,0ffh	; 7e9f

; ----- proceso 30: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_30:
; _ _
	defb 0ffh,0ffh,0b5h,07dh	; 7ea9
; _ _
	defb 0ffh,0ffh,0bbh,07dh	; 7ead
; _ _
	defb 0ffh,0ffh,0c6h,07dh	; 7eb1
; _ _
	defb 0ffh,0ffh,0cdh,07dh	; 7eb5
; _ _
	defb 0ffh,0ffh,0e4h,07dh	; 7eb9
; _ _
	defb 0ffh,0ffh,0eah,07dh	; 7ebd
; _ _
	defb 0ffh,0ffh,0f2h,07dh	; 7ec1
; _ _
	defb 0ffh,0ffh,015h,07eh	; 7ec5
; _ _
	defb 0ffh,0ffh,01bh,07eh	; 7ec9
; _ _
	defb 0ffh,0ffh,03dh,07eh	; 7ecd
; _ _
	defb 0ffh,0ffh,043h,07eh	; 7ed1
; _ _
	defb 0ffh,0ffh,04dh,07eh	; 7ed5
; _ _
	defb 0ffh,0ffh,057h,07eh	; 7ed9
; _ _
	defb 0ffh,0ffh,061h,07eh	; 7edd
; _ _
	defb 0ffh,0ffh,068h,07eh	; 7ee1
; _ _
	defb 0ffh,0ffh,071h,07eh	; 7ee5
; _ _
	defb 0ffh,0ffh,07ah,07eh	; 7ee9
; _ _
	defb 0ffh,0ffh,084h,07eh	; 7eed
; _ _
	defb 0ffh,0ffh,08ah,07eh	; 7ef1
; _ _
	defb 0ffh,0ffh,094h,07eh	; 7ef5
; _ _
	defb 0ffh,0ffh,09fh,07eh	; 7ef9
; fin del proceso 30
	defb 000h,000h	; 7efd
; 31, _ _: SETCO 67; PROCESS 19; ISNDONE; CLEAR 121
	defb 038h,043h,04bh,013h,073h,030h,079h,0ffh	; 7eff
; 31, _ _: LET 2,164
	defb 033h,002h,0a4h,0ffh	; 7f07
; 31, _ _: COPYFF 2,3; PLUS 3,8; ZERO @2; COPYFF @3,4; AT @4; ZERO 231; PROCESS 32; PLUS @2,1; RESTART
	defb 07dh,002h,003h,031h,003h,008h,08bh,002h,0fdh,003h,004h,080h,004h,00bh,0e7h,04bh	; 7f0b
	defb 020h,0b1h,002h,001h,075h,0ffh	; 7f1b
; 31, GIRA ANILL: PLUS 3,16; COPYFF @3,3; COPYFF 2,4; PLUS 4,32; COPYFF @4,5; EQ 5,67; NOTZERO 121; COPYFF 121,5
	defb 031h,003h,010h,0fdh,003h,003h,07dh,002h,004h,031h,004h,020h,0fdh,004h,005h,00dh	; 7f21
	defb 005h,043h,00ch,079h,07dh,079h,005h,0ffh	; 7f31
; 31, GIRA ANILL: EQ @2,1; AT @3; NOTCARR @5; MINUS 4,16; PROCESS 32; PLUS @2,1; SKIP 3
	defb 08dh,002h,001h,080h,003h,089h,005h,032h,004h,010h,04bh,020h,0b1h,002h,001h,074h	; 7f39
	defb 003h,0ffh	; 7f49
; 31, GIRA ANILL: NOTZERO @2; LT @2,255; AT @3; CARRIED @5; DESTROY @5; LET @2,2; PLUS 4,8; PROCESS 32; SET @2; SKIP 2
	defb 08ch,002h,08fh,002h,0ffh,080h,003h,088h,005h,0abh,005h,0b3h,002h,002h,031h,004h	; 7f4b
	defb 008h,04bh,020h,0afh,002h,074h,002h,0ffh	; 7f5b
; 31, _ _: NOTEQ 2,171; PLUS 2,1; SKIP 251
	defb 04fh,002h,0abh,031h,002h,001h,074h,0fbh,0ffh	; 7f63
; 31, _ _: DONE
	defb 016h,0ffh	; 7f6c
; 31, _ _: COPYFF @4,4; NOTZERO 4; CREATE @4
	defb 0fdh,004h,004h,00ch,004h,0ach,004h,0ffh	; 7f6e
; 31, _ _: EQ 51,3; PUTO 51
	defb 00dh,033h,003h,066h,033h,0ffh	; 7f76
; 31, _ _: RESTART
	defb 075h,0ffh	; 7f7c

; ----- proceso 31: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_31:
; _ _
	defb 0ffh,0ffh,0ffh,07eh	; 7f7e
; _ _
	defb 0ffh,0ffh,007h,07fh	; 7f82
; _ _
	defb 0ffh,0ffh,00bh,07fh	; 7f86
; GIRA ANILL
	defb 052h,050h,021h,07fh	; 7f8a
; GIRA ANILL
	defb 052h,050h,039h,07fh	; 7f8e
; GIRA ANILL
	defb 052h,050h,04bh,07fh	; 7f92
; _ _
	defb 0ffh,0ffh,063h,07fh	; 7f96
; _ _
	defb 0ffh,0ffh,06ch,07fh	; 7f9a
; _ _
	defb 0ffh,0ffh,06eh,07fh	; 7f9e
; _ _
	defb 0ffh,0ffh,076h,07fh	; 7fa2
; _ _
	defb 0ffh,0ffh,07ch,07fh	; 7fa6
; fin del proceso 31
	defb 000h,000h	; 7faa
; 32, _ _: MESSAGE 158; LET 231,30; ANYKEY; PROCESS 15
	defb 026h,09eh,033h,0e7h,01eh,018h,04bh,00fh,0ffh	; 7fac
; 32, _ _: MINUS 2,164; COPYFF 2,3; ADD 2,3; ADD 2,3; COPYFF 2,6; PLUS 2,164; PLUS 3,134; ADD @2,3; PLUS 6,222; LET 7,46; NOTZERO @2; LET 7,48; NOTEQ
; 2,169; NOTEQ 2,171; SKIP 1
	defb 032h,002h,0a4h,07dh,002h,003h,047h,002h,003h,047h,002h,003h,07dh,002h,006h,031h	; 7fb5
	defb 002h,0a4h,031h,003h,086h,0c7h,002h,003h,031h,006h,0deh,033h,007h,02eh,08ch,002h	; 7fc5
	defb 033h,007h,030h,04fh,002h,0a9h,04fh,002h,0abh,074h,001h,0ffh	; 7fd5
; 32, _ _: EQ @2,1; LET 7,46
	defb 08dh,002h,001h,033h,007h,02eh,0ffh	; 7fe1
; 32, _ _: EQ 2,165; EQ @2,2; ZERO 214; LET 2,255; LET 3,164; PLACE @5,254; CLEAR 4; SET 33
	defb 00dh,002h,0a5h,08dh,002h,002h,00bh,0d6h,033h,002h,0ffh,033h,003h,0a4h,0aeh,005h	; 7fe8
	defb 0feh,030h,004h,02fh,021h,0ffh	; 7ff8
; 32, _ _: EQ 2,164; EQ @2,2; NOTEQ 5,10; LET @2,127; LET 2,255; LET 3,149; PLACE @5,254; CLEAR 4; SET 33
	defb 00dh,002h,0a4h,08dh,002h,002h,04fh,005h,00ah,0b3h,002h,07fh,033h,002h,0ffh,033h	; 7ffe
	defb 003h,095h,0aeh,005h,0feh,030h,004h,02fh,021h,0ffh	; 800e
; 32, _ _: EQ 2,164; EQ @2,2; ZERO 219; LET @2,127; LET 2,255; LET 3,155; PLACE @5,254; CLEAR 4; SET 33
	defb 00dh,002h,0a4h,08dh,002h,002h,00bh,0dbh,0b3h,002h,07fh,033h,002h,0ffh,033h,003h	; 8018
	defb 09bh,0aeh,005h,0feh,030h,004h,02fh,021h,0ffh	; 8028
; 32, _ _: NOTZERO 236; LT 236,4; LET 3,159; ADD 236,3; LET 6,222; LET 7,48
	defb 00ch,0ech,00fh,0ech,004h,033h,003h,09fh,047h,0ech,003h,033h,006h,0deh,033h,007h	; 8031
	defb 030h,0ffh	; 8041
; 32, _ _: AT 39; LET 3,203; LET 6,230; LET 7,46
	defb 000h,027h,033h,003h,0cbh,033h,006h,0e6h,033h,007h,02eh,0ffh	; 8043
; 32, _ _: AT 26; LET 3,207; LET 6,230; LET 7,48
	defb 000h,01ah,033h,003h,0cfh,033h,006h,0e6h,033h,007h,030h,0ffh	; 804f
; 32, _ _: SYSMESS @6; SYSMESS @7; EQ 7,46; PLUS 6,9; SYSMESS @6; SYSMESS 51
	defb 0b6h,006h,0b6h,007h,00dh,007h,02eh,031h,006h,009h,0b6h,006h,036h,033h,0ffh	; 805b
; 32, _ _: SYSMESS 240
	defb 036h,0f0h,0ffh	; 806a
; 32, _ _: SYSMESS 4; MES @3; SYSMESS 68; ANYKEY; CLS; CLEAR 8; SET 238
	defb 036h,004h,0cdh,003h,036h,044h,018h,01dh,030h,008h,02fh,0eeh,0ffh	; 806d

; ----- proceso 32: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_32:
; _ _
	defb 0ffh,0ffh,0ach,07fh	; 807a
; _ _
	defb 0ffh,0ffh,0b5h,07fh	; 807e
; _ _
	defb 0ffh,0ffh,0e1h,07fh	; 8082
; _ _
	defb 0ffh,0ffh,0e8h,07fh	; 8086
; _ _
	defb 0ffh,0ffh,0feh,07fh	; 808a
; _ _
	defb 0ffh,0ffh,018h,080h	; 808e
; _ _
	defb 0ffh,0ffh,031h,080h	; 8092
; _ _
	defb 0ffh,0ffh,043h,080h	; 8096
; _ _
	defb 0ffh,0ffh,04fh,080h	; 809a
; _ _
	defb 0ffh,0ffh,05bh,080h	; 809e
; _ _
	defb 0ffh,0ffh,06ah,080h	; 80a2
; _ _
	defb 0ffh,0ffh,06dh,080h	; 80a6
; fin del proceso 32
	defb 000h,000h	; 80aa
; 33, _ _: CLEAR 7
	defb 030h,007h,0ffh	; 80ac
; 33, _ _: SETCO @7; SAME 2,54; PUTO @3; NOTEQ 4,255; HASNAT @4; PUTO @2
	defb 0b8h,007h,04ch,002h,036h,0e6h,003h,04fh,004h,0ffh,0bbh,004h,0e6h,002h,0ffh	; 80af
; 33, _ _: NOTEQ 7,72; PLUS 7,1; SKIP 254
	defb 04fh,007h,048h,031h,007h,001h,074h,0feh,0ffh	; 80be

; ----- proceso 33: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_33:
; _ _
	defb 0ffh,0ffh,0ach,080h	; 80c7
; _ _
	defb 0ffh,0ffh,0afh,080h	; 80cb
; _ _
	defb 0ffh,0ffh,0beh,080h	; 80cf
; fin del proceso 33
	defb 000h,000h	; 80d3
; 34, _ _: RANDOM 3; MINUS 3,1
	defb 05fh,003h,032h,003h,001h,0ffh	; 80d5
; 34, _ _: BIGGER 3,2; SUB 2,3; SKIP 255
	defb 070h,003h,002h,048h,002h,003h,074h,0ffh,0ffh	; 80db

; ----- proceso 34: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_34:
; _ _
	defb 0ffh,0ffh,0d5h,080h	; 80e4
; _ _
	defb 0ffh,0ffh,0dbh,080h	; 80e8
; fin del proceso 34
	defb 000h,000h	; 80ec
; 35, _ _: LET 2,1; NOTAT 16; LET 2,2; NOTAT 52; LET 2,3; NOTAT 20; NOTAT 23; LET 2,4; NOTAT 39; LET 2,9; NOTAT 44; LET 2,10; NOTAT 22; NOTAT 33; NOTAT
; 35; NOTAT 38; NOTAT 46; COPYFF 38,2
	defb 033h,002h,001h,001h,010h,033h,002h,002h,001h,034h,033h,002h,003h,001h,014h,001h	; 80ee
	defb 017h,033h,002h,004h,001h,027h,033h,002h,009h,001h,02ch,033h,002h,00ah,001h,016h	; 80fe
	defb 001h,021h,001h,023h,001h,026h,001h,02eh,07dh,026h,002h,0ffh	; 810e

; ----- proceso 35: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_35:
; _ _
	defb 0ffh,0ffh,0eeh,080h	; 811a
; fin del proceso 35
	defb 000h,000h	; 811e

; ===== LOS PROCESOS =====
DATA_procesos:
; donde empieza cada uno
	defw 06310h,065c7h,06771h,067a1h,067c6h,067e7h,0680ch,068ddh	; 8120
	defw 06942h,0694fh,0695eh,069b3h,069f4h,06a14h,06a20h,06a38h	; 8130
	defw 06a6eh,06a9fh,06ab9h,06aebh,06b22h,06b3ch,06c10h,0764ah	; 8140
	defw 07b4eh,07c4bh,07c9dh,07cf6h,07d5ah,07da3h,07ea9h,07f7eh	; 8150
	defw 0807ah,080c7h,080e4h,0811ah	; 8160
