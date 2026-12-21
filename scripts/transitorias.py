#!/usr/bin/env python3
"""Informe de las disposiciones transitorias de las leyes que modifican el Código.

Para cada norma con "rol": "modificatoria" en fuentes/normas.json, lista sus
artículos transitorios, los artículos del Código que mencionan y las fechas o
plazos de vigencia que contienen. Genera docs/transitorias.md.
"""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(RAIZ / "scripts"))
from estructura import limpiar  # noqa: E402

MESES = "enero|febrero|marzo|abril|mayo|junio|julio|agosto|septiembre|octubre|noviembre|diciembre"
RE_FECHA = re.compile(rf"\b\d{{1,2}}\s+de\s+(?:{MESES})\s+(?:de\s+)?\d{{4}}", re.I)
RE_PLAZO = re.compile(r"\b(?:\w+\s+){0,3}(?:días?|meses|mes|años?)\s+(?:siguientes|contad[oa]s?|después|desde|a\s+partir)[^.;]{0,80}", re.I)
RE_ART = re.compile(r"art[íi]culos?\s+((?:\d+[°º]?(?:\s*(?:bis|ter|qu[áa]ter|quinquies|sexies|septies))?(?:\s*-?\s*[A-ZÑ]{1,2}\b)?(?:\s*,\s*|\s+y\s+|\s+))+)", re.I)


def main() -> int:
    normas = json.loads((RAIZ / "fuentes" / "normas.json").read_text(encoding="utf-8"))
    L = ["# Disposiciones transitorias que afectan al Código del Trabajo", "",
         "Generado por `scripts/transitorias.py`. El texto consolidado del Código no",
         "incluye estas reglas, que a menudo difieren la vigencia o la aplicación de",
         "los cambios (por ejemplo, la reducción gradual a 40 horas).", ""]
    for n in normas:
        if n.get("rol") != "modificatoria":
            continue
        f = RAIZ / "fuentes" / n["id"] / "articulos.json"
        L += [f"## {n['nombre']}", ""]
        if not f.exists():
            diag = RAIZ / "fuentes" / "raw" / f"{n['id']}.diag.txt"
            L += ["No se pudo importar." + (f" Ver `{diag.relative_to(RAIZ)}`." if diag.exists() else ""), ""]
            continue
        arts = json.loads(f.read_text(encoding="utf-8"))
        trans = [a for a in arts if a["id"].startswith("t")]
        L += [f"{len(arts)} artículos importados, {len(trans)} transitorios.", ""]
        for a in trans:
            t = re.sub(r"\s+", " ", limpiar(a["texto"]))
            fechas = sorted(set(RE_FECHA.findall(t)))
            plazos = [p.strip() for p in RE_PLAZO.findall(t)][:4]
            refs = ", ".join(sorted({x.strip(" ,y") for m in RE_ART.findall(t) for x in re.split(r",|\sy\s", m) if x.strip(" ,y")}))[:200]
            L.append(f"### Art. {a['id'][1:]} transitorio")
            L.append("")
            if fechas:
                L.append(f"- **Fechas:** {'; '.join(fechas)}")
            if plazos:
                L.append(f"- **Plazos:** {'; '.join(plazos)}")
            if refs:
                L.append(f"- **Artículos mencionados:** {refs}")
            L.append(f"- **Inicio del texto:** {t[:400]}{'…' if len(t) > 400 else ''}")
            L.append("")
    (RAIZ / "docs" / "transitorias.md").write_text("\n".join(L) + "\n", encoding="utf-8")
    print("\n".join(L[:20]))
    return 0


if __name__ == "__main__":
    sys.exit(main())
