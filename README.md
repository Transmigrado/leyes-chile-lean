<p align="center"><img src="docs/img/logo.png" alt="Leyes de Chile · Lean 4" width="260"></p>

# Leyes de Chile en Lean 4

Formalización de la legislación chilena en [Lean 4](https://lean-lang.org) para
**construir las leyes axiomáticamente y verificarlas mecánicamente**: encontrar
contradicciones, lagunas, ambigüedades y efectos no previstos de las reformas.

> Lean no verifica la ley: verifica nuestra *formalización* de la ley. El valor
> está en que formalizar obliga a hacer explícita cada decisión de
> interpretación, y Lean garantiza que las consecuencias de esas decisiones se
> sigan sin error.

## Qué se puede detectar

| Problema | Cómo se detecta |
|---|---|
| **Antinomia** (dos normas no desplazadas con consecuencias distintas) | `Regla.antinomia` |
| **Laguna** (ninguna norma se pronuncia) | `Regla.laguna` |
| **Ambigüedad** (dos lecturas razonables dan resultados distintos) | Parametrizar la lectura y comparar resultados |
| **Efecto de una reforma** | Probar equivalencia o encontrar el caso donde difieren |
| **Propiedades generales** ("nadie recibe menos de X") | Teoremas con cuantificador universal |

## Diseño

El derecho no es lógica clásica: es **derrotable**. Una norma especial desplaza a
la general, una posterior a la anterior y una superior a la inferior. Si cada
artículo se modela como un axioma independiente, aparecen contradicciones que
no existen. Por eso cada norma es una `Regla` con:

- `aplica`: el supuesto de hecho,
- `conclusion`: la consecuencia jurídica,
- `prioridad`: su peso (especialidad, posterioridad, jerarquía),
- `fuente`: el artículo de origen.

Los conceptos jurídicos abiertos ("buena fe", "causa justificada") se dejan como
**hechos de entrada** del caso, no se definen.

## Estructura

```
LeyesChile/
  Nucleo/
    Regla.lean       -- reglas derrotables, antinomias, lagunas, resolución
    Vigencia.lean    -- fechas y vigencia temporal de normas
  Trabajo/           -- Código del Trabajo
    Feriado.lean     -- arts. 67 y 68: feriado anual y progresivo
    PlazoFijo.lean   -- art. 159 n°4: contrato a plazo fijo
    Despido.lean     -- arts. 161-163, 168, 172: término e indemnizaciones
docs/
  hallazgos.md       -- ambigüedades y preguntas abiertas detectadas
```

## Resultados hasta ahora

- **Feriado (arts. 67-68)**: piso de 15 días, monotonía, tope de 10 años
  anteriores, "3 años = 1 día" probados como teoremas generales. Se detecta la
  ambigüedad de "más de un año de servicio".
- **Plazo fijo (art. 159 n°4)**: la formalización ingenua produce una antinomia
  aparente; con prioridad de la norma especial el sistema es consistente en
  todo el dominio verificado. Se prueban las reglas de transformación a
  indefinido.
- **Despido e indemnizaciones (arts. 161-163, 168, 172, 7° trans.)**: fracción
  de seis meses, tope de 11 años y su saturación, tope de 90 UF, escala de
  recargos. Se modela la ambigüedad sobre la base del recargo del art. 168
  (resuelta por la Corte Suprema en 2025) y se prueba que no hay recargo con
  menos de un año de servicio.

## Fuentes y cobertura

- `fuentes/normas.json` lista las normas a importar (por `idNorma` de la BCN).
- `scripts/importar_bcn.py` descarga el XML oficial de Ley Chile y extrae cada
  artículo con su ubicación y vigencia a `fuentes/<norma>/articulos.json`.
- Cada módulo Lean declara qué artículos formaliza con
  `-- @fuente codigo-trabajo: 161, 163, t7` (`t` = transitorio).
- `scripts/cobertura.py` cruza ambas cosas y genera [COBERTURA.md](COBERTURA.md).
- El workflow *Importar BCN y medir cobertura* corre en cada cambio y cada lunes,
  para detectar reformas.

## Compilar

```bash
# requiere elan: https://github.com/leanprover/elan
lake build
```

Cada push se verifica en GitHub Actions (compilación + ausencia de `sorry`).

## Parte web

Calculadoras verificadas y mapa de nodos interactivo, como páginas estáticas:

```bash
python3 -m http.server 8000 --directory web
# calculadoras: http://localhost:8000/   mapa de nodos: http://localhost:8000/grafo/
```

Cómo regenerarlas, comprobarlas y publicarlas en GitHub Pages: [`web/README.md`](web/README.md).

## Hoja de ruta

1. Completar el Libro I del Código del Trabajo (jornada, remuneraciones,
   indemnización proporcional de contratos por obra o faena).
2. Importar textos y versiones históricas desde la BCN (Ley Chile) para
   vincular cada `Regla` con su versión vigente.
3. Flujo asistido por IA: el modelo propone la formalización de un artículo,
   Lean la verifica y una persona valida la interpretación.
4. Comparar reformas: probar qué casos cambian entre dos versiones de una ley.
5. Otras áreas computables: impuesto a la renta, plazos procesales.

## Aviso

Proyecto experimental. Las formalizaciones son interpretaciones y no
constituyen asesoría legal.
