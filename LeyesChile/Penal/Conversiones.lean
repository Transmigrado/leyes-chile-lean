import LeyesChile.Penal.Penas

/-!
# Código Penal, arts. 25, 46, 49 y 49 ter — conversión de multas y cauciones

* **Art. 25.** Multa: hasta 30 UTM en crímenes, 20 en simples delitos, 4 en faltas,
  "sin perjuicio de que en determinadas infracciones … se contemplen multas de
  cuantía superior". La caución dobla esas cantidades.
* **Art. 46.** Sin fiador, la caución se convierte en reclusión: **un día por cada
  quinto** de UTM, hasta seis meses.
* **Art. 49.** La multa impaga se sustituye, con acuerdo del condenado, por
  servicios en beneficio de la comunidad; sin acuerdo, por reclusión: **un día por
  cada tercio** de UTM, "sin que ella pueda nunca exceder de seis meses".
* **Art. 49 ter.** Servicios: **ocho horas por cada tercio** de UTM, hasta ocho
  horas diarias. No se fija tope.

Unidades: décimas de UTM; seis meses = 180 días.

## Hallazgos

* **Una caución cuesta 5/3 más días de reclusión que una multa del mismo monto.**
  6 UTM de multa son 18 días; 6 UTM de caución, 30 (`caucion_mas_cara`).
* **El tope de seis meses nunca opera para las multas del propio Código:** con el
  máximo del art. 25 (30 UTM) la reclusión llega a 90 días. Para la caución sí:
  60 UTM darían 300 días y quedan en 180 (`tope_solo_en_caucion`).
* **Con multas de leyes especiales, la opción "voluntaria" es más gravosa que la
  forzada.** Una multa de 100 UTM se convierte en 180 días de reclusión (tope) o,
  si el condenado acepta, en 2.400 horas de servicios: 300 jornadas de ocho horas,
  porque los servicios no tienen tope (`servicios_sin_tope`). Desde 60 UTM, los
  servicios exceden en jornadas a la reclusión.
-/

namespace LeyesChile.Penal

-- @fuente codigo-penal: 25, 46, 49, 49-ter

/-- Seis meses, en días. -/
def seisMeses : Nat := 180

/-- Art. 49: días de reclusión por una multa de `d` décimas de UTM (un día por tercio). -/
def reclusionPorMulta (d : Nat) : Nat := min seisMeses (d * 3 / 10)

/-- Art. 46: días de reclusión por una caución de `d` décimas de UTM (un día por quinto). -/
def reclusionPorCaucion (d : Nat) : Nat := min seisMeses (d * 5 / 10)

/-- Art. 49 ter: horas de servicios por una multa de `d` décimas de UTM. -/
def horasServicios (d : Nat) : Nat := d * 3 / 10 * 8

/-- Jornadas de ocho horas (el máximo diario). -/
def jornadasServicios (d : Nat) : Nat := horasServicios d / 8

theorem caucion_mas_cara :
    reclusionPorMulta 60 = 18 ∧ reclusionPorCaucion 60 = 30 := by decide

/-- La caución nunca resulta en menos días que una multa del mismo monto. -/
theorem caucion_no_menor (d : Nat) : reclusionPorMulta d ≤ reclusionPorCaucion d := by
  unfold reclusionPorMulta reclusionPorCaucion; omega

theorem tope_solo_en_caucion :
    reclusionPorMulta 300 = 90 ∧ 300 * 3 / 10 < seisMeses ∧
    600 * 5 / 10 = 300 ∧ reclusionPorCaucion 600 = seisMeses := by decide

/-- Hasta el tope del art. 25, el apremio de la multa nunca alcanza los seis meses. -/
theorem multa_del_codigo_bajo_tope (d : Nat) (h : d ≤ 300) : reclusionPorMulta d = d * 3 / 10 := by
  unfold reclusionPorMulta seisMeses; omega

theorem servicios_sin_tope :
    reclusionPorMulta 1000 = 180 ∧ horasServicios 1000 = 2400 ∧ jornadasServicios 1000 = 300 := by
  decide

/-- Hasta 60 UTM, servicios y reclusión coinciden en jornadas; desde ahí, los servicios exceden. -/
theorem servicios_igual_hasta_60 (d : Nat) (h : d ≤ 600) : jornadasServicios d = reclusionPorMulta d := by
  unfold jornadasServicios horasServicios reclusionPorMulta seisMeses; omega

theorem servicios_exceden_desde_60 (d : Nat) (h : 610 ≤ d) : jornadasServicios d > reclusionPorMulta d := by
  unfold jornadasServicios horasServicios reclusionPorMulta seisMeses; omega

end LeyesChile.Penal
