import LeyesChile.Penal.Determinacion
import LeyesChile.Penal.Participacion
import LeyesChile.Penal.Sustitutivas
import LeyesChile.Penal.Cautelares

/-!
# Validador de documentos: sentencia penal condenatoria

Una sentencia se representa por sus **hechos** (marco penal del delito en grados
de la escala n.º 1, etapa, participación, circunstancias, antecedentes, tiempo de
privación cautelar) y por lo que **resuelve** (pena en días, pena sustitutiva,
días de abono). `SentenciaPenal.observaciones` devuelve la lista exacta de problemas que el
modelo detecta; una lista vacía significa coherencia con las reglas formalizadas.

Reglas que aplica:

* Rebaja por etapa y participación (arts. 51 a 54 y 61) y multa al salir de la
  escala (art. 60); ver `Penal/Participacion.lean`.
* Marco según atenuantes y agravantes (arts. 67, 68 y 68 bis), con las dos
  lecturas de "dos o más agravantes"; ver `Penal/Determinacion.lean`.
* Requisitos objetivos de las penas sustitutivas (Ley 18.216); ver
  `Penal/Sustitutivas.lean`.
* Abono de la privación cautelar (art. 348 CPP); ver `Penal/Cautelares.lean`.

Lo que no verifica: la calificación jurídica del hecho, la existencia de las
circunstancias, las compensaciones del art. 68 inciso 4 (si concurren atenuantes
y agravantes la regla no se aplica y la sentencia sólo recibe la observación
`marcoNoFormalizado`), ni los requisitos de pronóstico de la Ley 18.216.
-/

namespace LeyesChile.Documentos

open LeyesChile.Penal

structure SentenciaPenal where
  /-- Grado más leve y más grave del marco (escala n.º 1: 11 = prisión mínimo,
      3 = presidio mayor máximo). -/
  marcoLeve : Nat
  marcoGrave : Nat
  etapa : Etapa
  participacion : Participacion
  atenuantes : Nat
  agravantes : Nat
  muyCalificada : Bool
  antecedentes : Antecedentes
  horasCautelares : Nat
  -- Lo que resuelve la sentencia:
  penaDias : Nat
  sustitutiva : Option Sustitutiva
  abonoDias : Nat
  deriving Repr

inductive ObservacionPenal where
  /-- La pena impuesta queda fuera del rango legal en ambas lecturas. -/
  | penaFueraDeRango (impuesta desde hasta : Nat)
  /-- Sólo una de las lecturas del art. 68 admite la pena impuesta. -/
  | penaDependeDeLectura
  /-- Tras la rebaja corresponde multa (art. 60), pero se impuso privación de libertad. -/
  | privativaPeseAMulta
  /-- La pena sustitutiva concedida no procede por la pena o los antecedentes. -/
  | sustitutivaImprocedente (s : Sustitutiva)
  /-- El abono reconocido es menor que el del art. 348 CPP. -/
  | abonoInferior (reconocido debido : Nat)
  /-- Concurren atenuantes y agravantes: la compensación no está formalizada. -/
  | marcoNoFormalizado
  deriving Repr, DecidableEq

/-- Marco después de la rebaja por etapa y participación: un solo grado (art. 61). -/
def marcoTrasRebaja (s : SentenciaPenal) : Option (Nat × Nat) :=
  let n := gradosSegunArticulos s.etapa s.participacion
  if n = 0 then some (s.marcoLeve, s.marcoGrave)
  else if s.marcoLeve + n ≤ 11 then some (s.marcoLeve + n, s.marcoLeve + n)
  else none

def dentro (r : Option (Nat × Nat)) (d : Nat) : Bool :=
  match r with
  | some (a, b) => a ≤ d && d ≤ b
  | none => false

def SentenciaPenal.observacionesPena (s : SentenciaPenal) : List ObservacionPenal :=
  match marcoTrasRebaja s with
  | none => if s.penaDias > 0 then [.privativaPeseAMulta] else []
  | some (l, g) =>
    let rl := rango .literal l g s.atenuantes s.agravantes s.muyCalificada
    let rs := rango .sistematica l g s.atenuantes s.agravantes s.muyCalificada
    match rl with
    | none => [.marcoNoFormalizado]
    | some (a, b) =>
      let okL := dentro rl s.penaDias
      let okS := dentro rs s.penaDias
      if okL && okS then []
      else if okL || okS then [.penaDependeDeLectura]
      else [.penaFueraDeRango s.penaDias a b]

def SentenciaPenal.observaciones (s : SentenciaPenal) : List ObservacionPenal :=
  let debido := abono s.horasCautelares
  s.observacionesPena ++
  (match s.sustitutiva with
   | some x => if (sustitutivas s.penaDias s.antecedentes).contains x then []
               else [.sustitutivaImprocedente x]
   | none => []) ++
  (if s.abonoDias < debido then [.abonoInferior s.abonoDias debido] else [])

/-- Robo con violencia simplificado: presidio menor máximo a presidio mayor mínimo
    (grados 6 a 5), autor, consumado, sin circunstancias, 4 años, 36 horas
    de detención abonadas como 2 días. Coherente. -/
def sentenciaEjemplo : SentenciaPenal :=
  { marcoLeve := 6, marcoGrave := 5, etapa := .consumado, participacion := .autor,
    atenuantes := 0, agravantes := 0, muyCalificada := false, antecedentes := .ninguno,
    horasCautelares := 36, penaDias := 4 * anio, sustitutiva := some .libertadVigiladaIntensiva,
    abonoDias := 2 }

theorem SentenciaPenal.ejemplo_coherente : sentenciaEjemplo.observaciones = [] := by decide

/-- Mismo caso, pero el tribunal concede remisión condicional (exige hasta 3 años) y
    abona sólo un día. -/
theorem SentenciaPenal.ejemplo_con_errores :
    SentenciaPenal.observaciones { sentenciaEjemplo with sustitutiva := some .remisionCondicional, abonoDias := 1 } =
      [.sustitutivaImprocedente .remisionCondicional, .abonoInferior 1 2] := by decide

/-- Cómplice de tentativa en un simple delito con presidio menor mínimo (grado 8):
    la rebaja de tres grados deja prisión en su grado mínimo (1 a 20 días). Una pena de
    61 días está fuera de rango. -/
theorem SentenciaPenal.complice_tentativa_fuera_de_rango :
    SentenciaPenal.observaciones { sentenciaEjemplo with marcoLeve := 8, marcoGrave := 8, etapa := .tentativa, participacion := .complice, penaDias := 61, sustitutiva := none, horasCautelares := 0, abonoDias := 0 } = [.penaFueraDeRango 61 1 20] := by decide

/-- Encubridor de tentativa en ese mismo delito: corresponde multa. -/
theorem SentenciaPenal.encubridor_tentativa_multa :
    SentenciaPenal.observaciones { sentenciaEjemplo with marcoLeve := 8, marcoGrave := 8, etapa := .tentativa, participacion := .encubridor, penaDias := 10, sustitutiva := none, horasCautelares := 0, abonoDias := 0 } = [.privativaPeseAMulta] := by decide

/-- Dos agravantes en un marco de dos grados: 3 años y 1 día sólo cabe en la lectura literal. -/
theorem SentenciaPenal.dos_agravantes_depende_de_lectura :
    SentenciaPenal.observaciones { sentenciaEjemplo with agravantes := 2, penaDias := 3 * anio + 1, sustitutiva := none } = [.penaDependeDeLectura] := by decide

end LeyesChile.Documentos
