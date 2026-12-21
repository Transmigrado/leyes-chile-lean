import LeyesChile.Trabajo.NulidadDespido

/-!
# Sentencias del Tribunal Constitucional sobre el Código del Trabajo

## Reglas de decisión

* **Constitución, art. 92.** El Tribunal tiene diez miembros.
* **Art. 93 n.º 6.** La inaplicabilidad se resuelve "por la mayoría de sus
  miembros en ejercicio".
* **Art. 93 n.º 7.** La inconstitucionalidad, "por la mayoría de los cuatro quintos
  de sus integrantes en ejercicio".
* **Ley 17.997, art. 8 letra g).** El voto del Presidente dirime los empates,
  salvo en los asuntos de los n.º 6 y 7 del art. 93.

## Sentencias registradas

| Rol | Fecha | Preceptos | En ejercicio | Acoger | Rechazar | Resultado |
|---|---|---|---|---|---|---|
| 12.372-21 | 11-8-2022 | CT 162 inc. 5 a 7 | 8 | 3 | 5 | rechaza |
| 13.511-22 | 26-1-2023 | CT 162 inc. 5 a 9 | 8 | — | — | rechaza (inoficioso) |
| 16.651-25 | 24-3-2026 | CT 472 y Ley 17.322 art. 8 | 8 | 4 | 4 | rechaza (empate) |

Fuentes: textos de las sentencias publicados por Diario Constitucional. En la
13.511 la sentencia publicada no desglosa la votación.

## Hallazgos

* Las tres sentencias cumplen la regla de quórum del art. 93 n.º 6
  (`sentencias_coherentes_con_quorum`).
* **Un empate rechaza.** En la 16.651-25 hubo 4 votos contra 4 y el requerimiento
  se rechazó: con 8 ministros en ejercicio hacen falta 5 votos para acoger, y el
  Presidente no dirime. Se prueba en general que un empate nunca alcanza la
  mayoría (`empate_rechaza`).
* **Las ausencias cuentan como votos por rechazar.** La mayoría se cuenta sobre
  los miembros en ejercicio, no sobre los presentes: con 8 en ejercicio, 4 votos
  contra 3 no alcanzan (`ausencia_cuenta_como_rechazo`).
* **Mayoría y disidencia de la 12.372-21 coinciden en los hechos.** La mayoría
  sostuvo que la sanción del art. 162 es proporcional porque su duración depende
  de que el empleador pague; la disidencia, que genera una deuda ilimitada y
  creciente. En el modelo ambas premisas son verdaderas a la vez
  (`mayoria_y_disidencia_coinciden_en_hechos`). El desacuerdo no es lógico ni
  fáctico: es de valoración, que es donde Lean deja de decidir.
-/

namespace LeyesChile.Jurisprudencia

open LeyesChile.Trabajo

-- @fuente constitucion: 92, 93
-- @fuente codigo-trabajo: 162, 472

/-! ## Quórums -/

/-- ¿Alcanzan `votos` la mayoría de `enEjercicio` (art. 93 n.º 6)? -/
def mayoriaEnEjercicio (enEjercicio votos : Nat) : Bool := decide (enEjercicio < 2 * votos)

/-- ¿Alcanzan `votos` los cuatro quintos de `enEjercicio` (art. 93 n.º 7)? -/
def cuatroQuintos (enEjercicio votos : Nat) : Bool := decide (4 * enEjercicio ≤ 5 * votos)

/-- **Un empate nunca alcanza la mayoría:** no hay voto dirimente en inaplicabilidad. -/
theorem empate_rechaza (n : Nat) : mayoriaEnEjercicio (2 * n) n = false := by
  simp [mayoriaEnEjercicio]

/-- **Las ausencias cuentan como rechazo:** con 8 en ejercicio, 4 contra 3 no basta. -/
theorem ausencia_cuenta_como_rechazo : mayoriaEnEjercicio 8 4 = false := by decide

/-- Votos necesarios para cada declaración con el Tribunal completo y con un miembro menos. -/
example : mayoriaEnEjercicio 10 6 = true ∧ mayoriaEnEjercicio 10 5 = false := by decide
example : cuatroQuintos 10 8 = true ∧ cuatroQuintos 10 7 = false := by decide
example : cuatroQuintos 9 8 = true ∧ cuatroQuintos 9 7 = false := by decide

/-- La inconstitucionalidad siempre exige al menos tantos votos como la inaplicabilidad. -/
theorem cuatro_quintos_implica_mayoria (n v : Nat) (h0 : 0 < n) (h : cuatroQuintos n v = true) :
    mayoriaEnEjercicio n v = true := by
  simp only [cuatroQuintos, mayoriaEnEjercicio, decide_eq_true_eq] at *
  omega

/-! ## Sentencias -/

inductive Resultado where
  | acoge
  | rechaza
  deriving Repr, DecidableEq

/-- Fundamento del rechazo, cuando no es de fondo. -/
inductive Fundamento where
  | fondo
  | inoficioso
  deriving Repr, DecidableEq

structure Sentencia where
  rol : String
  /-- Fecha como aaaammdd. -/
  fecha : Nat
  preceptos : List String
  enEjercicio : Nat
  /-- Votación, si la sentencia publicada la desglosa: (acoger, rechazar). -/
  votacion : Option (Nat × Nat)
  resultado : Resultado
  fundamento : Fundamento
  deriving Repr

/-- Resultado que corresponde a la votación según el art. 93 n.º 6. -/
def resultadoSegunQuorum (s : Sentencia) : Option Resultado :=
  s.votacion.map (fun v => if mayoriaEnEjercicio s.enEjercicio v.1 then .acoge else .rechaza)

/-- ¿Es la sentencia coherente con la regla de quórum? Si no hay votación, sólo se
    exige que no se haya acogido por un fundamento de forma. -/
def coherenteConQuorum (s : Sentencia) : Bool :=
  match s.votacion with
  | some (a, r) => decide (a + r ≤ s.enEjercicio) && resultadoSegunQuorum s == some s.resultado
  | none => !(s.resultado == .acoge && s.fundamento == .inoficioso)

def rol12372 : Sentencia :=
  { rol := "12.372-21", fecha := 20220811, preceptos := ["ct-162-5", "ct-162-6", "ct-162-7"],
    enEjercicio := 8, votacion := some (3, 5), resultado := .rechaza, fundamento := .fondo }

def rol13511 : Sentencia :=
  { rol := "13.511-22", fecha := 20230126,
    preceptos := ["ct-162-5", "ct-162-6", "ct-162-7", "ct-162-8", "ct-162-9"],
    enEjercicio := 8, votacion := none, resultado := .rechaza, fundamento := .inoficioso }

def rol16651 : Sentencia :=
  { rol := "16.651-25", fecha := 20260324, preceptos := ["ct-472", "ley-17322-8"],
    enEjercicio := 8, votacion := some (4, 4), resultado := .rechaza, fundamento := .fondo }

def sentencias : List Sentencia := [rol12372, rol13511, rol16651]

theorem sentencias_coherentes_con_quorum : sentencias.all coherenteConQuorum = true := by decide

/-- Una sentencia ficticia que acogiera con 4 votos de 8 sería incoherente. -/
example : coherenteConQuorum { rol16651 with resultado := .acoge } = false := by decide

/-! ## Las premisas de la 12.372-21 en el modelo del art. 162

La sanción del art. 162 son las remuneraciones desde el despido hasta que el
empleador paga las cotizaciones (convalidación).
-/

/-- Sanción del art. 162 si el empleador paga `dias` días después del despido. -/
def sancion162 (remMensual dias : Nat) : Nat := remuneracionesPeriodo remMensual dias

/-- **Mayoría y disidencia coinciden en los hechos.**
    Mayoría: si el empleador paga de inmediato no hay sanción, y pagar antes
    nunca cuesta más (la duración depende del deudor).
    Disidencia: si no paga, la sanción supera cualquier monto (deuda ilimitada). -/
theorem mayoria_y_disidencia_coinciden_en_hechos (rem : Nat) (h : 0 < rem) :
    sancion162 rem 0 = 0 ∧
    (∀ d₁ d₂, d₁ ≤ d₂ → sancion162 rem d₁ ≤ sancion162 rem d₂) ∧
    (∀ cota, ∃ dias, cota < sancion162 rem dias) := by
  refine ⟨?_, ?_, ?_⟩
  · simp [sancion162, remuneracionesPeriodo]
  · intro d₁ d₂ hd
    simp only [sancion162, remuneracionesPeriodo]
    have hm := Nat.mul_le_mul_left rem hd
    generalize rem * d₁ = a at *
    generalize rem * d₂ = b at *
    omega
  · intro cota
    refine ⟨30 * (cota + 1), ?_⟩
    simp only [sancion162, remuneracionesPeriodo]
    have : rem * (30 * (cota + 1)) / 30 = rem * (cota + 1) := by
      rw [Nat.mul_left_comm, Nat.mul_div_cancel_left _ (by decide)]
    rw [this]
    have : cota + 1 ≤ rem * (cota + 1) := Nat.le_mul_of_pos_left _ h
    omega

end LeyesChile.Jurisprudencia
