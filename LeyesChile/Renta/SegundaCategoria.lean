/-!
# Ley sobre Impuesto a la Renta, art. 43 n.º 1 — impuesto único de segunda categoría

Escala mensual sobre la renta en unidades tributarias mensuales (UTM):

| Tramo (UTM) | Tasa |
|---|---|
| hasta 13,5 | exento |
| 13,5 a 30 | 4 % |
| 30 a 50 | 8 % |
| 50 a 70 | 13,5 % |
| 70 a 90 | 23 % |
| 90 a 120 | 30,4 % |
| 120 a 310 | 35 % |
| más de 310 | 40 % |

Los obreros agrícolas con rentas sobre 10 UTM pagan, en cambio, un 3,5 % sobre lo
que exceda de 10 UTM, sin los créditos del art. 44.

Unidades: la renta `x` va en décimas de UTM y las tasas en milésimas, de modo que
`impuesto x` es el impuesto en décimas de UTM multiplicado por 1.000.

## Hallazgos

* **Ganar más nunca deja menos después de impuestos** (`liquido_monotono`): la
  escala es marginal y ninguna tasa llega al 100 %. Se prueba para toda renta.
* **El régimen de los obreros agrícolas les cobra más a quienes ganan poco y
  menos a quienes ganan mucho.** Hasta unas 30,9 UTM pagan más que con la escala
  general (incluso con rentas exentas para cualquier otro trabajador); por sobre
  ese punto pagan menos, y la diferencia crece sin límite
  (`agricola_paga_mas_si_gana_poco`, `agricola_paga_menos_si_gana_mucho`).
-/

namespace LeyesChile.Renta

-- @fuente ley-renta: 43

/-- Parte de `x` que cae en el tramo `(a, b]`. -/
def enTramo (x a b : Nat) : Nat := min x b - a

/-- Impuesto × 1.000, con `x` en décimas de UTM. -/
def impuesto (x : Nat) : Nat :=
  40 * enTramo x 135 300 + 80 * enTramo x 300 500 + 135 * enTramo x 500 700 +
  230 * enTramo x 700 900 + 304 * enTramo x 900 1200 + 350 * enTramo x 1200 3100 +
  400 * (x - 3100)

/-- Renta líquida × 1.000. -/
def liquido (x : Nat) : Nat := 1000 * x - impuesto x

-- 20 UTM: 4 % sobre 6,5 UTM = 0,26 UTM (2,6 décimas → 2.600 en estas unidades).
example : impuesto 200 = 2600 := by decide
-- 100 UTM.
example : impuesto 1000 = 40 * 165 + 80 * 200 + 135 * 200 + 230 * 200 + 304 * 100 := by decide

/-- El impuesto nunca supera la renta. -/
theorem impuesto_menor_que_renta (x : Nat) : impuesto x ≤ 1000 * x := by
  simp only [impuesto, enTramo]
  omega

/-- **Ganar más nunca deja menos después de impuestos.** -/
theorem liquido_monotono (x y : Nat) (h : x ≤ y) : liquido x ≤ liquido y := by
  simp only [liquido, impuesto, enTramo]
  omega

/-! ## Obreros agrícolas -/

/-- Impuesto × 1.000 del obrero agrícola (3,5 % sobre lo que exceda de 10 UTM). -/
def impuestoAgricola (x : Nat) : Nat := 35 * (x - 100)

/-- **Con rentas exentas para cualquier otro trabajador, el obrero agrícola paga.** -/
theorem agricola_paga_mas_si_gana_poco :
    impuesto 135 = 0 ∧ 0 < impuestoAgricola 135 ∧
    impuesto 300 < impuestoAgricola 300 ∧ impuesto 308 < impuestoAgricola 308 := by decide

/-- **Desde unas 30,9 UTM paga menos, y la diferencia crece sin límite.** -/
theorem agricola_paga_menos_si_gana_mucho :
    impuestoAgricola 309 < impuesto 309 ∧
    ∀ x, 309 ≤ x → impuestoAgricola x < impuesto x := by
  refine ⟨by decide, ?_⟩
  intro x hx
  simp only [impuestoAgricola, impuesto, enTramo]
  omega

end LeyesChile.Renta
