-- Archivo generado por scripts/estructura.py a partir de
-- fuentes/ley-18216/estructura/ley.json. No editar a mano.
import LeyesChile.Nucleo.Deontico

namespace LeyesChile.Estructura.Ley18216.Ley

open LeyesChile.Estructura

/-- Art. 1 (deontico). -/
def a_1 : List Norma := [
  { articulo := "1", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "sustituir_pena_privativa",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "1", inciso := 2, modalidad := .prohibicion, sujeto := "tribunal", conducta := "sustituir_pena_privativa",
    condiciones := ["delito_excluido_art_1"], excepciones := ["atenuante_11_1"], remiteA := ["codigo-penal:141", "codigo-penal:142", "codigo-penal:361", "codigo-penal:390", "codigo-penal:391", "ley-17798"] }
]

/-- Art. 2 (remision). -/
def a_2 : List Norma := [
  { articulo := "2", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "sustituir_pena_en_faltas",
    condiciones := [], excepciones := [], remiteA := ["codigo-procesal-penal:398", "ley-18287"] }
]

/-- Art. 2-bis (deontico). -/
def a_2_bis : List Norma := [
  { articulo := "2-bis", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "exigir_huella_genetica",
    condiciones := ["delito_contra_la_propiedad_art_2_bis"], excepciones := [], remiteA := ["ley-19970"] }
]

/-- Art. 3 (definicion). -/
def a_3 : List Norma := [
  { articulo := "3", inciso := 1, modalidad := .definicion, sujeto := "otro:remision_condicional", conducta := "remision_condicional",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 4 (computable). -/
def a_4 : List Norma := [
  { articulo := "4", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "conceder_remision_condicional",
    condiciones := ["pena_hasta_tres_anios", "sin_condenas_anteriores", "pronostico_favorable"], excepciones := [], remiteA := [] },
  { articulo := "4", inciso := 2, modalidad := .prohibicion, sujeto := "tribunal", conducta := "conceder_remision_condicional",
    condiciones := ["delito_art_15_b"], excepciones := [], remiteA := ["15", "15-bis"] }
]

/-- Art. 5 (computable). -/
def a_5 : List Norma := [
  { articulo := "5", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "fijar_plazo_de_observacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 7 (computable). -/
def a_7 : List Norma := [
  { articulo := "7", inciso := 1, modalidad := .definicion, sujeto := "otro:reclusion_parcial", conducta := "reclusion_parcial",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 8 (computable). -/
def a_8 : List Norma := [
  { articulo := "8", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "conceder_reclusion_parcial",
    condiciones := ["pena_hasta_tres_anios", "condenas_anteriores_hasta_dos_anios"], excepciones := [], remiteA := [] },
  { articulo := "8", inciso := 2, modalidad := .prohibicion, sujeto := "tribunal", conducta := "conceder_reclusion_parcial",
    condiciones := ["reclusiones_parciales_previas"], excepciones := [], remiteA := [] }
]

/-- Art. 9 (computable). -/
def a_9 : List Norma := [
  { articulo := "9", inciso := 1, modalidad := .definicion, sujeto := "otro:reclusion_parcial", conducta := "conversion_reclusion_parcial",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 10 (definicion). -/
def a_10 : List Norma := [
  { articulo := "10", inciso := 1, modalidad := .definicion, sujeto := "otro:servicios", conducta := "servicios_en_beneficio_de_la_comunidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 11 (computable). -/
def a_11 : List Norma := [
  { articulo := "11", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "conceder_servicios_comunidad",
    condiciones := ["pena_hasta_300_dias", "voluntad_del_condenado", "demas_sustitutivas_improcedentes"], excepciones := [], remiteA := [] }
]

/-- Art. 12 (computable). -/
def a_12 : List Norma := [
  { articulo := "12", inciso := 1, modalidad := .definicion, sujeto := "otro:servicios", conducta := "conversion_servicios",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 12-bis (procedimental). -/
def a_12_bis : List Norma := [
  { articulo := "12-bis", inciso := 1, modalidad := .obligacion, sujeto := "otro:delegado", conducta := "informar_plan_de_servicios",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 12-ter (organico). -/
def a_12_ter : List Norma := [
  { articulo := "12-ter", inciso := 1, modalidad := .definicion, sujeto := "otro:delegado", conducta := "delegado_de_servicios",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 13 (deontico). -/
def a_13 : List Norma := [
  { articulo := "13", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "ejecutar_sustitutiva_militar",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 13-bis (procedimental). -/
def a_13_bis : List Norma := [
  { articulo := "13-bis", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "controlar_cumplimiento_de_servicios",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 14 (definicion). -/
def a_14 : List Norma := [
  { articulo := "14", inciso := 1, modalidad := .definicion, sujeto := "otro:libertad_vigilada", conducta := "libertad_vigilada",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 15 (computable). -/
def a_15 : List Norma := [
  { articulo := "15", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "conceder_libertad_vigilada",
    condiciones := ["pena_entre_dos_y_tres_anios", "sin_condenas_anteriores", "informe_favorable"], excepciones := [], remiteA := ["ley-20000:4"] }
]

/-- Art. 15-bis (computable). -/
def a_15_bis : List Norma := [
  { articulo := "15-bis", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "conceder_libertad_vigilada_intensiva",
    condiciones := ["pena_entre_tres_y_cinco_anios", "sin_condenas_anteriores", "informe_favorable"], excepciones := [], remiteA := [] }
]

/-- Art. 16 (computable). -/
def a_16 : List Norma := [
  { articulo := "16", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "fijar_plazo_de_intervencion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 17 (deontico). -/
def a_17 : List Norma := [
  { articulo := "17", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "imponer_condiciones_libertad_vigilada",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 17-bis (deontico). -/
def a_17_bis : List Norma := [
  { articulo := "17-bis", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "imponer_tratamiento_de_adicciones",
    condiciones := ["consumo_problematico"], excepciones := [], remiteA := [] }
]

/-- Art. 17-ter (deontico). -/
def a_17_ter : List Norma := [
  { articulo := "17-ter", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "imponer_condiciones_intensiva",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 17-quater (procedimental). -/
def a_17_quater : List Norma := [
  { articulo := "17-quater", inciso := 1, modalidad := .obligacion, sujeto := "otro:delegado", conducta := "supervisar_condenado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 18 (programatico). -/
def a_18 : List Norma := [
  { articulo := "18", inciso := 1, modalidad := .obligacion, sujeto := "estado", conducta := "promover_insercion_laboral",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 20 (organico). -/
def a_20 : List Norma := [
  { articulo := "20", inciso := 1, modalidad := .definicion, sujeto := "otro:delegado", conducta := "delegado_de_libertad_vigilada",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 20-bis (organico). -/
def a_20_bis : List Norma := [
  { articulo := "20-bis", inciso := 1, modalidad := .definicion, sujeto := "otro:delegado", conducta := "requisitos_de_delegado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 21 (organico). -/
def a_21 : List Norma := [
  { articulo := "21", inciso := 1, modalidad := .permiso, sujeto := "ministerio", conducta := "celebrar_convenios_de_control",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 22 (organico). -/
def a_22 : List Norma := [
  { articulo := "22", inciso := 1, modalidad := .obligacion, sujeto := "ministerio", conducta := "dictar_normas_tecnicas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 23 (procedimental). -/
def a_23 : List Norma := [
  { articulo := "23", inciso := 1, modalidad := .obligacion, sujeto := "otro:delegado", conducta := "informar_al_tribunal",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 23-bis (definicion). -/
def a_23_bis : List Norma := [
  { articulo := "23-bis", inciso := 1, modalidad := .definicion, sujeto := "otro:monitoreo", conducta := "monitoreo_telematico",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 23-bis-a (deontico). -/
def a_23_bis_a : List Norma := [
  { articulo := "23-bis-a", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "imponer_monitoreo",
    condiciones := [], excepciones := [], remiteA := ["33"] }
]

/-- Art. 23-ter (procedimental). -/
def a_23_ter : List Norma := [
  { articulo := "23-ter", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "expedir_orden_de_monitoreo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 23-quater (organico). -/
def a_23_quater : List Norma := [
  { articulo := "23-quater", inciso := 1, modalidad := .obligacion, sujeto := "gendarmeria", conducta := "administrar_dispositivo",
    condiciones := [], excepciones := [], remiteA := ["ley-19886"] }
]

/-- Art. 23-quinquies (deontico). -/
def a_23_quinquies : List Norma := [
  { articulo := "23-quinquies", inciso := 1, modalidad := .prohibicion, sujeto := "otro:terceros", conducta := "usar_informacion_de_monitoreo",
    condiciones := [], excepciones := ["investigacion_del_ministerio_publico"], remiteA := [] }
]

/-- Art. 23-sexies (deontico). -/
def a_23_sexies : List Norma := [
  { articulo := "23-sexies", inciso := 1, modalidad := .sancion, sujeto := "condenado", conducta := "inutilizar_dispositivo",
    condiciones := [], excepciones := [], remiteA := ["codigo-penal:484", "25", "27"] }
]

/-- Art. 23-septies (deontico). -/
def a_23_septies : List Norma := [
  { articulo := "23-septies", inciso := 1, modalidad := .obligacion, sujeto := "estado", conducta := "costear_monitoreo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 23-octies (remision). -/
def a_23_octies : List Norma := [
  { articulo := "23-octies", inciso := 1, modalidad := .otra, sujeto := "ministerio", conducta := "dictar_reglamento_de_monitoreo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 24 (procedimental). -/
def a_24 : List Norma := [
  { articulo := "24", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "informar_a_gendarmeria",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "24", inciso := 1, modalidad := .obligacion, sujeto := "condenado", conducta := "presentarse_a_gendarmeria",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 25 (deontico). -/
def a_25 : List Norma := [
  { articulo := "25", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "revocar_o_reemplazar_sustitutiva",
    condiciones := ["incumplimiento_grave_o_reiterado"], excepciones := [], remiteA := [] }
]

/-- Art. 26 (computable). -/
def a_26 : List Norma := [
  { articulo := "26", inciso := 1, modalidad := .otra, sujeto := "condenado", conducta := "cumplir_saldo_de_la_pena",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 27 (deontico). -/
def a_27 : List Norma := [
  { articulo := "27", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "revocar_o_reemplazar_sustitutiva",
    condiciones := ["nuevo_delito_con_condena_firme"], excepciones := [], remiteA := [] }
]

/-- Art. 28 (procedimental). -/
def a_28 : List Norma := [
  { articulo := "28", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "citar_audiencia_por_incumplimiento",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 29 (procedimental). -/
def a_29 : List Norma := [
  { articulo := "29", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "citar_audiencia_por_incumplimiento",
    condiciones := ["incumplimiento_de_servicios"], excepciones := [], remiteA := [] }
]

/-- Art. 30 (deontico). -/
def a_30 : List Norma := [
  { articulo := "30", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "revocar_servicios",
    condiciones := [], excepciones := [], remiteA := ["27"] }
]

/-- Art. 31 (computable). -/
def a_31 : List Norma := [
  { articulo := "31", inciso := 1, modalidad := .otra, sujeto := "condenado", conducta := "abonar_horas_trabajadas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 32 (computable). -/
def a_32 : List Norma := [
  { articulo := "32", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "reemplazar_por_sustitutiva_menos_intensa",
    condiciones := ["cumplida_mitad_del_periodo", "informe_favorable"], excepciones := [], remiteA := [] }
]

/-- Art. 33 (computable). -/
def a_33 : List Norma := [
  { articulo := "33", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "interrumpir_pena_privativa",
    condiciones := ["informe_favorable"], excepciones := [], remiteA := [] }
]

/-- Art. 34 (computable). -/
def a_34 : List Norma := [
  { articulo := "34", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "sustituir_por_expulsion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 35 (procedimental). -/
def a_35 : List Norma := [
  { articulo := "35", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "fundar_decision_sobre_sustitutiva",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 36 (remision). -/
def a_36 : List Norma := [
  { articulo := "36", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "conocer_ejecucion_de_sustitutiva",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 37 (procedimental). -/
def a_37 : List Norma := [
  { articulo := "37", inciso := 1, modalidad := .derecho, sujeto := "otro:intervinientes", conducta := "apelar_decision_sobre_sustitutiva",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 38 (deontico). -/
def a_38 : List Norma := [
  { articulo := "38", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "omitir_anotaciones_de_antecedentes",
    condiciones := ["sin_condenas_anteriores"], excepciones := [], remiteA := [] }
]

/-- Art. 39 (organico). -/
def a_39 : List Norma := [
  { articulo := "39", inciso := 1, modalidad := .obligacion, sujeto := "otro:comite_de_jueces", conducta := "designar_jueces_especializados",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 40 (deontico). -/
def a_40 : List Norma := [
  { articulo := "40", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "aplicar_ley_18216_a_adolescentes",
    condiciones := [], excepciones := [], remiteA := ["ley-20084"] }
]

def bloque0 : List Norma := a_1 ++ a_2 ++ a_2_bis ++ a_3 ++ a_4 ++ a_5 ++ a_7 ++ a_8 ++ a_9 ++ a_10 ++ a_11 ++ a_12 ++ a_12_bis ++ a_12_ter ++ a_13 ++ a_13_bis ++ a_14 ++ a_15 ++ a_15_bis ++ a_16 ++ a_17 ++ a_17_bis ++ a_17_ter ++ a_17_quater ++ a_18 ++ a_20 ++ a_20_bis ++ a_21 ++ a_22 ++ a_23 ++ a_23_bis ++ a_23_bis_a ++ a_23_ter ++ a_23_quater ++ a_23_quinquies ++ a_23_sexies ++ a_23_septies ++ a_23_octies ++ a_24 ++ a_25
def bloque1 : List Norma := a_26 ++ a_27 ++ a_28 ++ a_29 ++ a_30 ++ a_31 ++ a_32 ++ a_33 ++ a_34 ++ a_35 ++ a_36 ++ a_37 ++ a_38 ++ a_39 ++ a_40

def normas : List Norma := bloque0 ++ bloque1

def articulos : List String := ["1", "2", "2-bis", "3", "4", "5", "7", "8", "9", "10", "11", "12", "12-bis", "12-ter", "13", "13-bis", "14", "15", "15-bis", "16", "17", "17-bis", "17-ter", "17-quater", "18", "20", "20-bis", "21", "22", "23", "23-bis", "23-bis-a", "23-ter", "23-quater", "23-quinquies", "23-sexies", "23-septies", "23-octies", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40"]

end LeyesChile.Estructura.Ley18216.Ley
