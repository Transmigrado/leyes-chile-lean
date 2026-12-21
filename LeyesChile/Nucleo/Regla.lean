/-!
# Núcleo: reglas derrotables

El derecho no es lógica clásica: una norma especial *desplaza* a la general
(lex specialis), una posterior a una anterior (lex posterior) y una de mayor
jerarquía a una de menor (lex superior). Si modelamos cada artículo como un
axioma independiente, aparecen contradicciones que no existen en el sistema
jurídico real.

Por eso cada norma se modela como una `Regla`:
* `aplica`     — el supuesto de hecho (¿cuándo se activa?),
* `conclusion` — la consecuencia jurídica,
* `prioridad`  — su peso frente a otras reglas en conflicto.

Sobre una lista de reglas definimos mecánicamente:
* **laguna**    — ninguna regla se pronuncia sobre el caso;
* **antinomia** — entre las reglas de máxima prioridad hay conclusiones distintas;
* **resolver**  — la consecuencia que el sistema asigna al caso.

Todo es computable (`Bool`), de modo que Lean puede verificar casos concretos
con `decide` y recorrer dominios acotados de forma exhaustiva.
-/

namespace LeyesChile

/-- Una regla jurídica derrotable sobre casos de tipo `α` con conclusiones de tipo `β`. -/
structure Regla (α β : Type) where
  /-- Fuente normativa, p. ej. "CT art. 159 n°4 inc. 1". -/
  fuente : String
  /-- Supuesto de hecho. -/
  aplica : α → Bool
  /-- Consecuencia jurídica. -/
  conclusion : α → β
  /-- Mayor número = mayor peso (especialidad, posterioridad, jerarquía). -/
  prioridad : Nat

namespace Regla

variable {α β : Type}

/-- Reglas cuyo supuesto de hecho se cumple en el caso `c`. -/
def aplicables (rs : List (Regla α β)) (c : α) : List (Regla α β) :=
  rs.filter (fun r => r.aplica c)

/-- Prioridad máxima dentro de una lista de reglas. -/
def prioridadMax (rs : List (Regla α β)) : Nat :=
  rs.foldl (fun m r => max m r.prioridad) 0

/-- Reglas aplicables que no han sido desplazadas por otra de mayor prioridad. -/
def ganadoras (rs : List (Regla α β)) (c : α) : List (Regla α β) :=
  let xs := aplicables rs c
  xs.filter (fun r => r.prioridad == prioridadMax xs)

/-- Laguna: ninguna regla del sistema se pronuncia sobre el caso. -/
def laguna (rs : List (Regla α β)) (c : α) : Bool :=
  (aplicables rs c).isEmpty

/-- Antinomia: dos reglas no desplazadas asignan consecuencias distintas al mismo caso. -/
def antinomia [DecidableEq β] (rs : List (Regla α β)) (c : α) : Bool :=
  let gs := ganadoras rs c
  gs.any (fun r₁ => gs.any (fun r₂ => decide (r₁.conclusion c ≠ r₂.conclusion c)))

/-- Consecuencia que el sistema asigna al caso (`none` si hay laguna). -/
def resolver (rs : List (Regla α β)) (c : α) : Option β :=
  (ganadoras rs c).head?.map (fun r => r.conclusion c)

/-- Verificación exhaustiva: `p` vale para todo caso de la lista `casos`. -/
def paraTodo (casos : List α) (p : α → Bool) : Bool :=
  casos.all p

end Regla

end LeyesChile
