# Orquestación de taste-skill, ui-ux-pro-max, impeccable y emilkowalski/skills

> Escrito contra **tasteskill 2.5.1** (noviembre 2026), ui-ux-pro-max 2.x, impeccable 4.7 y la
> colección de Emil de noviembre 2026. Las cuatro cambian seguido. Si el `SKILL.md` instalado de
> alguna dice otra versión o un comando de acá falla, **leé ese `SKILL.md` entero y seguilo**: esta
> referencia dice *cuándo* y *para qué* usar cada una; el *cómo* exacto lo tiene cada skill.

## Qué es cada una, en una línea

| Skill | Naturaleza | Fuerte en | Floja en |
|---|---|---|---|
| **ui-ux-pro-max** | base de datos buscable + motor de reglas (Python, sin dependencias) | orientarse rápido por tipo de producto: patrón de landing, estilo, paleta, par tipográfico, anti-patrones de la industria, 119 guías UX, 22 stacks, charts, a11y | no construye ni mira el resultado; sus estilos sugeridos a veces traen sombras suaves, glass o gradientes que las otras dos prohíben |
| **taste-skill** (`design-taste-frontend`, v2.5) | un sistema de página (`starter.html`, `system.css`) + repartidores (hero, paleta, tipografía, momentos) + checker y **gate** en Chrome real (Node 22+) | sitios de empresa al nivel de figma.com / x.ai: el tipo de negocio decide todo (software · gaming · tech · product · service · place), una sección por pantalla, bordes iguales, fotos reales (stand-ins con licencia de Wikimedia si el cliente no tiene), UI real del producto en software, copy con voz propia y `copy-lint`, un checker de más de 100 reglas a 1440/1024/768/390 y un gate que bloquea el cierre hasta `GATE: PASS` | solo **sitios** (landing, empresa, producto, tienda, local, SaaS); **no cubre pantallas de app ni dashboards**; es cara (una página entera, cientos de miles de tokens); instala un hook de Stop en Claude Code que corre el gate al terminar cada turno |
| **emilkowalski/skills** | 16 skills de un design engineer (ex Vercel/Linear, autor de Sonner y Vaul) | el criterio de la animación de interfaz y los detalles invisibles: `animate` (decide en orden: ¿debe animar? → propósito → easing → duración → interrupción → salida), `review-animations` (estricta, "aprobar se gana"), `find-animation-opportunities` y `remove-animations` (read-only / solo resta), `animation-performance`, `mobile-native`, `break-ui`, `prototype`, `pick-ui-library`, `emil-design-eng` (la filosofía entera) | no dirige arte ni compone páginas; su gusto es el de producto (Linear, Vercel, Raycast): sombras semitransparentes, materiales, springs. En páginas de marketing manda taste-skill |
| **impeccable** | suite de 24 comandos + detector determinístico de 62 reglas | el principio (`init` → `PRODUCT.md`, `shape`) y el final (`audit`, `critique`, `polish`, `harden`, `adapt`, `optimize`); refinamientos puntuales (`typeset`, `layout`, `colorize`, `quieter`, `bolder`); modos persuadir/operar/leer/experiencia | su flujo de "concept-seed" y páginas de decisión es pesado; para la dirección de arte de una landing, taste-skill da mejor resultado |

Son complementarias porque atacan momentos distintos: **decidir** (ui-ux-pro-max),
**construir con punto de vista** (taste-skill en sitios; en apps, este archivo más Emil),
**afinar la interfaz y el movimiento** (Emil) y **asegurar calidad** (impeccable). El error
común es correr dos sobre el mismo paso y que se peleen.

## El orden (proyecto de cero)

```
 brief (esta skill)
   │
   ├─ 1. impeccable init ──────────────► PRODUCT.md        verdad del producto, sin estética
   │
   ├─ 2. ui-ux-pro-max --design-system ► design/base.md    patrón · estilo · paleta · tipo ·
   │                                                       anti-patrones · checklist  (es un MAPA)
   │
   ├─ 3. taste-skill: kind → gate --start → copy (fact sheet, voz) → plan por pantallas
   │       → deal (hero, paleta, tipografía, momentos) → bocetos low-fi para elegir
   │       + design/referencias.md y el inventario del brief pesan en lo que se construye
   │
   ├─ 4. construir desde starter.html (una sección por pantalla, fotos reales, UI real)
   │       ui-ux-pro-max --domain ux / --stack para dudas puntuales de implementación
   │
   ├─ 5. gate: copy-lint → consistency → check → shoot → perf → gate.mjs (GATE: PASS)
   ├─ 6. mirar: crítica de 14 pasadas + score sobre las capturas  ×3 máx
   ├─ 7. motion (taste-skill ya puso hero entrance, hover y momentos; Emil revisa y ajusta)
   │
   └─ 8. impeccable audit → polish → (harden si va a producción) → informe
```

Por qué este orden y no otro:

- `init` primero porque `PRODUCT.md` lo leen después `audit`, `critique` y `polish`: sin él,
  impeccable te va a ofrecer correr `init` en medio del cierre.
- `--design-system` **antes** del deal de taste-skill porque es barato (segundos) y te dice en
  qué cuadrante estás: qué patrón de conversión usa esta industria, qué evita, qué par
  tipográfico es razonable, qué checklist aplica. Con eso leés mejor lo que reparte taste-skill.
  Si lo corrés después, lo único que hace es contradecir una decisión ya tomada.
- taste-skill **reparte, no elige por gusto**: la primera paleta y el primer par tipográfico que
  imprime se toman salvo que choquen con el logo o las fotos del cliente (se dice en el plan).
  El design-system de ui-ux-pro-max no sirve para "volver a repartir hasta que salga lo que yo
  hubiera hecho"; sirve para leer el rubro.
- `audit`/`polish` al final porque juzgan la página construida; corridos antes, auditan un esqueleto.

## Comandos exactos

Rutas: `<taste>` = carpeta de taste-skill (contiene `scripts/gate.mjs`), `<uupm>` = carpeta de
ui-ux-pro-max (contiene `scripts/search.py`), `<imp>` = carpeta de impeccable (contiene
`scripts/impeccable`). Encontralas en el paso 0 de la skill. Corré todo desde la raíz del proyecto.

### 1. impeccable init

```
/impeccable init
```

Explora el repo, pregunta solo los huecos materiales (usuario, situación, mecanismo diferencial,
restricciones) y escribe `PRODUCT.md`. Ya tenés el brief: respondé las preguntas de `init` con el
brief y no lo hagas repetir al usuario. Si `init` pregunta por el stack en greenfield, la
respuesta está en *Fijos*. `init` **no** pide estética: no se la des.

Sin impeccable: escribí `PRODUCT.md` vos con la plantilla de `brief-template.md` § mapeo.

### 2. ui-ux-pro-max --design-system

```bash
python "<uupm>/scripts/search.py" "<tipo de producto> <rubro> <2–3 palabras clave>" \
  --design-system -p "<Nombre del proyecto>" --persist --output-dir .
```

- Ejemplos de query: `"bakery neighborhood local shop warm"`, `"B2B analytics dashboard internal"`,
  `"fashion ecommerce small brand"`, `"school institutional parents enrollment"`.
- Deja `design-system/<slug>/MASTER.md`. Copiá lo útil a `design/base.md`: el **patrón** de
  página (orden de secciones y dónde va el CTA), los **anti-patrones** de la industria, el
  **checklist** de pre-entrega. Tratá paleta y par tipográfico como *una opción razonable*, no
  como la decisión: la decisión la toma la dirección del paso 3.
- Dials opcionales: `--density 8` para dashboards, `--variance 2` para algo quieto, `--motion 3`
  para casi nada de animación.
- Consultas puntuales durante la construcción, una intención por query, 2–5 términos:
  `"error summary validation" --domain ux` · `"product card price variants" --domain ux` ·
  `"sticky add to cart mobile" --domain ux` · `"chip badge overflow" --stack html-tailwind` ·
  `"suspense streaming" --stack nextjs` · `"real-time dashboard" --domain chart`.
- Si devuelve 0 resultados, reintentá una vez más angosto; si sigue vacío, decí que la
  recomendación es un default general, no un match.

Sin ui-ux-pro-max: usá `tipos-de-producto.md` de esta skill para el patrón y los anti-patrones.

### 3. taste-skill: kind, copy, plan y deal

Leé **entero** el `SKILL.md` de taste-skill antes de este paso, y después `copy.md`,
`copy-voice.md`, `system.md`, `layout-v4.md` y `sections.md` (la skill lo pide antes de la primera
página). Lo de abajo es el resumen para saber qué viene. `<taste>` es su carpeta; todo se corre
**desde la carpeta del proyecto**.

**a) El tipo de negocio decide todo.** Mapeá el tipo de producto del brief a su tabla:

| Brief | page type | site-kind | kind |
|---|---|---|---|
| App, SaaS, IA, herramienta dev, fintech | software | software | software |
| Un juego | software | gaming | gaming |
| Hardware / dispositivo técnico | product | tech | tech |
| Cualquier otro producto físico (silla, bici, café en grano online) | product | other | product |
| Se contrata gente: clínica, estudio, agencia, oficio | service | other | service |
| La gente va al lugar: café, panadería, restaurante, hotel chico, tienda, gym | place | other | place |

"Tech" (software, gaming, tech) admite grounds CSS, un efecto shader y escenas; **todo lo demás es
fotos, color plano, tipografía e íconos reales**: cero WebGL, cero efectos. Un local de barrio es
`place` y lleva 12–20 fotos en la página completa (8–12 compacta, menos de 8 la página corta).

**b) Armar el gate antes de que exista la página.**

```bash
node <taste>/scripts/gate.mjs --start index.html --kind <kind> --category "<qué se vende>" --primary "<acción principal>"
# framework: --start http://localhost:5173/   o   --start dist/index.html --root dist
```

**c) Copy primero**, con su capa de copy: fact sheet del brief, tarjeta de voz en el plan, un
registro (`copy-registers.md`), los movimientos (`copy-moves.md`). El h1 nombra la categoría y
el comprador o el lugar; un dato duro en la primera pantalla; un sustantivo en cada heading;
botones como verbo + objeto. **Nada se inventa** salvo un nombre de marca acuñado (buscado antes)
y, en un `place`, horarios y precios plausibles marcados `data-assumed`. Acá entra el
**inventario del sujeto** del brief de design-director: la skill no lo pide, pero es de donde
sale el dato duro, la frase que solo puede ser de este cliente y las búsquedas de fotos.

**d) Plan por pantallas.** Línea 1: el kind. Línea 2: el deal, con una oración de por qué la
paleta le va al rubro. Después una línea por sección: id, su única idea, su imagen y de qué tipo
(objeto, uso, partes, mundo, slot, diagrama, tipografía), cuántas pantallas (1 o 2), qué sección
lleva un momento y por qué se mueve. Elegir las fotos **ahora** (`photos.md`): su cantidad fija
la longitud de un `place`.

**e) Repartir, nunca elegir por gusto.** Cada comando guarda historial para que las páginas
difieran:

```bash
node <taste>/assets/layout/deal.mjs --type <page type> --has <photo,ui,film,object,setting> --history .taste-skill/layout-history.json   # el hero
node <taste>/scripts/start.mjs deal --page <kind> --trade <rubro> --history .taste-skill/history.json   # 3 paletas del rubro + 3 pares tipográficos: tomar la primera
node <taste>/scripts/start.mjs css  --page <kind> --palette <id> --type <id> --radius soft --history .taste-skill/history.json
node <taste>/scripts/start.mjs brand --page place --bg "#.." --ink "#.." --accent "#.." --type <id> --radius soft   # colores propios del cliente, en vez de css
node <taste>/scripts/moments.mjs pick --page <kind> --count 1|2 --fits section,statement --photo --history .taste-skill/history.json
```

Más la tirada de nav / footer / cierre / ritmo / botones / marca con el one-liner que lista su
`SKILL.md` § 4.4 por kind (un `place` usa la línea de `sections.md` § 4). Reglas: `--has` solo con
activos que **realmente existen**; un producto sin fotos reparte con `--has photo` para sus
stand-ins; **nunca violeta** (se reparte de nuevo); radio `sharp` para fintech y dev tools,
`soft` por defecto, `round` para apps de consumo, cuadrado en un `place`. Todo el resultado va en
la línea 2 del plan y en el comentario al tope del `<body>`.

**f) Los bocetos para elegir** (`direccion-visible.md` § 1) van acá: con el hero repartido y las
tres paletas/pares que imprimió `start.mjs deal`, armá 2–3 bocetos low-fi de la primera pantalla
(uno con la primera paleta, otro con la segunda, uno con el hero alternativo si el deal dio dos
válidos) y que el usuario elija mirando. Si no hay nadie, se toma la primera, como dice la skill.

**Lo que ya no existe en 2.5** (por si lo ves citado en otro lado): `draw.mjs`, `inspect.mjs`,
`lint.mjs`, `assets.mjs`, `scenes.mjs`, la hoja de "tres direcciones" de 247 sitios, el run de
pantallas de app (`--app`), `critique.md` y `tells.md`. La crítica de 14 pasadas y el registro de
tells viven ahora en `auditoria.md` y `anti-slop.md` de design-director.

Fotos, íconos y UI real:

```bash
node <taste>/scripts/photos.mjs search "<query del inventario>"    # Wikimedia Commons: CC0 / CC BY / CC BY-SA / dominio público, JPEG grandes
node <taste>/scripts/photos.mjs fetch <ref>                        # descarga; también imprime el recorte 4:5 para el teléfono
node <taste>/scripts/photos.mjs credits index.html                 # la única línea de créditos del footer (lee la página)
node <taste>/scripts/icons.mjs scan index.html --out assets/icons --colour   # íconos reales a color (Gil Barbara, Simple Icons, Lucide) como SVG locales
```

`assets/ui/<nombre>/fragment.html` trae 19 fragmentos de UI de producto (chat, diff-review,
pipeline-board, stat, terminal-run…): se pegan en un `app-frame` y **se reescribe cada nombre,
número y logo al del cliente**. Un software muestra su propia UI, nunca un dashboard genérico.

Sin taste-skill, la dirección a mano (es lo que hace la skill por dentro):

1. Escribí la **página que esta categoría siempre hace** y su **opuesto predecible**. Las dos son
   la rutina; quedan afuera.
2. Del mundo del sujeto (su inventario, sus tradiciones gráficas, sus lugares, sus objetos
   impresos, cómo se veía su rubro antes de la web) listá **siete direcciones concretas**, cada
   una con: una línea de por qué resuena, su ground y colores principales, su voz tipográfica, su
   firma reconocible. Al menos tres familias de material distintas.
3. Tirá un dado honesto (`shuf -i 1-7 -n 3` o `node -e "..."`) y presentale al usuario esas
   **tres** como bocetos low-fi, con igual peso, más una "salida estándar" (la convención del rubro
   bien hecha, sin ironía) por si la prefiere. Que el dado reparta es lo que evita que caigas
   siempre en la primera de la lista.
4. Comprometé la elegida: estrategia de color (contenida / comprometida / paleta / empapada),
   claro u oscuro por escena de uso (quién, dónde, con qué luz), una o dos tipografías elegidas
   como objetos de ese mundo (no las de siempre: Inter, Space Grotesk, Playfair, DM Sans, Syne,
   Plus Jakarta…), primera pantalla descripta con precisión, firma de interacción.
5. Lo anotás en el brief § Dirección.

### 4. Construir

Con taste-skill 2.5: carpeta vacía → copiás `<taste>/assets` a `assets/` y partís de
`assets/starter.html`; proyecto existente → sus componentes toman el markup y las clases del
starter, con el kit en `public/assets`. Reglas de construcción (las nueve de la casa de su
`SKILL.md`): **una sección por pantalla** (el hero solo en la primera; cada sección 1 o 2
pantallas a 1440×900, sin que asome el heading de la siguiente); **bordes izquierdo y derecho
iguales**; **toda imagen renderiza** a 1440/1024/768/390; **ninguna leyenda debajo de ninguna
imagen** (créditos en una línea del footer); hover micro (card +2 px, foto zoom 1.02, botón que
pisa) que pone el kit y **no se quita**; el hero entra una vez al cargar (`data-enter`); uno o
dos momentos repartidos; íconos reales a color; direcciones sin número de puerta ni código
postal, teléfonos no reales, contactos en `.example`. Se copia solo el `<section class="hero">`
del hero repartido (`assets/layout/hero-<id>.html`), nunca su nav ni sus otras secciones.

Sin taste-skill, el orden que vale igual: tokens → hero a desktop y a 390 → cada sección con
contenido real (vecinas distintas) → imágenes en orden de preferencia → el live thing →
plenitud (cada pantalla de desktop es un póster) → el marco (márgenes iguales, título, heading
por sección) → estados y semántica (links y botones reales, foco, alt, teclado).

Si impeccable está: leé `<imp>/reference/craft-floor.md` justo antes de tocar UI. Tiene el piso de
calidad (contraste, profundidad, espaciado, tipo, estados, superficies del navegador: selección,
caret, scrollbar, foco) y los defaults que hay que reescribir en vez de suavizar.

### 5. Gate

Solo los scripts de la skill, uno por vez en primer plano, cada uno abre su propio Chrome
headless y sirve la página por http en 127.0.0.1 (nunca `file://`). `--profile` es una carpeta
de perfil de Chrome dentro de `.taste-skill/` del proyecto o del temp del sistema.

```bash
node <taste>/scripts/copy-lint.mjs index.html --kind <kind>                       # sin navegador, < 1 s; tells de copy
node <taste>/scripts/consistency.mjs index.html --widths 1440,1024,820,768,390 --rhythm-widths 1440,820,768,390 --profile .taste-skill/chrome-check --page <kind> --category "<qué se vende>" --primary "<acción>"
node <taste>/assets/layout/check.mjs --url index.html --profile .taste-skill/chrome-check --sizes 1440x900,1024x768,820x1180,768x1024,390x844 --shots shots/layout
node <taste>/scripts/shoot.mjs --url index.html --w 1440 --out shots/1440.png --profile .taste-skill/chrome-check   # y 1024, 820, 768, 390
node <taste>/scripts/perf.mjs index.html --profile .taste-skill/chrome-check
node <taste>/scripts/gate.mjs index.html                                           # checker a 1440/390 + 320 + copy-lint; termina en GATE: PASS|FAIL|OPEN|SETUP|ERROR|OFF
```

Arreglá cada FAIL (y cada WARN de copy-lint, o decí por qué queda); en las rondas de corrección
`consistency.mjs --quick --widths 1440,390`. El gate se repite hasta `GATE: PASS` o `GATE: OPEN`
(tres rondas). Un FAIL que juzgás falso se **exime** en `.taste-skill/waivers.json` con su motivo
(cinco como máximo); nunca se engaña al checker ni se editan los archivos del kit. Un fijo del
brief que el checker marca (un gradiente que pidió el cliente) es un waiver con "brief" de motivo.
Con build step, el gate sobre el **build** (`--root dist`, `out` en Next), no sobre el dev server.
Cuando el usuario dice "dejalo así", `gate.mjs --done "<lo que dijo>"` y se reportan los FAIL
abiertos. En Claude Code el gate también corre solo al terminar cada turno (hook de Stop).

Sin taste-skill: Playwright a los tres anchos y el checklist de `auditoria.md` § gate manual.

### 6. Mirar

Abrí **todas** las capturas de `shoot.mjs` y de `check.mjs --shots`. Crítica con las 14 pasadas y el score de
`auditoria.md`. Arreglá los tres problemas más grandes. Repetí. Tres rondas como máximo. Se juzgan
las imágenes: si algo se ve mal en la captura es real, diga lo que diga el código.

### 7. Motion

Capa de movimiento recién ahora: una firma, entradas escalonadas por sección (heading → texto →
imagen, 60–90 ms, 16–32 px), feedback en cada control, una imagen que se mueve. Solo `transform` y
`opacity`; todo con fallback `prefers-reduced-motion` que conserva el contenido. Nada que quede
oculto si falla el script.

Con taste-skill 2.5 la página **ya tiene** su capa base cuando llega acá: entrada del hero,
hover y press del kit, uno o dos momentos repartidos. Emil no la reemplaza: la revisa y ajusta
lo de interfaz (formularios, tabs, menú, toasts) y decide qué *no* animar. Nunca se quita el
motion del kit para "calmar" la página; el checker lo exige (`motion-layer`, `hero-enter`).

Tres capas, en este orden:

**a) Decidir** — `find-animation-opportunities` (emilkowalski) recorre la UI y propone con
valores exactos dónde sí y dónde no; es read-only. Para sitios, taste-skill ya repartió los
momentos (`moments.mjs pick`, `references/moments.md`, `motion.md`), e impeccable
`/impeccable animate` (u `overdrive` si el brief pide efectos extraordinarios). La regla de frecuencia de Emil pisa a todas: lo que se ve cien veces
por día no se anima; decenas de veces, se reduce; ocasional (modal, drawer, toast), animación
estándar; raro (onboarding, celebración), puede tener delight.

**b) Construir** — `animate` (emilkowalski) para cada pieza de interfaz: toma las decisiones en
el orden que importa (¿debe animar? → propósito → herramienta → propiedades → curva y duración →
cómo se interrumpe → cómo sale) y escribe la implementación. Valores que usa y que vale copiar:
entradas/salidas con `ease-out` fuerte (`cubic-bezier(0.23, 1, 0.32, 1)`), movimiento en pantalla
con `ease-in-out` fuerte (`cubic-bezier(0.77, 0, 0.175, 1)`), drawers con la curva de iOS
(`cubic-bezier(0.32, 0.72, 0, 1)`), nunca `ease-in` en UI; botón 100–160 ms, tooltip 125–200 ms,
dropdown 150–250 ms, modal/drawer 200–500 ms, UI siempre < 300 ms, marketing puede ser más largo;
nunca entrar desde `scale(0)`; `@starting-style` y transiciones CSS (interrumpibles) antes que
keyframes; salida más rápida que entrada; springs para gestos y arrastre, no para hover. Para la
pieza firmada de una página (scroll, timeline, texto) la API la pone la librería:
  - **GSAP** (`greensock/gsap-skills`: gsap-core, timeline, scrolltrigger, plugins, react,
    performance). Elegila para timelines, scroll-driven, animación de SVG/texto, o cuando el
    proyecto es vanilla, Astro, Vue o Svelte. Instalación:
    `npx skills add https://github.com/greensock/gsap-skills`
  - **Motion** (ex Framer Motion; skill + MCP oficial "Motion AI Kit", `/motion`). Elegila en
    React/Next cuando el movimiento es de componentes: layout animations, `AnimatePresence`,
    gestos, springs. Su *Performance Doctor* audita también CSS y GSAP. Instalación: guía en
    `https://motion.dev/docs/ai-kit-install` (la búsqueda de docs es gratis; springs CSS y
    auditoría requieren Motion+).
  - **CSS puro** cuando alcanza (entradas, hover, una transición): sin librería. Las scenes de
    taste-skill ya vienen en vanilla.

  No mezcles dos librerías en una misma página. Si el proyecto ya tiene una, se respeta.
  `pick-ui-library` (emilkowalski, solo si lo invocás) elige librería para toasts, command menu,
  drag and drop, charts, virtualización, etc., antes que inventar un componente a mano.

**c) Revisar** — `review-animations` (emilkowalski) sobre el diff: por defecto marca, aprobar se
gana. Si algo tartamudea, `animation-performance` (composite-only, main thread, `will-change`
con motivo, costo del blur, re-render por frame en React). Si es app web que se usa en el
celular, `mobile-native` (hover pegajoso, flash de tap, bug del 100vh, inputs que hacen zoom,
notch, carruseles). Y `break-ui` con datos de peor caso (nombres larguísimos, cero ítems, cifras
enormes, texto no latino) en todo componente que muestre datos del usuario.

Instalación de la colección de Emil: `npx skills@latest add emilkowalski/skills`.

Un conflicto a resolver por capa: taste-skill 2.5 **exige** hover en cards y fotos de un sitio
(regla 5 de su casa) y Emil dice "decenas de veces por día, reducir o quitar". No se
contradicen: la regla de frecuencia de Emil es de **apps que se usan horas**; un sitio se visita
una vez y el hover es parte de la lectura. En sitios manda taste-skill; en apps manda Emil.

### 8. Cierre con impeccable

```
/impeccable audit <target>      # técnico: a11y, performance, theming, responsive, integridad (0-4 cada uno)
/impeccable critique <target>   # UX: jerarquía, claridad, resonancia; con puntaje heurístico
/impeccable polish <target>     # pase final y alineación con el sistema
/impeccable harden <target>     # errores, i18n, overflow de texto, edge cases — si va a producción
/impeccable adapt <target>      # si el móvil quedó como desktop apretado
```

El detector de impeccable y `consistency.mjs` miden cosas parecidas con criterios distintos. Si uno
marca algo que el otro no, leé el hallazgo en contexto y decidí; no ignores a ninguno por sistema.

Sin impeccable: la rúbrica técnica de `auditoria.md` (cinco dimensiones 0–4) a mano, y Lighthouse
(`npx lighthouse <url> --only-categories=accessibility,performance,best-practices`) si hay Chrome.

## 21st MCP (catálogo de componentes), si está conectado

Es un servidor MCP (`21st`), no una skill: `search` y `search_logo` son gratis; `get_component` y
`generate` se pagan. Reglas para que sume y no reste:

- **`search_logo`** → sí, siempre que haya una lista real de marcas (clientes, tecnologías, medios
  de pago). SVG limpios en vez de logos bajados de Google. Nunca para inventar una franja de
  "confían en nosotros".
- **`search` / `get_inspiration`** → en pantallas de app (Operar) y en el modo 3, para un patrón
  probado de tabla, command menu, date picker, stepper, etc. Se adapta a los tokens del proyecto;
  no entra con su estilo.
- **`get_component` / `generate`** → **no** en páginas Persuadir (landing, marketing, home de
  tienda): un hero, tres cards y un pricing de catálogo es la página promedio que taste-skill
  existe para evitar. Ahí 21st es referencia para mirar, igual que una página modelo.
- Todo lo que entre de 21st pasa igual por el gate (`consistency.mjs`, `copy-lint.mjs`) y por
  `review-animations` si trae movimiento: el catálogo trae sombras, gradientes y glass que las
  reglas de la casa prohíben.

Instalación: `claude mcp add --transport http --scope user 21st https://21st.dev/api/mcp --header "x-api-key: <key>"`
(la key se crea en 21st.dev/mcp; nunca se commitea).

## Orden en auditoría (modo 2)

```
 1. antes:  shoot.mjs --url <url> a 1440/768/390 → design/antes  ·  consistency.mjs <url> --page <kind>
            (los dos aceptan una URL remota; el gate no)  ·  copy-lint.mjs  ·  impeccable audit + critique
            ·  improve-animations (Emil, read-only)
            + lectura del código (framework, método de estilos, componentes, qué sobrevive)
 2. informe: design/AUDITORIA.md  (rúbrica técnica + crítica + tells + top 3 por impacto/riesgo)
 3. review → fin.   restyle/redesign →
 4. ui-ux-pro-max --design-system (--keep lo que la marca fije) para el mapa del rubro
 5. restyle: tipografía → color → marco → estados → componentes genéricos reemplazados
            con impeccable: typeset → colorize → layout → harden → adapt, en ese orden
    redesign: taste-skill desde "argumento" con el contenido real y la misma stack
 6. después: shoot.mjs → design/despues  ·  consistency.mjs  ·  gate.mjs si es local
            ·  comparar a cada ancho  ·  clickear todo lo que andaba
 7. impeccable audit (de nuevo) → polish → informe con medidas antes/después
```

Nunca se migra de framework ni de librería de estilos en una auditoría. Revisá el archivo de
dependencias antes de agregar nada.

## Resolución de conflictos

| Conflicto típico | Quién manda | Por qué |
|---|---|---|
| ui-ux-pro-max sugiere "Soft UI / glassmorphism / sombras suaves" y taste-skill lo prohíbe fuera de tech | **taste-skill** en sitios | su checker lo mide; en un `place`/`service`/`product` son fotos, color plano y tipografía. En tech (software/gaming/hardware) taste-skill 2.5 sí admite grounds CSS y **un** efecto por página |
| ui-ux-pro-max dice "mínimo 44 px de target" y taste-skill no lo mide | **ui-ux-pro-max / impeccable audit** | lo técnico-accesible siempre se cumple; taste-skill no lo contradice, solo no lo mide |
| alguien quiere correr taste-skill sobre un dashboard o una pantalla de app | **no se corre** | taste-skill 2.5 solo hace sitios; una app se construye con `tipos-de-producto.md` § app web + `direccion-visible.md` § 6, ui-ux-pro-max para UX y stack, Emil para motion, impeccable para la técnica |
| impeccable `critique` quiere "más personalidad" y taste-skill ya repartió una dirección quieta | **el brief / la dirección elegida** | una dirección adoptada se ejecuta a fondo; "más personalidad" no es un hallazgo, es gusto |
| Emil recomienda sombra semitransparente para elevación y taste-skill prohíbe sombras en reposo | **las dos, por capa** | sombra solo en capas flotantes transitorias (menú, popover, toast, modal, algo arrastrado); nada en cards ni secciones quietas. Lo mismo con el blur: solo durante una transición para enmascararla, nunca en reposo |
| Emil (y Apple) usan springs y materiales translúcidos; taste-skill los lee como tells de app generada | **el modo de la superficie** | springs en gestos y arrastre de una app, sí; en hover de una landing, no. Glass: no, salvo fijo del brief |
| taste-skill exige hover y un momento de scroll; Emil dice que lo frecuente no se anima | **por superficie** | sitio (se visita una vez): taste-skill; app (se usa horas): Emil. El movimiento de marketing es de páginas Persuadir |
| el usuario pide un gradiente / una fuente de la lista negra / un eyebrow | **el usuario** | se anota como fijo en el brief, waiver en `.taste-skill/waivers.json` con "brief" de motivo, y se dice en el informe |
| dos herramientas dan medidas distintas de contraste | **la peor** | si una falla, falla |

Regla general: en **sitios** manda taste-skill en gusto y en el gate, impeccable en técnica,
ui-ux-pro-max informa, Emil ajusta la interfaz. En **pantallas de app** taste-skill no entra:
mandan `tipos-de-producto.md` + ui-ux-pro-max en UX, Emil en motion, impeccable en técnica. El
brief del usuario les gana a todas.

## Instalación (para pasarle al usuario si falta alguna)

```bash
# taste-skill (Node 22+, Chrome/Edge/Chromium instalado; sin API keys)
npx skills add https://github.com/Leonxlnx/taste-skill --skill "design-taste-frontend"
#   o como plugin de Claude Code:
/plugin marketplace add Leonxlnx/taste-skill
/plugin install taste-skill@taste-skill

# ui-ux-pro-max (Python 3, sin dependencias)
/plugin marketplace add nextlevelbuilder/ui-ux-pro-max-skill
/plugin install ui-ux-pro-max@ui-ux-pro-max-skill
#   o:  npm i -g ui-ux-pro-max-cli && uipro init --ai claude --global

# emilkowalski/skills (criterio de animación e interfaz; sin dependencias)
npx skills@latest add emilkowalski/skills

# impeccable (binario autocontenido; se descarga en el primer uso)
npx impeccable install          # desde la raíz del proyecto; después /impeccable init
#   o:
/plugin marketplace add pbakaus/impeccable   → /plugin → instalar Impeccable
```

Las tres se actualizan seguido y cambian flags y rutas. Si un comando de arriba falla, leé el
`SKILL.md` de esa skill tal como está instalado y seguilo; esta referencia resume, no reemplaza.
