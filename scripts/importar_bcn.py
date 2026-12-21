#!/usr/bin/env python3
"""Importa normas desde la Biblioteca del Congreso Nacional (Ley Chile).

Para cada norma de fuentes/normas.json:
  1. Descarga el XML de la versión vigente.
  2. Guarda la respuesta cruda en fuentes/raw/<id>.xml.
  3. Extrae los artículos y su ubicación (libro, título, párrafo) a
     fuentes/<id>/articulos.json.
  4. Escribe un diagnóstico en fuentes/raw/<id>.diag.txt.

Sólo usa la biblioteca estándar. Pensado para correr en GitHub Actions.
"""

from __future__ import annotations

import json
import re
import sys
import time
import unicodedata
import urllib.request
import xml.etree.ElementTree as ET
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
FUENTES = RAIZ / "fuentes"

URLS = [
    "https://www.leychile.cl/Consulta/obtxml?opt=7&idNorma={id}",
    "https://nuevo.leychile.cl/servicios/Consulta/obtxml?opt=7&idNorma={id}",
    "https://www.bcn.cl/leychile/Consulta/obtxml?opt=7&idNorma={id}",
]
# Para normas identificadas sólo por número de ley.
URLS_LEY = [
    "https://www.leychile.cl/Consulta/obtxml?opt=7&idLey={id}",
    "https://nuevo.leychile.cl/servicios/Consulta/obtxml?opt=7&idLey={id}",
    "https://www.bcn.cl/leychile/Consulta/obtxml?opt=7&idLey={id}",
]

SUFIJOS = (
    "bis|ter|quater|quinquies|sexies|septies|octies|nonies|novies|decies|"
    "undecies|duodecies|terdecies|quaterdecies|quindecies"
)
RE_ARTICULO = re.compile(
    r"^\s*art(?:[ií]culo|\.)\s*([0-9]+)\s*(?:\.?\s*[°ºo](?![a-zñ])\.?)?"   # número y ordinal (1.o, 7°)
    r"(?:\s*-\s*([a-zñ]{1,2})(?![a-zñ]))?"                                  # letra: 145-A, 183-AC
    r"\s*((?:" + SUFIJOS + r")(?:\s+[a-zñ](?![a-zñ]))?(?:\s+(?:" + SUFIJOS + r"))?)?",  # bis, quáter G, quáter O bis
    re.IGNORECASE,
)
ORDINALES = {
    "unico": 1, "primero": 1, "segundo": 2, "tercero": 3, "cuarto": 4, "quinto": 5,
    "sexto": 6, "septimo": 7, "octavo": 8, "noveno": 9, "decimo": 10, "undecimo": 11,
    "duodecimo": 12, "decimotercero": 13, "decimocuarto": 14, "decimoquinto": 15,
    "decimosexto": 16, "decimoseptimo": 17, "decimoctavo": 18, "decimonoveno": 19,
    "vigesimo": 20,
}
RE_ARTICULO_ORDINAL = re.compile(
    r"^\s*art(?:[ií]culo|\.)\s+(" + "|".join(sorted(ORDINALES, key=len, reverse=True)) + r")\b(.{0,40})",
    re.IGNORECASE,
)
RE_SIN_CONTENIDO = re.compile(r"^[^\n]{0,60}?[.-]\s*(derogado|eliminado|suprimido)\s*\.?\s*(?:(?:l\.|ley)\s*[0-9.]+.*)?$", re.IGNORECASE)
RE_TRANSITORIOS = re.compile(r"^\s*(?:disposiciones|articulos)\s+transitori", re.IGNORECASE)


def sin_tildes(s: str) -> str:
    """Quita tildes conservando la ñ (152 quáter Ñ ≠ 152 quáter N)."""
    s = s.replace("ñ", "\x00").replace("Ñ", "\x01")
    s = "".join(c for c in unicodedata.normalize("NFD", s) if unicodedata.category(c) != "Mn")
    return s.replace("\x00", "ñ").replace("\x01", "Ñ")


def normalizar_id(numero: str, letra: str | None, sufijo: str | None, transitorio: bool) -> str:
    partes = [numero]
    if letra:
        partes.append(letra.lower())
    if sufijo:
        partes += sin_tildes(sufijo).lower().split()
    base = "-".join(partes)
    return f"t{base}" if transitorio else base


def descargar(norma: dict, diag: list[str]) -> bytes | None:
    urls = []
    if norma.get("idNorma"):
        urls += [u.format(id=norma["idNorma"]) for u in URLS]
    if norma.get("idLey"):
        urls += [u.format(id=norma["idLey"]) for u in URLS_LEY]
    for url in urls * 3:  # hasta tres vueltas: la BCN responde 401 de forma intermitente
        time.sleep(2)
        try:
            req = urllib.request.Request(url, headers={"User-Agent": "leyes-chile-lean/0.1"})
            with urllib.request.urlopen(req, timeout=120) as r:
                datos = r.read()
            inicio = datos[:200].lstrip()
            diag.append(f"{url} -> {len(datos)} bytes, comienza con {inicio[:60]!r}")
            if inicio.startswith(b"<"):
                return datos
        except Exception as e:  # noqa: BLE001
            diag.append(f"{url} -> error {e!r}")
    return None


def local(tag: str) -> str:
    return tag.rsplit("}", 1)[-1]


def texto_directo(el: ET.Element) -> str:
    """Texto de los hijos <Texto> directos del elemento."""
    trozos = []
    for h in el:
        if local(h.tag) == "Texto":
            trozos.append("".join(h.itertext()))
    return "\n".join(trozos).strip()


def nombre_parte(el: ET.Element) -> str:
    for h in el.iter():
        if local(h.tag) == "NombreParte":
            return "".join(h.itertext()).strip()
    return ""


def extraer(raiz: ET.Element, diag: list[str]) -> list[dict]:
    articulos: list[dict] = []
    tipos: dict[str, int] = {}
    # Una vez que aparece el encabezado "ARTICULOS TRANSITORIOS", todo lo que
    # sigue es transitorio (en la BCN ese encabezado es una parte suelta).
    estado = {"transitorio": False}

    def recorrer(el: ET.Element, ruta: list[str]) -> None:
        for h in el:
            if local(h.tag) == "EstructuraFuncional":
                tipo = h.attrib.get("tipoParte", "")
                tipos[tipo] = tipos.get(tipo, 0) + 1
                txt = texto_directo(h)
                plano = sin_tildes(txt).lstrip(' \t\n"“”\'')
                if RE_TRANSITORIOS.match(plano) or "transitori" in sin_tildes(tipo).lower():
                    estado["transitorio"] = True
                if tipo.lower().startswith("art"):
                    m = RE_ARTICULO.match(plano)
                    mo = None if m else RE_ARTICULO_ORDINAL.match(plano)
                    solo_transitorio = re.match(r"^\s*art[ií]culo\s+transitorio\b", plano, re.IGNORECASE)
                    if solo_transitorio and not m and not mo:
                        aid = "t1"
                    elif m:
                        cola = plano[m.end():m.end() + 30].lower()
                        trans = estado["transitorio"] or "transitori" in cola
                        aid = normalizar_id(m.group(1), m.group(2), m.group(3), trans)
                    elif mo:
                        trans = estado["transitorio"] or "transitori" in mo.group(2).lower()
                        aid = normalizar_id(str(ORDINALES[mo.group(1).lower()]), None, None, trans)
                    else:
                        recorrer(h, ruta)
                        continue  # encabezado sin número, no es un artículo
                    articulos.append(
                        {
                            "id": aid,
                            "idParte": h.attrib.get("idParte"),
                            "fechaVersion": h.attrib.get("fechaVersion"),
                            "derogado": h.attrib.get("derogado"),
                            "vigente": h.attrib.get("derogado") != "derogado"
                            and not RE_SIN_CONTENIDO.match(re.sub(r"\s+", " ", plano).strip()),
                            "ubicacion": ruta or (["Artículos transitorios"] if aid.startswith("t") else []),
                            "texto": txt,
                        }
                    )
                    recorrer(h, ruta)
                else:
                    titulo = (nombre_parte(h) or txt.split("\n", 1)[0])[:120].strip()
                    recorrer(h, ruta + [f"{tipo}: {titulo}"])
            else:
                recorrer(h, ruta)

    recorrer(raiz, [])
    diag.append(f"tipos de parte: {tipos}")
    diag.append(f"articulos extraidos: {len(articulos)}")
    return articulos


def importar(norma: dict) -> None:
    nid = norma["id"]
    diag: list[str] = [f"norma {nid} (idNorma {norma.get('idNorma')}, idLey {norma.get('idLey')})"]
    raw_dir = FUENTES / "raw"
    raw_dir.mkdir(parents=True, exist_ok=True)

    datos = descargar(norma, diag)
    if datos is None:
        diag.append("NO SE PUDO DESCARGAR")
    else:
        (raw_dir / f"{nid}.xml").write_bytes(datos)
        try:
            raiz = ET.fromstring(datos)
            diag.append(f"raiz: {raiz.tag} {dict(raiz.attrib)}")
            if local(raiz.tag) != "Norma":
                raise ET.ParseError("la respuesta no es una norma")
            hijos = [local(h.tag) for h in raiz]
            diag.append(f"hijos de la raiz: {hijos[:20]}")
            articulos = extraer(raiz, diag)
            destino = FUENTES / nid
            destino.mkdir(parents=True, exist_ok=True)
            (destino / "articulos.json").write_text(
                json.dumps(articulos, ensure_ascii=False, indent=1), encoding="utf-8"
            )
            ids = [a["id"] for a in articulos]
            repetidos = sorted({i for i in ids if ids.count(i) > 1})
            diag.append(f"ids repetidos: {repetidos[:50]}")
            diag.append(f"primeros ids: {ids[:40]}")
        except ET.ParseError as e:
            diag.append(f"XML invalido: {e}")
            diag.append(datos[:3000].decode("utf-8", "replace"))

    (raw_dir / f"{nid}.diag.txt").write_text("\n".join(diag) + "\n", encoding="utf-8")
    print("\n".join(diag[:12]))


def main() -> int:
    normas = json.loads((FUENTES / "normas.json").read_text(encoding="utf-8"))
    for n in normas:
        importar(n)
    return 0


if __name__ == "__main__":
    sys.exit(main())
