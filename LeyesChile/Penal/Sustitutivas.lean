import LeyesChile.Penal.Penas

/-!
# Ley 18.216 — penas sustitutivas: umbrales de acceso

Sólo los requisitos objetivos (duración de la pena impuesta y condenas
anteriores). Los requisitos de pronóstico ("permitieren presumir que no volverá
a delinquir", antecedentes sociales) son valoraciones del tribunal y entran como
hechos.

* **Art. 4 (remisión condicional):** pena de hasta 3 años y sin condena anterior
  por crimen o simple delito.
* **Art. 8 (reclusión parcial):** pena de hasta 3 años; sin condena anterior, o con
  condenas anteriores que en total no excedan de 2 años.
* **Art. 11 (servicios en beneficio de la comunidad):** pena de hasta 300 días,
  "por una sola vez y únicamente para el caso en que los antecedentes penales
  anteriores del condenado hicieren improcedente la aplicación de las demás penas
  sustitutivas".
* **Art. 15 (libertad vigilada):** pena de más de 2 años y hasta 3, sin condena anterior.
* **Art. 15 bis (libertad vigilada intensiva):** pena de más de 3 años y hasta 5,
  sin condena anterior.

En todos los casos no se consideran las condenas cumplidas 10 o 5 años antes.

## Hallazgos

* **Sin antecedentes, toda pena de hasta 5 años tiene alguna sustitutiva**: no hay
  huecos entre los umbrales (`sin_antecedentes_cobertura_total`).
* **Con cualquier condena anterior vigente, sobre 3 años no hay ninguna**, y si las
  condenas anteriores suman más de 2 años, no hay ninguna para ninguna pena
  (`antecedentes_sin_opcion`).
* **Los servicios a la comunidad funcionan como red de último recurso:** sólo
  proceden cuando los antecedentes cierran todas las demás, así que una persona sin
  antecedentes nunca accede a ellos, y toda pena de hasta 300 días tiene alguna
  sustitutiva, cualesquiera sean los antecedentes (`penas_cortas_siempre`). Entre
  301 días y 3 años, con más de 2 años de condenas anteriores, no hay ninguna.
* **El salto de los 3 años:** una pena de 3 años admite la sustitutiva más leve
  (remisión condicional); una de 3 años y 1 día sólo la más intensa (libertad
  vigilada intensiva). Un día de diferencia cambia todo el régimen
  (`salto_tres_anios`).
-/

namespace LeyesChile.Penal

-- @fuente ley-18216: 4, 8, 11, 15, 15-bis

inductive Sustitutiva where
  | remisionCondicional
  | reclusionParcial
  | servicioComunidad
  | libertadVigilada
  | libertadVigiladaIntensiva
  deriving Repr, DecidableEq

/-- Condenas anteriores vigentes, en las tres clases que distingue la ley. -/
inductive Antecedentes where
  | ninguno
  | hastaDosAnios
  | masDeDosAnios
  deriving Repr, DecidableEq

/-- Clase de antecedentes a partir del total de días de condenas anteriores vigentes. -/
def clasificar : Option Nat → Antecedentes
  | none => .ninguno
  | some k => if k ≤ 2 * anio then .hastaDosAnios else .masDeDosAnios

/-- Penas sustitutivas a las que da acceso una pena de `dias`. -/
def sustitutivas (dias : Nat) (a : Antecedentes) : List Sustitutiva :=
  let limpio := a == .ninguno
  let otras :=
    (if dias ≤ 3 * anio && limpio then [Sustitutiva.remisionCondicional] else []) ++
    (if dias ≤ 3 * anio && a != .masDeDosAnios then [.reclusionParcial] else []) ++
    (if 2 * anio < dias && dias ≤ 3 * anio && limpio then [.libertadVigilada] else []) ++
    (if 3 * anio < dias && dias ≤ 5 * anio && limpio then [.libertadVigiladaIntensiva] else [])
  -- Art. 11: sólo si los antecedentes hacen improcedentes las demás.
  otras ++ (if dias ≤ 300 && !limpio && otras.isEmpty then [.servicioComunidad] else [])

def todasLasClases : List Antecedentes := [.ninguno, .hastaDosAnios, .masDeDosAnios]

/-- **Sin antecedentes no hay huecos:** toda pena de 1 día a 5 años tiene alguna. -/
theorem sin_antecedentes_cobertura_total :
    (List.range (5 * anio)).all (fun i => !(sustitutivas (i + 1) .ninguno).isEmpty) = true := by
  native_decide

/-- **Toda pena de hasta 300 días tiene alguna sustitutiva**, con cualquier antecedente. -/
theorem penas_cortas_siempre :
    todasLasClases.all (fun a => (List.range 300).all (fun i => !(sustitutivas (i + 1) a).isEmpty)) = true := by
  native_decide

/-- Una persona sin antecedentes nunca accede a servicios en beneficio de la comunidad. -/
theorem sin_antecedentes_sin_servicios :
    (List.range (5 * anio)).all (fun i => !(sustitutivas (i + 1) .ninguno).contains .servicioComunidad) = true := by
  native_decide

/-- **Con antecedentes:** sobre 3 años, ninguna; con más de 2 años de condenas
    anteriores, ninguna entre 301 días y 5 años. -/
theorem antecedentes_sin_opcion :
    (List.range (2 * anio)).all (fun i => (sustitutivas (3 * anio + 1 + i) .hastaDosAnios).isEmpty) = true ∧
    (List.range (5 * anio - 300)).all (fun i => (sustitutivas (301 + i) .masDeDosAnios).isEmpty) = true ∧
    sustitutivas 300 .masDeDosAnios = [.servicioComunidad] := by
  native_decide

/-- **Un día cambia todo el régimen.** -/
theorem salto_tres_anios :
    sustitutivas (3 * anio) .ninguno = [.remisionCondicional, .reclusionParcial, .libertadVigilada] ∧
    sustitutivas (3 * anio + 1) .ninguno = [.libertadVigiladaIntensiva] := by decide

example : clasificar none = .ninguno ∧ clasificar (some 700) = .hastaDosAnios ∧
    clasificar (some 731) = .masDeDosAnios := by decide

end LeyesChile.Penal
