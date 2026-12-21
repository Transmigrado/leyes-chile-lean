/-!
# Núcleo: vigencia temporal

Una norma rige entre una fecha de entrada en vigencia y, eventualmente,
una fecha de derogación. Las reformas se modelan como versiones de una
misma regla con vigencias distintas.
-/

namespace LeyesChile

/-- Fecha calendario simplificada (sin validar meses/días). -/
structure Fecha where
  anio : Nat
  mes : Nat
  dia : Nat
  deriving Repr, DecidableEq

namespace Fecha

/-- Clave numérica que respeta el orden cronológico (aaaammdd). -/
def clave (f : Fecha) : Nat := f.anio * 10000 + f.mes * 100 + f.dia

/-- `a` es anterior o igual a `b`. -/
def leq (a b : Fecha) : Bool := decide (a.clave ≤ b.clave)

end Fecha

/-- Período de vigencia de una norma. `hasta = none` significa vigente sin término. -/
structure Vigencia where
  desde : Fecha
  hasta : Option Fecha := none
  deriving Repr

/-- ¿Rige la norma en la fecha `f`? -/
def Vigencia.rige (v : Vigencia) (f : Fecha) : Bool :=
  v.desde.leq f &&
    (match v.hasta with
     | none => true
     | some h => f.leq h)

end LeyesChile
