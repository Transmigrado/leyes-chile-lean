# Formalización estructural (nivel 1)

El nivel 1 describe **qué dice** cada artículo sin modelar todavía sus cálculos:
quién está obligado, a qué, bajo qué condiciones, con qué excepciones y a qué
otros artículos remite. Con eso ya se pueden detectar mecánicamente:

- **conflictos deónticos**: una norma obliga o permite lo que otra prohíbe al
  mismo sujeto, bajo condiciones comparables;
- **remisiones rotas**: un artículo remite a otro que no existe o está derogado;
- **cobertura**: qué artículos ya tienen una lectura estructural.

El nivel 2 (semántica computable con teoremas, como `Trabajo/Despido.lean`)
se construye después sobre los artículos clasificados como `computable`.

## Archivos

- Entrada: `fuentes/codigo-trabajo/estructura/<parte>.json`, una lista de artículos.
- Validación: `python3 scripts/estructura.py validar <archivo>`
- Texto de los artículos: `python3 scripts/estructura.py texto <parte> [desde] [hasta]`
- Generación: `python3 scripts/estructura.py generar` produce
  `LeyesChile/Estructura/*.lean` y `docs/estructura-informe.md`.

Partes: `preliminar`, `libro-1`, `libro-2`, `libro-3`, `libro-4`, `libro-5`, `transitorios`.

## Formato

```json
[
  {
    "articulo": "67",
    "clase": "computable",
    "normas": [
      {
        "inciso": 1,
        "modalidad": "derecho",
        "sujeto": "trabajador",
        "conducta": "gozar_feriado_anual",
        "condiciones": ["antiguedad_mas_de_un_anio"],
        "excepciones": [],
        "remite_a": [],
        "cantidad": "15 dias_habiles",
        "resumen": "Feriado anual de 15 días hábiles con remuneración íntegra."
      }
    ]
  }
]
```

### `clase` del artículo (una)

| clase | cuándo |
|---|---|
| `computable` | fija montos, plazos, porcentajes, topes o fórmulas que se pueden calcular |
| `deontico` | impone obligaciones, prohibiciones o permisos sin cálculo |
| `procedimental` | regula pasos, trámites, recursos, plazos procesales |
| `definicion` | define conceptos |
| `organico` | crea o regula órganos y sus competencias |
| `remision` | se limita a remitir a otras normas |
| `programatico` | declaraciones de principio sin consecuencia verificable |

### `modalidad` de cada norma

`obligacion`, `prohibicion`, `permiso`, `derecho`, `definicion`, `competencia`,
`sancion`, `nulidad`, `presuncion`, `plazo`, `otra`.

- Una norma por inciso o por letra relevante. Un artículo puede tener varias.
- `derecho` es el derecho de un sujeto (el trabajador "tendrá derecho a…").
  Si el texto impone además un deber correlativo explícito al otro, agregar
  una `obligacion` aparte.
- `nulidad`: el texto declara nula una cláusula o acto.
- `sancion`: multas u otras consecuencias por infracción.

### Vocabulario

**`sujeto`** (quién debe, puede o tiene derecho), uno de:
`empleador`, `trabajador`, `trabajadora`, `partes`, `sindicato`,
`organizacion_sindical`, `comision_negociadora`, `empresa_principal`,
`contratista`, `subcontratista`, `empresa_servicios_transitorios`, `usuaria`,
`direccion_del_trabajo`, `inspeccion_del_trabajo`, `juez`, `tribunal`,
`ministerio`, `estado`, `otro:<nombre>` (por ejemplo `otro:mediador`).

**`conducta`**: verbo en infinitivo + objeto, en snake_case, sin artículos ni
tildes: `pagar_remuneracion`, `otorgar_feriado`, `despedir_trabajador`,
`exigir_certificado_embarazo`, `celebrar_contrato_plazo_fijo`. Usar el mismo
nombre para la misma conducta en todo el Código; antes de inventar uno, buscar
si ya existe con `python3 scripts/estructura.py conductas`.

**`condiciones` y `excepciones`**: predicados en snake_case sin tildes, como
`antiguedad_mas_de_un_anio`, `trabajadora_embarazada`, `empresa_mas_de_25_trabajadores`.
En `excepciones` también puede ir el id de un artículo que establece la excepción.

**`remite_a`**: ids de artículos del mismo Código (`"163"`, `"152-quater-g"`,
`"t7"`), o de otra norma con prefijo: `"ley-19728:13"`, `"constitucion:19"`,
`"codigo-civil:1545"`, `"dl-3500"` (norma completa).

**`cantidad`** (opcional): `"<número> <unidad>"`, con unidades `dias_habiles`,
`dias_corridos`, `dias`, `meses`, `anios`, `horas`, `porcentaje`, `uf`, `utm`,
`ingresos_minimos`, `remuneraciones`.

**`resumen`**: una oración propia, en español, de no más de 25 palabras. No
copiar el texto de la ley.

### Ids de artículos

Los ids son los de `fuentes/codigo-trabajo/articulos.json`: en minúsculas, con
guiones: `9-bis`, `145-a`, `152-quater-g`, `152-quater-ñ`, `183-ac`, `211-b-bis`;
transitorios con `t`: `t7`.

## Normalización y tipos de conflicto

`fuentes/codigo-trabajo/vocabulario.json` unifica sinónimos de conductas y
condiciones (p. ej. `exceder_jornada_ordinaria_semanal` → `exceder_jornada_maxima`)
y declara pares de condiciones **excluyentes** (`puertas_adentro` / `puertas_afuera`).
Los JSON de cada libro conservan el nombre original; la normalización se aplica
al generar.

Tipos de conflicto entre una norma que obliga o permite y otra que prohíbe la
misma conducta al mismo sujeto:

- **antinomia**: mismas condiciones;
- **especialidad**: las condiciones de una contienen las de la otra (la más
  específica prevalece);
- **solapamiento**: las condiciones se cruzan sin contenerse; existen casos en
  que ambas rigen y el texto no dice cuál prevalece.

## Jerarquía de normas

Cada `Norma` tiene un `rango`: `constitucion`, `ley`, `reglamento` o
`resolucion` (por omisión, `ley`). Si dos normas en conflicto tienen distinto
rango, el conflicto es de tipo `jerarquia` y prevalece la superior, cualquiera
sean sus condiciones: la especialidad sólo se aplica entre normas del mismo
rango. `posibleInconstitucionalidad` marca los conflictos de jerarquía en que
una de las normas es constitucional. En el JSON estructural, el campo opcional
`"rango"` tiene el mismo significado.

## Trazabilidad de versiones

`fuentes/trazabilidad.json` guarda, para cada artículo formalizado (anotado con
`@fuente`), la `fechaVersion` del texto de la BCN con que se formalizó. En cada
importación semanal, `scripts/cobertura.py` compara esa fecha con la del texto
recién importado y, si una reforma cambió el artículo, lo lista en
`COBERTURA.md` bajo "Artículos formalizados cuyo texto cambió desde entonces".
Después de revisar el módulo se ejecuta `python scripts/cobertura.py --registrar`.

## Mapa de nodos

`web/grafo/` es una página interactiva (React Flow) con tres vistas: módulos Lean y
sus `import`, artículos y los módulos que los formalizan (`@fuente`), y la red del
Código del Trabajo con remisiones y conflictos candidatos. Los datos se generan
con `python scripts/grafo.py` (`web/grafo/datos.json`); CI comprueba que estén al día.
