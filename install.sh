#!/usr/bin/env bash
# design-director — instalación completa en Linux / macOS
# Uso:  curl -fsSL https://raw.githubusercontent.com/tutegaiar/design-director/main/install.sh | bash
#   o:  ./install.sh        (desde un clon del repo)
# Instala design-director + taste-skill + emilkowalski/skills + gsap-skills + ui-ux-pro-max (global)
# y configura el MCP de 21st si pasás la key. impeccable es por proyecto: se instala aparte (ver final).

set -u
ok() { printf '  \033[32mok\033[0m   %s\n' "$1"; }
no() { printf '  \033[31mNO\033[0m   %s\n' "$1"; }
warn() { printf '  \033[33m%s\033[0m\n' "$1"; }
head() { printf '\n\033[36m== %s ==\033[0m\n' "$1"; }

head "design-director: chequeo de requisitos"
missing=0
for c in node npx claude; do
  command -v "$c" >/dev/null 2>&1 || { no "falta '$c'"; missing=1; }
done
[ $missing -eq 1 ] && { warn "Node 22+: https://nodejs.org · Claude Code: npm install -g @anthropic-ai/claude-code"; exit 1; }
major=$(node -v | sed -E 's/^v([0-9]+).*/\1/')
[ "$major" -lt 22 ] && warn "Node $major detectado; taste-skill necesita 22+."
command -v python3 >/dev/null 2>&1 || warn "no hay python3: ui-ux-pro-max no va a poder buscar."
if ! command -v google-chrome >/dev/null 2>&1 && ! command -v chromium >/dev/null 2>&1 && ! command -v chromium-browser >/dev/null 2>&1 \
   && [ ! -d "/Applications/Google Chrome.app" ]; then
  warn "no encontré Chrome/Chromium: el inspector de taste-skill no va a correr (en Debian/Ubuntu: apt install chromium)."
fi

head "skills (globales, en ~/.claude/skills)"
add() { printf '\033[32m-> %s\033[0m\n' "$1"; shift; "$@" || warn "   falló; corré a mano sin -g -y y elegí 'global'"; }
add "design-director"     npx -y skills add https://github.com/tutegaiar/design-director -g -y
add "taste-skill"         npx -y skills add https://github.com/Leonxlnx/taste-skill --skill design-taste-frontend -g -y
add "emilkowalski/skills" npx -y skills@latest add emilkowalski/skills -g -y
add "gsap-skills"         npx -y skills add https://github.com/greensock/gsap-skills -g -y

head "ui-ux-pro-max (CLI propio)"
npm install -g ui-ux-pro-max-cli && uipro init --ai claude --global

head "21st MCP"
if [ -t 0 ]; then
  read -r -p "Pegá tu API key de 21st.dev/mcp (Enter para saltear): " key
else
  key="${TWENTYFIRST_KEY:-}"
fi
if [ -n "${key// /}" ]; then
  claude mcp add --transport http --scope user 21st https://21st.dev/api/mcp --header "x-api-key: ${key}"
else
  warn "salteado. Después: claude mcp add --transport http --scope user 21st https://21st.dev/api/mcp --header \"x-api-key: TU_KEY\""
fi

head "verificación"
for d in design-director design-taste-frontend animate review-animations ui-ux-pro-max; do
  if find "$HOME/.claude/skills" -maxdepth 3 -type d -name "$d" 2>/dev/null | grep -q .; then ok "$d"; else no "$d (revisá la salida de arriba)"; fi
done
claude mcp list 2>/dev/null | grep -q 21st && ok "MCP 21st"

head "pendiente por proyecto"
echo "  impeccable se instala en cada proyecto: desde su raíz, 'npx impeccable install' y después '/impeccable init' en Claude Code."
printf '\nListo. Reiniciá Claude Code y probá:\n  \033[32musá la skill design-director y arrancá por la fórmula por defecto\033[0m\n'
