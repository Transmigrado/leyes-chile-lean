# Parte web

Dos páginas estáticas, sin servidor propio ni paso de compilación de JavaScript:

| Página | Archivo | Qué es |
|---|---|---|
| Calculadoras | `web/index.html` | Indemnización por despido, plazo del finiquito e impuesto de segunda categoría, con fórmulas comprobadas contra Lean. |
| Mapa de nodos | `web/grafo/index.html` | Módulos Lean, artículos que formalizan y red del Código del Trabajo (React Flow). |

Requisitos: Python 3 (para servir y regenerar datos) y, para las comprobaciones,
Node.js 18 o superior. Las librerías (React, React Flow, dagre y las fuentes) se
cargan desde CDN, así que el navegador necesita conexión a internet.

## Levantar en local

Desde la raíz del repositorio:

```bash
python3 -m http.server 8000 --directory web
```

y abrir en el navegador:

- Calculadoras: <http://localhost:8000/>
- Mapa de nodos: <http://localhost:8000/grafo/>

Las calculadoras también funcionan abriendo `web/index.html` directamente (doble
clic). El mapa de nodos **necesita** el servidor: carga `datos.json` con `fetch`,
y los navegadores bloquean eso para archivos abiertos con `file://`.

## Regenerar después de cambiar el código

| Si cambiaste… | Ejecuta | Actualiza |
|---|---|---|
| `web/reglas.js` o `web/plantilla.html` | `python3 scripts/construir_web.py` | `web/index.html` |
| módulos Lean, anotaciones `@fuente`, `fuentes/` | `python3 scripts/grafo.py` | `web/grafo/datos.json` |

`web/index.html` se genera a partir de `plantilla.html` e incluye dentro el código
de `reglas.js`; no se edita a mano.

## Comprobaciones

```bash
node web/verificar.mjs          # las fórmulas dan los mismos valores que prueba Lean
python3 scripts/construir_web.py && git diff --exit-code web/index.html
python3 scripts/grafo.py && git diff --exit-code web/grafo/datos.json
```

Las tres corren en cada cambio en GitHub (`.github/workflows/ci.yml`): la
verificación falla si una fórmula se aparta de Lean o si las páginas no están al
día. El importador semanal regenera `datos.json` cuando cambian los textos.

## Publicar en GitHub Pages (opcional)

Como son archivos estáticos, basta servir la carpeta `web/`:

1. En GitHub: **Settings → Pages → Build and deployment → Source: GitHub Actions**.
2. Agregar un flujo que publique `web/` con las acciones oficiales
   `actions/upload-pages-artifact` (con `path: web`) y `actions/deploy-pages`.

Las páginas quedarían en `https://transmigrado.github.io/leyes-chile-lean/` y
`…/grafo/`.
