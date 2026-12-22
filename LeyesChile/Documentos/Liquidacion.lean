import LeyesChile.Trabajo.Remuneraciones
import LeyesChile.Trabajo.HorasExtra
import LeyesChile.Renta.SegundaCategoria

/-!
# Validador de documentos: liquidación de remuneraciones

Tercer validador, después del finiquito y la sentencia penal. Una liquidación
mensual se representa por sus **hechos** (sueldo, jornada, minutos
extraordinarios, ingreso mínimo, valor de la UTM) y sus **montos declarados**
(pago de horas extra, gratificación, descuentos, impuesto).
`Liquidacion.observaciones` devuelve la lista exacta de problemas detectados.

Reglas que aplica:

* Sueldo no inferior al ingreso mínimo, proporcional a la jornada (art. 44).
* Horas extraordinarias con recargo del 50 % (art. 32). El valor de la hora se
  calcula con la fórmula de la Dirección del Trabajo: sueldo mensual ÷ 30 × 28 ÷
  (4 × horas semanales).
* Gratificación mensual por el sistema del art. 50: 25 % de lo devengado en el mes,
  con tope de 4,75 ingresos mínimos anuales (un doceavo por mes).
* Topes de descuentos del art. 58, con sus dos lecturas del 45 %.
* Impuesto único de segunda categoría (Ley de la Renta, art. 43), con una
  tolerancia de una décima de UTM por redondeo.

Lo que no verifica: cotizaciones previsionales y de salud (tasas que fija cada
institución), otros haberes, ni que los hechos declarados sean ciertos.
-/

namespace LeyesChile.Documentos

open LeyesChile.Trabajo LeyesChile.Renta

structure Liquidacion where
  sueldoBase : Nat
  ingresoMinimo : Nat
  jornadaSemanal : Nat        -- horas pactadas
  jornadaMaxima : Nat         -- horas de la jornada ordinaria máxima vigente
  minutosExtra : Nat
  valorUTM : Nat
  /-- ¿Se paga gratificación mensual por el sistema del art. 50? -/
  gratificacionArt50 : Bool
  -- Montos declarados:
  pagoExtraDeclarado : Nat
  gratificacionDeclarada : Nat
  cotizacionesObligatorias : Nat
  descuentos : Descuentos
  impuestoDeclarado : Nat
  deriving Repr

inductive ObservacionLiquidacion where
  | sueldoBajoElMinimo (debido : Nat)
  | horasExtraInferiores (declarado debido : Nat)
  | gratificacionInferior (declarada debida : Nat)
  | mutuosSobre30
  | voluntariosSobre15
  /-- Excede el 45 % en ambas lecturas del art. 58. -/
  | descuentosSobre45
  /-- Excede el 45 % sólo si se cuentan los descuentos obligatorios. -/
  | tope45DependeDeLectura
  | impuestoIncorrecto (declarado esperado : Nat)
  deriving Repr, DecidableEq

/-- Valor de la hora ordinaria (fórmula de la Dirección del Trabajo). -/
def valorHora (sueldo horasSemanales : Nat) : Nat := sueldo * 28 / (30 * 4 * horasSemanales)

def Liquidacion.extraDebido (l : Liquidacion) : Nat :=
  pagoHorasExtra (valorHora l.sueldoBase l.jornadaSemanal) l.minutosExtra

/-- Total imponible del mes. -/
def Liquidacion.imponible (l : Liquidacion) : Nat :=
  l.sueldoBase + l.pagoExtraDeclarado + l.gratificacionDeclarada

/-- Gratificación mensual mínima por el art. 50. -/
def Liquidacion.gratificacionDebida (l : Liquidacion) : Nat :=
  min ((l.sueldoBase + l.pagoExtraDeclarado) * 25 / 100) (l.ingresoMinimo * 475 / 100 / 12)

/-- Impuesto esperado, en pesos. -/
def Liquidacion.impuestoEsperado (l : Liquidacion) : Nat :=
  let base := l.imponible - l.cotizacionesObligatorias
  let decimas := base * 10 / l.valorUTM
  impuesto decimas * l.valorUTM / 10000

def distancia (a b : Nat) : Nat := (a - b) + (b - a)

def Liquidacion.observaciones (l : Liquidacion) : List ObservacionLiquidacion :=
  let minimo := l.ingresoMinimo * l.jornadaSemanal / l.jornadaMaxima
  let d := l.descuentos
  let rem := l.imponible
  (if sueldoRespetaMinimo l.sueldoBase l.ingresoMinimo l.jornadaSemanal l.jornadaMaxima then []
   else [.sueldoBajoElMinimo minimo]) ++
  (if l.pagoExtraDeclarado < l.extraDebido then [.horasExtraInferiores l.pagoExtraDeclarado l.extraDebido]
   else []) ++
  (if l.gratificacionArt50 && l.gratificacionDeclarada < l.gratificacionDebida then
     [.gratificacionInferior l.gratificacionDeclarada l.gratificacionDebida] else []) ++
  (if 100 * d.mutuosEmpleador > 30 * rem then [.mutuosSobre30] else []) ++
  (if 100 * d.voluntarios > 15 * rem then [.voluntariosSobre15] else []) ++
  (let lit := decide (100 * sujetoAlTope .literal d ≤ 45 * rem)
   let dt := decide (100 * sujetoAlTope .direccionDelTrabajo d ≤ 45 * rem)
   if !dt then [.descuentosSobre45] else if !lit then [.tope45DependeDeLectura] else []) ++
  (if distancia l.impuestoDeclarado l.impuestoEsperado > l.valorUTM / 10 then
     [.impuestoIncorrecto l.impuestoDeclarado l.impuestoEsperado] else [])

/-- Liquidación de ejemplo: $1.200.000 de sueldo, 42 horas, 10 horas extra, ingreso
    mínimo ilustrativo de $530.000, UTM de $68.000. -/
def liquidacionEjemplo : Liquidacion :=
  { sueldoBase := 1200000, ingresoMinimo := 530000, jornadaSemanal := 42, jornadaMaxima := 42,
    minutosExtra := 600, valorUTM := 68000, gratificacionArt50 := true,
    pagoExtraDeclarado := 99990, gratificacionDeclarada := 209791,
    cotizacionesObligatorias := 260000,
    descuentos := { obligatorios := 260000, mutuosEmpleador := 0, viviendaEducacion := 0, voluntarios := 50000 },
    impuestoDeclarado := 13056 }

set_option maxRecDepth 100000

theorem Liquidacion.ejemplo_coherente : liquidacionEjemplo.observaciones = [] := by native_decide

/-- Horas extra y gratificación pagadas de menos, descuentos voluntarios sobre el 15 %
    e impuesto omitido. -/
theorem Liquidacion.ejemplo_con_errores :
    Liquidacion.observaciones { liquidacionEjemplo with pagoExtraDeclarado := 80000, gratificacionDeclarada := 150000, descuentos := { obligatorios := 260000, mutuosEmpleador := 0, viviendaEducacion := 0, voluntarios := 300000 }, impuestoDeclarado := 0 } =
      [.horasExtraInferiores 80000 99990, .gratificacionInferior 150000 209791, .voluntariosSobre15,
       .impuestoIncorrecto 0 10064] := by native_decide

/-- Descuentos que superan el 45 % sólo si se cuentan los obligatorios. -/
theorem Liquidacion.ejemplo_tope45 :
    Liquidacion.observaciones { liquidacionEjemplo with descuentos := { obligatorios := 500000, mutuosEmpleador := 0, viviendaEducacion := 0, voluntarios := 200000 } } =
      [.tope45DependeDeLectura] := by native_decide

/-- Media jornada pagada bajo el mínimo proporcional. -/
theorem Liquidacion.ejemplo_bajo_minimo :
    (Liquidacion.observaciones { liquidacionEjemplo with sueldoBase := 250000, jornadaSemanal := 21, minutosExtra := 0, pagoExtraDeclarado := 0, gratificacionArt50 := false, gratificacionDeclarada := 0, cotizacionesObligatorias := 0, descuentos := { obligatorios := 0, mutuosEmpleador := 0, viviendaEducacion := 0, voluntarios := 0 }, impuestoDeclarado := 0 }).head? =
      some (.sueldoBajoElMinimo 265000) := by native_decide

end LeyesChile.Documentos
