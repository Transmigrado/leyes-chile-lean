import LeyesChile.Nucleo.Vigencia

/-!
# Núcleo: calendario y cómputo de plazos

Las fechas se convierten a un número de día (días desde el 1-1-1970, que fue
jueves) con el algoritmo civil de Howard Hinnant. Sobre ese número se definen:

* el día de la semana (0 = lunes … 6 = domingo);
* dos **calendarios de días hábiles** que conviven en el Código del Trabajo:
  - `judicial`: lunes a sábado, salvo feriados (arts. 168 y 435, según la
    Dirección del Trabajo y la jurisprudencia);
  - `administrativo`: lunes a viernes, salvo feriados (art. 511, que remite al
    art. 25 de la Ley 19.880);
* la suma de `k` días hábiles a una fecha.

Los feriados se pasan como lista de números de día: el calendario de feriados
cambia cada año y por ley, así que no se fija aquí.
-/

namespace LeyesChile

/-- Número de día desde el 1-1-1970 (válido para fechas desde 1970). -/
def Fecha.dia0 (f : Fecha) : Nat :=
  let y := if f.mes ≤ 2 then f.anio - 1 else f.anio
  let era := y / 400
  let yoe := y - era * 400
  let mp := if 2 < f.mes then f.mes - 3 else f.mes + 9
  let doy := (153 * mp + 2) / 5 + f.dia - 1
  let doe := yoe * 365 + yoe / 4 - yoe / 100 + doy
  era * 146097 + doe - 719468

example : Fecha.dia0 ⟨1970, 1, 1⟩ = 0 := by decide
example : Fecha.dia0 ⟨2026, 12, 21⟩ = 20808 := by decide

/-- Día de la semana: 0 = lunes, 5 = sábado, 6 = domingo. -/
def diaSemana (n : Nat) : Nat := (n + 3) % 7

example : diaSemana (Fecha.dia0 ⟨2026, 12, 21⟩) = 0 := by decide

/-- Calendarios de días hábiles presentes en el Código del Trabajo. -/
inductive Calendario where
  /-- Lunes a sábado (arts. 168 y 435). -/
  | judicial
  /-- Lunes a viernes (art. 511 y Ley 19.880). -/
  | administrativo
  deriving Repr, DecidableEq

def esHabil (c : Calendario) (feriados : List Nat) (n : Nat) : Bool :=
  !feriados.contains n && diaSemana n != 6 &&
    (match c with
     | .judicial => true
     | .administrativo => diaSemana n != 5)

/-- Primer día hábil posterior a `d` (con un máximo de `fuel` días de búsqueda). -/
def siguienteHabil (c : Calendario) (fer : List Nat) (d : Nat) : Nat → Nat
  | 0 => d + 1
  | f + 1 => if esHabil c fer (d + 1) then d + 1 else siguienteHabil c fer (d + 1) f

/-- Suma `k` días hábiles a la fecha `d`. -/
def sumarHabiles (c : Calendario) (fer : List Nat) (d : Nat) : Nat → Nat
  | 0 => d
  | k + 1 => sumarHabiles c fer (siguienteHabil c fer d 30) k

/-- El siguiente día hábil es posterior al día dado. -/
theorem siguienteHabil_ge (c : Calendario) (fer : List Nat) (d f : Nat) :
    d + 1 ≤ siguienteHabil c fer d f := by
  induction f generalizing d with
  | zero => simp [siguienteHabil]
  | succ f ih =>
    unfold siguienteHabil
    split
    · omega
    · have := ih (d + 1)
      omega

/-- **Sumar `k` días hábiles nunca da una fecha anterior a sumar `k` días corridos.** -/
theorem sumarHabiles_ge (c : Calendario) (fer : List Nat) (d k : Nat) :
    d + k ≤ sumarHabiles c fer d k := by
  induction k generalizing d with
  | zero => simp [sumarHabiles]
  | succ k ih =>
    simp only [sumarHabiles]
    have h1 := ih (siguienteHabil c fer d 30)
    have h2 := siguienteHabil_ge c fer d 30
    omega

/-- Forma de computar un plazo de días. -/
inductive Computo where
  | corridos
  | habiles (c : Calendario)
  deriving Repr, DecidableEq

def sumarDias (cp : Computo) (fer : List Nat) (d k : Nat) : Nat :=
  match cp with
  | .corridos => d + k
  | .habiles c => sumarHabiles c fer d k

theorem habiles_no_acortan (c : Calendario) (fer : List Nat) (d k : Nat) :
    sumarDias .corridos fer d k ≤ sumarDias (.habiles c) fer d k := by
  simp only [sumarDias]
  exact sumarHabiles_ge c fer d k

/-- El sábado 2-1-2027 es hábil judicial pero no administrativo. -/
example : esHabil .judicial [] (Fecha.dia0 ⟨2027, 1, 2⟩) = true ∧
    esHabil .administrativo [] (Fecha.dia0 ⟨2027, 1, 2⟩) = false := by decide

end LeyesChile
