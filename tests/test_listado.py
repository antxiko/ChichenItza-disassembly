"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import glob
import hashlib
import json
import os
import re
import shutil
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import aventura as A  # noqa: E402
import mapa  # noqa: E402
import modulos  # noqa: E402
import monta_cintas  # noqa: E402

IMAGENES = next(d for d in (os.path.join(RAIZ, "docs", "imagenes"), os.path.join(RAIZ, "work", "web", "imagenes")) if os.path.isdir(d) or "work" in d)
BD = {c: A.Daad(A.memoria([(modulos.crudo("aventura_" + c), 0x100), (modulos.crudo("dibujos_" + c), modulos.org("dibujos_" + c))]), {}) for c in "ab"}


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_las_cintas_se_montan(self):
        """Con los once trozos salen las dos cintas. make verify lo hace con lo reensamblado."""
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in modulos.MODULOS:
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(modulos.crudo(m))
            for c, h in monta_cintas.sumas().items():
                self.assertEqual(hashlib.sha256(monta_cintas.monta(c, d)).hexdigest(), h)
        finally:
            shutil.rmtree(d)

    def test_lo_que_se_repite(self):
        """Cuatro de los siete ficheros son iguales en las dos caras."""
        for f in ("07_slots", "09_scr", "17_dmsxi", "19_part13"):
            self.assertEqual(modulos.cuerpo("a", f), modulos.cuerpo("b", f), f)

    def test_no_falta_nada(self):
        """Los trozos de la base de datos llegan justo a donde dice el campo fin de la cabecera."""
        for c, fin in (("a", 0x8168), ("b", 0x6FE1)):
            self.assertEqual((BD[c].p["fin"], 0x100 + modulos.tam("aventura_" + c)), (fin, fin))

    def test_el_byte_del_jaguar(self):
        """0x95F9, dentro del dibujo 2: aqui 0 (LINE -48,0). En otros volcados que circulan es 128, y la linea se sale de la pantalla."""
        self.assertEqual(modulos.crudo("dibujos_a")[0x95F7 - 0x8E51:0x95FA - 0x8E51], bytes([0x41, 0x30, 0]))

    def test_el_mensaje_escondido(self):
        """En la pantalla de carga, fila 20 (y los rabos de las letras, en la 21), columnas 10 a 21: hay puntos, y la tinta y el papel son el mismo color."""
        b = modulos.crudo("portada")[0x100:0x1C00]
        junto = [(f, x) for f in range(24) for x in range(32) if (b[0x1800 + 32 * f + x] ^ b[0x1800 + 32 * f + x] >> 3) & 7 == 0 and
                 any(b[(f >> 3) << 11 | y << 8 | (f & 7) << 5 | x] for y in range(8))]
        self.assertEqual(junto, [(20, x) for x in range(10, 22)] + [(21, 10), (21, 15), (21, 18)])


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m in modulos.CODIGO:
            org, hecho = modulos.org(m), bytearray(modulos.tam(m))
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[a - org:b - org] = b"\1" * (b - a)
            self.assertEqual(hecho.count(0), 0, m)

    def test_los_datos_con_nombre(self):
        """En la base de datos no queda ni un byte sin saber que es; en los dibujos, cinco sueltos."""
        for c in "ab":
            self.assertNotIn("DATA_resto", lee("src", "aventura_%s.asm" % c))
            self.assertEqual(len(re.findall("DATA_resto", lee("src", "dibujos_%s.asm" % c))), 3)

    def test_rutinas_con_nombre(self):
        for m in modulos.CODIGO:
            self.assertEqual(re.findall(r"\tcall (L_[0-9A-Fa-f]{4})", lee("src", m + ".asm")), [], m)

    def test_comentarios(self):
        n = [x for x in lee("src", "interprete.asm").splitlines() if re.match(r"^\t.*;[0-9a-f]{4}", x)]
        self.assertGreater(len(n), 3700)
        self.assertGreater(sum(x.count(";") > 1 for x in n) / len(n), 0.38)

    def test_segunda_linea(self):
        for m in modulos.MODULOS:
            self.assertRegex(lee("src", m + ".asm").splitlines()[1], r"^; CHICHEN ITZA - MSX \(Dinamic\) - ")


class Aventura(unittest.TestCase):
    def test_cifras(self):
        self.assertEqual([(d.n_loc, d.n_obj, d.n_men, d.n_sis, d.n_pro) for d in BD.values()], [(57, 73, 239, 241, 36), (75, 37, 245, 148, 29)])
        self.assertEqual([len(d.vocabulario()) for d in BD.values()], [394, 357])
        self.assertEqual([len(d.ordenes()) for d in BD.values()], [565, 565])
        for d in BD.values():
            d.ordenes()
            self.assertEqual(d.mal, [])

    def test_la_clave(self):
        """La que da el final de la primera parte es la que pide la segunda; basta con las cinco primeras letras."""
        self.assertIn("RICO PAPASITO", BD["a"].tabla("t_mensajes", BD["a"].n_men)[238])
        f = [x for x in BD["b"].ordenes() if x["tabla"] == 28 and x["verbo"] == "RICO"]
        self.assertEqual((f[0]["nombre"], f[0]["que"][0]), ("PAPAS", ("SET", [165])))

    def test_sin_sonido(self):
        """Ninguna de las dos bases de datos usa las ordenes que suenan, ni trae rutina de sonido ni de interrupcion."""
        for d in BD.values():
            self.assertEqual([q for x in d.ordenes() for q, _a in x["que"] if q in ("BEEP", "SFX", "CALL")], [])
            self.assertEqual((d.w(0x124), d.w(0x126)), (0, 0))

    def test_los_dibujos(self):
        self.assertEqual([len(d.dibujos()) for d in BD.values()], [21, 38])


class Mapa(unittest.TestCase):
    def test_estan_todas(self):
        """En el mapa estan todas las localidades que tienen texto, menos el titulo y la muerte."""
        for c, sobra in (("a", {0, 1}), ("b", {0, 1})):
            t = BD[c].tabla("t_localidades", BD[c].n_loc)
            self.assertEqual({n for n in t if t[n].strip()} - sobra - {s["n"] for s in mapa.sitios(c)}, set())

    def test_todo_traducido_y_con_pantalla(self):
        for c in "ab":
            for s in mapa.sitios(c):
                self.assertTrue(s["texto_en"] and s["nombre_en"], (c, s["n"]))
                self.assertTrue(os.path.exists(os.path.join(IMAGENES, "loc_%s_%02d.png" % (c, s["n"]))), (c, s["n"]))

    def test_las_salidas(self):
        """Las salidas del mapa llevan a localidades que estan en el."""
        for c in "ab":
            ns = {s["n"] for s in mapa.sitios(c)}
            self.assertTrue(all(x["a"] in ns for s in mapa.sitios(c) for x in s["salidas"]))


class Entrega(unittest.TestCase):
    def test_sin_restos_de_otros_juegos(self):
        malo = re.compile("phoenix|west ?bank|buggy|quijote|hardest|jabato|fideo|elfito|sagrados - msx|templos_[ab]|\\bconsol(a|e)\\b", re.I)
        for f in glob.glob(os.path.join(RAIZ, "tools", "*.py")) + glob.glob(os.path.join(RAIZ, "tools", "*.c")) + glob.glob(os.path.join(RAIZ, "src", "*")) + \
                [os.path.join(RAIZ, "Makefile")]:
            with open(f, encoding="utf-8") as h:
                self.assertIsNone(malo.search(h.read()), f)


if __name__ == "__main__":
    unittest.main()
