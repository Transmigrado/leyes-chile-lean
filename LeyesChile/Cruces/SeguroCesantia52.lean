import LeyesChile.Cruces.SeguroCesantia

/-!
# Ley 19.728, art. 52 — el texto de la ley presupone la lectura literal del art. 13

* **Art. 52.** Cuando el trabajador demanda por despido injustificado y retira el
  saldo de su cuenta individual, el tribunal, si acoge, "deberá ordenar que el
  empleador pague las prestaciones que correspondan conforme al artículo 13". Los
  recargos del art. 168 se calculan sobre **la prestación de cargo directo del
  empleador más las sumas retiradas** de la cuenta correspondientes a las
  cotizaciones del empleador.
* **Art. 168 del Código.** El recargo es un porcentaje de la indemnización por
  años de servicio.

## Hallazgo

* **La fórmula del art. 52 sólo da la indemnización completa con la lectura
  literal del art. 13.** Si el saldo se imputó (lectura literal), la prestación
  directa más lo retirado suma exactamente la indemnización, y el recargo recae
  sobre ella (`base52_literal`). Si no se imputa (lectura de la Corte Suprema), la
  prestación directa ya es la indemnización completa y la suma la excede en todo
  lo retirado: el recargo se calcularía sobre más que la indemnización
  (`base52_corte_excede`). La jurisprudencia de la Corte Suprema que niega la
  imputación en despidos injustificados entra así en tensión con el texto del
  art. 52 de la misma ley.
-/

namespace LeyesChile.Cruces

open LeyesChile.Trabajo

-- @fuente ley-19728: 13, 52

/-- Base de los recargos según el art. 52: prestación directa del empleador más lo
    retirado de la cuenta por cotizaciones del empleador. -/
def base52 (l : LecturaArt13) (saldo ias : Nat) : Nat :=
  (ias - imputacion l true true saldo ias) + saldo

/-- Con la lectura literal, la base es exactamente la indemnización (saldo ≤ indemnización). -/
theorem base52_literal (saldo ias : Nat) (h : saldo ≤ ias) : base52 .literal saldo ias = ias := by
  simp [base52, imputacion, procedeImputacion, h, Nat.sub_add_cancel h]

/-- Con la lectura de la Corte Suprema, la base excede la indemnización en todo lo retirado. -/
theorem base52_corte_excede (saldo ias : Nat) : base52 .corteSuprema saldo ias = ias + saldo := by
  simp [base52, imputacion, procedeImputacion]

-- Ejemplo del módulo de seguro de cesantía: indemnización de $22.000.000 y saldo de $3.000.000.
example : base52 .literal 3000000 22000000 = 22000000 := by decide
example : base52 .corteSuprema 3000000 22000000 = 25000000 := by decide

end LeyesChile.Cruces
