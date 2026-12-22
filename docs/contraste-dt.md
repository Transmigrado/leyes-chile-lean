# Contraste de las lecturas con la Dirección del Trabajo y los tribunales

Para cada ambigüedad formalizada: qué lectura sigue la práctica, según qué
fuente y con qué grado de certeza. **Fuente primaria** = dictamen, ordinario o
sentencia; **secundaria** = prensa o sitio de divulgación que la cita. Las
secundarias deben confirmarse con el documento original.

| Hallazgo | Módulo | Lectura que sigue la práctica | Fuente | Tipo |
|---|---|---|---|---|
| Art. 58, tope del 45 % de los descuentos | `Trabajo/Remuneraciones.lean` | `direccionDelTrabajo`: el tope rige sólo para los descuentos voluntarios | Dirección del Trabajo (registrado al formalizar el módulo) | primaria |
| Ley Karin, cómputo de los "días" | `Trabajo/LeyKarin.lean` | días hábiles administrativos | Reglamento D.S. 21 de 2024, art. 1; Circular 04 de 2024 | primaria |
| Art. 177, "diez días hábiles" del finiquito | `Trabajo/Terminacion.lean` | lunes a sábado (calendario `judicial`), contando desde el día siguiente a la separación: los sábados no son inhábiles salvo que sean feriado (Código Civil, arts. 48 y 50) | Dirección del Trabajo, Dictamen 3866/42 de 07-10-2013 ([texto](https://dt.gob.cl/legislacion/1624/w3-article-102513.html)) | primaria |
| Art. 160 n.º 3, "igual período de tiempo" | `Trabajo/Terminacion.lean` | `mesCalendario` | JLT de Curicó, RIT O-208-2015, y doctrina (P. Irureta), citados por DerechoPedia | secundaria |
| Art. 160 n.º 3, "dos días seguidos" | `Trabajo/Terminacion.lean` | sin confirmar: la divulgación habla de "dos jornadas laborales consecutivas", lo que apunta a la lectura `laborales` | DerechoPedia | secundaria, por confirmar |
| Ley 19.728 art. 13, imputación del seguro de cesantía | `Cruces/SeguroCesantia.lean` | `corteSuprema`: sólo procede si el despido por el art. 161 es justificado | Corte Suprema (unificación de jurisprudencia) | primaria |
| Art. 162, nulidad del despido | `Jurisprudencia/TribunalConstitucional.lean` | el Tribunal Constitucional la ha considerado proporcional | STC 12.372-21 (5 votos contra 3) | primaria |

## Consecuencias para los validadores

- El validador de finiquitos informa `plazoDependeDeLectura` cuando un finiquito
  es tardío sólo contando los sábados como hábiles. Con la práctica de la
  Dirección del Trabajo (lunes a sábado), ese finiquito debe tratarse como
  tardío.
- Para el art. 160 n.º 3, la lectura del mes calendario es la que siguen los
  tribunales citados; la ventana de 30 días queda como lectura alternativa.

## Pendiente

- Obtener el texto de los dictámenes citados por fuentes secundarias y
  reemplazar la fuente.
- Revisión por un abogado laboralista.
