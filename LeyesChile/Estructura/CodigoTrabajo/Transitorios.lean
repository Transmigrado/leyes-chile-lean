-- Archivo generado por scripts/estructura.py a partir de
-- fuentes/codigo-trabajo/estructura/transitorios.json. No editar a mano.
import LeyesChile.Nucleo.Deontico

namespace LeyesChile.Estructura.CodigoTrabajo.Transitorios

open LeyesChile.Estructura

/-- Art. t1 (definicion). -/
def a_t1 : List Norma := [
  { articulo := "t1", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "aplicar_definicion_remuneracion_en_prevision",
    condiciones := [], excepciones := [], remiteA := ["41"] },
  { articulo := "t1", inciso := 2, modalidad := .competencia, sujeto := "otro:superintendencia_seguridad_social", conducta := "calificar_obrero_o_empleado",
    condiciones := ["contrato_vigente", "duda_calidad_obrero_empleado"], excepciones := [], remiteA := [] }
]

/-- Art. t2 (computable). -/
def a_t2 : List Norma := [
  { articulo := "t2", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "conservar_feriado_anual_superior",
    condiciones := ["contrato_vigente_al_15_06_1978_o_14_08_1981"], excepciones := [], remiteA := ["dl-2200", "ley-18018"] }
]

/-- Art. t3 (remision). -/
def a_t3 : List Norma := [
  { articulo := "t3", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "mantener_vigencia_reglamentos_anteriores",
    condiciones := [], excepciones := [], remiteA := ["ley-18620:2"] }
]

/-- Art. t4 (deontico). -/
def a_t4 : List Norma := [
  { articulo := "t4", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "descontar_remuneracion_por_obligaciones_previas",
    condiciones := ["obligacion_contraida_antes_vigencia_codigo"], excepciones := [], remiteA := ["58"] }
]

/-- Art. t5 (remision). -/
def a_t5 : List Norma := [
  { articulo := "t5", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "conservar_beneficio_ley_17335",
    condiciones := ["derecho_adquirido_antes_14_08_1981"], excepciones := [], remiteA := ["ley-17335"] }
]

/-- Art. t6 (computable). -/
def a_t6 : List Norma := [
  { articulo := "t6", inciso := 1, modalidad := .nulidad, sujeto := "partes", conducta := "convenir_indemnizacion_sustitutiva",
    condiciones := ["convencion_anterior_17_12_1984", "derechos_inferiores_a_los_legales"], excepciones := [], remiteA := ["dl-2200:16", "ley-18018:t1"] },
  { articulo := "t6", inciso := 1, modalidad := .otra, sujeto := "partes", conducta := "convenir_indemnizacion_sustitutiva",
    condiciones := ["convencion_anterior_17_12_1984", "indemnizacion_pagada_anticipadamente"], excepciones := [], remiteA := [] },
  { articulo := "t6", inciso := 1, modalidad := .otra, sujeto := "partes", conducta := "convenir_indemnizacion_sustitutiva",
    condiciones := ["convencion_anterior_17_12_1984", "pago_periodico_indemnizacion"], excepciones := [], remiteA := ["codigo-trabajo-1987:160"] },
  { articulo := "t6", inciso := 2, modalidad := .definicion, sujeto := "partes", conducta := "incorporar_indemnizacion_a_remuneracion",
    condiciones := ["indemnizacion_pactada_pago_mensual_o_menor"], excepciones := [], remiteA := [] }
]

/-- Art. t7 (computable). -/
def a_t7 : List Norma := [
  { articulo := "t7", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "percibir_indemnizacion_sin_tope",
    condiciones := ["contrato_vigente_al_01_12_1990", "contratado_antes_14_08_1981"], excepciones := [], remiteA := ["163", "164"] },
  { articulo := "t7", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "percibir_indemnizacion_sin_tope",
    condiciones := ["afecto_ley_6242_antes_14_08_1981", "servicios_al_01_12_1990"], excepciones := [], remiteA := ["ley-6242"] }
]

/-- Art. t8 (computable). -/
def a_t8 : List Norma := [
  { articulo := "t8", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "percibir_exceso_indemnizacion_en_cuotas",
    condiciones := ["contrato_vigente_al_01_12_1990", "contratado_desde_14_08_1981"], excepciones := [], remiteA := ["173"] },
  { articulo := "t8", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "consignar_cuotas_en_finiquito",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. t9 (computable). -/
def a_t9 : List Norma := [
  { articulo := "t9", inciso := 1, modalidad := .otra, sujeto := "empleador", conducta := "calcular_indemnizacion_sin_factor_previsional",
    condiciones := ["contrato_vigente_al_01_12_1990", "contratado_antes_01_03_1981"], excepciones := [], remiteA := ["dl-3501"] }
]

/-- Art. t10 (remision). -/
def a_t10 : List Norma := [
  { articulo := "t10", inciso := 1, modalidad := .otra, sujeto := "partes", conducta := "regir_anticipos_indemnizacion_por_ley_anterior",
    condiciones := ["anticipo_anterior_01_12_1990"], excepciones := [], remiteA := [] }
]

/-- Art. t11 (remision). -/
def a_t11 : List Norma := [
  { articulo := "t11", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "liquidar_fondos_externos",
    condiciones := [], excepciones := [], remiteA := ["dl-2758:t7", "ley-18018:15", "ley-18018:16", "ley-18018:17", "ley-18018:19"] }
]

/-- Art. t12 (deontico). -/
def a_t12 : List Norma := [
  { articulo := "t12", inciso := 1, modalidad := .prohibicion, sujeto := "sindicato", conducta := "negociar_colectivamente",
    condiciones := ["empresa_estatal_sin_negociacion_bajo_dl_2758"], excepciones := ["autorizacion_legal"], remiteA := ["304", "dl-2758"] }
]

/-- Art. t13 (computable). -/
def a_t13 : List Norma := [
  { articulo := "t13", inciso := 1, modalidad := .plazo, sujeto := "estado", conducta := "fijar_vigencia_ley_19250",
    condiciones := [], excepciones := [], remiteA := ["ley-19250"] },
  { articulo := "t13", inciso := 1, modalidad := .plazo, sujeto := "estado", conducta := "fijar_vigencia_ley_19250",
    condiciones := [], excepciones := [], remiteA := ["codigo-trabajo-1987:37", "ley-19250"] },
  { articulo := "t13", inciso := 1, modalidad := .plazo, sujeto := "partes", conducta := "adecuar_instrumentos_colectivos",
    condiciones := [], excepciones := [], remiteA := ["codigo-trabajo-1987:44", "codigo-trabajo-1987:103", "ley-19250"] },
  { articulo := "t13", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_feriado_progresivo",
    condiciones := [], excepciones := [], remiteA := ["codigo-trabajo-1987:66", "ley-19250"] },
  { articulo := "t13", inciso := 1, modalidad := .plazo, sujeto := "estado", conducta := "fijar_vigencia_ley_19250",
    condiciones := [], excepciones := [], remiteA := ["codigo-trabajo-1987:147", "ley-19250"] },
  { articulo := "t13", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "continuar_tramitacion_procedimiento_anterior",
    condiciones := ["causa_ingresada_antes_ley_19250"], excepciones := [], remiteA := [] }
]

/-- Art. t14 (remision). -/
def a_t14 : List Norma := [
  { articulo := "t14", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_ley_anterior_a_juicios_pendientes",
    condiciones := ["juicio_pendiente_o_quiebra_publicada_al_inicio_ley_19250"], excepciones := [], remiteA := ["codigo-trabajo-1987:60", "codigo-civil:2472", "ley-18175:148", "ley-19250"] }
]

/-- Art. t15 (computable). -/
def a_t15 : List Norma := [
  { articulo := "t15", inciso := 1, modalidad := .plazo, sujeto := "estado", conducta := "fijar_vigencia_derogacion",
    condiciones := [], excepciones := [], remiteA := ["codigo-trabajo-1987:15", "ley-19250"] }
]

/-- Art. t16 (deontico). -/
def a_t16 : List Norma := [
  { articulo := "t16", inciso := 1, modalidad := .permiso, sujeto := "trabajador", conducta := "trabajar_sin_curso_basico_seguridad_portuaria",
    condiciones := ["trabajador_portuario_dos_turnos_mensuales_ultimos_12_meses"], excepciones := [], remiteA := ["codigo-trabajo-1987:130", "ley-19250"] },
  { articulo := "t16", inciso := 2, modalidad := .otra, sujeto := "trabajador", conducta := "acreditar_servicios_portuarios",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "t16", inciso := 3, modalidad := .permiso, sujeto := "trabajador", conducta := "trabajar_sin_curso_basico_seguridad_portuaria",
    condiciones := ["requisito_cumplido_dentro_12_meses_siguientes"], excepciones := [], remiteA := [] }
]

/-- Art. t17 (definicion). -/
def a_t17 : List Norma := [
  { articulo := "t17", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "interpretar_referencia_causal_necesidades_empresa",
    condiciones := [], excepciones := [], remiteA := ["codigo-trabajo-1987:155", "ley-19010:21", "ley-19010:3"] },
  { articulo := "t17", inciso := 2, modalidad := .definicion, sujeto := "estado", conducta := "interpretar_referencia_causal_necesidades_empresa",
    condiciones := [], excepciones := [], remiteA := ["codigo-trabajo-1987:155", "ley-19010:3"] }
]

/-- Art. t18 (computable). -/
def a_t18 : List Norma := [
  { articulo := "t18", inciso := 1, modalidad := .plazo, sujeto := "organizacion_sindical", conducta := "adecuar_estatutos",
    condiciones := [], excepciones := [], remiteA := ["ley-19759"] }
]

/-- Art. t19 (computable). -/
def a_t19 : List Norma := [
  { articulo := "t19", inciso := 1, modalidad := .plazo, sujeto := "estado", conducta := "fijar_vigencia_reforma_jornada",
    condiciones := [], excepciones := [], remiteA := ["22", "ley-19759"] },
  { articulo := "t19", inciso := 2, modalidad := .plazo, sujeto := "estado", conducta := "fijar_vigencia_reforma_jornada",
    condiciones := [], excepciones := [], remiteA := ["25", "106", "ley-19759"] },
  { articulo := "t19", inciso := 3, modalidad := .plazo, sujeto := "estado", conducta := "fijar_vigencia_reforma_jornada",
    condiciones := [], excepciones := [], remiteA := ["25", "ley-19818"] }
]

/-- Art. t20 (computable). -/
def a_t20 : List Norma := [
  { articulo := "t20", inciso := 1, modalidad := .plazo, sujeto := "estado", conducta := "fijar_vigencia_reforma_jornada",
    condiciones := [], excepciones := [], remiteA := ["25", "ley-19759"] }
]

/-- Art. t21 (deontico). -/
def a_t21 : List Norma := [
  { articulo := "t21", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "imputar_capacitacion_a_indemnizacion",
    condiciones := ["contrato_posterior_ley_19759"], excepciones := [], remiteA := ["183-bis", "ley-19759"] }
]

/-- Art. t22 (deontico). -/
def a_t22 : List Norma := [
  { articulo := "t22", inciso := 1, modalidad := .permiso, sujeto := "sindicato", conducta := "mantener_afiliacion_confederacion",
    condiciones := ["afiliado_a_confederacion_al_publicarse_ley_19759"], excepciones := [], remiteA := ["266", "ley-19759"] }
]

/-- Art. t23 (computable). -/
def a_t23 : List Norma := [
  { articulo := "t23", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "percibir_indemnizacion_obra_o_faena",
    condiciones := ["contrato_obra_primeros_18_meses"], excepciones := [], remiteA := ["163"] },
  { articulo := "t23", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "percibir_indemnizacion_obra_o_faena",
    condiciones := ["contrato_obra_meses_19_a_30"], excepciones := [], remiteA := ["163"] },
  { articulo := "t23", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "percibir_indemnizacion_obra_o_faena",
    condiciones := ["contrato_obra_meses_31_a_36"], excepciones := [], remiteA := ["163"] },
  { articulo := "t23", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "percibir_indemnizacion_obra_o_faena",
    condiciones := ["contrato_obra_posterior_mes_36"], excepciones := [], remiteA := ["163"] },
  { articulo := "t23", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "percibir_indemnizacion_obra_o_faena",
    condiciones := ["contrato_obra_abarca_varios_tramos"], excepciones := [], remiteA := [] },
  { articulo := "t23", inciso := 3, modalidad := .otra, sujeto := "trabajador", conducta := "percibir_indemnizacion_obra_o_faena",
    condiciones := ["cambio_tramo_en_mes_inicio_o_termino"], excepciones := [], remiteA := [] }
]

def bloque0 : List Norma := a_t1 ++ a_t2 ++ a_t3 ++ a_t4 ++ a_t5 ++ a_t6 ++ a_t7 ++ a_t8 ++ a_t9 ++ a_t10 ++ a_t11 ++ a_t12 ++ a_t13 ++ a_t14 ++ a_t15 ++ a_t16 ++ a_t17 ++ a_t18 ++ a_t19 ++ a_t20 ++ a_t21 ++ a_t22 ++ a_t23

def normas : List Norma := bloque0

def articulos : List String := ["t1", "t2", "t3", "t4", "t5", "t6", "t7", "t8", "t9", "t10", "t11", "t12", "t13", "t14", "t15", "t16", "t17", "t18", "t19", "t20", "t21", "t22", "t23"]

end LeyesChile.Estructura.CodigoTrabajo.Transitorios
