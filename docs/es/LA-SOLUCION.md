# La solución

Sacada de las tablas del programa y **jugada entera, orden a orden, en el propio juego**: las dos partes se acaban con la cinta tal cual. Las listas están en `src/solucion_a.txt` (262 órdenes) y `src/solucion_b.txt` (212), y `tools/solucion.py` las juega.

## Primera parte

Escrita así, con la cinta recién cargada, sale siempre igual: el azar empieza por un número fijo y no mira ni el reloj ni las teclas. **Si juegas de otra manera**, cambian los animales que se ven desde la cúpula del Observatorio, y con ellos las dos cifras del final. Qué cifra es cada animal lo dice el códice.

| # | Dónde | Qué escribir | Para qué |
|---|---|---|---|
| 1 | Puerta de las Arañas y bosque | COGER ARAÑA. COGER PLATO. NORTE. MOVER ARBOL. COGER VAINA. METER VAINA EN PLATO. GOLPEAR VAINA CON ARAÑA. UNTAR LIQUIDO | Sacar el líquido de guama y untarse: las arañas de la puerta dejan de picar |
| 2 | Las Mil Columnas | SUR. OESTE. COGER PANAL. ABRIR PANAL | Un panal con miel |
| 3 | Explanada de Ucyabnal y Templo Superior | OESTE. OESTE. DEJAR TODO | Aparece Quetzalcóatl-Kukulkán: pide la bebida de los dioses, el chocolate |
| 4 | Hacia el sur, hasta la cúpula del Observatorio | SUR. SUR. SUR. SUR. OESTE. SUBIR. COGER SERPIENTE. COGER SOL. BAJAR. ESTE | Se va con las manos vacías porque en el 39 roba Coatlicue; con la serpiente de jade ya no. El sol es para Tlaloc |
| 5 | El antiguo jardín, y vuelta al Templo Superior | SO. COGER VAINILLA. COGER CANELA. COGER HOJA. COGER CALABAZA. NE. NORTE. DEJAR SERPIENTE. NORTE. NORTE. NORTE. DEJAR TODO | Los ingredientes, el tabaco y la calabaza que hace de molde |
| 6 | Templo del Jaguar y estadio | OESTE. NORTE. OESTE. COGER JARRA. SUR. SUBIR. COGER ESCOPLO. BAJAR. NORTE. NORTE. COGER FLOR. SUR. ESTE. SUR. ESTE. DEJAR ESCOPLO | La jarra (el único recipiente que admite el dios), el escoplo y la flor de peyotl |
| 7 | Templo Superior | VACIAR PANAL EN JARRA. COGER VAINILLA. METER VAINILLA EN JARRA. COGER CANELA. METER CANELA EN JARRA. COGER PLATO. METER FLOR EN PLATO. COGER HOJA. COGER CALABAZA | Se prepara el chocolate: miel, vainilla y canela en la jarra |
| 8 | Bosque del cacao | ESTE. ESTE. ESTE. SUR. COGER CACAO. METER CACAO EN JARRA | El tercer ingrediente; tienen que ser esos tres justos |
| 9 | Templo de los Guerreros | NORTE. OESTE. OESTE. NORTE. SUBIR. COGER LANCETA | Aparece Xochiyaoyotl, que pide su cuchillo; la lanceta sangra los árboles |
| 10 | El altar de Chac Mool | BAJAR. OESTE. NORTE. ESTE. METER JARRA EN CUENCO. COGER JARRA. METER PLATO EN CUENCO. COGER PLATO. SACAR BOTON DE PLATO. METER HOJA EN PLATO. METER PLATO EN CUENCO. COGER PLATO. SACAR HOJA DE PLATO. HACER CIGARRO. DEJAR PLATO | El cuenco transforma lo que se le mete, de uno en uno: chocolate, botón de mescal y hoja seca, que se lía en un cigarro |
| 11 | La Vía Sagrada y otra vez el altar | OESTE. NORTE. SANGRAR ARBOL. LLENAR CALABAZA DE RESINA. COGER ROSA. SUR. ESTE. METER CALABAZA EN CUENCO. COGER PELOTA | Caucho en la calabaza y al cuenco: una pelota |
| 12 | Explanada de los Conos y Templo Superior | OESTE. SUR. TOCAR CONO CON ROSA. SUR. COGER ANILLO. PONER ANILLO. COGER SOL | La rosa se hace de piedra. Quetzalcóatl da el anillo: girándolo vuelve el pasado, y en su sitio cada aparición recibe lo que pidió |
| 13 | Explanada de las Águilas | OESTE. COMER BOTON. COGER CUCHILLO | Con el mescal te vuelves águila y bajas el cuchillo de una columna |
| 14 | El antiguo mercado | OESTE. SUR. GIRAR ANILLO. DEJAR CUCHILLO. COGER CAZUELA | El anillo trae el tarro de disolvente. Cada 30 turnos trae otra cosa |
| 15 | Camino del agua y cenote de Xtloloc | SUR. GIRAR ANILLO. SUR. SANGRAR ARBOL. LLENAR CAZUELA DE RESINA. DEJAR LANCETA | Tlaloc recibe el sol de oro. Resina de copal en la cazuela |
| 16 | Al altar de Chac Mool | NORTE. NORTE. COGER TARRO. COGER CUCHILLO. NORTE. OESTE. DEJAR CUCHILLO. NORTE. NORTE. ESTE. METER CAZUELA EN CUENCO. COGER CAZUELA. DEJAR CAZUELA | El humo del copal da un sueño: una bancada del estadio está hueca |
| 17 | Templo del Jaguar, piso inferior | OESTE. SUR. OESTE. OESTE. SUR. GIRAR ANILLO. COGER PIPA | Los dos borrachos cambian el cigarro por la pipa, que no se apaga nunca |
| 18 | El estadio | NORTE. NORTE. GIRAR ANILLO. COGER LLAVE. EXAMINAR BANCADA. ECHAR DISOLVENTE EN BANCADA. ABRIR BANCADA. SACAR PECTORAL DE BANCADA | Hunhun-Ahpu cambia la pelota por la llave. En la bancada hueca está el pectoral |
| 19 | El mercado, otra vez | SUR. ESTE. SUR. ESTE. DEJAR LLAVE. DEJAR ROSA. DEJAR PIPA. DEJAR TARRO. ESTE. SUR. GIRAR ANILLO. COGER AMPOLLA | La ampolla, para Ipoc Klatex |
| 20 | Interior del Templo de los Guerreros | NORTE. NORTE. SUBIR. ESTE. COGER MAZO. OESTE. BAJAR. SUR. OESTE. COGER ESCOPLO | Mazo y escoplo: hacen falta los dos |
| 21 | El Chichanchob | SUR. SUR. SUR. OESTE. GIRAR ANILLO. COGER MANTA | Ipoc Klatex recibe la ampolla y deja un cilindro flotando en el Cenote Sagrado |
| 22 | El Sepulcro y la gruta | ESTE. NORTE. OESTE. GIRAR ANILLO. BAJAR. PICAR PARED. COGER CRISTAL. DEJAR MAZO. DEJAR ESCOPLO | Los dos sacerdotes recuperan el pectoral y abren la gruta; se saca un trozo de cristal |
| 23 | El mercado, por última vez | SUBIR. ESTE. NORTE. ESTE. GIRAR ANILLO. COGER FRASCO | El frasco de aceite sagrado |
| 24 | Plataforma Superior | NORTE. OESTE. COGER CUCHILLO. COGER TARRO. ESTE. NORTE. SUBIR. ECHAR ACEITE EN CUCHILLO. GIRAR ANILLO. COGER PRISMA | Con el cuchillo purificado, Xochiyaoyotl da el prisma |
| 25 | El altar de Chac Mool | BAJAR. OESTE. NORTE. ESTE. COGER PLATO. METER CRISTAL EN PLATO. METER PLATO EN CUENCO. COGER PLATO. SACAR CUARZO DE PLATO. METER CUARZO EN PRISMA. DEJAR PLATO | El cristal se hace cuarzo; cuarzo y prisma hacen un observador |
| 26 | El Cenote Sagrado | OESTE. NORTE. NORTE. TAPAR DISCO CON MANTA. BAJAR. COGER CILINDRO. ECHAR DISOLVENTE EN CILINDRO. SACAR CODICE DE CILINDRO. LEER CODICE. DEJAR TARRO. DEJAR CILINDRO | Tapado el sol estalla la tormenta y un árbol cae hasta el agua. El códice dice qué cifra es cada animal |
| 27 | Al sur, hasta la casa de las Doncellas | SUBIR. SUR. SUR. SUR. SUR. COGER ROSA. COGER PIPA. SUR. SUR. SUR. COGER SERPIENTE. SUR. SUR. SUR. SUR. GIRAR ANILLO. COGER BORLA | Xochiquétzal cambia la rosa de piedra por una borla de algodón |
| 28 | El Akab D'zib | NORTE. NORTE. ESTE. METER BORLA EN ALTAR. ENCENDER BORLA | La borla encendida en el altar ilumina la fachada |
| 29 | La cúpula del Observatorio | OESTE. NORTE. OESTE. SUBIR. MIRAR NORTE POR OBSERVADOR. MIRAR SURESTE POR OBSERVADOR | Al norte se ve un animal y al sureste otro: las dos cifras. En esta partida, mono (3) y loro (7) |
| 30 | Templo Superior | BAJAR. ESTE. NORTE. NORTE. NORTE. NORTE. ECHAR ACEITE EN RANURA. COGER LLAVE. METER LLAVE EN RANURA. ABRIR 3 7. DEJAR TODO. BAJAR | Aceite, llave y la losa de esas dos cifras. Hay que bajar solo con el anillo. Sale la clave |

## Segunda parte

| # | Dónde | Qué escribir | Para qué |
|---|---|---|---|
| 1 | Antes de empezar | RICO PAPASITO | La clave que da la primera parte |
| 2 | Las tres cámaras de arriba | GIRAR ANILLO. ESTE. COGER ESFERA. COGER HONGO. OESTE. OESTE. COGER CAZO. METER ESFERA EN SOPORTE. DORMIR. COGER ESFERA. TAPAR RANURA CON PASTA. DEJAR CAZO. COMER HONGO | El anillo trae la luz del pasado durante 28 turnos. Se llena la esfera de humo luminoso y se tapa la ranura con copal: luz para siempre. El hongo quita el dolor ocho turnos |
| 3 | El suelo al rojo | BAJAR. NORTE. COGER BASTON. SUR. BAJAR. COGER CACHIPORRA | El bastón, y más abajo la cachiporra |
| 4 | La puerta de caoba | SUBIR. SUBIR. ESTE. ESTE. BAJAR. BAJAR. COGER ALFOMBRILLA. SUBIR. METER ALFOMBRILLA EN PUERTA. METER BASTON EN RANURA. COGER ALFOMBRILLA. COGER LLAVE. ABRIR PUERTA. DEJAR LLAVE. DEJAR BASTON | La llave está puesta por el otro lado: la alfombrilla por debajo, el bastón por la ranura, y se tira |
| 5 | Detrás de la puerta | SUR. COGER VASIJA. BAJAR. METER CACHIPORRA EN ARGOLLAS. ESTE. COGER CALAVERA. BAJAR. COGER LIBRO. SUBIR. OESTE. SUBIR. NORTE. SUBIR. OESTE. BAJAR. METER LIBRO EN ESTANTE. DEJAR CALAVERA | Vasija, calavera y primer libro. La cachiporra sujeta la losa que abre el paso |
| 6 | Los hongos y el canalón | SUBIR. ESTE. COGER HONGO. COMER HONGO. COGER HONGO. OESTE. OESTE. BAJAR. NORTE. TAPAR AGUJERO CON VASIJA. BAJAR. OESTE. COGER MAZO. BAJAR. COGER POPOL. SUBIR. ESTE. SUBIR. COMER HONGO. SUR | Con la vasija en el agujero no hay gas en la sala de abajo. Mazo y segundo libro |
| 7 | La cámara de obsidiana | TAPAR ESFERA CON ALFOMBRILLA. BAJAR. ESTE. BAJAR. COGER CHILAN. SUBIR. OESTE. SUBIR. SUBIR. ESTE. BAJAR. METER POPOL EN ESTANTE. METER CHILAN EN ESTANTE. DEJAR ALFOMBRILLA. DEJAR MAZO | Con la esfera al aire el reflejo te echa: se tapa con la alfombrilla. Tercer libro |
| 8 | La trampa de los muros | SUBIR. EMPUJAR TRONCO ESTE. EMPUJAR TRONCO ABAJO. EMPUJAR TRONCO ABAJO. EMPUJAR TRONCO OESTE. BAJAR. COGER ANALES. SUBIR. ESTE. SUBIR. SUBIR. OESTE. BAJAR. METER ANALES EN ESTANTE. COGER MAZO. COGER CALAVERA | El tronco detiene los muros. Con los cuatro libros en el estante se abre una losa |
| 9 | La cámara del sol | BAJAR. ESTE. ESTE. GOLPEAR CUÑA CON MAZO. OESTE. NORTE. DEJAR MAZO | Al soltar la cuña el sol de piedra rueda: hay que ir al oeste y al norte sin perder un turno |
| 10 | Xibalbá: Yum Kcimil | SUR. OESTE. OESTE. SUR. ESTE. SUR. NORTE. OESTE. SUR. SUR. OESTE. NO. DEJAR CALAVERA. DORMIR. SE | Sigue a quien lleve la calavera. Se le deja en la cámara del agua, que se hiela a los cuatro turnos |
| 11 | Xibalbá: Tezcatlipoca | ESTE. NORTE. NORTE. NORTE. OESTE. NORTE. SUR. ESTE. SUR. SUR. SUR. OESTE. NO. DORMIR. DORMIR. COGER ESPEJO | También sigue. Al verse en el hielo pierde la voluntad y hace lo que haces tú |
| 12 | El sol y la cascada | SE. ESTE. NORTE. NORTE. NORTE. OESTE. OESTE. EMPUJAR SOL. ESTE. ESTE. SUR. SUR. OESTE. OESTE. NORTE | Solo un dios puede empujar el sol: se empuja delante de él. El sol tapa la cascada y queda libre la grieta |
| 13 | El desierto y el oasis | COGER PUAS. ESTE. SUR. SUR. SO. COGER ROSA. NE. ESTE. SUR. COGER DATILES. CLAVAR PUAS EN DATILES | Dátiles con púas de cactus dentro, y una rosa del desierto |
| 14 | La calzada de los Gigantes | SUR. ESTE. SUR. SUR. METER DATILES EN CESTO. OESTE. COGER CERA. HACER TAPONES. PONER TAPONES. COGER JARRA. COGER BOTELLA | Sipac se come los dátiles del cesto y muere. En su guarida: cera, miel y botella |
| 15 | Las rocas que cantan | ESTE. ESTE. TOCAR CONO CON ROSA. BEBER FILTRO. OESTE. OESTE. COGER ESPADA | Con los tapones puestos, Zyanya cambia la rosa por el filtro de la fuerza, y ya se puede con la espada |
| 16 | La ladera del volcán | ESTE. SUR. DAR MIEL A XIUTECUTLI. PONER MASCARA | Xiutecutli cambia la miel por su máscara |
| 17 | El Lugar Humeante y la muralla | NORTE. NORTE. NORTE. OESTE. OESTE. SUR. EXAMINAR BUITRES. SEGUIR KUILL | La máscara protege del humo. El buitre Kuill enseña el paso |
| 18 | El valle | SO. ESTE. COGER FRUTA. OESTE. OESTE. OESTE. NORTE. MATAR HUITZILOPOCHTLI CON ESPADA | Fruta del Árbol de la Vida. El espejo desconcierta a Huitzilopochtli: hay que matarlo en la orden siguiente |
| 19 | El palacio de Kukulkán | NORTE. DAR FRUTA A MUERTOS. NORTE. VACIAR BOTELLA EN RAMPA. DEJAR ESFERA. NORTE. NORTE | Se da la fruta a los muertos, la esfera rueda por el líquido, crece y rompe la puerta |

![el final](../imagenes/el_final.gif)
