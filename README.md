# design-director

Skill de Claude Code que actúa como director/a de diseño web: entrevista antes de construir,
analiza páginas modelo (opcional), escribe un brief y recién después orquesta en el orden correcto
[taste-skill](https://github.com/Leonxlnx/taste-skill),
[ui-ux-pro-max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill),
[impeccable](https://github.com/pbakaus/impeccable) y las skills de animación e interfaz de
[Emil Kowalski](https://github.com/emilkowalski/skills), degradando bien si alguna no está instalada.

Sirve para landings, sitios institucionales, apps web y dashboards, e-commerce, portfolios y docs,
en cualquier stack. Tiene dos modos principales: **proyecto de cero** y **auditoría / rediseño**
de algo existente, más un modo acotado para una sección o componente.

## Instalación

**Todo de una (recomendado en una máquina nueva):** instala design-director, taste-skill,
emilkowalski/skills, gsap-skills y ui-ux-pro-max en global, y configura el MCP de 21st si le pasás
la key. Pide Node 22+, Claude Code, Python 3 y Chrome/Edge.

```powershell
# Windows (PowerShell)
irm https://raw.githubusercontent.com/tutegaiar/design-director/main/install.ps1 | iex
```

```bash
# Linux / macOS
curl -fsSL https://raw.githubusercontent.com/tutegaiar/design-director/main/install.sh | bash
```

impeccable va por proyecto: `npx impeccable install` desde la raíz y `/impeccable init` en Claude Code.

**Solo esta skill, con el CLI de skills:**

```bash
npx skills add https://github.com/tutegaiar/design-director
```

**A mano, global (todos tus proyectos):**

```bash
git clone https://github.com/tutegaiar/design-director ~/.claude/skills/design-director
```

**A mano, solo en un proyecto:**

```bash
git clone https://github.com/tutegaiar/design-director .claude/skills/design-director
```

Reiniciá la sesión de Claude Code después de instalarla.

## Skills hermanas (opcionales, pero es lo que la hace potente)

```bash
# taste-skill (Node 22+, Chrome/Edge/Chromium)
npx skills add https://github.com/Leonxlnx/taste-skill --skill "design-taste-frontend"

# ui-ux-pro-max (Python 3)
/plugin marketplace add nextlevelbuilder/ui-ux-pro-max-skill
/plugin install ui-ux-pro-max@ui-ux-pro-max-skill

# impeccable
npx impeccable install

# emilkowalski/skills (criterio de animación e interfaz)
npx skills@latest add emilkowalski/skills

# opcionales para implementar motion: GSAP (scroll, timelines) o Motion (React)
npx skills add https://github.com/greensock/gsap-skills

# opcional: 21st MCP (catálogo de componentes y logos SVG; key en 21st.dev/mcp)
claude mcp add --transport http --scope user 21st https://21st.dev/api/mcp --header "x-api-key: TU_KEY"
```

## Si no sabés por dónde empezar

Escribí en Claude Code: `usá la skill design-director y arrancá por la fórmula por defecto`.

```
design-director (entrevista + brief)
→ impeccable init                       verdad del producto
→ ui-ux-pro-max --design-system         mapa del rubro
→ taste-skill                           dirección, idea, construcción, inspector, crítica
→ emilkowalski/skills                   animaciones con criterio, celular, datos feos
→ impeccable audit → polish → harden    cierre técnico
```

Cada skill toca un momento distinto; ninguna se corre dos veces sobre el mismo paso. Las recetas
para cada situación (app web, e-commerce, auditoría, rediseño, un componente, solo animaciones,
poco tiempo) están en [`references/recetas.md`](references/recetas.md).

## Uso

En Claude Code, dentro de tu proyecto:

```
quiero una landing para una panadería de barrio
auditame el diseño de esta página: http://localhost:3000
rediseñá el checkout
```

La skill se activa sola con pedidos de diseño, rediseño, auditoría o "que se vea mejor". También
podés invocarla explícitamente: `usá la skill design-director`.

## Estructura

```
design-director/
├── SKILL.md                      flujo principal: detección, modo, entrevista, brief, ejecución
├── install.ps1 / install.sh      instalación completa (skills hermanas + MCP) en una máquina nueva
└── references/
    ├── entrevista.md             preguntas por modo y por tipo de producto
    ├── analisis-referencias.md   protocolo para analizar páginas modelo
    ├── brief-template.md         plantilla de design/BRIEF.md y mapeo a PRODUCT.md
    ├── orquestacion.md           orden de las tres skills, comandos, conflictos, degradación
    ├── tipos-de-producto.md      landing, institucional, app web, e-commerce, portfolio, docs
    ├── auditoria.md              rúbrica técnica, 14 pasadas de crítica, score, informe
    ├── anti-slop.md              registro de tells de página generada y reemplazos
    ├── direccion-visible.md      bocetos low-fi para elegir, cambios acotados, color con fórmula, páginas de datos
    └── recetas.md                fórmula por defecto y receta por situación
```

## Licencia

MIT
