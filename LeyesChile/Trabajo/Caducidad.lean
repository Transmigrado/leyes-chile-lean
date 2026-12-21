import LeyesChile.Nucleo.Plazos

/-!
# Código del Trabajo, art. 168 — plazo para demandar por despido

* **Art. 168 inc. 1.** El trabajador puede recurrir al tribunal dentro de
  **60 días hábiles** contados desde la separación.
* **Art. 168 inc. final.** El plazo se **suspende** si, dentro de él, el
  trabajador reclama ante la Inspección del Trabajo, y sigue corriendo al
  concluir el trámite; pero en ningún caso puede recurrirse transcurridos
  **90 días hábiles** desde la separación.
* **Art. 435.** Los plazos del Libro V son fatales.

## Hallazgo: tres nociones de "día hábil" en el mismo Código

* Arts. 168 y 435: lunes a sábado (criterio de la Dirección del Trabajo y la
  jurisprudencia).
* Art. 511 (fiscalización): días hábiles de la Ley 19.880, lunes a viernes.
* Art. 312 (negociación colectiva): plazos de días corridos, pero si vencen en
  sábado, domingo o festivo se prorrogan; trata el sábado como inhábil.

Con el mismo despido y los mismos feriados, los 60 días "hábiles" vencen el
3-3-2027 o el 17-3-2027 según el calendario (`vencimientos_difieren`).
-/

namespace LeyesChile.Trabajo

open LeyesChile

-- @fuente codigo-trabajo: 168, 435, 511, 312

/-- Días hábiles disponibles, dada la duración de la suspensión por reclamo (en
    días hábiles). Sólo suspende un reclamo presentado dentro del plazo. -/
def plazoHabiles168 (reclamoDentroDelPlazo : Bool) (diasSuspension : Nat) : Nat :=
  if reclamoDentroDelPlazo then
    (if 60 + diasSuspension ≤ 90 then 60 + diasSuspension else 90)
  else 60

theorem plazo_entre_60_y_90 (r : Bool) (s : Nat) :
    60 ≤ plazoHabiles168 r s ∧ plazoHabiles168 r s ≤ 90 := by
  unfold plazoHabiles168
  split <;> (try split) <;> omega

/-- Una suspensión de más de 30 días hábiles ya no aprovecha al trabajador. -/
theorem suspension_util_hasta_30 (s : Nat) (h : 30 ≤ s) : plazoHabiles168 true s = 90 := by
  unfold plazoHabiles168
  rw [if_pos rfl]
  split <;> omega

/-- Día de vencimiento del plazo, contado desde el día de la separación. -/
def vencimiento168 (c : Calendario) (fer : List Nat) (separacion : Nat)
    (reclamo : Bool) (suspension : Nat) : Nat :=
  sumarHabiles c fer separacion (plazoHabiles168 reclamo suspension)

/-! ## Ejemplo: despido el lunes 21-12-2026 -/

-- Sumar 60 a 90 días hábiles uno a uno requiere más profundidad de evaluación.
set_option maxRecDepth 100000

/-- Feriados del período: 25-12-2026, 1-1-2027 y Viernes y Sábado Santo de 2027. -/
def feriadosEjemplo : List Nat :=
  [Fecha.dia0 ⟨2026, 12, 25⟩, Fecha.dia0 ⟨2027, 1, 1⟩,
   Fecha.dia0 ⟨2027, 3, 26⟩, Fecha.dia0 ⟨2027, 3, 27⟩]

def separacionEjemplo : Nat := Fecha.dia0 ⟨2026, 12, 21⟩

/-- Sin reclamo, calendario judicial: vence el miércoles 3-3-2027. -/
example : vencimiento168 .judicial feriadosEjemplo separacionEjemplo false 0
    = Fecha.dia0 ⟨2027, 3, 3⟩ := by decide

/-- Con reclamo y suspensión larga, el tope de 90 días: viernes 9-4-2027. -/
example : vencimiento168 .judicial feriadosEjemplo separacionEjemplo true 40
    = Fecha.dia0 ⟨2027, 4, 9⟩ := by decide

/-- Suspensión de 15 días hábiles: vence el sábado 20-3-2027. -/
example : vencimiento168 .judicial feriadosEjemplo separacionEjemplo true 15
    = Fecha.dia0 ⟨2027, 3, 20⟩ := by decide

/-- **Hallazgo:** con el calendario de la Ley 19.880 (art. 511) los mismos 60 días
    hábiles vencerían dos semanas después, el 17-3-2027. -/
theorem vencimientos_difieren :
    vencimiento168 .judicial feriadosEjemplo separacionEjemplo false 0 = Fecha.dia0 ⟨2027, 3, 3⟩ ∧
    vencimiento168 .administrativo feriadosEjemplo separacionEjemplo false 0 = Fecha.dia0 ⟨2027, 3, 17⟩ := by
  decide

/-! ## Art. 312: prórroga de plazos que vencen en día inhábil -/

/-- Prórroga del art. 312: si el plazo vence en sábado, domingo o festivo, pasa
    al siguiente día hábil (lunes a viernes). -/
def prorroga312 (fer : List Nat) (d : Nat) : Nat :=
  if esHabil .administrativo fer d then d else siguienteHabil .administrativo fer d 30

/-- El sábado 2-1-2027 es hábil para el art. 168, pero el art. 312 lo trata
    como inhábil y prorroga el vencimiento al lunes 4-1-2027. -/
example : esHabil .judicial feriadosEjemplo (Fecha.dia0 ⟨2027, 1, 2⟩) = true ∧
    prorroga312 feriadosEjemplo (Fecha.dia0 ⟨2027, 1, 2⟩) = Fecha.dia0 ⟨2027, 1, 4⟩ := by
  decide

end LeyesChile.Trabajo
