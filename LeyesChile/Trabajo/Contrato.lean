/-!
# Código del Trabajo, arts. 7 a 12 y 27 — el contrato individual

* **Art. 7.** Contrato de trabajo: servicios personales **bajo dependencia y
  subordinación**, a cambio de una remuneración.
* **Art. 8.** Toda prestación de servicios en esos términos **hace presumir** el
  contrato. No dan origen a contrato los oficios ejecutados directamente al
  público, los servicios discontinuos o esporádicos a domicilio, ni la **práctica
  profesional**.
* **Art. 9.** El contrato debe escriturarse dentro de **15 días** desde la
  incorporación, o **5 días** si es por obra o de duración inferior a 30 días.
* **Art. 10.** Estipulaciones mínimas: lugar y fecha; individualización de las
  partes; naturaleza y lugar de los servicios; remuneración; jornada; plazo.
* **Art. 12.** El empleador puede mover la hora de ingreso **hasta 60 minutos**,
  con 30 días de aviso.
* **Art. 27.** Madres y padres de niños de hasta 12 años pueden **anticipar o
  retrasar hasta una hora** el comienzo de sus labores.

## Hallazgos

* **La práctica profesional nunca es contrato de trabajo, aun con subordinación:**
  la exclusión del art. 8 prevalece sobre la presunción (`practica_nunca_contrato`).
* **Contratos de menos de 5 días pueden terminar antes de que venza el plazo para
  escriturarlos**: durante toda su vigencia el empleador no está en mora
  (`escrituracion_puede_vencer_despues`).
* **Arts. 12 y 27 combinados:** el empleador puede correr la hora de ingreso 60
  minutos y el trabajador con hijos otros 60 en sentido contrario; la hora real
  puede quedar a 2 horas de la pactada (`desplazamiento_maximo`).
* **Validador de contratos:** dada la lista de estipulaciones de un contrato,
  Lean entrega las que faltan según el art. 10.
-/

namespace LeyesChile.Trabajo

-- @fuente codigo-trabajo: 7, 8, 9, 10, 12, 27

/-! ## Existencia del contrato (arts. 7 y 8) -/

structure Prestacion where
  serviciosPersonales : Bool
  subordinacion : Bool
  remunerada : Bool
  oficioAlPublico : Bool
  esporadicaADomicilio : Bool
  practicaProfesional : Bool
  deriving Repr, DecidableEq

def excluidaPorArt8 (p : Prestacion) : Bool :=
  p.oficioAlPublico || p.esporadicaADomicilio || p.practicaProfesional

/-- ¿Se presume (art. 8) contrato de trabajo? -/
def presumeContrato (p : Prestacion) : Bool :=
  p.serviciosPersonales && p.subordinacion && !excluidaPorArt8 p

theorem practica_nunca_contrato (p : Prestacion) (h : p.practicaProfesional = true) :
    presumeContrato p = false := by
  simp [presumeContrato, excluidaPorArt8, h]

/-- La remuneración no es condición de la presunción: basta la subordinación. -/
example : presumeContrato ⟨true, true, false, false, false, false⟩ = true := by decide

/-! ## Escrituración (art. 9) -/

/-- Días para escriturar el contrato. -/
def plazoEscrituracion (porObra : Bool) (duracionDias : Option Nat) : Nat :=
  if porObra || (match duracionDias with | some d => d < 30 | none => false) then 5 else 15

theorem escrituracion_puede_vencer_despues (d : Nat) (h : d < 5) :
    d < plazoEscrituracion false (some d) := by
  have h30 : d < 30 := by omega
  simp [plazoEscrituracion, h30, h]

example : plazoEscrituracion false (some 29) = 5 ∧ plazoEscrituracion false (some 30) = 15 := by decide

/-! ## Estipulaciones mínimas (art. 10) -/

inductive Estipulacion where
  | lugarYFecha
  | individualizacionPartes
  | naturalezaYLugarServicios
  | remuneracion
  | jornada
  | plazo
  deriving Repr, DecidableEq

def estipulacionesMinimas : List Estipulacion :=
  [.lugarYFecha, .individualizacionPartes, .naturalezaYLugarServicios, .remuneracion,
   .jornada, .plazo]

/-- Estipulaciones que faltan en un contrato. -/
def faltantes (contrato : List Estipulacion) : List Estipulacion :=
  estipulacionesMinimas.filter (fun e => !contrato.contains e)

example : faltantes [.lugarYFecha, .individualizacionPartes, .remuneracion] =
    [.naturalezaYLugarServicios, .jornada, .plazo] := by decide

theorem completo_sin_faltantes : faltantes estipulacionesMinimas = [] := by decide

/-! ## Hora de ingreso (arts. 12 y 27) -/

/-- Desplazamiento máximo, en minutos, de la hora de ingreso respecto de la pactada. -/
def desplazamientoMaximo (cuidaHijoMenor12 : Bool) : Nat :=
  60 + (if cuidaHijoMenor12 then 60 else 0)

theorem desplazamiento_maximo :
    desplazamientoMaximo true = 120 ∧ desplazamientoMaximo false = 60 := by decide

end LeyesChile.Trabajo
