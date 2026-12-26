# Por dentro

## Rehacer las cintas

Las cintas no se distribuyen. Con las tuyas en la raíz como `chichen_a.tsx` (58.539 bytes, sha1 `78c25d631fca4f72e0963c389d0365c2ec77ef60`) y `chichen_b.tsx` (51.498 bytes, sha1 `fac5f386ed680eab1e437184f9a6d426470466cc`):

    make              # trazado, listados, las cintas montadas byte a byte y comprobaciones
    make test         # las pruebas del listado
    make test_juego   # las pruebas del juego, con las dos soluciones (necesitan gcc y una BIOS de MSX)
    make imagenes     # las pantallas (necesita PIL)
    make gif          # las escenas
    make web          # las páginas, con Jekyll

`make verify` reensambla los listados, monta con ellos las dos caras y las compara enteras con las originales.

## Las cifras

| | |
|---|---|
| bytes en todos los listados | 91.719 |
| de ellos, código | 8.267 |
| y datos | 83.452 |
| instrucciones | 4.224 |
| instrucciones comentadas | 1.738 (41,1 %) |
| rutinas y etiquetas | 654 |

Quedan doce bytes sueltos en los dibujos que no se ha visto que use nadie. No se ha probado en un MSX de verdad.

## Los listados

| | Qué es |
|---|---|
| `interprete.asm` | el programa: el intérprete DAAD, igual en las dos caras |
| `aventura_a.asm`, `aventura_b.asm` | cada parte: vocabulario, textos, conexiones, objetos y órdenes, **con todo escrito al lado** |
| `dibujos_a.asm`, `dibujos_b.asm` | los dibujos, orden a orden |
| `portada.asm` | la pantalla de carga |
| `ranuras.asm` | busca dónde está la RAM |
| `arranca.asm` y los demás | llevan cada fichero a su sitio y arrancan |

| En `interprete.asm` | |
|---|---|
| `proceso_0` (0xB12D) | ejecutar el proceso 0, que es el juego entero |
| `fila_siguiente` (0xB140) | la fila siguiente de un proceso |
| `orden_siguiente` (0xB17C) | ejecutar una orden |
| `o_extern` (0xB2BA) | llamar a la rutina que traiga la base de datos |
| `peso_de_objeto` (0xB8CF) | lo que pesa un objeto, con lo de dentro |
| `uno_de_la_lista` (0xBA6B) | listar objetos |
| `busca_palabra` (0xBC88) | buscar una palabra |
| `pide_linea` (0xC025) | pedir una línea |
| `pinta_dibujo` (0xC2B8) | pintar un dibujo |
| `recorre_dibujo` (0xC31E) | recorrer sus órdenes |
| `lee_tecla` (0xC880) | esperar una tecla |
| `pon_ventana` (0xC8D8) | cambiar de ventana |
| `escribe_letra` (0xC99A) | escribir una letra |
| `interrupcion` (0xCF9A) | la interrupción |

## Cómo está hecho

- **El programa es, byte a byte, el de Los Templos Sagrados y La Aventura Espacial.** Es DAAD, el sistema con que Aventuras AD hacía sus juegos para varios ordenadores. Lee una base de datos y la obedece: cambia la base y es otro juego.
- **La lógica son tablas**: 565 filas en cada parte.
- **La primera parte trae una rutina propia**, de 17 bytes: copia a la memoria una tabla con los líquidos de cada recipiente y las ocho apariciones.
- **Los textos van comprimidos**, con los bits al revés: en la cinta no se lee nada. Son 239 mensajes en la primera parte y 245 en la segunda, sin contar los sitios.
- **Los dibujos son instrucciones**, no imágenes: punto, línea, rellenar, color, y llamar a otro dibujo.
- **La pantalla de carga viene del Spectrum**: se copia a 0x4000, que es donde estaba en aquel ordenador, y de ahí se pasa al MSX.
- **No hay sonido.**
