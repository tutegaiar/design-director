# Dirección visible, cambios acotados y páginas de datos

Principios destilados de cómo los asistentes de diseño de producción (los artifact types de
diseño, design system y dashboard de Claude, y su skill de frontend) toman decisiones. Están
reescritos y adaptados; donde chocan con las reglas de la casa, mandan las reglas de la casa
(ver el final).

## 1. Que el usuario vea las direcciones antes de que construyas

taste-skill 2.5 reparte **en texto** un hero, tres paletas y tres pares tipográficos (y dice
"tomá el primero"). Sin taste-skill, la lista de siete direcciones de `orquestacion.md` reparte
tres. Para mucha gente el texto no alcanza para elegir: la gente elige mirando. Por eso, después
de repartir y **antes** de construir la página entera:

- Armá **2 a 4 bocetos low-fi en HTML**, uno por dirección, en `design/bocetos/<slug>.html`:
  solo la primera pantalla y una sección más, cajas y tipografía reales, el copy real del
  deck, el color comprometido en campos planos, **sin** imágenes definitivas (un rectángulo
  con el nombre de la foto que iría), sin motion. Veinte minutos por boceto, no más.
- Cada boceto explora un **eje que podés nombrar** ("archivo tipográfico" vs. "la foto manda"
  vs. "campo de color"). Cuatro matices de una misma estética no son una elección.
- Capturalos con `shoot.mjs --url` de taste-skill o con Playwright a 1440 y 390 y mostrale las capturas al usuario.
  **Fidelidad de decisión ≠ fidelidad de entrega**: para elegir alcanza con lo low-fi.
- En tu mensaje, para **cada** opción: por qué resuena con el sujeto y **cuál es su costo**
  (qué sección no sostiene bien, qué foto exige, qué pierde en móvil). Una lista donde solo tu
  favorita tiene argumentos es una votación arreglada.
- Los nombres de las opciones **no cambian**: lo que fue "Opción B" o "Archivo tipográfico"
  sigue siéndolo en todos los turnos. No renumeres ni renombres.
- Decidida una, **queda decidida**. No se reabre en la ronda de crítica salvo que el usuario
  lo pida.
- Si el usuario no está (sesión programada, "hacé lo que quieras"): elegí vos una dirección
  **nombrable**, decí cuál y por qué en el brief, y seguí. No termines un turno con una pregunta
  que nadie va a responder.

Cuando la dirección ya está decidida y el usuario pide **variantes para quedarse** (por ejemplo
tres heros distintos para la misma dirección), hacé tres o más que varíen en ejes distintos
(escala, relleno, textura, ritmo, capas, tratamiento del titular), no tres versiones de la
misma idea: variaciones atómicas que pueda mezclar.

Si hay Pencil, Paper o Figma conectados vía MCP, los bocetos pueden ir ahí en vez de a HTML.
La regla es la misma: baja fidelidad, un eje por opción, nombres estables, costo escrito.

## 2. Cambios acotados se mantienen acotados

Vale para el modo 3 y para cualquier pedido chico dentro de un modo 1 o 2:

- Si el usuario pide **un cambio puntual** (un texto, un color, un elemento), cambiá **solo
  eso**. Márgenes, fuentes, tamaños, posiciones, colores y contenido del resto quedan exactamente
  como estaban. No "aprovechés" para mejorar algo que no te pidieron.
- Si creés que un cambio más amplio ayudaría, terminá lo pedido y **sugerí** el resto en una
  línea. No lo apliques sin que lo pidan.
- Un rediseño, una dirección nueva o "hacelo de cero" es otra cosa: ahí sí se cambia en serio.
- **No agregues material sin preguntar**: secciones, páginas, textos o datos que "quedarían
  bien". El usuario conoce a su público mejor que vos. Si una sección se siente vacía, es un
  problema de composición, no de falta de contenido: se resuelve con escala y layout, no
  inventando. Mil "no" por cada "sí".
- Al agregar algo a una UI que ya existe, primero leé su **vocabulario visual** (paleta, tono
  del copy, estados hover y click, estilo de animación, patrón de cards y sombras, densidad) y
  seguilo. Lo nuevo no se tiene que notar como nuevo.

## 3. Recrear desde la fuente, no desde capturas

Cuando hay que reproducir una interfaz existente (una auditoría, "hacelo igual que la app"):

- Si el **código** es alcanzable (repo, archivos, design system adjunto), se construye desde
  ahí: se leen los componentes y estilos, se copian los assets que realmente usa, y se copian
  los **valores numéricos exactos** (paddings, radios, tamaños, interlineados), sin redondearlos
  a una grilla de 4/8 px ni a un default del framework.
- Las capturas son guía de alto nivel, no fuente. Reconstruir desde una captura da una
  aproximación que después hay que corregir dos veces.
- UIs de terceros (la app de otra empresa, su estructura de comandos, su identidad): no se
  recrean. Se entiende qué quiere lograr el usuario y se diseña algo propio.

## 4. Lo que no se sabe se marca, no se inventa

Complementa la regla "nunca se inventa prueba":

- Un dato que falta (precio, fecha, dirección, teléfono, cantidad) va como **placeholder
  visible** con corchetes: `[TU PRECIO]`, `[DIRECCIÓN]`, `[AÑO DE FUNDACIÓN]`. Nunca un número
  verosímil inventado: el usuario lo publica sin darse cuenta.
- El informe final lista todos los placeholders que quedaron.
- Datos de muestra en una app o dashboard (filas, nombres, montos): en un archivo o módulo
  cuyo nombre empiece con `sample-` y con un comentario que diga cómo se generaron. Y se dice
  en el informe cuáles son, porque el usuario puede pasarlos como reales.
- "Data slop": números, íconos o estadísticas que no sirven para nada ("+12 % este mes" sin
  período, "10.000 usuarios" sin fuente). Fuera.

## 5. Color con fórmula, no a ojo

Para cuando la dirección fija el *carácter* del color pero hay que derivar los valores:

- Blancos y negros **entonados**, nunca puros: un blanco con saturación por debajo de 0.02
  hacia el matiz de la paleta; un negro tintado igual.
- Acentos: **cero, uno o dos**, definidos en `oklch()` compartiendo croma y luminosidad y
  variando solo el matiz. Así armonizan solos y se pueden derivar de un color de marca sin
  inventar.
- Con marca existente: primero sus colores; si son demasiado restrictivos, se **derivan**
  vecinos armónicos en oklch, no se inventan nuevos.
- Colores que hay que distinguir entre sí (estados, series) difieren en **luminosidad**, no
  solo en matiz; preferí azul/naranja a rojo/verde.
- Donde más falla el contraste: gris de caption y rellenos de color con texto blanco encima.
  Oscurecé los dos.
- Dibujado como accesible aunque sea un mockup: `<button>`, `<a href>`, `<input>` con
  `<label>`; `aria-label` en botones de solo ícono; SVG decorativo con `aria-hidden`.

## 6. Páginas de datos: dashboards, informes, tableros

Suma a `tipos-de-producto.md` § app web. Las reglas vienen de dos hechos: **quien lee no vio
tu conversación, y los números cambian mientras tus palabras quedan.**

- Debajo del título, **una oración que diga qué dicen los números ahora**, y que se llene desde
  los datos (sube, baja, quién lidera), no escrita a mano una vez.
- Cada cifra principal con su **cambio con signo y el período de comparación**. El color del
  cambio dice si es **bueno o malo**, no si es positivo o negativo (un costo que baja es verde).
  Cada card dice su ventana ("Últimos 28 días").
- Una métrica se define en palabras llanas donde aparece por primera vez. Definiciones largas,
  en un `<details>` cerrado al pie.
- Una salvedad que cambia cómo se lee una cifra va **al lado de la cifra**, no en una nota al
  pie. Si dejaste una fuente afuera, decilo en la página y por qué.
- Líneas **punto a punto**: una curva suaviza y sugiere valores que los datos no tienen.
- Un lift o diferencia, con su intervalo, y si cruza cero.
- `font-variant-numeric: tabular-nums` en todo número alineado.
- **Estados**: esqueleto que reserva el espacio mientras carga (una página llena de "—" parece
  rota); mientras se re-consulta, lo viejo se atenúa (`opacity: .5`) para que no convivan
  números viejos con un filtro nuevo; un gráfico que falló dibuja "No se pudo cargar" en su
  lugar; `min-height` en cada caja de gráfico para que la página no salte al llegar cada uno.
- Gráficos como `<svg width="100%" viewBox>` (no ancho fijo), con `role="img"` y `aria-label`
  que diga qué muestra; márgenes medidos desde la etiqueta más ancha real; nunca etiquetas que
  se pisan (menos ticks antes que texto encimado).
- Tablas más anchas que el panel en un wrapper con `overflow-x: auto`, o se corre toda la
  página.
- Fechas: un string de solo fecha se parsea como medianoche UTC; sin formato explícito, alguien
  al oeste de UTC ve el día anterior. Siempre formateadas.
- Motion de entrada **una sola vez**, en el primer dibujado con datos, dentro de
  `prefers-reduced-motion: no-preference`; el código de dibujo se re-ejecuta con cada filtro y
  no tiene que volver a animar.
- Tres formas que se pueden elegir en vez del dashboard de tiles: **análisis visual** (un
  hallazgo, una oración alrededor de un número, después los gráficos cada uno bajo un heading
  que dice qué muestra), **scroll story** (capítulos cortos al lado de un gráfico fijo que cambia
  al scrollear) y **carta** (un texto a sus lectores con cada número dentro de su oración; sin
  tiles ni filtros). El tipo de pregunta decide la forma.
- Cierre: decí en una línea de dónde podrían salir los números en vivo (qué sistema, qué
  conector) y cuáles son de muestra.

## 7. Donde esta fuente choca con las reglas de la casa

Las guías de producción de las que sale este archivo recomiendan, para trabajo sin marca:
"mallas de gradiente, texturas de ruido, sombras dramáticas, transparencias en capas, grano",
y como par tipográfico neutro por defecto Inter + Space Grotesk. Las tres skills que orquesta
design-director prohíben exactamente eso (anti-slop.md: primera ola, "tipografías que
significan dejé de buscar"), y los datos de taste-skill respaldan la prohibición. **Mandan
las reglas de la casa.** Lo que sí se toma de esa misma guía: comprometerse con **una**
dirección nombrable y extrema (no un promedio), colores dominantes con acentos marcados antes
que paletas tímidas repartidas, composición que rompa la grilla (asimetría, superposición
nunca sobre texto, espacio negativo generoso **o** densidad controlada), y **un** reveal bien
orquestado antes que micro-interacciones esparcidas. Intencionalidad, no intensidad.
