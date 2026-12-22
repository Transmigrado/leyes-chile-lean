import LeyesChile.Penal.Determinacion

/-!
# Código Penal, arts. 7, 50 a 54, 60 y 61 — etapas del delito y formas de participación

* **Art. 7.** Son punibles el delito consumado, el frustrado y la tentativa.
* **Arts. 50 a 54.** Respecto de la pena del delito consumado: el autor de delito
  frustrado y el cómplice de delito consumado, un grado menos (art. 51); el autor
  de tentativa, el cómplice de frustrado y el encubridor de consumado, dos (art.
  52); el cómplice de tentativa y el encubridor de frustrado, tres (art. 53); el
  encubridor de tentativa, cuatro (art. 54).
* **Art. 61.** Si el marco tiene dos o más grados, se baja desde su **mínimo**: la
  pena resultante es un solo grado.
* **Art. 60.** La multa es la pena inmediatamente inferior a la última de cada
  escala.

## Hallazgos

* **Los arts. 51 a 54 siguen una regla aditiva exacta:** los grados que se bajan son
  la suma de los que aporta la etapa (frustrado 1, tentativa 2) y los que aporta
  la participación (cómplice 1, encubridor 2). Las nueve combinaciones de los
  cuatro artículos coinciden con esa suma (`regla_aditiva`).
* **Al bajar grados, un marco amplio se reduce a un solo grado.** Presidio menor en
  cualquiera de sus grados (61 días a 5 años) queda, para el autor de delito
  frustrado, en prisión en su grado máximo (41 a 60 días): el techo cae de 5 años
  a 60 días (`marco_amplio_colapsa`).
* **Desde cierto número de grados, la pena privativa de libertad desaparece.** Si
  la rebaja pasa del último grado de la escala, corresponde multa (art. 60). Para
  un delito con presidio menor en su grado mínimo, eso ocurre con el encubridor de
  tentativa (cuatro grados): el cómplice de tentativa todavía llega a prisión en su
  grado mínimo (`rebaja_hasta_multa`).
-/

namespace LeyesChile.Penal

-- @fuente codigo-penal: 7, 51, 52, 53, 54, 60, 61

inductive Etapa where
  | consumado | frustrado | tentativa
  deriving Repr, DecidableEq

inductive Participacion where
  | autor | complice | encubridor
  deriving Repr, DecidableEq

/-- Grados que se bajan según los arts. 51 a 54, tal como los enumera la ley. -/
def gradosSegunArticulos : Etapa → Participacion → Nat
  | .consumado, .autor => 0
  | .frustrado, .autor => 1          -- art. 51
  | .consumado, .complice => 1       -- art. 51
  | .tentativa, .autor => 2          -- art. 52
  | .frustrado, .complice => 2       -- art. 52
  | .consumado, .encubridor => 2     -- art. 52
  | .tentativa, .complice => 3       -- art. 53
  | .frustrado, .encubridor => 3     -- art. 53
  | .tentativa, .encubridor => 4     -- art. 54

def aporteEtapa : Etapa → Nat
  | .consumado => 0 | .frustrado => 1 | .tentativa => 2

def aporteParticipacion : Participacion → Nat
  | .autor => 0 | .complice => 1 | .encubridor => 2

/-- **Los cuatro artículos son una suma.** -/
theorem regla_aditiva (e : Etapa) (p : Participacion) :
    gradosSegunArticulos e p = aporteEtapa e + aporteParticipacion p := by
  cases e <;> cases p <;> rfl

/-- Pena resultante en la escala n.º 1: un grado (art. 61), o multa si se sale de la escala. -/
inductive PenaResultante where
  | grado (g : Nat)
  | multa
  deriving Repr, DecidableEq

/-- Art. 61: se baja desde el grado mínimo (`leve`) del marco. -/
def penaResultante (leve : Nat) (e : Etapa) (p : Participacion) : PenaResultante :=
  let g := leve + gradosSegunArticulos e p
  if g ≤ 11 then .grado g else .multa

/-- Techo en días de la pena resultante (0 si es multa). -/
def techo : PenaResultante → Nat
  | .grado g => (tramoGrado g).hasta
  | .multa => 0

/-- **Un marco amplio se reduce a un solo grado.** Presidio menor en cualquiera de sus
    grados (grados 8 a 6): consumado hasta 5 años; frustrado, hasta 60 días. -/
theorem marco_amplio_colapsa :
    (tramoGrado 6).hasta = 5 * anio ∧
    penaResultante 8 .frustrado .autor = .grado 9 ∧ techo (penaResultante 8 .frustrado .autor) = 60 := by
  decide

/-- **La rebaja llega a la multa.** Con presidio menor en su grado mínimo (grado 8),
    el encubridor de delito consumado (dos grados) aún tiene prisión; el cómplice de
    tentativa (tres grados) también; el encubridor de tentativa (cuatro), multa. -/
theorem rebaja_hasta_multa :
    penaResultante 8 .consumado .encubridor = .grado 10 ∧
    penaResultante 8 .tentativa .complice = .grado 11 ∧
    penaResultante 8 .tentativa .encubridor = .multa := by decide

/-- Para presidio menor en su grado medio (grado 7), ninguna combinación llega a la multa. -/
example : [Etapa.consumado, .frustrado, .tentativa].all (fun e =>
    [Participacion.autor, .complice, .encubridor].all (fun p => penaResultante 7 e p != .multa)) = true := by
  decide

end LeyesChile.Penal
