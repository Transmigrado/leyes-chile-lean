-- Archivo generado por scripts/estructura.py a partir de
-- fuentes/codigo-procesal-penal/estructura/libro-3.json. No editar a mano.
import LeyesChile.Nucleo.Deontico

namespace LeyesChile.Estructura.CodigoProcesalPenal.Libro3

open LeyesChile.Estructura

/-- Art. 352 (deontico). -/
def a_352 : List Norma := [
  { articulo := "352", inciso := 1, modalidad := .derecho, sujeto := "otro:intervinientes", conducta := "recurrir",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 353 (computable). -/
def a_353 : List Norma := [
  { articulo := "353", inciso := 1, modalidad := .plazo, sujeto := "otro:intervinientes", conducta := "recurrir",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 354 (procedimental). -/
def a_354 : List Norma := [
  { articulo := "354", inciso := 1, modalidad := .permiso, sujeto := "otro:intervinientes", conducta := "renunciar_recursos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 355 (deontico). -/
def a_355 : List Norma := [
  { articulo := "355", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "suspender_ejecucion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 356 (deontico). -/
def a_356 : List Norma := [
  { articulo := "356", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "suspender_vista_por_integracion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 357 (deontico). -/
def a_357 : List Norma := [
  { articulo := "357", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "suspender_vista",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 358 (procedimental). -/
def a_358 : List Norma := [
  { articulo := "358", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "conocer_en_audiencia_publica",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 359 (procedimental). -/
def a_359 : List Norma := [
  { articulo := "359", inciso := 1, modalidad := .permiso, sujeto := "otro:intervinientes", conducta := "rendir_prueba_en_nulidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 360 (deontico). -/
def a_360 : List Norma := [
  { articulo := "360", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "exceder_lo_pedido",
    condiciones := ["recurre_solo_el_imputado"], excepciones := [], remiteA := [] }
]

/-- Art. 361 (remision). -/
def a_361 : List Norma := [
  { articulo := "361", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_supletoriamente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 362 (computable). -/
def a_362 : List Norma := [
  { articulo := "362", inciso := 1, modalidad := .plazo, sujeto := "otro:intervinientes", conducta := "reponer",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 363 (procedimental). -/
def a_363 : List Norma := [
  { articulo := "363", inciso := 1, modalidad := .plazo, sujeto := "otro:intervinientes", conducta := "reponer",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 364 (deontico). -/
def a_364 : List Norma := [
  { articulo := "364", inciso := 1, modalidad := .prohibicion, sujeto := "otro:intervinientes", conducta := "apelar",
    condiciones := ["resolucion_de_tribunal_oral"], excepciones := [], remiteA := [] }
]

/-- Art. 365 (procedimental). -/
def a_365 : List Norma := [
  { articulo := "365", inciso := 1, modalidad := .obligacion, sujeto := "otro:intervinientes", conducta := "apelar",
    condiciones := ["resolucion_de_juez_de_garantia"], excepciones := [], remiteA := [] }
]

/-- Art. 366 (computable). -/
def a_366 : List Norma := [
  { articulo := "366", inciso := 1, modalidad := .plazo, sujeto := "otro:intervinientes", conducta := "apelar",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 367 (procedimental). -/
def a_367 : List Norma := [
  { articulo := "367", inciso := 1, modalidad := .obligacion, sujeto := "otro:intervinientes", conducta := "apelar",
    condiciones := ["resolucion_de_juez_de_garantia"], excepciones := [], remiteA := [] }
]

/-- Art. 368 (deontico). -/
def a_368 : List Norma := [
  { articulo := "368", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "suspender_ejecucion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 369 (procedimental). -/
def a_369 : List Norma := [
  { articulo := "369", inciso := 1, modalidad := .derecho, sujeto := "otro:intervinientes", conducta := "recurrir_de_hecho",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 370 (deontico). -/
def a_370 : List Norma := [
  { articulo := "370", inciso := 1, modalidad := .permiso, sujeto := "otro:intervinientes", conducta := "apelar",
    condiciones := ["resolucion_de_juez_de_garantia"], excepciones := [], remiteA := [] }
]

/-- Art. 371 (procedimental). -/
def a_371 : List Norma := [
  { articulo := "371", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "remitir_antecedentes",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 372 (computable). -/
def a_372 : List Norma := [
  { articulo := "372", inciso := 1, modalidad := .plazo, sujeto := "otro:intervinientes", conducta := "interponer_nulidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 373 (deontico). -/
def a_373 : List Norma := [
  { articulo := "373", inciso := 1, modalidad := .nulidad, sujeto := "tribunal", conducta := "anular_juicio",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 374 (deontico). -/
def a_374 : List Norma := [
  { articulo := "374", inciso := 1, modalidad := .nulidad, sujeto := "tribunal", conducta := "anular_juicio",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 375 (deontico). -/
def a_375 : List Norma := [
  { articulo := "375", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "anular_por_defecto_no_esencial",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 376 (organico). -/
def a_376 : List Norma := [
  { articulo := "376", inciso := 1, modalidad := .competencia, sujeto := "otro:corte_suprema", conducta := "conocer_nulidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 377 (procedimental). -/
def a_377 : List Norma := [
  { articulo := "377", inciso := 1, modalidad := .obligacion, sujeto := "otro:intervinientes", conducta := "preparar_recurso",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 378 (procedimental). -/
def a_378 : List Norma := [
  { articulo := "378", inciso := 1, modalidad := .obligacion, sujeto := "otro:intervinientes", conducta := "fundar_recurso",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 379 (deontico). -/
def a_379 : List Norma := [
  { articulo := "379", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "suspender_ejecucion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 380 (procedimental). -/
def a_380 : List Norma := [
  { articulo := "380", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "declarar_admisibilidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 381 (procedimental). -/
def a_381 : List Norma := [
  { articulo := "381", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "remitir_antecedentes",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 382 (computable). -/
def a_382 : List Norma := [
  { articulo := "382", inciso := 1, modalidad := .plazo, sujeto := "otro:intervinientes", conducta := "adherir_al_recurso",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 383 (procedimental). -/
def a_383 : List Norma := [
  { articulo := "383", inciso := 1, modalidad := .obligacion, sujeto := "otro:corte_de_apelaciones", conducta := "declarar_admisibilidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 384 (computable). -/
def a_384 : List Norma := [
  { articulo := "384", inciso := 1, modalidad := .plazo, sujeto := "otro:corte_de_apelaciones", conducta := "fallar_nulidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 385 (procedimental). -/
def a_385 : List Norma := [
  { articulo := "385", inciso := 1, modalidad := .permiso, sujeto := "otro:corte_de_apelaciones", conducta := "dictar_sentencia_de_reemplazo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 386 (procedimental). -/
def a_386 : List Norma := [
  { articulo := "386", inciso := 1, modalidad := .obligacion, sujeto := "otro:corte_de_apelaciones", conducta := "ordenar_nuevo_juicio",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 387 (deontico). -/
def a_387 : List Norma := [
  { articulo := "387", inciso := 1, modalidad := .prohibicion, sujeto := "otro:intervinientes", conducta := "recurrir_contra_nulidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

def bloque0 : List Norma := a_352 ++ a_353 ++ a_354 ++ a_355 ++ a_356 ++ a_357 ++ a_358 ++ a_359 ++ a_360 ++ a_361 ++ a_362 ++ a_363 ++ a_364 ++ a_365 ++ a_366 ++ a_367 ++ a_368 ++ a_369 ++ a_370 ++ a_371 ++ a_372 ++ a_373 ++ a_374 ++ a_375 ++ a_376 ++ a_377 ++ a_378 ++ a_379 ++ a_380 ++ a_381 ++ a_382 ++ a_383 ++ a_384 ++ a_385 ++ a_386 ++ a_387

def normas : List Norma := bloque0

def articulos : List String := ["352", "353", "354", "355", "356", "357", "358", "359", "360", "361", "362", "363", "364", "365", "366", "367", "368", "369", "370", "371", "372", "373", "374", "375", "376", "377", "378", "379", "380", "381", "382", "383", "384", "385", "386", "387"]

end LeyesChile.Estructura.CodigoProcesalPenal.Libro3
