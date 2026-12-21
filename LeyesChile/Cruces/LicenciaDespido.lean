import LeyesChile.Trabajo.Terminacion

/-!
# Cruce: licencia médica, accidente del trabajo, invalidez y despido

* **Art. 161 inc. final.** Las causales del art. 161 (necesidades de la empresa y
  desahucio) no pueden invocarse respecto de trabajadores con licencia por
  enfermedad común, accidente del trabajo o enfermedad profesional.
* **Art. 161 bis.** La invalidez no es justa causa de término. Quien sea separado
  por ese motivo tiene derecho a la indemnización del art. 163 con el incremento
  de la letra b) del art. 168 (**50 %**).
* **Art. 174.** Con fuero, el juez sólo puede autorizar el despido por el art. 159
  n.º 4 y 5 y el art. 160.

## Hallazgos

* **La licencia protege menos que el fuero.** Toda causal que el juez puede
  autorizar con fuero también puede invocarse durante una licencia, pero no al
  revés: durante una licencia el empleador puede invocar el caso fortuito (art.
  159 n.º 6) sin autorización de nadie (`licencia_protege_menos_que_fuero`).
* **La licencia no impide que termine un contrato a plazo.** El vencimiento del
  plazo (art. 159 n.º 4) sigue operando: un accidente del trabajo no prolonga el
  contrato.
* **El despido por invalidez se sanciona más que el despido económico
  injustificado y menos que el disciplinario.** El incremento del art. 161 bis
  (50 %) queda entre el 30 % del art. 161 y el 80 % del art. 160
  (`invalidez_entre_161_y_160`).
-/

namespace LeyesChile.Cruces

open LeyesChile.Trabajo

-- @fuente codigo-trabajo: 161, 161-bis, 174

/-- Causales que el empleador puede invocar durante una licencia (art. 161 inc. final). -/
def invocableConLicencia : Causal → Bool
  | .necesidadesEmpresa => false
  | .desahucio => false
  | _ => true

/-- Causales de despido (excluye mutuo acuerdo, renuncia y muerte, art. 159 n.º 1 a 3). -/
def causalesDeDespido : List Causal :=
  [.necesidadesEmpresa, .desahucio, .art159 4, .art159 5, .art159 6,
   .art160 1, .art160 2, .art160 3, .art160 4, .art160 5, .art160 6, .art160 7]

/-- **Hallazgo:** lo que el juez puede autorizar con fuero es invocable con licencia,
    pero el caso fortuito es invocable con licencia y no con fuero. -/
theorem licencia_protege_menos_que_fuero :
    causalesDeDespido.all (fun c => !autorizablePorJuez c || invocableConLicencia c) = true ∧
    invocableConLicencia (.art159 6) = true ∧ autorizablePorJuez (.art159 6) = false := by
  decide

/-- El vencimiento del plazo sigue operando durante una licencia. -/
example : invocableConLicencia (.art159 4) = true := by decide

/-- Incremento del art. 161 bis: el de la letra b) del art. 168. -/
def incrementoInvalidez : Nat := porcentajeRecargo (.art159 0) false

/-- **Hallazgo:** el incremento por invalidez queda entre el del 161 y el del 160. -/
theorem invalidez_entre_161_y_160 :
    porcentajeRecargo .necesidadesEmpresa false < incrementoInvalidez ∧
    incrementoInvalidez < porcentajeRecargo (.art160 7) false := by decide

example : incrementoInvalidez = 50 := by decide

end LeyesChile.Cruces
