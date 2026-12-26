# Secretos y fallos

## La firma en negro sobre negro

La pantalla de carga lleva algo escrito que no se ve: la tinta y el papel son los dos negros. Está a la izquierda del logotipo de AD. Pintado de amarillo, sale esto:

![la firma escondida](../imagenes/escondido.png)

**"by The Laughin' Kipper for"**, y sigue con el logotipo: *por The Laughin' Kipper, para AD*. *Kipper* es arenque, y la palabra vuelve a salir en el mensaje de aquí abajo. Quién es, la cinta no lo dice. Está en las dos caras, y también en las otras copias que hemos mirado.

## WOHO

Escribe **WOHO** y el juego te habla en inglés. Ninguna pista lleva a esa palabra. Hay un mensaje en cada parte.

La primera:

> Congratulations, you have found the secret Kinky Kipper message. Tell your family, friends and neighbors at 11. By the way, have you ever made noise at 4 a.m.? Have you ever played tubular balls? Have you ever danced with the Kinky Kippers in the pale moonlight? Have you ever eaten a noodle omelette? Have you ever had a dream or two? If you have then you surely are Kinky but, are you a Kipper? (or Kiperette?)

*Enhorabuena, has encontrado el mensaje secreto del Kinky Kipper. Cuéntaselo a tu familia, amigos y vecinos a las once. Por cierto, ¿has hecho ruido alguna vez a las cuatro de la mañana? ¿Has tocado las bolas tubulares? ¿Has bailado con los Kinky Kippers a la pálida luz de la luna? ¿Has comido tortilla de fideos? ¿Has tenido un sueño o dos? Si es que sí, seguro que eres Kinky, pero ¿eres un Kipper? (¿o una Kiperette?)*

La segunda:

> Oh, blimey! You've found the second Kinky Kipper message! We're not going back to football anyway so don't ask me what's happens now, just give my regards to Little Frank, awright?

*¡Caramba! ¡Has encontrado el segundo mensaje del Kinky Kipper! De todos modos no vamos a volver al fútbol, así que no me preguntes qué pasa ahora; dale recuerdos a Little Frank, ¿vale?*

## Bromas

- Si te matas andando a oscuras: "Quizá deberías jugar la Aventura Original...".
- **GRABAR ABEJA** guarda la partida en la memoria. Para el juego, ABEJA y RAM son la misma palabra.
- **Mirarse en el espejo** acaba la partida.
- La petaca que te regala Kukulkán al final, con "todos los males y desdichas", "¡ESTA VACIA!".

## El byte que rompe otras copias

Esta cinta está bien, y se acaba. Pero **hay copias circulando que no se pueden acabar**. Un solo byte cambiado, en 0x95F9, alarga una raya del dibujo del Templo del Jaguar hasta que se sale de la pantalla. Al llegar allí sale un error y el juego empieza de nuevo. Y allí está la jarra, sin la que no hay chocolate.

Lo tienen una versión en .cas y otra en disco de las que hemos mirado. Lo hemos ejecutado con el byte bueno y con el malo.

## Fallos

- **El trastero de la segunda parte** se anuncia como "Xibalbá", y no lo es: todavía estás en la pirámide.
- **Mensajes que no salen nunca**: "Ya no hay más gas" y "La cachiporra traba la losa, dejando el pasaje abierto", en la segunda parte.
- Erratas: "plantas de tabacl y mahis", "arquelología".
- En el último fichero de la segunda cara va un trozo de la primera que nadie usa.
