import LeyesChile.Trabajo.Sindicatos

/-!
# Cruce: Constitución, art. 19 n.º 19 — Código del Trabajo, art. 227

* **Constitución, art. 19 n.º 19.** Asegura "el derecho de sindicarse en los
  casos y forma que señale la ley".
* **Código del Trabajo, art. 227.** Quórums para constituir un sindicato de
  empresa y caducidad si no se completa el quórum en un año (ver
  `Trabajo/Sindicatos.lean`).

La Constitución deja la forma del derecho a la ley, así que un quórum no es por
sí mismo inconstitucional. Lo que se verifica aquí es un hecho, no un juicio:
en qué empresas el sindicato de empresa puede **constituirse y durar** bajo
cada lectura del art. 227. Si en algún grupo de empresas nunca puede, el derecho
queda reducido a nada para ese grupo, y ese es el caso que corresponde mirar
desde la Constitución. Juzgarlo queda para un abogado o el Tribunal
Constitucional.

## Hallazgo

* Con la lectura literal del art. 227, en una empresa de 8 a 24 trabajadores sin
  sindicato se puede constituir uno, pero ningún número de afiliados lo hace
  durar más de un año (`literal_derecho_no_duradero`).
* Con la lectura armónica, en toda empresa de 8 a 50 trabajadores existe un número
  de afiliados con el que el sindicato se constituye y dura
  (`armonica_derecho_duradero`).
-/

set_option maxRecDepth 100000

namespace LeyesChile.Cruces

open LeyesChile.Trabajo

-- @fuente constitucion: 19
-- @fuente codigo-trabajo: 227

/-- ¿Hay algún número de afiliados con el que un sindicato de empresa se constituye
    y sobrevive al año, en una empresa de `total` trabajadores de 50 o menos
    sin sindicato previo? -/
def sindicatoDuraderoPosible (l : Lectura227) (total : Nat) : Bool :=
  (List.range (total + 1)).any (fun af => puedeConstituir total af && sobreviveAlAnio l total af)

/-- ¿Puede al menos constituirse? -/
def sindicatoConstituible (total : Nat) : Bool :=
  (List.range (total + 1)).any (fun af => puedeConstituir total af)

/-- **Hallazgo:** con la lectura literal, en empresas de 8 a 24 trabajadores el
    sindicato puede constituirse, pero nunca durar. -/
theorem literal_derecho_no_duradero :
    (List.range 17).all (fun i =>
      sindicatoConstituible (i + 8) && !sindicatoDuraderoPosible .literal (i + 8)) = true := by
  decide

/-- Con la lectura armónica el derecho puede ejercerse de forma duradera en toda
    empresa de 8 a 50 trabajadores. -/
theorem armonica_derecho_duradero :
    (List.range 43).all (fun i => sindicatoDuraderoPosible .armonica (i + 8)) = true := by
  decide

/-- En una empresa de 25 trabajadores ambas lecturas permiten un sindicato duradero. -/
example : sindicatoDuraderoPosible .literal 25 = true := by decide

end LeyesChile.Cruces
