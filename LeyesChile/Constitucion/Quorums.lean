/-!
# Constitución, arts. 66 y 127 — quórums de aprobación, por fecha

* **Art. 66 inc. 1.** Leyes interpretativas de la Constitución: **4/7** de los
  diputados y senadores en ejercicio. Hasta la Ley 21.481 (D.O. 23-8-2022), **3/5**.
* **Art. 66 inc. 2.** Leyes orgánicas constitucionales y de quórum calificado:
  **mayoría absoluta** de los en ejercicio. Hasta la Ley 21.535 (texto vigente
  desde el 27-1-2023 según la BCN), las orgánicas constitucionales exigían **4/7**.
* **Art. 66 inc. 3.** Las demás leyes: mayoría de los **presentes**.
* **Art. 127 inc. 2.** Reforma constitucional: **4/7** de los en ejercicio. Hasta
  la Ley 21.481, **3/5** en general.

Composición: 155 diputados y 50 senadores.

## Hallazgos

* **El orden de los quórums se mantiene en todas las fechas:** reformar la
  Constitución nunca cuesta menos votos que interpretarla, interpretarla nunca
  menos que dictar una ley orgánica, y ésta nunca menos que una ley simple
  (`orden_de_quorums`).
* **Entre el 23-8-2022 y el 26-1-2023 los tres primeros quórums coincidieron:**
  reformar la Constitución, interpretarla y dictar una ley orgánica exigían los
  mismos 89 diputados y 29 senadores (`periodo_de_quorums_iguales`).
* **Interpretar la Constitución por ley exige siempre los mismos votos que
  reformarla en general** (3/5 antes de la Ley 21.481 y 4/7 después): una ley
  interpretativa nunca ha sido un atajo frente a una reforma
  (`interpretar_igual_que_reformar`). La Ley 21.481 cambió ambos quórums juntos.
-/

namespace LeyesChile.Constitucion

-- @fuente constitucion: 66, 127

inductive TipoNorma where
  | reforma
  | interpretativa
  | organica
  | quorumCalificado
  | simple
  deriving Repr, DecidableEq

/-- Un quórum como fracción `num/den` de los miembros en ejercicio, mayoría absoluta
    (más de la mitad) de los en ejercicio, o mayoría de los presentes. -/
inductive Quorum where
  | fraccion (num den : Nat)
  | mayoriaAbsoluta
  | mayoriaPresentes
  deriving Repr, DecidableEq

def leyQuorums21481 : Nat := 20220823
def leyQuorums21535 : Nat := 20230127

/-- Quórum de cada tipo de norma en la fecha `k` (aaaammdd). -/
def quorum (t : TipoNorma) (k : Nat) : Quorum :=
  match t with
  | .reforma => if leyQuorums21481 ≤ k then .fraccion 4 7 else .fraccion 3 5
  | .interpretativa => if leyQuorums21481 ≤ k then .fraccion 4 7 else .fraccion 3 5
  | .organica => if leyQuorums21535 ≤ k then .mayoriaAbsoluta else .fraccion 4 7
  | .quorumCalificado => .mayoriaAbsoluta
  | .simple => .mayoriaPresentes

/-- Votos necesarios en una Cámara de `n` miembros en ejercicio con `p` presentes. -/
def votosNecesarios (q : Quorum) (n p : Nat) : Nat :=
  match q with
  | .fraccion a b => (a * n + b - 1) / b
  | .mayoriaAbsoluta => n / 2 + 1
  | .mayoriaPresentes => p / 2 + 1

def diputados : Nat := 155
def senadores : Nat := 50

/-- Votos necesarios en (Cámara, Senado), con todos presentes. -/
def votos (t : TipoNorma) (k : Nat) : Nat × Nat :=
  (votosNecesarios (quorum t k) diputados diputados, votosNecesarios (quorum t k) senadores senadores)

-- Hoy: reforma 89 y 29; orgánica 78 y 26 (coincide con la guía de la Cámara).
example : votos .reforma 20261221 = (89, 29) := by decide
example : votos .organica 20261221 = (78, 26) := by decide
-- Antes de la Ley 21.481: reforma 93 y 30.
example : votos .reforma 20220101 = (93, 30) := by decide

/-- Fechas representativas de cada período. -/
def fechasClave : List Nat := [20220101, 20220823, 20221231, 20230127, 20261221]

def tipos : List TipoNorma := [.reforma, .interpretativa, .organica, .quorumCalificado, .simple]

/-- **El orden de los quórums se mantiene en todos los períodos**, en ambas Cámaras. -/
theorem orden_de_quorums :
    fechasClave.all (fun k =>
      decide ((votos .interpretativa k).1 ≤ (votos .reforma k).1) &&
      decide ((votos .organica k).1 ≤ (votos .interpretativa k).1) &&
      decide ((votos .simple k).1 ≤ (votos .organica k).1) &&
      decide ((votos .interpretativa k).2 ≤ (votos .reforma k).2) &&
      decide ((votos .organica k).2 ≤ (votos .interpretativa k).2) &&
      decide ((votos .simple k).2 ≤ (votos .organica k).2)) = true := by decide

/-- **Durante cinco meses, reformar, interpretar y dictar una ley orgánica costaban igual.** -/
theorem periodo_de_quorums_iguales :
    votos .reforma 20221231 = votos .interpretativa 20221231 ∧
    votos .interpretativa 20221231 = votos .organica 20221231 ∧
    votos .organica 20230127 ≠ votos .reforma 20230127 := by decide

/-- **En toda fecha, interpretar la Constitución exige lo mismo que reformarla.** -/
theorem interpretar_igual_que_reformar (k : Nat) :
    quorum .interpretativa k = quorum .reforma k := by
  simp only [quorum]

/-- Antes de la Ley 21.535, una ley orgánica exigía menos que una reforma (89 contra 93). -/
example : votos .organica 20220101 = (89, 29) := by decide

end LeyesChile.Constitucion
