#!/usr/bin/env python3
"""Herramientas para la formalización estructural (nivel 1). Ver docs/estructura.md.

  estructura.py texto <parte> [desde] [hasta]   texto limpio de los artículos
  estructura.py conductas                       conductas ya usadas (para reutilizar nombres)
  estructura.py validar <archivo.json>...       valida el formato
  estructura.py generar                         genera Lean + informe

La norma se elige con la variable de entorno NORMA (por omisión, codigo-trabajo):
  NORMA=codigo-penal python3 scripts/estructura.py generar
"""

from __future__ import annotations

import json
import os
import re
import sys
from collections import Counter
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
NORMA = os.environ.get("NORMA", "codigo-trabajo")
CONFIG = {
    "codigo-trabajo": {
        "modulo": "CodigoTrabajo", "titulo": "Código del Trabajo", "informe": "estructura-informe.md",
        "partes": {
            "preliminar": ("Título: TITULO PRELIMINAR", "Preliminar"),
            "libro-1": ("Libro: LIBRO I", "Libro1"),
            "libro-2": ("Libro: LIBRO II", "Libro2"),
            "libro-3": ("Libro: LIBRO III", "Libro3"),
            "libro-4": ("Libro: LIBRO IV", "Libro4"),
            "libro-5": ("Libro: LIBRO V", "Libro5"),
            "transitorios": ("Artículos transitorios", "Transitorios"),
        },
    },
    "ley-18216": {
        "modulo": "Ley18216", "titulo": "Ley 18.216", "informe": "estructura-ley-18216-informe.md",
        "partes": {
            "ley": (["Título: TITULO PRELIMINAR", "Título: TITULO I", "Título: TITULO II", "Título: TÍTULO III",
                     "Título: TÍTULO IV", "Título: TÍTULO V", "Título: TITULO VI"], "Ley"),
        },
    },
    "codigo-procesal-penal": {
        "modulo": "CodigoProcesalPenal", "titulo": "Código Procesal Penal", "informe": "estructura-cpp-informe.md",
        "partes": {
            "libro-1": ("Libro: Libro Primero", "Libro1"),
            "libro-2": ("Libro: Libro Segundo", "Libro2"),
            "libro-3": ("Libro: Libro Tercero", "Libro3"),
            "libro-4": ("Libro: Libro Cuarto", "Libro4"),
            "transitorios": ("Artículos transitorios", "Transitorios"),
        },
    },
    "codigo-penal": {
        "modulo": "CodigoPenal", "titulo": "Código Penal", "informe": "estructura-penal-informe.md",
        "partes": {
            "libro-1": ("Libro: LIBRO PRIMERO", "Libro1"),
        },
    },
}[NORMA]
MODULO = CONFIG["modulo"]
ARTICULOS = RAIZ / "fuentes" / NORMA / "articulos.json"
DIR_EST = RAIZ / "fuentes" / NORMA / "estructura"
DIR_LEAN = RAIZ / "LeyesChile" / "Estructura" / MODULO
INFORME = RAIZ / "docs" / CONFIG["informe"]
VOCAB = RAIZ / "fuentes" / NORMA / "vocabulario.json"


def vocabulario() -> dict:
    if VOCAB.exists():
        return json.loads(VOCAB.read_text(encoding="utf-8"))
    return {"conductas": {}, "condiciones": {}, "excluyentes": []}

PARTES = CONFIG["partes"]
CLASES = {"computable", "deontico", "procedimental", "definicion", "organico", "remision", "programatico"}
MODALIDADES = ["obligacion", "prohibicion", "permiso", "derecho", "definicion", "competencia",
               "sancion", "nulidad", "presuncion", "plazo", "otra"]
SUJETOS = {"empleador", "trabajador", "trabajadora", "partes", "sindicato", "organizacion_sindical",
           "comision_negociadora", "empresa_principal", "contratista", "subcontratista",
           "empresa_servicios_transitorios", "usuaria", "direccion_del_trabajo",
           "inspeccion_del_trabajo", "juez", "tribunal", "ministerio", "estado",
           # derecho penal
           "imputado", "condenado", "autor", "complice", "encubridor", "victima",
           "ministerio_publico", "gendarmeria", "presidente_de_la_republica", "defensor"}
UNIDADES = {"dias_habiles", "dias_corridos", "dias", "meses", "anios", "horas", "porcentaje",
            "uf", "utm", "ingresos_minimos", "remuneraciones", "grados"}
RE_SNAKE = re.compile(r"^[a-z0-9ñ_]+$")
RE_ID_ART = re.compile(r"^t?[0-9][0-9a-zñ-]*$")
RE_EXTERNA = re.compile(r"^[a-z0-9ñ-]+:[0-9a-zñ-]+$|^(ley|dl|dfl|decreto)-[0-9a-z-]+$")


# --------------------------------------------------------------------------- datos

def articulos() -> list[dict]:
    return json.loads(ARTICULOS.read_text(encoding="utf-8"))


def vigentes() -> list[dict]:
    return [a for a in articulos() if a.get("vigente", True)]


def parte_de(a: dict) -> str | None:
    u = a["ubicacion"][0] if a["ubicacion"] else None
    for clave, (titulo, _) in PARTES.items():
        if u == titulo or (isinstance(titulo, list) and u in titulo):
            return clave
    return None


def limpiar(texto: str) -> str:
    # Imágenes incrustadas (tablas publicadas como JPEG en base64).
    texto = re.sub(r"\S*\.(?:jpe?g|png|gif)image/\w+\d*/9j/[A-Za-z0-9+/=\s]{200,}", " [imagen omitida] ", texto)
    texto = re.sub(r"[A-Za-z0-9+/=]{120,}(?:\s+[A-Za-z0-9+/=]{60,})*", " [imagen omitida] ", texto)
    lineas = []
    for ln in texto.splitlines():
        if re.match(r"^\s{40,}\S", ln):  # línea que sólo tiene una nota al margen
            continue
        # Nota al margen: sólo si el hueco empieza en la columna 40 o más
        # (las letras "a)   texto" tienen huecos al comienzo y son texto legal).
        ln = re.sub(r"^(.{40,}?\S)\s{3,}\S.*$", r"\1", ln)
        lineas.append(ln.rstrip())
    return re.sub(r"\n{3,}", "\n\n", "\n".join(lineas)).strip()


def cargar_estructura() -> dict[str, list[dict]]:
    res = {}
    for clave in PARTES:
        f = DIR_EST / f"{clave}.json"
        if f.exists():
            res[clave] = json.loads(f.read_text(encoding="utf-8"))
    return res


# --------------------------------------------------------------------------- comandos

def cmd_texto(args: list[str]) -> int:
    parte = args[0]
    arts = [a for a in vigentes() if parte_de(a) == parte]
    ids = [a["id"] for a in arts]
    i = ids.index(args[1]) if len(args) > 1 else 0
    j = ids.index(args[2]) + 1 if len(args) > 2 else len(arts)
    for a in arts[i:j]:
        print(f"===== {a['id']}  (versión {a.get('fechaVersion')})")
        print(limpiar(a["texto"]))
        print()
    print(f"# {j - i} artículos: {ids[i]} … {ids[j - 1]}", file=sys.stderr)
    return 0


def cmd_conductas(_: list[str]) -> int:
    c = Counter()
    for arts in cargar_estructura().values():
        for a in arts:
            for n in a.get("normas", []):
                c[n.get("conducta", "")] += 1
    for k, v in sorted(c.items()):
        print(f"{v:4d}  {k}")
    return 0


def validar_lista(datos, nombre: str, ids_vig: set[str]) -> tuple[list[str], list[str]]:
    err, avi = [], []
    if not isinstance(datos, list):
        return [f"{nombre}: la raíz debe ser una lista"], []
    vistos = set()
    for k, a in enumerate(datos):
        ctx = f"{nombre}[{k}]"
        if not isinstance(a, dict):
            err.append(f"{ctx}: debe ser un objeto"); continue
        aid = a.get("articulo")
        ctx = f"{nombre} art. {aid}"
        if aid not in ids_vig:
            err.append(f"{ctx}: id de artículo inexistente o no vigente")
        if aid in vistos:
            err.append(f"{ctx}: artículo repetido")
        vistos.add(aid)
        if a.get("clase") not in CLASES:
            err.append(f"{ctx}: clase inválida {a.get('clase')!r}")
        normas = a.get("normas")
        if not isinstance(normas, list):
            err.append(f"{ctx}: 'normas' debe ser una lista"); continue
        if not normas and a.get("clase") != "programatico":
            avi.append(f"{ctx}: sin normas (sólo es esperable en 'programatico')")
        for m, n in enumerate(normas):
            c = f"{ctx} norma {m}"
            for campo in ("inciso", "modalidad", "sujeto", "conducta", "condiciones", "excepciones", "remite_a", "resumen"):
                if campo not in n:
                    err.append(f"{c}: falta '{campo}'")
            if not isinstance(n.get("inciso"), int) or n.get("inciso", 0) < 1:
                err.append(f"{c}: 'inciso' debe ser un entero ≥ 1")
            if n.get("modalidad") not in MODALIDADES:
                err.append(f"{c}: modalidad inválida {n.get('modalidad')!r}")
            s = n.get("sujeto", "")
            if not (s in SUJETOS or (isinstance(s, str) and s.startswith("otro:") and RE_SNAKE.match(s[5:]))):
                err.append(f"{c}: sujeto fuera del vocabulario {s!r}")
            if not isinstance(n.get("conducta"), str) or not RE_SNAKE.match(n.get("conducta", "")):
                err.append(f"{c}: conducta debe ser snake_case sin tildes: {n.get('conducta')!r}")
            for campo in ("condiciones", "excepciones"):
                v = n.get(campo, [])
                if not isinstance(v, list) or not all(isinstance(x, str) and (RE_SNAKE.match(x) or RE_ID_ART.match(x)) for x in v):
                    err.append(f"{c}: '{campo}' debe ser lista de predicados snake_case o ids: {v!r}")
            for r in n.get("remite_a", []) if isinstance(n.get("remite_a"), list) else []:
                if RE_ID_ART.match(r):
                    if r not in ids_vig:
                        avi.append(f"{c}: remite a {r!r}, que no es un artículo vigente (¿hallazgo o error?)")
                elif not RE_EXTERNA.match(r):
                    err.append(f"{c}: remisión con formato inválido {r!r}")
            if "cantidad" in n:
                q = str(n["cantidad"]).split()
                if len(q) != 2 or q[1] not in UNIDADES:
                    err.append(f"{c}: 'cantidad' debe ser '<número> <unidad>': {n['cantidad']!r}")
            res = n.get("resumen", "")
            if not isinstance(res, str) or len(res.split()) > 30:
                avi.append(f"{c}: resumen demasiado largo")
    return err, avi


def cmd_validar(args: list[str]) -> int:
    ids_vig = {a["id"] for a in vigentes()}
    total_err = 0
    for f in args:
        p = Path(f)
        try:
            datos = json.loads(p.read_text(encoding="utf-8"))
        except Exception as e:  # noqa: BLE001
            print(f"ERROR {p}: JSON inválido: {e}"); total_err += 1; continue
        err, avi = validar_lista(datos, p.name, ids_vig)
        parte = p.stem
        if parte in PARTES:
            esperados = [a["id"] for a in vigentes() if parte_de(a) == parte]
            hechos = {a.get("articulo") for a in datos if isinstance(a, dict)}
            faltan = [i for i in esperados if i not in hechos]
            print(f"{p.name}: {len(hechos & set(esperados))}/{len(esperados)} artículos de '{parte}'"
                  + (f"; faltan {len(faltan)}: {', '.join(faltan[:30])}{' …' if len(faltan) > 30 else ''}" if faltan else ""))
        for e in err:
            print("ERROR", e)
        for a in avi:
            print("aviso", a)
        total_err += len(err)
    print("OK" if total_err == 0 else f"{total_err} errores")
    return 1 if total_err else 0


# --------------------------------------------------------------------------- análisis (espejo exacto de Nucleo/Deontico.lean)

OPUESTAS = {("obligacion", "prohibicion"), ("prohibicion", "obligacion"),
            ("permiso", "prohibicion"), ("prohibicion", "permiso"),
            ("derecho", "prohibicion"), ("prohibicion", "derecho")}
RANGO = {"constitucion": 0, "ley": 1, "reglamento": 2, "resolucion": 3}


def incluidas(xs, ys):
    return all(x in ys for x in xs)


def excluyen(excl, xs, ys):
    return any((p in xs and q in ys) or (q in xs and p in ys) for p, q in excl)


def conflicto(a, b, excl=()):
    if (a["sujeto"] == b["sujeto"] and a["conducta"] == b["conducta"]
            and (a["modalidad"], b["modalidad"]) in OPUESTAS
            and b["articulo"] not in a["excepciones"] and a["articulo"] not in b["excepciones"]
            and not any(e in b["condiciones"] for e in a["excepciones"])
            and not any(e in a["condiciones"] for e in b["excepciones"])
            and not excluyen(excl, a["condiciones"], b["condiciones"])):
        ra, rb = a.get("rango", "ley"), b.get("rango", "ley")
        if ra != rb:
            sup, inf = (a, b) if RANGO[ra] < RANGO[rb] else (b, a)
            if sup.get("reservaLegal") and inf.get("rango", "ley") == "ley":
                return None
            return "jerarquia"
        ab, ba = incluidas(a["condiciones"], b["condiciones"]), incluidas(b["condiciones"], a["condiciones"])
        if ab and ba:
            return "antinomia"
        if ab or ba:
            return "especialidad"
        return "solapamiento"
    return None


def es_interna(r: str) -> bool:
    return bool(r) and (r[0].isdigit() or (r[0] == "t" and len(r) > 1 and r[1].isdigit()))


def aplanar(est: dict[str, list[dict]]) -> list[dict]:
    """Normas en orden canónico, con conductas y condiciones normalizadas."""
    v = vocabulario()
    cmap, kmap = v.get("conductas", {}), v.get("condiciones", {})
    ns = []
    for clave in PARTES:
        for a in est.get(clave, []):
            for n in a["normas"]:
                ns.append({"articulo": a["articulo"], "inciso": n["inciso"], "modalidad": n["modalidad"],
                           "sujeto": n["sujeto"], "conducta": cmap.get(n["conducta"], n["conducta"]),
                           "conducta_original": n["conducta"],
                           "condiciones": [kmap.get(c, c) for c in n["condiciones"]],
                           "excepciones": [kmap.get(c, c) for c in n["excepciones"]],
                           "remiteA": n["remite_a"], "resumen": n.get("resumen", ""),
                           "cantidad": n.get("cantidad")})
    return ns


def analizar(ns, ids_vig):
    excl = [tuple(p) for p in vocabulario().get("excluyentes", [])]
    conf = []
    for i, a in enumerate(ns):
        for b in ns[i + 1:]:
            t = conflicto(a, b, excl)
            if t:
                conf.append((a, b, t))
    rotas = [(n, r) for n in ns for r in n["remiteA"] if es_interna(r) and r not in ids_vig]
    return conf, rotas


# --------------------------------------------------------------------------- generación Lean

def lean_str(s: str) -> str:
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def lean_lista(xs) -> str:
    return "[" + ", ".join(lean_str(x) for x in xs) + "]"


def nombre_def(aid: str) -> str:
    return "a_" + aid.replace("-", "_").replace("ñ", "nn")


def trozos(xs, k):
    return [xs[i:i + k] for i in range(0, len(xs), k)]


def generar_parte(clave: str, arts: list[dict]) -> str:
    v = vocabulario()
    cmap, kmap = v.get("conductas", {}), v.get("condiciones", {})
    mod = PARTES[clave][1]
    out = [
        "-- Archivo generado por scripts/estructura.py a partir de",
        f"-- fuentes/{NORMA}/estructura/{clave}.json. No editar a mano.",
        "import LeyesChile.Nucleo.Deontico",
        "",
        f"namespace LeyesChile.Estructura.{MODULO}.{mod}",
        "",
        "open LeyesChile.Estructura",
        "",
    ]
    for a in arts:
        aid = a["articulo"]
        out.append(f"/-- Art. {aid} ({a['clase']}). -/")
        out.append(f"def {nombre_def(aid)} : List Norma := [")
        filas = []
        for n in a["normas"]:
            filas.append(
                "  { articulo := " + lean_str(aid)
                + f", inciso := {n['inciso']}, modalidad := .{n['modalidad']}"
                + ", sujeto := " + lean_str(n["sujeto"])
                + ", conducta := " + lean_str(cmap.get(n["conducta"], n["conducta"]))
                + ",\n    condiciones := " + lean_lista([kmap.get(c, c) for c in n["condiciones"]])
                + ", excepciones := " + lean_lista([kmap.get(c, c) for c in n["excepciones"]])
                + ", remiteA := " + lean_lista(n["remite_a"]) + " }"
            )
        out.append(",\n".join(filas))
        out.append("]")
        out.append("")
    bloques = trozos([nombre_def(a["articulo"]) for a in arts], 40)
    for k, b in enumerate(bloques):
        out.append(f"def bloque{k} : List Norma := " + (" ++ ".join(b) if b else "[]"))
    out.append("")
    out.append("def normas : List Norma := " + (" ++ ".join(f"bloque{k}" for k in range(len(bloques))) or "[]"))
    out.append("")
    out.append("def articulos : List String := " + lean_lista([a["articulo"] for a in arts]))
    out.append("")
    out.append(f"end LeyesChile.Estructura.{MODULO}.{mod}")
    return "\n".join(out) + "\n"


def generar_agregado(claves, ids_vig_orden, conf, rotas) -> str:
    out = [
        "-- Archivo generado por scripts/estructura.py. No editar a mano.",
        *[f"import LeyesChile.Estructura.{MODULO}.{PARTES[c][1]}" for c in claves],
        "import LeyesChile.Nucleo.Deontico",
        "",
        "/-!",
        f"# {CONFIG['titulo']}: lectura estructural (nivel 1)",
        "",
        "Los teoremas de este archivo verifican, de forma independiente del script de",
        "Python que los propone, la lista exacta de conflictos deónticos candidatos y",
        "de remisiones a artículos inexistentes o derogados. Se prueban con",
        "`native_decide` (evaluación compilada) por el tamaño de los datos.",
        "-/",
        "",
        f"namespace LeyesChile.Estructura.{MODULO}",
        "",
        "open LeyesChile.Estructura",
        "",
        "def normas : List Norma := " + (" ++ ".join(f"{PARTES[c][1]}.normas" for c in claves) or "[]"),
        "",
    ]
    vb = trozos(ids_vig_orden, 60)
    for k, b in enumerate(vb):
        out.append(f"def vigentes{k} : List String := " + lean_lista(b))
    out.append("def vigentes : List String := " + " ++ ".join(f"vigentes{k}" for k in range(len(vb))))
    out.append("")
    out.append("/-- Remisiones internas a artículos que no existen o no están vigentes. -/")
    out.append("theorem remisiones_rotas :")
    lit = ", ".join(f"({lean_str(n['articulo'])}, {lean_str(r)})" for n, r in rotas)
    out.append(f"    remisionesRotas normas vigentes = [{lit}] := by")
    out.append("  native_decide")
    out.append("")
    excl = vocabulario().get("excluyentes", [])
    out.append(f"/-- Pares de condiciones mutuamente excluyentes (fuentes/{NORMA}/vocabulario.json). -/")
    out.append("def excluyentes : List (String × String) := ["
               + ", ".join(f"({lean_str(p)}, {lean_str(q)})" for p, q in excl) + "]")
    out.append("")
    tro = trozos(conf, 40)
    for k, tr in enumerate(tro):
        lit = ",\n    ".join(f"({lean_str(a['articulo'])}, {lean_str(b['articulo'])}, TipoConflicto.{t})" for a, b, t in tr)
        out.append(f"def esperados{k} : List (String × String × TipoConflicto) := [\n    {lit}]")
    out.append("def esperados : List (String × String × TipoConflicto) := "
               + (" ++ ".join(f"esperados{k}" for k in range(len(tro))) or "[]"))
    out.append("")
    out.append("/-- Conflictos deónticos candidatos: antinomias, especialidad y solapamientos. -/")
    out.append("theorem conflictos_candidatos : conflictos excluyentes normas = esperados := by")
    out.append("  native_decide")
    out.append("")
    out.append(f"theorem total_normas : normas.length = {0} := by native_decide".format(0))
    out.append("")
    out.append(f"end LeyesChile.Estructura.{MODULO}")
    return "\n".join(out) + "\n"


def cmd_generar(_: list[str]) -> int:
    est = cargar_estructura()
    ids_vig_list = [a["id"] for a in vigentes()]
    ids_vig = set(ids_vig_list)
    total_err = 0
    for clave, datos in est.items():
        err, _ = validar_lista(datos, clave, ids_vig)
        for e in err:
            print("ERROR", e)
        total_err += len(err)
    if total_err:
        print(f"{total_err} errores: no se genera nada")
        return 1
    DIR_LEAN.mkdir(parents=True, exist_ok=True)
    orden = {a["id"]: i for i, a in enumerate(vigentes())}
    claves = [c for c in PARTES if c in est]
    for c in claves:
        est[c].sort(key=lambda a: orden[a["articulo"]])
        (DIR_LEAN / f"{PARTES[c][1]}.lean").write_text(generar_parte(c, est[c]), encoding="utf-8")
    ns = aplanar(est)
    conf, rotas = analizar(ns, ids_vig)
    agregado = generar_agregado(claves, ids_vig_list, conf, rotas)
    agregado = agregado.replace("normas.length = 0", f"normas.length = {len(ns)}")
    (DIR_LEAN.parent / f"{MODULO}.lean").write_text(agregado, encoding="utf-8")
    escribir_informe(est, ns, conf, rotas)
    print(f"{len(ns)} normas, {len(conf)} conflictos candidatos, {len(rotas)} remisiones rotas")
    return 0


def escribir_informe(est, ns, conf, rotas):
    arts = [a for c in PARTES for a in est.get(c, [])]
    clases = Counter(a["clase"] for a in arts)
    mods = Counter(n["modalidad"] for n in ns)
    suj = Counter(n["sujeto"] for n in ns)
    L = [f"# Informe de la lectura estructural del {CONFIG['titulo']}", "",
         f"Generado por `NORMA={NORMA} scripts/estructura.py generar`. Verificado en Lean por",
         f"`LeyesChile/Estructura/{MODULO}.lean`.", "",
         f"- Artículos leídos: **{len(arts)}**",
         f"- Normas extraídas: **{len(ns)}**",
         f"- Conflictos deónticos candidatos: **{len(conf)}** "
         f"({sum(1 for *_, t in conf if t == 'antinomia')} antinomias, "
         f"{sum(1 for *_, t in conf if t == 'especialidad')} resueltos por especialidad, "
         f"{sum(1 for *_, t in conf if t == 'solapamiento')} solapamientos)",
         f"- Remisiones a artículos inexistentes o derogados: **{len(rotas)}**", "",
         "## Clases de artículos", "", "| Clase | Artículos |", "|---|---:|"]
    L += [f"| {k} | {v} |" for k, v in clases.most_common()]
    L += ["", "## Modalidades", "", "| Modalidad | Normas |", "|---|---:|"]
    L += [f"| {k} | {v} |" for k, v in mods.most_common()]
    L += ["", "## Sujetos más regulados", "", "| Sujeto | Normas |", "|---|---:|"]
    L += [f"| {k} | {v} |" for k, v in suj.most_common(15)]
    L += ["", "## Conflictos deónticos candidatos", "",
          "Mismo sujeto y misma conducta, con modalidades opuestas (obligación o permiso",
          "frente a prohibición) y condiciones comparables. *Antinomia*: mismas",
          "condiciones. *Especialidad*: las condiciones de una incluyen las de la otra,",
          "de modo que la más específica debería prevalecer. Cada candidato requiere",
          "revisión jurídica.", ""]
    fuertes = [(a, b, t) for a, b, t in conf if t != "solapamiento"]
    sol = [(a, b, t) for a, b, t in conf if t == "solapamiento"]
    L += [f"### Antinomias y especialidad ({len(fuertes)})", ""]
    if fuertes:
        L += ["| Tipo | Norma A | Norma B | Sujeto | Conducta |", "|---|---|---|---|---|"]
        for a, b, t in fuertes:
            L.append(f"| {t} | {a['articulo']} inc. {a['inciso']} ({a['modalidad']}) | "
                     f"{b['articulo']} inc. {b['inciso']} ({b['modalidad']}) | {a['sujeto']} | `{a['conducta']}` |")
    else:
        L.append("Ninguno.")
    L += ["", f"### Solapamientos ({len(sol)})", "",
          "Pares cuyas condiciones se cruzan sin incluirse: hay casos en que ambas normas",
          "rigen a la vez. Agrupados por conducta; la mayoría responde a un patrón",
          "conocido (un permiso general limitado por prohibiciones protectoras), y unos",
          "pocos son preguntas abiertas (ver docs/hallazgos.md).", ""]
    grupos: dict[str, list] = {}
    for a, b, t in sol:
        grupos.setdefault(f"{a['sujeto']} · `{a['conducta']}`", []).append((a, b))
    for g, pares in sorted(grupos.items(), key=lambda x: -len(x[1])):
        perm = sorted({x['articulo'] for p in pares for x in p if x['modalidad'] != 'prohibicion'}, key=len)
        proh = sorted({x['articulo'] for p in pares for x in p if x['modalidad'] == 'prohibicion'}, key=len)
        L.append(f"- **{g}** — {len(pares)} pares. Permiten u obligan: {', '.join(perm)}. Prohíben: {', '.join(proh)}.")
    L += ["", "## Remisiones rotas", ""]
    if rotas:
        L += ["| Artículo | Inciso | Remite a |", "|---|---:|---|"]
        L += [f"| {n['articulo']} | {n['inciso']} | {r} |" for n, r in rotas]
    else:
        L.append("Ninguna.")
    externas = Counter(r.split(":")[0] for n in ns for r in n["remiteA"] if not es_interna(r))
    L += ["", "## Normas externas más citadas", "", "| Norma | Remisiones |", "|---|---:|"]
    L += [f"| {k} | {v} |" for k, v in externas.most_common(20)]
    INFORME.write_text("\n".join(L) + "\n", encoding="utf-8")


def main() -> int:
    if len(sys.argv) < 2:
        print(__doc__); return 1
    cmd, args = sys.argv[1], sys.argv[2:]
    return {"texto": cmd_texto, "conductas": cmd_conductas, "validar": cmd_validar,
            "generar": cmd_generar}[cmd](args)


if __name__ == "__main__":
    sys.exit(main())
