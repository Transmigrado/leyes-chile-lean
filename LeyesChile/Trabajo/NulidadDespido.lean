/-!
# Código del Trabajo, art. 162 — nulidad del despido por cotizaciones impagas ("Ley Bustos")

Texto relevante (resumen, incisos según el texto vigente):
* **Inc. 5.** Para despedir, el empleador debe informar el estado de pago de las
  cotizaciones. Si no las ha pagado íntegramente, el despido **no produce el
  efecto de poner término al contrato**.
* **Inc. 6.** El empleador puede **convalidar** el despido pagando las
  cotizaciones morosas y comunicándolo al trabajador.
* **Inc. 7.** Debe pagar las remuneraciones y prestaciones del contrato entre la
  fecha del despido y la de la comunicación de convalidación. No es exigible
  esta obligación cuando lo adeudado por imposiciones morosas "no exceda de la
  cantidad menor entre el **10 % del total de la deuda previsional** o **2 UTM**",
  y se pague dentro de **15 días hábiles** desde la notificación de la demanda.
* **Inc. 10.** Remite al "lapso a que se refiere el inciso séptimo": la remisión
  es correcta (ese inciso es el del período entre despido y convalidación).

## Hallazgo: la excepción del inc. 7 es vacía en su lectura literal

Si "lo adeudado por imposiciones morosas" y "el total de la deuda previsional"
son la misma cantidad, la condición exige que una deuda sea a lo más el 10 % de
sí misma: sólo se cumple con deuda cero, caso en que el despido ya es válido.
Para que la excepción tenga aplicación, "total de la deuda previsional" debe
leerse como otra base (por ejemplo, el total de cotizaciones devengadas). Se
modelan ambas lecturas.
-/

namespace LeyesChile.Trabajo

-- @fuente codigo-trabajo: 162

/-- ¿Pone término al contrato el despido? (inc. 5): sólo sin cotizaciones morosas. -/
def despidoProduceEfecto (montoMoroso : Nat) : Bool := montoMoroso == 0

/-- Lecturas de la base del 10 % del inc. 7. -/
inductive LecturaBase162 where
  /-- "Total de la deuda previsional" = lo mismo que se adeuda por imposiciones morosas. -/
  | literal
  /-- "Total de la deuda previsional" = otra base mayor (p. ej. cotizaciones devengadas). -/
  | baseDistinta
  deriving Repr, DecidableEq

/-- Base sobre la que se calcula el 10 %. -/
def base162 (l : LecturaBase162) (montoMoroso otraBase : Nat) : Nat :=
  match l with
  | .literal => montoMoroso
  | .baseDistinta => otraBase

/-- ¿Opera la excepción del inc. 7 (no se deben las remuneraciones del período)? -/
def excepcion162 (l : LecturaBase162) (montoMoroso otraBase valorUTM : Nat) (pagoEn15Dias : Bool) : Bool :=
  decide (pagoEn15Dias = true ∧ 10 * montoMoroso ≤ base162 l montoMoroso otraBase
          ∧ montoMoroso ≤ 2 * valorUTM)

/-- **Hallazgo:** en la lectura literal la excepción sólo opera con deuda cero. -/
theorem excepcion_literal_vacia (m b u : Nat) (p : Bool)
    (h : excepcion162 .literal m b u p = true) : m = 0 := by
  have hb : base162 .literal m b = m := rfl
  unfold excepcion162 at h
  obtain ⟨_, h10, _⟩ := of_decide_eq_true h
  rw [hb] at h10
  omega

/-- Con deuda cero el despido ya produce efecto: la excepción literal no tiene
    ningún caso propio. -/
theorem excepcion_literal_sin_casos (m b u : Nat) (p : Bool)
    (h : excepcion162 .literal m b u p = true) : despidoProduceEfecto m = true := by
  have := excepcion_literal_vacia m b u p h
  subst this
  rfl

/-- Con otra base la excepción sí tiene casos: una deuda de $50.000 sobre
    cotizaciones devengadas de $1.000.000, con UTM de $68.000. -/
example : excepcion162 .baseDistinta 50000 1000000 68000 true = true := by decide

/-- En cualquier lectura, la excepción nunca alcanza deudas sobre 2 UTM. -/
theorem excepcion_tope_2utm (l : LecturaBase162) (m b u : Nat) (p : Bool)
    (h : excepcion162 l m b u p = true) : m ≤ 2 * u := by
  unfold excepcion162 at h
  obtain ⟨_, _, h2⟩ := of_decide_eq_true h
  exact h2

/-- La excepción sólo libera del pago de remuneraciones: aun cuando opera, el
    despido con deuda positiva sigue sin producir efecto hasta convalidarse. -/
theorem excepcion_no_valida_despido (m : Nat) (h : 0 < m) : despidoProduceEfecto m = false := by
  unfold despidoProduceEfecto
  cases m with
  | zero => omega
  | succ n => rfl

/-! ## Remuneraciones del período (inc. 7) -/

/-- Remuneraciones adeudadas entre el despido y la convalidación (días corridos). -/
def remuneracionesPeriodo (remMensual dias : Nat) : Nat := remMensual * dias / 30

-- Un trabajador con $1.000.000 cuyo despido se convalida a los seis meses: $6.000.000.
example : remuneracionesPeriodo 1000000 180 = 6000000 := by decide
-- A los dos años: $24.000.000.
example : remuneracionesPeriodo 1000000 720 = 24000000 := by decide

end LeyesChile.Trabajo
