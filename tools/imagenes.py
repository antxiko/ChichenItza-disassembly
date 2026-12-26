#!/usr/bin/env python3
"""La pantalla de carga, los titulos y la pantalla de cada localidad, pintados por el propio juego (tools/partida.py): se escribe la localidad en su marca y se
vuelve a empezar el proceso 0. Las localidades con dibujo se cortan por debajo de el; las que no lo tienen van enteras, con su texto. Uso: imagenes.py carpeta"""
import os
import sys

import numpy as np
from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import modulos  # noqa: E402
import pantalla  # noqa: E402
import partida as P  # noqa: E402

CLAVE = "RICO PAPASITO"
ALTO = 120                                                       # la fila del titulo y las 14 del dibujo
SITIOS = {"a": [n for n in range(16, 56) if n != 21], "b": list(range(10, 75))}


def con_dibujo(cara, n):
    """El numero del dibujo que se pone en la localidad n (proceso 35 de la primera parte y 25 de la segunda), o None."""
    if cara == "a":
        return {16: 1, 52: 2, 20: 3, 23: 3, 39: 4, 44: 9, 22: 10, 33: 10, 35: 10, 38: 10, 46: 10}.get(n)
    return n if n < 30 else None if n < 34 else 5 if n < 49 else 2 if n < 53 else 9 if n in (67, 68) else 6 if n > 71 else None


def empieza(cara, **k):
    j = P.Juego(cara, **k)
    if cara == "b":
        j.orden(CLAVE)
    return j


def lleva(j, m, n):
    """Pone el juego en la localidad n y la describe, hasta que pide una orden o hasta que se acaba la partida."""
    j.g.vuelve(m)
    if j.cara == "a":
        j.pon_marca(231, 100)                                    # sin apariciones
        if n == 26:                                              # con la serpiente de jade en la fosa, que duerme a las demas
            j.g.mem[P.OBJETOS + 58] = 26
            j.pon_marca(233, 26)
    else:
        j.pon_objeto(11, 254)                                    # con la esfera de luz, tapada con la alfombrilla en la sala que la refleja
        j.pon_marca(125, 255)
        j.pon_objeto(20, 254)
        j.pon_marca(131, 255 if n == 21 else 0)
        j.g.mem[P.OBJETOS + 31] = j.g.mem[P.OBJETOS + 35] = 253  # los tapones y la mascara, puestos
        j.pon_marca(164, 255)                                    # los muertos en muerte ya tienen su fruta
    j.a(n, dibujo=con_dibujo(j.cara, n) is not None)
    return j.hasta_linea(sueltas=1 if (j.cara, n) == ("b", 74) else 0, para=(P.APAGA,))      # en el 74 se acaba: se para antes de que limpie la pantalla


def sacar(j, m, n):
    i = lleva(j, m, n).g.indices()
    return (i[:ALTO] if con_dibujo(j.cara, n) else i).copy()


def guarda(i, f, escala=2):
    pantalla.a_imagen(i, escala).save(f)


def carga(escondido=False):
    """La pantalla de carga: puntos y colores del Spectrum, con las tablas de color del programa que la ensena. Con escondido, los puntos que tienen el color del
    papel se pintan de amarillo: asi se ve lo que hay escrito con la tinta igual que el papel."""
    c = modulos.crudo("portada")
    b, tinta, papel = c[0x100:0x1C00], c[0xAC:], c[0xB4:]
    z, at = b[:0x1800], b[0x1800:]
    r = np.zeros((192, 256), np.uint8)
    for y in range(192):
        for x in range(32):
            p, k = z[(y & 0xC0) << 5 | (y & 7) << 8 | (y & 0x38) << 2 | x], at[(y >> 3) * 32 + x]
            v = tinta[k & 7] | papel[k >> 3 & 7]
            for q in range(8):
                s = p & 0x80 >> q
                r[y, 8 * x + q] = 11 if s and escondido and v >> 4 == v & 15 else v >> 4 if s else v & 15
    return r


def main(d):
    os.makedirs(d, exist_ok=True)
    guarda(carga(), os.path.join(d, "carga.png"))
    guarda(carga(True)[152:184, 56:184], os.path.join(d, "escondido.png"), 5)
    for c in "ab":
        guarda(P.Juego(c, titulo=1).g.indices(), os.path.join(d, "titulo_%s.png" % c))
        j = empieza(c)
        m = j.g.guarda()
        for n in SITIOS[c]:
            guarda(sacar(j, m, n), os.path.join(d, "loc_%s_%02d.png" % (c, n)))
    print(len(os.listdir(d)), "imagenes en", d)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes")
