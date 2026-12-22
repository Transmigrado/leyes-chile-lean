-- Archivo generado por scripts/estructura.py. No editar a mano.
import LeyesChile.Estructura.CodigoPenal.Libro1
import LeyesChile.Nucleo.Deontico

/-!
# Código Penal: lectura estructural (nivel 1)

Los teoremas de este archivo verifican, de forma independiente del script de
Python que los propone, la lista exacta de conflictos deónticos candidatos y
de remisiones a artículos inexistentes o derogados. Se prueban con
`native_decide` (evaluación compilada) por el tamaño de los datos.
-/

namespace LeyesChile.Estructura.CodigoPenal

open LeyesChile.Estructura

def normas : List Norma := Libro1.normas

def vigentes0 : List String := ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "24-bis", "24-ter", "25", "26", "27", "28", "29", "30", "31", "31-bis", "31-ter", "32", "32", "33", "34", "35", "36", "37", "38", "39", "39-bis", "39-ter", "39-quater", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "49-bis", "49-ter", "49-quater"]
def vigentes1 : List String := ["49-quinquies", "49-sexies", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66", "67", "68", "68-bis", "68-ter", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "78-bis", "79", "80", "81", "86", "87", "88", "89", "89-bis", "90", "91", "92", "93", "94", "94-bis", "95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106"]
def vigentes2 : List String := ["107", "108", "109", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "140", "141", "142", "142-bis", "143", "144", "145", "146", "147", "148", "149", "150", "150", "150", "150", "150", "150", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159"]
def vigentes3 : List String := ["160", "161", "161", "161-b", "161-c", "161-d", "162", "163", "164", "165", "166", "167", "168", "169", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "210", "211", "211-bis", "211-ter", "212", "213"]
def vigentes4 : List String := ["214", "220", "221", "222", "223", "224", "225", "226", "227", "228", "229", "230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "240", "240-bis", "241", "241-bis", "242", "243", "244", "245", "246", "246-bis", "247", "247-bis", "248", "248-bis", "249", "250", "250-bis", "251", "251-bis", "251-ter", "251-quater", "251-quinquies", "251-sexies", "251-septies", "252", "253", "254", "255", "256", "257", "258", "259", "260", "260-bis", "260-ter", "261", "262", "264", "266"]
def vigentes5 : List String := ["267", "268-bis", "268-ter", "268-quater", "268-quinquies", "268-sexies", "268-septies", "269", "269-bis", "269-ter", "270", "271", "272", "273", "274", "275", "276", "277", "278", "279", "280", "281", "282", "283", "284", "284-bis", "284-ter", "284-quater", "284-quinquies", "284-sexies", "285", "286", "287", "287-bis", "287-ter", "288", "288-bis", "288-ter", "289", "290", "290-bis", "291", "291-bis", "291-ter", "292", "293", "293-bis", "294", "294-bis", "294-ter", "295", "296", "297", "297", "298", "299", "300", "301", "302", "303"]
def vigentes6 : List String := ["304", "304-bis", "304-ter", "305", "306", "307", "308", "309", "310", "310-bis", "310-ter", "311", "311-bis", "311-ter", "311-quater", "311-quinquies", "311-sexies", "312", "313", "313", "313", "313", "313", "314", "315", "316", "317", "318-bis", "318-ter", "320", "322", "322-bis", "322-ter", "323", "324", "325", "326", "327", "328", "329", "330", "331", "332", "333", "334", "335", "336", "337", "338", "339", "340", "341", "342", "343", "344", "345", "346", "347", "348", "349"]
def vigentes7 : List String := ["350", "351", "352", "353", "354", "355", "356", "357", "361", "362", "363", "365-bis", "366", "366-bis", "366-ter", "366-quater", "367", "367-ter", "367-quater", "367-quinquies", "367-sexies", "367-septies", "367-octies", "368", "368-bis", "368-bis-a", "368-ter", "369", "369-bis-a", "369-ter", "369-quinquies", "370", "370-bis", "371", "372", "372-bis", "372-ter", "373", "374", "375", "382", "383", "384", "388", "389", "390", "390-bis", "390-ter", "390-quater", "390-quinquies", "390-sexies", "391", "391-bis", "392", "393", "393-bis", "394", "395", "396", "397"]
def vigentes8 : List String := ["398", "399", "400", "401", "401-bis", "402", "403", "403-bis", "403-ter", "403-quater", "403-quinquies", "403-sexies", "403-septies", "404", "405", "406", "407", "408", "409", "410", "411", "411-bis", "411-ter", "411-quater", "411-quinquies", "411-septies", "411-octies", "412", "413", "414", "415", "416", "417", "418", "419", "420", "421", "422", "423", "425", "426", "427", "428", "430", "431", "432", "433", "434", "436", "438", "439", "440", "442", "443", "443-bis", "444", "445", "446", "447", "447-bis"]
def vigentes9 : List String := ["448", "448-bis", "448-ter", "448-quater", "448-quinquies", "448-sexies", "448-septies", "448-octies", "449", "449-bis", "449-ter", "449-quater", "450", "450-bis", "451", "452", "453", "454", "455", "455-bis", "456", "456-bis", "456-bis-a", "457", "457-bis", "458", "458-bis", "459", "460", "460-bis", "461", "462", "462-bis", "463", "463-bis", "463-ter", "463-quater", "464", "464-bis", "464-ter", "464-quater", "465", "467", "468", "469", "470", "470-bis", "471", "472", "472-bis", "472-ter", "473", "474", "475", "476", "477", "478", "479", "480", "481"]
def vigentes10 : List String := ["482", "483", "483", "483", "484", "486", "487", "488", "489", "490", "491", "492", "493", "494", "494-bis", "494-ter", "495", "496", "497", "498", "499", "500", "501"]
def vigentes : List String := vigentes0 ++ vigentes1 ++ vigentes2 ++ vigentes3 ++ vigentes4 ++ vigentes5 ++ vigentes6 ++ vigentes7 ++ vigentes8 ++ vigentes9 ++ vigentes10

/-- Remisiones internas a artículos que no existen o no están vigentes. -/
theorem remisiones_rotas :
    remisionesRotas normas vigentes = [] := by
  native_decide

/-- Pares de condiciones mutuamente excluyentes (fuentes/codigo-penal/vocabulario.json). -/
def excluyentes : List (String × String) := []

def esperados : List (String × String × TipoConflicto) := []

/-- Conflictos deónticos candidatos: antinomias, especialidad y solapamientos. -/
theorem conflictos_candidatos : conflictos excluyentes normas = esperados := by
  native_decide

theorem total_normas : normas.length = 152 := by native_decide

end LeyesChile.Estructura.CodigoPenal
