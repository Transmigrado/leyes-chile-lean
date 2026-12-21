import LeyesChile.Nucleo.Plazos

/-!
# Código del Trabajo, arts. 211-A a 211-E — investigación del acoso (Ley Karin)

* **Art. 211-C.** Presentada la denuncia en la empresa, el empleador investiga o,
  **en el plazo de tres días**, remite los antecedentes a la Inspección del
  Trabajo. La investigación debe concluir **en el plazo de treinta días**. El
  informe interno se remite a la Inspección, que tiene **treinta días** para
  pronunciarse; si no lo hace, las conclusiones se consideran válidas.
* **Art. 211-E.** Recibido el informe, el empleador debe aplicar las medidas o
  sanciones **dentro de los quince días siguientes**.
* **Reglamento (D.S. 21 de 2024), art. 1, y Dirección del Trabajo:** los plazos se
  cuentan en días hábiles (sábados, domingos y festivos inhábiles). El informe
  interno se remite hasta **dos días** después de finalizada la investigación.

## Hallazgo: el cómputo de un plazo legal lo fija un reglamento

La ley dice sólo "días"; por regla general (art. 50 del Código Civil) los plazos
de días son corridos. El reglamento y la Dirección del Trabajo los cuentan como
hábiles administrativos, lo que alarga todo el procedimiento. Se prueba que la
lectura en días hábiles nunca da un plazo más corto (`habiles_no_acortan`), y en
el ejemplo el plazo total pasa del 8-3-2027 al 12-4-2027 (cinco semanas más).

## Asimetría

El silencio de la Inspección sobre un informe interno tiene consecuencia
(las conclusiones quedan válidas), pero el art. 211-C no fija ninguna
consecuencia si es la propia Inspección la que excede los treinta días en una
investigación que realiza ella.
-/

namespace LeyesChile.Trabajo

open LeyesChile

-- @fuente codigo-trabajo: 211-c, 211-e

/-- Último día del procedimiento con investigación interna: investigación (30),
    remisión del informe (2), pronunciamiento de la Inspección (30) y aplicación
    de medidas (15). -/
def finProcedimientoKarin (cp : Computo) (fer : List Nat) (denuncia : Nat) : Nat :=
  let finInvestigacion := sumarDias cp fer denuncia 30
  let remision := sumarDias cp fer finInvestigacion 2
  let pronunciamiento := sumarDias cp fer remision 30
  sumarDias cp fer pronunciamiento 15

/-- **La lectura en días hábiles nunca acorta el procedimiento.** -/
theorem karin_habiles_no_acortan (fer : List Nat) (d : Nat) :
    finProcedimientoKarin .corridos fer d ≤ finProcedimientoKarin (.habiles .administrativo) fer d := by
  simp only [finProcedimientoKarin, sumarDias]
  have h1 := sumarHabiles_ge .administrativo fer d 30
  have h2 := sumarHabiles_ge .administrativo fer (sumarHabiles .administrativo fer d 30) 2
  have h3 := sumarHabiles_ge .administrativo fer
    (sumarHabiles .administrativo fer (sumarHabiles .administrativo fer d 30) 2) 30
  have h4 := sumarHabiles_ge .administrativo fer
    (sumarHabiles .administrativo fer
      (sumarHabiles .administrativo fer (sumarHabiles .administrativo fer d 30) 2) 30) 15
  omega

set_option maxRecDepth 100000

/-- Feriados entre diciembre de 2026 y abril de 2027. -/
def feriadosKarin : List Nat :=
  [Fecha.dia0 ⟨2026, 12, 25⟩, Fecha.dia0 ⟨2027, 1, 1⟩,
   Fecha.dia0 ⟨2027, 3, 26⟩, Fecha.dia0 ⟨2027, 3, 27⟩]

/-- Denuncia presentada el lunes 21-12-2026. -/
example : finProcedimientoKarin .corridos feriadosKarin (Fecha.dia0 ⟨2026, 12, 21⟩)
    = Fecha.dia0 ⟨2027, 3, 8⟩ := by decide

example : finProcedimientoKarin (.habiles .administrativo) feriadosKarin (Fecha.dia0 ⟨2026, 12, 21⟩)
    = Fecha.dia0 ⟨2027, 4, 12⟩ := by decide

end LeyesChile.Trabajo
