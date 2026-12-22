-- Archivo generado por scripts/estructura.py. No editar a mano.
import LeyesChile.Estructura.CodigoTrabajo.Preliminar
import LeyesChile.Estructura.CodigoTrabajo.Libro1
import LeyesChile.Estructura.CodigoTrabajo.Libro2
import LeyesChile.Estructura.CodigoTrabajo.Libro3
import LeyesChile.Estructura.CodigoTrabajo.Libro4
import LeyesChile.Estructura.CodigoTrabajo.Libro5
import LeyesChile.Estructura.CodigoTrabajo.Transitorios
import LeyesChile.Nucleo.Deontico

/-!
# Código del Trabajo: lectura estructural (nivel 1)

Los teoremas de este archivo verifican, de forma independiente del script de
Python que los propone, la lista exacta de conflictos deónticos candidatos y
de remisiones a artículos inexistentes o derogados. Se prueban con
`native_decide` (evaluación compilada) por el tamaño de los datos.
-/

namespace LeyesChile.Estructura.CodigoTrabajo

open LeyesChile.Estructura

def normas : List Norma := Preliminar.normas ++ Libro1.normas ++ Libro2.normas ++ Libro3.normas ++ Libro4.normas ++ Libro5.normas ++ Transitorios.normas

def vigentes0 : List String := ["1", "2", "3", "4", "5", "6", "7", "8", "9", "9-bis", "10", "10-bis", "11", "12", "13", "14", "15", "15-bis", "16", "17", "18", "18-bis", "18-ter", "18-quater", "18-quinquies", "19", "20", "21", "22", "22-bis", "23", "23-bis", "24", "25", "25-bis", "25-ter", "26", "26-bis", "27", "28", "29", "30", "31", "32", "33", "34", "34-bis", "35", "35-bis", "35-ter", "36", "37", "38", "38-bis", "38-ter", "39", "40", "40-bis", "40-bis-a", "40-bis-b"]
def vigentes1 : List String := ["40-bis-c", "40-bis-d", "40-bis-e", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "54-bis", "55", "56", "57", "58", "59", "60", "61", "62", "62-bis", "63", "63-bis", "64", "65", "66", "66-bis", "66-ter", "66-quater", "66-quinquies", "67", "68", "69", "70", "71", "72", "73", "74", "75", "75-bis", "76", "76-bis", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88"]
def vigentes2 : List String := ["89", "90", "91", "92", "92-bis", "93", "94", "95", "95-bis", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "133-bis", "134", "135", "136", "137", "138", "139", "140", "141", "142", "143", "144", "145"]
def vigentes3 : List String := ["145-bis-a", "145-bis-b", "145-bis-c", "145-bis-d", "145-bis-e", "145-bis-f", "145-bis-g", "145-a", "145-b", "145-c", "145-d", "145-e", "145-f", "145-g", "145-h", "145-i", "145-j", "145-k", "146", "146-bis", "146-ter", "147", "148", "149", "150", "151", "151-bis", "152", "152-bis", "152-bis-a", "152-bis-b", "152-bis-c", "152-bis-d", "152-bis-e", "152-bis-f", "152-bis-g", "152-bis-h", "152-bis-i", "152-bis-j", "152-bis-k", "152-bis-l", "152-ter", "152-ter-a", "152-ter-b", "152-ter-c", "152-ter-d", "152-ter-e", "152-ter-f", "152-ter-g", "152-ter-h", "152-ter-i", "152-ter-j", "152-ter-k", "152-ter-l", "152-ter-m", "152-quater", "152-quater-a", "152-quater-b", "152-quater-c", "152-quater-d"]
def vigentes4 : List String := ["152-quater-e", "152-quater-f", "152-quater-g", "152-quater-h", "152-quater-i", "152-quater-j", "152-quater-k", "152-quater-l", "152-quater-m", "152-quater-n", "152-quater-ñ", "152-quater-o", "152-quater-o-bis", "152-quater-o-ter", "152-quater-p", "152-quater-q", "152-quater-r", "152-quater-s", "152-quater-t", "152-quater-u", "152-quater-v", "152-quater-w", "152-quater-x", "152-quater-y", "152-quater-z", "152-quinquies-a", "152-quinquies-b", "152-quinquies-c", "152-quinquies-d", "152-quinquies-e", "152-quinquies-f", "152-quinquies-g", "152-quinquies-h", "152-quinquies-i", "153", "154", "154-bis", "154-ter", "155", "156", "157", "157-bis", "157-ter", "157-quater", "157-quinquies", "157-sexies", "157-septies", "158", "159", "160", "161", "161-bis", "162", "163", "163-bis", "164", "165", "166", "167", "168"]
def vigentes5 : List String := ["169", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "180", "181", "182", "183", "183-bis", "183-a", "183-b", "183-c", "183-d", "183-e", "183-f", "183-g", "183-h", "183-i", "183-j", "183-k", "183-l", "183-m", "183-n", "183-ñ", "183-o", "183-p", "183-q", "183-r", "183-s", "183-t", "183-u", "183-v", "183-w", "183-x", "183-y", "183-z", "183-aa", "183-ab", "183-ac", "183-ad", "183-ae", "184", "184-bis", "185", "186", "187", "188", "189", "190", "191", "192", "193", "194"]
def vigentes6 : List String := ["195", "196", "197", "197-bis", "198", "199", "199-bis", "200", "201", "202", "203", "205", "206", "206-bis", "207", "207-bis", "207-ter", "208", "209", "210", "211", "211-a", "211-b", "211-b-bis", "211-c", "211-d", "211-e", "211-f", "211-g", "211-h", "211-i", "211-j", "212", "213", "214", "215", "216", "217", "218", "219", "220", "221", "222", "223", "224", "225", "226", "227", "228", "229", "230", "231", "232", "233", "233-bis", "234", "235", "236", "237", "238"]
def vigentes7 : List String := ["239", "243", "244", "246", "247", "249", "250", "251", "252", "255", "256", "257", "258", "259", "260", "261", "262", "263", "266", "267", "268", "269", "270", "272", "273", "274", "276", "277", "278", "279", "280", "281", "282", "283", "284", "286", "287", "288", "289", "290", "291", "292", "293", "294", "294-bis", "295", "296", "297", "298", "303", "304", "305", "306", "307", "308", "309", "310", "311", "312", "313"]
def vigentes8 : List String := ["314", "315", "316", "317", "318", "319", "320", "321", "322", "323", "324", "325", "326", "327", "328", "329", "330", "331", "332", "333", "334", "335", "336", "337", "338", "339", "340", "341", "342", "343", "344", "345", "346", "347", "348", "349", "350", "351", "352", "353", "354", "355", "356", "357", "358", "359", "360", "361", "362", "363", "364", "365", "366", "367", "368", "369", "370", "371", "372", "373"]
def vigentes9 : List String := ["374", "376", "377", "377-bis", "378", "379", "380", "381", "382", "383", "384", "385", "386", "387", "388", "389", "390", "391", "392", "393", "394", "395", "396", "397", "398", "399", "400", "401", "402", "403", "404", "405", "406", "407", "408", "409", "410", "411", "415", "416", "417", "418", "419", "420", "421", "422", "423", "424", "425", "426", "427", "427-bis", "428", "429", "430", "431", "432", "433", "434", "435"]
def vigentes10 : List String := ["436", "437", "438", "439", "439-bis", "440", "441", "442", "443", "444", "445", "446", "447", "448", "449", "450", "451", "452", "453", "454", "455", "456", "457", "458", "459", "460", "461", "462", "463", "464", "465", "466", "467", "468", "469", "470", "471", "472", "473", "474", "475", "476", "477", "478", "479", "480", "481", "482", "483", "483-a", "483-b", "483-c", "484", "485", "486", "487", "488", "489", "489-bis", "490"]
def vigentes11 : List String := ["491", "492", "493", "494", "495", "496", "497", "498", "499", "500", "501", "502", "503", "504", "505", "505-bis", "505-a", "506", "506-bis", "506-ter", "506-quater", "507", "508", "509", "510", "511", "512", "513", "514", "515", "516", "517", "518", "519", "t1", "t2", "t3", "t4", "t5", "t6", "t7", "t8", "t9", "t10", "t11", "t12", "t13", "t14", "t15", "t16", "t17", "t18", "t19", "t20", "t21", "t22", "t23"]
def vigentes : List String := vigentes0 ++ vigentes1 ++ vigentes2 ++ vigentes3 ++ vigentes4 ++ vigentes5 ++ vigentes6 ++ vigentes7 ++ vigentes8 ++ vigentes9 ++ vigentes10 ++ vigentes11

/-- Remisiones internas a artículos que no existen o no están vigentes. -/
theorem remisiones_rotas :
    remisionesRotas normas vigentes = [("94", "64-bis"), ("145-h", "64-bis"), ("199-bis", "375")] := by
  native_decide

/-- Pares de condiciones mutuamente excluyentes (fuentes/codigo-trabajo/vocabulario.json). -/
def excluyentes : List (String × String) := [("menor_de_15_anios", "adolescente_15_a_17_anios"), ("empresa_exceptuada_descanso_dominical", "empresa_no_exceptuada_descanso_dominical"), ("puertas_adentro", "puertas_afuera"), ("puerto_base", "puerto_secundario"), ("contratos_obra_sucesivos_sobre_un_anio", "contratos_obra_no_superan_un_anio")]

def esperados0 : List (String × String × TipoConflicto) := [
    ("9", "161", TipoConflicto.solapamiento),
    ("9", "161-bis", TipoConflicto.solapamiento),
    ("9", "174", TipoConflicto.solapamiento),
    ("9", "201", TipoConflicto.solapamiento),
    ("9", "215", TipoConflicto.solapamiento),
    ("9", "289", TipoConflicto.solapamiento),
    ("13", "15", TipoConflicto.solapamiento),
    ("13", "18-quinquies", TipoConflicto.solapamiento),
    ("13", "14", TipoConflicto.solapamiento),
    ("14", "15", TipoConflicto.solapamiento),
    ("14", "18-quinquies", TipoConflicto.solapamiento),
    ("14", "24", TipoConflicto.solapamiento),
    ("14", "29", TipoConflicto.solapamiento),
    ("14", "137", TipoConflicto.solapamiento),
    ("14", "24", TipoConflicto.solapamiento),
    ("14", "29", TipoConflicto.solapamiento),
    ("14", "137", TipoConflicto.solapamiento),
    ("22", "24", TipoConflicto.especialidad),
    ("22", "29", TipoConflicto.especialidad),
    ("22", "137", TipoConflicto.especialidad),
    ("22-bis", "24", TipoConflicto.solapamiento),
    ("22-bis", "29", TipoConflicto.solapamiento),
    ("22-bis", "137", TipoConflicto.solapamiento),
    ("23", "23", TipoConflicto.solapamiento),
    ("23", "23", TipoConflicto.solapamiento),
    ("24", "24", TipoConflicto.solapamiento),
    ("24", "25", TipoConflicto.solapamiento),
    ("24", "25-bis", TipoConflicto.solapamiento),
    ("24", "25-ter", TipoConflicto.solapamiento),
    ("24", "26", TipoConflicto.solapamiento),
    ("24", "28", TipoConflicto.solapamiento),
    ("24", "31", TipoConflicto.solapamiento),
    ("24", "40-bis-a", TipoConflicto.solapamiento),
    ("24", "88", TipoConflicto.solapamiento),
    ("24", "137", TipoConflicto.solapamiento),
    ("24", "145-c", TipoConflicto.solapamiento),
    ("24", "149", TipoConflicto.solapamiento),
    ("24", "149", TipoConflicto.solapamiento),
    ("24", "152-bis", TipoConflicto.solapamiento),
    ("24", "152-ter-d", TipoConflicto.solapamiento)]
def esperados1 : List (String × String × TipoConflicto) := [
    ("24", "152-ter-d", TipoConflicto.solapamiento),
    ("24", "152-ter-d", TipoConflicto.solapamiento),
    ("24", "31", TipoConflicto.solapamiento),
    ("24", "32", TipoConflicto.solapamiento),
    ("24", "40-bis-a", TipoConflicto.solapamiento),
    ("24", "106", TipoConflicto.solapamiento),
    ("24", "149", TipoConflicto.solapamiento),
    ("24", "29", TipoConflicto.solapamiento),
    ("24", "137", TipoConflicto.solapamiento),
    ("25", "29", TipoConflicto.solapamiento),
    ("25", "137", TipoConflicto.solapamiento),
    ("25-bis", "29", TipoConflicto.solapamiento),
    ("25-bis", "137", TipoConflicto.solapamiento),
    ("25-ter", "29", TipoConflicto.solapamiento),
    ("25-ter", "137", TipoConflicto.solapamiento),
    ("26", "29", TipoConflicto.solapamiento),
    ("26", "137", TipoConflicto.solapamiento),
    ("28", "149", TipoConflicto.solapamiento),
    ("28", "29", TipoConflicto.solapamiento),
    ("28", "137", TipoConflicto.solapamiento),
    ("29", "31", TipoConflicto.solapamiento),
    ("29", "40-bis-a", TipoConflicto.solapamiento),
    ("29", "88", TipoConflicto.solapamiento),
    ("29", "137", TipoConflicto.solapamiento),
    ("29", "145-c", TipoConflicto.solapamiento),
    ("29", "149", TipoConflicto.solapamiento),
    ("29", "149", TipoConflicto.solapamiento),
    ("29", "152-bis", TipoConflicto.solapamiento),
    ("29", "152-ter-d", TipoConflicto.solapamiento),
    ("29", "152-ter-d", TipoConflicto.solapamiento),
    ("29", "152-ter-d", TipoConflicto.solapamiento),
    ("31", "152-ter-j", TipoConflicto.solapamiento),
    ("31", "137", TipoConflicto.solapamiento),
    ("32", "152-ter-j", TipoConflicto.solapamiento),
    ("34-bis", "34-bis", TipoConflicto.solapamiento),
    ("34-bis", "34-bis", TipoConflicto.solapamiento),
    ("40-bis-a", "152-ter-j", TipoConflicto.solapamiento),
    ("40-bis-a", "137", TipoConflicto.solapamiento),
    ("44", "44", TipoConflicto.especialidad),
    ("44", "81", TipoConflicto.solapamiento)]
def esperados2 : List (String × String × TipoConflicto) := [
    ("57", "57", TipoConflicto.especialidad),
    ("58", "58", TipoConflicto.solapamiento),
    ("58", "58", TipoConflicto.solapamiento),
    ("58", "58", TipoConflicto.solapamiento),
    ("58", "58", TipoConflicto.solapamiento),
    ("58", "58", TipoConflicto.solapamiento),
    ("58", "58", TipoConflicto.solapamiento),
    ("58", "58", TipoConflicto.solapamiento),
    ("58", "58", TipoConflicto.solapamiento),
    ("58", "58", TipoConflicto.solapamiento),
    ("58", "58", TipoConflicto.solapamiento),
    ("58", "58", TipoConflicto.solapamiento),
    ("58", "58", TipoConflicto.solapamiento),
    ("58", "199-bis", TipoConflicto.solapamiento),
    ("58", "t4", TipoConflicto.solapamiento),
    ("58", "199-bis", TipoConflicto.solapamiento),
    ("58", "t4", TipoConflicto.solapamiento),
    ("58", "199-bis", TipoConflicto.solapamiento),
    ("58", "t4", TipoConflicto.solapamiento),
    ("58", "199-bis", TipoConflicto.solapamiento),
    ("58", "t4", TipoConflicto.solapamiento),
    ("88", "137", TipoConflicto.solapamiento),
    ("91", "91", TipoConflicto.solapamiento),
    ("106", "152-ter-j", TipoConflicto.solapamiento),
    ("137", "137", TipoConflicto.solapamiento),
    ("137", "145-c", TipoConflicto.solapamiento),
    ("137", "149", TipoConflicto.solapamiento),
    ("137", "149", TipoConflicto.solapamiento),
    ("137", "152-bis", TipoConflicto.solapamiento),
    ("137", "152-ter-d", TipoConflicto.solapamiento),
    ("137", "152-ter-d", TipoConflicto.solapamiento),
    ("137", "152-ter-d", TipoConflicto.solapamiento),
    ("140", "161", TipoConflicto.solapamiento),
    ("140", "161-bis", TipoConflicto.solapamiento),
    ("140", "174", TipoConflicto.solapamiento),
    ("140", "201", TipoConflicto.solapamiento),
    ("140", "215", TipoConflicto.solapamiento),
    ("140", "289", TipoConflicto.solapamiento),
    ("149", "152-ter-j", TipoConflicto.solapamiento),
    ("160", "161", TipoConflicto.solapamiento)]
def esperados3 : List (String × String × TipoConflicto) := [
    ("160", "161-bis", TipoConflicto.solapamiento),
    ("160", "174", TipoConflicto.solapamiento),
    ("160", "201", TipoConflicto.solapamiento),
    ("160", "215", TipoConflicto.solapamiento),
    ("160", "289", TipoConflicto.solapamiento),
    ("160", "161", TipoConflicto.solapamiento),
    ("160", "161-bis", TipoConflicto.solapamiento),
    ("160", "174", TipoConflicto.solapamiento),
    ("160", "201", TipoConflicto.solapamiento),
    ("160", "215", TipoConflicto.solapamiento),
    ("160", "289", TipoConflicto.solapamiento),
    ("160", "161", TipoConflicto.solapamiento),
    ("160", "161-bis", TipoConflicto.solapamiento),
    ("160", "174", TipoConflicto.solapamiento),
    ("160", "201", TipoConflicto.solapamiento),
    ("160", "215", TipoConflicto.solapamiento),
    ("160", "289", TipoConflicto.solapamiento),
    ("160", "161", TipoConflicto.solapamiento),
    ("160", "161-bis", TipoConflicto.solapamiento),
    ("160", "174", TipoConflicto.solapamiento),
    ("160", "201", TipoConflicto.solapamiento),
    ("160", "215", TipoConflicto.solapamiento),
    ("160", "289", TipoConflicto.solapamiento),
    ("160", "161", TipoConflicto.solapamiento),
    ("160", "161-bis", TipoConflicto.solapamiento),
    ("160", "174", TipoConflicto.solapamiento),
    ("160", "201", TipoConflicto.solapamiento),
    ("160", "215", TipoConflicto.solapamiento),
    ("160", "289", TipoConflicto.solapamiento),
    ("160", "161", TipoConflicto.solapamiento),
    ("160", "161-bis", TipoConflicto.solapamiento),
    ("160", "174", TipoConflicto.solapamiento),
    ("160", "201", TipoConflicto.solapamiento),
    ("160", "215", TipoConflicto.solapamiento),
    ("160", "289", TipoConflicto.solapamiento),
    ("160", "161", TipoConflicto.solapamiento),
    ("160", "161-bis", TipoConflicto.solapamiento),
    ("160", "174", TipoConflicto.solapamiento),
    ("160", "201", TipoConflicto.solapamiento),
    ("160", "215", TipoConflicto.solapamiento)]
def esperados4 : List (String × String × TipoConflicto) := [
    ("160", "289", TipoConflicto.solapamiento),
    ("160", "161", TipoConflicto.solapamiento),
    ("160", "161-bis", TipoConflicto.solapamiento),
    ("160", "174", TipoConflicto.solapamiento),
    ("160", "201", TipoConflicto.solapamiento),
    ("160", "215", TipoConflicto.solapamiento),
    ("160", "289", TipoConflicto.solapamiento),
    ("160", "161", TipoConflicto.solapamiento),
    ("160", "161-bis", TipoConflicto.solapamiento),
    ("160", "174", TipoConflicto.solapamiento),
    ("160", "201", TipoConflicto.solapamiento),
    ("160", "215", TipoConflicto.solapamiento),
    ("160", "289", TipoConflicto.solapamiento),
    ("160", "161", TipoConflicto.solapamiento),
    ("160", "161-bis", TipoConflicto.solapamiento),
    ("160", "174", TipoConflicto.solapamiento),
    ("160", "201", TipoConflicto.solapamiento),
    ("160", "215", TipoConflicto.solapamiento),
    ("160", "289", TipoConflicto.solapamiento),
    ("160", "161", TipoConflicto.solapamiento),
    ("160", "161-bis", TipoConflicto.solapamiento),
    ("160", "174", TipoConflicto.solapamiento),
    ("160", "201", TipoConflicto.solapamiento),
    ("160", "215", TipoConflicto.solapamiento),
    ("160", "289", TipoConflicto.solapamiento),
    ("160", "161", TipoConflicto.solapamiento),
    ("160", "161-bis", TipoConflicto.solapamiento),
    ("160", "174", TipoConflicto.solapamiento),
    ("160", "201", TipoConflicto.solapamiento),
    ("160", "215", TipoConflicto.solapamiento),
    ("160", "289", TipoConflicto.solapamiento),
    ("161", "161", TipoConflicto.solapamiento),
    ("161", "161-bis", TipoConflicto.solapamiento),
    ("161", "174", TipoConflicto.solapamiento),
    ("161", "201", TipoConflicto.solapamiento),
    ("161", "215", TipoConflicto.solapamiento),
    ("161", "289", TipoConflicto.solapamiento),
    ("161", "161", TipoConflicto.solapamiento),
    ("161", "161-bis", TipoConflicto.solapamiento),
    ("161", "174", TipoConflicto.solapamiento)]
def esperados5 : List (String × String × TipoConflicto) := [
    ("161", "201", TipoConflicto.solapamiento),
    ("161", "215", TipoConflicto.solapamiento),
    ("161", "289", TipoConflicto.solapamiento),
    ("161", "211-e", TipoConflicto.solapamiento),
    ("161-bis", "211-e", TipoConflicto.solapamiento),
    ("174", "211-e", TipoConflicto.solapamiento),
    ("177", "177", TipoConflicto.especialidad),
    ("183-ñ", "183-p", TipoConflicto.solapamiento),
    ("183-ñ", "183-p", TipoConflicto.solapamiento),
    ("183-ñ", "183-p", TipoConflicto.solapamiento),
    ("183-ñ", "183-p", TipoConflicto.solapamiento),
    ("183-ñ", "183-p", TipoConflicto.solapamiento),
    ("183-ñ", "183-p", TipoConflicto.solapamiento),
    ("183-ñ", "183-p", TipoConflicto.solapamiento),
    ("183-ñ", "183-p", TipoConflicto.solapamiento),
    ("183-ñ", "183-p", TipoConflicto.solapamiento),
    ("183-ñ", "183-p", TipoConflicto.solapamiento),
    ("183-ñ", "183-p", TipoConflicto.solapamiento),
    ("183-ñ", "183-p", TipoConflicto.solapamiento),
    ("183-ñ", "183-p", TipoConflicto.solapamiento),
    ("183-ñ", "183-p", TipoConflicto.solapamiento),
    ("183-ñ", "183-p", TipoConflicto.solapamiento),
    ("183-ñ", "183-p", TipoConflicto.solapamiento),
    ("183-ñ", "183-p", TipoConflicto.solapamiento),
    ("183-ñ", "183-p", TipoConflicto.solapamiento),
    ("201", "211-e", TipoConflicto.solapamiento),
    ("211-e", "215", TipoConflicto.solapamiento),
    ("211-e", "289", TipoConflicto.solapamiento),
    ("214", "214", TipoConflicto.solapamiento),
    ("239", "255", TipoConflicto.solapamiento),
    ("304", "304", TipoConflicto.especialidad),
    ("304", "304", TipoConflicto.especialidad),
    ("305", "364", TipoConflicto.solapamiento),
    ("305", "364", TipoConflicto.solapamiento),
    ("328", "360", TipoConflicto.especialidad),
    ("332", "360", TipoConflicto.solapamiento),
    ("339", "339", TipoConflicto.especialidad),
    ("345", "362", TipoConflicto.especialidad),
    ("453", "472", TipoConflicto.solapamiento),
    ("472", "476", TipoConflicto.especialidad)]
def esperados6 : List (String × String × TipoConflicto) := [
    ("507", "507", TipoConflicto.especialidad)]
def esperados : List (String × String × TipoConflicto) := esperados0 ++ esperados1 ++ esperados2 ++ esperados3 ++ esperados4 ++ esperados5 ++ esperados6

/-- Conflictos deónticos candidatos: antinomias, especialidad y solapamientos. -/
theorem conflictos_candidatos : conflictos excluyentes normas = esperados := by
  native_decide

theorem total_normas : normas.length = 2242 := by native_decide

end LeyesChile.Estructura.CodigoTrabajo
