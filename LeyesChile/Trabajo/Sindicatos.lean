/-!
# Código del Trabajo — constitución de sindicatos, directores y horas sindicales

* **Art. 227 inc. 1.** En empresas de **más de 50** trabajadores: mínimo **25**
  que representen al menos el **10 %**.
* **Inc. 2.** Si no hay sindicato vigente, basta con **8**, "debiendo completarse
  el quórum exigido en el inciso anterior" en **un año**; si no, caduca la
  personalidad jurídica.
* **Inc. 3.** En empresas de **50 o menos**: **8** que representen al menos el
  **50 %** (si el total es impar, sobre el par inmediatamente anterior). "En las
  empresas donde no exista sindicato, será aplicable lo dispuesto en el inciso
  anterior."
* **Inc. 5.** **250** o más trabajadores pueden constituir sindicato cualquiera
  sea el porcentaje.
* **Art. 235.** Directores con fuero y permisos: 1 (menos de 25 afiliados), 3
  (25 a 249), 5 (250 a 999), 7 (1.000 a 2.999), 9 (3.000 o más).
* **Art. 249.** Horas de trabajo sindical: al menos **6** semanales por director,
  u **8** en organizaciones de 250 o más trabajadores.

## Hallazgo: un quórum inalcanzable (art. 227)

La remisión en cadena del inc. 3 al inc. 2, y del inc. 2 al inc. 1, hace que en
una empresa de 50 o menos trabajadores sin sindicato, el sindicato constituido
con 8 deba alcanzar en un año 25 afiliados y el 10 %. En empresas de menos de 25
trabajadores eso es imposible y el sindicato **siempre** caduca
(`literal_extingue_menores_de_25`). La lectura armónica (completar el quórum del
propio inc. 3) no tiene ese efecto. Se modelan ambas.
-/

namespace LeyesChile.Trabajo

-- @fuente codigo-trabajo: 227, 235, 249

/-! ## Quórum de constitución (art. 227) -/

/-- Quórum del inc. 1: 25 trabajadores y el 10 %. -/
def quorumInc1 (total afiliados : Nat) : Bool :=
  decide (25 ≤ afiliados ∧ total ≤ 10 * afiliados)

/-- Base del 50 % del inc. 3: si el total es impar, el par anterior. -/
def baseMitad (total : Nat) : Nat := if total % 2 = 1 then total - 1 else total

/-- Quórum del inc. 3: 8 trabajadores y el 50 %. -/
def quorumInc3 (total afiliados : Nat) : Bool :=
  decide (8 ≤ afiliados ∧ baseMitad total ≤ 2 * afiliados)

/-- Quórum para constituir según el tamaño de la empresa (sin régimen especial). -/
def puedeConstituir (total afiliados : Nat) : Bool :=
  decide (250 ≤ afiliados) || (if total ≤ 50 then quorumInc3 total afiliados else quorumInc1 total afiliados)

/-- Ninguna empresa de menos de 8 trabajadores puede tener sindicato de empresa. -/
theorem sin_sindicato_bajo_8 (total af : Nat) (h : total < 8) (haf : af ≤ total) :
    puedeConstituir total af = false := by
  unfold puedeConstituir quorumInc3
  rw [if_pos (by omega)]
  simp only [Bool.or_eq_false_iff, decide_eq_false_iff_not]
  omega

-- En una empresa de 10 trabajadores hacen falta 8 (el 80 %), no 5.
example : puedeConstituir 10 7 = false := by decide
example : puedeConstituir 10 8 = true := by decide

/-- Lecturas del quórum que debe completarse en un año (empresas de 50 o menos sin sindicato). -/
inductive Lectura227 where
  /-- La cadena de remisiones lleva al inc. 1: 25 trabajadores y el 10 %. -/
  | literal
  /-- Basta con el quórum propio de las empresas pequeñas (inc. 3). -/
  | armonica
  deriving Repr, DecidableEq

/-- ¿Sobrevive al año el sindicato constituido con 8 en una empresa de 50 o menos? -/
def sobreviveAlAnio (l : Lectura227) (total afiliados : Nat) : Bool :=
  match l with
  | .literal => quorumInc1 total afiliados
  | .armonica => quorumInc3 total afiliados

/-- **Hallazgo:** con la lectura literal, en empresas de menos de 25 trabajadores el
    sindicato siempre caduca al año, cualquiera sea el número de afiliados. -/
theorem literal_extingue_menores_de_25 (total af : Nat) (h : total < 25) (haf : af ≤ total) :
    sobreviveAlAnio .literal total af = false := by
  simp only [sobreviveAlAnio, quorumInc1]
  exact decide_eq_false (by omega)

-- Empresa de 20 trabajadores con 15 afiliados: caduca en la lectura literal, sobrevive en la armónica.
example : sobreviveAlAnio .literal 20 15 = false := by decide
example : sobreviveAlAnio .armonica 20 15 = true := by decide

/-! ## Directores con fuero (art. 235) y horas sindicales (art. 249) -/

/-- Directores con fuero y permisos según el número de afiliados (sin el aumento regional). -/
def directoresConFuero (afiliados : Nat) : Nat :=
  if afiliados < 25 then 1
  else if afiliados < 250 then 3
  else if afiliados < 1000 then 5
  else if afiliados < 3000 then 7
  else 9

/-- Más afiliados nunca significan menos directores con fuero. -/
theorem directores_monotono {a b : Nat} (h : a ≤ b) :
    directoresConFuero a ≤ directoresConFuero b := by
  unfold directoresConFuero
  repeat' split
  all_goals omega

/-- Horas mínimas semanales de trabajo sindical por director. -/
def horasSindicalesDirector (afiliados : Nat) : Nat := if 250 ≤ afiliados then 8 else 6

/-- Horas sindicales semanales mínimas del directorio con fuero. -/
def horasSindicalesDirectorio (afiliados : Nat) : Nat :=
  directoresConFuero afiliados * horasSindicalesDirector afiliados

-- Al pasar de 249 a 250 afiliados las horas del directorio saltan de 18 a 40.
example : horasSindicalesDirectorio 249 = 18 := by decide
example : horasSindicalesDirectorio 250 = 40 := by decide

end LeyesChile.Trabajo
