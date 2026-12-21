-- Archivo generado por scripts/estructura.py a partir de
-- fuentes/codigo-trabajo/estructura/libro-3.json. No editar a mano.
import LeyesChile.Nucleo.Deontico

namespace LeyesChile.Estructura.CodigoTrabajo.Libro3

open LeyesChile.Estructura

/-- Art. 212 (deontico). -/
def a_212 : List Norma := [
  { articulo := "212", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "constituir_organizacion_sindical",
    condiciones := ["sector_privado_o_empresa_del_estado"], excepciones := [], remiteA := [] }
]

/-- Art. 213 (deontico). -/
def a_213 : List Norma := [
  { articulo := "213", inciso := 1, modalidad := .derecho, sujeto := "organizacion_sindical", conducta := "constituir_organizacion_grado_superior",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "213", inciso := 2, modalidad := .derecho, sujeto := "organizacion_sindical", conducta := "afiliarse_organizacion_internacional",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 214 (deontico). -/
def a_214 : List Norma := [
  { articulo := "214", inciso := 1, modalidad := .permiso, sujeto := "trabajador", conducta := "afiliarse_a_sindicato",
    condiciones := ["trabajador_menor_de_edad"], excepciones := [], remiteA := [] },
  { articulo := "214", inciso := 2, modalidad := .definicion, sujeto := "trabajador", conducta := "afiliarse_a_sindicato",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "214", inciso := 3, modalidad := .prohibicion, sujeto := "otro:cualquier_persona", conducta := "obligar_afiliacion_sindical",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "214", inciso := 3, modalidad := .prohibicion, sujeto := "otro:cualquier_persona", conducta := "impedir_desafiliacion_sindical",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "214", inciso := 4, modalidad := .prohibicion, sujeto := "trabajador", conducta := "afiliarse_a_sindicato",
    condiciones := ["ya_afiliado_a_otro_sindicato_mismo_empleo"], excepciones := [], remiteA := [] },
  { articulo := "214", inciso := 4, modalidad := .prohibicion, sujeto := "organizacion_sindical", conducta := "afiliarse_organizacion_grado_superior",
    condiciones := ["ya_afiliada_a_otra_del_mismo_nivel"], excepciones := [], remiteA := [] },
  { articulo := "214", inciso := 5, modalidad := .nulidad, sujeto := "trabajador", conducta := "afiliarse_a_sindicato",
    condiciones := ["afiliacion_multiple"], excepciones := [], remiteA := [] }
]

/-- Art. 215 (deontico). -/
def a_215 : List Norma := [
  { articulo := "215", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "condicionar_empleo_a_afiliacion_sindical",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "215", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "impedir_afiliacion_sindical",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "215", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["causa_afiliacion_o_actividad_sindical"], excepciones := [], remiteA := [] }
]

/-- Art. 216 (definicion). -/
def a_216 : List Norma := [
  { articulo := "216", inciso := 1, modalidad := .definicion, sujeto := "organizacion_sindical", conducta := "definir_tipos_de_sindicato",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 217 (deontico). -/
def a_217 : List Norma := [
  { articulo := "217", inciso := 1, modalidad := .permiso, sujeto := "otro:funcionario_empresa_estado_defensa", conducta := "constituir_organizacion_sindical",
    condiciones := ["empresa_estado_dependiente_ministerio_defensa"], excepciones := [], remiteA := [] }
]

/-- Art. 218 (definicion). -/
def a_218 : List Norma := [
  { articulo := "218", inciso := 1, modalidad := .definicion, sujeto := "otro:ministro_de_fe", conducta := "definir_ministro_de_fe",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "218", inciso := 2, modalidad := .derecho, sujeto := "trabajador", conducta := "elegir_ministro_de_fe",
    condiciones := ["constitucion_de_sindicato"], excepciones := [], remiteA := [] }
]

/-- Art. 219 (definicion). -/
def a_219 : List Norma := [
  { articulo := "219", inciso := 1, modalidad := .definicion, sujeto := "ministerio", conducta := "determinar_negociacion_por_establecimiento",
    condiciones := ["empresa_con_participacion_estatal_mayoritaria"], excepciones := [], remiteA := [] }
]

/-- Art. 220 (programatico). -/
def a_220 : List Norma := [
  { articulo := "220", inciso := 1, modalidad := .competencia, sujeto := "organizacion_sindical", conducta := "representar_afiliados_negociacion_colectiva",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "220", inciso := 1, modalidad := .competencia, sujeto := "organizacion_sindical", conducta := "representar_trabajadores_derechos_individuales",
    condiciones := ["requerimiento_del_afiliado"], excepciones := ["derechos_de_instrumento_colectivo", "infraccion_que_afecta_generalidad_de_socios"], remiteA := [] },
  { articulo := "220", inciso := 1, modalidad := .prohibicion, sujeto := "organizacion_sindical", conducta := "percibir_remuneraciones_de_afiliados",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "220", inciso := 1, modalidad := .competencia, sujeto := "organizacion_sindical", conducta := "denunciar_infracciones_laborales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "220", inciso := 1, modalidad := .competencia, sujeto := "organizacion_sindical", conducta := "actuar_como_parte_practicas_desleales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "220", inciso := 1, modalidad := .competencia, sujeto := "organizacion_sindical", conducta := "realizar_actividades_estatutarias",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 221 (procedimental). -/
def a_221 : List Norma := [
  { articulo := "221", inciso := 1, modalidad := .obligacion, sujeto := "trabajador", conducta := "constituir_sindicato_ante_ministro_de_fe",
    condiciones := [], excepciones := [], remiteA := ["227", "228"] },
  { articulo := "221", inciso := 1, modalidad := .obligacion, sujeto := "trabajador", conducta := "constituir_sindicato_ante_ministro_de_fe",
    condiciones := ["sindicato_interempresa"], excepciones := [], remiteA := [] },
  { articulo := "221", inciso := 2, modalidad := .obligacion, sujeto := "otro:asamblea_sindical", conducta := "aprobar_estatutos_y_elegir_directorio",
    condiciones := ["votacion_secreta"], excepciones := [], remiteA := [] },
  { articulo := "221", inciso := 3, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_fuero_sindical",
    condiciones := ["concurre_constitucion_sindicato_empresa"], excepciones := [], remiteA := [] },
  { articulo := "221", inciso := 4, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_fuero_sindical",
    condiciones := ["concurre_constitucion_sindicato_interempresa"], excepciones := [], remiteA := [] },
  { articulo := "221", inciso := 5, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_fuero_sindical",
    condiciones := ["constituye_sindicato_transitorios_o_eventuales"], excepciones := [], remiteA := ["243"] },
  { articulo := "221", inciso := 6, modalidad := .otra, sujeto := "trabajador", conducta := "gozar_fuero_sindical",
    condiciones := [], excepciones := [], remiteA := ["238"] }
]

/-- Art. 222 (procedimental). -/
def a_222 : List Norma := [
  { articulo := "222", inciso := 1, modalidad := .obligacion, sujeto := "otro:directorio_sindical", conducta := "depositar_acta_constitucion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "222", inciso := 1, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "inscribir_sindicato_en_registro",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "222", inciso := 2, modalidad := .otra, sujeto := "sindicato", conducta := "adquirir_personalidad_juridica",
    condiciones := ["deposito_del_acta"], excepciones := [], remiteA := [] },
  { articulo := "222", inciso := 3, modalidad := .obligacion, sujeto := "trabajador", conducta := "celebrar_nueva_asamblea_constitutiva",
    condiciones := ["deposito_fuera_de_plazo"], excepciones := [], remiteA := [] }
]

/-- Art. 223 (procedimental). -/
def a_223 : List Norma := [
  { articulo := "223", inciso := 1, modalidad := .prohibicion, sujeto := "otro:ministro_de_fe", conducta := "negarse_a_certificar_acta",
    condiciones := [], excepciones := [], remiteA := ["222"] },
  { articulo := "223", inciso := 1, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "entregar_copias_registradas",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "223", inciso := 2, modalidad := .competencia, sujeto := "inspeccion_del_trabajo", conducta := "formular_observaciones_constitucion_sindical",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "223", inciso := 3, modalidad := .obligacion, sujeto := "sindicato", conducta := "subsanar_observaciones_o_reclamar",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "223", inciso := 3, modalidad := .permiso, sujeto := "otro:directorio_sindical", conducta := "modificar_estatutos_por_observacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "223", inciso := 4, modalidad := .competencia, sujeto := "tribunal", conducta := "conocer_reclamo_observaciones_sindicales",
    condiciones := ["unica_instancia_sin_forma_de_juicio"], excepciones := [], remiteA := [] },
  { articulo := "223", inciso := 5, modalidad := .sancion, sujeto := "tribunal", conducta := "caducar_personalidad_juridica_sindical",
    condiciones := ["reclamacion_rechazada", "defectos_no_subsanados"], excepciones := [], remiteA := [] }
]

/-- Art. 224 (deontico). -/
def a_224 : List Norma := [
  { articulo := "224", inciso := 1, modalidad := .derecho, sujeto := "otro:directorio_sindical", conducta := "gozar_fuero_sindical",
    condiciones := ["asamblea_constitutiva_realizada"], excepciones := [], remiteA := ["235", "243"] },
  { articulo := "224", inciso := 2, modalidad := .otra, sujeto := "otro:directorio_sindical", conducta := "gozar_fuero_sindical",
    condiciones := ["deposito_fuera_de_plazo"], excepciones := [], remiteA := ["222"] }
]

/-- Art. 225 (procedimental). -/
def a_225 : List Norma := [
  { articulo := "225", inciso := 1, modalidad := .obligacion, sujeto := "otro:directorio_sindical", conducta := "comunicar_constitucion_y_directorio_al_empleador",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "225", inciso := 2, modalidad := .obligacion, sujeto := "otro:directorio_sindical", conducta := "comunicar_constitucion_y_directorio_al_empleador",
    condiciones := ["eleccion_de_directorio"], excepciones := [], remiteA := [] },
  { articulo := "225", inciso := 3, modalidad := .obligacion, sujeto := "otro:directorio_sindical", conducta := "comunicar_constitucion_y_directorio_al_empleador",
    condiciones := ["sindicato_interempresa"], excepciones := [], remiteA := ["229"] }
]

/-- Art. 226 (definicion). -/
def a_226 : List Norma := [
  { articulo := "226", inciso := 1, modalidad := .definicion, sujeto := "empleador", conducta := "definir_empresa",
    condiciones := ["predio_agricola"], excepciones := [], remiteA := [] },
  { articulo := "226", inciso := 2, modalidad := .permiso, sujeto := "trabajador", conducta := "constituir_organizacion_sindical",
    condiciones := ["predio_de_persona_juridica_agricola"], excepciones := [], remiteA := ["227"] }
]

/-- Art. 227 (computable). -/
def a_227 : List Norma := [
  { articulo := "227", inciso := 1, modalidad := .obligacion, sujeto := "trabajador", conducta := "reunir_quorum_constitucion_sindical",
    condiciones := ["empresa_mas_de_50_trabajadores", "minimo_25_trabajadores"], excepciones := [], remiteA := [] },
  { articulo := "227", inciso := 2, modalidad := .permiso, sujeto := "trabajador", conducta := "constituir_organizacion_sindical",
    condiciones := ["empresa_sin_sindicato_vigente", "minimo_8_trabajadores"], excepciones := [], remiteA := [] },
  { articulo := "227", inciso := 3, modalidad := .permiso, sujeto := "trabajador", conducta := "constituir_organizacion_sindical",
    condiciones := ["empresa_hasta_50_trabajadores", "minimo_8_trabajadores"], excepciones := [], remiteA := ["305"] },
  { articulo := "227", inciso := 4, modalidad := .permiso, sujeto := "trabajador", conducta := "constituir_organizacion_sindical",
    condiciones := ["sindicato_de_establecimiento", "minimo_25_trabajadores"], excepciones := [], remiteA := [] },
  { articulo := "227", inciso := 5, modalidad := .permiso, sujeto := "trabajador", conducta := "constituir_organizacion_sindical",
    condiciones := ["minimo_250_trabajadores"], excepciones := [], remiteA := [] }
]

/-- Art. 228 (computable). -/
def a_228 : List Norma := [
  { articulo := "228", inciso := 1, modalidad := .obligacion, sujeto := "trabajador", conducta := "reunir_quorum_constitucion_sindical",
    condiciones := ["sindicato_no_de_empresa", "minimo_25_trabajadores"], excepciones := [], remiteA := ["227"] }
]

/-- Art. 229 (computable). -/
def a_229 : List Norma := [
  { articulo := "229", inciso := 1, modalidad := .obligacion, sujeto := "trabajador", conducta := "elegir_delegado_sindical",
    condiciones := ["afiliados_a_sindicato_interempresa_o_eventuales", "minimo_8_trabajadores"], excepciones := [], remiteA := [] },
  { articulo := "229", inciso := 2, modalidad := .otra, sujeto := "trabajador", conducta := "elegir_delegado_sindical",
    condiciones := ["director_sindical_elegido_en_la_empresa"], excepciones := [], remiteA := [] },
  { articulo := "229", inciso := 3, modalidad := .derecho, sujeto := "otro:delegado_sindical", conducta := "gozar_fuero_sindical",
    condiciones := [], excepciones := [], remiteA := ["243"] },
  { articulo := "229", inciso := 4, modalidad := .obligacion, sujeto := "trabajador", conducta := "elegir_delegado_sindical",
    condiciones := ["ante_ministro_de_fe"], excepciones := [], remiteA := ["225"] },
  { articulo := "229", inciso := 5, modalidad := .obligacion, sujeto := "sindicato", conducta := "informar_alteracion_numero_afiliados",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "229", inciso := 6, modalidad := .otra, sujeto := "otro:delegado_sindical", conducta := "durar_mandato",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 230 (deontico). -/
def a_230 : List Norma := [
  { articulo := "230", inciso := 1, modalidad := .permiso, sujeto := "trabajador", conducta := "mantener_afiliacion_sindical",
    condiciones := ["sindicato_interempresa_o_eventuales", "sin_prestar_servicios"], excepciones := [], remiteA := [] }
]

/-- Art. 231 (organico). -/
def a_231 : List Norma := [
  { articulo := "231", inciso := 1, modalidad := .obligacion, sujeto := "sindicato", conducta := "regular_contenido_minimo_estatuto",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "231", inciso := 2, modalidad := .competencia, sujeto := "otro:presidente_sindicato", conducta := "convocar_asamblea",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "231", inciso := 3, modalidad := .obligacion, sujeto := "sindicato", conducta := "garantizar_cuota_genero_directorio",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "231", inciso := 4, modalidad := .obligacion, sujeto := "sindicato", conducta := "resguardar_libertad_de_opinion_y_voto",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "231", inciso := 5, modalidad := .obligacion, sujeto := "organizacion_sindical", conducta := "llevar_registro_de_socios",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 232 (organico). -/
def a_232 : List Norma := [
  { articulo := "232", inciso := 1, modalidad := .obligacion, sujeto := "sindicato", conducta := "regular_contenido_minimo_estatuto",
    condiciones := [], excepciones := [], remiteA := ["218"] },
  { articulo := "232", inciso := 2, modalidad := .obligacion, sujeto := "otro:directorio_sindical", conducta := "rendir_cuenta_anual",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 233 (procedimental). -/
def a_233 : List Norma := [
  { articulo := "233", inciso := 1, modalidad := .obligacion, sujeto := "sindicato", conducta := "reformar_estatutos",
    condiciones := ["sesion_extraordinaria"], excepciones := [], remiteA := ["221", "222", "223"] },
  { articulo := "233", inciso := 2, modalidad := .obligacion, sujeto := "sindicato", conducta := "reformar_estatutos",
    condiciones := ["mayoria_absoluta_afiliados_al_dia", "votacion_secreta"], excepciones := [], remiteA := [] }
]

/-- Art. 233-bis (procedimental). -/
def a_233_bis : List Norma := [
  { articulo := "233-bis", inciso := 1, modalidad := .permiso, sujeto := "otro:asamblea_sindical", conducta := "acordar_fusion_sindical",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 234 (organico). -/
def a_234 : List Norma := [
  { articulo := "234", inciso := 1, modalidad := .competencia, sujeto := "otro:directorio_sindical", conducta := "representar_sindicato",
    condiciones := [], excepciones := [], remiteA := ["codigo-procedimiento-civil:8"] }
]

/-- Art. 235 (computable). -/
def a_235 : List Norma := [
  { articulo := "235", inciso := 1, modalidad := .definicion, sujeto := "sindicato", conducta := "integrar_directorio",
    condiciones := ["sindicato_empresa_menos_de_25_afiliados"], excepciones := [], remiteA := [] },
  { articulo := "235", inciso := 2, modalidad := .definicion, sujeto := "sindicato", conducta := "integrar_directorio",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "235", inciso := 3, modalidad := .derecho, sujeto := "otro:directorio_sindical", conducta := "gozar_fuero_sindical",
    condiciones := ["mas_altas_mayorias"], excepciones := [], remiteA := ["243", "249", "250", "251"] },
  { articulo := "235", inciso := 4, modalidad := .otra, sujeto := "otro:directorio_sindical", conducta := "gozar_fuero_sindical",
    condiciones := ["presencia_en_dos_o_mas_regiones", "minimo_3000_afiliados"], excepciones := [], remiteA := [] },
  { articulo := "235", inciso := 5, modalidad := .plazo, sujeto := "otro:directorio_sindical", conducta := "durar_mandato",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "235", inciso := 6, modalidad := .obligacion, sujeto := "sindicato", conducta := "celebrar_nueva_eleccion",
    condiciones := ["directorio_sin_quorum_funcionamiento"], excepciones := [], remiteA := [] },
  { articulo := "235", inciso := 7, modalidad := .permiso, sujeto := "sindicato", conducta := "designar_delegado_reemplazante",
    condiciones := ["trabajadores_embarcados"], excepciones := [], remiteA := [] },
  { articulo := "235", inciso := 8, modalidad := .permiso, sujeto := "otro:directorio_sindical", conducta := "ceder_horas_de_trabajo_sindical",
    condiciones := [], excepciones := [], remiteA := ["249"] }
]

/-- Art. 236 (deontico). -/
def a_236 : List Norma := [
  { articulo := "236", inciso := 1, modalidad := .obligacion, sujeto := "otro:directorio_sindical", conducta := "cumplir_requisitos_estatutarios",
    condiciones := [], excepciones := [], remiteA := ["229"] }
]

/-- Art. 237 (procedimental). -/
def a_237 : List Norma := [
  { articulo := "237", inciso := 1, modalidad := .definicion, sujeto := "trabajador", conducta := "ser_candidato_directorio",
    condiciones := ["primera_eleccion"], excepciones := [], remiteA := [] },
  { articulo := "237", inciso := 2, modalidad := .obligacion, sujeto := "trabajador", conducta := "presentar_candidatura",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "237", inciso := 2, modalidad := .obligacion, sujeto := "otro:secretario_directorio", conducta := "comunicar_candidatura_a_inspeccion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "237", inciso := 3, modalidad := .otra, sujeto := "trabajador", conducta := "resultar_elegido",
    condiciones := ["mas_altas_mayorias"], excepciones := [], remiteA := [] }
]

/-- Art. 238 (deontico). -/
def a_238 : List Norma := [
  { articulo := "238", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "gozar_fuero_sindical",
    condiciones := ["candidato_directorio"], excepciones := [], remiteA := ["243"] },
  { articulo := "238", inciso := 2, modalidad := .otra, sujeto := "trabajador", conducta := "gozar_fuero_sindical",
    condiciones := ["renovacion_parcial_directorio"], excepciones := [], remiteA := [] },
  { articulo := "238", inciso := 3, modalidad := .otra, sujeto := "trabajador", conducta := "gozar_fuero_sindical",
    condiciones := ["candidato_directorio"], excepciones := [], remiteA := [] }
]

/-- Art. 239 (procedimental). -/
def a_239 : List Norma := [
  { articulo := "239", inciso := 1, modalidad := .obligacion, sujeto := "sindicato", conducta := "votar_ante_ministro_de_fe",
    condiciones := ["eleccion_o_censura_directorio"], excepciones := [], remiteA := [] },
  { articulo := "239", inciso := 1, modalidad := .prohibicion, sujeto := "sindicato", conducta := "celebrar_asamblea",
    condiciones := ["dia_de_votacion"], excepciones := ["221"], remiteA := [] },
  { articulo := "239", inciso := 2, modalidad := .obligacion, sujeto := "sindicato", conducta := "regular_contenido_minimo_estatuto",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 243 (deontico). -/
def a_243 : List Norma := [
  { articulo := "243", inciso := 1, modalidad := .derecho, sujeto := "otro:directorio_sindical", conducta := "gozar_fuero_sindical",
    condiciones := [], excepciones := ["censura", "sancion_judicial", "renuncia_al_sindicato", "termino_empresa", "caducidad_personalidad_juridica"], remiteA := ["223", "227"] },
  { articulo := "243", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "ejercer_ius_variandi",
    condiciones := ["director_sindical_aforado"], excepciones := ["caso_fortuito_o_fuerza_mayor"], remiteA := ["12"] },
  { articulo := "243", inciso := 3, modalidad := .otra, sujeto := "otro:delegado_sindical", conducta := "gozar_fuero_sindical",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "243", inciso := 4, modalidad := .derecho, sujeto := "otro:representante_comite_paritario", conducta := "gozar_fuero_sindical",
    condiciones := ["empresa_obligada_comite_paritario"], excepciones := [], remiteA := [] },
  { articulo := "243", inciso := 5, modalidad := .derecho, sujeto := "otro:representante_comite_paritario", conducta := "gozar_fuero_sindical",
    condiciones := ["varios_comites_paritarios"], excepciones := [], remiteA := [] },
  { articulo := "243", inciso := 6, modalidad := .otra, sujeto := "otro:directorio_sindical", conducta := "gozar_fuero_sindical",
    condiciones := ["contrato_plazo_fijo_u_obra", "sindicato_eventuales_o_comite_paritario"], excepciones := [], remiteA := [] }
]

/-- Art. 244 (deontico). -/
def a_244 : List Norma := [
  { articulo := "244", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "censurar_directorio",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "244", inciso := 2, modalidad := .otra, sujeto := "trabajador", conducta := "votar_censura",
    condiciones := ["antiguedad_afiliacion_90_dias"], excepciones := ["sindicato_con_menos_de_90_dias"], remiteA := [] },
  { articulo := "244", inciso := 3, modalidad := .obligacion, sujeto := "sindicato", conducta := "votar_ante_ministro_de_fe",
    condiciones := ["censura_directorio", "solicitud_20_porcentaje_socios"], excepciones := [], remiteA := [] }
]

/-- Art. 246 (procedimental). -/
def a_246 : List Norma := [
  { articulo := "246", inciso := 1, modalidad := .obligacion, sujeto := "sindicato", conducta := "votar_simultaneamente",
    condiciones := ["eleccion_o_censura_directorio"], excepciones := [], remiteA := [] },
  { articulo := "246", inciso := 1, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "regular_procedimiento_electoral_sindical",
    condiciones := ["estatuto_silencioso"], excepciones := [], remiteA := [] }
]

/-- Art. 247 (deontico). -/
def a_247 : List Norma := [
  { articulo := "247", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "facilitar_votaciones_sindicales",
    condiciones := [], excepciones := ["paralizacion_de_empresa"], remiteA := [] }
]

/-- Art. 249 (computable). -/
def a_249 : List Norma := [
  { articulo := "249", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_horas_de_trabajo_sindical",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "249", inciso := 2, modalidad := .permiso, sujeto := "otro:directorio_sindical", conducta := "ceder_horas_de_trabajo_sindical",
    condiciones := ["aviso_escrito_al_empleador"], excepciones := [], remiteA := [] },
  { articulo := "249", inciso := 3, modalidad := .permiso, sujeto := "otro:directorio_sindical", conducta := "exceder_horas_de_trabajo_sindical",
    condiciones := ["citacion_de_autoridad_publica"], excepciones := [], remiteA := [] },
  { articulo := "249", inciso := 4, modalidad := .obligacion, sujeto := "sindicato", conducta := "pagar_remuneracion",
    condiciones := ["horas_de_trabajo_sindical"], excepciones := [], remiteA := [] },
  { articulo := "249", inciso := 5, modalidad := .permiso, sujeto := "partes", conducta := "negociar_horas_de_trabajo_sindical",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 250 (computable). -/
def a_250 : List Norma := [
  { articulo := "250", inciso := 1, modalidad := .permiso, sujeto := "otro:directorio_sindical", conducta := "excusarse_de_prestar_servicios",
    condiciones := ["acuerdo_de_asamblea"], excepciones := [], remiteA := [] },
  { articulo := "250", inciso := 1, modalidad := .permiso, sujeto := "otro:directorio_sindical", conducta := "excusarse_de_prestar_servicios",
    condiciones := ["sindicato_interempresa", "negociacion_colectiva"], excepciones := [], remiteA := [] },
  { articulo := "250", inciso := 1, modalidad := .permiso, sujeto := "otro:directorio_sindical", conducta := "usar_horas_capacitacion_sindical",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "250", inciso := 2, modalidad := .obligacion, sujeto := "otro:directorio_sindical", conducta := "avisar_uso_permiso_sindical",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "250", inciso := 3, modalidad := .definicion, sujeto := "empleador", conducta := "conservar_empleo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "250", inciso := 4, modalidad := .obligacion, sujeto := "organizacion_sindical", conducta := "pagar_remuneracion",
    condiciones := ["horas_de_trabajo_sindical"], excepciones := [], remiteA := ["251"] }
]

/-- Art. 251 (deontico). -/
def a_251 : List Norma := [
  { articulo := "251", inciso := 1, modalidad := .permiso, sujeto := "partes", conducta := "convenir_licencia_sin_goce_de_remuneraciones",
    condiciones := ["acuerdo_empleador_directorio"], excepciones := [], remiteA := ["250"] }
]

/-- Art. 252 (definicion). -/
def a_252 : List Norma := [
  { articulo := "252", inciso := 1, modalidad := .presuncion, sujeto := "trabajador", conducta := "considerar_tiempo_trabajado",
    condiciones := ["horas_de_trabajo_sindical_o_licencia"], excepciones := [], remiteA := [] }
]

/-- Art. 255 (deontico). -/
def a_255 : List Norma := [
  { articulo := "255", inciso := 1, modalidad := .permiso, sujeto := "organizacion_sindical", conducta := "celebrar_asamblea",
    condiciones := ["sede_sindical", "fuera_de_jornada"], excepciones := [], remiteA := [] },
  { articulo := "255", inciso := 2, modalidad := .definicion, sujeto := "organizacion_sindical", conducta := "definir_sede_sindical",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "255", inciso := 3, modalidad := .permiso, sujeto := "organizacion_sindical", conducta := "celebrar_asamblea",
    condiciones := ["dentro_de_jornada", "programada_con_empleador"], excepciones := [], remiteA := [] },
  { articulo := "255", inciso := 4, modalidad := .permiso, sujeto := "sindicato", conducta := "celebrar_asamblea",
    condiciones := ["trabajadores_embarcados"], excepciones := [], remiteA := [] },
  { articulo := "255", inciso := 5, modalidad := .obligacion, sujeto := "sindicato", conducta := "enviar_acta_votacion_a_inspeccion",
    condiciones := ["votacion_a_bordo"], excepciones := [], remiteA := [] }
]

/-- Art. 256 (definicion). -/
def a_256 : List Norma := [
  { articulo := "256", inciso := 1, modalidad := .definicion, sujeto := "sindicato", conducta := "definir_patrimonio_sindical",
    condiciones := [], excepciones := [], remiteA := ["322", "323"] }
]

/-- Art. 257 (deontico). -/
def a_257 : List Norma := [
  { articulo := "257", inciso := 1, modalidad := .permiso, sujeto := "organizacion_sindical", conducta := "adquirir_y_enajenar_bienes",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "257", inciso := 2, modalidad := .obligacion, sujeto := "otro:directorio_sindical", conducta := "someter_enajenacion_inmueble_a_asamblea",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "257", inciso := 3, modalidad := .obligacion, sujeto := "organizacion_sindical", conducta := "aprobar_enajenacion_inmueble_en_asamblea_extraordinaria",
    condiciones := ["avaluo_mayor_14_uta_o_unico_inmueble"], excepciones := [], remiteA := [] },
  { articulo := "257", inciso := 4, modalidad := .obligacion, sujeto := "organizacion_sindical", conducta := "oir_ex_socios",
    condiciones := ["inmueble_para_bienestar_de_socios"], excepciones := [], remiteA := [] },
  { articulo := "257", inciso := 5, modalidad := .prohibicion, sujeto := "organizacion_sindical", conducta := "recibir_pago_distinto_de_dinero_o_inmuebles",
    condiciones := ["enajenacion_de_inmueble"], excepciones := [], remiteA := [] },
  { articulo := "257", inciso := 6, modalidad := .nulidad, sujeto := "organizacion_sindical", conducta := "aprobar_enajenacion_inmueble_en_asamblea_extraordinaria",
    condiciones := ["infraccion_requisitos"], excepciones := [], remiteA := [] }
]

/-- Art. 258 (organico). -/
def a_258 : List Norma := [
  { articulo := "258", inciso := 1, modalidad := .competencia, sujeto := "otro:directorio_sindical", conducta := "administrar_patrimonio_sindical",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "258", inciso := 2, modalidad := .otra, sujeto := "otro:directorio_sindical", conducta := "responder_solidariamente",
    condiciones := ["culpa_leve"], excepciones := [], remiteA := [] }
]

/-- Art. 259 (deontico). -/
def a_259 : List Norma := [
  { articulo := "259", inciso := 1, modalidad := .prohibicion, sujeto := "trabajador", conducta := "apropiarse_patrimonio_sindical",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "259", inciso := 2, modalidad := .obligacion, sujeto := "organizacion_sindical", conducta := "destinar_bienes_a_fines_sindicales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "259", inciso := 3, modalidad := .competencia, sujeto := "otro:presidente_de_la_republica", conducta := "designar_beneficiario_patrimonio_sindical",
    condiciones := ["disolucion", "estatuto_silencioso"], excepciones := [], remiteA := [] }
]

/-- Art. 260 (deontico). -/
def a_260 : List Norma := [
  { articulo := "260", inciso := 1, modalidad := .obligacion, sujeto := "trabajador", conducta := "pagar_cuota_sindical",
    condiciones := ["afiliado"], excepciones := [], remiteA := [] },
  { articulo := "260", inciso := 2, modalidad := .obligacion, sujeto := "otro:asamblea_sindical", conducta := "aprobar_cuota_extraordinaria",
    condiciones := ["mayoria_absoluta_afiliados", "votacion_secreta"], excepciones := [], remiteA := [] }
]

/-- Art. 261 (computable). -/
def a_261 : List Norma := [
  { articulo := "261", inciso := 1, modalidad := .obligacion, sujeto := "sindicato", conducta := "fijar_cuota_sindical_ordinaria",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "261", inciso := 2, modalidad := .competencia, sujeto := "otro:asamblea_sindical", conducta := "fijar_aporte_a_organizacion_superior",
    condiciones := ["votacion_secreta"], excepciones := [], remiteA := [] },
  { articulo := "261", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "descontar_cuota_sindical",
    condiciones := ["copia_del_acta_enviada"], excepciones := [], remiteA := [] },
  { articulo := "261", inciso := 3, modalidad := .presuncion, sujeto := "empleador", conducta := "descontar_cuota_sindical",
    condiciones := ["pago_de_remuneraciones"], excepciones := [], remiteA := [] }
]

/-- Art. 262 (computable). -/
def a_262 : List Norma := [
  { articulo := "262", inciso := 1, modalidad := .obligacion, sujeto := "empleador", conducta := "descontar_cuota_sindical",
    condiciones := ["requerimiento_presidente_o_tesorero_o_autorizacion_trabajador"], excepciones := [], remiteA := ["261"] },
  { articulo := "262", inciso := 2, modalidad := .plazo, sujeto := "empleador", conducta := "enterar_cuota_sindical",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "262", inciso := 3, modalidad := .sancion, sujeto := "empleador", conducta := "enterar_cuota_sindical",
    condiciones := ["entrega_tardia"], excepciones := [], remiteA := ["63"] }
]

/-- Art. 263 (deontico). -/
def a_263 : List Norma := [
  { articulo := "263", inciso := 1, modalidad := .obligacion, sujeto := "sindicato", conducta := "depositar_fondos_en_banco",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "263", inciso := 2, modalidad := .otra, sujeto := "sindicato", conducta := "depositar_fondos_en_banco",
    condiciones := ["sindicato_menos_de_50_trabajadores"], excepciones := [], remiteA := [] },
  { articulo := "263", inciso := 3, modalidad := .obligacion, sujeto := "otro:presidente_y_tesorero_sindicato", conducta := "girar_fondos_conjuntamente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 266 (definicion). -/
def a_266 : List Norma := [
  { articulo := "266", inciso := 1, modalidad := .definicion, sujeto := "organizacion_sindical", conducta := "definir_federacion_y_confederacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 267 (deontico). -/
def a_267 : List Norma := [
  { articulo := "267", inciso := 1, modalidad := .competencia, sujeto := "otro:federacion_o_confederacion", conducta := "asesorar_organizaciones_afiliadas",
    condiciones := [], excepciones := [], remiteA := ["220"] },
  { articulo := "267", inciso := 2, modalidad := .permiso, sujeto := "otro:federacion", conducta := "incluir_ex_socios_como_beneficiarios",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 268 (procedimental). -/
def a_268 : List Norma := [
  { articulo := "268", inciso := 1, modalidad := .obligacion, sujeto := "sindicato", conducta := "acordar_afiliacion_a_federacion",
    condiciones := ["mayoria_absoluta_afiliados", "votacion_secreta", "ante_ministro_de_fe"], excepciones := [], remiteA := [] },
  { articulo := "268", inciso := 2, modalidad := .obligacion, sujeto := "otro:directorio_sindical", conducta := "citar_a_votacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "268", inciso := 3, modalidad := .obligacion, sujeto := "otro:directorio_sindical", conducta := "informar_estatutos_y_cotizaciones_a_socios",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "268", inciso := 4, modalidad := .definicion, sujeto := "otro:federacion_o_confederacion", conducta := "integrar_asamblea",
    condiciones := [], excepciones := [], remiteA := ["270"] },
  { articulo := "268", inciso := 5, modalidad := .obligacion, sujeto := "otro:federacion_o_confederacion", conducta := "facultar_directorio_para_modificar_estatutos",
    condiciones := [], excepciones := [], remiteA := ["223"] },
  { articulo := "268", inciso := 6, modalidad := .obligacion, sujeto := "otro:federacion", conducta := "acordar_afiliacion_a_confederacion",
    condiciones := ["mayoria_de_sindicatos_base"], excepciones := [], remiteA := [] }
]

/-- Art. 269 (procedimental). -/
def a_269 : List Norma := [
  { articulo := "269", inciso := 1, modalidad := .obligacion, sujeto := "otro:federacion_o_confederacion", conducta := "aprobar_estatutos_y_elegir_directorio",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "269", inciso := 3, modalidad := .obligacion, sujeto := "otro:federacion_o_confederacion", conducta := "depositar_acta_constitucion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "269", inciso := 4, modalidad := .otra, sujeto := "otro:federacion_o_confederacion", conducta := "adquirir_personalidad_juridica",
    condiciones := ["deposito_del_acta"], excepciones := [], remiteA := [] },
  { articulo := "269", inciso := 5, modalidad := .otra, sujeto := "otro:federacion_o_confederacion", conducta := "subsanar_observaciones_o_reclamar",
    condiciones := [], excepciones := [], remiteA := ["223"] }
]

/-- Art. 270 (computable). -/
def a_270 : List Norma := [
  { articulo := "270", inciso := 1, modalidad := .obligacion, sujeto := "otro:federacion_o_confederacion", conducta := "ponderar_votacion_directores",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "270", inciso := 2, modalidad := .obligacion, sujeto := "otro:federacion_o_confederacion", conducta := "ponderar_votacion_directores",
    condiciones := ["aprobacion_o_reforma_estatutos"], excepciones := [], remiteA := [] }
]

/-- Art. 272 (organico). -/
def a_272 : List Norma := [
  { articulo := "272", inciso := 1, modalidad := .obligacion, sujeto := "otro:federacion_o_confederacion", conducta := "regular_contenido_minimo_estatuto",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "272", inciso := 2, modalidad := .obligacion, sujeto := "otro:federacion_o_confederacion", conducta := "garantizar_cuota_genero_directorio",
    condiciones := [], excepciones := [], remiteA := ["273", "274"] }
]

/-- Art. 273 (definicion). -/
def a_273 : List Norma := [
  { articulo := "273", inciso := 1, modalidad := .otra, sujeto := "trabajador", conducta := "ser_candidato_directorio",
    condiciones := ["federacion_o_confederacion", "director_de_organizacion_afiliada"], excepciones := [], remiteA := [] }
]

/-- Art. 274 (computable). -/
def a_274 : List Norma := [
  { articulo := "274", inciso := 1, modalidad := .derecho, sujeto := "otro:director_federacion_o_confederacion", conducta := "gozar_fuero_sindical",
    condiciones := ["aforado_al_ser_elegido"], excepciones := [], remiteA := [] },
  { articulo := "274", inciso := 2, modalidad := .permiso, sujeto := "otro:director_federacion_o_confederacion", conducta := "excusarse_de_prestar_servicios",
    condiciones := [], excepciones := [], remiteA := ["250"] },
  { articulo := "274", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_horas_de_trabajo_sindical",
    condiciones := ["director_federacion_o_confederacion", "no_usa_excusa_de_servicios"], excepciones := [], remiteA := [] },
  { articulo := "274", inciso := 4, modalidad := .obligacion, sujeto := "otro:federacion_o_confederacion", conducta := "pagar_remuneracion",
    condiciones := ["horas_de_trabajo_sindical"], excepciones := [], remiteA := [] }
]

/-- Art. 276 (deontico). -/
def a_276 : List Norma := [
  { articulo := "276", inciso := 1, modalidad := .derecho, sujeto := "organizacion_sindical", conducta := "constituir_central_sindical",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 277 (definicion). -/
def a_277 : List Norma := [
  { articulo := "277", inciso := 1, modalidad := .definicion, sujeto := "otro:central_sindical", conducta := "definir_central_sindical",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "277", inciso := 2, modalidad := .permiso, sujeto := "otro:organizacion_de_pensionados", conducta := "afiliarse_a_central_sindical",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "277", inciso := 3, modalidad := .prohibicion, sujeto := "organizacion_sindical", conducta := "afiliarse_a_central_sindical",
    condiciones := ["ya_afiliada_a_otra_central"], excepciones := [], remiteA := [] }
]

/-- Art. 278 (organico). -/
def a_278 : List Norma := [
  { articulo := "278", inciso := 1, modalidad := .otra, sujeto := "otro:central_sindical", conducta := "regular_contenido_minimo_estatuto",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "278", inciso := 2, modalidad := .obligacion, sujeto := "otro:central_sindical", conducta := "regular_contenido_minimo_estatuto",
    condiciones := ["ante_ministro_de_fe", "votacion_secreta"], excepciones := [], remiteA := [] },
  { articulo := "278", inciso := 3, modalidad := .obligacion, sujeto := "otro:central_sindical", conducta := "regular_censura_directorio",
    condiciones := [], excepciones := [], remiteA := ["244"] },
  { articulo := "278", inciso := 4, modalidad := .obligacion, sujeto := "otro:central_sindical", conducta := "garantizar_cuota_genero_directorio",
    condiciones := [], excepciones := [], remiteA := ["283"] }
]

/-- Art. 279 (computable). -/
def a_279 : List Norma := [
  { articulo := "279", inciso := 1, modalidad := .obligacion, sujeto := "otro:central_sindical", conducta := "reunir_quorum_constitucion_sindical",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 280 (procedimental). -/
def a_280 : List Norma := [
  { articulo := "280", inciso := 1, modalidad := .obligacion, sujeto := "otro:entidad_fundadora_central", conducta := "acordar_constitucion_central",
    condiciones := ["acuerdo_mayoritario_asamblea", "ante_ministro_de_fe", "votacion_secreta"], excepciones := [], remiteA := [] },
  { articulo := "280", inciso := 2, modalidad := .obligacion, sujeto := "otro:directorio_central_sindical", conducta := "registrar_estatutos_en_direccion_del_trabajo",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "280", inciso := 3, modalidad := .otra, sujeto := "otro:central_sindical", conducta := "adquirir_personalidad_juridica",
    condiciones := ["registro_de_estatutos"], excepciones := [], remiteA := [] }
]

/-- Art. 281 (procedimental). -/
def a_281 : List Norma := [
  { articulo := "281", inciso := 1, modalidad := .obligacion, sujeto := "organizacion_sindical", conducta := "acordar_afiliacion_a_central",
    condiciones := ["mayoria_absoluta_afiliados", "votacion_secreta", "ante_ministro_de_fe"], excepciones := [], remiteA := [] },
  { articulo := "281", inciso := 2, modalidad := .obligacion, sujeto := "organizacion_sindical", conducta := "informar_estatutos_y_cotizaciones_a_socios",
    condiciones := ["afiliacion_a_central"], excepciones := [], remiteA := [] },
  { articulo := "281", inciso := 3, modalidad := .obligacion, sujeto := "organizacion_sindical", conducta := "enviar_acta_a_direccion_del_trabajo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 282 (procedimental). -/
def a_282 : List Norma := [
  { articulo := "282", inciso := 1, modalidad := .competencia, sujeto := "direccion_del_trabajo", conducta := "formular_observaciones_constitucion_sindical",
    condiciones := ["central_sindical"], excepciones := [], remiteA := ["280"] },
  { articulo := "282", inciso := 2, modalidad := .obligacion, sujeto := "otro:central_sindical", conducta := "subsanar_observaciones_o_reclamar",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "282", inciso := 3, modalidad := .permiso, sujeto := "otro:central_sindical", conducta := "reclamar_observaciones",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "282", inciso := 4, modalidad := .sancion, sujeto := "tribunal", conducta := "caducar_personalidad_juridica_sindical",
    condiciones := ["reclamacion_rechazada", "defectos_no_subsanados"], excepciones := [], remiteA := [] }
]

/-- Art. 283 (computable). -/
def a_283 : List Norma := [
  { articulo := "283", inciso := 1, modalidad := .derecho, sujeto := "otro:directorio_central_sindical", conducta := "gozar_fuero_sindical",
    condiciones := ["aforado_o_dirigente_gremial_al_ser_elegido"], excepciones := [], remiteA := [] },
  { articulo := "283", inciso := 2, modalidad := .permiso, sujeto := "otro:directorio_central_sindical", conducta := "excusarse_de_prestar_servicios",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "283", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "otorgar_horas_de_trabajo_sindical",
    condiciones := ["director_central_sindical", "no_usa_excusa_de_servicios"], excepciones := [], remiteA := [] },
  { articulo := "283", inciso := 4, modalidad := .obligacion, sujeto := "otro:central_sindical", conducta := "pagar_remuneracion",
    condiciones := ["horas_de_trabajo_sindical"], excepciones := [], remiteA := [] },
  { articulo := "283", inciso := 5, modalidad := .permiso, sujeto := "partes", conducta := "negociar_horas_de_trabajo_sindical",
    condiciones := ["sobre_minimo_legal"], excepciones := [], remiteA := [] }
]

/-- Art. 284 (programatico). -/
def a_284 : List Norma := [
  { articulo := "284", inciso := 1, modalidad := .competencia, sujeto := "otro:central_sindical", conducta := "representar_intereses_generales_trabajadores",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "284", inciso := 1, modalidad := .competencia, sujeto := "otro:central_sindical", conducta := "participar_en_organismos_publicos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 286 (deontico). -/
def a_286 : List Norma := [
  { articulo := "286", inciso := 1, modalidad := .definicion, sujeto := "otro:central_sindical", conducta := "definir_patrimonio_sindical",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "286", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "descontar_cuota_sindical",
    condiciones := ["cotizacion_a_central_sindical"], excepciones := [], remiteA := ["261"] },
  { articulo := "286", inciso := 3, modalidad := .obligacion, sujeto := "otro:central_sindical", conducta := "llevar_contabilidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 287 (remision). -/
def a_287 : List Norma := [
  { articulo := "287", inciso := 1, modalidad := .otra, sujeto := "otro:central_sindical", conducta := "disolver_organizacion_sindical",
    condiciones := [], excepciones := [], remiteA := ["296", "297"] }
]

/-- Art. 288 (remision). -/
def a_288 : List Norma := [
  { articulo := "288", inciso := 1, modalidad := .otra, sujeto := "otro:federacion_o_confederacion", conducta := "aplicar_normas_de_sindicatos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 289 (deontico). -/
def a_289 : List Norma := [
  { articulo := "289", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "obstaculizar_formacion_sindicato",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "289", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["manifesto_intencion_de_sindicalizarse"], excepciones := [], remiteA := [] },
  { articulo := "289", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "obstaculizar_comite_paritario",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "289", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "negar_informacion_a_sindicato",
    condiciones := [], excepciones := [], remiteA := ["315", "317"] },
  { articulo := "289", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "otorgar_beneficios_para_desincentivar_sindicato",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "289", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "ejecutar_injerencia_sindical",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "289", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "negar_reincorporacion_dirigente_aforado",
    condiciones := ["requerimiento_fiscalizador"], excepciones := ["separacion_provisional_decretada"], remiteA := ["174"] },
  { articulo := "289", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "discriminar_trabajador",
    condiciones := ["incentiva_o_desincentiva_afiliacion"], excepciones := [], remiteA := [] },
  { articulo := "289", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "extender_beneficios_colectivos_a_no_afiliados",
    condiciones := [], excepciones := ["acuerdos_individuales_por_merito"], remiteA := ["322"] },
  { articulo := "289", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "omitir_descuento_cuota_sindical",
    condiciones := [], excepciones := [], remiteA := ["322"] }
]

/-- Art. 290 (deontico). -/
def a_290 : List Norma := [
  { articulo := "290", inciso := 1, modalidad := .prohibicion, sujeto := "organizacion_sindical", conducta := "concertar_practica_antisindical_con_empleador",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "290", inciso := 1, modalidad := .prohibicion, sujeto := "organizacion_sindical", conducta := "inducir_despido_por_deudas_sindicales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "290", inciso := 1, modalidad := .prohibicion, sujeto := "organizacion_sindical", conducta := "sancionar_afiliado_en_represalia",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "290", inciso := 1, modalidad := .prohibicion, sujeto := "organizacion_sindical", conducta := "presionar_designacion_representante_empleador",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "290", inciso := 1, modalidad := .prohibicion, sujeto := "organizacion_sindical", conducta := "divulgar_informacion_confidencial",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "290", inciso := 1, modalidad := .prohibicion, sujeto := "organizacion_sindical", conducta := "ejercer_derechos_sindicales_de_mala_fe",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 291 (deontico). -/
def a_291 : List Norma := [
  { articulo := "291", inciso := 1, modalidad := .prohibicion, sujeto := "otro:cualquier_persona", conducta := "obligar_afiliacion_sindical",
    condiciones := ["fuerza_fisica_o_moral"], excepciones := [], remiteA := [] },
  { articulo := "291", inciso := 1, modalidad := .prohibicion, sujeto := "otro:cualquier_persona", conducta := "impedir_libertad_de_opinion_sindical",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 292 (computable). -/
def a_292 : List Norma := [
  { articulo := "292", inciso := 1, modalidad := .sancion, sujeto := "tribunal", conducta := "multar_practica_antisindical",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "292", inciso := 2, modalidad := .sancion, sujeto := "tribunal", conducta := "multar_practica_antisindical",
    condiciones := ["reincidencia", "mediana_o_gran_empresa"], excepciones := [], remiteA := ["506"] },
  { articulo := "292", inciso := 3, modalidad := .otra, sujeto := "ministerio", conducta := "administrar_fondo_formacion_sindical",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "292", inciso := 4, modalidad := .competencia, sujeto := "tribunal", conducta := "conocer_practicas_antisindicales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "292", inciso := 5, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "denunciar_practicas_antisindicales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "292", inciso := 6, modalidad := .obligacion, sujeto := "tribunal", conducta := "ordenar_reincorporacion_trabajador_aforado",
    condiciones := ["despido_de_trabajador_aforado"], excepciones := [], remiteA := ["221", "224", "229", "238", "243", "309"] },
  { articulo := "292", inciso := 7, modalidad := .obligacion, sujeto := "tribunal", conducta := "fijar_diligencia_de_reincorporacion",
    condiciones := [], excepciones := [], remiteA := ["71"] },
  { articulo := "292", inciso := 8, modalidad := .sancion, sujeto := "tribunal", conducta := "hacer_efectivo_apercibimiento",
    condiciones := ["empleador_no_reincorpora_o_no_paga"], excepciones := [], remiteA := [] },
  { articulo := "292", inciso := 9, modalidad := .otra, sujeto := "tribunal", conducta := "impugnar_resolucion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 293 (remision). -/
def a_293 : List Norma := [
  { articulo := "293", inciso := 1, modalidad := .otra, sujeto := "otro:cualquier_persona", conducta := "responder_penalmente",
    condiciones := ["practica_antisindical_constitutiva_de_delito"], excepciones := [], remiteA := [] }
]

/-- Art. 294 (deontico). -/
def a_294 : List Norma := [
  { articulo := "294", inciso := 1, modalidad := .nulidad, sujeto := "empleador", conducta := "despedir_trabajador",
    condiciones := ["represalia_por_actividad_sindical", "trabajador_sin_fuero"], excepciones := [], remiteA := ["489"] }
]

/-- Art. 294-bis (deontico). -/
def a_294_bis : List Norma := [
  { articulo := "294-bis", inciso := 1, modalidad := .obligacion, sujeto := "direccion_del_trabajo", conducta := "publicar_registro_condenas_antisindicales",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "294-bis", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "remitir_sentencias_a_direccion_del_trabajo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 295 (deontico). -/
def a_295 : List Norma := [
  { articulo := "295", inciso := 1, modalidad := .prohibicion, sujeto := "estado", conducta := "disolver_organizacion_sindical",
    condiciones := ["via_administrativa"], excepciones := [], remiteA := [] },
  { articulo := "295", inciso := 2, modalidad := .otra, sujeto := "trabajador", conducta := "mantener_derechos_de_instrumento_colectivo",
    condiciones := ["disolucion_sindical"], excepciones := [], remiteA := [] }
]

/-- Art. 296 (procedimental). -/
def a_296 : List Norma := [
  { articulo := "296", inciso := 1, modalidad := .permiso, sujeto := "otro:asamblea_sindical", conducta := "disolver_organizacion_sindical",
    condiciones := ["mayoria_absoluta_afiliados", "asamblea_extraordinaria"], excepciones := [], remiteA := [] }
]

/-- Art. 297 (procedimental). -/
def a_297 : List Norma := [
  { articulo := "297", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "disolver_organizacion_sindical",
    condiciones := ["incumplimiento_grave_o_falta_de_requisitos", "solicitud_direccion_del_trabajo_o_socio"], excepciones := [], remiteA := [] },
  { articulo := "297", inciso := 2, modalidad := .permiso, sujeto := "empleador", conducta := "solicitar_accion_de_disolucion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "297", inciso := 3, modalidad := .plazo, sujeto := "tribunal", conducta := "fallar_disolucion",
    condiciones := ["unica_instancia_sin_forma_de_juicio"], excepciones := [], remiteA := [] },
  { articulo := "297", inciso := 4, modalidad := .otra, sujeto := "tribunal", conducta := "notificar_presidente_sindicato",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "297", inciso := 5, modalidad := .obligacion, sujeto := "inspeccion_del_trabajo", conducta := "eliminar_organizacion_del_registro",
    condiciones := ["sentencia_de_disolucion"], excepciones := [], remiteA := [] }
]

/-- Art. 298 (procedimental). -/
def a_298 : List Norma := [
  { articulo := "298", inciso := 1, modalidad := .competencia, sujeto := "tribunal", conducta := "nombrar_liquidador",
    condiciones := ["estatuto_sin_liquidador"], excepciones := [], remiteA := [] },
  { articulo := "298", inciso := 2, modalidad := .presuncion, sujeto := "organizacion_sindical", conducta := "subsistir_para_liquidacion",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "298", inciso := 3, modalidad := .obligacion, sujeto := "organizacion_sindical", conducta := "indicar_estado_de_liquidacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

def bloque0 : List Norma := a_212 ++ a_213 ++ a_214 ++ a_215 ++ a_216 ++ a_217 ++ a_218 ++ a_219 ++ a_220 ++ a_221 ++ a_222 ++ a_223 ++ a_224 ++ a_225 ++ a_226 ++ a_227 ++ a_228 ++ a_229 ++ a_230 ++ a_231 ++ a_232 ++ a_233 ++ a_233_bis ++ a_234 ++ a_235 ++ a_236 ++ a_237 ++ a_238 ++ a_239 ++ a_243 ++ a_244 ++ a_246 ++ a_247 ++ a_249 ++ a_250 ++ a_251 ++ a_252 ++ a_255 ++ a_256 ++ a_257
def bloque1 : List Norma := a_258 ++ a_259 ++ a_260 ++ a_261 ++ a_262 ++ a_263 ++ a_266 ++ a_267 ++ a_268 ++ a_269 ++ a_270 ++ a_272 ++ a_273 ++ a_274 ++ a_276 ++ a_277 ++ a_278 ++ a_279 ++ a_280 ++ a_281 ++ a_282 ++ a_283 ++ a_284 ++ a_286 ++ a_287 ++ a_288 ++ a_289 ++ a_290 ++ a_291 ++ a_292 ++ a_293 ++ a_294 ++ a_294_bis ++ a_295 ++ a_296 ++ a_297 ++ a_298

def normas : List Norma := bloque0 ++ bloque1

def articulos : List String := ["212", "213", "214", "215", "216", "217", "218", "219", "220", "221", "222", "223", "224", "225", "226", "227", "228", "229", "230", "231", "232", "233", "233-bis", "234", "235", "236", "237", "238", "239", "243", "244", "246", "247", "249", "250", "251", "252", "255", "256", "257", "258", "259", "260", "261", "262", "263", "266", "267", "268", "269", "270", "272", "273", "274", "276", "277", "278", "279", "280", "281", "282", "283", "284", "286", "287", "288", "289", "290", "291", "292", "293", "294", "294-bis", "295", "296", "297", "298"]

end LeyesChile.Estructura.CodigoTrabajo.Libro3
