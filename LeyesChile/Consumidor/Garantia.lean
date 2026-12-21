import LeyesChile.Nucleo.Vigencia

/-!
# Ley 19.496 (consumidor) — garantía legal y derecho a retracto

* **Art. 21 inc. 1.** Los derechos de garantía (cambio, reparación o devolución) se
  ejercen dentro de los **tres meses** desde la recepción del producto; si el
  producto se vendió con una garantía de plazo mayor, prevalece ese plazo.
  La **Ley 21.398** (D.O. 24-12-2021) amplió el plazo a **seis meses** para los
  productos comprados desde el **24-3-2022** (fecha informada por el SERNAC).
* **Art. 21.** Productos perecibles: el plazo impreso o, en su defecto, **7 días**.
  Los plazos se suspenden mientras el bien está en reparación.
* **Art. 3 bis.** Retracto en **10 días** desde la recepción; en compras a
  distancia, si el proveedor no envió la confirmación escrita del art. 12 A, el
  plazo se extiende a **90 días**.

## Hallazgos

* **El texto de la BCN que importamos está desactualizado.** El servicio XML de la
  BCN entrega la Ley 19.496 en su versión del 20-4-2021, con "tres meses" en el
  art. 21. La Ley 21.398 ya lo cambió a seis. El modelo usa ambos textos según la
  fecha de compra; el importador debe advertir cuando la versión de una norma es
  anterior a reformas conocidas.
* **Una garantía voluntaria de hasta seis meses dejó de agregar algo.** Con el
  texto anterior, una garantía voluntaria de 6 meses duplicaba el plazo; con el
  vigente no lo cambia (`garantia_voluntaria_6_meses_dejo_de_agregar`).
* **El plazo efectivo es el mayor de los dos más el tiempo en reparación**
  (`plazo_efectivo_cota`).
-/

namespace LeyesChile.Consumidor

open LeyesChile

-- @fuente ley-consumidor: 3-bis, 21

/-- Entrada en vigencia de la garantía de seis meses (Ley 21.398). -/
def inicioSeisMeses : Fecha := ⟨2022, 3, 24⟩

/-- Plazo de la garantía legal en meses para un producto comprado en la fecha `f`. -/
def garantiaLegalMeses (f : Fecha) : Nat := if inicioSeisMeses.leq f then 6 else 3

/-- Plazo efectivo en días: el mayor entre el legal y el voluntario, más los días en reparación. -/
def plazoEfectivoDias (f : Fecha) (voluntarioMeses diasReparacion : Nat) : Nat :=
  max (30 * garantiaLegalMeses f) (30 * voluntarioMeses) + diasReparacion

/-- **Hallazgo:** una garantía voluntaria de 6 meses duplicaba el plazo antes de la
    reforma y hoy no lo cambia. -/
theorem garantia_voluntaria_6_meses_dejo_de_agregar :
    plazoEfectivoDias ⟨2021, 6, 1⟩ 6 0 = 2 * plazoEfectivoDias ⟨2021, 6, 1⟩ 0 0 ∧
    plazoEfectivoDias ⟨2026, 6, 1⟩ 6 0 = plazoEfectivoDias ⟨2026, 6, 1⟩ 0 0 := by decide

theorem plazo_efectivo_cota (f : Fecha) (v r : Nat) :
    30 * garantiaLegalMeses f + r ≤ plazoEfectivoDias f v r ∧
    30 * v + r ≤ plazoEfectivoDias f v r := by
  simp only [plazoEfectivoDias]
  omega

/-! ## Retracto (art. 3 bis) -/

/-- Días para retractarse de una compra a distancia. -/
def diasRetracto (confirmacionEnviada : Bool) : Nat := if confirmacionEnviada then 10 else 90

example : diasRetracto true = 10 ∧ diasRetracto false = 90 := by decide

/-- Sin la confirmación escrita, el retracto dura lo mismo que la garantía legal
    anterior (90 días) y la mitad de la vigente. -/
example : diasRetracto false = 30 * garantiaLegalMeses ⟨2021, 6, 1⟩ ∧
    2 * diasRetracto false = 30 * garantiaLegalMeses ⟨2026, 6, 1⟩ := by decide

end LeyesChile.Consumidor
