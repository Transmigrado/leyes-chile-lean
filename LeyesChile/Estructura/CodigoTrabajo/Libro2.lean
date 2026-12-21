-- Archivo generado por scripts/estructura.py a partir de
-- fuentes/codigo-trabajo/estructura/libro-2.json. No editar a mano.
import LeyesChile.Nucleo.Deontico

namespace LeyesChile.Estructura.CodigoTrabajo.Libro2

open LeyesChile.Estructura

/-- Art. 184 (deontico). -/
def a_184 : List Norma := [
  { articulo := "184", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "proteger_vida_y_salud_trabajadores",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "184", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "garantizar_atencion_medica_emergencia",
    condiciones := ["accidente_o_emergencia"], excepciones := [], remiteA := [] },
  { articulo := "184", inciso := 3, modalidad := .obligacion, sujeto := "otro:organismo_administrador_ley_16744", conducta := "informar_riesgos_pesticidas",
    condiciones := [], excepciones := [], remiteA := ["ley-16744"] },
  { articulo := "184", inciso := 4, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "fiscalizar_higiene_y_seguridad",
    condiciones := [], excepciones := [], remiteA := ["191"] },
  { articulo := "184", inciso := 5, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "comunicar_infracciones_a_organismo_administrador",
    condiciones := ["infraccion_higiene_seguridad_constatada"], excepciones := [], remiteA := ["ley-16744"] },
  { articulo := "184", inciso := 6, modalidad := .obligacion, sujeto := "otro:organismo_administrador_ley_16744", conducta := "informar_medidas_correctivas_prescritas",
    condiciones := [], excepciones := [], remiteA := ["ley-16744"] }
]

/-- Art. 184-bis (deontico). -/
def a_184_bis : List Norma := [
  { articulo := "184-bis", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "informar_riesgo_grave_inminente",
    condiciones := ["riesgo_grave_inminente"], excepciones := [], remiteA := ["184"] },
  { articulo := "184-bis", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "suspender_faenas_y_evacuar",
    condiciones := ["riesgo_grave_inminente", "riesgo_no_eliminable"], excepciones := [], remiteA := [] },
  { articulo := "184-bis", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "interrumpir_labores_por_riesgo",
    condiciones := ["riesgo_grave_inminente_motivos_razonables"], excepciones := [], remiteA := [] },
  { articulo := "184-bis", inciso := 2, modalidad := .obligacion, sujeto := "trabajador", conducta := "dar_cuenta_interrupcion_labores",
    condiciones := ["trabajador_interrumpio_labores"], excepciones := [], remiteA := [] },
  { articulo := "184-bis", inciso := 3, modalidad := .prohibicion, sujeto := "empleador", conducta := "perjudicar_trabajador_por_medidas_seguridad",
    condiciones := [], excepciones := [], remiteA := ["485"] },
  { articulo := "184-bis", inciso := 4, modalidad := .obligacion, sujeto := "empleador", conducta := "suspender_faenas_y_evacuar",
    condiciones := ["autoridad_ordena_evacuacion"], excepciones := [], remiteA := [] },
  { articulo := "184-bis", inciso := 5, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "fiscalizar_higiene_y_seguridad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 185 (remision). -/
def a_185 : List Norma := [
  { articulo := "185", inciso := 1, modalidad := .competencia, sujeto := "otro:reglamento", conducta := "determinar_trabajos_peligrosos",
    condiciones := [], excepciones := [], remiteA := ["184"] }
]

/-- Art. 186 (deontico). -/
def a_186 : List Norma := [
  { articulo := "186", inciso := 1, modalidad := .obligacion, sujeto := "trabajador", conducta := "presentar_certificado_aptitud_medica",
    condiciones := ["faena_peligrosa_o_insalubre"], excepciones := [], remiteA := ["185"] }
]

/-- Art. 187 (deontico). -/
def a_187 : List Norma := [
  { articulo := "187", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "asignar_faena_superior_a_fuerzas",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "187", inciso := 2, modalidad := .competencia, sujeto := "otro:organismos_competentes", conducta := "calificar_faenas_superiores_a_fuerzas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 188 (organico). -/
def a_188 : List Norma := [
  { articulo := "188", inciso := 1, modalidad := .competencia, sujeto := "otro:autoridad_maritima", conducta := "supervigilar_faenas_portuarias",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 189 (remision). -/
def a_189 : List Norma := [
  { articulo := "189", inciso := 1, modalidad := .otra, sujeto := "empleador", conducta := "regirse_por_reglamento_trabajos_subterraneos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 190 (organico). -/
def a_190 : List Norma := [
  { articulo := "190", inciso := 1, modalidad := .competencia, sujeto := "otro:servicios_de_salud", conducta := "fijar_medidas_minimas_higiene",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "190", inciso := 2, modalidad := .permiso, sujeto := "otro:cualquier_persona", conducta := "denunciar_riesgo_grave_salud",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 191 (organico). -/
def a_191 : List Norma := [
  { articulo := "191", inciso := 1, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "fiscalizar_higiene_y_seguridad",
    condiciones := [], excepciones := [], remiteA := ["188", "189", "190"] },
  { articulo := "191", inciso := 2, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "controlar_funcionamiento_instalaciones_maquinas",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "191", inciso := 3, modalidad := .prohibicion, sujeto := "otro:servicios_fiscalizadores", conducta := "intervenir_fiscalizacion_en_curso",
    condiciones := ["otro_servicio_fiscalizando_misma_materia"], excepciones := [], remiteA := [] },
  { articulo := "191", inciso := 4, modalidad := .obligacion, sujeto := "otro:director_del_trabajo", conducta := "resolver_reclamo_tecnico_segun_informe",
    condiciones := ["reclamo_tecnico_contra_multa"], excepciones := [], remiteA := [] }
]

/-- Art. 192 (deontico). -/
def a_192 : List Norma := [
  { articulo := "192", inciso := 1, modalidad := .permiso, sujeto := "otro:cualquier_persona", conducta := "denunciar_infraccion_seguridad",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "192", inciso := 1, modalidad := .obligacion, sujeto := "otro:inspectores_carabineros_aduanas_y_otros", conducta := "denunciar_infraccion_seguridad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 193 (computable). -/
def a_193 : List Norma := [
  { articulo := "193", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "proveer_asientos_trabajadores",
    condiciones := ["establecimiento_comercial"], excepciones := [], remiteA := [] },
  { articulo := "193", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "proveer_asientos_trabajadores",
    condiciones := ["establecimiento_industrial_o_comercio", "funciones_lo_permiten"], excepciones := [], remiteA := [] },
  { articulo := "193", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "regular_en_reglamento_interno",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "193", inciso := 4, modalidad := .sancion, sujeto := "empleador", conducta := "proveer_asientos_trabajadores",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "193", inciso := 5, modalidad := .otra, sujeto := "empleador", conducta := "proveer_asientos_trabajadores",
    condiciones := [], excepciones := [], remiteA := ["40"] }
]

/-- Art. 194 (deontico). -/
def a_194 : List Norma := [
  { articulo := "194", inciso := 1, modalidad := .otra, sujeto := "partes", conducta := "aplicar_principios_parentalidad",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "194", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "promover_conciliacion_trabajo_familia",
    condiciones := [], excepciones := [], remiteA := ["ley-16744"] },
  { articulo := "194", inciso := 3, modalidad := .definicion, sujeto := "estado", conducta := "regirse_por_normas_proteccion_maternidad",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "194", inciso := 4, modalidad := .definicion, sujeto := "empleador", conducta := "regirse_por_normas_proteccion_maternidad",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "194", inciso := 5, modalidad := .definicion, sujeto := "trabajador", conducta := "regirse_por_normas_proteccion_maternidad",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "194", inciso := 6, modalidad := .prohibicion, sujeto := "empleador", conducta := "condicionar_contratacion_a_embarazo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "194", inciso := 6, modalidad := .prohibicion, sujeto := "empleador", conducta := "exigir_certificado_embarazo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 195 (computable). -/
def a_195 : List Norma := [
  { articulo := "195", inciso := 1, modalidad := .derecho, sujeto := "trabajadora", conducta := "gozar_descanso_prenatal",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "195", inciso := 1, modalidad := .derecho, sujeto := "trabajadora", conducta := "gozar_descanso_postnatal",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "195", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_permiso_paternal_nacimiento",
    condiciones := ["nacimiento_hijo_o_adopcion"], excepciones := [], remiteA := ["ley-19620:19", "ley-19620:24"] },
  { articulo := "195", inciso := 3, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_descanso_postnatal",
    condiciones := ["madre_fallece_en_parto_o_postnatal"], excepciones := [], remiteA := ["201", "198"] },
  { articulo := "195", inciso := 4, modalidad := .otra, sujeto := "trabajador", conducta := "perder_fuero_y_subsidio",
    condiciones := ["padre_privado_cuidado_personal_por_sentencia"], excepciones := [], remiteA := [] },
  { articulo := "195", inciso := 5, modalidad := .prohibicion, sujeto := "empleador", conducta := "hacer_trabajar_durante_descanso_maternal",
    condiciones := ["periodo_descanso_maternal"], excepciones := [], remiteA := [] },
  { articulo := "195", inciso := 6, modalidad := .obligacion, sujeto := "empleador", conducta := "conservar_empleo_durante_descanso",
    condiciones := ["periodo_descanso_maternal"], excepciones := [], remiteA := ["197-bis"] }
]

/-- Art. 196 (computable). -/
def a_196 : List Norma := [
  { articulo := "196", inciso := 1, modalidad := .derecho, sujeto := "trabajadora", conducta := "gozar_descanso_prenatal_suplementario",
    condiciones := ["enfermedad_por_embarazo_certificada"], excepciones := [], remiteA := [] },
  { articulo := "196", inciso := 2, modalidad := .derecho, sujeto := "trabajadora", conducta := "gozar_descanso_prenatal",
    condiciones := ["parto_despues_de_seis_semanas_de_iniciado_descanso"], excepciones := [], remiteA := [] },
  { articulo := "196", inciso := 3, modalidad := .derecho, sujeto := "trabajadora", conducta := "gozar_descanso_postnatal",
    condiciones := ["enfermedad_postparto_certificada"], excepciones := [], remiteA := [] },
  { articulo := "196", inciso := 4, modalidad := .derecho, sujeto := "trabajadora", conducta := "gozar_descanso_postnatal",
    condiciones := ["parto_antes_semana_33_o_menos_1500_gramos"], excepciones := [], remiteA := ["195"] },
  { articulo := "196", inciso := 5, modalidad := .derecho, sujeto := "trabajadora", conducta := "gozar_descanso_postnatal",
    condiciones := ["parto_multiple"], excepciones := [], remiteA := ["195"] },
  { articulo := "196", inciso := 6, modalidad := .otra, sujeto := "trabajadora", conducta := "gozar_descanso_postnatal",
    condiciones := ["parto_prematuro_y_multiple"], excepciones := [], remiteA := [] },
  { articulo := "196", inciso := 7, modalidad := .obligacion, sujeto := "otro:medicos_y_matronas_publicos", conducta := "expedir_certificado_gratuito",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 197 (procedimental). -/
def a_197 : List Norma := [
  { articulo := "197", inciso := 1, modalidad := .obligacion, sujeto := "trabajadora", conducta := "presentar_certificado_embarazo",
    condiciones := [], excepciones := [], remiteA := ["195"] },
  { articulo := "197", inciso := 2, modalidad := .otra, sujeto := "empleador", conducta := "conceder_descanso_maternal",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "197", inciso := 3, modalidad := .obligacion, sujeto := "otro:medicos_y_matronas_publicos", conducta := "expedir_certificado_gratuito",
    condiciones := [], excepciones := [], remiteA := ["196"] }
]

/-- Art. 197-bis (computable). -/
def a_197_bis : List Norma := [
  { articulo := "197-bis", inciso := 1, modalidad := .derecho, sujeto := "trabajadora", conducta := "gozar_postnatal_parental",
    condiciones := [], excepciones := [], remiteA := ["195"] },
  { articulo := "197-bis", inciso := 2, modalidad := .derecho, sujeto := "trabajadora", conducta := "gozar_postnatal_parental_media_jornada",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "197-bis", inciso := 3, modalidad := .permiso, sujeto := "trabajadora", conducta := "gozar_postnatal_parental_media_jornada",
    condiciones := ["trabajadora_exenta_limite_jornada"], excepciones := [], remiteA := ["22"] },
  { articulo := "197-bis", inciso := 4, modalidad := .obligacion, sujeto := "trabajadora", conducta := "avisar_opcion_postnatal_parental",
    condiciones := ["opta_media_jornada_o_traspaso_al_padre"], excepciones := [], remiteA := [] },
  { articulo := "197-bis", inciso := 5, modalidad := .obligacion, sujeto := "empleador", conducta := "reincorporar_trabajadora_media_jornada",
    condiciones := [], excepciones := ["labores_solo_ejecutables_en_jornada_completa"], remiteA := [] },
  { articulo := "197-bis", inciso := 5, modalidad := .derecho, sujeto := "trabajadora", conducta := "reclamar_negativa_reincorporacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "197-bis", inciso := 6, modalidad := .obligacion, sujeto := "empleador", conducta := "avisar_entidad_pagadora_subsidio",
    condiciones := ["trabajadora_opta_reincorporarse"], excepciones := [], remiteA := [] },
  { articulo := "197-bis", inciso := 7, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_postnatal_parental",
    condiciones := ["madre_fallecida_o_padre_con_cuidado_personal"], excepciones := [], remiteA := [] },
  { articulo := "197-bis", inciso := 8, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_postnatal_parental",
    condiciones := ["ambos_padres_trabajadores", "eleccion_de_la_madre"], excepciones := [], remiteA := [] },
  { articulo := "197-bis", inciso := 9, modalidad := .obligacion, sujeto := "trabajador", conducta := "avisar_opcion_postnatal_parental",
    condiciones := ["padre_usa_postnatal_parental"], excepciones := [], remiteA := [] },
  { articulo := "197-bis", inciso := 10, modalidad := .otra, sujeto := "estado", conducta := "financiar_subsidio_postnatal_parental",
    condiciones := [], excepciones := [], remiteA := ["dfl-150-1982"] },
  { articulo := "197-bis", inciso := 11, modalidad := .sancion, sujeto := "empleador", conducta := "impedir_postnatal_parental",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 198 (remision). -/
def a_198 : List Norma := [
  { articulo := "198", inciso := 1, modalidad := .derecho, sujeto := "trabajadora", conducta := "percibir_subsidio_maternal",
    condiciones := [], excepciones := [], remiteA := ["195", "196", "197-bis", "dfl-44-1978"] }
]

/-- Art. 199 (deontico). -/
def a_199 : List Norma := [
  { articulo := "199", inciso := 1, modalidad := .derecho, sujeto := "trabajadora", conducta := "gozar_permiso_enfermedad_grave_hijo_menor_un_anio",
    condiciones := ["hijo_menor_un_anio_enfermedad_grave_certificada"], excepciones := [], remiteA := ["198"] },
  { articulo := "199", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_permiso_enfermedad_grave_hijo_menor_un_anio",
    condiciones := ["cuidado_personal_judicial_menor_un_anio"], excepciones := [], remiteA := [] },
  { articulo := "199", inciso := 3, modalidad := .sancion, sujeto := "trabajador", conducta := "restituir_prestaciones_indebidas",
    condiciones := ["beneficio_obtenido_indebidamente"], excepciones := [], remiteA := [] }
]

/-- Art. 199-bis (computable). -/
def a_199_bis : List Norma := [
  { articulo := "199-bis", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_permiso_cuidado_hijo_grave",
    condiciones := ["hijo_entre_1_y_18_anios_accidente_o_enfermedad_grave_certificada"], excepciones := [], remiteA := [] },
  { articulo := "199-bis", inciso := 2, modalidad := .permiso, sujeto := "trabajador", conducta := "gozar_permiso_cuidado_hijo_grave",
    condiciones := ["ambos_padres_trabajadores"], excepciones := [], remiteA := [] },
  { articulo := "199-bis", inciso := 3, modalidad := .derecho, sujeto := "otro:tercero_con_cuidado_personal_judicial", conducta := "gozar_permiso_cuidado_hijo_grave",
    condiciones := ["cuidado_personal_judicial_tercero"], excepciones := [], remiteA := [] },
  { articulo := "199-bis", inciso := 4, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_permiso_cuidado_hijo_grave",
    condiciones := ["conyuge_conviviente_o_padre_en_estado_terminal_certificado"], excepciones := [], remiteA := [] },
  { articulo := "199-bis", inciso := 5, modalidad := .obligacion, sujeto := "trabajador", conducta := "restituir_tiempo_permiso",
    condiciones := [], excepciones := [], remiteA := ["32"] },
  { articulo := "199-bis", inciso := 6, modalidad := .permiso, sujeto := "partes", conducta := "convenir_compensacion_tiempo_no_trabajado",
    condiciones := [], excepciones := [], remiteA := ["375", "376"] },
  { articulo := "199-bis", inciso := 7, modalidad := .permiso, sujeto := "empleador", conducta := "descontar_remuneracion_por_permiso",
    condiciones := ["no_es_posible_restituir_tiempo"], excepciones := [], remiteA := [] },
  { articulo := "199-bis", inciso := 8, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_permiso_cuidado_hijo_grave",
    condiciones := ["cuidador_menor_con_discapacidad"], excepciones := [], remiteA := ["ley-20422:6"] },
  { articulo := "199-bis", inciso := 9, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_permiso_cuidado_hijo_grave",
    condiciones := ["cuidador_mayor_18_con_discapacidad_mental_o_dependencia_severa"], excepciones := [], remiteA := ["199-bis"] },
  { articulo := "199-bis", inciso := 10, modalidad := .prohibicion, sujeto := "empleador", conducta := "negar_permiso_cuidado",
    condiciones := ["requisitos_permiso_cumplidos"], excepciones := [], remiteA := [] },
  { articulo := "199-bis", inciso := 11, modalidad := .obligacion, sujeto := "trabajador", conducta := "avisar_ausencia_al_empleador",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 200 (computable). -/
def a_200 : List Norma := [
  { articulo := "200", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_postnatal_parental",
    condiciones := ["cuidado_personal_judicial_menor"], excepciones := [], remiteA := ["197-bis", "ley-19620:19", "ley-19620:24"] },
  { articulo := "200", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_permiso_cuidado_menor_adoptado",
    condiciones := ["cuidado_personal_judicial_menor", "menor_de_seis_meses"], excepciones := [], remiteA := [] },
  { articulo := "200", inciso := 2, modalidad := .obligacion, sujeto := "trabajador", conducta := "acompanar_declaracion_jurada_y_certificado_tribunal",
    condiciones := [], excepciones := [], remiteA := ["ley-19620:19", "ley-19620:24"] }
]

/-- Art. 201 (computable). -/
def a_201 : List Norma := [
  { articulo := "201", inciso := 1, modalidad := .derecho, sujeto := "trabajadora", conducta := "gozar_fuero_maternal",
    condiciones := ["trabajadora_embarazada_o_hasta_un_anio_post_descanso"], excepciones := ["197-bis"], remiteA := ["174"] },
  { articulo := "201", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["trabajadora_con_fuero_maternal"], excepciones := ["autorizacion_judicial_previa"], remiteA := ["174"] },
  { articulo := "201", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_fuero_paternal",
    condiciones := ["padre_usa_postnatal_parental"], excepciones := [], remiteA := [] },
  { articulo := "201", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_fuero_maternal",
    condiciones := ["solicitante_adopcion_soltero_o_viudo"], excepciones := [], remiteA := ["ley-19620:19", "ley-19620:24"] },
  { articulo := "201", inciso := 3, modalidad := .otra, sujeto := "trabajador", conducta := "perder_fuero",
    condiciones := ["termino_cuidado_personal_o_rechazo_adopcion_ejecutoriado"], excepciones := [], remiteA := [] },
  { articulo := "201", inciso := 4, modalidad := .nulidad, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["trabajadora_con_fuero_maternal", "empleador_ignoraba_embarazo"], excepciones := [], remiteA := ["174"] },
  { articulo := "201", inciso := 5, modalidad := .derecho, sujeto := "trabajadora", conducta := "percibir_subsidio_maternal",
    condiciones := ["fin_fuero_durante_descanso"], excepciones := [], remiteA := ["195", "196", "197-bis", "198"] }
]

/-- Art. 202 (deontico). -/
def a_202 : List Norma := [
  { articulo := "202", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "trasladar_trabajadora_embarazada",
    condiciones := ["trabajadora_embarazada", "trabajo_perjudicial_para_salud"], excepciones := [], remiteA := [] },
  { articulo := "202", inciso := 2, modalidad := .definicion, sujeto := "empleador", conducta := "definir_trabajo_perjudicial_embarazo",
    condiciones := ["levantar_arrastrar_o_empujar_grandes_pesos"], excepciones := [], remiteA := [] },
  { articulo := "202", inciso := 2, modalidad := .definicion, sujeto := "empleador", conducta := "definir_trabajo_perjudicial_embarazo",
    condiciones := ["esfuerzo_fisico_o_estar_de_pie_largo_tiempo"], excepciones := [], remiteA := [] },
  { articulo := "202", inciso := 2, modalidad := .definicion, sujeto := "empleador", conducta := "definir_trabajo_perjudicial_embarazo",
    condiciones := ["trabajo_nocturno"], excepciones := [], remiteA := [] },
  { articulo := "202", inciso := 2, modalidad := .definicion, sujeto := "empleador", conducta := "definir_trabajo_perjudicial_embarazo",
    condiciones := ["horas_extraordinarias"], excepciones := [], remiteA := [] },
  { articulo := "202", inciso := 2, modalidad := .definicion, sujeto := "empleador", conducta := "definir_trabajo_perjudicial_embarazo",
    condiciones := ["declarado_inconveniente_por_autoridad"], excepciones := [], remiteA := [] },
  { articulo := "202", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "ofrecer_teletrabajo",
    condiciones := ["trabajadora_embarazada", "estado_catastrofe_o_alerta_sanitaria", "funciones_compatibles_teletrabajo", "consentimiento_trabajadora"], excepciones := [], remiteA := ["152-quater-g"] }
]

/-- Art. 203 (computable). -/
def a_203 : List Norma := [
  { articulo := "203", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "proveer_sala_cuna",
    condiciones := ["empresa_20_o_mas_trabajadoras"], excepciones := [], remiteA := [] },
  { articulo := "203", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "contar_con_sala_cuna_autorizada",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "203", inciso := 3, modalidad := .permiso, sujeto := "empleador", conducta := "habilitar_sala_cuna_comun",
    condiciones := ["establecimientos_misma_area_geografica"], excepciones := [], remiteA := [] },
  { articulo := "203", inciso := 4, modalidad := .permiso, sujeto := "otro:junta_nacional_jardines_infantiles", conducta := "celebrar_convenio_sala_cuna_vacaciones",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "203", inciso := 5, modalidad := .otra, sujeto := "empleador", conducta := "proveer_sala_cuna",
    condiciones := ["empleador_paga_sala_cuna_externa"], excepciones := [], remiteA := [] },
  { articulo := "203", inciso := 6, modalidad := .competencia, sujeto := "empleador", conducta := "designar_sala_cuna",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "203", inciso := 8, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_transporte_sala_cuna",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "203", inciso := 9, modalidad := .derecho, sujeto := "trabajador", conducta := "acceder_sala_cuna",
    condiciones := ["cuidado_personal_judicial_menor_dos_anios", "derecho_ya_exigible_al_empleador"], excepciones := [], remiteA := [] },
  { articulo := "203", inciso := 10, modalidad := .derecho, sujeto := "trabajador", conducta := "acceder_sala_cuna",
    condiciones := ["madre_fallecida"], excepciones := ["padre_privado_cuidado_personal"], remiteA := [] }
]

/-- Art. 205 (deontico). -/
def a_205 : List Norma := [
  { articulo := "205", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "costear_mantenimiento_sala_cuna",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 206 (deontico). -/
def a_206 : List Norma := [
  { articulo := "206", inciso := 1, modalidad := .derecho, sujeto := "trabajadora", conducta := "alimentar_hijo_menor_dos_anios",
    condiciones := ["hijo_menor_dos_anios"], excepciones := [], remiteA := [] },
  { articulo := "206", inciso := 2, modalidad := .permiso, sujeto := "trabajadora", conducta := "alimentar_hijo_menor_dos_anios",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "206", inciso := 3, modalidad := .otra, sujeto := "trabajadora", conducta := "alimentar_hijo_menor_dos_anios",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "206", inciso := 4, modalidad := .nulidad, sujeto := "trabajadora", conducta := "renunciar_derecho_alimentar",
    condiciones := [], excepciones := ["203"], remiteA := [] },
  { articulo := "206", inciso := 5, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_transporte_sala_cuna",
    condiciones := ["empresa_obligada_sala_cuna"], excepciones := [], remiteA := ["203"] },
  { articulo := "206", inciso := 6, modalidad := .permiso, sujeto := "partes", conducta := "traspasar_derecho_alimentar_al_padre",
    condiciones := ["ambos_padres_trabajadores"], excepciones := [], remiteA := [] },
  { articulo := "206", inciso := 7, modalidad := .derecho, sujeto := "trabajador", conducta := "alimentar_hijo_menor_dos_anios",
    condiciones := ["padre_con_tuicion_o_madre_fallecida_o_imposibilitada"], excepciones := [], remiteA := [] },
  { articulo := "206", inciso := 8, modalidad := .derecho, sujeto := "trabajador", conducta := "alimentar_hijo_menor_dos_anios",
    condiciones := ["cuidado_personal_judicial_menor"], excepciones := [], remiteA := ["ley-19620", "ley-16618:30"] }
]

/-- Art. 206-bis (deontico). -/
def a_206_bis : List Norma := [
  { articulo := "206-bis", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "ofrecer_teletrabajo",
    condiciones := ["estado_catastrofe_o_alerta_sanitaria", "cuidado_personal_nino_preescolar", "funciones_compatibles_teletrabajo"], excepciones := [], remiteA := ["152-quater-g"] },
  { articulo := "206-bis", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "ofrecer_teletrabajo",
    condiciones := ["estado_catastrofe_o_alerta_sanitaria", "cierre_establecimientos_educacion_basica", "cuidado_personal_menor_12_anios_sin_ayuda", "funciones_compatibles_teletrabajo"], excepciones := [], remiteA := [] },
  { articulo := "206-bis", inciso := 3, modalidad := .plazo, sujeto := "partes", conducta := "mantener_teletrabajo_emergencia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "206-bis", inciso := 4, modalidad := .obligacion, sujeto := "empleador", conducta := "ofrecer_teletrabajo",
    condiciones := ["estado_catastrofe_o_alerta_sanitaria", "cuidador_persona_con_discapacidad", "funciones_compatibles_teletrabajo"], excepciones := [], remiteA := ["ley-20422:56", "ley-20422:13", "ley-20422:17"] }
]

/-- Art. 207 (organico). -/
def a_207 : List Norma := [
  { articulo := "207", inciso := 1, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "fiscalizar_proteccion_maternidad",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "207", inciso := 2, modalidad := .permiso, sujeto := "otro:cualquier_persona", conducta := "denunciar_infraccion_proteccion_maternidad",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "207", inciso := 3, modalidad := .plazo, sujeto := "trabajador", conducta := "ejercer_acciones_proteccion_maternidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 207-bis (computable). -/
def a_207_bis : List Norma := [
  { articulo := "207-bis", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_permiso_matrimonio",
    condiciones := ["matrimonio_o_acuerdo_union_civil"], excepciones := [], remiteA := ["ley-20830"] },
  { articulo := "207-bis", inciso := 2, modalidad := .permiso, sujeto := "trabajador", conducta := "gozar_permiso_matrimonio",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "207-bis", inciso := 3, modalidad := .obligacion, sujeto := "trabajador", conducta := "avisar_permiso_matrimonio",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 207-ter (definicion). -/
def a_207_ter : List Norma := [
  { articulo := "207-ter", inciso := 1, modalidad := .definicion, sujeto := "trabajador", conducta := "aplicar_derechos_maternidad_a_persona_gestante",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 208 (computable). -/
def a_208 : List Norma := [
  { articulo := "208", inciso := 1, modalidad := .sancion, sujeto := "empleador", conducta := "infringir_normas_proteccion_maternidad",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "208", inciso := 2, modalidad := .sancion, sujeto := "empleador", conducta := "condicionar_contratacion_a_embarazo",
    condiciones := ["culpa_empleador_en_no_pago_prestaciones_o_infraccion_194_final"], excepciones := [], remiteA := ["194"] },
  { articulo := "208", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_subsidio_maternal_directamente",
    condiciones := ["culpa_empleador_en_no_pago_prestaciones"], excepciones := [], remiteA := [] },
  { articulo := "208", inciso := 4, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "fiscalizar_proteccion_maternidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 209 (deontico). -/
def a_209 : List Norma := [
  { articulo := "209", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "afiliar_y_cotizar_seguro_accidentes",
    condiciones := [], excepciones := [], remiteA := ["ley-16744"] },
  { articulo := "209", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "responder_subsidiariamente_cotizaciones_accidentes",
    condiciones := ["duenio_obra_empresa_o_faena"], excepciones := [], remiteA := [] }
]

/-- Art. 210 (remision). -/
def a_210 : List Norma := [
  { articulo := "210", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "proteger_vida_y_salud_trabajadores",
    condiciones := [], excepciones := [], remiteA := ["ley-16744"] }
]

/-- Art. 211 (remision). -/
def a_211 : List Norma := [
  { articulo := "211", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "afiliar_y_cotizar_seguro_accidentes",
    condiciones := [], excepciones := [], remiteA := ["ley-16744"] }
]

/-- Art. 211-a (deontico). -/
def a_211_a : List Norma := [
  { articulo := "211-a", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "exigir_medidas_contra_acoso_y_violencia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "211-a", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "investigar_denuncia_acoso",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "211-a", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "elaborar_protocolo_prevencion_acoso",
    condiciones := [], excepciones := [], remiteA := ["ley-16744"] },
  { articulo := "211-a", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "elaborar_protocolo_prevencion_acoso",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "211-a", inciso := 4, modalidad := .obligacion, sujeto := "empleador", conducta := "informar_canales_denuncia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "211-a", inciso := 5, modalidad := .competencia, sujeto := "otro:superintendencia_seguridad_social", conducta := "dictar_directrices_asistencia_tecnica",
    condiciones := [], excepciones := [], remiteA := ["ley-16744"] }
]

/-- Art. 211-b (procedimental). -/
def a_211_b : List Norma := [
  { articulo := "211-b", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "investigar_denuncia_acoso",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "211-b", inciso := 2, modalidad := .competencia, sujeto := "ministerio", conducta := "dictar_reglamento_investigacion_acoso",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 211-b-bis (procedimental). -/
def a_211_b_bis : List Norma := [
  { articulo := "211-b-bis", inciso := 1, modalidad := .permiso, sujeto := "trabajador", conducta := "denunciar_acoso",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "211-b-bis", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "adoptar_medidas_resguardo",
    condiciones := ["denuncia_acoso_recibida"], excepciones := [], remiteA := ["ley-16744"] },
  { articulo := "211-b-bis", inciso := 3, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "solicitar_medidas_resguardo",
    condiciones := ["denuncia_ante_inspeccion"], excepciones := [], remiteA := ["508"] }
]

/-- Art. 211-c (procedimental). -/
def a_211_c : List Norma := [
  { articulo := "211-c", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "investigar_denuncia_acoso",
    condiciones := ["denuncia_presentada_en_empresa"], excepciones := [], remiteA := [] },
  { articulo := "211-c", inciso := 2, modalidad := .plazo, sujeto := "empleador", conducta := "investigar_denuncia_acoso",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "211-c", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "remitir_investigacion_a_inspeccion",
    condiciones := ["investigacion_interna"], excepciones := [], remiteA := [] },
  { articulo := "211-c", inciso := 4, modalidad := .obligacion, sujeto := "empleador", conducta := "adoptar_medidas_correctivas",
    condiciones := ["violencia_de_terceros"], excepciones := [], remiteA := ["2"] },
  { articulo := "211-c", inciso := 5, modalidad := .obligacion, sujeto := "empleador", conducta := "investigar_denuncia_acoso",
    condiciones := [], excepciones := [], remiteA := ["211-b"] }
]

/-- Art. 211-d (procedimental). -/
def a_211_d : List Norma := [
  { articulo := "211-d", inciso := 1, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "comunicar_conclusiones_investigacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "211-d", inciso := 2, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "denunciar_vulneracion_derechos_fundamentales",
    condiciones := ["vulneracion_derechos_fundamentales_constatada"], excepciones := ["acoso_sexual_sin_mediacion_previa"], remiteA := ["486", "2"] }
]

/-- Art. 211-e (procedimental). -/
def a_211_e : List Norma := [
  { articulo := "211-e", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "aplicar_medidas_o_sanciones_por_acoso",
    condiciones := ["informe_investigacion_acoso"], excepciones := [], remiteA := [] },
  { articulo := "211-e", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "informar_medidas_adoptadas",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "211-e", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["acoso_acreditado"], excepciones := [], remiteA := ["160"] },
  { articulo := "211-e", inciso := 4, modalidad := .derecho, sujeto := "trabajador", conducta := "impugnar_despido",
    condiciones := ["despido_por_acoso"], excepciones := [], remiteA := [] },
  { articulo := "211-e", inciso := 5, modalidad := .obligacion, sujeto := "empleador", conducta := "informar_canales_denuncia",
    condiciones := ["hechos_posiblemente_delictivos"], excepciones := [], remiteA := [] }
]

/-- Art. 211-f (definicion). -/
def a_211_f : List Norma := [
  { articulo := "211-f", inciso := 1, modalidad := .definicion, sujeto := "empleador", conducta := "definir_manipulacion_manual_carga",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "211-f", inciso := 2, modalidad := .definicion, sujeto := "empleador", conducta := "definir_manipulacion_manual_carga",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 211-g (deontico). -/
def a_211_g : List Norma := [
  { articulo := "211-g", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "proveer_medios_mecanicos_carga",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "211-g", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "capacitar_manipulacion_carga",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 211-h (computable). -/
def a_211_h : List Norma := [
  { articulo := "211-h", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "asignar_carga_manual_superior_al_limite",
    condiciones := ["manipulacion_manual_inevitable", "sin_ayuda_mecanica"], excepciones := [], remiteA := ["decreto-63-2005", "ley-20001"] }
]

/-- Art. 211-i (deontico). -/
def a_211_i : List Norma := [
  { articulo := "211-i", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "asignar_carga_manual_superior_al_limite",
    condiciones := ["trabajadora_embarazada"], excepciones := [], remiteA := [] }
]

/-- Art. 211-j (computable). -/
def a_211_j : List Norma := [
  { articulo := "211-j", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "asignar_carga_manual_superior_al_limite",
    condiciones := ["trabajador_menor_18_o_mujer", "sin_ayuda_mecanica"], excepciones := [], remiteA := [] },
  { articulo := "211-j", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "implementar_medidas_mitigacion_carga",
    condiciones := ["trabajador_menor_18_o_mujer"], excepciones := [], remiteA := [] }
]

def bloque0 : List Norma := a_184 ++ a_184_bis ++ a_185 ++ a_186 ++ a_187 ++ a_188 ++ a_189 ++ a_190 ++ a_191 ++ a_192 ++ a_193 ++ a_194 ++ a_195 ++ a_196 ++ a_197 ++ a_197_bis ++ a_198 ++ a_199 ++ a_199_bis ++ a_200 ++ a_201 ++ a_202 ++ a_203 ++ a_205 ++ a_206 ++ a_206_bis ++ a_207 ++ a_207_bis ++ a_207_ter ++ a_208 ++ a_209 ++ a_210 ++ a_211 ++ a_211_a ++ a_211_b ++ a_211_b_bis ++ a_211_c ++ a_211_d ++ a_211_e ++ a_211_f
def bloque1 : List Norma := a_211_g ++ a_211_h ++ a_211_i ++ a_211_j

def normas : List Norma := bloque0 ++ bloque1

def articulos : List String := ["184", "184-bis", "185", "186", "187", "188", "189", "190", "191", "192", "193", "194", "195", "196", "197", "197-bis", "198", "199", "199-bis", "200", "201", "202", "203", "205", "206", "206-bis", "207", "207-bis", "207-ter", "208", "209", "210", "211", "211-a", "211-b", "211-b-bis", "211-c", "211-d", "211-e", "211-f", "211-g", "211-h", "211-i", "211-j"]

end LeyesChile.Estructura.CodigoTrabajo.Libro2
