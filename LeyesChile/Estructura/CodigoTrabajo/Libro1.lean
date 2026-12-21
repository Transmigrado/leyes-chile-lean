-- Archivo generado por scripts/estructura.py a partir de
-- fuentes/codigo-trabajo/estructura/libro-1.json. No editar a mano.
import LeyesChile.Nucleo.Deontico

namespace LeyesChile.Estructura.CodigoTrabajo.Libro1

open LeyesChile.Estructura

/-- Art. 7 (definicion). -/
def a_7 : List Norma := [
  { articulo := "7", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_contrato_individual_trabajo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 8 (definicion). -/
def a_8 : List Norma := [
  { articulo := "8", inciso := 1, modalidad := .presuncion, sujeto := "partes", conducta := "presumir_contrato_de_trabajo",
    condiciones := ["prestacion_servicios_bajo_subordinacion"], excepciones := [], remiteA := ["7"] },
  { articulo := "8", inciso := 2, modalidad := .definicion, sujeto := "partes", conducta := "presumir_contrato_de_trabajo",
    condiciones := ["oficio_directo_al_publico", "trabajo_discontinuo_o_esporadico_a_domicilio"], excepciones := [], remiteA := [] },
  { articulo := "8", inciso := 3, modalidad := .definicion, sujeto := "partes", conducta := "presumir_contrato_de_trabajo",
    condiciones := ["practica_profesional_estudiante"], excepciones := [], remiteA := [] },
  { articulo := "8", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "proporcionar_colacion_y_movilizacion",
    condiciones := ["practica_profesional_estudiante"], excepciones := [], remiteA := [] },
  { articulo := "8", inciso := 4, modalidad := .definicion, sujeto := "partes", conducta := "regirse_por_codigo_del_trabajo",
    condiciones := ["trabajador_independiente"], excepciones := ["norma_referida_expresamente_a_independientes"], remiteA := [] }
]

/-- Art. 9 (deontico). -/
def a_9 : List Norma := [
  { articulo := "9", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "escriturar_contrato",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "9", inciso := 2, modalidad := .sancion, sujeto := "empleador", conducta := "escriturar_contrato",
    condiciones := ["plazo_escrituracion_vencido"], excepciones := [], remiteA := [] },
  { articulo := "9", inciso := 2, modalidad := .plazo, sujeto := "empleador", conducta := "escriturar_contrato",
    condiciones := [], excepciones := ["contrato_por_obra_o_menos_30_dias"], remiteA := [] },
  { articulo := "9", inciso := 3, modalidad := .permiso, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["trabajador_se_niega_a_firmar_ante_inspeccion"], excepciones := ["trabajador_prueba_condiciones_distintas"], remiteA := [] },
  { articulo := "9", inciso := 4, modalidad := .presuncion, sujeto := "trabajador", conducta := "declarar_estipulaciones_contrato",
    condiciones := ["empleador_no_remite_contrato_a_inspeccion", "plazo_escrituracion_vencido"], excepciones := [], remiteA := [] },
  { articulo := "9", inciso := 5, modalidad := .obligacion, sujeto := "empleador", conducta := "mantener_contrato_en_lugar_de_trabajo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "9", inciso := 6, modalidad := .permiso, sujeto := "empleador", conducta := "centralizar_documentacion_laboral",
    condiciones := ["autorizacion_direccion_del_trabajo"], excepciones := [], remiteA := [] },
  { articulo := "9", inciso := 6, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "resolver_solicitud_centralizacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "9", inciso := 7, modalidad := .permiso, sujeto := "direccion_del_trabajo", conducta := "autorizar_centralizacion_documentacion",
    condiciones := [], excepciones := ["registro_control_asistencia"], remiteA := ["33"] }
]

/-- Art. 9-bis (deontico). -/
def a_9_bis : List Norma := [
  { articulo := "9-bis", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "registrar_contrato_en_direccion_del_trabajo",
    condiciones := [], excepciones := [], remiteA := ["515"] },
  { articulo := "9-bis", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "registrar_termino_contrato_en_direccion_del_trabajo",
    condiciones := [], excepciones := [], remiteA := ["162", "163-bis", "159"] },
  { articulo := "9-bis", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "registrar_imputacion_saldo_cesantia",
    condiciones := ["finiquito_suscrito"], excepciones := [], remiteA := ["ley-19728:13"] },
  { articulo := "9-bis", inciso := 3, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "proporcionar_informacion_a_tribunales",
    condiciones := ["requerimiento_judicial"], excepciones := [], remiteA := ["ley-19628"] }
]

/-- Art. 10 (deontico). -/
def a_10 : List Norma := [
  { articulo := "10", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "incluir_estipulaciones_minimas_contrato",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "10", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "pactar_funciones_alternativas",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "10", inciso := 2, modalidad := .obligacion, sujeto := "partes", conducta := "incluir_beneficios_adicionales_en_contrato",
    condiciones := ["beneficios_en_especie"], excepciones := [], remiteA := [] },
  { articulo := "10", inciso := 3, modalidad := .obligacion, sujeto := "partes", conducta := "dejar_constancia_lugar_procedencia",
    condiciones := ["cambio_de_domicilio_por_contratacion"], excepciones := [], remiteA := [] },
  { articulo := "10", inciso := 4, modalidad := .definicion, sujeto := "partes", conducta := "definir_lugar_de_trabajo",
    condiciones := ["servicios_requieren_desplazamiento"], excepciones := [], remiteA := [] }
]

/-- Art. 10-bis (definicion). -/
def a_10_bis : List Norma := [
  { articulo := "10-bis", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "celebrar_contrato_por_obra_o_faena",
    condiciones := [], excepciones := [], remiteA := ["10"] },
  { articulo := "10-bis", inciso := 2, modalidad := .definicion, sujeto := "partes", conducta := "celebrar_contrato_por_obra_o_faena",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "10-bis", inciso := 2, modalidad := .presuncion, sujeto := "partes", conducta := "convertir_contrato_en_indefinido",
    condiciones := ["contratos_obra_sucesivos_misma_obra"], excepciones := [], remiteA := [] },
  { articulo := "10-bis", inciso := 3, modalidad := .definicion, sujeto := "inspeccion_del_trabajo", conducta := "calificar_contrato_por_obra",
    condiciones := ["labores_permanentes"], excepciones := [], remiteA := [] }
]

/-- Art. 11 (deontico). -/
def a_11 : List Norma := [
  { articulo := "11", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "escriturar_modificacion_contrato",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "11", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "actualizar_remuneracion_en_contrato",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 12 (deontico). -/
def a_12 : List Norma := [
  { articulo := "12", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "alterar_naturaleza_o_lugar_servicios",
    condiciones := ["labores_similares", "mismo_lugar_o_ciudad", "sin_menoscabo_trabajador"], excepciones := [], remiteA := [] },
  { articulo := "12", inciso := 2, modalidad := .permiso, sujeto := "empleador", conducta := "alterar_distribucion_jornada",
    condiciones := ["circunstancias_que_afectan_proceso_empresa", "aviso_30_dias"], excepciones := [], remiteA := [] },
  { articulo := "12", inciso := 3, modalidad := .derecho, sujeto := "trabajador", conducta := "reclamar_ante_inspeccion",
    condiciones := [], excepciones := [], remiteA := ["12"] }
]

/-- Art. 13 (definicion). -/
def a_13 : List Norma := [
  { articulo := "13", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_categorias_de_edad",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "13", inciso := 1, modalidad := .permiso, sujeto := "trabajador", conducta := "contratar_libremente",
    condiciones := ["mayor_de_18_anios"], excepciones := [], remiteA := [] },
  { articulo := "13", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "contratar_adolescente_con_edad_para_trabajar",
    condiciones := ["adolescente_15_a_17_anios"], excepciones := [], remiteA := ["14"] },
  { articulo := "13", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "contratar_nino_o_adolescente_sin_edad",
    condiciones := ["menor_de_15_anios"], excepciones := ["16"], remiteA := ["16"] }
]

/-- Art. 14 (deontico). -/
def a_14 : List Norma := [
  { articulo := "14", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_trabajo_adolescente_protegido",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "14", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "contratar_adolescente_con_edad_para_trabajar",
    condiciones := ["trabajo_adolescente_protegido"], excepciones := [], remiteA := [] },
  { articulo := "14", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "obtener_autorizacion_representante_adolescente",
    condiciones := ["adolescente_15_a_17_anios"], excepciones := [], remiteA := [] },
  { articulo := "14", inciso := 3, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "requerir_informe_oficina_local_ninez",
    condiciones := ["autorizacion_otorgada_por_inspector"], excepciones := [], remiteA := [] },
  { articulo := "14", inciso := 4, modalidad := .competencia, sujeto := "tribunal", conducta := "dejar_sin_efecto_autorizacion_adolescente",
    condiciones := ["autorizacion_otorgada_por_inspector"], excepciones := [], remiteA := [] },
  { articulo := "14", inciso := 5, modalidad := .otra, sujeto := "trabajadora", conducta := "obtener_autorizacion_representante_adolescente",
    condiciones := ["mujer_casada_sociedad_conyugal"], excepciones := [], remiteA := ["codigo-civil:150"] },
  { articulo := "14", inciso := 6, modalidad := .otra, sujeto := "trabajador", conducta := "ejercer_acciones_laborales",
    condiciones := ["adolescente_15_a_17_anios"], excepciones := [], remiteA := ["codigo-civil:251"] },
  { articulo := "14", inciso := 7, modalidad := .obligacion, sujeto := "trabajador", conducta := "acreditar_escolaridad",
    condiciones := ["adolescente_15_a_17_anios"], excepciones := [], remiteA := [] },
  { articulo := "14", inciso := 7, modalidad := .obligacion, sujeto := "empleador", conducta := "registrar_contrato_en_direccion_del_trabajo",
    condiciones := ["adolescente_15_a_17_anios"], excepciones := [], remiteA := [] },
  { articulo := "14", inciso := 8, modalidad := .prohibicion, sujeto := "empleador", conducta := "exceder_jornada_maxima",
    condiciones := ["adolescente_15_a_17_anios"], excepciones := [], remiteA := [] },
  { articulo := "14", inciso := 8, modalidad := .prohibicion, sujeto := "empleador", conducta := "exceder_jornada_maxima",
    condiciones := ["adolescente_15_a_17_anios", "anio_escolar"], excepciones := [], remiteA := [] },
  { articulo := "14", inciso := 8, modalidad := .prohibicion, sujeto := "empleador", conducta := "pactar_horas_extraordinarias",
    condiciones := ["adolescente_15_a_17_anios"], excepciones := [], remiteA := [] },
  { articulo := "14", inciso := 9, modalidad := .obligacion, sujeto := "empleador", conducta := "adjuntar_calendario_escolar_al_contrato",
    condiciones := ["adolescente_15_a_17_anios"], excepciones := [], remiteA := [] },
  { articulo := "14", inciso := 10, modalidad := .obligacion, sujeto := "empleador", conducta := "garantizar_seguridad_y_salud",
    condiciones := ["adolescente_15_a_17_anios"], excepciones := [], remiteA := [] },
  { articulo := "14", inciso := 11, modalidad := .obligacion, sujeto := "empleador", conducta := "informar_contratacion_a_oficina_local_ninez",
    condiciones := ["adolescente_15_a_17_anios"], excepciones := [], remiteA := [] }
]

/-- Art. 15 (deontico). -/
def a_15 : List Norma := [
  { articulo := "15", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "asignar_trabajo_peligroso",
    condiciones := ["menor_de_18_anios"], excepciones := [], remiteA := [] },
  { articulo := "15", inciso := 2, modalidad := .definicion, sujeto := "partes", conducta := "definir_trabajo_peligroso",
    condiciones := ["menor_de_18_anios"], excepciones := [], remiteA := ["185"] },
  { articulo := "15", inciso := 3, modalidad := .prohibicion, sujeto := "empleador", conducta := "contratar_menor_en_cabaret_o_expendio_alcohol",
    condiciones := ["menor_de_18_anios"], excepciones := [], remiteA := [] },
  { articulo := "15", inciso := 4, modalidad := .prohibicion, sujeto := "estado", conducta := "autorizar_menor_en_espectaculo_sexual",
    condiciones := ["menor_de_18_anios"], excepciones := [], remiteA := [] },
  { articulo := "15", inciso := 5, modalidad := .obligacion, sujeto := "ministerio", conducta := "dictar_reglamento_trabajo_peligroso",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 15-bis (deontico). -/
def a_15_bis : List Norma := [
  { articulo := "15-bis", inciso := 1, modalidad := .permiso, sujeto := "trabajador", conducta := "actuar_en_espectaculo_vivo",
    condiciones := ["adolescente_15_a_17_anios", "autorizacion_representante_legal", "autorizacion_tribunal_familia"], excepciones := ["cabaret_o_expendio_alcohol"], remiteA := ["14"] },
  { articulo := "15-bis", inciso := 2, modalidad := .sancion, sujeto := "empleador", conducta := "actuar_en_espectaculo_vivo",
    condiciones := ["infraccion_inciso_1"], excepciones := [], remiteA := ["18-bis", "18-quater"] }
]

/-- Art. 16 (deontico). -/
def a_16 : List Norma := [
  { articulo := "16", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "autorizar_contrato_artistico_menor",
    condiciones := ["caso_calificado", "menor_de_15_anios"], excepciones := [], remiteA := ["14"] },
  { articulo := "16", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "proteger_vida_y_salud_menor",
    condiciones := ["menor_de_15_anios"], excepciones := [], remiteA := [] },
  { articulo := "16", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "proveer_traslado_y_alimentacion",
    condiciones := ["menor_de_15_anios"], excepciones := [], remiteA := [] }
]

/-- Art. 17 (deontico). -/
def a_17 : List Norma := [
  { articulo := "17", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "cumplir_obligaciones_contractuales",
    condiciones := ["contratacion_ilegal_de_menor"], excepciones := [], remiteA := [] },
  { articulo := "17", inciso := 1, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "ordenar_cese_relacion_laboral",
    condiciones := ["contratacion_ilegal_de_menor"], excepciones := [], remiteA := [] },
  { articulo := "17", inciso := 2, modalidad := .permiso, sujeto := "otro:cualquier_persona", conducta := "denunciar_infraccion_trabajo_infantil",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 18 (deontico). -/
def a_18 : List Norma := [
  { articulo := "18", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "asignar_trabajo_nocturno",
    condiciones := ["adolescente_15_a_17_anios", "establecimiento_industrial_o_comercial"], excepciones := [], remiteA := [] }
]

/-- Art. 18-bis (computable). -/
def a_18_bis : List Norma := [
  { articulo := "18-bis", inciso := 1, modalidad := .sancion, sujeto := "empleador", conducta := "contratar_adolescente_con_edad_para_trabajar",
    condiciones := ["incumplimiento_requisitos_art_14"], excepciones := [], remiteA := ["14"] },
  { articulo := "18-bis", inciso := 2, modalidad := .otra, sujeto := "inspeccion_del_trabajo", conducta := "graduar_multa",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 18-ter (computable). -/
def a_18_ter : List Norma := [
  { articulo := "18-ter", inciso := 1, modalidad := .sancion, sujeto := "empleador", conducta := "contratar_nino_o_adolescente_sin_edad",
    condiciones := [], excepciones := ["16"], remiteA := ["16"] },
  { articulo := "18-ter", inciso := 2, modalidad := .otra, sujeto := "inspeccion_del_trabajo", conducta := "graduar_multa",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "18-ter", inciso := 3, modalidad := .sancion, sujeto := "empleador", conducta := "contratar_nino_o_adolescente_sin_edad",
    condiciones := ["trabajo_peligroso"], excepciones := [], remiteA := ["15"] }
]

/-- Art. 18-quater (computable). -/
def a_18_quater : List Norma := [
  { articulo := "18-quater", inciso := 1, modalidad := .sancion, sujeto := "empleador", conducta := "asignar_trabajo_peligroso",
    condiciones := ["adolescente_15_a_17_anios"], excepciones := [], remiteA := ["15"] },
  { articulo := "18-quater", inciso := 2, modalidad := .otra, sujeto := "inspeccion_del_trabajo", conducta := "graduar_multa",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 18-quinquies (computable). -/
def a_18_quinquies : List Norma := [
  { articulo := "18-quinquies", inciso := 1, modalidad := .sancion, sujeto := "empleador", conducta := "contratar_nino_o_adolescente_sin_edad",
    condiciones := ["mas_de_tres_sanciones_previas"], excepciones := [], remiteA := ["18-bis", "18-ter", "18-quater"] },
  { articulo := "18-quinquies", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "contratar_adolescente_con_edad_para_trabajar",
    condiciones := ["reincidencia_18_ter_o_18_quater_en_cinco_anios"], excepciones := [], remiteA := ["18-ter", "18-quater"] },
  { articulo := "18-quinquies", inciso := 2, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "publicar_registro_empresas_infractoras",
    condiciones := [], excepciones := [], remiteA := ["18-ter", "18-quater"] }
]

/-- Art. 19 (computable). -/
def a_19 : List Norma := [
  { articulo := "19", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "contratar_trabajadores_chilenos",
    condiciones := [], excepciones := ["empleador_hasta_25_trabajadores"], remiteA := [] },
  { articulo := "19", inciso := 2, modalidad := .otra, sujeto := "empleador", conducta := "contratar_trabajadores_chilenos",
    condiciones := ["empleador_hasta_25_trabajadores"], excepciones := [], remiteA := [] }
]

/-- Art. 20 (computable). -/
def a_20 : List Norma := [
  { articulo := "20", inciso := 1, modalidad := .definicion, sujeto := "empleador", conducta := "computar_proporcion_trabajadores_chilenos",
    condiciones := [], excepciones := [], remiteA := ["19"] },
  { articulo := "20", inciso := 1, modalidad := .presuncion, sujeto := "trabajador", conducta := "considerar_extranjero_como_chileno",
    condiciones := ["conyuge_conviviente_o_hijos_chilenos"], excepciones := [], remiteA := ["19"] }
]

/-- Art. 21 (definicion). -/
def a_21 : List Norma := [
  { articulo := "21", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_jornada_de_trabajo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "21", inciso := 2, modalidad := .definicion, sujeto := "partes", conducta := "definir_jornada_de_trabajo",
    condiciones := ["trabajador_a_disposicion_sin_labor_por_causa_no_imputable"], excepciones := [], remiteA := [] }
]

/-- Art. 22 (computable). -/
def a_22 : List Norma := [
  { articulo := "22", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "exceder_jornada_maxima",
    condiciones := [], excepciones := ["22-bis"], remiteA := [] },
  { articulo := "22", inciso := 2, modalidad := .otra, sujeto := "trabajador", conducta := "exceder_jornada_maxima",
    condiciones := ["gerente_o_sin_fiscalizacion_superior_inmediata"], excepciones := [], remiteA := [] },
  { articulo := "22", inciso := 2, modalidad := .competencia, sujeto := "inspeccion_del_trabajo", conducta := "calificar_exclusion_de_jornada",
    condiciones := ["controversia_entre_partes"], excepciones := [], remiteA := [] },
  { articulo := "22", inciso := 3, modalidad := .otra, sujeto := "trabajador", conducta := "exceder_jornada_maxima",
    condiciones := ["trabajador_nave_pesquera"], excepciones := [], remiteA := [] },
  { articulo := "22", inciso := 4, modalidad := .otra, sujeto := "otro:entidad_deportiva", conducta := "organizar_jornada_deportistas",
    condiciones := ["deportista_profesional"], excepciones := [], remiteA := [] }
]

/-- Art. 22-bis (computable). -/
def a_22_bis : List Norma := [
  { articulo := "22-bis", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "pactar_jornada_promedio_semanal",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "22-bis", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "exceder_jornada_maxima",
    condiciones := ["jornada_promedio_semanal"], excepciones := [], remiteA := [] },
  { articulo := "22-bis", inciso := 2, modalidad := .obligacion, sujeto := "partes", conducta := "fijar_calendario_distribucion_jornada",
    condiciones := ["jornada_promedio_semanal"], excepciones := [], remiteA := [] },
  { articulo := "22-bis", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "comunicar_alternativa_de_jornada",
    condiciones := ["jornada_promedio_semanal"], excepciones := [], remiteA := [] },
  { articulo := "22-bis", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "obtener_acuerdo_sindicato",
    condiciones := ["trabajador_sindicalizado", "jornada_promedio_semanal"], excepciones := [], remiteA := [] },
  { articulo := "22-bis", inciso := 4, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_horas_excedentes_promedio",
    condiciones := ["termino_relacion_laboral", "horas_sobre_promedio"], excepciones := [], remiteA := [] },
  { articulo := "22-bis", inciso := 5, modalidad := .permiso, sujeto := "sindicato", conducta := "pactar_jornada_promedio_semanal",
    condiciones := ["negociacion_colectiva_o_pacto_sindical", "trabajador_afiliado"], excepciones := [], remiteA := [] }
]

/-- Art. 23 (computable). -/
def a_23 : List Norma := [
  { articulo := "23", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_descanso",
    condiciones := ["trabajador_nave_pesquera"], excepciones := [], remiteA := ["22"] },
  { articulo := "23", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_descanso_en_tierra",
    condiciones := ["trabajador_nave_pesquera", "necesidades_faena_lo_permiten"], excepciones := [], remiteA := [] },
  { articulo := "23", inciso := 3, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_descanso_previo_al_zarpe",
    condiciones := ["trabajador_nave_pesquera", "navegacion_hasta_12_dias"], excepciones := [], remiteA := [] },
  { articulo := "23", inciso := 4, modalidad := .derecho, sujeto := "trabajador", conducta := "elegir_lugar_descanso_previo_al_zarpe",
    condiciones := ["trabajador_nave_pesquera", "navegacion_mas_de_12_dias"], excepciones := [], remiteA := [] },
  { articulo := "23", inciso := 5, modalidad := .permiso, sujeto := "partes", conducta := "modificar_descanso_previo_al_zarpe",
    condiciones := ["acuerdo_armador_y_sindicatos"], excepciones := [], remiteA := [] },
  { articulo := "23", inciso := 6, modalidad := .prohibicion, sujeto := "partes", conducta := "modificar_descanso_previo_al_zarpe",
    condiciones := ["puerto_base"], excepciones := [], remiteA := [] },
  { articulo := "23", inciso := 6, modalidad := .prohibicion, sujeto := "partes", conducta := "modificar_descanso_previo_al_zarpe",
    condiciones := ["puerto_secundario"], excepciones := [], remiteA := [] },
  { articulo := "23", inciso := 6, modalidad := .obligacion, sujeto := "partes", conducta := "remitir_acuerdo_a_inspeccion",
    condiciones := ["acuerdo_armador_y_sindicatos"], excepciones := [], remiteA := [] },
  { articulo := "23", inciso := 7, modalidad := .definicion, sujeto := "partes", conducta := "definir_inicio_zarpe",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "23", inciso := 8, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_descanso",
    condiciones := ["trabajador_nave_pesquera", "navegacion_mas_de_12_dias"], excepciones := [], remiteA := [] }
]

/-- Art. 23-bis (computable). -/
def a_23_bis : List Norma := [
  { articulo := "23-bis", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "cobrar_preferentemente_con_seguro",
    condiciones := ["naufragio_nave_asegurada"], excepciones := [], remiteA := [] },
  { articulo := "23-bis", inciso := 2, modalidad := .otra, sujeto := "trabajador", conducta := "cobrar_preferentemente_con_seguro",
    condiciones := ["desahucio_o_indemnizacion"], excepciones := [], remiteA := ["61"] },
  { articulo := "23-bis", inciso := 3, modalidad := .derecho, sujeto := "trabajador", conducta := "percibir_gratificacion_por_salvamento",
    condiciones := ["trabajo_post_naufragio"], excepciones := [], remiteA := [] }
]

/-- Art. 24 (computable). -/
def a_24 : List Norma := [
  { articulo := "24", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "extender_jornada_ordinaria",
    condiciones := ["dependiente_del_comercio", "periodo_previo_navidad"], excepciones := [], remiteA := [] },
  { articulo := "24", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_horas_extraordinarias",
    condiciones := ["dependiente_del_comercio", "horas_sobre_maximo"], excepciones := [], remiteA := ["22"] },
  { articulo := "24", inciso := 2, modalidad := .prohibicion, sujeto := "partes", conducta := "pactar_horas_extraordinarias",
    condiciones := ["extension_jornada_navidad"], excepciones := [], remiteA := [] },
  { articulo := "24", inciso := 3, modalidad := .prohibicion, sujeto := "empleador", conducta := "extender_jornada_ordinaria",
    condiciones := ["dependiente_del_comercio", "despues_de_23_horas"], excepciones := [], remiteA := [] },
  { articulo := "24", inciso := 4, modalidad := .sancion, sujeto := "empleador", conducta := "extender_jornada_ordinaria",
    condiciones := ["infraccion_articulo_24"], excepciones := [], remiteA := [] }
]

/-- Art. 25 (computable). -/
def a_25 : List Norma := [
  { articulo := "25", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "exceder_jornada_maxima",
    condiciones := ["chofer_locomocion_interurbana"], excepciones := [], remiteA := [] },
  { articulo := "25", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_descanso",
    condiciones := ["chofer_locomocion_interurbana"], excepciones := [], remiteA := [] },
  { articulo := "25", inciso := 3, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_descanso_en_tierra",
    condiciones := ["chofer_locomocion_interurbana", "jornada_ruta_8_horas_o_mas"], excepciones := [], remiteA := [] },
  { articulo := "25", inciso := 4, modalidad := .prohibicion, sujeto := "trabajador", conducta := "conducir_horas_continuas",
    condiciones := ["chofer_locomocion_interurbana"], excepciones := [], remiteA := [] },
  { articulo := "25", inciso := 5, modalidad := .obligacion, sujeto := "empleador", conducta := "proveer_litera",
    condiciones := ["descanso_a_bordo"], excepciones := [], remiteA := [] }
]

/-- Art. 25-bis (computable). -/
def a_25_bis : List Norma := [
  { articulo := "25-bis", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "exceder_jornada_maxima",
    condiciones := ["chofer_carga_interurbana"], excepciones := [], remiteA := [] },
  { articulo := "25-bis", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_tiempos_de_espera",
    condiciones := ["chofer_carga_interurbana"], excepciones := [], remiteA := [] },
  { articulo := "25-bis", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_descanso",
    condiciones := ["chofer_carga_interurbana"], excepciones := [], remiteA := [] },
  { articulo := "25-bis", inciso := 3, modalidad := .prohibicion, sujeto := "trabajador", conducta := "conducir_horas_continuas",
    condiciones := ["chofer_carga_interurbana"], excepciones := [], remiteA := [] },
  { articulo := "25-bis", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "proveer_litera",
    condiciones := ["descanso_a_bordo"], excepciones := [], remiteA := [] }
]

/-- Art. 25-ter (computable). -/
def a_25_ter : List Norma := [
  { articulo := "25-ter", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "exceder_jornada_maxima",
    condiciones := ["tripulacion_ferrocarril"], excepciones := [], remiteA := [] },
  { articulo := "25-ter", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_horas_extraordinarias",
    condiciones := ["tripulacion_ferrocarril", "contingencia_imprevista"], excepciones := [], remiteA := ["32"] },
  { articulo := "25-ter", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "proveer_tripulacion_de_relevo",
    condiciones := ["tripulacion_ferrocarril", "demora_sobre_11_horas"], excepciones := [], remiteA := [] },
  { articulo := "25-ter", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "entregar_programacion_mensual",
    condiciones := ["tripulacion_ferrocarril"], excepciones := [], remiteA := [] },
  { articulo := "25-ter", inciso := 4, modalidad := .prohibicion, sujeto := "trabajador", conducta := "conducir_horas_continuas",
    condiciones := ["maquinista_tren_pasajeros"], excepciones := [], remiteA := [] },
  { articulo := "25-ter", inciso := 5, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_descanso",
    condiciones := ["tripulacion_ferrocarril"], excepciones := [], remiteA := [] },
  { articulo := "25-ter", inciso := 6, modalidad := .permiso, sujeto := "partes", conducta := "programar_turnos_de_llamado",
    condiciones := ["tripulacion_ferrocarril"], excepciones := [], remiteA := ["38"] }
]

/-- Art. 26 (computable). -/
def a_26 : List Norma := [
  { articulo := "26", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "exceder_jornada_maxima",
    condiciones := ["transporte_urbano_colectivo", "jornada_por_turnos"], excepciones := [], remiteA := [] },
  { articulo := "26", inciso := 1, modalidad := .prohibicion, sujeto := "trabajador", conducta := "conducir_horas_continuas",
    condiciones := ["transporte_urbano_colectivo"], excepciones := [], remiteA := [] }
]

/-- Art. 26-bis (computable). -/
def a_26_bis : List Norma := [
  { articulo := "26-bis", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "pactar_jornada_mensual",
    condiciones := ["transporte_rural_colectivo"], excepciones := [], remiteA := ["26"] },
  { articulo := "26-bis", inciso := 1, modalidad := .prohibicion, sujeto := "trabajador", conducta := "conducir_horas_continuas",
    condiciones := ["transporte_rural_colectivo"], excepciones := [], remiteA := [] },
  { articulo := "26-bis", inciso := 2, modalidad := .definicion, sujeto := "ministerio", conducta := "definir_transporte_rural_colectivo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 27 (deontico). -/
def a_27 : List Norma := [
  { articulo := "27", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "anticipar_o_retrasar_ingreso",
    condiciones := ["padre_o_madre_de_menor_de_12_anios"], excepciones := [], remiteA := [] },
  { articulo := "27", inciso := 2, modalidad := .obligacion, sujeto := "trabajador", conducta := "acreditar_filiacion_o_cuidado_personal",
    condiciones := ["padre_o_madre_de_menor_de_12_anios"], excepciones := [], remiteA := [] },
  { articulo := "27", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "negar_banda_horaria",
    condiciones := ["padre_o_madre_de_menor_de_12_anios"], excepciones := ["horario_empresa_incompatible", "funcion_requiere_hora_fija"], remiteA := [] },
  { articulo := "27", inciso := 3, modalidad := .permiso, sujeto := "trabajador", conducta := "anticipar_o_retrasar_ingreso",
    condiciones := ["ambos_padres_trabajadores", "eleccion_de_la_madre"], excepciones := [], remiteA := [] },
  { articulo := "27", inciso := 4, modalidad := .competencia, sujeto := "inspeccion_del_trabajo", conducta := "calificar_excepcion_banda_horaria",
    condiciones := ["controversia_entre_partes"], excepciones := [], remiteA := [] }
]

/-- Art. 28 (computable). -/
def a_28 : List Norma := [
  { articulo := "28", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "distribuir_jornada_semanal",
    condiciones := ["mas_de_6_o_menos_de_5_dias"], excepciones := [], remiteA := ["22"] },
  { articulo := "28", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "exceder_jornada_maxima",
    condiciones := ["jornada_diaria"], excepciones := ["38"], remiteA := ["38"] }
]

/-- Art. 29 (deontico). -/
def a_29 : List Norma := [
  { articulo := "29", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "exceder_jornada_ordinaria",
    condiciones := ["fuerza_mayor_o_caso_fortuito", "reparacion_impostergable"], excepciones := [], remiteA := [] },
  { articulo := "29", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_horas_extraordinarias",
    condiciones := ["exceso_por_fuerza_mayor"], excepciones := [], remiteA := [] }
]

/-- Art. 30 (definicion). -/
def a_30 : List Norma := [
  { articulo := "30", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_jornada_extraordinaria",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 31 (computable). -/
def a_31 : List Norma := [
  { articulo := "31", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "pactar_horas_extraordinarias",
    condiciones := ["faena_no_perjudicial_para_salud"], excepciones := [], remiteA := ["32"] },
  { articulo := "31", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "exceder_jornada_maxima",
    condiciones := ["jornada_promedio_semanal", "suma_ordinaria_y_extraordinaria"], excepciones := [], remiteA := ["22-bis"] },
  { articulo := "31", inciso := 2, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "prohibir_horas_extraordinarias",
    condiciones := ["faena_perjudicial_para_salud"], excepciones := [], remiteA := [] }
]

/-- Art. 32 (computable). -/
def a_32 : List Norma := [
  { articulo := "32", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "pactar_horas_extraordinarias",
    condiciones := ["necesidad_temporal_empresa"], excepciones := [], remiteA := [] },
  { articulo := "32", inciso := 2, modalidad := .presuncion, sujeto := "empleador", conducta := "pagar_horas_extraordinarias",
    condiciones := ["exceso_con_conocimiento_empleador", "sin_pacto_escrito"], excepciones := [], remiteA := [] },
  { articulo := "32", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_horas_extraordinarias",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "32", inciso := 3, modalidad := .otra, sujeto := "empleador", conducta := "calcular_base_horas_extraordinarias",
    condiciones := ["sueldo_inferior_a_ingreso_minimo_o_inexistente"], excepciones := [], remiteA := [] },
  { articulo := "32", inciso := 4, modalidad := .permiso, sujeto := "partes", conducta := "compensar_horas_extraordinarias_con_feriado",
    condiciones := ["pacto_escrito"], excepciones := [], remiteA := [] },
  { articulo := "32", inciso := 4, modalidad := .obligacion, sujeto := "trabajador", conducta := "avisar_uso_feriado_compensatorio",
    condiciones := ["compensacion_con_feriado"], excepciones := [], remiteA := [] },
  { articulo := "32", inciso := 4, modalidad := .otra, sujeto := "empleador", conducta := "compensar_dias_pendientes_al_termino",
    condiciones := ["termino_relacion_laboral", "dias_compensatorios_pendientes"], excepciones := [], remiteA := ["73"] },
  { articulo := "32", inciso := 5, modalidad := .definicion, sujeto := "partes", conducta := "definir_jornada_extraordinaria",
    condiciones := ["compensacion_de_permiso_solicitada_por_trabajador"], excepciones := [], remiteA := [] }
]

/-- Art. 33 (deontico). -/
def a_33 : List Norma := [
  { articulo := "33", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "llevar_registro_asistencia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "33", inciso := 2, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "regular_sistemas_electronicos_asistencia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "33", inciso := 3, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "aprobar_sistema_electronico_asistencia",
    condiciones := ["peticion_de_parte"], excepciones := [], remiteA := [] }
]

/-- Art. 34 (deontico). -/
def a_34 : List Norma := [
  { articulo := "34", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_tiempo_colacion",
    condiciones := [], excepciones := ["trabajo_proceso_continuo"], remiteA := [] },
  { articulo := "34", inciso := 2, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "calificar_proceso_continuo",
    condiciones := ["duda_sobre_excepcion"], excepciones := [], remiteA := ["31"] }
]

/-- Art. 34-bis (computable). -/
def a_34_bis : List Norma := [
  { articulo := "34-bis", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "pactar_interrupcion_jornada",
    condiciones := ["restaurante_hotel_o_club", "atencion_directa_publico"], excepciones := [], remiteA := ["22", "28", "34"] },
  { articulo := "34-bis", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "requerir_servicios_durante_interrupcion",
    condiciones := ["interrupcion_pactada"], excepciones := [], remiteA := [] },
  { articulo := "34-bis", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "remunerar_interrupcion_jornada",
    condiciones := ["interrupcion_sobre_media_hora"], excepciones := [], remiteA := [] },
  { articulo := "34-bis", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "costear_transporte_trabajador",
    condiciones := ["interrupcion_pactada"], excepciones := [], remiteA := [] },
  { articulo := "34-bis", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "remitir_pacto_a_direccion_del_trabajo",
    condiciones := ["interrupcion_pactada"], excepciones := [], remiteA := [] },
  { articulo := "34-bis", inciso := 4, modalidad := .permiso, sujeto := "partes", conducta := "pactar_interrupcion_jornada",
    condiciones := ["trabajador_dificil_reemplazo"], excepciones := [], remiteA := [] },
  { articulo := "34-bis", inciso := 5, modalidad := .obligacion, sujeto := "empleador", conducta := "celebrar_pacto_con_sindicato",
    condiciones := ["interrupcion_pactada"], excepciones := [], remiteA := [] },
  { articulo := "34-bis", inciso := 5, modalidad := .obligacion, sujeto := "empleador", conducta := "obtener_consentimiento_escrito_trabajador",
    condiciones := ["trabajador_no_sindicalizado"], excepciones := [], remiteA := [] },
  { articulo := "34-bis", inciso := 6, modalidad := .prohibicion, sujeto := "partes", conducta := "pactar_interrupcion_jornada",
    condiciones := ["banda_horaria_art_27"], excepciones := [], remiteA := ["27"] },
  { articulo := "34-bis", inciso := 7, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_cobertura_seguro_accidentes",
    condiciones := ["interrupcion_pactada"], excepciones := [], remiteA := ["209"] },
  { articulo := "34-bis", inciso := 8, modalidad := .otra, sujeto := "partes", conducta := "reducir_jornada_gradualmente",
    condiciones := [], excepciones := [], remiteA := ["ley-21561"] }
]

/-- Art. 35 (deontico). -/
def a_35 : List Norma := [
  { articulo := "35", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_descanso_dominical_y_festivo",
    condiciones := [], excepciones := ["actividad_autorizada_para_trabajar_en_festivo"], remiteA := [] },
  { articulo := "35", inciso := 2, modalidad := .otra, sujeto := "estado", conducta := "declarar_feriado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 35-bis (deontico). -/
def a_35_bis : List Norma := [
  { articulo := "35-bis", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "pactar_descanso_dia_interferiado",
    condiciones := ["dia_habil_entre_feriados"], excepciones := [], remiteA := [] },
  { articulo := "35-bis", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_jornada_extraordinaria",
    condiciones := ["compensacion_dia_interferiado"], excepciones := [], remiteA := [] },
  { articulo := "35-bis", inciso := 2, modalidad := .obligacion, sujeto := "partes", conducta := "escriturar_pacto_interferiado",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "35-bis", inciso := 2, modalidad := .prohibicion, sujeto := "partes", conducta := "compensar_horas_en_domingo",
    condiciones := ["empresa_no_exceptuada_descanso_dominical"], excepciones := [], remiteA := [] }
]

/-- Art. 35-ter (definicion). -/
def a_35_ter : List Norma := [
  { articulo := "35-ter", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "declarar_feriado",
    condiciones := ["fiestas_patrias_martes_miercoles_o_miercoles_jueves"], excepciones := [], remiteA := [] }
]

/-- Art. 36 (computable). -/
def a_36 : List Norma := [
  { articulo := "36", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_periodo_descanso_dominical",
    condiciones := [], excepciones := ["rotacion_de_turnos"], remiteA := ["35"] },
  { articulo := "36", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "extender_jornada_vispera_descanso",
    condiciones := ["hotel_restaurante_bar_o_similar"], excepciones := ["caso_justificado"], remiteA := [] },
  { articulo := "36", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_recargo_extension_vispera_descanso",
    condiciones := ["caso_justificado", "hotel_restaurante_bar_o_similar"], excepciones := [], remiteA := [] },
  { articulo := "36", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_descanso",
    condiciones := ["hotel_restaurante_bar_o_similar", "dia_de_descanso"], excepciones := [], remiteA := [] }
]

/-- Art. 37 (deontico). -/
def a_37 : List Norma := [
  { articulo := "37", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "distribuir_jornada_en_domingo_o_festivo",
    condiciones := ["empresa_no_exceptuada_descanso_dominical"], excepciones := ["fuerza_mayor"], remiteA := [] },
  { articulo := "37", inciso := 2, modalidad := .sancion, sujeto := "empleador", conducta := "distribuir_jornada_en_domingo_o_festivo",
    condiciones := ["no_hubo_fuerza_mayor"], excepciones := [], remiteA := ["506"] }
]

/-- Art. 38 (computable). -/
def a_38 : List Norma := [
  { articulo := "38", inciso := 1, modalidad := .otra, sujeto := "empleador", conducta := "distribuir_jornada_en_domingo_o_festivo",
    condiciones := ["reparacion_fuerza_mayor", "proceso_continuo", "faena_de_temporada", "trabajo_impostergable", "nave", "faena_portuaria", "comercio_atencion_publico", "deportista_profesional", "plataforma_digital"], excepciones := [], remiteA := ["ley-18700:169", "ley-18695:106", "152-quater-p"] },
  { articulo := "38", inciso := 1, modalidad := .otra, sujeto := "trabajador", conducta := "gozar_descanso_dominical_y_festivo",
    condiciones := ["centro_comercial_misma_razon_social", "feriado_electoral"], excepciones := [], remiteA := [] },
  { articulo := "38", inciso := 2, modalidad := .permiso, sujeto := "empleador", conducta := "distribuir_jornada_en_domingo_o_festivo",
    condiciones := ["empresa_exceptuada_descanso_dominical"], excepciones := [], remiteA := [] },
  { articulo := "38", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_horas_extraordinarias",
    condiciones := ["empresa_exceptuada_descanso_dominical", "exceso_jornada_semanal"], excepciones := [], remiteA := [] },
  { articulo := "38", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_recargo_dominical",
    condiciones := ["comercio_atencion_publico"], excepciones := [], remiteA := [] },
  { articulo := "38", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_descanso_compensatorio",
    condiciones := ["empresa_exceptuada_descanso_dominical"], excepciones := [], remiteA := ["36"] },
  { articulo := "38", inciso := 4, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_descanso_en_domingo",
    condiciones := ["proceso_continuo_o_comercio_atencion_publico"], excepciones := ["contrato_hasta_30_dias", "jornada_hasta_20_horas", "contrato_solo_fin_de_semana"], remiteA := [] }
]

/-- Art. 38-bis (computable). -/
def a_38_bis : List Norma := [
  { articulo := "38-bis", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_descanso_en_domingo_adicional",
    condiciones := ["comercio_atencion_publico"], excepciones := [], remiteA := ["38"] },
  { articulo := "38-bis", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "reemplazar_domingo_por_sabado",
    condiciones := ["acuerdo_escrito_o_sindicato"], excepciones := [], remiteA := [] },
  { articulo := "38-bis", inciso := 1, modalidad := .prohibicion, sujeto := "partes", conducta := "compensar_en_dinero_descanso_dominical",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "38-bis", inciso := 2, modalidad := .otra, sujeto := "trabajador", conducta := "gozar_descanso_en_domingo_adicional",
    condiciones := ["contrato_hasta_30_dias", "jornada_hasta_20_horas", "contrato_solo_fin_de_semana"], excepciones := [], remiteA := [] }
]

/-- Art. 38-ter (deontico). -/
def a_38_ter : List Norma := [
  { articulo := "38-ter", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "hacer_coincidir_descanso_con_feriado_irrenunciable",
    condiciones := ["comercio_atencion_publico"], excepciones := [], remiteA := ["38", "ley-19973"] }
]

/-- Art. 39 (computable). -/
def a_39 : List Norma := [
  { articulo := "39", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "pactar_jornada_bisemanal",
    condiciones := ["lugar_apartado_centros_urbanos"], excepciones := [], remiteA := [] },
  { articulo := "39", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_descanso_compensatorio",
    condiciones := ["jornada_bisemanal"], excepciones := [], remiteA := [] }
]

/-- Art. 40 (deontico). -/
def a_40 : List Norma := [
  { articulo := "40", inciso := 1, modalidad := .permiso, sujeto := "otro:inspector_municipal_y_carabineros", conducta := "denunciar_infraccion_jornada",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 40-bis (definicion). -/
def a_40_bis : List Norma := [
  { articulo := "40-bis", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "celebrar_contrato_tiempo_parcial",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 40-bis-a (computable). -/
def a_40_bis_a : List Norma := [
  { articulo := "40-bis-a", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "pactar_horas_extraordinarias",
    condiciones := ["contrato_tiempo_parcial"], excepciones := [], remiteA := [] },
  { articulo := "40-bis-a", inciso := 2, modalidad := .otra, sujeto := "empleador", conducta := "calcular_base_horas_extraordinarias",
    condiciones := ["contrato_tiempo_parcial"], excepciones := [], remiteA := [] },
  { articulo := "40-bis-a", inciso := 3, modalidad := .prohibicion, sujeto := "empleador", conducta := "exceder_jornada_maxima",
    condiciones := ["contrato_tiempo_parcial", "jornada_diaria"], excepciones := [], remiteA := [] }
]

/-- Art. 40-bis-b (deontico). -/
def a_40_bis_b : List Norma := [
  { articulo := "40-bis-b", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_derechos_trabajador_tiempo_completo",
    condiciones := ["contrato_tiempo_parcial"], excepciones := [], remiteA := [] },
  { articulo := "40-bis-b", inciso := 2, modalidad := .permiso, sujeto := "empleador", conducta := "reducir_tope_gratificacion_proporcionalmente",
    condiciones := ["contrato_tiempo_parcial"], excepciones := [], remiteA := ["50"] }
]

/-- Art. 40-bis-c (deontico). -/
def a_40_bis_c : List Norma := [
  { articulo := "40-bis-c", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "pactar_alternativas_distribucion_jornada",
    condiciones := ["contrato_tiempo_parcial"], excepciones := [], remiteA := [] },
  { articulo := "40-bis-c", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "elegir_alternativa_de_jornada",
    condiciones := ["alternativas_pactadas"], excepciones := [], remiteA := [] }
]

/-- Art. 40-bis-d (computable). -/
def a_40_bis_d : List Norma := [
  { articulo := "40-bis-d", inciso := 1, modalidad := .definicion, sujeto := "empleador", conducta := "calcular_ultima_remuneracion_indemnizacion",
    condiciones := ["contrato_tiempo_parcial"], excepciones := ["indemnizacion_art_163_mayor"], remiteA := ["163"] }
]

/-- Art. 40-bis-e (deontico). -/
def a_40_bis_e : List Norma := [
  { articulo := "40-bis-e", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "pactar_jornada_parcial_estudiante",
    condiciones := ["estudiante_trabajador"], excepciones := [], remiteA := [] },
  { articulo := "40-bis-e", inciso := 2, modalidad := .definicion, sujeto := "partes", conducta := "definir_estudiante_trabajador",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "40-bis-e", inciso := 3, modalidad := .obligacion, sujeto := "trabajador", conducta := "acreditar_escolaridad",
    condiciones := ["estudiante_trabajador"], excepciones := [], remiteA := ["9"] },
  { articulo := "40-bis-e", inciso := 3, modalidad := .obligacion, sujeto := "otro:institucion_educacional", conducta := "emitir_certificado_alumno_regular",
    condiciones := ["estudiante_trabajador"], excepciones := [], remiteA := [] },
  { articulo := "40-bis-e", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "llevar_registro_estudiantes_trabajadores",
    condiciones := ["estudiante_trabajador"], excepciones := [], remiteA := [] },
  { articulo := "40-bis-e", inciso := 4, modalidad := .otra, sujeto := "trabajador", conducta := "regirse_por_codigo_del_trabajo",
    condiciones := ["estudiante_pierde_requisitos"], excepciones := [], remiteA := [] },
  { articulo := "40-bis-e", inciso := 4, modalidad := .obligacion, sujeto := "trabajador", conducta := "informar_cambio_calidad_estudiante",
    condiciones := ["estudiante_trabajador"], excepciones := [], remiteA := [] }
]

/-- Art. 41 (definicion). -/
def a_41 : List Norma := [
  { articulo := "41", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_remuneracion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "41", inciso := 2, modalidad := .definicion, sujeto := "partes", conducta := "definir_remuneracion",
    condiciones := ["asignaciones_no_remuneracionales"], excepciones := [], remiteA := ["163"] }
]

/-- Art. 42 (definicion). -/
def a_42 : List Norma := [
  { articulo := "42", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_remuneracion",
    condiciones := [], excepciones := [], remiteA := ["10"] },
  { articulo := "42", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "pagar_sueldo_inferior_al_minimo",
    condiciones := [], excepciones := ["trabajador_excluido_de_jornada"], remiteA := ["10"] },
  { articulo := "42", inciso := 1, modalidad := .presuncion, sujeto := "trabajador", conducta := "estar_afecto_a_jornada",
    condiciones := ["registro_de_asistencia_o_descuento_por_atrasos"], excepciones := [], remiteA := ["22"] },
  { articulo := "42", inciso := 1, modalidad := .presuncion, sujeto := "trabajador", conducta := "estar_afecto_a_jornada",
    condiciones := ["supervision_funcional_directa"], excepciones := ["solo_entrega_resultados"], remiteA := [] }
]

/-- Art. 43 (deontico). -/
def a_43 : List Norma := [
  { articulo := "43", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "aplicar_reajuste_legal",
    condiciones := ["remuneracion_pactada_colectivamente"], excepciones := [], remiteA := [] }
]

/-- Art. 44 (computable). -/
def a_44 : List Norma := [
  { articulo := "44", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "fijar_forma_remuneracion",
    condiciones := [], excepciones := [], remiteA := ["42"] },
  { articulo := "44", inciso := 2, modalidad := .prohibicion, sujeto := "partes", conducta := "fijar_forma_remuneracion",
    condiciones := ["unidad_de_tiempo_mayor_a_un_mes"], excepciones := [], remiteA := [] },
  { articulo := "44", inciso := 3, modalidad := .prohibicion, sujeto := "empleador", conducta := "pagar_sueldo_inferior_al_minimo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "44", inciso := 4, modalidad := .presuncion, sujeto := "partes", conducta := "incluir_feriado_en_remuneracion",
    condiciones := ["contrato_hasta_30_dias"], excepciones := [], remiteA := [] },
  { articulo := "44", inciso := 5, modalidad := .otra, sujeto := "partes", conducta := "incluir_feriado_en_remuneracion",
    condiciones := ["prorrogas_exceden_60_dias"], excepciones := [], remiteA := [] }
]

/-- Art. 45 (computable). -/
def a_45 : List Norma := [
  { articulo := "45", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "percibir_remuneracion_domingos_y_festivos",
    condiciones := ["remunerado_por_dia_o_con_variable"], excepciones := [], remiteA := [] },
  { articulo := "45", inciso := 2, modalidad := .otra, sujeto := "empleador", conducta := "calcular_semana_corrida",
    condiciones := ["remuneracion_accesoria_o_extraordinaria"], excepciones := [], remiteA := [] },
  { articulo := "45", inciso := 3, modalidad := .otra, sujeto := "empleador", conducta := "calcular_base_horas_extraordinarias",
    condiciones := ["remunerado_por_dia_o_con_variable"], excepciones := [], remiteA := ["32"] },
  { articulo := "45", inciso := 3, modalidad := .nulidad, sujeto := "partes", conducta := "pactar_contra_semana_corrida",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "45", inciso := 4, modalidad := .otra, sujeto := "empleador", conducta := "calcular_semana_corrida",
    condiciones := ["trabajador_exceptuado_descanso_dominical"], excepciones := [], remiteA := ["35"] }
]

/-- Art. 46 (computable). -/
def a_46 : List Norma := [
  { articulo := "46", inciso := 1, modalidad := .prohibicion, sujeto := "partes", conducta := "pactar_gratificacion_inferior_a_legal",
    condiciones := ["sistema_convencional_gratificaciones"], excepciones := [], remiteA := [] }
]

/-- Art. 47 (computable). -/
def a_47 : List Norma := [
  { articulo := "47", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_gratificacion",
    condiciones := ["empresa_con_fines_de_lucro_y_contabilidad", "obtiene_utilidades"], excepciones := ["50"], remiteA := ["50"] },
  { articulo := "47", inciso := 1, modalidad := .otra, sujeto := "empleador", conducta := "distribuir_gratificacion_proporcionalmente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 48 (computable). -/
def a_48 : List Norma := [
  { articulo := "48", inciso := 1, modalidad := .definicion, sujeto := "otro:servicio_impuestos_internos", conducta := "determinar_utilidad_liquida",
    condiciones := [], excepciones := [], remiteA := ["ley-824:31"] },
  { articulo := "48", inciso := 2, modalidad := .obligacion, sujeto := "otro:servicio_impuestos_internos", conducta := "determinar_utilidad_liquida",
    condiciones := ["empleador_exento_impuesto_renta"], excepciones := [], remiteA := [] },
  { articulo := "48", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_gratificacion",
    condiciones := ["liquidacion_definitiva_pendiente"], excepciones := [], remiteA := [] }
]

/-- Art. 49 (deontico). -/
def a_49 : List Norma := [
  { articulo := "49", inciso := 1, modalidad := .obligacion, sujeto := "otro:servicio_impuestos_internos", conducta := "certificar_utilidad_liquida",
    condiciones := ["solicitud_empleador_sindicato_o_tribunal"], excepciones := [], remiteA := [] }
]

/-- Art. 50 (computable). -/
def a_50 : List Norma := [
  { articulo := "50", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "pagar_gratificacion",
    condiciones := ["pago_25_porcentaje_remuneraciones"], excepciones := [], remiteA := ["47"] },
  { articulo := "50", inciso := 1, modalidad := .otra, sujeto := "empleador", conducta := "pagar_gratificacion",
    condiciones := ["pago_25_porcentaje_remuneraciones"], excepciones := [], remiteA := [] }
]

/-- Art. 51 (computable). -/
def a_51 : List Norma := [
  { articulo := "51", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "deducir_de_gratificacion",
    condiciones := ["remuneracion_imputada_a_utilidades"], excepciones := [], remiteA := [] }
]

/-- Art. 52 (computable). -/
def a_52 : List Norma := [
  { articulo := "52", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "percibir_gratificacion_proporcional",
    condiciones := ["menos_de_un_anio_servicio"], excepciones := [], remiteA := [] }
]

/-- Art. 53 (deontico). -/
def a_53 : List Norma := [
  { articulo := "53", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_gastos_de_traslado",
    condiciones := ["cambio_de_residencia_por_contratacion"], excepciones := ["termino_por_culpa_o_voluntad_trabajador"], remiteA := [] }
]

/-- Art. 54 (deontico). -/
def a_54 : List Norma := [
  { articulo := "54", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_remuneracion_en_moneda_legal",
    condiciones := [], excepciones := ["trabajador_agricola"], remiteA := ["10"] },
  { articulo := "54", inciso := 2, modalidad := .permiso, sujeto := "empleador", conducta := "pagar_remuneracion_por_medio_bancario",
    condiciones := ["solicitud_trabajador"], excepciones := [], remiteA := [] },
  { articulo := "54", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "entregar_liquidacion_remuneraciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 54-bis (deontico). -/
def a_54_bis : List Norma := [
  { articulo := "54-bis", inciso := 1, modalidad := .nulidad, sujeto := "empleador", conducta := "pactar_devolucion_remuneracion_devengada",
    condiciones := [], excepciones := ["incumplimiento_contractual_trabajador"], remiteA := [] },
  { articulo := "54-bis", inciso := 2, modalidad := .permiso, sujeto := "partes", conducta := "pactar_bonos_por_hechos_futuros",
    condiciones := ["hecho_depende_del_trabajador"], excepciones := [], remiteA := [] },
  { articulo := "54-bis", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "detallar_incentivos_en_liquidacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "54-bis", inciso := 4, modalidad := .prohibicion, sujeto := "empleador", conducta := "condicionar_empleo_a_suscribir_pagares",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 55 (computable). -/
def a_55 : List Norma := [
  { articulo := "55", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_remuneracion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "55", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_comisiones",
    condiciones := ["remuneracion_con_comisiones"], excepciones := ["imposibilidad_tecnica"], remiteA := [] },
  { articulo := "55", inciso := 1, modalidad := .nulidad, sujeto := "partes", conducta := "diferir_pago_comisiones",
    condiciones := ["excede_limites_art_55"], excepciones := [], remiteA := [] },
  { articulo := "55", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_anticipo_quincenal",
    condiciones := ["trabajo_por_pieza_obra_o_temporada", "contrato_sin_estipulacion"], excepciones := [], remiteA := [] }
]

/-- Art. 56 (deontico). -/
def a_56 : List Norma := [
  { articulo := "56", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_remuneracion",
    condiciones := ["dia_habil_lugar_de_trabajo"], excepciones := ["acuerdo_otro_dia_u_hora"], remiteA := [] }
]

/-- Art. 57 (computable). -/
def a_57 : List Norma := [
  { articulo := "57", inciso := 1, modalidad := .prohibicion, sujeto := "otro:acreedor", conducta := "embargar_remuneracion",
    condiciones := [], excepciones := ["exceso_sobre_56_uf"], remiteA := [] },
  { articulo := "57", inciso := 2, modalidad := .permiso, sujeto := "otro:acreedor", conducta := "embargar_remuneracion",
    condiciones := ["pension_alimenticia_o_delito_contra_empleador_o_deuda_laboral"], excepciones := [], remiteA := [] }
]

/-- Art. 58 (computable). -/
def a_58 : List Norma := [
  { articulo := "58", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "deducir_de_remuneracion",
    condiciones := ["impuestos_cotizaciones_cuotas_sindicales"], excepciones := [], remiteA := [] },
  { articulo := "58", inciso := 2, modalidad := .permiso, sujeto := "empleador", conducta := "deducir_de_remuneracion",
    condiciones := ["acuerdo_escrito", "vivienda_o_educacion"], excepciones := [], remiteA := [] },
  { articulo := "58", inciso := 3, modalidad := .permiso, sujeto := "empleador", conducta := "deducir_de_remuneracion",
    condiciones := ["acuerdo_escrito"], excepciones := [], remiteA := [] },
  { articulo := "58", inciso := 4, modalidad := .prohibicion, sujeto := "empleador", conducta := "deducir_de_remuneracion",
    condiciones := ["deducciones_exceden_45_porcentaje"], excepciones := [], remiteA := [] },
  { articulo := "58", inciso := 5, modalidad := .prohibicion, sujeto := "empleador", conducta := "deducir_de_remuneracion",
    condiciones := ["prestaciones_en_especie_o_multas_no_reglamentadas"], excepciones := [], remiteA := [] },
  { articulo := "58", inciso := 6, modalidad := .prohibicion, sujeto := "empleador", conducta := "deducir_de_remuneracion",
    condiciones := ["efectos_de_comercio_impagos"], excepciones := [], remiteA := [] },
  { articulo := "58", inciso := 7, modalidad := .obligacion, sujeto := "empleador", conducta := "autorizar_por_escrito_efectos_de_comercio",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "58", inciso := 8, modalidad := .prohibicion, sujeto := "empleador", conducta := "deducir_de_remuneracion",
    condiciones := ["robo_o_perdida_por_terceros_sin_responsabilidad_trabajador"], excepciones := [], remiteA := [] },
  { articulo := "58", inciso := 9, modalidad := .sancion, sujeto := "empleador", conducta := "deducir_de_remuneracion",
    condiciones := ["robo_o_perdida_por_terceros_sin_responsabilidad_trabajador"], excepciones := [], remiteA := [] }
]

/-- Art. 59 (deontico). -/
def a_59 : List Norma := [
  { articulo := "59", inciso := 1, modalidad := .permiso, sujeto := "trabajador", conducta := "asignar_remuneracion_a_familia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "59", inciso := 2, modalidad := .derecho, sujeto := "otro:conyuge", conducta := "percibir_remuneracion_del_conyuge",
    condiciones := ["conyuge_declarado_vicioso"], excepciones := [], remiteA := [] },
  { articulo := "59", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_asignacion_familiar_a_asignatario",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 60 (computable). -/
def a_60 : List Norma := [
  { articulo := "60", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_remuneracion_adeudada_por_fallecimiento",
    condiciones := ["fallecimiento_trabajador"], excepciones := [], remiteA := [] },
  { articulo := "60", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_saldo_a_herederos",
    condiciones := ["fallecimiento_trabajador"], excepciones := [], remiteA := [] },
  { articulo := "60", inciso := 3, modalidad := .otra, sujeto := "empleador", conducta := "pagar_saldo_a_herederos",
    condiciones := ["monto_hasta_5_uta"], excepciones := [], remiteA := [] }
]

/-- Art. 61 (deontico). -/
def a_61 : List Norma := [
  { articulo := "61", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_privilegio_de_credito",
    condiciones := [], excepciones := [], remiteA := ["codigo-civil:2472", "codigo-civil:2473"] },
  { articulo := "61", inciso := 2, modalidad := .otra, sujeto := "trabajador", conducta := "gozar_privilegio_de_credito",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "61", inciso := 3, modalidad := .definicion, sujeto := "partes", conducta := "definir_remuneracion",
    condiciones := ["privilegio_credito_laboral"], excepciones := [], remiteA := ["41", "codigo-civil:2472"] },
  { articulo := "61", inciso := 4, modalidad := .otra, sujeto := "trabajador", conducta := "gozar_privilegio_de_credito",
    condiciones := ["indemnizacion_legal_o_convencional"], excepciones := [], remiteA := ["codigo-civil:2472"] },
  { articulo := "61", inciso := 5, modalidad := .otra, sujeto := "trabajador", conducta := "gozar_privilegio_de_credito",
    condiciones := ["credito_devengado"], excepciones := [], remiteA := [] },
  { articulo := "61", inciso := 6, modalidad := .competencia, sujeto := "tribunal", conducta := "apreciar_prueba_en_conciencia",
    condiciones := ["credito_privilegiado"], excepciones := [], remiteA := [] }
]

/-- Art. 62 (deontico). -/
def a_62 : List Norma := [
  { articulo := "62", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "llevar_libro_remuneraciones",
    condiciones := ["empresa_5_o_mas_trabajadores"], excepciones := [], remiteA := [] },
  { articulo := "62", inciso := 2, modalidad := .otra, sujeto := "empleador", conducta := "deducir_gasto_por_remuneraciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 62-bis (deontico). -/
def a_62_bis : List Norma := [
  { articulo := "62-bis", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "igualar_remuneraciones_hombres_y_mujeres",
    condiciones := ["mismo_trabajo"], excepciones := ["diferencia_objetiva"], remiteA := [] },
  { articulo := "62-bis", inciso := 2, modalidad := .otra, sujeto := "tribunal", conducta := "tramitar_denuncia_igualdad_remuneraciones",
    condiciones := ["reclamo_interno_concluido"], excepciones := [], remiteA := ["485"] }
]

/-- Art. 63 (computable). -/
def a_63 : List Norma := [
  { articulo := "63", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "reajustar_deudas_laborales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "63", inciso := 2, modalidad := .otra, sujeto := "empleador", conducta := "reajustar_deudas_laborales",
    condiciones := ["anticipo_o_pago_parcial"], excepciones := [], remiteA := [] },
  { articulo := "63", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_intereses_deudas_laborales",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 63-bis (deontico). -/
def a_63_bis : List Norma := [
  { articulo := "63-bis", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_remuneracion",
    condiciones := ["termino_relacion_laboral", "firma_finiquito"], excepciones := [], remiteA := [] },
  { articulo := "63-bis", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "fraccionar_pago_remuneraciones_adeudadas",
    condiciones := ["termino_relacion_laboral"], excepciones := [], remiteA := ["169"] }
]

/-- Art. 64 (computable). -/
def a_64 : List Norma := [
  { articulo := "64", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "sugerir_propina",
    condiciones := ["establecimiento_con_garzones"], excepciones := [], remiteA := [] },
  { articulo := "64", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "percibir_propinas",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "64", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "disponer_de_propinas",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "64", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "enterar_propinas_electronicas",
    condiciones := ["pago_con_tarjeta"], excepciones := ["evento_especial_facturado"], remiteA := [] },
  { articulo := "64", inciso := 4, modalidad := .permiso, sujeto := "empleador", conducta := "extender_plazo_entrega_propinas",
    condiciones := ["aislamiento_geografico_sin_medios_electronicos"], excepciones := [], remiteA := [] },
  { articulo := "64", inciso := 5, modalidad := .obligacion, sujeto := "empleador", conducta := "permitir_propina_por_medio_electronico",
    condiciones := ["establecimiento_con_propina", "acepta_medios_electronicos"], excepciones := [], remiteA := [] }
]

/-- Art. 65 (deontico). -/
def a_65 : List Norma := [
  { articulo := "65", inciso := 1, modalidad := .derecho, sujeto := "otro:comerciante", conducta := "ejercer_comercio_en_recinto_minero",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "65", inciso := 2, modalidad := .prohibicion, sujeto := "trabajador", conducta := "ejercer_comercio_en_recinto_minero",
    condiciones := ["trabajador_despedido_de_la_empresa"], excepciones := ["autorizacion_empleador"], remiteA := [] }
]

/-- Art. 66 (computable). -/
def a_66 : List Norma := [
  { articulo := "66", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_permiso_por_fallecimiento",
    condiciones := ["muerte_de_hijo"], excepciones := [], remiteA := [] },
  { articulo := "66", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_permiso_por_fallecimiento",
    condiciones := ["muerte_conyuge_o_conviviente"], excepciones := [], remiteA := [] },
  { articulo := "66", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_permiso_por_fallecimiento",
    condiciones := ["muerte_hijo_en_gestacion"], excepciones := [], remiteA := [] },
  { articulo := "66", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_permiso_por_fallecimiento",
    condiciones := ["muerte_hermano_o_padre_o_madre"], excepciones := [], remiteA := [] },
  { articulo := "66", inciso := 3, modalidad := .plazo, sujeto := "trabajador", conducta := "gozar_permiso_por_fallecimiento",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "66", inciso := 4, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_fuero_laboral",
    condiciones := ["muerte_de_hijo_o_conyuge"], excepciones := [], remiteA := [] },
  { articulo := "66", inciso := 5, modalidad := .prohibicion, sujeto := "partes", conducta := "compensar_permiso_en_dinero",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 66-bis (deontico). -/
def a_66_bis : List Norma := [
  { articulo := "66-bis", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_permiso_examen_preventivo",
    condiciones := ["contrato_mas_de_30_dias"], excepciones := [], remiteA := [] },
  { articulo := "66-bis", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_permiso_examen_preventivo",
    condiciones := ["traslado_a_institucion_medica"], excepciones := [], remiteA := [] },
  { articulo := "66-bis", inciso := 3, modalidad := .obligacion, sujeto := "trabajador", conducta := "avisar_permiso_examen_preventivo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "66-bis", inciso := 4, modalidad := .prohibicion, sujeto := "partes", conducta := "compensar_permiso_en_dinero",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "66-bis", inciso := 4, modalidad := .nulidad, sujeto := "partes", conducta := "pactar_contra_permiso_examen_preventivo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "66-bis", inciso := 5, modalidad := .otra, sujeto := "empleador", conducta := "otorgar_permiso_examen_preventivo",
    condiciones := ["instrumento_colectivo_con_permiso_analogo"], excepciones := [], remiteA := [] }
]

/-- Art. 66-ter (deontico). -/
def a_66_ter : List Norma := [
  { articulo := "66-ter", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_permiso_vacunacion",
    condiciones := ["campana_publica_inmunizacion", "poblacion_objetivo"], excepciones := [], remiteA := ["66-bis"] }
]

/-- Art. 66-quater (deontico). -/
def a_66_quater : List Norma := [
  { articulo := "66-quater", inciso := 1, modalidad := .permiso, sujeto := "trabajador", conducta := "acudir_a_emergencia_bomberil",
    condiciones := ["voluntario_bomberos"], excepciones := [], remiteA := ["ley-18834", "ley-18883"] },
  { articulo := "66-quater", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "calificar_salida_como_abandono",
    condiciones := ["voluntario_bomberos", "atencion_emergencia"], excepciones := [], remiteA := ["160"] },
  { articulo := "66-quater", inciso := 3, modalidad := .permiso, sujeto := "empleador", conducta := "solicitar_acreditacion_bomberos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 66-quinquies (deontico). -/
def a_66_quinquies : List Norma := [
  { articulo := "66-quinquies", inciso := 1, modalidad := .permiso, sujeto := "trabajador", conducta := "acudir_a_emergencia_escolar_hijo_tea",
    condiciones := ["hijo_con_trastorno_espectro_autista"], excepciones := [], remiteA := ["ley-18834", "ley-18883"] },
  { articulo := "66-quinquies", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "calificar_salida_como_abandono",
    condiciones := ["hijo_con_trastorno_espectro_autista", "atencion_emergencia"], excepciones := [], remiteA := ["160"] },
  { articulo := "66-quinquies", inciso := 3, modalidad := .obligacion, sujeto := "trabajador", conducta := "informar_hijo_tea_a_inspeccion",
    condiciones := ["hijo_con_trastorno_espectro_autista"], excepciones := [], remiteA := [] }
]

/-- Art. 67 (computable). -/
def a_67 : List Norma := [
  { articulo := "67", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_feriado_anual",
    condiciones := ["antiguedad_mas_de_un_anio"], excepciones := [], remiteA := [] },
  { articulo := "67", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_feriado_anual",
    condiciones := ["contratos_obra_sucesivos_sobre_un_anio"], excepciones := [], remiteA := [] },
  { articulo := "67", inciso := 2, modalidad := .permiso, sujeto := "trabajador", conducta := "diferir_pago_feriado_proporcional",
    condiciones := ["contratos_obra_sucesivos"], excepciones := [], remiteA := [] },
  { articulo := "67", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_feriado_adeudado",
    condiciones := ["contratos_obra_no_superan_un_anio", "pago_diferido"], excepciones := [], remiteA := [] },
  { articulo := "67", inciso := 3, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_feriado_anual",
    condiciones := ["trabajo_en_magallanes_aysen_o_palena"], excepciones := [], remiteA := [] },
  { articulo := "67", inciso := 4, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_feriado",
    condiciones := ["primavera_o_verano"], excepciones := [], remiteA := [] },
  { articulo := "67", inciso := 5, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_feriado_en_vacaciones_escolares",
    condiciones := ["cuidado_menor_14_o_adolescente_con_discapacidad"], excepciones := [], remiteA := ["ley-20422:56", "ley-20379:5"] }
]

/-- Art. 68 (computable). -/
def a_68 : List Norma := [
  { articulo := "68", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_feriado_progresivo",
    condiciones := ["diez_anios_trabajados"], excepciones := [], remiteA := [] },
  { articulo := "68", inciso := 2, modalidad := .otra, sujeto := "trabajador", conducta := "gozar_feriado_progresivo",
    condiciones := ["años_con_empleadores_anteriores"], excepciones := [], remiteA := [] }
]

/-- Art. 69 (definicion). -/
def a_69 : List Norma := [
  { articulo := "69", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_dia_habil_feriado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 70 (computable). -/
def a_70 : List Norma := [
  { articulo := "70", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_feriado",
    condiciones := ["feriado_continuo"], excepciones := ["exceso_sobre_10_dias_fraccionado"], remiteA := [] },
  { articulo := "70", inciso := 2, modalidad := .permiso, sujeto := "partes", conducta := "acumular_feriado",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "70", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_feriado",
    condiciones := ["dos_periodos_acumulados"], excepciones := [], remiteA := [] }
]

/-- Art. 71 (computable). -/
def a_71 : List Norma := [
  { articulo := "71", inciso := 1, modalidad := .definicion, sujeto := "empleador", conducta := "calcular_remuneracion_integra_feriado",
    condiciones := ["remuneracion_fija"], excepciones := [], remiteA := [] },
  { articulo := "71", inciso := 2, modalidad := .definicion, sujeto := "empleador", conducta := "calcular_remuneracion_integra_feriado",
    condiciones := ["remuneracion_variable"], excepciones := [], remiteA := [] },
  { articulo := "71", inciso := 3, modalidad := .definicion, sujeto := "partes", conducta := "definir_remuneracion_variable",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "71", inciso := 4, modalidad := .definicion, sujeto := "empleador", conducta := "calcular_remuneracion_integra_feriado",
    condiciones := ["remuneracion_mixta"], excepciones := [], remiteA := [] },
  { articulo := "71", inciso := 5, modalidad := .obligacion, sujeto := "empleador", conducta := "calcular_remuneracion_integra_feriado",
    condiciones := [], excepciones := [], remiteA := ["45"] },
  { articulo := "71", inciso := 6, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_remuneracion",
    condiciones := ["feriado_en_curso"], excepciones := [], remiteA := [] }
]

/-- Art. 72 (computable). -/
def a_72 : List Norma := [
  { articulo := "72", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "reajustar_remuneracion_feriado",
    condiciones := ["reajuste_durante_feriado"], excepciones := [], remiteA := [] }
]

/-- Art. 73 (computable). -/
def a_73 : List Norma := [
  { articulo := "73", inciso := 1, modalidad := .prohibicion, sujeto := "partes", conducta := "compensar_feriado_en_dinero",
    condiciones := [], excepciones := [], remiteA := ["67"] },
  { articulo := "73", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "compensar_feriado_en_dinero",
    condiciones := ["termino_relacion_laboral", "requisitos_feriado_cumplidos"], excepciones := [], remiteA := [] },
  { articulo := "73", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_feriado_proporcional",
    condiciones := ["termino_antes_de_anualidad"], excepciones := [], remiteA := [] },
  { articulo := "73", inciso := 4, modalidad := .otra, sujeto := "empleador", conducta := "compensar_feriado_en_dinero",
    condiciones := [], excepciones := [], remiteA := ["68", "71"] }
]

/-- Art. 74 (deontico). -/
def a_74 : List Norma := [
  { articulo := "74", inciso := 1, modalidad := .otra, sujeto := "trabajador", conducta := "gozar_feriado_anual",
    condiciones := ["empresa_con_receso_anual_remunerado_igual_o_mayor_al_feriado"], excepciones := [], remiteA := [] }
]

/-- Art. 75 (deontico). -/
def a_75 : List Norma := [
  { articulo := "75", inciso := 1, modalidad := .presuncion, sujeto := "partes", conducta := "prorrogar_contrato_docente",
    condiciones := ["docente_contrato_vigente_en_diciembre", "mas_de_6_meses_continuos"], excepciones := [], remiteA := [] }
]

/-- Art. 75-bis (computable). -/
def a_75_bis : List Norma := [
  { articulo := "75-bis", inciso := 1, modalidad := .presuncion, sujeto := "partes", conducta := "prorrogar_contrato_manipulador_alimentos",
    condiciones := ["manipulador_alimentos_escolar", "contrato_vigente_en_noviembre"], excepciones := [], remiteA := ["75", "ley-19886"] },
  { articulo := "75-bis", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_remuneracion_hasta_inicio_anio_escolar",
    condiciones := ["manipulador_alimentos_escolar", "despido_necesidades_empresa"], excepciones := [], remiteA := ["161"] }
]

/-- Art. 76 (deontico). -/
def a_76 : List Norma := [
  { articulo := "76", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "otorgar_feriado_colectivo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "76", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_feriado_colectivo",
    condiciones := ["feriado_colectivo"], excepciones := [], remiteA := [] }
]

/-- Art. 76-bis (deontico). -/
def a_76_bis : List Norma := [
  { articulo := "76-bis", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "modificar_turnos_en_vacaciones_escolares",
    condiciones := ["cuidado_menor_14_o_adolescente_con_discapacidad", "funciones_compatibles"], excepciones := [], remiteA := ["67"] },
  { articulo := "76-bis", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "responder_propuesta_modificacion_turnos",
    condiciones := ["propuesta_trabajador"], excepciones := [], remiteA := [] },
  { articulo := "76-bis", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "anexar_modificacion_transitoria_al_contrato",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 77 (remision). -/
def a_77 : List Norma := [
  { articulo := "77", inciso := 1, modalidad := .otra, sujeto := "partes", conducta := "regirse_por_normas_especiales",
    condiciones := ["contrato_especial"], excepciones := [], remiteA := [] }
]

/-- Art. 78 (definicion). -/
def a_78 : List Norma := [
  { articulo := "78", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_contrato_aprendizaje",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 79 (deontico). -/
def a_79 : List Norma := [
  { articulo := "79", inciso := 1, modalidad := .prohibicion, sujeto := "partes", conducta := "celebrar_contrato_aprendizaje",
    condiciones := ["trabajador_21_anios_o_mas"], excepciones := [], remiteA := [] }
]

/-- Art. 80 (deontico). -/
def a_80 : List Norma := [
  { articulo := "80", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "incluir_estipulaciones_minimas_contrato",
    condiciones := ["contrato_aprendizaje"], excepciones := [], remiteA := ["10"] }
]

/-- Art. 81 (computable). -/
def a_81 : List Norma := [
  { articulo := "81", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "fijar_forma_remuneracion",
    condiciones := ["contrato_aprendizaje"], excepciones := [], remiteA := ["44"] }
]

/-- Art. 82 (deontico). -/
def a_82 : List Norma := [
  { articulo := "82", inciso := 1, modalidad := .prohibicion, sujeto := "partes", conducta := "regular_remuneracion_aprendiz_colectivamente",
    condiciones := ["contrato_aprendizaje"], excepciones := [], remiteA := [] }
]

/-- Art. 83 (deontico). -/
def a_83 : List Norma := [
  { articulo := "83", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "ocupar_aprendiz_solo_en_programa",
    condiciones := ["contrato_aprendizaje"], excepciones := [], remiteA := [] },
  { articulo := "83", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "permitir_control_sence",
    condiciones := ["contrato_aprendizaje"], excepciones := [], remiteA := [] },
  { articulo := "83", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "designar_maestro_guia",
    condiciones := ["contrato_aprendizaje"], excepciones := [], remiteA := [] }
]

/-- Art. 84 (computable). -/
def a_84 : List Norma := [
  { articulo := "84", inciso := 1, modalidad := .plazo, sujeto := "partes", conducta := "celebrar_contrato_aprendizaje",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 85 (computable). -/
def a_85 : List Norma := [
  { articulo := "85", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "contratar_aprendices_sobre_limite",
    condiciones := ["aprendices_exceden_10_porcentaje"], excepciones := [], remiteA := [] }
]

/-- Art. 86 (remision). -/
def a_86 : List Norma := [
  { articulo := "86", inciso := 1, modalidad := .sancion, sujeto := "empleador", conducta := "infringir_normas_aprendizaje",
    condiciones := [], excepciones := [], remiteA := ["506"] }
]

/-- Art. 87 (definicion). -/
def a_87 : List Norma := [
  { articulo := "87", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_trabajador_agricola",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "87", inciso := 2, modalidad := .definicion, sujeto := "partes", conducta := "definir_trabajador_agricola",
    condiciones := ["labores_administrativas_agricolas"], excepciones := [], remiteA := [] },
  { articulo := "87", inciso := 3, modalidad := .definicion, sujeto := "partes", conducta := "regirse_por_codigo_del_trabajo",
    condiciones := ["arriendo_medieria_o_aparceria"], excepciones := [], remiteA := [] },
  { articulo := "87", inciso := 4, modalidad := .definicion, sujeto := "partes", conducta := "definir_trabajador_agricola",
    condiciones := ["aserradero"], excepciones := ["aserradero_movil_temporal"], remiteA := [] },
  { articulo := "87", inciso := 5, modalidad := .competencia, sujeto := "inspeccion_del_trabajo", conducta := "calificar_trabajador_agricola",
    condiciones := ["duda"], excepciones := [], remiteA := [] }
]

/-- Art. 88 (computable). -/
def a_88 : List Norma := [
  { articulo := "88", inciso := 1, modalidad := .otra, sujeto := "ministerio", conducta := "reglamentar_jornada_agricola",
    condiciones := ["trabajador_agricola"], excepciones := [], remiteA := [] },
  { articulo := "88", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "exceder_jornada_maxima",
    condiciones := ["trabajador_agricola", "promedio_anual"], excepciones := [], remiteA := [] }
]

/-- Art. 89 (deontico). -/
def a_89 : List Norma := [
  { articulo := "89", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "percibir_remuneracion_por_mal_clima",
    condiciones := ["trabajador_agricola", "condiciones_climaticas_impiden_labor"], excepciones := ["falta_injustificada_dia_anterior"], remiteA := [] },
  { articulo := "89", inciso := 2, modalidad := .obligacion, sujeto := "trabajador", conducta := "realizar_labores_compatibles_con_clima",
    condiciones := ["trabajador_agricola", "condiciones_climaticas_impiden_labor"], excepciones := [], remiteA := [] },
  { articulo := "89", inciso := 3, modalidad := .otra, sujeto := "ministerio", conducta := "reglamentar_jornada_agricola",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 90 (definicion). -/
def a_90 : List Norma := [
  { articulo := "90", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_proceso_continuo",
    condiciones := ["riego_siembra_o_cosecha"], excepciones := [], remiteA := ["38"] }
]

/-- Art. 91 (computable). -/
def a_91 : List Norma := [
  { articulo := "91", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "pagar_remuneracion_en_regalias",
    condiciones := ["trabajador_agricola"], excepciones := [], remiteA := [] },
  { articulo := "91", inciso := 1, modalidad := .prohibicion, sujeto := "partes", conducta := "pagar_remuneracion_en_regalias",
    condiciones := ["regalias_exceden_50_porcentaje"], excepciones := [], remiteA := [] },
  { articulo := "91", inciso := 2, modalidad := .otra, sujeto := "empleador", conducta := "reajustar_remuneracion_mixta",
    condiciones := ["remuneracion_dinero_y_regalias"], excepciones := [], remiteA := [] },
  { articulo := "91", inciso := 3, modalidad := .definicion, sujeto := "partes", conducta := "definir_regalias",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "91", inciso := 4, modalidad := .competencia, sujeto := "ministerio", conducta := "fijar_valor_regalias",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 92 (deontico). -/
def a_92 : List Norma := [
  { articulo := "92", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "proporcionar_habitacion",
    condiciones := ["trabajador_agricola_permanente"], excepciones := ["trabajador_tiene_vivienda_accesible"], remiteA := [] },
  { articulo := "92", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "informar_riesgos_pesticidas",
    condiciones := ["contacto_con_pesticidas"], excepciones := [], remiteA := [] }
]

/-- Art. 92-bis (deontico). -/
def a_92_bis : List Norma := [
  { articulo := "92-bis", inciso := 1, modalidad := .obligacion, sujeto := "otro:intermediario_agricola", conducta := "inscribirse_registro_intermediarios",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "92-bis", inciso := 2, modalidad := .sancion, sujeto := "empleador", conducta := "utilizar_intermediario_no_inscrito",
    condiciones := [], excepciones := [], remiteA := ["477"] },
  { articulo := "92-bis", inciso := 3, modalidad := .presuncion, sujeto := "empresa_principal", conducta := "considerar_empleador_de_trabajadores_intermediados",
    condiciones := ["mera_intermediacion"], excepciones := [], remiteA := ["183-a"] }
]

/-- Art. 93 (definicion). -/
def a_93 : List Norma := [
  { articulo := "93", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_trabajador_agricola_temporada",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 94 (deontico). -/
def a_94 : List Norma := [
  { articulo := "94", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "escriturar_contrato",
    condiciones := ["trabajador_agricola_temporada"], excepciones := [], remiteA := [] },
  { articulo := "94", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "remitir_contrato_a_inspeccion",
    condiciones := ["trabajador_agricola_temporada", "faena_mas_de_28_dias"], excepciones := [], remiteA := [] },
  { articulo := "94", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "depositar_saldos_en_cuenta_cesantia",
    condiciones := ["trabajador_agricola_temporada", "saldos_impagos"], excepciones := ["disposicion_escrita_trabajador"], remiteA := ["ley-19728"] },
  { articulo := "94", inciso := 3, modalidad := .obligacion, sujeto := "empresa_principal", conducta := "responder_pago_saldos_temporeros",
    condiciones := ["trabajador_agricola_temporada"], excepciones := [], remiteA := ["64", "64-bis"] }
]

/-- Art. 95 (deontico). -/
def a_95 : List Norma := [
  { articulo := "95", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "proporcionar_alojamiento",
    condiciones := ["trabajador_agricola_temporada"], excepciones := ["trabajador_tiene_alojamiento_accesible"], remiteA := [] },
  { articulo := "95", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "proporcionar_condiciones_para_alimentacion",
    condiciones := ["trabajador_agricola_temporada"], excepciones := [], remiteA := [] },
  { articulo := "95", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "informar_riesgos_pesticidas",
    condiciones := ["contacto_con_pesticidas"], excepciones := [], remiteA := [] },
  { articulo := "95", inciso := 4, modalidad := .obligacion, sujeto := "empleador", conducta := "proporcionar_movilizacion",
    condiciones := ["distancia_3_km_o_mas", "sin_transporte_publico"], excepciones := [], remiteA := [] },
  { articulo := "95", inciso := 5, modalidad := .prohibicion, sujeto := "partes", conducta := "compensar_en_dinero_obligaciones_temporada",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 95-bis (deontico). -/
def a_95_bis : List Norma := [
  { articulo := "95-bis", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "habilitar_sala_cuna_comun",
    condiciones := ["predios_en_misma_comuna"], excepciones := [], remiteA := ["203"] }
]

/-- Art. 96 (definicion). -/
def a_96 : List Norma := [
  { articulo := "96", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_gente_de_mar",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 97 (deontico). -/
def a_97 : List Norma := [
  { articulo := "97", inciso := 1, modalidad := .obligacion, sujeto := "trabajador", conducta := "poseer_titulo_maritimo",
    condiciones := ["gente_de_mar"], excepciones := [], remiteA := [] },
  { articulo := "97", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "examinar_contrato_antes_de_firmar",
    condiciones := ["gente_de_mar"], excepciones := [], remiteA := [] },
  { articulo := "97", inciso := 3, modalidad := .competencia, sujeto := "otro:autoridad_maritima", conducta := "controlar_acceso_a_naves",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 98 (definicion). -/
def a_98 : List Norma := [
  { articulo := "98", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_contrato_de_embarco",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "98", inciso := 2, modalidad := .obligacion, sujeto := "partes", conducta := "autorizar_contrato_de_embarco",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "98", inciso := 3, modalidad := .presuncion, sujeto := "partes", conducta := "incorporar_clausulas_embarco_al_contrato",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 99 (definicion). -/
def a_99 : List Norma := [
  { articulo := "99", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_dotacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 100 (definicion). -/
def a_100 : List Norma := [
  { articulo := "100", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_dotacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "100", inciso := 3, modalidad := .competencia, sujeto := "otro:capitan", conducta := "asignar_funciones_a_bordo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 101 (deontico). -/
def a_101 : List Norma := [
  { articulo := "101", inciso := 1, modalidad := .obligacion, sujeto := "trabajador", conducta := "realizar_otras_labores_a_bordo",
    condiciones := ["fuerza_mayor_calificada_por_capitan"], excepciones := [], remiteA := ["100", "12"] }
]

/-- Art. 102 (definicion). -/
def a_102 : List Norma := [
  { articulo := "102", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_empleador",
    condiciones := ["buque_mercante_nacional"], excepciones := [], remiteA := [] }
]

/-- Art. 103 (deontico). -/
def a_103 : List Norma := [
  { articulo := "103", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "incluir_estipulaciones_minimas_contrato",
    condiciones := ["contrato_de_embarco"], excepciones := [], remiteA := ["10", "67"] },
  { articulo := "103", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "mantener_contrato_a_bordo",
    condiciones := [], excepciones := [], remiteA := ["9"] },
  { articulo := "103", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "mantener_modelo_contrato_en_ingles",
    condiciones := ["navegacion_internacional"], excepciones := [], remiteA := [] },
  { articulo := "103", inciso := 4, modalidad := .obligacion, sujeto := "empleador", conducta := "describir_servicios_a_bordo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 104 (deontico). -/
def a_104 : List Norma := [
  { articulo := "104", inciso := 1, modalidad := .prohibicion, sujeto := "otro:capitan", conducta := "contratar_tripulante_sin_desembarco_anotado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 105 (deontico). -/
def a_105 : List Norma := [
  { articulo := "105", inciso := 1, modalidad := .obligacion, sujeto := "otro:capitan", conducta := "regularizar_contrato_de_embarco",
    condiciones := ["tripulante_sin_contrato_firmado"], excepciones := [], remiteA := [] },
  { articulo := "105", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "percibir_remuneracion_tiempo_servido",
    condiciones := ["tripulante_sin_contrato_firmado", "desacuerdo_al_legalizar"], excepciones := [], remiteA := [] }
]

/-- Art. 106 (computable). -/
def a_106 : List Norma := [
  { articulo := "106", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_jornada_gente_de_mar",
    condiciones := ["gente_de_mar"], excepciones := [], remiteA := [] },
  { articulo := "106", inciso := 2, modalidad := .permiso, sujeto := "partes", conducta := "pactar_horas_extraordinarias",
    condiciones := ["gente_de_mar"], excepciones := [], remiteA := ["31", "116"] },
  { articulo := "106", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_horas_extraordinarias",
    condiciones := ["gente_de_mar", "exceso_sobre_40_horas"], excepciones := [], remiteA := ["32"] }
]

/-- Art. 107 (deontico). -/
def a_107 : List Norma := [
  { articulo := "107", inciso := 1, modalidad := .competencia, sujeto := "empleador", conducta := "distribuir_jornada_a_bordo",
    condiciones := ["gente_de_mar"], excepciones := [], remiteA := ["106"] }
]

/-- Art. 108 (definicion). -/
def a_108 : List Norma := [
  { articulo := "108", inciso := 1, modalidad := .otra, sujeto := "otro:capitan", conducta := "exceder_jornada_maxima",
    condiciones := [], excepciones := [], remiteA := ["106"] },
  { articulo := "108", inciso := 2, modalidad := .otra, sujeto := "trabajador", conducta := "exceder_jornada_maxima",
    condiciones := ["oficial_jefe_de_departamento_a_bordo"], excepciones := [], remiteA := ["106"] }
]

/-- Art. 109 (computable). -/
def a_109 : List Norma := [
  { articulo := "109", inciso := 1, modalidad := .otra, sujeto := "trabajador", conducta := "trabajar_en_domingo_o_festivo",
    condiciones := ["nave_fondeada_en_puerto"], excepciones := [], remiteA := [] },
  { articulo := "109", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_horas_extraordinarias",
    condiciones := ["gente_de_mar", "exceso_sobre_40_horas"], excepciones := [], remiteA := ["32"] }
]

/-- Art. 110 (deontico). -/
def a_110 : List Norma := [
  { articulo := "110", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "exigir_trabajo_en_domingo_o_festivo",
    condiciones := ["gente_de_mar"], excepciones := ["trabajo_indispensable_impostergable"], remiteA := [] }
]

/-- Art. 111 (deontico). -/
def a_111 : List Norma := [
  { articulo := "111", inciso := 1, modalidad := .otra, sujeto := "trabajador", conducta := "gozar_descanso_dominical_y_festivo",
    condiciones := ["entrada_o_salida_de_puerto", "fuerza_mayor", "atencion_pasajeros"], excepciones := [], remiteA := ["110"] },
  { articulo := "111", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_descanso_compensatorio",
    condiciones := ["gente_de_mar", "domingos_trabajados_en_embarque"], excepciones := [], remiteA := ["38"] }
]

/-- Art. 112 (definicion). -/
def a_112 : List Norma := [
  { articulo := "112", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_servicio_de_mar_y_puerto",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "112", inciso := 2, modalidad := .definicion, sujeto := "partes", conducta := "definir_servicio_de_mar_y_puerto",
    condiciones := ["nave_menos_24_horas_en_rada"], excepciones := [], remiteA := [] },
  { articulo := "112", inciso := 3, modalidad := .definicion, sujeto := "partes", conducta := "definir_servicio_de_mar_y_puerto",
    condiciones := ["nave_mas_24_horas_en_rada"], excepciones := [], remiteA := [] },
  { articulo := "112", inciso := 4, modalidad := .otra, sujeto := "partes", conducta := "definir_servicio_de_mar_y_puerto",
    condiciones := ["maniobras_entrada_salida_o_pasos_peligrosos"], excepciones := [], remiteA := [] }
]

/-- Art. 113 (deontico). -/
def a_113 : List Norma := [
  { articulo := "113", inciso := 1, modalidad := .competencia, sujeto := "otro:capitan", conducta := "distribuir_turnos_a_bordo",
    condiciones := ["servicio_de_mar"], excepciones := [], remiteA := [] },
  { articulo := "113", inciso := 2, modalidad := .permiso, sujeto := "otro:capitan", conducta := "distribuir_turnos_a_bordo",
    condiciones := ["servicio_de_mar"], excepciones := [], remiteA := [] }
]

/-- Art. 114 (deontico). -/
def a_114 : List Norma := [
  { articulo := "114", inciso := 1, modalidad := .otra, sujeto := "empleador", conducta := "distribuir_turnos_a_bordo",
    condiciones := ["servicio_de_puerto"], excepciones := [], remiteA := [] },
  { articulo := "114", inciso := 2, modalidad := .obligacion, sujeto := "trabajador", conducta := "permanecer_a_bordo",
    condiciones := ["guardia_de_puerto"], excepciones := [], remiteA := [] }
]

/-- Art. 115 (deontico). -/
def a_115 : List Norma := [
  { articulo := "115", inciso := 1, modalidad := .obligacion, sujeto := "otro:capitan", conducta := "fijar_cuadro_regulador_de_trabajo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "115", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "mantener_cuadro_regulador_en_ingles",
    condiciones := ["navegacion_internacional"], excepciones := [], remiteA := [] },
  { articulo := "115", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "llevar_registro_asistencia",
    condiciones := ["gente_de_mar"], excepciones := [], remiteA := [] },
  { articulo := "115", inciso := 4, modalidad := .obligacion, sujeto := "otro:capitan", conducta := "anotar_modificaciones_cuadro_regulador",
    condiciones := ["modificacion_durante_viaje"], excepciones := [], remiteA := [] },
  { articulo := "115", inciso := 5, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "establecer_control_horas_gente_de_mar",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "115", inciso := 5, modalidad := .obligacion, sujeto := "empleador", conducta := "disponer_medios_electronicos_reclamos",
    condiciones := ["gente_de_mar"], excepciones := [], remiteA := [] }
]

/-- Art. 116 (computable). -/
def a_116 : List Norma := [
  { articulo := "116", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_descanso",
    condiciones := ["gente_de_mar"], excepciones := [], remiteA := [] },
  { articulo := "116", inciso := 2, modalidad := .permiso, sujeto := "partes", conducta := "fraccionar_descanso",
    condiciones := ["gente_de_mar"], excepciones := [], remiteA := [] },
  { articulo := "116", inciso := 3, modalidad := .obligacion, sujeto := "otro:capitan", conducta := "otorgar_descanso_compensatorio",
    condiciones := ["descanso_suspendido_por_emergencia"], excepciones := [], remiteA := [] }
]

/-- Art. 117 (deontico). -/
def a_117 : List Norma := [
  { articulo := "117", inciso := 1, modalidad := .otra, sujeto := "empleador", conducta := "pagar_horas_extraordinarias",
    condiciones := ["peligro_nave_o_salvamento_o_ejercicios"], excepciones := [], remiteA := [] }
]

/-- Art. 118 (deontico). -/
def a_118 : List Norma := [
  { articulo := "118", inciso := 1, modalidad := .otra, sujeto := "trabajador", conducta := "pagar_horas_extraordinarias",
    condiciones := ["error_o_negligencia_del_oficial"], excepciones := [], remiteA := [] },
  { articulo := "118", inciso := 2, modalidad := .otra, sujeto := "trabajador", conducta := "pagar_horas_extraordinarias",
    condiciones := ["oficial_maquinas_responsable_de_desperfecto"], excepciones := [], remiteA := [] }
]

/-- Art. 119 (definicion). -/
def a_119 : List Norma := [
  { articulo := "119", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_jornada_gente_de_mar",
    condiciones := ["horas_de_comida"], excepciones := [], remiteA := [] }
]

/-- Art. 120 (deontico). -/
def a_120 : List Norma := [
  { articulo := "120", inciso := 1, modalidad := .prohibicion, sujeto := "trabajador", conducta := "abandonar_empleo_a_bordo",
    condiciones := ["sin_intervencion_autoridad_maritima"], excepciones := [], remiteA := [] }
]

/-- Art. 121 (deontico). -/
def a_121 : List Norma := [
  { articulo := "121", inciso := 1, modalidad := .permiso, sujeto := "trabajador", conducta := "desahuciar_contrato_de_embarco",
    condiciones := ["viaje_excede_termino_contrato_en_un_mes"], excepciones := [], remiteA := [] },
  { articulo := "121", inciso := 2, modalidad := .presuncion, sujeto := "partes", conducta := "prorrogar_contrato_de_embarco",
    condiciones := ["expiracion_en_alta_mar"], excepciones := [], remiteA := [] },
  { articulo := "121", inciso := 2, modalidad := .permiso, sujeto := "partes", conducta := "terminar_contrato_de_embarco",
    condiciones := ["escala_en_puerto_nacional", "restitucion_tarda_mas_de_15_dias"], excepciones := [], remiteA := [] }
]

/-- Art. 122 (deontico). -/
def a_122 : List Norma := [
  { articulo := "122", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "costear_pasaje_a_conscripcion",
    condiciones := ["llamado_servicio_militar"], excepciones := [], remiteA := [] }
]

/-- Art. 123 (computable). -/
def a_123 : List Norma := [
  { articulo := "123", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "indemnizar_perdida_de_nave",
    condiciones := ["naufragio_o_siniestro"], excepciones := [], remiteA := [] },
  { articulo := "123", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "ser_indemnizado_por_efectos_personales",
    condiciones := ["naufragio_o_siniestro"], excepciones := [], remiteA := [] }
]

/-- Art. 124 (computable). -/
def a_124 : List Norma := [
  { articulo := "124", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "cobrar_preferentemente_con_seguro",
    condiciones := ["naufragio_nave_asegurada"], excepciones := [], remiteA := [] },
  { articulo := "124", inciso := 2, modalidad := .otra, sujeto := "trabajador", conducta := "cobrar_preferentemente_con_seguro",
    condiciones := ["desahucio_o_indemnizacion"], excepciones := [], remiteA := ["61"] }
]

/-- Art. 125 (deontico). -/
def a_125 : List Norma := [
  { articulo := "125", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "percibir_gratificacion_por_salvamento",
    condiciones := ["trabajo_post_naufragio"], excepciones := [], remiteA := [] }
]

/-- Art. 126 (deontico). -/
def a_126 : List Norma := [
  { articulo := "126", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "costear_asistencia_medica_a_bordo",
    condiciones := ["enfermedad_a_bordo"], excepciones := [], remiteA := [] },
  { articulo := "126", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "costear_gastos_enfermedad_en_tierra",
    condiciones := ["enfermedad_no_laboral", "desembarco_necesario"], excepciones := ["puerto_chileno_con_atencion_previsional"], remiteA := [] },
  { articulo := "126", inciso := 2, modalidad := .obligacion, sujeto := "otro:capitan", conducta := "desembarcar_enfermo_contagioso",
    condiciones := ["enfermedad_peligrosa_para_a_bordo"], excepciones := [], remiteA := [] },
  { articulo := "126", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "costear_traslado_de_restos",
    condiciones := ["fallecimiento_tripulante"], excepciones := [], remiteA := [] }
]

/-- Art. 127 (deontico). -/
def a_127 : List Norma := [
  { articulo := "127", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "mantener_derechos_tras_cambio_de_dominio",
    condiciones := ["arrendamiento_de_nave"], excepciones := [], remiteA := [] }
]

/-- Art. 128 (deontico). -/
def a_128 : List Norma := [
  { articulo := "128", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "pagar_remuneracion_en_moneda_extranjera",
    condiciones := ["gente_de_mar"], excepciones := [], remiteA := [] },
  { articulo := "128", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_remuneracion",
    condiciones := ["gente_de_mar"], excepciones := [], remiteA := ["44"] },
  { articulo := "128", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "asegurar_transferencias_de_remuneracion",
    condiciones := ["ruta_con_puerto_extranjero"], excepciones := [], remiteA := [] }
]

/-- Art. 129 (deontico). -/
def a_129 : List Norma := [
  { articulo := "129", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_viatico",
    condiciones := ["nave_en_puerto", "sin_alojamiento_alimentacion_o_movilizacion"], excepciones := [], remiteA := [] }
]

/-- Art. 130 (definicion). -/
def a_130 : List Norma := [
  { articulo := "130", inciso := 1, modalidad := .otra, sujeto := "partes", conducta := "regirse_por_normas_especiales",
    condiciones := ["tripulante_chileno_en_nave_extranjera_arrendada"], excepciones := [], remiteA := [] }
]

/-- Art. 131 (definicion). -/
def a_131 : List Norma := [
  { articulo := "131", inciso := 1, modalidad := .otra, sujeto := "partes", conducta := "regirse_por_normas_especiales",
    condiciones := ["nave_menor"], excepciones := ["acuerdo_de_partes"], remiteA := [] }
]

/-- Art. 132 (deontico). -/
def a_132 : List Norma := [
  { articulo := "132", inciso := 1, modalidad := .obligacion, sujeto := "estado", conducta := "reglamentar_orden_y_disciplina_a_bordo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "132", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "dictar_reglamento_interno",
    condiciones := ["nave"], excepciones := [], remiteA := ["153"] }
]

/-- Art. 133 (definicion). -/
def a_133 : List Norma := [
  { articulo := "133", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_trabajador_portuario",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "133", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "asignar_faena_portuaria",
    condiciones := ["trabajador_no_portuario"], excepciones := [], remiteA := [] },
  { articulo := "133", inciso := 3, modalidad := .obligacion, sujeto := "trabajador", conducta := "aprobar_curso_seguridad_portuaria",
    condiciones := ["trabajador_portuario"], excepciones := [], remiteA := [] },
  { articulo := "133", inciso := 4, modalidad := .competencia, sujeto := "otro:autoridad_maritima", conducta := "controlar_acceso_a_recinto_portuario",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "133", inciso := 5, modalidad := .obligacion, sujeto := "empleador", conducta := "cumplir_sistema_control_portuario",
    condiciones := ["concesionario_o_empresa_muellaje"], excepciones := [], remiteA := ["133-bis"] }
]

/-- Art. 133-bis (organico). -/
def a_133_bis : List Norma := [
  { articulo := "133-bis", inciso := 1, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "coordinar_sistema_control_portuario",
    condiciones := [], excepciones := [], remiteA := ["133"] }
]

/-- Art. 134 (definicion). -/
def a_134 : List Norma := [
  { articulo := "134", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_contrato_portuario_eventual",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "134", inciso := 2, modalidad := .permiso, sujeto := "partes", conducta := "celebrar_contrato_portuario_eventual",
    condiciones := ["convenio_provision_puestos_de_trabajo"], excepciones := [], remiteA := [] },
  { articulo := "134", inciso := 3, modalidad := .definicion, sujeto := "partes", conducta := "definir_convenio_provision_puestos",
    condiciones := [], excepciones := [], remiteA := ["142"] }
]

/-- Art. 135 (deontico). -/
def a_135 : List Norma := [
  { articulo := "135", inciso := 1, modalidad := .presuncion, sujeto := "empleador", conducta := "ser_representado_por_gerente",
    condiciones := ["contrato_portuario_eventual"], excepciones := [], remiteA := ["4"] }
]

/-- Art. 136 (deontico). -/
def a_136 : List Norma := [
  { articulo := "136", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "mantener_oficina_y_garantias",
    condiciones := ["contrata_portuarios_eventuales"], excepciones := [], remiteA := [] },
  { articulo := "136", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "ser_de_nacionalidad_chilena",
    condiciones := ["contrata_portuarios_eventuales"], excepciones := [], remiteA := [] }
]

/-- Art. 137 (computable). -/
def a_137 : List Norma := [
  { articulo := "137", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "escriturar_contrato",
    condiciones := ["contrato_portuario_eventual"], excepciones := ["convenio_provision_puestos_de_trabajo"], remiteA := ["134"] },
  { articulo := "137", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "contratar_otros_trabajadores_sin_anticipacion",
    condiciones := ["trabajadores_de_convenio_se_niegan"], excepciones := [], remiteA := [] },
  { articulo := "137", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "dejar_constancia_hora_celebracion",
    condiciones := ["contrato_portuario_eventual"], excepciones := [], remiteA := [] },
  { articulo := "137", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "exceder_jornada_maxima",
    condiciones := ["contrato_portuario_eventual"], excepciones := [], remiteA := [] },
  { articulo := "137", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_descanso_colacion_irrenunciable",
    condiciones := ["trabajador_portuario", "turno_mas_de_4_horas"], excepciones := [], remiteA := ["34"] },
  { articulo := "137", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "concordar_modalidad_descanso_con_sindicatos",
    condiciones := ["trabajador_portuario"], excepciones := [], remiteA := [] },
  { articulo := "137", inciso := 1, modalidad := .obligacion, sujeto := "otro:concesionario_portuario", conducta := "mantener_instalaciones_para_descanso",
    condiciones := ["trabajador_portuario"], excepciones := [], remiteA := ["33"] },
  { articulo := "137", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "extender_jornada_ordinaria",
    condiciones := ["terminar_faena_carga_descarga"], excepciones := [], remiteA := [] },
  { articulo := "137", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_horas_extraordinarias",
    condiciones := ["contrato_portuario_eventual"], excepciones := [], remiteA := [] },
  { articulo := "137", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_medio_turno",
    condiciones := ["caso_fortuito_o_fuerza_mayor_impide_trabajo"], excepciones := [], remiteA := [] },
  { articulo := "137", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_recargo_por_lluvia",
    condiciones := ["precipitaciones_y_continua_faena"], excepciones := [], remiteA := [] }
]

/-- Art. 138 (deontico). -/
def a_138 : List Norma := [
  { articulo := "138", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "costear_transporte_trabajador",
    condiciones := ["nave_a_la_gira"], excepciones := [], remiteA := [] }
]

/-- Art. 139 (computable). -/
def a_139 : List Norma := [
  { articulo := "139", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_remuneracion",
    condiciones := ["contrato_portuario_eventual"], excepciones := ["convenio_provision_puestos_de_trabajo"], remiteA := [] },
  { articulo := "139", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_remuneracion",
    condiciones := ["convenio_provision_puestos_de_trabajo"], excepciones := [], remiteA := [] }
]

/-- Art. 140 (deontico). -/
def a_140 : List Norma := [
  { articulo := "140", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["atraso_en_presentacion_a_faena", "contrato_portuario_eventual"], excepciones := [], remiteA := [] }
]

/-- Art. 141 (computable). -/
def a_141 : List Norma := [
  { articulo := "141", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_remuneracion_por_contrato_integro",
    condiciones := ["despido_sin_causa", "contrato_portuario_eventual"], excepciones := [], remiteA := [] }
]

/-- Art. 142 (computable). -/
def a_142 : List Norma := [
  { articulo := "142", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "garantizar_ofertas_de_trabajo",
    condiciones := ["convenio_provision_puestos_de_trabajo"], excepciones := [], remiteA := ["134"] },
  { articulo := "142", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "celebrar_convenio_provision_puestos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "142", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "responder_solidariamente_ofertas_convenio",
    condiciones := ["convenio_con_varios_empleadores"], excepciones := [], remiteA := [] },
  { articulo := "142", inciso := 1, modalidad := .permiso, sujeto := "sindicato", conducta := "celebrar_convenio_provision_puestos",
    condiciones := ["trabajadores_afiliados_a_sindicato_eventual"], excepciones := [], remiteA := [] },
  { articulo := "142", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "incluir_estipulaciones_minimas_convenio",
    condiciones := ["convenio_provision_puestos_de_trabajo"], excepciones := [], remiteA := [] },
  { articulo := "142", inciso := 1, modalidad := .plazo, sujeto := "partes", conducta := "celebrar_convenio_provision_puestos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "142", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "remitir_convenio_a_inspeccion",
    condiciones := ["convenio_provision_puestos_de_trabajo"], excepciones := [], remiteA := [] }
]

/-- Art. 143 (procedimental). -/
def a_143 : List Norma := [
  { articulo := "143", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "remitir_contratos_a_autoridad_maritima",
    condiciones := ["trabajo_portuario_eventual"], excepciones := [], remiteA := ["133", "142"] },
  { articulo := "143", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "presentar_nomina_trabajadores_turno",
    condiciones := ["trabajo_portuario_eventual", "falta_convenio_provision_puestos"], excepciones := [], remiteA := ["133"] },
  { articulo := "143", inciso := 2, modalidad := .permiso, sujeto := "otro:autoridad_maritima", conducta := "eximir_envio_anticipado_nomina",
    condiciones := ["caso_calificado"], excepciones := [], remiteA := [] }
]

/-- Art. 144 (deontico). -/
def a_144 : List Norma := [
  { articulo := "144", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "mantener_informacion_turnos_portuarios",
    condiciones := ["trabajo_portuario_eventual"], excepciones := [], remiteA := [] }
]

/-- Art. 145 (computable). -/
def a_145 : List Norma := [
  { articulo := "145", inciso := 1, modalidad := .sancion, sujeto := "empleador", conducta := "infringir_normas_trabajo_portuario",
    condiciones := [], excepciones := [], remiteA := ["136"] }
]

/-- Art. 145-bis-a (definicion). -/
def a_145_bis_a : List Norma := [
  { articulo := "145-bis-a", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_contrato_trabajo_buceo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "145-bis-a", inciso := 2, modalidad := .definicion, sujeto := "partes", conducta := "definir_contrato_trabajo_buceo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "145-bis-a", inciso := 3, modalidad := .definicion, sujeto := "partes", conducta := "definir_contrato_trabajo_buceo",
    condiciones := [], excepciones := ["personal_fuerzas_armadas_y_orden", "buceo_recreativo_deportivo_o_subsistencia"], remiteA := [] }
]

/-- Art. 145-bis-b (remision). -/
def a_145_bis_b : List Norma := [
  { articulo := "145-bis-b", inciso := 1, modalidad := .competencia, sujeto := "ministerio", conducta := "dictar_reglamento_buceo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "145-bis-b", inciso := 2, modalidad := .competencia, sujeto := "otro:directemar", conducta := "regular_normativa_tecnica_actividad_submarina",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 145-bis-c (definicion). -/
def a_145_bis_c : List Norma := [
  { articulo := "145-bis-c", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_dotacion_seguridad_buceo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "145-bis-c", inciso := 2, modalidad := .obligacion, sujeto := "ministerio", conducta := "fijar_integracion_minima_dotacion_seguridad",
    condiciones := [], excepciones := [], remiteA := ["145-bis-b"] },
  { articulo := "145-bis-c", inciso := 3, modalidad := .definicion, sujeto := "partes", conducta := "computar_dotacion_minima_embarcacion",
    condiciones := ["dotacion_seguridad_trasladada_por_agua"], excepciones := [], remiteA := [] }
]

/-- Art. 145-bis-d (deontico). -/
def a_145_bis_d : List Norma := [
  { articulo := "145-bis-d", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "mantener_dotacion_seguridad_buceo",
    condiciones := [], excepciones := [], remiteA := ["184", "145-bis-b"] },
  { articulo := "145-bis-d", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "supervisar_actividades_buceo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "145-bis-d", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "afectar_descanso_buzos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 145-bis-e (deontico). -/
def a_145_bis_e : List Norma := [
  { articulo := "145-bis-e", inciso := 1, modalidad := .obligacion, sujeto := "empresa_principal", conducta := "proteger_vida_y_salud_trabajadores",
    condiciones := ["buceo_en_subcontratacion_o_servicios_transitorios"], excepciones := [], remiteA := ["183-e"] },
  { articulo := "145-bis-e", inciso := 2, modalidad := .obligacion, sujeto := "empresa_principal", conducta := "supervisar_equipamiento_buceo",
    condiciones := ["buceo_en_subcontratacion_o_servicios_transitorios"], excepciones := [], remiteA := [] },
  { articulo := "145-bis-e", inciso := 2, modalidad := .permiso, sujeto := "empresa_principal", conducta := "proveer_equipos_buceo",
    condiciones := ["buceo_en_subcontratacion_o_servicios_transitorios"], excepciones := [], remiteA := [] },
  { articulo := "145-bis-e", inciso := 3, modalidad := .obligacion, sujeto := "empresa_principal", conducta := "contar_procedimientos_seguridad_buceo",
    condiciones := ["buceo_en_subcontratacion_o_servicios_transitorios"], excepciones := [], remiteA := ["145-bis-b"] },
  { articulo := "145-bis-e", inciso := 4, modalidad := .obligacion, sujeto := "empresa_principal", conducta := "velar_gestion_riesgos_contratistas",
    condiciones := ["buceo_en_subcontratacion_o_servicios_transitorios"], excepciones := [], remiteA := [] },
  { articulo := "145-bis-e", inciso := 5, modalidad := .presuncion, sujeto := "empresa_principal", conducta := "responder_solidariamente_indemnizaciones",
    condiciones := ["buceo_en_instalaciones_de_empresa_duena_o_usuaria", "lesion_o_muerte_de_buzo"], excepciones := [], remiteA := [] }
]

/-- Art. 145-bis-f (deontico). -/
def a_145_bis_f : List Norma := [
  { articulo := "145-bis-f", inciso := 1, modalidad := .obligacion, sujeto := "otro:organismo_administrador_ley_16744", conducta := "entregar_guia_buceo_seguro",
    condiciones := [], excepciones := [], remiteA := ["ley-16744"] },
  { articulo := "145-bis-f", inciso := 2, modalidad := .competencia, sujeto := "otro:superintendencia_seguridad_social", conducta := "dictar_directrices_asistencia_tecnica_buceo",
    condiciones := [], excepciones := [], remiteA := ["ley-16744"] }
]

/-- Art. 145-bis-g (deontico). -/
def a_145_bis_g : List Norma := [
  { articulo := "145-bis-g", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "controlar_tiempos_inmersion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "145-bis-g", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "mantener_registro_electronico_buceo",
    condiciones := [], excepciones := [], remiteA := ["145-bis-b"] },
  { articulo := "145-bis-g", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "mantener_registro_a_disposicion_fiscalizacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "145-bis-g", inciso := 4, modalidad := .obligacion, sujeto := "empresa_principal", conducta := "supervisar_registro_buceo",
    condiciones := ["buceo_en_subcontratacion_o_servicios_transitorios"], excepciones := [], remiteA := ["145-bis-f"] },
  { articulo := "145-bis-g", inciso := 5, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "fijar_condiciones_registro_electronico",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "145-bis-g", inciso := 5, modalidad := .obligacion, sujeto := "empleador", conducta := "mantener_registro_asistencia",
    condiciones := [], excepciones := [], remiteA := ["33"] }
]

/-- Art. 145-a (definicion). -/
def a_145_a : List Norma := [
  { articulo := "145-a", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "celebrar_contrato_duracion_determinada",
    condiciones := ["trabajador_artes_y_espectaculos"], excepciones := ["contrato_indefinido"], remiteA := [] },
  { articulo := "145-a", inciso := 2, modalidad := .definicion, sujeto := "partes", conducta := "definir_trabajador_artes_y_espectaculos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "145-a", inciso := 3, modalidad := .prohibicion, sujeto := "empleador", conducta := "afectar_libertad_creacion_artista",
    condiciones := ["trabajador_artes_y_espectaculos", "creacion_de_obra"], excepciones := [], remiteA := [] }
]

/-- Art. 145-b (computable). -/
def a_145_b : List Norma := [
  { articulo := "145-b", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "escriturar_contrato",
    condiciones := ["trabajador_artes_y_espectaculos", "contrato_menor_30_dias"], excepciones := [], remiteA := [] },
  { articulo := "145-b", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "escriturar_contrato",
    condiciones := ["trabajador_artes_y_espectaculos", "contrato_menor_3_dias"], excepciones := [], remiteA := [] }
]

/-- Art. 145-c (computable). -/
def a_145_c : List Norma := [
  { articulo := "145-c", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "exceder_jornada_ordinaria_diaria",
    condiciones := ["trabajador_artes_y_espectaculos"], excepciones := [], remiteA := ["22"] }
]

/-- Art. 145-d (computable). -/
def a_145_d : List Norma := [
  { articulo := "145-d", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_descanso_compensatorio",
    condiciones := ["trabajador_artes_y_espectaculos", "trabajo_en_domingo_o_festivo"], excepciones := [], remiteA := ["36"] },
  { articulo := "145-d", inciso := 2, modalidad := .permiso, sujeto := "partes", conducta := "acordar_distribucion_descansos_acumulados",
    condiciones := ["trabajador_artes_y_espectaculos", "acumula_mas_de_un_descanso_semanal"], excepciones := [], remiteA := ["32"] }
]

/-- Art. 145-e (deontico). -/
def a_145_e : List Norma := [
  { articulo := "145-e", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "determinar_horario_con_anticipacion",
    condiciones := ["trabajador_artes_y_espectaculos"], excepciones := [], remiteA := [] }
]

/-- Art. 145-f (deontico). -/
def a_145_f : List Norma := [
  { articulo := "145-f", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "costear_traslado_alimentacion_alojamiento",
    condiciones := ["trabajador_artes_y_espectaculos", "obra_en_ciudad_distinta_al_domicilio"], excepciones := [], remiteA := [] }
]

/-- Art. 145-g (deontico). -/
def a_145_g : List Norma := [
  { articulo := "145-g", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_remuneracion",
    condiciones := ["trabajador_artes_y_espectaculos", "contrato_menor_30_dias"], excepciones := [], remiteA := [] }
]

/-- Art. 145-h (remision). -/
def a_145_h : List Norma := [
  { articulo := "145-h", inciso := 1, modalidad := .obligacion, sujeto := "otro:empresa_mandante", conducta := "responder_subsidiariamente_obligaciones_laborales",
    condiciones := ["trabajador_artes_y_espectaculos", "obra_por_cuenta_de_otra_empresa"], excepciones := [], remiteA := ["64", "64-bis"] }
]

/-- Art. 145-i (deontico). -/
def a_145_i : List Norma := [
  { articulo := "145-i", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "explotar_imagen_trabajador",
    condiciones := ["trabajador_artes_y_espectaculos", "fin_distinto_al_objeto_del_contrato"], excepciones := ["autorizacion_expresa_trabajador"], remiteA := [] }
]

/-- Art. 145-j (deontico). -/
def a_145_j : List Norma := [
  { articulo := "145-j", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "excluir_arbitrariamente_de_ensayos",
    condiciones := ["trabajador_artes_y_espectaculos"], excepciones := [], remiteA := [] }
]

/-- Art. 145-k (programatico). -/
def a_145_k : List Norma := [
  { articulo := "145-k", inciso := 1, modalidad := .otra, sujeto := "trabajador", conducta := "conservar_propiedad_intelectual",
    condiciones := ["trabajador_artes_y_espectaculos"], excepciones := [], remiteA := [] }
]

/-- Art. 146 (definicion). -/
def a_146 : List Norma := [
  { articulo := "146", inciso := 1, modalidad := .definicion, sujeto := "trabajador", conducta := "definir_trabajador_casa_particular",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "146", inciso := 2, modalidad := .definicion, sujeto := "trabajador", conducta := "definir_trabajador_casa_particular",
    condiciones := ["institucion_beneficencia_con_beneficios_de_hogar"], excepciones := [], remiteA := [] },
  { articulo := "146", inciso := 3, modalidad := .competencia, sujeto := "inspeccion_del_trabajo", conducta := "calificar_trabajador_casa_particular",
    condiciones := ["duda_sobre_calificacion"], excepciones := [], remiteA := [] },
  { articulo := "146", inciso := 4, modalidad := .definicion, sujeto := "trabajador", conducta := "definir_trabajador_casa_particular",
    condiciones := ["chofer_casa_particular"], excepciones := [], remiteA := [] }
]

/-- Art. 146-bis (deontico). -/
def a_146_bis : List Norma := [
  { articulo := "146-bis", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "incluir_estipulaciones_contrato",
    condiciones := ["trabajador_casa_particular"], excepciones := [], remiteA := ["10"] }
]

/-- Art. 146-ter (procedimental). -/
def a_146_ter : List Norma := [
  { articulo := "146-ter", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "entregar_copia_contrato",
    condiciones := ["trabajador_casa_particular"], excepciones := [], remiteA := [] },
  { articulo := "146-ter", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "registrar_contrato_inspeccion",
    condiciones := ["trabajador_casa_particular"], excepciones := [], remiteA := [] },
  { articulo := "146-ter", inciso := 1, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "reservar_identidad_y_domicilio",
    condiciones := ["trabajador_casa_particular"], excepciones := [], remiteA := [] },
  { articulo := "146-ter", inciso := 2, modalidad := .permiso, sujeto := "empleador", conducta := "solicitar_comparecencia_alternativa_fiscalizacion",
    condiciones := ["trabajador_casa_particular", "requerido_por_inspector_en_domicilio"], excepciones := [], remiteA := [] }
]

/-- Art. 147 (computable). -/
def a_147 : List Norma := [
  { articulo := "147", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "resolver_contrato_periodo_prueba",
    condiciones := ["trabajador_casa_particular", "primeras_dos_semanas"], excepciones := [], remiteA := [] }
]

/-- Art. 148 (deontico). -/
def a_148 : List Norma := [
  { articulo := "148", inciso := 1, modalidad := .obligacion, sujeto := "otro:parientes_jefe_de_hogar", conducta := "responder_solidariamente_obligaciones_laborales",
    condiciones := ["trabajador_casa_particular", "fallecimiento_jefe_de_hogar", "parientes_continuan_viviendo_en_casa"], excepciones := [], remiteA := [] }
]

/-- Art. 149 (computable). -/
def a_149 : List Norma := [
  { articulo := "149", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "exceder_jornada_ordinaria_semanal",
    condiciones := ["trabajador_casa_particular", "puertas_afuera"], excepciones := ["149"], remiteA := [] },
  { articulo := "149", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "distribuir_jornada_semanal",
    condiciones := ["trabajador_casa_particular", "puertas_afuera"], excepciones := [], remiteA := [] },
  { articulo := "149", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_colacion",
    condiciones := ["trabajador_casa_particular", "puertas_afuera"], excepciones := [], remiteA := ["34"] },
  { articulo := "149", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "pactar_horas_extraordinarias",
    condiciones := ["trabajador_casa_particular", "puertas_afuera", "jornada_hasta_30_horas_semanales"], excepciones := [], remiteA := ["32"] },
  { articulo := "149", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "exceder_extension_jornada_diaria",
    condiciones := ["trabajador_casa_particular", "puertas_afuera"], excepciones := [], remiteA := [] },
  { articulo := "149", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_descanso_diario",
    condiciones := ["trabajador_casa_particular", "puertas_adentro"], excepciones := [], remiteA := [] }
]

/-- Art. 150 (computable). -/
def a_150 : List Norma := [
  { articulo := "150", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_descanso_semanal",
    condiciones := ["trabajador_casa_particular", "puertas_afuera"], excepciones := [], remiteA := ["35"] },
  { articulo := "150", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_descanso_semanal",
    condiciones := ["trabajador_casa_particular", "puertas_adentro"], excepciones := [], remiteA := [] },
  { articulo := "150", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_descanso_sabado",
    condiciones := ["trabajador_casa_particular", "puertas_adentro"], excepciones := [], remiteA := [] },
  { articulo := "150", inciso := 2, modalidad := .prohibicion, sujeto := "partes", conducta := "compensar_descanso_en_dinero",
    condiciones := ["trabajador_casa_particular", "puertas_adentro", "relacion_laboral_vigente"], excepciones := ["termino_contrato_antes_de_ejercer"], remiteA := ["73"] },
  { articulo := "150", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_descanso_festivo",
    condiciones := ["trabajador_casa_particular", "puertas_adentro"], excepciones := [], remiteA := [] },
  { articulo := "150", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_dias_libre_disposicion",
    condiciones := ["trabajador_casa_particular", "puertas_adentro"], excepciones := [], remiteA := ["73"] },
  { articulo := "150", inciso := 3, modalidad := .derecho, sujeto := "trabajador", conducta := "no_reiniciar_labores_antes_de_jornada_siguiente",
    condiciones := ["trabajador_casa_particular"], excepciones := [], remiteA := [] }
]

/-- Art. 151 (deontico). -/
def a_151 : List Norma := [
  { articulo := "151", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_remuneracion",
    condiciones := ["trabajador_casa_particular"], excepciones := [], remiteA := [] },
  { articulo := "151", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "proporcionar_alimentacion_y_habitacion",
    condiciones := ["trabajador_casa_particular"], excepciones := [], remiteA := [] }
]

/-- Art. 151-bis (deontico). -/
def a_151_bis : List Norma := [
  { articulo := "151-bis", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "exigir_uniforme_en_espacios_publicos",
    condiciones := ["trabajador_casa_particular"], excepciones := [], remiteA := [] }
]

/-- Art. 152 (computable). -/
def a_152 : List Norma := [
  { articulo := "152", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "avisar_enfermedad_a_seguridad_social",
    condiciones := ["trabajador_casa_particular", "enfermedad_trabajador"], excepciones := [], remiteA := [] },
  { articulo := "152", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "conservar_cargo_trabajador_enfermo",
    condiciones := ["trabajador_casa_particular", "enfermedad_trabajador"], excepciones := [], remiteA := [] },
  { articulo := "152", inciso := 2, modalidad := .permiso, sujeto := "partes", conducta := "terminar_contrato",
    condiciones := ["trabajador_casa_particular", "enfermedad_contagiosa_calificada"], excepciones := [], remiteA := [] }
]

/-- Art. 152-bis (computable). -/
def a_152_bis : List Norma := [
  { articulo := "152-bis", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_descanso_diario",
    condiciones := ["trabajador_cuerpo_bomberos", "vive_en_dependencias_empleador"], excepciones := [], remiteA := ["149"] },
  { articulo := "152-bis", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "compensar_descanso_interrumpido",
    condiciones := ["trabajador_cuerpo_bomberos", "acto_de_servicio_o_emergencia"], excepciones := [], remiteA := [] },
  { articulo := "152-bis", inciso := 3, modalidad := .prohibicion, sujeto := "empleador", conducta := "exceder_jornada_ordinaria_diaria",
    condiciones := ["cuartelero_conductor_bomberos", "no_vive_en_dependencias"], excepciones := [], remiteA := [] }
]

/-- Art. 152-bis-a (definicion). -/
def a_152_bis_a : List Norma := [
  { articulo := "152-bis-a", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_ambito_futbol_profesional",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 152-bis-b (definicion). -/
def a_152_bis_b : List Norma := [
  { articulo := "152-bis-b", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_deportista_profesional",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "152-bis-b", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_trabajador_actividades_conexas",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "152-bis-b", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_entidad_deportiva",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "152-bis-b", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_entidad_superior_deportiva",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "152-bis-b", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_temporada_deportiva",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 152-bis-c (procedimental). -/
def a_152_bis_c : List Norma := [
  { articulo := "152-bis-c", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "escriturar_contrato",
    condiciones := ["deportista_profesional"], excepciones := [], remiteA := ["9"] },
  { articulo := "152-bis-c", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "incluir_estipulaciones_contrato",
    condiciones := ["deportista_profesional"], excepciones := [], remiteA := [] }
]

/-- Art. 152-bis-d (computable). -/
def a_152_bis_d : List Norma := [
  { articulo := "152-bis-d", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "celebrar_contrato_duracion_determinada",
    condiciones := ["deportista_profesional"], excepciones := [], remiteA := [] },
  { articulo := "152-bis-d", inciso := 2, modalidad := .obligacion, sujeto := "partes", conducta := "renovar_contrato_con_acuerdo_escrito",
    condiciones := ["deportista_profesional"], excepciones := [], remiteA := [] }
]

/-- Art. 152-bis-e (deontico). -/
def a_152_bis_e : List Norma := [
  { articulo := "152-bis-e", inciso := 1, modalidad := .obligacion, sujeto := "otro:entidad_deportiva_contratante", conducta := "pagar_indemnizacion_formacion",
    condiciones := ["deportista_profesional", "primer_contrato_profesional_con_entidad_no_formadora"], excepciones := [], remiteA := [] },
  { articulo := "152-bis-e", inciso := 2, modalidad := .otra, sujeto := "otro:entidad_superior_deportiva", conducta := "fijar_indemnizacion_formacion_proporcional",
    condiciones := ["deportista_profesional"], excepciones := [], remiteA := [] }
]

/-- Art. 152-bis-f (deontico). -/
def a_152_bis_f : List Norma := [
  { articulo := "152-bis-f", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "explotar_imagen_trabajador",
    condiciones := ["deportista_profesional", "fin_distinto_al_objeto_del_contrato"], excepciones := ["autorizacion_expresa_trabajador"], remiteA := [] },
  { articulo := "152-bis-f", inciso := 2, modalidad := .otra, sujeto := "partes", conducta := "pactar_beneficios_explotacion_imagen",
    condiciones := ["deportista_profesional"], excepciones := [], remiteA := [] }
]

/-- Art. 152-bis-g (deontico). -/
def a_152_bis_g : List Norma := [
  { articulo := "152-bis-g", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "simular_beneficios_laborales",
    condiciones := ["deportista_profesional"], excepciones := [], remiteA := ["152-bis-l"] }
]

/-- Art. 152-bis-h (computable). -/
def a_152_bis_h : List Norma := [
  { articulo := "152-bis-h", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_remuneracion",
    condiciones := ["deportista_profesional"], excepciones := [], remiteA := [] },
  { articulo := "152-bis-h", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_premios_deportivos",
    condiciones := ["deportista_profesional"], excepciones := [], remiteA := [] }
]

/-- Art. 152-bis-i (computable). -/
def a_152_bis_i : List Norma := [
  { articulo := "152-bis-i", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "ceder_temporalmente_deportista",
    condiciones := ["deportista_profesional", "aceptacion_expresa_deportista"], excepciones := [], remiteA := [] },
  { articulo := "152-bis-i", inciso := 2, modalidad := .otra, sujeto := "partes", conducta := "suspender_contrato_por_cesion",
    condiciones := ["deportista_profesional", "cesion_temporal"], excepciones := [], remiteA := [] },
  { articulo := "152-bis-i", inciso := 3, modalidad := .obligacion, sujeto := "otro:entidad_cedente", conducta := "responder_subsidiariamente_obligaciones_laborales",
    condiciones := ["deportista_profesional", "cesion_temporal"], excepciones := [], remiteA := [] },
  { articulo := "152-bis-i", inciso := 4, modalidad := .definicion, sujeto := "partes", conducta := "definir_indemnizacion_terminacion_anticipada_deportiva",
    condiciones := ["deportista_profesional"], excepciones := [], remiteA := [] },
  { articulo := "152-bis-i", inciso := 5, modalidad := .derecho, sujeto := "trabajador", conducta := "percibir_parte_indemnizacion_transferencia",
    condiciones := ["deportista_profesional"], excepciones := [], remiteA := [] },
  { articulo := "152-bis-i", inciso := 6, modalidad := .derecho, sujeto := "trabajador", conducta := "obtener_libertad_de_accion",
    condiciones := ["deportista_profesional", "termino_contrato"], excepciones := [], remiteA := [] }
]

/-- Art. 152-bis-j (procedimental). -/
def a_152_bis_j : List Norma := [
  { articulo := "152-bis-j", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "informar_cumplimiento_obligaciones_laborales",
    condiciones := ["deportista_profesional"], excepciones := [], remiteA := [] },
  { articulo := "152-bis-j", inciso := 2, modalidad := .obligacion, sujeto := "otro:entidad_superior_deportiva", conducta := "retener_y_pagar_por_subrogacion",
    condiciones := ["deportista_profesional", "club_no_acredita_cumplimiento", "requerimiento_trabajador"], excepciones := [], remiteA := [] },
  { articulo := "152-bis-j", inciso := 3, modalidad := .otra, sujeto := "empleador", conducta := "acreditar_cumplimiento_obligaciones_laborales",
    condiciones := ["deportista_profesional"], excepciones := [], remiteA := ["183-c"] }
]

/-- Art. 152-bis-k (deontico). -/
def a_152_bis_k : List Norma := [
  { articulo := "152-bis-k", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "confeccionar_reglamento_interno",
    condiciones := ["deportista_profesional"], excepciones := [], remiteA := ["153"] },
  { articulo := "152-bis-k", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "sancionar_conductas_extradeportivas",
    condiciones := ["deportista_profesional"], excepciones := [], remiteA := [] },
  { articulo := "152-bis-k", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "sancionar_con_reduccion_descanso_o_exclusion_entrenamiento",
    condiciones := ["deportista_profesional"], excepciones := [], remiteA := [] },
  { articulo := "152-bis-k", inciso := 3, modalidad := .derecho, sujeto := "trabajador", conducta := "expresar_opiniones_profesionales",
    condiciones := ["deportista_profesional"], excepciones := [], remiteA := [] }
]

/-- Art. 152-bis-l (remision). -/
def a_152_bis_l : List Norma := [
  { articulo := "152-bis-l", inciso := 1, modalidad := .sancion, sujeto := "empleador", conducta := "infringir_normas_deportistas_profesionales",
    condiciones := ["deportista_profesional"], excepciones := [], remiteA := ["506"] }
]

/-- Art. 152-ter (definicion). -/
def a_152_ter : List Norma := [
  { articulo := "152-ter", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_ambito_tripulantes_aereos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "152-ter", inciso := 2, modalidad := .otra, sujeto := "partes", conducta := "aplicar_codigo_supletoriamente",
    condiciones := ["tripulante_vuelo_o_cabina"], excepciones := [], remiteA := [] }
]

/-- Art. 152-ter-a (definicion). -/
def a_152_ter_a : List Norma := [
  { articulo := "152-ter-a", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_tripulacion_vuelo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "152-ter-a", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "planificar_rol_vuelo_horas_minimas_licencia",
    condiciones := ["tripulante_vuelo_o_cabina", "licencia_requiere_horas_minimas"], excepciones := [], remiteA := [] },
  { articulo := "152-ter-a", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_tripulacion_cabina",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "152-ter-a", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_periodo_servicio_vuelo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "152-ter-a", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_periodo_servicio",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "152-ter-a", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_tiempo_vuelo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "152-ter-a", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_rol_vuelo",
    condiciones := [], excepciones := [], remiteA := ["10"] }
]

/-- Art. 152-ter-b (definicion). -/
def a_152_ter_b : List Norma := [
  { articulo := "152-ter-b", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_jornada_mensual_tripulantes",
    condiciones := ["tripulante_vuelo_o_cabina"], excepciones := [], remiteA := [] }
]

/-- Art. 152-ter-c (computable). -/
def a_152_ter_c : List Norma := [
  { articulo := "152-ter-c", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "entregar_rol_vuelo",
    condiciones := ["tripulante_vuelo_o_cabina"], excepciones := [], remiteA := [] },
  { articulo := "152-ter-c", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "modificar_rol_vuelo",
    condiciones := ["tripulante_vuelo_o_cabina"], excepciones := ["afecta_dias_libres_programados"], remiteA := [] },
  { articulo := "152-ter-c", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "percibir_remuneracion_horas_programadas",
    condiciones := ["tripulante_vuelo_o_cabina", "remuneracion_por_horas_de_vuelo", "cambio_rol_vuelo"], excepciones := [], remiteA := [] },
  { articulo := "152-ter-c", inciso := 3, modalidad := .obligacion, sujeto := "partes", conducta := "compensar_dias_libres_afectados",
    condiciones := ["tripulante_vuelo_o_cabina", "fuerza_mayor_o_caso_fortuito", "fuera_de_residencia"], excepciones := [], remiteA := [] },
  { articulo := "152-ter-c", inciso := 4, modalidad := .definicion, sujeto := "partes", conducta := "definir_cambio_rol_vuelo",
    condiciones := ["tripulante_vuelo_o_cabina", "solicitud_del_trabajador"], excepciones := [], remiteA := [] }
]

/-- Art. 152-ter-d (computable). -/
def a_152_ter_d : List Norma := [
  { articulo := "152-ter-d", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "exceder_jornada_ordinaria_mensual",
    condiciones := ["tripulante_vuelo_o_cabina"], excepciones := [], remiteA := [] },
  { articulo := "152-ter-d", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "exceder_jornada_ordinaria_mensual",
    condiciones := ["tripulante_vuelo_o_cabina", "servicio_en_tierra_7_o_mas_dias_mes"], excepciones := [], remiteA := [] },
  { articulo := "152-ter-d", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "exceder_jornada_ordinaria_diaria",
    condiciones := ["tripulante_vuelo_o_cabina"], excepciones := ["contingencia_meteorologica_medica_o_mantenimiento_mel"], remiteA := [] },
  { articulo := "152-ter-d", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_recargo_horas_extension_jornada",
    condiciones := ["tripulante_vuelo_o_cabina", "jornada_extendida_por_contingencia"], excepciones := [], remiteA := [] }
]

/-- Art. 152-ter-e (computable). -/
def a_152_ter_e : List Norma := [
  { articulo := "152-ter-e", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_remuneracion_periodo_servicio_tierra",
    condiciones := ["tripulante_vuelo_o_cabina", "remuneracion_por_horas_de_vuelo"], excepciones := [], remiteA := [] },
  { articulo := "152-ter-e", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "percibir_remuneracion_promedio_servicio_extranjero",
    condiciones := ["tripulante_vuelo_o_cabina", "remuneracion_por_horas_de_vuelo", "servicio_en_tierra_en_extranjero"], excepciones := [], remiteA := [] }
]

/-- Art. 152-ter-f (computable). -/
def a_152_ter_f : List Norma := [
  { articulo := "152-ter-f", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_jornada_especial_tripulantes",
    condiciones := ["tripulante_vuelo_o_cabina"], excepciones := [], remiteA := [] },
  { articulo := "152-ter-f", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_descanso_a_bordo",
    condiciones := ["tripulante_vuelo_o_cabina", "jornada_especial", "periodo_servicio_vuelo_mayor_12_horas"], excepciones := [], remiteA := [] },
  { articulo := "152-ter-f", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "pactar_mejoras_descanso_a_bordo",
    condiciones := ["tripulante_vuelo_o_cabina", "jornada_especial"], excepciones := [], remiteA := [] },
  { articulo := "152-ter-f", inciso := 2, modalidad := .permiso, sujeto := "empleador", conducta := "programar_vuelo_ida_y_regreso_misma_tripulacion",
    condiciones := ["tripulante_vuelo_o_cabina", "jornada_especial", "sin_reparos_dgac", "acuerdo_trabajadores_registrado"], excepciones := [], remiteA := [] }
]

/-- Art. 152-ter-g (computable). -/
def a_152_ter_g : List Norma := [
  { articulo := "152-ter-g", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_descanso_a_bordo",
    condiciones := ["tripulante_vuelo", "relevado_de_controles"], excepciones := [], remiteA := [] },
  { articulo := "152-ter-g", inciso := 1, modalidad := .prohibicion, sujeto := "trabajador", conducta := "estar_al_mando_de_controles_en_exceso",
    condiciones := ["tripulante_vuelo"], excepciones := [], remiteA := [] },
  { articulo := "152-ter-g", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_descanso_posterior_jornada_especial",
    condiciones := ["tripulante_vuelo_o_cabina", "jornada_especial"], excepciones := [], remiteA := [] }
]

/-- Art. 152-ter-h (computable). -/
def a_152_ter_h : List Norma := [
  { articulo := "152-ter-h", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "programar_noches_fuera_de_residencia_en_exceso",
    condiciones := ["tripulante_vuelo_o_cabina"], excepciones := ["comision_especial_en_extranjero"], remiteA := [] },
  { articulo := "152-ter-h", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_descanso_tras_dias_continuos",
    condiciones := ["tripulante_vuelo_o_cabina"], excepciones := ["clausula_libre_eleccion_roles_vuelo"], remiteA := [] },
  { articulo := "152-ter-h", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "exigir_trabajo_mas_de_10_dias_continuos",
    condiciones := ["tripulante_vuelo_o_cabina"], excepciones := ["clausula_libre_eleccion_roles_vuelo"], remiteA := [] },
  { articulo := "152-ter-h", inciso := 3, modalidad := .otra, sujeto := "partes", conducta := "excluir_reglas_descanso_por_libre_eleccion",
    condiciones := ["tripulante_vuelo_o_cabina", "clausula_libre_eleccion_roles_vuelo"], excepciones := [], remiteA := [] }
]

/-- Art. 152-ter-i (computable). -/
def a_152_ter_i : List Norma := [
  { articulo := "152-ter-i", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "establecer_turno_reten",
    condiciones := ["tripulante_vuelo_o_cabina"], excepciones := [], remiteA := [] },
  { articulo := "152-ter-i", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "compensar_periodo_reten",
    condiciones := ["tripulante_vuelo_o_cabina"], excepciones := ["reten_incluido_en_remuneracion"], remiteA := [] }
]

/-- Art. 152-ter-j (deontico). -/
def a_152_ter_j : List Norma := [
  { articulo := "152-ter-j", inciso := 1, modalidad := .prohibicion, sujeto := "partes", conducta := "pactar_horas_extraordinarias",
    condiciones := ["tripulante_vuelo_o_cabina"], excepciones := ["labores_en_tierra"], remiteA := [] },
  { articulo := "152-ter-j", inciso := 2, modalidad := .prohibicion, sujeto := "partes", conducta := "imputar_descansos_al_feriado",
    condiciones := ["tripulante_vuelo_o_cabina"], excepciones := [], remiteA := [] }
]

/-- Art. 152-ter-k (computable). -/
def a_152_ter_k : List Norma := [
  { articulo := "152-ter-k", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_descanso_dominical",
    condiciones := ["tripulante_vuelo_o_cabina"], excepciones := [], remiteA := [] },
  { articulo := "152-ter-k", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_descanso_mensual_continuo",
    condiciones := ["tripulante_vuelo_o_cabina"], excepciones := ["clausula_libre_eleccion_roles_vuelo"], remiteA := [] },
  { articulo := "152-ter-k", inciso := 3, modalidad := .otra, sujeto := "partes", conducta := "excluir_reglas_descanso_por_libre_eleccion",
    condiciones := ["tripulante_vuelo_o_cabina", "clausula_libre_eleccion_roles_vuelo"], excepciones := [], remiteA := [] }
]

/-- Art. 152-ter-l (computable). -/
def a_152_ter_l : List Norma := [
  { articulo := "152-ter-l", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_descanso_compensatorio",
    condiciones := ["tripulante_vuelo_o_cabina", "trabajo_en_festivo"], excepciones := [], remiteA := ["32"] }
]

/-- Art. 152-ter-m (deontico). -/
def a_152_ter_m : List Norma := [
  { articulo := "152-ter-m", inciso := 1, modalidad := .derecho, sujeto := "trabajadora", conducta := "alimentar_hijo_menor_dos_anios",
    condiciones := ["tripulante_vuelo_o_cabina", "retorno_post_natal"], excepciones := [], remiteA := ["206"] },
  { articulo := "152-ter-m", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "extender_condiciones_pactadas_colectivamente",
    condiciones := ["tripulante_vuelo_o_cabina"], excepciones := [], remiteA := [] },
  { articulo := "152-ter-m", inciso := 2, modalidad := .prohibicion, sujeto := "partes", conducta := "disminuir_remuneracion",
    condiciones := ["tripulante_vuelo_o_cabina", "pacto_alimentacion"], excepciones := [], remiteA := [] }
]

/-- Art. 152-quater (definicion). -/
def a_152_quater : List Norma := [
  { articulo := "152-quater", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_contrato_centro_contacto",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 152-quater-a (deontico). -/
def a_152_quater_a : List Norma := [
  { articulo := "152-quater-a", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "incluir_estipulaciones_contrato",
    condiciones := ["trabajador_centro_contacto"], excepciones := [], remiteA := ["10"] },
  { articulo := "152-quater-a", inciso := 2, modalidad := .obligacion, sujeto := "partes", conducta := "pactar_operaciones_remuneradas_en_contrato",
    condiciones := ["trabajador_centro_contacto"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-a", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "imponer_metas_no_objetivas",
    condiciones := ["trabajador_centro_contacto"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-a", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "efectuar_descuentos_arbitrarios",
    condiciones := ["trabajador_centro_contacto"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-a", inciso := 3, modalidad := .obligacion, sujeto := "partes", conducta := "modificar_remuneracion_variable_por_anexo",
    condiciones := ["trabajador_centro_contacto"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-a", inciso := 4, modalidad := .obligacion, sujeto := "empleador", conducta := "detallar_liquidacion_remuneraciones",
    condiciones := ["trabajador_centro_contacto"], excepciones := [], remiteA := ["54-bis"] }
]

/-- Art. 152-quater-b (computable). -/
def a_152_quater_b : List Norma := [
  { articulo := "152-quater-b", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "fijar_turnos_con_anticipacion",
    condiciones := ["trabajador_centro_contacto", "empresa_proceso_continuo"], excepciones := ["contratado_para_horario_nocturno"], remiteA := ["38"] }
]

/-- Art. 152-quater-c (computable). -/
def a_152_quater_c : List Norma := [
  { articulo := "152-quater-c", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "interrumpir_entre_atenciones",
    condiciones := ["trabajador_centro_contacto", "conexion_continua"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-c", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_pausas_en_jornada",
    condiciones := ["trabajador_centro_contacto", "conexion_continua"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-c", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "disminuir_remuneracion",
    condiciones := ["trabajador_centro_contacto", "pausas_o_uso_servicios_higienicos"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-c", inciso := 3, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_colacion",
    condiciones := ["trabajador_centro_contacto"], excepciones := [], remiteA := ["34"] }
]

/-- Art. 152-quater-d (deontico). -/
def a_152_quater_d : List Norma := [
  { articulo := "152-quater-d", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "usar_clave_personal_trabajador",
    condiciones := ["trabajador_centro_contacto"], excepciones := [], remiteA := ["485"] }
]

/-- Art. 152-quater-e (remision). -/
def a_152_quater_e : List Norma := [
  { articulo := "152-quater-e", inciso := 1, modalidad := .competencia, sujeto := "ministerio", conducta := "dictar_reglamento_condiciones_centros_contacto",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 152-quater-f (deontico). -/
def a_152_quater_f : List Norma := [
  { articulo := "152-quater-f", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "realizar_examenes_medicos_preventivos",
    condiciones := ["trabajador_centro_contacto", "antiguedad_6_meses_continuos"], excepciones := [], remiteA := ["ley-16744"] },
  { articulo := "152-quater-f", inciso := 2, modalidad := .competencia, sujeto := "ministerio", conducta := "dictar_reglamento_condiciones_ergonomicas",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "152-quater-f", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_pasajes_examenes",
    condiciones := ["trabajador_centro_contacto"], excepciones := [], remiteA := [] }
]

/-- Art. 152-quater-g (definicion). -/
def a_152_quater_g : List Norma := [
  { articulo := "152-quater-g", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "pactar_trabajo_a_distancia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "152-quater-g", inciso := 1, modalidad := .prohibicion, sujeto := "partes", conducta := "menoscabar_derechos_trabajador",
    condiciones := ["trabajo_a_distancia_o_teletrabajo"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-g", inciso := 2, modalidad := .definicion, sujeto := "partes", conducta := "definir_trabajo_a_distancia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "152-quater-g", inciso := 3, modalidad := .definicion, sujeto := "partes", conducta := "definir_teletrabajo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "152-quater-g", inciso := 4, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_derechos_individuales_y_colectivos",
    condiciones := ["trabajo_a_distancia_o_teletrabajo"], excepciones := [], remiteA := [] }
]

/-- Art. 152-quater-h (deontico). -/
def a_152_quater_h : List Norma := [
  { articulo := "152-quater-h", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "determinar_lugar_prestacion_servicios",
    condiciones := ["trabajo_a_distancia_o_teletrabajo"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-h", inciso := 2, modalidad := .definicion, sujeto := "partes", conducta := "definir_trabajo_a_distancia",
    condiciones := ["lugar_designado_y_habilitado_por_empleador"], excepciones := [], remiteA := [] }
]

/-- Art. 152-quater-i (computable). -/
def a_152_quater_i : List Norma := [
  { articulo := "152-quater-i", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "revertir_a_trabajo_presencial",
    condiciones := ["trabajo_a_distancia_o_teletrabajo", "pactado_despues_del_inicio"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-i", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "imponer_trabajo_presencial_unilateralmente",
    condiciones := ["trabajo_a_distancia_o_teletrabajo", "relacion_iniciada_a_distancia"], excepciones := ["acuerdo_ambas_partes"], remiteA := [] }
]

/-- Art. 152-quater-j (computable). -/
def a_152_quater_j : List Norma := [
  { articulo := "152-quater-j", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "pactar_trabajo_a_distancia",
    condiciones := ["jornada_total_o_parcial"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-j", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "mantener_registro_asistencia",
    condiciones := ["trabajo_a_distancia_o_teletrabajo"], excepciones := [], remiteA := ["21", "33"] },
  { articulo := "152-quater-j", inciso := 3, modalidad := .permiso, sujeto := "partes", conducta := "pactar_distribucion_libre_jornada",
    condiciones := ["trabajo_a_distancia_o_teletrabajo", "naturaleza_funciones_lo_permite"], excepciones := [], remiteA := ["22", "28", "35"] },
  { articulo := "152-quater-j", inciso := 4, modalidad := .permiso, sujeto := "partes", conducta := "excluir_limitacion_jornada",
    condiciones := ["teletrabajo"], excepciones := [], remiteA := ["22"] },
  { articulo := "152-quater-j", inciso := 4, modalidad := .presuncion, sujeto := "empleador", conducta := "sujetar_a_jornada_ordinaria",
    condiciones := ["teletrabajo", "supervision_o_control_funcional"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-j", inciso := 5, modalidad := .permiso, sujeto := "trabajador", conducta := "elegir_alternativa_combinacion_presencial",
    condiciones := ["trabajo_a_distancia_o_teletrabajo", "jornada_mixta"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-j", inciso := 6, modalidad := .obligacion, sujeto := "empleador", conducta := "respetar_derecho_desconexion",
    condiciones := ["trabajo_a_distancia_o_teletrabajo", "distribucion_libre_o_excluido_de_jornada"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-j", inciso := 6, modalidad := .prohibicion, sujeto := "empleador", conducta := "enviar_comunicaciones_en_descanso",
    condiciones := ["trabajo_a_distancia_o_teletrabajo"], excepciones := [], remiteA := [] }
]

/-- Art. 152-quater-k (deontico). -/
def a_152_quater_k : List Norma := [
  { articulo := "152-quater-k", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "incluir_estipulaciones_contrato",
    condiciones := ["trabajo_a_distancia_o_teletrabajo"], excepciones := [], remiteA := ["10", "152-quater-h", "152-quater-i"] }
]

/-- Art. 152-quater-l (deontico). -/
def a_152_quater_l : List Norma := [
  { articulo := "152-quater-l", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "proporcionar_equipos_y_herramientas",
    condiciones := ["trabajo_a_distancia_o_teletrabajo"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-l", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "obligar_uso_bienes_propios_trabajador",
    condiciones := ["trabajo_a_distancia_o_teletrabajo"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-l", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "costear_operacion_y_mantencion_equipos",
    condiciones := ["trabajo_a_distancia_o_teletrabajo"], excepciones := [], remiteA := [] }
]

/-- Art. 152-quater-m (deontico). -/
def a_152_quater_m : List Norma := [
  { articulo := "152-quater-m", inciso := 1, modalidad := .competencia, sujeto := "ministerio", conducta := "dictar_reglamento_seguridad_teletrabajo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "152-quater-m", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "comunicar_condiciones_seguridad_puesto",
    condiciones := ["trabajo_a_distancia_o_teletrabajo", "domicilio_o_lugar_determinado"], excepciones := [], remiteA := ["184"] },
  { articulo := "152-quater-m", inciso := 3, modalidad := .prohibicion, sujeto := "empleador", conducta := "ingresar_domicilio_trabajador",
    condiciones := ["trabajo_a_distancia_o_teletrabajo", "servicios_en_domicilio"], excepciones := ["autorizacion_previa_morador"], remiteA := [] },
  { articulo := "152-quater-m", inciso := 4, modalidad := .permiso, sujeto := "empleador", conducta := "requerir_inspeccion_organismo_administrador",
    condiciones := ["trabajo_a_distancia_o_teletrabajo", "autorizacion_trabajador"], excepciones := [], remiteA := ["ley-16744"] },
  { articulo := "152-quater-m", inciso := 5, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "fiscalizar_puesto_teletrabajo",
    condiciones := ["trabajo_a_distancia_o_teletrabajo", "autorizacion_trabajador"], excepciones := [], remiteA := [] }
]

/-- Art. 152-quater-n (deontico). -/
def a_152_quater_n : List Norma := [
  { articulo := "152-quater-n", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "informar_riesgos_laborales",
    condiciones := ["trabajo_a_distancia_o_teletrabajo"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-n", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "capacitar_en_seguridad_y_salud",
    condiciones := ["trabajo_a_distancia_o_teletrabajo"], excepciones := [], remiteA := ["ley-16744"] },
  { articulo := "152-quater-n", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "informar_existencia_sindicatos",
    condiciones := ["trabajo_a_distancia_o_teletrabajo"], excepciones := [], remiteA := ["225"] }
]

/-- Art. 152-quater-ñ (deontico). -/
def a_152_quater_nn : List Norma := [
  { articulo := "152-quater-ñ", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "acceder_instalaciones_empresa",
    condiciones := ["trabajo_a_distancia_o_teletrabajo"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-ñ", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "garantizar_participacion_actividades_colectivas",
    condiciones := ["trabajo_a_distancia_o_teletrabajo"], excepciones := [], remiteA := [] }
]

/-- Art. 152-quater-o (procedimental). -/
def a_152_quater_o : List Norma := [
  { articulo := "152-quater-o", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "registrar_pacto_teletrabajo",
    condiciones := ["trabajo_a_distancia_o_teletrabajo"], excepciones := [], remiteA := ["ley-16744"] },
  { articulo := "152-quater-o", inciso := 2, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "regular_registro_pactos_teletrabajo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "152-quater-o", inciso := 3, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "fiscalizar_pactos_teletrabajo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 152-quater-o-bis (deontico). -/
def a_152_quater_o_bis : List Norma := [
  { articulo := "152-quater-o-bis", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "ofrecer_teletrabajo_a_cuidadores",
    condiciones := ["trabajador_cuidador_no_remunerado", "naturaleza_funciones_lo_permite"], excepciones := ["trabajador_con_poder_de_representacion"], remiteA := [] },
  { articulo := "152-quater-o-bis", inciso := 2, modalidad := .obligacion, sujeto := "trabajador", conducta := "acreditar_calidad_de_cuidador",
    condiciones := ["trabajador_cuidador_no_remunerado"], excepciones := [], remiteA := ["ley-20422:56", "ley-20379:5"] },
  { articulo := "152-quater-o-bis", inciso := 3, modalidad := .otra, sujeto := "empleador", conducta := "excluir_representantes_del_derecho",
    condiciones := ["trabajador_cuidador_no_remunerado", "trabajador_con_poder_de_representacion"], excepciones := [], remiteA := [] }
]

/-- Art. 152-quater-o-ter (procedimental). -/
def a_152_quater_o_ter : List Norma := [
  { articulo := "152-quater-o-ter", inciso := 1, modalidad := .obligacion, sujeto := "trabajador", conducta := "solicitar_teletrabajo_por_escrito",
    condiciones := ["trabajador_cuidador_no_remunerado"], excepciones := [], remiteA := ["152-quater-o-bis"] },
  { articulo := "152-quater-o-ter", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "responder_solicitud_teletrabajo",
    condiciones := ["trabajador_cuidador_no_remunerado"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-o-ter", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "rechazar_solicitud_teletrabajo",
    condiciones := ["trabajador_cuidador_no_remunerado", "funciones_incompatibles_o_sin_conectividad_o_lugar_inseguro"], excepciones := [], remiteA := ["152-quater-m"] },
  { articulo := "152-quater-o-ter", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "alterar_condiciones_por_ejercicio_derecho",
    condiciones := ["trabajador_cuidador_no_remunerado"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-o-ter", inciso := 2, modalidad := .obligacion, sujeto := "trabajador", conducta := "avisar_modificacion_distribucion",
    condiciones := ["trabajador_cuidador_no_remunerado"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-o-ter", inciso := 3, modalidad := .permiso, sujeto := "partes", conducta := "revertir_a_trabajo_presencial",
    condiciones := ["trabajador_cuidador_no_remunerado", "causa_sobreviniente"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-o-ter", inciso := 4, modalidad := .obligacion, sujeto := "empleador", conducta := "consignar_anexo_contrato",
    condiciones := ["trabajador_cuidador_no_remunerado"], excepciones := [], remiteA := ["152-quater-o-bis"] }
]

/-- Art. 152-quater-p (definicion). -/
def a_152_quater_p : List Norma := [
  { articulo := "152-quater-p", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_ambito_plataformas_digitales",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 152-quater-q (definicion). -/
def a_152_quater_q : List Norma := [
  { articulo := "152-quater-q", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_empresa_plataforma_digital",
    condiciones := [], excepciones := ["plataforma_solo_publica_anuncios"], remiteA := [] },
  { articulo := "152-quater-q", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_trabajador_plataforma_digital",
    condiciones := [], excepciones := [], remiteA := ["7"] }
]

/-- Art. 152-quater-r (remision). -/
def a_152_quater_r : List Norma := [
  { articulo := "152-quater-r", inciso := 1, modalidad := .otra, sujeto := "partes", conducta := "aplicar_codigo_supletoriamente",
    condiciones := ["trabajador_plataforma_dependiente"], excepciones := [], remiteA := ["7"] }
]

/-- Art. 152-quater-s (deontico). -/
def a_152_quater_s : List Norma := [
  { articulo := "152-quater-s", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "incluir_estipulaciones_contrato",
    condiciones := ["trabajador_plataforma_dependiente"], excepciones := [], remiteA := ["10"] },
  { articulo := "152-quater-s", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "designar_canal_reclamos_con_atencion_humana",
    condiciones := ["trabajador_plataforma_dependiente"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-s", inciso := 2, modalidad := .definicion, sujeto := "partes", conducta := "definir_lugar_trabajo",
    condiciones := ["trabajador_plataforma_dependiente"], excepciones := [], remiteA := ["10"] },
  { articulo := "152-quater-s", inciso := 3, modalidad := .obligacion, sujeto := "partes", conducta := "pactar_regimen_jornada",
    condiciones := ["trabajador_plataforma_dependiente"], excepciones := [], remiteA := ["10"] }
]

/-- Art. 152-quater-t (deontico). -/
def a_152_quater_t : List Norma := [
  { articulo := "152-quater-t", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "informar_riesgos_laborales",
    condiciones := ["trabajador_plataforma_dependiente"], excepciones := [], remiteA := [] }
]

/-- Art. 152-quater-u (computable). -/
def a_152_quater_u : List Norma := [
  { articulo := "152-quater-u", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_jornada_plataforma",
    condiciones := ["trabajador_plataforma_dependiente"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-u", inciso := 2, modalidad := .permiso, sujeto := "trabajador", conducta := "distribuir_libremente_jornada",
    condiciones := ["trabajador_plataforma_dependiente"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-u", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "mantener_registro_asistencia",
    condiciones := ["trabajador_plataforma_dependiente"], excepciones := [], remiteA := ["33"] },
  { articulo := "152-quater-u", inciso := 4, modalidad := .obligacion, sujeto := "empleador", conducta := "distinguir_jornada_pasiva_en_registro",
    condiciones := ["trabajador_plataforma_dependiente"], excepciones := [], remiteA := [] }
]

/-- Art. 152-quater-v (computable). -/
def a_152_quater_v : List Norma := [
  { articulo := "152-quater-v", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "pactar_remuneracion_por_servicios_prestados",
    condiciones := ["trabajador_plataforma_dependiente", "distribuye_libremente_jornada"], excepciones := [], remiteA := ["44"] },
  { articulo := "152-quater-v", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_remuneracion_minima_por_hora",
    condiciones := ["trabajador_plataforma_dependiente"], excepciones := [], remiteA := ["22"] },
  { articulo := "152-quater-v", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_diferencia_remuneracion_minima",
    condiciones := ["trabajador_plataforma_dependiente", "remuneracion_bajo_minimo"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-v", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "detallar_liquidacion_remuneraciones",
    condiciones := ["trabajador_plataforma_dependiente", "remuneracion_por_servicios"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-v", inciso := 4, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_remuneracion",
    condiciones := ["trabajador_plataforma_dependiente"], excepciones := [], remiteA := [] }
]

/-- Art. 152-quater-w (definicion). -/
def a_152_quater_w : List Norma := [
  { articulo := "152-quater-w", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_trabajador_plataforma_independiente",
    condiciones := [], excepciones := [], remiteA := ["7"] },
  { articulo := "152-quater-w", inciso := 2, modalidad := .obligacion, sujeto := "otro:empresa_plataforma_digital", conducta := "limitarse_a_coordinar_contacto",
    condiciones := ["trabajador_plataforma_independiente"], excepciones := [], remiteA := [] }
]

/-- Art. 152-quater-x (deontico). -/
def a_152_quater_x : List Norma := [
  { articulo := "152-quater-x", inciso := 1, modalidad := .obligacion, sujeto := "otro:empresa_plataforma_digital", conducta := "escriturar_contrato",
    condiciones := ["trabajador_plataforma_independiente"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-x", inciso := 1, modalidad := .obligacion, sujeto := "otro:empresa_plataforma_digital", conducta := "designar_canal_reclamos_con_atencion_humana",
    condiciones := ["trabajador_plataforma_independiente"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-x", inciso := 2, modalidad := .prohibicion, sujeto := "otro:empresa_plataforma_digital", conducta := "habilitar_trabajador_sin_conformidad",
    condiciones := ["trabajador_plataforma_independiente"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-x", inciso := 3, modalidad := .obligacion, sujeto := "otro:empresa_plataforma_digital", conducta := "entregar_copia_contrato",
    condiciones := ["trabajador_plataforma_independiente"], excepciones := [], remiteA := [] }
]

/-- Art. 152-quater-y (computable). -/
def a_152_quater_y : List Norma := [
  { articulo := "152-quater-y", inciso := 1, modalidad := .obligacion, sujeto := "otro:empresa_plataforma_digital", conducta := "pagar_honorarios",
    condiciones := ["trabajador_plataforma_independiente"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-y", inciso := 2, modalidad := .otra, sujeto := "otro:empresa_plataforma_digital", conducta := "retener_impuesto_honorarios",
    condiciones := ["trabajador_plataforma_independiente"], excepciones := [], remiteA := ["dl-824"] },
  { articulo := "152-quater-y", inciso := 3, modalidad := .obligacion, sujeto := "otro:empresa_plataforma_digital", conducta := "exigir_boleta_honorarios",
    condiciones := ["trabajador_plataforma_independiente"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-y", inciso := 4, modalidad := .obligacion, sujeto := "otro:empresa_plataforma_digital", conducta := "pagar_remuneracion_minima_por_hora",
    condiciones := ["trabajador_plataforma_independiente"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-y", inciso := 4, modalidad := .obligacion, sujeto := "otro:empresa_plataforma_digital", conducta := "pagar_diferencia_remuneracion_minima",
    condiciones := ["trabajador_plataforma_independiente", "remuneracion_bajo_minimo"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-y", inciso := 5, modalidad := .derecho, sujeto := "otro:trabajador_independiente", conducta := "acceder_seguridad_social",
    condiciones := ["trabajador_plataforma_independiente"], excepciones := [], remiteA := ["dl-3500:92"] }
]

/-- Art. 152-quater-z (computable). -/
def a_152_quater_z : List Norma := [
  { articulo := "152-quater-z", inciso := 1, modalidad := .obligacion, sujeto := "otro:empresa_plataforma_digital", conducta := "respetar_derecho_desconexion",
    condiciones := ["trabajador_plataforma_independiente"], excepciones := [], remiteA := [] },
  { articulo := "152-quater-z", inciso := 2, modalidad := .prohibicion, sujeto := "otro:empresa_plataforma_digital", conducta := "desconectar_como_sancion",
    condiciones := ["trabajador_plataforma_independiente"], excepciones := [], remiteA := [] }
]

/-- Art. 152-quinquies-a (computable). -/
def a_152_quinquies_a : List Norma := [
  { articulo := "152-quinquies-a", inciso := 1, modalidad := .obligacion, sujeto := "otro:empresa_plataforma_digital", conducta := "dar_aviso_previo_terminacion",
    condiciones := ["trabajador_plataforma_independiente", "servicios_continuos_6_meses_o_mas"], excepciones := ["incumplimiento_grave_previsto_en_contrato"], remiteA := [] },
  { articulo := "152-quinquies-a", inciso := 2, modalidad := .derecho, sujeto := "otro:trabajador_independiente", conducta := "reclamar_terminacion_contrato",
    condiciones := ["trabajador_plataforma_independiente"], excepciones := [], remiteA := ["152-quater-x"] }
]

/-- Art. 152-quinquies-b (procedimental). -/
def a_152_quinquies_b : List Norma := [
  { articulo := "152-quinquies-b", inciso := 1, modalidad := .obligacion, sujeto := "otro:empresa_plataforma_digital", conducta := "respetar_garantias_constitucionales",
    condiciones := ["trabajador_plataforma_independiente"], excepciones := [], remiteA := [] },
  { articulo := "152-quinquies-b", inciso := 2, modalidad := .derecho, sujeto := "otro:trabajador_independiente", conducta := "accionar_tutela_derechos_fundamentales",
    condiciones := ["trabajador_plataforma_independiente", "promedio_30_horas_semanales_ultimos_3_meses"], excepciones := [], remiteA := ["485"] },
  { articulo := "152-quinquies-b", inciso := 3, modalidad := .otra, sujeto := "partes", conducta := "computar_horas_servicio_efectivo",
    condiciones := ["trabajador_plataforma_independiente"], excepciones := [], remiteA := ["152-quater-y"] }
]

/-- Art. 152-quinquies-c (deontico). -/
def a_152_quinquies_c : List Norma := [
  { articulo := "152-quinquies-c", inciso := 1, modalidad := .obligacion, sujeto := "otro:empresa_plataforma_digital", conducta := "informar_detalles_servicio_ofrecido",
    condiciones := ["trabajador_plataforma_digital"], excepciones := [], remiteA := [] }
]

/-- Art. 152-quinquies-d (computable). -/
def a_152_quinquies_d : List Norma := [
  { articulo := "152-quinquies-d", inciso := 1, modalidad := .prohibicion, sujeto := "otro:empresa_plataforma_digital", conducta := "usar_datos_trabajador_fuera_de_servicio",
    condiciones := ["trabajador_plataforma_digital"], excepciones := ["resolucion_judicial"], remiteA := [] },
  { articulo := "152-quinquies-d", inciso := 2, modalidad := .derecho, sujeto := "otro:trabajador_plataforma", conducta := "acceder_datos_personales",
    condiciones := ["trabajador_plataforma_digital"], excepciones := [], remiteA := [] },
  { articulo := "152-quinquies-d", inciso := 3, modalidad := .derecho, sujeto := "otro:trabajador_plataforma", conducta := "solicitar_portabilidad_datos",
    condiciones := ["trabajador_plataforma_digital"], excepciones := [], remiteA := [] },
  { articulo := "152-quinquies-d", inciso := 4, modalidad := .obligacion, sujeto := "otro:empresa_plataforma_digital", conducta := "permitir_acceso_al_algoritmo",
    condiciones := ["trabajador_plataforma_digital", "requerimiento_autoridad"], excepciones := [], remiteA := [] }
]

/-- Art. 152-quinquies-e (deontico). -/
def a_152_quinquies_e : List Norma := [
  { articulo := "152-quinquies-e", inciso := 1, modalidad := .prohibicion, sujeto := "otro:empresa_plataforma_digital", conducta := "discriminar_trabajador",
    condiciones := ["trabajador_plataforma_digital"], excepciones := [], remiteA := [] },
  { articulo := "152-quinquies-e", inciso := 2, modalidad := .definicion, sujeto := "partes", conducta := "definir_discriminacion_indirecta",
    condiciones := ["trabajador_plataforma_digital"], excepciones := [], remiteA := [] },
  { articulo := "152-quinquies-e", inciso := 3, modalidad := .obligacion, sujeto := "otro:empresa_plataforma_digital", conducta := "informar_mecanismos_no_discriminacion",
    condiciones := ["trabajador_plataforma_digital"], excepciones := [], remiteA := [] }
]

/-- Art. 152-quinquies-f (computable). -/
def a_152_quinquies_f : List Norma := [
  { articulo := "152-quinquies-f", inciso := 1, modalidad := .obligacion, sujeto := "otro:empresa_plataforma_digital", conducta := "capacitar_en_seguridad_y_salud",
    condiciones := ["trabajador_plataforma_digital"], excepciones := [], remiteA := [] },
  { articulo := "152-quinquies-f", inciso := 1, modalidad := .obligacion, sujeto := "otro:empresa_plataforma_digital", conducta := "proporcionar_elementos_proteccion_personal",
    condiciones := ["trabajador_plataforma_digital", "usa_bicicleta_o_motocicleta"], excepciones := [], remiteA := [] },
  { articulo := "152-quinquies-f", inciso := 1, modalidad := .obligacion, sujeto := "otro:empresa_plataforma_digital", conducta := "contratar_seguro_danos_bienes",
    condiciones := ["trabajador_plataforma_digital"], excepciones := [], remiteA := [] },
  { articulo := "152-quinquies-f", inciso := 2, modalidad := .presuncion, sujeto := "partes", conducta := "no_constituir_indicio_subordinacion",
    condiciones := ["trabajador_plataforma_independiente"], excepciones := [], remiteA := [] }
]

/-- Art. 152-quinquies-g (computable). -/
def a_152_quinquies_g : List Norma := [
  { articulo := "152-quinquies-g", inciso := 1, modalidad := .otra, sujeto := "empleador", conducta := "calcular_base_indemnizacion",
    condiciones := ["trabajador_plataforma_dependiente", "termino_contrato"], excepciones := [], remiteA := ["163"] }
]

/-- Art. 152-quinquies-h (deontico). -/
def a_152_quinquies_h : List Norma := [
  { articulo := "152-quinquies-h", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "constituir_sindicato",
    condiciones := ["trabajador_plataforma_digital"], excepciones := [], remiteA := ["216"] },
  { articulo := "152-quinquies-h", inciso := 2, modalidad := .permiso, sujeto := "sindicato", conducta := "negociar_colectivamente_con_plataformas",
    condiciones := ["sindicato_con_independientes_de_plataforma"], excepciones := [], remiteA := ["314"] },
  { articulo := "152-quinquies-h", inciso := 2, modalidad := .obligacion, sujeto := "otro:empresa_plataforma_digital", conducta := "decidir_negociacion_conjunta_o_separada",
    condiciones := ["proyecto_presentado_a_varias_empresas"], excepciones := [], remiteA := [] }
]

/-- Art. 152-quinquies-i (computable). -/
def a_152_quinquies_i : List Norma := [
  { articulo := "152-quinquies-i", inciso := 1, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "fiscalizar_normas_plataformas",
    condiciones := [], excepciones := [], remiteA := ["152-quater-z", "152-quinquies-e"] },
  { articulo := "152-quinquies-i", inciso := 1, modalidad := .sancion, sujeto := "otro:empresa_plataforma_digital", conducta := "infringir_normas_plataformas",
    condiciones := [], excepciones := [], remiteA := ["506"] }
]

/-- Art. 153 (deontico). -/
def a_153 : List Norma := [
  { articulo := "153", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "confeccionar_reglamento_interno",
    condiciones := ["empresa_10_o_mas_trabajadores_permanentes"], excepciones := [], remiteA := [] },
  { articulo := "153", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "incluir_normas_ambiente_laboral_digno",
    condiciones := ["empresa_10_o_mas_trabajadores_permanentes"], excepciones := [], remiteA := [] },
  { articulo := "153", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "remitir_reglamento_interno_a_autoridad",
    condiciones := ["empresa_10_o_mas_trabajadores_permanentes"], excepciones := [], remiteA := [] },
  { articulo := "153", inciso := 4, modalidad := .derecho, sujeto := "trabajador", conducta := "impugnar_reglamento_interno",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "153", inciso := 4, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "exigir_modificacion_reglamento_interno",
    condiciones := ["ilegalidad_o_omision_contenido_minimo"], excepciones := [], remiteA := ["154"] }
]

/-- Art. 154 (deontico). -/
def a_154 : List Norma := [
  { articulo := "154", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "incluir_contenido_minimo_reglamento_interno",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "154", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "llevar_registro_cargos",
    condiciones := ["empresa_200_o_mas_trabajadores"], excepciones := [], remiteA := [] },
  { articulo := "154", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "aplicar_sanciones_no_previstas",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "154", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "incluir_protocolo_prevencion_acoso",
    condiciones := [], excepciones := [], remiteA := ["211-a"] },
  { articulo := "154", inciso := 1, modalidad := .otra, sujeto := "empleador", conducta := "eximirse_recargo_indemnizacion_acoso",
    condiciones := ["cumple_procedimiento_investigacion_acoso"], excepciones := [], remiteA := ["168"] },
  { articulo := "154", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "responder_reclamo_igualdad_remuneraciones",
    condiciones := ["reclamo_por_infraccion_62_bis"], excepciones := [], remiteA := ["62-bis"] },
  { articulo := "154", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "aplicar_medidas_control_no_idoneas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 154-bis (deontico). -/
def a_154_bis : List Norma := [
  { articulo := "154-bis", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "informar_protocolo_prevencion_acoso",
    condiciones := ["empleador_no_obligado_a_reglamento_interno"], excepciones := [], remiteA := ["211-a", "ley-16744:67"] },
  { articulo := "154-bis", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "solicitar_asistencia_tecnica_organismo_administrador",
    condiciones := ["empleador_no_obligado_a_reglamento_interno"], excepciones := [], remiteA := ["ley-16744"] }
]

/-- Art. 154-ter (deontico). -/
def a_154_ter : List Norma := [
  { articulo := "154-ter", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "mantener_reserva_datos_trabajador",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 155 (procedimental). -/
def a_155 : List Norma := [
  { articulo := "155", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "responder_consultas_trabajadores",
    condiciones := [], excepciones := [], remiteA := ["154"] }
]

/-- Art. 156 (procedimental). -/
def a_156 : List Norma := [
  { articulo := "156", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "publicar_reglamento_interno",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "156", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "entregar_ejemplar_reglamento_interno",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 157 (computable). -/
def a_157 : List Norma := [
  { articulo := "157", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "aplicar_multa_reglamento_excesiva",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "157", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "reclamar_multa_reglamento",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "157", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "destinar_multas_a_bienestar",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 157-bis (computable). -/
def a_157_bis : List Norma := [
  { articulo := "157-bis", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "contratar_personas_con_discapacidad",
    condiciones := ["empresa_100_o_mas_trabajadores"], excepciones := ["157-ter"], remiteA := [] },
  { articulo := "157-bis", inciso := 2, modalidad := .obligacion, sujeto := "trabajador", conducta := "acreditar_discapacidad",
    condiciones := [], excepciones := [], remiteA := ["ley-20422:13"] },
  { articulo := "157-bis", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "registrar_contratos_personas_con_discapacidad",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "157-bis", inciso := 4, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "fiscalizar_inclusion_laboral",
    condiciones := [], excepciones := [], remiteA := ["157-ter"] },
  { articulo := "157-bis", inciso := 5, modalidad := .competencia, sujeto := "ministerio", conducta := "dictar_reglamento_inclusion_laboral",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 157-ter (computable). -/
def a_157_ter : List Norma := [
  { articulo := "157-ter", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "cumplir_subsidiariamente_cuota_inclusion",
    condiciones := ["empresa_100_o_mas_trabajadores", "razon_fundada_incumplimiento"], excepciones := [], remiteA := ["157-bis"] },
  { articulo := "157-ter", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "registrar_contratos_personas_con_discapacidad",
    condiciones := ["empresa_prestadora_servicios_a_obligada"], excepciones := [], remiteA := ["157-bis"] },
  { articulo := "157-ter", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "computar_trabajadores_para_cuota_ajena",
    condiciones := ["empresa_prestadora_tambien_obligada"], excepciones := ["contratos_excedentes_de_cuota_propia"], remiteA := ["157-bis"] },
  { articulo := "157-ter", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "donar_a_proyectos_inclusion",
    condiciones := ["empresa_100_o_mas_trabajadores", "razon_fundada_incumplimiento"], excepciones := [], remiteA := ["ley-19885:2"] },
  { articulo := "157-ter", inciso := 2, modalidad := .definicion, sujeto := "partes", conducta := "definir_razon_fundada_cuota_inclusion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "157-ter", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "contratar_servicios_monto_minimo",
    condiciones := ["empresa_100_o_mas_trabajadores", "cumplimiento_via_contratos"], excepciones := [], remiteA := [] },
  { articulo := "157-ter", inciso := 4, modalidad := .obligacion, sujeto := "empleador", conducta := "donar_monto_minimo",
    condiciones := ["empresa_100_o_mas_trabajadores", "cumplimiento_via_donaciones"], excepciones := [], remiteA := ["ley-19885", "dl-824:31", "dl-3500:16"] },
  { articulo := "157-ter", inciso := 4, modalidad := .prohibicion, sujeto := "empleador", conducta := "donar_a_entidad_relacionada",
    condiciones := ["empresa_100_o_mas_trabajadores", "cumplimiento_via_donaciones"], excepciones := [], remiteA := [] },
  { articulo := "157-ter", inciso := 4, modalidad := .prohibicion, sujeto := "empleador", conducta := "concentrar_donaciones_en_una_entidad",
    condiciones := ["empresa_100_o_mas_trabajadores", "cumplimiento_via_donaciones"], excepciones := [], remiteA := [] },
  { articulo := "157-ter", inciso := 5, modalidad := .obligacion, sujeto := "empleador", conducta := "comunicar_cumplimiento_subsidiario",
    condiciones := ["empresa_100_o_mas_trabajadores", "cumplimiento_subsidiario"], excepciones := [], remiteA := [] },
  { articulo := "157-ter", inciso := 6, modalidad := .competencia, sujeto := "ministerio", conducta := "dictar_reglamento_inclusion_laboral",
    condiciones := [], excepciones := [], remiteA := ["157-bis"] }
]

/-- Art. 157-quater (deontico). -/
def a_157_quater : List Norma := [
  { articulo := "157-quater", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "contar_encargado_inclusion_certificado",
    condiciones := ["empresa_100_o_mas_trabajadores"], excepciones := [], remiteA := ["157-bis", "ley-20267"] },
  { articulo := "157-quater", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "promover_politicas_inclusion",
    condiciones := ["empresa_100_o_mas_trabajadores"], excepciones := [], remiteA := ["157-bis", "ley-20422"] },
  { articulo := "157-quater", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "respetar_normas_inclusion_en_actividades",
    condiciones := ["empresa_100_o_mas_trabajadores"], excepciones := [], remiteA := ["ley-20422"] }
]

/-- Art. 157-quinquies (deontico). -/
def a_157_quinquies : List Norma := [
  { articulo := "157-quinquies", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "ajustar_procesos_seleccion_inclusion",
    condiciones := ["empresa_100_o_mas_trabajadores"], excepciones := [], remiteA := ["157-bis", "ley-20422:24"] }
]

/-- Art. 157-sexies (computable). -/
def a_157_sexies : List Norma := [
  { articulo := "157-sexies", inciso := 1, modalidad := .sancion, sujeto := "empleador", conducta := "infringir_cuota_inclusion",
    condiciones := ["mediana_empresa"], excepciones := [], remiteA := ["157-bis", "505-bis"] },
  { articulo := "157-sexies", inciso := 1, modalidad := .sancion, sujeto := "empleador", conducta := "infringir_cuota_inclusion",
    condiciones := ["gran_empresa"], excepciones := [], remiteA := ["157-bis", "505-bis"] },
  { articulo := "157-sexies", inciso := 2, modalidad := .sancion, sujeto := "empleador", conducta := "infringir_cuota_inclusion",
    condiciones := ["razones_rechazadas_por_direccion_del_trabajo"], excepciones := [], remiteA := ["157-ter"] },
  { articulo := "157-sexies", inciso := 3, modalidad := .sancion, sujeto := "empleador", conducta := "infringir_cuota_inclusion",
    condiciones := ["incumple_condiciones_cumplimiento_subsidiario"], excepciones := [], remiteA := ["157-ter"] },
  { articulo := "157-sexies", inciso := 4, modalidad := .otra, sujeto := "direccion_del_trabajo", conducta := "sancionar_otras_infracciones_inclusion",
    condiciones := [], excepciones := [], remiteA := ["474"] }
]

/-- Art. 157-septies (procedimental). -/
def a_157_septies : List Norma := [
  { articulo := "157-septies", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "elaborar_informe_equidad_genero",
    condiciones := ["empresa_200_o_mas_trabajadores_o_50_en_sector_estrategico"], excepciones := [], remiteA := [] },
  { articulo := "157-septies", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "incluir_contenido_minimo_informe_genero",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "157-septies", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "enviar_informe_equidad_genero",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "157-septies", inciso := 3, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "remitir_informe_equidad_genero",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 158 (computable). -/
def a_158 : List Norma := [
  { articulo := "158", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "conservar_empleo_trabajador",
    condiciones := ["servicio_militar_o_reserva_movilizada"], excepciones := [], remiteA := [] },
  { articulo := "158", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_remuneracion",
    condiciones := ["reservista_llamado_menos_30_dias"], excepciones := ["decreto_supremo_cargo_fiscal"], remiteA := [] },
  { articulo := "158", inciso := 3, modalidad := .otra, sujeto := "trabajador", conducta := "conservar_antiguedad",
    condiciones := ["servicio_militar"], excepciones := [], remiteA := [] },
  { articulo := "158", inciso := 4, modalidad := .permiso, sujeto := "empleador", conducta := "asignar_cargo_equivalente",
    condiciones := ["retorno_servicio_militar", "trabajador_capacitado"], excepciones := [], remiteA := [] },
  { articulo := "158", inciso := 5, modalidad := .plazo, sujeto := "empleador", conducta := "conservar_empleo_trabajador",
    condiciones := ["servicio_militar"], excepciones := [], remiteA := [] }
]

/-- Art. 159 (definicion). -/
def a_159 : List Norma := [
  { articulo := "159", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "terminar_contrato",
    condiciones := ["mutuo_acuerdo"], excepciones := [], remiteA := [] },
  { articulo := "159", inciso := 1, modalidad := .permiso, sujeto := "trabajador", conducta := "renunciar",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "159", inciso := 1, modalidad := .otra, sujeto := "partes", conducta := "terminar_contrato",
    condiciones := ["muerte_trabajador"], excepciones := [], remiteA := [] },
  { articulo := "159", inciso := 1, modalidad := .otra, sujeto := "partes", conducta := "terminar_contrato",
    condiciones := ["vencimiento_plazo_convenido"], excepciones := [], remiteA := [] },
  { articulo := "159", inciso := 1, modalidad := .prohibicion, sujeto := "partes", conducta := "exceder_duracion_plazo_fijo",
    condiciones := ["contrato_plazo_fijo"], excepciones := ["gerente_o_profesional_o_tecnico"], remiteA := [] },
  { articulo := "159", inciso := 1, modalidad := .presuncion, sujeto := "partes", conducta := "convertir_en_indefinido",
    condiciones := ["mas_de_dos_contratos_a_plazo", "12_meses_en_15_meses"], excepciones := [], remiteA := [] },
  { articulo := "159", inciso := 1, modalidad := .prohibicion, sujeto := "partes", conducta := "exceder_duracion_plazo_fijo",
    condiciones := ["gerente_o_profesional_o_tecnico"], excepciones := [], remiteA := [] },
  { articulo := "159", inciso := 1, modalidad := .otra, sujeto := "partes", conducta := "convertir_en_indefinido",
    condiciones := ["continuacion_servicios_tras_vencimiento_o_segunda_renovacion"], excepciones := [], remiteA := [] },
  { articulo := "159", inciso := 1, modalidad := .otra, sujeto := "partes", conducta := "terminar_contrato",
    condiciones := ["conclusion_obra_o_servicio"], excepciones := [], remiteA := [] },
  { articulo := "159", inciso := 1, modalidad := .otra, sujeto := "partes", conducta := "terminar_contrato",
    condiciones := ["caso_fortuito_o_fuerza_mayor"], excepciones := [], remiteA := [] }
]

/-- Art. 160 (deontico). -/
def a_160 : List Norma := [
  { articulo := "160", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["falta_de_probidad"], excepciones := [], remiteA := [] },
  { articulo := "160", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["acoso_sexual"], excepciones := [], remiteA := [] },
  { articulo := "160", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["vias_de_hecho"], excepciones := [], remiteA := [] },
  { articulo := "160", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["injurias_al_empleador"], excepciones := [], remiteA := [] },
  { articulo := "160", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["conducta_inmoral"], excepciones := [], remiteA := [] },
  { articulo := "160", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["acoso_laboral"], excepciones := [], remiteA := [] },
  { articulo := "160", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["negociaciones_prohibidas_dentro_del_giro"], excepciones := [], remiteA := [] },
  { articulo := "160", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["inasistencia_injustificada"], excepciones := [], remiteA := [] },
  { articulo := "160", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["abandono_del_trabajo"], excepciones := [], remiteA := [] },
  { articulo := "160", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["actos_temerarios_contra_seguridad"], excepciones := [], remiteA := [] },
  { articulo := "160", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["perjuicio_material_intencional"], excepciones := [], remiteA := [] },
  { articulo := "160", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["incumplimiento_grave_contrato"], excepciones := [], remiteA := [] }
]

/-- Art. 161 (computable). -/
def a_161 : List Norma := [
  { articulo := "161", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["necesidades_de_la_empresa"], excepciones := [], remiteA := ["168"] },
  { articulo := "161", inciso := 2, modalidad := .permiso, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["desahucio", "trabajador_con_facultades_de_administracion_casa_particular_o_confianza"], excepciones := [], remiteA := [] },
  { articulo := "161", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "dar_aviso_previo_despido",
    condiciones := ["desahucio"], excepciones := ["pago_indemnizacion_sustitutiva_aviso"], remiteA := [] },
  { articulo := "161", inciso := 3, modalidad := .prohibicion, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["licencia_medica_vigente", "necesidades_de_la_empresa_o_desahucio"], excepciones := [], remiteA := [] }
]

/-- Art. 161-bis (computable). -/
def a_161_bis : List Norma := [
  { articulo := "161-bis", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["invalidez_total_o_parcial"], excepciones := [], remiteA := [] },
  { articulo := "161-bis", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "percibir_indemnizacion_anios_servicio",
    condiciones := ["despido_por_invalidez"], excepciones := [], remiteA := ["163", "168"] }
]

/-- Art. 162 (procedimental). -/
def a_162 : List Norma := [
  { articulo := "162", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "comunicar_despido_por_escrito",
    condiciones := ["termino_por_159_4_5_6_o_160"], excepciones := [], remiteA := ["159", "160"] },
  { articulo := "162", inciso := 2, modalidad := .plazo, sujeto := "empleador", conducta := "comunicar_despido_por_escrito",
    condiciones := [], excepciones := ["caso_fortuito_o_fuerza_mayor"], remiteA := ["159"] },
  { articulo := "162", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "enviar_copia_aviso_inspeccion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "162", inciso := 4, modalidad := .obligacion, sujeto := "empleador", conducta := "dar_aviso_previo_despido",
    condiciones := ["necesidades_de_la_empresa"], excepciones := ["pago_indemnizacion_sustitutiva_aviso"], remiteA := ["161"] },
  { articulo := "162", inciso := 4, modalidad := .obligacion, sujeto := "empleador", conducta := "indicar_monto_indemnizacion_en_aviso",
    condiciones := ["necesidades_de_la_empresa_o_termino_obra_con_indemnizacion"], excepciones := [], remiteA := ["163"] },
  { articulo := "162", inciso := 5, modalidad := .obligacion, sujeto := "empleador", conducta := "informar_estado_cotizaciones_previsionales",
    condiciones := ["despido"], excepciones := [], remiteA := [] },
  { articulo := "162", inciso := 5, modalidad := .nulidad, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["cotizaciones_previsionales_impagas"], excepciones := [], remiteA := [] },
  { articulo := "162", inciso := 6, modalidad := .permiso, sujeto := "empleador", conducta := "convalidar_despido",
    condiciones := ["pago_cotizaciones_morosas"], excepciones := [], remiteA := [] },
  { articulo := "162", inciso := 7, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_remuneracion",
    condiciones := ["despido_nulo_por_cotizaciones"], excepciones := ["deuda_menor_10_porcentaje_o_2_utm_pagada_en_15_dias_habiles"], remiteA := [] },
  { articulo := "162", inciso := 8, modalidad := .obligacion, sujeto := "empleador", conducta := "informar_modalidad_finiquito",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "162", inciso := 9, modalidad := .otra, sujeto := "empleador", conducta := "subsanar_errores_comunicacion",
    condiciones := ["error_u_omision_no_previsional"], excepciones := [], remiteA := ["506"] },
  { articulo := "162", inciso := 10, modalidad := .competencia, sujeto := "inspeccion_del_trabajo", conducta := "exigir_acreditacion_pago_cotizaciones",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "162", inciso := 10, modalidad := .sancion, sujeto := "empleador", conducta := "infringir_exigencia_cotizaciones_despido",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 163 (computable). -/
def a_163 : List Norma := [
  { articulo := "163", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_indemnizacion_anios_servicio",
    condiciones := ["necesidades_de_la_empresa_o_desahucio", "antiguedad_un_anio_o_mas", "indemnizacion_convenida_superior"], excepciones := [], remiteA := ["161"] },
  { articulo := "163", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_indemnizacion_anios_servicio",
    condiciones := ["necesidades_de_la_empresa_o_desahucio", "antiguedad_un_anio_o_mas"], excepciones := [], remiteA := [] },
  { articulo := "163", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_indemnizacion_obra_o_faena",
    condiciones := ["contrato_por_obra_vigente_un_mes_o_mas", "conclusion_obra_o_servicio"], excepciones := [], remiteA := ["159", "172", "t23", "ley-19728:13"] },
  { articulo := "163", inciso := 3, modalidad := .otra, sujeto := "trabajador", conducta := "renunciar_accion_despido_injustificado",
    condiciones := ["cobro_indemnizacion_obra_o_faena"], excepciones := [], remiteA := ["168", "485"] },
  { articulo := "163", inciso := 4, modalidad := .otra, sujeto := "trabajador", conducta := "acumular_indemnizacion_y_aviso_previo",
    condiciones := [], excepciones := [], remiteA := ["161", "162"] },
  { articulo := "163", inciso := 5, modalidad := .derecho, sujeto := "trabajador", conducta := "percibir_indemnizacion_a_todo_evento",
    condiciones := ["trabajador_casa_particular"], excepciones := [], remiteA := ["165", "166"] },
  { articulo := "163", inciso := 5, modalidad := .plazo, sujeto := "empleador", conducta := "efectuar_aporte_indemnizacion",
    condiciones := ["trabajador_casa_particular"], excepciones := [], remiteA := [] }
]

/-- Art. 163-bis (computable). -/
def a_163_bis : List Norma := [
  { articulo := "163-bis", inciso := 1, modalidad := .otra, sujeto := "partes", conducta := "terminar_contrato",
    condiciones := ["liquidacion_concursal_empleador"], excepciones := [], remiteA := [] },
  { articulo := "163-bis", inciso := 1, modalidad := .obligacion, sujeto := "otro:liquidador", conducta := "comunicar_despido_por_escrito",
    condiciones := ["liquidacion_concursal_empleador"], excepciones := [], remiteA := [] },
  { articulo := "163-bis", inciso := 1, modalidad := .obligacion, sujeto := "otro:liquidador", conducta := "enviar_copia_aviso_inspeccion",
    condiciones := ["liquidacion_concursal_empleador"], excepciones := [], remiteA := [] },
  { articulo := "163-bis", inciso := 1, modalidad := .competencia, sujeto := "inspeccion_del_trabajo", conducta := "informar_incumplimiento_liquidador",
    condiciones := ["liquidacion_concursal_empleador"], excepciones := [], remiteA := ["ley-20720:338"] },
  { articulo := "163-bis", inciso := 1, modalidad := .otra, sujeto := "partes", conducta := "excluir_nulidad_despido_por_cotizaciones",
    condiciones := ["liquidacion_concursal_empleador"], excepciones := [], remiteA := ["162"] },
  { articulo := "163-bis", inciso := 1, modalidad := .obligacion, sujeto := "otro:liquidador", conducta := "pagar_indemnizacion_sustitutiva_aviso",
    condiciones := ["liquidacion_concursal_empleador"], excepciones := [], remiteA := [] },
  { articulo := "163-bis", inciso := 1, modalidad := .obligacion, sujeto := "otro:liquidador", conducta := "pagar_indemnizacion_anios_servicio",
    condiciones := ["liquidacion_concursal_empleador", "antiguedad_un_anio_o_mas"], excepciones := [], remiteA := ["161", "163"] },
  { articulo := "163-bis", inciso := 1, modalidad := .otra, sujeto := "otro:liquidador", conducta := "despedir_sin_desafuero",
    condiciones := ["liquidacion_concursal_empleador", "trabajador_con_fuero"], excepciones := [], remiteA := [] },
  { articulo := "163-bis", inciso := 1, modalidad := .obligacion, sujeto := "otro:liquidador", conducta := "pagar_indemnizacion_fuero_maternal",
    condiciones := ["liquidacion_concursal_empleador", "fuero_maternal"], excepciones := [], remiteA := ["201", "198"] },
  { articulo := "163-bis", inciso := 1, modalidad := .obligacion, sujeto := "otro:liquidador", conducta := "poner_finiquito_a_disposicion",
    condiciones := ["liquidacion_concursal_empleador"], excepciones := [], remiteA := ["ley-20720:244"] },
  { articulo := "163-bis", inciso := 1, modalidad := .nulidad, sujeto := "trabajador", conducta := "renunciar_cotizaciones_previsionales",
    condiciones := ["liquidacion_concursal_empleador"], excepciones := [], remiteA := [] },
  { articulo := "163-bis", inciso := 1, modalidad := .obligacion, sujeto := "otro:liquidador", conducta := "reservar_fondos_finiquitos_pendientes",
    condiciones := ["liquidacion_concursal_empleador"], excepciones := [], remiteA := [] }
]

/-- Art. 164 (computable). -/
def a_164 : List Norma := [
  { articulo := "164", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "pactar_indemnizacion_a_todo_evento",
    condiciones := ["desde_septimo_anio"], excepciones := [], remiteA := ["163"] },
  { articulo := "164", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "efectuar_aporte_indemnizacion",
    condiciones := ["pacto_indemnizacion_a_todo_evento"], excepciones := [], remiteA := [] }
]

/-- Art. 165 (computable). -/
def a_165 : List Norma := [
  { articulo := "165", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "efectuar_aporte_indemnizacion",
    condiciones := ["pacto_indemnizacion_a_todo_evento"], excepciones := [], remiteA := [] },
  { articulo := "165", inciso := 2, modalidad := .otra, sujeto := "otro:afp", conducta := "administrar_cuenta_indemnizacion",
    condiciones := ["pacto_indemnizacion_a_todo_evento"], excepciones := [], remiteA := ["dl-3500", "57", "60", "dl-3500:19"] }
]

/-- Art. 166 (remision). -/
def a_166 : List Norma := [
  { articulo := "166", inciso := 1, modalidad := .obligacion, sujeto := "trabajador", conducta := "afiliarse_a_afp",
    condiciones := ["no_afecto_dl_3500", "pacto_indemnizacion_a_todo_evento"], excepciones := [], remiteA := ["dl-3500:2"] }
]

/-- Art. 167 (computable). -/
def a_167 : List Norma := [
  { articulo := "167", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "pactar_indemnizacion_a_todo_evento",
    condiciones := ["periodos_anteriores_al_pacto"], excepciones := ["afecta_primeros_seis_anios"], remiteA := ["163"] },
  { articulo := "167", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "efectuar_aporte_indemnizacion",
    condiciones := ["pacto_retroactivo"], excepciones := [], remiteA := [] },
  { articulo := "167", inciso := 3, modalidad := .permiso, sujeto := "partes", conducta := "suscribir_varios_pactos_indemnizacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 168 (computable). -/
def a_168 : List Norma := [
  { articulo := "168", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "demandar_despido_injustificado",
    condiciones := [], excepciones := [], remiteA := ["159", "160", "161", "162", "163"] },
  { articulo := "168", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "ordenar_pago_indemnizacion_con_recargo",
    condiciones := ["necesidades_de_la_empresa_improcedente"], excepciones := [], remiteA := [] },
  { articulo := "168", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "ordenar_pago_indemnizacion_con_recargo",
    condiciones := ["causal_159_injustificada_o_sin_causal"], excepciones := [], remiteA := [] },
  { articulo := "168", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "ordenar_pago_indemnizacion_con_recargo",
    condiciones := ["causal_160_indebida"], excepciones := [], remiteA := [] },
  { articulo := "168", inciso := 2, modalidad := .obligacion, sujeto := "juez", conducta := "ordenar_pago_indemnizacion_con_recargo",
    condiciones := ["causal_160_1_5_6", "despido_sin_motivo_plausible"], excepciones := [], remiteA := ["160", "163"] },
  { articulo := "168", inciso := 3, modalidad := .otra, sujeto := "empleador", conducta := "eximirse_recargo_indemnizacion_acoso",
    condiciones := ["denuncia_acoso_sexual", "cumplio_procedimiento_acoso"], excepciones := [], remiteA := ["153", "211-a"] },
  { articulo := "168", inciso := 4, modalidad := .presuncion, sujeto := "partes", conducta := "convertir_causal_en_necesidades_empresa",
    condiciones := ["causal_159_o_160_no_acreditada"], excepciones := [], remiteA := ["161"] },
  { articulo := "168", inciso := 5, modalidad := .plazo, sujeto := "trabajador", conducta := "demandar_despido_injustificado",
    condiciones := ["reclamo_ante_inspeccion"], excepciones := [], remiteA := [] }
]

/-- Art. 169 (computable). -/
def a_169 : List Norma := [
  { articulo := "169", inciso := 1, modalidad := .presuncion, sujeto := "empleador", conducta := "ofrecer_irrevocablemente_indemnizacion",
    condiciones := ["necesidades_de_la_empresa"], excepciones := [], remiteA := ["162", "163"] },
  { articulo := "169", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_indemnizacion_anios_servicio",
    condiciones := ["necesidades_de_la_empresa"], excepciones := ["pacto_pago_en_cuotas"], remiteA := [] },
  { articulo := "169", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "pactar_pago_indemnizacion_en_cuotas",
    condiciones := ["necesidades_de_la_empresa", "ratificacion_ante_inspeccion"], excepciones := [], remiteA := [] },
  { articulo := "169", inciso := 1, modalidad := .sancion, sujeto := "empleador", conducta := "incumplir_pacto_cuotas_indemnizacion",
    condiciones := ["necesidades_de_la_empresa"], excepciones := [], remiteA := [] },
  { articulo := "169", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "cobrar_ejecutivamente_indemnizacion",
    condiciones := ["necesidades_de_la_empresa", "indemnizacion_impaga"], excepciones := [], remiteA := ["162"] },
  { articulo := "169", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "demandar_despido_injustificado",
    condiciones := ["necesidades_de_la_empresa", "sin_aceptacion_de_causal"], excepciones := [], remiteA := ["168"] },
  { articulo := "169", inciso := 2, modalidad := .otra, sujeto := "empleador", conducta := "pagar_indemnizacion_obra_o_faena",
    condiciones := ["conclusion_obra_o_servicio"], excepciones := [], remiteA := ["163"] }
]

/-- Art. 170 (procedimental). -/
def a_170 : List Norma := [
  { articulo := "170", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "cobrar_indemnizacion_desahucio",
    condiciones := ["desahucio", "indemnizacion_impaga"], excepciones := [], remiteA := ["161", "163", "168", "169"] }
]

/-- Art. 171 (computable). -/
def a_171 : List Norma := [
  { articulo := "171", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "autodespedirse",
    condiciones := ["empleador_incurre_en_160_1_5_7"], excepciones := [], remiteA := ["160", "162", "163"] },
  { articulo := "171", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "ordenar_pago_indemnizacion_con_recargo",
    condiciones := ["autodespido", "incumplimiento_grave_empleador"], excepciones := [], remiteA := [] },
  { articulo := "171", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "reclamar_otras_indemnizaciones",
    condiciones := ["autodespido_por_probidad_acoso_sexual_o_laboral"], excepciones := [], remiteA := ["160"] },
  { articulo := "171", inciso := 3, modalidad := .otra, sujeto := "empleador", conducta := "responder_por_autodespido",
    condiciones := ["no_observa_procedimiento_acoso"], excepciones := [], remiteA := ["211-a"] },
  { articulo := "171", inciso := 4, modalidad := .obligacion, sujeto := "trabajador", conducta := "comunicar_despido_por_escrito",
    condiciones := ["autodespido"], excepciones := [], remiteA := ["162"] },
  { articulo := "171", inciso := 5, modalidad := .presuncion, sujeto := "trabajador", conducta := "renunciar",
    condiciones := ["autodespido_rechazado"], excepciones := [], remiteA := [] },
  { articulo := "171", inciso := 6, modalidad := .obligacion, sujeto := "trabajador", conducta := "indemnizar_perjuicios_por_acusacion_falsa",
    condiciones := ["acoso_invocado_falsamente", "sin_motivo_plausible"], excepciones := [], remiteA := ["160"] }
]

/-- Art. 172 (computable). -/
def a_172 : List Norma := [
  { articulo := "172", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_ultima_remuneracion_mensual",
    condiciones := [], excepciones := [], remiteA := ["163", "163-bis", "168", "169", "170", "171"] },
  { articulo := "172", inciso := 2, modalidad := .otra, sujeto := "partes", conducta := "calcular_base_indemnizacion",
    condiciones := ["remuneracion_variable"], excepciones := [], remiteA := [] },
  { articulo := "172", inciso := 3, modalidad := .otra, sujeto := "partes", conducta := "limitar_base_indemnizacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 173 (computable). -/
def a_173 : List Norma := [
  { articulo := "173", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "reajustar_indemnizacion",
    condiciones := [], excepciones := [], remiteA := ["163", "168", "169", "170", "171"] }
]

/-- Art. 174 (procedimental). -/
def a_174 : List Norma := [
  { articulo := "174", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["trabajador_con_fuero"], excepciones := ["autorizacion_judicial_previa"], remiteA := [] },
  { articulo := "174", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "autorizar_desafuero",
    condiciones := ["trabajador_con_fuero", "causal_159_4_5_o_160"], excepciones := [], remiteA := ["159", "160"] },
  { articulo := "174", inciso := 2, modalidad := .permiso, sujeto := "juez", conducta := "separar_provisionalmente_trabajador",
    condiciones := ["juicio_desafuero"], excepciones := [], remiteA := [] },
  { articulo := "174", inciso := 2, modalidad := .obligacion, sujeto := "juez", conducta := "ordenar_reincorporacion",
    condiciones := ["desafuero_rechazado"], excepciones := [], remiteA := ["173"] }
]

/-- Art. 175 (computable). -/
def a_175 : List Norma := [
  { articulo := "175", inciso := 1, modalidad := .otra, sujeto := "partes", conducta := "limitar_indemnizacion_a_periodo_no_pactado",
    condiciones := ["pacto_indemnizacion_a_todo_evento"], excepciones := [], remiteA := ["164", "168", "169", "170", "171"] }
]

/-- Art. 176 (deontico). -/
def a_176 : List Norma := [
  { articulo := "176", inciso := 1, modalidad := .prohibicion, sujeto := "trabajador", conducta := "acumular_indemnizaciones_por_termino",
    condiciones := [], excepciones := ["indemnizacion_a_todo_evento"], remiteA := ["163", "164"] },
  { articulo := "176", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "optar_entre_indemnizaciones",
    condiciones := ["indemnizaciones_incompatibles"], excepciones := [], remiteA := [] }
]

/-- Art. 177 (procedimental). -/
def a_177 : List Norma := [
  { articulo := "177", inciso := 1, modalidad := .obligacion, sujeto := "partes", conducta := "escriturar_finiquito_renuncia_mutuo_acuerdo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "177", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "invocar_finiquito_no_ratificado",
    condiciones := [], excepciones := ["firmado_con_dirigente_sindical"], remiteA := [] },
  { articulo := "177", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_finiquito",
    condiciones := [], excepciones := [], remiteA := ["63-bis", "169"] },
  { articulo := "177", inciso := 2, modalidad := .competencia, sujeto := "otro:ministro_de_fe", conducta := "ratificar_finiquito",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "177", inciso := 3, modalidad := .presuncion, sujeto := "trabajador", conducta := "ratificar_finiquito",
    condiciones := ["firma_electronica_en_portal_direccion_del_trabajo"], excepciones := [], remiteA := [] },
  { articulo := "177", inciso := 4, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "regular_finiquito_electronico",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "177", inciso := 5, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_finiquito_presencial",
    condiciones := ["rechazo_finiquito_electronico"], excepciones := [], remiteA := [] },
  { articulo := "177", inciso := 6, modalidad := .derecho, sujeto := "trabajador", conducta := "formular_reserva_de_derechos",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "177", inciso := 7, modalidad := .derecho, sujeto := "trabajador", conducta := "reclamar_vicio_consentimiento",
    condiciones := ["error_fuerza_o_dolo"], excepciones := [], remiteA := ["168"] },
  { articulo := "177", inciso := 8, modalidad := .obligacion, sujeto := "otro:ministro_de_fe", conducta := "verificar_pago_cotizaciones",
    condiciones := ["despido"], excepciones := [], remiteA := ["162"] },
  { articulo := "177", inciso := 9, modalidad := .obligacion, sujeto := "otro:institucion_previsional", conducta := "emitir_certificado_cotizaciones",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "177", inciso := 10, modalidad := .prohibicion, sujeto := "otro:institucion_previsional", conducta := "emitir_certificado_cotizaciones",
    condiciones := ["cotizaciones_adeudadas"], excepciones := [], remiteA := [] },
  { articulo := "177", inciso := 11, modalidad := .permiso, sujeto := "empleador", conducta := "acreditar_cotizaciones_con_planillas",
    condiciones := ["certificado_sin_mes_anterior"], excepciones := [], remiteA := [] },
  { articulo := "177", inciso := 12, modalidad := .otra, sujeto := "partes", conducta := "excluir_formalidades_finiquito",
    condiciones := ["contrato_hasta_30_dias"], excepciones := ["prorroga_mas_de_30_dias"], remiteA := [] },
  { articulo := "177", inciso := 13, modalidad := .otra, sujeto := "trabajador", conducta := "ejecutar_finiquito",
    condiciones := ["finiquito_ratificado"], excepciones := [], remiteA := [] },
  { articulo := "177", inciso := 14, modalidad := .otra, sujeto := "partes", conducta := "limitar_poder_liberatorio_finiquito",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 178 (computable). -/
def a_178 : List Norma := [
  { articulo := "178", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "eximir_indemnizaciones_de_impuesto",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "178", inciso := 2, modalidad := .otra, sujeto := "estado", conducta := "sumar_otras_indemnizaciones_para_impuesto",
    condiciones := [], excepciones := [], remiteA := ["dl-824:17"] }
]

/-- Art. 179 (programatico). -/
def a_179 : List Norma := [
  { articulo := "179", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "capacitar_trabajadores",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 180 (remision). -/
def a_180 : List Norma := [
  { articulo := "180", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "capacitar_trabajadores",
    condiciones := [], excepciones := [], remiteA := ["dl-1446"] }
]

/-- Art. 181 (deontico). -/
def a_181 : List Norma := [
  { articulo := "181", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "pagar_remuneracion",
    condiciones := ["trabajador_en_capacitacion"], excepciones := ["horas_extraordinarias_de_capacitacion"], remiteA := [] },
  { articulo := "181", inciso := 2, modalidad := .otra, sujeto := "trabajador", conducta := "cubrir_accidente_capacitacion_como_laboral",
    condiciones := ["trabajador_en_capacitacion"], excepciones := [], remiteA := ["ley-16744"] }
]

/-- Art. 182 (deontico). -/
def a_182 : List Norma := [
  { articulo := "182", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "entorpecer_capacitacion",
    condiciones := ["trabajador_seleccionado_para_capacitacion"], excepciones := [], remiteA := ["dl-1446"] }
]

/-- Art. 183 (computable). -/
def a_183 : List Norma := [
  { articulo := "183", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "costear_capacitacion",
    condiciones := [], excepciones := [], remiteA := ["dl-1446"] }
]

/-- Art. 183-bis (computable). -/
def a_183_bis : List Norma := [
  { articulo := "183-bis", inciso := 1, modalidad := .permiso, sujeto := "empleador", conducta := "imputar_capacitacion_a_indemnizacion",
    condiciones := ["trabajador_menor_24_anios", "consentimiento_trabajador"], excepciones := [], remiteA := [] },
  { articulo := "183-bis", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "liquidar_costo_capacitacion",
    condiciones := ["imputacion_capacitacion"], excepciones := [], remiteA := [] },
  { articulo := "183-bis", inciso := 3, modalidad := .otra, sujeto := "partes", conducta := "computar_capacitacion_como_jornada",
    condiciones := ["imputacion_capacitacion"], excepciones := [], remiteA := [] },
  { articulo := "183-bis", inciso := 4, modalidad := .obligacion, sujeto := "empleador", conducta := "obtener_autorizacion_sence",
    condiciones := ["imputacion_capacitacion"], excepciones := [], remiteA := [] },
  { articulo := "183-bis", inciso := 5, modalidad := .prohibicion, sujeto := "empleador", conducta := "exceder_cupo_imputacion_capacitacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 183-a (definicion). -/
def a_183_a : List Norma := [
  { articulo := "183-a", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_subcontratacion",
    condiciones := [], excepciones := ["servicios_discontinuos_o_esporadicos"], remiteA := [] },
  { articulo := "183-a", inciso := 2, modalidad := .presuncion, sujeto := "empresa_principal", conducta := "considerar_empleador_dueno_obra",
    condiciones := ["sin_requisitos_subcontratacion_o_mera_intermediacion"], excepciones := [], remiteA := ["506"] }
]

/-- Art. 183-b (deontico). -/
def a_183_b : List Norma := [
  { articulo := "183-b", inciso := 1, modalidad := .obligacion, sujeto := "empresa_principal", conducta := "responder_solidariamente_obligaciones_laborales",
    condiciones := ["regimen_subcontratacion"], excepciones := ["construccion_precio_unico_encargada_por_persona_natural"], remiteA := [] },
  { articulo := "183-b", inciso := 2, modalidad := .obligacion, sujeto := "contratista", conducta := "responder_solidariamente_obligaciones_laborales",
    condiciones := ["regimen_subcontratacion"], excepciones := ["construccion_precio_unico_encargada_por_persona_natural"], remiteA := [] },
  { articulo := "183-b", inciso := 3, modalidad := .obligacion, sujeto := "empresa_principal", conducta := "responder_solidariamente_obligaciones_laborales",
    condiciones := ["regimen_subcontratacion", "responsabilidad_contratista_no_efectiva"], excepciones := ["construccion_precio_unico_encargada_por_persona_natural"], remiteA := [] },
  { articulo := "183-b", inciso := 4, modalidad := .derecho, sujeto := "trabajador", conducta := "demandar_a_todos_los_responsables",
    condiciones := ["regimen_subcontratacion"], excepciones := [], remiteA := [] },
  { articulo := "183-b", inciso := 5, modalidad := .otra, sujeto := "empresa_principal", conducta := "eximirse_responsabilidad_subcontratacion",
    condiciones := ["regimen_subcontratacion", "construccion_precio_unico_encargada_por_persona_natural"], excepciones := [], remiteA := [] }
]

/-- Art. 183-c (procedimental). -/
def a_183_c : List Norma := [
  { articulo := "183-c", inciso := 1, modalidad := .derecho, sujeto := "empresa_principal", conducta := "ser_informada_cumplimiento_obligaciones",
    condiciones := ["regimen_subcontratacion"], excepciones := [], remiteA := [] },
  { articulo := "183-c", inciso := 2, modalidad := .obligacion, sujeto := "contratista", conducta := "acreditar_cumplimiento_obligaciones_laborales",
    condiciones := ["regimen_subcontratacion"], excepciones := [], remiteA := [] },
  { articulo := "183-c", inciso := 2, modalidad := .competencia, sujeto := "ministerio", conducta := "dictar_reglamento_certificacion_cumplimiento",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "183-c", inciso := 3, modalidad := .permiso, sujeto := "empresa_principal", conducta := "retener_pagos_contratista",
    condiciones := ["regimen_subcontratacion", "contratista_no_acredita_cumplimiento"], excepciones := [], remiteA := [] },
  { articulo := "183-c", inciso := 4, modalidad := .permiso, sujeto := "empresa_principal", conducta := "pagar_por_subrogacion",
    condiciones := ["regimen_subcontratacion"], excepciones := [], remiteA := [] },
  { articulo := "183-c", inciso := 5, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "informar_infracciones_a_empresa_principal",
    condiciones := ["regimen_subcontratacion"], excepciones := [], remiteA := [] }
]

/-- Art. 183-d (deontico). -/
def a_183_d : List Norma := [
  { articulo := "183-d", inciso := 1, modalidad := .otra, sujeto := "empresa_principal", conducta := "responder_subsidiariamente_obligaciones_laborales",
    condiciones := ["regimen_subcontratacion", "ejerce_derechos_informacion_y_retencion"], excepciones := [], remiteA := ["183-c"] },
  { articulo := "183-d", inciso := 2, modalidad := .otra, sujeto := "empresa_principal", conducta := "responder_subsidiariamente_obligaciones_laborales",
    condiciones := ["regimen_subcontratacion", "notificada_infracciones_y_retiene"], excepciones := [], remiteA := ["183-c"] }
]

/-- Art. 183-e (deontico). -/
def a_183_e : List Norma := [
  { articulo := "183-e", inciso := 1, modalidad := .obligacion, sujeto := "empresa_principal", conducta := "proteger_vida_y_salud_trabajadores",
    condiciones := ["regimen_subcontratacion"], excepciones := ["construccion_precio_unico_encargada_por_persona_natural"], remiteA := ["184", "ley-16744:66-bis"] },
  { articulo := "183-e", inciso := 2, modalidad := .otra, sujeto := "empresa_principal", conducta := "eximirse_responsabilidad_subcontratacion",
    condiciones := ["regimen_subcontratacion", "construccion_precio_unico_encargada_por_persona_natural"], excepciones := [], remiteA := [] },
  { articulo := "183-e", inciso := 3, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_derechos_individuales_y_colectivos",
    condiciones := ["regimen_subcontratacion"], excepciones := [], remiteA := [] }
]

/-- Art. 183-f (definicion). -/
def a_183_f : List Norma := [
  { articulo := "183-f", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_empresa_servicios_transitorios",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "183-f", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_usuaria",
    condiciones := [], excepciones := [], remiteA := ["183-ñ"] },
  { articulo := "183-f", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_trabajador_servicios_transitorios",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 183-g (organico). -/
def a_183_g : List Norma := [
  { articulo := "183-g", inciso := 1, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "fiscalizar_servicios_transitorios",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 183-h (organico). -/
def a_183_h : List Norma := [
  { articulo := "183-h", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "conocer_conflictos_servicios_transitorios",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 183-i (procedimental). -/
def a_183_i : List Norma := [
  { articulo := "183-i", inciso := 1, modalidad := .prohibicion, sujeto := "empresa_servicios_transitorios", conducta := "relacionarse_societariamente_con_usuaria",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "183-i", inciso := 2, modalidad := .sancion, sujeto := "empresa_servicios_transitorios", conducta := "relacionarse_societariamente_con_usuaria",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "183-i", inciso := 3, modalidad := .derecho, sujeto := "empresa_servicios_transitorios", conducta := "reclamar_resolucion_direccion_del_trabajo",
    condiciones := ["sancion_por_relacion_con_usuaria"], excepciones := [], remiteA := [] }
]

/-- Art. 183-j (computable). -/
def a_183_j : List Norma := [
  { articulo := "183-j", inciso := 1, modalidad := .obligacion, sujeto := "empresa_servicios_transitorios", conducta := "constituir_garantia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "183-j", inciso := 2, modalidad := .obligacion, sujeto := "empresa_servicios_transitorios", conducta := "ajustar_garantia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "183-j", inciso := 3, modalidad := .otra, sujeto := "empresa_servicios_transitorios", conducta := "destinar_garantia_a_obligaciones_laborales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "183-j", inciso := 4, modalidad := .obligacion, sujeto := "empresa_servicios_transitorios", conducta := "constituir_garantia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "183-j", inciso := 5, modalidad := .otra, sujeto := "empresa_servicios_transitorios", conducta := "excluir_garantia_de_prenda_general",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "183-j", inciso := 6, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "hacer_efectiva_garantia",
    condiciones := ["sentencia_acta_o_multa_ejecutoriada"], excepciones := [], remiteA := [] },
  { articulo := "183-j", inciso := 7, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "devolver_garantia",
    condiciones := ["termino_est", "cumplimiento_obligaciones_acreditado"], excepciones := [], remiteA := [] },
  { articulo := "183-j", inciso := 8, modalidad := .otra, sujeto := "direccion_del_trabajo", conducta := "excluir_recursos_contra_resolucion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 183-k (procedimental). -/
def a_183_k : List Norma := [
  { articulo := "183-k", inciso := 1, modalidad := .obligacion, sujeto := "empresa_servicios_transitorios", conducta := "inscribirse_en_registro_est",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "183-k", inciso := 2, modalidad := .permiso, sujeto := "direccion_del_trabajo", conducta := "observar_inscripcion_est",
    condiciones := ["falta_requisitos"], excepciones := [], remiteA := ["183-f"] },
  { articulo := "183-k", inciso := 3, modalidad := .permiso, sujeto := "empresa_servicios_transitorios", conducta := "reclamar_observaciones_inscripcion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "183-k", inciso := 4, modalidad := .competencia, sujeto := "tribunal", conducta := "conocer_reclamo_inscripcion_est",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "183-k", inciso := 5, modalidad := .obligacion, sujeto := "empresa_servicios_transitorios", conducta := "constituir_garantia",
    condiciones := ["inscripcion_practicada"], excepciones := [], remiteA := ["183-j"] }
]

/-- Art. 183-l (computable). -/
def a_183_l : List Norma := [
  { articulo := "183-l", inciso := 1, modalidad := .sancion, sujeto := "otro:persona_que_actua_como_est", conducta := "operar_como_est_irregular",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 183-m (procedimental). -/
def a_183_m : List Norma := [
  { articulo := "183-m", inciso := 1, modalidad := .permiso, sujeto := "direccion_del_trabajo", conducta := "cancelar_inscripcion_est",
    condiciones := ["incumplimientos_reiterados_y_graves"], excepciones := [], remiteA := [] },
  { articulo := "183-m", inciso := 1, modalidad := .permiso, sujeto := "direccion_del_trabajo", conducta := "cancelar_inscripcion_est",
    condiciones := ["liquidacion_concursal_est"], excepciones := ["continuidad_de_actividades_decretada"], remiteA := [] },
  { articulo := "183-m", inciso := 2, modalidad := .definicion, sujeto := "partes", conducta := "definir_infracciones_reiteradas_y_graves",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "183-m", inciso := 3, modalidad := .derecho, sujeto := "empresa_servicios_transitorios", conducta := "reclamar_resolucion_direccion_del_trabajo",
    condiciones := ["cancelacion_inscripcion"], excepciones := [], remiteA := [] }
]

/-- Art. 183-n (procedimental). -/
def a_183_n : List Norma := [
  { articulo := "183-n", inciso := 1, modalidad := .obligacion, sujeto := "usuaria", conducta := "escriturar_contrato_puesta_a_disposicion",
    condiciones := [], excepciones := [], remiteA := ["183-ñ"] },
  { articulo := "183-n", inciso := 2, modalidad := .obligacion, sujeto := "usuaria", conducta := "indicar_acceso_transporte_e_instalaciones",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "183-n", inciso := 3, modalidad := .obligacion, sujeto := "usuaria", conducta := "individualizar_partes",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "183-n", inciso := 4, modalidad := .plazo, sujeto := "usuaria", conducta := "escriturar_contrato_puesta_a_disposicion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "183-n", inciso := 5, modalidad := .presuncion, sujeto := "usuaria", conducta := "considerar_empleador_usuaria",
    condiciones := ["falta_contrato_puesta_a_disposicion"], excepciones := [], remiteA := [] }
]

/-- Art. 183-ñ (deontico). -/
def a_183_nn : List Norma := [
  { articulo := "183-ñ", inciso := 1, modalidad := .permiso, sujeto := "usuaria", conducta := "contratar_servicios_transitorios",
    condiciones := ["suspension_contrato_trabajador_reemplazado"], excepciones := [], remiteA := [] },
  { articulo := "183-ñ", inciso := 1, modalidad := .permiso, sujeto := "usuaria", conducta := "contratar_servicios_transitorios",
    condiciones := ["evento_extraordinario"], excepciones := [], remiteA := [] },
  { articulo := "183-ñ", inciso := 1, modalidad := .permiso, sujeto := "usuaria", conducta := "contratar_servicios_transitorios",
    condiciones := ["proyecto_nuevo_especifico"], excepciones := [], remiteA := [] },
  { articulo := "183-ñ", inciso := 1, modalidad := .permiso, sujeto := "usuaria", conducta := "contratar_servicios_transitorios",
    condiciones := ["inicio_actividades_empresa_nueva"], excepciones := [], remiteA := [] },
  { articulo := "183-ñ", inciso := 1, modalidad := .permiso, sujeto := "usuaria", conducta := "contratar_servicios_transitorios",
    condiciones := ["aumento_ocasional_actividad"], excepciones := [], remiteA := [] },
  { articulo := "183-ñ", inciso := 1, modalidad := .permiso, sujeto := "usuaria", conducta := "contratar_servicios_transitorios",
    condiciones := ["trabajo_urgente_impostergable"], excepciones := [], remiteA := [] }
]

/-- Art. 183-o (computable). -/
def a_183_o : List Norma := [
  { articulo := "183-o", inciso := 2, modalidad := .plazo, sujeto := "usuaria", conducta := "contratar_servicios_transitorios",
    condiciones := ["suspension_contrato_trabajador_reemplazado"], excepciones := [], remiteA := ["183-ñ"] },
  { articulo := "183-o", inciso := 3, modalidad := .prohibicion, sujeto := "empresa_servicios_transitorios", conducta := "exceder_duracion_contrato_transitorio",
    condiciones := ["evento_extraordinario_o_aumento_ocasional"], excepciones := [], remiteA := ["183-ñ"] },
  { articulo := "183-o", inciso := 3, modalidad := .prohibicion, sujeto := "empresa_servicios_transitorios", conducta := "exceder_duracion_contrato_transitorio",
    condiciones := ["proyecto_nuevo_o_inicio_actividades"], excepciones := [], remiteA := ["183-ñ"] }
]

/-- Art. 183-p (deontico). -/
def a_183_p : List Norma := [
  { articulo := "183-p", inciso := 1, modalidad := .prohibicion, sujeto := "usuaria", conducta := "contratar_servicios_transitorios",
    condiciones := ["cargo_con_facultad_de_representacion"], excepciones := [], remiteA := [] },
  { articulo := "183-p", inciso := 1, modalidad := .prohibicion, sujeto := "usuaria", conducta := "contratar_servicios_transitorios",
    condiciones := ["reemplazo_de_huelguistas"], excepciones := [], remiteA := [] },
  { articulo := "183-p", inciso := 1, modalidad := .prohibicion, sujeto := "usuaria", conducta := "contratar_servicios_transitorios",
    condiciones := ["cesion_a_otra_est"], excepciones := [], remiteA := [] },
  { articulo := "183-p", inciso := 2, modalidad := .presuncion, sujeto := "usuaria", conducta := "considerar_empleador_usuaria",
    condiciones := ["contratacion_prohibida"], excepciones := [], remiteA := [] },
  { articulo := "183-p", inciso := 3, modalidad := .sancion, sujeto := "usuaria", conducta := "contratar_servicios_transitorios",
    condiciones := ["contratacion_prohibida"], excepciones := [], remiteA := [] }
]

/-- Art. 183-q (deontico). -/
def a_183_q : List Norma := [
  { articulo := "183-q", inciso := 1, modalidad := .nulidad, sujeto := "partes", conducta := "prohibir_contratacion_posterior_por_usuaria",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 183-r (definicion). -/
def a_183_r : List Norma := [
  { articulo := "183-r", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_contrato_servicios_transitorios",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "183-r", inciso := 2, modalidad := .obligacion, sujeto := "empresa_servicios_transitorios", conducta := "escriturar_contrato",
    condiciones := ["trabajador_servicios_transitorios"], excepciones := [], remiteA := ["10"] },
  { articulo := "183-r", inciso := 3, modalidad := .plazo, sujeto := "empresa_servicios_transitorios", conducta := "escriturar_contrato",
    condiciones := ["trabajador_servicios_transitorios"], excepciones := [], remiteA := [] },
  { articulo := "183-r", inciso := 4, modalidad := .obligacion, sujeto := "empresa_servicios_transitorios", conducta := "enviar_copia_contrato_a_usuaria",
    condiciones := ["trabajador_servicios_transitorios"], excepciones := [], remiteA := [] }
]

/-- Art. 183-s (deontico). -/
def a_183_s : List Norma := [
  { articulo := "183-s", inciso := 1, modalidad := .prohibicion, sujeto := "empresa_servicios_transitorios", conducta := "cobrar_al_trabajador",
    condiciones := ["trabajador_servicios_transitorios"], excepciones := [], remiteA := [] }
]

/-- Art. 183-t (deontico). -/
def a_183_t : List Norma := [
  { articulo := "183-t", inciso := 1, modalidad := .otra, sujeto := "usuaria", conducta := "convertir_en_indefinido",
    condiciones := ["trabajador_servicios_transitorios", "continuacion_servicios_tras_vencimiento"], excepciones := [], remiteA := [] }
]

/-- Art. 183-u (deontico). -/
def a_183_u : List Norma := [
  { articulo := "183-u", inciso := 1, modalidad := .presuncion, sujeto := "usuaria", conducta := "considerar_empleador_usuaria",
    condiciones := ["trabajador_servicios_transitorios", "fraude_a_la_ley_o_fuera_de_causales"], excepciones := [], remiteA := ["183-ñ"] }
]

/-- Art. 183-v (computable). -/
def a_183_v : List Norma := [
  { articulo := "183-v", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "percibir_compensacion_feriado",
    condiciones := ["trabajador_servicios_transitorios", "30_dias_en_12_meses_con_misma_est"], excepciones := [], remiteA := [] },
  { articulo := "183-v", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "percibir_compensacion_feriado",
    condiciones := ["trabajador_servicios_transitorios"], excepciones := [], remiteA := [] },
  { articulo := "183-v", inciso := 3, modalidad := .otra, sujeto := "empresa_servicios_transitorios", conducta := "calcular_compensacion_feriado",
    condiciones := ["trabajador_servicios_transitorios"], excepciones := [], remiteA := [] }
]

/-- Art. 183-w (deontico). -/
def a_183_w : List Norma := [
  { articulo := "183-w", inciso := 1, modalidad := .obligacion, sujeto := "usuaria", conducta := "mantener_registro_asistencia",
    condiciones := ["trabajador_servicios_transitorios"], excepciones := [], remiteA := [] },
  { articulo := "183-w", inciso := 2, modalidad := .obligacion, sujeto := "usuaria", conducta := "incluir_contenido_minimo_registro_asistencia",
    condiciones := ["trabajador_servicios_transitorios"], excepciones := [], remiteA := [] }
]

/-- Art. 183-x (deontico). -/
def a_183_x : List Norma := [
  { articulo := "183-x", inciso := 1, modalidad := .permiso, sujeto := "usuaria", conducta := "dirigir_trabajo",
    condiciones := ["trabajador_servicios_transitorios"], excepciones := [], remiteA := ["156"] },
  { articulo := "183-x", inciso := 2, modalidad := .obligacion, sujeto := "usuaria", conducta := "cumplir_condiciones_pactadas",
    condiciones := ["trabajador_servicios_transitorios"], excepciones := [], remiteA := [] },
  { articulo := "183-x", inciso := 3, modalidad := .permiso, sujeto := "empresa_servicios_transitorios", conducta := "pactar_horas_extraordinarias",
    condiciones := ["trabajador_servicios_transitorios"], excepciones := [], remiteA := ["32"] }
]

/-- Art. 183-y (deontico). -/
def a_183_y : List Norma := [
  { articulo := "183-y", inciso := 1, modalidad := .prohibicion, sujeto := "usuaria", conducta := "afectar_garantias_constitucionales",
    condiciones := ["trabajador_servicios_transitorios"], excepciones := [], remiteA := [] },
  { articulo := "183-y", inciso := 2, modalidad := .obligacion, sujeto := "usuaria", conducta := "mantener_reserva_datos_trabajador",
    condiciones := ["trabajador_servicios_transitorios"], excepciones := [], remiteA := [] }
]

/-- Art. 183-z (computable). -/
def a_183_z : List Norma := [
  { articulo := "183-z", inciso := 1, modalidad := .otra, sujeto := "empresa_servicios_transitorios", conducta := "incluir_beneficios_en_remuneracion",
    condiciones := ["trabajador_servicios_transitorios"], excepciones := ["compensacion_feriado"], remiteA := ["183-v"] }
]

/-- Art. 183-aa (deontico). -/
def a_183_aa : List Norma := [
  { articulo := "183-aa", inciso := 1, modalidad := .presuncion, sujeto := "usuaria", conducta := "considerar_empleador_usuaria",
    condiciones := ["trabajador_servicios_transitorios", "est_no_inscrita"], excepciones := [], remiteA := [] },
  { articulo := "183-aa", inciso := 2, modalidad := .sancion, sujeto := "usuaria", conducta := "contratar_servicios_transitorios",
    condiciones := ["est_no_inscrita"], excepciones := [], remiteA := [] }
]

/-- Art. 183-ab (deontico). -/
def a_183_ab : List Norma := [
  { articulo := "183-ab", inciso := 1, modalidad := .obligacion, sujeto := "usuaria", conducta := "responder_subsidiariamente_obligaciones_laborales",
    condiciones := ["trabajador_servicios_transitorios"], excepciones := [], remiteA := [] },
  { articulo := "183-ab", inciso := 2, modalidad := .obligacion, sujeto := "usuaria", conducta := "proteger_vida_y_salud_trabajadores",
    condiciones := ["trabajador_servicios_transitorios"], excepciones := [], remiteA := ["ley-16744:66-bis"] },
  { articulo := "183-ab", inciso := 3, modalidad := .obligacion, sujeto := "usuaria", conducta := "denunciar_accidente_trabajo",
    condiciones := ["trabajador_servicios_transitorios"], excepciones := [], remiteA := ["ley-16744:76"] },
  { articulo := "183-ab", inciso := 4, modalidad := .obligacion, sujeto := "usuaria", conducta := "pagar_indemnizacion_accidente_trabajo",
    condiciones := ["trabajador_servicios_transitorios"], excepciones := [], remiteA := ["ley-16744:69"] },
  { articulo := "183-ab", inciso := 4, modalidad := .obligacion, sujeto := "empresa_servicios_transitorios", conducta := "constatar_salud_compatible",
    condiciones := ["trabajador_servicios_transitorios"], excepciones := [], remiteA := [] }
]

/-- Art. 183-ac (computable). -/
def a_183_ac : List Norma := [
  { articulo := "183-ac", inciso := 1, modalidad := .plazo, sujeto := "usuaria", conducta := "exceder_duracion_contrato_transitorio",
    condiciones := ["trabajador_servicios_transitorios", "trabajador_con_discapacidad"], excepciones := [], remiteA := ["183-o"] }
]

/-- Art. 183-ad (computable). -/
def a_183_ad : List Norma := [
  { articulo := "183-ad", inciso := 1, modalidad := .obligacion, sujeto := "empresa_servicios_transitorios", conducta := "capacitar_trabajadores",
    condiciones := ["trabajador_servicios_transitorios"], excepciones := [], remiteA := ["ley-19518"] },
  { articulo := "183-ad", inciso := 2, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "fiscalizar_capacitacion_est",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 183-ae (deontico). -/
def a_183_ae : List Norma := [
  { articulo := "183-ae", inciso := 1, modalidad := .derecho, sujeto := "trabajadora", conducta := "gozar_fuero_maternal",
    condiciones := ["trabajador_servicios_transitorios"], excepciones := [], remiteA := ["201"] },
  { articulo := "183-ae", inciso := 2, modalidad := .derecho, sujeto := "trabajadora", conducta := "gozar_fuero_maternal",
    condiciones := ["trabajador_servicios_transitorios", "declarada_dependiente_de_usuaria"], excepciones := [], remiteA := ["201"] }
]

def bloque0 : List Norma := a_7 ++ a_8 ++ a_9 ++ a_9_bis ++ a_10 ++ a_10_bis ++ a_11 ++ a_12 ++ a_13 ++ a_14 ++ a_15 ++ a_15_bis ++ a_16 ++ a_17 ++ a_18 ++ a_18_bis ++ a_18_ter ++ a_18_quater ++ a_18_quinquies ++ a_19 ++ a_20 ++ a_21 ++ a_22 ++ a_22_bis ++ a_23 ++ a_23_bis ++ a_24 ++ a_25 ++ a_25_bis ++ a_25_ter ++ a_26 ++ a_26_bis ++ a_27 ++ a_28 ++ a_29 ++ a_30 ++ a_31 ++ a_32 ++ a_33 ++ a_34
def bloque1 : List Norma := a_34_bis ++ a_35 ++ a_35_bis ++ a_35_ter ++ a_36 ++ a_37 ++ a_38 ++ a_38_bis ++ a_38_ter ++ a_39 ++ a_40 ++ a_40_bis ++ a_40_bis_a ++ a_40_bis_b ++ a_40_bis_c ++ a_40_bis_d ++ a_40_bis_e ++ a_41 ++ a_42 ++ a_43 ++ a_44 ++ a_45 ++ a_46 ++ a_47 ++ a_48 ++ a_49 ++ a_50 ++ a_51 ++ a_52 ++ a_53 ++ a_54 ++ a_54_bis ++ a_55 ++ a_56 ++ a_57 ++ a_58 ++ a_59 ++ a_60 ++ a_61 ++ a_62
def bloque2 : List Norma := a_62_bis ++ a_63 ++ a_63_bis ++ a_64 ++ a_65 ++ a_66 ++ a_66_bis ++ a_66_ter ++ a_66_quater ++ a_66_quinquies ++ a_67 ++ a_68 ++ a_69 ++ a_70 ++ a_71 ++ a_72 ++ a_73 ++ a_74 ++ a_75 ++ a_75_bis ++ a_76 ++ a_76_bis ++ a_77 ++ a_78 ++ a_79 ++ a_80 ++ a_81 ++ a_82 ++ a_83 ++ a_84 ++ a_85 ++ a_86 ++ a_87 ++ a_88 ++ a_89 ++ a_90 ++ a_91 ++ a_92 ++ a_92_bis ++ a_93
def bloque3 : List Norma := a_94 ++ a_95 ++ a_95_bis ++ a_96 ++ a_97 ++ a_98 ++ a_99 ++ a_100 ++ a_101 ++ a_102 ++ a_103 ++ a_104 ++ a_105 ++ a_106 ++ a_107 ++ a_108 ++ a_109 ++ a_110 ++ a_111 ++ a_112 ++ a_113 ++ a_114 ++ a_115 ++ a_116 ++ a_117 ++ a_118 ++ a_119 ++ a_120 ++ a_121 ++ a_122 ++ a_123 ++ a_124 ++ a_125 ++ a_126 ++ a_127 ++ a_128 ++ a_129 ++ a_130 ++ a_131 ++ a_132
def bloque4 : List Norma := a_133 ++ a_133_bis ++ a_134 ++ a_135 ++ a_136 ++ a_137 ++ a_138 ++ a_139 ++ a_140 ++ a_141 ++ a_142 ++ a_143 ++ a_144 ++ a_145 ++ a_145_bis_a ++ a_145_bis_b ++ a_145_bis_c ++ a_145_bis_d ++ a_145_bis_e ++ a_145_bis_f ++ a_145_bis_g ++ a_145_a ++ a_145_b ++ a_145_c ++ a_145_d ++ a_145_e ++ a_145_f ++ a_145_g ++ a_145_h ++ a_145_i ++ a_145_j ++ a_145_k ++ a_146 ++ a_146_bis ++ a_146_ter ++ a_147 ++ a_148 ++ a_149 ++ a_150 ++ a_151
def bloque5 : List Norma := a_151_bis ++ a_152 ++ a_152_bis ++ a_152_bis_a ++ a_152_bis_b ++ a_152_bis_c ++ a_152_bis_d ++ a_152_bis_e ++ a_152_bis_f ++ a_152_bis_g ++ a_152_bis_h ++ a_152_bis_i ++ a_152_bis_j ++ a_152_bis_k ++ a_152_bis_l ++ a_152_ter ++ a_152_ter_a ++ a_152_ter_b ++ a_152_ter_c ++ a_152_ter_d ++ a_152_ter_e ++ a_152_ter_f ++ a_152_ter_g ++ a_152_ter_h ++ a_152_ter_i ++ a_152_ter_j ++ a_152_ter_k ++ a_152_ter_l ++ a_152_ter_m ++ a_152_quater ++ a_152_quater_a ++ a_152_quater_b ++ a_152_quater_c ++ a_152_quater_d ++ a_152_quater_e ++ a_152_quater_f ++ a_152_quater_g ++ a_152_quater_h ++ a_152_quater_i ++ a_152_quater_j
def bloque6 : List Norma := a_152_quater_k ++ a_152_quater_l ++ a_152_quater_m ++ a_152_quater_n ++ a_152_quater_nn ++ a_152_quater_o ++ a_152_quater_o_bis ++ a_152_quater_o_ter ++ a_152_quater_p ++ a_152_quater_q ++ a_152_quater_r ++ a_152_quater_s ++ a_152_quater_t ++ a_152_quater_u ++ a_152_quater_v ++ a_152_quater_w ++ a_152_quater_x ++ a_152_quater_y ++ a_152_quater_z ++ a_152_quinquies_a ++ a_152_quinquies_b ++ a_152_quinquies_c ++ a_152_quinquies_d ++ a_152_quinquies_e ++ a_152_quinquies_f ++ a_152_quinquies_g ++ a_152_quinquies_h ++ a_152_quinquies_i ++ a_153 ++ a_154 ++ a_154_bis ++ a_154_ter ++ a_155 ++ a_156 ++ a_157 ++ a_157_bis ++ a_157_ter ++ a_157_quater ++ a_157_quinquies ++ a_157_sexies
def bloque7 : List Norma := a_157_septies ++ a_158 ++ a_159 ++ a_160 ++ a_161 ++ a_161_bis ++ a_162 ++ a_163 ++ a_163_bis ++ a_164 ++ a_165 ++ a_166 ++ a_167 ++ a_168 ++ a_169 ++ a_170 ++ a_171 ++ a_172 ++ a_173 ++ a_174 ++ a_175 ++ a_176 ++ a_177 ++ a_178 ++ a_179 ++ a_180 ++ a_181 ++ a_182 ++ a_183 ++ a_183_bis ++ a_183_a ++ a_183_b ++ a_183_c ++ a_183_d ++ a_183_e ++ a_183_f ++ a_183_g ++ a_183_h ++ a_183_i ++ a_183_j
def bloque8 : List Norma := a_183_k ++ a_183_l ++ a_183_m ++ a_183_n ++ a_183_nn ++ a_183_o ++ a_183_p ++ a_183_q ++ a_183_r ++ a_183_s ++ a_183_t ++ a_183_u ++ a_183_v ++ a_183_w ++ a_183_x ++ a_183_y ++ a_183_z ++ a_183_aa ++ a_183_ab ++ a_183_ac ++ a_183_ad ++ a_183_ae

def normas : List Norma := bloque0 ++ bloque1 ++ bloque2 ++ bloque3 ++ bloque4 ++ bloque5 ++ bloque6 ++ bloque7 ++ bloque8

def articulos : List String := ["7", "8", "9", "9-bis", "10", "10-bis", "11", "12", "13", "14", "15", "15-bis", "16", "17", "18", "18-bis", "18-ter", "18-quater", "18-quinquies", "19", "20", "21", "22", "22-bis", "23", "23-bis", "24", "25", "25-bis", "25-ter", "26", "26-bis", "27", "28", "29", "30", "31", "32", "33", "34", "34-bis", "35", "35-bis", "35-ter", "36", "37", "38", "38-bis", "38-ter", "39", "40", "40-bis", "40-bis-a", "40-bis-b", "40-bis-c", "40-bis-d", "40-bis-e", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "54-bis", "55", "56", "57", "58", "59", "60", "61", "62", "62-bis", "63", "63-bis", "64", "65", "66", "66-bis", "66-ter", "66-quater", "66-quinquies", "67", "68", "69", "70", "71", "72", "73", "74", "75", "75-bis", "76", "76-bis", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "92-bis", "93", "94", "95", "95-bis", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "133-bis", "134", "135", "136", "137", "138", "139", "140", "141", "142", "143", "144", "145", "145-bis-a", "145-bis-b", "145-bis-c", "145-bis-d", "145-bis-e", "145-bis-f", "145-bis-g", "145-a", "145-b", "145-c", "145-d", "145-e", "145-f", "145-g", "145-h", "145-i", "145-j", "145-k", "146", "146-bis", "146-ter", "147", "148", "149", "150", "151", "151-bis", "152", "152-bis", "152-bis-a", "152-bis-b", "152-bis-c", "152-bis-d", "152-bis-e", "152-bis-f", "152-bis-g", "152-bis-h", "152-bis-i", "152-bis-j", "152-bis-k", "152-bis-l", "152-ter", "152-ter-a", "152-ter-b", "152-ter-c", "152-ter-d", "152-ter-e", "152-ter-f", "152-ter-g", "152-ter-h", "152-ter-i", "152-ter-j", "152-ter-k", "152-ter-l", "152-ter-m", "152-quater", "152-quater-a", "152-quater-b", "152-quater-c", "152-quater-d", "152-quater-e", "152-quater-f", "152-quater-g", "152-quater-h", "152-quater-i", "152-quater-j", "152-quater-k", "152-quater-l", "152-quater-m", "152-quater-n", "152-quater-ñ", "152-quater-o", "152-quater-o-bis", "152-quater-o-ter", "152-quater-p", "152-quater-q", "152-quater-r", "152-quater-s", "152-quater-t", "152-quater-u", "152-quater-v", "152-quater-w", "152-quater-x", "152-quater-y", "152-quater-z", "152-quinquies-a", "152-quinquies-b", "152-quinquies-c", "152-quinquies-d", "152-quinquies-e", "152-quinquies-f", "152-quinquies-g", "152-quinquies-h", "152-quinquies-i", "153", "154", "154-bis", "154-ter", "155", "156", "157", "157-bis", "157-ter", "157-quater", "157-quinquies", "157-sexies", "157-septies", "158", "159", "160", "161", "161-bis", "162", "163", "163-bis", "164", "165", "166", "167", "168", "169", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "180", "181", "182", "183", "183-bis", "183-a", "183-b", "183-c", "183-d", "183-e", "183-f", "183-g", "183-h", "183-i", "183-j", "183-k", "183-l", "183-m", "183-n", "183-ñ", "183-o", "183-p", "183-q", "183-r", "183-s", "183-t", "183-u", "183-v", "183-w", "183-x", "183-y", "183-z", "183-aa", "183-ab", "183-ac", "183-ad", "183-ae"]

end LeyesChile.Estructura.CodigoTrabajo.Libro1
