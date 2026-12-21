import LeyesChile.Nucleo.Vigencia

/-!
# Código del Trabajo — jornada, horas extraordinarias y Ley 21.561 (40 horas)

Texto relevante (resumen):
* **Art. 22 (texto consolidado, versión 26-04-2023).** La jornada ordinaria no
  excederá de **cuarenta horas semanales**. Quedan excluidos de la limitación
  los gerentes, administradores, quienes trabajan sin fiscalización superior
  inmediata, los trabajadores de naves pesqueras y los deportistas profesionales.
* **Ley 21.561, art. 1° transitorio.** La reducción es gradual: 44 horas desde el
  26-04-2024, 42 desde el 26-04-2026 y 40 desde el 26-04-2028. Antes regían 45.
* **Art. 28.** El máximo semanal se distribuye en no menos de cinco ni más de
  seis días; la jornada ordinaria no excede de **diez horas diarias**.
* **Art. 14 d).** Adolescentes con edad para trabajar: máximo **30 horas
  semanales**, 6 diarias durante el año escolar y 8 fuera de él; "en ningún caso
  será procedente el trabajo en jornada extraordinaria".
* **Art. 29.** Puede excederse la jornada ordinaria en la medida indispensable
  ante fuerza mayor, caso fortuito o reparaciones impostergables; el exceso se
  paga como hora extraordinaria.
* **Arts. 30-32.** Horas extraordinarias: las que exceden el máximo legal o el
  pactado; máximo **dos por día** en faenas que no perjudiquen la salud; recargo
  del **50 %** sobre el sueldo convenido, o sobre el ingreso mínimo si el sueldo
  es inferior.

## Hallazgo que motiva este módulo

El texto consolidado del art. 22 dice "cuarenta horas", pero el máximo que rige
depende de la fecha y está fijado por un artículo transitorio **de otra ley**.
Leído solo, el Código da hoy una cifra incorrecta. `texto_consolidado_rige_desde_2028`
prueba que el texto del art. 22 y la regla vigente sólo coinciden desde el
26-04-2028.

## Ambigüedad modelada: arts. 14 y 29

Ante una emergencia, ¿puede excederse la jornada de un adolescente? El art. 29
lo permite sin distinguir y paga el exceso como extraordinario; el art. 14 lo
prohíbe "en ningún caso". Se parametriza con `LecturaArt29` y se prueba que las
dos lecturas difieren **exactamente** cuando hay un adolescente y una emergencia.
-/

namespace LeyesChile.Trabajo

open LeyesChile

-- @fuente codigo-trabajo: 22, 14, 28, 29, 30, 31, 32

/-! ## Jornada máxima semanal según la fecha (Ley 21.561) -/

/-- Máximo semanal para una fecha dada por su clave aaaammdd. -/
def jornadaSemanalClave (k : Nat) : Nat :=
  45 - (if 20240426 ≤ k then 1 else 0) - (if 20260426 ≤ k then 2 else 0)
     - (if 20280426 ≤ k then 2 else 0)

/-- Máximo semanal de la jornada ordinaria vigente en la fecha `f`. -/
def jornadaMaximaSemanal (f : Fecha) : Nat := jornadaSemanalClave f.clave

example : jornadaMaximaSemanal ⟨2024, 4, 25⟩ = 45 := by decide
example : jornadaMaximaSemanal ⟨2024, 4, 26⟩ = 44 := by decide
example : jornadaMaximaSemanal ⟨2026, 4, 25⟩ = 44 := by decide
example : jornadaMaximaSemanal ⟨2026, 4, 26⟩ = 42 := by decide
example : jornadaMaximaSemanal ⟨2026, 12, 21⟩ = 42 := by decide
example : jornadaMaximaSemanal ⟨2028, 4, 26⟩ = 40 := by decide

/-- La jornada máxima nunca aumenta con el paso del tiempo. -/
theorem jornada_no_aumenta {a b : Nat} (h : a ≤ b) :
    jornadaSemanalClave b ≤ jornadaSemanalClave a := by
  unfold jornadaSemanalClave
  split <;> split <;> split <;> split <;> split <;> split <;> omega

/-- En todo momento el máximo está entre 40 y 45 horas. -/
theorem jornada_entre_40_y_45 (k : Nat) :
    40 ≤ jornadaSemanalClave k ∧ jornadaSemanalClave k ≤ 45 := by
  unfold jornadaSemanalClave
  split <;> split <;> split <;> omega

/-- **Hallazgo:** el texto consolidado del art. 22 ("cuarenta horas") sólo
    coincide con la regla vigente desde el 26 de abril de 2028. -/
theorem texto_consolidado_rige_desde_2028 (k : Nat) :
    jornadaSemanalClave k = 40 ↔ 20280426 ≤ k := by
  unfold jornadaSemanalClave
  constructor
  · split <;> split <;> split <;> intro h <;> omega
  · intro h
    split <;> split <;> (try split) <;> omega

/-- Con el máximo vigente siempre cabe distribuir la semana en cinco días sin
    superar las diez horas diarias del art. 28. -/
theorem cabe_en_cinco_dias (k : Nat) : jornadaSemanalClave k ≤ 5 * 10 := by
  have := jornada_entre_40_y_45 k
  omega

/-! ## Límites según el trabajador -/

/-- Hechos relevantes del trabajador para la jornada. -/
structure TrabajadorJornada where
  /-- Excluido de la limitación de jornada (art. 22 incs. 2 a 4). -/
  excluidoLimitacion : Bool
  /-- Adolescente con edad para trabajar (arts. 13 y 14). -/
  adolescente : Bool
  /-- Está en curso el año escolar. -/
  anioEscolar : Bool
  /-- Faena perjudicial para la salud (art. 31). -/
  faenaPerjudicial : Bool
  deriving Repr, DecidableEq

/-- Máximo semanal ordinario (`none` = sin limitación legal). -/
def maximoSemanal (t : TrabajadorJornada) (f : Fecha) : Option Nat :=
  if t.excluidoLimitacion then none
  else if t.adolescente then some 30
  else some (jornadaMaximaSemanal f)

/-- Máximo diario ordinario (arts. 14 d y 28). -/
def maximoDiario (t : TrabajadorJornada) : Nat :=
  if t.adolescente then (if t.anioEscolar then 6 else 8) else 10

/-- Horas extraordinarias que pueden pactarse por día (arts. 14 d y 31). -/
def horasExtraDiarias (t : TrabajadorJornada) : Nat :=
  if t.adolescente || t.faenaPerjudicial then 0 else 2

/-- El límite del adolescente es siempre más estricto que el general. -/
theorem adolescente_mas_estricto (k : Nat) : 30 < jornadaSemanalClave k := by
  have := jornada_entre_40_y_45 k
  omega

/-- Un adolescente nunca puede pactar horas extraordinarias. -/
theorem adolescente_sin_horas_extra (t : TrabajadorJornada) (h : t.adolescente = true) :
    horasExtraDiarias t = 0 := by
  simp [horasExtraDiarias, h]

/-! ## Arts. 14 y 29: la ambigüedad -/

/-- Lecturas posibles de la relación entre el art. 29 y el art. 14. -/
inductive LecturaArt29 where
  /-- El art. 29 rige para todos, adolescentes incluidos. -/
  | aplicaATodos
  /-- La prohibición del art. 14 prevalece: no se excede la jornada de un adolescente. -/
  | proteccionAdolescente
  deriving Repr, DecidableEq

/-- ¿Puede excederse la jornada por una emergencia del art. 29? -/
def puedeExcederPorEmergencia (l : LecturaArt29) (adolescente emergencia : Bool) : Bool :=
  emergencia && (match l with
    | .aplicaATodos => true
    | .proteccionAdolescente => !adolescente)

/-- **Las dos lecturas difieren exactamente cuando hay un adolescente y una
    emergencia.** Fuera de ese caso, el resultado es el mismo con cualquiera. -/
theorem lecturas_art29_difieren (adolescente emergencia : Bool) :
    (puedeExcederPorEmergencia .aplicaATodos adolescente emergencia
      != puedeExcederPorEmergencia .proteccionAdolescente adolescente emergencia)
      = (adolescente && emergencia) := by
  cases adolescente <;> cases emergencia <;> rfl

/-! ## Valor de la hora extraordinaria (art. 32) -/

/-- Base de cálculo: el sueldo convenido, o el ingreso mínimo si es inferior. -/
def baseHorasExtra (sueldo ingresoMinimo : Nat) : Nat :=
  if sueldo < ingresoMinimo then ingresoMinimo else sueldo

/-- Valor de una hora extraordinaria en pesos, con el recargo del 50 %.
    Usa la fórmula administrativa de la Dirección del Trabajo para el valor hora:
    sueldo mensual / 30 × 28 / (4 × jornada semanal). -/
def valorHoraExtra (sueldo ingresoMinimo jornadaSemanal : Nat) : Nat :=
  baseHorasExtra sueldo ingresoMinimo * 28 * 3 / (30 * 4 * jornadaSemanal * 2)

-- Ejemplo ilustrativo con un sueldo de $1.000.000:
-- con 44 horas semanales la hora extra vale $7.954; con 42, $8.333.
example : valorHoraExtra 1000000 0 44 = 7954 := by decide
example : valorHoraExtra 1000000 0 42 = 8333 := by decide

/-- La base nunca es inferior al ingreso mínimo. -/
theorem base_no_inferior_al_minimo (s m : Nat) : m ≤ baseHorasExtra s m := by
  unfold baseHorasExtra
  split <;> omega

/-- `a / b ≤ a / c` si `c ≤ b` (el lema de biblioteca no existe en esta versión de Lean). -/
private theorem div_le_div_izq {a b c : Nat} (hcb : c ≤ b) (hc : 0 < c) : a / b ≤ a / c :=
  (Nat.le_div_iff_mul_le hc).mpr
    (Nat.le_trans (Nat.mul_le_mul (Nat.le_refl _) hcb) (Nat.div_mul_le_self a b))

/-- Como la Ley 21.561 prohíbe rebajar remuneraciones al reducir la jornada,
    a igual sueldo una jornada menor nunca abarata la hora extraordinaria. -/
theorem reduccion_no_abarata_hora_extra (s m j₁ j₂ : Nat) (hj : j₁ ≤ j₂) (hpos : 0 < j₁) :
    valorHoraExtra s m j₂ ≤ valorHoraExtra s m j₁ := by
  unfold valorHoraExtra
  apply div_le_div_izq <;> omega

end LeyesChile.Trabajo
