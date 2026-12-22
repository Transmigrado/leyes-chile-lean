import LeyesChile.Penal.Penas

/-!
# Ley 18.216 — conversión y revocación de las penas sustitutivas

* **Art. 9.** Reclusión parcial: ocho horas continuas por cada día de pena.
* **Art. 7.** La reclusión parcial es de 56 horas semanales.
* **Art. 12.** Servicios en beneficio de la comunidad: **40 horas por cada 30 días**
  de pena, en proporción.
* **Art. 26.** Revocada una sustitutiva, se cumple el saldo de la pena "abonándose
  … el tiempo de ejecución de dicha pena sustitutiva de forma **proporcional** a la
  duración de ambas".
* **Art. 31.** Revocados los servicios, "se abonará al tiempo de reclusión **un día
  por cada ocho horas** efectivamente trabajadas".

## Hallazgos

* **La reclusión parcial dura lo mismo que la pena:** 8 horas por día a 56 horas
  semanales son 7 días de pena por semana (`reclusion_parcial_un_dia_por_dia`).
* **Los servicios se pagan a 40 horas por 30 días, pero se abonan a 8 horas por día.**
  Con la regla especial del art. 31, cada hora trabajada vale seis veces menos al
  revocarse que lo que valía al imponerse. Una pena de 300 días se convierte en 400
  horas; si se revoca con 399 horas cumplidas, el abono es de 49 días y quedan 251
  por cumplir. Con la regla proporcional del art. 26 el abono sería de 299 días
  (`abono_servicios_desigual`).
* **El saldo nunca baja de cinco sextos de la pena mientras no se completen las
  horas:** con el art. 31, el abono máximo antes de terminar es menos de 1/6 de la
  pena (`saldo_minimo_tras_revocacion`).
-/

namespace LeyesChile.Penal

-- @fuente ley-18216: 7, 9, 12, 26, 31

/-- Art. 12: horas de servicios por una pena de `dias`. -/
def horasPorPena (dias : Nat) : Nat := dias * 40 / 30

/-- Art. 31: días abonados por `horas` trabajadas al revocarse los servicios. -/
def abonoArt31 (horas : Nat) : Nat := horas / 8

/-- Art. 26: abono proporcional a la duración de ambas penas. -/
def abonoProporcional (dias horasTotales horas : Nat) : Nat := dias * horas / horasTotales

/-- Art. 9 y 7: semanas que dura una reclusión parcial de `dias`. -/
def semanasReclusionParcial (dias : Nat) : Nat := dias * 8 / 56

theorem reclusion_parcial_un_dia_por_dia (s : Nat) : semanasReclusionParcial (7 * s) = s := by
  unfold semanasReclusionParcial; omega

theorem abono_servicios_desigual :
    horasPorPena 300 = 400 ∧ abonoArt31 399 = 49 ∧ 300 - abonoArt31 399 = 251 ∧
    abonoProporcional 300 400 399 = 299 := by decide

/-- Con el art. 31, el abono antes de completar las horas es menor que 1/6 de la pena
    (para penas que son múltiplo de 3 días, donde la conversión del art. 12 es exacta). -/
theorem saldo_minimo_tras_revocacion (k h : Nat) (hh : h < horasPorPena (3 * k)) :
    6 * abonoArt31 h < 3 * k := by
  unfold horasPorPena abonoArt31 at *; omega

end LeyesChile.Penal
