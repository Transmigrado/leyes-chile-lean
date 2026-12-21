/-!
# Código del Trabajo — remuneraciones, gratificación, embargo y descuentos

Texto relevante (resumen):
* **Art. 44 inc. 3.** El sueldo mensual no puede ser inferior al ingreso mínimo;
  en jornadas parciales, al mínimo proporcional a la jornada ordinaria.
* **Art. 47.** Gratificación legal: no menos del **30 %** de las utilidades
  líquidas, repartido en proporción a lo devengado por cada trabajador.
* **Art. 50.** Alternativa: pagar el **25 %** de lo devengado en el año por
  remuneraciones mensuales, con tope de **4,75 ingresos mínimos** por trabajador.
* **Art. 57.** Las remuneraciones son inembargables, salvo en lo que exceda de
  **56 UF**. "Con todo", por pensiones alimenticias, delitos contra el empleador
  o remuneraciones adeudadas a trabajadores del deudor, puede embargarse
  **hasta el 50 %**.
* **Art. 58.** Inc. 1: descuentos **obligatorios** (impuestos, cotizaciones,
  cuotas sindicales, obligaciones con instituciones de previsión). Inc. 2:
  vivienda, ahorro y educación, con acuerdo escrito; los mutuos del empleador,
  hasta el **30 %**. Inc. 3: pagos de cualquier naturaleza con acuerdo escrito,
  hasta el **15 %**. Inc. 4: "cualquiera sea el fundamento", las deducciones no
  pueden exceder, en conjunto, del **45 %** de la remuneración total.

Los porcentajes se comparan sin dividir: `100 · parte ≤ p · total`.

## Ambigüedades modeladas

* **Art. 58 inc. 4.** Lectura literal ("cualquiera sea el fundamento": incluye
  los obligatorios) frente a la lectura de la Dirección del Trabajo (sólo los
  facultativos de los incs. 2 y 3). Se prueba que la literal produce una
  antinomia con el inc. 1 cuando los descuentos obligatorios superan el 45 %.
* **Art. 57.** ¿El 50 % especial reemplaza a la regla general o es un piso
  adicional? Se prueba que las lecturas difieren exactamente cuando la
  remuneración supera las 112 UF.
-/

namespace LeyesChile.Trabajo

-- @fuente codigo-trabajo: 44, 47, 50, 57, 58

/-! ## Sueldo mínimo (art. 44) -/

/-- El sueldo respeta el mínimo, proporcional a la jornada pactada. -/
def sueldoRespetaMinimo (sueldo ingresoMinimo jornadaPactada jornadaOrdinaria : Nat) : Bool :=
  decide (ingresoMinimo * jornadaPactada ≤ sueldo * jornadaOrdinaria)

-- Media jornada (21 de 42 horas) con un mínimo ilustrativo de $500.000: basta $250.000.
example : sueldoRespetaMinimo 250000 500000 21 42 = true := by decide
example : sueldoRespetaMinimo 249999 500000 21 42 = false := by decide

/-! ## Gratificación (arts. 47 y 50) -/

/-- Gratificación individual por el sistema del art. 50, en pesos. -/
def gratificacionArt50 (remAnual ingresoMinimo : Nat) : Nat :=
  if remAnual * 25 / 100 ≤ ingresoMinimo * 475 / 100 then remAnual * 25 / 100
  else ingresoMinimo * 475 / 100

/-- La gratificación del art. 50 nunca supera 4,75 ingresos mínimos. -/
theorem gratificacion_tope (r m : Nat) : gratificacionArt50 r m ≤ m * 475 / 100 := by
  unfold gratificacionArt50
  split <;> omega

/-- **El tope se alcanza con 19 ingresos mínimos anuales** (≈ 1,58 mensuales):
    desde ahí, ganar más no aumenta la gratificación del art. 50. -/
theorem gratificacion_satura (r m : Nat) (h : 19 * m ≤ r) :
    gratificacionArt50 r m = m * 475 / 100 := by
  unfold gratificacionArt50
  split <;> omega

/-! ## Embargo (art. 57) -/

/-- Lecturas posibles de la relación entre los dos incisos del art. 57. -/
inductive LecturaEmbargo where
  /-- El 50 % especial reemplaza a la regla general. -/
  | especialReemplaza
  /-- El acreedor especial puede usar la regla más favorable. -/
  | laMasFavorable
  deriving Repr, DecidableEq

/-- Monto embargable según la regla general: lo que excede de 56 UF. -/
def embargableGeneral (rem valorUF : Nat) : Nat := rem - 56 * valorUF

/-- Monto embargable según la regla especial: hasta la mitad. -/
def embargableEspecial (rem : Nat) : Nat := rem / 2

/-- Monto embargable para un crédito especial (alimentos, delitos, deudas laborales). -/
def embargableCreditoEspecial (l : LecturaEmbargo) (rem valorUF : Nat) : Nat :=
  match l with
  | .especialReemplaza => embargableEspecial rem
  | .laMasFavorable =>
      if embargableEspecial rem ≤ embargableGeneral rem valorUF
      then embargableGeneral rem valorUF else embargableEspecial rem

/-- **Hallazgo:** sobre 112 UF la regla general permite embargar más que la
    "especial", pensada para favorecer al acreedor de alimentos. -/
theorem general_supera_especial (rem u : Nat) (h : 112 * u < rem) :
    embargableEspecial rem < embargableGeneral rem u := by
  unfold embargableEspecial embargableGeneral
  omega

/-- Las dos lecturas coinciden hasta 112 UF… -/
theorem lecturas_embargo_coinciden (rem u : Nat) (h : rem ≤ 112 * u) :
    embargableCreditoEspecial .especialReemplaza rem u
      = embargableCreditoEspecial .laMasFavorable rem u := by
  simp only [embargableCreditoEspecial, embargableEspecial, embargableGeneral]
  split <;> omega

/-- …y difieren siempre por encima. -/
theorem lecturas_embargo_difieren (rem u : Nat) (h : 112 * u < rem) :
    embargableCreditoEspecial .especialReemplaza rem u
      < embargableCreditoEspecial .laMasFavorable rem u := by
  simp only [embargableCreditoEspecial, embargableEspecial, embargableGeneral]
  split <;> omega

-- Con UF de $40.000: $8.000.000 de remuneración → 4.000.000 vs. 5.760.000.
example : embargableCreditoEspecial .especialReemplaza 8000000 40000 = 4000000 := by decide
example : embargableCreditoEspecial .laMasFavorable 8000000 40000 = 5760000 := by decide

/-! ## Descuentos (art. 58) -/

/-- Descuentos de una liquidación, en pesos. -/
structure Descuentos where
  /-- Inc. 1: impuestos, cotizaciones, cuotas sindicales, créditos sociales. -/
  obligatorios : Nat
  /-- Inc. 2: mutuos otorgados por el empleador (tope 30 %). -/
  mutuosEmpleador : Nat
  /-- Inc. 2: otras cuotas de vivienda, ahorro y educación. -/
  viviendaEducacion : Nat
  /-- Inc. 3: pagos de cualquier naturaleza (tope 15 %). -/
  voluntarios : Nat
  deriving Repr, DecidableEq

/-- Lecturas del tope del 45 % del inc. 4. -/
inductive LecturaTope45 where
  /-- "Cualquiera sea el fundamento": todos los descuentos, obligatorios incluidos. -/
  | literal
  /-- Dirección del Trabajo: sólo los facultativos de los incs. 2 y 3. -/
  | direccionDelTrabajo
  deriving Repr, DecidableEq

/-- Suma sujeta al tope del 45 % según la lectura. -/
def sujetoAlTope (l : LecturaTope45) (d : Descuentos) : Nat :=
  match l with
  | .literal => d.obligatorios + d.mutuosEmpleador + d.viviendaEducacion + d.voluntarios
  | .direccionDelTrabajo => d.mutuosEmpleador + d.viviendaEducacion + d.voluntarios

/-- ¿Cumple la liquidación con los topes del art. 58? -/
def cumpleArt58 (l : LecturaTope45) (rem : Nat) (d : Descuentos) : Bool :=
  decide (100 * d.mutuosEmpleador ≤ 30 * rem) &&
  decide (100 * d.voluntarios ≤ 15 * rem) &&
  decide (100 * sujetoAlTope l d ≤ 45 * rem)

/-- **Antinomia bajo la lectura literal:** si los descuentos obligatorios (que el
    inc. 1 manda hacer) superan el 45 %, ninguna liquidación cumple el inc. 4. -/
theorem literal_imposible (rem : Nat) (d : Descuentos) (h : 45 * rem < 100 * d.obligatorios) :
    cumpleArt58 .literal rem d = false := by
  have h45 : decide (100 * sujetoAlTope .literal d ≤ 45 * rem) = false := by
    simp only [sujetoAlTope]
    exact decide_eq_false (by omega)
  unfold cumpleArt58
  rw [h45]
  simp

/-- Con la lectura de la Dirección del Trabajo siempre existe una liquidación
    válida: la que sólo practica los descuentos obligatorios. -/
theorem dt_siempre_posible (rem obl : Nat) :
    cumpleArt58 .direccionDelTrabajo rem ⟨obl, 0, 0, 0⟩ = true := by
  simp [cumpleArt58, sujetoAlTope]

/-- Bajo la lectura de la Dirección del Trabajo, si los únicos descuentos del
    inc. 2 son mutuos del empleador, el tope del 45 % es redundante: 30 % + 15 %. -/
theorem tope45_redundante (rem m v : Nat) (hm : 100 * m ≤ 30 * rem) (hv : 100 * v ≤ 15 * rem) :
    100 * sujetoAlTope .direccionDelTrabajo ⟨0, m, 0, v⟩ ≤ 45 * rem := by
  simp only [sujetoAlTope]
  omega

-- Ejemplo: $1.000.000 con $500.000 de obligatorios (incluye un crédito social).
example : cumpleArt58 .literal 1000000 ⟨500000, 0, 0, 0⟩ = false := by decide
example : cumpleArt58 .direccionDelTrabajo 1000000 ⟨500000, 0, 0, 0⟩ = true := by decide

end LeyesChile.Trabajo
