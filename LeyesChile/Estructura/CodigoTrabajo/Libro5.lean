-- Archivo generado por scripts/estructura.py a partir de
-- fuentes/codigo-trabajo/estructura/libro-5.json. No editar a mano.
import LeyesChile.Nucleo.Deontico

namespace LeyesChile.Estructura.CodigoTrabajo.Libro5

open LeyesChile.Estructura

/-- Art. 415 (organico). -/
def a_415 : List Norma := [
  { articulo := "415", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "conocer_causas_laborales_en_territorio",
    condiciones := ["juzgado_de_letras_del_trabajo"], excepciones := [], remiteA := [] },
  { articulo := "415", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "conocer_causas_laborales_en_territorio",
    condiciones := ["juzgado_de_letras_del_trabajo", "region_metropolitana"], excepciones := [], remiteA := [] },
  { articulo := "415", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "conocer_causas_laborales_en_territorio",
    condiciones := ["juzgado_de_letras_del_trabajo", "region_de_los_rios"], excepciones := [], remiteA := [] }
]

/-- Art. 416 (organico). -/
def a_416 : List Norma := [
  { articulo := "416", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "conocer_cobranza_laboral_y_previsional",
    condiciones := ["juzgado_de_cobranza_laboral_y_previsional"], excepciones := [], remiteA := [] }
]

/-- Art. 417 (organico). -/
def a_417 : List Norma := [
  { articulo := "417", inciso := 1, modalidad := .definicion, sujeto := "tribunal", conducta := "integrar_poder_judicial",
    condiciones := [], excepciones := [], remiteA := ["415", "416"] },
  { articulo := "417", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_codigo_organico_de_tribunales_supletoriamente",
    condiciones := [], excepciones := [], remiteA := ["ley-7421"] }
]

/-- Art. 418 (organico). -/
def a_418 : List Norma := [
  { articulo := "418", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_normas_organizacion_juzgados_de_garantia",
    condiciones := ["normas_compatibles"], excepciones := [], remiteA := ["ley-7421"] },
  { articulo := "418", inciso := 1, modalidad := .otra, sujeto := "juez", conducta := "subrogar_juez",
    condiciones := [], excepciones := [], remiteA := ["ley-7421"] },
  { articulo := "418", inciso := 2, modalidad := .competencia, sujeto := "otro:corte_de_apelaciones", conducta := "fijar_distribucion_de_causas",
    condiciones := ["corte_de_apelaciones_de_santiago"], excepciones := [], remiteA := [] }
]

/-- Art. 419 (organico). -/
def a_419 : List Norma := [
  { articulo := "419", inciso := 1, modalidad := .competencia, sujeto := "juez", conducta := "ejercer_jurisdiccion_unipersonalmente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 420 (organico). -/
def a_420 : List Norma := [
  { articulo := "420", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "conocer_conflictos_entre_empleadores_y_trabajadores",
    condiciones := ["juzgado_de_letras_del_trabajo", "letra_a"], excepciones := [], remiteA := [] },
  { articulo := "420", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "conocer_cuestiones_sindicales_y_negociacion_colectiva",
    condiciones := ["juzgado_de_letras_del_trabajo", "letra_b"], excepciones := [], remiteA := [] },
  { articulo := "420", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "conocer_cuestiones_de_seguridad_social",
    condiciones := ["juzgado_de_letras_del_trabajo", "letra_c"], excepciones := ["revision_declaracion_invalidez", "otorgamiento_licencias_medicas"], remiteA := [] },
  { articulo := "420", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "conocer_juicios_ejecutivos_laborales",
    condiciones := ["juzgado_de_letras_del_trabajo", "letra_d"], excepciones := ["421"], remiteA := [] },
  { articulo := "420", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "conocer_reclamos_contra_resoluciones_administrativas",
    condiciones := ["juzgado_de_letras_del_trabajo", "letra_e"], excepciones := [], remiteA := [] },
  { articulo := "420", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "conocer_responsabilidad_por_accidente_del_trabajo",
    condiciones := ["juzgado_de_letras_del_trabajo", "letra_f"], excepciones := [], remiteA := ["ley-16744:69"] },
  { articulo := "420", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "conocer_materias_entregadas_por_ley",
    condiciones := ["juzgado_de_letras_del_trabajo", "letra_g"], excepciones := [], remiteA := [] }
]

/-- Art. 421 (organico). -/
def a_421 : List Norma := [
  { articulo := "421", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "conocer_juicios_ejecutivos_laborales",
    condiciones := ["juzgado_de_cobranza_laboral_y_previsional"], excepciones := [], remiteA := ["ley-17322"] },
  { articulo := "421", inciso := 2, modalidad := .competencia, sujeto := "tribunal", conducta := "conocer_juicios_ejecutivos_laborales",
    condiciones := ["juzgado_de_letras_del_trabajo", "sin_juzgado_de_cobranza_en_territorio"], excepciones := [], remiteA := [] }
]

/-- Art. 422 (organico). -/
def a_422 : List Norma := [
  { articulo := "422", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "conocer_causas_laborales_en_territorio",
    condiciones := ["juzgado_de_letras_civil", "sin_juzgado_del_trabajo_en_territorio"], excepciones := [], remiteA := ["420", "421"] }
]

/-- Art. 423 (procedimental). -/
def a_423 : List Norma := [
  { articulo := "423", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "conocer_causas_laborales_en_territorio",
    condiciones := [], excepciones := ["leyes_especiales"], remiteA := [] },
  { articulo := "423", inciso := 1, modalidad := .permiso, sujeto := "otro:demandante", conducta := "elegir_tribunal_competente",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "423", inciso := 2, modalidad := .prohibicion, sujeto := "partes", conducta := "prorrogar_competencia_territorial",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "423", inciso := 3, modalidad := .permiso, sujeto := "trabajador", conducta := "demandar_en_domicilio_del_demandante",
    condiciones := ["traslado_de_residencia_por_contrato", "consta_en_instrumento"], excepciones := [], remiteA := [] }
]

/-- Art. 424 (definicion). -/
def a_424 : List Norma := [
  { articulo := "424", inciso := 1, modalidad := .definicion, sujeto := "tribunal", conducta := "entender_referencias_a_tribunales_del_trabajo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 425 (procedimental). -/
def a_425 : List Norma := [
  { articulo := "425", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_principios_procedimiento_laboral",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "425", inciso := 2, modalidad := .obligacion, sujeto := "partes", conducta := "actuar_oralmente",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "425", inciso := 3, modalidad := .obligacion, sujeto := "tribunal", conducta := "registrar_audiencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 426 (procedimental). -/
def a_426 : List Norma := [
  { articulo := "426", inciso := 1, modalidad := .presuncion, sujeto := "partes", conducta := "quedar_notificado_de_resoluciones_de_audiencia",
    condiciones := ["parte_no_asiste_a_audiencia"], excepciones := [], remiteA := [] },
  { articulo := "426", inciso := 2, modalidad := .permiso, sujeto := "partes", conducta := "comparecer_por_mandatario",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "426", inciso := 3, modalidad := .prohibicion, sujeto := "juez", conducta := "suspender_audiencia",
    condiciones := [], excepciones := ["caso_fortuito_o_fuerza_mayor"], remiteA := [] },
  { articulo := "426", inciso := 3, modalidad := .obligacion, sujeto := "juez", conducta := "fijar_nueva_fecha_de_audiencia",
    condiciones := ["audiencia_suspendida"], excepciones := [], remiteA := [] },
  { articulo := "426", inciso := 4, modalidad := .obligacion, sujeto := "tribunal", conducta := "habilitar_horario_especial",
    condiciones := ["audiencia_excede_horario_normal"], excepciones := [], remiteA := [] }
]

/-- Art. 427 (procedimental). -/
def a_427 : List Norma := [
  { articulo := "427", inciso := 1, modalidad := .prohibicion, sujeto := "juez", conducta := "delegar_funciones_en_audiencia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "427", inciso := 1, modalidad := .nulidad, sujeto := "juez", conducta := "declarar_nulidad_de_oficio",
    condiciones := ["juez_delega_funciones"], excepciones := [], remiteA := [] },
  { articulo := "427", inciso := 2, modalidad := .permiso, sujeto := "juez", conducta := "autorizar_secretario_como_suplente",
    condiciones := ["juzgado_con_juez_y_secretario", "retardo_en_despacho_o_mejor_servicio"], excepciones := ["corte_ejerce_atribucion_art_47_cot"], remiteA := ["codigo-organico-de-tribunales:47"] }
]

/-- Art. 427-bis (procedimental). -/
def a_427_bis : List Norma := [
  { articulo := "427-bis", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "autorizar_comparecencia_remota",
    condiciones := ["parte_lo_solicita", "medios_idoneos", "no_causa_indefension"], excepciones := [], remiteA := ["427"] },
  { articulo := "427-bis", inciso := 2, modalidad := .plazo, sujeto := "partes", conducta := "solicitar_comparecencia_remota",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "427-bis", inciso := 2, modalidad := .presuncion, sujeto := "partes", conducta := "no_comparecer_a_audiencia",
    condiciones := ["tres_intentos_de_contacto_fallidos"], excepciones := [], remiteA := [] },
  { articulo := "427-bis", inciso := 3, modalidad := .permiso, sujeto := "partes", conducta := "comparecer_remotamente_desde_otro_tribunal",
    condiciones := ["parte_fuera_de_la_region", "tribunal_con_medios_disponibles"], excepciones := [], remiteA := [] },
  { articulo := "427-bis", inciso := 3, modalidad := .obligacion, sujeto := "otro:corte_suprema", conducta := "regular_por_auto_acordado",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "427-bis", inciso := 4, modalidad := .obligacion, sujeto := "tribunal", conducta := "verificar_identidad_de_parte_remota",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "427-bis", inciso := 5, modalidad := .prohibicion, sujeto := "partes", conducta := "rendir_prueba_remotamente",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "427-bis", inciso := 6, modalidad := .obligacion, sujeto := "partes", conducta := "asegurar_medios_tecnologicos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "427-bis", inciso := 6, modalidad := .permiso, sujeto := "partes", conducta := "alegar_entorpecimiento",
    condiciones := ["falla_tecnica_no_imputable"], excepciones := [], remiteA := [] },
  { articulo := "427-bis", inciso := 7, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_funcionamiento_extraordinario",
    condiciones := [], excepciones := [], remiteA := ["codigo-organico-de-tribunales:47-d"] }
]

/-- Art. 428 (procedimental). -/
def a_428 : List Norma := [
  { articulo := "428", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "concentrar_actuaciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 429 (procedimental). -/
def a_429 : List Norma := [
  { articulo := "429", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "impulsar_proceso_de_oficio",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "429", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "decretar_prueba_de_oficio",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "429", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "interponer_recurso_de_reposicion",
    condiciones := ["resolucion_rechaza_prueba"], excepciones := [], remiteA := [] },
  { articulo := "429", inciso := 2, modalidad := .obligacion, sujeto := "tribunal", conducta := "corregir_errores_de_tramitacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "429", inciso := 2, modalidad := .nulidad, sujeto := "tribunal", conducta := "declarar_nulidad_procesal",
    condiciones := ["vicio_causa_perjuicio", "vicio_no_subsanable"], excepciones := ["427"], remiteA := ["427"] },
  { articulo := "429", inciso := 3, modalidad := .prohibicion, sujeto := "partes", conducta := "solicitar_nulidad_procesal",
    condiciones := ["parte_origino_el_vicio"], excepciones := [], remiteA := [] }
]

/-- Art. 430 (procedimental). -/
def a_430 : List Norma := [
  { articulo := "430", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "actuar_de_buena_fe",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "430", inciso := 2, modalidad := .permiso, sujeto := "juez", conducta := "rechazar_de_plano_actuacion_dilatoria",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "430", inciso := 3, modalidad := .definicion, sujeto := "partes", conducta := "realizar_actuacion_dilatoria",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "430", inciso := 3, modalidad := .permiso, sujeto := "partes", conducta := "interponer_recurso_de_reposicion",
    condiciones := ["actuacion_declarada_dilatoria"], excepciones := [], remiteA := [] }
]

/-- Art. 431 (procedimental). -/
def a_431 : List Norma := [
  { articulo := "431", inciso := 1, modalidad := .derecho, sujeto := "partes", conducta := "litigar_gratuitamente",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "431", inciso := 2, modalidad := .derecho, sujeto := "partes", conducta := "obtener_defensa_letrada_gratuita",
    condiciones := ["privilegio_de_pobreza"], excepciones := [], remiteA := [] },
  { articulo := "431", inciso := 3, modalidad := .prohibicion, sujeto := "partes", conducta := "efectuar_defensa_oral_sin_abogado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 432 (procedimental). -/
def a_432 : List Norma := [
  { articulo := "432", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_codigo_procedimiento_civil_supletoriamente",
    condiciones := [], excepciones := ["contrario_a_principios_procedimiento_laboral"], remiteA := ["ley-1552"] },
  { articulo := "432", inciso := 2, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_procedimiento_general_supletoriamente",
    condiciones := ["procedimiento_tutela_o_monitorio"], excepciones := [], remiteA := [] }
]

/-- Art. 433 (procedimental). -/
def a_433 : List Norma := [
  { articulo := "433", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "actuar_por_medios_electronicos",
    condiciones := ["parte_lo_solicita", "tribunal_accede"], excepciones := ["audiencias"], remiteA := [] },
  { articulo := "433", inciso := 1, modalidad := .obligacion, sujeto := "otro:administrador_del_tribunal", conducta := "dejar_constancia_de_actuacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 434 (procedimental). -/
def a_434 : List Norma := [
  { articulo := "434", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "comparecer_con_patrocinio_de_abogado",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "434", inciso := 2, modalidad := .presuncion, sujeto := "partes", conducta := "mantener_mandato_en_cobranza",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 435 (procedimental). -/
def a_435 : List Norma := [
  { articulo := "435", inciso := 1, modalidad := .plazo, sujeto := "partes", conducta := "ejercer_derecho_dentro_de_plazo",
    condiciones := [], excepciones := ["actuaciones_propias_del_tribunal"], remiteA := [] },
  { articulo := "435", inciso := 2, modalidad := .obligacion, sujeto := "tribunal", conducta := "proveer_prosecucion_del_juicio",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "435", inciso := 3, modalidad := .plazo, sujeto := "partes", conducta := "computar_plazo_de_dias",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 436 (procedimental). -/
def a_436 : List Norma := [
  { articulo := "436", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "notificar_personalmente_demanda",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "436", inciso := 2, modalidad := .competencia, sujeto := "juez", conducta := "designar_funcionario_notificador",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "436", inciso := 3, modalidad := .permiso, sujeto := "otro:ministro_de_fe", conducta := "notificar_en_lugar_publico",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "436", inciso := 4, modalidad := .permiso, sujeto := "otro:ministro_de_fe", conducta := "notificar_en_morada_o_trabajo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "436", inciso := 5, modalidad := .permiso, sujeto := "juez", conducta := "autorizar_notificacion_en_otro_horario",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "436", inciso := 6, modalidad := .plazo, sujeto := "partes", conducta := "computar_plazo_desde_dia_habil_siguiente",
    condiciones := ["notificacion_en_dia_inhabil"], excepciones := [], remiteA := [] }
]

/-- Art. 437 (procedimental). -/
def a_437 : List Norma := [
  { articulo := "437", inciso := 1, modalidad := .obligacion, sujeto := "otro:ministro_de_fe", conducta := "notificar_por_cedula_subsidiaria",
    condiciones := ["persona_no_habida", "domicilio_establecido", "persona_en_lugar_del_juicio"], excepciones := [], remiteA := ["436"] },
  { articulo := "437", inciso := 1, modalidad := .permiso, sujeto := "otro:ministro_de_fe", conducta := "entregar_notificacion_a_portero",
    condiciones := ["recinto_sin_libre_acceso"], excepciones := [], remiteA := [] },
  { articulo := "437", inciso := 2, modalidad := .obligacion, sujeto := "otro:ministro_de_fe", conducta := "enviar_carta_certificada_de_aviso",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "437", inciso := 2, modalidad := .sancion, sujeto := "tribunal", conducta := "sancionar_ministro_de_fe",
    condiciones := ["omision_carta_certificada"], excepciones := [], remiteA := ["codigo-organico-de-tribunales:532"] }
]

/-- Art. 438 (procedimental). -/
def a_438 : List Norma := [
  { articulo := "438", inciso := 1, modalidad := .obligacion, sujeto := "otro:ministro_de_fe", conducta := "notificar_personalmente_demanda",
    condiciones := ["demandado_es_trabajador", "lugar_de_trabajo_del_empleador_litigante"], excepciones := [], remiteA := [] }
]

/-- Art. 439 (procedimental). -/
def a_439 : List Norma := [
  { articulo := "439", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "ordenar_notificacion_por_aviso",
    condiciones := ["demandado_dificil_de_individualizar_o_numeroso"], excepciones := [], remiteA := [] },
  { articulo := "439", inciso := 2, modalidad := .obligacion, sujeto := "tribunal", conducta := "publicar_aviso_de_notificacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 439-bis (procedimental). -/
def a_439_bis : List Norma := [
  { articulo := "439-bis", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "decretar_diligencias_sin_exhorto",
    condiciones := ["juzgado_de_letras_del_trabajo_de_santiago"], excepciones := [], remiteA := [] },
  { articulo := "439-bis", inciso := 2, modalidad := .permiso, sujeto := "tribunal", conducta := "decretar_diligencias_sin_exhorto",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "439-bis", inciso := 3, modalidad := .permiso, sujeto := "tribunal", conducta := "decretar_diligencias_sin_exhorto",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "439-bis", inciso := 4, modalidad := .permiso, sujeto := "tribunal", conducta := "decretar_diligencias_sin_exhorto",
    condiciones := ["comunas_cercanas_y_conectadas"], excepciones := [], remiteA := [] }
]

/-- Art. 440 (procedimental). -/
def a_440 : List Norma := [
  { articulo := "440", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "notificar_comparecencia_personal",
    condiciones := [], excepciones := [], remiteA := ["442", "436", "437"] },
  { articulo := "440", inciso := 2, modalidad := .presuncion, sujeto := "partes", conducta := "quedar_notificado_por_carta_certificada",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "440", inciso := 3, modalidad := .obligacion, sujeto := "partes", conducta := "designar_domicilio_para_notificaciones",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "440", inciso := 4, modalidad := .otra, sujeto := "tribunal", conducta := "notificar_por_estado_diario",
    condiciones := ["parte_no_designa_domicilio"], excepciones := [], remiteA := [] }
]

/-- Art. 441 (procedimental). -/
def a_441 : List Norma := [
  { articulo := "441", inciso := 1, modalidad := .presuncion, sujeto := "partes", conducta := "quedar_notificado_por_estado_diario",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 442 (procedimental). -/
def a_442 : List Norma := [
  { articulo := "442", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "designar_medio_electronico_de_notificacion",
    condiciones := ["juez_califica_medio_expedito"], excepciones := [], remiteA := [] },
  { articulo := "442", inciso := 1, modalidad := .sancion, sujeto := "partes", conducta := "quedar_notificado_por_estado_diario",
    condiciones := ["no_designa_medio_electronico"], excepciones := [], remiteA := [] }
]

/-- Art. 443 (procedimental). -/
def a_443 : List Norma := [
  { articulo := "443", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "promover_incidente_en_audiencia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "443", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "resolver_incidente_en_sentencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 444 (procedimental). -/
def a_444 : List Norma := [
  { articulo := "444", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "decretar_medidas_cautelares",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "444", inciso := 2, modalidad := .obligacion, sujeto := "juez", conducta := "decretar_medidas_cautelares_proporcionales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "444", inciso := 3, modalidad := .permiso, sujeto := "juez", conducta := "ejecutar_cautelar_antes_de_notificar",
    condiciones := ["razones_graves"], excepciones := [], remiteA := [] },
  { articulo := "444", inciso := 4, modalidad := .permiso, sujeto := "partes", conducta := "solicitar_medida_prejudicial_precautoria",
    condiciones := ["acredita_fundamento_y_necesidad"], excepciones := [], remiteA := [] },
  { articulo := "444", inciso := 4, modalidad := .plazo, sujeto := "otro:demandante", conducta := "presentar_demanda",
    condiciones := [], excepciones := ["termino_inminente_empresa_o_insolvencia"], remiteA := [] },
  { articulo := "444", inciso := 4, modalidad := .permiso, sujeto := "juez", conducta := "prorrogar_medida_prejudicial",
    condiciones := ["termino_inminente_empresa_o_insolvencia"], excepciones := [], remiteA := [] },
  { articulo := "444", inciso := 5, modalidad := .permiso, sujeto := "juez", conducta := "requerir_informacion_a_terceros",
    condiciones := ["demanda_notificada"], excepciones := [], remiteA := [] }
]

/-- Art. 445 (procedimental). -/
def a_445 : List Norma := [
  { articulo := "445", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "pronunciarse_sobre_costas",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "445", inciso := 2, modalidad := .definicion, sujeto := "trabajador", conducta := "destinar_costas_personales",
    condiciones := ["privilegio_de_pobreza"], excepciones := [], remiteA := [] }
]

/-- Art. 446 (procedimental). -/
def a_446 : List Norma := [
  { articulo := "446", inciso := 1, modalidad := .obligacion, sujeto := "otro:demandante", conducta := "presentar_demanda",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "446", inciso := 2, modalidad := .obligacion, sujeto := "otro:demandante", conducta := "acompanar_antecedentes_administrativos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "446", inciso := 3, modalidad := .obligacion, sujeto := "otro:demandante", conducta := "acompanar_resolucion_previsional",
    condiciones := ["demanda_contra_institucion_de_seguridad_social"], excepciones := [], remiteA := [] },
  { articulo := "446", inciso := 4, modalidad := .obligacion, sujeto := "juez", conducta := "notificar_demanda_a_instituciones_previsionales",
    condiciones := ["demanda_cotizaciones_impagas"], excepciones := [], remiteA := [] }
]

/-- Art. 447 (procedimental). -/
def a_447 : List Norma := [
  { articulo := "447", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "declarar_incompetencia_de_oficio",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "447", inciso := 2, modalidad := .obligacion, sujeto := "juez", conducta := "declarar_caducidad_de_oficio",
    condiciones := ["caducidad_evidente"], excepciones := [], remiteA := [] },
  { articulo := "447", inciso := 3, modalidad := .obligacion, sujeto := "juez", conducta := "rechazar_de_plano_demanda",
    condiciones := ["materia_seguridad_social", "incumple_446_inciso_4"], excepciones := [], remiteA := ["446"] }
]

/-- Art. 448 (procedimental). -/
def a_448 : List Norma := [
  { articulo := "448", inciso := 1, modalidad := .permiso, sujeto := "otro:demandante", conducta := "acumular_acciones",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "448", inciso := 2, modalidad := .plazo, sujeto := "otro:demandante", conducta := "ejercer_accion_dependiente",
    condiciones := ["acciones_de_procedimientos_distintos"], excepciones := [], remiteA := [] }
]

/-- Art. 449 (procedimental). -/
def a_449 : List Norma := [
  { articulo := "449", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "acumular_autos",
    condiciones := ["acciones_identicas", "mismo_demandado", "mismo_estado_de_tramitacion"], excepciones := [], remiteA := [] },
  { articulo := "449", inciso := 2, modalidad := .plazo, sujeto := "partes", conducta := "responder_solicitud_de_acumulacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "449", inciso := 3, modalidad := .permiso, sujeto := "juez", conducta := "desacumular_causas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 450 (procedimental). -/
def a_450 : List Norma := [
  { articulo := "450", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "tramitar_en_dos_audiencias",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 451 (procedimental). -/
def a_451 : List Norma := [
  { articulo := "451", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "citar_audiencia_preparatoria",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "451", inciso := 1, modalidad := .plazo, sujeto := "tribunal", conducta := "citar_audiencia_preparatoria",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "451", inciso := 2, modalidad := .obligacion, sujeto := "tribunal", conducta := "advertir_efectos_de_inasistencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 452 (procedimental). -/
def a_452 : List Norma := [
  { articulo := "452", inciso := 1, modalidad := .plazo, sujeto := "otro:demandado", conducta := "contestar_demanda",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "452", inciso := 2, modalidad := .obligacion, sujeto := "otro:demandado", conducta := "pronunciarse_sobre_hechos_de_la_demanda",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "452", inciso := 3, modalidad := .permiso, sujeto := "otro:demandado", conducta := "deducir_reconvencion",
    condiciones := ["tribunal_competente", "intimamente_ligada"], excepciones := [], remiteA := [] },
  { articulo := "452", inciso := 4, modalidad := .obligacion, sujeto := "otro:demandado", conducta := "deducir_reconvencion",
    condiciones := [], excepciones := [], remiteA := ["446"] }
]

/-- Art. 453 (procedimental). -/
def a_453 : List Norma := [
  { articulo := "453", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "relatar_demanda_y_contestacion",
    condiciones := [], excepciones := [], remiteA := ["452"] },
  { articulo := "453", inciso := 1, modalidad := .plazo, sujeto := "partes", conducta := "solicitar_nueva_audiencia_preparatoria",
    condiciones := ["ninguna_parte_asiste"], excepciones := [], remiteA := [] },
  { articulo := "453", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "resolver_excepciones_dilatorias",
    condiciones := ["fallo_fundable_en_antecedentes_del_proceso"], excepciones := [], remiteA := [] },
  { articulo := "453", inciso := 1, modalidad := .plazo, sujeto := "otro:demandante", conducta := "subsanar_defectos_de_la_demanda",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "453", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "interponer_recurso_de_apelacion",
    condiciones := ["resolucion_acoge_incompetencia_caducidad_o_prescripcion"], excepciones := [], remiteA := [] },
  { articulo := "453", inciso := 1, modalidad := .presuncion, sujeto := "juez", conducta := "tener_hechos_por_tacitamente_admitidos",
    condiciones := ["demandado_no_contesta_o_no_niega"], excepciones := [], remiteA := [] },
  { articulo := "453", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "fijar_hechos_no_controvertidos",
    condiciones := ["allanamiento_parcial"], excepciones := [], remiteA := ["462"] },
  { articulo := "453", inciso := 2, modalidad := .obligacion, sujeto := "juez", conducta := "llamar_a_conciliacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "453", inciso := 2, modalidad := .otra, sujeto := "partes", conducta := "conciliar",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "453", inciso := 3, modalidad := .obligacion, sujeto := "tribunal", conducta := "recibir_causa_a_prueba",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "453", inciso := 3, modalidad := .obligacion, sujeto := "tribunal", conducta := "dictar_sentencia",
    condiciones := ["sin_hechos_controvertidos"], excepciones := [], remiteA := [] },
  { articulo := "453", inciso := 4, modalidad := .obligacion, sujeto := "juez", conducta := "resolver_pertinencia_de_prueba",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "453", inciso := 4, modalidad := .nulidad, sujeto := "tribunal", conducta := "valorar_prueba_ilicita",
    condiciones := ["prueba_obtenida_ilicitamente"], excepciones := [], remiteA := [] },
  { articulo := "453", inciso := 5, modalidad := .presuncion, sujeto := "juez", conducta := "tener_por_probadas_alegaciones",
    condiciones := ["omision_injustificada_de_exhibicion"], excepciones := [], remiteA := [] },
  { articulo := "453", inciso := 6, modalidad := .plazo, sujeto := "tribunal", conducta := "fijar_audiencia_de_juicio",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "453", inciso := 7, modalidad := .obligacion, sujeto := "juez", conducta := "decretar_medidas_cautelares",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "453", inciso := 8, modalidad := .obligacion, sujeto := "tribunal", conducta := "despachar_citaciones_y_oficios",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "453", inciso := 8, modalidad := .plazo, sujeto := "tribunal", conducta := "citar_testigos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "453", inciso := 8, modalidad := .plazo, sujeto := "otro:perito", conducta := "entregar_informe_pericial",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "453", inciso := 8, modalidad := .obligacion, sujeto := "otro:requerido_por_oficio", conducta := "responder_oficio",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "453", inciso := 9, modalidad := .permiso, sujeto := "juez", conducta := "decretar_prueba_de_oficio",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "453", inciso := 10, modalidad := .obligacion, sujeto := "tribunal", conducta := "levantar_acta_de_audiencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 454 (procedimental). -/
def a_454 : List Norma := [
  { articulo := "454", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "rendir_prueba",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "454", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "probar_causal_de_despido",
    condiciones := ["juicio_por_despido"], excepciones := [], remiteA := ["162"] },
  { articulo := "454", inciso := 2, modalidad := .obligacion, sujeto := "partes", conducta := "impugnar_prueba_instrumental",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "454", inciso := 3, modalidad := .presuncion, sujeto := "juez", conducta := "presumir_efectivas_alegaciones",
    condiciones := ["confesante_no_comparece_o_evade"], excepciones := [], remiteA := [] },
  { articulo := "454", inciso := 3, modalidad := .obligacion, sujeto := "partes", conducta := "absolver_posiciones_personalmente",
    condiciones := [], excepciones := [], remiteA := ["4"] },
  { articulo := "454", inciso := 3, modalidad := .permiso, sujeto := "juez", conducta := "reducir_numero_de_absolventes",
    condiciones := ["pluralidad_de_demandantes"], excepciones := [], remiteA := [] },
  { articulo := "454", inciso := 4, modalidad := .obligacion, sujeto := "partes", conducta := "formular_posiciones_verbalmente",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "454", inciso := 5, modalidad := .otra, sujeto := "partes", conducta := "presentar_testigos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "454", inciso := 5, modalidad := .permiso, sujeto := "juez", conducta := "modificar_numero_de_testigos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "454", inciso := 5, modalidad := .obligacion, sujeto := "juez", conducta := "advertir_sanciones_falso_testimonio",
    condiciones := [], excepciones := [], remiteA := ["codigo-penal:209"] },
  { articulo := "454", inciso := 5, modalidad := .prohibicion, sujeto := "partes", conducta := "formular_tachas",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "454", inciso := 5, modalidad := .derecho, sujeto := "otro:testigo", conducta := "justificar_inasistencia_laboral",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "454", inciso := 6, modalidad := .prohibicion, sujeto := "partes", conducta := "formular_preguntas_asertivas",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "454", inciso := 7, modalidad := .obligacion, sujeto := "juez", conducta := "obtener_prueba_pendiente",
    condiciones := [], excepciones := [], remiteA := ["3"] },
  { articulo := "454", inciso := 8, modalidad := .competencia, sujeto := "tribunal", conducta := "incorporar_prueba_no_regulada",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "454", inciso := 9, modalidad := .permiso, sujeto := "partes", conducta := "formular_observaciones_a_la_prueba",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "454", inciso := 10, modalidad := .obligacion, sujeto := "partes", conducta := "acreditar_entorpecimiento",
    condiciones := ["hechos_sobrevinientes_graves"], excepciones := [], remiteA := [] }
]

/-- Art. 455 (procedimental). -/
def a_455 : List Norma := [
  { articulo := "455", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "levantar_acta_de_audiencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 456 (procedimental). -/
def a_456 : List Norma := [
  { articulo := "456", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "apreciar_prueba_conforme_sana_critica",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "456", inciso := 2, modalidad := .obligacion, sujeto := "tribunal", conducta := "fundamentar_valoracion_de_prueba",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 457 (procedimental). -/
def a_457 : List Norma := [
  { articulo := "457", inciso := 1, modalidad := .plazo, sujeto := "juez", conducta := "dictar_sentencia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "457", inciso := 2, modalidad := .presuncion, sujeto := "partes", conducta := "quedar_notificado_de_sentencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 458 (procedimental). -/
def a_458 : List Norma := [
  { articulo := "458", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "dictar_sentencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 459 (procedimental). -/
def a_459 : List Norma := [
  { articulo := "459", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "fundamentar_sentencia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "459", inciso := 2, modalidad := .otra, sujeto := "juez", conducta := "dictar_sentencia",
    condiciones := ["sentencia_en_audiencia_preparatoria"], excepciones := [], remiteA := [] }
]

/-- Art. 460 (procedimental). -/
def a_460 : List Norma := [
  { articulo := "460", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "repetir_audiencia_de_juicio",
    condiciones := ["juez_impedido_de_fallar"], excepciones := [], remiteA := [] }
]

/-- Art. 461 (procedimental). -/
def a_461 : List Norma := [
  { articulo := "461", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "notificar_sentencia_a_instituciones_previsionales",
    condiciones := [], excepciones := [], remiteA := ["ley-17322", "dl-3500"] }
]

/-- Art. 462 (procedimental). -/
def a_462 : List Norma := [
  { articulo := "462", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "certificar_ejecutoria",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "462", inciso := 1, modalidad := .plazo, sujeto := "tribunal", conducta := "iniciar_ejecucion_de_oficio",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 463 (procedimental). -/
def a_463 : List Norma := [
  { articulo := "463", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "tramitar_ejecucion_de_oficio",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 464 (definicion). -/
def a_464 : List Norma := [
  { articulo := "464", inciso := 1, modalidad := .definicion, sujeto := "tribunal", conducta := "calificar_titulo_ejecutivo_laboral",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "464", inciso := 1, modalidad := .definicion, sujeto := "tribunal", conducta := "calificar_titulo_ejecutivo_laboral",
    condiciones := ["numeral_6"], excepciones := [], remiteA := [] }
]

/-- Art. 465 (procedimental). -/
def a_465 : List Norma := [
  { articulo := "465", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_codigo_procedimiento_civil_supletoriamente",
    condiciones := [], excepciones := ["contrario_a_principios_procedimiento_laboral"], remiteA := ["ley-1552"] }
]

/-- Art. 466 (procedimental). -/
def a_466 : List Norma := [
  { articulo := "466", inciso := 1, modalidad := .plazo, sujeto := "tribunal", conducta := "remitir_causa_a_juzgado_de_cobranza",
    condiciones := [], excepciones := [], remiteA := ["462"] },
  { articulo := "466", inciso := 2, modalidad := .obligacion, sujeto := "tribunal", conducta := "remitir_a_unidad_de_liquidacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "466", inciso := 3, modalidad := .plazo, sujeto := "otro:unidad_de_liquidacion", conducta := "practicar_liquidacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "466", inciso := 3, modalidad := .plazo, sujeto := "otro:ejecutado", conducta := "pagar_deuda_liquidada",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 467 (procedimental). -/
def a_467 : List Norma := [
  { articulo := "467", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "ordenar_retencion_devolucion_de_impuestos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 468 (procedimental). -/
def a_468 : List Norma := [
  { articulo := "468", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "ratificar_convenio_de_pago_ante_juez",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "468", inciso := 2, modalidad := .plazo, sujeto := "otro:ejecutante", conducta := "solicitar_cumplimiento_convenio",
    condiciones := ["incumplimiento_de_cuota"], excepciones := [], remiteA := [] },
  { articulo := "468", inciso := 2, modalidad := .sancion, sujeto := "juez", conducta := "incrementar_deuda",
    condiciones := ["incumplimiento_de_cuota"], excepciones := [], remiteA := [] },
  { articulo := "468", inciso := 3, modalidad := .otra, sujeto := "tribunal", conducta := "tramitar_incidentalmente_incremento",
    condiciones := [], excepciones := [], remiteA := ["169"] }
]

/-- Art. 469 (procedimental). -/
def a_469 : List Norma := [
  { articulo := "469", inciso := 1, modalidad := .plazo, sujeto := "partes", conducta := "objetar_liquidacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "469", inciso := 2, modalidad := .obligacion, sujeto := "tribunal", conducta := "resolver_objecion_de_plano",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 470 (procedimental). -/
def a_470 : List Norma := [
  { articulo := "470", inciso := 1, modalidad := .plazo, sujeto := "otro:ejecutado", conducta := "oponer_excepciones_a_la_ejecucion",
    condiciones := [], excepciones := [], remiteA := ["469"] },
  { articulo := "470", inciso := 2, modalidad := .permiso, sujeto := "partes", conducta := "interponer_recurso_de_apelacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 471 (procedimental). -/
def a_471 : List Norma := [
  { articulo := "471", inciso := 1, modalidad := .obligacion, sujeto := "otro:ministro_de_fe", conducta := "trabar_embargo",
    condiciones := ["ejecutado_no_paga"], excepciones := [], remiteA := ["466", "468"] },
  { articulo := "471", inciso := 2, modalidad := .obligacion, sujeto := "tribunal", conducta := "ordenar_pago_al_ejecutante",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "471", inciso := 2, modalidad := .permiso, sujeto := "otro:ejecutante", conducta := "adjudicarse_bienes_rematados",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "471", inciso := 3, modalidad := .competencia, sujeto := "tribunal", conducta := "fijar_tramites_de_apremio",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 472 (procedimental). -/
def a_472 : List Norma := [
  { articulo := "472", inciso := 1, modalidad := .prohibicion, sujeto := "partes", conducta := "interponer_recurso_de_apelacion",
    condiciones := ["procedimiento_de_ejecucion"], excepciones := ["470"], remiteA := ["470"] }
]

/-- Art. 473 (procedimental). -/
def a_473 : List Norma := [
  { articulo := "473", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_codigo_procedimiento_civil_supletoriamente",
    condiciones := ["titulo_distinto_de_sentencia"], excepciones := [], remiteA := ["464", "ley-1552"] },
  { articulo := "473", inciso := 2, modalidad := .plazo, sujeto := "otro:unidad_de_liquidacion", conducta := "practicar_liquidacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "473", inciso := 3, modalidad := .obligacion, sujeto := "otro:ministro_de_fe", conducta := "requerir_pago_personalmente",
    condiciones := [], excepciones := [], remiteA := ["437"] },
  { articulo := "473", inciso := 4, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_reglas_de_ejecucion",
    condiciones := [], excepciones := [], remiteA := ["467", "468", "469", "470", "471"] }
]

/-- Art. 474 (procedimental). -/
def a_474 : List Norma := [
  { articulo := "474", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_codigo_procedimiento_civil_supletoriamente",
    condiciones := [], excepciones := [], remiteA := ["ley-1552"] }
]

/-- Art. 475 (procedimental). -/
def a_475 : List Norma := [
  { articulo := "475", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "interponer_recurso_de_reposicion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "475", inciso := 2, modalidad := .obligacion, sujeto := "partes", conducta := "interponer_recurso_de_reposicion",
    condiciones := ["resolucion_dictada_en_audiencia"], excepciones := [], remiteA := [] },
  { articulo := "475", inciso := 3, modalidad := .plazo, sujeto := "partes", conducta := "interponer_recurso_de_reposicion",
    condiciones := ["resolucion_dictada_fuera_de_audiencia"], excepciones := [], remiteA := [] }
]

/-- Art. 476 (procedimental). -/
def a_476 : List Norma := [
  { articulo := "476", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "interponer_recurso_de_apelacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "476", inciso := 2, modalidad := .otra, sujeto := "otro:corte_de_apelaciones", conducta := "conceder_apelacion_efecto_devolutivo",
    condiciones := ["resolucion_sobre_medida_cautelar"], excepciones := [], remiteA := [] },
  { articulo := "476", inciso := 3, modalidad := .otra, sujeto := "otro:corte_de_apelaciones", conducta := "conceder_apelacion_efecto_devolutivo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 477 (procedimental). -/
def a_477 : List Norma := [
  { articulo := "477", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "interponer_recurso_de_nulidad",
    condiciones := ["infraccion_sustancial_de_garantias_o_ley_influyente"], excepciones := [], remiteA := [] },
  { articulo := "477", inciso := 1, modalidad := .prohibicion, sujeto := "partes", conducta := "interponer_otros_recursos_contra_sentencia_definitiva",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "477", inciso := 2, modalidad := .definicion, sujeto := "partes", conducta := "interponer_recurso_de_nulidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 478 (procedimental). -/
def a_478 : List Norma := [
  { articulo := "478", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "interponer_recurso_de_nulidad",
    condiciones := ["letra_a"], excepciones := [], remiteA := [] },
  { articulo := "478", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "interponer_recurso_de_nulidad",
    condiciones := ["letra_b"], excepciones := [], remiteA := [] },
  { articulo := "478", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "interponer_recurso_de_nulidad",
    condiciones := ["letra_c"], excepciones := [], remiteA := [] },
  { articulo := "478", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "interponer_recurso_de_nulidad",
    condiciones := ["letra_d"], excepciones := [], remiteA := [] },
  { articulo := "478", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "interponer_recurso_de_nulidad",
    condiciones := ["letra_e"], excepciones := [], remiteA := ["459", "495", "501"] },
  { articulo := "478", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "interponer_recurso_de_nulidad",
    condiciones := ["letra_f"], excepciones := [], remiteA := [] },
  { articulo := "478", inciso := 2, modalidad := .obligacion, sujeto := "otro:corte_de_apelaciones", conducta := "dictar_sentencia_de_reemplazo",
    condiciones := ["causal_letras_b_c_e_f"], excepciones := [], remiteA := [] },
  { articulo := "478", inciso := 3, modalidad := .otra, sujeto := "otro:corte_de_apelaciones", conducta := "declarar_nulidad_procesal",
    condiciones := [], excepciones := ["vicio_influye_en_lo_dispositivo"], remiteA := [] },
  { articulo := "478", inciso := 4, modalidad := .obligacion, sujeto := "otro:recurrente", conducta := "senalar_causales_conjuntas_o_subsidiarias",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 479 (procedimental). -/
def a_479 : List Norma := [
  { articulo := "479", inciso := 1, modalidad := .plazo, sujeto := "partes", conducta := "interponer_recurso_de_nulidad",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "479", inciso := 2, modalidad := .obligacion, sujeto := "otro:recurrente", conducta := "fundamentar_recurso_de_nulidad",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "479", inciso := 3, modalidad := .prohibicion, sujeto := "otro:recurrente", conducta := "invocar_nuevas_causales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "479", inciso := 3, modalidad := .permiso, sujeto := "otro:corte_de_apelaciones", conducta := "acoger_nulidad_por_causal_distinta",
    condiciones := [], excepciones := [], remiteA := ["478"] }
]

/-- Art. 480 (procedimental). -/
def a_480 : List Norma := [
  { articulo := "480", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "pronunciarse_sobre_admisibilidad",
    condiciones := [], excepciones := [], remiteA := ["479"] },
  { articulo := "480", inciso := 2, modalidad := .plazo, sujeto := "tribunal", conducta := "remitir_antecedentes_a_la_corte",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "480", inciso := 3, modalidad := .otra, sujeto := "tribunal", conducta := "suspender_efectos_de_sentencia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "480", inciso := 4, modalidad := .otra, sujeto := "partes", conducta := "extender_efectos_de_nulidad",
    condiciones := [], excepciones := ["fundamentos_exclusivamente_personales"], remiteA := [] },
  { articulo := "480", inciso := 5, modalidad := .obligacion, sujeto := "otro:corte_de_apelaciones", conducta := "pronunciarse_sobre_admisibilidad",
    condiciones := [], excepciones := [], remiteA := ["479"] }
]

/-- Art. 481 (procedimental). -/
def a_481 : List Norma := [
  { articulo := "481", inciso := 1, modalidad := .otra, sujeto := "partes", conducta := "alegar_sin_relacion_previa",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "481", inciso := 2, modalidad := .plazo, sujeto := "partes", conducta := "alegar_ante_la_corte",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "481", inciso := 3, modalidad := .prohibicion, sujeto := "partes", conducta := "rendir_prueba_en_recurso",
    condiciones := [], excepciones := ["prueba_de_la_causal"], remiteA := [] },
  { articulo := "481", inciso := 4, modalidad := .sancion, sujeto := "otro:corte_de_apelaciones", conducta := "declarar_abandono_del_recurso",
    condiciones := ["recurrente_no_comparece"], excepciones := [], remiteA := [] }
]

/-- Art. 482 (procedimental). -/
def a_482 : List Norma := [
  { articulo := "482", inciso := 1, modalidad := .plazo, sujeto := "otro:corte_de_apelaciones", conducta := "fallar_recurso_de_nulidad",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "482", inciso := 2, modalidad := .plazo, sujeto := "otro:corte_de_apelaciones", conducta := "devolver_causa",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "482", inciso := 3, modalidad := .permiso, sujeto := "otro:corte_de_apelaciones", conducta := "corregir_errores_de_sentencia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "482", inciso := 4, modalidad := .prohibicion, sujeto := "partes", conducta := "recurrir_contra_fallo_de_nulidad",
    condiciones := [], excepciones := ["483"], remiteA := [] }
]

/-- Art. 483 (procedimental). -/
def a_483 : List Norma := [
  { articulo := "483", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "interponer_recurso_de_unificacion_de_jurisprudencia",
    condiciones := [], excepciones := [], remiteA := ["482"] },
  { articulo := "483", inciso := 2, modalidad := .otra, sujeto := "partes", conducta := "interponer_recurso_de_unificacion_de_jurisprudencia",
    condiciones := ["interpretaciones_divergentes_en_fallos_firmes"], excepciones := [], remiteA := [] }
]

/-- Art. 483-a (procedimental). -/
def a_483_a : List Norma := [
  { articulo := "483-a", inciso := 1, modalidad := .plazo, sujeto := "partes", conducta := "interponer_recurso_de_unificacion_de_jurisprudencia",
    condiciones := [], excepciones := [], remiteA := ["483"] },
  { articulo := "483-a", inciso := 2, modalidad := .obligacion, sujeto := "otro:recurrente", conducta := "fundamentar_recurso_de_unificacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "483-a", inciso := 3, modalidad := .obligacion, sujeto := "otro:corte_de_apelaciones", conducta := "declarar_inadmisible_por_extemporaneo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "483-a", inciso := 4, modalidad := .permiso, sujeto := "otro:parte_vencida", conducta := "exigir_fianza_de_resultas",
    condiciones := ["solicitud_conjunta_con_recurso"], excepciones := [], remiteA := [] },
  { articulo := "483-a", inciso := 5, modalidad := .obligacion, sujeto := "otro:corte_de_apelaciones", conducta := "resolver_fianza_de_resultas",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "483-a", inciso := 6, modalidad := .obligacion, sujeto := "otro:corte_de_apelaciones", conducta := "remitir_antecedentes_a_la_corte",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "483-a", inciso := 7, modalidad := .permiso, sujeto := "otro:corte_suprema", conducta := "declarar_inadmisible_recurso",
    condiciones := ["unanimidad"], excepciones := [], remiteA := [] },
  { articulo := "483-a", inciso := 8, modalidad := .plazo, sujeto := "otro:recurrido", conducta := "hacerse_parte_en_recurso",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 483-b (procedimental). -/
def a_483_b : List Norma := [
  { articulo := "483-b", inciso := 1, modalidad := .otra, sujeto := "otro:corte_suprema", conducta := "conocer_recurso_de_unificacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 483-c (procedimental). -/
def a_483_c : List Norma := [
  { articulo := "483-c", inciso := 1, modalidad := .otra, sujeto := "otro:corte_suprema", conducta := "fallar_recurso_de_unificacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "483-c", inciso := 2, modalidad := .obligacion, sujeto := "otro:corte_suprema", conducta := "dictar_sentencia_de_reemplazo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "483-c", inciso := 3, modalidad := .prohibicion, sujeto := "partes", conducta := "recurrir_contra_fallo_de_unificacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 484 (procedimental). -/
def a_484 : List Norma := [
  { articulo := "484", inciso := 1, modalidad := .obligacion, sujeto := "otro:corte_de_apelaciones", conducta := "conocer_causas_laborales_con_preferencia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "484", inciso := 2, modalidad := .obligacion, sujeto := "otro:presidente_corte_de_apelaciones", conducta := "designar_dia_semanal_causas_laborales",
    condiciones := [], excepciones := [], remiteA := ["codigo-organico-de-tribunales:69"] },
  { articulo := "484", inciso := 3, modalidad := .obligacion, sujeto := "otro:presidente_corte_de_apelaciones", conducta := "destinar_sala_exclusiva",
    condiciones := ["atraso_mayor_dos_meses", "corte_con_mas_de_dos_salas"], excepciones := [], remiteA := [] }
]

/-- Art. 485 (procedimental). -/
def a_485 : List Norma := [
  { articulo := "485", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "conocer_tutela_de_derechos_fundamentales",
    condiciones := [], excepciones := [], remiteA := ["constitucion:19"] },
  { articulo := "485", inciso := 2, modalidad := .competencia, sujeto := "tribunal", conducta := "conocer_tutela_de_derechos_fundamentales",
    condiciones := [], excepciones := [], remiteA := ["2"] },
  { articulo := "485", inciso := 3, modalidad := .definicion, sujeto := "empleador", conducta := "lesionar_derechos_fundamentales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "485", inciso := 3, modalidad := .prohibicion, sujeto := "empleador", conducta := "ejercer_represalias",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "485", inciso := 4, modalidad := .prohibicion, sujeto := "trabajador", conducta := "denunciar_tutela_tras_recurso_de_proteccion",
    condiciones := ["recurso_de_proteccion_interpuesto"], excepciones := [], remiteA := ["constitucion:20"] }
]

/-- Art. 486 (procedimental). -/
def a_486 : List Norma := [
  { articulo := "486", inciso := 1, modalidad := .permiso, sujeto := "trabajador", conducta := "denunciar_vulneracion_derechos_fundamentales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "486", inciso := 2, modalidad := .permiso, sujeto := "organizacion_sindical", conducta := "hacerse_parte_como_coadyuvante",
    condiciones := ["trabajador_afiliado"], excepciones := [], remiteA := [] },
  { articulo := "486", inciso := 3, modalidad := .permiso, sujeto := "organizacion_sindical", conducta := "denunciar_vulneracion_derechos_fundamentales",
    condiciones := ["trabajador_afiliado"], excepciones := [], remiteA := [] },
  { articulo := "486", inciso := 4, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "emitir_informe_de_fiscalizacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "486", inciso := 5, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "denunciar_vulneracion_derechos_fundamentales",
    condiciones := [], excepciones := [], remiteA := ["dfl-2-1967", "505"] },
  { articulo := "486", inciso := 6, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "realizar_mediacion_previa",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "486", inciso := 7, modalidad := .plazo, sujeto := "trabajador", conducta := "denunciar_vulneracion_derechos_fundamentales",
    condiciones := [], excepciones := [], remiteA := ["168"] }
]

/-- Art. 487 (procedimental). -/
def a_487 : List Norma := [
  { articulo := "487", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "conocer_tutela_de_derechos_fundamentales",
    condiciones := [], excepciones := [], remiteA := ["485"] },
  { articulo := "487", inciso := 2, modalidad := .prohibicion, sujeto := "trabajador", conducta := "acumular_acciones",
    condiciones := [], excepciones := ["489"], remiteA := [] }
]

/-- Art. 488 (procedimental). -/
def a_488 : List Norma := [
  { articulo := "488", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "tramitar_tutela_con_preferencia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "488", inciso := 2, modalidad := .obligacion, sujeto := "tribunal", conducta := "tramitar_tutela_con_preferencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 489 (computable). -/
def a_489 : List Norma := [
  { articulo := "489", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "denunciar_vulneracion_derechos_fundamentales",
    condiciones := ["vulneracion_con_ocasion_del_despido"], excepciones := [], remiteA := ["485"] },
  { articulo := "489", inciso := 2, modalidad := .plazo, sujeto := "trabajador", conducta := "denunciar_vulneracion_derechos_fundamentales",
    condiciones := [], excepciones := [], remiteA := ["168"] },
  { articulo := "489", inciso := 3, modalidad := .obligacion, sujeto := "juez", conducta := "ordenar_pago_indemnizacion_por_tutela",
    condiciones := [], excepciones := [], remiteA := ["162", "163", "168"] },
  { articulo := "489", inciso := 4, modalidad := .derecho, sujeto := "trabajador", conducta := "optar_por_reincorporacion",
    condiciones := ["despido_discriminatorio_grave"], excepciones := [], remiteA := ["2"] },
  { articulo := "489", inciso := 5, modalidad := .obligacion, sujeto := "tribunal", conducta := "fijar_indemnizacion_incidentalmente",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "489", inciso := 6, modalidad := .permiso, sujeto := "juez", conducta := "requerir_informe_de_fiscalizacion",
    condiciones := [], excepciones := [], remiteA := ["486"] },
  { articulo := "489", inciso := 7, modalidad := .obligacion, sujeto := "trabajador", conducta := "acumular_acciones",
    condiciones := ["acciones_emanan_de_mismos_hechos"], excepciones := [], remiteA := ["488"] },
  { articulo := "489", inciso := 7, modalidad := .sancion, sujeto := "trabajador", conducta := "renunciar_accion_no_ejercida",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "489", inciso := 8, modalidad := .obligacion, sujeto := "juez", conducta := "ordenar_pago_indemnizacion_por_tutela",
    condiciones := ["funcionario_publico_con_estatuto_especial"], excepciones := [], remiteA := ["1", "162", "163"] },
  { articulo := "489", inciso := 8, modalidad := .derecho, sujeto := "trabajador", conducta := "optar_por_reincorporacion",
    condiciones := ["funcionario_publico_con_estatuto_especial", "despido_discriminatorio_grave"], excepciones := [], remiteA := ["2"] }
]

/-- Art. 489-bis (deontico). -/
def a_489_bis : List Norma := [
  { articulo := "489-bis", inciso := 1, modalidad := .presuncion, sujeto := "juez", conducta := "calificar_despido_discriminatorio_grave",
    condiciones := ["despido_discriminatorio", "trabajador_con_cancer"], excepciones := [], remiteA := ["489"] }
]

/-- Art. 490 (procedimental). -/
def a_490 : List Norma := [
  { articulo := "490", inciso := 1, modalidad := .obligacion, sujeto := "trabajador", conducta := "presentar_denuncia_de_tutela",
    condiciones := [], excepciones := [], remiteA := ["446"] },
  { articulo := "490", inciso := 2, modalidad := .plazo, sujeto := "trabajador", conducta := "subsanar_defectos_de_la_demanda",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 491 (procedimental). -/
def a_491 : List Norma := [
  { articulo := "491", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_procedimiento_general_supletoriamente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 492 (procedimental). -/
def a_492 : List Norma := [
  { articulo := "492", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "suspender_efectos_del_acto_impugnado",
    condiciones := ["lesion_grave_o_irreversible"], excepciones := [], remiteA := [] },
  { articulo := "492", inciso := 1, modalidad := .sancion, sujeto := "juez", conducta := "aplicar_multa",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "492", inciso := 2, modalidad := .prohibicion, sujeto := "partes", conducta := "recurrir_contra_suspension",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 493 (procedimental). -/
def a_493 : List Norma := [
  { articulo := "493", inciso := 1, modalidad := .obligacion, sujeto := "otro:denunciado", conducta := "justificar_medidas_adoptadas",
    condiciones := ["indicios_suficientes_de_vulneracion"], excepciones := [], remiteA := [] }
]

/-- Art. 494 (procedimental). -/
def a_494 : List Norma := [
  { articulo := "494", inciso := 1, modalidad := .plazo, sujeto := "juez", conducta := "dictar_sentencia",
    condiciones := [], excepciones := [], remiteA := ["457"] }
]

/-- Art. 495 (procedimental). -/
def a_495 : List Norma := [
  { articulo := "495", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "fundamentar_sentencia",
    condiciones := [], excepciones := [], remiteA := ["492"] },
  { articulo := "495", inciso := 2, modalidad := .prohibicion, sujeto := "juez", conducta := "autorizar_acuerdo_que_mantenga_lesion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "495", inciso := 3, modalidad := .obligacion, sujeto := "tribunal", conducta := "remitir_sentencia_a_direccion_del_trabajo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 496 (procedimental). -/
def a_496 : List Norma := [
  { articulo := "496", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_procedimiento_monitorio",
    condiciones := ["cuantia_hasta_15_ingresos_minimos"], excepciones := [], remiteA := ["162", "201"] }
]

/-- Art. 497 (procedimental). -/
def a_497 : List Norma := [
  { articulo := "497", inciso := 1, modalidad := .obligacion, sujeto := "trabajador", conducta := "reclamar_ante_inspeccion_del_trabajo",
    condiciones := [], excepciones := ["201"], remiteA := [] },
  { articulo := "497", inciso := 2, modalidad := .otra, sujeto := "trabajador", conducta := "reclamar_ante_inspeccion_del_trabajo",
    condiciones := [], excepciones := [], remiteA := ["201"] },
  { articulo := "497", inciso := 3, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "citar_comparendo_de_conciliacion",
    condiciones := [], excepciones := [], remiteA := ["508"] },
  { articulo := "497", inciso := 4, modalidad := .obligacion, sujeto := "partes", conducta := "concurrir_con_instrumentos_probatorios",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "497", inciso := 5, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "levantar_acta_de_comparendo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 498 (procedimental). -/
def a_498 : List Norma := [
  { articulo := "498", inciso := 1, modalidad := .sancion, sujeto := "trabajador", conducta := "archivar_reclamo",
    condiciones := ["reclamante_no_comparece"], excepciones := [], remiteA := [] },
  { articulo := "498", inciso := 2, modalidad := .permiso, sujeto := "trabajador", conducta := "presentar_demanda",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 499 (procedimental). -/
def a_499 : List Norma := [
  { articulo := "499", inciso := 1, modalidad := .permiso, sujeto := "trabajador", conducta := "presentar_demanda",
    condiciones := ["sin_conciliacion_total"], excepciones := [], remiteA := ["168", "201"] },
  { articulo := "499", inciso := 2, modalidad := .obligacion, sujeto := "trabajador", conducta := "presentar_demanda",
    condiciones := [], excepciones := [], remiteA := ["446"] },
  { articulo := "499", inciso := 3, modalidad := .obligacion, sujeto := "trabajador", conducta := "acompanar_acta_de_comparendo",
    condiciones := [], excepciones := ["201"], remiteA := [] }
]

/-- Art. 500 (procedimental). -/
def a_500 : List Norma := [
  { articulo := "500", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "resolver_de_plano_demanda_monitoria",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "500", inciso := 2, modalidad := .plazo, sujeto := "partes", conducta := "reclamar_resolucion_monitoria",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "500", inciso := 3, modalidad := .otra, sujeto := "tribunal", conducta := "notificar_personalmente_demanda",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "500", inciso := 4, modalidad := .obligacion, sujeto := "tribunal", conducta := "advertir_efectos_de_no_reclamar",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "500", inciso := 5, modalidad := .plazo, sujeto := "tribunal", conducta := "citar_audiencia_unica",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "500", inciso := 6, modalidad := .obligacion, sujeto := "tribunal", conducta := "iniciar_ejecucion_de_oficio",
    condiciones := ["reclamo_parcial_del_empleador"], excepciones := [], remiteA := ["462"] }
]

/-- Art. 501 (procedimental). -/
def a_501 : List Norma := [
  { articulo := "501", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "concurrir_con_instrumentos_probatorios",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "501", inciso := 2, modalidad := .otra, sujeto := "tribunal", conducta := "celebrar_audiencia_con_partes_asistentes",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "501", inciso := 3, modalidad := .obligacion, sujeto := "juez", conducta := "dictar_sentencia",
    condiciones := [], excepciones := [], remiteA := ["459"] },
  { articulo := "501", inciso := 4, modalidad := .plazo, sujeto := "juez", conducta := "dictar_sentencia",
    condiciones := ["causa_compleja_o_de_interes_colectivo"], excepciones := [], remiteA := ["457"] }
]

/-- Art. 502 (procedimental). -/
def a_502 : List Norma := [
  { articulo := "502", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "recurrir_resolucion_monitoria",
    condiciones := [], excepciones := ["483"], remiteA := ["483"] }
]

/-- Art. 503 (procedimental). -/
def a_503 : List Norma := [
  { articulo := "503", inciso := 1, modalidad := .competencia, sujeto := "inspeccion_del_trabajo", conducta := "aplicar_multa",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "503", inciso := 2, modalidad := .otra, sujeto := "inspeccion_del_trabajo", conducta := "aplicar_representacion_del_empleador",
    condiciones := [], excepciones := [], remiteA := ["4"] },
  { articulo := "503", inciso := 3, modalidad := .plazo, sujeto := "empleador", conducta := "reclamar_multa_administrativa",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "503", inciso := 4, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_procedimiento_monitorio",
    condiciones := ["multa_hasta_10_ingresos_minimos"], excepciones := [], remiteA := ["500"] },
  { articulo := "503", inciso := 5, modalidad := .permiso, sujeto := "partes", conducta := "recurrir_resolucion_monitoria",
    condiciones := [], excepciones := [], remiteA := ["502"] }
]

/-- Art. 504 (procedimental). -/
def a_504 : List Norma := [
  { articulo := "504", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_procedimiento_monitorio",
    condiciones := [], excepciones := [], remiteA := ["500"] }
]

/-- Art. 505 (organico). -/
def a_505 : List Norma := [
  { articulo := "505", inciso := 1, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "fiscalizar_cumplimiento_legislacion_laboral",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "505", inciso := 2, modalidad := .obligacion, sujeto := "otro:funcionario_publico", conducta := "informar_infracciones_laborales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "505", inciso := 3, modalidad := .permiso, sujeto := "direccion_del_trabajo", conducta := "disponer_consulta_publica",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "505", inciso := 4, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "publicar_procedimiento_de_consulta",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "505", inciso := 5, modalidad := .otra, sujeto := "direccion_del_trabajo", conducta := "disponer_consulta_publica",
    condiciones := [], excepciones := [], remiteA := ["ley-20500"] }
]

/-- Art. 505-bis (definicion). -/
def a_505_bis : List Norma := [
  { articulo := "505-bis", inciso := 1, modalidad := .definicion, sujeto := "empleador", conducta := "clasificar_tamano_de_empresa",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "505-bis", inciso := 2, modalidad := .definicion, sujeto := "empleador", conducta := "clasificar_tamano_de_empresa",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 505-a (procedimental). -/
def a_505_a : List Norma := [
  { articulo := "505-a", inciso := 1, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "ajustar_fiscalizacion_a_principios",
    condiciones := [], excepciones := [], remiteA := ["dfl-2-1967", "ley-18575", "ley-19880"] },
  { articulo := "505-a", inciso := 2, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "regular_procedimiento_de_fiscalizacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 506 (computable). -/
def a_506 : List Norma := [
  { articulo := "506", inciso := 1, modalidad := .sancion, sujeto := "inspeccion_del_trabajo", conducta := "aplicar_multa",
    condiciones := [], excepciones := ["sancion_especial"], remiteA := [] },
  { articulo := "506", inciso := 2, modalidad := .sancion, sujeto := "inspeccion_del_trabajo", conducta := "aplicar_multa",
    condiciones := ["micro_empresa"], excepciones := [], remiteA := ["505-bis"] },
  { articulo := "506", inciso := 3, modalidad := .sancion, sujeto := "inspeccion_del_trabajo", conducta := "aplicar_multa",
    condiciones := ["pequena_empresa"], excepciones := [], remiteA := ["505-bis"] },
  { articulo := "506", inciso := 4, modalidad := .sancion, sujeto := "inspeccion_del_trabajo", conducta := "aplicar_multa",
    condiciones := ["mediana_empresa"], excepciones := [], remiteA := ["505-bis"] },
  { articulo := "506", inciso := 5, modalidad := .sancion, sujeto := "inspeccion_del_trabajo", conducta := "aplicar_multa",
    condiciones := ["gran_empresa"], excepciones := [], remiteA := ["505-bis"] },
  { articulo := "506", inciso := 6, modalidad := .sancion, sujeto := "inspeccion_del_trabajo", conducta := "aplicar_multa",
    condiciones := ["multa_especial", "condiciones_incisos_4_y_5"], excepciones := [], remiteA := ["506"] },
  { articulo := "506", inciso := 7, modalidad := .sancion, sujeto := "inspeccion_del_trabajo", conducta := "aplicar_multa",
    condiciones := ["infraccion_fuero_sindical"], excepciones := [], remiteA := [] }
]

/-- Art. 506-bis (deontico). -/
def a_506_bis : List Norma := [
  { articulo := "506-bis", inciso := 1, modalidad := .permiso, sujeto := "inspeccion_del_trabajo", conducta := "conceder_plazo_de_correccion",
    condiciones := ["micro_o_pequena_empresa", "sin_riesgo_inminente"], excepciones := [], remiteA := [] }
]

/-- Art. 506-ter (computable). -/
def a_506_ter : List Norma := [
  { articulo := "506-ter", inciso := 1, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "autorizar_sustitucion_de_multa",
    condiciones := ["micro_o_pequena_empresa", "no_reclamo_judicial", "solicitud_del_sancionado"], excepciones := [], remiteA := ["503", "511"] },
  { articulo := "506-ter", inciso := 1, modalidad := .otra, sujeto := "empleador", conducta := "sustituir_multa_por_programa_de_asistencia",
    condiciones := ["infraccion_higiene_y_seguridad"], excepciones := [], remiteA := ["ley-16744"] },
  { articulo := "506-ter", inciso := 1, modalidad := .otra, sujeto := "empleador", conducta := "sustituir_multa_por_capacitacion",
    condiciones := ["infraccion_corregida"], excepciones := [], remiteA := [] },
  { articulo := "506-ter", inciso := 2, modalidad := .plazo, sujeto := "empleador", conducta := "solicitar_sustitucion_de_multa",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "506-ter", inciso := 3, modalidad := .sancion, sujeto := "inspeccion_del_trabajo", conducta := "aumentar_multa",
    condiciones := ["incumple_programa_sustitutivo"], excepciones := [], remiteA := [] }
]

/-- Art. 506-quater (computable). -/
def a_506_quater : List Norma := [
  { articulo := "506-quater", inciso := 1, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "categorizar_infracciones",
    condiciones := [], excepciones := [], remiteA := ["506", "505-a"] }
]

/-- Art. 507 (procedimental). -/
def a_507 : List Norma := [
  { articulo := "507", inciso := 1, modalidad := .permiso, sujeto := "sindicato", conducta := "demandar_declaracion_de_unico_empleador",
    condiciones := [], excepciones := [], remiteA := ["3"] },
  { articulo := "507", inciso := 2, modalidad := .prohibicion, sujeto := "sindicato", conducta := "demandar_declaracion_de_unico_empleador",
    condiciones := ["periodo_de_negociacion_colectiva"], excepciones := [], remiteA := [] },
  { articulo := "507", inciso := 3, modalidad := .obligacion, sujeto := "juez", conducta := "declarar_unico_empleador",
    condiciones := [], excepciones := [], remiteA := ["3"] },
  { articulo := "507", inciso := 3, modalidad := .sancion, sujeto := "juez", conducta := "aplicar_multa",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "507", inciso := 3, modalidad := .sancion, sujeto := "juez", conducta := "aplicar_multa",
    condiciones := ["simulacion_o_subterfugio"], excepciones := [], remiteA := ["506"] },
  { articulo := "507", inciso := 4, modalidad := .definicion, sujeto := "empleador", conducta := "utilizar_subterfugio",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "507", inciso := 5, modalidad := .otra, sujeto := "juez", conducta := "declarar_unico_empleador",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "507", inciso := 6, modalidad := .plazo, sujeto := "sindicato", conducta := "demandar_declaracion_de_unico_empleador",
    condiciones := [], excepciones := [], remiteA := ["3"] },
  { articulo := "507", inciso := 7, modalidad := .permiso, sujeto := "empleador", conducta := "solicitar_termino_de_unico_empleador",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "507", inciso := 8, modalidad := .plazo, sujeto := "sindicato", conducta := "oponerse_a_termino_de_unico_empleador",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 508 (procedimental). -/
def a_508 : List Norma := [
  { articulo := "508", inciso := 1, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "notificar_por_correo_electronico",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "508", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "registrar_correo_electronico",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "508", inciso := 2, modalidad := .permiso, sujeto := "direccion_del_trabajo", conducta := "notificar_personalmente_o_por_carta",
    condiciones := [], excepciones := [], remiteA := ["516"] },
  { articulo := "508", inciso := 3, modalidad := .presuncion, sujeto := "partes", conducta := "quedar_notificado_por_carta_certificada",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 509 (remision). -/
def a_509 : List Norma := [
  { articulo := "509", inciso := 1, modalidad := .sancion, sujeto := "estado", conducta := "sancionar_falsedad_de_certificados",
    condiciones := ["remision_sin_numero_de_articulo"], excepciones := [], remiteA := [] }
]

/-- Art. 510 (computable). -/
def a_510 : List Norma := [
  { articulo := "510", inciso := 1, modalidad := .plazo, sujeto := "trabajador", conducta := "ejercer_derecho_dentro_de_plazo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "510", inciso := 2, modalidad := .plazo, sujeto := "trabajador", conducta := "ejercer_accion_laboral",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "510", inciso := 3, modalidad := .plazo, sujeto := "trabajador", conducta := "demandar_nulidad_del_despido",
    condiciones := [], excepciones := [], remiteA := ["162"] },
  { articulo := "510", inciso := 4, modalidad := .plazo, sujeto := "trabajador", conducta := "cobrar_horas_extraordinarias",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "510", inciso := 5, modalidad := .otra, sujeto := "trabajador", conducta := "suspender_prescripcion",
    condiciones := [], excepciones := [], remiteA := ["codigo-civil:2523", "codigo-civil:2524"] },
  { articulo := "510", inciso := 6, modalidad := .otra, sujeto := "trabajador", conducta := "suspender_prescripcion",
    condiciones := ["reclamo_administrativo_identico"], excepciones := [], remiteA := [] }
]

/-- Art. 511 (computable). -/
def a_511 : List Norma := [
  { articulo := "511", inciso := 1, modalidad := .permiso, sujeto := "otro:director_del_trabajo", conducta := "reconsiderar_multa_administrativa",
    condiciones := ["no_reclamo_judicial", "no_solicito_sustitucion"], excepciones := [], remiteA := ["503", "506-ter"] },
  { articulo := "511", inciso := 2, modalidad := .otra, sujeto := "otro:director_del_trabajo", conducta := "rebajar_multa",
    condiciones := ["correccion_dentro_de_15_dias_habiles"], excepciones := [], remiteA := [] },
  { articulo := "511", inciso := 3, modalidad := .plazo, sujeto := "partes", conducta := "computar_plazo_de_dias",
    condiciones := [], excepciones := [], remiteA := ["ley-19880:25"] }
]

/-- Art. 512 (procedimental). -/
def a_512 : List Norma := [
  { articulo := "512", inciso := 1, modalidad := .plazo, sujeto := "empleador", conducta := "solicitar_reconsideracion_de_multa",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "512", inciso := 2, modalidad := .plazo, sujeto := "empleador", conducta := "reclamar_multa_administrativa",
    condiciones := [], excepciones := [], remiteA := ["503"] }
]

/-- Art. 513 (deontico). -/
def a_513 : List Norma := [
  { articulo := "513", inciso := 1, modalidad := .plazo, sujeto := "empleador", conducta := "informar_robo_de_documentacion_laboral",
    condiciones := [], excepciones := [], remiteA := ["dfl-2-1967:31"] },
  { articulo := "513", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "invocar_perdida_de_documentacion",
    condiciones := [], excepciones := ["aviso_a_inspeccion_y_denuncia_policial"], remiteA := [] }
]

/-- Art. 514 (organico). -/
def a_514 : List Norma := [
  { articulo := "514", inciso := 1, modalidad := .permiso, sujeto := "direccion_del_trabajo", conducta := "acceder_documentacion_electronica",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "514", inciso := 2, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "comunicarse_por_medios_electronicos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "514", inciso := 3, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "disponer_sistema_electronico_de_tramitacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "514", inciso := 4, modalidad := .otra, sujeto := "direccion_del_trabajo", conducta := "comunicarse_por_medios_electronicos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 515 (deontico). -/
def a_515 : List Norma := [
  { articulo := "515", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "registrar_correo_electronico",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "515", inciso := 2, modalidad := .obligacion, sujeto := "ministerio", conducta := "dictar_reglamento_registro_electronico_laboral",
    condiciones := [], excepciones := [], remiteA := ["dfl-2-1967:31"] },
  { articulo := "515", inciso := 2, modalidad := .permiso, sujeto := "empleador", conducta := "centralizar_documentacion_laboral",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "515", inciso := 3, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "proporcionar_informacion_a_tribunales",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 516 (procedimental). -/
def a_516 : List Norma := [
  { articulo := "516", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "solicitar_comunicacion_no_electronica",
    condiciones := ["sin_acceso_a_medios_electronicos"], excepciones := [], remiteA := ["514", "515"] },
  { articulo := "516", inciso := 2, modalidad := .permiso, sujeto := "partes", conducta := "recibir_notificacion_en_oficina",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 517 (deontico). -/
def a_517 : List Norma := [
  { articulo := "517", inciso := 1, modalidad := .permiso, sujeto := "direccion_del_trabajo", conducta := "celebrar_convenios_de_datos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "517", inciso := 2, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "tratar_datos_conforme_a_ley",
    condiciones := [], excepciones := [], remiteA := ["ley-19628:2"] },
  { articulo := "517", inciso := 3, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "guardar_reserva_de_datos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "517", inciso := 3, modalidad := .sancion, sujeto := "estado", conducta := "sancionar_falta_a_probidad",
    condiciones := [], excepciones := [], remiteA := ["dfl-29-2004:125", "dfl-2-1967:40"] }
]

/-- Art. 518 (organico). -/
def a_518 : List Norma := [
  { articulo := "518", inciso := 1, modalidad := .permiso, sujeto := "direccion_del_trabajo", conducta := "usar_vehiculos_fiscales_en_dias_inhabiles",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 519 (organico). -/
def a_519 : List Norma := [
  { articulo := "519", inciso := 1, modalidad := .permiso, sujeto := "direccion_del_trabajo", conducta := "querellarse_por_delitos",
    condiciones := [], excepciones := [], remiteA := [] }
]

def bloque0 : List Norma := a_415 ++ a_416 ++ a_417 ++ a_418 ++ a_419 ++ a_420 ++ a_421 ++ a_422 ++ a_423 ++ a_424 ++ a_425 ++ a_426 ++ a_427 ++ a_427_bis ++ a_428 ++ a_429 ++ a_430 ++ a_431 ++ a_432 ++ a_433 ++ a_434 ++ a_435 ++ a_436 ++ a_437 ++ a_438 ++ a_439 ++ a_439_bis ++ a_440 ++ a_441 ++ a_442 ++ a_443 ++ a_444 ++ a_445 ++ a_446 ++ a_447 ++ a_448 ++ a_449 ++ a_450 ++ a_451 ++ a_452
def bloque1 : List Norma := a_453 ++ a_454 ++ a_455 ++ a_456 ++ a_457 ++ a_458 ++ a_459 ++ a_460 ++ a_461 ++ a_462 ++ a_463 ++ a_464 ++ a_465 ++ a_466 ++ a_467 ++ a_468 ++ a_469 ++ a_470 ++ a_471 ++ a_472 ++ a_473 ++ a_474 ++ a_475 ++ a_476 ++ a_477 ++ a_478 ++ a_479 ++ a_480 ++ a_481 ++ a_482 ++ a_483 ++ a_483_a ++ a_483_b ++ a_483_c ++ a_484 ++ a_485 ++ a_486 ++ a_487 ++ a_488 ++ a_489
def bloque2 : List Norma := a_489_bis ++ a_490 ++ a_491 ++ a_492 ++ a_493 ++ a_494 ++ a_495 ++ a_496 ++ a_497 ++ a_498 ++ a_499 ++ a_500 ++ a_501 ++ a_502 ++ a_503 ++ a_504 ++ a_505 ++ a_505_bis ++ a_505_a ++ a_506 ++ a_506_bis ++ a_506_ter ++ a_506_quater ++ a_507 ++ a_508 ++ a_509 ++ a_510 ++ a_511 ++ a_512 ++ a_513 ++ a_514 ++ a_515 ++ a_516 ++ a_517 ++ a_518 ++ a_519

def normas : List Norma := bloque0 ++ bloque1 ++ bloque2

def articulos : List String := ["415", "416", "417", "418", "419", "420", "421", "422", "423", "424", "425", "426", "427", "427-bis", "428", "429", "430", "431", "432", "433", "434", "435", "436", "437", "438", "439", "439-bis", "440", "441", "442", "443", "444", "445", "446", "447", "448", "449", "450", "451", "452", "453", "454", "455", "456", "457", "458", "459", "460", "461", "462", "463", "464", "465", "466", "467", "468", "469", "470", "471", "472", "473", "474", "475", "476", "477", "478", "479", "480", "481", "482", "483", "483-a", "483-b", "483-c", "484", "485", "486", "487", "488", "489", "489-bis", "490", "491", "492", "493", "494", "495", "496", "497", "498", "499", "500", "501", "502", "503", "504", "505", "505-bis", "505-a", "506", "506-bis", "506-ter", "506-quater", "507", "508", "509", "510", "511", "512", "513", "514", "515", "516", "517", "518", "519"]

end LeyesChile.Estructura.CodigoTrabajo.Libro5
