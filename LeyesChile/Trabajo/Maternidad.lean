/-!
# Código del Trabajo — protección a la maternidad y paternidad

Texto relevante (resumen):
* **Art. 195.** Descanso de maternidad: **6 semanas** antes del parto y **12**
  después. Durante los descansos se prohíbe el trabajo de la embarazada y
  puérpera, y debe conservársele el empleo.
* **Art. 196.** Parto antes de la semana 33 o niño de menos de 1.500 gramos:
  postnatal de **18 semanas**. Parto múltiple: **7 días corridos más por cada
  niño** desde el segundo. Si concurren ambas circunstancias, rige **la de mayor
  extensión**.
* **Art. 197 bis.** Postnatal parental de **12 semanas** a continuación del
  postnatal, o de **18 semanas** si la trabajadora vuelve a media jornada. El
  padre puede tomarlo desde la séptima semana, por las semanas que indique la madre.
* **Art. 201.** Fuero de la madre desde el embarazo hasta **un año después de
  expirado el descanso de maternidad**, sin contar el postnatal parental. El
  padre que usa el postnatal parental tiene fuero por el **doble** de su permiso,
  desde 10 días antes, con un máximo de **tres meses**.

Todo se mide en días (una semana = 7 días; tres meses se modelan como 90 días).

## Hallazgos

* `prematuro_absorbe_multiples`: por la regla de "mayor extensión", en un parto
  prematuro el aumento por parto múltiple no suma nada hasta los siete niños.
* `fuero_madre_supera_parental`: para la madre biológica el fuero siempre dura
  más que el postnatal parental, así que el inciso del art. 201 sobre el término
  del fuero durante el descanso o permiso sólo puede aplicarse en otros casos
  (por ejemplo, la adopción que se deja sin efecto).
* `tope_padre_solo_media_jornada`: el tope de tres meses del fuero del padre sólo
  opera si toma más de 45 días de permiso, lo que únicamente es posible en la
  modalidad de media jornada.
-/

namespace LeyesChile.Trabajo

-- @fuente codigo-trabajo: 195, 196, 197-bis, 201

/-! ## Descansos (arts. 195 y 196) -/

def prenatalDias : Nat := 6 * 7

/-- Postnatal por la regla de prematurez (art. 196 inc. 4). -/
def postnatalPorPrematurez (prematuro : Bool) : Nat := if prematuro then 18 * 7 else 12 * 7

/-- Postnatal por la regla de parto múltiple (art. 196 inc. 5). -/
def postnatalPorMultiple (ninos : Nat) : Nat := 12 * 7 + 7 * (ninos - 1)

/-- Postnatal en días: si concurren ambas reglas, la de mayor extensión (art. 196 inc. 6). -/
def postnatalDias (prematuro : Bool) (ninos : Nat) : Nat :=
  if postnatalPorPrematurez prematuro ≤ postnatalPorMultiple ninos then postnatalPorMultiple ninos
  else postnatalPorPrematurez prematuro

example : postnatalDias false 1 = 84 := by decide
example : postnatalDias false 2 = 91 := by decide
example : postnatalDias true 1 = 126 := by decide
example : postnatalDias true 2 = 126 := by decide
example : postnatalDias true 8 = 133 := by decide

/-- El postnatal nunca es inferior a 12 semanas. -/
theorem postnatal_minimo (p : Bool) (n : Nat) : 84 ≤ postnatalDias p n := by
  have hm : 84 ≤ postnatalPorMultiple n := by unfold postnatalPorMultiple; omega
  unfold postnatalDias
  split <;> omega

/-- **Hallazgo:** en un parto prematuro, gemelos, trillizos… hasta siete niños
    reciben el mismo postnatal que uno solo (18 semanas). -/
theorem prematuro_absorbe_multiples (n : Nat) (h : n ≤ 7) :
    postnatalDias true n = 126 := by
  have hp : postnatalPorPrematurez true = 126 := rfl
  have hm : postnatalPorMultiple n ≤ 126 := by unfold postnatalPorMultiple; omega
  unfold postnatalDias
  rw [hp]
  split <;> omega

/-- Con ocho o más niños, el aumento por parto múltiple sí supera a la prematurez. -/
theorem multiples_superan_prematuro (n : Nat) (h : 8 ≤ n) :
    126 < postnatalDias true n := by
  have hp : postnatalPorPrematurez true = 126 := rfl
  have hm : 126 < postnatalPorMultiple n := by unfold postnatalPorMultiple; omega
  unfold postnatalDias
  rw [hp]
  split <;> omega

/-! ## Postnatal parental (art. 197 bis) -/

/-- Duración del postnatal parental: completo (12 semanas) o a media jornada (18). -/
def parentalDias (mediaJornada : Bool) : Nat := if mediaJornada then 18 * 7 else 12 * 7

/-- Días que puede tomar el padre: desde la séptima semana hasta el final. -/
def maxDiasPadre (mediaJornada : Bool) : Nat := parentalDias mediaJornada - 6 * 7

example : maxDiasPadre false = 42 := by decide
example : maxDiasPadre true = 84 := by decide

/-! ## Fuero (art. 201) -/

/-- Último día de fuero de la madre, contando desde el fin del postnatal (día `finPostnatal`). -/
def finFueroMadre (finPostnatal : Nat) : Nat := finPostnatal + 365

/-- **Hallazgo:** el fuero de la madre siempre termina después del postnatal
    parental, en cualquier modalidad. -/
theorem fuero_madre_supera_parental (finPostnatal : Nat) (m : Bool) :
    finPostnatal + parentalDias m < finFueroMadre finPostnatal := by
  unfold finFueroMadre parentalDias
  split <;> omega

/-- Fuero del padre: el doble de su permiso, con tope de tres meses (90 días). -/
def fueroPadreDias (diasPermiso : Nat) : Nat :=
  if 2 * diasPermiso ≤ 90 then 2 * diasPermiso else 90

theorem fuero_padre_tope (d : Nat) : fueroPadreDias d ≤ 90 := by
  unfold fueroPadreDias
  split <;> omega

/-- El tope de tres meses sólo opera si el padre toma más de 45 días. -/
theorem tope_padre_opera_sobre_45 (d : Nat) : fueroPadreDias d = 2 * d ↔ d ≤ 45 := by
  unfold fueroPadreDias
  split <;> omega

/-- **Hallazgo:** en el postnatal parental completo el padre puede tomar a lo sumo
    42 días, de modo que el tope de tres meses nunca opera; sólo puede operar en
    la modalidad de media jornada. -/
theorem tope_padre_solo_media_jornada (d : Nat) (h : d ≤ maxDiasPadre false) :
    fueroPadreDias d = 2 * d := by
  have h42 : maxDiasPadre false = 42 := by decide
  rw [h42] at h
  exact (tope_padre_opera_sobre_45 d).mpr (by omega)

end LeyesChile.Trabajo
