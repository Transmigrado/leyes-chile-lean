/-!
# Código del Trabajo, Libro V — plazos del procedimiento y procedimiento monitorio

Los días se cuentan como números en un mismo calendario (por el art. 435, días
hábiles judiciales); las conclusiones no dependen de cuál sea.

* **Art. 451.** Admitida la demanda (día `r`), el tribunal fija la audiencia
  preparatoria **dentro de los 35 días** siguientes, y entre la notificación de
  la demanda (día `n`) y la audiencia deben mediar **al menos 15 días**.
* **Art. 452.** El demandado contesta con **al menos 5 días** de antelación a la
  audiencia preparatoria.
* **Art. 496.** Procedimiento monitorio para contiendas de **hasta 15 ingresos
  mínimos**, "sin considerar ... los aumentos" de los incisos 5 y 7 del art. 162,
  y para las del art. 201 (fuero maternal) cualquiera sea su cuantía.

## Hallazgos

* **Art. 451: si la notificación tarda más de 20 días, no existe fecha válida.**
  La audiencia debe caer a más tardar el día r + 35 y al menos 15 días después
  de la notificación; si n > r + 20 ambas exigencias no pueden cumplirse a la
  vez (`fecha_audiencia_existe_sii`). La ley no dice cuál cede.
* **Art. 452:** con la antelación mínima del art. 451, el demandado tiene al
  menos 10 días para contestar desde que se le notifica.
* **Art. 496:** una demanda puede ir por procedimiento monitorio aunque, con la
  sanción por nulidad del despido, lo reclamado supere con creces los 15
  ingresos mínimos (`monitorio_con_nulidad`).
-/

namespace LeyesChile.Trabajo

-- @fuente codigo-trabajo: 451, 452, 496

/-! ## Audiencia preparatoria (arts. 451 y 452) -/

/-- ¿Es `a` una fecha válida de audiencia, con resolución `r` y notificación `n`? -/
def fechaAudienciaValida (r n a : Nat) : Bool := decide (r < a ∧ a ≤ r + 35 ∧ n + 15 ≤ a)

/-- **Hallazgo:** con notificación posterior a la resolución, existe una fecha válida
    si y sólo si la notificación ocurre a más tardar 20 días después. -/
theorem fecha_audiencia_existe_sii (r n : Nat) (h : r ≤ n) :
    (∃ a, fechaAudienciaValida r n a = true) ↔ n ≤ r + 20 := by
  constructor
  · rintro ⟨a, ha⟩
    simp only [fechaAudienciaValida, decide_eq_true_eq] at ha
    omega
  · intro hn
    refine ⟨n + 15, ?_⟩
    simp only [fechaAudienciaValida, decide_eq_true_eq]
    omega

/-- Días que tiene el demandado para contestar, desde la notificación. -/
def diasParaContestar (n a : Nat) : Nat := a - 5 - n

theorem al_menos_diez_para_contestar (r n a : Nat) (h : fechaAudienciaValida r n a = true) :
    10 ≤ diasParaContestar n a := by
  simp only [fechaAudienciaValida, decide_eq_true_eq] at h
  simp only [diasParaContestar]
  omega

/-! ## Procedimiento monitorio (art. 496) -/

/-- ¿Procede el procedimiento monitorio? Montos en pesos. -/
def procedeMonitorio (ingresoMinimo cuantiaSinAumentos162 : Nat) (esFueroMaternal : Bool) : Bool :=
  esFueroMaternal || decide (cuantiaSinAumentos162 ≤ 15 * ingresoMinimo)

/-- **Hallazgo:** procede el monitorio aunque lo reclamado, con la sanción del art.
    162, supere los 15 ingresos mínimos. Ejemplo con un ingreso mínimo ilustrativo de $529.000,
    indemnizaciones por $5.000.000 y 24 meses de remuneraciones de $800.000 por
    nulidad del despido. -/
theorem monitorio_con_nulidad :
    procedeMonitorio 529000 5000000 false = true ∧ 15 * 529000 < 5000000 + 24 * 800000 := by
  decide

end LeyesChile.Trabajo
