// Mide cuánto se equivoca un modelo de IA validando finiquitos, contra la
// respuesta correcta certificada por Lean (LeyesChile/Experimento/Casos.lean).
//
// Modos:
//   completo    la IA recibe el finiquito y los artículos aplicables y entrega las observaciones.
//   extraccion  la IA sólo extrae los hechos a un formulario; las observaciones las calcula
//               el validador (réplica de Lean).
//
// Uso: ANTHROPIC_API_KEY=... node experimento/evaluar.mjs <modo> <modelo> [cantidad]
// Ejemplo: node experimento/evaluar.mjs extraccion claude-haiku-5-5 60
import { readFileSync, writeFileSync, mkdirSync } from "node:fs";
import { observaciones } from "./validador.mjs";

const [modo = "extraccion", modelo = "claude-haiku-5-5", cantidad] = process.argv.slice(2);
const CLAVE = process.env.ANTHROPIC_API_KEY;
// SIMULAR=1 reemplaza a la IA por una extracción perfecta (sacada de casos.json): prueba el
// arnés de punta a punta sin llamar a la API; el resultado debe ser 100 % de aciertos.
const SIMULAR = process.env.SIMULAR === "1";
if (!CLAVE && !SIMULAR) { console.error("Falta ANTHROPIC_API_KEY"); process.exit(1); }
if (!["completo", "extraccion"].includes(modo)) { console.error("Modo: completo | extraccion"); process.exit(1); }

// Precios en US$ por millón de tokens (entrada, salida, lectura de caché, escritura de caché).
const PRECIOS = {
  "claude-haiku-5-5": [0.10, 0.50, 0.01, 0.125],
  "claude-sonnet-5-5": [2, 10, 0.10, 2.5],
  "claude-opus-5-5": [4, 20, 0.20, 5],
};
const precio = PRECIOS[modelo] ?? [0, 0, 0, 0];

const casos = JSON.parse(readFileSync(new URL("./casos.json", import.meta.url), "utf8"))
  .slice(0, cantidad ? Number(cantidad) : undefined);
const texto = id => readFileSync(new URL(`./documentos/${id}.txt`, import.meta.url), "utf8");
const articulos = JSON.parse(readFileSync(new URL("../fuentes/codigo-trabajo/articulos.json", import.meta.url), "utf8"));
const art = id => articulos.find(a => a.id === id)?.texto.replace(/\s+/g, " ").trim() ?? "";

const CODIGOS_TXT = `Códigos de observación (usa sólo estos):
- IAS_INFERIOR: la indemnización por años de servicio pagada es menor que la que corresponde.
- AVISO_INFERIOR: la indemnización sustitutiva del aviso previo pagada es menor que la que corresponde.
- FUERA_DE_PLAZO_AMBAS: el finiquito se otorgó después de 10 días hábiles desde la separación, tanto contando lunes a sábado como lunes a viernes.
- PLAZO_DEPENDE_LECTURA: el finiquito está fuera de plazo con una de esas dos formas de contar los días hábiles y dentro de plazo con la otra.
- CAUSAL_161_CON_LICENCIA: se invocó el art. 161 (necesidades de la empresa o desahucio) estando el trabajador con licencia médica.
- FUERO_SIN_CAUSAL_AUTORIZABLE: el trabajador tenía fuero y la causal invocada no es de las que el juez puede autorizar (art. 159 N° 4 y 5, art. 160).
- DESPIDO_SIN_EFECTO_COTIZACIONES: había cotizaciones previsionales impagas al término (art. 162).
Días feriados en el período: 8 de diciembre de 2026, 25 de diciembre de 2026 y 1 de enero de 2027. Los días hábiles se cuentan desde el día siguiente a la separación. Sólo las indemnizaciones del art. 161 dan derecho a indemnización por años de servicio y aviso en un finiquito. Pagar más de lo que corresponde no es una observación.`;

const LEY = ["159", "160", "161", "162", "163", "172", "174", "177", "t7"]
  .map(id => `Artículo ${id}: ${art(id)}`).join("\n\n");

const sistemaCompleto = [
  { type: "text", text: `Eres un revisor de finiquitos chilenos. Aplica estrictamente estos artículos del Código del Trabajo:\n\n${LEY}\n\n${CODIGOS_TXT}`,
    cache_control: { type: "ephemeral" } },
];
const pedidoCompleto = doc => `Revisa este finiquito. Razona brevemente y termina con una línea <json>{"observaciones": [códigos]}</json>.\n\n${doc}`;

const sistemaExtraccion = [{ type: "text", text: `Extraes datos de finiquitos chilenos a un formulario. No calculas ni opinas: copias lo que dice el documento.` }];
const pedidoExtraccion = doc => `Completa este formulario con los datos del finiquito y responde sólo con <json>{...}</json>:
{"causal": "necesidades" | "desahucio" | "159-4" | "159-5" | "159-6" | "160-N" (N = número del art. 160) | "otra",
 "ingreso": "aaaa-mm-dd", "termino": "aaaa-mm-dd", "otorgamiento": "aaaa-mm-dd",
 "remuneracion": pesos, "valorUF": pesos, "iasPactada": pesos o 0, "conAviso": true|false,
 "iasDeclarada": pesos, "avisoDeclarado": pesos, "licencia": true|false, "fuero": true|false,
 "cotizacionesImpagas": pesos o 0}

${doc}`;

const FERIADOS = [{ anio: 2026, mes: 12, dia: 8 }, { anio: 2026, mes: 12, dia: 25 }, { anio: 2027, mes: 1, dia: 1 }];
const fecha = s => { const [anio, mes, dia] = String(s).split("-").map(Number); return { anio, mes, dia }; };
const mesesEntre = (a, b) => (b.anio - a.anio) * 12 + (b.mes - a.mes) - (b.dia < a.dia ? 1 : 0);
const causal = k => k === "necesidades" || k === "desahucio" ? { tipo: k }
  : /^(159|160)-\d+$/.test(k) ? { tipo: k.slice(0, 3), n: Number(k.slice(4)) } : { tipo: "otra" };
function hechosDesdeFormulario(f) {
  const ingreso = fecha(f.ingreso), separacion = fecha(f.termino);
  return { causal: causal(f.causal), meses: mesesEntre(ingreso, separacion), remuneracion: +f.remuneracion,
    valorUF: +f.valorUF, ingreso, iasPactada: +f.iasPactada || 0, conAviso: !!f.conAviso, separacion,
    otorgamiento: fecha(f.otorgamiento), feriados: FERIADOS, fuero: !!f.fuero, licencia: !!f.licencia,
    cotizacionesImpagas: +f.cotizacionesImpagas || 0, iasDeclarada: +f.iasDeclarada, avisoDeclarado: +f.avisoDeclarado };
}

async function llamar(system, contenido, maxTokens) {
  for (let intento = 0; intento < 6; intento++) {
    const t0 = Date.now();
    const r = await fetch("https://api.anthropic.com/v1/messages", {
      method: "POST",
      headers: { "x-api-key": CLAVE, "anthropic-version": "2023-06-01", "content-type": "application/json" },
      body: JSON.stringify({ model: modelo, max_tokens: maxTokens, system, messages: [{ role: "user", content: contenido }] }),
    });
    if (r.status === 429 || r.status >= 500) { await new Promise(s => setTimeout(s, 2000 * 2 ** intento)); continue; }
    const j = await r.json();
    if (!r.ok) throw new Error(`${r.status}: ${JSON.stringify(j)}`);
    return { texto: j.content.map(c => c.text ?? "").join(""), uso: j.usage, ms: Date.now() - t0 };
  }
  throw new Error("La API no respondió tras varios intentos");
}
const extraerJson = t => { const m = t.match(/<json>([\s\S]*?)<\/json>/); return JSON.parse(m ? m[1] : t); };

async function evaluar(c) {
  const doc = texto(c.id);
  const esperado = c.esperado.map(([k]) => k).sort();
  try {
    let obtenido, extra = {};
    if (modo === "completo") {
      const r = await llamar(sistemaCompleto, pedidoCompleto(doc), 3000);
      obtenido = [...new Set(extraerJson(r.texto).observaciones)].sort();
      extra = { uso: r.uso, ms: r.ms };
    } else {
      const iso = f => `${f.anio}-${String(f.mes).padStart(2, "0")}-${String(f.dia).padStart(2, "0")}`;
      const h = c.hechos, k = h.causal.tipo === "necesidades" || h.causal.tipo === "desahucio" ? h.causal.tipo : `${h.causal.tipo}-${h.causal.n}`;
      const r = SIMULAR ? { ms: 0, uso: null, texto: `<json>${JSON.stringify({ causal: k, ingreso: iso(h.ingreso),
        termino: iso(h.separacion), otorgamiento: iso(h.otorgamiento), remuneracion: h.remuneracion, valorUF: h.valorUF,
        iasPactada: h.iasPactada, conAviso: h.conAviso, iasDeclarada: h.iasDeclarada, avisoDeclarado: h.avisoDeclarado,
        licencia: h.licencia, fuero: h.fuero, cotizacionesImpagas: h.cotizacionesImpagas })}</json>` }
        : await llamar(sistemaExtraccion, pedidoExtraccion(doc), 600);
      const formulario = extraerJson(r.texto);
      obtenido = observaciones(hechosDesdeFormulario(formulario)).map(([k]) => k).sort();
      extra = { uso: r.uso, ms: r.ms, formulario };
    }
    return { id: c.id, esperado, obtenido, exacto: JSON.stringify(esperado) === JSON.stringify(obtenido), ...extra };
  } catch (e) {
    return { id: c.id, esperado, obtenido: null, exacto: false, error: String(e) };
  }
}

const resultados = [];
for (let i = 0; i < casos.length; i += 4) {
  resultados.push(...await Promise.all(casos.slice(i, i + 4).map(evaluar)));
  process.stdout.write(`\r${resultados.length}/${casos.length}`);
}
console.log();

// Métricas.
const porCodigo = {};
for (const r of resultados) {
  const obt = new Set(r.obtenido ?? []), esp = new Set(r.esperado);
  for (const k of new Set([...obt, ...esp])) {
    const m = porCodigo[k] ??= { vp: 0, fp: 0, fn: 0 };
    if (obt.has(k) && esp.has(k)) m.vp++; else if (obt.has(k)) m.fp++; else m.fn++;
  }
}
const costo = resultados.reduce((s, r) => s + (r.uso ? (
  (r.uso.input_tokens ?? 0) * precio[0] + (r.uso.output_tokens ?? 0) * precio[1] +
  (r.uso.cache_read_input_tokens ?? 0) * precio[2] + (r.uso.cache_creation_input_tokens ?? 0) * precio[3]) / 1e6 : 0), 0);
const exactos = resultados.filter(r => r.exacto).length;
const errores = resultados.filter(r => r.error).length;
const ms = resultados.filter(r => r.ms).map(r => r.ms).sort((a, b) => a - b);

const informe = [
  `# Experimento: ${modo} con ${modelo}`, ``,
  `- Casos: ${resultados.length}; sin respuesta válida: ${errores}`,
  `- **Finiquitos con todas las observaciones correctas: ${exactos} de ${resultados.length} (${(100 * exactos / resultados.length).toFixed(1)} %)**`,
  `- Costo: US$${costo.toFixed(4)} en total, US$${(costo / resultados.length).toFixed(5)} por finiquito`,
  `- Latencia mediana: ${ms.length ? (ms[Math.floor(ms.length / 2)] / 1000).toFixed(1) : "—"} s por finiquito`, ``,
  `| Observación | Aciertos | Falsas alarmas | Omitidas |`, `|---|---:|---:|---:|`,
  ...Object.entries(porCodigo).sort().map(([k, m]) => `| ${k} | ${m.vp} | ${m.fp} | ${m.fn} |`), ``,
  `Casos con diferencias: ${resultados.filter(r => !r.exacto).map(r => r.id).join(", ") || "ninguno"}`,
].join("\n");

mkdirSync(new URL("./resultados/", import.meta.url), { recursive: true });
const base = `./resultados/${modo}-${SIMULAR ? "simulado" : modelo}`;
writeFileSync(new URL(`${base}.json`, import.meta.url), JSON.stringify(resultados, null, 1) + "\n");
writeFileSync(new URL(`${base}.md`, import.meta.url), informe + "\n");
console.log(informe);
