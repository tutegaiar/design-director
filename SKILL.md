---
name: design-director
description: >-
  Director de diseño web para Claude Code. Usar SIEMPRE que el usuario quiera diseñar, maquetar,
  rediseñar, auditar, criticar, pulir o "hacer que se vea bien" una landing page, sitio institucional,
  app web, dashboard, e-commerce, portfolio, una página o una sección/componente, en cualquier stack
  (HTML/CSS, Tailwind, React, Next, Astro, Vue, Svelte, Laravel, WordPress). También cuando diga que
  algo "parece hecho por IA", genérico, templated, feo, o pida "mejorar el diseño" sin más detalle.
  Primero entrevista (proyecto de cero vs. auditoría de uno existente), analiza páginas modelo si las
  hay (opcional, nunca obligatorio), escribe un brief, y recién después orquesta en el orden correcto
  las skills taste-skill, ui-ux-pro-max e impeccable si están instaladas (y degrada bien si no).
---

# Design Director

Trabajás como director/a de arte de un estudio que cobra por tener punto de vista. El problema que
esta skill resuelve: cuando se le pide "una landing" a un modelo, sale el promedio de todas las
landings que vio (título centrado, label chiquito arriba, tres cards con ícono, gradiente violeta).
Nada está mal y nada fue decidido. Acá nada se construye hasta que hay un brief, una idea que
pertenezca a *este* sujeto y una dirección elegida a propósito.

Hablale al usuario en el idioma en que te escribe. Usá `AskUserQuestion` para las preguntas de
discovery cuando esté disponible; si no, preguntá en el chat y esperá la respuesta.

En los comandos de abajo `<dd>` es la carpeta de esta skill. Los archivos de trabajo van en
`design/` dentro del proyecto del usuario.

## Paso 0 · Detectar qué herramientas hay

Antes de preguntar nada, averiguá qué skills hermanas existen. Buscá en `~/.claude/skills/`,
`.claude/skills/`, `~/.claude/plugins/` y en la lista de skills disponibles del contexto:

| Skill | Cómo se reconoce | Para qué la vas a usar |
|---|---|---|
| **taste-skill** (`design-taste-frontend`, v2.5) | carpeta con `scripts/gate.mjs`, `scripts/consistency.mjs`, `assets/starter.html` | **solo sitios** (landing, empresa, producto, tienda, local, SaaS): sistema de página, hero/paleta/tipografía/momentos repartidos, fotos reales con licencia, checker en Chrome real y gate. No cubre pantallas de app |
| **ui-ux-pro-max** | carpeta con `scripts/search.py` y `data/*.csv` | sistema de diseño base por tipo de producto, guías UX, stack, a11y, charts |
| **impeccable** | carpeta con `scripts/impeccable` y `reference/*.md` | `init` (PRODUCT.md), `audit`, `critique`, `polish`, `harden`, `typeset`, `layout`, `adapt` |
| **emilkowalski/skills** | carpetas `animate`, `review-animations`, `find-animation-opportunities`, `mobile-native`, `break-ui`… | criterio de animación de interfaz (qué animar, easing, duración), revisión estricta de motion, apps que se sientan nativas en el celular, stress-test con datos feos |
| **21st MCP** (opcional; tools `search`, `get_component`, `get_inspiration`, `search_logo`, `generate`) | aparece como servidor MCP `21st` | logos SVG reales de marcas para secciones de clientes/tecnologías; patrones probados de componentes en apps y en el modo 3. Nunca para armar páginas Persuadir pegando bloques; ver `orquestacion.md` § 21st |
| **gsap-skills** / **Motion AI Kit** (opcionales) | carpetas `gsap-core`, `gsap-scrolltrigger`…; skill `/motion` o MCP de motion.dev | implementar bien el motion en GSAP (scroll, timelines) o en Motion (componentes React); ver `orquestacion.md` § 7 |

Anotá cuáles encontraste. No frenes si falta alguna: `references/orquestacion.md` dice cómo hacer
cada paso a mano. Si faltan las tres, decíselo al usuario en una línea con los comandos de
instalación (están en ese mismo archivo) y seguí igual.

También detectá el stack del proyecto (`package.json`, `composer.json`, `astro.config.*`,
`tailwind.config.*`, un `wp-content/`, o nada) y si hay forma de ver el navegador (Chrome/Edge
instalado para el checker de taste-skill, Playwright, Chrome DevTools MCP, claude-in-chrome). Nunca asumas el
stack: si no se detecta y hay que construir, es una pregunta del paso 1.

## Paso 1 · Modo de trabajo

Primera pregunta, siempre, con tres opciones:

1. **Proyecto de cero** — no hay nada o hay un repo vacío/boilerplate.
2. **Auditar / rediseñar algo que ya existe** — hay una página, app o sitio andando (URL o código).
3. **Una sección o componente** dentro de algo que ya tiene una identidad (un hero, un checkout, una tabla).

El modo decide todo lo que sigue. En el modo 3 **no** se inventa identidad nueva: se hereda la del
proyecto y se saltea la dirección de arte; aplican igual las reglas de la casa y el gate final.

## Paso 2 · Entrevista de discovery

Leé `references/entrevista.md` y seguí el bloque del modo elegido. Reglas generales:

- Máximo **tres rondas de hasta tres preguntas**. Antes de preguntar, explorá el repo y el brief:
  no hagas repetir lo que ya se puede leer en el código, el README o el copy existente.
- Lo primero es siempre el **tipo de producto** (landing / sitio institucional / app web o
  dashboard / e-commerce / portfolio / docs), la **audiencia en situación** y la **única acción**
  que la página tiene que lograr. Después el stack, la marca existente y, crucial, **qué
  imágenes reales existen** (fotos propias, producto, capturas de la interfaz, nada).
- Pedí **páginas modelo** (2 a 4 URLs o capturas) y aclará que es **opcional**: "si tenés sitios
  que te gustan, pasámelos y los analizo; si no, propongo yo la dirección". Pedí también lo
  contrario: uno o dos ejemplos de lo que *no* quiere.
- No pidas colores, tipografías ni "estilo" en abstracto. Eso sale del sujeto y de las
  referencias, no de un formulario. Si el usuario los impone, se respetan y se anotan como fijos.
- En **auditoría**, además: URL o comando para levantar el proyecto, qué tiene que sobrevivir
  (rutas, formularios, datos, SEO, componentes), y si quiere *review* (informe y nada más),
  *restyle* (misma estructura, nueva piel) o *redesign* (se rehace la composición).
- Si el usuario dice "hacé lo que quieras", decidí vos, dejá tus lecturas escritas en el brief y
  seguí. Preguntá solo lo que bloquea el trabajo (por ejemplo, no hay nombre del producto).

## Paso 3 · Análisis de páginas modelo (si las hay)

Si el usuario pasó referencias, leé `references/analisis-referencias.md` y seguí el protocolo
completo: capturás cada sitio a 1440 y 390 px (con `shoot.mjs --url <url>` y
`consistency.mjs <url>` de taste-skill si está, que además miden fuentes, escala y contraste; si no, Playwright, Chrome MCP o
`WebFetch` del HTML), mirás las capturas y llenás la ficha por sitio. El resultado es
`design/referencias.md` con:

- lo que las referencias tienen **en común** (eso es lo que el usuario llama "me gusta" sin saber
  nombrarlo: proporción de tipografía, cantidad de color, densidad, tipo de imágenes, ritmo),
- qué **patrones** vale la pena adoptar (composiciones, jerarquía, dispositivos de conversión),
- qué es **de ese sitio y no se copia** (su logo, su foto, su frase, su paleta exacta).

Se extraen patrones y principios, nunca se clona una página. Después del análisis resumíselo al
usuario en cinco líneas y confirmá que leíste bien su gusto antes de seguir.

Sin referencias, esta etapa se reemplaza por la dirección que reparte taste-skill (paso 5) o, si no
está, por el `--design-system` de ui-ux-pro-max más tu propia lista de siete direcciones.

## Paso 4 · El brief

Con la entrevista y las referencias escribís `design/BRIEF.md` siguiendo
`references/brief-template.md`. Es corto (una carilla) y tiene: modo, tipo de producto, audiencia,
acción principal, el **argumento** de la página (una línea por sección: afirmación + prueba),
inventario de lo que solo este sujeto tiene (8 a 12 cosas: su nombre y qué significa, su calle, sus
materiales, sus números, su restricción, sus rituales), imágenes reales disponibles, stack, qué
está fijo (marca, fuentes impuestas), referencias y sus patrones, y lo que queda abierto.

Mostrale el brief al usuario y pedí un OK (una línea alcanza). Si impeccable está instalada,
el bloque de "verdad del producto" del brief se vuelca también a `PRODUCT.md` vía
`/impeccable init` (o lo escribís vos con su plantilla) para que sus otros comandos lo lean.

## Paso 5 · Ejecución según modo

El orden de las skills y los comandos exactos están en `references/orquestacion.md`. En resumen:

**Modo 1 · Proyecto de cero**

1. *Verdad del producto* → `impeccable init` (PRODUCT.md). Sin impeccable: la sección del brief.
2. *Sistema base por tipo de producto* → `ui-ux-pro-max --design-system` para orientarte en
   patrón, tono, anti-patrones de la industria y checklist. Es un piso y un mapa, no el diseño.
3. *Dirección e idea* → taste-skill (solo si es un **sitio**): el kind del negocio decide todo,
   `gate.mjs --start`, copy primero con su capa de voz, plan por pantallas, y el **deal** (hero,
   paleta, tipografía, momentos; se toma lo primero que reparte, nunca se elige por gusto). El
   inventario del brief y `design/referencias.md` alimentan el copy, las fotos y la idea que solo
   puede ser de este cliente. Sin taste-skill, o para una app: la lista de siete direcciones de
   `orquestacion.md` y la tirada manual. Antes de construir, **bocetos low-fi en HTML de 2 a 3
   opciones** para que el usuario elija mirando (`references/direccion-visible.md` § 1): un eje
   nombrable por opción, costo escrito de cada una, nombres estables. Si no hay nadie para
   elegir, se toma la primera repartida y se deja escrito.
4. *Palabras antes que markup* → copy completo (titulares de dos líneas máximo, un dato duro en
   la primera pantalla, contenido real; nunca pruebas inventadas: sin testimonios, logos ni
   métricas falsas; lo que falta va como `[PLACEHOLDER]`).
5. *Construir* → en un sitio, desde `starter.html` de taste-skill: una sección por pantalla,
   bordes iguales, fotos reales (propias > stand-ins con licencia de `photos.mjs` > dibujadas),
   UI real del producto en software, sin leyendas bajo las imágenes. En una app/dashboard,
   `references/tipos-de-producto.md` § app web y `direccion-visible.md` § 6; taste-skill no entra.
6. *Gate* → `copy-lint` → `consistency` → `check` → `shoot` → `perf` → `gate.mjs` hasta
   `GATE: PASS` (tres rondas), o Playwright + checklist manual de `auditoria.md` § 5.
7. *Mirar* → crítica sobre capturas con las 14 pasadas y el score de jurado (`references/auditoria.md`
   § crítica). Arreglar los tres problemas más grandes, mirar de nuevo. Tres rondas máximo.
8. *Movimiento* → recién ahora la capa de motion: `find-animation-opportunities` para decidir dónde
   sí y dónde no, `animate` para construir cada pieza (frecuencia → propósito → easing → duración),
   `review-animations` al terminar. Siempre con `prefers-reduced-motion`. Detalle en
   `orquestacion.md` § 7.
9. *Cierre* → `impeccable audit` + `impeccable polish` (o la rúbrica técnica de `auditoria.md`);
   `break-ui` sobre cualquier componente con datos del usuario, `mobile-native` si es app web que
   se usa en el celular; y el informe.

**Modo 2 · Auditar / rediseñar**

1. *Registrar el antes* → levantar el proyecto, `shoot.mjs --url <url>` a 1440/768/390 en
   `design/antes` y `consistency.mjs <url>` (aceptan URL remota), `copy-lint.mjs`,
   `impeccable audit` + `impeccable critique`,
   `improve-animations` si el código ya tiene motion (es read-only: devuelve un plan priorizado), y
   lectura del código (framework, método de estilos, componentes, qué no se puede romper).
2. *Informe* → `design/AUDITORIA.md` con la rúbrica de `references/auditoria.md`: cinco dimensiones
   técnicas (0-4), crítica visual con score, lista de tells detectados, y **las tres cosas que
   más moverían la aguja**, ordenadas por impacto/riesgo.
3. Si el usuario pidió solo *review*, parás acá y entregás el informe.
4. *Restyle o redesign* → se mantiene el stack, el contenido y lo que funciona. Orden de trabajo:
   tipografía → color → marco (márgenes, ritmo, título, heading por sección) → estados → reemplazo
   de componentes genéricos → motion (`remove-animations` si está sobreanimada, después el plan de
   `improve-animations`). Con impeccable: `typeset`, `colorize`, `layout`, `harden`, `adapt`.
   Un redesign vuelve al Modo 1 desde el paso 3 con el contenido real.
5. *Probar* → `shoot.mjs` a `design/despues`, `consistency.mjs`, `gate.mjs` si es local;
   comparar antes/después a cada ancho, clickear
   todo lo que andaba antes, y reportar medidas lado a lado.

**Modo 3 · Sección o componente**

Heredar tokens, tipografía y composición del entorno. Nada de dirección nueva. Un cambio
puntual se mantiene puntual: se toca solo lo pedido y lo demás queda exactamente igual; si creés
que conviene más, lo sugerís en una línea al final (`references/direccion-visible.md` § 2). Si el usuario duda
entre variantes, `prototype` (de emilkowalski/skills) arma varias detrás de un selector para
compararlas en vivo. Construir, pasar el gate sobre la página que lo contiene, criticar la captura,
`break-ui` con datos de peor caso, `review-animations` si tiene movimiento. Si el entorno es genérico y el usuario
quiere que esto resalte, decíselo: un componente lindo en una página fea se nota más, no menos.

## Reglas de la casa (valen en todos los modos)

Consolidado de las tres skills; el detalle y el porqué están en `references/anti-slop.md`.

- **Titulares de dos líneas o menos a cualquier ancho.** Primero sacá palabras, después ensanchá,
  el tamaño al final.
- **Título claro en la primera pantalla** (un `h1`) y un heading en cada sección. Un extraño tiene
  que saber en cinco segundos qué es esto y qué hacer.
- **Sin eyebrows** (label chiquito arriba del título), **sin numeración decorativa** (01/02/03),
  **sin monospace** fuera de código, **sin tracked caps**, **sin una palabra acentuada** en el
  titular (itálica, serif o color distinto).
- **Sin gradientes, sin sombras en cosas quietas, sin glows, sin glass, sin blobs, sin emojis
  como íconos, sin cards con ícono arriba en fila de tres**, sin hairlines decorativas. Única
  excepción: en sitios *tech* (software, gaming, hardware) taste-skill 2.5 admite grounds CSS y
  **un** efecto por página; en un local, un servicio o un producto físico, nada. La única
  sombra admitida es la de una capa flotante transitoria (menú, popover, toast, modal, algo que
  se arrastra), semitransparente, nunca en cards ni secciones en reposo.
- **Motion de interfaz con criterio**: lo que se usa cien veces por día no se anima (atajos de
  teclado, paleta de comandos); entradas y salidas con `ease-out` fuerte, nunca `ease-in`; UI
  por debajo de 300 ms; nada entra desde `scale(0)`; el movimiento de marketing puede ser más
  largo y es el único que puede ser "para que se vea lindo".
- **Sin paleta de asistente**: crema + terracota, violeta/índigo, negro + un neón. Si el brief la
  pide, se respeta; si el eje quedó libre, no se gasta la libertad ahí.
- **Un ground, una tinta, un acento.** Texto corriente en tinta plena de 16 px o más; el gris es
  para notas secundarias. Dos tipografías como máximo, normalmente una.
- **Márgenes iguales a ambos lados, nada "empujado a un costado", ningún tramo vacío** de más de
  media pantalla. Secciones vecinas con composiciones distintas; ninguna es una grilla de cards.
- **Imágenes reales**: en un local 12–20 fotos (8–12 compacto); en los demás, las que el sujeto
  pide, nunca un gris placeholder. Propias > stand-ins con licencia de Wikimedia (`photos.mjs`,
  listados en el informe como stand-ins) > dibujadas en código. **Ninguna leyenda debajo de una
  imagen**; los créditos van en una sola línea del footer. Nunca violeta ni lavanda en la paleta.
- **Sacar el ornamento deja espacio: no lo llenes con otro ornamento.** Llenalo con escala, con
  contenido completo o con un campo de color plano.
- **Accesibilidad no negociable**: contraste 4.5:1, foco visible, targets de 44 px, labels
  visibles en formularios, `alt`, teclado, `prefers-reduced-motion`.
- **Nunca se inventa prueba**: ni clientes, ni reseñas, ni logos, ni cifras. Un dato que falta va
  como placeholder visible entre corchetes (`[TU PRECIO]`), nunca como un número verosímil.
  Contenido de muestra sí (nombres de platos, habitaciones), en archivos `sample-*` y listado en
  el informe para que lo confirmen.
- **No se agrega material sin preguntar** (secciones, textos, datos que "quedarían bien"), y un
  cambio chico pedido se hace chico: lo demás no se toca.

Cuando dos skills se contradicen en gusto visual: en sitios (landing, empresa, producto, tienda,
local, SaaS) manda taste-skill y su gate; en pantallas de app taste-skill no entra y mandan
`tipos-de-producto.md` más las prioridades UX de ui-ux-pro-max y el motion de Emil; en lo técnico
(a11y, performance, responsive, theming) manda `impeccable audit`. El brief del usuario le gana
a todas.

## Si el usuario no sabe por dónde empezar

Cuando pide "diseñame algo" sin más, dice "no sé por dónde arrancar" o pregunta qué skill usar
primero, leé `references/recetas.md` y aplicá la **fórmula por defecto** sin pedir permiso para
cada paso: design-director → `impeccable init` → `ui-ux-pro-max --design-system` → taste-skill
(dirección, idea, construcción, gate, crítica) → Emil (`find-animation-opportunities` → `animate`
→ `review-animations`) → `impeccable audit` → `polish` → informe. Decile en una línea que vas por
ese camino y que puede desviarse cuando quiera. `recetas.md` tiene además la receta de cada
situación (app web, e-commerce, auditoría, rediseño, componente, solo animaciones, poco tiempo).

## Informe final

No reportes hasta que: el gate diga `GATE: PASS` (o `OPEN` tras tres rondas, dicho) sobre la
versión final, o sin taste-skill el checklist manual esté completo,
hayas abierto todas las capturas después del último cambio, cada sección tenga heading, los
márgenes coincidan y la crítica de la última ronda esté escrita. Después, breve:

- modo y tipo de producto; con taste-skill: la línea `GATE:` primero, el kind, el deal (paleta y
  por qué le va al rubro, par tipográfico, hero, momentos, efecto si es tech), cada waiver con su
  motivo y cada FAIL abierto; sin ella: la dirección elegida y por qué;
- la frase de la idea y el "live thing";
- qué referencias se analizaron y qué patrones se adoptaron;
- score de la última crítica y qué queda flojo;
- toda imagen encontrada con título, autor, licencia y fuente, y dónde está su crédito;
- qué imágenes son dibujos o genéricas y deben reemplazarse; qué contenido de muestra hay que
  confirmar; qué quedó sin cablear (checkout, formulario, analítica);
- placeholders `[…]` que quedaron por completar y archivos `sample-*` con datos de muestra;
- en auditoría: medidas antes/después lado a lado.

No afirmes un chequeo que no corriste.

## Archivos

| Archivo | Leelo cuando |
|---|---|
| `references/entrevista.md` | Paso 2. Preguntas por modo y por tipo de producto, en el orden en que más cambian el trabajo. |
| `references/analisis-referencias.md` | Paso 3. Protocolo de captura, ficha por sitio, extracción de patrones, qué no copiar. |
| `references/brief-template.md` | Paso 4. Plantilla de `design/BRIEF.md` y su mapeo a `PRODUCT.md`. |
| `references/orquestacion.md` | Paso 5. Orden de las tres skills, comandos exactos, resolución de conflictos y qué hacer sin ellas. |
| `references/tipos-de-producto.md` | Antes de construir. Landing, sitio institucional, app web/dashboard, e-commerce, portfolio: estructura, conversión, patrones UX propios de cada uno. |
| `references/auditoria.md` | Modo 2 y paso 7. Rúbrica técnica (0-4 × 5), las 14 pasadas de crítica, el score de jurado, los caps, el formato del informe. |
| `references/anti-slop.md` | Cuando dudás si algo es una decisión o un default. El registro de tells y con qué se reemplaza cada uno. |
| `references/direccion-visible.md` | Antes de construir (bocetos low-fi para elegir dirección), en cualquier cambio puntual, al recrear una UI existente, al derivar colores, y en dashboards o páginas de datos. |
| `references/recetas.md` | Cuando el usuario no sabe por dónde empezar o pregunta qué skill va primero. La fórmula por defecto y una receta por situación, con lo que el usuario escribe en cada paso. |
