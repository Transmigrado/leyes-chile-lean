# Guía de estilo y metodología

Cómo se formaliza una norma en este repositorio. Las reglas salen de lo que ha
funcionado en los módulos existentes; cada una remite a un ejemplo.

## 1. Un módulo por materia, con su fuente

- Cada archivo empieza con un comentario `/-! ... -/` que cita en palabras
  propias los artículos que formaliza (con artículo e inciso) y lista los
  **hallazgos** que el archivo prueba, cada uno con el nombre del teorema.
- La línea `-- @fuente <norma>: <artículos>` declara qué artículos cubre el
  módulo. `scripts/cobertura.py` la usa para medir el nivel 2. Los ids son los de
  `fuentes/<norma>/articulos.json` (`152-quater-j`, `t7`, `38-bis`).
- Los textos citados se verifican contra `fuentes/`, no contra la memoria.

## 2. Números y unidades

- Sólo `Nat`, sin `Float` ni `Rat`: todo se lleva a una unidad entera (pesos,
  minutos, décimas de UTM, milésimas de tasa) y se dice cuál en el comentario.
  Ejemplos: `Renta/SegundaCategoria.lean`, `Trabajo/HorasExtra.lean`.
- Las fracciones se comparan multiplicando en cruz (`CodigoCivil/Sucesion.lean`).
- Las fechas son `Fecha`; para comparar se usa `Fecha.clave` (aaaammdd) y para
  contar días `Fecha.dia0`.

## 3. Plazos

- Los plazos se calculan con `Nucleo/Plazos.lean`: `sumarHabiles` con el
  calendario `judicial` (lunes a sábado) o `administrativo` (lunes a viernes).
- Cuando la ley dice "días hábiles" sin decir cuáles, o sólo "días", se modelan
  **las lecturas posibles** y se prueba en qué fecha difieren
  (`Trabajo/Terminacion.lean`, `Trabajo/LeyKarin.lean`).

## 4. Ambigüedades y lecturas

- Una ambigüedad se modela como un tipo `Lectura...` con un constructor por
  interpretación, documentado con quién la sostiene (texto literal, Dirección
  del Trabajo, Corte Suprema).
- Se prueban dos cosas: en qué casos **coinciden** y un caso concreto en que
  **difieren** (`Trabajo/Remuneraciones.lean`, `Cruces/SeguroCesantia.lean`).
- No se elige una lectura como correcta: el teorema muestra la consecuencia de
  cada una.

## 5. Conceptos abiertos

- "Falta de probidad", "incumplimiento grave", "necesidades de la empresa" no se
  definen: entran como hechos (`Bool` o un constructor de `Causal`) que alguien
  califica. Lean verifica lo que se sigue de la calificación, no la calificación.

## 6. Vigencia temporal

- Las reformas se modelan por fecha (`Trabajo/Jornada.lean`,
  `Constitucion/Quorums.lean`, `Consumidor/Garantia.lean`). Si el texto
  importado está desactualizado, se dice en el módulo y en `docs/hallazgos.md`.

## 7. Jerarquía

- En el análisis deóntico, cada `Norma` tiene `rango`. Un conflicto entre rangos
  distintos es de `jerarquia`; con la Constitución, posible inconstitucionalidad.
  Lean no decide si algo es inconstitucional: prueba el hecho que habría que
  juzgar (`Cruces/Constitucion.lean`).

## 8. Pruebas

- Lean 4.15 sin Mathlib. Preferir `decide` para casos concretos y `omega` para
  aritmética lineal (admite `min`, `max`, `/` y `%` por constantes).
- Los productos no lineales se generalizan antes de `omega`
  (`generalize rem * d₁ = a at *`).
- Ninguna prueba con `sorry`: CI falla si aparece.
- Las funciones recursivas deben ser estructurales para que `decide` las evalúe;
  con muchos pasos, `set_option maxRecDepth 100000`.

## 9. Hallazgos

- Un hallazgo es un teorema más una entrada en `docs/hallazgos.md` que lo explica
  sin jerga de Lean. Se distingue entre lo probado (un hecho del modelo) y lo que
  queda para un abogado o un tribunal (una valoración).

## 10. Documentos

- Un documento legal se valida describiendo sus hechos y lo que declara, y
  devolviendo la lista exacta de observaciones (`Documentos/Finiquito.lean`). Una
  lista vacía significa coherencia con las reglas formalizadas, no que los hechos
  sean verdaderos.
