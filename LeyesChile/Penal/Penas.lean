/-!
# Código Penal, arts. 25, 56 y 59 — duración, grados y escalas de las penas

* **Art. 25.** Las penas temporales mayores duran de 5 años y 1 día a 20 años; las
  menores, de 61 días a 5 años; la inhabilitación temporal, de 3 años y 1 día a
  10 años; la suspensión, de 61 días a 3 años; el destierro, de 61 días a 5 años;
  la prisión, de 1 a 60 días.
* **Art. 56.** Las penas divisibles tienen tres grados (mínimo, medio y máximo),
  fijados en una "tabla demostrativa". En el texto de la BCN la tabla viene como
  imagen; los valores se tomaron de una transcripción del texto publicada por
  Naciones Unidas.
* **Art. 59.** Escalas graduales para subir o bajar la pena por grados. La escala
  n.º 1 va de la prisión en su grado mínimo (grado 11) al presidio perpetuo
  calificado (grado 1).

Unidad: días, con años de 365 días (la ley cuenta años calendario; los años
bisiestos no cambian ninguna de las conclusiones, que son sobre el orden y la
contigüidad de los tramos).

## Hallazgos

* **Los grados de cada pena dividen su duración sin huecos ni traslapes**, y los
  totales del art. 56 coinciden con los del art. 25 (`grados_particionan`,
  `art56_coincide_con_art25`).
* **La escala n.º 1 es continua de 1 día a 20 años:** sus nueve grados temporales
  encadenan prisión, presidio menor y presidio mayor sin dejar un solo día fuera
  (`escala1_continua`). Lo mismo vale para la suspensión y la inhabilitación
  temporal en la escala n.º 4 (`escala4_continua`).
* **Los grados de las penas menores no son iguales:** el mínimo dura 480 días, el
  medio 555 y el máximo 730. En cambio, los de las penas mayores duran exactamente
  5 años cada uno (`grados_menores_desiguales`).
  Bajar un grado no equivale a restar una cantidad fija de tiempo.
-/

namespace LeyesChile.Penal

-- @fuente codigo-penal: 25, 56, 59

def anio : Nat := 365

/-- Un tramo de duración en días, ambos extremos incluidos. -/
structure Tramo where
  desde : Nat
  hasta : Nat
  deriving Repr, DecidableEq

def Tramo.dias (t : Tramo) : Nat := t.hasta + 1 - t.desde

/-- Una pena divisible: su duración total (art. 25) y sus tres grados (art. 56). -/
structure PenaDivisible where
  nombre : String
  total : Tramo
  minimo : Tramo
  medio : Tramo
  maximo : Tramo
  deriving Repr

def mayores : PenaDivisible :=
  { nombre := "Presidio, reclusión, confinamiento, extrañamiento y relegación mayores",
    total := ⟨5 * anio + 1, 20 * anio⟩, minimo := ⟨5 * anio + 1, 10 * anio⟩,
    medio := ⟨10 * anio + 1, 15 * anio⟩, maximo := ⟨15 * anio + 1, 20 * anio⟩ }

def inhabilitacionTemporal : PenaDivisible :=
  { nombre := "Inhabilitación absoluta y especial temporales",
    total := ⟨3 * anio + 1, 10 * anio⟩, minimo := ⟨3 * anio + 1, 5 * anio⟩,
    medio := ⟨5 * anio + 1, 7 * anio⟩, maximo := ⟨7 * anio + 1, 10 * anio⟩ }

def menores : PenaDivisible :=
  { nombre := "Presidio, reclusión, confinamiento, extrañamiento y relegación menores, y destierro",
    total := ⟨61, 5 * anio⟩, minimo := ⟨61, 540⟩,
    medio := ⟨541, 3 * anio⟩, maximo := ⟨3 * anio + 1, 5 * anio⟩ }

def suspension : PenaDivisible :=
  { nombre := "Suspensión de cargo y oficio público y profesión titular",
    total := ⟨61, 3 * anio⟩, minimo := ⟨61, anio⟩,
    medio := ⟨anio + 1, 2 * anio⟩, maximo := ⟨2 * anio + 1, 3 * anio⟩ }

def prision : PenaDivisible :=
  { nombre := "Prisión", total := ⟨1, 60⟩, minimo := ⟨1, 20⟩, medio := ⟨21, 40⟩, maximo := ⟨41, 60⟩ }

def penasDivisibles : List PenaDivisible := [mayores, inhabilitacionTemporal, menores, suspension, prision]

/-- Los grados empiezan donde empieza la pena, terminan donde termina y cada uno
    empieza el día siguiente al fin del anterior. -/
def particiona (p : PenaDivisible) : Bool :=
  p.minimo.desde == p.total.desde && p.minimo.hasta + 1 == p.medio.desde &&
  p.medio.hasta + 1 == p.maximo.desde && p.maximo.hasta == p.total.hasta &&
  decide (p.minimo.desde ≤ p.minimo.hasta ∧ p.medio.desde ≤ p.medio.hasta ∧ p.maximo.desde ≤ p.maximo.hasta)

theorem grados_particionan : penasDivisibles.all particiona = true := by decide

/-- Duraciones del art. 25. -/
def art25 : List (String × Tramo) :=
  [("mayores", ⟨5 * anio + 1, 20 * anio⟩), ("inhabilitación temporal", ⟨3 * anio + 1, 10 * anio⟩),
   ("menores y destierro", ⟨61, 5 * anio⟩), ("suspensión", ⟨61, 3 * anio⟩), ("prisión", ⟨1, 60⟩)]

theorem art56_coincide_con_art25 : penasDivisibles.map (·.total) = art25.map (·.2) := by decide

theorem grados_menores_desiguales :
    menores.minimo.dias = 480 ∧ menores.medio.dias = 555 ∧ menores.maximo.dias = 730 ∧
    mayores.minimo.dias = 5 * anio ∧ mayores.medio.dias = 5 * anio ∧ mayores.maximo.dias = 5 * anio := by
  decide

/-! ## Escalas graduales (art. 59) -/

/-- Grados temporales de la escala n.º 1, del más leve al más grave
    (grados 11 a 3 del art. 59). -/
def escala1Temporal : List Tramo :=
  [prision.minimo, prision.medio, prision.maximo, menores.minimo, menores.medio, menores.maximo,
   mayores.minimo, mayores.medio, mayores.maximo]

/-- Grados temporales de la escala n.º 4 (suspensión e inhabilitación absoluta temporal). -/
def escala4Temporal : List Tramo :=
  [suspension.minimo, suspension.medio, suspension.maximo,
   inhabilitacionTemporal.minimo, inhabilitacionTemporal.medio, inhabilitacionTemporal.maximo]

/-- Cada tramo empieza el día siguiente al fin del anterior. -/
def contigua : List Tramo → Bool
  | a :: b :: r => a.hasta + 1 == b.desde && contigua (b :: r)
  | _ => true

theorem escala1_continua :
    contigua escala1Temporal = true ∧ (escala1Temporal.head?.map (·.desde)) = some 1 ∧
    (escala1Temporal.getLast?.map (·.hasta)) = some (20 * anio) := by decide

theorem escala4_continua : contigua escala4Temporal = true := by decide

/-- Grado (1 a 11) de la escala n.º 1 que contiene una duración temporal de `d` días. -/
def gradoEscala1 (d : Nat) : Option Nat :=
  let i := escala1Temporal.findIdx (fun t => decide (t.desde ≤ d ∧ d ≤ t.hasta))
  if i < escala1Temporal.length then some (11 - i) else none

-- Tres años y un día es presidio menor en su grado máximo (grado 6); 541 días, el medio (grado 7).
example : gradoEscala1 (3 * anio + 1) = some 6 ∧ gradoEscala1 541 = some 7 := by decide
-- Toda duración de 1 día a 20 años tiene grado: no hay duraciones fuera de la escala.
example : gradoEscala1 0 = none ∧ gradoEscala1 (20 * anio + 1) = none := by decide

end LeyesChile.Penal
