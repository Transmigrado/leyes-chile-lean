-- Archivo generado por scripts/estructura.py a partir de
-- fuentes/codigo-procesal-penal/estructura/libro-2.json. No editar a mano.
import LeyesChile.Nucleo.Deontico

namespace LeyesChile.Estructura.CodigoProcesalPenal.Libro2

open LeyesChile.Estructura

/-- Art. 166 (organico). -/
def a_166 : List Norma := [
  { articulo := "166", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "investigar_delitos_de_accion_publica",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 167 (procedimental). -/
def a_167 : List Norma := [
  { articulo := "167", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "archivar_provisionalmente",
    condiciones := ["sin_intervencion_judicial"], excepciones := [], remiteA := [] }
]

/-- Art. 168 (procedimental). -/
def a_168 : List Norma := [
  { articulo := "168", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "no_iniciar_investigacion",
    condiciones := ["sin_intervencion_judicial"], excepciones := [], remiteA := [] }
]

/-- Art. 169 (procedimental). -/
def a_169 : List Norma := [
  { articulo := "169", inciso := 1, modalidad := .derecho, sujeto := "victima", conducta := "provocar_control_judicial",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 170 (procedimental). -/
def a_170 : List Norma := [
  { articulo := "170", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "aplicar_principio_de_oportunidad",
    condiciones := ["pena_hasta_presidio_menor_minimo"], excepciones := ["delito_funcionario"], remiteA := [] }
]

/-- Art. 171 (procedimental). -/
def a_171 : List Norma := [
  { articulo := "171", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "resolver_cuestion_prejudicial_civil",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 172 (procedimental). -/
def a_172 : List Norma := [
  { articulo := "172", inciso := 1, modalidad := .otra, sujeto := "ministerio_publico", conducta := "iniciar_investigacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 173 (deontico). -/
def a_173 : List Norma := [
  { articulo := "173", inciso := 1, modalidad := .permiso, sujeto := "otro:cualquier_persona", conducta := "denunciar",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 174 (procedimental). -/
def a_174 : List Norma := [
  { articulo := "174", inciso := 1, modalidad := .obligacion, sujeto := "otro:denunciante", conducta := "cumplir_requisitos_de_denuncia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 175 (deontico). -/
def a_175 : List Norma := [
  { articulo := "175", inciso := 1, modalidad := .obligacion, sujeto := "otro:funcionarios", conducta := "denunciar",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 176 (computable). -/
def a_176 : List Norma := [
  { articulo := "176", inciso := 1, modalidad := .plazo, sujeto := "otro:funcionarios", conducta := "denunciar",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 177 (deontico). -/
def a_177 : List Norma := [
  { articulo := "177", inciso := 1, modalidad := .sancion, sujeto := "otro:funcionarios", conducta := "omitir_denuncia",
    condiciones := [], excepciones := [], remiteA := ["codigo-penal:494"] }
]

/-- Art. 178 (deontico). -/
def a_178 : List Norma := [
  { articulo := "178", inciso := 1, modalidad := .otra, sujeto := "otro:denunciante", conducta := "responder_por_denuncia_calumniosa",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 179 (deontico). -/
def a_179 : List Norma := [
  { articulo := "179", inciso := 1, modalidad := .derecho, sujeto := "imputado", conducta := "autodenunciarse",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 180 (organico). -/
def a_180 : List Norma := [
  { articulo := "180", inciso := 1, modalidad := .competencia, sujeto := "ministerio_publico", conducta := "dirigir_investigacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 181 (procedimental). -/
def a_181 : List Norma := [
  { articulo := "181", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "consignar_antecedentes",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 182 (deontico). -/
def a_182 : List Norma := [
  { articulo := "182", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "decretar_secreto",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 183 (procedimental). -/
def a_183 : List Norma := [
  { articulo := "183", inciso := 1, modalidad := .derecho, sujeto := "otro:intervinientes", conducta := "proponer_diligencias",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 184 (procedimental). -/
def a_184 : List Norma := [
  { articulo := "184", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "permitir_asistencia_a_diligencias",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 185 (procedimental). -/
def a_185 : List Norma := [
  { articulo := "185", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "agrupar_investigaciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 186 (procedimental). -/
def a_186 : List Norma := [
  { articulo := "186", inciso := 1, modalidad := .derecho, sujeto := "otro:afectado", conducta := "pedir_control_judicial",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 187 (procedimental). -/
def a_187 : List Norma := [
  { articulo := "187", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "conservar_objetos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 187-bis (procedimental). -/
def a_187_bis : List Norma := [
  { articulo := "187-bis", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "enajenar_especies",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 188 (procedimental). -/
def a_188 : List Norma := [
  { articulo := "188", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "conservar_especies",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 189 (procedimental). -/
def a_189 : List Norma := [
  { articulo := "189", inciso := 1, modalidad := .otra, sujeto := "juez", conducta := "resolver_tercerias",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 190 (deontico). -/
def a_190 : List Norma := [
  { articulo := "190", inciso := 1, modalidad := .obligacion, sujeto := "otro:testigo", conducta := "comparecer_ante_el_fiscal",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 191 (procedimental). -/
def a_191 : List Norma := [
  { articulo := "191", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "anticipar_prueba",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 191-ter (procedimental). -/
def a_191_ter : List Norma := [
  { articulo := "191-ter", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "anticipar_prueba",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 192 (procedimental). -/
def a_192 : List Norma := [
  { articulo := "192", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "anticipar_prueba",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 193 (deontico). -/
def a_193 : List Norma := [
  { articulo := "193", inciso := 1, modalidad := .obligacion, sujeto := "imputado", conducta := "comparecer_ante_el_fiscal",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 194 (deontico). -/
def a_194 : List Norma := [
  { articulo := "194", inciso := 1, modalidad := .derecho, sujeto := "imputado", conducta := "declarar_voluntariamente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 195 (deontico). -/
def a_195 : List Norma := [
  { articulo := "195", inciso := 1, modalidad := .prohibicion, sujeto := "otro:investigadores", conducta := "usar_metodos_prohibidos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 196 (deontico). -/
def a_196 : List Norma := [
  { articulo := "196", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "conceder_descanso",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 197 (deontico). -/
def a_197 : List Norma := [
  { articulo := "197", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "practicar_examenes_corporales",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 198 (deontico). -/
def a_198 : List Norma := [
  { articulo := "198", inciso := 1, modalidad := .obligacion, sujeto := "otro:establecimientos_de_salud", conducta := "practicar_examenes_a_victimas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 199 (procedimental). -/
def a_199 : List Norma := [
  { articulo := "199", inciso := 1, modalidad := .obligacion, sujeto := "otro:servicio_medico_legal", conducta := "practicar_autopsia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 199-bis (deontico). -/
def a_199_bis : List Norma := [
  { articulo := "199-bis", inciso := 1, modalidad := .prohibicion, sujeto := "otro:laboratorios", conducta := "realizar_pruebas_de_adn",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 200 (deontico). -/
def a_200 : List Norma := [
  { articulo := "200", inciso := 1, modalidad := .obligacion, sujeto := "otro:establecimientos_de_salud", conducta := "informar_lesiones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 201 (procedimental). -/
def a_201 : List Norma := [
  { articulo := "201", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "examinar_cadaver",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 202 (procedimental). -/
def a_202 : List Norma := [
  { articulo := "202", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "autorizar_exhumacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 203 (procedimental). -/
def a_203 : List Norma := [
  { articulo := "203", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "solicitar_prueba_caligrafica",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 204 (deontico). -/
def a_204 : List Norma := [
  { articulo := "204", inciso := 1, modalidad := .permiso, sujeto := "otro:policia", conducta := "registrar_lugares_publicos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 205 (deontico). -/
def a_205 : List Norma := [
  { articulo := "205", inciso := 1, modalidad := .permiso, sujeto := "otro:policia", conducta := "registrar_lugar_cerrado",
    condiciones := ["consentimiento_u_orden_judicial"], excepciones := [], remiteA := [] }
]

/-- Art. 206 (deontico). -/
def a_206 : List Norma := [
  { articulo := "206", inciso := 1, modalidad := .permiso, sujeto := "otro:policia", conducta := "registrar_lugar_cerrado",
    condiciones := ["urgencia_o_flagrancia"], excepciones := [], remiteA := [] }
]

/-- Art. 207 (computable). -/
def a_207 : List Norma := [
  { articulo := "207", inciso := 1, modalidad := .prohibicion, sujeto := "otro:policia", conducta := "registrar_de_noche",
    condiciones := ["fuera_de_horario"], excepciones := ["urgencia"], remiteA := [] }
]

/-- Art. 208 (procedimental). -/
def a_208 : List Norma := [
  { articulo := "208", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "expedir_orden_de_registro",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 209 (procedimental). -/
def a_209 : List Norma := [
  { articulo := "209", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "avisar_registro_en_lugar_especial",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 210 (deontico). -/
def a_210 : List Norma := [
  { articulo := "210", inciso := 1, modalidad := .prohibicion, sujeto := "ministerio_publico", conducta := "registrar_sede_diplomatica",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 211 (deontico). -/
def a_211 : List Norma := [
  { articulo := "211", inciso := 1, modalidad := .prohibicion, sujeto := "ministerio_publico", conducta := "registrar_local_consular",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 212 (procedimental). -/
def a_212 : List Norma := [
  { articulo := "212", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "notificar_registro",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 213 (procedimental). -/
def a_213 : List Norma := [
  { articulo := "213", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "adoptar_medidas_de_vigilancia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 214 (procedimental). -/
def a_214 : List Norma := [
  { articulo := "214", inciso := 1, modalidad := .otra, sujeto := "ministerio_publico", conducta := "practicar_registro",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 215 (procedimental). -/
def a_215 : List Norma := [
  { articulo := "215", inciso := 1, modalidad := .otra, sujeto := "ministerio_publico", conducta := "incautar_objetos_ajenos_al_hecho",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 216 (procedimental). -/
def a_216 : List Norma := [
  { articulo := "216", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "dejar_constancia_del_registro",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 217 (procedimental). -/
def a_217 : List Norma := [
  { articulo := "217", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "incautar_objetos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 218 (deontico). -/
def a_218 : List Norma := [
  { articulo := "218", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "autorizar_retencion_de_correspondencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 218-bis (procedimental). -/
def a_218_bis : List Norma := [
  { articulo := "218-bis", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "requerir_preservacion_de_datos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 218-ter (deontico). -/
def a_218_ter : List Norma := [
  { articulo := "218-ter", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "obtener_registros_de_trafico",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 219 (deontico). -/
def a_219 : List Norma := [
  { articulo := "219", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "autorizar_copia_de_comunicaciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 220 (deontico). -/
def a_220 : List Norma := [
  { articulo := "220", inciso := 1, modalidad := .prohibicion, sujeto := "ministerio_publico", conducta := "incautar_comunicaciones_protegidas",
    condiciones := [], excepciones := ["participes_en_el_delito"], remiteA := [] }
]

/-- Art. 221 (procedimental). -/
def a_221 : List Norma := [
  { articulo := "221", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "levantar_inventario",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 222 (deontico). -/
def a_222 : List Norma := [
  { articulo := "222", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "autorizar_interceptacion",
    condiciones := ["delito_con_pena_de_crimen"], excepciones := [], remiteA := [] }
]

/-- Art. 223 (procedimental). -/
def a_223 : List Norma := [
  { articulo := "223", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "registrar_interceptacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 224 (procedimental). -/
def a_224 : List Norma := [
  { articulo := "224", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "notificar_interceptacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 225 (deontico). -/
def a_225 : List Norma := [
  { articulo := "225", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "usar_interceptacion_ilegal",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 225-bis (deontico). -/
def a_225_bis : List Norma := [
  { articulo := "225-bis", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "autorizar_registro_remoto",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 225-ter (procedimental). -/
def a_225_ter : List Norma := [
  { articulo := "225-ter", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "especificar_registro_remoto",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 225-quater (procedimental). -/
def a_225_quater : List Norma := [
  { articulo := "225-quater", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "ampliar_registro_remoto",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 225-quinquies (deontico). -/
def a_225_quinquies : List Norma := [
  { articulo := "225-quinquies", inciso := 1, modalidad := .obligacion, sujeto := "otro:prestadores_de_telecomunicaciones", conducta := "colaborar_con_la_investigacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 226 (deontico). -/
def a_226 : List Norma := [
  { articulo := "226", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "usar_tecnicas_especiales",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 227 (procedimental). -/
def a_227 : List Norma := [
  { articulo := "227", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "registrar_actuaciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 228 (procedimental). -/
def a_228 : List Norma := [
  { articulo := "228", inciso := 1, modalidad := .obligacion, sujeto := "otro:policia", conducta := "registrar_actuaciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 228-bis (procedimental). -/
def a_228_bis : List Norma := [
  { articulo := "228-bis", inciso := 1, modalidad := .permiso, sujeto := "otro:policia", conducta := "usar_camaras_corporales",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 228-bis-a (definicion). -/
def a_228_bis_a : List Norma := [
  { articulo := "228-bis-a", inciso := 1, modalidad := .definicion, sujeto := "otro:cooperador", conducta := "cooperacion_eficaz",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 228-ter (procedimental). -/
def a_228_ter : List Norma := [
  { articulo := "228-ter", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "acordar_cooperacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 228-quater (computable). -/
def a_228_quater : List Norma := [
  { articulo := "228-quater", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "acordar_cooperacion_calificada",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 228-quinquies (computable). -/
def a_228_quinquies : List Norma := [
  { articulo := "228-quinquies", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "acordar_cooperacion_de_condenado",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 228-sexies (procedimental). -/
def a_228_sexies : List Norma := [
  { articulo := "228-sexies", inciso := 1, modalidad := .derecho, sujeto := "otro:cooperador", conducta := "exigir_reconocimiento_de_cooperacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 228-septies (computable). -/
def a_228_septies : List Norma := [
  { articulo := "228-septies", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "reconocer_cooperacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 229 (definicion). -/
def a_229 : List Norma := [
  { articulo := "229", inciso := 1, modalidad := .definicion, sujeto := "ministerio_publico", conducta := "formalizar_investigacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 229-bis (procedimental). -/
def a_229_bis : List Norma := [
  { articulo := "229-bis", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "reformalizar",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 230 (procedimental). -/
def a_230 : List Norma := [
  { articulo := "230", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "formalizar_investigacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 231 (procedimental). -/
def a_231 : List Norma := [
  { articulo := "231", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "solicitar_audiencia_de_formalizacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 232 (procedimental). -/
def a_232 : List Norma := [
  { articulo := "232", inciso := 1, modalidad := .otra, sujeto := "juez", conducta := "dirigir_audiencia_de_formalizacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 233 (computable). -/
def a_233 : List Norma := [
  { articulo := "233", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "suspender_prescripcion",
    condiciones := [], excepciones := [], remiteA := ["codigo-penal:96"] }
]

/-- Art. 234 (procedimental). -/
def a_234 : List Norma := [
  { articulo := "234", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "fijar_plazo_de_cierre",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 235 (procedimental). -/
def a_235 : List Norma := [
  { articulo := "235", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "solicitar_juicio_inmediato",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 236 (procedimental). -/
def a_236 : List Norma := [
  { articulo := "236", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "autorizar_diligencias_sin_conocimiento",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 237 (computable). -/
def a_237 : List Norma := [
  { articulo := "237", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "solicitar_suspension_condicional",
    condiciones := ["pena_esperable_hasta_tres_anios", "sin_condenas_anteriores", "acuerdo_del_imputado"], excepciones := [], remiteA := [] }
]

/-- Art. 238 (deontico). -/
def a_238 : List Norma := [
  { articulo := "238", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "imponer_condiciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 238-bis (deontico). -/
def a_238_bis : List Norma := [
  { articulo := "238-bis", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "suspender_para_tratamiento",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 238-ter (procedimental). -/
def a_238_ter : List Norma := [
  { articulo := "238-ter", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "citar_audiencias_de_seguimiento",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 238-quater (procedimental). -/
def a_238_quater : List Norma := [
  { articulo := "238-quater", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "citar_audiencia_de_egreso",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 239 (deontico). -/
def a_239 : List Norma := [
  { articulo := "239", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "revocar_suspension_condicional",
    condiciones := ["incumplimiento_grave_o_reiterado"], excepciones := [], remiteA := [] }
]

/-- Art. 240 (deontico). -/
def a_240 : List Norma := [
  { articulo := "240", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "extinguir_accion_penal",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 241 (deontico). -/
def a_241 : List Norma := [
  { articulo := "241", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "aprobar_acuerdo_reparatorio",
    condiciones := ["bien_juridico_disponible"], excepciones := [], remiteA := [] }
]

/-- Art. 242 (deontico). -/
def a_242 : List Norma := [
  { articulo := "242", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "extinguir_accion_penal",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 243 (procedimental). -/
def a_243 : List Norma := [
  { articulo := "243", inciso := 1, modalidad := .permiso, sujeto := "victima", conducta := "exigir_cumplimiento_del_acuerdo",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 244 (procedimental). -/
def a_244 : List Norma := [
  { articulo := "244", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "continuar_respecto_de_otros",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 245 (procedimental). -/
def a_245 : List Norma := [
  { articulo := "245", inciso := 1, modalidad := .plazo, sujeto := "otro:intervinientes", conducta := "pedir_salidas_alternativas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 246 (procedimental). -/
def a_246 : List Norma := [
  { articulo := "246", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "llevar_registro_de_salidas_alternativas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 247 (computable). -/
def a_247 : List Norma := [
  { articulo := "247", inciso := 1, modalidad := .plazo, sujeto := "ministerio_publico", conducta := "cerrar_investigacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 248 (computable). -/
def a_248 : List Norma := [
  { articulo := "248", inciso := 1, modalidad := .plazo, sujeto := "ministerio_publico", conducta := "decidir_tras_el_cierre",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 249 (procedimental). -/
def a_249 : List Norma := [
  { articulo := "249", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "citar_audiencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 250 (deontico). -/
def a_250 : List Norma := [
  { articulo := "250", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "decretar_sobreseimiento_definitivo",
    condiciones := [], excepciones := ["delito_imprescriptible"], remiteA := [] }
]

/-- Art. 251 (deontico). -/
def a_251 : List Norma := [
  { articulo := "251", inciso := 1, modalidad := .otra, sujeto := "estado", conducta := "efecto_de_cosa_juzgada",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 252 (deontico). -/
def a_252 : List Norma := [
  { articulo := "252", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "decretar_sobreseimiento_temporal",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 253 (procedimental). -/
def a_253 : List Norma := [
  { articulo := "253", inciso := 1, modalidad := .derecho, sujeto := "otro:intervinientes", conducta := "apelar_sobreseimiento",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 254 (procedimental). -/
def a_254 : List Norma := [
  { articulo := "254", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "reabrir_procedimiento",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 255 (definicion). -/
def a_255 : List Norma := [
  { articulo := "255", inciso := 1, modalidad := .definicion, sujeto := "otro:sobreseimiento", conducta := "sobreseimiento_total_o_parcial",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 256 (procedimental). -/
def a_256 : List Norma := [
  { articulo := "256", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "rechazar_sobreseimiento",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 257 (computable). -/
def a_257 : List Norma := [
  { articulo := "257", inciso := 1, modalidad := .plazo, sujeto := "otro:intervinientes", conducta := "reiterar_diligencias",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 258 (procedimental). -/
def a_258 : List Norma := [
  { articulo := "258", inciso := 1, modalidad := .permiso, sujeto := "otro:querellante", conducta := "forzar_acusacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 259 (procedimental). -/
def a_259 : List Norma := [
  { articulo := "259", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "cumplir_requisitos_de_acusacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 260 (computable). -/
def a_260 : List Norma := [
  { articulo := "260", inciso := 1, modalidad := .plazo, sujeto := "juez", conducta := "citar_audiencia_de_preparacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 261 (computable). -/
def a_261 : List Norma := [
  { articulo := "261", inciso := 1, modalidad := .plazo, sujeto := "otro:querellante", conducta := "adherir_o_acusar",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 262 (computable). -/
def a_262 : List Norma := [
  { articulo := "262", inciso := 1, modalidad := .plazo, sujeto := "juez", conducta := "notificar_actuaciones_del_querellante",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 263 (procedimental). -/
def a_263 : List Norma := [
  { articulo := "263", inciso := 1, modalidad := .derecho, sujeto := "imputado", conducta := "contestar_acusacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 264 (procedimental). -/
def a_264 : List Norma := [
  { articulo := "264", inciso := 1, modalidad := .derecho, sujeto := "imputado", conducta := "oponer_excepciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 265 (procedimental). -/
def a_265 : List Norma := [
  { articulo := "265", inciso := 1, modalidad := .derecho, sujeto := "imputado", conducta := "oponer_excepciones_en_juicio",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 266 (procedimental). -/
def a_266 : List Norma := [
  { articulo := "266", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "dirigir_audiencia_de_preparacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 267 (procedimental). -/
def a_267 : List Norma := [
  { articulo := "267", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "resumir_presentaciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 268 (procedimental). -/
def a_268 : List Norma := [
  { articulo := "268", inciso := 1, modalidad := .derecho, sujeto := "imputado", conducta := "defenderse_oralmente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 269 (deontico). -/
def a_269 : List Norma := [
  { articulo := "269", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "comparecer_a_audiencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 270 (procedimental). -/
def a_270 : List Norma := [
  { articulo := "270", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "ordenar_correccion_de_vicios",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 271 (procedimental). -/
def a_271 : List Norma := [
  { articulo := "271", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "resolver_excepciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 272 (procedimental). -/
def a_272 : List Norma := [
  { articulo := "272", inciso := 1, modalidad := .derecho, sujeto := "otro:intervinientes", conducta := "debatir_pruebas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 273 (procedimental). -/
def a_273 : List Norma := [
  { articulo := "273", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "llamar_a_conciliacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 274 (procedimental). -/
def a_274 : List Norma := [
  { articulo := "274", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "unir_o_separar_acusaciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 275 (procedimental). -/
def a_275 : List Norma := [
  { articulo := "275", inciso := 1, modalidad := .permiso, sujeto := "otro:intervinientes", conducta := "acordar_convenciones_probatorias",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 276 (deontico). -/
def a_276 : List Norma := [
  { articulo := "276", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "excluir_pruebas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 277 (procedimental). -/
def a_277 : List Norma := [
  { articulo := "277", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "dictar_auto_de_apertura",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 278 (procedimental). -/
def a_278 : List Norma := [
  { articulo := "278", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "otorgar_plazo_para_prueba",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 279 (procedimental). -/
def a_279 : List Norma := [
  { articulo := "279", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "devolver_documentos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 280 (procedimental). -/
def a_280 : List Norma := [
  { articulo := "280", inciso := 1, modalidad := .permiso, sujeto := "otro:intervinientes", conducta := "anticipar_prueba",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 280-bis (procedimental). -/
def a_280_bis : List Norma := [
  { articulo := "280-bis", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "citar_audiencia_intermedia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 281 (computable). -/
def a_281 : List Norma := [
  { articulo := "281", inciso := 1, modalidad := .plazo, sujeto := "tribunal", conducta := "fijar_fecha_del_juicio",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 282 (computable). -/
def a_282 : List Norma := [
  { articulo := "282", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "mantener_continuidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 283 (computable). -/
def a_283 : List Norma := [
  { articulo := "283", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "suspender_juicio",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 284 (deontico). -/
def a_284 : List Norma := [
  { articulo := "284", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "presenciar_audiencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 285 (deontico). -/
def a_285 : List Norma := [
  { articulo := "285", inciso := 1, modalidad := .obligacion, sujeto := "imputado", conducta := "presenciar_audiencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 286 (deontico). -/
def a_286 : List Norma := [
  { articulo := "286", inciso := 1, modalidad := .obligacion, sujeto := "defensor", conducta := "presenciar_audiencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 287 (deontico). -/
def a_287 : List Norma := [
  { articulo := "287", inciso := 1, modalidad := .sancion, sujeto := "ministerio_publico", conducta := "abandonar_audiencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 288 (deontico). -/
def a_288 : List Norma := [
  { articulo := "288", inciso := 1, modalidad := .otra, sujeto := "otro:querellante", conducta := "abandonar_querella",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 289 (deontico). -/
def a_289 : List Norma := [
  { articulo := "289", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "restringir_publicidad",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 290 (procedimental). -/
def a_290 : List Norma := [
  { articulo := "290", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "resolver_incidentes",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 291 (procedimental). -/
def a_291 : List Norma := [
  { articulo := "291", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "juzgar_oralmente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 292 (procedimental). -/
def a_292 : List Norma := [
  { articulo := "292", inciso := 1, modalidad := .competencia, sujeto := "otro:juez_presidente", conducta := "dirigir_debate",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 293 (deontico). -/
def a_293 : List Norma := [
  { articulo := "293", inciso := 1, modalidad := .obligacion, sujeto := "otro:asistentes", conducta := "guardar_respeto",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 294 (deontico). -/
def a_294 : List Norma := [
  { articulo := "294", inciso := 1, modalidad := .sancion, sujeto := "tribunal", conducta := "sancionar_infracciones",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 295 (deontico). -/
def a_295 : List Norma := [
  { articulo := "295", inciso := 1, modalidad := .permiso, sujeto := "otro:intervinientes", conducta := "probar_libremente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 296 (deontico). -/
def a_296 : List Norma := [
  { articulo := "296", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "recibir_prueba_en_juicio",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 297 (deontico). -/
def a_297 : List Norma := [
  { articulo := "297", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "contradecir_logica_en_valoracion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 298 (deontico). -/
def a_298 : List Norma := [
  { articulo := "298", inciso := 1, modalidad := .obligacion, sujeto := "otro:testigo", conducta := "comparecer_y_declarar",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 299 (deontico). -/
def a_299 : List Norma := [
  { articulo := "299", inciso := 1, modalidad := .sancion, sujeto := "otro:testigo", conducta := "negarse_a_declarar",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 300 (deontico). -/
def a_300 : List Norma := [
  { articulo := "300", inciso := 1, modalidad := .otra, sujeto := "otro:autoridades", conducta := "eximirse_de_comparecer",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 301 (procedimental). -/
def a_301 : List Norma := [
  { articulo := "301", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "interrogar_en_domicilio",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 302 (deontico). -/
def a_302 : List Norma := [
  { articulo := "302", inciso := 1, modalidad := .derecho, sujeto := "otro:testigo", conducta := "abstenerse_por_parentesco",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 303 (deontico). -/
def a_303 : List Norma := [
  { articulo := "303", inciso := 1, modalidad := .derecho, sujeto := "otro:testigo", conducta := "abstenerse_por_secreto",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 304 (deontico). -/
def a_304 : List Norma := [
  { articulo := "304", inciso := 1, modalidad := .obligacion, sujeto := "otro:testigo", conducta := "comparecer_y_declarar",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 305 (deontico). -/
def a_305 : List Norma := [
  { articulo := "305", inciso := 1, modalidad := .derecho, sujeto := "otro:testigo", conducta := "no_autoincriminarse",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 306 (deontico). -/
def a_306 : List Norma := [
  { articulo := "306", inciso := 1, modalidad := .obligacion, sujeto := "otro:testigo", conducta := "prestar_juramento",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 307 (procedimental). -/
def a_307 : List Norma := [
  { articulo := "307", inciso := 1, modalidad := .obligacion, sujeto := "otro:testigo", conducta := "individualizarse",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 308 (deontico). -/
def a_308 : List Norma := [
  { articulo := "308", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "proteger_testigos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 309 (deontico). -/
def a_309 : List Norma := [
  { articulo := "309", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "valorar_testigos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 310 (procedimental). -/
def a_310 : List Norma := [
  { articulo := "310", inciso := 1, modalidad := .obligacion, sujeto := "otro:juez_presidente", conducta := "interrogar_menores",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 311 (procedimental). -/
def a_311 : List Norma := [
  { articulo := "311", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "interrogar_sordos_o_mudos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 312 (deontico). -/
def a_312 : List Norma := [
  { articulo := "312", inciso := 1, modalidad := .derecho, sujeto := "otro:testigo", conducta := "recibir_indemnizacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 313 (deontico). -/
def a_313 : List Norma := [
  { articulo := "313", inciso := 1, modalidad := .otra, sujeto := "otro:empleador_del_testigo", conducta := "justificar_inasistencia_laboral",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 314 (procedimental). -/
def a_314 : List Norma := [
  { articulo := "314", inciso := 1, modalidad := .permiso, sujeto := "otro:intervinientes", conducta := "presentar_peritos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 315 (procedimental). -/
def a_315 : List Norma := [
  { articulo := "315", inciso := 1, modalidad := .obligacion, sujeto := "otro:perito", conducta := "cumplir_requisitos_del_informe",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 316 (procedimental). -/
def a_316 : List Norma := [
  { articulo := "316", inciso := 1, modalidad := .obligacion, sujeto := "juez", conducta := "admitir_peritos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 317 (deontico). -/
def a_317 : List Norma := [
  { articulo := "317", inciso := 1, modalidad := .prohibicion, sujeto := "otro:inhabilitados", conducta := "ser_perito",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 318 (deontico). -/
def a_318 : List Norma := [
  { articulo := "318", inciso := 1, modalidad := .prohibicion, sujeto := "otro:intervinientes", conducta := "inhabilitar_peritos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 319 (remision). -/
def a_319 : List Norma := [
  { articulo := "319", inciso := 1, modalidad := .otra, sujeto := "otro:perito", conducta := "declarar",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 320 (procedimental). -/
def a_320 : List Norma := [
  { articulo := "320", inciso := 1, modalidad := .permiso, sujeto := "juez", conducta := "dar_instrucciones_a_peritos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 321 (procedimental). -/
def a_321 : List Norma := [
  { articulo := "321", inciso := 1, modalidad := .permiso, sujeto := "ministerio_publico", conducta := "presentar_peritos_auxiliares",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 321-bis (deontico). -/
def a_321_bis : List Norma := [
  { articulo := "321-bis", inciso := 1, modalidad := .obligacion, sujeto := "ministerio_publico", conducta := "designar_perito_independiente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 322 (procedimental). -/
def a_322 : List Norma := [
  { articulo := "322", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "proteger_terceros",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 323 (deontico). -/
def a_323 : List Norma := [
  { articulo := "323", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "admitir_otros_medios_de_prueba",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 324 (remision). -/
def a_324 : List Norma := [
  { articulo := "324", inciso := 1, modalidad := .otra, sujeto := "tribunal", conducta := "probar_acciones_civiles",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 325 (procedimental). -/
def a_325 : List Norma := [
  { articulo := "325", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "abrir_juicio",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 326 (deontico). -/
def a_326 : List Norma := [
  { articulo := "326", inciso := 1, modalidad := .derecho, sujeto := "imputado", conducta := "declarar_en_juicio",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 327 (deontico). -/
def a_327 : List Norma := [
  { articulo := "327", inciso := 1, modalidad := .derecho, sujeto := "imputado", conducta := "comunicarse_con_defensor",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 328 (procedimental). -/
def a_328 : List Norma := [
  { articulo := "328", inciso := 1, modalidad := .permiso, sujeto := "otro:intervinientes", conducta := "ordenar_su_prueba",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 329 (procedimental). -/
def a_329 : List Norma := [
  { articulo := "329", inciso := 1, modalidad := .obligacion, sujeto := "otro:testigo", conducta := "declarar_personalmente",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 330 (deontico). -/
def a_330 : List Norma := [
  { articulo := "330", inciso := 1, modalidad := .prohibicion, sujeto := "otro:intervinientes", conducta := "formular_preguntas_sugestivas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 330-bis (procedimental). -/
def a_330_bis : List Norma := [
  { articulo := "330-bis", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "autorizar_preguntas_sugestivas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 331 (procedimental). -/
def a_331 : List Norma := [
  { articulo := "331", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "reproducir_declaraciones_anteriores",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 332 (procedimental). -/
def a_332 : List Norma := [
  { articulo := "332", inciso := 1, modalidad := .permiso, sujeto := "otro:intervinientes", conducta := "leer_para_apoyo_de_memoria",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 333 (procedimental). -/
def a_333 : List Norma := [
  { articulo := "333", inciso := 1, modalidad := .obligacion, sujeto := "otro:intervinientes", conducta := "leer_documentos",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 334 (deontico). -/
def a_334 : List Norma := [
  { articulo := "334", inciso := 1, modalidad := .prohibicion, sujeto := "otro:intervinientes", conducta := "leer_registros",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 335 (deontico). -/
def a_335 : List Norma := [
  { articulo := "335", inciso := 1, modalidad := .prohibicion, sujeto := "otro:intervinientes", conducta := "invocar_salidas_alternativas",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 336 (procedimental). -/
def a_336 : List Norma := [
  { articulo := "336", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "recibir_prueba_no_ofrecida",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 337 (procedimental). -/
def a_337 : List Norma := [
  { articulo := "337", inciso := 1, modalidad := .permiso, sujeto := "tribunal", conducta := "constituirse_fuera_de_la_sala",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 338 (procedimental). -/
def a_338 : List Norma := [
  { articulo := "338", inciso := 1, modalidad := .derecho, sujeto := "otro:intervinientes", conducta := "alegar",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 339 (procedimental). -/
def a_339 : List Norma := [
  { articulo := "339", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "deliberar",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 340 (deontico). -/
def a_340 : List Norma := [
  { articulo := "340", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "condenar_sin_conviccion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 341 (deontico). -/
def a_341 : List Norma := [
  { articulo := "341", inciso := 1, modalidad := .prohibicion, sujeto := "tribunal", conducta := "exceder_la_acusacion",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 342 (procedimental). -/
def a_342 : List Norma := [
  { articulo := "342", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "cumplir_requisitos_de_sentencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 343 (computable). -/
def a_343 : List Norma := [
  { articulo := "343", inciso := 1, modalidad := .plazo, sujeto := "tribunal", conducta := "decidir_absolucion_o_condena",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 344 (computable). -/
def a_344 : List Norma := [
  { articulo := "344", inciso := 1, modalidad := .plazo, sujeto := "tribunal", conducta := "redactar_sentencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 346 (procedimental). -/
def a_346 : List Norma := [
  { articulo := "346", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "comunicar_sentencia",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 347 (deontico). -/
def a_347 : List Norma := [
  { articulo := "347", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "alzar_cautelares",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 348 (computable). -/
def a_348 : List Norma := [
  { articulo := "348", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "fijar_pena_y_abono",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 348-bis (computable). -/
def a_348_bis : List Norma := [
  { articulo := "348-bis", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "decretar_comiso_de_ganancias",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 349 (deontico). -/
def a_349 : List Norma := [
  { articulo := "349", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "pronunciarse_sobre_demanda_civil",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 351 (computable). -/
def a_351 : List Norma := [
  { articulo := "351", inciso := 1, modalidad := .obligacion, sujeto := "tribunal", conducta := "penar_reiteracion",
    condiciones := [], excepciones := [], remiteA := [] }
]

def bloque0 : List Norma := a_166 ++ a_167 ++ a_168 ++ a_169 ++ a_170 ++ a_171 ++ a_172 ++ a_173 ++ a_174 ++ a_175 ++ a_176 ++ a_177 ++ a_178 ++ a_179 ++ a_180 ++ a_181 ++ a_182 ++ a_183 ++ a_184 ++ a_185 ++ a_186 ++ a_187 ++ a_187_bis ++ a_188 ++ a_189 ++ a_190 ++ a_191 ++ a_191_ter ++ a_192 ++ a_193 ++ a_194 ++ a_195 ++ a_196 ++ a_197 ++ a_198 ++ a_199 ++ a_199_bis ++ a_200 ++ a_201 ++ a_202
def bloque1 : List Norma := a_203 ++ a_204 ++ a_205 ++ a_206 ++ a_207 ++ a_208 ++ a_209 ++ a_210 ++ a_211 ++ a_212 ++ a_213 ++ a_214 ++ a_215 ++ a_216 ++ a_217 ++ a_218 ++ a_218_bis ++ a_218_ter ++ a_219 ++ a_220 ++ a_221 ++ a_222 ++ a_223 ++ a_224 ++ a_225 ++ a_225_bis ++ a_225_ter ++ a_225_quater ++ a_225_quinquies ++ a_226 ++ a_227 ++ a_228 ++ a_228_bis ++ a_228_bis_a ++ a_228_ter ++ a_228_quater ++ a_228_quinquies ++ a_228_sexies ++ a_228_septies ++ a_229
def bloque2 : List Norma := a_229_bis ++ a_230 ++ a_231 ++ a_232 ++ a_233 ++ a_234 ++ a_235 ++ a_236 ++ a_237 ++ a_238 ++ a_238_bis ++ a_238_ter ++ a_238_quater ++ a_239 ++ a_240 ++ a_241 ++ a_242 ++ a_243 ++ a_244 ++ a_245 ++ a_246 ++ a_247 ++ a_248 ++ a_249 ++ a_250 ++ a_251 ++ a_252 ++ a_253 ++ a_254 ++ a_255 ++ a_256 ++ a_257 ++ a_258 ++ a_259 ++ a_260 ++ a_261 ++ a_262 ++ a_263 ++ a_264 ++ a_265
def bloque3 : List Norma := a_266 ++ a_267 ++ a_268 ++ a_269 ++ a_270 ++ a_271 ++ a_272 ++ a_273 ++ a_274 ++ a_275 ++ a_276 ++ a_277 ++ a_278 ++ a_279 ++ a_280 ++ a_280_bis ++ a_281 ++ a_282 ++ a_283 ++ a_284 ++ a_285 ++ a_286 ++ a_287 ++ a_288 ++ a_289 ++ a_290 ++ a_291 ++ a_292 ++ a_293 ++ a_294 ++ a_295 ++ a_296 ++ a_297 ++ a_298 ++ a_299 ++ a_300 ++ a_301 ++ a_302 ++ a_303 ++ a_304
def bloque4 : List Norma := a_305 ++ a_306 ++ a_307 ++ a_308 ++ a_309 ++ a_310 ++ a_311 ++ a_312 ++ a_313 ++ a_314 ++ a_315 ++ a_316 ++ a_317 ++ a_318 ++ a_319 ++ a_320 ++ a_321 ++ a_321_bis ++ a_322 ++ a_323 ++ a_324 ++ a_325 ++ a_326 ++ a_327 ++ a_328 ++ a_329 ++ a_330 ++ a_330_bis ++ a_331 ++ a_332 ++ a_333 ++ a_334 ++ a_335 ++ a_336 ++ a_337 ++ a_338 ++ a_339 ++ a_340 ++ a_341 ++ a_342
def bloque5 : List Norma := a_343 ++ a_344 ++ a_346 ++ a_347 ++ a_348 ++ a_348_bis ++ a_349 ++ a_351

def normas : List Norma := bloque0 ++ bloque1 ++ bloque2 ++ bloque3 ++ bloque4 ++ bloque5

def articulos : List String := ["166", "167", "168", "169", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "180", "181", "182", "183", "184", "185", "186", "187", "187-bis", "188", "189", "190", "191", "191-ter", "192", "193", "194", "195", "196", "197", "198", "199", "199-bis", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "210", "211", "212", "213", "214", "215", "216", "217", "218", "218-bis", "218-ter", "219", "220", "221", "222", "223", "224", "225", "225-bis", "225-ter", "225-quater", "225-quinquies", "226", "227", "228", "228-bis", "228-bis-a", "228-ter", "228-quater", "228-quinquies", "228-sexies", "228-septies", "229", "229-bis", "230", "231", "232", "233", "234", "235", "236", "237", "238", "238-bis", "238-ter", "238-quater", "239", "240", "241", "242", "243", "244", "245", "246", "247", "248", "249", "250", "251", "252", "253", "254", "255", "256", "257", "258", "259", "260", "261", "262", "263", "264", "265", "266", "267", "268", "269", "270", "271", "272", "273", "274", "275", "276", "277", "278", "279", "280", "280-bis", "281", "282", "283", "284", "285", "286", "287", "288", "289", "290", "291", "292", "293", "294", "295", "296", "297", "298", "299", "300", "301", "302", "303", "304", "305", "306", "307", "308", "309", "310", "311", "312", "313", "314", "315", "316", "317", "318", "319", "320", "321", "321-bis", "322", "323", "324", "325", "326", "327", "328", "329", "330", "330-bis", "331", "332", "333", "334", "335", "336", "337", "338", "339", "340", "341", "342", "343", "344", "346", "347", "348", "348-bis", "349", "351"]

end LeyesChile.Estructura.CodigoProcesalPenal.Libro2
