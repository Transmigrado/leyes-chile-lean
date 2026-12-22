// Comprueba que web/reglas.js da los valores que prueban los módulos Lean.
import * as r from "./reglas.js";

const casos = [
  ["Despido: IAS del ejemplo (16 años, tope 11)", r.iasLegal({ meses: 15 * 12 + 8, remuneracion: 2000000, valorUF: 40000, ingreso: { anio: 2010, mes: 3, dia: 1 } }), 22000000],
  ["Despido: sustitutiva del aviso", r.sustitutivaAviso({ conAviso: false, remuneracion: 2000000, valorUF: 40000 }), 2000000],
  ["Despido: menos de 12 meses", r.iasLegal({ meses: 11, remuneracion: 2000000, valorUF: 40000, ingreso: { anio: 2026, mes: 1, dia: 1 } }), 0],
  ["Plazos: 21-12-2026 es lunes", r.diaSemana(r.dia0(2026, 12, 21)), 0],
  ["Finiquito: lunes a sábado", r.venceFiniquito("judicial", [r.dia0(2026, 12, 25), r.dia0(2027, 1, 1)], r.dia0(2026, 12, 21)), r.dia0(2027, 1, 4)],
  ["Finiquito: lunes a viernes", r.venceFiniquito("administrativo", [r.dia0(2026, 12, 25), r.dia0(2027, 1, 1)], r.dia0(2026, 12, 21)), r.dia0(2027, 1, 6)],
  ["Renta: 20 UTM", r.impuesto(200), 2600],
  ["Renta: 100 UTM", r.impuesto(1000), 126000],
  ["Renta: agrícola paga más con 30,8 UTM", r.impuesto(308) < r.impuestoAgricola(308), true],
  ["Renta: agrícola paga menos con 30,9 UTM", r.impuestoAgricola(309) < r.impuesto(309), true],
  ["Renta en pesos coincide con la escala", r.impuestoPesos(20 * 60000, 60000), 2600 * 60000 / 10000],
];

let fallas = 0;
for (const [nombre, obtenido, esperado] of casos) {
  const ok = obtenido === esperado;
  if (!ok) fallas++;
  console.log(`${ok ? "ok   " : "FALLA"} ${nombre}: ${obtenido}${ok ? "" : ` (Lean: ${esperado})`}`);
}
if (fallas) { console.error(`${fallas} diferencias con Lean`); process.exit(1); }
