# Informe de la lectura estructural del Código del Trabajo

Generado por `NORMA=codigo-trabajo scripts/estructura.py generar`. Verificado en Lean por
`LeyesChile/Estructura/CodigoTrabajo.lean`.

- Artículos leídos: **717**
- Normas extraídas: **2242**
- Conflictos deónticos candidatos: **241** (0 antinomias, 13 resueltos por especialidad, 228 solapamientos)
- Remisiones a artículos inexistentes o derogados: **3**

## Clases de artículos

| Clase | Artículos |
|---|---:|
| deontico | 224 |
| computable | 187 |
| procedimental | 174 |
| definicion | 67 |
| organico | 37 |
| remision | 24 |
| programatico | 4 |

## Modalidades

| Modalidad | Normas |
|---|---:|
| obligacion | 742 |
| permiso | 321 |
| otra | 236 |
| prohibicion | 227 |
| derecho | 193 |
| definicion | 159 |
| competencia | 120 |
| plazo | 115 |
| sancion | 62 |
| presuncion | 49 |
| nulidad | 18 |

## Sujetos más regulados

| Sujeto | Normas |
|---|---:|
| empleador | 648 |
| partes | 410 |
| trabajador | 304 |
| tribunal | 128 |
| sindicato | 88 |
| direccion_del_trabajo | 76 |
| juez | 66 |
| inspeccion_del_trabajo | 53 |
| organizacion_sindical | 38 |
| usuaria | 32 |
| estado | 27 |
| trabajadora | 27 |
| otro:directorio_sindical | 27 |
| otro:empresa_plataforma_digital | 24 |
| empresa_servicios_transitorios | 23 |

## Conflictos deónticos candidatos

Mismo sujeto y misma conducta, con modalidades opuestas (obligación o permiso
frente a prohibición) y condiciones comparables. *Antinomia*: mismas
condiciones. *Especialidad*: las condiciones de una incluyen las de la otra,
de modo que la más específica debería prevalecer. Cada candidato requiere
revisión jurídica.

### Antinomias y especialidad (13)

| Tipo | Norma A | Norma B | Sujeto | Conducta |
|---|---|---|---|---|
| especialidad | 22 inc. 1 (prohibicion) | 24 inc. 1 (permiso) | empleador | `exceder_jornada_maxima` |
| especialidad | 22 inc. 1 (prohibicion) | 29 inc. 1 (permiso) | empleador | `exceder_jornada_maxima` |
| especialidad | 22 inc. 1 (prohibicion) | 137 inc. 1 (permiso) | empleador | `exceder_jornada_maxima` |
| especialidad | 44 inc. 1 (permiso) | 44 inc. 2 (prohibicion) | partes | `fijar_forma_remuneracion` |
| especialidad | 57 inc. 1 (prohibicion) | 57 inc. 2 (permiso) | otro:acreedor | `embargar_remuneracion` |
| especialidad | 177 inc. 9 (obligacion) | 177 inc. 10 (prohibicion) | otro:institucion_previsional | `emitir_certificado_cotizaciones` |
| especialidad | 304 inc. 1 (permiso) | 304 inc. 2 (prohibicion) | partes | `negociar_colectivamente` |
| especialidad | 304 inc. 1 (permiso) | 304 inc. 3 (prohibicion) | partes | `negociar_colectivamente` |
| especialidad | 328 inc. 1 (obligacion) | 360 inc. 4 (prohibicion) | sindicato | `presentar_proyecto_contrato_colectivo` |
| especialidad | 339 inc. 2 (derecho) | 339 inc. 3 (prohibicion) | partes | `reclamar_proyecto_o_respuesta` |
| especialidad | 345 inc. 1 (derecho) | 362 inc. 1 (prohibicion) | trabajador | `declarar_huelga` |
| especialidad | 472 inc. 1 (prohibicion) | 476 inc. 1 (permiso) | partes | `interponer_recurso_de_apelacion` |
| especialidad | 507 inc. 1 (permiso) | 507 inc. 2 (prohibicion) | sindicato | `demandar_declaracion_de_unico_empleador` |

### Solapamientos (228)

Pares cuyas condiciones se cruzan sin incluirse: hay casos en que ambas normas
rigen a la vez. Agrupados por conducta; la mayoría responde a un patrón
conocido (un permiso general limitado por prohibiciones protectoras), y unos
pocos son preguntas abiertas (ver docs/hallazgos.md).

- **empleador · `despedir_trabajador`** — 102 pares. Permiten u obligan: 9, 160, 161, 140, 211-e. Prohíben: 174, 201, 161, 289, 215, 161-bis.
- **empleador · `exceder_jornada_maxima`** — 60 pares. Permiten u obligan: 29, 24, 137. Prohíben: 88, 28, 26, 25, 31, 24, 14, 149, 137, 145-c, 25-bis, 22-bis, 25-ter, 152-bis, 40-bis-a, 152-ter-d.
- **empleador · `deducir_de_remuneracion`** — 20 pares. Permiten u obligan: t4, 58, 199-bis. Prohíben: 58.
- **usuaria · `contratar_servicios_transitorios`** — 18 pares. Permiten u obligan: 183-ñ. Prohíben: 183-p.
- **partes · `pactar_horas_extraordinarias`** — 10 pares. Permiten u obligan: 31, 32, 149, 106, 40-bis-a. Prohíben: 24, 152-ter-j.
- **empleador · `contratar_menor_de_edad`** — 5 pares. Permiten u obligan: 14, 13. Prohíben: 15, 13, 18-quinquies.
- **partes · `modificar_descanso_previo_al_zarpe`** — 2 pares. Permiten u obligan: 23. Prohíben: 23.
- **partes · `pactar_interrupcion_jornada`** — 2 pares. Permiten u obligan: 34-bis. Prohíben: 34-bis.
- **trabajador · `negociar_colectivamente`** — 2 pares. Permiten u obligan: 364. Prohíben: 305.
- **empleador · `distribuir_jornada_semanal`** — 1 pares. Permiten u obligan: 149. Prohíben: 28.
- **partes · `fijar_forma_remuneracion`** — 1 pares. Permiten u obligan: 81. Prohíben: 44.
- **partes · `pagar_remuneracion_en_regalias`** — 1 pares. Permiten u obligan: 91. Prohíben: 91.
- **trabajador · `afiliarse_a_sindicato`** — 1 pares. Permiten u obligan: 214. Prohíben: 214.
- **sindicato · `celebrar_asamblea`** — 1 pares. Permiten u obligan: 255. Prohíben: 239.
- **sindicato · `presentar_proyecto_contrato_colectivo`** — 1 pares. Permiten u obligan: 332. Prohíben: 360.
- **partes · `interponer_recurso_de_apelacion`** — 1 pares. Permiten u obligan: 453. Prohíben: 472.

## Remisiones rotas

| Artículo | Inciso | Remite a |
|---|---:|---|
| 94 | 3 | 64-bis |
| 145-h | 1 | 64-bis |
| 199-bis | 6 | 375 |

## Normas externas más citadas

| Norma | Remisiones |
|---|---:|
| ley-16744 | 25 |
| cot | 11 |
| codigo-trabajo-1987 | 11 |
| ley-20422 | 10 |
| codigo-civil | 9 |
| ley-19620 | 9 |
| ley-19250 | 8 |
| dl-3500 | 6 |
| dfl-2-1967 | 6 |
| ley-18018 | 6 |
| ley-19759 | 6 |
| codigo-organico-de-tribunales | 4 |
| ley-1552 | 4 |
| constitucion | 3 |
| ley-19728 | 3 |
| dl-824 | 3 |
| dl-1446 | 3 |
| ley-7421 | 3 |
| ley-19010 | 3 |
| ley-19628 | 2 |
