#!/usr/bin/env python3
"""Genera web/grafo/datos.json: los datos del mapa de nodos.

Tres vistas:
  modulos     módulos Lean y sus `import`.
  cobertura   módulos Lean y los artículos que formalizan (anotaciones @fuente).
  codigo      los artículos del Código del Trabajo, con sus remisiones (rotas
              incluidas) y los conflictos candidatos que verifica Lean.
"""
import json
import re
import sys
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(RAIZ / "scripts"))
import estructura  # noqa: E402

LEAN = RAIZ / "LeyesChile"
GENERADOS = ("Estructura/CodigoTrabajo/", "Estructura/CodigoPenal/", "Estructura/Ley18216/", "Estructura/CodigoProcesalPenal/")  # partes generadas, se muestran agrupadas


def modulos():
    nodos, aristas = [], []
    for p in sorted(LEAN.rglob("*.lean")):
        rel = p.relative_to(LEAN).as_posix()
        if rel.startswith(GENERADOS):
            continue
        texto = p.read_text(encoding="utf-8")
        nombre = "LeyesChile." + rel[:-5].replace("/", ".")
        titulo = re.search(r"^# (.+)$", texto, re.M)
        fuentes = []
        for m in re.finditer(r"^-- @fuente ([\w-]+): (.+)$", texto, re.M):
            fuentes += [f"{m.group(1)}:{a.strip()}" for a in m.group(2).split(",")]
        teoremas = re.findall(r"^theorem (\S+)", texto, re.M)
        nodos.append({
            "id": nombre, "grupo": rel.split("/")[0] if "/" in rel else "Raíz",
            "archivo": f"LeyesChile/{rel}", "titulo": titulo.group(1).strip() if titulo else nombre,
            "teoremas": teoremas, "fuentes": fuentes,
        })
        for imp in re.findall(r"^import (LeyesChile\.[\w.]+)", texto, re.M):
            if not imp.startswith(("LeyesChile.Estructura.CodigoTrabajo.", "LeyesChile.Estructura.CodigoPenal.", "LeyesChile.Estructura.Ley18216.", "LeyesChile.Estructura.CodigoProcesalPenal.")):
                aristas.append({"de": nombre, "a": imp})
    ids = {n["id"] for n in nodos}
    return nodos, [a for a in aristas if a["a"] in ids and a["de"] != "LeyesChile"]


def codigo():
    arts = json.loads((RAIZ / "fuentes/codigo-trabajo/articulos.json").read_text(encoding="utf-8"))
    vigentes = {a["id"]: a for a in arts if a.get("vigente", True)}
    derogados = {a["id"] for a in arts if not a.get("vigente", True)}
    normas = estructura.aplanar(estructura.cargar_estructura())
    nodos = []
    for i, (aid, a) in enumerate(vigentes.items()):
        texto = re.sub(r"\s+", " ", a["texto"]).strip()
        texto = re.sub(r"^Art(ículo|\.)\s*[\w°º-]+\.?-?\s*", "", texto)
        nodos.append({"id": aid, "orden": i, "parte": (a.get("ubicacion") or ["Otros"])[0],
                      "texto": texto[:400], "normas": sum(1 for n in normas if n["articulo"] == aid)})
    remisiones = set()
    for n in normas:
        for d in n["remiteA"]:
            d = d.lower()
            if d != n["articulo"] and (d in vigentes or d in derogados):
                remisiones.add((n["articulo"], d, d in derogados))
    agregado = (LEAN / "Estructura/CodigoTrabajo.lean").read_text(encoding="utf-8")
    conflictos = re.findall(r'\("([^"]+)", "([^"]+)", TipoConflicto\.(\w+)\)', agregado)
    aristas = [{"de": a, "a": b, "tipo": "remision_rota" if rota else "remision"}
               for a, b, rota in sorted(remisiones)]
    aristas += [{"de": a, "a": b, "tipo": t} for a, b, t in conflictos if a != b]
    # Artículos derogados a los que todavía se remite: se muestran como nodos.
    for d in sorted({b for _, b, rota in remisiones if rota}):
        nodos.append({"id": d, "orden": -1, "parte": "Derogados", "texto": "Artículo derogado.", "normas": 0})
    return nodos, aristas


def main():
    mods, imports = modulos()
    cod_nodos, cod_aristas = codigo()
    datos = {
        "generado": "scripts/grafo.py",
        "modulos": {"nodos": mods, "aristas": imports},
        "codigo": {"nodos": cod_nodos, "aristas": cod_aristas},
    }
    destino = RAIZ / "web/grafo/datos.json"
    destino.parent.mkdir(parents=True, exist_ok=True)
    destino.write_text(json.dumps(datos, ensure_ascii=False, separators=(",", ":")) + "\n", encoding="utf-8")
    tipos = {}
    for a in cod_aristas:
        tipos[a["tipo"]] = tipos.get(a["tipo"], 0) + 1
    print(f"{len(mods)} módulos, {len(imports)} imports; {len(cod_nodos)} artículos, {tipos}; "
          f"{destino.stat().st_size // 1024} KB")


if __name__ == "__main__":
    main()
