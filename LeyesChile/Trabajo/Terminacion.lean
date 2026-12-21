import LeyesChile.Nucleo.Plazos
import LeyesChile.Trabajo.Despido

/-!
# Código del Trabajo — inasistencias (art. 160 n.º 3), fuero (art. 174) y finiquito (art. 177)

* **Art. 160 n.º 3.** Despido sin indemnización por no concurrir sin causa
  justificada "durante dos días seguidos, dos lunes en el mes o un total de tres
  días durante igual período de tiempo".
* **Art. 174.** Al trabajador con fuero sólo se le puede despedir con autorización
  judicial previa, y el juez sólo puede darla por las causales del art. 159 n.º 4
  y 5 y las del art. 160.
* **Art. 177.** El finiquito debe otorgarse y su pago ponerse a disposición del
  trabajador "dentro de diez días hábiles, contados desde la separación".

## Hallazgos

* **"Dos días seguidos" (art. 160 n.º 3).** Faltar un viernes y el lunes
  siguiente son dos días de trabajo seguidos, pero no dos días calendario
  seguidos. La causal se configura en una lectura y no en la otra.
* **"Igual período de tiempo".** Si es el mes calendario, faltar el 28-1, el 2-2 y
  el 4-2 no configura la causal; si son 30 días corridos, sí.
* **Fuero (art. 174).** Ni la causal de necesidades de la empresa ni el desahucio
  pueden autorizarse: al trabajador con fuero no se le puede despedir sin
  invocar una conducta suya o el término del plazo o de la obra.
* **Plazo del finiquito (art. 177).** La ley no dice qué días son hábiles. Con
  separación el lunes 21-12-2026, el plazo vence el 4-1-2027 contando lunes a
  sábado y el 6-1-2027 contando lunes a viernes.
-/

namespace LeyesChile.Trabajo

open LeyesChile

-- @fuente codigo-trabajo: 160, 174, 177

/-! ## Inasistencias (art. 160 n.º 3) -/

/-- Lectura de "dos días seguidos". -/
inductive LecturaSeguidos where
  /-- Dos días calendario consecutivos. -/
  | calendario
  /-- Dos días de trabajo consecutivos (lunes a viernes, sin feriados). -/
  | laborales
  deriving Repr, DecidableEq

/-- Lectura de "igual período de tiempo" para los tres días. -/
inductive LecturaPeriodo where
  /-- El mismo mes calendario. -/
  | mesCalendario
  /-- Cualquier ventana de 30 días corridos. -/
  | treintaDias
  deriving Repr, DecidableEq

def dosSeguidos (l : LecturaSeguidos) (fer : List Nat) (faltas : List Nat) : Bool :=
  faltas.any (fun d =>
    match l with
    | .calendario => faltas.contains (d + 1)
    | .laborales => faltas.contains (siguienteHabil .administrativo fer d 7))

def mismoMes (a b : Fecha) : Bool := a.anio == b.anio && a.mes == b.mes

def dosLunesEnElMes (faltas : List Fecha) : Bool :=
  faltas.any (fun f =>
    diaSemana f.dia0 == 0 &&
      (faltas.filter (fun g => mismoMes f g && diaSemana g.dia0 == 0)).length ≥ 2)

def tresEnElPeriodo (l : LecturaPeriodo) (faltas : List Fecha) : Bool :=
  faltas.any (fun f =>
    match l with
    | .mesCalendario => (faltas.filter (fun g => mismoMes f g)).length ≥ 3
    | .treintaDias =>
        (faltas.filter (fun g => f.dia0 ≤ g.dia0 && g.dia0 < f.dia0 + 30)).length ≥ 3)

/-- ¿Configuran las inasistencias la causal del art. 160 n.º 3? -/
def causalInasistencia (ls : LecturaSeguidos) (lp : LecturaPeriodo) (fer : List Nat)
    (faltas : List Fecha) : Bool :=
  dosSeguidos ls fer (faltas.map Fecha.dia0) || dosLunesEnElMes faltas || tresEnElPeriodo lp faltas

set_option maxRecDepth 100000

/-- Viernes 8-1-2027 y lunes 11-1-2027. -/
def faltasViernesLunes : List Fecha := [⟨2027, 1, 8⟩, ⟨2027, 1, 11⟩]

/-- **Hallazgo:** viernes y lunes son "seguidos" sólo en la lectura laboral. -/
theorem viernes_lunes :
    causalInasistencia .calendario .mesCalendario [] faltasViernesLunes = false ∧
    causalInasistencia .laborales .mesCalendario [] faltasViernesLunes = true := by decide

/-- Jueves 28-1, martes 2-2 y jueves 4-2 de 2027. -/
def faltasCruzanMes : List Fecha := [⟨2027, 1, 28⟩, ⟨2027, 2, 2⟩, ⟨2027, 2, 4⟩]

/-- **Hallazgo:** tres faltas en 30 días que cruzan el cambio de mes. -/
theorem tres_faltas_cruzan_mes :
    causalInasistencia .calendario .mesCalendario [] faltasCruzanMes = false ∧
    causalInasistencia .calendario .treintaDias [] faltasCruzanMes = true := by decide

/-- Faltas el 1, el 15 y el 31 de enero: tres en el mes calendario, pero no tres
    dentro de 30 días corridos. -/
example : tresEnElPeriodo .treintaDias [⟨2027, 1, 1⟩, ⟨2027, 1, 15⟩, ⟨2027, 1, 31⟩] = false ∧
    tresEnElPeriodo .mesCalendario [⟨2027, 1, 1⟩, ⟨2027, 1, 15⟩, ⟨2027, 1, 31⟩] = true := by decide

/-! Con el ejemplo anterior y `tres_faltas_cruzan_mes`, ninguna de las dos lecturas
de "igual período" incluye a la otra: cada una configura la causal en un caso
en que la otra no. -/

/-! ## Fuero (art. 174) -/

/-- Causales por las que el juez puede autorizar el despido de un trabajador con fuero. -/
def autorizablePorJuez : Causal → Bool
  | .art159 n => n == 4 || n == 5
  | .art160 _ => true
  | _ => false

/-- **Con fuero no hay despido por necesidades de la empresa ni desahucio.** -/
theorem fuero_excluye_161 :
    autorizablePorJuez .necesidadesEmpresa = false ∧ autorizablePorJuez .desahucio = false := by decide

/-- El mutuo acuerdo y la renuncia (art. 159 n.º 1 y 2) no son despidos y no
    requieren autorización. -/
example : autorizablePorJuez (.art159 1) = false ∧ autorizablePorJuez (.art159 2) = false := by decide

/-! ## Plazo del finiquito (art. 177) -/

def venceFiniquito (c : Calendario) (fer : List Nat) (separacion : Fecha) : Nat :=
  sumarHabiles c fer separacion.dia0 10

def feriadosFiniquito : List Nat := [Fecha.dia0 ⟨2026, 12, 25⟩, Fecha.dia0 ⟨2027, 1, 1⟩]

/-- **Hallazgo:** el plazo del finiquito depende de qué días se tengan por hábiles. -/
theorem finiquito_dos_vencimientos :
    venceFiniquito .judicial feriadosFiniquito ⟨2026, 12, 21⟩ = Fecha.dia0 ⟨2027, 1, 4⟩ ∧
    venceFiniquito .administrativo feriadosFiniquito ⟨2026, 12, 21⟩ = Fecha.dia0 ⟨2027, 1, 6⟩ := by
  decide

end LeyesChile.Trabajo
