import LeyesChile.Trabajo.Terminacion
import LeyesChile.Trabajo.NulidadDespido
import LeyesChile.Cruces.LicenciaDespido

/-!
# Validador de documentos: finiquito por despido

Un finiquito se representa por sus **hechos** (fechas, causal, remuneración,
fuero, licencia, cotizaciones) y sus **montos declarados**. `observaciones`
devuelve la lista exacta de problemas que el modelo de la ley detecta; una lista
vacía significa que el documento es coherente con las reglas formalizadas.

Reglas que aplica:

* Indemnización por años de servicio y sustitutiva del aviso (arts. 161, 162,
  163, 172 y art. 7 transitorio; ver `Trabajo/Despido.lean`).
* Plazo de 10 días hábiles para otorgar el finiquito (art. 177), con las dos
  lecturas de "día hábil".
* Prohibición de invocar el art. 161 durante una licencia (art. 161 inc. final).
* Despido de trabajador con fuero sin una causal que el juez pueda autorizar
  (art. 174).
* Cotizaciones impagas: el despido no produce efecto (art. 162 inc. 5).

Lo que no verifica: que los hechos declarados sean verdaderos, ni el monto de
vacaciones, remuneraciones pendientes u otros conceptos que no están
formalizados todavía.
-/

namespace LeyesChile.Documentos

open LeyesChile LeyesChile.Trabajo LeyesChile.Cruces

structure Finiquito where
  despido : Despido
  fechaSeparacion : Fecha
  fechaOtorgamiento : Fecha
  feriados : List Nat
  tieneFuero : Bool
  conLicencia : Bool
  cotizacionesImpagas : Nat
  /-- Montos que declara el documento. -/
  iasDeclarada : Nat
  avisoDeclarado : Nat
  deriving Repr

/-- Observaciones del validador. -/
inductive Observacion where
  | iasInferiorALaLegal (declarada debida : Nat)
  | avisoInferiorAlDebido (declarado debido : Nat)
  | fueraDePlazoEnAmbasLecturas
  /-- Dentro de plazo sólo si los sábados son hábiles (lectura judicial). -/
  | plazoDependeDeLectura
  | causal161ConLicencia
  | fueroSinCausalAutorizable
  | despidoSinEfectoPorCotizaciones (monto : Nat)
  deriving Repr, DecidableEq

def observaciones (f : Finiquito) : List Observacion :=
  let d := f.despido
  let ias := if procedeIAS d then iasQueCorresponde d else 0
  let aviso := sustitutivaAviso d
  let otorg := f.fechaOtorgamiento.dia0
  let venceJ := venceFiniquito .judicial f.feriados f.fechaSeparacion
  let venceA := venceFiniquito .administrativo f.feriados f.fechaSeparacion
  (if f.iasDeclarada < ias then [.iasInferiorALaLegal f.iasDeclarada ias] else []) ++
  (if f.avisoDeclarado < aviso then [.avisoInferiorAlDebido f.avisoDeclarado aviso] else []) ++
  (if venceJ < otorg && venceA < otorg then [.fueraDePlazoEnAmbasLecturas]
   else if venceA < otorg || venceJ < otorg then [.plazoDependeDeLectura] else []) ++
  (if f.conLicencia && !invocableConLicencia d.causal then [.causal161ConLicencia] else []) ++
  (if f.tieneFuero && !autorizablePorJuez d.causal then [.fueroSinCausalAutorizable] else []) ++
  (if despidoProduceEfecto f.cotizacionesImpagas then [] else
     [.despidoSinEfectoPorCotizaciones f.cotizacionesImpagas])

set_option maxRecDepth 100000

/-- Despido por necesidades de la empresa: 15 años y 8 meses, $2.000.000, UF $40.000,
    ingreso en 2010 (con tope de 11 años), sin aviso. -/
def despidoEjemplo : Despido :=
  { causal := .necesidadesEmpresa, mesesServicio := 15 * 12 + 8, remuneracion := 2000000,
    valorUF := 40000, fechaIngreso := ⟨2010, 3, 1⟩, iasPactada := 0, conAvisoPrevio := false,
    declaradoInjustificado := false, sinMotivoPlausible := false }

def feriadosEjemplo : List Nat := [Fecha.dia0 ⟨2026, 12, 25⟩, Fecha.dia0 ⟨2027, 1, 1⟩]

/-- Un finiquito correcto: 11 años × $2.000.000 y un mes de aviso, otorgado a tiempo. -/
def finiquitoCorrecto : Finiquito :=
  { despido := despidoEjemplo, fechaSeparacion := ⟨2026, 12, 21⟩,
    fechaOtorgamiento := ⟨2026, 12, 30⟩, feriados := feriadosEjemplo, tieneFuero := false,
    conLicencia := false, cotizacionesImpagas := 0,
    iasDeclarada := 22000000, avisoDeclarado := 2000000 }

theorem finiquito_correcto_sin_observaciones : observaciones finiquitoCorrecto = [] := by decide

/-- Un finiquito con errores: paga 10 años en vez del tope de 11, omite el aviso,
    se otorga el 5-1-2027 (tarde si los sábados son hábiles, a tiempo si no), el
    trabajador estaba con licencia y hay cotizaciones impagas. -/
def finiquitoConErrores : Finiquito :=
  { finiquitoCorrecto with
    fechaOtorgamiento := ⟨2027, 1, 5⟩, conLicencia := true, cotizacionesImpagas := 350000,
    iasDeclarada := 20000000, avisoDeclarado := 0 }

theorem finiquito_con_errores :
    observaciones finiquitoConErrores =
      [.iasInferiorALaLegal 20000000 22000000, .avisoInferiorAlDebido 0 2000000,
       .plazoDependeDeLectura, .causal161ConLicencia,
       .despidoSinEfectoPorCotizaciones 350000] := by decide

/-- Otorgado el 8-1-2027 queda fuera de plazo en ambas lecturas. -/
example : observaciones { finiquitoCorrecto with fechaOtorgamiento := ⟨2027, 1, 8⟩ } =
    [.fueraDePlazoEnAmbasLecturas] := by decide

/-- Un despido por el art. 160 no da derecho a indemnización: declarar 0 no es un error. -/
example : observaciones { finiquitoCorrecto with
    despido := { despidoEjemplo with causal := .art160 1 }, iasDeclarada := 0, avisoDeclarado := 0 } = [] := by
  decide

/-- Con fuero, el despido por necesidades de la empresa no puede autorizarse. -/
example : observaciones { finiquitoCorrecto with tieneFuero := true } =
    [.fueroSinCausalAutorizable] := by decide

end LeyesChile.Documentos
