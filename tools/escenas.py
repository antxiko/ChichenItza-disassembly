#!/usr/bin/env python3
"""Los GIF: el juego ejecutado y las imagenes que pinta el haz, a su ritmo (50 por segundo). Las letras las pone el guion cuando el juego espera una tecla.

Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402


class Camara:
    def __init__(self, j):
        self.j, self.im, self.t, self.k = j, [], [], 0

    def foto(self, n=1):
        i = np.frombuffer(bytes(self.j.g.cuadro), np.uint8).reshape(192, 256)
        if not self.im or (i != self.im[-1]).any():
            self.im.append(i.copy())
            self.t.append(self.k)
        self.k += n

    def hasta_linea(self, espera=60):
        """Hasta que el juego pide una linea; a cada tecla suelta le contesta tras una espera."""
        while True:
            p = self.j.g.un_cuadro(P.TECLA, P.TECLA_TIEMPO, P.PAUSA)
            if p is None:
                self.foto()
            elif p == P.PAUSA:
                self.j._tecla(0)
            elif self.j.g.w(self.j.g.z.sp) in P.DE_LINEA:
                return
            else:
                self.foto(espera)
                self.j._tecla(32)

    def orden(self, t, lee=130):
        for c in t:
            self.j._tecla(ord(c))
            self.hasta_linea()
            self.foto(5)
        self.j._tecla(13)
        self.hasta_linea()
        self.foto(lee)

    def guarda(self, ruta, escala=2, cola=1.5):
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * max(2, b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-20s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


def hasta(cara, ultima, antes=0):
    """La solucion jugada hasta justo antes de esa orden (la primera vez que sale), y ella y las que siguen; antes=-2, dos ordenes antes."""
    from solucion import ordenes
    j, o = P.Juego(cara), ordenes(cara)
    k = o.index(ultima) + antes
    for x in o[:k]:
        j.orden(x)
    return j, o[k:]


def se_dibuja():
    """Como se dibuja una pantalla: el Templo del Jaguar, linea a linea y relleno a relleno. Se han escrito la localidad en su marca y los turnos
    que faltan para la aparicion siguiente en la 231."""
    j = P.Juego("a")
    j.pon_marca(231, 100)                                        # sin la aparicion que hay en esa localidad
    j.a(52)
    c = Camara(j)
    c.hasta_linea()
    return c


def la_aparicion():
    """La primera aparicion, en la explanada de Ucyabnal. Jugado: las 13 primeras ordenes de la solucion."""
    j, o = hasta("a", "ABRIR PANAL")
    c = Camara(j)
    c.foto(40)
    for x in o[:2]:
        c.orden(x, 120)
    return c


def los_dos_dioses():
    """Tezcatlipoca absorbe a Yum Kcimil y se queda sin voluntad al verse en el hielo. Jugado: la solucion hasta ahi."""
    j, o = hasta("b", "COGER ESPEJO", -2)
    c = Camara(j)
    c.foto(40)
    for x in o[:3]:
        c.orden(x, 200)
    return c


def ultima(c, x):
    """La orden con la que se acaba, hasta que el juego pregunta si se juega otra vez."""
    for q in x:
        c.j._tecla(ord(q))
        c.hasta_linea()
        c.foto(5)
    c.j._tecla(13)
    for _ in range(900):
        p = c.j.g.un_cuadro(P.TECLA, P.TECLA_TIEMPO, P.OTRA)
        if p == P.OTRA or p is not None and c.j.g.w(c.j.g.z.sp) in P.DE_LINEA:
            break
        c.foto(1 if p is None else 120)
        if p is not None:
            c.j._tecla(32)
    c.foto(150)
    return c


def el_final():
    """Las tres ultimas ordenes de la segunda parte. Se llega jugando la solucion entera."""
    j, o = hasta("b", "DEJAR ESFERA")
    c = Camara(j)
    c.foto(40)
    for x in o[:-1]:
        c.orden(x, 150)
    return ultima(c, o[-1])


ESCENAS = [se_dibuja, la_aparicion, los_dos_dioses, el_final]


def main(d, *cuales):
    os.makedirs(d, exist_ok=True)
    for f in ESCENAS:
        if not cuales or f.__name__ in cuales:
            f().guarda(os.path.join(d, f.__name__ + ".gif"))


if __name__ == "__main__":
    main(*(sys.argv[1:] or ["work/web/gif"]))
