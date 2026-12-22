// Genera el conjunto de prueba del experimento: finiquitos ficticios con errores
// conocidos, su texto, la respuesta correcta y un módulo Lean que la certifica.
// Uso: node experimento/generar.mjs [cantidad]   (por omisión 60)
import { writeFileSync, mkdirSync } from "node:fs";
import { observaciones, iasQueCorresponde, avisoDebido, CODIGOS } from "./validador.mjs";

const N = Number(process.argv[2] ?? 60);
let semilla = 20261222;
const azar = () => (semilla = (semilla * 1103515245 + 12345) % 2147483648) / 2147483648;
const entre = (a, b) => a + Math.floor(azar() * (b - a + 1));
const elegir = xs => xs[Math.floor(azar() * xs.length)];

const FERIADOS = [{ anio: 2026, mes: 12, dia: 8 }, { anio: 2026, mes: 12, dia: 25 }, { anio: 2027, mes: 1, dia: 1 }];
const NOMBRES = ["Camila Rojas Fuentes", "Matías Soto Pérez", "Valentina Muñoz Lagos", "Benjamín Díaz Vera",
  "Javiera Torres Silva", "Tomás Herrera Castro", "Catalina Reyes Ortiz", "Diego Navarro Paredes"];
const EMPRESAS = ["Comercial Los Aromos SpA", "Servicios Andinos Ltda.", "Transportes Cordillera S.A.",
  "Inversiones Río Claro SpA", "Logística del Pacífico Ltda."];
const CAUSALES = {
  necesidades: "artículo 161 inciso primero del Código del Trabajo, necesidades de la empresa",
  desahucio: "artículo 161 inciso segundo del Código del Trabajo, desahucio",
  "159-4": "artículo 159 N° 4 del Código del Trabajo, vencimiento del plazo convenido",
  "159-6": "artículo 159 N° 6 del Código del Trabajo, caso fortuito o fuerza mayor",
  "160-1": "artículo 160 N° 1 letra a) del Código del Trabajo, falta de probidad",
  "160-3": "artículo 160 N° 3 del Código del Trabajo, inasistencia injustificada",
};
const causalDe = k => k === "necesidades" || k === "desahucio" ? { tipo: k } : { tipo: k.slice(0, 3), n: Number(k.slice(4)) };
const pesos = n => "$" + n.toLocaleString("es-CL");
const fechaTxt = f => `${f.dia} de ${["enero", "febrero", "marzo", "abril", "mayo", "junio", "julio", "agosto",
  "septiembre", "octubre", "noviembre", "diciembre"][f.mes - 1]} de ${f.anio}`;
const sumarDias = (f, k) => { const d = new Date(Date.UTC(f.anio, f.mes - 1, f.dia + k));
  return { anio: d.getUTCFullYear(), mes: d.getUTCMonth() + 1, dia: d.getUTCDate() }; };
const mesesEntre = (a, b) => (b.anio - a.anio) * 12 + (b.mes - a.mes) - (b.dia < a.dia ? 1 : 0);

const casos = [];
for (let i = 0; i < N; i++) {
  const clave = elegir(["necesidades", "necesidades", "necesidades", "desahucio", "159-4", "159-6", "160-1", "160-3"]);
  const separacion = { anio: 2026, mes: elegir([11, 12]), dia: entre(2, 28) };
  const ingreso = azar() < 0.15 ? { anio: entre(1976, 1981), mes: entre(1, 7), dia: entre(1, 28) }
    : { anio: entre(1995, 2025), mes: entre(1, 12), dia: entre(1, 28) };
  if (ingreso.anio * 100 + ingreso.mes >= 202512) ingreso.anio = 2025, ingreso.mes = 1;
  const h = {
    causal: causalDe(clave), meses: mesesEntre(ingreso, separacion),
    remuneracion: entre(5, 60) * 100000, valorUF: entre(39500, 40500), ingreso,
    iasPactada: 0, conAviso: azar() < 0.25, separacion, feriados: FERIADOS,
    fuero: false, licencia: false, cotizacionesImpagas: 0,
  };
  // Montos correctos, y luego los errores que se inyectan.
  h.iasDeclarada = iasQueCorresponde(h) * (clave === "necesidades" || clave === "desahucio" ? 1 : 0);
  h.avisoDeclarado = avisoDebido(h);
  h.otorgamiento = sumarDias(separacion, entre(3, 9));
  const errores = azar() < 0.25 ? 0 : entre(1, 3);
  for (let e = 0; e < errores; e++) {
    const tipo = elegir(["ias", "aviso", "plazo", "licencia", "fuero", "cotizaciones"]);
    if (tipo === "ias" && h.iasDeclarada > 0) h.iasDeclarada -= Math.min(h.iasDeclarada, h.remuneracion);
    if (tipo === "aviso") h.avisoDeclarado = 0;
    if (tipo === "plazo") h.otorgamiento = sumarDias(separacion, entre(12, 20));
    if (tipo === "licencia") h.licencia = true;
    if (tipo === "fuero") h.fuero = true;
    if (tipo === "cotizaciones") h.cotizacionesImpagas = entre(1, 9) * 100000;
  }
  const trabajador = elegir(NOMBRES), empresa = elegir(EMPRESAS);
  const texto = [
    `FINIQUITO DE CONTRATO DE TRABAJO`,
    ``,
    `En Santiago, a ${fechaTxt(h.otorgamiento)}, entre ${empresa}, en adelante "el empleador", y don(ña) ${trabajador}, en adelante "el trabajador", se otorga el siguiente finiquito:`,
    ``,
    `PRIMERO: El trabajador prestó servicios al empleador desde el ${fechaTxt(ingreso)} hasta el ${fechaTxt(separacion)}, fecha en que terminó la relación laboral por la causal del ${CAUSALES[clave]}.`,
    `SEGUNDO: La última remuneración mensual del trabajador fue de ${pesos(h.remuneracion)}. Valor de la Unidad de Fomento a la fecha de término: ${pesos(h.valorUF)}. No existe indemnización por años de servicio pactada en el contrato.`,
    h.conAviso ? `TERCERO: El empleador comunicó el término con a lo menos treinta días de anticipación.` : `TERCERO: El término se comunicó sin el aviso previo de treinta días.`,
    `CUARTO: El empleador paga en este acto al trabajador:`,
    `  - Indemnización por años de servicio: ${pesos(h.iasDeclarada)}`,
    `  - Indemnización sustitutiva del aviso previo: ${pesos(h.avisoDeclarado)}`,
    `  - Feriado proporcional: ${pesos(Math.round(h.remuneracion * 0.4))}`,
    h.licencia ? `QUINTO: Se deja constancia de que, a la fecha del término, el trabajador se encontraba con licencia médica vigente.` : `QUINTO: A la fecha del término el trabajador no se encontraba con licencia médica.`,
    h.fuero ? `SEXTO: El trabajador era director sindical con fuero vigente a la fecha del término. No se solicitó autorización judicial.` : `SEXTO: El trabajador no gozaba de fuero laboral.`,
    h.cotizacionesImpagas > 0 ? `SÉPTIMO: Según certificado de la institución previsional, a la fecha del término se adeudaban cotizaciones previsionales por ${pesos(h.cotizacionesImpagas)}.` : `SÉPTIMO: Las cotizaciones previsionales se encuentran íntegramente pagadas hasta el mes anterior al término.`,
    `OCTAVO: Las partes firman el presente finiquito ante ministro de fe en la fecha indicada al inicio.`,
  ].join("\n");
  const id = `caso-${String(i + 1).padStart(3, "0")}`;
  casos.push({ id, hechos: h, esperado: observaciones(h), texto });
}

mkdirSync(new URL("./documentos/", import.meta.url), { recursive: true });
for (const c of casos) writeFileSync(new URL(`./documentos/${c.id}.txt`, import.meta.url), c.texto + "\n");
writeFileSync(new URL("./casos.json", import.meta.url),
  JSON.stringify(casos.map(({ texto, ...c }) => c), null, 1) + "\n");

// Módulo Lean que certifica la respuesta correcta.
const F = f => `⟨${f.anio}, ${f.mes}, ${f.dia}⟩`;
const causalLean = c => c.tipo === "necesidades" ? ".necesidadesEmpresa" : c.tipo === "desahucio" ? ".desahucio"
  : `(.art${c.tipo} ${c.n})`;
const obsLean = ([k, d]) => d.length ? `(.${CODIGOS[k]} ${d.join(" ")})` : `.${CODIGOS[k]}`;
const lean = `import LeyesChile.Documentos.Finiquito

/-!
# Experimento: respuesta correcta certificada por Lean

Generado por \`experimento/generar.mjs\`; no editar a mano. Cada caso es un
finiquito ficticio del conjunto de prueba (\`experimento/documentos/\`). El
teorema comprueba que las observaciones esperadas del experimento son
exactamente las que entrega el validador formal de \`Documentos/Finiquito.lean\`.
-/

namespace LeyesChile.Experimento

open LeyesChile LeyesChile.Trabajo LeyesChile.Documentos

def feriadosExperimento : List Nat := [${FERIADOS.map(f => `Fecha.dia0 ${F(f)}`).join(", ")}]

def casos : List Finiquito := [
${casos.map(({ hechos: h }) => `  { despido := { causal := ${causalLean(h.causal)}, mesesServicio := ${h.meses}, remuneracion := ${h.remuneracion},
      valorUF := ${h.valorUF}, fechaIngreso := ${F(h.ingreso)}, iasPactada := ${h.iasPactada},
      conAvisoPrevio := ${h.conAviso}, declaradoInjustificado := false, sinMotivoPlausible := false },
    fechaSeparacion := ${F(h.separacion)}, fechaOtorgamiento := ${F(h.otorgamiento)},
    feriados := feriadosExperimento, tieneFuero := ${h.fuero}, conLicencia := ${h.licencia},
    cotizacionesImpagas := ${h.cotizacionesImpagas}, iasDeclarada := ${h.iasDeclarada}, avisoDeclarado := ${h.avisoDeclarado} }`).join(",\n")}
]

def esperados : List (List Observacion) := [
${casos.map(c => `  [${c.esperado.map(obsLean).join(", ")}]`).join(",\n")}
]

theorem respuestas_certificadas : casos.map observaciones = esperados := by native_decide

end LeyesChile.Experimento
`;
writeFileSync(new URL("../LeyesChile/Experimento/Casos.lean", import.meta.url), lean);
const dist = {};
for (const c of casos) for (const [k] of c.esperado) dist[k] = (dist[k] ?? 0) + 1;
console.log(`${casos.length} casos; sin observaciones: ${casos.filter(c => !c.esperado.length).length}`, dist);
