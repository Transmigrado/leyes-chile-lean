import LeyesChile.Nucleo.Plazos

/-!
# Código Procesal Penal — plazos

* **Art. 14.** Todos los días son hábiles y los feriados no suspenden los plazos;
  pero si un plazo de días vence en feriado, se amplía hasta el día siguiente que
  no sea feriado.
* **Art. 248.** Cerrada la investigación, el fiscal tiene 10 días para acusar,
  pedir sobreseimiento o comunicar que no perseverará.
* **Art. 281.** La audiencia de juicio oral debe fijarse "no antes de quince ni
  después de sesenta días" desde la notificación del auto de apertura.
* **Art. 372.** El recurso de nulidad se interpone dentro de 15 días; si el juicio
  duró más de 5 días, se suma un día por cada dos de exceso, sin superar 30.

## Hallazgos

* **Los primeros días de exceso no suman nada y el tope llega rápido.** Un juicio de
  6 días da los mismos 15 días que uno de 5; desde los 35 días de juicio, el plazo
  queda fijo en 30, por largo que sea el juicio (`nulidad_escalones`,
  `nulidad_tope`).
* **El plazo penal puede vencer en sábado:** el art. 14 sólo corre el vencimiento
  si cae en feriado (domingo o festivo). Una sentencia notificada el jueves 10 de
  diciembre de 2026 tiene plazo de nulidad hasta el sábado 26 (el 25 es feriado),
  mientras que en el calendario administrativo ese mismo plazo pasaría al lunes 28
  (`nulidad_vence_en_sabado`).
-/

namespace LeyesChile.Penal

-- @fuente codigo-procesal-penal: 14, 248, 281, 372

/-- Art. 14: vencimiento de un plazo de días corridos. -/
def vencePenal (fer : List Nat) (inicio dias : Nat) : Nat :=
  let v := inicio + dias
  if esHabil .judicial fer v then v else siguienteHabil .judicial fer v 30

/-- Art. 372: días para interponer el recurso de nulidad según la duración del juicio. -/
def plazoNulidad (duracionJuicio : Nat) : Nat :=
  min 30 (15 + (duracionJuicio - 5) / 2)

theorem nulidad_escalones :
    plazoNulidad 5 = 15 ∧ plazoNulidad 6 = 15 ∧ plazoNulidad 7 = 16 ∧ plazoNulidad 34 = 29 := by
  decide

/-- Desde 35 días de juicio, el plazo ya no crece. -/
theorem nulidad_tope (d : Nat) (h : 35 ≤ d) : plazoNulidad d = 30 := by
  unfold plazoNulidad; omega

/-- El plazo nunca baja al alargarse el juicio. -/
theorem nulidad_monotona (a b : Nat) (h : a ≤ b) : plazoNulidad a ≤ plazoNulidad b := by
  unfold plazoNulidad; omega

def feriadosDic2026 : List Nat := [Fecha.dia0 ⟨2026, 12, 8⟩, Fecha.dia0 ⟨2026, 12, 25⟩]

theorem nulidad_vence_en_sabado :
    vencePenal feriadosDic2026 (Fecha.dia0 ⟨2026, 12, 10⟩) 15 = Fecha.dia0 ⟨2026, 12, 26⟩ ∧
    diaSemana (Fecha.dia0 ⟨2026, 12, 26⟩) = 5 ∧
    (let v := Fecha.dia0 ⟨2026, 12, 25⟩;
     siguienteHabil .administrativo feriadosDic2026 v 30) = Fecha.dia0 ⟨2026, 12, 28⟩ := by
  decide

/-- Art. 281: ventana de la audiencia de juicio oral. -/
def audienciaValida (notificacion audiencia : Nat) : Bool :=
  notificacion + 15 ≤ audiencia && audiencia ≤ notificacion + 60

/-- La ventana del art. 281 tiene 46 fechas posibles. -/
theorem ventana_281 : (List.range 100).countP (audienciaValida 0) = 46 := by decide

end LeyesChile.Penal
