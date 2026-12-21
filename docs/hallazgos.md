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
