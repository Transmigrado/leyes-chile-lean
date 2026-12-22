import LeyesChile.Penal.Sustitutivas

/-!
# Código Procesal Penal — prisión preventiva y abono

* **Art. 141.** No procede la prisión preventiva si el delito sólo tiene penas
  pecuniarias o privativas de derechos, en delitos de acción privada, o si el
  imputado ya cumple una pena privativa de libertad.
* **Art. 152.** Cuando la prisión preventiva alcanza la **mitad** de la pena que se
  podría esperar, el tribunal debe citar de oficio a una audiencia para considerar
  su cesación o prolongación. Es una revisión, no un tope.
* **Art. 348.** Se abona a la pena un día por cada día completo, o fracción de
  **doce horas o más**, de detención, prisión preventiva o arresto domiciliario
  total (art. 155 a).

## Hallazgos

* **El abono redondea a favor del condenado:** 36 horas de detención valen 2 días
  de pena; 35 horas, 1 día (`abono_redondeo`). El abono nunca es menor que los días
  completos ni mayor que ellos más uno (`abono_acotado`).
* **La prisión preventiva no tiene relación legal con la pena sustitutiva
  esperable.** Desde 2008 el art. 141 ya no excluye la prisión preventiva cuando se
  espera una pena sustitutiva. Una persona sin antecedentes que arriesga 3 años
  —lo que da acceso a remisión condicional, es decir, a no ingresar nunca a la
  cárcel— puede pasar 547 días en prisión preventiva antes de la primera revisión
  obligatoria (`preventiva_antes_de_revision`).
* **El art. 152 no fija un máximo.** Tras la audiencia de la mitad, la ley permite
  prolongar la medida, así que nada en el Código impide que la prisión preventiva
  supere la pena esperable; sólo el abono la compensa después.
-/

namespace LeyesChile.Penal

-- @fuente codigo-procesal-penal: 141, 152, 348

/-- Art. 348: días de abono por `horas` de privación de libertad cautelar. -/
def abono (horas : Nat) : Nat := horas / 24 + (if horas % 24 ≥ 12 then 1 else 0)

theorem abono_redondeo : abono 36 = 2 ∧ abono 35 = 1 ∧ abono 12 = 1 ∧ abono 11 = 0 := by decide

theorem abono_acotado (h : Nat) : h / 24 ≤ abono h ∧ abono h ≤ h / 24 + 1 := by
  unfold abono; split <;> omega

/-- Art. 152: ¿corresponde ya la audiencia de revisión de oficio? -/
def revisionObligatoria (penaEsperada diasPreventiva : Nat) : Bool :=
  2 * diasPreventiva ≥ penaEsperada

/-- Días de prisión preventiva antes de la primera revisión obligatoria. -/
def diasAntesDeRevision (penaEsperada : Nat) : Nat := (penaEsperada + 1) / 2

theorem revision_exacta (p : Nat) :
    revisionObligatoria p (diasAntesDeRevision p) = true ∧
    (diasAntesDeRevision p = 0 ∨ revisionObligatoria p (diasAntesDeRevision p - 1) = false) := by
  unfold revisionObligatoria diasAntesDeRevision; constructor
  · simp; omega
  · by_cases h : (p + 1) / 2 = 0
    · left; exact h
    · right; simp; omega

theorem preventiva_antes_de_revision :
    sustitutivas (3 * anio) .ninguno = [.remisionCondicional, .reclusionParcial, .libertadVigilada] ∧
    diasAntesDeRevision (3 * anio) = 548 ∧
    revisionObligatoria (3 * anio) 547 = false := by decide

end LeyesChile.Penal
