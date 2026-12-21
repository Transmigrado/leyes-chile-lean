import LeyesChile.Nucleo.Regla

/-!
# Código del Trabajo, art. 159 n°4 — contrato a plazo fijo

Texto relevante (resumen):
* La duración del contrato de plazo fijo no podrá exceder de **un año**.
* Tratándose de gerentes o personas con título profesional o técnico,
  la duración no podrá exceder de **dos años**.
* Continuar prestando servicios con conocimiento del empleador después de
  expirado el plazo lo transforma en contrato de duración indefinida.
  Igual efecto produce la **segunda renovación**.

## Lo que muestra este módulo

1. Si las dos primeras reglas se modelan como axiomas de igual peso, Lean
   detecta una **antinomia** (falsa) para un profesional con contrato de 18 meses.
2. Al dar prioridad a la norma especial, la antinomia desaparece en todo el
   dominio verificado.
3. La regla de la segunda renovación se prueba como teorema general.
-/

-- @fuente codigo-trabajo: 159

namespace LeyesChile.Trabajo

open LeyesChile

/-- Hechos relevantes de un contrato a plazo fijo. -/
structure Contrato where
  /-- Duración pactada en meses. -/
  meses : Nat
  /-- Gerente o persona con título profesional o técnico. -/
  profesional : Bool
  /-- Número de renovaciones. -/
  renovaciones : Nat
  /-- Siguió trabajando, con conocimiento del empleador, tras vencer el plazo. -/
  continuaTrasVencimiento : Bool
  deriving Repr, DecidableEq

/-- Regla general: duración máxima de un año. -/
def reglaGeneral (prio : Nat) : Regla Contrato Bool where
  fuente := "CT art. 159 n°4: plazo fijo, máximo 1 año"
  aplica := fun _ => true
  conclusion := fun c => decide (c.meses ≤ 12)
  prioridad := prio

/-- Regla especial: gerentes y profesionales o técnicos, máximo dos años. -/
def reglaProfesional (prio : Nat) : Regla Contrato Bool where
  fuente := "CT art. 159 n°4: gerentes/profesionales/técnicos, máximo 2 años"
  aplica := fun c => c.profesional
  conclusion := fun c => decide (c.meses ≤ 24)
  prioridad := prio

/-- Formalización ingenua: ambas reglas como axiomas del mismo peso. -/
def sistemaIngenuo : List (Regla Contrato Bool) :=
  [reglaGeneral 0, reglaProfesional 0]

/-- Formalización correcta: la norma especial desplaza a la general. -/
def sistemaEspecialidad : List (Regla Contrato Bool) :=
  [reglaGeneral 0, reglaProfesional 1]

/-- Contrato de 18 meses de un profesional, sin renovaciones. -/
def ejemplo18 : Contrato := ⟨18, true, 0, false⟩

-- La lectura ingenua genera una antinomia aparente…
example : Regla.antinomia sistemaIngenuo ejemplo18 = true := by decide

-- …que desaparece al aplicar el criterio de especialidad,
example : Regla.antinomia sistemaEspecialidad ejemplo18 = false := by decide

-- y el sistema concluye que la duración es válida.
example : Regla.resolver sistemaEspecialidad ejemplo18 = some true := by decide

-- Un no profesional con 18 meses excede el máximo.
example : Regla.resolver sistemaEspecialidad ⟨18, false, 0, false⟩ = some false := by decide

/-- Todos los contratos de 0 a 60 meses, profesionales o no. -/
def casosAcotados : List Contrato :=
  (List.range 61).foldr (fun m acc => ⟨m, true, 0, false⟩ :: ⟨m, false, 0, false⟩ :: acc) []

/-- Verificación exhaustiva en el dominio acotado: sin antinomias ni lagunas. -/
theorem especialidad_consistente :
    Regla.paraTodo casosAcotados
      (fun c => !Regla.antinomia sistemaEspecialidad c && !Regla.laguna sistemaEspecialidad c)
      = true := by
  decide

/-- Calificación del contrato según las reglas de transformación. -/
inductive Calificacion where
  | plazoFijo
  | indefinido
  deriving Repr, DecidableEq

/-- Transformación en indefinido por segunda renovación o continuidad tras el vencimiento. -/
def calificacion (c : Contrato) : Calificacion :=
  if decide (2 ≤ c.renovaciones) || c.continuaTrasVencimiento then .indefinido
  else .plazoFijo

/-- Teorema general: la segunda renovación siempre transforma el contrato en indefinido. -/
theorem segunda_renovacion (c : Contrato) (h : 2 ≤ c.renovaciones) :
    calificacion c = .indefinido := by
  simp [calificacion, h]

/-- Teorema general: seguir trabajando tras el vencimiento lo transforma en indefinido. -/
theorem continuidad_tras_vencimiento (c : Contrato) (h : c.continuaTrasVencimiento = true) :
    calificacion c = .indefinido := by
  simp [calificacion, h]

end LeyesChile.Trabajo
