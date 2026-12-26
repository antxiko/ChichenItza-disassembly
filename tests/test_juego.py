"""El juego ejecutado (tools/maquina.py), comparado con lo que dicen los listados. Hace falta la BIOS de un MSX1."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import imagenes  # noqa: E402
import mapa  # noqa: E402
import modulos  # noqa: E402
import pantalla  # noqa: E402
import solucion  # noqa: E402
from maquina import Maquina  # noqa: E402
from partida import OBJETOS, Juego  # noqa: E402


class Carga(unittest.TestCase):
    def test_las_dos_cintas(self):
        """RUN"CAS:" deja en la memoria la base de datos, el interprete y los dibujos, cada cosa en su sitio."""
        for c in "ab":
            g = Maquina().carga(c)
            for m in ("aventura_" + c, "dibujos_" + c):
                n = min(modulos.tam(m), 0xB000 - modulos.org(m))
                self.assertEqual(bytes(g.mem[modulos.org(m):modulos.org(m) + n]), modulos.crudo(m)[:n], m)
            i = modulos.crudo("interprete")
            self.assertEqual(bytes(g.mem[0xB00A:0xB000 + len(i)]), i[10:])

    def test_la_pantalla_de_carga(self):
        """La que dibuja tools/imagenes.py es la que deja en la VRAM el programa de la cinta."""
        g = Maquina().carga("a", hasta=0x8829)
        self.assertEqual((pantalla.indices(g.vram, g.vr) != imagenes.carga()).sum(), 0)


class Solucion(unittest.TestCase):
    def test_primera_parte(self):
        j, r = solucion.juega("a")
        self.assertEqual(len(r) - 1, len(solucion.ordenes("a")))
        self.assertIn("RICO PAPASITO", r[-1][2])
        self.assertEqual([j.marca(k) for k in range(164, 172)], [255] * 8)      # las ocho apariciones, contentas
        self.assertEqual([x for x in j.g.al_psg() if x[1] in (8, 9, 10) and x[2]], [])      # y ni un sonido

    def test_segunda_parte(self):
        _j, r = solucion.juega("b")
        self.assertEqual((r[-1][1], len(r) - 1), (74, len(solucion.ordenes("b"))))
        self.assertIn("\u00a1ESTA VACIA!", r[-1][2])


class OtrosVolcados(unittest.TestCase):
    def test_el_templo_del_jaguar(self):
        """Con el byte 0x95F9 a 128, como en otros volcados, al llegar al templo sale un error y se empieza otra vez; con el de esta cinta, no."""
        for v, donde in ((0, 52), (128, 16)):
            j = Juego("a")
            j.g.mem[0x95F9] = v
            for x in ("OESTE", "OESTE", "OESTE", "OESTE", "NORTE", "OESTE"):
                j.orden(x)
            self.assertEqual((j.marca(38), j.marca(31)), (donde, 6 if donde == 52 else 0))


class Mapa(unittest.TestCase):
    def test_los_textos_son_los_del_juego(self):
        for c in "ab":
            j = imagenes.empieza(c)
            m = j.g.guarda()
            for s in mapa.sitios(c):
                imagenes.lleva(j, m, s["n"])
                t = "".join(s["texto_es"].split()).rstrip(".")
                if (c, s["n"]) == ("b", 74):                     # se para en la primera tecla
                    t = t[:t.index("alolargo")]
                self.assertIn(t, "".join(j.texto.split()), (c, s["n"]))


class Secretos(unittest.TestCase):
    def test_woho(self):
        self.assertIn("you have found the secret Kinky Kipper message", Juego("a").orden("WOHO"))
        self.assertIn("the second Kinky Kipper message", imagenes.empieza("b").orden("WOHO"))

    def test_otra_clave(self):
        j = Juego("b")
        self.assertIn("Clave incorrecta", j.orden("PEPE"))
        self.assertEqual(j.marca(38), 0)

    def test_las_piedras_y_la_urna(self):
        """Cada piedra, en la urna, se hace gema."""
        for k in range(28, 33):
            j = Juego("a")
            j.pon_marca(38, 43)
            j.g.mem[OBJETOS + k] = 4
            j.orden("DORMIR")
            self.assertEqual((j.g.mem[OBJETOS + k], j.g.mem[OBJETOS + k + 5]), (252, 4), k)

    def test_coatlicue_y_la_serpiente(self):
        """En el 39, sin la serpiente de jade, lo que se lleva acaba en la fosa (39 a 26)."""
        for con in (False, True):
            j = Juego("a")
            j.pon_objeto(46, 254)
            if con:
                j.pon_objeto(58, 254)
            j.pon_marca(234, 100)
            j.pon_marca(38, 39)
            j.orden("DORMIR")
            self.assertEqual(j.g.mem[OBJETOS + 46], 254 if con else 26)

    def test_el_rotulo_del_trastero(self):
        """Fallo: el sitio 33 de la segunda parte es de la piramide, y el rotulo dice "Xibalba nivel"."""
        j = imagenes.empieza("b")
        m = j.g.guarda()
        imagenes.lleva(j, m, 33)
        self.assertIn("Pir\u00e1mide. Xibalb\u00e1 nivel.", j.texto)


if __name__ == "__main__":
    unittest.main()
