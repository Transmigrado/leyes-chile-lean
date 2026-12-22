#!/usr/bin/env python3
"""Mide la cobertura de la formalización.

Cruza los artículos importados (fuentes/<norma>/articulos.json) con las
anotaciones de los archivos Lean:

    -- @fuente codigo-trabajo: 161, 162, 163, t7

y genera COBERTURA.md con el avance total y por libro.
"""

from __future__ import annotations

import json
import re
import sys
from collections import OrderedDict
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
RE_FUENTE = re.compile(r"@fuente\s+([a-z0-9-]+)\s*:\s*([^\n]+)")


def anotaciones() -> dict[str, dict[str, list[str]]]:
    """norma -> articulo -> archivos Lean que lo formalizan."""
    res: dict[str, dict[str, list[str]]] = {}
    for f in sorted((RAIZ / "LeyesChile").rglob("*.lean")):
        rel = str(f.relative_to(RAIZ))
        for m in RE_FUENTE.finditer(f.read_text(encoding="utf-8")):
            norma = m.group(1)
            for art in m.group(2).split(","):
                art = art.strip().lower().replace(" ", "-")
                if art:
                    res.setdefault(norma, {}).setdefault(art, []).append(rel)
    return res


TRAZA = RAIZ / "fuentes" / "trazabilidad.json"


def cargar_traza() -> dict[str, dict[str, str]]:
    """norma -> artículo -> fechaVersion del texto con que se formalizó."""
    if TRAZA.exists():
        return json.loads(TRAZA.read_text(encoding="utf-8"))
    return {}


def barra(p: float, ancho: int = 20) -> str:
    llenos = round(p * ancho)
    return "█" * llenos + "░" * (ancho - llenos)


def main() -> int:
    normas = json.loads((RAIZ / "fuentes" / "normas.json").read_text(encoding="utf-8"))
    hechas = anotaciones()
    traza = cargar_traza()
    actualizar = "--registrar" in sys.argv
    cambiados_total: list[str] = []
    lineas = [
        "# Cobertura",
        "",
        "- **Nivel 1:** el artículo tiene lectura estructural (sujetos, modalidades,",
        "  condiciones, remisiones) en `fuentes/<norma>/estructura/`. Ver `docs/estructura.md`.",
        "- **Nivel 2:** el artículo tiene semántica computable y teoremas en Lean",
        "  (anotación `@fuente`).",
        "Generado por `scripts/cobertura.py`; no editar a mano.",
        "",
    ]
    for n in normas:
        if n.get("rol") == "modificatoria":
            continue
        nid = n["id"]
        ruta = RAIZ / "fuentes" / nid / "articulos.json"
        anotados = hechas.get(nid, {})
        lineas.append(f"## {n['nombre']}")
        lineas.append("")
        if not ruta.exists():
            lineas.append(f"Texto aún no importado. Artículos anotados: {len(anotados)}.")
            lineas.append("")
            continue
        arts = [a for a in json.loads(ruta.read_text(encoding="utf-8"))
                if not a["id"].startswith("sin-numero")]
        vigentes = [a for a in arts if a.get("vigente", True)]
        fechas = [a.get("fechaVersion", "") for a in arts if a.get("fechaVersion", "") < "2200"]
        if fechas:
            lineas.append(f"- **Versión más reciente de un artículo en el texto importado:** {max(fechas)}")
        ids = {a["id"] for a in vigentes}
        cubiertos = ids & set(anotados)
        nivel1 = set()
        for f in (RAIZ / "fuentes" / nid / "estructura").glob("*.json"):
            nivel1 |= {a["articulo"] for a in json.loads(f.read_text(encoding="utf-8"))}
        nivel1 &= ids
        total = len(ids)
        p1 = len(nivel1) / total if total else 0.0
        p = len(cubiertos) / total if total else 0.0
        lineas.append(f"- **Nivel 1, lectura estructural:** {len(nivel1)} de {total} ({p1:.1%}) `{barra(p1)}`")
        lineas.append(f"- **Nivel 2, semántica con teoremas:** {len(cubiertos)} de {total} ({p:.1%}) `{barra(p)}`")
        lineas.append("")

        por_libro: "OrderedDict[str, list[str]]" = OrderedDict()
        for a in vigentes:
            libro = a["ubicacion"][0] if a["ubicacion"] else "(sin ubicación)"
            por_libro.setdefault(libro, []).append(a["id"])
        lineas.append("| Parte | Total | Nivel 1 | Nivel 2 |")
        lineas.append("|---|---:|---|---|")
        for libro, lista in por_libro.items():
            t = len(set(lista))
            c1 = len(set(lista) & nivel1)
            c = len(set(lista) & cubiertos)
            lineas.append(f"| {libro} | {t} | {c1} `{barra(c1 / t if t else 0, 10)}` | {c} `{barra(c / t if t else 0, 10)}` |")
        lineas.append("")

        # Trazabilidad: versión del texto con que se formalizó cada artículo.
        version = {a["id"]: a.get("fechaVersion", "") for a in vigentes}
        tn = traza.setdefault(nid, {})
        cambiados = []
        for aid in sorted(cubiertos):
            if aid not in tn or actualizar:
                tn[aid] = version.get(aid, "")
            elif tn[aid] != version.get(aid, ""):
                cambiados.append(f"{aid} ({tn[aid]} → {version.get(aid, '')})")
        if cambiados:
            cambiados_total += [f"{nid}:{c}" for c in cambiados]
            lineas.append("**Artículos formalizados cuyo texto cambió desde entonces** "
                          "(revisar el módulo y luego ejecutar `cobertura.py --registrar`): "
                          + ", ".join(cambiados))
            lineas.append("")

        desconocidos = sorted(set(anotados) - ids)
        if desconocidos:
            lineas.append("Anotaciones que no coinciden con ningún artículo vigente "
                          "(revisar numeración o derogación): " + ", ".join(desconocidos))
            lineas.append("")
        if cubiertos:
            lineas.append("<details><summary>Artículos cubiertos</summary>")
            lineas.append("")
            for aid in sorted(cubiertos, key=lambda s: (s.startswith("t"), len(s), s)):
                lineas.append(f"- **{aid}**: " + ", ".join(sorted(set(anotados[aid]))))
            lineas.append("")
            lineas.append("</details>")
            lineas.append("")

    TRAZA.write_text(json.dumps(traza, ensure_ascii=False, indent=2, sort_keys=True) + "\n",
                     encoding="utf-8")
    (RAIZ / "COBERTURA.md").write_text("\n".join(lineas), encoding="utf-8")
    print("\n".join(lineas[:12]))
    return 0


if __name__ == "__main__":
    sys.exit(main())
