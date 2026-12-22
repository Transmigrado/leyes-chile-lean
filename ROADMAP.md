# Hoja de ruta

Marcar `[x]` al completar. Cada tarea de formalización termina con: código que
compila, teoremas sin `sorry`, entrada en `docs/hallazgos.md` si aparece algo, y
cobertura actualizada.

---

## Fase 0 — Infraestructura (prioridad: sin esto no escala)

- [x] **0.1 Importador BCN (Ley Chile).** Script que descarga el texto y las
      versiones históricas de una norma y lo guarda en `fuentes/<norma>/<artículo>.md`
      con fecha de versión. Corre en GitHub Actions o en local.
- [x] **0.2 Trazabilidad.** (`fuentes/trazabilidad.json`: versión del texto con que se formalizó cada artículo; `COBERTURA.md` avisa si cambia) Cada `Regla` y cada definición apunta a norma, artículo,
      inciso y versión. Convención actual: `-- @fuente codigo-trabajo: 161, 163, t7` por módulo; falta
      bajar al nivel de inciso y versión.
- [x] **0.3 Medidor de cobertura.** Script que cruza `fuentes/` con las anotaciones
      `@fuente` y genera `COBERTURA.md` (artículos formalizados / totales, por libro).
- [x] **0.4 Clasificación de artículos.** Etiquetar cada artículo como:
      computable, deóntico, procedimental (plazos), definición, remisión o
      programático (no formalizable).
- [x] **0.5 Núcleo deóntico.** Obligación / prohibición / permiso sobre conductas;
      detección de conflicto `O(p) ∧ F(p)` y de permisos vacíos.
- [x] **0.6 Núcleo de plazos.** Días hábiles vs. corridos, calendario de feriados
      legales, suspensión e interrupción de plazos.
- [ ] **0.7 Grafo de remisiones.** Extraer "conforme al artículo X" y detectar
      ciclos, remisiones a artículos derogados o inexistentes.
- [ ] **0.8 Pipeline asistido por IA.** Plantilla de prompt artículo → Lean, CI
      verifica, una persona marca la formalización como `validada`.
- [x] **0.9 Guía de estilo.** (`docs/guia-de-estilo.md`) Cómo modelar hechos, conceptos abiertos,
      excepciones y ambigüedades (`docs/metodologia.md`).

- [x] **Lectura estructural (nivel 1) de los 717 artículos vigentes** del Código del Trabajo
- [x] **Normalizar conductas** entre libros y repetir el análisis de conflictos
- [ ] Recuperar los artículos cortados en la fuente (38, 40 bis E, 152 ter D, 156). Verificado: el XML de la BCN viene cortado; el art. 38 completo está en el sitio de la SUSESO

## Fase 1 — Código del Trabajo, Libro I: contrato individual

- [x] Feriado anual y progresivo (arts. 67-68)
- [x] Contrato a plazo fijo (art. 159 n°4)
- [x] Indemnizaciones por término (arts. 161-163, 168, 172, 7° trans.)
- [x] Definiciones y contrato (arts. 1-12): empleador, trabajador, subordinación
      como concepto abierto
- [x] **Jornada (arts. 21-40 bis) + Ley 21.561 (40 horas).** Reducción escalonada
      45 → 44 → 42 → 40 horas: primer caso real de vigencia temporal
- [x] Horas extraordinarias (arts. 30-33): recargo del 50 %, máximo diario
- [x] Descansos y domingos (arts. 34-40)
- [x] **Remuneraciones y gratificación (arts. 41-52).** Art. 47 (30 % utilidades)
      vs. art. 50 (25 % con tope 4,75 IMM): dos regímenes alternativos
- [x] Protección de remuneraciones (arts. 54-62): descuentos y sus límites
- [x] Teletrabajo (arts. 152 quáter G y ss.)

## Fase 2 — Término del contrato (cerrar el capítulo)

- [x] Art. 159 n°5: obra o faena e indemnización proporcional
- [x] Art. 160: causales disciplinarias (como conceptos abiertos)
- [x] **Art. 162: aviso y nulidad del despido** (cotizaciones impagas):
      remuneraciones hasta la convalidación
- [x] Art. 168: plazo de caducidad (60 días hábiles, suspensión, máximo 90)
- [x] Arts. 169-178: pago, finiquito, compatibilidad de indemnizaciones (arts. 176 y 177)

## Fase 3 — Código del Trabajo, Libros II a V

- [x] Libro II: protección a la maternidad (pre/postnatal, fuero, sala cuna)
- [x] Libro II: Ley Karin (acoso laboral y sexual, procedimiento y plazos)
- [x] Libro III: sindicatos (quórums de constitución, fuero sindical)
- [x] Libro IV: negociación colectiva (plazos, votación de huelga, servicios mínimos)
- [x] Libro V: procedimiento laboral (plazos, recursos)

## Fase 3b — Constitución (después del Libro I)

La Constitución está por encima de las demás leyes: un conflicto con ella no
se resuelve por especialidad ni por fecha, sino a su favor.

- [x] Jerarquía de normas en el núcleo: rango de cada norma y un tipo de
      conflicto "posible inconstitucionalidad" cuando una ley contradice la
      Constitución
- [x] Cruces del art. 19 con el Código del Trabajo: libertad de trabajo (n.º 16)
      y derecho de sindicación (n.º 19), empezando por los hallazgos de los arts.
      227 (caducidad del sindicato en empresas pequeñas) y 152 quáter J
- [x] Quórums de aprobación de leyes y de reformas constitucionales, modelados
      por fecha (verificados en la fuente, porque cambiaron en reformas recientes)

- [x] Sentencias del Tribunal Constitucional (3 registradas) (después del art. 19 n.º 16):
      cumplimiento de plazos y quórums del procedimiento, conexión con las
      lecturas ya formalizadas, coherencia entre sentencias y validez lógica
      del razonamiento declarado. Empezar por sentencias sobre artículos ya
      formalizados del Código del Trabajo

## Fase 4 — Cruce entre leyes (donde están las contradicciones reales)

- [x] **Seguro de cesantía (Ley 19.728):** imputación del aporte del empleador a la
      indemnización del art. 163
- [x] Ley 16.744 (accidentes del trabajo) vs. licencias y despido
- [x] Ley 21.561 vs. jornadas especiales y excepciones del art. 22
- [x] Verificador de reformas: probar qué casos cambian entre dos versiones de un artículo
- [x] Búsqueda automática de conflictos entre normas de distintas leyes (Constitución × Código; faltan otras leyes) sobre los
      mismos hechos

## Fase 5 — Otras áreas

- [x] Ley sobre Impuesto a la Renta: tramos del impuesto de segunda categoría
- [x] Ley del Consumidor (19.496): garantía legal, derecho a retracto, plazos
- [x] Código Civil: capacidad, plazos, sucesión (mitad legitimaria, cuarta de
      mejoras, cuarta de libre disposición)

- [x] **Validador de documentos.** (finiquitos hechos) Extraer hechos y conclusión de un documento
      legal y probar que la conclusión es la que exige el modelo: finiquitos y
      cartas de despido primero; luego liquidaciones de sueldo, sentencias
      laborales, contratos de trabajo y contratos colectivos

## Fase 7 — Derecho penal

Gran parte de la aplicación de la ley penal es aritmética y procedimiento. Si hubo
delito, dolo o una circunstancia modificatoria es una calificación del tribunal:
entra como hecho, y Lean verifica lo que se sigue de ella. Todo uso fuera del
repositorio exige revisión por un penalista.

- [x] Importar Código Penal, Código Procesal Penal, Ley 18.216 y Ley 20.084
- [x] Escala y grados de las penas (CP arts. 21 a 59): coherencia de rangos, sin huecos ni traslapes
- [x] Determinación de la pena (CP arts. 62 a 69): atenuantes y agravantes; la pena nunca sale del marco legal
- [x] Concursos de delitos (CP arts. 74 y 75, CPP art. 351): comparación de los regímenes y la regla más favorable
- [x] Prescripción de la acción y de la pena (CP arts. 93 a 105), con suspensión e interrupción
- [x] Tentativa, frustración y participación (CP arts. 7 y 50 a 55)
- [x] Penas sustitutivas (Ley 18.216): requisitos de acceso
- [x] Responsabilidad penal adolescente (Ley 20.084): topes de pena por edad
- [x] Plazos del procedimiento penal (CPP)
- [x] Prisión preventiva y medidas cautelares (CPP arts. 139 a 155)
- [x] Lectura estructural del Código Penal (Libro I)
- [x] Validador de sentencias penales: la pena aplicada corresponde a los hechos declarados
- [x] Lectura estructural completa del Código Procesal Penal (560 artículos) y de la Ley 18.216
- [x] Revocación de penas sustitutivas (Ley 18.216, arts. 26 y 31)
- [ ] Revisión por un penalista

## Fase 6 — Validación y difusión

- [ ] Revisión de las formalizaciones por un abogado laboralista
- [x] Contrastar hallazgos con dictámenes de la Dirección del Trabajo (`docs/contraste-dt.md`; quedan fuentes secundarias por confirmar)
- [x] Informe de hallazgos (https://claude.ai/artifact/FFzSqCVFqEQHodAohN6Zx7)
- [x] Validadores de documentos: finiquito, sentencia penal y liquidación de remuneraciones
- [x] Calculadoras verificadas (`web/`; CI comprueba que coinciden con los valores de Lean)

## Fuera de este repositorio

- **Simulación de sociedades** (ciudades con habitantes que comercian y firman
  contratos sobre estructuras legales, sociales y económicas en Lean). Se
  desarrollará en un repositorio aparte, que usará este como base legal.
