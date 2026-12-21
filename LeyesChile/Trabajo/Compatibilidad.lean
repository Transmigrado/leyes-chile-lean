/-!
# Código del Trabajo, art. 176 — incompatibilidad de indemnizaciones

* **Art. 176.** La indemnización del art. 163 es incompatible con toda otra que,
  por término del contrato o por años de servicio, deba pagar el empleador en
  todo o parte, salvo las de los arts. 164 y siguientes. Si son incompatibles, se
  paga **la que elija el trabajador**.

## Hallazgos

* **Al trabajador le conviene siempre elegir la mayor, y el empleador nunca paga
  más que la mayor de las incompatibles** (`opcion_optima`).
* **La regla sólo alcanza a la parte de cargo del empleador:** lo que pague un
  tercero (por ejemplo, una aseguradora) se suma sin restricción
  (`parte_de_terceros_se_suma`).
-/

namespace LeyesChile.Trabajo

-- @fuente codigo-trabajo: 176

/-- Indemnizaciones por término: la del art. 163, otra de cargo del empleador
    (convencional, de otra ley) y la parte que paga un tercero. -/
structure Indemnizaciones where
  art163 : Nat
  otraDeCargoEmpleador : Nat
  /-- Indemnización de los arts. 164 y siguientes (compatible). -/
  art164 : Nat
  deCargoDeTercero : Nat
  deriving Repr

/-- Total que recibe el trabajador si elige la del art. 163 (`true`) o la otra. -/
def totalSegunOpcion (i : Indemnizaciones) (eligeArt163 : Bool) : Nat :=
  (if eligeArt163 then i.art163 else i.otraDeCargoEmpleador) + i.art164 + i.deCargoDeTercero

/-- Total con la opción más conveniente. -/
def totalOptimo (i : Indemnizaciones) : Nat :=
  max i.art163 i.otraDeCargoEmpleador + i.art164 + i.deCargoDeTercero

theorem opcion_optima (i : Indemnizaciones) (b : Bool) :
    totalSegunOpcion i b ≤ totalOptimo i ∧
    (totalSegunOpcion i true = totalOptimo i ∨ totalSegunOpcion i false = totalOptimo i) := by
  cases b <;> simp only [totalSegunOpcion, totalOptimo] <;> simp <;> omega

theorem parte_de_terceros_se_suma (i : Indemnizaciones) (t : Nat) :
    totalOptimo { i with deCargoDeTercero := i.deCargoDeTercero + t } = totalOptimo i + t := by
  simp only [totalOptimo]
  omega

example : totalOptimo ⟨22000000, 25000000, 0, 3000000⟩ = 28000000 := by decide

end LeyesChile.Trabajo
