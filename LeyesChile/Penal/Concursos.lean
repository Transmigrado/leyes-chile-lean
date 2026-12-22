import LeyesChile.Penal.Determinacion

/-!
# Concursos de delitos: Código Penal, arts. 74 y 75, y Código Procesal Penal, art. 351

* **CP art. 74 (concurso real).** A quien comete dos o más delitos se le imponen
  todas las penas: se suman.
* **CP art. 75 (concurso ideal y medial).** Si un solo hecho constituye dos o más
  delitos, o uno es medio necesario del otro, "solo se impondrá la pena mayor
  asignada al delito más grave".
* **CPP art. 351 (reiteración de delitos de una misma especie).** Se impone la pena
  del delito más grave aumentada en uno o dos grados, salvo que aplicar el art. 74
  dé una pena menor.

Cada delito se describe por su marco en la escala n.º 1 (grados `leve` a
`grave`). Se compara el piso de cada régimen, sin circunstancias modificatorias.
"Pena mayor asignada" se lee como el grado más alto del marco.

## Hallazgos

* **Un solo hecho puede castigarse más que dos hechos separados.** Dos delitos con
  marco de presidio menor en cualquiera de sus grados (61 días a 5 años) tienen un
  piso de 122 días si son hechos distintos (art. 74) y de 3 años y 1 día si son un
  solo hecho (art. 75), porque el art. 75 obliga al grado más alto del marco
  (`ideal_peor_que_real`). A diferencia del art. 351 del Código Procesal Penal, el
  art. 75 no permite volver al art. 74 si este fuera más favorable.
* **En la reiteración, la regla más favorable cambia con el número de delitos.**
  Para delitos con pena de presidio menor en su grado mínimo, sumar las penas
  (art. 74) es más favorable hasta 8 delitos; desde 9, lo es aumentar un grado
  (art. 351) (`cruce_reiteracion`). La cláusula de favorabilidad del art. 351
  garantiza que el resultado nunca es peor que ninguno de los dos regímenes.
-/

namespace LeyesChile.Penal

-- @fuente codigo-penal: 74, 75
-- @fuente codigo-procesal-penal: 351

structure Delito where
  leve : Nat
  grave : Nat
  deriving Repr, DecidableEq

def Delito.piso (d : Delito) : Nat := (tramoGrado d.leve).desde

/-- Delito más grave: el de grado superior más alto (número menor). -/
def masGrave (ds : List Delito) : Option Delito :=
  ds.foldl (fun acc d => match acc with
    | none => some d
    | some m => if d.grave < m.grave || (d.grave == m.grave && d.leve < m.leve) then some d else some m) none

/-- Piso del concurso real (art. 74): suma de los pisos. -/
def pisoReal (ds : List Delito) : Nat := (ds.map Delito.piso).foldl (· + ·) 0

/-- Piso del concurso ideal (art. 75): el grado más alto del marco del delito más grave. -/
def pisoIdeal (ds : List Delito) : Option Nat := (masGrave ds).map (fun d => (tramoGrado d.grave).desde)

/-- Piso de la reiteración (CPP art. 351), aumentando un grado, con la cláusula de
    favorabilidad respecto del art. 74. -/
def pisoReiteracion (ds : List Delito) : Option Nat :=
  (masGrave ds).map (fun d => min ((tramoGrado (d.leve - 1)).desde) (pisoReal ds))

def presidioMenor : Delito := ⟨8, 6⟩
def presidioMenorMinimo : Delito := ⟨8, 8⟩

/-- **Hallazgo:** un solo hecho con dos delitos (art. 75) tiene un piso mayor que dos
    hechos separados (art. 74). -/
theorem ideal_peor_que_real :
    pisoReal [presidioMenor, presidioMenor] = 122 ∧
    pisoIdeal [presidioMenor, presidioMenor] = some (3 * anio + 1) := by decide

/-- Con marcos de un solo grado el concurso ideal sí es más favorable. -/
example : pisoIdeal [presidioMenorMinimo, presidioMenorMinimo] = some 61 ∧
    pisoReal [presidioMenorMinimo, presidioMenorMinimo] = 122 := by decide

/-- `n` delitos iguales de presidio menor en su grado mínimo. -/
def reiterados (n : Nat) : List Delito := List.replicate n presidioMenorMinimo

/-- **Hallazgo:** sumar penas es más favorable hasta 8 delitos; desde 9, aumentar un grado. -/
theorem cruce_reiteracion :
    (List.range 8).all (fun i => decide (pisoReal (reiterados (i + 1)) < (tramoGrado 7).desde)) = true ∧
    (List.range 12).all (fun i => decide ((tramoGrado 7).desde < pisoReal (reiterados (i + 9)))) = true := by
  decide

/-- La cláusula de favorabilidad: la reiteración nunca deja un piso mayor que el del
    art. 74 ni que el del aumento de grado. -/
theorem reiteracion_favorable (ds : List Delito) (d : Delito) (h : masGrave ds = some d) :
    pisoReiteracion ds = some (min ((tramoGrado (d.leve - 1)).desde) (pisoReal ds)) := by
  simp [pisoReiteracion, h]

end LeyesChile.Penal
