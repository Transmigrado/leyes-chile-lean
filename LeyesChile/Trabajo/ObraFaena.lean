/-!
# Código del Trabajo — contrato por obra o faena (Ley 21.122)

Texto relevante (resumen):
* **Art. 10 bis.** Contrato por obra o faena: termina con la obra; las etapas de
  una misma obra no pueden ser objeto de contratos sucesivos (si lo son, el
  contrato es indefinido).
* **Art. 159 n.º 5.** Causal de término: conclusión del trabajo o servicio.
* **Art. 163 inc. 3.** Si el contrato estuvo vigente **un mes o más** y termina
  por el art. 159 n.º 5, se paga **2,5 días** de remuneración por cada mes
  trabajado y fracción superior a 15 días, "en la forma del art. 23 transitorio".
* **Art. 23 transitorio.** Gradualidad: 1 día en los primeros 18 meses de
  vigencia de la norma, 1,5 días en los 12 siguientes, 2 días en los 6
  siguientes y 2,5 después. Si el contrato abarca varios períodos, se paga cada
  mes según el período en que se trabajó.
* **Art. 67 inc. 2.** Tiene derecho a feriado quien preste servicios continuos al
  mismo empleador en dos o más contratos por obra o faena que sobrepasen el año.

Las tasas se expresan en **medios días** (2 = 1 día, 5 = 2,5 días) para trabajar
con números naturales. Los meses se cuentan como `año · 12 + (mes − 1)`.

## Ambigüedad modelada

La Ley 21.122 se publicó el 28-11-2018. ¿Los 18 meses del primer tramo se
cuentan desde la publicación o desde el 1 de enero de 2019? Se prueba que las
dos lecturas dan tasas distintas en algunos meses de 2020 y 2021, y que
coinciden desde enero de 2022, cuando el transitorio queda agotado.
-/

namespace LeyesChile.Trabajo

-- @fuente codigo-trabajo: 10-bis, 159, 163, t23, 67

/-- Mes absoluto. -/
def mesAbs (anio mes : Nat) : Nat := anio * 12 + (mes - 1)

inductive LecturaInicio21122 where
  /-- Los tramos se cuentan desde noviembre de 2018 (publicación). -/
  | desdePublicacion
  /-- Los tramos se cuentan desde enero de 2019. -/
  | desdeEnero2019
  deriving Repr, DecidableEq

def inicioTramos (l : LecturaInicio21122) : Nat :=
  match l with
  | .desdePublicacion => mesAbs 2018 11
  | .desdeEnero2019 => mesAbs 2019 1

/-- Tasa en medios días para un mes trabajado `m` (art. 23 transitorio). -/
def tasaMes (l : LecturaInicio21122) (m : Nat) : Nat :=
  if m < inicioTramos l then 0
  else if m - inicioTramos l < 18 then 2
  else if m - inicioTramos l < 30 then 3
  else if m - inicioTramos l < 36 then 4
  else 5

/-- Indemnización en medios días por la lista de meses trabajados. -/
def mediosDiasIndemnizacion (l : LecturaInicio21122) (meses : List Nat) : Nat :=
  (meses.map (tasaMes l)).foldl (· + ·) 0

/-- Indemnización en pesos, dada la remuneración diaria. -/
def indemnizacionObra (l : LecturaInicio21122) (remDiaria : Nat) (meses : List Nat) : Nat :=
  mediosDiasIndemnizacion l meses * remDiaria / 2

/-- **El art. 23 transitorio está agotado:** desde enero de 2022 ambas lecturas
    dan 2,5 días por mes. -/
theorem tasa_desde_2022 (l : LecturaInicio21122) (m : Nat) (h : mesAbs 2022 1 ≤ m) :
    tasaMes l m = 5 := by
  have h1 : mesAbs 2022 1 = 24264 := rfl
  have h2 : inicioTramos .desdePublicacion = 24226 := rfl
  have h3 : inicioTramos .desdeEnero2019 = 24228 := rfl
  cases l
  · unfold tasaMes; rw [h2]; split <;> (try split) <;> (try split) <;> (try split) <;> omega
  · unfold tasaMes; rw [h3]; split <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- **Las lecturas difieren:** en junio de 2020, 1,5 días o 1 día según desde
    cuándo se cuenten los tramos. -/
example : tasaMes .desdePublicacion (mesAbs 2020 6) = 3 := by decide
example : tasaMes .desdeEnero2019 (mesAbs 2020 6) = 2 := by decide
-- … y en diciembre de 2021: 2,5 o 2 días.
example : tasaMes .desdePublicacion (mesAbs 2021 12) = 5 := by decide
example : tasaMes .desdeEnero2019 (mesAbs 2021 12) = 4 := by decide

/-- La tasa nunca disminuye con el tiempo (en cualquiera de las lecturas). -/
theorem tasa_no_disminuye (l : LecturaInicio21122) {a b : Nat} (h : a ≤ b) :
    tasaMes l a ≤ tasaMes l b := by
  unfold tasaMes
  split <;> split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
    (try split) <;> (try split) <;> omega

-- Un contrato de enero a diciembre de 2023 con remuneración diaria de $30.000:
-- 12 meses × 2,5 días × $30.000 = $900.000.
example : indemnizacionObra .desdeEnero2019 30000
    ((List.range 12).map (fun k => mesAbs 2023 1 + k)) = 900000 := by decide

/-! ## Feriado en contratos sucesivos (art. 67 inc. 2) -/

/-- Derecho a feriado por contratos de obra sucesivos y continuos con el mismo
    empleador: la suma de su duración, en meses, sobrepasa el año. -/
def feriadoPorObrasSucesivas (mesesPorContrato : List Nat) : Bool :=
  decide (12 < mesesPorContrato.foldl (· + ·) 0)

-- Tres obras de 5 meses cada una dan derecho a feriado aunque ninguna dure un año.
example : feriadoPorObrasSucesivas [5, 5, 5] = true := by decide
example : feriadoPorObrasSucesivas [5, 5] = false := by decide

end LeyesChile.Trabajo
