# Informe de la lectura estructural del Código Procesal Penal

Generado por `NORMA=codigo-procesal-penal scripts/estructura.py generar`. Verificado en Lean por
`LeyesChile/Estructura/CodigoProcesalPenal.lean`.

- Artículos leídos: **387**
- Normas extraídas: **387**
- Conflictos deónticos candidatos: **2** (0 antinomias, 1 resueltos por especialidad, 1 solapamientos)
- Remisiones a artículos inexistentes o derogados: **0**

## Clases de artículos

| Clase | Artículos |
|---|---:|
| procedimental | 171 |
| deontico | 159 |
| computable | 33 |
| organico | 10 |
| definicion | 10 |
| remision | 4 |

## Modalidades

| Modalidad | Normas |
|---|---:|
| obligacion | 128 |
| permiso | 97 |
| derecho | 39 |
| otra | 36 |
| prohibicion | 33 |
| plazo | 21 |
| competencia | 10 |
| definicion | 10 |
| sancion | 6 |
| nulidad | 4 |
| presuncion | 3 |

## Sujetos más regulados

| Sujeto | Normas |
|---|---:|
| tribunal | 102 |
| ministerio_publico | 73 |
| juez | 51 |
| otro:intervinientes | 31 |
| imputado | 22 |
| otro:policia | 21 |
| estado | 15 |
| victima | 11 |
| otro:querellante | 11 |
| otro:testigo | 11 |
| defensor | 5 |
| otro:funcionarios | 3 |
| otro:cualquier_persona | 2 |
| otro:denunciante | 2 |
| otro:establecimientos_de_salud | 2 |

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
