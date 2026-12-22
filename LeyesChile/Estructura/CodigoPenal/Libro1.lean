-- Archivo generado por scripts/estructura.py a partir de
-- fuentes/codigo-penal/estructura/libro-1.json. No editar a mano.
import LeyesChile.Nucleo.Deontico

namespace LeyesChile.Estructura.CodigoPenal.Libro1

open LeyesChile.Estructura

/-- Art. 1 (definicion). -/
def a_1 : List Norma := [
  { articulo := "1", inciso := 1, modalidad := .definicion, sujeto := "otro:delito", conducta := "accion_u_omision_voluntaria_penada",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "1", inciso := 2, modalidad := .presuncion, sujeto := "imputado", conducta := "obrar_voluntariamente",
    condiciones := [], excepciones := ["consta_lo_contrario"], remiteA := [] },
  { articulo := "1", inciso := 3, modalidad := .otra, sujeto := "imputado", conducta := "responder_por_delito",
    condiciones := ["error_en_la_persona"], excepciones := [], remiteA := [] }
]

/-- Art. 2 (definicion). -/
def a_2 : List Norma := [
  { articulo := "2", inciso := 1, modalidad := .definicion, sujeto := "otro:cuasidelito", conducta := "obrar_con_culpa",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 3 (definicion). -/
def a_3 : List Norma := [
  { articulo := "3", inciso := 1, modalidad := .definicion, sujeto := "otro:delito", conducta := "clasificar_por_gravedad",
    condiciones := [], excepciones := [], remiteA := ["21"] }
]

/-- Art. 4 (definicion). -/
def a_4 : List Norma := [
  { articulo := "4", inciso := 1, modalidad := .definicion, sujeto := "otro:cuasidelito", conducta := "clasificar_por_gravedad",
    condiciones := [], excepciones := [], remiteA := ["3"] }
]

/-- Art. 5 (deontico). -/
def a_5 : List Norma := [
  { articulo := "5", inciso := 1, modalidad := .obligacion, sujeto := "otro:habitantes", conducta := "sujetarse_a_ley_penal_chilena",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 6 (deontico). -/
def a_6 : List Norma := [
  { articulo := "6", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "castigar_delito_cometido_en_el_extranjero",
    condiciones := [], excepciones := ["caso_determinado_por_la_ley"], remiteA := [] }
]

/-- Art. 7 (definicion). -/
def a_7 : List Norma := [
  { articulo := "7", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "castigar_frustracion_y_tentativa",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "7", inciso := 2, modalidad := .definicion, sujeto := "otro:delito", conducta := "frustracion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "7", inciso := 3, modalidad := .definicion, sujeto := "otro:delito", conducta := "tentativa",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 8 (deontico). -/
def a_8 : List Norma := [
  { articulo := "8", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "castigar_conspiracion_o_proposicion",
    condiciones := [], excepciones := ["penada_especialmente"], remiteA := [] },
  { articulo := "8", inciso := 2, modalidad := .definicion, sujeto := "otro:conspiracion", conducta := "concierto_para_delinquir",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "8", inciso := 3, modalidad := .definicion, sujeto := "otro:proposicion", conducta := "proponer_ejecucion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "8", inciso := 4, modalidad := .otra, sujeto := "imputado", conducta := "eximirse_por_desistimiento",
    condiciones := ["desiste_antes_de_ejecutar", "denuncia_el_plan"], excepciones := [], remiteA := [] }
]

/-- Art. 9 (deontico). -/
def a_9 : List Norma := [
  { articulo := "9", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "castigar_falta_no_consumada",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 10 (deontico). -/
def a_10 : List Norma := [
  { articulo := "10", inciso := 1, modalidad := .otra, sujeto := "imputado", conducta := "exencion_responsabilidad_penal",
    condiciones := ["privado_totalmente_de_razon"], excepciones := ["intervalo_lucido"], remiteA := [] },
  { articulo := "10", inciso := 2, modalidad := .otra, sujeto := "imputado", conducta := "exencion_responsabilidad_penal",
    condiciones := ["menor_de_dieciocho"], excepciones := [], remiteA := ["ley-20084"] },
  { articulo := "10", inciso := 4, modalidad := .otra, sujeto := "imputado", conducta := "exencion_responsabilidad_penal",
    condiciones := ["agresion_ilegitima", "necesidad_racional_del_medio", "falta_de_provocacion"], excepciones := [], remiteA := [] },
  { articulo := "10", inciso := 5, modalidad := .otra, sujeto := "imputado", conducta := "exencion_responsabilidad_penal",
    condiciones := ["agresion_ilegitima", "necesidad_racional_del_medio"], excepciones := [], remiteA := [] },
  { articulo := "10", inciso := 6, modalidad := .otra, sujeto := "imputado", conducta := "exencion_responsabilidad_penal",
    condiciones := ["agresion_ilegitima", "necesidad_racional_del_medio"], excepciones := [], remiteA := [] },
  { articulo := "10", inciso := 7, modalidad := .presuncion, sujeto := "imputado", conducta := "legitima_defensa_presunta",
    condiciones := [], excepciones := [], remiteA := ["440", "141", "142", "361", "362", "390", "391", "433", "436"] },
  { articulo := "10", inciso := 8, modalidad := .presuncion, sujeto := "otro:fuerzas_de_orden", conducta := "legitima_defensa_presunta",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "10", inciso := 9, modalidad := .otra, sujeto := "imputado", conducta := "exencion_responsabilidad_penal",
    condiciones := ["mal_inminente", "mal_evitado_mayor", "sin_otro_medio"], excepciones := [], remiteA := [] },
  { articulo := "10", inciso := 10, modalidad := .otra, sujeto := "imputado", conducta := "exencion_responsabilidad_penal",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "10", inciso := 11, modalidad := .otra, sujeto := "imputado", conducta := "exencion_responsabilidad_penal",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "10", inciso := 12, modalidad := .otra, sujeto := "imputado", conducta := "exencion_responsabilidad_penal",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "10", inciso := 13, modalidad := .otra, sujeto := "imputado", conducta := "exencion_responsabilidad_penal",
    condiciones := ["mal_inminente", "sin_otro_medio"], excepciones := [], remiteA := [] },
  { articulo := "10", inciso := 14, modalidad := .otra, sujeto := "imputado", conducta := "exencion_responsabilidad_penal",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "10", inciso := 15, modalidad := .otra, sujeto := "imputado", conducta := "exencion_responsabilidad_penal",
    condiciones := [], excepciones := ["penado_expresamente"], remiteA := [] }
]

/-- Art. 11 (deontico). -/
def a_11 : List Norma := [
  { articulo := "11", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "atenuar_pena",
    condiciones := [], excepciones := [], remiteA := ["10"] }
]

/-- Art. 12 (deontico). -/
def a_12 : List Norma := [
  { articulo := "12", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "agravar_pena",
    condiciones := [], excepciones := [], remiteA := ["132"] }
]

/-- Art. 13 (deontico). -/
def a_13 : List Norma := [
  { articulo := "13", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "atenuar_o_agravar_por_parentesco",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 14 (definicion). -/
def a_14 : List Norma := [
  { articulo := "14", inciso := 1, modalidad := .definicion, sujeto := "otro:responsables", conducta := "autores_complices_encubridores",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 15 (definicion). -/
def a_15 : List Norma := [
  { articulo := "15", inciso := 1, modalidad := .definicion, sujeto := "autor", conducta := "autoria",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 16 (definicion). -/
def a_16 : List Norma := [
  { articulo := "16", inciso := 1, modalidad := .definicion, sujeto := "complice", conducta := "complicidad",
    condiciones := [], excepciones := [], remiteA := ["15"] }
]

/-- Art. 17 (definicion). -/
def a_17 : List Norma := [
  { articulo := "17", inciso := 1, modalidad := .definicion, sujeto := "encubridor", conducta := "encubrimiento",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "17", inciso := 2, modalidad := .otra, sujeto := "encubridor", conducta := "eximirse_por_parentesco",
    condiciones := ["encubre_a_pariente"], excepciones := ["aprovechamiento_de_efectos"], remiteA := [] }
]

/-- Art. 18 (deontico). -/
def a_18 : List Norma := [
  { articulo := "18", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "aplicar_pena_no_previa",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "18", inciso := 2, modalidad := .obligacion, sujeto := "tribunal", conducta := "aplicar_ley_mas_favorable",
    condiciones := ["ley_posterior_mas_favorable"], excepciones := [], remiteA := [] },
  { articulo := "18", inciso := 3, modalidad := .obligacion, sujeto := "tribunal", conducta := "modificar_sentencia_por_ley_favorable",
    condiciones := ["ley_posterior_mas_favorable", "sentencia_ejecutoriada"], excepciones := [], remiteA := [] }
]

/-- Art. 19 (deontico). -/
def a_19 : List Norma := [
  { articulo := "19", inciso := 1, modalidad := .otra, sujeto := "victima", conducta := "perdonar_extingue_accion",
    condiciones := [], excepciones := ["delito_de_previa_instancia"], remiteA := [] }
]

/-- Art. 20 (definicion). -/
def a_20 : List Norma := [
  { articulo := "20", inciso := 1, modalidad := .definicion, sujeto := "otro:medidas", conducta := "no_son_penas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 21 (definicion). -/
def a_21 : List Norma := [
  { articulo := "21", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "escala_general",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 22 (definicion). -/
def a_22 : List Norma := [
  { articulo := "22", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "penas_accesorias",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 23 (deontico). -/
def a_23 : List Norma := [
  { articulo := "23", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "imponer_caucion_o_vigilancia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 24 (deontico). -/
def a_24 : List Norma := [
  { articulo := "24", inciso := 1, modalidad := .obligacion, sujeto := "condenado", conducta := "pagar_costas_y_perjuicios",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 24-bis (deontico). -/
def a_24_bis : List Norma := [
  { articulo := "24-bis", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "decretar_comiso_de_ganancias",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "24-bis", inciso := 4, modalidad := .plazo, sujeto := "estado", conducta := "prescribir_comiso_de_ganancias",
    condiciones := [], excepciones := [], remiteA := ["94"] }
]

/-- Art. 24-ter (deontico). -/
def a_24_ter : List Norma := [
  { articulo := "24-ter", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "decretar_comiso_de_ganancias",
    condiciones := ["tercero_adquirente_de_ganancia"], excepciones := [], remiteA := [] }
]

/-- Art. 25 (computable). -/
def a_25 : List Norma := [
  { articulo := "25", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "duracion_penas_temporales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "25", inciso := 5, modalidad := .definicion, sujeto := "otro:penas", conducta := "duracion_prision",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "25", inciso := 6, modalidad := .definicion, sujeto := "otro:penas", conducta := "tope_multa",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "25", inciso := 9, modalidad := .definicion, sujeto := "otro:penas", conducta := "tope_caucion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 26 (computable). -/
def a_26 : List Norma := [
  { articulo := "26", inciso := 1, modalidad := .plazo, sujeto := "estado", conducta := "contar_pena_desde_aprehension",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 27 (deontico). -/
def a_27 : List Norma := [
  { articulo := "27", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "imponer_pena_accesoria",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 28 (deontico). -/
def a_28 : List Norma := [
  { articulo := "28", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "imponer_pena_accesoria",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 29 (deontico). -/
def a_29 : List Norma := [
  { articulo := "29", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "imponer_pena_accesoria",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 30 (deontico). -/
def a_30 : List Norma := [
  { articulo := "30", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "imponer_pena_accesoria",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 31 (deontico). -/
def a_31 : List Norma := [
  { articulo := "31", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "decretar_comiso_de_instrumentos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 31-bis (deontico). -/
def a_31_bis : List Norma := [
  { articulo := "31-bis", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "decretar_comiso_de_instrumentos",
    condiciones := ["sentencia_condenatoria"], excepciones := ["tercero_de_buena_fe"], remiteA := [] }
]

/-- Art. 31-ter (deontico). -/
def a_31_ter : List Norma := [
  { articulo := "31-ter", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "decretar_comiso_de_efectos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 32 (definicion). -/
def a_32 : List Norma := [
  { articulo := "32", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "presidio_con_trabajo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "32", inciso := 2, modalidad := .plazo, sujeto := "condenado", conducta := "acceder_a_libertad_condicional",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 33 (definicion). -/
def a_33 : List Norma := [
  { articulo := "33", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "pena_restrictiva_de_libertad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 34 (definicion). -/
def a_34 : List Norma := [
  { articulo := "34", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "pena_restrictiva_de_libertad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 35 (definicion). -/
def a_35 : List Norma := [
  { articulo := "35", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "pena_restrictiva_de_libertad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 36 (definicion). -/
def a_36 : List Norma := [
  { articulo := "36", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "pena_restrictiva_de_libertad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 37 (definicion). -/
def a_37 : List Norma := [
  { articulo := "37", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "pena_aflictiva",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 38 (definicion). -/
def a_38 : List Norma := [
  { articulo := "38", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "efectos_inhabilitacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 39 (definicion). -/
def a_39 : List Norma := [
  { articulo := "39", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "efectos_inhabilitacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 39-bis (definicion). -/
def a_39_bis : List Norma := [
  { articulo := "39-bis", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "efectos_inhabilitacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 39-ter (definicion). -/
def a_39_ter : List Norma := [
  { articulo := "39-ter", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "efectos_inhabilitacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 39-quater (definicion). -/
def a_39_quater : List Norma := [
  { articulo := "39-quater", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "efectos_inhabilitacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 40 (deontico). -/
def a_40 : List Norma := [
  { articulo := "40", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "efectos_suspension",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "40", inciso := 2, modalidad := .otra, sujeto := "imputado", conducta := "perder_mitad_del_sueldo",
    condiciones := ["suspension_durante_el_juicio"], excepciones := [], remiteA := [] }
]

/-- Art. 41 (deontico). -/
def a_41 : List Norma := [
  { articulo := "41", inciso := 1, modalidad := .otra, sujeto := "otro:eclesiastico", conducta := "efectos_inhabilitacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 42 (definicion). -/
def a_42 : List Norma := [
  { articulo := "42", inciso := 1, modalidad := .definicion, sujeto := "otro:derechos_politicos", conducta := "derechos_politicos",
    condiciones := [], excepciones := [], remiteA := ["constitucion:17"] }
]

/-- Art. 43 (deontico). -/
def a_43 : List Norma := [
  { articulo := "43", inciso := 1, modalidad := .otra, sujeto := "otro:indulto", conducta := "extender_indulto_a_accesoria",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 44 (deontico). -/
def a_44 : List Norma := [
  { articulo := "44", inciso := 1, modalidad := .otra, sujeto := "otro:indulto", conducta := "reponer_profesion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 45 (deontico). -/
def a_45 : List Norma := [
  { articulo := "45", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "imponer_condiciones_de_vigilancia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 46 (computable). -/
def a_46 : List Norma := [
  { articulo := "46", inciso := 1, modalidad := .obligacion, sujeto := "condenado", conducta := "presentar_fiador",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "46", inciso := 2, modalidad := .otra, sujeto := "condenado", conducta := "cumplir_reclusion_sustitutiva",
    condiciones := ["no_presenta_fiador"], excepciones := [], remiteA := [] }
]

/-- Art. 47 (definicion). -/
def a_47 : List Norma := [
  { articulo := "47", inciso := 1, modalidad := .definicion, sujeto := "otro:costas", conducta := "costas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 48 (computable). -/
def a_48 : List Norma := [
  { articulo := "48", inciso := 1, modalidad := .otra, sujeto := "condenado", conducta := "pagar_responsabilidades_pecuniarias",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 49 (computable). -/
def a_49 : List Norma := [
  { articulo := "49", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "sustituir_multa_por_servicios",
    condiciones := ["sin_bienes_para_multa", "acuerdo_del_condenado"], excepciones := [], remiteA := [] },
  { articulo := "49", inciso := 2, modalidad := .obligacion, sujeto := "tribunal", conducta := "sustituir_multa_por_reclusion",
    condiciones := ["sin_bienes_para_multa"], excepciones := ["imposibilidad_de_cumplir", "cumple_reclusion_menor_maxima_o_mas"], remiteA := [] },
  { articulo := "49", inciso := 3, modalidad := .prohibicion, sujeto := "tribunal", conducta := "sustituir_multa_por_reclusion",
    condiciones := ["imposibilidad_de_cumplir"], excepciones := [], remiteA := [] }
]

/-- Art. 49-bis (definicion). -/
def a_49_bis : List Norma := [
  { articulo := "49-bis", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "servicios_en_beneficio_de_la_comunidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 49-ter (computable). -/
def a_49_ter : List Norma := [
  { articulo := "49-ter", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "conversion_servicios",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 49-quater (procedimental). -/
def a_49_quater : List Norma := [
  { articulo := "49-quater", inciso := 1, modalidad := .obligacion, sujeto := "gendarmeria", conducta := "informar_plan_de_servicios",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 49-quinquies (procedimental). -/
def a_49_quinquies : List Norma := [
  { articulo := "49-quinquies", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "citar_audiencia_por_incumplimiento",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 49-sexies (procedimental). -/
def a_49_sexies : List Norma := [
  { articulo := "49-sexies", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "revocar_servicios",
    condiciones := ["incumplimiento_de_servicios"], excepciones := [], remiteA := [] }
]

/-- Art. 50 (computable). -/
def a_50 : List Norma := [
  { articulo := "50", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "imponer_pena_del_delito",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 51 (computable). -/
def a_51 : List Norma := [
  { articulo := "51", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "rebajar_grados",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 52 (computable). -/
def a_52 : List Norma := [
  { articulo := "52", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "rebajar_grados",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 53 (computable). -/
def a_53 : List Norma := [
  { articulo := "53", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "rebajar_grados",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 54 (computable). -/
def a_54 : List Norma := [
  { articulo := "54", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "rebajar_grados",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 55 (remision). -/
def a_55 : List Norma := [
  { articulo := "55", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "rebajar_grados",
    condiciones := [], excepciones := [], remiteA := ["51", "52", "53", "54"] }
]

/-- Art. 56 (computable). -/
def a_56 : List Norma := [
  { articulo := "56", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "grados_de_pena_divisible",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 57 (definicion). -/
def a_57 : List Norma := [
  { articulo := "57", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "grado_es_pena_distinta",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 58 (definicion). -/
def a_58 : List Norma := [
  { articulo := "58", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "pena_compuesta",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 59 (computable). -/
def a_59 : List Norma := [
  { articulo := "59", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "escalas_graduales",
    condiciones := [], excepciones := [], remiteA := ["51", "52", "53", "54"] }
]

/-- Art. 60 (computable). -/
def a_60 : List Norma := [
  { articulo := "60", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "multa_como_ultimo_grado",
    condiciones := [], excepciones := [], remiteA := ["25", "70"] }
]

/-- Art. 61 (computable). -/
def a_61 : List Norma := [
  { articulo := "61", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "rebajar_desde_el_minimo",
    condiciones := [], excepciones := [], remiteA := ["59"] }
]

/-- Art. 62 (remision). -/
def a_62 : List Norma := [
  { articulo := "62", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "considerar_circunstancias",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 63 (deontico). -/
def a_63 : List Norma := [
  { articulo := "63", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "agravar_pena",
    condiciones := ["agravante_inherente_o_tipica"], excepciones := [], remiteA := [] }
]

/-- Art. 64 (deontico). -/
def a_64 : List Norma := [
  { articulo := "64", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "comunicar_circunstancias",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 65 (computable). -/
def a_65 : List Norma := [
  { articulo := "65", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "aplicar_pena_indivisible",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 66 (computable). -/
def a_66 : List Norma := [
  { articulo := "66", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "determinar_grado_de_pena_compuesta",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 67 (computable). -/
def a_67 : List Norma := [
  { articulo := "67", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "determinar_dentro_del_grado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 68 (computable). -/
def a_68 : List Norma := [
  { articulo := "68", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "determinar_grado_de_marco",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 68-bis (computable). -/
def a_68_bis : List Norma := [
  { articulo := "68-bis", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "rebajar_grados",
    condiciones := ["atenuante_muy_calificada"], excepciones := [], remiteA := [] }
]

/-- Art. 68-ter (computable). -/
def a_68_ter : List Norma := [
  { articulo := "68-ter", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "excluir_grado_minimo",
    condiciones := ["agravante_reincidencia"], excepciones := ["atenuante_11_1_o_11_9"], remiteA := ["12"] },
  { articulo := "68-ter", inciso := 3, modalidad := .obligacion, sujeto := "tribunal", conducta := "aumentar_un_grado",
    condiciones := ["agravante_reincidencia", "segunda_condena"], excepciones := ["atenuante_11_1_o_11_9"], remiteA := [] }
]

/-- Art. 69 (computable). -/
def a_69 : List Norma := [
  { articulo := "69", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "determinar_cuantia_dentro_del_grado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 70 (computable). -/
def a_70 : List Norma := [
  { articulo := "70", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "determinar_cuantia_multa",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 71 (remision). -/
def a_71 : List Norma := [
  { articulo := "71", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "penar_como_cuasidelito",
    condiciones := [], excepciones := [], remiteA := ["10", "490"] }
]

/-- Art. 72 (computable). -/
def a_72 : List Norma := [
  { articulo := "72", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "excluir_grado_minimo",
    condiciones := ["interviene_adolescente"], excepciones := [], remiteA := [] },
  { articulo := "72", inciso := 2, modalidad := .obligacion, sujeto := "tribunal", conducta := "aumentar_un_grado",
    condiciones := ["interviene_menor_de_catorce"], excepciones := [], remiteA := [] }
]

/-- Art. 73 (computable). -/
def a_73 : List Norma := [
  { articulo := "73", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "rebajar_grados",
    condiciones := ["eximente_incompleta_mayoria_requisitos"], excepciones := [], remiteA := ["10"] }
]

/-- Art. 74 (computable). -/
def a_74 : List Norma := [
  { articulo := "74", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "acumular_penas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 75 (computable). -/
def a_75 : List Norma := [
  { articulo := "75", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "aplicar_pena_mayor_del_delito_mas_grave",
    condiciones := [], excepciones := [], remiteA := ["74"] }
]

/-- Art. 76 (deontico). -/
def a_76 : List Norma := [
  { articulo := "76", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "imponer_pena_accesoria",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 77 (computable). -/
def a_77 : List Norma := [
  { articulo := "77", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "tomar_grado_de_la_escala",
    condiciones := [], excepciones := [], remiteA := ["59"] }
]

/-- Art. 78 (computable). -/
def a_78 : List Norma := [
  { articulo := "78", inciso := 1, modalidad := .definicion, sujeto := "otro:penas", conducta := "equivalencia_penas_antiguas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 78-bis (computable). -/
def a_78_bis : List Norma := [
  { articulo := "78-bis", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "abonar_multa_administrativa",
    condiciones := [], excepciones := [], remiteA := ["20"] }
]

/-- Art. 79 (deontico). -/
def a_79 : List Norma := [
  { articulo := "79", inciso := 1, modalidad := .prohibicion, sujeto := "estado", conducta := "ejecutar_pena",
    condiciones := [], excepciones := ["sentencia_ejecutoriada"], remiteA := [] }
]

/-- Art. 80 (deontico). -/
def a_80 : List Norma := [
  { articulo := "80", inciso := 1, modalidad := .prohibicion, sujeto := "estado", conducta := "ejecutar_pena_en_forma_no_legal",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 81 (remision). -/
def a_81 : List Norma := [
  { articulo := "81", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "tratar_demencia_sobreviniente",
    condiciones := [], excepciones := [], remiteA := ["codigo-procesal-penal:482"] }
]

/-- Art. 86 (deontico). -/
def a_86 : List Norma := [
  { articulo := "86", inciso := 1, modalidad := .obligacion, sujeto := "condenado", conducta := "cumplir_en_establecimiento_reglamentario",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 87 (deontico). -/
def a_87 : List Norma := [
  { articulo := "87", inciso := 1, modalidad := .obligacion, sujeto := "estado", conducta := "separar_menores_de_21_y_mujeres",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 88 (computable). -/
def a_88 : List Norma := [
  { articulo := "88", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "destinar_producto_del_trabajo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 89 (deontico). -/
def a_89 : List Norma := [
  { articulo := "89", inciso := 1, modalidad := .permiso, sujeto := "condenado", conducta := "trabajar_en_beneficio_propio",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 89-bis (deontico). -/
def a_89_bis : List Norma := [
  { articulo := "89-bis", inciso := 1, modalidad := .permiso, sujeto := "ministerio", conducta := "trasladar_condenado_extranjero",
    condiciones := [], excepciones := [], remiteA := ["411-bis", "411-ter", "411-quater", "411-quinquies"] }
]

/-- Art. 90 (computable). -/
def a_90 : List Norma := [
  { articulo := "90", inciso := 1, modalidad := .sancion, sujeto := "condenado", conducta := "quebrantar_condena",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 91 (computable). -/
def a_91 : List Norma := [
  { articulo := "91", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "acumular_penas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 92 (computable). -/
def a_92 : List Norma := [
  { articulo := "92", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "aplicar_reincidencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 93 (deontico). -/
def a_93 : List Norma := [
  { articulo := "93", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "extinguir_responsabilidad_penal",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 94 (computable). -/
def a_94 : List Norma := [
  { articulo := "94", inciso := 1, modalidad := .plazo, sujeto := "estado", conducta := "prescribir_accion_penal",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 94-bis (deontico). -/
def a_94_bis : List Norma := [
  { articulo := "94-bis", inciso := 1, modalidad := .prohibicion, sujeto := "estado", conducta := "prescribir_accion_penal",
    condiciones := ["delito_sexual_contra_menor"], excepciones := [], remiteA := [] }
]

/-- Art. 95 (computable). -/
def a_95 : List Norma := [
  { articulo := "95", inciso := 1, modalidad := .plazo, sujeto := "estado", conducta := "computar_prescripcion_desde_el_delito",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 96 (computable). -/
def a_96 : List Norma := [
  { articulo := "96", inciso := 1, modalidad := .plazo, sujeto := "estado", conducta := "interrumpir_o_suspender_prescripcion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 97 (computable). -/
def a_97 : List Norma := [
  { articulo := "97", inciso := 1, modalidad := .plazo, sujeto := "estado", conducta := "prescribir_pena",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 98 (computable). -/
def a_98 : List Norma := [
  { articulo := "98", inciso := 1, modalidad := .plazo, sujeto := "estado", conducta := "computar_prescripcion_de_pena",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 99 (computable). -/
def a_99 : List Norma := [
  { articulo := "99", inciso := 1, modalidad := .plazo, sujeto := "estado", conducta := "interrumpir_prescripcion_de_pena",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 100 (computable). -/
def a_100 : List Norma := [
  { articulo := "100", inciso := 1, modalidad := .plazo, sujeto := "estado", conducta := "computar_ausencia_doble",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 101 (deontico). -/
def a_101 : List Norma := [
  { articulo := "101", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "aplicar_prescripcion_a_todos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 102 (procedimental). -/
def a_102 : List Norma := [
  { articulo := "102", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "declarar_prescripcion_de_oficio",
    condiciones := ["imputado_presente"], excepciones := [], remiteA := [] }
]

/-- Art. 103 (computable). -/
def a_103 : List Norma := [
  { articulo := "103", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "aplicar_media_prescripcion",
    condiciones := ["transcurrida_mitad_del_plazo"], excepciones := [], remiteA := [] }
]

/-- Art. 104 (computable). -/
def a_104 : List Norma := [
  { articulo := "104", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "agravar_pena",
    condiciones := ["transcurrido_plazo_104"], excepciones := [], remiteA := ["12"] }
]

/-- Art. 105 (computable). -/
def a_105 : List Norma := [
  { articulo := "105", inciso := 1, modalidad := .plazo, sujeto := "estado", conducta := "extinguir_inhabilidades",
    condiciones := [], excepciones := [], remiteA := ["98", "99", "100"] }
]

def bloque0 : List Norma := a_1 ++ a_2 ++ a_3 ++ a_4 ++ a_5 ++ a_6 ++ a_7 ++ a_8 ++ a_9 ++ a_10 ++ a_11 ++ a_12 ++ a_13 ++ a_14 ++ a_15 ++ a_16 ++ a_17 ++ a_18 ++ a_19 ++ a_20 ++ a_21 ++ a_22 ++ a_23 ++ a_24 ++ a_24_bis ++ a_24_ter ++ a_25 ++ a_26 ++ a_27 ++ a_28 ++ a_29 ++ a_30 ++ a_31 ++ a_31_bis ++ a_31_ter ++ a_32 ++ a_33 ++ a_34 ++ a_35 ++ a_36
def bloque1 : List Norma := a_37 ++ a_38 ++ a_39 ++ a_39_bis ++ a_39_ter ++ a_39_quater ++ a_40 ++ a_41 ++ a_42 ++ a_43 ++ a_44 ++ a_45 ++ a_46 ++ a_47 ++ a_48 ++ a_49 ++ a_49_bis ++ a_49_ter ++ a_49_quater ++ a_49_quinquies ++ a_49_sexies ++ a_50 ++ a_51 ++ a_52 ++ a_53 ++ a_54 ++ a_55 ++ a_56 ++ a_57 ++ a_58 ++ a_59 ++ a_60 ++ a_61 ++ a_62 ++ a_63 ++ a_64 ++ a_65 ++ a_66 ++ a_67 ++ a_68
def bloque2 : List Norma := a_68_bis ++ a_68_ter ++ a_69 ++ a_70 ++ a_71 ++ a_72 ++ a_73 ++ a_74 ++ a_75 ++ a_76 ++ a_77 ++ a_78 ++ a_78_bis ++ a_79 ++ a_80 ++ a_81 ++ a_86 ++ a_87 ++ a_88 ++ a_89 ++ a_89_bis ++ a_90 ++ a_91 ++ a_92 ++ a_93 ++ a_94 ++ a_94_bis ++ a_95 ++ a_96 ++ a_97 ++ a_98 ++ a_99 ++ a_100 ++ a_101 ++ a_102 ++ a_103 ++ a_104 ++ a_105

def normas : List Norma := bloque0 ++ bloque1 ++ bloque2

def articulos : List String := ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "24-bis", "24-ter", "25", "26", "27", "28", "29", "30", "31", "31-bis", "31-ter", "32", "33", "34", "35", "36", "37", "38", "39", "39-bis", "39-ter", "39-quater", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "49-bis", "49-ter", "49-quater", "49-quinquies", "49-sexies", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66", "67", "68", "68-bis", "68-ter", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "78-bis", "79", "80", "81", "86", "87", "88", "89", "89-bis", "90", "91", "92", "93", "94", "94-bis", "95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105"]

end LeyesChile.Estructura.CodigoPenal.Libro1
