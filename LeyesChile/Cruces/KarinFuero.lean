import LeyesChile.Trabajo.Terminacion

/-!
# Cruce: Ley Karin (art. 211-E) frente al fuero (arts. 174, 201, 243)

* **Art. 211-E.** Recibido el informe de investigación por acoso, el empleador
  **debe** aplicar las medidas o sanciones **dentro de 15 días**, y en los casos
  que corresponda, la sanción del **art. 160 n.º 1 letras b) o f)** (despido por
  acoso sexual o laboral).
* **Art. 174.** A un trabajador con fuero sólo se le puede despedir con
  **autorización judicial previa** (el desafuero), que el juez puede dar por las
  causales del art. 160. Mientras tanto, el juez puede decretar la **separación
  provisional**.

El análisis estructural del Código marca seis solapamientos entre la obligación
de despedir del art. 211-E y prohibiciones de despedir: arts. 161, 161 bis, 174,
201, 215 y 289. El más serio es el del fuero.

## Hallazgos

* **Con fuero, la obligación del art. 211-E no puede cumplirse al pie de la letra
  si el desafuero tarda más que el plazo.** Si "aplicar la sanción" es despedir
  dentro de 15 días, basta que el juicio de desafuero dure más que ese plazo para
  que el empleador quede en incumplimiento cualquiera sea su conducta
  (`literal_imposible_si_desafuero_largo`).
* **La lectura armónica sí puede cumplirse siempre:** "aplicar" la sanción a un
  trabajador con fuero es **iniciar** el desafuero dentro del plazo, y pedir la
  separación provisional (`armonica_siempre_cumplible`).
* La ley no dice cuál de las dos rige. La que se adopte decide si un empleador
  diligente puede ser sancionado.
-/

namespace LeyesChile.Cruces

open LeyesChile.Trabajo

-- @fuente codigo-trabajo: 174, 211-e

inductive LecturaKarinFuero where
  /-- Aplicar la sanción = despedir efectivamente dentro del plazo. -/
  | literal
  /-- Aplicar la sanción = presentar la demanda de desafuero dentro del plazo. -/
  | iniciarDesafuero
  deriving Repr, DecidableEq

/-- ¿Cumple el empleador? Todo en días desde la recepción del informe: `plazo` es el
    plazo del art. 211-E, `demanda` el día en que presenta el desafuero y
    `duracionJuicio` lo que tarda el tribunal en autorizar. -/
def cumple211E (l : LecturaKarinFuero) (plazo demanda duracionJuicio : Nat) : Bool :=
  match l with
  | .literal => decide (demanda + duracionJuicio ≤ plazo)
  | .iniciarDesafuero => decide (demanda ≤ plazo)

/-- **Hallazgo:** con la lectura literal, si el juicio dura más que el plazo, ningún
    empleador cumple, aunque demande el mismo día. -/
theorem literal_imposible_si_desafuero_largo (plazo demanda d : Nat) (h : plazo < d) :
    cumple211E .literal plazo demanda d = false := by
  simp only [cumple211E, decide_eq_false_iff_not]
  omega

/-- **La lectura armónica siempre puede cumplirse:** basta demandar dentro del plazo. -/
theorem armonica_siempre_cumplible (plazo d : Nat) :
    cumple211E .iniciarDesafuero plazo 0 d = true := by
  simp [cumple211E]

/-- Las lecturas coinciden sólo cuando el juicio cabe en el plazo. -/
theorem lecturas_coinciden_si_juicio_breve (plazo demanda d : Nat) (h : demanda + d ≤ plazo) :
    cumple211E .literal plazo demanda d = cumple211E .iniciarDesafuero plazo demanda d := by
  simp only [cumple211E]
  have : demanda ≤ plazo := by omega
  simp [h, this]

/-- Sin fuero no hay juicio previo: ambas lecturas exigen lo mismo. -/
example : cumple211E .literal 15 10 0 = cumple211E .iniciarDesafuero 15 10 0 := by decide

/-- El desafuero sólo puede pedirse por causales que el juez puede autorizar: las del
    art. 160, entre ellas el acoso (n.º 1 letras b y f). -/
example : autorizablePorJuez (.art160 1) = true := by decide

end LeyesChile.Cruces
