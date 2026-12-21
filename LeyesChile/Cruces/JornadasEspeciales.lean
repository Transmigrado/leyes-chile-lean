import LeyesChile.Transitorias.Ley21561

/-!
# Cruce: Ley de 40 horas frente a las jornadas especiales

Todas las cifras son las del texto consolidado del Código, que rige por completo
desde el 26-4-2028 (Ley 21.561).

* **Art. 22.** Jornada ordinaria general: **40 horas semanales**.
* **Art. 25.** Choferes y auxiliares de buses interurbanos: **180 horas mensuales**.
* **Art. 25 bis.** Choferes de carga interurbana: **40 horas semanales promedio**
  en cómputo mensual, **o** 180 horas mensuales con **6 días** de descanso anual
  adicional, distribuidas en no menos de 21 días al mes.
* **Art. 152 quáter Y.** Plataformas digitales: divisor de **172 horas** mensuales
  con la jornada de 40 horas.
* **Valor de la hora (Dirección del Trabajo):** sueldo / 30 × 28 / (4 × jornada),
  es decir, un mes de 30/7 semanas.

## Hallazgos

* **Los buses interurbanos quedan sobre las 40 horas.** 180 horas mensuales son
  2.160 al año, unas 41,4 horas semanales (`interurbano_sobre_40`).
* **Las dos alternativas del art. 25 bis no son equivalentes.** Aun valorando
  cada día de descanso adicional al máximo posible (180/21 horas), la segunda
  equivale a unas 40,4 horas semanales, por encima de la primera
  (`alternativas_25bis_no_equivalentes`).
* **El mes de 40 horas no mide lo mismo en todo el Código.** El divisor de
  plataformas (172) corresponde a 4,3 semanas; la fórmula de la Dirección del
  Trabajo usa 30/7 ≈ 4,286 semanas (171,43 horas); el año real da 365/84 ≈ 4,345
  semanas (173,8 horas). Ninguna de las tres coincide (`tres_meses_de_40_horas`).
-/

namespace LeyesChile.Cruces

open LeyesChile LeyesChile.Transitorias.Ley21561

-- @fuente codigo-trabajo: 22, 25, 25-bis, 152-quater-y

/-! Para comparar sin fracciones, todo se lleva a horas anuales multiplicadas por 7
y por 21: `40 h × 365/7` es el máximo anual equivalente a 40 horas semanales. -/

/-- Horas anuales × 7 equivalentes a 40 horas semanales: 40 × 365. -/
def anual40x7 : Nat := 40 * 365

/-- **Hallazgo:** 180 horas mensuales superan las 40 semanales en promedio anual. -/
theorem interurbano_sobre_40 : anual40x7 < 7 * (180 * 12) := by decide

-- Equivalente semanal de 180 h mensuales, en centésimas: 41,42 horas.
example : 180 * 12 * 7 * 100 / 365 = 4142 := by decide

/-- Horas anuales × 21 de la segunda alternativa del art. 25 bis, valorando cada día
    de descanso adicional en `180/21` horas (el máximo, con 21 días al mes). -/
def anual25bisAlt2x21 : Nat := 180 * 12 * 21 - 6 * 180

/-- **Hallazgo:** la segunda alternativa excede a la primera (40 semanales promedio). -/
theorem alternativas_25bis_no_equivalentes : 21 * anual40x7 < 7 * anual25bisAlt2x21 := by decide

-- Equivalente semanal de la segunda alternativa, en centésimas: 40,43 horas.
example : anual25bisAlt2x21 * 7 * 100 / (21 * 365) = 4043 := by decide

/-- Horas mensuales de 40 semanales según cada conversión, en centésimas. -/
def mesPlataformas : Nat := horasMensualesPlataformas quintoAnio * 100
def mesDireccionTrabajo : Nat := 40 * 30 * 100 / 7
def mesAnioReal : Nat := 40 * 365 * 100 / (7 * 12)

/-- **Hallazgo:** tres conversiones distintas del mes de 40 horas. -/
theorem tres_meses_de_40_horas :
    mesPlataformas = 17200 ∧ mesDireccionTrabajo = 17142 ∧ mesAnioReal = 17380 := by decide

end LeyesChile.Cruces
