/-!
# Núcleo: lectura deóntica estructural (nivel 1)

Cada inciso relevante de un artículo se representa como una `Norma`: un sujeto,
una conducta, una modalidad (obligación, prohibición, permiso, …), las
condiciones bajo las que rige, sus excepciones y las remisiones a otros artículos.

Sobre una lista de normas se definen dos análisis mecánicos:

* `conflictos`: pares de normas sobre el mismo sujeto y la misma conducta con
  modalidades opuestas. Si las condiciones coinciden es una **antinomia**; si
  unas incluyen a las otras, la más específica debería prevalecer
  (**especialidad**); si se cruzan sin incluirse, hay casos en que ambas rigen a
  la vez y el texto no dice cuál prevalece (**solapamiento**). Los pares de
  condiciones declarados excluyentes no generan conflicto.
  Si las normas tienen distinto rango (Constitución, ley, reglamento,
  resolución), el conflicto es de **jerarquía** y prevalece la superior, cualquiera
  sean sus condiciones: un conflicto con la Constitución es una posible
  inconstitucionalidad y no se resuelve por especialidad.
* `remisionesRotas`: remisiones internas a artículos que no existen o no están
  vigentes.

`scripts/estructura.py` implementa los mismos análisis en Python; los teoremas
generados exigen que ambas implementaciones coincidan.
-/

namespace LeyesChile.Estructura

inductive Modalidad where
  | obligacion
  | prohibicion
  | permiso
  | derecho
  | definicion
  | competencia
  | sancion
  | nulidad
  | presuncion
  | plazo
  | otra
  deriving Repr, DecidableEq

/-- Rango de la fuente de una norma. El orden de los constructores es el orden
    jerárquico: `constitucion` es el más alto. -/
inductive Rango where
  | constitucion
  | ley
  | reglamento
  | resolucion
  deriving Repr, DecidableEq

/-- Nivel numérico del rango: menor es superior. -/
def Rango.nivel : Rango → Nat
  | .constitucion => 0
  | .ley => 1
  | .reglamento => 2
  | .resolucion => 3

/-- ¿Está `a` por encima de `b`? -/
def Rango.superior (a b : Rango) : Bool := a.nivel < b.nivel

/-- La Constitución está por encima de todo otro rango. -/
theorem constitucion_suprema (r : Rango) (h : r ≠ .constitucion) : Rango.superior .constitucion r = true := by
  cases r <;> simp_all [Rango.superior, Rango.nivel]

structure Norma where
  articulo : String
  inciso : Nat
  modalidad : Modalidad
  sujeto : String
  conducta : String
  condiciones : List String
  excepciones : List String
  remiteA : List String
  /-- Rango de la fuente; las normas del Código del Trabajo son de rango legal. -/
  rango : Rango := .ley
  /-- La norma deja su alcance a la ley ("salvo los casos en que la ley ...", "en la
      forma que señale la ley"): una ley que la restringe no entra en conflicto con ella. -/
  reservaLegal : Bool := false
  deriving Repr

/-- Modalidades incompatibles sobre una misma conducta. -/
def opuestas : Modalidad → Modalidad → Bool
  | .obligacion, .prohibicion => true
  | .prohibicion, .obligacion => true
  | .permiso, .prohibicion => true
  | .prohibicion, .permiso => true
  | .derecho, .prohibicion => true
  | .prohibicion, .derecho => true
  | _, _ => false

inductive TipoConflicto where
  | antinomia
  | especialidad
  | solapamiento
  /-- Normas de distinto rango: prevalece la superior. Con la Constitución,
      posible inconstitucionalidad. -/
  | jerarquia
  deriving Repr, DecidableEq

/-- Todas las condiciones de `xs` están en `ys`. -/
def incluidas (xs ys : List String) : Bool := xs.all (fun x => ys.contains x)

/-- ¿Contienen `xs` e `ys` dos condiciones declaradas mutuamente excluyentes? -/
def excluyen (excl : List (String × String)) (xs ys : List String) : Bool :=
  excl.any (fun p => (xs.contains p.1 && ys.contains p.2) || (xs.contains p.2 && ys.contains p.1))

/-- ¿Están `a` y `b` en conflicto, y de qué tipo? -/
def conflicto? (excl : List (String × String)) (a b : Norma) : Option TipoConflicto :=
  if a.sujeto == b.sujeto && a.conducta == b.conducta && opuestas a.modalidad b.modalidad
      && !(a.excepciones.contains b.articulo) && !(b.excepciones.contains a.articulo)
      && !(a.excepciones.any (fun e => b.condiciones.contains e))
      && !(b.excepciones.any (fun e => a.condiciones.contains e))
      && !(excluyen excl a.condiciones b.condiciones) then
    if a.rango != b.rango then
      let sup := if Rango.superior a.rango b.rango then a else b
      let inf := if Rango.superior a.rango b.rango then b else a
      if sup.reservaLegal && inf.rango == .ley then none else some .jerarquia
    else if incluidas a.condiciones b.condiciones && incluidas b.condiciones a.condiciones then
      some .antinomia
    else if incluidas a.condiciones b.condiciones || incluidas b.condiciones a.condiciones then
      some .especialidad
    else some .solapamiento
  else none

/-- Todos los pares en conflicto, en el orden de la lista (cada par una vez). -/
def conflictos (excl : List (String × String)) : List Norma → List (String × String × TipoConflicto)
  | [] => []
  | a :: rest =>
      rest.filterMap (fun b => (conflicto? excl a b).map (fun t => (a.articulo, b.articulo, t)))
        ++ conflictos excl rest

/-- Conflictos entre las normas de dos fuentes distintas (cada par una vez). -/
def conflictosEntre (excl : List (String × String)) (xs ys : List Norma) :
    List (String × String × TipoConflicto) :=
  xs.foldr (fun a acc =>
    ys.filterMap (fun b => (conflicto? excl a b).map (fun t => (a.articulo, b.articulo, t))) ++ acc) []

/-- Artículo que prevalece en un conflicto, si el criterio lo determina:
    la norma superior (jerarquía) o la más específica (especialidad). -/
def prevalece (excl : List (String × String)) (a b : Norma) : Option String :=
  match conflicto? excl a b with
  | some .jerarquia => some (if Rango.superior a.rango b.rango then a.articulo else b.articulo)
  | some .especialidad =>
      some (if incluidas a.condiciones b.condiciones then b.articulo else a.articulo)
  | _ => none

/-- ¿Es el conflicto una posible inconstitucionalidad? -/
def posibleInconstitucionalidad (excl : List (String × String)) (a b : Norma) : Bool :=
  conflicto? excl a b == some .jerarquia && (a.rango == .constitucion || b.rango == .constitucion)

/-- Una remisión es interna si es un id de artículo: empieza con dígito, o con `t` y dígito. -/
def esInterna (r : String) : Bool :=
  match r.toList with
  | c :: rest => c.isDigit || (c == 't' && (match rest with
      | d :: _ => d.isDigit
      | [] => false))
  | [] => false

/-- Remisiones internas a artículos que no están en `vigentes`. -/
def remisionesRotas (ns : List Norma) (vigentes : List String) : List (String × String) :=
  ns.foldr
    (fun n acc =>
      (n.remiteA.filter (fun r => esInterna r && !vigentes.contains r)).map (fun r => (n.articulo, r))
        ++ acc)
    []

/-! ## Comprobaciones del propio análisis -/

private def nA : Norma :=
  { articulo := "x", inciso := 1, modalidad := .obligacion, sujeto := "empleador",
    conducta := "pagar", condiciones := ["c1"], excepciones := [], remiteA := ["999", "ley-1:2", "5"] }
private def nB : Norma :=
  { nA with articulo := "y", modalidad := .prohibicion }
private def nC : Norma :=
  { nA with articulo := "z", modalidad := .prohibicion, condiciones := ["c1", "c2"] }
private def nD : Norma :=
  { nA with articulo := "w", modalidad := .prohibicion, excepciones := ["c1"] }

private def nE : Norma :=
  { nA with articulo := "v", modalidad := .prohibicion, condiciones := ["c2"] }

example : conflicto? [] nA nB = some .antinomia := by decide
example : conflicto? [] nA nC = some .especialidad := by decide
example : conflicto? [] nA nD = none := by decide
example : conflicto? [] nA nA = none := by decide
example : conflicto? [] nA nE = some .solapamiento := by decide
example : conflicto? [("c1", "c2")] nA nE = none := by decide
example : remisionesRotas [nA] ["5"] = [("x", "999")] := by decide

-- Jerarquía: un reglamento que prohíbe lo que la ley obliga cede ante la ley,
-- aunque sus condiciones sean más específicas.
private def nR : Norma := { nC with articulo := "r", rango := .reglamento }
example : conflicto? [] nA nR = some .jerarquia := by decide
example : prevalece [] nA nR = some "x" := by decide
example : posibleInconstitucionalidad [] nA nR = false := by decide
-- Una norma constitucional contra una ley: posible inconstitucionalidad, y prevalece la Constitución.
private def nK : Norma := { nB with articulo := "cpr-19", rango := .constitucion }
example : posibleInconstitucionalidad [] nA nK = true := by decide
example : prevalece [] nA nK = some "cpr-19" := by decide
-- Con reserva legal, la ley que restringe a la norma constitucional no la contradice.
example : conflicto? [] nA { nK with reservaLegal := true } = none := by decide
-- Un derecho y una prohibición sobre la misma conducta se oponen.
example : conflicto? [] { nA with modalidad := .derecho } nB = some .antinomia := by decide
-- Entre normas del mismo rango se mantiene la especialidad.
example : prevalece [] nA nC = some "z" := by decide

end LeyesChile.Estructura
