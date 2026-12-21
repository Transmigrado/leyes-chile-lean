import LeyesChile.Nucleo.Plazos

/-!
# Código del Trabajo, arts. 35 a 39 — descanso dominical y en festivos

* **Art. 36 inc. 1.** El descanso empieza a más tardar a las **21:00** del día
  anterior al domingo o festivo y termina a las **6:00** del día siguiente.
* **Art. 36 inc. 2.** En hoteles, restaurantes, bares y similares, las labores
  del día anterior al descanso terminan a más tardar a las **00:00**; en casos
  justificados pueden extenderse **hasta tres horas**, pagadas con recargo del
  100 %.
* **Art. 36 inc. 3.** "Con todo", el descanso no puede ser inferior a **33 horas
  continuas** desde el término de los servicios.
* **Art. 38.** En las empresas exceptuadas, para los números 2 y 7 (procesos
  continuos y comercio que atiende público), **al menos dos** descansos del mes
  deben caer en domingo.
* **Art. 38 bis.** Los del número 7 tienen además **siete domingos** de descanso
  al año, y hasta tres de ellos pueden cambiarse por sábados.
* **Art. 39.** En lugares apartados se pactan jornadas de hasta **dos semanas**;
  después se otorgan los descansos compensatorios de los domingos y festivos del
  período, **aumentados en uno**.

## Hallazgos

* La ventana general (21:00 a 6:00) mide exactamente 33 horas: los incisos 1 y 3
  coinciden en el régimen general (`ventana_general_33`).
* En hoteles y restaurantes no coinciden: como el trabajo termina a las 00:00 o
  después, las 33 horas llevan el descanso como mínimo hasta las **9:00** del
  día siguiente, y con la extensión máxima hasta las **12:00**. El "6:00" del
  inc. 1 nunca rige para ellos (`hotel_descansa_mas`).
* Toda jornada bisemanal del art. 39 (14 días seguidos) contiene exactamente dos
  domingos, así que da al menos **tres** días compensatorios
  (`bisemanal_al_menos_tres`).
-/

namespace LeyesChile.Trabajo

open LeyesChile

-- @fuente codigo-trabajo: 36, 38, 38-bis, 39

/-! ## Horario del descanso (art. 36)

Las horas se cuentan desde las 00:00 del día anterior al primer día de descanso.
-/

/-- Inicio del descanso general: 21:00 del día anterior. -/
def inicioDescansoGeneral : Nat := 21

/-- Fin del descanso general tras `n` días seguidos de descanso: 6:00 del día siguiente. -/
def finDescansoGeneral (n : Nat) : Nat := 24 * (n + 1) + 6

/-- **La ventana del inc. 1 para un día de descanso mide exactamente 33 horas.** -/
theorem ventana_general_33 : finDescansoGeneral 1 - inicioDescansoGeneral = 33 := by decide

/-- Duración de la ventana general para `n ≥ 1` días seguidos: 24·n + 9 horas. -/
theorem ventana_general (n : Nat) :
    finDescansoGeneral n - inicioDescansoGeneral = 24 * n + 9 := by
  simp only [finDescansoGeneral, inicioDescansoGeneral]
  omega

/-- Fin del descanso de un trabajador de hotel o restaurante que trabaja `e`
    horas después de las 00:00 (0 a 3), con un día de descanso: las 33 horas del
    inc. 3 desde el término de sus servicios. -/
def finDescansoHotel (e : Nat) : Nat := max (finDescansoGeneral 1) (24 + e + 33)

/-- **Hallazgo:** en hoteles y restaurantes el descanso termina al menos tres horas
    después que en el régimen general (9:00 en vez de 6:00), y hasta seis horas
    después con la extensión máxima. -/
theorem hotel_descansa_mas (e : Nat) (h : e ≤ 3) :
    finDescansoGeneral 1 + 3 + e = finDescansoHotel e := by
  simp only [finDescansoHotel, finDescansoGeneral]
  omega

-- Sin extensión: el descanso termina el lunes a las 9:00 (hora 57 = 2·24 + 9).
example : finDescansoHotel 0 = 2 * 24 + 9 := by decide
-- Con la extensión máxima: el lunes a las 12:00.
example : finDescansoHotel 3 = 2 * 24 + 12 := by decide

/-! ## Domingos de descanso en el comercio (arts. 38 y 38 bis) -/

/-- ¿Se aplican los domingos obligatorios? No a contratos de 30 días o menos, a
    jornadas de 20 horas semanales o menos, ni a quienes trabajan sólo fines de
    semana o festivos. -/
def aplicanDomingosObligatorios (diasContrato horasSemanales : Nat) (soloFinDeSemana : Bool) : Bool :=
  decide (30 < diasContrato) && decide (20 < horasSemanales) && !soloFinDeSemana

/-- Domingos mínimos de descanso al año para el comercio (número 7): dos por mes
    más los siete del art. 38 bis, menos los que se cambien por sábados (máximo 3). -/
def domingosDescansoAnio (sabadosPactados : Nat) : Nat :=
  2 * 12 + 7 - min sabadosPactados 3

theorem domingos_comercio_entre_28_y_31 (s : Nat) :
    28 ≤ domingosDescansoAnio s ∧ domingosDescansoAnio s ≤ 31 := by
  simp only [domingosDescansoAnio]
  omega

/-! ## Jornada bisemanal (art. 39) -/

/-- Domingos entre los días `d` y `d + k − 1` (con el día 0 = 1-1-1970, jueves;
    los domingos son los días con resto 3 módulo 7). -/
def domingosEn (d k : Nat) : Nat := (d + k + 3) / 7 - (d + 3) / 7

-- Coincide con `diaSemana`: del lunes 21-12-2026 al domingo 3-1-2027 hay dos domingos.
example : diaSemana (Fecha.dia0 ⟨2026, 12, 27⟩) = 6 := by decide
example : diaSemana (Fecha.dia0 ⟨2027, 1, 3⟩) = 6 := by decide
example : domingosEn (Fecha.dia0 ⟨2026, 12, 21⟩) 14 = 2 := by decide

/-- **Todo período de 14 días seguidos contiene exactamente dos domingos.** -/
theorem catorce_dias_dos_domingos (d : Nat) : domingosEn d 14 = 2 := by
  simp only [domingosEn]
  omega

/-- Días de descanso compensatorio al término de la jornada bisemanal. -/
def compensatoriosBisemanal (domingos festivos : Nat) : Nat := domingos + festivos + 1

/-- **Una jornada bisemanal siempre da al menos tres días de descanso.** -/
theorem bisemanal_al_menos_tres (d festivos : Nat) :
    3 ≤ compensatoriosBisemanal (domingosEn d 14) festivos := by
  rw [catorce_dias_dos_domingos]
  simp only [compensatoriosBisemanal]
  omega

end LeyesChile.Trabajo
