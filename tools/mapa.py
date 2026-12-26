#!/usr/bin/env python3
"""Los datos del mapa de cada parte: los textos y las salidas salen de la cinta (tools/aventura.py); los nombres cortos, la traduccion, el sitio en el plano
y lo que hay que hacer para pasar, de aqui. Uso: mapa.py a|b"""
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import aventura as A  # noqa: E402
import modulos  # noqa: E402

POR = {"N": ("norte", "north"), "S": ("sur", "south"), "E": ("este", "east"), "O": ("oeste", "west"), "NE": ("noreste", "north-east"), "NO": ("noroeste", "north-west"),
       "SE": ("sureste", "south-east"), "SO": ("suroeste", "south-west"), "ARRIB": ("subir", "up"), "ABAJO": ("bajar", "down"), "ENTRA": ("entrar", "in"), "SALGO": ("salir", "out"), "SAL": ("salir", "out"),
       "AR": ("subir", "up"), "AB": ("bajar", "down"), "SALTA": ("saltar", "jump")}
# localidad: (x, y, nombre, name, traduccion)
A_ = {
    16: (8, 6, "Puerta de las Arañas", "Gate of the Spiders", "This clearing before the Gate of the Spiders is almost overrun by the jungle. To the south there is still a bit of the bordering wood, and to the east the Sabke leads away towards the Sacred Temples."),
    17: (8, 5, "Bosque de los guamos", "Guamo wood", "A wooded area which to the north and east is starting to be choked by the advance of the tangled jungle undergrowth, and where a few elegant guamo trees still hold out among the species grown here long ago."),
    18: (8, 7, "Bosque del cacao", "Cacao wood", "Old farmland almost choked by the thick growth, where belché and cacao trees survive."),
    19: (7, 6, "Las Mil Columnas", "The Thousand Columns", "This area full of columns was the meeting place of the military orders and the way into the city."),
    20: (6, 6, "Explanada de Ucyabnal", "Ucyabnal esplanade", "The Ucyabnal esplanade is a terrace that joins the Thousand Columns to the imposing central Pyramid."),
    22: (5, 6, "Templo Superior", "Upper Temple", "The skilful play of light brings out the bulk of the pillars, the gloom of the walls and the strange floor."),
    23: (5, 7, "Explanada Sur del Castillo", "South esplanade of the Castle", "The esplanade of the Castle, dominated to the north by the colossal Pyramid, is a wide courtyard where the southern route begins."),
    24: (5, 5, "Explanada de los Conos", "Esplanade of the Cones", "The esplanade of the Cones, north of the Pyramid, has hundreds of half-buried stone cones."),
    25: (4, 5, "Tzompantli", "Tzompantli", "The Tzompantli, or place of the skulls, is so called because of the many skulls found there, both of stone and of bone. On one of its sides there is a pit."),
    26: (4, 4, "La fosa de las Serpientes", "The Snake pit", "The Snake pit is an unpleasant, dark and foul-smelling hole some two metres square, dug in the hard ground of Yucatan. There is a writhing knot of drowsy reptiles."),
    27: (4, 6, "Explanada de las Águilas", "Esplanade of the Eagles", "The esplanade of the Eagles is to the west of the Pyramid. It is so called because it holds several images of these revered birds of prey."),
    28: (6, 7, "El antiguo mercado", "The old market", "The once bustling market is now no more than a wide, empty enclosure. Its floor has yielded remains of grain, dyes and spices."),
    29: (6, 8, "Camino del agua", "The water path", "This path joined the trading centre to the water."),
    30: (6, 9, "Cenote de Xtloloc", "Cenote of Xtloloc", "The cenote of Xtloloc is now a peaceful lagoon surrounded by copalli trees, but long ago it had a most important public role, and its crystal-clear waters were rightly famous throughout the region for the excellent flavour they gave to the offerings."),
    31: (6, 5, "Templo de los Guerreros", "Temple of the Warriors", "The Temple of the Warriors has a stairway flanked by columns. It forms the north-east corner of the group of buildings."),
    32: (7, 4, "Plataforma Superior", "Upper Platform", "The Upper Terrace of the Temple of the Warriors is adorned with a reclining statue. To the east is the portico that leads inside."),
    33: (8, 4, "Interior del Templo", "Inside the Temple", "The inside of the Temple is a large room in half-light, with several columns that clearly have a symbolic purpose."),
    34: (5, 8, "Frente al Sepulcro", "Facing the Tomb", "The Southern Route passes in front of the Tomb of the High Priest, a building raised around a solid core which is all that can be visited today."),
    35: (4, 8, "El Sepulcro", "The Tomb", "This low-roofed room with stone walls has been called the Tomb because some priests' graves were found in it."),
    36: (3, 8, "La gruta de cristal", "The crystal cave", "In this cave, its walls enriched by gleaming veins of rock crystal, a burial was found at the turn of the century with offerings of such quality that they proved how important the High Priest was. Later the entrance was blocked up and, despite several attempts, it had not been found again."),
    37: (5, 9, "Frente al Chichanchob", "Facing the Chichanchob", "The Southern Route passes in front of the Chichanchob or Red House. Some inscriptions on its walls suggest that it was a place of healing."),
    38: (4, 9, "El Chichanchob", "The Chichanchob", "The digs carried out inside have turned up instruments which confirm that it was a kind of hospital."),
    39: (5, 10, "Explanada del Observatorio", "Esplanade of the Observatory", "The esplanades are named after the building they face. From that of the Observatory we can see the Snail, a great round tower given over to watching the stars."),
    40: (4, 10, "La escalera del Caracol", "The Snail stairway", "The dark interior is dominated by a spiral staircase, from which the Snail takes its nickname."),
    41: (3, 10, "La cúpula", "The dome", "The Dome has semicircular walls with long windows that allow better observation."),
    42: (4, 11, "El antiguo jardín", "The old garden", "Although the tropical undergrowth has taken it all over, it is known that this area was an old plant nursery, the pride of the wise men who worked in the Observatory. Today, perhaps from ancient seeds, a few cinnamon and vanilla shrubs have grown again, as well as some tobacco and maize plants."),
    43: (5, 11, "Las Piedras Viejas", "The Old Stones", "The esplanade of the Old Stones has a small urn in the middle."),
    44: (6, 11, "El Akab D'zib", "The Akab D'zib", "Of the Akab D'zib, or building of the Dark Writings, only its imposing façade covered with symbols is left, with a small altar in front of it."),
    45: (5, 12, "Explanada de las Doncellas", "Esplanade of the Maidens", "The last esplanade to the south is that of the Maidens, a small courtyard dominated by the building \"of the nuns\". Its upper part has collapsed."),
    46: (5, 13, "La casa de las doncellas", "The house of the maidens", "A crumbling interior is all that is left of the elegant palace that once housed the virgins of the sun."),
    47: (5, 4, "Los Tres Dinteles", "The Three Lintels", "At the start of the Sacred Way is the temple of the Three Lintels, a copy of the one at Labná."),
    48: (6, 4, "El altar de Chac Mool", "The altar of Chac Mool", "The altar of Chac Mool is dominated by the statue of its god. All over the place there is a feeling of pent-up energy."),
    49: (5, 3, "La Vía Sagrada", "The Sacred Way", "The Sacred Way, the main artery of Chichén Itzá, is still quite wide and is flanked by cahuchtl trees."),
    50: (5, 2, "El Cenote Sagrado", "The Sacred Cenote", "The murky waters of the Sacred Cenote lie at the bottom of a deep, tree-lined semicircle. In the upper part there is a monument to the sun disc."),
    51: (6, 2, "Al borde del agua", "At the water's edge", "The dirty waters of the cenote are rather unpleasant if you think of what may have caused the pollution (sacrifices)."),
    52: (3, 5, "El Templo del Jaguar", "The Temple of the Jaguar", "The Temple of the Jaguar has two well-preserved floors and stands to the north-west of the complex."),
    53: (3, 6, "El piso inferior", "The lower floor", "The lower floor was a secular storehouse where animals and offerings were kept for the rites of the upper area."),
    54: (2, 6, "El altar superior", "The upper altar", "The mysterious upper chamber was a place favourable to all kinds of mystical experiences."),
    55: (3, 4, "El estadio", "The stadium", "The stadium for the ball game, or Field of Tlachtli, has a court in the shape of a double T and side benches forming stands. To the north there is a high wall, and a few cacti grow in its arid ground."),
}
CUBICULO = "A very narrow chamber, almost a cubicle, whose only way out is up a little stairway carved in the rock."
PURGATORIO = "In this scorching purgatory of sand and sun is the only place where you can find cacti of such a strange species."
ARIDA = "From this arid and desolate region, only the rock formations gaze at you."
B_ = {
    10: (3, 1, "La cámara de la urna", "The urn chamber", "A narrow chamber connected to the east and with a passage in the floor. You see an urn in a corner and, a metre above it, a stand."),
    11: (4, 1, "El tronco", "The log", "A chamber with openings in its east and west walls and a passage going down."),
    12: (6, 1, "Los hongos", "The mushrooms", "In this place there is a corridor going down and an exit to the west. The walls are covered with mushrooms."),
    13: (2, 2, "El canalón", "The water channel", "A narrow chamber which you can leave to the south or by a passage that goes on down. On one wall you see a channel that carries water to other rooms."),
    14: (3, 2, "El suelo al rojo", "The red-hot floor", "This room is halfway along the stairway, which you can use to go up or down. To the north there is another exit, and the floor, through the action of some volcano, is red-hot."),
    15: (4, 2, "Los cuatro nichos", "The four niches", "You can only leave this room by the passage going up. On one wall you see four niches."),
    16: (6, 2, "La puerta de caoba", "The mahogany door", "From this large chamber you can go up or down the stairway that crosses it. To the south there is a corridor, blocked by a solid door."),
    17: (7, 2, "Detrás de la puerta", "Behind the door", "A narrow chamber connected to the north, from whose floor a stepped corridor goes down."),
    18: (1, 3, "El mazo", "The mallet", "A chamber connected to the east and, by a passage, downwards."),
    19: (2, 3, "La cámara del gas", "The gas chamber", "From this room you can go up by the usual passage or leave to the west."),
    20: (3, 3, "Los grabados", "The engravings", "You see ways out upwards by a stepped passage and to the east by a corridor. Around the passage you see engravings of Tezcatlipoca."),
    21: (4, 3, "La cámara de obsidiana", "The obsidian chamber", "This room, dedicated to Tezcatlipoca, has walls made of polished obsidian. A stepped passage leads down."),
    22: (5, 3, "La trampa de los muros", "The trap of the walls", "Like other chambers, this one has an exit to the east and another downwards, by a stepped passage."),
    23: (6, 3, "La alfombrilla", "The mat", "A room you can leave to the west or upwards, through a passage."),
    24: (7, 3, "La losa y las argollas", "The slab and the rings", "One more room, but with the peculiarity of having a slab that sticks out of the floor between two rings."),
    25: (8, 3, "La calavera", "The skull", "This narrow chamber is connected to the west and downwards."),
    26: (1, 4, "El Popol Vuh", "The Popol Vuh", CUBICULO),
    27: (4, 4, "El Chilan Balam", "The Chilan Balam", CUBICULO),
    28: (5, 4, "Los Anales", "The Annals", CUBICULO),
    29: (8, 4, "El Libro de Totonicapan", "The Book of Totonicapan", CUBICULO),
    30: (3, 6, "El muro de Xibalbá", "The wall of Xibalbá", "A large room with ways out upwards and to the east. A recently built wall blocks the west exit."),
    31: (4, 6, "El conducto", "The conduit", "A sloping conduit. The high end is to the east and the low one to the west. There is a branch to the north."),
    32: (5, 6, "La cámara del sol", "The chamber of the sun", "The walls of this chamber are decorated with the path of the sun."),
    33: (4, 5, "El trastero", "The box room", "You are in a tiny room, perhaps a box room."),
    34: (2, 6, "La entrada a Xibalbá", "The way into Xibalbá", "A great cavern that stretches to the west; to the south a rocky ramp goes down."),
    35: (2, 7, "La caverna, junto al lago", "The cavern, by the lake", "A great cavern that stretches to the south. A ramp goes up to the north, to the west you see an underground lake and to the east a gloomy entrance."),
    36: (2, 8, "La caverna central", "The central cavern", "A great cavern that stretches from north to south and slopes down to the west."),
    37: (2, 9, "La caverna sur", "The southern cavern", "A great cavern that stretches to the north and slopes down to the west."),
    38: (1, 5, "El rincón de Tezcatlipoca", "Tezcatlipoca's corner", "A dark corner of the cavern with a narrow ramp going up to the south."),
    39: (1, 6, "La caverna este-oeste", "The east-west cavern", "A great cavern that stretches from east to west. To the north a slope goes down to a darker area. To the south, a dangerous drop falls to an underground lagoon."),
    40: (1, 7, "La cornisa del lago", "The lake ledge", "This great chamber is taken up by an icy lake fed by an underground spring, which goes on to the west. You are on a ledge running east to west, with the lake to the north and a dangerous precipice to the south."),
    41: (1, 8, "La rampa", "The ramp", "This part of the cavern goes on to the west and has a ramp going up to the east."),
    42: (1, 9, "La cuesta", "The slope", "A very steep part of the cavern, going up to the east and sharply down to the north-west."),
    43: (0, 6, "El fondo de la caverna", "The end of the cavern", "You have reached the end of the great east-west cavern."),
    44: (0, 7, "El final de la cornisa", "The end of the ledge", "The ledge only reaches halfway along this chamber, where the west wall holds back the icy lake, which makes a waterfall to the south. On the far side of the lake, high up on the north precipice, you see the huge mass of the stone sun."),
    45: (0, 8, "La cascada", "The waterfall", "The lake spills over the north wall, forming an underground waterfall whose icy waters seep down to lower areas."),
    46: (0, 9, "La cámara del hielo", "The ice chamber", "Water runs down all the walls."),
    47: (3, 7, "El túnel lateral", "The side tunnel", "A dark side tunnel that joins the main cavern to the west and goes down to the south."),
    48: (3, 8, "La cueva de Yum Kcimil", "Yum Kcimil's cave", "In this last cave the air is frozen and the sadness is endless."),
    49: (6, 8, "El desierto, oeste", "The desert, west", PURGATORIO),
    50: (7, 8, "El desierto, centro", "The desert, centre", PURGATORIO),
    51: (8, 8, "El desierto, este", "The desert, east", PURGATORIO),
    52: (8, 12, "Junto al humo", "Near the smoke", "The desert again. To the west you can see a column of smoke."),
    53: (8, 10, "Zona árida, este", "Arid region, east", ARIDA),
    54: (8, 9, "Zona árida, norte", "Arid region, north", ARIDA),
    55: (7, 10, "Zona árida, oeste", "Arid region, west", ARIDA[:-1] + ". To the south-west there is a huge rock."),
    56: (6, 11, "La gran roca", "The great rock", "In the shelter of the rock many desert roses have formed."),
    57: (8, 11, "El oasis", "The oasis", "The date palms and the green grass show that there is plenty of moisture in this oasis."),
    58: (9, 12, "La calzada de los Gigantes", "The Giants' causeway", "The Giants' causeway is made of piled-up basalt formations."),
    59: (9, 13, "El centro de la calzada", "The middle of the causeway", "You are in the middle of the causeway."),
    60: (9, 14, "El extremo sur", "The southern end", "The southern end of the causeway shows the same geological pattern."),
    61: (8, 14, "La guarida de Sipac", "Sipac's lair", "You have walked right into Sipac's lair. It reeks and everything is in a great mess."),
    62: (10, 14, "Las rocas que cantan", "The singing rocks", "In this place there are some very strange rock formations, some in groups, others in pairs and the odd one on its own."),
    63: (7, 12, "El Lugar Humeante", "The Smoking Place", "Through this Smoking Place the fury of the volcano escapes from the earth in the form of toxic gases."),
    64: (9, 15, "La ladera del volcán", "The side of the volcano", "The whole side of the Sipac volcano rumbles and shakes with the deep roar of the giant."),
    65: (7, 13, "La muralla de granito", "The granite wall", "A high granite wall rises before you. Black vultures circle high above."),
    66: (6, 14, "El paso", "The pass", "You are at the pass."),
    67: (5, 15, "El valle", "The valley", "A heavenly valley opens before you."),
    68: (6, 15, "El Árbol de la Vida", "The Tree of Life", "The imposing green mass of Kappock, the Tree of Life, dominates all of this shady corner."),
    69: (4, 15, "El sendero frondoso", "The leafy path", "You walk along a leafy path."),
    70: (3, 15, "El sendero yermo", "The barren path", "You are on a barren path."),
    71: (3, 14, "El Lugar del Olvido", "The Place of Oblivion", "You are in the Place of Oblivion, where the \"dead in death\" wander."),
    72: (3, 13, "Lo alto de la loma", "The top of the hill", "You are at the top of a small hill from which a ramp goes down to the door of Kukulkán's palace."),
    73: (3, 12, "La puerta del palacio", "The palace door", "You are at the foot of the ramp, before the door of the palace."),
    74: (3, 11, "Kukulkán", "Kukulkán", "You stand before the most powerful Mayan god. Your longing to find his tomb is more than fulfilled when you find him ALIVE. Terrible in his splendour, but kind, Kukulkán-Quetzacoatl thanks you with his smile for your courage all along your way to him, and gives you a present. "
         "The god offers you an object, a small pouch. \"Mortal, this object holds all the ills and misfortunes that await you in your long life.\" With a divine smile, the god vanishes. You open the pouch with trembling hands to look at what is inside..."),
}
# lo que el juego escribe con el texto de otra localidad, con un mensaje, o detras del suyo
BASE = {"a": {}, "b": {27: 26, 28: 26, 29: 26, 50: 49, 51: 49, 54: 53}}
ENTERO = {"a": {}, "b": {46: "El agua chorrea por todas las paredes"}}
MAS_TEXTO = {"a": {26: ". Hay un ondulante nudo de adormecidos reptiles"}, "b": {}}
SOL = ("cuando el sol de piedra rueda y rompe el muro", "once the stone sun rolls and breaks the wall")
PUERTA = ("con la puerta abierta", "with the door open")
GUARDIAN = ("matando a Huitzilopochtli: espejo encima y espada", "by killing Huitzilopochtli: carry the mirror and the sword")
SIPAC = ("cuando Sipac se ha comido los dátiles con púas", "once Sipac has eaten the dates with the spines")
QUEMA = ("habiendo comido un hongo hace menos de ocho turnos", "having eaten a mushroom less than eight turns before")
SALA22 = ("con el tronco dentro, o antes de que se cierren los muros", "with the log inside, or before the walls close")
SI = {"a": {(16, 19): ("caen arañas venenosas: untado con líquido de guama no pican", "poisonous spiders drop on you: smeared with guama liquid they do not bite"),
            (19, 16): ("arañas venenosas, igual", "poisonous spiders, the same"), (25, 26): ("con la serpiente de jade dentro; si no, es la muerte", "with the jade snake inside; otherwise it is death"),
            (35, 36): ("cuando los sacerdotes tienen su pectoral", "once the priests have their breastplate"), (50, 51): ("cuando la tormenta derriba el árbol", "once the storm knocks the tree down")},
      "b": {(13, 14): QUEMA, (14, 13): QUEMA, (15, 30): ("con los cuatro libros en el estante", "with the four books on the shelf"), (16, 17): PUERTA, (24, 25): ("con la cachiporra entre las argollas", "with the club through the rings"),
            (19, 18): ("tapando antes el agujero del canalón; si no, el gas mata", "after plugging the hole in the channel; otherwise the gas kills"), (20, 21): ("con la esfera tapada", "with the sphere covered"), (27, 21): ("con la esfera tapada", "with the sphere covered"),
            (28, 22): ("con el tronco en la sala de los muros", "with the log in the room of the walls"), (22, 28): SALA22, (30, 34): SOL, (45, 50): ("cuando el sol tapona la cascada", "once the sun plugs the waterfall"), (60, 64): SIPAC, (60, 61): SIPAC, (60, 62): SIPAC,
            (52, 63): ("con la máscara puesta", "wearing the mask"), (65, 63): ("con la máscara puesta", "wearing the mask"), (70, 71): GUARDIAN,
            (71, 72): ("dándoles a los muertos la fruta de kappok", "by giving the dead the kappok fruit"), (73, 74): ("cuando la esfera destroza la puerta", "once the sphere smashes the door")}}
# las que no estan en la tabla de conexiones: localidad, como se dice, a donde, que hace falta
MAS = {"a": [(27, "comer el botón de mescal", "eat the mescal button", 19, "un águila baja el cuchillo", "an eagle brings the knife down")],
       "b": [(65, "seguir a Kuill", "follow Kuill", 66, "EXAMINAR BUITRES lo hace bajar", "EXAMINAR BUITRES makes him come down")]}
OBJ_EN = {"a": ["a burning tassel", "a bowl of Chac Mool", "a bench", "a wooden cylinder", "an urn", "an altar", "a vessel", "a saucepan", "a soup bowl", "a casserole", "a jug", "a plate", "the cenote", "the cenote", "an abandoned honeycomb", "a new honeycomb",
                "a gourd", "a flask", "a pot", "an ampoule", "a carved spider", "a guama pod", "a metal prism", "a viewer", "a piece of crystal", "a piece of quartz", "a codex", "a ring", "a brown stone", "a red stone", "a yellowish stone", "a piece of coal",
                "a green stone", "an onyx", "a ruby", "a sapphire", "a diamond", "an emerald", "a cacao fruit", "a cinnamon branch", "a vanilla fruit", "a peyotl flower", "a mescal button", "a lancet", "a royal breastplate", "a chisel", "a mallet", "a knife",
                "a tobacco leaf", "a dry tobacco leaf", "a cigar", "a pipe", "a piece of belché bark", "a rose", "a stone rose", "a cotton tassel", "a golden sun", "a blanket", "a jade snake", "a corn cob", "a ball", "a key", "guama liquid", "clean water", "dirty water",
                "honey", "mead", "hot chocolate", "copal resin", "rubber resin", "belché drink", "slimy substance", "chicha"],
          "b": ["a stand", "an urn", "a basket", "a shelf", "", "", "", "", "a key", "a saucepan", "a ring", "a glowing sphere", "a sphere", "a mushroom", "a log", "a skull", "a staff of office", "a club", "a mallet", "a vessel", "a mat", "a copy of the Popol Vuh",
                "a copy of the Chilan Balam", "a copy of the Annals of the Cakchiquels", "a copy of the Book of the Lords of Totonicapan", "a mirror", "a desert rose", "a handful of cactus spines", "a bunch of dates", "a sword", "a piece of wax", "some wax plugs", "a magic philtre",
                "a bottle", "a jar of honey", "a mask", "the kappok fruits"]}
_PASADO = ("girando el anillo", "by turning the ring")
# los que no estan a la vista: localidad: (objeto, como aparece)
ESCONDIDO = {"a": {16: [(20, "en la puerta", "on the gate")], 17: [(21, "moviendo el árbol", "by shaking the tree")], 18: [(38, "de su árbol", "from its tree"), (52, "cortándola con la lanceta", "by cutting it with the lancet")],
                   19: [(47, "lo baja el águila", "the eagle brings it down")], 22: [(27, "a cambio del chocolate", "in return for the chocolate")], 28: [(k, *_PASADO) for k in (17, 18, 19)], 32: [(22, "a cambio del cuchillo purificado", "in return for the purified knife")],
                   36: [(24, "picando la pared", "by chipping the wall")], 42: [(k, "de su planta", "from its plant") for k in (39, 40, 48, 59)], 46: [(55, "a cambio de la rosa de piedra", "in return for the stone rose")],
                   51: [(3, "flotando, a cambio de la ampolla", "floating, in return for the ampoule"), (26, "dentro del cilindro", "inside the cylinder")], 53: [(51, "a cambio del cigarro", "in return for the cigar")],
                   55: [(41, "de los cactus", "from the cacti"), (15, "en el muro, con la pipa", "in the wall, with the pipe"), (44, "dentro de la bancada hueca", "inside the hollow bench"), (61, "a cambio de la pelota", "in return for the ball")]},
             "b": {10: [(9, "en el soporte", "on the stand")], 12: [(13, "en la pared", "on the wall")], 16: [(8, "puesta por el otro lado de la puerta", "on the other side of the door")], 46: [(25, "cuando Tezcatlipoca se ve en el hielo", "when Tezcatlipoca sees himself in the ice")],
                   49: [(27, "de los cactus", "from the cacti")], 50: [(27, "de los cactus", "from the cacti")], 51: [(27, "de los cactus", "from the cacti")], 56: [(26, "junto a la roca", "by the rock")], 57: [(28, "de las palmeras", "from the palm trees")],
                   62: [(32, "lo da Zyanya a cambio de la rosa", "Zyanya gives it in return for the rose")], 64: [(35, "la da Xiutecutli a cambio de la miel", "Xiutecutli gives it in return for the honey")], 68: [(36, "del árbol", "from the tree")]}}
NOTA = {"a": {16: ("Aquí empieza la primera parte.", "The first part starts here."), 22: ("Aquí acaba la primera parte: bajo una de las losas del suelo.", "The first part ends here: under one of the floor slabs."),
              39: ("Coatlicue roba aquí todo lo que se lleve encima, salvo que esté la serpiente de jade.", "Here Coatlicue steals everything you carry, unless you have the jade snake."),
              48: ("Lo que se mete en el cuenco, de uno en uno, se transforma.", "Whatever you put in the bowl, one thing at a time, is transformed."), 43: ("Las piedras que dan las apariciones, metidas en la urna, se hacen gemas.", "The stones the apparitions give you turn into gems in the urn.")},
        "b": {11: ("Aquí empieza la segunda parte, a oscuras.", "The second part starts here, in the dark."), 38: ("Aquí espera Tezcatlipoca.", "Tezcatlipoca waits here."), 48: ("Aquí espera Yum Kcimil: quien se queda cuatro turnos con él se congela.", "Yum Kcimil waits here: stay four turns with him and you freeze."),
              60: ("Aquí aparece el gigante Sipac.", "The giant Sipac turns up here."), 62: ("Sin los tapones en los oídos, al segundo turno te haces roca.", "Without the plugs in your ears, on the second turn you become a rock."), 63: ("Aquí se derrite la cera.", "Wax melts here."),
              74: ("Aquí acaba el juego.", "The game ends here.")}}


def baja(t):
    return t[0].lower() + t[1:].rstrip(".")


def texto(cara, tab, n):
    if n in ENTERO[cara]:
        return ENTERO[cara][n] + "."
    m = MAS_TEXTO[cara].get(n, "")
    b = tab[BASE[cara].get(n, n)] if (cara, n) != ("b", 55) else tab[53] + tab[55]
    t = " ".join((re.sub(r"\{1[0-9]\}", " ", b).strip() + ("" if m[:1] == "." else " ") + m).split())
    return t if t[-1:] in ".!?" else t + "."


def sitios(cara):
    d = A.Daad(A.memoria([(modulos.crudo("aventura_" + cara), 0x100)]), {})
    tab, con, ob, r = d.tabla("t_localidades", d.n_loc), d.conexiones(), d.objetos(), []
    for n, (x, y, es, en, tr) in (A_ if cara == "a" else B_).items():
        s = {"n": n, "nombre_es": es, "nombre_en": en, "texto_es": texto(cara, tab, n), "texto_en": tr, "x": x, "y": y, "salidas": []}
        for v, a, _c in con[n]:
            if a == n:                                          # al mismo sitio
                continue
            si = SI[cara].get((n, a), ("", ""))
            s["salidas"].append({"por_es": POR[v][0], "por_en": POR[v][1], "a": a, "si_es": si[0], "si_en": si[1]})
        for de, pes, pen, a, ses, sen in MAS[cara]:
            if de == n:
                s["salidas"].append({"por_es": pes, "por_en": pen, "a": a, "si_es": ses, "si_en": sen})
        o = [(baja(q["nombre"]), OBJ_EN[cara][q["n"]]) for q in ob if q["donde"] == n]
        for k, e1, e2 in ESCONDIDO[cara].get(n, []):
            o.append(("%s (%s)" % (baja(ob[k]["nombre"]), e1), "%s (%s)" % (OBJ_EN[cara][k], e2)))
        s["objetos_es"], s["objetos_en"] = [q[0] for q in o], [q[1] for q in o]
        s["nota_es"], s["nota_en"] = NOTA[cara].get(n, ("", ""))
        r.append(s)
    return sorted(r, key=lambda s: s["n"])


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    print(json.dumps(sitios(sys.argv[1]), indent=1, ensure_ascii=False))
