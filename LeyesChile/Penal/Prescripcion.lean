import LeyesChile.Penal.Determinacion

/-!
# Código Penal, arts. 94 a 103 — prescripción de la acción penal y de la pena

* **Art. 94.** La acción penal prescribe en 15 años (crímenes con pena perpetua),
  10 años (demás crímenes), 5 años (simples delitos) y 6 meses (faltas).
* **Art. 96.** La prescripción se **interrumpe** (se pierde el tiempo) si el
  imputado comete otro crimen o simple delito, y se **suspende** desde que el
  procedimiento se dirige contra él; "pero si se paraliza su prosecución por tres
  años o se termina sin condenarle, continúa la prescripción como si no se
  hubiere interrumpido".
* **Art. 100.** Mientras el responsable está fuera del país, cada dos días de
  ausencia cuentan como uno.
* **Art. 103 (media prescripción).** Si el responsable se presenta o es habido
  cuando ya transcurrió la mitad del plazo, el tribunal debe considerar dos o más
  atenuantes muy calificadas y ninguna agravante.

La clase de delito (crimen, simple delito, falta) depende de la pena (art. 3 y
escala del art. 21): penas mayores, crimen; menores, simple delito; prisión,
falta. Unidad: días, con años de 365 y meses de 30.

## Hallazgos

* **Un marco que cruza dos clases de pena tiene dos plazos.** Presidio menor en su
  grado máximo a presidio mayor en su grado mínimo (3 años y 1 día a 10 años) es
  crimen si se mira el máximo (10 años de prescripción) y simple delito si se mira
  el mínimo (5 años). El art. 94 no dice cuál (`marco_mixto_dos_plazos`).
* **La paralización de tres años opera hacia atrás.** Si el procedimiento se
  paraliza tres años, la prescripción "continúa como si no se hubiere
  interrumpido": el tiempo de suspensión vuelve a contar. En un simple delito con
  procedimiento iniciado al año y paralizado al segundo, la acción no está
  prescrita el día anterior a cumplirse los tres años de paralización y lo está al
  día siguiente: el tiempo computado salta de 1 a 5 años en un día
  (`salto_por_paralizacion`).
* **La media prescripción cambia la pena de golpe.** Para presidio menor en su
  grado medio, presentarse un día antes de la mitad del plazo deja un piso de
  541 días; un día después, de 41 días (`media_prescripcion_piso`).
-/

namespace LeyesChile.Penal

-- @fuente codigo-penal: 94, 96, 100, 103

inductive Clase where
  | crimenPerpetuo
  | crimen
  | simpleDelito
  | falta
  deriving Repr, DecidableEq

def plazoAccion : Clase → Nat
  | .crimenPerpetuo => 15 * anio
  | .crimen => 10 * anio
  | .simpleDelito => 5 * anio
  | .falta => 6 * 30

/-- Clase de pena de un grado de la escala n.º 1 (1 y 2 perpetuos; 3 a 5 mayores;
    6 a 8 menores; 9 a 11 prisión). -/
def claseDeGrado (g : Nat) : Clase :=
  if g ≤ 2 then .crimenPerpetuo else if g ≤ 5 then .crimen else if g ≤ 8 then .simpleDelito else .falta

/-- ¿Qué grado del marco define la clase del delito? -/
inductive LecturaClase where
  | porMaximo
  | porMinimo
  deriving Repr, DecidableEq

def claseDeMarco (l : LecturaClase) (leve grave : Nat) : Clase :=
  claseDeGrado (if l = .porMaximo then grave else leve)

/-- **Hallazgo:** el marco de presidio menor máximo a mayor mínimo (grados 6 a 5) tiene
    dos plazos de prescripción posibles. -/
theorem marco_mixto_dos_plazos :
    plazoAccion (claseDeMarco .porMaximo 6 5) = 10 * anio ∧
    plazoAccion (claseDeMarco .porMinimo 6 5) = 5 * anio := by decide

/-- En marcos de una sola clase las lecturas coinciden. -/
example : claseDeMarco .porMaximo 7 6 = claseDeMarco .porMinimo 7 6 := by decide

/-! ## Tiempo computado (arts. 96 y 100) -/

/-- Días computados al día `t` (desde la comisión): `inicioProc` es el día en que el
    procedimiento se dirige contra el imputado y `paralizadoDesde` el día desde el
    que está paralizado. -/
def computado (t : Nat) (inicioProc paralizadoDesde : Option Nat) : Nat :=
  match inicioProc with
  | none => t
  | some p =>
    if t ≤ p then t
    else match paralizadoDesde with
      | some q => if q + 3 * anio ≤ t then t else p
      | none => p

def prescrita (c : Clase) (t : Nat) (inicioProc paralizadoDesde : Option Nat) : Bool :=
  decide (plazoAccion c ≤ computado t inicioProc paralizadoDesde)

/-- **Hallazgo:** el tiempo computado salta de 1 a 5 años en un día. -/
theorem salto_por_paralizacion :
    computado (5 * anio - 1) (some anio) (some (2 * anio)) = anio ∧
    computado (5 * anio) (some anio) (some (2 * anio)) = 5 * anio ∧
    prescrita .simpleDelito (5 * anio - 1) (some anio) (some (2 * anio)) = false ∧
    prescrita .simpleDelito (5 * anio) (some anio) (some (2 * anio)) = true := by decide

/-- Sin procedimiento, el tiempo computado es el tiempo transcurrido. -/
theorem sin_procedimiento (t : Nat) : computado t none none = t := rfl

/-- Días que cuentan para la prescripción: los de presencia más la mitad de los de
    ausencia del país (art. 100). -/
def diasEfectivos (presencia ausencia : Nat) : Nat := presencia + ausencia / 2

theorem ausencia_duplica_plazo (c : Clase) :
    diasEfectivos 0 (2 * plazoAccion c) = plazoAccion c := by
  simp [diasEfectivos]

/-! ## Media prescripción (art. 103) -/

/-- ¿Se presentó o fue habido habiendo transcurrido la mitad del plazo? -/
def mediaPrescripcion (c : Clase) (t : Nat) : Bool :=
  decide (plazoAccion c ≤ 2 * t ∧ t < plazoAccion c)

/-- Piso de la pena según el día en que el responsable se presenta: con media
    prescripción se aplican dos atenuantes muy calificadas. -/
def pisoAlPresentarse (leve grave t : Nat) : Option Nat :=
  let c := claseDeMarco .porMaximo leve grave
  piso .literal leve grave (if mediaPrescripcion c t then 2 else 0) 0

/-- **Hallazgo:** para presidio menor en su grado medio (simple delito, 5 años),
    presentarse un día antes o después de la mitad cambia el piso de 541 a 41 días. -/
theorem media_prescripcion_piso :
    pisoAlPresentarse 7 7 (5 * anio / 2 - 1) = some 541 ∧
    pisoAlPresentarse 7 7 (5 * anio / 2 + 1) = some 41 := by decide

end LeyesChile.Penal
