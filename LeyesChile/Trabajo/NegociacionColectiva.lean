/-!
# Código del Trabajo, Libro IV — plazos de la negociación colectiva reglada

Los plazos del Libro IV son de días corridos (art. 312). Los días se cuentan como
números: `V` es el último día de vigencia del instrumento colectivo y `P` el día
de presentación del proyecto.

* **Art. 324.** Los instrumentos colectivos duran **entre dos y tres años**. Si
  hubo huelga, el nuevo contrato rige desde su suscripción, pero su duración se
  cuenta desde el día siguiente al vencimiento del anterior.
* **Art. 333.** Con instrumento vigente, el proyecto se presenta entre **60 y 45
  días** antes de su término; si se presenta antes, se entiende presentado 60 días
  antes.
* **Art. 335.** El empleador responde dentro de **10 días**, prorrogables de común
  acuerdo hasta por **10 días** más.
* **Art. 337.** Sin respuesta oportuna, multa. "Llegado el vigésimo día de
  presentado el proyecto ... sin que el empleador le haya dado respuesta, se
  entenderá que lo acepta, salvo que las partes hayan acordado la prórroga ..., en
  cuyo caso la sanción operará a partir del día siguiente al vencimiento de la
  prórroga."
* **Art. 348.** Con instrumento vigente, la huelga se vota dentro de sus **últimos
  cinco días**.
* **Art. 350.** Aprobada, la huelga se hace efectiva el **quinto día** siguiente.

## Hallazgos

* **Art. 337: con prórroga, la aceptación tácita puede no existir.** Si "la
  sanción" es la aceptación tácita, opera el día 21 (con prórroga completa). Si es
  sólo la multa, el texto excluye la aceptación del día 20 y no pone otra en su
  lugar: con prórroga, el silencio del empleador nunca vale aceptación
  (`lecturas_337`).
* **Art. 324: un contrato colectivo puede regir menos de dos años.** Su duración
  mínima se cuenta desde el vencimiento del anterior, pero si hubo huelga sólo
  rige desde que se firma. Con una huelga de 30 días, un contrato de duración
  mínima rige 700 días (`vigencia_efectiva_menor_que_duracion_minima`).
* **La huelga siempre empieza después de vencido el instrumento:** votada en la
  ventana del art. 348 y efectiva cinco días después, cae entre el día V+1 y el
  V+5 (`huelga_despues_del_vencimiento`).
-/

namespace LeyesChile.Trabajo

-- @fuente codigo-trabajo: 324, 333, 335, 337, 348, 350

/-! ## Presentación del proyecto (art. 333) -/

/-- Día en que se entiende presentado un proyecto entregado el día `p`. -/
def presentacionEfectiva (V p : Nat) : Nat := max p (V - 60)

/-- ¿Se presentó a tiempo (no después de 45 días antes del término)? -/
def presentacionOportuna (V p : Nat) : Bool := decide (p + 45 ≤ V)

theorem presentacion_temprana_se_corre (V p : Nat) (h : p + 60 ≤ V) :
    presentacionEfectiva V p = V - 60 := by
  simp only [presentacionEfectiva]
  omega

/-! ## Respuesta y aceptación tácita (arts. 335 y 337) -/

/-- Lecturas de "la sanción" del art. 337 cuando hubo prórroga. -/
inductive Lectura337 where
  /-- La sanción es la aceptación tácita, que se corre al día siguiente de la prórroga. -/
  | aceptacion
  /-- La sanción es sólo la multa; la aceptación del día 20 queda excluida. -/
  | soloMulta
  deriving Repr, DecidableEq

/-- Día (desde la presentación) en que el silencio del empleador vale aceptación,
    si lo hay. `prorroga` son los días de prórroga acordados (0 a 10). -/
def diaAceptacionTacita (l : Lectura337) (prorroga : Nat) : Option Nat :=
  if prorroga = 0 then some 20
  else match l with
    | .aceptacion => some (10 + min prorroga 10 + 1)
    | .soloMulta => none

/-- Último día para responder. -/
def plazoRespuesta (prorroga : Nat) : Nat := 10 + min prorroga 10

/-- **Hallazgo:** con prórroga las lecturas divergen; en una no hay aceptación tácita. -/
theorem lecturas_337 :
    diaAceptacionTacita .aceptacion 10 = some 21 ∧ diaAceptacionTacita .soloMulta 10 = none ∧
    diaAceptacionTacita .aceptacion 0 = diaAceptacionTacita .soloMulta 0 := by decide

/-- Sin prórroga, entre el día 11 y el 19 el empleador está en mora (multa) pero
    todavía puede responder sin que haya aceptación. -/
theorem ventana_de_mora : plazoRespuesta 0 + 9 < 20 ∧ diaAceptacionTacita .aceptacion 0 = some 20 := by
  decide

/-- Con prórroga corta, la aceptación tácita puede llegar antes del día 20 en una
    lectura (prórroga de 3 días: día 14). -/
example : diaAceptacionTacita .aceptacion 3 = some 14 := by decide

/-! ## Huelga (arts. 348 y 350) -/

/-- ¿Está el día `d` dentro de los últimos cinco días de vigencia? -/
def ventanaVotacion (V d : Nat) : Bool := decide (V ≤ d + 4 ∧ d ≤ V)

/-- Día en que se hace efectiva la huelga aprobada el día `d`. -/
def inicioHuelga (d : Nat) : Nat := d + 5

/-- **La huelga siempre empieza después del vencimiento, a lo más cinco días después.** -/
theorem huelga_despues_del_vencimiento (V d : Nat) (h : ventanaVotacion V d = true) :
    V < inicioHuelga d ∧ inicioHuelga d ≤ V + 5 := by
  simp only [ventanaVotacion, decide_eq_true_eq] at h
  simp only [inicioHuelga]
  omega

/-! ## Duración y vigencia (art. 324) -/

/-- Días de vigencia efectiva de un contrato colectivo cuya duración (en días) se
    cuenta desde el vencimiento del anterior, firmado `atraso` días después. -/
def vigenciaEfectiva (duracion atraso : Nat) : Nat := duracion - atraso

def dosAnios : Nat := 730

/-- **Hallazgo:** con huelga, un contrato de duración mínima rige menos de dos años. -/
theorem vigencia_efectiva_menor_que_duracion_minima :
    vigenciaEfectiva dosAnios 30 = 700 ∧ vigenciaEfectiva dosAnios 30 < dosAnios := by decide

theorem vigencia_menor_si_hubo_atraso (dur a : Nat) (h : 0 < a) (hd : a ≤ dur) :
    vigenciaEfectiva dur a < dur := by
  simp only [vigenciaEfectiva]
  omega

end LeyesChile.Trabajo
