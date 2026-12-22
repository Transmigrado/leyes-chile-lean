-- Archivo generado por scripts/estructura.py a partir de
-- fuentes/codigo-procesal-penal/estructura/libro-4.json. No editar a mano.
import LeyesChile.Nucleo.Deontico

namespace LeyesChile.Estructura.CodigoProcesalPenal.Libro4

open LeyesChile.Estructura

/-- Art. 388 (computable). -/
def a_388 : List Norma := [
  { articulo := "388", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_procedimiento_simplificado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 389 (remision). -/
def a_389 : List Norma := [
  { articulo := "389", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_supletoriamente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 390 (procedimental). -/
def a_390 : List Norma := [
  { articulo := "390", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "presentar_requerimiento",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 391 (procedimental). -/
def a_391 : List Norma := [
  { articulo := "391", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "cumplir_requisitos_de_requerimiento",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 392 (computable). -/
def a_392 : List Norma := [
  { articulo := "392", inciso := 1, modalidad := .otra, sujeto := "juez", conducta := "aplicar_procedimiento_monitorio",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 393 (computable). -/
def a_393 : List Norma := [
  { articulo := "393", inciso := 1, modalidad := .plazo, sujeto := "juez", conducta := "citar_audiencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 393-bis (procedimental). -/
def a_393_bis : List Norma := [
  { articulo := "393-bis", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "requerir_en_flagrancia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 394 (procedimental). -/
def a_394 : List Norma := [
  { articulo := "394", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "relatar_requerimiento",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 395 (procedimental). -/
def a_395 : List Norma := [
  { articulo := "395", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "resolver_inmediatamente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 395-bis (procedimental). -/
def a_395_bis : List Norma := [
  { articulo := "395-bis", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "preparar_juicio_simplificado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 396 (procedimental). -/
def a_396 : List Norma := [
  { articulo := "396", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "realizar_juicio_simplificado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 397 (remision). -/
def a_397 : List Norma := [
  { articulo := "397", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "penar_reiteracion_de_faltas",
    condiciones := [], excepciones := [], remiteA := ["351"] }
]

/-- Art. 398 (computable). -/
def a_398 : List Norma := [
  { articulo := "398", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "suspender_condena_por_falta",
    condiciones := [], excepciones := [], remiteA := ["ley-18216"] }
]

/-- Art. 399 (procedimental). -/
def a_399 : List Norma := [
  { articulo := "399", inciso := 1, modalidad := .derecho, sujeto := "otro:intervinientes", conducta := "interponer_nulidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 400 (procedimental). -/
def a_400 : List Norma := [
  { articulo := "400", inciso := 1, modalidad := .otra, sujeto := "victima", conducta := "interponer_querella_privada",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 401 (deontico). -/
def a_401 : List Norma := [
  { articulo := "401", inciso := 1, modalidad := .otra, sujeto := "juez", conducta := "sobreseer_por_desistimiento",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 402 (computable). -/
def a_402 : List Norma := [
  { articulo := "402", inciso := 1, modalidad := .otra, sujeto := "juez", conducta := "declarar_abandono",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 403 (procedimental). -/
def a_403 : List Norma := [
  { articulo := "403", inciso := 1, modalidad := .permiso, sujeto := "otro:partes", conducta := "comparecer_con_apoderado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 404 (procedimental). -/
def a_404 : List Norma := [
  { articulo := "404", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "llamar_a_conciliacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 405 (remision). -/
def a_405 : List Norma := [
  { articulo := "405", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_supletoriamente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 406 (computable). -/
def a_406 : List Norma := [
  { articulo := "406", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_procedimiento_abreviado",
    condiciones := ["acepta_hechos"], excepciones := [], remiteA := [] }
]

/-- Art. 407 (procedimental). -/
def a_407 : List Norma := [
  { articulo := "407", inciso := 1, modalidad := .plazo, sujeto := "ministerio_publico", conducta := "solicitar_abreviado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 408 (procedimental). -/
def a_408 : List Norma := [
  { articulo := "408", inciso := 1, modalidad := .permiso, sujeto := "otro:querellante", conducta := "oponerse_al_abreviado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 409 (procedimental). -/
def a_409 : List Norma := [
  { articulo := "409", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "verificar_consentimiento",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 410 (procedimental). -/
def a_410 : List Norma := [
  { articulo := "410", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "aceptar_abreviado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 411 (procedimental). -/
def a_411 : List Norma := [
  { articulo := "411", inciso := 1, modalidad := .otra, sujeto := "juez", conducta := "debatir_en_abreviado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 411-bis (deontico). -/
def a_411_bis : List Norma := [
  { articulo := "411-bis", inciso := 1, modalidad := .sancion, sujeto := "ministerio_publico", conducta := "abandonar_audiencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 412 (deontico). -/
def a_412 : List Norma := [
  { articulo := "412", inciso := 1, modalidad := .prohibicion, sujeto := "juez", conducta := "imponer_pena_superior_a_la_requerida",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 413 (procedimental). -/
def a_413 : List Norma := [
  { articulo := "413", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "cumplir_requisitos_de_sentencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 414 (procedimental). -/
def a_414 : List Norma := [
  { articulo := "414", inciso := 1, modalidad := .derecho, sujeto := "otro:intervinientes", conducta := "apelar",
    condiciones := ["resolucion_de_juez_de_garantia"], excepciones := [], remiteA := [] }
]

/-- Art. 415 (remision). -/
def a_415 : List Norma := [
  { articulo := "415", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_supletoriamente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 415-bis (deontico). -/
def a_415_bis : List Norma := [
  { articulo := "415-bis", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_comiso_sin_condena",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 415-ter (procedimental). -/
def a_415_ter : List Norma := [
  { articulo := "415-ter", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "requerir_comiso_sin_condena",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 415-quater (procedimental). -/
def a_415_quater : List Norma := [
  { articulo := "415-quater", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "cumplir_requisitos_de_requerimiento",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 415-quinquies (procedimental). -/
def a_415_quinquies : List Norma := [
  { articulo := "415-quinquies", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "citar_audiencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 415-sexies (procedimental). -/
def a_415_sexies : List Norma := [
  { articulo := "415-sexies", inciso := 1, modalidad := .otra, sujeto := "juez", conducta := "conducir_audiencia_de_comiso",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 415-septies (procedimental). -/
def a_415_septies : List Norma := [
  { articulo := "415-septies", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "cumplir_requisitos_de_sentencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 415-octies (procedimental). -/
def a_415_octies : List Norma := [
  { articulo := "415-octies", inciso := 1, modalidad := .derecho, sujeto := "otro:intervinientes", conducta := "interponer_nulidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 415-nonies (remision). -/
def a_415_nonies : List Norma := [
  { articulo := "415-nonies", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "ejecutar_comiso",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 416 (procedimental). -/
def a_416 : List Norma := [
  { articulo := "416", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "solicitar_desafuero",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 417 (procedimental). -/
def a_417 : List Norma := [
  { articulo := "417", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "informar_detencion_de_aforado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 418 (procedimental). -/
def a_418 : List Norma := [
  { articulo := "418", inciso := 1, modalidad := .derecho, sujeto := "otro:intervinientes", conducta := "apelar",
    condiciones := ["resolucion_de_corte_de_apelaciones"], excepciones := [], remiteA := [] }
]

/-- Art. 419 (procedimental). -/
def a_419 : List Norma := [
  { articulo := "419", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "comunicar_desafuero",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 420 (deontico). -/
def a_420 : List Norma := [
  { articulo := "420", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "formar_causa",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 421 (deontico). -/
def a_421 : List Norma := [
  { articulo := "421", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "sobreseer_definitivamente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 422 (procedimental). -/
def a_422 : List Norma := [
  { articulo := "422", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "continuar_respecto_de_otros",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 423 (remision). -/
def a_423 : List Norma := [
  { articulo := "423", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_reglas_de_desafuero",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 424 (definicion). -/
def a_424 : List Norma := [
  { articulo := "424", inciso := 1, modalidad := .definicion, sujeto := "otro:querella_de_capitulos", conducta := "querella_de_capitulos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 425 (procedimental). -/
def a_425 : List Norma := [
  { articulo := "425", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "solicitar_admisibilidad_de_capitulos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 426 (procedimental). -/
def a_426 : List Norma := [
  { articulo := "426", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "informar_detencion_de_aforado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 427 (procedimental). -/
def a_427 : List Norma := [
  { articulo := "427", inciso := 1, modalidad := .derecho, sujeto := "otro:intervinientes", conducta := "apelar",
    condiciones := ["resolucion_de_corte_de_apelaciones"], excepciones := [], remiteA := [] }
]

/-- Art. 428 (deontico). -/
def a_428 : List Norma := [
  { articulo := "428", inciso := 1, modalidad := .otra, sujeto := "otro:juez_querellado", conducta := "quedar_suspendido",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 429 (deontico). -/
def a_429 : List Norma := [
  { articulo := "429", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "sobreseer_definitivamente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 430 (procedimental). -/
def a_430 : List Norma := [
  { articulo := "430", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "continuar_respecto_de_otros",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 431 (procedimental). -/
def a_431 : List Norma := [
  { articulo := "431", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "solicitar_extradicion_activa",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 432 (procedimental). -/
def a_432 : List Norma := [
  { articulo := "432", inciso := 1, modalidad := .otra, sujeto := "juez", conducta := "formalizar_a_ausente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 433 (procedimental). -/
def a_433 : List Norma := [
  { articulo := "433", inciso := 1, modalidad := .obligacion, sujeto := "otro:corte_de_apelaciones", conducta := "citar_audiencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 434 (procedimental). -/
def a_434 : List Norma := [
  { articulo := "434", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "solicitar_detencion_previa",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 435 (procedimental). -/
def a_435 : List Norma := [
  { articulo := "435", inciso := 1, modalidad := .obligacion, sujeto := "otro:corte_de_apelaciones", conducta := "resolver_extradicion_activa",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 436 (procedimental). -/
def a_436 : List Norma := [
  { articulo := "436", inciso := 1, modalidad := .obligacion, sujeto := "otro:corte_de_apelaciones", conducta := "remitir_al_ministerio_de_relaciones_exteriores",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 437 (procedimental). -/
def a_437 : List Norma := [
  { articulo := "437", inciso := 1, modalidad := .obligacion, sujeto := "otro:ministerio_de_relaciones_exteriores", conducta := "tramitar_extradicion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 438 (procedimental). -/
def a_438 : List Norma := [
  { articulo := "438", inciso := 1, modalidad := .otra, sujeto := "otro:corte_de_apelaciones", conducta := "devolver_antecedentes",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 439 (procedimental). -/
def a_439 : List Norma := [
  { articulo := "439", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "continuar_respecto_de_otros",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 440 (procedimental). -/
def a_440 : List Norma := [
  { articulo := "440", inciso := 1, modalidad := .otra, sujeto := "otro:corte_suprema", conducta := "tramitar_extradicion_pasiva",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 441 (organico). -/
def a_441 : List Norma := [
  { articulo := "441", inciso := 1, modalidad := .competencia, sujeto := "otro:corte_suprema", conducta := "designar_ministro",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 442 (procedimental). -/
def a_442 : List Norma := [
  { articulo := "442", inciso := 1, modalidad := .permiso, sujeto := "otro:corte_suprema", conducta := "decretar_detencion_previa",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 443 (procedimental). -/
def a_443 : List Norma := [
  { articulo := "443", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "representar_estado_requirente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 444 (procedimental). -/
def a_444 : List Norma := [
  { articulo := "444", inciso := 1, modalidad := .permiso, sujeto := "otro:intervinientes", conducta := "rendir_prueba",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 445 (deontico). -/
def a_445 : List Norma := [
  { articulo := "445", inciso := 1, modalidad := .derecho, sujeto := "imputado", conducta := "declarar_como_defensa",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 446 (deontico). -/
def a_446 : List Norma := [
  { articulo := "446", inciso := 1, modalidad := .permiso, sujeto := "otro:corte_suprema", conducta := "ordenar_prision_preventiva",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 447 (procedimental). -/
def a_447 : List Norma := [
  { articulo := "447", inciso := 1, modalidad := .permiso, sujeto := "otro:corte_suprema", conducta := "modificar_cautelares",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 448 (procedimental). -/
def a_448 : List Norma := [
  { articulo := "448", inciso := 1, modalidad := .obligacion, sujeto := "otro:corte_suprema", conducta := "conducir_audiencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 449 (deontico). -/
def a_449 : List Norma := [
  { articulo := "449", inciso := 1, modalidad := .obligacion, sujeto := "otro:corte_suprema", conducta := "conceder_extradicion",
    condiciones := ["delito_extraditable", "antecedentes_suficientes"], excepciones := [], remiteA := [] }
]

/-- Art. 450 (procedimental). -/
def a_450 : List Norma := [
  { articulo := "450", inciso := 1, modalidad := .derecho, sujeto := "otro:intervinientes", conducta := "apelar",
    condiciones := ["resolucion_de_ministro_de_corte_suprema"], excepciones := [], remiteA := [] }
]

/-- Art. 451 (procedimental). -/
def a_451 : List Norma := [
  { articulo := "451", inciso := 1, modalidad := .obligacion, sujeto := "otro:corte_suprema", conducta := "comunicar_extradicion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 452 (deontico). -/
def a_452 : List Norma := [
  { articulo := "452", inciso := 1, modalidad := .obligacion, sujeto := "otro:corte_suprema", conducta := "liberar_al_imputado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 453 (deontico). -/
def a_453 : List Norma := [
  { articulo := "453", inciso := 1, modalidad := .obligacion, sujeto := "otro:corte_suprema", conducta := "sobreseer_definitivamente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 454 (procedimental). -/
def a_454 : List Norma := [
  { articulo := "454", inciso := 1, modalidad := .permiso, sujeto := "imputado", conducta := "consentir_extradicion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 455 (deontico). -/
def a_455 : List Norma := [
  { articulo := "455", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "aplicar_medida_de_seguridad",
    condiciones := ["enajenacion_mental", "riesgo_de_dano"], excepciones := [], remiteA := [] }
]

/-- Art. 456 (remision). -/
def a_456 : List Norma := [
  { articulo := "456", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_supletoriamente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 457 (deontico). -/
def a_457 : List Norma := [
  { articulo := "457", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "imponer_medida_de_seguridad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 458 (procedimental). -/
def a_458 : List Norma := [
  { articulo := "458", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "pedir_informe_psiquiatrico",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 459 (procedimental). -/
def a_459 : List Norma := [
  { articulo := "459", inciso := 1, modalidad := .otra, sujeto := "otro:curador", conducta := "ejercer_derechos_del_imputado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 460 (procedimental). -/
def a_460 : List Norma := [
  { articulo := "460", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "requerir_medida_de_seguridad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 461 (procedimental). -/
def a_461 : List Norma := [
  { articulo := "461", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "requerir_medida_de_seguridad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 462 (procedimental). -/
def a_462 : List Norma := [
  { articulo := "462", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "resolver_requerimiento",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 463 (procedimental). -/
def a_463 : List Norma := [
  { articulo := "463", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_reglas_especiales",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 464 (deontico). -/
def a_464 : List Norma := [
  { articulo := "464", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "ordenar_internacion_provisional",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 465 (procedimental). -/
def a_465 : List Norma := [
  { articulo := "465", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "suspender_procedimiento",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 466 (procedimental). -/
def a_466 : List Norma := [
  { articulo := "466", inciso := 1, modalidad := .otra, sujeto := "otro:intervinientes", conducta := "intervenir_en_la_ejecucion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 467 (remision). -/
def a_467 : List Norma := [
  { articulo := "467", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "ejecutar_sentencias_penales",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 468 (deontico). -/
def a_468 : List Norma := [
  { articulo := "468", inciso := 1, modalidad := .prohibicion, sujeto := "estado", conducta := "ejecutar_sentencia_no_ejecutoriada",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 468-bis (procedimental). -/
def a_468_bis : List Norma := [
  { articulo := "468-bis", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "ejecutar_comiso_de_ganancias",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 469 (deontico). -/
def a_469 : List Norma := [
  { articulo := "469", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "destinar_especies_decomisadas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 470 (computable). -/
def a_470 : List Norma := [
  { articulo := "470", inciso := 1, modalidad := .plazo, sujeto := "estado", conducta := "rematar_especies_no_reclamadas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 471 (procedimental). -/
def a_471 : List Norma := [
  { articulo := "471", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "informar_especies",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 472 (remision). -/
def a_472 : List Norma := [
  { articulo := "472", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "ejecutar_decision_civil",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 473 (deontico). -/
def a_473 : List Norma := [
  { articulo := "473", inciso := 1, modalidad := .permiso, sujeto := "otro:corte_suprema", conducta := "revisar_sentencia_firme",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 474 (procedimental). -/
def a_474 : List Norma := [
  { articulo := "474", inciso := 1, modalidad := .plazo, sujeto := "otro:intervinientes", conducta := "pedir_revision",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 475 (procedimental). -/
def a_475 : List Norma := [
  { articulo := "475", inciso := 1, modalidad := .obligacion, sujeto := "otro:intervinientes", conducta := "fundar_revision",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 476 (deontico). -/
def a_476 : List Norma := [
  { articulo := "476", inciso := 1, modalidad := .prohibicion, sujeto := "otro:intervinientes", conducta := "probar_por_testigos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 477 (deontico). -/
def a_477 : List Norma := [
  { articulo := "477", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "suspender_ejecucion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 478 (procedimental). -/
def a_478 : List Norma := [
  { articulo := "478", inciso := 1, modalidad := .otra, sujeto := "otro:corte_suprema", conducta := "anular_sentencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 479 (deontico). -/
def a_479 : List Norma := [
  { articulo := "479", inciso := 1, modalidad := .derecho, sujeto := "condenado", conducta := "obtener_indemnizacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 480 (procedimental). -/
def a_480 : List Norma := [
  { articulo := "480", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "informar_revision",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 481 (computable). -/
def a_481 : List Norma := [
  { articulo := "481", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "extender_medida_de_seguridad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 482 (procedimental). -/
def a_482 : List Norma := [
  { articulo := "482", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "tratar_demencia_sobreviniente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 483 (deontico). -/
def a_483 : List Norma := [
  { articulo := "483", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "aplicar_codigo_a_hechos_anteriores",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 484 (computable). -/
def a_484 : List Norma := [
  { articulo := "484", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "entrar_en_vigencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 485 (computable). -/
def a_485 : List Norma := [
  { articulo := "485", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "entrar_en_vigencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

def bloque0 : List Norma := a_388 ++ a_389 ++ a_390 ++ a_391 ++ a_392 ++ a_393 ++ a_393_bis ++ a_394 ++ a_395 ++ a_395_bis ++ a_396 ++ a_397 ++ a_398 ++ a_399 ++ a_400 ++ a_401 ++ a_402 ++ a_403 ++ a_404 ++ a_405 ++ a_406 ++ a_407 ++ a_408 ++ a_409 ++ a_410 ++ a_411 ++ a_411_bis ++ a_412 ++ a_413 ++ a_414 ++ a_415 ++ a_415_bis ++ a_415_ter ++ a_415_quater ++ a_415_quinquies ++ a_415_sexies ++ a_415_septies ++ a_415_octies ++ a_415_nonies ++ a_416
def bloque1 : List Norma := a_417 ++ a_418 ++ a_419 ++ a_420 ++ a_421 ++ a_422 ++ a_423 ++ a_424 ++ a_425 ++ a_426 ++ a_427 ++ a_428 ++ a_429 ++ a_430 ++ a_431 ++ a_432 ++ a_433 ++ a_434 ++ a_435 ++ a_436 ++ a_437 ++ a_438 ++ a_439 ++ a_440 ++ a_441 ++ a_442 ++ a_443 ++ a_444 ++ a_445 ++ a_446 ++ a_447 ++ a_448 ++ a_449 ++ a_450 ++ a_451 ++ a_452 ++ a_453 ++ a_454 ++ a_455 ++ a_456
def bloque2 : List Norma := a_457 ++ a_458 ++ a_459 ++ a_460 ++ a_461 ++ a_462 ++ a_463 ++ a_464 ++ a_465 ++ a_466 ++ a_467 ++ a_468 ++ a_468_bis ++ a_469 ++ a_470 ++ a_471 ++ a_472 ++ a_473 ++ a_474 ++ a_475 ++ a_476 ++ a_477 ++ a_478 ++ a_479 ++ a_480 ++ a_481 ++ a_482 ++ a_483 ++ a_484 ++ a_485

def normas : List Norma := bloque0 ++ bloque1 ++ bloque2

def articulos : List String := ["388", "389", "390", "391", "392", "393", "393-bis", "394", "395", "395-bis", "396", "397", "398", "399", "400", "401", "402", "403", "404", "405", "406", "407", "408", "409", "410", "411", "411-bis", "412", "413", "414", "415", "415-bis", "415-ter", "415-quater", "415-quinquies", "415-sexies", "415-septies", "415-octies", "415-nonies", "416", "417", "418", "419", "420", "421", "422", "423", "424", "425", "426", "427", "428", "429", "430", "431", "432", "433", "434", "435", "436", "437", "438", "439", "440", "441", "442", "443", "444", "445", "446", "447", "448", "449", "450", "451", "452", "453", "454", "455", "456", "457", "458", "459", "460", "461", "462", "463", "464", "465", "466", "467", "468", "468-bis", "469", "470", "471", "472", "473", "474", "475", "476", "477", "478", "479", "480", "481", "482", "483", "484", "485"]

end LeyesChile.Estructura.CodigoProcesalPenal.Libro4
