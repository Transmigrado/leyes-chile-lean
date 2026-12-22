#!/usr/bin/env python3
"""Genera web/index.html insertando web/reglas.js en web/plantilla.html."""
from pathlib import Path
R = Path(__file__).resolve().parent.parent / "web"
reglas = (R / "reglas.js").read_text(encoding="utf-8").replace("export function", "function").replace("export const", "const")
html = (R / "plantilla.html").read_text(encoding="utf-8").replace("/*REGLAS*/", reglas)
(R / "index.html").write_text(html, encoding="utf-8")
print("web/index.html generado")
