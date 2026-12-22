-- Archivo generado por scripts/estructura.py. No editar a mano.
import LeyesChile.Estructura.Ley18216.Ley
import LeyesChile.Nucleo.Deontico

/-!
# Ley 18.216: lectura estructural (nivel 1)

Los teoremas de este archivo verifican, de forma independiente del script de
Python que los propone, la lista exacta de conflictos deónticos candidatos y
de remisiones a artículos inexistentes o derogados. Se prueban con
`native_decide` (evaluación compilada) por el tamaño de los datos.
-/

namespace LeyesChile.Estructura.Ley18216

open LeyesChile.Estructura

def normas : List Norma := Ley.normas

def vigentes0 : List String := ["1", "2", "2-bis", "3", "4", "5", "7", "8", "9", "10", "11", "12", "12-bis", "12-ter", "13", "13-bis", "14", "15", "15-bis", "16", "17", "17-bis", "17-ter", "17-quater", "18", "20", "20-bis", "21", "22", "23", "23-bis", "23-bis-a", "23-ter", "23-quater", "23-quinquies", "23-sexies", "23-septies", "23-octies", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40"]
def vigentes : List String := vigentes0

/-- Remisiones internas a artículos que no existen o no están vigentes. -/
theorem remisiones_rotas :
    remisionesRotas normas vigentes = [] := by
  native_decide

/-- Pares de condiciones mutuamente excluyentes (fuentes/ley-18216/vocabulario.json). -/
def excluyentes : List (String × String) := []

def esperados0 : List (String × String × TipoConflicto) := [
    ("1", "1", TipoConflicto.especialidad),
    ("4", "4", TipoConflicto.solapamiento),
    ("8", "8", TipoConflicto.solapamiento)]
def esperados : List (String × String × TipoConflicto) := esperados0

/-- Conflictos deónticos candidatos: antinomias, especialidad y solapamientos. -/
theorem conflictos_candidatos : conflictos excluyentes normas = esperados := by
  native_decide

theorem total_normas : normas.length = 59 := by native_decide

end LeyesChile.Estructura.Ley18216
