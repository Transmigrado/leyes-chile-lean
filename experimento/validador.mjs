// Réplica exacta de `observaciones` de LeyesChile/Documentos/Finiquito.lean.
// generar.mjs escribe también un módulo Lean que comprueba, caso por caso, que
// esta réplica y Lean dan el mismo resultado: la respuesta correcta del
// experimento la certifica Lean, no este archivo.
import { dia0, sumarHabiles } from "../web/reglas.js";

export const CODIGOS = {
  IAS_INFERIOR: "iasInferiorALaLegal",
  AVISO_INFERIOR: "avisoInferiorAlDebido",
  FUERA_DE_PLAZO_AMBAS: "fueraDePlazoEnAmbasLecturas",
  PLAZO_DEPENDE_LECTURA: "plazoDependeDeLectura",
  CAUSAL_161_CON_LICENCIA: "causal161ConLicencia",
  FUERO_SIN_CAUSAL_AUTORIZABLE: "fueroSinCausalAutorizable",
  DESPIDO_SIN_EFECTO_COTIZACIONES: "despidoSinEfectoPorCotizaciones",
};

const esArt161 = c => c.tipo === "necesidades" || c.tipo === "desahucio";
const tope = (t, n) => (n <= t ? n : t);
const anios = m => Math.floor(m / 12) + (m % 12 > 6 ? 1 : 0);
const leq = (a, b) => a.anio * 10000 + a.mes * 100 + a.dia <= b.anio * 10000 + b.mes * 100 + b.dia;

export function iasQueCorresponde(h) {
  if (h.meses < 12) return 0;
  const base = tope(90 * h.valorUF, h.remuneracion);
  const sinTope = !leq({ anio: 1981, mes: 8, dia: 14 }, h.ingreso);
  const legal = base * (sinTope ? anios(h.meses) : tope(11, anios(h.meses)));
  return legal < h.iasPactada ? h.iasPactada : legal;
}
export function avisoDebido(h) {
  return !h.conAviso && esArt161(h.causal) ? tope(90 * h.valorUF, h.remuneracion) : 0;
}
const invocableConLicencia = c => !esArt161(c);
const autorizablePorJuez = c => (c.tipo === "159" && (c.n === 4 || c.n === 5)) || c.tipo === "160";

/** Devuelve la lista de observaciones como pares [código, datos]. */
export function observaciones(h) {
  const o = [];
  const ias = esArt161(h.causal) ? iasQueCorresponde(h) : 0;
  const av = avisoDebido(h);
  if (h.iasDeclarada < ias) o.push(["IAS_INFERIOR", [h.iasDeclarada, ias]]);
  if (h.avisoDeclarado < av) o.push(["AVISO_INFERIOR", [h.avisoDeclarado, av]]);
  const sep = dia0(h.separacion.anio, h.separacion.mes, h.separacion.dia);
  const otg = dia0(h.otorgamiento.anio, h.otorgamiento.mes, h.otorgamiento.dia);
  const fer = h.feriados.map(f => dia0(f.anio, f.mes, f.dia));
  const vj = sumarHabiles("judicial", fer, sep, 10), va = sumarHabiles("administrativo", fer, sep, 10);
  if (vj < otg && va < otg) o.push(["FUERA_DE_PLAZO_AMBAS", []]);
  else if (va < otg || vj < otg) o.push(["PLAZO_DEPENDE_LECTURA", []]);
  if (h.licencia && !invocableConLicencia(h.causal)) o.push(["CAUSAL_161_CON_LICENCIA", []]);
  if (h.fuero && !autorizablePorJuez(h.causal)) o.push(["FUERO_SIN_CAUSAL_AUTORIZABLE", []]);
  if (h.cotizacionesImpagas > 0) o.push(["DESPIDO_SIN_EFECTO_COTIZACIONES", [h.cotizacionesImpagas]]);
  return o;
}
