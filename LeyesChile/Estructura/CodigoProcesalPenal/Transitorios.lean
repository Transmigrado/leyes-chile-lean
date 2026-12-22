-- Archivo generado por scripts/estructura.py a partir de
-- fuentes/codigo-procesal-penal/estructura/transitorios.json. No editar a mano.
import LeyesChile.Nucleo.Deontico

namespace LeyesChile.Estructura.CodigoProcesalPenal.Transitorios

open LeyesChile.Estructura

/-- Art. t1 (remision). -/
def a_t1 : List Norma := [
  { articulo := "t1", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_penas_entre_procedimientos",
    condiciones := [], excepciones := [], remiteA := [] }
]

def bloque0 : List Norma := a_t1

def normas : List Norma := bloque0

def articulos : List String := ["t1"]

end LeyesChile.Estructura.CodigoProcesalPenal.Transitorios
