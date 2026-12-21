import LeyesChile.Nucleo.Vigencia

/-!
# Ley 21.561, artículo primero transitorio: vigencia diferida de la reforma de 40 horas

El texto consolidado del Código del Trabajo ya incorpora la versión final de la
reforma (40 horas, 172 horas mensuales, etc.), pero el art. 1° transitorio de la
Ley 21.561 (publicada el 26-04-2023) fija cuándo rige cada parte:

* **Un año** (26-04-2024): modificaciones a los arts. 22 inc. 2, 25 bis inc. 1,
  25 ter n.º 5, 27, 32 inc. 4, 33, 34 bis inc. 1, 38 incs. 5 y 7, 40 bis,
  109 inc. 1, 149 d), 150 d), 152 quáter J inc. 4 y la **derogación del art. 375**.
* **Gradual semanal** (44 h al año 1, 42 h al año 3, 40 h al año 5): arts. 22 inc. 1,
  22 bis, 31 inc. 1, 34 bis inc. 2, 106 inc. 5, 109 inc. 2, 149 a) y 152 ter D inc. final.
* **Gradual mensual** (176, 174 y 172 h): art. 152 quáter Y inc. 4.
* **Quinto año** (26-04-2028): arts. 25 inc. 1, 25 bis inc. 1, 25 ter n.º 1, 26 bis,
  28 inc. 1, 38 inc. 8 y final, 88 inc. 2, 152 ter D inc. 1 y los trabajadores del art. 26.

Este módulo calcula, para cualquier fecha, qué partes del texto consolidado
todavía no rigen, y prueba tres hallazgos (ver los teoremas).
-/

namespace LeyesChile.Transitorias.Ley21561

open LeyesChile

-- @fuente ley-21561: t1

def publicacion : Fecha := ⟨2023, 4, 26⟩
def primerAnio : Fecha := ⟨2024, 4, 26⟩
def tercerAnio : Fecha := ⟨2026, 4, 26⟩
def quintoAnio : Fecha := ⟨2028, 4, 26⟩

/-- Régimen de entrada en vigencia de cada parte modificada. -/
inductive Regimen where
  | unAnio
  | gradualSemanal
  | gradualMensual
  | quintoAnio
  deriving Repr, DecidableEq

/-- Parte del Código afectada por el art. 1° transitorio. -/
structure Parte where
  articulo : String
  parte : String
  regimen : Regimen
  deriving Repr, DecidableEq

/-- Las partes del Código, en el orden en que las enumera el transitorio. -/
def partes : List Parte := [
  ⟨"22", "inc. 2", .unAnio⟩, ⟨"25-bis", "inc. 1", .unAnio⟩, ⟨"25-ter", "n.º 5", .unAnio⟩,
  ⟨"27", "", .unAnio⟩, ⟨"32", "inc. 4", .unAnio⟩, ⟨"33", "", .unAnio⟩,
  ⟨"34-bis", "inc. 1", .unAnio⟩, ⟨"38", "inc. 5", .unAnio⟩, ⟨"38", "inc. 7", .unAnio⟩,
  ⟨"40-bis", "", .unAnio⟩, ⟨"109", "inc. 1", .unAnio⟩, ⟨"149", "letra d", .unAnio⟩,
  ⟨"150", "letra d", .unAnio⟩, ⟨"152-quater-j", "inc. 4", .unAnio⟩, ⟨"375", "derogación", .unAnio⟩,
  ⟨"22", "inc. 1", .gradualSemanal⟩, ⟨"22-bis", "", .gradualSemanal⟩,
  ⟨"31", "inc. 1", .gradualSemanal⟩, ⟨"34-bis", "inc. 2", .gradualSemanal⟩,
  ⟨"106", "inc. 5", .gradualSemanal⟩, ⟨"109", "inc. 2", .gradualSemanal⟩,
  ⟨"149", "letra a", .gradualSemanal⟩, ⟨"152-ter-d", "inc. final", .gradualSemanal⟩,
  ⟨"152-quater-y", "inc. 4", .gradualMensual⟩,
  ⟨"25", "inc. 1", .quintoAnio⟩, ⟨"25-bis", "inc. 1", .quintoAnio⟩, ⟨"25-ter", "n.º 1", .quintoAnio⟩,
  ⟨"26-bis", "", .quintoAnio⟩, ⟨"28", "inc. 1", .quintoAnio⟩, ⟨"38", "inc. 8", .quintoAnio⟩,
  ⟨"38", "inc. final", .quintoAnio⟩, ⟨"88", "inc. 2", .quintoAnio⟩,
  ⟨"152-ter-d", "inc. 1", .quintoAnio⟩, ⟨"26", "trabajadores del artículo", .quintoAnio⟩
]

/-- ¿Rige ya, en la fecha `f`, el texto consolidado (versión final) de una parte? -/
def rigeTextoConsolidado (r : Regimen) (f : Fecha) : Bool :=
  match r with
  | .unAnio => primerAnio.leq f
  | _ => quintoAnio.leq f

/-- Máximo semanal de las partes graduales (44, 42, 40). -/
def horasSemanales (f : Fecha) : Nat :=
  if quintoAnio.leq f then 40 else if tercerAnio.leq f then 42
  else if primerAnio.leq f then 44 else 45

/-- Divisor mensual del art. 152 quáter Y inc. 4 (176, 174, 172). -/
def horasMensualesPlataformas (f : Fecha) : Nat :=
  if quintoAnio.leq f then 172 else if tercerAnio.leq f then 174
  else if primerAnio.leq f then 176 else 180

private def sinRepetirAux : List String → List String → List String
  | [], acc => acc.reverse
  | x :: xs, acc => if acc.contains x then sinRepetirAux xs acc else sinRepetirAux xs (x :: acc)

private def sinRepetir (xs : List String) : List String := sinRepetirAux xs []

/-- Artículos del Código cuyo texto consolidado aún no rige en la fecha `f`. -/
def articulosConTextoNoVigente (f : Fecha) : List String :=
  sinRepetir ((partes.filter (fun p => !rigeTextoConsolidado p.regimen f)).map (·.articulo))

/-! ## Hallazgos -/

/-- **Hoy (21-12-2026) hay 17 artículos del Código cuyo texto consolidado no es
    todavía la regla vigente.** -/
theorem diecisiete_articulos_no_vigentes_hoy :
    articulosConTextoNoVigente ⟨2026, 12, 21⟩ =
      ["22", "22-bis", "31", "34-bis", "106", "109", "149", "152-ter-d", "152-quater-y",
       "25", "25-bis", "25-ter", "26-bis", "28", "38", "88", "26"] := by
  decide

example : (articulosConTextoNoVigente ⟨2026, 12, 21⟩).length = 17 := by decide

/-- Desde el 26-04-2028 todo el texto consolidado rige. -/
theorem todo_rige_desde_2028 : articulosConTextoNoVigente quintoAnio = [] := by decide

/-- Valores vigentes hoy. -/
example : horasSemanales ⟨2026, 12, 21⟩ = 42 := by decide
example : horasMensualesPlataformas ⟨2026, 12, 21⟩ = 174 := by decide

/-- **La derogación del art. 375 rige desde el 26-04-2024**, de modo que la
    remisión del art. 199 bis inc. 6 a ese artículo está rota desde esa fecha. -/
theorem art375_derogado_desde_2024 :
    (partes.any (fun p => p.articulo == "375" && p.regimen == .unAnio)) = true ∧
    rigeTextoConsolidado .unAnio ⟨2024, 4, 26⟩ = true ∧
    rigeTextoConsolidado .unAnio ⟨2024, 4, 25⟩ = false := by
  decide

/-- **El art. 25 bis inc. 1 aparece con dos regímenes distintos** (un año y quinto
    año): el transitorio asigna dos fechas de vigencia a la misma parte. -/
theorem art25bis_inc1_con_dos_fechas :
    (partes.filter (fun p => p.articulo == "25-bis" && p.parte == "inc. 1")).map (·.regimen)
      = [.unAnio, .quintoAnio] := by
  decide

end LeyesChile.Transitorias.Ley21561
