import LeyesChile.Nucleo.Vigencia

/-!
# Código del Trabajo — término del contrato e indemnizaciones

Artículos formalizados (resumen):
* **Art. 161.** Necesidades de la empresa (inc. 1) y desahucio (inc. 2). Requiere
  aviso con 30 días de anticipación o pago de una remuneración (art. 162 inc. 4).
* **Art. 163.** Si el contrato estuvo vigente **un año o más** y termina por el
  art. 161, se paga la indemnización pactada, si es superior a la legal; si no,
  la legal: **30 días** de la última remuneración por cada año de servicio y
  **fracción superior a seis meses**, con un máximo de **330 días**.
* **Art. 168.** Si el juez declara el despido injustificado, indebido o
  improcedente, ordena pagar la indemnización sustitutiva del aviso y la del
  art. 163, **aumentada** en:
  - 30 % si se aplicó improcedentemente el art. 161;
  - 50 % si se aplicó injustificadamente el art. 159 o no se invocó causal;
  - 80 % si se aplicaron indebidamente las causales del art. 160;
  - 100 % si se invocaron los n°s 1, 5 o 6 del art. 160 y el despido se declara
    además carente de motivo plausible.
* **Art. 172.** La remuneración base tiene un tope de **90 UF**.
* **Art. 7° transitorio.** Para quienes ingresaron antes del 14 de agosto de 1981
  no rige el máximo de 330 días.

## Decisiones de interpretación (explícitas)

* Montos en pesos (`Nat`); 30 días de remuneración = 1 remuneración mensual.
* El tope de 90 UF se aplica a la indemnización legal y a la sustitutiva del aviso.
* La sustitutiva del aviso se debe sólo si no se dio aviso con 30 días.
* **Ambigüedad modelada:** ¿el recargo del art. 168 se calcula sobre la
  indemnización legal o sobre la que corresponda (incluida la pactada)? Se
  parametriza con `LecturaRecargo`. La Corte Suprema unificó jurisprudencia a
  favor de la segunda lectura, pero el texto admite ambas.
-/

-- @fuente codigo-trabajo: 161, 162, 163, 168, 172, t7

namespace LeyesChile.Trabajo

open LeyesChile

/-- Causal invocada para el término del contrato. -/
inductive Causal where
  /-- Art. 161 inc. 1. -/
  | necesidadesEmpresa
  /-- Art. 161 inc. 2. -/
  | desahucio
  /-- Art. 159 con su numeral. -/
  | art159 (numeral : Nat)
  /-- Art. 160 con su numeral. -/
  | art160 (numeral : Nat)
  /-- No se invocó causal legal. -/
  | sinCausal
  deriving Repr, DecidableEq

/-- ¿Es una causal del art. 161? -/
def Causal.esArt161 : Causal → Bool
  | .necesidadesEmpresa => true
  | .desahucio => true
  | _ => false

/-- Lecturas posibles de la base del recargo del art. 168. -/
inductive LecturaRecargo where
  /-- El recargo se calcula sólo sobre la indemnización legal (art. 163 inc. 2). -/
  | soloLegal
  /-- El recargo se calcula sobre la indemnización que corresponda, incluida la pactada. -/
  | sobreLaQueCorresponda
  deriving Repr, DecidableEq

/-- Hechos relevantes de un despido. -/
structure Despido where
  causal : Causal
  /-- Meses de servicio continuo con el empleador. -/
  mesesServicio : Nat
  /-- Última remuneración mensual devengada, en pesos. -/
  remuneracion : Nat
  /-- Valor de la UF, en pesos. -/
  valorUF : Nat
  fechaIngreso : Fecha
  /-- Indemnización por años de servicio pactada (0 si no hay pacto). -/
  iasPactada : Nat
  /-- Se dio aviso con 30 días de anticipación. -/
  conAvisoPrevio : Bool
  /-- El tribunal declaró el despido injustificado, indebido o improcedente. -/
  declaradoInjustificado : Bool
  /-- El tribunal declaró además el despido carente de motivo plausible. -/
  sinMotivoPlausible : Bool
  deriving Repr

/-! ## Topes -/

/-- `n` limitado superiormente por `t`. -/
def topeN (t n : Nat) : Nat := if n ≤ t then n else t

theorem topeN_le (t n : Nat) : topeN t n ≤ t := by
  unfold topeN; split <;> omega

theorem topeN_of_ge {t n : Nat} (h : t ≤ n) : topeN t n = t := by
  unfold topeN; split <;> omega

/-- Fecha de corte del art. 7° transitorio. -/
def fechaCorte7Transitorio : Fecha := ⟨1981, 8, 14⟩

/-- Ingresó antes del 14 de agosto de 1981: sin máximo de 330 días. -/
def sinTopeOnceAnios (d : Despido) : Bool :=
  !(fechaCorte7Transitorio.leq d.fechaIngreso)

/-- Remuneración base con tope de 90 UF (art. 172). -/
def baseCalculo (d : Despido) : Nat := topeN (90 * d.valorUF) d.remuneracion

/-! ## Años de servicio -/

/-- Años completos más uno por una fracción **superior** a seis meses (art. 163 inc. 2). -/
def aniosComputables (meses : Nat) : Nat :=
  meses / 12 + (if 6 < meses % 12 then 1 else 0)

/-! ## Indemnizaciones -/

/-- Indemnización legal por años de servicio (art. 163 inc. 2, con arts. 172 y 7° trans.). -/
def iasLegal (d : Despido) : Nat :=
  if d.mesesServicio < 12 then 0
  else
    baseCalculo d *
      (if sinTopeOnceAnios d then aniosComputables d.mesesServicio
       else topeN 11 (aniosComputables d.mesesServicio))

/-- Indemnización que corresponde: la pactada si es superior a la legal (art. 163 inc. 1). -/
def iasQueCorresponde (d : Despido) : Nat :=
  if d.mesesServicio < 12 then 0
  else if iasLegal d < d.iasPactada then d.iasPactada else iasLegal d

/-- Porcentaje de recargo del art. 168. -/
def porcentajeRecargo (c : Causal) (sinMotivoPlausible : Bool) : Nat :=
  match c with
  | .necesidadesEmpresa => 30
  | .desahucio => 30
  | .art159 _ => 50
  | .sinCausal => 50
  | .art160 n => if sinMotivoPlausible && (n == 1 || n == 5 || n == 6) then 100 else 80

/-- Base sobre la que se calcula el recargo, según la lectura elegida. -/
def baseRecargo (l : LecturaRecargo) (d : Despido) : Nat :=
  match l with
  | .soloLegal => iasLegal d
  | .sobreLaQueCorresponda => iasQueCorresponde d

/-- Recargo del art. 168 (sólo si el despido fue declarado injustificado). -/
def recargo (l : LecturaRecargo) (d : Despido) : Nat :=
  if d.declaradoInjustificado then
    baseRecargo l d * porcentajeRecargo d.causal d.sinMotivoPlausible / 100
  else 0

/-- ¿Procede la indemnización por años de servicio? -/
def procedeIAS (d : Despido) : Bool := d.causal.esArt161 || d.declaradoInjustificado

/-- Indemnización sustitutiva del aviso previo (art. 162 inc. 4, art. 168). -/
def sustitutivaAviso (d : Despido) : Nat :=
  if !d.conAvisoPrevio && procedeIAS d then baseCalculo d else 0

/-- Total a pagar por el término del contrato. -/
def totalIndemnizaciones (l : LecturaRecargo) (d : Despido) : Nat :=
  sustitutivaAviso d + (if procedeIAS d then iasQueCorresponde d else 0) + recargo l d

/-! ## Teoremas generales -/

/-- Una fracción de exactamente seis meses **no** suma un año. -/
theorem fraccion_seis_meses_no_cuenta (a : Nat) : aniosComputables (12 * a + 6) = a := by
  unfold aniosComputables; split <;> omega

/-- Una fracción de siete meses sí suma un año. -/
theorem fraccion_siete_meses_cuenta (a : Nat) : aniosComputables (12 * a + 7) = a + 1 := by
  unfold aniosComputables; split <;> omega

/-- Más meses de servicio nunca reducen los años computables. -/
theorem aniosComputables_monotono {m n : Nat} (h : m ≤ n) :
    aniosComputables m ≤ aniosComputables n := by
  unfold aniosComputables; split <;> split <;> omega

/-- La remuneración base nunca supera las 90 UF. -/
theorem base_tope_90UF (d : Despido) : baseCalculo d ≤ 90 * d.valorUF :=
  topeN_le _ _

/-- Para quienes ingresaron desde el 14-08-1981, la indemnización legal no supera
    11 remuneraciones base (330 días). -/
theorem ias_legal_tope (d : Despido) (h : sinTopeOnceAnios d = false) :
    iasLegal d ≤ 11 * baseCalculo d := by
  unfold iasLegal
  split
  · omega
  · rw [if_neg (show ¬ sinTopeOnceAnios d = true by simp [h])]
    have hx := topeN_le 11 (aniosComputables d.mesesServicio)
    rw [Nat.mul_comm 11]
    exact Nat.mul_le_mul (Nat.le_refl _) hx

/-- Saturación: desde 10 años y 7 meses, la indemnización legal ya no crece. -/
theorem ias_legal_satura (d : Despido) (h : sinTopeOnceAnios d = false)
    (hm : 127 ≤ d.mesesServicio) :
    iasLegal d = 11 * baseCalculo d := by
  have ha : 11 ≤ aniosComputables d.mesesServicio := by
    unfold aniosComputables; split <;> omega
  unfold iasLegal
  rw [if_neg (show ¬ d.mesesServicio < 12 by omega),
      if_neg (show ¬ sinTopeOnceAnios d = true by simp [h]),
      topeN_of_ge ha]
  omega

/-- **Hallazgo:** con menos de un año de servicio no hay recargo, aunque el despido
    sea declarado injustificado y cualquiera sea la causal invocada. -/
theorem sin_recargo_bajo_un_anio (l : LecturaRecargo) (d : Despido)
    (h : d.mesesServicio < 12) : recargo l d = 0 := by
  have h1 : iasLegal d = 0 := by unfold iasLegal; rw [if_pos h]
  have h2 : iasQueCorresponde d = 0 := by unfold iasQueCorresponde; rw [if_pos h]
  unfold recargo
  split
  · cases l <;> simp [baseRecargo, h1, h2]
  · rfl

/-- La indemnización que corresponde nunca es menor que la legal. -/
theorem ias_corresponde_ge_legal (d : Despido) : iasLegal d ≤ iasQueCorresponde d := by
  unfold iasQueCorresponde
  split
  next h => unfold iasLegal; rw [if_pos h]; exact Nat.le_refl 0
  next => split <;> omega

/-- Escala de recargos: invocar falsamente una causal disciplinaria cuesta más que
    aplicar mal las necesidades de la empresa. -/
theorem escala_recargos :
    porcentajeRecargo .necesidadesEmpresa false < porcentajeRecargo .sinCausal false ∧
    porcentajeRecargo .sinCausal false < porcentajeRecargo (.art160 3) false ∧
    porcentajeRecargo (.art160 3) false < porcentajeRecargo (.art160 1) true := by
  decide

/-! ## Ejemplos verificados -/

/-- Despido por necesidades de la empresa, sin aviso, declarado improcedente:
    15 años y 8 meses, remuneración $2.000.000, UF $40.000, ingreso en 2010. -/
def ejemploA : Despido where
  causal := .necesidadesEmpresa
  mesesServicio := 15 * 12 + 8
  remuneracion := 2000000
  valorUF := 40000
  fechaIngreso := ⟨2010, 3, 1⟩
  iasPactada := 0
  conAvisoPrevio := false
  declaradoInjustificado := true
  sinMotivoPlausible := false

-- 16 años computables, pero tope de 11: 11 × $2.000.000.
example : iasLegal ejemploA = 22000000 := by decide
-- Recargo del 30 %.
example : recargo .soloLegal ejemploA = 6600000 := by decide
-- Total: aviso $2.000.000 + IAS $22.000.000 + recargo $6.600.000.
example : totalIndemnizaciones .soloLegal ejemploA = 30600000 := by decide

-- Mismo caso con ingreso en 1980: no rige el tope de 11 años (16 × $2.000.000).
example : iasLegal { ejemploA with fechaIngreso := ⟨1980, 1, 1⟩ } = 32000000 := by decide

-- Remuneración de $5.000.000: la base se limita a 90 UF = $3.600.000.
example : baseCalculo { ejemploA with remuneracion := 5000000 } = 3600000 := by decide

/-- Mismo caso con una indemnización pactada de $30.000.000. -/
def ejemploPactada : Despido := { ejemploA with iasPactada := 30000000 }

-- **La ambigüedad del art. 168 tiene efecto real:** las dos lecturas difieren
-- en $2.400.000 de recargo.
example : recargo .soloLegal ejemploPactada = 6600000 := by decide
example : recargo .sobreLaQueCorresponda ejemploPactada = 9000000 := by decide

-- Con 11 meses de servicio, despido sin causal declarado injustificado:
-- sólo se debe la sustitutiva del aviso.
example : totalIndemnizaciones .sobreLaQueCorresponda
    { ejemploA with mesesServicio := 11, causal := .sinCausal } = 2000000 := by decide

end LeyesChile.Trabajo
