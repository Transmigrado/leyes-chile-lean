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

structure Norma where
  articulo : String
  inciso : Nat
  modalidad : Modalidad
  sujeto : String
  conducta : String
  condiciones : List String
  excepciones : List String
  remiteA : List String
  deriving Repr

/-- Modalidades incompatibles sobre una misma conducta. -/
def opuestas : Modalidad → Modalidad → Bool
  | .obligacion, .prohibicion => true
  | .prohibicion, .obligacion => true
  | .permiso, .prohibicion => true
  | .prohibicion, .permiso => true
  | _, _ => false

inductive TipoConflicto where
  | antinomia
  | especialidad
  | solapamiento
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
    if incluidas a.condiciones b.condiciones && incluidas b.condiciones a.condiciones then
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

end LeyesChile.Estructura
