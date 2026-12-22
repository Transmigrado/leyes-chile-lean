# Informe de la lectura estructural del Código Procesal Penal

Generado por `NORMA=codigo-procesal-penal scripts/estructura.py generar`. Verificado en Lean por
`LeyesChile/Estructura/CodigoProcesalPenal.lean`.

- Artículos leídos: **534**
- Normas extraídas: **534**
- Conflictos deónticos candidatos: **2** (0 antinomias, 1 resueltos por especialidad, 1 solapamientos)
- Remisiones a artículos inexistentes o derogados: **0**

## Clases de artículos

| Clase | Artículos |
|---|---:|
| procedimental | 252 |
| deontico | 195 |
| computable | 49 |
| remision | 15 |
| organico | 12 |
| definicion | 11 |

## Modalidades

| Modalidad | Normas |
|---|---:|
| obligacion | 174 |
| permiso | 116 |
| otra | 79 |
| derecho | 49 |
| prohibicion | 45 |
| plazo | 32 |
| competencia | 12 |
| definicion | 11 |
| sancion | 7 |
| nulidad | 6 |
| presuncion | 3 |

## Sujetos más regulados

| Sujeto | Normas |
|---|---:|
| tribunal | 140 |
| ministerio_publico | 91 |
| juez | 71 |
| otro:intervinientes | 59 |
| estado | 27 |
| imputado | 24 |
| otro:policia | 21 |
| otro:corte_suprema | 13 |
| victima | 12 |
| otro:querellante | 12 |
| otro:testigo | 11 |
| otro:corte_de_apelaciones | 8 |
| defensor | 5 |
| otro:funcionarios | 3 |
| condenado | 2 |

## Conflictos deónticos candidatos

Mismo sujeto y misma conducta, con modalidades opuestas (obligación o permiso
frente a prohibición) y condiciones comparables. *Antinomia*: mismas
condiciones. *Especialidad*: las condiciones de una incluyen las de la otra,
de modo que la más específica debería prevalecer. Cada candidato requiere
revisión jurídica.

### Antinomias y especialidad (1)

| Tipo | Norma A | Norma B | Sujeto | Conducta |
|---|---|---|---|---|
| especialidad | 139 inc. 1 (permiso) | 141 inc. 1 (prohibicion) | tribunal | `ordenar_prision_preventiva` |

### Solapamientos (1)

Pares cuyas condiciones se cruzan sin incluirse: hay casos en que ambas normas
rigen a la vez. Agrupados por conducta; la mayoría responde a un patrón
conocido (un permiso general limitado por prohibiciones protectoras), y unos
pocos son preguntas abiertas (ver docs/hallazgos.md).

- **tribunal · `ordenar_prision_preventiva`** — 1 pares. Permiten u obligan: 140. Prohíben: 141.

## Remisiones rotas

Ninguna.

## Normas externas más citadas

| Norma | Remisiones |
|---|---:|
| codigo-penal | 2 |
| ley-18216 | 1 |
