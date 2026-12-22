# Experimento: ¿cuánto se equivoca la IA validando finiquitos?

Compara dos formas de validar finiquitos contra una **respuesta correcta
certificada por Lean**:

- **completo:** la IA recibe el finiquito y los artículos aplicables del Código
  del Trabajo, y entrega las observaciones.
- **extraccion:** la IA sólo copia los datos del finiquito a un formulario; las
  observaciones las calcula el validador formal.

## Piezas

| Archivo | Qué hace |
|---|---|
| `generar.mjs` | Crea 60 finiquitos ficticios con errores conocidos (montos, plazo, licencia, fuero, cotizaciones), su texto en `documentos/` y la respuesta correcta en `casos.json`. Es determinista: siempre genera el mismo conjunto. |
| `validador.mjs` | Réplica en JavaScript de `observaciones` de `LeyesChile/Documentos/Finiquito.lean`. |
| `../LeyesChile/Experimento/Casos.lean` | Generado: Lean comprueba que la respuesta correcta de los 60 casos es exactamente la de su validador formal. Si la réplica difiriera, la verificación en GitHub falla. |
| `evaluar.mjs` | Llama a la API de Claude, compara con la respuesta correcta y escribe un informe en `resultados/` con aciertos por finiquito, falsas alarmas y omisiones por tipo de observación, costo y latencia. |

## Cómo correrlo

Requiere una clave de la API de Anthropic.

- **En GitHub:** guardar la clave como secreto del repositorio con el nombre
  `ANTHROPIC_API_KEY` (Settings → Secrets and variables → Actions) y ejecutar el
  flujo **Experimento IA vs Lean** desde la pestaña Actions, eligiendo modo y
  modelo. El informe aparece en el resumen de la ejecución.
- **Local:** `ANTHROPIC_API_KEY=... node experimento/evaluar.mjs completo claude-sonnet-5-5`
- **Sin clave:** `SIMULAR=1 node experimento/evaluar.mjs extraccion simulado` reemplaza a
  la IA por una extracción perfecta y debe dar 100 %; sirve para probar el arnés.

Costo aproximado de una corrida de 60 finiquitos: menos de US$0,05 en modo
extracción con Haiku 5.5; del orden de US$1 a US$6 en modo completo con Sonnet
u Opus 5.5.

## Límites

Los finiquitos son ficticios y de formato uniforme; los reales son más variados,
así que la tasa de error de la extracción en documentos reales puede ser mayor.
El experimento mide el razonamiento jurídico y aritmético de la IA en
condiciones favorables.
