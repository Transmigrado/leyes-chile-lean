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
