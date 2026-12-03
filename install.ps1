# design-director — instalación completa en Windows (PowerShell)
# Uso:  irm https://raw.githubusercontent.com/tutegaiar/design-director/main/install.ps1 | iex
#   o:  .\install.ps1            (desde un clon del repo)
# Instala design-director + taste-skill + emilkowalski/skills + gsap-skills + ui-ux-pro-max (global)
# y configura el MCP de 21st si pasás la key. impeccable es por proyecto: se instala aparte (ver final).

$ErrorActionPreference = "Continue"

function Need($cmd, $hint) {
  if (-not (Get-Command $cmd -ErrorAction SilentlyContinue)) {
    Write-Host "  falta '$cmd'. $hint" -ForegroundColor Red
    return $false
  }
  return $true
}

Write-Host "`n== design-director: chequeo de requisitos ==" -ForegroundColor Cyan
$ok = $true
$ok = (Need node  "Instalá Node 22+ desde https://nodejs.org") -and $ok
$ok = (Need npx   "Viene con Node") -and $ok
$ok = (Need claude "Instalá Claude Code: npm install -g @anthropic-ai/claude-code") -and $ok
if (-not $ok) { Write-Host "Resolvé lo de arriba y volvé a correr el script." -ForegroundColor Yellow; exit 1 }

$nodeMajor = [int]((node -v) -replace '^v(\d+).*', '$1')
if ($nodeMajor -lt 22) { Write-Host "  Node $nodeMajor detectado; taste-skill necesita 22+. Actualizalo." -ForegroundColor Yellow }

$py = $null
foreach ($c in @("python", "python3", "py")) { if (Get-Command $c -ErrorAction SilentlyContinue) { $py = $c; break } }
if (-not $py) { Write-Host "  no hay Python 3: ui-ux-pro-max no va a poder buscar. Instalalo desde https://python.org (marcá 'Add to PATH')." -ForegroundColor Yellow }

$chrome = @("$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
            "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
            "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe",
            "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $chrome) { Write-Host "  no encontré Chrome ni Edge: el inspector de taste-skill no va a correr." -ForegroundColor Yellow }

Write-Host "`n== skills (globales, en ~/.claude/skills) ==" -ForegroundColor Cyan
$skills = @(
  @{ name = "design-director";        cmd = "npx -y skills add https://github.com/tutegaiar/design-director -g -y" },
  @{ name = "taste-skill";            cmd = "npx -y skills add https://github.com/Leonxlnx/taste-skill --skill design-taste-frontend -g -y" },
  @{ name = "emilkowalski/skills";    cmd = "npx -y skills@latest add emilkowalski/skills -g -y" },
  @{ name = "gsap-skills";            cmd = "npx -y skills add https://github.com/greensock/gsap-skills -g -y" }
)
foreach ($s in $skills) {
  Write-Host "-> $($s.name)" -ForegroundColor Green
  Invoke-Expression $s.cmd
  if ($LASTEXITCODE -ne 0) { Write-Host "   (si falló por el flag -g/-y, corré a mano: $($s.cmd -replace ' -g -y','') y elegí 'global')" -ForegroundColor Yellow }
}

Write-Host "`n== ui-ux-pro-max (CLI propio) ==" -ForegroundColor Cyan
npm install -g ui-ux-pro-max-cli
uipro init --ai claude --global

Write-Host "`n== 21st MCP ==" -ForegroundColor Cyan
$key = Read-Host "Pegá tu API key de 21st.dev/mcp (Enter para saltear)"
if ($key -and $key.Trim()) {
  claude mcp add --transport http --scope user 21st https://21st.dev/api/mcp --header "x-api-key: $($key.Trim())"
} else {
  Write-Host "  salteado. Después: claude mcp add --transport http --scope user 21st https://21st.dev/api/mcp --header `"x-api-key: TU_KEY`"" -ForegroundColor Yellow
}

Write-Host "`n== verificación ==" -ForegroundColor Cyan
$skillsDir = Join-Path $HOME ".claude\skills"
foreach ($d in @("design-director", "design-taste-frontend", "animate", "review-animations", "ui-ux-pro-max")) {
  $found = Get-ChildItem -Path $skillsDir -Directory -Recurse -Depth 2 -ErrorAction SilentlyContinue | Where-Object { $_.Name -eq $d } | Select-Object -First 1
  if ($found) { Write-Host "  ok   $d" -ForegroundColor Green } else { Write-Host "  NO   $d  (revisá la salida de arriba)" -ForegroundColor Red }
}
claude mcp list 2>$null | Select-String "21st" | ForEach-Object { Write-Host "  ok   MCP 21st" -ForegroundColor Green }

Write-Host "`n== pendiente por proyecto ==" -ForegroundColor Cyan
Write-Host "  impeccable se instala en cada proyecto: desde su raíz, 'npx impeccable install' y después '/impeccable init' en Claude Code."
Write-Host "`nListo. Reiniciá Claude Code y probá:"
Write-Host "  usá la skill design-director y arrancá por la fórmula por defecto" -ForegroundColor Green
