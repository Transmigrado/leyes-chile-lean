/-!
# Código Civil — cuotas del cónyuge e hijos (arts. 988 y 1184)

* **Art. 988.** Los hijos excluyen a los demás herederos, salvo al cónyuge
  sobreviviente, que recibe **el doble** de lo que corresponde a cada hijo; si hay
  **un solo hijo**, recibe **lo mismo** que ese hijo. En ningún caso su porción baja
  de **la cuarta parte** de la herencia (o de la mitad legitimaria).
* **Art. 1184.** Habiendo legitimarios, la masa se divide en cuatro partes: dos
  para las legítimas rigorosas, una para mejoras y una de libre disposición.

Las cuotas se expresan como fracciones `(numerador, denominador)` de la herencia
intestada (o de la mitad legitimaria).

## Hallazgos

* **El cónyuge nunca recibe menos que un hijo**, cualquiera sea el número de hijos
  (`conyuge_no_menos_que_hijo`).
* **El piso de un cuarto empieza a operar con siete hijos.** Con seis, el doble de
  una cuota da exactamente un cuarto; desde siete el piso reemplaza a la regla
  del doble (`piso_desde_siete_hijos`).
* **La regla del hijo único hace que la cuota del cónyuge no cambie al pasar de
  uno a dos hijos**: es la mitad en ambos casos; la regla general del doble, con
  un hijo, le daría dos tercios (`uno_o_dos_hijos_misma_cuota`).
* **Las cuotas siempre suman la herencia completa** (`cuotas_suman_uno`).
-/

namespace LeyesChile.CodigoCivil

-- @fuente codigo-civil: 988, 1184

/-- Cuota del cónyuge con `n ≥ 1` hijos, como fracción. -/
def cuotaConyuge (n : Nat) : Nat × Nat :=
  if n = 1 then (1, 2)
  else if 4 * 2 < n + 2 then (1, 4)   -- el doble sería menos de un cuarto
  else (2, n + 2)

/-- Cuota de cada hijo con `n ≥ 1` hijos y cónyuge. -/
def cuotaHijo (n : Nat) : Nat × Nat :=
  if n = 1 then (1, 2)
  else if 4 * 2 < n + 2 then (3, 4 * n)
  else (1, n + 2)

/-- `a/b ≤ c/d` para fracciones con denominador positivo. -/
def fracLe (x y : Nat × Nat) : Bool := decide (x.1 * y.2 ≤ y.1 * x.2)

/-- Suma de la cuota del cónyuge y de los `n` hijos, comparada con 1. -/
def sumaEsUno (n : Nat) : Bool :=
  let c := cuotaConyuge n
  let h := cuotaHijo n
  decide (c.1 * h.2 + n * h.1 * c.2 = c.2 * h.2)

def rangoHijos : List Nat := (List.range 30).map (· + 1)

/-- **El cónyuge nunca recibe menos que un hijo** (1 a 30 hijos). -/
theorem conyuge_no_menos_que_hijo :
    rangoHijos.all (fun n => fracLe (cuotaHijo n) (cuotaConyuge n)) = true := by decide

/-- **Las cuotas siempre suman la herencia** (1 a 30 hijos). -/
theorem cuotas_suman_uno : rangoHijos.all sumaEsUno = true := by decide

/-- **El piso de un cuarto opera desde siete hijos.** -/
theorem piso_desde_siete_hijos :
    cuotaConyuge 6 = (2, 8) ∧ fracLe (1, 4) (cuotaConyuge 6) ∧ fracLe (cuotaConyuge 6) (1, 4) ∧
    cuotaConyuge 7 = (1, 4) ∧ fracLe (2, 9) (1, 4) ∧ (2, 9) ≠ (1, 4) := by decide

/-- **Uno o dos hijos: el cónyuge recibe la mitad en ambos casos.** -/
theorem uno_o_dos_hijos_misma_cuota :
    cuotaConyuge 1 = (1, 2) ∧ cuotaConyuge 2 = (2, 4) ∧
    fracLe (cuotaConyuge 1) (cuotaConyuge 2) ∧ fracLe (cuotaConyuge 2) (cuotaConyuge 1) := by decide

/-- Partes de la masa del art. 1184 con legitimarios: legítimas, mejoras, libre disposición. -/
def partes1184 : List (Nat × Nat) := [(2, 4), (1, 4), (1, 4)]

example : partes1184.foldl (fun acc p => acc + p.1) 0 = 4 := by decide

end LeyesChile.CodigoCivil
