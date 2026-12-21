/-!
# Código del Trabajo, arts. 67 y 68 — feriado anual

Texto relevante (resumen):
* **Art. 67.** Los trabajadores con más de un año de servicio tienen derecho a
  un feriado anual de **15 días hábiles** con remuneración íntegra. En las
  regiones de Magallanes, Aysén y la provincia de Palena son **20 días hábiles**.
* **Art. 68.** Todo trabajador con **10 años de trabajo**, para uno o más
  empleadores, continuos o no, tiene derecho a **un día adicional** de feriado
  por cada **tres nuevos años** trabajados. Sólo pueden hacerse valer hasta
  **10 años** prestados a empleadores anteriores.

## Decisiones de interpretación (explícitas)

* Los años se cuentan como años completos (`Nat`).
* Años acreditables = mín(años con empleadores anteriores, 10) + años con el
  empleador actual.
* Días progresivos = ⌊(acreditables − 10) / 3⌋ (resta truncada en 0).

## Preguntas abiertas detectadas al formalizar

* *"Más de un año de servicio"*: ¿derecho al cumplir 12 meses o recién con 12
  meses y un día? La formalización obliga a elegir; aquí se parametriza con
  `umbralMeses`.
* El art. 68 dice "nuevos años trabajados" sin precisar si deben serlo con el
  empleador actual. Con el tope de 10 años anteriores, ambas lecturas coinciden
  (ver `anteriores_sobre_tope`), así que la ambigüedad no tiene efecto práctico.
-/

-- @fuente codigo-trabajo: 67, 68

namespace LeyesChile.Trabajo

/-- Hechos relevantes para el feriado. -/
structure Trabajador where
  /-- Meses de servicio con el empleador actual. -/
  mesesActuales : Nat
  /-- Años completos con empleadores anteriores (acreditados). -/
  aniosAnteriores : Nat
  /-- Presta servicios en Magallanes, Aysén o la provincia de Palena. -/
  zonaExtrema : Bool
  deriving Repr, DecidableEq

/-- Tope de 10 años con empleadores anteriores (art. 68 inc. 1, parte final). -/
def tope10 (n : Nat) : Nat := if n ≤ 10 then n else 10

theorem tope10_le (n : Nat) : tope10 n ≤ 10 := by
  unfold tope10; split <;> omega

theorem tope10_of_ge {n : Nat} (h : 10 ≤ n) : tope10 n = 10 := by
  unfold tope10; split <;> omega

theorem tope10_of_le {n : Nat} (h : n ≤ 10) : tope10 n = n := by
  unfold tope10; split <;> omega

/-- Días adicionales de feriado progresivo (art. 68). -/
def diasProgresivos (aniosAnteriores aniosActuales : Nat) : Nat :=
  (tope10 aniosAnteriores + aniosActuales - 10) / 3

/-- Días base según zona (art. 67). -/
def diasBase (zonaExtrema : Bool) : Nat := if zonaExtrema then 20 else 15

/-- Derecho a feriado: más de `umbralMeses` meses de servicio. -/
def tieneDerecho (umbralMeses : Nat) (t : Trabajador) : Bool :=
  decide (umbralMeses < t.mesesActuales)

/-- Días hábiles de feriado anual (0 si aún no tiene derecho). -/
def diasFeriado (umbralMeses : Nat) (t : Trabajador) : Nat :=
  if tieneDerecho umbralMeses t then
    diasBase t.zonaExtrema + diasProgresivos t.aniosAnteriores (t.mesesActuales / 12)
  else 0

/-! ## Ejemplos verificados -/

-- 13 años con el empleador actual: 15 + 1.
example : diasFeriado 12 ⟨13 * 12, 0, false⟩ = 16 := by decide

-- 15 años anteriores (sólo valen 10) + 3 actuales: 15 + 1.
example : diasFeriado 12 ⟨3 * 12, 15, false⟩ = 16 := by decide

-- 9 años en total: sin días progresivos.
example : diasFeriado 12 ⟨9 * 12, 0, false⟩ = 15 := by decide

-- En Magallanes, 22 años con el mismo empleador: 20 + 4.
example : diasFeriado 12 ⟨22 * 12, 0, true⟩ = 24 := by decide

-- La ambigüedad de "más de un año": con exactamente 12 meses, el resultado
-- depende de la lectura elegida.
example : diasFeriado 12 ⟨12, 0, false⟩ = 0 := by decide
example : diasFeriado 11 ⟨12, 0, false⟩ = 15 := by decide

/-! ## Teoremas generales -/

/-- Quien tiene derecho a feriado recibe al menos 15 días hábiles. -/
theorem piso_quince (u : Nat) (t : Trabajador) (h : tieneDerecho u t = true) :
    15 ≤ diasFeriado u t := by
  unfold diasFeriado diasBase
  rw [if_pos h]
  split <;> omega

/-- Con menos de 10 años acreditables no hay días progresivos. -/
theorem sin_progresivo_bajo_diez (ant act : Nat) (h : tope10 ant + act < 10) :
    diasProgresivos ant act = 0 := by
  unfold diasProgresivos
  omega

/-- Trabajar más años con el empleador actual nunca reduce los días progresivos. -/
theorem progresivo_monotono (ant a b : Nat) (h : a ≤ b) :
    diasProgresivos ant a ≤ diasProgresivos ant b := by
  unfold diasProgresivos
  have := tope10_le ant
  omega

/-- Más de 10 años con empleadores anteriores no suma nada adicional. -/
theorem anteriores_sobre_tope (ant act : Nat) (h : 10 ≤ ant) :
    diasProgresivos ant act = diasProgresivos 10 act := by
  unfold diasProgresivos
  rw [tope10_of_ge h, tope10_of_ge (Nat.le_refl 10)]

/-- Cada tres años adicionales suman exactamente un día, una vez cumplidos los 10. -/
theorem tres_anios_un_dia (ant act : Nat) (h : 10 ≤ tope10 ant + act) :
    diasProgresivos ant (act + 3) = diasProgresivos ant act + 1 := by
  unfold diasProgresivos
  omega

/-- Cota superior: los días progresivos nunca superan un tercio de los años con el
    empleador actual (consecuencia del tope de 10 años anteriores). -/
theorem progresivo_acotado (ant act : Nat) :
    diasProgresivos ant act ≤ act / 3 := by
  unfold diasProgresivos
  have := tope10_le ant
  omega

end LeyesChile.Trabajo
