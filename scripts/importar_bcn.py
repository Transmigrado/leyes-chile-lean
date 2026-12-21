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

SUFIJOS = (
    "bis|ter|quater|quinquies|sexies|septies|octies|nonies|novies|decies|"
    "undecies|duodecies|terdecies|quaterdecies|quindecies"
)
RE_ARTICULO = re.compile(
    r"^\s*art(?:[ií]culo|\.)\s*([0-9]+)\s*(?:[°ºo]\.?)?\s*((?:" + SUFIJOS + r")(?:\s+[a-z](?![a-z]))?)?",
    re.IGNORECASE,
)


def sin_tildes(s: str) -> str:
    return "".join(c for c in unicodedata.normalize("NFD", s) if unicodedata.category(c) != "Mn")


def normalizar_id(numero: str, sufijo: str | None, transitorio: bool) -> str:
    partes = [numero]
    if sufijo:
        partes += sin_tildes(sufijo).lower().split()
    base = "-".join(partes)
    return f"t{base}" if transitorio else base


def descargar(id_norma: int, diag: list[str]) -> bytes | None:
    for plantilla in URLS:
        url = plantilla.format(id=id_norma)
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

    def recorrer(el: ET.Element, ruta: list[str], transitorio: bool) -> None:
        for h in el:
            if local(h.tag) == "EstructuraFuncional":
                tipo = h.attrib.get("tipoParte", "")
                tipos[tipo] = tipos.get(tipo, 0) + 1
                txt = texto_directo(h)
                if tipo.lower().startswith("art"):
                    m = RE_ARTICULO.match(sin_tildes(txt))
                    if m:
                        aid = normalizar_id(m.group(1), m.group(2), transitorio)
                    else:
                        aid = f"sin-numero-{h.attrib.get('idParte', len(articulos))}"
                    articulos.append(
                        {
                            "id": aid,
                            "idParte": h.attrib.get("idParte"),
                            "fechaVersion": h.attrib.get("fechaVersion"),
                            "derogado": h.attrib.get("derogado"),
                            "ubicacion": ruta,
                            "texto": txt,
                        }
                    )
                    recorrer(h, ruta, transitorio)
                else:
                    titulo = (nombre_parte(h) or txt.split("\n", 1)[0])[:120].strip()
                    trans = transitorio or "transitori" in sin_tildes(titulo).lower()
                    recorrer(h, ruta + [f"{tipo}: {titulo}"], trans)
            else:
                recorrer(h, ruta, transitorio)

    recorrer(raiz, [], False)
    diag.append(f"tipos de parte: {tipos}")
    diag.append(f"articulos extraidos: {len(articulos)}")
    return articulos


def importar(norma: dict) -> None:
    nid = norma["id"]
    diag: list[str] = [f"norma {nid} (idNorma {norma['idNorma']})"]
    raw_dir = FUENTES / "raw"
    raw_dir.mkdir(parents=True, exist_ok=True)

    datos = descargar(norma["idNorma"], diag)
    if datos is None:
        diag.append("NO SE PUDO DESCARGAR")
    else:
        (raw_dir / f"{nid}.xml").write_bytes(datos)
        try:
            raiz = ET.fromstring(datos)
            diag.append(f"raiz: {raiz.tag} {dict(raiz.attrib)}")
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
