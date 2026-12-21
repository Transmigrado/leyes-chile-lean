import LeyesChile.Trabajo.Jornada

/-!
# Código del Trabajo — horas extraordinarias (arts. 31, 32) y teletrabajo (152 quáter J)

* **Art. 31.** Hasta **2** horas extraordinarias por día.
* **Art. 32.** Pactos por escrito, de vigencia no superior a **tres meses**,
  renovables. Recargo del **50 %**. Pueden compensarse con feriado: **una hora y
  media** de feriado por hora extraordinaria, con un tope de **cinco días
  hábiles** adicionales al año.
* **Art. 28.** Jornada ordinaria diaria de hasta **10** horas.
* **Art. 34.** Al menos **media hora** de colación, que no se cuenta como trabajada.
* **Art. 152 quáter J.** Quien teletrabaja distribuyendo libremente su jornada
  tiene derecho a una desconexión de **al menos doce horas continuas** en un
  período de veinticuatro horas.

## Hallazgos

* **El día del teletrabajador no alcanza.** 10 horas ordinarias + 2
  extraordinarias + media hora de colación + 12 de desconexión suman 24,5 horas.
  En un día de jornada ordinaria máxima, la desconexión deja como máximo 1,5
  horas extraordinarias, no 2 (`teletrabajo_no_cabe`, `extra_efectiva_teletrabajo`).
* **La Ley de 40 horas reduce el canje de horas extraordinarias por feriado.** El
  tope del art. 32 está en días, y un día vale lo que la jornada diaria. Con 45
  horas en 5 días (9 diarias) el tope equivale a 30 horas extraordinarias; con
  40 horas (8 diarias), a 26 horas y 40 minutos (`tope_canje_baja_con_40_horas`).
-/

namespace LeyesChile.Trabajo

open LeyesChile

-- @fuente codigo-trabajo: 31, 32, 34, 152-quater-j

/-! Todo se mide en minutos. -/

def minutosDia : Nat := 24 * 60
def ordinariaDiariaMax : Nat := 10 * 60
def extraDiariaMax : Nat := 2 * 60
def colacionMin : Nat := 30
def desconexionMin : Nat := 12 * 60

/-- **Hallazgo:** los máximos de jornada y horas extraordinarias, la colación y la
    desconexión no caben en un mismo día. -/
theorem teletrabajo_no_cabe :
    ordinariaDiariaMax + extraDiariaMax + colacionMin + desconexionMin = minutosDia + 30 := by decide

/-- Minutos extraordinarios que un teletrabajador puede hacer en un día con
    `ordinaria` minutos de jornada ordinaria, respetando colación y desconexión. -/
def extraEfectivaTeletrabajo (ordinaria : Nat) : Nat :=
  min extraDiariaMax (minutosDia - desconexionMin - colacionMin - ordinaria)

theorem extra_efectiva_teletrabajo : extraEfectivaTeletrabajo ordinariaDiariaMax = 90 := by decide

/-- La desconexión sólo recorta horas extraordinarias en días de más de 9,5 horas ordinarias. -/
theorem desconexion_solo_recorta_dias_largos (o : Nat) (h : o ≤ 9 * 60 + 30) :
    extraEfectivaTeletrabajo o = extraDiariaMax := by
  simp only [extraEfectivaTeletrabajo, extraDiariaMax, minutosDia, desconexionMin, colacionMin]
  omega

/-! ## Recargo y canje por feriado (art. 32) -/

/-- Valor de las horas extraordinarias con el recargo del 50 %. -/
def pagoHorasExtra (valorHora minutos : Nat) : Nat := valorHora * minutos * 3 / (2 * 60)

/-- Minutos de feriado que se obtienen por `m` minutos extraordinarios: 1,5 por cada uno. -/
def feriadoPorExtra (m : Nat) : Nat := m * 3 / 2

/-- Tope anual del canje, en minutos de feriado: cinco días hábiles de la jornada diaria. -/
def topeCanjeMinutos (minutosJornadaDiaria : Nat) : Nat := 5 * minutosJornadaDiaria

/-- Máximo de minutos extraordinarios que pueden canjearse por feriado en el año. -/
def extraCanjeableAnual (minutosJornadaDiaria : Nat) : Nat :=
  topeCanjeMinutos minutosJornadaDiaria * 2 / 3

/-- Jornada diaria (en minutos) con la jornada semanal de la fecha `k` en 5 días. -/
def jornadaDiariaCincoDias (k : Nat) : Nat := jornadaSemanalClave k * 60 / 5

/-- **Hallazgo:** el tope del canje baja de 30 horas (45 semanales) a 26 h 40 min (40 semanales). -/
theorem tope_canje_baja_con_40_horas :
    extraCanjeableAnual (jornadaDiariaCincoDias 20240101) = 30 * 60 ∧
    extraCanjeableAnual (jornadaDiariaCincoDias 20280426) = 26 * 60 + 40 := by decide

/-- El canje nunca puede crecer al reducirse la jornada. -/
theorem canje_monotono {a b : Nat} (h : a ≤ b) : extraCanjeableAnual a ≤ extraCanjeableAnual b := by
  simp only [extraCanjeableAnual, topeCanjeMinutos]
  omega

end LeyesChile.Trabajo
