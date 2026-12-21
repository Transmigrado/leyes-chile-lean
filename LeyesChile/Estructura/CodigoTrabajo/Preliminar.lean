-- Archivo generado por scripts/estructura.py a partir de
-- fuentes/codigo-trabajo/estructura/preliminar.json. No editar a mano.
import LeyesChile.Nucleo.Deontico

namespace LeyesChile.Estructura.CodigoTrabajo.Preliminar

open LeyesChile.Estructura

/-- Art. 1 (definicion). -/
def a_1 : List Norma := [
  { articulo := "1", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "regirse_por_codigo_del_trabajo",
    condiciones := ["relacion_laboral"], excepciones := [], remiteA := [] },
  { articulo := "1", inciso := 2, modalidad := .definicion, sujeto := "estado", conducta := "regirse_por_codigo_del_trabajo",
    condiciones := ["funcionario_publico_con_estatuto_especial"], excepciones := [], remiteA := [] },
  { articulo := "1", inciso := 3, modalidad := .definicion, sujeto := "estado", conducta := "aplicar_codigo_supletoriamente",
    condiciones := ["funcionario_publico_con_estatuto_especial", "materia_no_regulada_en_estatuto"], excepciones := [], remiteA := [] },
  { articulo := "1", inciso := 4, modalidad := .definicion, sujeto := "partes", conducta := "regirse_por_codigo_del_trabajo",
    condiciones := ["trabajador_notaria_archivo_conservador"], excepciones := [], remiteA := [] }
]

/-- Art. 2 (deontico). -/
def a_2 : List Norma := [
  { articulo := "2", inciso := 1, modalidad := .derecho, sujeto := "trabajador", conducta := "contratar_libremente",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "2", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "ejercer_acoso_sexual",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "2", inciso := 2, modalidad := .prohibicion, sujeto := "empleador", conducta := "ejercer_acoso_laboral",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "2", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "prevenir_violencia_de_terceros",
    condiciones := [], excepciones := [], remiteA := ["211-a"] },
  { articulo := "2", inciso := 4, modalidad := .prohibicion, sujeto := "empleador", conducta := "discriminar_trabajador",
    condiciones := [], excepciones := ["distincion_basada_en_calificacion_exigida"], remiteA := [] },
  { articulo := "2", inciso := 6, modalidad := .prohibicion, sujeto := "empleador", conducta := "condicionar_contratacion_a_ausencia_de_deudas",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "2", inciso := 8, modalidad := .obligacion, sujeto := "estado", conducta := "velar_cumplimiento_normas_laborales",
    condiciones := [], excepciones := [], remiteA := [] }
]

/-- Art. 3 (definicion). -/
def a_3 : List Norma := [
  { articulo := "3", inciso := 1, modalidad := .definicion, sujeto := "empleador", conducta := "definir_empleador",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "3", inciso := 3, modalidad := .definicion, sujeto := "empleador", conducta := "definir_empresa",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "3", inciso := 4, modalidad := .presuncion, sujeto := "empleador", conducta := "considerar_unico_empleador",
    condiciones := ["direccion_laboral_comun"], excepciones := [], remiteA := ["507"] }
]

/-- Art. 4 (deontico). -/
def a_4 : List Norma := [
  { articulo := "4", inciso := 1, modalidad := .presuncion, sujeto := "empleador", conducta := "ser_representado_por_gerente",
    condiciones := [], excepciones := [], remiteA := [] },
  { articulo := "4", inciso := 2, modalidad := .obligacion, sujeto := "empleador", conducta := "mantener_derechos_tras_cambio_de_dominio",
    condiciones := ["cambio_de_dominio_de_empresa"], excepciones := [], remiteA := [] },
  { articulo := "4", inciso := 3, modalidad := .obligacion, sujeto := "empleador", conducta := "mantener_derechos_tras_cambio_de_dominio",
    condiciones := ["cambio_titular_notaria"], excepciones := [], remiteA := ["1"] }
]

/-- Art. 5 (deontico). -/
def a_5 : List Norma := [
  { articulo := "5", inciso := 1, modalidad := .prohibicion, sujeto := "empleador", conducta := "afectar_garantias_constitucionales",
    condiciones := [], excepciones := [], remiteA := ["constitucion:19"] },
  { articulo := "5", inciso := 2, modalidad := .nulidad, sujeto := "trabajador", conducta := "renunciar_derechos_laborales",
    condiciones := ["contrato_vigente"], excepciones := [], remiteA := [] },
  { articulo := "5", inciso := 3, modalidad := .permiso, sujeto := "partes", conducta := "modificar_contrato",
    condiciones := ["mutuo_consentimiento", "materia_de_libre_convencion"], excepciones := [], remiteA := [] }
]

/-- Art. 6 (definicion). -/
def a_6 : List Norma := [
  { articulo := "6", inciso := 1, modalidad := .definicion, sujeto := "partes", conducta := "definir_contrato_individual_y_colectivo",
    condiciones := [], excepciones := [], remiteA := [] }
]

def bloque0 : List Norma := a_1 ++ a_2 ++ a_3 ++ a_4 ++ a_5 ++ a_6

def normas : List Norma := bloque0

def articulos : List String := ["1", "2", "3", "4", "5", "6"]

end LeyesChile.Estructura.CodigoTrabajo.Preliminar
