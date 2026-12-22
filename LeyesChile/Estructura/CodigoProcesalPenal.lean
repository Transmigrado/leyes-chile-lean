-- Archivo generado por scripts/estructura.py. No editar a mano.
import LeyesChile.Estructura.CodigoProcesalPenal.Libro1
import LeyesChile.Estructura.CodigoProcesalPenal.Libro2
import LeyesChile.Estructura.CodigoProcesalPenal.Libro3
import LeyesChile.Estructura.CodigoProcesalPenal.Libro4
import LeyesChile.Estructura.CodigoProcesalPenal.Transitorios
import LeyesChile.Nucleo.Deontico

/-!
# Código Procesal Penal: lectura estructural (nivel 1)

Los teoremas de este archivo verifican, de forma independiente del script de
Python que los propone, la lista exacta de conflictos deónticos candidatos y
de remisiones a artículos inexistentes o derogados. Se prueban con
`native_decide` (evaluación compilada) por el tamaño de los datos.
-/

namespace LeyesChile.Estructura.CodigoProcesalPenal

open LeyesChile.Estructura

def normas : List Norma := Libro1.normas ++ Libro2.normas ++ Libro3.normas ++ Libro4.normas ++ Transitorios.normas

def vigentes0 : List String := ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "20-bis", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60"]
def vigentes1 : List String := ["61", "62", "63", "64", "65", "66", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "76-bis", "77", "78", "78-bis", "78-ter", "79", "80", "81", "82", "83", "84", "85", "86", "87", "87-bis", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103", "103-bis", "104", "105", "106", "107", "108", "109", "109-bis", "109-ter", "110", "110-bis", "111", "112"]
def vigentes2 : List String := ["113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "124-bis", "125", "126", "127", "127-bis", "128", "129", "130", "131", "132", "132-bis", "133", "134", "135", "136", "137", "138", "139", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "150", "151", "152", "153", "154", "155", "156", "156-bis", "157", "157-bis", "157-ter", "158", "159", "160", "161", "162", "163", "164", "165", "166"]
def vigentes3 : List String := ["167", "168", "169", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "180", "181", "182", "183", "184", "185", "186", "187", "187-bis", "188", "189", "190", "191", "191-ter", "192", "193", "194", "195", "196", "197", "198", "199", "199-bis", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "210", "211", "212", "213", "214", "215", "216", "217", "218", "218-bis", "218-ter", "219", "220", "221"]
def vigentes4 : List String := ["222", "223", "224", "225", "225-bis", "225-ter", "225-quater", "225-quinquies", "226", "226", "226", "226", "226", "226", "226", "226", "226", "226", "226", "226", "226", "226", "226", "226", "226", "226", "226", "226", "226", "226", "226", "226", "226", "226", "226", "227", "228", "228-bis", "228-bis-a", "228-ter", "228-quater", "228-quinquies", "228-sexies", "228-septies", "229", "229-bis", "230", "231", "232", "233", "234", "235", "236", "237", "238", "238-bis", "238-ter", "238-quater", "239", "240"]
def vigentes5 : List String := ["241", "242", "243", "244", "245", "246", "247", "248", "249", "250", "251", "252", "253", "254", "255", "256", "257", "258", "259", "260", "261", "262", "263", "264", "265", "266", "267", "268", "269", "270", "271", "272", "273", "274", "275", "276", "277", "278", "279", "280", "280-bis", "281", "282", "283", "284", "285", "286", "287", "288", "289", "290", "291", "292", "293", "294", "295", "296", "297", "298", "299"]
def vigentes6 : List String := ["300", "301", "302", "303", "304", "305", "306", "307", "308", "309", "310", "311", "312", "313", "314", "315", "316", "317", "318", "319", "320", "321", "321-bis", "322", "323", "324", "325", "326", "327", "328", "329", "330", "330-bis", "331", "332", "333", "334", "335", "336", "337", "338", "339", "340", "341", "342", "343", "344", "346", "347", "348", "348-bis", "349", "351", "352", "353", "354", "355", "356", "357", "358"]
def vigentes7 : List String := ["359", "360", "361", "362", "363", "364", "365", "366", "367", "368", "369", "370", "371", "372", "373", "374", "375", "376", "377", "378", "379", "380", "381", "382", "383", "384", "385", "386", "387", "388", "389", "390", "391", "392", "393", "393-bis", "394", "395", "395-bis", "396", "397", "398", "399", "400", "401", "402", "403", "404", "405", "406", "407", "408", "409", "410", "411", "411-bis", "412", "413", "414", "415"]
def vigentes8 : List String := ["415-bis", "415-ter", "415-quater", "415-quinquies", "415-sexies", "415-septies", "415-octies", "415-nonies", "416", "417", "418", "419", "420", "421", "422", "423", "424", "425", "426", "427", "428", "429", "430", "431", "432", "433", "434", "435", "436", "437", "438", "439", "440", "441", "442", "443", "444", "445", "446", "447", "448", "449", "450", "451", "452", "453", "454", "455", "456", "457", "458", "459", "460", "461", "462", "463", "464", "465", "466", "467"]
def vigentes9 : List String := ["468", "468-bis", "469", "470", "471", "472", "473", "474", "475", "476", "477", "478", "479", "480", "481", "482", "483", "484", "485", "t1"]
def vigentes : List String := vigentes0 ++ vigentes1 ++ vigentes2 ++ vigentes3 ++ vigentes4 ++ vigentes5 ++ vigentes6 ++ vigentes7 ++ vigentes8 ++ vigentes9

/-- Remisiones internas a artículos que no existen o no están vigentes. -/
theorem remisiones_rotas :
    remisionesRotas normas vigentes = [] := by
  native_decide

/-- Pares de condiciones mutuamente excluyentes (fuentes/codigo-procesal-penal/vocabulario.json). -/
def excluyentes : List (String × String) := [("resolucion_de_tribunal_oral", "resolucion_de_juez_de_garantia"), ("resolucion_de_tribunal_oral", "resolucion_de_corte_de_apelaciones"), ("resolucion_de_tribunal_oral", "resolucion_de_ministro_de_corte_suprema"), ("resolucion_de_juez_de_garantia", "resolucion_de_corte_de_apelaciones"), ("resolucion_de_juez_de_garantia", "resolucion_de_ministro_de_corte_suprema"), ("resolucion_de_corte_de_apelaciones", "resolucion_de_ministro_de_corte_suprema")]

def esperados0 : List (String × String × TipoConflicto) := [
    ("139", "141", TipoConflicto.especialidad),
    ("140", "141", TipoConflicto.solapamiento)]
def esperados : List (String × String × TipoConflicto) := esperados0

/-- Conflictos deónticos candidatos: antinomias, especialidad y solapamientos. -/
theorem conflictos_candidatos : conflictos excluyentes normas = esperados := by
  native_decide

theorem total_normas : normas.length = 534 := by native_decide

end LeyesChile.Estructura.CodigoProcesalPenal
