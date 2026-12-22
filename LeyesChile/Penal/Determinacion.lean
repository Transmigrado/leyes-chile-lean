import LeyesChile.Penal.Penas

/-!
# Código Penal, arts. 67, 68 y 68 bis — determinación de la pena por circunstancias

Se modela la escala n.º 1 (presidio, reclusión y prisión): un **marco penal** es
un tramo de grados de esa escala, del grado más leve `leve` al más grave `grave`
(con la numeración del art. 59: 11 es la prisión en su grado mínimo y 3 el
presidio mayor en su grado máximo).

* **Art. 67 (un grado):** sin circunstancias, todo el grado. Con una atenuante,
  la mitad inferior; con una agravante, la superior. Con dos o más atenuantes,
  "podrá" bajar uno o dos grados. Con dos o más agravantes, "puede aplicar la
  pena superior en un grado".
* **Art. 68 (dos o más grados):** sin circunstancias, todo el marco. Con una
  atenuante no se aplica el grado máximo; con una agravante, no el mínimo. Con
  dos o más atenuantes, "podrá" bajar uno, dos o tres grados desde el mínimo. Con
  dos o más agravantes, "podrá imponer la inmediatamente superior en grado".
* **Art. 68 bis:** una sola atenuante muy calificada permite bajar un grado.
* Si concurren atenuantes y agravantes, el tribunal las **compensa
  racionalmente**: es una valoración y queda fuera del modelo.

`rango` devuelve los días mínimo y máximo que puede imponer el tribunal.

## Hallazgos

* **Una pena más grave puede terminar en menos días.** Con dos atenuantes, un
  marco de presidio menor en sus grados medio a máximo (art. 68) puede bajar hasta
  21 días de prisión; el marco más leve de presidio menor en su grado medio
  (art. 67) sólo hasta 41 días, porque el art. 68 permite bajar tres grados y el
  art. 67 dos (`marco_mas_grave_piso_menor`).
* **Leído literalmente, tener dos agravantes puede dejar una pena menor que tener
  una.** Con una agravante, los arts. 67 y 68 excluyen la parte baja del marco;
  con dos o más sólo dicen que el tribunal "puede" subir un grado, sin excluir
  nada. En la lectura literal el piso con dos agravantes es menor que con una;
  en la sistemática, no (`dos_agravantes_piso_literal`, `lecturas_agravantes`).
* **Asimetría:** las atenuantes pueden bajar hasta tres grados; las agravantes
  sólo subir uno.
* **Ninguna combinación sin compensación saca la pena de la escala** en los marcos
  de la escala n.º 1 entre los grados 3 y 8 (`rango_dentro_de_la_escala`).
-/

namespace LeyesChile.Penal

-- @fuente codigo-penal: 67, 68, 68-bis

/-- Tramo en días del grado `g` (3 a 11) de la escala n.º 1. Fuera de ese rango se
    satura en los extremos. -/
def tramoGrado (g : Nat) : Tramo :=
  escala1Temporal.getD (11 - min 11 (max 3 g)) ⟨0, 0⟩

/-- Mitad inferior y superior de un grado (art. 67). -/
def mitadInferior (t : Tramo) : Tramo := ⟨t.desde, t.desde + t.dias / 2 - 1⟩
def mitadSuperior (t : Tramo) : Tramo := ⟨t.desde + t.dias / 2, t.hasta⟩

/-- Lectura de "dos o más agravantes": ¿se mantiene la exclusión de la parte baja
    que el mismo artículo impone con una sola agravante? -/
inductive LecturaAgravantes where
  /-- Sólo lo que dice el texto: puede subir un grado; no excluye nada. -/
  | literal
  /-- Con dos agravantes, al menos lo que se exige con una. -/
  | sistematica
  deriving Repr, DecidableEq

/-- Días mínimo y máximo que puede imponer el tribunal. `leve` ≥ `grave`.
    `none` si hay atenuantes y agravantes (compensación racional). -/
def rango (l : LecturaAgravantes) (leve grave atenuantes agravantes : Nat) (muyCalificada : Bool) :
    Option (Nat × Nat) :=
  if 0 < atenuantes ∧ 0 < agravantes then none
  else if leve = grave then
    -- Art. 67: un solo grado.
    let t := tramoGrado leve
    if muyCalificada && atenuantes == 1 then some ((tramoGrado (leve + 1)).desde, t.hasta)
    else match atenuantes, agravantes with
    | 0, 0 => some (t.desde, t.hasta)
    | 1, 0 => some ((mitadInferior t).desde, (mitadInferior t).hasta)
    | 0, 1 => some ((mitadSuperior t).desde, (mitadSuperior t).hasta)
    | 0, _ => some (if l = .literal then t.desde else (mitadSuperior t).desde, (tramoGrado (grave - 1)).hasta)
    | _, _ => some ((tramoGrado (leve + 2)).desde, t.hasta)
  else
    -- Art. 68: dos o más grados.
    if muyCalificada && atenuantes == 1 then some ((tramoGrado (leve + 1)).desde, (tramoGrado grave).hasta)
    else match atenuantes, agravantes with
    | 0, 0 => some ((tramoGrado leve).desde, (tramoGrado grave).hasta)
    | 1, 0 => some ((tramoGrado leve).desde, (tramoGrado (grave + 1)).hasta)
    | 0, 1 => some ((tramoGrado (leve - 1)).desde, (tramoGrado grave).hasta)
    | 0, _ => some (if l = .literal then (tramoGrado leve).desde else (tramoGrado (leve - 1)).desde,
                    (tramoGrado (grave - 1)).hasta)
    | _, _ => some ((tramoGrado (leve + 3)).desde, (tramoGrado grave).hasta)

/-- Piso (días mínimos) que puede imponer el tribunal. -/
def piso (l : LecturaAgravantes) (leve grave a g : Nat) : Option Nat :=
  (rango l leve grave a g false).map (·.1)

-- Presidio menor en su grado medio (grado 7), sin circunstancias: 541 días a 3 años.
example : rango .literal 7 7 0 0 false = some (541, 3 * anio) := by decide

/-- **Hallazgo:** con dos atenuantes, el marco más grave (presidio menor medio a
    máximo, art. 68) puede bajar a 21 días; el más leve (presidio menor medio,
    art. 67), sólo a 41. -/
theorem marco_mas_grave_piso_menor :
    piso .literal 7 6 2 0 = some 21 ∧ piso .literal 7 7 2 0 = some 41 := by decide

/-- **Hallazgo:** en la lectura literal, dos agravantes dejan un piso menor que una. -/
theorem dos_agravantes_piso_literal :
    piso .literal 7 6 0 1 = some (3 * anio + 1) ∧ piso .literal 7 6 0 2 = some 541 ∧
    piso .literal 7 7 0 1 = some 818 ∧ piso .literal 7 7 0 2 = some 541 := by decide

/-- En la lectura sistemática el piso nunca baja al pasar de una a dos agravantes. -/
theorem lecturas_agravantes :
    piso .sistematica 7 6 0 2 = piso .sistematica 7 6 0 1 ∧
    piso .sistematica 7 7 0 2 = piso .sistematica 7 7 0 1 := by decide

/-- Una atenuante muy calificada (art. 68 bis) baja un grado; dos atenuantes comunes,
    hasta dos (art. 67) o tres (art. 68). -/
example : piso .literal 7 7 1 0 = some 541 ∧
    (rango .literal 7 7 1 0 true).map (·.1) = some 61 := by decide

/-- Marcos de la escala n.º 1 entre los grados 3 y 8 (para que bajar tres grados no
    salga de la escala). -/
def marcos : List (Nat × Nat) :=
  ((List.range 6).map (· + 3)).foldr (fun leve acc =>
    ((List.range 6).map (· + 3)).filter (· ≤ leve) |>.map (fun grave => (leve, grave)) |> (· ++ acc)) []

/-- **Ninguna combinación sin compensación saca la pena de la escala n.º 1**, y el
    piso nunca supera al techo. -/
theorem rango_dentro_de_la_escala :
    marcos.all (fun (lv, gr) =>
      [(0, 0), (1, 0), (2, 0), (3, 0), (0, 1), (0, 2), (0, 3)].all (fun (a, g) =>
        [LecturaAgravantes.literal, .sistematica].all (fun l =>
          match rango l lv gr a g false with
          | some (p, t) => decide (1 ≤ p ∧ p ≤ t ∧ t ≤ 20 * anio)
          | none => false))) = true := by native_decide

end LeyesChile.Penal
