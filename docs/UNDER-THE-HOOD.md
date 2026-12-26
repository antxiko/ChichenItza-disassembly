# Under the hood

## Rebuilding the tapes

The tapes are not distributed. With yours in the root as `chichen_a.tsx` (58,539 bytes, sha1 `78c25d631fca4f72e0963c389d0365c2ec77ef60`) and `chichen_b.tsx` (51,498 bytes, sha1 `fac5f386ed680eab1e437184f9a6d426470466cc`):

    make              # trace, listings, the tapes assembled byte for byte, and checks
    make test         # the tests of the listing
    make test_juego   # the tests of the game, with both solutions (they need gcc and an MSX BIOS)
    make imagenes     # the screens (needs PIL)
    make gif          # the scenes
    make web          # the pages, with Jekyll

`make verify` reassembles the listings, builds both sides from them and compares them in full with the originals.

## The figures

| | |
|---|---|
| bytes in all the listings | 91,719 |
| of which, code | 8,267 |
| and data | 83,452 |
| instructions | 4,224 |
| commented instructions | 1,738 (41.1%) |
| routines and labels | 654 |

Twelve stray bytes are left in the pictures that nobody has been seen to use. It has not been tested on a real MSX. The comments in the listings are in Spanish.

## The listings

| | What it is |
|---|---|
| `interprete.asm` | the program: the DAAD interpreter, the same on both sides |
| `aventura_a.asm`, `aventura_b.asm` | each part: vocabulary, texts, connections, objects and orders, **with everything written alongside** |
| `dibujos_a.asm`, `dibujos_b.asm` | the pictures, order by order |
| `portada.asm` | the loading screen |
| `ranuras.asm` | finds where the RAM is |
| `arranca.asm` and the rest | take each file to its place and start the game |

| In `interprete.asm` | |
|---|---|
| `proceso_0` (0xB12D) | running process 0, which is the whole game |
| `fila_siguiente` (0xB140) | the next row of a process |
| `orden_siguiente` (0xB17C) | running an order |
| `o_extern` (0xB2BA) | calling the routine the database brings along |
| `peso_de_objeto` (0xB8CF) | what an object weighs, with its contents |
| `uno_de_la_lista` (0xBA6B) | listing objects |
| `busca_palabra` (0xBC88) | looking up a word |
| `pide_linea` (0xC025) | asking for a line |
| `pinta_dibujo` (0xC2B8) | painting a picture |
| `recorre_dibujo` (0xC31E) | going through its orders |
| `lee_tecla` (0xC880) | waiting for a key |
| `pon_ventana` (0xC8D8) | changing window |
| `escribe_letra` (0xC99A) | writing a letter |
| `interrupcion` (0xCF9A) | the interrupt |

## How it is made

- **The program is, byte for byte, the one in Los Templos Sagrados and La Aventura Espacial.** It is DAAD, the system Aventuras AD used to make its games for several computers. It reads a database and obeys it: change the database and it is another game.
- **The logic is tables**: 565 rows in each part.
- **Part one brings its own routine**, 17 bytes long: it copies a table into memory with the liquids in each container and the eight apparitions.
- **The texts are compressed**, with their bits inverted: nothing on the tape can be read. There are 239 messages in part one and 245 in part two, not counting the places.
- **The pictures are instructions**, not images: point, line, fill, colour, and calling another picture.
- **The loading screen comes from the Spectrum**: it is copied to 0x4000, where it lived on that computer, and from there it goes to the MSX.
- **There is no sound.**
