import LeyesChile.Penal.Prescripcion

/-!
# Ley 20.084 — responsabilidad penal adolescente

* **Art. 3.** Se aplica a quienes, al inicio de la ejecución, sean "mayores de
  catorce y menores de dieciocho años".
* **Art. 5.** Prescripción de la acción y de la pena: 2 años; crímenes, 5 años;
  faltas, 6 meses (salvo los delitos sexuales contra menores que enumera).
* **Art. 18.** La internación en régimen cerrado no puede exceder de 5 años "si el
  infractor tuviere menos de dieciséis años, o de diez años si tuviere más de esa
  edad", ni ser inferior a 1 año. La libertad asistida especial con internación
  parcial dura entre 6 meses y 5 años.
* **Art. 21.** La pena de base parte un grado bajo el mínimo del marco legal.
* **Art. 23.** Las penas posibles dependen de la extensión de la pena calculada:
  más de 5 años, 3 años y 1 día a 5 años, 541 días a 3 años, 61 a 540 días, 1 a 60.

## Hallazgos

* **"Menos de dieciséis" y "más de esa edad" dejan fuera los dieciséis.** Si "más de
  dieciséis años" se lee en años cumplidos, quien tiene dieciséis años cumplidos no
  está en ninguno de los dos casos del art. 18 y su internación no tiene tope legal.
  La lectura que sí cubre a todos es la que el propio art. 3 necesita para incluir a
  quien acaba de cumplir catorce: "mayor de N" = N años cumplidos o más
  (`dieciseis_sin_tope_en_lectura_estricta`, `art3_exige_lectura_inclusiva`).
* **Para faltas, la ley adolescente no acorta la prescripción:** 6 meses, igual que
  para adultos. En simples delitos baja de 5 años a 2; en crímenes, de 10 a 5
  (`prescripcion_adolescente`).
* **La sanción puede durar más que la pena calculada.** En el tramo de 61 a 540
  días procede la libertad asistida especial con internación parcial, cuyo mínimo
  legal es 6 meses: para una pena calculada de 61 a 179 días, la sanción mínima
  posible por esa vía supera la extensión de la pena (`internacion_parcial_excede`).
-/

namespace LeyesChile.Penal.Adolescentes

open LeyesChile.Penal

-- @fuente ley-20084: 3, 5, 18, 21, 23

/-- Dos maneras de leer "mayor de N años" / "más de N años". -/
inductive LecturaEdad where
  | estricta   -- edad cumplida > N
  | inclusiva  -- edad cumplida ≥ N (cumplió N)
  deriving Repr, DecidableEq

def masDe : LecturaEdad → Nat → Nat → Bool
  | .estricta, edad, n => edad > n
  | .inclusiva, edad, n => edad ≥ n

/-- Art. 3: ámbito de aplicación según edad cumplida. -/
def esAdolescente (l : LecturaEdad) (edad : Nat) : Bool := masDe l edad 14 && edad < 18

/-- Art. 18: tope de la internación en régimen cerrado (`none` = ningún caso aplica). -/
def topeInternacion (l : LecturaEdad) (edad : Nat) : Option Nat :=
  if edad < 16 then some (5 * anio)
  else if masDe l edad 16 then some (10 * anio)
  else none

theorem dieciseis_sin_tope_en_lectura_estricta :
    topeInternacion .estricta 16 = none ∧ topeInternacion .inclusiva 16 = some (10 * anio) := by
  decide

/-- La lectura estricta deja fuera de la ley a quien tiene catorce años cumplidos:
    sólo la inclusiva hace que la ley cubra de los 14 a los 17. -/
theorem art3_exige_lectura_inclusiva :
    esAdolescente .estricta 14 = false ∧
    [14, 15, 16, 17].all (esAdolescente .inclusiva) = true := by decide

/-- Con la lectura inclusiva, toda edad adolescente tiene tope. -/
theorem inclusiva_siempre_con_tope :
    [14, 15, 16, 17].all (fun e => (topeInternacion .inclusiva e).isSome) = true := by decide

/-- Art. 5 (regla general). -/
def plazoAdolescente : Clase → Nat
  | .crimenPerpetuo => 5 * anio
  | .crimen => 5 * anio
  | .simpleDelito => 2 * anio
  | .falta => 6 * 30

theorem prescripcion_adolescente :
    plazoAdolescente .falta = plazoAccion .falta ∧
    plazoAdolescente .simpleDelito < plazoAccion .simpleDelito ∧
    plazoAdolescente .crimen * 2 = plazoAccion .crimen := by decide

/-- Nunca más largo que para un adulto. -/
theorem prescripcion_no_mayor (c : Clase) : plazoAdolescente c ≤ plazoAccion c := by
  cases c <;> decide

inductive Sancion where
  | internacionCerrada
  | internacionParcial      -- libertad asistida especial con internación parcial
  | libertadAsistidaEspecial
  | libertadAsistida
  | serviciosComunidad
  | reparacion
  | amonestacion
  deriving Repr, DecidableEq

/-- Art. 23: sanciones posibles según la extensión (en días) de la pena calculada. -/
def sancionesPosibles (dias : Nat) : List Sancion :=
  if dias > 5 * anio then [.internacionCerrada]
  else if dias > 3 * anio then [.internacionCerrada, .internacionParcial, .libertadAsistidaEspecial]
  else if dias ≥ 541 then [.internacionParcial, .libertadAsistidaEspecial, .libertadAsistida, .serviciosComunidad]
  else if dias ≥ 61 then [.internacionParcial, .libertadAsistidaEspecial, .libertadAsistida, .serviciosComunidad, .reparacion]
  else [.serviciosComunidad, .reparacion, .amonestacion]

/-- Art. 18: duración mínima legal de las sanciones privativas. -/
def minimoLegal : Sancion → Nat
  | .internacionCerrada => anio
  | .internacionParcial => 6 * 30
  | _ => 0

/-- Pena calculada en la que una sanción procede y, sin embargo, su mínimo legal la excede. -/
def excede (dias : Nat) (s : Sancion) : Bool :=
  (sancionesPosibles dias).contains s && minimoLegal s > dias

theorem internacion_parcial_excede :
    excede 61 .internacionParcial = true ∧ excede 179 .internacionParcial = true ∧
    excede 180 .internacionParcial = false := by decide

/-- La internación en régimen cerrado nunca tiene ese problema: sólo procede sobre 3 años. -/
theorem internacion_cerrada_no_excede :
    (List.range (11 * anio)).all (fun d => !excede d .internacionCerrada) = true := by
  native_decide

/-- Los tramos cubren toda pena: siempre hay al menos una sanción posible. -/
theorem tramos_sin_huecos :
    (List.range (11 * anio)).all (fun d => !(sancionesPosibles (d + 1)).isEmpty) = true := by
  native_decide

end LeyesChile.Penal.Adolescentes
