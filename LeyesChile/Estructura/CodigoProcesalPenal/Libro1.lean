-- Archivo generado por scripts/estructura.py a partir de
-- fuentes/codigo-procesal-penal/estructura/libro-1.json. No editar a mano.
import LeyesChile.Nucleo.Deontico

namespace LeyesChile.Estructura.CodigoProcesalPenal.Libro1

open LeyesChile.Estructura

/-- Art. 1 (deontico). -/
def a_1 : List Norma := [
  { articulo := "1", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "condenar_sin_juicio_previo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 2 (deontico). -/
def a_2 : List Norma := [
  { articulo := "2", inciso := 1, modalidad := .prohibicion, sujeto := "otro:comisiones_especiales", conducta := "juzgar",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 3 (organico). -/
def a_3 : List Norma := [
  { articulo := "3", inciso := 1, modalidad := .competencia, sujeto := "ministerio_publico", conducta := "dirigir_investigacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 4 (deontico). -/
def a_4 : List Norma := [
  { articulo := "4", inciso := 1, modalidad := .derecho, sujeto := "imputado", conducta := "ser_tratado_como_inocente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 5 (deontico). -/
def a_5 : List Norma := [
  { articulo := "5", inciso := 1, modalidad := .prohibicion, sujeto := "estado", conducta := "privar_de_libertad_sin_ley",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 6 (deontico). -/
def a_6 : List Norma := [
  { articulo := "6", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "proteger_a_la_victima",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 7 (definicion). -/
def a_7 : List Norma := [
  { articulo := "7", inciso := 1, modalidad := .definicion, sujeto := "imputado", conducta := "calidad_de_imputado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 8 (deontico). -/
def a_8 : List Norma := [
  { articulo := "8", inciso := 1, modalidad := .derecho, sujeto := "imputado", conducta := "ser_defendido_por_letrado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 9 (deontico). -/
def a_9 : List Norma := [
  { articulo := "9", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "pedir_autorizacion_judicial_previa",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 10 (procedimental). -/
def a_10 : List Norma := [
  { articulo := "10", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "cautelar_garantias",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 11 (deontico). -/
def a_11 : List Norma := [
  { articulo := "11", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "aplicar_ley_procesal_vigente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 12 (definicion). -/
def a_12 : List Norma := [
  { articulo := "12", inciso := 1, modalidad := .definicion, sujeto := "otro:intervinientes", conducta := "intervinientes",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 13 (deontico). -/
def a_13 : List Norma := [
  { articulo := "13", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "juzgar_dos_veces",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 14 (computable). -/
def a_14 : List Norma := [
  { articulo := "14", inciso := 1, modalidad := .plazo, sujeto := "estado", conducta := "computar_plazos_corridos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 15 (computable). -/
def a_15 : List Norma := [
  { articulo := "15", inciso := 1, modalidad := .plazo, sujeto := "estado", conducta := "computar_plazos_de_horas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 16 (procedimental). -/
def a_16 : List Norma := [
  { articulo := "16", inciso := 1, modalidad := .plazo, sujeto := "otro:intervinientes", conducta := "plazos_fatales",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 17 (procedimental). -/
def a_17 : List Norma := [
  { articulo := "17", inciso := 1, modalidad := .derecho, sujeto := "otro:intervinientes", conducta := "pedir_nuevo_plazo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 18 (procedimental). -/
def a_18 : List Norma := [
  { articulo := "18", inciso := 1, modalidad := .permiso, sujeto := "otro:intervinientes", conducta := "renunciar_plazos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 19 (deontico). -/
def a_19 : List Norma := [
  { articulo := "19", inciso := 1, modalidad := .obligacion, sujeto := "estado", conducta := "proporcionar_informacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 20 (procedimental). -/
def a_20 : List Norma := [
  { articulo := "20", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "solicitar_diligencia_a_otro_tribunal",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 20-bis (procedimental). -/
def a_20_bis : List Norma := [
  { articulo := "20-bis", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "tramitar_asistencia_internacional",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 21 (procedimental). -/
def a_21 : List Norma := [
  { articulo := "21", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "comunicar_por_medio_idoneo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 22 (procedimental). -/
def a_22 : List Norma := [
  { articulo := "22", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "comunicar_actuaciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 23 (procedimental). -/
def a_23 : List Norma := [
  { articulo := "23", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "citar_personas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 24 (procedimental). -/
def a_24 : List Norma := [
  { articulo := "24", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "notificar_resoluciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 25 (procedimental). -/
def a_25 : List Norma := [
  { articulo := "25", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "notificar_resoluciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 26 (procedimental). -/
def a_26 : List Norma := [
  { articulo := "26", inciso := 1, modalidad := .obligacion, sujeto := "otro:intervinientes", conducta := "senalar_domicilio",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 27 (procedimental). -/
def a_27 : List Norma := [
  { articulo := "27", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "senalar_domicilio",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 28 (procedimental). -/
def a_28 : List Norma := [
  { articulo := "28", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "notificar_resoluciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 29 (procedimental). -/
def a_29 : List Norma := [
  { articulo := "29", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "notificar_resoluciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 30 (procedimental). -/
def a_30 : List Norma := [
  { articulo := "30", inciso := 1, modalidad := .presuncion, sujeto := "tribunal", conducta := "notificar_resoluciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 31 (procedimental). -/
def a_31 : List Norma := [
  { articulo := "31", inciso := 1, modalidad := .permiso, sujeto := "otro:intervinientes", conducta := "proponer_forma_de_notificacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 32 (remision). -/
def a_32 : List Norma := [
  { articulo := "32", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "notificar_resoluciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 33 (procedimental). -/
def a_33 : List Norma := [
  { articulo := "33", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "citar_personas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 34 (procedimental). -/
def a_34 : List Norma := [
  { articulo := "34", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "ordenar_fuerza_publica",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 35 (deontico). -/
def a_35 : List Norma := [
  { articulo := "35", inciso := 1, modalidad := .nulidad, sujeto := "juez", conducta := "delegar_funciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 36 (deontico). -/
def a_36 : List Norma := [
  { articulo := "36", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "fundamentar_resoluciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 37 (procedimental). -/
def a_37 : List Norma := [
  { articulo := "37", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "firmar_resoluciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 38 (computable). -/
def a_38 : List Norma := [
  { articulo := "38", inciso := 1, modalidad := .plazo, sujeto := "tribunal", conducta := "resolver_presentaciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 39 (procedimental). -/
def a_39 : List Norma := [
  { articulo := "39", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "registrar_actuaciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 41 (procedimental). -/
def a_41 : List Norma := [
  { articulo := "41", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "registrar_actuaciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 42 (procedimental). -/
def a_42 : List Norma := [
  { articulo := "42", inciso := 1, modalidad := .presuncion, sujeto := "tribunal", conducta := "valor_del_registro",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 43 (procedimental). -/
def a_43 : List Norma := [
  { articulo := "43", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "conservar_registros",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 44 (procedimental). -/
def a_44 : List Norma := [
  { articulo := "44", inciso := 1, modalidad := .derecho, sujeto := "otro:intervinientes", conducta := "examinar_registros",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 45 (deontico). -/
def a_45 : List Norma := [
  { articulo := "45", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "pronunciarse_sobre_costas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 46 (definicion). -/
def a_46 : List Norma := [
  { articulo := "46", inciso := 1, modalidad := .definicion, sujeto := "otro:costas", conducta := "costas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 47 (deontico). -/
def a_47 : List Norma := [
  { articulo := "47", inciso := 1, modalidad := .obligacion, sujeto := "condenado", conducta := "pagar_costas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 48 (deontico). -/
def a_48 : List Norma := [
  { articulo := "48", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "pagar_costas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 49 (deontico). -/
def a_49 : List Norma := [
  { articulo := "49", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "distribuir_costas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 50 (deontico). -/
def a_50 : List Norma := [
  { articulo := "50", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "condenar_en_costas_a_abogados",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 51 (deontico). -/
def a_51 : List Norma := [
  { articulo := "51", inciso := 1, modalidad := .obligacion, sujeto := "estado", conducta := "soportar_gastos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 52 (remision). -/
def a_52 : List Norma := [
  { articulo := "52", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "aplicar_normas_comunes",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 53 (definicion). -/
def a_53 : List Norma := [
  { articulo := "53", inciso := 1, modalidad := .definicion, sujeto := "otro:accion_penal", conducta := "clases_de_accion_penal",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 54 (deontico). -/
def a_54 : List Norma := [
  { articulo := "54", inciso := 1, modalidad := .prohibicion, sujeto := "ministerio_publico", conducta := "proceder_de_oficio",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 55 (deontico). -/
def a_55 : List Norma := [
  { articulo := "55", inciso := 1, modalidad := .prohibicion, sujeto := "otro:terceros", conducta := "ejercer_accion_privada",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 56 (deontico). -/
def a_56 : List Norma := [
  { articulo := "56", inciso := 1, modalidad := .otra, sujeto := "victima", conducta := "renunciar_accion_penal",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 57 (deontico). -/
def a_57 : List Norma := [
  { articulo := "57", inciso := 1, modalidad := .otra, sujeto := "victima", conducta := "renunciar_accion_penal",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 58 (deontico). -/
def a_58 : List Norma := [
  { articulo := "58", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "perseguir_responsabilidad_penal",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 59 (deontico). -/
def a_59 : List Norma := [
  { articulo := "59", inciso := 1, modalidad := .obligacion, sujeto := "victima", conducta := "interponer_accion_civil",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 60 (procedimental). -/
def a_60 : List Norma := [
  { articulo := "60", inciso := 1, modalidad := .plazo, sujeto := "victima", conducta := "interponer_demanda_civil",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 61 (procedimental). -/
def a_61 : List Norma := [
  { articulo := "61", inciso := 1, modalidad := .permiso, sujeto := "victima", conducta := "preparar_demanda_civil",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 62 (procedimental). -/
def a_62 : List Norma := [
  { articulo := "62", inciso := 1, modalidad := .obligacion, sujeto := "imputado", conducta := "contestar_demanda_civil",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 63 (procedimental). -/
def a_63 : List Norma := [
  { articulo := "63", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "resolver_incidentes_civiles",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 64 (procedimental). -/
def a_64 : List Norma := [
  { articulo := "64", inciso := 1, modalidad := .permiso, sujeto := "victima", conducta := "desistirse_de_accion_civil",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 65 (deontico). -/
def a_65 : List Norma := [
  { articulo := "65", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "extinguir_accion_civil",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 66 (deontico). -/
def a_66 : List Norma := [
  { articulo := "66", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "extinguir_accion_penal_privada",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 67 (deontico). -/
def a_67 : List Norma := [
  { articulo := "67", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "acoger_accion_civil",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 68 (procedimental). -/
def a_68 : List Norma := [
  { articulo := "68", inciso := 1, modalidad := .otra, sujeto := "victima", conducta := "continuar_accion_civil",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 69 (definicion). -/
def a_69 : List Norma := [
  { articulo := "69", inciso := 1, modalidad := .definicion, sujeto := "juez", conducta := "denominaciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 70 (organico). -/
def a_70 : List Norma := [
  { articulo := "70", inciso := 1, modalidad := .competencia, sujeto := "juez", conducta := "autorizar_diligencias",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 71 (procedimental). -/
def a_71 : List Norma := [
  { articulo := "71", inciso := 1, modalidad := .competencia, sujeto := "juez", conducta := "dirigir_audiencias",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 72 (procedimental). -/
def a_72 : List Norma := [
  { articulo := "72", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "actuar_durante_contienda",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 73 (procedimental). -/
def a_73 : List Norma := [
  { articulo := "73", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "remitir_antecedentes",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 74 (computable). -/
def a_74 : List Norma := [
  { articulo := "74", inciso := 1, modalidad := .plazo, sujeto := "otro:intervinientes", conducta := "alegar_incompetencia_territorial",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 75 (procedimental). -/
def a_75 : List Norma := [
  { articulo := "75", inciso := 1, modalidad := .otra, sujeto := "juez", conducta := "subrogar_juez_inhabilitado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 76 (computable). -/
def a_76 : List Norma := [
  { articulo := "76", inciso := 1, modalidad := .plazo, sujeto := "otro:intervinientes", conducta := "pedir_inhabilitacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 76-bis (organico). -/
def a_76_bis : List Norma := [
  { articulo := "76-bis", inciso := 1, modalidad := .competencia, sujeto := "ministerio_publico", conducta := "solicitar_cambio_de_competencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 77 (organico). -/
def a_77 : List Norma := [
  { articulo := "77", inciso := 1, modalidad := .competencia, sujeto := "ministerio_publico", conducta := "ejercer_accion_penal_publica",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 78 (deontico). -/
def a_78 : List Norma := [
  { articulo := "78", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "proteger_a_la_victima",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 78-bis (deontico). -/
def a_78_bis : List Norma := [
  { articulo := "78-bis", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "proteger_a_la_victima",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 78-ter (deontico). -/
def a_78_ter : List Norma := [
  { articulo := "78-ter", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "proteger_fiscales",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 79 (organico). -/
def a_79 : List Norma := [
  { articulo := "79", inciso := 1, modalidad := .competencia, sujeto := "otro:policia", conducta := "auxiliar_investigacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 80 (organico). -/
def a_80 : List Norma := [
  { articulo := "80", inciso := 1, modalidad := .obligacion, sujeto := "otro:policia", conducta := "cumplir_ordenes_del_fiscal",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 81 (procedimental). -/
def a_81 : List Norma := [
  { articulo := "81", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "comunicarse_con_la_policia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 82 (procedimental). -/
def a_82 : List Norma := [
  { articulo := "82", inciso := 1, modalidad := .obligacion, sujeto := "otro:policia", conducta := "informar_imposibilidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 83 (deontico). -/
def a_83 : List Norma := [
  { articulo := "83", inciso := 1, modalidad := .obligacion, sujeto := "otro:policia", conducta := "actuar_sin_orden_previa",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 84 (deontico). -/
def a_84 : List Norma := [
  { articulo := "84", inciso := 1, modalidad := .obligacion, sujeto := "otro:policia", conducta := "informar_denuncia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 85 (computable). -/
def a_85 : List Norma := [
  { articulo := "85", inciso := 1, modalidad := .obligacion, sujeto := "otro:policia", conducta := "controlar_identidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 86 (deontico). -/
def a_86 : List Norma := [
  { articulo := "86", inciso := 1, modalidad := .derecho, sujeto := "otro:controlado", conducta := "conocer_motivo_del_control",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 87 (organico). -/
def a_87 : List Norma := [
  { articulo := "87", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "impartir_instrucciones_generales",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 87-bis (deontico). -/
def a_87_bis : List Norma := [
  { articulo := "87-bis", inciso := 1, modalidad := .sancion, sujeto := "otro:policia", conducta := "incumplir_instrucciones_del_fiscal",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 88 (procedimental). -/
def a_88 : List Norma := [
  { articulo := "88", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "requerir_registros_policiales",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 89 (deontico). -/
def a_89 : List Norma := [
  { articulo := "89", inciso := 1, modalidad := .permiso, sujeto := "otro:policia", conducta := "examinar_vestimentas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 90 (procedimental). -/
def a_90 : List Norma := [
  { articulo := "90", inciso := 1, modalidad := .permiso, sujeto := "otro:policia", conducta := "levantar_cadaver",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 91 (deontico). -/
def a_91 : List Norma := [
  { articulo := "91", inciso := 1, modalidad := .prohibicion, sujeto := "otro:policia", conducta := "interrogar_imputado",
    condiciones := ["sin_defensor_presente"], excepciones := [], remiteA := [] }
]

/-- Art. 92 (deontico). -/
def a_92 : List Norma := [
  { articulo := "92", inciso := 1, modalidad := .prohibicion, sujeto := "otro:policia", conducta := "informar_a_medios",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 93 (deontico). -/
def a_93 : List Norma := [
  { articulo := "93", inciso := 1, modalidad := .derecho, sujeto := "imputado", conducta := "ejercer_garantias",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 94 (deontico). -/
def a_94 : List Norma := [
  { articulo := "94", inciso := 1, modalidad := .derecho, sujeto := "imputado", conducta := "conocer_motivo_de_detencion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 95 (deontico). -/
def a_95 : List Norma := [
  { articulo := "95", inciso := 1, modalidad := .derecho, sujeto := "imputado", conducta := "ser_conducido_ante_juez",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 96 (deontico). -/
def a_96 : List Norma := [
  { articulo := "96", inciso := 1, modalidad := .derecho, sujeto := "otro:abogado", conducta := "confirmar_detencion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 97 (procedimental). -/
def a_97 : List Norma := [
  { articulo := "97", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "dejar_constancia_de_derechos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 98 (deontico). -/
def a_98 : List Norma := [
  { articulo := "98", inciso := 1, modalidad := .derecho, sujeto := "imputado", conducta := "declarar_como_defensa",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 99 (deontico). -/
def a_99 : List Norma := [
  { articulo := "99", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "declarar_rebeldia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 100 (procedimental). -/
def a_100 : List Norma := [
  { articulo := "100", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "declarar_rebeldia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 101 (deontico). -/
def a_101 : List Norma := [
  { articulo := "101", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "declarar_rebeldia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 102 (deontico). -/
def a_102 : List Norma := [
  { articulo := "102", inciso := 1, modalidad := .derecho, sujeto := "imputado", conducta := "designar_defensor",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 103 (deontico). -/
def a_103 : List Norma := [
  { articulo := "103", inciso := 1, modalidad := .nulidad, sujeto := "tribunal", conducta := "actuar_sin_defensor",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 103-bis (deontico). -/
def a_103_bis : List Norma := [
  { articulo := "103-bis", inciso := 1, modalidad := .sancion, sujeto := "defensor", conducta := "abandonar_audiencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 104 (deontico). -/
def a_104 : List Norma := [
  { articulo := "104", inciso := 1, modalidad := .permiso, sujeto := "defensor", conducta := "ejercer_derechos_del_imputado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 105 (deontico). -/
def a_105 : List Norma := [
  { articulo := "105", inciso := 1, modalidad := .prohibicion, sujeto := "defensor", conducta := "defender_a_varios_imputados",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 106 (deontico). -/
def a_106 : List Norma := [
  { articulo := "106", inciso := 1, modalidad := .obligacion, sujeto := "defensor", conducta := "evitar_indefension",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 107 (deontico). -/
def a_107 : List Norma := [
  { articulo := "107", inciso := 1, modalidad := .derecho, sujeto := "imputado", conducta := "designar_defensor",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 108 (definicion). -/
def a_108 : List Norma := [
  { articulo := "108", inciso := 1, modalidad := .definicion, sujeto := "victima", conducta := "concepto_de_victima",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 109 (deontico). -/
def a_109 : List Norma := [
  { articulo := "109", inciso := 1, modalidad := .derecho, sujeto := "victima", conducta := "intervenir_en_el_procedimiento",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 109-bis (deontico). -/
def a_109_bis : List Norma := [
  { articulo := "109-bis", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "proteger_a_la_victima",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 109-ter (deontico). -/
def a_109_ter : List Norma := [
  { articulo := "109-ter", inciso := 1, modalidad := .obligacion, sujeto := "otro:intervinientes", conducta := "prevenir_victimizacion_secundaria",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 110 (deontico). -/
def a_110 : List Norma := [
  { articulo := "110", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "informar_a_familiares",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 110-bis (deontico). -/
def a_110_bis : List Norma := [
  { articulo := "110-bis", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "designar_curador_ad_litem",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 111 (deontico). -/
def a_111 : List Norma := [
  { articulo := "111", inciso := 1, modalidad := .permiso, sujeto := "otro:querellante", conducta := "interponer_querella",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 112 (computable). -/
def a_112 : List Norma := [
  { articulo := "112", inciso := 1, modalidad := .plazo, sujeto := "otro:querellante", conducta := "interponer_querella",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 113 (procedimental). -/
def a_113 : List Norma := [
  { articulo := "113", inciso := 1, modalidad := .obligacion, sujeto := "otro:querellante", conducta := "cumplir_requisitos_de_querella",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 114 (procedimental). -/
def a_114 : List Norma := [
  { articulo := "114", inciso := 1, modalidad := .prohibicion, sujeto := "juez", conducta := "admitir_querella",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 115 (procedimental). -/
def a_115 : List Norma := [
  { articulo := "115", inciso := 1, modalidad := .derecho, sujeto := "otro:querellante", conducta := "apelar_inadmisibilidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 116 (deontico). -/
def a_116 : List Norma := [
  { articulo := "116", inciso := 1, modalidad := .prohibicion, sujeto := "otro:querellante", conducta := "querellarse_entre_parientes",
    condiciones := [], excepciones := ["delito_contra_el_querellante"], remiteA := [] }
]

/-- Art. 117 (procedimental). -/
def a_117 : List Norma := [
  { articulo := "117", inciso := 1, modalidad := .permiso, sujeto := "otro:querellante", conducta := "perseverar_tras_rechazo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 118 (procedimental). -/
def a_118 : List Norma := [
  { articulo := "118", inciso := 1, modalidad := .permiso, sujeto := "otro:querellante", conducta := "desistirse_de_querella",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 119 (deontico). -/
def a_119 : List Norma := [
  { articulo := "119", inciso := 1, modalidad := .derecho, sujeto := "imputado", conducta := "accionar_por_querella_calumniosa",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 120 (deontico). -/
def a_120 : List Norma := [
  { articulo := "120", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "declarar_abandono_de_querella",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 121 (deontico). -/
def a_121 : List Norma := [
  { articulo := "121", inciso := 1, modalidad := .otra, sujeto := "otro:querellante", conducta := "perder_calidad_de_querellante",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 122 (deontico). -/
def a_122 : List Norma := [
  { articulo := "122", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "imponer_cautelar_innecesaria",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 123 (procedimental). -/
def a_123 : List Norma := [
  { articulo := "123", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "citar_imputado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 124 (deontico). -/
def a_124 : List Norma := [
  { articulo := "124", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "ordenar_cautelares_salvo_citacion",
    condiciones := ["delito_sin_pena_privativa"], excepciones := [], remiteA := [] }
]

/-- Art. 124-bis (deontico). -/
def a_124_bis : List Norma := [
  { articulo := "124-bis", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "ordenar_cautelares_privativas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 125 (deontico). -/
def a_125 : List Norma := [
  { articulo := "125", inciso := 1, modalidad := .prohibicion, sujeto := "estado", conducta := "detener_sin_orden",
    condiciones := [], excepciones := ["flagrancia"], remiteA := [] }
]

/-- Art. 126 (procedimental). -/
def a_126 : List Norma := [
  { articulo := "126", inciso := 1, modalidad := .derecho, sujeto := "imputado", conducta := "presentarse_voluntariamente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 127 (procedimental). -/
def a_127 : List Norma := [
  { articulo := "127", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "ordenar_detencion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 127-bis (procedimental). -/
def a_127_bis : List Norma := [
  { articulo := "127-bis", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "ordenar_detencion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 128 (procedimental). -/
def a_128 : List Norma := [
  { articulo := "128", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "ordenar_detencion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 129 (deontico). -/
def a_129 : List Norma := [
  { articulo := "129", inciso := 1, modalidad := .permiso, sujeto := "otro:cualquier_persona", conducta := "detener_en_flagrancia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 130 (definicion). -/
def a_130 : List Norma := [
  { articulo := "130", inciso := 1, modalidad := .definicion, sujeto := "otro:flagrancia", conducta := "situacion_de_flagrancia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 131 (computable). -/
def a_131 : List Norma := [
  { articulo := "131", inciso := 1, modalidad := .plazo, sujeto := "otro:policia", conducta := "poner_detenido_a_disposicion_del_juez",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 132 (procedimental). -/
def a_132 : List Norma := [
  { articulo := "132", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "comparecer_a_primera_audiencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 132-bis (procedimental). -/
def a_132_bis : List Norma := [
  { articulo := "132-bis", inciso := 1, modalidad := .derecho, sujeto := "ministerio_publico", conducta := "apelar_ilegalidad_de_detencion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 133 (deontico). -/
def a_133 : List Norma := [
  { articulo := "133", inciso := 1, modalidad := .prohibicion, sujeto := "gendarmeria", conducta := "aceptar_ingreso_sin_orden",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 134 (procedimental). -/
def a_134 : List Norma := [
  { articulo := "134", inciso := 1, modalidad := .permiso, sujeto := "otro:policia", conducta := "citar_en_flagrancia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 135 (deontico). -/
def a_135 : List Norma := [
  { articulo := "135", inciso := 1, modalidad := .obligacion, sujeto := "otro:policia", conducta := "informar_al_detenido",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 136 (deontico). -/
def a_136 : List Norma := [
  { articulo := "136", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "fiscalizar_informacion_de_derechos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 137 (deontico). -/
def a_137 : List Norma := [
  { articulo := "137", inciso := 1, modalidad := .obligacion, sujeto := "estado", conducta := "difundir_derechos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 138 (deontico). -/
def a_138 : List Norma := [
  { articulo := "138", inciso := 1, modalidad := .otra, sujeto := "otro:policia", conducta := "detener_en_residencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 139 (deontico). -/
def a_139 : List Norma := [
  { articulo := "139", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "ordenar_prision_preventiva",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 140 (deontico). -/
def a_140 : List Norma := [
  { articulo := "140", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "ordenar_prision_preventiva",
    condiciones := ["investigacion_formalizada", "antecedentes_del_delito", "peligro_procesal"], excepciones := [], remiteA := [] }
]

/-- Art. 141 (deontico). -/
def a_141 : List Norma := [
  { articulo := "141", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "ordenar_prision_preventiva",
    condiciones := ["delito_sin_pena_privativa"], excepciones := [], remiteA := [] }
]

/-- Art. 142 (procedimental). -/
def a_142 : List Norma := [
  { articulo := "142", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "oir_a_los_intervinientes",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 143 (procedimental). -/
def a_143 : List Norma := [
  { articulo := "143", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "fundamentar_resoluciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 144 (procedimental). -/
def a_144 : List Norma := [
  { articulo := "144", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "modificar_prision_preventiva",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 145 (computable). -/
def a_145 : List Norma := [
  { articulo := "145", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "revisar_prision_preventiva",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 146 (procedimental). -/
def a_146 : List Norma := [
  { articulo := "146", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "aceptar_caucion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 147 (procedimental). -/
def a_147 : List Norma := [
  { articulo := "147", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "ejecutar_caucion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 148 (procedimental). -/
def a_148 : List Norma := [
  { articulo := "148", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "cancelar_caucion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 149 (procedimental). -/
def a_149 : List Norma := [
  { articulo := "149", inciso := 1, modalidad := .derecho, sujeto := "otro:intervinientes", conducta := "apelar_prision_preventiva",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 150 (organico). -/
def a_150 : List Norma := [
  { articulo := "150", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "supervisar_prision_preventiva",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 151 (computable). -/
def a_151 : List Norma := [
  { articulo := "151", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "prohibir_comunicaciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 152 (computable). -/
def a_152 : List Norma := [
  { articulo := "152", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "revisar_prision_preventiva",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 153 (deontico). -/
def a_153 : List Norma := [
  { articulo := "153", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "terminar_prision_preventiva",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 154 (procedimental). -/
def a_154 : List Norma := [
  { articulo := "154", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "expedir_orden_escrita",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 155 (deontico). -/
def a_155 : List Norma := [
  { articulo := "155", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "imponer_otras_cautelares",
    condiciones := ["investigacion_formalizada"], excepciones := [], remiteA := [] }
]

/-- Art. 156 (procedimental). -/
def a_156 : List Norma := [
  { articulo := "156", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "suspender_cautelares",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 156-bis (deontico). -/
def a_156_bis : List Norma := [
  { articulo := "156-bis", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "imponer_cautelares_especiales",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 157 (deontico). -/
def a_157 : List Norma := [
  { articulo := "157", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "decretar_cautelares_reales",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 157-bis (procedimental). -/
def a_157_bis : List Norma := [
  { articulo := "157-bis", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "decretar_cautelares_reales",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 157-ter (deontico). -/
def a_157_ter : List Norma := [
  { articulo := "157-ter", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "restituir_inmueble_usurpado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 158 (procedimental). -/
def a_158 : List Norma := [
  { articulo := "158", inciso := 1, modalidad := .derecho, sujeto := "otro:intervinientes", conducta := "apelar_cautelares_reales",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 159 (deontico). -/
def a_159 : List Norma := [
  { articulo := "159", inciso := 1, modalidad := .nulidad, sujeto := "tribunal", conducta := "anular_actuacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 160 (deontico). -/
def a_160 : List Norma := [
  { articulo := "160", inciso := 1, modalidad := .presuncion, sujeto := "tribunal", conducta := "presumir_perjuicio",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 161 (computable). -/
def a_161 : List Norma := [
  { articulo := "161", inciso := 1, modalidad := .plazo, sujeto := "otro:intervinientes", conducta := "solicitar_nulidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 162 (procedimental). -/
def a_162 : List Norma := [
  { articulo := "162", inciso := 1, modalidad := .derecho, sujeto := "otro:intervinientes", conducta := "solicitar_nulidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 163 (procedimental). -/
def a_163 : List Norma := [
  { articulo := "163", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "anular_actuacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 164 (deontico). -/
def a_164 : List Norma := [
  { articulo := "164", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "sanear_nulidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 165 (deontico). -/
def a_165 : List Norma := [
  { articulo := "165", inciso := 1, modalidad := .nulidad, sujeto := "tribunal", conducta := "anular_actos_consecutivos",
    condiciones := [], excepciones := [], remiteA := [] }
]

def bloque0 : List Norma := a_1 ++ a_2 ++ a_3 ++ a_4 ++ a_5 ++ a_6 ++ a_7 ++ a_8 ++ a_9 ++ a_10 ++ a_11 ++ a_12 ++ a_13 ++ a_14 ++ a_15 ++ a_16 ++ a_17 ++ a_18 ++ a_19 ++ a_20 ++ a_20_bis ++ a_21 ++ a_22 ++ a_23 ++ a_24 ++ a_25 ++ a_26 ++ a_27 ++ a_28 ++ a_29 ++ a_30 ++ a_31 ++ a_32 ++ a_33 ++ a_34 ++ a_35 ++ a_36 ++ a_37 ++ a_38 ++ a_39
def bloque1 : List Norma := a_41 ++ a_42 ++ a_43 ++ a_44 ++ a_45 ++ a_46 ++ a_47 ++ a_48 ++ a_49 ++ a_50 ++ a_51 ++ a_52 ++ a_53 ++ a_54 ++ a_55 ++ a_56 ++ a_57 ++ a_58 ++ a_59 ++ a_60 ++ a_61 ++ a_62 ++ a_63 ++ a_64 ++ a_65 ++ a_66 ++ a_67 ++ a_68 ++ a_69 ++ a_70 ++ a_71 ++ a_72 ++ a_73 ++ a_74 ++ a_75 ++ a_76 ++ a_76_bis ++ a_77 ++ a_78 ++ a_78_bis
def bloque2 : List Norma := a_78_ter ++ a_79 ++ a_80 ++ a_81 ++ a_82 ++ a_83 ++ a_84 ++ a_85 ++ a_86 ++ a_87 ++ a_87_bis ++ a_88 ++ a_89 ++ a_90 ++ a_91 ++ a_92 ++ a_93 ++ a_94 ++ a_95 ++ a_96 ++ a_97 ++ a_98 ++ a_99 ++ a_100 ++ a_101 ++ a_102 ++ a_103 ++ a_103_bis ++ a_104 ++ a_105 ++ a_106 ++ a_107 ++ a_108 ++ a_109 ++ a_109_bis ++ a_109_ter ++ a_110 ++ a_110_bis ++ a_111 ++ a_112
def bloque3 : List Norma := a_113 ++ a_114 ++ a_115 ++ a_116 ++ a_117 ++ a_118 ++ a_119 ++ a_120 ++ a_121 ++ a_122 ++ a_123 ++ a_124 ++ a_124_bis ++ a_125 ++ a_126 ++ a_127 ++ a_127_bis ++ a_128 ++ a_129 ++ a_130 ++ a_131 ++ a_132 ++ a_132_bis ++ a_133 ++ a_134 ++ a_135 ++ a_136 ++ a_137 ++ a_138 ++ a_139 ++ a_140 ++ a_141 ++ a_142 ++ a_143 ++ a_144 ++ a_145 ++ a_146 ++ a_147 ++ a_148 ++ a_149
def bloque4 : List Norma := a_150 ++ a_151 ++ a_152 ++ a_153 ++ a_154 ++ a_155 ++ a_156 ++ a_156_bis ++ a_157 ++ a_157_bis ++ a_157_ter ++ a_158 ++ a_159 ++ a_160 ++ a_161 ++ a_162 ++ a_163 ++ a_164 ++ a_165

def normas : List Norma := bloque0 ++ bloque1 ++ bloque2 ++ bloque3 ++ bloque4

def articulos : List String := ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "20-bis", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "76-bis", "77", "78", "78-bis", "78-ter", "79", "80", "81", "82", "83", "84", "85", "86", "87", "87-bis", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103", "103-bis", "104", "105", "106", "107", "108", "109", "109-bis", "109-ter", "110", "110-bis", "111", "112", "113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "124-bis", "125", "126", "127", "127-bis", "128", "129", "130", "131", "132", "132-bis", "133", "134", "135", "136", "137", "138", "139", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "150", "151", "152", "153", "154", "155", "156", "156-bis", "157", "157-bis", "157-ter", "158", "159", "160", "161", "162", "163", "164", "165"]

end LeyesChile.Estructura.CodigoProcesalPenal.Libro1
