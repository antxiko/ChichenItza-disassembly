#!/usr/bin/env python3
"""Que trozo de la cinta es cada listado, y donde se ejecuta o se usa.

Cada cara son un cargador en BASIC y siete ficheros BIN: las ranuras, la pantalla de carga, los dos trozos de la base de datos, los dibujos, el interprete y
un ultimo trozo con el arranque. Los trozos de la base de datos llevan detras el programa que los pone en su sitio.
"""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
# listado: (cara, [(fichero, desde, cuantos bytes)...], direccion donde se usa, que es)
MODULOS = {
    "ranuras": ("a", [("07_slots", 0, 257)], 0x9000, "busca donde esta la RAM"),
    "portada": ("a", [("09_scr", 0, 7170)], 0x8800, "la pantalla de carga y el programa que la ensena, iguales en las dos caras"),
    "interprete": ("a", [("17_dmsxi", 0, 0x2169)], 0xB000, "el interprete DAAD, igual en las dos partes"),
    "aventura_a": ("a", [("11_part1", 0, 0x3F00), ("13_part11", 0, 0x4000), ("19_part13", 0, 0x168)], 0x0100, "la base de datos de la primera parte"),
    "aventura_b": ("b", [("11_part2", 0, 0x3F00), ("13_part22", 0, 0x2FE1)], 0x0100, "la base de datos de la segunda parte"),
    "dibujos_a": ("a", [("15_part1", 0, 0x21B0)], 0x8E51, "los dibujos de la primera parte"),
    "dibujos_b": ("b", [("15_part2", 0, 0x164F)], 0x99B2, "los dibujos de la segunda parte"),
    "sube_datos_0": ("a", [("11_part1", 0x3F00, 33)], 0xCF00, "lleva a su sitio el primer trozo de la base de datos, igual en las dos caras"),
    "sube_datos_a1": ("a", [("13_part11", 0x4000, 33)], 0xD000, "lleva a su sitio el segundo trozo de la base de datos (primera parte)"),
    "sube_datos_b1": ("b", [("13_part22", 0x2FE1, 32)], 0xBFE1, "lleva a su sitio el segundo trozo de la base de datos (segunda parte)"),
    "arranca": ("a", [("19_part13", 0x168, 49)], 0xD368, "lleva a su sitio lo ultimo de la base de datos y arranca, igual en las dos caras"),
}
DATOS = [m for m in MODULOS if m.split("_")[0] in ("aventura", "dibujos")]
CODIGO = [m for m in MODULOS if m not in DATOS]
# cada fichero de cada cara, con los listados que lo hacen (con :n, el trozo n del listado)
FICHEROS = {
    "a": [("07_slots", ["ranuras"]), ("09_scr", ["portada"]), ("11_part1", ["aventura_a:0", "sube_datos_0"]), ("13_part11", ["aventura_a:1", "sube_datos_a1"]),
          ("15_part1", ["dibujos_a"]), ("17_dmsxi", ["interprete"]), ("19_part13", ["aventura_a:2", "arranca"])],
    "b": [("07_slots", ["ranuras"]), ("09_scr", ["portada"]), ("11_part2", ["aventura_b:0", "sube_datos_0"]), ("13_part22", ["aventura_b:1", "sube_datos_b1"]),
          ("15_part2", ["dibujos_b"]), ("17_dmsxi", ["interprete"]), ("19_part13", ["aventura_a:2", "arranca"])]}


def lee(*p):
    with open(os.path.join(*p), "rb") as f:
        return f.read()


def cuerpo(cara, f):
    return lee(W, "cinta_" + cara, f + ".bin")[6:]


def crudo(m):
    c, t, _o, _q = MODULOS[m]
    return b"".join(cuerpo(c, f)[d:d + n] for f, d, n in t)


def trozo(p, b):
    """De los bytes b del listado p ("nombre" o "nombre:n"), los que van en ese fichero."""
    m, _s, k = p.partition(":")
    if not k:
        return b
    ns = [n for _f, _d, n in MODULOS[m][1]]
    d = sum(ns[:int(k)])
    return b[d:d + ns[int(k)]]


def org(m):
    return MODULOS[m][2]


def tam(m):
    return sum(n for _f, _d, n in MODULOS[m][1])


if __name__ == "__main__":
    import sys
    if sys.argv[1] == "prepara":
        for c, fs in FICHEROS.items():                             # entre todos los listados, los ficheros enteros
            for f, ps in fs:
                assert b"".join(trozo(p, crudo(p.partition(":")[0])) for p in ps) == cuerpo(c, f), (c, f)
        for m in MODULOS:
            b = crudo(m)
            assert len(b) == tam(m), (m, len(b), tam(m))
            with open(os.path.join(W, m + ".raw"), "wb") as f:
                f.write(b)
    elif sys.argv[1] == "org":
        print("0x%04X" % org(sys.argv[2]))
    elif sys.argv[1] == "tam":
        print(tam(sys.argv[2]))
    elif sys.argv[1] == "titulo":
        print("CHICHEN ITZA - MSX (Dinamic) - " + MODULOS[sys.argv[2]][3])
