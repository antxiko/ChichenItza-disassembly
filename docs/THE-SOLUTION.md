# The solution

Taken from the program's tables and **played in full, order by order, in the game itself**: both parts can be finished with the tape as it is. The lists are in `src/solucion_a.txt` (262 orders) and `src/solucion_b.txt` (212), and `tools/solucion.py` plays them. The orders are in Spanish, as the game wants them.

## Part one

Typed like this on a freshly loaded tape, it always comes out the same: chance starts from a fixed number, and looks at neither the clock nor the keys. **If you play any other way**, the animals you see from the dome of the Observatory change, and with them the two digits of the ending. The codex tells you which digit each animal is.

| # | Where | What to type | What for |
|---|---|---|---|
| 1 | Gate of the Spiders and wood | COGER ARAÑA. COGER PLATO. NORTE. MOVER ARBOL. COGER VAINA. METER VAINA EN PLATO. GOLPEAR VAINA CON ARAÑA. UNTAR LIQUIDO | Get the guama liquid and smear it on: the spiders of the gate no longer bite |
| 2 | The Thousand Columns | SUR. OESTE. COGER PANAL. ABRIR PANAL | A honeycomb with honey |
| 3 | Ucyabnal esplanade and Upper Temple | OESTE. OESTE. DEJAR TODO | Quetzalcoatl-Kukulkan appears: he wants the drink of the gods, chocolate |
| 4 | South, up to the dome of the Observatory | SUR. SUR. SUR. SUR. OESTE. SUBIR. COGER SERPIENTE. COGER SOL. BAJAR. ESTE | Go empty-handed, because Coatlicue steals at 39; with the jade snake she no longer does. The sun is for Tlaloc |
| 5 | The old garden, and back to the Upper Temple | SO. COGER VAINILLA. COGER CANELA. COGER HOJA. COGER CALABAZA. NE. NORTE. DEJAR SERPIENTE. NORTE. NORTE. NORTE. DEJAR TODO | The ingredients, the tobacco and the gourd used as a mould |
| 6 | Temple of the Jaguar and stadium | OESTE. NORTE. OESTE. COGER JARRA. SUR. SUBIR. COGER ESCOPLO. BAJAR. NORTE. NORTE. COGER FLOR. SUR. ESTE. SUR. ESTE. DEJAR ESCOPLO | The jug (the only vessel the god accepts), the chisel and the peyotl flower |
| 7 | Upper Temple | VACIAR PANAL EN JARRA. COGER VAINILLA. METER VAINILLA EN JARRA. COGER CANELA. METER CANELA EN JARRA. COGER PLATO. METER FLOR EN PLATO. COGER HOJA. COGER CALABAZA | Prepare the chocolate: honey, vanilla and cinnamon in the jug |
| 8 | Cacao wood | ESTE. ESTE. ESTE. SUR. COGER CACAO. METER CACAO EN JARRA | The third ingredient; it must be exactly those three |
| 9 | Temple of the Warriors | NORTE. OESTE. OESTE. NORTE. SUBIR. COGER LANCETA | Xochiyaoyotl appears and wants his knife; the lancet bleeds the trees |
| 10 | The altar of Chac Mool | BAJAR. OESTE. NORTE. ESTE. METER JARRA EN CUENCO. COGER JARRA. METER PLATO EN CUENCO. COGER PLATO. SACAR BOTON DE PLATO. METER HOJA EN PLATO. METER PLATO EN CUENCO. COGER PLATO. SACAR HOJA DE PLATO. HACER CIGARRO. DEJAR PLATO | The bowl transforms whatever you put in, one thing at a time: chocolate, mescal button and dry leaf, which is rolled into a cigar |
| 11 | The Sacred Way and the altar again | OESTE. NORTE. SANGRAR ARBOL. LLENAR CALABAZA DE RESINA. COGER ROSA. SUR. ESTE. METER CALABAZA EN CUENCO. COGER PELOTA | Rubber in the gourd and into the bowl: a ball |
| 12 | Esplanade of the Cones and Upper Temple | OESTE. SUR. TOCAR CONO CON ROSA. SUR. COGER ANILLO. PONER ANILLO. COGER SOL | The rose turns to stone. Quetzalcoatl gives you the ring: turn it and the past returns, and in its place each apparition takes what it asked for |
| 13 | Esplanade of the Eagles | OESTE. COMER BOTON. COGER CUCHILLO | The mescal makes you an eagle and you bring the knife down from a column |
| 14 | The old market | OESTE. SUR. GIRAR ANILLO. DEJAR CUCHILLO. COGER CAZUELA | The ring brings the pot of solvent. Every 30 turns it brings something else |
| 15 | The water path and the cenote of Xtloloc | SUR. GIRAR ANILLO. SUR. SANGRAR ARBOL. LLENAR CAZUELA DE RESINA. DEJAR LANCETA | Tlaloc takes the golden sun. Copal resin in the casserole |
| 16 | To the altar of Chac Mool | NORTE. NORTE. COGER TARRO. COGER CUCHILLO. NORTE. OESTE. DEJAR CUCHILLO. NORTE. NORTE. ESTE. METER CAZUELA EN CUENCO. COGER CAZUELA. DEJAR CAZUELA | The copal smoke gives you a dream: one of the stadium benches is hollow |
| 17 | Temple of the Jaguar, lower floor | OESTE. SUR. OESTE. OESTE. SUR. GIRAR ANILLO. COGER PIPA | The two drunkards swap the cigar for the pipe, which never goes out |
| 18 | The stadium | NORTE. NORTE. GIRAR ANILLO. COGER LLAVE. EXAMINAR BANCADA. ECHAR DISOLVENTE EN BANCADA. ABRIR BANCADA. SACAR PECTORAL DE BANCADA | Hunhun-Ahpu swaps the ball for the key. The breastplate is in the hollow bench |
| 19 | The market again | SUR. ESTE. SUR. ESTE. DEJAR LLAVE. DEJAR ROSA. DEJAR PIPA. DEJAR TARRO. ESTE. SUR. GIRAR ANILLO. COGER AMPOLLA | The ampoule, for Ipoc Klatex |
| 20 | Inside the Temple of the Warriors | NORTE. NORTE. SUBIR. ESTE. COGER MAZO. OESTE. BAJAR. SUR. OESTE. COGER ESCOPLO | Mallet and chisel: you need both |
| 21 | The Chichanchob | SUR. SUR. SUR. OESTE. GIRAR ANILLO. COGER MANTA | Ipoc Klatex takes the ampoule and leaves a cylinder floating in the Sacred Cenote |
| 22 | The Tomb and the cave | ESTE. NORTE. OESTE. GIRAR ANILLO. BAJAR. PICAR PARED. COGER CRISTAL. DEJAR MAZO. DEJAR ESCOPLO | The two priests get their breastplate back and open the cave; chip off a piece of crystal |
| 23 | The market, for the last time | SUBIR. ESTE. NORTE. ESTE. GIRAR ANILLO. COGER FRASCO | The flask of holy oil |
| 24 | Upper Platform | NORTE. OESTE. COGER CUCHILLO. COGER TARRO. ESTE. NORTE. SUBIR. ECHAR ACEITE EN CUCHILLO. GIRAR ANILLO. COGER PRISMA | With the knife purified, Xochiyaoyotl gives you the prism |
| 25 | The altar of Chac Mool | BAJAR. OESTE. NORTE. ESTE. COGER PLATO. METER CRISTAL EN PLATO. METER PLATO EN CUENCO. COGER PLATO. SACAR CUARZO DE PLATO. METER CUARZO EN PRISMA. DEJAR PLATO | The crystal becomes quartz; quartz and prism make a viewer |
| 26 | The Sacred Cenote | OESTE. NORTE. NORTE. TAPAR DISCO CON MANTA. BAJAR. COGER CILINDRO. ECHAR DISOLVENTE EN CILINDRO. SACAR CODICE DE CILINDRO. LEER CODICE. DEJAR TARRO. DEJAR CILINDRO | With the sun covered the storm breaks and a tree falls down to the water. The codex tells which digit each animal is |
| 27 | South, to the house of the Maidens | SUBIR. SUR. SUR. SUR. SUR. COGER ROSA. COGER PIPA. SUR. SUR. SUR. COGER SERPIENTE. SUR. SUR. SUR. SUR. GIRAR ANILLO. COGER BORLA | Xochiquetzal swaps the stone rose for a cotton tassel |
| 28 | The Akab D'zib | NORTE. NORTE. ESTE. METER BORLA EN ALTAR. ENCENDER BORLA | The burning tassel on the altar lights the façade |
| 29 | The dome of the Observatory | OESTE. NORTE. OESTE. SUBIR. MIRAR NORTE POR OBSERVADOR. MIRAR SURESTE POR OBSERVADOR | To the north you see one animal and to the south-east another: the two digits. In this game, monkey (3) and parrot (7) |
| 30 | Upper Temple | BAJAR. ESTE. NORTE. NORTE. NORTE. NORTE. ECHAR ACEITE EN RANURA. COGER LLAVE. METER LLAVE EN RANURA. ABRIR 3 7. DEJAR TODO. BAJAR | Oil, key and the slab with those two digits. You must go down with nothing but the ring. The password is shown |

## Part two

| # | Where | What to type | What for |
|---|---|---|---|
| 1 | Before starting | RICO PAPASITO | The password given by the first part |
| 2 | The three upper chambers | GIRAR ANILLO. ESTE. COGER ESFERA. COGER HONGO. OESTE. OESTE. COGER CAZO. METER ESFERA EN SOPORTE. DORMIR. COGER ESFERA. TAPAR RANURA CON PASTA. DEJAR CAZO. COMER HONGO | The ring brings back the light of the past for 28 turns. Fill the sphere with glowing smoke and plug the slot with copal: light for good. The mushroom kills the pain for eight turns |
| 3 | The red-hot floor | BAJAR. NORTE. COGER BASTON. SUR. BAJAR. COGER CACHIPORRA | The staff and, further down, the club |
| 4 | The mahogany door | SUBIR. SUBIR. ESTE. ESTE. BAJAR. BAJAR. COGER ALFOMBRILLA. SUBIR. METER ALFOMBRILLA EN PUERTA. METER BASTON EN RANURA. COGER ALFOMBRILLA. COGER LLAVE. ABRIR PUERTA. DEJAR LLAVE. DEJAR BASTON | The key is on the other side: mat underneath, staff through the slot, and pull |
| 5 | Behind the door | SUR. COGER VASIJA. BAJAR. METER CACHIPORRA EN ARGOLLAS. ESTE. COGER CALAVERA. BAJAR. COGER LIBRO. SUBIR. OESTE. SUBIR. NORTE. SUBIR. OESTE. BAJAR. METER LIBRO EN ESTANTE. DEJAR CALAVERA | Vessel, skull and first book. The club holds down the slab that opens the way |
| 6 | The mushrooms and the water channel | SUBIR. ESTE. COGER HONGO. COMER HONGO. COGER HONGO. OESTE. OESTE. BAJAR. NORTE. TAPAR AGUJERO CON VASIJA. BAJAR. OESTE. COGER MAZO. BAJAR. COGER POPOL. SUBIR. ESTE. SUBIR. COMER HONGO. SUR | With the vessel in the hole there is no gas in the room below. Mallet and second book |
| 7 | The obsidian chamber | TAPAR ESFERA CON ALFOMBRILLA. BAJAR. ESTE. BAJAR. COGER CHILAN. SUBIR. OESTE. SUBIR. SUBIR. ESTE. BAJAR. METER POPOL EN ESTANTE. METER CHILAN EN ESTANTE. DEJAR ALFOMBRILLA. DEJAR MAZO | With the sphere uncovered the glare drives you back: cover it with the mat. Third book |
| 8 | The trap of the walls | SUBIR. EMPUJAR TRONCO ESTE. EMPUJAR TRONCO ABAJO. EMPUJAR TRONCO ABAJO. EMPUJAR TRONCO OESTE. BAJAR. COGER ANALES. SUBIR. ESTE. SUBIR. SUBIR. OESTE. BAJAR. METER ANALES EN ESTANTE. COGER MAZO. COGER CALAVERA | The log stops the walls. With the four books on the shelf a slab opens |
| 9 | The chamber of the sun | BAJAR. ESTE. ESTE. GOLPEAR CUÑA CON MAZO. OESTE. NORTE. DEJAR MAZO | Once the wedge is out the stone sun rolls: go west and north without losing a turn |
| 10 | Xibalbá: Yum Kcimil | SUR. OESTE. OESTE. SUR. ESTE. SUR. NORTE. OESTE. SUR. SUR. OESTE. NO. DEJAR CALAVERA. DORMIR. SE | He follows whoever carries the skull. Leave him in the water chamber, which freezes in four turns |
| 11 | Xibalbá: Tezcatlipoca | ESTE. NORTE. NORTE. NORTE. OESTE. NORTE. SUR. ESTE. SUR. SUR. SUR. OESTE. NO. DORMIR. DORMIR. COGER ESPEJO | He follows too. When he sees himself in the ice he loses his will and does whatever you do |
| 12 | The sun and the waterfall | SE. ESTE. NORTE. NORTE. NORTE. OESTE. OESTE. EMPUJAR SOL. ESTE. ESTE. SUR. SUR. OESTE. OESTE. NORTE | Only a god can push the sun: push it in front of him. The sun plugs the waterfall and the crack is clear |
| 13 | The desert and the oasis | COGER PUAS. ESTE. SUR. SUR. SO. COGER ROSA. NE. ESTE. SUR. COGER DATILES. CLAVAR PUAS EN DATILES | Dates with cactus spines inside, and a desert rose |
| 14 | The Giants' causeway | SUR. ESTE. SUR. SUR. METER DATILES EN CESTO. OESTE. COGER CERA. HACER TAPONES. PONER TAPONES. COGER JARRA. COGER BOTELLA | Sipac eats the dates in the basket and dies. In his lair: wax, honey and bottle |
| 15 | The singing rocks | ESTE. ESTE. TOCAR CONO CON ROSA. BEBER FILTRO. OESTE. OESTE. COGER ESPADA | With the plugs in, Zyanya swaps the rose for the philtre of strength, and you can lift the sword |
| 16 | The side of the volcano | ESTE. SUR. DAR MIEL A XIUTECUTLI. PONER MASCARA | Xiutecutli swaps the honey for his mask |
| 17 | The Smoking Place and the wall | NORTE. NORTE. NORTE. OESTE. OESTE. SUR. EXAMINAR BUITRES. SEGUIR KUILL | The mask protects you from the smoke. Kuill the vulture shows you the pass |
| 18 | The valley | SO. ESTE. COGER FRUTA. OESTE. OESTE. OESTE. NORTE. MATAR HUITZILOPOCHTLI CON ESPADA | Fruit from the Tree of Life. The mirror bewilders Huitzilopochtli: kill him with the very next command |
| 19 | Kukulkán's palace | NORTE. DAR FRUTA A MUERTOS. NORTE. VACIAR BOTELLA EN RAMPA. DEJAR ESFERA. NORTE. NORTE | Give the fruit to the dead; the sphere rolls through the liquid, grows and smashes the door |

![the ending](imagenes/el_final.gif)
