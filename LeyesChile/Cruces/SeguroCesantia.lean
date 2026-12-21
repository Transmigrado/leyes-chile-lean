import LeyesChile.Trabajo.Despido

/-!
# Cruce: seguro de cesantía (Ley 19.728) e indemnización por años de servicio

* **Ley 19.728, art. 13 inc. 1.** Si el contrato termina por las causales del
  art. 161 del Código del Trabajo, el afiliado tiene derecho a la indemnización
  por años de servicio del art. 163.
* **Art. 13 inc. 2.** Se **imputa** a esa indemnización la parte del saldo de la
  Cuenta Individual por Cesantía formada por las cotizaciones **del empleador**
  más su rentabilidad.
* **Art. 13 inc. 3.** Nunca se imputan los aportes del trabajador.
* **Art. 5.** El empleador cotiza 2,4 % (contrato indefinido) o 3 % (plazo fijo u
  obra); el trabajador, 0,6 % (indefinido).

## Ambigüedad modelada

El inc. 1 dice "si el contrato terminare por las causales del art. 161". ¿Basta
con que se invoque esa causal, o debe ser procedente? La Corte Suprema unificó
jurisprudencia: si el despido se declara injustificado, no procede la
imputación. Se modelan ambas lecturas y se prueba que difieren **exactamente**
cuando el despido por el art. 161 es declarado injustificado y hay saldo.

Los fondos de la cuenta individual pertenecen al trabajador en cualquier caso;
la imputación sólo decide si **sustituyen** parte de la indemnización o se
**suman** a ella.
-/

namespace LeyesChile.Trabajo

-- @fuente ley-19728: 5, 13

inductive LecturaArt13 where
  /-- Basta con que se haya invocado el art. 161. -/
  | literal
  /-- Corte Suprema: no procede si el despido se declara injustificado. -/
  | corteSuprema
  deriving Repr, DecidableEq

/-- ¿Procede la imputación del art. 13 inc. 2? -/
def procedeImputacion (l : LecturaArt13) (es161 injustificado : Bool) : Bool :=
  es161 && (match l with
    | .literal => true
    | .corteSuprema => !injustificado)

/-- Monto imputado: el saldo de aportes del empleador, hasta el monto de la indemnización. -/
def imputacion (l : LecturaArt13) (es161 injustificado : Bool) (saldoEmpleador ias : Nat) : Nat :=
  if procedeImputacion l es161 injustificado then
    (if saldoEmpleador ≤ ias then saldoEmpleador else ias)
  else 0

theorem imputacion_no_supera_ias (l : LecturaArt13) (e i : Bool) (s a : Nat) :
    imputacion l e i s a ≤ a := by
  unfold imputacion
  split <;> (try split) <;> omega

/-- Si el despido por el art. 161 es procedente, ambas lecturas coinciden. -/
theorem lecturas_coinciden_si_justificado (e : Bool) (s a : Nat) :
    imputacion .literal e false s a = imputacion .corteSuprema e false s a := by
  cases e <;> rfl

/-- **Las lecturas difieren exactamente cuando el despido por el art. 161 es
    declarado injustificado:** la literal imputa el saldo; la de la Corte, nada. -/
theorem lecturas_difieren_si_injustificado (s a : Nat) :
    imputacion .corteSuprema true true s a = 0 ∧
    imputacion .literal true true s a = (if s ≤ a then s else a) := by
  constructor <;> rfl

/-! ## Efecto en el caso de ejemplo del módulo de despido -/

/-- Lo que paga el empleador por el término, descontada la imputación. -/
def pagoEmpleador (l : LecturaArt13) (lr : LecturaRecargo) (d : Despido) (saldo : Nat) : Nat :=
  totalIndemnizaciones lr d -
    imputacion l d.causal.esArt161 d.declaradoInjustificado saldo (iasQueCorresponde d)

/-- Lo que recibe el trabajador en total: el pago del empleador más el saldo de
    aportes del empleador en su cuenta individual. -/
def totalTrabajador (l : LecturaArt13) (lr : LecturaRecargo) (d : Despido) (saldo : Nat) : Nat :=
  pagoEmpleador l lr d saldo + saldo

/-- `ejemploA` (necesidades de la empresa, 15 años y 8 meses, $2.000.000, declarado
    improcedente) con $3.000.000 de aportes del empleador en la cuenta individual. -/
example : pagoEmpleador .literal .soloLegal ejemploA 3000000 = 27600000 := by decide
example : pagoEmpleador .corteSuprema .soloLegal ejemploA 3000000 = 30600000 := by decide
example : totalTrabajador .literal .soloLegal ejemploA 3000000 = 30600000 := by decide
example : totalTrabajador .corteSuprema .soloLegal ejemploA 3000000 = 33600000 := by decide

/-- El mismo despido, pero procedente: ambas lecturas imputan y el seguro sólo
    sustituye parte de la indemnización (el trabajador recibe lo mismo en total). -/
def ejemploJustificado : Despido := { ejemploA with declaradoInjustificado := false }

example : totalIndemnizaciones .soloLegal ejemploJustificado = 24000000 := by decide
example : pagoEmpleador .literal .soloLegal ejemploJustificado 3000000 = 21000000 := by decide
example : pagoEmpleador .corteSuprema .soloLegal ejemploJustificado 3000000 = 21000000 := by decide
example : totalTrabajador .corteSuprema .soloLegal ejemploJustificado 3000000 = 24000000 := by decide

end LeyesChile.Trabajo
