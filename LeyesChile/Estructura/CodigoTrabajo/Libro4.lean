-- Archivo generado por scripts/estructura.py a partir de
-- fuentes/codigo-trabajo/estructura/libro-4.json. No editar a mano.
import LeyesChile.Nucleo.Deontico

namespace LeyesChile.Estructura.CodigoTrabajo.Libro4

open LeyesChile.Estructura

/-- Art. 303 (deontico). -/
def a_303 : List Norma := [
  { articulo := "303", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "negociar_de_buena_fe",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "303", inciso := 2, modalidad := .otra, sujeto := "empleador", conducta := "considerar_unico_empleador",
    condiciones := ["direccion_laboral_comun"], excepciones := [], remiteA := ["3"] }
]

/-- Art. 304 (deontico). -/
def a_304 : List Norma := [
  { articulo := "304", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "negociar_colectivamente",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "304", inciso := 2, modalidad := .prohibicion, sujeto := "partes", conducta := "negociar_colectivamente",
    condiciones := ["empresa_dependiente_ministerio_defensa"], excepciones := [], remiteA := [] },
  { articulo := "304", inciso := 3, modalidad := .prohibicion, sujeto := "partes", conducta := "negociar_colectivamente",
    condiciones := ["presupuesto_financiado_mas_50_porcentaje_por_estado"], excepciones := ["establecimiento_particular_subvencionado", "establecimiento_tecnico_profesional_dl_3166"], remiteA := [] },
  { articulo := "304", inciso := 4, modalidad := .otra, sujeto := "partes", conducta := "negociar_colectivamente",
    condiciones := ["establecimiento_particular_subvencionado"], excepciones := [], remiteA := ["dl-3476", "dl-3166"] },
  { articulo := "304", inciso := 5, modalidad := .competencia, sujeto := "ministerio", conducta := "determinar_negociacion_por_establecimiento",
    condiciones := ["empresa_con_participacion_estatal_mayoritaria"], excepciones := [], remiteA := [] }
]

/-- Art. 305 (deontico). -/
def a_305 : List Norma := [
  { articulo := "305", inciso := 1, modalidad := .prohibicion, sujeto := "trabajador", conducta := "negociar_colectivamente",
    condiciones := ["trabajador_con_facultades_generales_de_administracion"], excepciones := [], remiteA := [] },
  { articulo := "305", inciso := 1, modalidad := .prohibicion, sujeto := "trabajador", conducta := "negociar_colectivamente",
    condiciones := ["micro_o_pequena_empresa", "personal_de_confianza_con_mando_superior"], excepciones := [], remiteA := [] },
  { articulo := "305", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "dejar_constancia_impedimento_negociar_en_contrato",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "305", inciso := 2, modalidad := .presuncion, sujeto := "trabajador", conducta := "negociar_colectivamente",
    condiciones := ["sin_constancia_en_contrato"], excepciones := [], remiteA := [] },
  { articulo := "305", inciso := 3, modalidad := .derecho, sujeto := "trabajador", conducta := "reclamar_impedimento_negociar",
    condiciones := [], excepciones := [], remiteA := ["504"] },
  { articulo := "305", inciso := 4, modalidad := .permiso, sujeto := "empleador", conducta := "excusarse_negociar_con_aprendices",
    condiciones := ["micro_pequena_o_mediana_empresa", "contrato_de_aprendizaje"], excepciones := [], remiteA := [] }
]

/-- Art. 306 (deontico). -/
def a_306 : List Norma := [
  { articulo := "306", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_materias_negociacion_colectiva",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "306", inciso := 2, modalidad := .permiso, sujeto := "partes", conducta := "negociar_materias_adicionales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "306", inciso := 3, modalidad := .permiso, sujeto := "partes", conducta := "negociar_acuerdos_extension_y_pactos_especiales",
    condiciones := [], excepciones := [], remiteA := ["322"] },
  { articulo := "306", inciso := 4, modalidad := .prohibicion, sujeto := "partes", conducta := "negociar_facultades_de_administracion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "306", inciso := 5, modalidad := .permiso, sujeto := "empresa_principal", conducta := "ejecutar_servicio_subcontratado_en_huelga",
    condiciones := ["huelga_en_contratista"], excepciones := [], remiteA := [] }
]

/-- Art. 307 (deontico). -/
def a_307 : List Norma := [
  { articulo := "307", inciso := 1, modalidad := .prohibicion, sujeto := "trabajador", conducta := "estar_afecto_a_mas_de_un_contrato_colectivo",
    condiciones := ["mismo_empleador"], excepciones := [], remiteA := [] }
]

/-- Art. 308 (computable). -/
def a_308 : List Norma := [
  { articulo := "308", inciso := 1, modalidad := .plazo, sujeto := "partes", conducta := "negociar_colectivamente",
    condiciones := ["micro_o_pequena_empresa"], excepciones := [], remiteA := [] },
  { articulo := "308", inciso := 1, modalidad := .plazo, sujeto := "partes", conducta := "negociar_colectivamente",
    condiciones := ["mediana_empresa"], excepciones := [], remiteA := [] },
  { articulo := "308", inciso := 1, modalidad := .plazo, sujeto := "partes", conducta := "negociar_colectivamente",
    condiciones := ["gran_empresa"], excepciones := [], remiteA := [] }
]

/-- Art. 309 (computable). -/
def a_309 : List Norma := [
  { articulo := "309", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_fuero_negociacion",
    condiciones := ["afiliado_sindicato_en_negociacion_reglada"], excepciones := [], remiteA := [] },
  { articulo := "309", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_fuero_negociacion",
    condiciones := ["afiliacion_durante_negociacion"], excepciones := [], remiteA := [] },
  { articulo := "309", inciso := 3, modalidad := .otra, sujeto := "empleador", conducta := "solicitar_desafuero",
    condiciones := ["contrato_plazo_fijo_u_obra_vence_durante_fuero"], excepciones := [], remiteA := [] }
]

/-- Art. 310 (deontico). -/
def a_310 : List Norma := [
  { articulo := "310", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "acceder_beneficios_instrumento_colectivo",
    condiciones := ["afiliado_sindicato_suscriptor"], excepciones := [], remiteA := [] }
]

/-- Art. 311 (deontico). -/
def a_311 : List Norma := [
  { articulo := "311", inciso := 1, modalidad := .nulidad, sujeto := "partes", conducta := "disminuir_beneficios_instrumento_colectivo_por_contrato_individual",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "311", inciso := 2, modalidad := .otra, sujeto := "partes", conducta := "reemplazar_clausulas_contrato_individual",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "311", inciso := 3, modalidad := .obligacion, sujeto := "partes", conducta := "modificar_instrumento_colectivo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 312 (procedimental). -/
def a_312 : List Norma := [
  { articulo := "312", inciso := 1, modalidad := .plazo, sujeto := "partes", conducta := "computar_plazos_libro_iv",
    condiciones := [], excepciones := ["351"], remiteA := ["351"] },
  { articulo := "312", inciso := 2, modalidad := .plazo, sujeto := "partes", conducta := "computar_plazos_libro_iv",
    condiciones := ["vencimiento_en_dia_inhabil"], excepciones := [], remiteA := [] }
]

/-- Art. 313 (organico). -/
def a_313 : List Norma := [
  { articulo := "313", inciso := 1, modalidad := .definicion, sujeto := "otro:ministro_de_fe", conducta := "actuar_como_ministro_de_fe",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 314 (deontico). -/
def a_314 : List Norma := [
  { articulo := "314", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "negociar_no_reglado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 315 (computable). -/
def a_315 : List Norma := [
  { articulo := "315", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "entregar_informacion_financiera_sindicato",
    condiciones := ["gran_empresa"], excepciones := [], remiteA := [] },
  { articulo := "315", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "entregar_informacion_financiera_sindicato",
    condiciones := ["gran_empresa"], excepciones := [], remiteA := [] },
  { articulo := "315", inciso := 3, modalidad := .plazo, sujeto := "empleador", conducta := "entregar_informacion_financiera_sindicato",
    condiciones := ["gran_empresa", "sindicato_nuevo"], excepciones := [], remiteA := ["225"] }
]

/-- Art. 316 (computable). -/
def a_316 : List Norma := [
  { articulo := "316", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "entregar_informacion_para_negociacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "316", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "entregar_informacion_para_negociacion",
    condiciones := ["gran_o_mediana_empresa", "requerimiento_sindical"], excepciones := [], remiteA := ["315", "318"] },
  { articulo := "316", inciso := 3, modalidad := .derecho, sujeto := "sindicato", conducta := "solicitar_informacion_para_negociacion",
    condiciones := ["micro_o_pequena_empresa"], excepciones := [], remiteA := [] },
  { articulo := "316", inciso := 4, modalidad := .otra, sujeto := "sindicato", conducta := "solicitar_planilla_remuneraciones",
    condiciones := ["autorizacion_estatutaria_o_individual"], excepciones := [], remiteA := [] },
  { articulo := "316", inciso := 5, modalidad := .permiso, sujeto := "sindicato", conducta := "solicitar_informacion_para_negociacion",
    condiciones := ["sin_instrumento_colectivo_vigente"], excepciones := [], remiteA := [] },
  { articulo := "316", inciso := 6, modalidad := .plazo, sujeto := "empleador", conducta := "entregar_informacion_para_negociacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "316", inciso := 7, modalidad := .derecho, sujeto := "comision_negociadora", conducta := "solicitar_informacion_para_negociacion",
    condiciones := ["grupo_negociador", "autorizacion_de_representados"], excepciones := [], remiteA := [] }
]

/-- Art. 317 (computable). -/
def a_317 : List Norma := [
  { articulo := "317", inciso := 1, modalidad := .derecho, sujeto := "sindicato", conducta := "solicitar_informacion_remuneraciones_por_cargo",
    condiciones := ["gran_empresa"], excepciones := [], remiteA := ["154"] },
  { articulo := "317", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "entregar_informacion_remuneraciones_por_cargo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "317", inciso := 3, modalidad := .permiso, sujeto := "sindicato", conducta := "solicitar_informacion_remuneraciones_por_cargo",
    condiciones := ["mediana_empresa", "antes_de_negociacion"], excepciones := [], remiteA := [] },
  { articulo := "317", inciso := 4, modalidad := .otra, sujeto := "empleador", conducta := "entregar_informacion_remuneraciones_por_cargo",
    condiciones := ["cinco_o_mas_trabajadores_por_cargo"], excepciones := [], remiteA := ["154-bis"] }
]

/-- Art. 318 (computable). -/
def a_318 : List Norma := [
  { articulo := "318", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "entregar_informacion_financiera_sindicato",
    condiciones := ["micro_pequena_o_mediana_empresa"], excepciones := [], remiteA := [] }
]

/-- Art. 319 (procedimental). -/
def a_319 : List Norma := [
  { articulo := "319", inciso := 1, modalidad := .derecho, sujeto := "sindicato", conducta := "requerir_informacion_via_administrativa",
    condiciones := ["incumplimiento_entrega_informacion"], excepciones := [], remiteA := [] },
  { articulo := "319", inciso := 2, modalidad := .derecho, sujeto := "sindicato", conducta := "requerir_informacion_via_judicial",
    condiciones := [], excepciones := [], remiteA := ["504"] },
  { articulo := "319", inciso := 3, modalidad := .obligacion, sujeto := "tribunal", conducta := "ordenar_entrega_informacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 320 (definicion). -/
def a_320 : List Norma := [
  { articulo := "320", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_instrumento_colectivo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "320", inciso := 2, modalidad := .definicion, sujeto := "otro:tribunal_arbitral", conducta := "definir_instrumento_colectivo",
    condiciones := [], excepciones := [], remiteA := ["385"] },
  { articulo := "320", inciso := 3, modalidad := .obligacion, sujeto := "partes", conducta := "registrar_instrumento_colectivo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 321 (deontico). -/
def a_321 : List Norma := [
  { articulo := "321", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "incluir_menciones_minimas_instrumento_colectivo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "321", inciso := 2, modalidad := .permiso, sujeto := "partes", conducta := "constituir_comision_bipartita",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 322 (deontico). -/
def a_322 : List Norma := [
  { articulo := "322", inciso := 1, modalidad := .obligacion, sujeto := "trabajador", conducta := "comunicar_por_escrito_al_empleador",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "322", inciso := 2, modalidad := .permiso, sujeto := "partes", conducta := "pactar_extension_de_beneficios",
    condiciones := ["trabajador_no_afiliado"], excepciones := [], remiteA := [] },
  { articulo := "322", inciso := 2, modalidad := .obligacion, sujeto := "trabajador", conducta := "pagar_cuota_sindical",
    condiciones := ["trabajador_no_afiliado", "acepta_extension_de_beneficios"], excepciones := [], remiteA := [] },
  { articulo := "322", inciso := 3, modalidad := .obligacion, sujeto := "partes", conducta := "pactar_extension_de_beneficios",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "322", inciso := 4, modalidad := .permiso, sujeto := "empleador", conducta := "aplicar_reajuste_ipc_a_todos",
    condiciones := ["reajuste_ipc_incluido_en_respuesta"], excepciones := [], remiteA := [] }
]

/-- Art. 323 (deontico). -/
def a_323 : List Norma := [
  { articulo := "323", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "afiliarse_libremente_a_sindicato",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "323", inciso := 2, modalidad := .obligacion, sujeto := "trabajador", conducta := "pagar_cuota_sindical",
    condiciones := ["cambio_o_desafiliacion_sindical", "instrumento_colectivo_vigente"], excepciones := [], remiteA := [] },
  { articulo := "323", inciso := 3, modalidad := .obligacion, sujeto := "trabajador", conducta := "permanecer_afecto_a_negociacion",
    condiciones := ["negociacion_iniciada"], excepciones := [], remiteA := [] }
]

/-- Art. 324 (computable). -/
def a_324 : List Norma := [
  { articulo := "324", inciso := 1, modalidad := .plazo, sujeto := "partes", conducta := "fijar_duracion_instrumento_colectivo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "324", inciso := 2, modalidad := .plazo, sujeto := "partes", conducta := "fijar_duracion_instrumento_colectivo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "324", inciso := 3, modalidad := .plazo, sujeto := "partes", conducta := "fijar_duracion_instrumento_colectivo",
    condiciones := ["huelga_hecha_efectiva"], excepciones := [], remiteA := [] },
  { articulo := "324", inciso := 4, modalidad := .plazo, sujeto := "partes", conducta := "fijar_duracion_instrumento_colectivo",
    condiciones := ["convenio_colectivo"], excepciones := [], remiteA := [] }
]

/-- Art. 325 (deontico). -/
def a_325 : List Norma := [
  { articulo := "325", inciso := 1, modalidad := .otra, sujeto := "partes", conducta := "mantener_clausulas_tras_extincion_instrumento",
    condiciones := ["instrumento_colectivo_extinguido"], excepciones := [], remiteA := [] }
]

/-- Art. 326 (procedimental). -/
def a_326 : List Norma := [
  { articulo := "326", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "ejecutar_instrumento_colectivo",
    condiciones := [], excepciones := [], remiteA := ["463"] },
  { articulo := "326", inciso := 2, modalidad := .sancion, sujeto := "inspeccion_del_trabajo", conducta := "sancionar_incumplimiento_instrumento_colectivo",
    condiciones := [], excepciones := [], remiteA := ["506", "503"] }
]

/-- Art. 327 (procedimental). -/
def a_327 : List Norma := [
  { articulo := "327", inciso := 1, modalidad := .definicion, sujeto := "sindicato", conducta := "presentar_proyecto_contrato_colectivo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 328 (procedimental). -/
def a_328 : List Norma := [
  { articulo := "328", inciso := 1, modalidad := .obligacion, sujeto := "sindicato", conducta := "presentar_proyecto_contrato_colectivo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "328", inciso := 2, modalidad := .permiso, sujeto := "sindicato", conducta := "fundamentar_proyecto_contrato_colectivo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 329 (procedimental). -/
def a_329 : List Norma := [
  { articulo := "329", inciso := 1, modalidad := .obligacion, sujeto := "sindicato", conducta := "entregar_copia_proyecto_a_inspeccion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "329", inciso := 2, modalidad := .obligacion, sujeto := "sindicato", conducta := "requerir_notificacion_proyecto_a_inspeccion",
    condiciones := ["empleador_rehusa_recibir_proyecto"], excepciones := [], remiteA := [] }
]

/-- Art. 330 (organico). -/
def a_330 : List Norma := [
  { articulo := "330", inciso := 1, modalidad := .definicion, sujeto := "comision_negociadora", conducta := "representar_sindicato_en_negociacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "330", inciso := 2, modalidad := .permiso, sujeto := "sindicato", conducta := "designar_asesores",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "330", inciso := 3, modalidad := .obligacion, sujeto := "sindicato", conducta := "integrar_trabajadora_en_comision_negociadora",
    condiciones := ["sindicato_con_afiliacion_femenina", "comision_sin_trabajadoras"], excepciones := [], remiteA := [] },
  { articulo := "330", inciso := 4, modalidad := .otra, sujeto := "sindicato", conducta := "integrar_trabajadora_en_comision_negociadora",
    condiciones := ["micro_o_pequena_empresa"], excepciones := [], remiteA := [] },
  { articulo := "330", inciso := 5, modalidad := .derecho, sujeto := "trabajadora", conducta := "gozar_fuero_negociacion",
    condiciones := [], excepciones := [], remiteA := ["309"] }
]

/-- Art. 331 (procedimental). -/
def a_331 : List Norma := [
  { articulo := "331", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "afiliarse_durante_negociacion",
    condiciones := [], excepciones := [], remiteA := ["323"] },
  { articulo := "331", inciso := 2, modalidad := .plazo, sujeto := "trabajador", conducta := "afiliarse_durante_negociacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "331", inciso := 3, modalidad := .obligacion, sujeto := "sindicato", conducta := "informar_nuevas_afiliaciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 332 (procedimental). -/
def a_332 : List Norma := [
  { articulo := "332", inciso := 1, modalidad := .permiso, sujeto := "sindicato", conducta := "presentar_proyecto_contrato_colectivo",
    condiciones := ["sin_instrumento_colectivo_vigente"], excepciones := [], remiteA := ["308"] },
  { articulo := "332", inciso := 2, modalidad := .permiso, sujeto := "empleador", conducta := "fijar_periodo_sin_negociacion",
    condiciones := ["sin_instrumento_colectivo_vigente"], excepciones := [], remiteA := [] },
  { articulo := "332", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "comunicar_periodo_sin_negociacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 333 (procedimental). -/
def a_333 : List Norma := [
  { articulo := "333", inciso := 1, modalidad := .plazo, sujeto := "sindicato", conducta := "presentar_proyecto_contrato_colectivo",
    condiciones := ["instrumento_colectivo_vigente"], excepciones := [], remiteA := [] },
  { articulo := "333", inciso := 2, modalidad := .presuncion, sujeto := "sindicato", conducta := "presentar_proyecto_contrato_colectivo",
    condiciones := ["presentacion_anticipada"], excepciones := [], remiteA := [] }
]

/-- Art. 334 (deontico). -/
def a_334 : List Norma := [
  { articulo := "334", inciso := 1, modalidad := .otra, sujeto := "partes", conducta := "mantener_clausulas_tras_extincion_instrumento",
    condiciones := ["proyecto_no_presentado_o_tardio"], excepciones := [], remiteA := [] }
]

/-- Art. 335 (procedimental). -/
def a_335 : List Norma := [
  { articulo := "335", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "responder_proyecto_contrato_colectivo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "335", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "responder_proyecto_contrato_colectivo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "335", inciso := 2, modalidad := .permiso, sujeto := "empleador", conducta := "fundamentar_respuesta_proyecto",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "335", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "designar_comision_negociadora_empresa",
    condiciones := [], excepciones := [], remiteA := ["330"] }
]

/-- Art. 336 (computable). -/
def a_336 : List Norma := [
  { articulo := "336", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "incluir_piso_negociacion_en_respuesta",
    condiciones := ["instrumento_colectivo_vigente"], excepciones := [], remiteA := [] },
  { articulo := "336", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "ofrecer_beneficios_inferiores_a_los_habituales",
    condiciones := ["sin_instrumento_colectivo_vigente"], excepciones := [], remiteA := [] }
]

/-- Art. 337 (computable). -/
def a_337 : List Norma := [
  { articulo := "337", inciso := 1, modalidad := .sancion, sujeto := "empleador", conducta := "responder_proyecto_contrato_colectivo",
    condiciones := [], excepciones := [], remiteA := ["406"] },
  { articulo := "337", inciso := 2, modalidad := .presuncion, sujeto := "empleador", conducta := "aceptar_proyecto_contrato_colectivo",
    condiciones := [], excepciones := ["prorroga_acordada_335"], remiteA := ["335"] },
  { articulo := "337", inciso := 3, modalidad := .presuncion, sujeto := "empleador", conducta := "incluir_piso_negociacion_en_respuesta",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 338 (procedimental). -/
def a_338 : List Norma := [
  { articulo := "338", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "remitir_respuesta_a_inspeccion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 339 (procedimental). -/
def a_339 : List Norma := [
  { articulo := "339", inciso := 1, modalidad := .derecho, sujeto := "empleador", conducta := "impugnar_nomina_negociacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "339", inciso := 2, modalidad := .derecho, sujeto := "partes", conducta := "reclamar_proyecto_o_respuesta",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "339", inciso := 3, modalidad := .prohibicion, sujeto := "partes", conducta := "reclamar_proyecto_o_respuesta",
    condiciones := ["alega_infraccion_limites_materiales_306"], excepciones := [], remiteA := ["306"] }
]

/-- Art. 340 (procedimental). -/
def a_340 : List Norma := [
  { articulo := "340", inciso := 1, modalidad := .competencia, sujeto := "inspeccion_del_trabajo", conducta := "resolver_impugnaciones_y_reclamaciones",
    condiciones := [], excepciones := [], remiteA := ["339"] },
  { articulo := "340", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "impugnar_nomina_negociacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "340", inciso := 1, modalidad := .plazo, sujeto := "comision_negociadora", conducta := "reclamar_proyecto_o_respuesta",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "340", inciso := 1, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "citar_audiencia_reclamaciones",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "340", inciso := 1, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "resolver_impugnaciones_y_reclamaciones",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "340", inciso := 1, modalidad := .plazo, sujeto := "partes", conducta := "interponer_reposicion",
    condiciones := [], excepciones := [], remiteA := ["504"] },
  { articulo := "340", inciso := 1, modalidad := .otra, sujeto := "partes", conducta := "continuar_negociacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 341 (procedimental). -/
def a_341 : List Norma := [
  { articulo := "341", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "reunirse_para_negociar",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "341", inciso := 2, modalidad := .permiso, sujeto := "partes", conducta := "negociar_materias_adicionales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "341", inciso := 3, modalidad := .permiso, sujeto := "partes", conducta := "rebajar_piso_negociacion",
    condiciones := ["condiciones_economicas_lo_justifican"], excepciones := [], remiteA := ["336"] }
]

/-- Art. 342 (computable). -/
def a_342 : List Norma := [
  { articulo := "342", inciso := 1, modalidad := .derecho, sujeto := "comision_negociadora", conducta := "suscribir_contrato_con_piso_negociacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "342", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "negarse_a_suscribir_piso_negociacion",
    condiciones := [], excepciones := ["341"], remiteA := ["341"] }
]

/-- Art. 343 (procedimental). -/
def a_343 : List Norma := [
  { articulo := "343", inciso := 1, modalidad := .derecho, sujeto := "partes", conducta := "solicitar_asistencia_tecnica",
    condiciones := ["micro_o_pequena_empresa"], excepciones := [], remiteA := [] },
  { articulo := "343", inciso := 2, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "informar_procedimiento_negociacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "343", inciso := 2, modalidad := .obligacion, sujeto := "partes", conducta := "asistir_reunion_asistencia_tecnica",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 344 (procedimental). -/
def a_344 : List Norma := [
  { articulo := "344", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "solicitar_mediacion_voluntaria",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 345 (deontico). -/
def a_345 : List Norma := [
  { articulo := "345", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "declarar_huelga",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "345", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "reemplazar_trabajadores_en_huelga",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "345", inciso := 3, modalidad := .otra, sujeto := "trabajador", conducta := "trabajar_durante_huelga",
    condiciones := ["trabajador_no_involucrado_en_huelga"], excepciones := [], remiteA := [] },
  { articulo := "345", inciso := 4, modalidad := .sancion, sujeto := "empleador", conducta := "reemplazar_trabajadores_en_huelga",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "345", inciso := 5, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "denunciar_reemplazo_en_huelga",
    condiciones := ["empleador_no_retira_reemplazantes"], excepciones := [], remiteA := ["485", "486", "492"] }
]

/-- Art. 346 (procedimental). -/
def a_346 : List Norma := [
  { articulo := "346", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "presentar_ultima_oferta",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "346", inciso := 2, modalidad := .presuncion, sujeto := "empleador", conducta := "presentar_ultima_oferta",
    condiciones := ["sin_ultima_oferta"], excepciones := [], remiteA := [] },
  { articulo := "346", inciso := 3, modalidad := .permiso, sujeto := "empleador", conducta := "informar_ultima_oferta_a_trabajadores",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 347 (procedimental). -/
def a_347 : List Norma := [
  { articulo := "347", inciso := 1, modalidad := .obligacion, sujeto := "comision_negociadora", conducta := "convocar_votacion_huelga",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "347", inciso := 2, modalidad := .plazo, sujeto := "sindicato", conducta := "votar_huelga",
    condiciones := ["votacion_frustrada_por_causa_ajena"], excepciones := [], remiteA := [] }
]

/-- Art. 348 (computable). -/
def a_348 : List Norma := [
  { articulo := "348", inciso := 1, modalidad := .plazo, sujeto := "sindicato", conducta := "votar_huelga",
    condiciones := ["instrumento_colectivo_vigente"], excepciones := [], remiteA := [] },
  { articulo := "348", inciso := 2, modalidad := .plazo, sujeto := "sindicato", conducta := "votar_huelga",
    condiciones := ["sin_instrumento_colectivo_vigente"], excepciones := [], remiteA := [] },
  { articulo := "348", inciso := 3, modalidad := .permiso, sujeto := "partes", conducta := "postergar_votacion_huelga",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 349 (deontico). -/
def a_349 : List Norma := [
  { articulo := "349", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "facilitar_votacion_huelga",
    condiciones := [], excepciones := [], remiteA := ["255"] },
  { articulo := "349", inciso := 2, modalidad := .obligacion, sujeto := "comision_negociadora", conducta := "organizar_votacion_huelga",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "349", inciso := 3, modalidad := .permiso, sujeto := "sindicato", conducta := "realizar_asambleas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 350 (computable). -/
def a_350 : List Norma := [
  { articulo := "350", inciso := 1, modalidad := .obligacion, sujeto := "sindicato", conducta := "votar_huelga",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "350", inciso := 2, modalidad := .otra, sujeto := "sindicato", conducta := "votar_huelga",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "350", inciso := 3, modalidad := .plazo, sujeto := "sindicato", conducta := "hacer_efectiva_huelga",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 351 (procedimental). -/
def a_351 : List Norma := [
  { articulo := "351", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "solicitar_mediacion_obligatoria",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "351", inciso := 2, modalidad := .competencia, sujeto := "inspeccion_del_trabajo", conducta := "citar_partes_mediacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "351", inciso := 3, modalidad := .plazo, sujeto := "inspeccion_del_trabajo", conducta := "terminar_mediacion_obligatoria",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "351", inciso := 4, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "levantar_acta_audiencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 352 (procedimental). -/
def a_352 : List Norma := [
  { articulo := "352", inciso := 1, modalidad := .derecho, sujeto := "sindicato", conducta := "suscribir_contrato_con_piso_negociacion",
    condiciones := ["votacion_sin_quorum"], excepciones := [], remiteA := ["342"] },
  { articulo := "352", inciso := 2, modalidad := .presuncion, sujeto := "sindicato", conducta := "aceptar_ultima_oferta",
    condiciones := ["votacion_sin_quorum"], excepciones := [], remiteA := [] }
]

/-- Art. 353 (computable). -/
def a_353 : List Norma := [
  { articulo := "353", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "declarar_lock_out",
    condiciones := ["huelga_hecha_efectiva"], excepciones := [], remiteA := ["354"] },
  { articulo := "353", inciso := 2, modalidad := .definicion, sujeto := "empleador", conducta := "declarar_lock_out",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "353", inciso := 3, modalidad := .otra, sujeto := "empleador", conducta := "declarar_lock_out",
    condiciones := ["trabajadores_negociando_en_establecimiento"], excepciones := [], remiteA := [] },
  { articulo := "353", inciso := 4, modalidad := .otra, sujeto := "empleador", conducta := "declarar_lock_out",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "353", inciso := 5, modalidad := .otra, sujeto := "empleador", conducta := "declarar_lock_out",
    condiciones := [], excepciones := [], remiteA := ["305"] },
  { articulo := "353", inciso := 6, modalidad := .plazo, sujeto := "empleador", conducta := "declarar_lock_out",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 354 (computable). -/
def a_354 : List Norma := [
  { articulo := "354", inciso := 1, modalidad := .otra, sujeto := "empleador", conducta := "declarar_lock_out",
    condiciones := ["huelga_afecta_mas_50_porcentaje_o_paraliza_actividades_imprescindibles"], excepciones := [], remiteA := [] },
  { articulo := "354", inciso := 2, modalidad := .competencia, sujeto := "inspeccion_del_trabajo", conducta := "calificar_procedencia_lock_out",
    condiciones := [], excepciones := [], remiteA := ["504"] }
]

/-- Art. 355 (deontico). -/
def a_355 : List Norma := [
  { articulo := "355", inciso := 1, modalidad := .otra, sujeto := "partes", conducta := "suspender_contrato_de_trabajo",
    condiciones := ["huelga_o_lock_out"], excepciones := [], remiteA := [] },
  { articulo := "355", inciso := 2, modalidad := .permiso, sujeto := "trabajador", conducta := "efectuar_trabajos_temporales",
    condiciones := ["huelga_o_lock_out"], excepciones := [], remiteA := [] },
  { articulo := "355", inciso := 3, modalidad := .permiso, sujeto := "trabajador", conducta := "pagar_cotizaciones_voluntariamente",
    condiciones := ["huelga_hecha_efectiva"], excepciones := [], remiteA := [] },
  { articulo := "355", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_cotizaciones_previsionales",
    condiciones := ["lock_out", "trabajador_no_en_huelga"], excepciones := [], remiteA := [] },
  { articulo := "355", inciso := 4, modalidad := .otra, sujeto := "sindicato", conducta := "usar_recinto_empresa_como_sede",
    condiciones := ["huelga_hecha_efectiva"], excepciones := [], remiteA := [] }
]

/-- Art. 356 (computable). -/
def a_356 : List Norma := [
  { articulo := "356", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "presentar_nueva_oferta",
    condiciones := ["huelga_hecha_efectiva"], excepciones := [], remiteA := ["346"] },
  { articulo := "356", inciso := 2, modalidad := .plazo, sujeto := "sindicato", conducta := "votar_nueva_oferta",
    condiciones := ["micro_o_pequena_empresa"], excepciones := [], remiteA := [] },
  { articulo := "356", inciso := 3, modalidad := .permiso, sujeto := "empleador", conducta := "presentar_nueva_oferta",
    condiciones := [], excepciones := [], remiteA := ["346"] },
  { articulo := "356", inciso := 4, modalidad := .otra, sujeto := "sindicato", conducta := "votar_nueva_oferta",
    condiciones := [], excepciones := [], remiteA := ["350"] }
]

/-- Art. 357 (computable). -/
def a_357 : List Norma := [
  { articulo := "357", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "ofrecer_reincorporacion_individual",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "357", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "reincorporarse_individualmente",
    condiciones := ["gran_o_mediana_empresa", "ultima_oferta_con_piso_reajustado"], excepciones := [], remiteA := ["346"] },
  { articulo := "357", inciso := 3, modalidad := .derecho, sujeto := "trabajador", conducta := "reincorporarse_individualmente",
    condiciones := ["micro_o_pequena_empresa", "ultima_oferta_con_piso_reajustado"], excepciones := [], remiteA := [] },
  { articulo := "357", inciso := 4, modalidad := .derecho, sujeto := "trabajador", conducta := "reincorporarse_individualmente",
    condiciones := ["sin_ultima_oferta_con_piso_reajustado"], excepciones := [], remiteA := [] },
  { articulo := "357", inciso := 5, modalidad := .otra, sujeto := "trabajador", conducta := "reincorporarse_individualmente",
    condiciones := [], excepciones := [], remiteA := ["323"] },
  { articulo := "357", inciso := 6, modalidad := .otra, sujeto := "trabajador", conducta := "reincorporarse_individualmente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 358 (procedimental). -/
def a_358 : List Norma := [
  { articulo := "358", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "reunirse_para_negociar",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "358", inciso := 2, modalidad := .permiso, sujeto := "partes", conducta := "suspender_huelga",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "358", inciso := 3, modalidad := .otra, sujeto := "partes", conducta := "terminar_huelga",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 359 (deontico). -/
def a_359 : List Norma := [
  { articulo := "359", inciso := 1, modalidad := .obligacion, sujeto := "comision_negociadora", conducta := "proveer_servicios_minimos",
    condiciones := ["huelga_hecha_efectiva"], excepciones := [], remiteA := [] },
  { articulo := "359", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_remuneracion",
    condiciones := ["integrante_equipo_emergencia"], excepciones := [], remiteA := [] },
  { articulo := "359", inciso := 3, modalidad := .obligacion, sujeto := "comision_negociadora", conducta := "proveer_servicios_minimos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "359", inciso := 4, modalidad := .permiso, sujeto := "empleador", conducta := "contratar_servicios_minimos",
    condiciones := ["sindicato_no_provee_equipo_emergencia"], excepciones := [], remiteA := [] },
  { articulo := "359", inciso := 4, modalidad := .prohibicion, sujeto := "empleador", conducta := "exceder_numero_equipo_emergencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 360 (procedimental). -/
def a_360 : List Norma := [
  { articulo := "360", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "calificar_servicios_minimos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "360", inciso := 2, modalidad := .obligacion, sujeto := "partes", conducta := "calificar_servicios_minimos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "360", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "proponer_calificacion_servicios_minimos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "360", inciso := 4, modalidad := .plazo, sujeto := "empleador", conducta := "proponer_calificacion_servicios_minimos",
    condiciones := ["sindicato_recien_constituido"], excepciones := [], remiteA := ["225"] },
  { articulo := "360", inciso := 4, modalidad := .prohibicion, sujeto := "sindicato", conducta := "presentar_proyecto_contrato_colectivo",
    condiciones := ["servicios_minimos_no_calificados"], excepciones := [], remiteA := [] },
  { articulo := "360", inciso := 5, modalidad := .plazo, sujeto := "sindicato", conducta := "responder_calificacion_servicios_minimos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "360", inciso := 6, modalidad := .plazo, sujeto := "partes", conducta := "acordar_calificacion_servicios_minimos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "360", inciso := 7, modalidad := .obligacion, sujeto := "partes", conducta := "depositar_acta_servicios_minimos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "360", inciso := 8, modalidad := .permiso, sujeto := "partes", conducta := "requerir_calificacion_direccion_regional",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "360", inciso := 9, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "determinar_direccion_regional_competente",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "360", inciso := 10, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "oir_partes_y_pedir_informe_tecnico",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "360", inciso := 11, modalidad := .plazo, sujeto := "direccion_del_trabajo", conducta := "calificar_servicios_minimos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "360", inciso := 12, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "publicar_estandares_servicios_minimos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "360", inciso := 13, modalidad := .permiso, sujeto := "partes", conducta := "revisar_calificacion_servicios_minimos",
    condiciones := ["circunstancias_sobrevinientes"], excepciones := [], remiteA := [] }
]

/-- Art. 361 (procedimental). -/
def a_361 : List Norma := [
  { articulo := "361", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "proponer_equipo_emergencia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "361", inciso := 2, modalidad := .plazo, sujeto := "comision_negociadora", conducta := "responder_propuesta_equipo_emergencia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "361", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "solicitar_pronunciamiento_equipo_emergencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 362 (deontico). -/
def a_362 : List Norma := [
  { articulo := "362", inciso := 1, modalidad := .prohibicion, sujeto := "trabajador", conducta := "declarar_huelga",
    condiciones := ["empresa_servicio_esencial"], excepciones := [], remiteA := [] },
  { articulo := "362", inciso := 2, modalidad := .competencia, sujeto := "ministerio", conducta := "calificar_empresas_sin_huelga",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "362", inciso := 3, modalidad := .plazo, sujeto := "partes", conducta := "formular_observaciones_calificacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "362", inciso := 4, modalidad := .permiso, sujeto := "partes", conducta := "solicitar_revision_calificacion",
    condiciones := ["causa_sobreviniente"], excepciones := [], remiteA := [] },
  { articulo := "362", inciso := 5, modalidad := .otra, sujeto := "partes", conducta := "reclamar_calificacion_ante_corte",
    condiciones := [], excepciones := [], remiteA := ["402"] }
]

/-- Art. 363 (procedimental). -/
def a_363 : List Norma := [
  { articulo := "363", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "decretar_reanudacion_de_faenas",
    condiciones := ["huelga_o_lock_out_causa_grave_dano"], excepciones := [], remiteA := [] },
  { articulo := "363", inciso := 2, modalidad := .derecho, sujeto := "partes", conducta := "solicitar_reanudacion_de_faenas",
    condiciones := [], excepciones := [], remiteA := ["496", "497"] },
  { articulo := "363", inciso := 3, modalidad := .otra, sujeto := "partes", conducta := "reanudar_faenas",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "363", inciso := 4, modalidad := .obligacion, sujeto := "tribunal", conducta := "notificar_sentencia_reanudacion",
    condiciones := [], excepciones := [], remiteA := ["387"] }
]

/-- Art. 364 (procedimental). -/
def a_364 : List Norma := [
  { articulo := "364", inciso := 1, modalidad := .permiso, sujeto := "trabajador", conducta := "negociar_colectivamente",
    condiciones := ["afiliado_sindicato_interempresa"], excepciones := [], remiteA := [] },
  { articulo := "364", inciso := 2, modalidad := .obligacion, sujeto := "sindicato", conducta := "cumplir_quorum_para_negociar",
    condiciones := ["sindicato_interempresa"], excepciones := [], remiteA := ["227"] },
  { articulo := "364", inciso := 3, modalidad := .permiso, sujeto := "sindicato", conducta := "negociar_no_reglado",
    condiciones := ["sindicato_interempresa"], excepciones := [], remiteA := ["314"] },
  { articulo := "364", inciso := 4, modalidad := .permiso, sujeto := "empleador", conducta := "excusarse_negociar_con_sindicato_interempresa",
    condiciones := ["micro_o_pequena_empresa", "sindicato_interempresa"], excepciones := [], remiteA := [] },
  { articulo := "364", inciso := 5, modalidad := .derecho, sujeto := "trabajador", conducta := "presentar_proyecto_contrato_colectivo",
    condiciones := ["empleador_rechaza_negociar_con_interempresa"], excepciones := [], remiteA := [] },
  { articulo := "364", inciso := 6, modalidad := .obligacion, sujeto := "empleador", conducta := "negociar_con_sindicato_interempresa",
    condiciones := ["gran_o_mediana_empresa", "sindicato_interempresa"], excepciones := [], remiteA := [] },
  { articulo := "364", inciso := 7, modalidad := .definicion, sujeto := "comision_negociadora", conducta := "representar_sindicato_en_negociacion",
    condiciones := ["sindicato_interempresa"], excepciones := [], remiteA := [] },
  { articulo := "364", inciso := 8, modalidad := .permiso, sujeto := "partes", conducta := "designar_asesores",
    condiciones := [], excepciones := [], remiteA := ["330"] }
]

/-- Art. 365 (procedimental). -/
def a_365 : List Norma := [
  { articulo := "365", inciso := 1, modalidad := .otra, sujeto := "trabajador", conducta := "negociar_colectivamente",
    condiciones := ["trabajador_eventual_temporada_u_obra"], excepciones := [], remiteA := ["314"] },
  { articulo := "365", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "negociar_procedimiento_especial",
    condiciones := ["obra_o_faena_mas_de_12_meses"], excepciones := [], remiteA := ["309", "345"] }
]

/-- Art. 366 (procedimental). -/
def a_366 : List Norma := [
  { articulo := "366", inciso := 1, modalidad := .obligacion, sujeto := "sindicato", conducta := "presentar_proyecto_convenio_colectivo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "366", inciso := 2, modalidad := .obligacion, sujeto := "sindicato", conducta := "presentar_proyecto_convenio_colectivo",
    condiciones := [], excepciones := [], remiteA := ["330"] }
]

/-- Art. 367 (procedimental). -/
def a_367 : List Norma := [
  { articulo := "367", inciso := 1, modalidad := .permiso, sujeto := "sindicato", conducta := "presentar_proyecto_convenio_colectivo",
    condiciones := ["obra_iniciada"], excepciones := [], remiteA := [] },
  { articulo := "367", inciso := 2, modalidad := .obligacion, sujeto := "sindicato", conducta := "entregar_copia_proyecto_a_inspeccion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "367", inciso := 3, modalidad := .permiso, sujeto := "sindicato", conducta := "requerir_notificacion_proyecto_a_inspeccion",
    condiciones := ["empleador_rehusa_recibir_proyecto"], excepciones := [], remiteA := [] }
]

/-- Art. 368 (procedimental). -/
def a_368 : List Norma := [
  { articulo := "368", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "responder_proyecto_convenio_colectivo",
    condiciones := [], excepciones := [], remiteA := ["372"] },
  { articulo := "368", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "decidir_negociacion_conjunta_o_separada",
    condiciones := ["proyecto_a_varias_empresas"], excepciones := [], remiteA := [] }
]

/-- Art. 369 (procedimental). -/
def a_369 : List Norma := [
  { articulo := "369", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "reunirse_para_negociar",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 370 (procedimental). -/
def a_370 : List Norma := [
  { articulo := "370", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "solicitar_mediacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "370", inciso := 2, modalidad := .plazo, sujeto := "inspeccion_del_trabajo", conducta := "mediar_negociacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 371 (deontico). -/
def a_371 : List Norma := [
  { articulo := "371", inciso := 1, modalidad := .otra, sujeto := "partes", conducta := "incorporar_convenio_a_contratos_individuales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "371", inciso := 2, modalidad := .obligacion, sujeto := "partes", conducta := "registrar_instrumento_colectivo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 372 (remision). -/
def a_372 : List Norma := [
  { articulo := "372", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "pactar_condiciones_especiales_de_trabajo",
    condiciones := [], excepciones := [], remiteA := ["374"] }
]

/-- Art. 373 (deontico). -/
def a_373 : List Norma := [
  { articulo := "373", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "negociar_convenio_provision_puestos",
    condiciones := [], excepciones := [], remiteA := ["142"] },
  { articulo := "373", inciso := 2, modalidad := .otra, sujeto := "empleador", conducta := "extender_remuneracion_convenio_provision",
    condiciones := [], excepciones := [], remiteA := ["142"] },
  { articulo := "373", inciso := 3, modalidad := .otra, sujeto := "partes", conducta := "negociar_convenio_provision_puestos",
    condiciones := [], excepciones := [], remiteA := ["142"] }
]

/-- Art. 374 (computable). -/
def a_374 : List Norma := [
  { articulo := "374", inciso := 1, modalidad := .permiso, sujeto := "sindicato", conducta := "pactar_condiciones_especiales_de_trabajo",
    condiciones := ["afiliacion_sindical_30_porcentaje_o_mas"], excepciones := [], remiteA := [] },
  { articulo := "374", inciso := 2, modalidad := .otra, sujeto := "sindicato", conducta := "aprobar_pacto_condiciones_especiales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "374", inciso := 3, modalidad := .plazo, sujeto := "partes", conducta := "pactar_condiciones_especiales_de_trabajo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "374", inciso := 4, modalidad := .otra, sujeto := "partes", conducta := "aplicar_pacto_condiciones_especiales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "374", inciso := 5, modalidad := .otra, sujeto := "empleador", conducta := "aplicar_pacto_condiciones_especiales",
    condiciones := ["trabajador_no_afiliado"], excepciones := [], remiteA := [] }
]

/-- Art. 376 (deontico). -/
def a_376 : List Norma := [
  { articulo := "376", inciso := 1, modalidad := .permiso, sujeto := "sindicato", conducta := "pactar_jornada_mixta_responsabilidades_familiares",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "376", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "responder_solicitud_pacto",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "376", inciso := 3, modalidad := .obligacion, sujeto := "partes", conducta := "suscribir_anexo_contrato",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "376", inciso := 4, modalidad := .derecho, sujeto := "trabajador", conducta := "volver_a_condiciones_originales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "376", inciso := 5, modalidad := .permiso, sujeto := "sindicato", conducta := "pactar_jornada_mixta_responsabilidades_familiares",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "376", inciso := 6, modalidad := .permiso, sujeto := "sindicato", conducta := "pactar_reduccion_jornada_vacaciones_escolares",
    condiciones := ["cuidador_menor_14_o_dependiente"], excepciones := [], remiteA := [] }
]

/-- Art. 377 (organico). -/
def a_377 : List Norma := [
  { articulo := "377", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "registrar_pacto_condiciones_especiales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "377", inciso := 2, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "regular_registro_pactos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "377", inciso := 3, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "publicar_modelos_de_pacto",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "377", inciso := 4, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "fiscalizar_pactos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "377", inciso := 5, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "dejar_sin_efecto_pacto",
    condiciones := ["pacto_incumple_requisitos_o_seguridad"], excepciones := [], remiteA := ["446"] }
]

/-- Art. 377-bis (definicion). -/
def a_377_bis : List Norma := [
  { articulo := "377-bis", inciso := 1, modalidad := .definicion, sujeto := "otro:mediador", conducta := "definir_mediacion_laboral",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 378 (procedimental). -/
def a_378 : List Norma := [
  { articulo := "378", inciso := 1, modalidad := .definicion, sujeto := "direccion_del_trabajo", conducta := "designar_mediador",
    condiciones := [], excepciones := [], remiteA := ["dfl-2-1967:29"] },
  { articulo := "378", inciso := 2, modalidad := .plazo, sujeto := "otro:mediador", conducta := "mediar_negociacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 379 (organico). -/
def a_379 : List Norma := [
  { articulo := "379", inciso := 1, modalidad := .competencia, sujeto := "otro:mediador", conducta := "requerir_antecedentes",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "379", inciso := 2, modalidad := .permiso, sujeto := "otro:mediador", conducta := "designar_asesor_experto",
    condiciones := ["caso_calificado", "acuerdo_de_partes"], excepciones := [], remiteA := [] }
]

/-- Art. 380 (procedimental). -/
def a_380 : List Norma := [
  { articulo := "380", inciso := 1, modalidad := .obligacion, sujeto := "otro:mediador", conducta := "presentar_informe_mediacion",
    condiciones := ["sin_acuerdo_en_plazo"], excepciones := [], remiteA := [] }
]

/-- Art. 381 (procedimental). -/
def a_381 : List Norma := [
  { articulo := "381", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "solicitar_mediacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 382 (procedimental). -/
def a_382 : List Norma := [
  { articulo := "382", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "solicitar_mediacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 383 (organico). -/
def a_383 : List Norma := [
  { articulo := "383", inciso := 1, modalidad := .competencia, sujeto := "inspeccion_del_trabajo", conducta := "citar_partes_mediacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "383", inciso := 2, modalidad := .competencia, sujeto := "inspeccion_del_trabajo", conducta := "requerir_antecedentes",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 384 (procedimental). -/
def a_384 : List Norma := [
  { articulo := "384", inciso := 1, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "presentar_informe_mediacion",
    condiciones := ["mediacion_fracasada"], excepciones := [], remiteA := [] }
]

/-- Art. 385 (definicion). -/
def a_385 : List Norma := [
  { articulo := "385", inciso := 1, modalidad := .definicion, sujeto := "otro:tribunal_arbitral", conducta := "definir_arbitraje",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "385", inciso := 2, modalidad := .competencia, sujeto := "ministerio", conducta := "reglamentar_arbitraje",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 386 (deontico). -/
def a_386 : List Norma := [
  { articulo := "386", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "someter_negociacion_a_arbitraje",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "386", inciso := 2, modalidad := .obligacion, sujeto := "partes", conducta := "someter_negociacion_a_arbitraje",
    condiciones := ["huelga_prohibida_o_reanudacion_de_faenas"], excepciones := [], remiteA := ["362", "363"] }
]

/-- Art. 387 (organico). -/
def a_387 : List Norma := [
  { articulo := "387", inciso := 1, modalidad := .definicion, sujeto := "otro:tribunal_arbitral", conducta := "integrar_tribunal_arbitral",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "387", inciso := 2, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "citar_audiencia_designacion_arbitros",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "387", inciso := 3, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "designar_arbitros",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 388 (procedimental). -/
def a_388 : List Norma := [
  { articulo := "388", inciso := 1, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "notificar_arbitros",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "388", inciso := 2, modalidad := .obligacion, sujeto := "otro:arbitro_laboral", conducta := "jurar_cumplimiento_cometido",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "388", inciso := 3, modalidad := .obligacion, sujeto := "otro:tribunal_arbitral", conducta := "citar_audiencia_propuestas",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "388", inciso := 4, modalidad := .otra, sujeto := "otro:tribunal_arbitral", conducta := "aplicar_codigo_organico_de_tribunales",
    condiciones := [], excepciones := [], remiteA := ["cot:75", "cot:76", "cot:77", "cot:78", "cot:79", "cot:80", "cot:83", "cot:85", "cot:89"] }
]

/-- Art. 389 (organico). -/
def a_389 : List Norma := [
  { articulo := "389", inciso := 1, modalidad := .competencia, sujeto := "otro:tribunal_arbitral", conducta := "requerir_antecedentes",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 390 (deontico). -/
def a_390 : List Norma := [
  { articulo := "390", inciso := 1, modalidad := .obligacion, sujeto := "otro:tribunal_arbitral", conducta := "fallar_por_propuesta_de_una_parte",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "390", inciso := 2, modalidad := .permiso, sujeto := "partes", conducta := "celebrar_contrato_colectivo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 391 (computable). -/
def a_391 : List Norma := [
  { articulo := "391", inciso := 1, modalidad := .plazo, sujeto := "otro:tribunal_arbitral", conducta := "dictar_fallo_arbitral",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 392 (computable). -/
def a_392 : List Norma := [
  { articulo := "392", inciso := 1, modalidad := .obligacion, sujeto := "estado", conducta := "pagar_remuneracion_arbitros",
    condiciones := [], excepciones := ["gran_empresa"], remiteA := [] },
  { articulo := "392", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_remuneracion_arbitros",
    condiciones := ["gran_empresa"], excepciones := [], remiteA := [] }
]

/-- Art. 393 (organico). -/
def a_393 : List Norma := [
  { articulo := "393", inciso := 1, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "llevar_registro_arbitros",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 394 (organico). -/
def a_394 : List Norma := [
  { articulo := "394", inciso := 1, modalidad := .definicion, sujeto := "otro:arbitro_laboral", conducta := "inscribirse_registro_arbitros",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "394", inciso := 2, modalidad := .otra, sujeto := "otro:arbitro_laboral", conducta := "permanecer_en_registro_arbitros",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 395 (organico). -/
def a_395 : List Norma := [
  { articulo := "395", inciso := 1, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "verificar_requisitos_arbitros",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "395", inciso := 1, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "pagar_remuneracion_arbitros",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 396 (organico). -/
def a_396 : List Norma := [
  { articulo := "396", inciso := 1, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "contratar_arbitros",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 397 (procedimental). -/
def a_397 : List Norma := [
  { articulo := "397", inciso := 1, modalidad := .otra, sujeto := "otro:arbitro_laboral", conducta := "aplicar_causales_implicancia_recusacion",
    condiciones := [], excepciones := [], remiteA := ["cot:195", "cot:196"] },
  { articulo := "397", inciso := 2, modalidad := .definicion, sujeto := "partes", conducta := "definir_partes_para_implicancia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "397", inciso := 3, modalidad := .competencia, sujeto := "otro:tribunal_arbitral", conducta := "declarar_implicancia_o_recusacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "397", inciso := 4, modalidad := .plazo, sujeto := "partes", conducta := "alegar_implicancia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "397", inciso := 5, modalidad := .plazo, sujeto := "partes", conducta := "alegar_recusacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "397", inciso := 6, modalidad := .plazo, sujeto := "partes", conducta := "alegar_recusacion",
    condiciones := ["causal_sobreviniente"], excepciones := [], remiteA := [] },
  { articulo := "397", inciso := 7, modalidad := .derecho, sujeto := "partes", conducta := "apelar_ante_director_del_trabajo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "397", inciso := 8, modalidad := .prohibicion, sujeto := "otro:tribunal_arbitral", conducta := "dictar_fallo_arbitral",
    condiciones := ["implicancia_o_recusacion_pendiente"], excepciones := [], remiteA := [] },
  { articulo := "397", inciso := 9, modalidad := .obligacion, sujeto := "otro:tribunal_arbitral", conducta := "notificar_resolucion_implicancia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 398 (organico). -/
def a_398 : List Norma := [
  { articulo := "398", inciso := 1, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "publicar_registro_arbitros",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 399 (procedimental). -/
def a_399 : List Norma := [
  { articulo := "399", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "conocer_cuestiones_libro_iv",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 400 (computable). -/
def a_400 : List Norma := [
  { articulo := "400", inciso := 1, modalidad := .sancion, sujeto := "empleador", conducta := "reemplazar_trabajadores_en_huelga",
    condiciones := [], excepciones := [], remiteA := ["345", "406"] }
]

/-- Art. 401 (procedimental). -/
def a_401 : List Norma := [
  { articulo := "401", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "suspender_negociacion_colectiva",
    condiciones := [], excepciones := [], remiteA := ["476"] }
]

/-- Art. 402 (procedimental). -/
def a_402 : List Norma := [
  { articulo := "402", inciso := 1, modalidad := .plazo, sujeto := "partes", conducta := "reclamar_calificacion_ante_corte",
    condiciones := [], excepciones := [], remiteA := ["362"] },
  { articulo := "402", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "reclamar_calificacion_ante_corte",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "402", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "hacerse_parte_en_reclamo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "402", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "decretar_orden_de_no_innovar",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "402", inciso := 1, modalidad := .plazo, sujeto := "ministerio", conducta := "informar_reclamo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "402", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "rectificar_calificacion_empresas_sin_huelga",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 403 (deontico). -/
def a_403 : List Norma := [
  { articulo := "403", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "entorpecer_negociacion_colectiva",
    condiciones := [], excepciones := [], remiteA := ["406"] },
  { articulo := "403", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "vulnerar_buena_fe_en_negociacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "403", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "negarse_a_negociar",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "403", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "incumplir_entrega_de_informacion",
    condiciones := [], excepciones := [], remiteA := ["315"] },
  { articulo := "403", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "reemplazar_trabajadores_en_huelga",
    condiciones := [], excepciones := [], remiteA := ["345"] },
  { articulo := "403", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "modificar_turnos_durante_huelga",
    condiciones := ["huelga_hecha_efectiva"], excepciones := [], remiteA := [] },
  { articulo := "403", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "trasladar_trabajadores_para_reemplazar_huelguistas",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "403", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "ofrecer_beneficios_individuales_durante_negociacion",
    condiciones := ["negociacion_en_curso"], excepciones := [], remiteA := [] },
  { articulo := "403", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "ejercer_fuerza_durante_negociacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 404 (deontico). -/
def a_404 : List Norma := [
  { articulo := "404", inciso := 1, modalidad := .prohibicion, sujeto := "sindicato", conducta := "entorpecer_negociacion_colectiva",
    condiciones := [], excepciones := [], remiteA := ["406"] },
  { articulo := "404", inciso := 1, modalidad := .prohibicion, sujeto := "sindicato", conducta := "vulnerar_buena_fe_en_negociacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "404", inciso := 1, modalidad := .prohibicion, sujeto := "sindicato", conducta := "acordar_practicas_atentatorias",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "404", inciso := 1, modalidad := .prohibicion, sujeto := "sindicato", conducta := "divulgar_informacion_confidencial",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "404", inciso := 1, modalidad := .prohibicion, sujeto := "sindicato", conducta := "incumplir_provision_equipos_emergencia",
    condiciones := [], excepciones := [], remiteA := ["359"] },
  { articulo := "404", inciso := 1, modalidad := .prohibicion, sujeto := "sindicato", conducta := "ejercer_fuerza_durante_negociacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "404", inciso := 1, modalidad := .prohibicion, sujeto := "trabajador", conducta := "impedir_ingreso_durante_huelga",
    condiciones := ["huelga_hecha_efectiva"], excepciones := [], remiteA := [] }
]

/-- Art. 405 (deontico). -/
def a_405 : List Norma := [
  { articulo := "405", inciso := 1, modalidad := .prohibicion, sujeto := "empresa_principal", conducta := "contratar_huelguistas_de_contratista",
    condiciones := ["huelga_en_contratista"], excepciones := [], remiteA := [] }
]

/-- Art. 406 (computable). -/
def a_406 : List Norma := [
  { articulo := "406", inciso := 1, modalidad := .sancion, sujeto := "empleador", conducta := "entorpecer_negociacion_colectiva",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "406", inciso := 2, modalidad := .otra, sujeto := "tribunal", conducta := "graduar_multa_practica_desleal",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "406", inciso := 3, modalidad := .sancion, sujeto := "empleador", conducta := "incumplir_instrumento_colectivo",
    condiciones := [], excepciones := [], remiteA := ["403", "404"] },
  { articulo := "406", inciso := 4, modalidad := .sancion, sujeto := "empleador", conducta := "incumplir_instrumento_colectivo",
    condiciones := ["reincidencia", "gran_o_mediana_empresa"], excepciones := [], remiteA := ["506"] },
  { articulo := "406", inciso := 5, modalidad := .otra, sujeto := "ministerio", conducta := "administrar_fondo_formacion_sindical",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "406", inciso := 6, modalidad := .otra, sujeto := "partes", conducta := "responder_penalmente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 407 (procedimental). -/
def a_407 : List Norma := [
  { articulo := "407", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "conocer_practicas_desleales",
    condiciones := [], excepciones := [], remiteA := ["485"] },
  { articulo := "407", inciso := 2, modalidad := .derecho, sujeto := "sindicato", conducta := "denunciar_practicas_desleales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "407", inciso := 2, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "denunciar_practicas_desleales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "407", inciso := 3, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "publicar_nomina_infractores",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 408 (procedimental). -/
def a_408 : List Norma := [
  { articulo := "408", inciso := 1, modalidad := .permiso, sujeto := "otro:federacion_o_confederacion", conducta := "negociar_no_reglado",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "408", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "excusarse_negociar_con_federacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "408", inciso := 2, modalidad := .otra, sujeto := "partes", conducta := "pactar_condiciones_especiales_de_trabajo",
    condiciones := [], excepciones := [], remiteA := ["306", "374"] },
  { articulo := "408", inciso := 3, modalidad := .otra, sujeto := "empleador", conducta := "aplicar_convenio_federacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "408", inciso := 4, modalidad := .obligacion, sujeto := "partes", conducta := "depositar_convenio_en_direccion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 409 (deontico). -/
def a_409 : List Norma := [
  { articulo := "409", inciso := 1, modalidad := .otra, sujeto := "sindicato", conducta := "aprobar_convenio_federacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 410 (deontico). -/
def a_410 : List Norma := [
  { articulo := "410", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "pactar_extension_de_beneficios",
    condiciones := ["micro_o_pequena_empresa", "sin_sindicato_con_derecho_a_negociar"], excepciones := [], remiteA := [] }
]

/-- Art. 411 (deontico). -/
def a_411 : List Norma := [
  { articulo := "411", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "aplicar_pacto_condiciones_especiales",
    condiciones := ["micro_o_pequena_empresa", "convenio_extendido_vigente", "aprobacion_mayoria_absoluta"], excepciones := [], remiteA := ["410"] }
]

def bloque0 : List Norma := a_303 ++ a_304 ++ a_305 ++ a_306 ++ a_307 ++ a_308 ++ a_309 ++ a_310 ++ a_311 ++ a_312 ++ a_313 ++ a_314 ++ a_315 ++ a_316 ++ a_317 ++ a_318 ++ a_319 ++ a_320 ++ a_321 ++ a_322 ++ a_323 ++ a_324 ++ a_325 ++ a_326 ++ a_327 ++ a_328 ++ a_329 ++ a_330 ++ a_331 ++ a_332 ++ a_333 ++ a_334 ++ a_335 ++ a_336 ++ a_337 ++ a_338 ++ a_339 ++ a_340 ++ a_341 ++ a_342
def bloque1 : List Norma := a_343 ++ a_344 ++ a_345 ++ a_346 ++ a_347 ++ a_348 ++ a_349 ++ a_350 ++ a_351 ++ a_352 ++ a_353 ++ a_354 ++ a_355 ++ a_356 ++ a_357 ++ a_358 ++ a_359 ++ a_360 ++ a_361 ++ a_362 ++ a_363 ++ a_364 ++ a_365 ++ a_366 ++ a_367 ++ a_368 ++ a_369 ++ a_370 ++ a_371 ++ a_372 ++ a_373 ++ a_374 ++ a_376 ++ a_377 ++ a_377_bis ++ a_378 ++ a_379 ++ a_380 ++ a_381 ++ a_382
def bloque2 : List Norma := a_383 ++ a_384 ++ a_385 ++ a_386 ++ a_387 ++ a_388 ++ a_389 ++ a_390 ++ a_391 ++ a_392 ++ a_393 ++ a_394 ++ a_395 ++ a_396 ++ a_397 ++ a_398 ++ a_399 ++ a_400 ++ a_401 ++ a_402 ++ a_403 ++ a_404 ++ a_405 ++ a_406 ++ a_407 ++ a_408 ++ a_409 ++ a_410 ++ a_411

def normas : List Norma := bloque0 ++ bloque1 ++ bloque2

def articulos : List String := ["303", "304", "305", "306", "307", "308", "309", "310", "311", "312", "313", "314", "315", "316", "317", "318", "319", "320", "321", "322", "323", "324", "325", "326", "327", "328", "329", "330", "331", "332", "333", "334", "335", "336", "337", "338", "339", "340", "341", "342", "343", "344", "345", "346", "347", "348", "349", "350", "351", "352", "353", "354", "355", "356", "357", "358", "359", "360", "361", "362", "363", "364", "365", "366", "367", "368", "369", "370", "371", "372", "373", "374", "376", "377", "377-bis", "378", "379", "380", "381", "382", "383", "384", "385", "386", "387", "388", "389", "390", "391", "392", "393", "394", "395", "396", "397", "398", "399", "400", "401", "402", "403", "404", "405", "406", "407", "408", "409", "410", "411"]

end LeyesChile.Estructura.CodigoTrabajo.Libro4
