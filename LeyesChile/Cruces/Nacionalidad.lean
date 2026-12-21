import LeyesChile.Nucleo.Deontico

/-!
# Cruce: Constitución, art. 19 n.º 16 — Código del Trabajo, arts. 19 y 20

* **Constitución, art. 19 n.º 16 inc. 3.** Se prohíbe cualquier discriminación que
  no se base en la capacidad o idoneidad personal, "sin perjuicio de que la ley
  pueda exigir la nacionalidad chilena o límites de edad para determinados casos".
* **Código del Trabajo, art. 19.** Al menos el **85 %** de los trabajadores de un
  mismo empleador debe ser chileno, salvo que el empleador no ocupe **más de 25**.
* **Art. 20.** Para computar la proporción se cuentan todos los trabajadores del
  país, se excluye al personal técnico especialista, y se tienen por chilenos
  los extranjeros con cónyuge, conviviente civil o hijos chilenos, los viudos de
  cónyuge chileno y los residentes por más de cinco años.

## Hallazgos

* **Sin conflicto de jerarquía.** La Constitución exceptúa expresamente que la
  ley exija la nacionalidad chilena, así que el análisis deóntico no encuentra
  posible inconstitucionalidad (`sin_conflicto_constitucional`).
* **Contratar a un chileno puede producir el incumplimiento.** Un empleador con
  25 trabajadores, 20 de ellos extranjeros, está exento. Si contrata a un
  trabajador chileno pasa a 26 y queda bajo la regla, con 20 extranjeros donde el
  máximo es 3 (`contratar_chileno_incumple`).
* **El umbral de 25 es ambiguo.** El art. 20 excluye a los especialistas "para
  computar la proporción", pero no dice si también se excluyen al contar los
  25 de la excepción. Con 30 trabajadores, 6 de ellos especialistas, la regla
  rige en una lectura y no en la otra (`lecturas_umbral_difieren`).
-/

namespace LeyesChile.Cruces

open LeyesChile.Estructura

-- @fuente constitucion: 19
-- @fuente codigo-trabajo: 19, 20

/-! ## Lectura deóntica: la excepción constitucional cubre al art. 19 del Código -/

def cpr19n16 : Norma :=
  { articulo := "cpr-19-16", inciso := 3, modalidad := .prohibicion, sujeto := "empleador",
    conducta := "distinguir_por_nacionalidad", condiciones := [],
    excepciones := ["exigido_por_ley"], remiteA := [], rango := .constitucion }

def ct19 : Norma :=
  { articulo := "19", inciso := 1, modalidad := .obligacion, sujeto := "empleador",
    conducta := "distinguir_por_nacionalidad",
    condiciones := ["exigido_por_ley", "mas_de_25_trabajadores"],
    excepciones := [], remiteA := ["20"] }

theorem sin_conflicto_constitucional : conflicto? [] cpr19n16 ct19 = none := by decide

/-- Sin la frase "sin perjuicio de que la ley pueda exigir la nacionalidad chilena",
    el art. 19 del Código sería una posible inconstitucionalidad. -/
theorem sin_la_excepcion_seria_inconstitucional :
    posibleInconstitucionalidad [] { cpr19n16 with excepciones := [] } ct19 = true := by decide

/-! ## Proporción de chilenos (arts. 19 y 20) -/

structure Plantilla where
  total : Nat
  /-- Personal técnico especialista (se excluye de la proporción). -/
  especialistas : Nat
  /-- Extranjeros que no se asimilan a chilenos (art. 20 n.º 3 y 4), sin especialistas. -/
  extranjeros : Nat
  deriving Repr

/-- Lectura del umbral de 25 trabajadores de la excepción del art. 19. -/
inductive LecturaUmbral where
  /-- Se cuentan todos los trabajadores. -/
  | total
  /-- Se cuentan como en la proporción, sin especialistas. -/
  | sinEspecialistas
  deriving Repr, DecidableEq

def trabajadoresUmbral (l : LecturaUmbral) (p : Plantilla) : Nat :=
  match l with
  | .total => p.total
  | .sinEspecialistas => p.total - p.especialistas

/-- ¿Cumple el empleador el art. 19? Al menos el 85 % de los computables es chileno,
    es decir, los extranjeros son a lo más el 15 %. -/
def cumpleArt19 (l : LecturaUmbral) (p : Plantilla) : Bool :=
  decide (trabajadoresUmbral l p ≤ 25) ||
    decide (20 * p.extranjeros ≤ 3 * (p.total - p.especialistas))

/-- Máximo de extranjeros no asimilados con `n` trabajadores computables (más de 25). -/
def maxExtranjeros (n : Nat) : Nat := 3 * n / 20

example : maxExtranjeros 26 = 3 := by decide
example : maxExtranjeros 100 = 15 := by decide

/-- **Hallazgo:** contratar a un chileno puede hacer incumplir la regla. -/
theorem contratar_chileno_incumple :
    cumpleArt19 .total ⟨25, 0, 20⟩ = true ∧ cumpleArt19 .total ⟨26, 0, 20⟩ = false := by decide

/-- En general: todo empleador con 25 trabajadores y más de 3 extranjeros que contrata
    a un chileno deja de cumplir. -/
theorem salto_en_26 (e : Nat) (h1 : 3 < e) (h2 : e ≤ 25) :
    cumpleArt19 .total ⟨25, 0, e⟩ = true ∧ cumpleArt19 .total ⟨26, 0, e⟩ = false := by
  simp only [cumpleArt19, trabajadoresUmbral]
  constructor
  · simp
  · simp only [Bool.or_eq_false_iff, decide_eq_false_iff_not]
    omega

/-- **Hallazgo:** las dos lecturas del umbral difieren. -/
theorem lecturas_umbral_difieren :
    cumpleArt19 .total ⟨30, 6, 10⟩ = false ∧ cumpleArt19 .sinEspecialistas ⟨30, 6, 10⟩ = true := by
  decide

/-- Las lecturas sólo pueden diferir si hay especialistas. -/
theorem lecturas_coinciden_sin_especialistas (p : Plantilla) (h : p.especialistas = 0) :
    cumpleArt19 .total p = cumpleArt19 .sinEspecialistas p := by
  simp [cumpleArt19, trabajadoresUmbral, h]

end LeyesChile.Cruces
