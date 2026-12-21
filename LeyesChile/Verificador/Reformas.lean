import LeyesChile.Trabajo.Jornada

/-!
# Verificador de reformas: jornada de trabajo

Un proyecto de reforma cambia números: horas semanales, máximo diario, horas
extraordinarias, desconexión. Este módulo reúne esos números en `Parametros` y
define las **propiedades que el sistema debe conservar**. Para verificar una
reforma se escribe un nuevo valor de `Parametros` y se pide el informe: Lean
lista exactamente qué propiedades se rompen, y CI falla si el informe esperado
no coincide.

## Cómo usarlo

1. Copiar `vigente2028` con los valores del proyecto.
2. Escribir `example : informe miProyecto = [...] := by decide` con la lista que
   se espera; si el proyecto rompe algo más, la verificación falla y muestra qué.

## Resultado con la ley vigente

La ley que rige por completo desde 2028 ya rompe una propiedad: el día del
teletrabajador con horario libre no alcanza (ver `Trabajo/HorasExtra.lean`).
Se muestran tres proyectos ilustrativos: bajar a 36 horas no la arregla; bajar
el máximo diario a 9,5 horas sí; y bajar el máximo diario a 7 horas rompe otra
(la jornada ya no cabe en cinco días).
-/

namespace LeyesChile.Verificador

-- @fuente codigo-trabajo: 22, 28, 31, 34, 152-quater-j

/-- Números de la regulación de jornada, en minutos donde corresponde. -/
structure Parametros where
  /-- Jornada ordinaria semanal (horas, art. 22). -/
  horasSemanales : Nat
  /-- Máximo diario de jornada ordinaria (minutos, art. 28). -/
  maxDiario : Nat
  /-- Horas extraordinarias por día (minutos, art. 31). -/
  extraDiaria : Nat
  /-- Colación mínima (minutos, art. 34). -/
  colacion : Nat
  /-- Desconexión mínima del teletrabajador (minutos, art. 152 quáter J). -/
  desconexion : Nat
  /-- Días mínimos en que se distribuye la jornada (art. 28). -/
  diasMinimos : Nat
  /-- Jornada semanal máxima de un adolescente (horas, arts. 13 y 14). -/
  horasAdolescente : Nat
  deriving Repr

/-- Valores del texto consolidado que rige desde el 26-4-2028. -/
def vigente2028 : Parametros :=
  { horasSemanales := 40, maxDiario := 600, extraDiaria := 120, colacion := 30,
    desconexion := 720, diasMinimos := 5, horasAdolescente := 30 }

/-- Propiedades que una reforma debe conservar, con su nombre. -/
def propiedades : List (String × (Parametros → Bool)) :=
  [ ("jornada_cabe_en_dias_minimos",
      fun p => decide (p.horasSemanales * 60 ≤ p.diasMinimos * p.maxDiario)),
    ("dia_teletrabajador_alcanza",
      fun p => decide (p.maxDiario + p.extraDiaria + p.colacion + p.desconexion ≤ 24 * 60)),
    ("adolescente_no_supera_general",
      fun p => decide (p.horasAdolescente ≤ p.horasSemanales)),
    ("horas_extra_menores_que_jornada_diaria",
      fun p => decide (p.extraDiaria < p.maxDiario)),
    ("colacion_minima_positiva",
      fun p => decide (0 < p.colacion)) ]

/-- Nombres de las propiedades que no se cumplen. -/
def informe (p : Parametros) : List String :=
  (propiedades.filter (fun q => !q.2 p)).map (·.1)

/-- **La ley vigente desde 2028 rompe exactamente una propiedad.** -/
theorem informe_vigente : informe vigente2028 = ["dia_teletrabajador_alcanza"] := by decide

/-- Proyecto ilustrativo: 36 horas semanales. No arregla el día del teletrabajador. -/
def proyecto36 : Parametros := { vigente2028 with horasSemanales := 36 }
example : informe proyecto36 = ["dia_teletrabajador_alcanza"] := by decide

/-- Proyecto ilustrativo: máximo diario de 9,5 horas. Lo arregla sin romper nada. -/
def proyectoMaxDiario : Parametros := { vigente2028 with maxDiario := 570 }
example : informe proyectoMaxDiario = [] := by decide

/-- Proyecto ilustrativo: máximo diario de 7 horas. La jornada de 40 ya no cabe en 5 días. -/
def proyecto7Horas : Parametros := { vigente2028 with maxDiario := 420 }
example : informe proyecto7Horas = ["jornada_cabe_en_dias_minimos"] := by decide

/-- El valor de `vigente2028` coincide con la jornada calculada por fechas en `Jornada.lean`. -/
example : vigente2028.horasSemanales = LeyesChile.Trabajo.jornadaSemanalClave 20280426 := by decide

end LeyesChile.Verificador
