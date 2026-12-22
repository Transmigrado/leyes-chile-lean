# Hallazgos

Registro de ambigüedades, lagunas y antinomias que aparecen al formalizar.
Cada entrada indica el artículo, el problema, las lecturas posibles y dónde
está en el código.

## CT art. 67 — "más de un año de servicio"

- **Tipo:** ambigüedad.
- **Problema:** con exactamente 12 meses de servicio, ¿hay derecho a feriado?
  "Más de un año" admite leerse como `> 12 meses` o como "cumplido el año".
- **En el código:** `diasFeriado` recibe `umbralMeses`; los dos `example` finales
  de los ejemplos muestran que el resultado cambia (0 vs 15 días).
- **Pendiente:** contrastar con dictámenes de la Dirección del Trabajo.

## CT art. 68 — "tres nuevos años trabajados"

- **Tipo:** ambigüedad sin efecto.
- **Problema:** no precisa si los nuevos años deben ser con el empleador actual.
- **Resultado:** con el tope de 10 años anteriores, ambas lecturas dan el mismo
  número de días (`anteriores_sobre_tope`).

## CT art. 159 n°4 — duración máxima del plazo fijo

- **Tipo:** antinomia aparente (resuelta por especialidad).
- **Problema:** "máximo 1 año" y "máximo 2 años para profesionales" son
  contradictorias si se leen como axiomas del mismo rango.
- **En el código:** `sistemaIngenuo` vs `sistemaEspecialidad`;
  `especialidad_consistente` verifica 122 casos.
- **Pendiente:** el artículo fija el máximo pero conviene verificar qué consecuencia
  jurídica se asigna a un pacto que lo excede, y modelarla.

## CT art. 168 — base del recargo por despido injustificado

- **Tipo:** ambigüedad con efecto económico.
- **Problema:** el art. 168 ordena pagar "la indemnización de los incisos primero
  o segundo del artículo 163, según correspondiere, aumentada esta última". No
  queda claro si el recargo se aplica sólo a la indemnización legal (inc. 2) o
  también a la pactada (inc. 1). La Corte Suprema tuvo que unificar
  jurisprudencia (2025) a favor de aplicarlo también sobre la pactada.
- **En el código:** `LecturaRecargo`. Con una pactada de $30.000.000 frente a una
  legal de $22.000.000, el recargo es $6.600.000 o $9.000.000 según la lectura
  (`ejemploPactada`).

## CT arts. 163 y 168 — sin recargo antes del año de servicio

- **Tipo:** consecuencia no evidente (posible laguna de protección).
- **Resultado:** el recargo se calcula sobre la indemnización por años de
  servicio, que exige un año de vigencia. Por eso un despido declarado
  injustificado de quien lleva menos de 12 meses no genera recargo alguno,
  cualquiera sea la causal invocada (`sin_recargo_bajo_un_anio`). Sólo se debe
  la sustitutiva del aviso.

## CT art. 163 — "fracción superior a seis meses"

- **Tipo:** regla precisa, verificada.
- **Resultado:** 6 meses exactos no suman un año; 7 meses sí
  (`fraccion_seis_meses_no_cuenta`, `fraccion_siete_meses_cuenta`). La
  indemnización legal se satura a partir de 10 años y 7 meses
  (`ias_legal_satura`), salvo ingresos anteriores al 14-08-1981 (art. 7° trans.).

## Brechas detectadas al contrastar con el texto oficial (BCN, versión 2026-07-23)

- **CT art. 67 inc. 2 (no modelado):** también tiene derecho a feriado quien
  presta servicios continuos al mismo empleador en dos o más contratos por obra
  o faena que, sumados, sobrepasen el año. `Feriado.lean` sólo mira meses con un
  único contrato.
- **CT art. 67 inc. final (reforma 29-12-2023, no modelado):** preferencia para
  tomar el feriado en vacaciones escolares para quienes tienen el cuidado de
  niños menores de 14 años o de adolescentes con discapacidad o dependencia.
  Es una regla de prioridad, no de cálculo: requiere el núcleo deóntico.
- **Importador:** el texto de la BCN trae intercaladas las notas al margen
  ("L. 18.620", "ART. PRIMERO"). Conviene limpiarlas antes de buscar frases.

---

# Lectura estructural completa del Código del Trabajo (nivel 1)

717 artículos vigentes, 2.242 normas. Conflictos y remisiones verificados en
Lean (`LeyesChile/Estructura/CodigoTrabajo.lean`); detalle en
[estructura-informe.md](estructura-informe.md). Los hallazgos de abajo fueron
contrastados con el texto oficial de la BCN (versión 2026-07-23), salvo los
marcados *por verificar*.

## Remisiones a artículos derogados (detectadas y probadas en Lean)

- **Art. 94 inc. 3** y **art. 145-H inc. 1** remiten a los arts. "64 y 64 bis"
  para la responsabilidad del mandante. El 64 bis está derogado; ese régimen hoy
  está en los arts. 183-A y siguientes.
- **Art. 199 bis inc. 6** remite a los mecanismos de los arts. 375 y 376 para
  compensar tiempo no trabajado. El 375 está derogado.

## Referencias internas mal dirigidas (verificadas en el texto)

- **Art. 183-B inc. 3:** la empresa principal responde por los subcontratistas
  cuando no pueda hacerse efectiva "la responsabilidad a que se refiere el inciso
  siguiente". La del contratista está en el inciso **anterior**; el siguiente
  trata de la demanda.
- **Art. 312 vs. arts. 370 y 391:** el 312 declara que *todos* los plazos del
  Libro IV son de días corridos, con la sola excepción del art. 351; pero el 370
  (mediación, 5 días hábiles) y el 391 (fallo arbitral, 30 días hábiles) fijan
  plazos hábiles. Contradicción formal resoluble por especialidad, pero la
  excepción del 312 está incompleta.
- **Art. 510 incs. 5 y 6:** "los plazos de prescripción no se suspenderán" y,
  acto seguido, el reclamo administrativo "suspenderá también la prescripción".
  Se resuelve como excepción ("Con todo"), pero literalmente se contradicen.

## Redacción imprecisa (no rota)

- **Art. 506 inc. 6:** las multas especiales se duplican o triplican "si se dan
  las condiciones de los incisos cuarto y quinto", que no fijan condiciones sino
  escalas para mediana y gran empresa. Leído con "respectivamente": se duplican
  para medianas y se triplican para grandes. Tres lecturas independientes lo
  marcaron como remisión rota; la lectura completa muestra que es interpretable.
  Los arts. 292 inc. 2, 406 inc. 4 y 507 remiten a este inciso.

## Tensiones entre normas (candidatos, requieren revisión jurídica)

- **Arts. 472 y 476:** todo lo resuelto en ejecución es inapelable (salvo el
  470), pero las resoluciones sobre medidas cautelares son apelables; la
  retención de devolución de impuestos del art. 467 es una cautelar dentro de la
  ejecución.
- **Art. 154 n.º 12 vs. art. 168 inc. 3:** dos exenciones de recargo por haber
  aplicado el protocolo de acoso, con alcances distintos (sólo el recargo del 80 %
  frente a todo recargo; acoso en general frente a sólo acoso sexual).
- **Arts. 172 y 173:** el 172 incluye el art. 163 bis en la base de cálculo,
  pero el 173 no lo incluye entre las indemnizaciones reajustables.
- **Art. 227 inc. 3:** en empresas de menos de 25 trabajadores el quórum que
  debe completarse en un año sería inalcanzable. *Por verificar.*
- **Art. 294:** declara sin efecto el despido en represalia pero excluye los
  incisos del art. 489 que fijan su consecuencia económica. *Por verificar.*
- **Arts. 23 bis y 124-125:** contenido casi duplicado. *Por verificar.*

## Problemas de la fuente oficial (BCN)

- El XML de Ley Chile trae **cortado a mitad de palabra** el texto de los arts.
  38 (faltan los incisos 5 a 7, a los que remiten los arts. 25 ter, 28 y 111),
  40 bis E, 152 ter D y 156. Hay que recuperarlos de otra versión del servicio.
- **Art. 509:** el número del artículo del Código Penal al que remite no aparece
  en el texto de la BCN. *Por verificar contra el Diario Oficial.*
- 15 artículos del Libro III figuraban como vigentes pese a decir sólo
  "Derogado"; el importador ahora los excluye.

## Limitación del análisis

El detector de conflictos compara normas con el **mismo nombre de conducta**.
Seis lecturas paralelas usaron vocabularios parcialmente distintos, así que hay
conflictos que hoy no se detectan. El siguiente paso es normalizar las
conductas (fusionar sinónimos) y volver a correr el análisis.

## Normalización de conductas y solapamientos (segunda pasada)

Tras unificar sinónimos (`vocabulario.json`) y añadir el tipo *solapamiento*,
Lean verifica 239 conflictos candidatos: 0 antinomias, 11 de especialidad y
228 solapamientos en 16 conductas. La mayoría sigue un patrón conocido: un
permiso general limitado por prohibiciones protectoras. Por ejemplo, las 12
causales del art. 160 se cruzan con el fuero (174), el fuero maternal (201) y
la protección sindical (215, 289). El Código resuelve el fuero con el
desafuero judicial del art. 174.

### Preguntas abiertas que el detector hizo visibles

- **Art. 14 d) vs. art. 29 (verificado en el texto):** ante fuerza mayor o
  reparaciones impostergables "podrá excederse la jornada ordinaria" y el
  exceso "se pagará como extraordinario" (art. 29). Para adolescentes, "en
  ningún caso será procedente el trabajo en jornada extraordinaria" (art. 14).
  El Código no dice si el art. 29 alcanza a los adolescentes. Lo razonable es
  que prevalezca la protección del menor, pero no está escrito. Lo mismo vale
  para la extensión prenavideña del comercio (art. 24) y la extensión para
  terminar faenas portuarias (art. 137).
- **Art. 58, inciso del 45 % (verificado en el texto):** "cualquiera sea el
  fundamento de las deducciones… en ningún caso aquéllas podrán exceder, en
  conjunto, del 45 %". El inciso 1 *obliga* a deducir impuestos y cotizaciones.
  Queda abierto si el tope del 45 % incluye esas deducciones obligatorias.
  Si las incluye, en remuneraciones altas el margen para descuentos voluntarios
  podría ser mínimo. *Por verificar contra dictámenes de la Dirección del Trabajo.*
- **Arts. 305 y 364:** el 305 impide negociar a gerentes y, en micro y pequeña
  empresa, al personal de confianza; el 364 permite negociar a los afiliados a
  un sindicato interempresa. No se dice expresamente cómo se combinan.

## Jornada y Ley 21.561 (nivel 2, `Trabajo/Jornada.lean`)

- **El texto consolidado del art. 22 no es la regla vigente (probado en Lean).**
  La versión de la BCN del art. 22 dice "cuarenta horas semanales", pero el
  art. 1° transitorio de la Ley 21.561 fija 44 horas desde el 26-04-2024, 42
  desde el 26-04-2026 y 40 sólo desde el 26-04-2028. El teorema
  `texto_consolidado_rige_desde_2028` prueba que el texto y la regla coinciden
  únicamente desde esa fecha. Una lectura del Código sin las disposiciones
  transitorias de otras leyes da hoy un máximo incorrecto. Esto obliga a que el
  importador incorpore las normas transitorias que modifican el Código.
- **Arts. 14 y 29 (probado en Lean):** `lecturas_art29_difieren` demuestra que
  las dos lecturas posibles dan resultados distintos exactamente cuando hay un
  adolescente y una emergencia, y coinciden en todos los demás casos. La
  ambigüedad está acotada a ese único supuesto.
- **Hora extraordinaria (art. 32 con la Ley 21.561):** como la reducción de
  jornada no puede rebajar remuneraciones, a igual sueldo una jornada menor
  nunca abarata la hora extra (`reduccion_no_abarata_hora_extra`). Con un sueldo
  de $1.000.000 pasa de $7.954 (44 h) a $8.333 (42 h), según la fórmula
  administrativa de la Dirección del Trabajo.

## Disposiciones transitorias de las leyes modificatorias (`Transitorias/Ley21561.lean`)

El texto consolidado del Código no incluye los artículos transitorios de las
leyes que lo modifican. El importador ahora trae esas leyes y genera
[transitorias.md](transitorias.md). Del art. 1° transitorio de la Ley 21.561 se
probaron en Lean cuatro hallazgos:

- **Hoy (21-12-2026), 17 artículos del Código tienen un texto consolidado que
  todavía no es la regla vigente** (`diecisiete_articulos_no_vigentes_hoy`):
  22, 22 bis, 31, 34 bis, 106, 109, 149, 152 ter D, 152 quáter Y, 25, 25 bis,
  25 ter, 26 bis, 28, 38, 88 y 26. Ocho de ellos (25, 25 bis, 25 ter, 26 bis,
  28 inc. 1, 38, 88 y 152 ter D inc. 1) sólo rigen desde el 26-04-2028.
- **Todo el texto consolidado rige desde el 26-04-2028** (`todo_rige_desde_2028`).
- **La derogación del art. 375 rige desde el 26-04-2024**: desde entonces la
  remisión del art. 199 bis inc. 6 a ese artículo está rota
  (`art375_derogado_desde_2024`).
- **El art. 25 bis inc. 1 aparece en dos grupos con fechas distintas** (un año y
  quinto año) (`art25bis_inc1_con_dos_fechas`). Probablemente son dos
  modificaciones distintas al mismo inciso, pero el transitorio no lo aclara.
- **Divisor de las plataformas digitales (art. 152 quáter Y inc. 4):** hoy es
  174 horas mensuales (176 → 174 → 172), no el 172 del texto consolidado.
  Corrige un hallazgo anterior que comparaba con 172.

## Remuneraciones, embargo y descuentos (`Trabajo/Remuneraciones.lean`)

- **Art. 58 inc. 4 (tope del 45 %) — probado en Lean.** El texto dice
  "cualquiera sea el fundamento de las deducciones". Leído literalmente incluye
  los descuentos obligatorios del inc. 1, y entonces, si estos superan el 45 %
  (por ejemplo, con un crédito social de Caja de Compensación, que la DT califica
  de obligatorio), **ninguna liquidación puede cumplir a la vez el inc. 1 y el
  inc. 4** (`literal_imposible`). La Dirección del Trabajo resolvió la antinomia
  leyendo el tope sólo sobre los descuentos facultativos de los incs. 2 y 3
  (Ord. 262/4, 2012); con esa lectura siempre existe una liquidación válida
  (`dt_siempre_posible`). Si además los únicos descuentos del inc. 2 son mutuos
  del empleador, el 45 % es redundante: 30 % + 15 % (`tope45_redundante`).
- **Art. 57 (embargo) — probado en Lean.** La regla "especial" para pensiones
  alimenticias permite embargar hasta el 50 %, pero la regla general permite
  embargar todo lo que exceda de 56 UF. Sobre 112 UF la general permite embargar
  más que la especial (`general_supera_especial`). El texto ("Con todo") no dice
  si el acreedor de alimentos puede usar la más favorable: ambas lecturas
  coinciden hasta 112 UF y difieren siempre por encima.
- **Art. 50 (gratificación):** el tope de 4,75 ingresos mínimos se alcanza con
  19 ingresos mínimos anuales; desde ahí la gratificación ya no crece
  (`gratificacion_satura`).

## Protección a la maternidad (`Trabajo/Maternidad.lean`)

- **Art. 196 incs. 4 a 6 — probado.** Por la regla de "mayor extensión", en un
  parto prematuro el aumento por parto múltiple (7 días por niño desde el
  segundo) no suma nada hasta los siete niños: gemelos o trillizos prematuros
  reciben las mismas 18 semanas que un solo niño (`prematuro_absorbe_multiples`).
- **Art. 201 inciso final — probado.** El fuero de la madre (un año desde el fin
  del postnatal) siempre dura más que el postnatal parental, así que el inciso
  sobre el término del fuero durante el descanso o permiso nunca se aplica a la
  madre biológica; sólo tiene casos en la adopción u otros supuestos especiales
  (`fuero_madre_supera_parental`).
- **Art. 201 inc. 2 — probado.** El tope de tres meses del fuero del padre sólo
  opera si toma más de 45 días de postnatal parental, lo que únicamente es
  posible en la modalidad de media jornada (`tope_padre_solo_media_jornada`).

## Nulidad del despido (`Trabajo/NulidadDespido.lean`)

- **Art. 162 inc. 7 — la excepción es vacía en su lectura literal (probado).**
  No se deben las remuneraciones del período si lo adeudado por imposiciones
  morosas "no excede de la cantidad menor entre el 10 % del total de la deuda
  previsional o 2 UTM". Si lo adeudado y "la deuda previsional" son la misma
  cantidad, la condición sólo se cumple con deuda cero (`excepcion_literal_vacia`),
  caso en que el despido ya era válido (`excepcion_literal_sin_casos`). La regla
  sólo tiene sentido si "total de la deuda previsional" es otra base, que el
  texto no define. *Por contrastar con jurisprudencia.*
- La remisión del inc. 10 al "inciso séptimo" es correcta.

## Leyes con vigencia condicionada

- La **Ley 21.271** (trabajo adolescente) entra en vigencia el primer día del
  mes siguiente a la publicación de su reglamento: la fecha de vigencia no está
  en la ley, y el texto consolidado del Código la muestra modificada desde la
  publicación (06-10-2020).

## Obra o faena (`Trabajo/ObraFaena.lean`)

- **Art. 23 transitorio — ambigüedad temporal (probada).** La gradualidad de la
  indemnización (1; 1,5; 2 y 2,5 días por mes) se cuenta desde "la vigencia de
  dicha norma", pero no está claro si es desde la publicación de la Ley 21.122
  (28-11-2018) o desde el 1-1-2019. Las dos lecturas dan tasas distintas en
  meses de 2020 y 2021 (por ejemplo, junio de 2020: 1,5 o 1 día; diciembre de
  2021: 2,5 o 2 días) y coinciden desde enero de 2022 (`tasa_desde_2022`), cuando
  el transitorio queda agotado.
- **Art. 67 inc. 2 (brecha cerrada):** el derecho a feriado por contratos de obra
  sucesivos que suman más de un año quedó modelado (`feriadoPorObrasSucesivas`).

## Plazos y caducidad (`Nucleo/Plazos.lean`, `Trabajo/Caducidad.lean`)

- **Tres nociones de "día hábil" en el mismo Código (probado con un caso).** El
  art. 168 se computa de lunes a sábado (criterio de la Dirección del Trabajo y
  la jurisprudencia); el art. 511 remite a la Ley 19.880 (lunes a viernes); el
  art. 312 trata el sábado como inhábil al prorrogar vencimientos. Con un despido
  el 21-12-2026, los 60 días hábiles vencen el 3-3-2027 con el primer calendario
  y el 17-3-2027 con el segundo (`vencimientos_difieren`).
- **Art. 168:** el plazo queda siempre entre 60 y 90 días hábiles, y una
  suspensión por reclamo de más de 30 días hábiles ya no aprovecha al trabajador
  (`suspension_util_hasta_30`).

## Cruce: seguro de cesantía e indemnización (`Cruces/SeguroCesantia.lean`)

- **Ley 19.728 art. 13 — ambigüedad resuelta por la Corte Suprema (probada).**
  El texto ordena imputar el aporte del empleador a la cuenta individual "si el
  contrato terminare por las causales del art. 161", sin distinguir si el
  despido fue procedente. La Corte Suprema unificó jurisprudencia: si se declara
  injustificado, no procede la imputación. Las dos lecturas coinciden cuando el
  despido es procedente y difieren exactamente cuando es declarado injustificado
  (`lecturas_difieren_si_injustificado`). En el caso de ejemplo ($2.000.000,
  15 años y 8 meses, $3.000.000 de aportes del empleador), el trabajador recibe
  $30.600.000 con la lectura literal y $33.600.000 con la de la Corte.
- **Fuente:** la tabla de porcentajes de las prestaciones (arts. 15 y 25 de la
  Ley 19.728) está publicada en la BCN como **imagen**, no como texto; no puede
  leerse automáticamente.

## Ley Karin (`Trabajo/LeyKarin.lean`)

- **Un reglamento fija el cómputo de un plazo legal.** Los arts. 211-C y 211-E
  hablan sólo de "días" (3, 30 y 15). Por regla general (art. 50 del Código
  Civil) serían corridos, pero el reglamento (D.S. 21 de 2024, art. 1) y la
  Dirección del Trabajo los cuentan como hábiles administrativos. Se prueba en
  general que contar días hábiles nunca acorta un plazo (`sumarHabiles_ge`,
  `karin_habiles_no_acortan`). Con una denuncia el 21-12-2026, el procedimiento
  completo termina el 8-3-2027 en días corridos y el 12-4-2027 en hábiles.
- **Asimetría:** el silencio de la Inspección sobre un informe interno valida sus
  conclusiones, pero el art. 211-C no fija consecuencia alguna si la propia
  Inspección excede los treinta días en una investigación que conduce ella.

## Sindicatos (`Trabajo/Sindicatos.lean`)

- **Art. 227: quórum imposible por remisión en cadena.** En empresas de 50 o
  menos trabajadores sin sindicato, el inc. 3 remite al inc. 2, que exige
  completar en un año "el quórum exigido en el inciso anterior" (25
  trabajadores y el 10 %). Leído al pie de la letra, en empresas de menos de 25
  trabajadores el sindicato caduca siempre (`literal_extingue_menores_de_25`).
  Con la lectura armónica (el quórum propio del inc. 3) sobrevive: una empresa
  de 20 trabajadores con 15 afiliados caduca en una lectura y no en la otra.
- **Quórum desproporcionado en empresas pequeñas:** con 10 trabajadores hacen
  falta 8 afiliados (80 %), porque el mínimo absoluto de 8 domina al 50 %.
  Ninguna empresa de menos de 8 trabajadores puede tener sindicato de empresa
  (`sin_sindicato_bajo_8`).
- **Salto en el umbral de 250 (arts. 235 y 249):** al pasar de 249 a 250
  afiliados, las horas sindicales mínimas del directorio con fuero suben de 18
  a 40 semanales (de 3×6 a 5×8).

## Descanso dominical (`Trabajo/Descansos.lean`)

- **Art. 36: la hora de término del descanso no rige en hoteles y restaurantes.**
  La ventana general (21:00 a 6:00) mide justo las 33 horas del inc. 3. Pero en
  hoteles, restaurantes y bares el trabajo termina a las 00:00 o más tarde, así
  que las 33 horas llevan el descanso hasta las 9:00 como mínimo, y hasta las
  12:00 con la extensión de tres horas. El "6:00" del inc. 1 nunca se les aplica
  (`hotel_descansa_mas`).
- **Comercio (arts. 38 y 38 bis):** entre 28 y 31 domingos de descanso al año,
  según cuántos se cambien por sábados.
- **Art. 39:** todo período de 14 días contiene exactamente dos domingos, así que
  una jornada bisemanal da siempre al menos tres días compensatorios.

## Horas extraordinarias y teletrabajo (`Trabajo/HorasExtra.lean`)

- **El día del teletrabajador no alcanza (arts. 28, 31, 34 y 152 quáter J).**
  10 horas ordinarias + 2 extraordinarias + media hora de colación + 12 horas de
  desconexión suman 24,5 horas. En un día de jornada máxima, quien distribuye
  libremente su horario sólo puede hacer 1,5 horas extraordinarias. La
  desconexión recorta horas extraordinarias sólo en días de más de 9,5 horas
  ordinarias.
- **La Ley de 40 horas reduce el canje de horas extraordinarias por feriado
  (art. 32).** El tope es de cinco días hábiles al año, y cada hora extraordinaria
  vale 1,5 horas de feriado. Como el día vale la jornada diaria, el máximo
  canjeable baja de 30 horas (45 semanales en 5 días) a 26 horas y 40 minutos
  (40 semanales).
- **Importación de las leyes 21.271 y 21.645:** revisada; ambas son un artículo
  único que modifica el Código más un transitorio. La vigencia de la 21.271
  quedó condicionada a la publicación de un reglamento (primer día del mes
  siguiente), no a una fecha fija.

## Constitución y jerarquía (`Nucleo/Deontico.lean`, `Cruces/Constitucion.lean`)

- **Jerarquía en el núcleo.** Los conflictos entre normas de distinto rango
  (Constitución, ley, reglamento, resolución) se clasifican ahora como
  `jerarquia`, prevalece la superior y la especialidad deja de aplicarse entre
  ellas. Un conflicto con la Constitución se marca como posible
  inconstitucionalidad. Las 2.242 normas del Código del Trabajo son de rango
  legal, así que su análisis no cambia.
- **Art. 19 n.º 19 frente al art. 227.** La Constitución asegura el derecho de
  sindicarse "en los casos y forma que señale la ley", así que un quórum no es
  inconstitucional por sí mismo. Pero con la lectura literal del art. 227, en
  empresas de 8 a 24 trabajadores el sindicato de empresa puede constituirse y
  nunca durar más de un año, cualquiera sea el número de afiliados. Con la
  lectura armónica, en toda empresa de 8 a 50 trabajadores puede constituirse y
  durar. La lectura literal vacía el derecho para ese grupo de empresas; juzgar
  si eso es inconstitucional corresponde a un abogado o al Tribunal
  Constitucional.
- **Ley Karin como caso de jerarquía.** Que el reglamento convierta los "días"
  de la ley en días hábiles es una relación entre normas de distinto rango: si
  se leyera como contradicción, prevalecería la ley.

## Constitución 19 n.º 16 y nacionalidad (`Cruces/Nacionalidad.lean`)

- **Sin conflicto de jerarquía:** la Constitución prohíbe discriminar salvo que
  la ley exija la nacionalidad chilena, y el análisis deóntico confirma que esa
  excepción cubre al art. 19 del Código. Sin la frase, sería una posible
  inconstitucionalidad.
- **Contratar a un chileno puede producir el incumplimiento (art. 19).** Un
  empleador de 25 trabajadores está exento cualquiera sea su composición; si
  contrata a un chileno pasa a 26 y desde ahí sólo puede tener 3 extranjeros
  no asimilados. Se prueba para todo empleador de 25 con más de 3 extranjeros.
- **Umbral ambiguo (art. 20):** los especialistas se excluyen "para computar la
  proporción", pero la ley no dice si se excluyen al contar los 25 de la
  excepción. Con 30 trabajadores, 6 especialistas y 10 extranjeros, la regla se
  incumple en una lectura y no rige en la otra.

## Inasistencias, fuero y finiquito (`Trabajo/Terminacion.lean`)

- **Art. 160 n.º 3, "dos días seguidos":** faltar un viernes y el lunes siguiente
  configura la causal si "seguidos" son días de trabajo, y no si son días
  calendario.
- **Art. 160 n.º 3, "igual período de tiempo":** si es el mes calendario, faltar
  el 28-1, el 2-2 y el 4-2 no configura la causal; con una ventana de 30 días, sí.
  A la inversa, faltar el 1, el 15 y el 31 de enero la configura por mes
  calendario y no por 30 días. Ninguna lectura incluye a la otra.
- **Art. 174:** al trabajador con fuero no se le puede despedir por necesidades
  de la empresa ni por desahucio; sólo por conducta propia (art. 160) o por
  vencimiento del plazo o término de la obra (art. 159 n.º 4 y 5).
- **Art. 177, plazo del finiquito:** "diez días hábiles" sin decir cuáles. Con
  separación el 21-12-2026 vence el 4-1-2027 (lunes a sábado) o el 6-1-2027
  (lunes a viernes). Es una cuarta aparición de la ambigüedad sobre el día hábil.

## Sentencias del Tribunal Constitucional (`Jurisprudencia/TribunalConstitucional.lean`)

Primeras tres sentencias registradas: roles 12.372-21, 13.511-22 y 16.651-25,
sobre los arts. 162 y 472 del Código.

- **Las tres cumplen la regla de quórum** del art. 93 n.º 6 de la Constitución
  (mayoría de los miembros en ejercicio).
- **Un empate rechaza.** En la 16.651-25 (arts. 472 del Código y 8 de la Ley
  17.322) la votación fue 4 a 4 y el requerimiento se rechazó: el Presidente no
  dirime en inaplicabilidad (Ley 17.997, art. 8 g). Se prueba en general.
- **Las ausencias cuentan como votos por rechazar:** la mayoría se calcula sobre
  los miembros en ejercicio, no sobre los presentes.
- **Mayoría y disidencia de la 12.372-21 coinciden en los hechos.** La mayoría
  dijo que la sanción del art. 162 es proporcional porque su duración depende
  de que el empleador pague; la disidencia, que crea una deuda ilimitada y
  creciente. En el modelo se prueban ambas a la vez: el desacuerdo es de
  valoración, no de lógica ni de hechos.

## Quórums constitucionales por fecha (`Constitucion/Quorums.lean`)

- Leyes 21.481 (D.O. 23-8-2022) y 21.535 (vigente desde el 27-1-2023 según la
  BCN). Hoy una reforma exige 89 diputados y 29 senadores; una ley orgánica, 78
  y 26 (coincide con la guía de la Cámara de Diputados).
- **El orden de los quórums se mantuvo en todos los períodos:** reforma ≥ ley
  interpretativa ≥ ley orgánica ≥ ley simple, en ambas Cámaras.
- **Entre el 23-8-2022 y el 26-1-2023, reformar la Constitución, interpretarla y
  dictar una ley orgánica exigían los mismos votos** (4/7).
- **Interpretar la Constitución por ley exige siempre lo mismo que reformarla en
  general:** las dos reformas los movieron juntos.

## 40 horas frente a jornadas especiales (`Cruces/JornadasEspeciales.lean`)

Cifras del texto consolidado, que rige por completo desde el 26-4-2028.

- **Buses interurbanos (art. 25):** 180 horas mensuales equivalen a unas 41,4
  horas semanales, sobre las 40 del régimen general.
- **Las dos alternativas del art. 25 bis no son equivalentes:** 40 horas
  semanales promedio, o 180 mensuales con 6 días de descanso anual adicional.
  Aun valorando cada día de descanso al máximo (180/21 horas), la segunda
  equivale a unas 40,4 horas semanales.
- **El mes de 40 horas se calcula de tres formas:** 172 horas (divisor de
  plataformas, art. 152 quáter Y), 171,43 (fórmula de la Dirección del Trabajo,
  30/7 semanas) y 173,8 (año real). Ninguna coincide.

## Licencia, accidente del trabajo, invalidez y despido (`Cruces/LicenciaDespido.lean`)

- **La licencia médica protege menos que el fuero.** Durante una licencia
  (incluida la de accidente del trabajo) sólo se bloquean las causales del art.
  161. Todo lo que el juez puede autorizar con fuero también puede invocarse con
  licencia, pero el caso fortuito (art. 159 n.º 6) puede invocarse con licencia
  sin autorización de nadie y no puede autorizarse con fuero.
- **La licencia no prolonga un contrato a plazo:** el vencimiento del plazo
  sigue operando.
- **Despido por invalidez (art. 161 bis):** el incremento del 50 % queda entre
  el 30 % del despido económico injustificado y el 80 % del disciplinario.

## Negociación colectiva (`Trabajo/NegociacionColectiva.lean`)

- **Art. 337: con prórroga, la aceptación tácita puede no existir.** El texto
  excluye la aceptación del día 20 si hubo prórroga y dice que "la sanción"
  operará al día siguiente de vencida. Si "la sanción" es la aceptación tácita,
  opera ese día (día 21 con prórroga completa, pero día 14 con una prórroga de 3
  días: la prórroga puede adelantar la aceptación). Si es sólo la multa, con
  prórroga el silencio del empleador nunca vale aceptación.
- **Art. 324: un contrato colectivo puede regir menos de dos años.** La duración
  mínima se cuenta desde el vencimiento del anterior, pero si hubo huelga el
  contrato sólo rige desde su firma: con 30 días de huelga, un contrato de dos
  años rige 700 días.
- **Arts. 348 y 350:** la huelga empieza siempre después de vencido el
  instrumento, entre uno y cinco días después.

## Procedimiento laboral (`Trabajo/Procedimiento.lean`)

- **Art. 451: si la notificación de la demanda tarda más de 20 días, no existe
  fecha válida para la audiencia preparatoria.** Debe fijarse dentro de 35 días
  desde la resolución y al menos 15 después de la notificación; se prueba que
  hay una fecha válida si y sólo si la notificación ocurre a más tardar 20 días
  después. La ley no dice cuál de las dos exigencias cede.
- **Art. 452:** cumplidas las del art. 451, el demandado tiene al menos 10 días
  para contestar.
- **Art. 496:** como el umbral de 15 ingresos mínimos se calcula sin la sanción
  por nulidad del despido, una demanda puede ir por procedimiento monitorio aunque
  lo reclamado lo triplique.

## Verificador de reformas (`Verificador/Reformas.lean`)

Reúne los números de la jornada (horas semanales, máximo diario, horas extra,
colación, desconexión, días mínimos, jornada de adolescentes) y cinco
propiedades que una reforma debe conservar. Lean entrega la lista exacta de
propiedades rotas.

- **La ley que rige desde 2028 ya rompe una:** el día del teletrabajador con
  horario libre no alcanza.
- Proyectos ilustrativos: bajar a 36 horas semanales no lo arregla; bajar el
  máximo diario a 9,5 horas lo arregla sin romper nada; bajarlo a 7 horas rompe
  otra propiedad (40 horas ya no caben en cinco días).

## Impuesto único de segunda categoría (`Renta/SegundaCategoria.lean`)

- **Ganar más nunca deja menos después de impuestos:** probado para toda renta.
- **El régimen de los obreros agrícolas (3,5 % sobre lo que exceda de 10 UTM, sin
  créditos) cobra más a quien gana poco y menos a quien gana mucho.** Con 13,5
  UTM, exentas para cualquier otro trabajador, pagan impuesto; hasta unas 30,9
  UTM pagan más que con la escala general; desde ahí pagan menos y la diferencia
  crece sin límite.

## Ley del Consumidor (`Consumidor/Garantia.lean`)

- **El texto que entrega la BCN está desactualizado:** el servicio XML devuelve
  la Ley 19.496 en su versión del 20-4-2021, con garantía de "tres meses", aunque
  la Ley 21.398 la amplió a seis para compras desde el 24-3-2022. El modelo usa
  ambos según la fecha, y `COBERTURA.md` muestra ahora la versión de cada texto
  importado para detectar casos así.
- **Una garantía voluntaria de hasta seis meses dejó de agregar algo:** antes
  duplicaba el plazo legal; hoy no lo cambia.

## Código Civil: cónyuge e hijos (`CodigoCivil/Sucesion.lean`)

- **El cónyuge nunca recibe menos que un hijo**, y las cuotas suman siempre la
  herencia completa (comprobado de 1 a 30 hijos).
- **El piso de un cuarto del art. 988 empieza a operar con siete hijos:** con
  seis, el doble de una cuota da justo un cuarto.
- **Con uno o dos hijos el cónyuge recibe la mitad:** la regla especial del hijo
  único hace que su cuota no cambie al nacer un segundo hijo (la regla general
  del doble le daría dos tercios con un hijo).

## Validador de documentos: finiquitos (`Documentos/Finiquito.lean`)

Primer validador. Un finiquito se describe por sus hechos y sus montos
declarados, y Lean entrega la lista exacta de observaciones:

- indemnización por años de servicio o sustitutiva del aviso inferior a la que
  corresponde;
- otorgamiento fuera de los 10 días hábiles del art. 177, distinguiendo si sólo
  es tardío cuando los sábados se cuentan como hábiles;
- despido por el art. 161 durante una licencia;
- despido de un trabajador con fuero por una causal que el juez no puede autorizar;
- cotizaciones impagas, con las que el despido no produce efecto (art. 162).

Un finiquito correcto da cero observaciones; uno con cinco errores, exactamente
esas cinco. No verifica la verdad de los hechos ni conceptos aún no formalizados
(vacaciones proporcionales, remuneraciones pendientes).

## Compatibilidad de indemnizaciones (`Trabajo/Compatibilidad.lean`)

- **Art. 176:** entre indemnizaciones incompatibles el trabajador elige, y el
  empleador nunca paga más que la mayor. La incompatibilidad sólo alcanza a la
  parte de cargo del empleador: lo que pague un tercero se suma sin restricción.

## Contrato individual (`Trabajo/Contrato.lean`)

- **La práctica profesional nunca es contrato de trabajo, aun con
  subordinación:** la exclusión del art. 8 prevalece sobre la presunción.
- **Art. 9:** un contrato de menos de 5 días puede terminar antes de que venza
  el plazo para escriturarlo; mientras dura, el empleador nunca está en mora.
- **Arts. 12 y 27:** el empleador puede mover la hora de ingreso 60 minutos y la
  madre o el padre de un niño de hasta 12 años otros 60 en sentido contrario; la
  hora real puede quedar a 2 horas de la pactada.
- **Validador de contratos:** Lean lista las estipulaciones mínimas del art. 10
  que faltan en un contrato.

## Conflictos entre leyes: Constitución × Código (`Estructura/Constitucion.lean`)

Desde esta versión, un derecho y una prohibición sobre la misma conducta
también se oponen, y una norma con **reserva legal** ("salvo los casos en que la
ley ...") no entra en conflicto con la ley que la restringe. El Código tiene
ahora 241 conflictos candidatos: 0 antinomias, 13 de especialidad y 228
solapamientos (sube de 239 por dos pares nuevos: 345 frente a 362 sobre la
huelga, y 339 inc. 2 frente a inc. 3, que antes del ajuste del modelo aparecía
como antinomia).

- **Cuatro normas de los arts. 19 n.º 16 y 19 de la Constitución cruzadas con las
  2.242 del Código dan un solo conflicto:** el derecho a huelga del art. 345
  choca con la prohibición constitucional en servicios esenciales. El propio
  Código lo resuelve, porque el art. 362 reproduce la prohibición y prevalece
  sobre el 345 por especialidad.
- **La reserva legal es lo que salva al art. 305:** sin la frase "salvo los casos
  en que la ley expresamente no permita negociar", sus dos prohibiciones de
  negociar serían posibles inconstitucionalidades.

## Ley Karin frente al fuero (`Cruces/KarinFuero.lean`)

- **El análisis estructural marca seis choques entre la obligación de despedir del
  art. 211-E y prohibiciones de despedir** (arts. 161, 161 bis, 174, 201, 215 y
  289). El más serio es el fuero.
- **Con fuero, el art. 211-E puede ser imposible de cumplir al pie de la letra.**
  El empleador debe aplicar la sanción (el despido por acoso) dentro de 15 días
  desde el informe, pero a un trabajador con fuero sólo puede despedirlo con
  autorización judicial previa. Si el juicio de desafuero dura más que el
  plazo, ningún empleador cumple, aunque demande el mismo día.
- **La lectura armónica siempre puede cumplirse:** aplicar la sanción es iniciar
  el desafuero dentro del plazo y pedir la separación provisional del art. 174.
  La ley no dice cuál rige.

## Seguro de cesantía, art. 52 (`Cruces/SeguroCesantia52.lean`)

- **El texto del art. 52 de la Ley 19.728 presupone la lectura literal del art. 13.**
  Cuando el despido se declara injustificado, el art. 52 calcula los recargos
  sobre la prestación directa del empleador más lo retirado de la cuenta por sus
  cotizaciones. Con la imputación (lectura literal), esa suma es exactamente la
  indemnización. Sin imputación (lectura de la Corte Suprema), excede la
  indemnización en todo lo retirado: en el ejemplo, una base de $25.000.000 para
  una indemnización de $22.000.000. La jurisprudencia de la Corte entra en
  tensión con el texto de la misma ley.

## Derecho penal: escalas y grados (`Penal/Penas.lean`)

- **La tabla del art. 56 viene como imagen en la BCN.** Los valores de los grados se
  tomaron de una transcripción del Código publicada por Naciones Unidas; esa
  transcripción titula la última columna "grado mínimo" en vez de "máximo".
- **Los grados de cada pena dividen su duración sin huecos ni traslapes**, y los
  totales del art. 56 coinciden con las duraciones del art. 25.
- **La escala n.º 1 del art. 59 es continua de 1 día a 20 años:** sus nueve grados
  temporales (prisión, presidio menor y presidio mayor, cada uno en tres grados)
  encadenan sin dejar un solo día fuera. Lo mismo la escala n.º 4 (suspensión e
  inhabilitación temporal).
- **Los grados de las penas menores no son iguales:** 480, 555 y 730 días, mientras
  los de las penas mayores duran 5 años cada uno. Bajar un grado no equivale a
  restar un tiempo fijo.

## Derecho penal: determinación de la pena (`Penal/Determinacion.lean`)

Arts. 67, 68 y 68 bis del Código Penal, en la escala de presidio, reclusión y
prisión. La compensación racional de atenuantes y agravantes es una valoración
del tribunal y queda fuera del modelo.

- **Una pena más grave puede terminar en menos días.** Con dos atenuantes, un
  marco de presidio menor en sus grados medio a máximo puede bajar hasta 21 días
  de prisión (el art. 68 permite bajar tres grados), mientras el marco más leve de
  presidio menor en su grado medio sólo baja hasta 41 días (el art. 67 permite
  dos).
- **Leído literalmente, dos agravantes pueden dejar una pena menor que una sola.**
  Con una agravante, los arts. 67 y 68 excluyen la parte baja del marco; con dos o
  más, el texto sólo permite subir un grado y no excluye nada. En el marco de
  presidio menor medio a máximo, el piso pasa de 3 años y 1 día (una agravante) a
  541 días (dos). Con la lectura sistemática no ocurre.
- **Asimetría:** las atenuantes pueden bajar la pena hasta tres grados; las
  agravantes, subirla uno.
- En los marcos de la escala entre los grados 3 y 8, ninguna combinación sin
  compensación saca la pena de la escala ni deja un piso por sobre el techo.

## Derecho penal: prescripción (`Penal/Prescripcion.lean`)

- **Un marco que cruza dos clases de pena tiene dos plazos de prescripción.**
  Presidio menor en su grado máximo a presidio mayor en su grado mínimo es crimen
  si se mira el máximo (10 años) y simple delito si se mira el mínimo (5 años).
  El art. 94 no dice cuál.
- **La paralización de tres años del art. 96 opera hacia atrás:** la prescripción
  "continúa como si no se hubiere interrumpido", así que el tiempo de suspensión
  vuelve a contar. En un simple delito con procedimiento iniciado al año y
  paralizado al segundo, el tiempo computado salta de 1 a 5 años en un día y la
  acción queda prescrita de inmediato.
- **La media prescripción (art. 103) cambia la pena de golpe:** para presidio menor
  en su grado medio, presentarse un día antes de la mitad del plazo deja un piso
  de 541 días; un día después, de 41.
- Cada dos días fuera del país cuentan como uno (art. 100): ausente todo el tiempo,
  el plazo se duplica.

## Derecho penal: concursos (`Penal/Concursos.lean`)

- **Un solo hecho puede castigarse más que dos hechos separados.** Dos delitos con
  marco de presidio menor en cualquiera de sus grados tienen un piso de 122 días
  si son hechos distintos (CP art. 74, se suman) y de 3 años y 1 día si son un
  solo hecho (CP art. 75, "la pena mayor asignada al delito más grave"). A
  diferencia del art. 351 del Código Procesal Penal, el art. 75 no permite volver
  al art. 74 cuando este es más favorable.
- **En la reiteración, la regla más favorable depende del número de delitos:**
  para delitos con presidio menor en su grado mínimo, sumar penas conviene hasta 8
  delitos y aumentar un grado desde 9. La cláusula de favorabilidad del art. 351
  asegura que el resultado nunca es peor que ninguno de los dos.

## Derecho penal: etapas y participación (`Penal/Participacion.lean`)

- **Los arts. 51 a 54 del Código Penal siguen una regla aditiva exacta:** los grados
  que se bajan son la suma de los de la etapa (frustrado 1, tentativa 2) y los de la
  participación (cómplice 1, encubridor 2). Las nueve combinaciones coinciden.
- **Al bajar grados, un marco amplio se reduce a un solo grado** (art. 61, se baja
  desde el mínimo): presidio menor en cualquiera de sus grados (hasta 5 años) queda
  en prisión en su grado máximo (hasta 60 días) para el autor de delito frustrado.
- **La rebaja puede salir de la escala y terminar en multa** (art. 60): con presidio
  menor en su grado mínimo, al encubridor de tentativa le corresponde multa.

## Derecho penal: penas sustitutivas (`Penal/Sustitutivas.lean`)

Requisitos objetivos de la Ley 18.216 (duración de la pena y condenas anteriores).

- **Sin antecedentes, toda pena de hasta 5 años tiene alguna sustitutiva:** los
  umbrales no dejan huecos.
- **Los servicios en beneficio de la comunidad son la red de último recurso:** sólo
  proceden cuando los antecedentes cierran las demás. Una persona sin antecedentes
  nunca accede a ellos, y toda pena de hasta 300 días tiene alguna sustitutiva,
  cualesquiera sean los antecedentes.
- **Con antecedentes, se cierran tramos completos:** con condenas anteriores de
  hasta 2 años, ninguna pena sobre 3 años tiene sustitutiva; con más de 2 años,
  ninguna entre 301 días y 5 años.
- **Un día cambia todo el régimen:** una pena de 3 años admite remisión
  condicional; una de 3 años y 1 día, sólo libertad vigilada intensiva.

## Derecho penal: adolescentes (`Penal/Adolescentes.lean`)

- **"Menos de dieciséis" y "más de esa edad" (art. 18, Ley 20.084) dejan fuera los
  dieciséis** si "más de" se lee en años cumplidos: la internación de quien tiene
  dieciséis años cumplidos queda sin tope. La lectura que cubre a todos es la que
  el art. 3 necesita para incluir a quien acaba de cumplir catorce.
- **Para faltas, la ley adolescente no acorta la prescripción** (6 meses, igual que
  adultos). En simples delitos baja de 5 años a 2, en crímenes de 10 a 5.
- **La sanción puede durar más que la pena calculada:** en el tramo de 61 a 540 días
  procede la internación parcial, cuyo mínimo legal es 6 meses. Para penas
  calculadas de 61 a 179 días, esa sanción excede la pena.

## Derecho penal: plazos del procedimiento (`Penal/PlazosProcesales.lean`)

- **Recurso de nulidad (art. 372 CPP):** un juicio de 6 días da los mismos 15 días
  que uno de 5, y desde los 35 días de juicio el plazo queda fijo en 30.
- **El plazo penal puede vencer en sábado:** el art. 14 sólo corre el vencimiento
  si cae en feriado. Una sentencia notificada el jueves 10-12-2026 tiene plazo de
  nulidad hasta el sábado 26 (el 25 es feriado); en el calendario administrativo
  pasaría al lunes 28.

## Derecho penal: prisión preventiva y abono (`Penal/Cautelares.lean`)

- **El abono del art. 348 CPP redondea a favor del condenado:** 36 horas de
  detención valen 2 días de pena; 35 horas, 1 día.
- **La prisión preventiva no tiene relación legal con la pena sustitutiva
  esperable:** quien no tiene antecedentes y arriesga 3 años (lo que da acceso a
  remisión condicional) puede pasar 547 días en prisión preventiva antes de la
  primera revisión obligatoria del art. 152.
- **El art. 152 es una revisión, no un tope:** nada en el Código impide que la
  prisión preventiva supere la pena esperable; sólo el abono la compensa después.

## Derecho penal: lectura estructural del Libro I y conversiones

- **Lectura estructural del Libro I del Código Penal** (`fuentes/codigo-penal/estructura/libro-1.json`,
  informe en `docs/estructura-penal-informe.md`): 118 artículos, 152 normas, sin
  conflictos deónticos candidatos ni remisiones rotas. `scripts/estructura.py`
  ahora acepta `NORMA=codigo-penal`.
- **Dato de la BCN:** el art. 32 bis aparece con el identificador `32`, igual que el
  art. 32. Por eso el Libro I figura con 119 artículos y la lectura cubre 118 ids.
- **Una caución cuesta 5/3 más días de reclusión que una multa del mismo monto**
  (art. 46: un día por quinto de UTM; art. 49: un día por tercio).
- **El tope de seis meses del art. 49 nunca opera para las multas del propio
  Código** (con 30 UTM se llega a 90 días); para la caución sí.
- **Con multas de leyes especiales, la opción voluntaria es más gravosa:** desde 61
  UTM, los servicios en beneficio de la comunidad (sin tope) exceden en jornadas a
  la reclusión (con tope de 180 días). 100 UTM: 180 días de reclusión o 300 jornadas
  de servicios.

## Validador de sentencias penales (`Documentos/SentenciaPenal.lean`)

Segundo validador de documentos, después del finiquito. A partir de los hechos de
una sentencia condenatoria (marco penal, etapa, participación, circunstancias,
antecedentes, horas de privación cautelar) y de lo que resuelve (pena, pena
sustitutiva, abono), detecta:

- pena fuera del rango legal, o admisible sólo en una de las lecturas del art. 68;
- privación de libertad cuando la rebaja por etapa y participación lleva a multa;
- pena sustitutiva que no procede por la duración de la pena o los antecedentes;
- abono menor que el del art. 348 CPP.

Si concurren atenuantes y agravantes a la vez, el validador lo informa como
"marco no formalizado" en lugar de pronunciarse.

## Ley 18.216: lectura estructural, conversión y revocación

- **Lectura estructural completa** (`fuentes/ley-18216/estructura/ley.json`, informe en
  `docs/estructura-ley-18216-informe.md`): 55 artículos, 59 normas. Los tres
  conflictos candidatos son el patrón regla y excepción de los arts. 1, 4 y 8.
- **Los servicios en beneficio de la comunidad se imponen a 40 horas por 30 días
  (art. 12) pero se abonan a 8 horas por día al revocarse (art. 31).** Una pena de
  300 días son 400 horas; revocada con 399 horas cumplidas, el abono es de 49 días
  y quedan 251. La regla proporcional general del art. 26 daría 299 días de abono.
  Mientras no se completen las horas, el saldo nunca baja de cinco sextos de la pena.
- **La reclusión parcial dura lo mismo que la pena** (8 horas por día a 56 horas
  semanales).

## Código Procesal Penal: lectura estructural de los Libros I y II

- Libro I: 179 artículos; Libro II: 234 artículos (`fuentes/codigo-procesal-penal/estructura/`,
  informe en `docs/estructura-cpp-informe.md`). Sin remisiones rotas. Los dos
  conflictos candidatos son la regla y sus excepciones de la prisión preventiva
  (arts. 139 y 140 frente al 141).
- **Dato de la BCN:** los arts. 226 bis a 226 V (técnicas especiales de investigación,
  protección de agentes e informantes) vienen todos con el identificador `226`:
  27 artículos distintos comparten un id. La lectura del Libro II cubre por eso 208
  ids para 234 artículos, y esas normas quedan resumidas en una sola entrada.
- **Libros III y IV y transitorio:** con ellos la lectura estructural del Código
  Procesal Penal queda completa: 534 normas, sin remisiones rotas. Una primera
  versión mostraba siete antinomias entre el art. 364 ("son inapelables las
  resoluciones del tribunal de juicio oral") y las normas que conceden apelación.
  Eran un artefacto del modelo: se resolvieron anotando el tribunal de origen de
  cada resolución, como condiciones mutuamente excluyentes
  (`fuentes/codigo-procesal-penal/vocabulario.json`).
- **Medidas de seguridad (art. 481):** la medida no puede extenderse "más allá de la
  sanción … que hubiere podido imponérsele o del tiempo que correspondiere a la
  pena mínima probable". El texto no dice si las dos referencias son alternativas
  según la etapa o si rige la menor. Queda como pregunta abierta para la revisión
  jurídica.

## Validador de liquidaciones de remuneraciones (`Documentos/Liquidacion.lean`)

Tercer validador de documentos. A partir de una liquidación mensual detecta:

- sueldo bajo el ingreso mínimo proporcional a la jornada (art. 44);
- horas extraordinarias pagadas de menos (art. 32; valor hora con la fórmula de la
  Dirección del Trabajo);
- gratificación mensual inferior a la del art. 50;
- descuentos sobre los topes del art. 58, indicando cuándo el tope del 45 %
  depende de la lectura;
- impuesto único distinto del que resulta de la escala del art. 43 de la Ley de la
  Renta.
