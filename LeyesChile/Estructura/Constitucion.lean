import LeyesChile.Estructura.CodigoTrabajo

/-!
# Búsqueda automática de conflictos entre leyes: Constitución × Código del Trabajo

Normas del art. 19 n.º 16 y n.º 19 de la Constitución, leídas con el mismo
vocabulario del Código del Trabajo (sujeto, conducta, modalidad), con rango
constitucional. `conflictosEntre` las cruza con las 2.242 normas del Código y
el teorema fija la lista exacta de conflictos.

* **19 n.º 16, huelga:** no pueden declararse en huelga quienes trabajen en
  empresas que atiendan servicios de utilidad pública o cuya paralización cause
  grave daño.
* **19 n.º 16, negociación colectiva:** es un derecho de los trabajadores, "salvo
  los casos en que la ley expresamente no permita negociar" (reserva legal).
* **19 n.º 16, discriminación:** se prohíbe la que no se base en la capacidad o
  idoneidad personal.
* **19 n.º 19, afiliación:** la afiliación sindical es siempre voluntaria.

## Hallazgos

* **Un solo conflicto de jerarquía, que el propio Código resuelve.** El derecho a
  huelga del art. 345, sin condiciones, choca con la prohibición constitucional
  en servicios esenciales. El art. 362 reproduce esa prohibición y prevalece
  sobre el 345 por especialidad, así que el Código queda alineado con la
  Constitución (`conflictos_constitucion_codigo`).
* **La reserva legal decide.** Sin la frase "salvo los casos en que la ley
  expresamente no permita negociar", las dos prohibiciones de negociar del art.
  305 serían posibles inconstitucionalidades (`sin_reserva_legal`).
* El análisis también encontró un error del propio modelo: el art. 339 inc. 3
  aparecía en antinomia con su inc. 2 porque le faltaba la condición que lo hace
  especial. Se corrigió en `fuentes/codigo-trabajo/estructura/libro-4.json`.
-/

namespace LeyesChile.Estructura.Constitucion

open LeyesChile.Estructura

-- @fuente constitucion: 19

def huelga : Norma :=
  { articulo := "cpr-19-16", inciso := 6, modalidad := .prohibicion, sujeto := "trabajador",
    conducta := "declarar_huelga", condiciones := ["empresa_servicio_esencial"],
    excepciones := [], remiteA := [], rango := .constitucion }

def negociacion : Norma :=
  { articulo := "cpr-19-16", inciso := 5, modalidad := .derecho, sujeto := "trabajador",
    conducta := "negociar_colectivamente", condiciones := [], excepciones := [], remiteA := [],
    rango := .constitucion, reservaLegal := true }

def discriminacion : Norma :=
  { articulo := "cpr-19-16", inciso := 3, modalidad := .prohibicion, sujeto := "empleador",
    conducta := "discriminar_trabajador", condiciones := [],
    excepciones := ["distincion_basada_en_calificacion_exigida"], remiteA := [],
    rango := .constitucion }

def afiliacion : Norma :=
  { articulo := "cpr-19-19", inciso := 1, modalidad := .prohibicion,
    sujeto := "otro:cualquier_persona", conducta := "obligar_afiliacion_sindical",
    condiciones := [], excepciones := [], remiteA := [], rango := .constitucion }

def normas : List Norma := [huelga, negociacion, discriminacion, afiliacion]

/-- **Conflictos entre la Constitución y el Código del Trabajo: exactamente uno.** -/
theorem conflictos_constitucion_codigo :
    conflictosEntre CodigoTrabajo.excluyentes normas CodigoTrabajo.normas =
      [("cpr-19-16", "345", .jerarquia)] := by native_decide

/-- Sin reserva legal, las prohibiciones del art. 305 serían conflictos de jerarquía. -/
theorem sin_reserva_legal :
    conflictosEntre CodigoTrabajo.excluyentes [{ negociacion with reservaLegal := false }]
        CodigoTrabajo.normas =
      [("cpr-19-16", "305", .jerarquia), ("cpr-19-16", "305", .jerarquia)] := by native_decide

/-- Dentro del Código, el art. 362 prevalece sobre el 345 por especialidad. -/
theorem huelga_resuelta_en_el_codigo :
    (CodigoTrabajo.esperados.contains ("345", "362", .especialidad)) = true := by native_decide

end LeyesChile.Estructura.Constitucion
