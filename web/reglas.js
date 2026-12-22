// Reglas del repositorio leyes-chile-lean traducidas a JavaScript.
// Cada función replica una definición Lean (se indica cuál). web/verificar.mjs
// comprueba que dan los mismos valores que los teoremas y ejemplos de Lean.

// ---- Fechas (Nucleo/Vigencia.lean, Nucleo/Plazos.lean) ----
export function dia0(anio, mes, dia) {            // Fecha.dia0 (días desde 1-1-1970)
  return Math.round(Date.UTC(anio, mes - 1, dia) / 86400000);
}
export function desdeDia0(n) {
  const d = new Date(n * 86400000);
  return { anio: d.getUTCFullYear(), mes: d.getUTCMonth() + 1, dia: d.getUTCDate() };
}
export function diaSemana(n) { return (n + 3) % 7; } // 0 = lunes
export function esHabil(calendario, feriados, n) {   // esHabil
  if (feriados.includes(n) || diaSemana(n) === 6) return false;
  return calendario === "judicial" ? true : diaSemana(n) !== 5;
}
export function sumarHabiles(calendario, feriados, d, k) { // sumarHabiles
  while (k > 0) { d += 1; if (esHabil(calendario, feriados, d)) k -= 1; }
  return d;
}

// ---- Indemnizaciones (Trabajo/Despido.lean) ----
const CORTE_7_TRANSITORIO = dia0(1981, 8, 14);     // fechaCorte7Transitorio
export function aniosComputables(meses) {          // aniosComputables
  return Math.floor(meses / 12) + (meses % 12 > 6 ? 1 : 0);
}
export function baseCalculo(remuneracion, valorUF) { // baseCalculo (tope 90 UF)
  return Math.min(remuneracion, 90 * valorUF);
}
export function iasLegal({ meses, remuneracion, valorUF, ingreso }) { // iasLegal
  if (meses < 12) return 0;
  const sinTope = dia0(ingreso.anio, ingreso.mes, ingreso.dia) < CORTE_7_TRANSITORIO;
  const anios = aniosComputables(meses);
  return baseCalculo(remuneracion, valorUF) * (sinTope ? anios : Math.min(11, anios));
}
export function sustitutivaAviso({ conAviso, remuneracion, valorUF }) { // sustitutivaAviso (art. 161)
  return conAviso ? 0 : baseCalculo(remuneracion, valorUF);
}

// ---- Finiquito (Trabajo/Terminacion.lean) ----
export function venceFiniquito(calendario, feriados, separacion) { // venceFiniquito
  return sumarHabiles(calendario, feriados, separacion, 10);
}

// ---- Impuesto único de segunda categoría (Renta/SegundaCategoria.lean) ----
// x en décimas de UTM; devuelve impuesto × 1.000 (mismas unidades que Lean).
const tramo = (x, a, b) => Math.max(0, Math.min(x, b) - a);
export function impuesto(x) {
  return 40 * tramo(x, 135, 300) + 80 * tramo(x, 300, 500) + 135 * tramo(x, 500, 700) +
    230 * tramo(x, 700, 900) + 304 * tramo(x, 900, 1200) + 350 * tramo(x, 1200, 3100) +
    400 * Math.max(0, x - 3100);
}
export function impuestoAgricola(x) { return 35 * Math.max(0, x - 100); }
// En pesos: renta y UTM en pesos.
export function impuestoPesos(renta, utm) {
  const x = renta * 10 / utm;                      // décimas de UTM (sin redondear)
  return impuestoReal(x) * utm / 10000;
}
function impuestoReal(x) {                         // misma escala, con decimales
  return 40 * tramo(x, 135, 300) + 80 * tramo(x, 300, 500) + 135 * tramo(x, 500, 700) +
    230 * tramo(x, 700, 900) + 304 * tramo(x, 900, 1200) + 350 * tramo(x, 1200, 3100) +
    400 * Math.max(0, x - 3100);
}
