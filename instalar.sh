#!/usr/bin/env bash
# Instala o kit pessoal do Claude Code (settings, hooks, skills, plugins).
# Uso: ./instalar.sh [--sem-plugins] [--sem-semaforo] [--semaforo-wsl]
set -euo pipefail

KIT=$(cd "$(dirname "$0")" && pwd)
CLAUDE_DIR="$HOME/.claude"
BACKUP="$CLAUDE_DIR/backup-all-include-$(date +%Y%m%d-%H%M%S)"
PLUGINS=1; SEMAFORO=0; SEM_PLUGIN_SEMAFORO=0
for a in "$@"; do
  case "$a" in
    --sem-plugins)  PLUGINS=0 ;;
    --sem-semaforo) SEM_PLUGIN_SEMAFORO=1 ;;
    --semaforo-wsl) SEMAFORO=1 ;;  # hooks antigos, só WSL; o plugin semaforo já cobre Mac/Linux/WSL
    -h|--help) sed -n '2,3p' "$0"; exit 0 ;;
    *) echo "Opção desconhecida: $a" >&2; exit 1 ;;
  esac
done

ok()   { printf '\033[32m✔\033[0m %s\n' "$*"; }
aviso(){ printf '\033[33m!\033[0m %s\n' "$*"; }

command -v jq >/dev/null || { echo "Precisa do jq (sudo apt install jq / brew install jq)." >&2; exit 1; }
mkdir -p "$CLAUDE_DIR" "$BACKUP" "$HOME/.agents"

guardar() { [ -e "$1" ] && cp -r "$1" "$BACKUP/" || true; }

# ---------- semáforo (só WSL) ----------
if [ "$SEMAFORO" = 1 ] && grep -qi microsoft /proc/version 2>/dev/null && command -v cmd.exe >/dev/null; then
  WINUSER=$(cd /mnt/c 2>/dev/null && cmd.exe /c 'echo %USERNAME%' 2>/dev/null | tr -d '\r')
  SEM_DIR="/mnt/c/Users/$WINUSER/.claude-semaforo"
  mkdir -p "$SEM_DIR" "$CLAUDE_DIR/semaforo"
  cp "$KIT/semaforo/semaforo.ps1" "$SEM_DIR/"
  sed "s#__SEMAFORO_DIR__#$SEM_DIR#" "$KIT/semaforo/estado.sh" > "$CLAUDE_DIR/semaforo/estado.sh"
  sed "s#__SEMAFORO_PS1_WIN__#C:\\\\Users\\\\$WINUSER\\\\.claude-semaforo\\\\semaforo.ps1#" "$KIT/semaforo/abrir.sh" > "$CLAUDE_DIR/semaforo/abrir.sh"
  chmod +x "$CLAUDE_DIR/semaforo/"*.sh
  ok "Semáforo instalado em $SEM_DIR"
else
  SEMAFORO=0
  [ "$SEMAFORO" = 1 ] && aviso "Semáforo WSL ignorado (fora do WSL)." || true
fi

# ---------- hook anti co-autoria ----------
mkdir -p "$CLAUDE_DIR/hooks"
cp "$KIT/hooks/bloquear-coautoria.sh" "$CLAUDE_DIR/hooks/"
chmod +x "$CLAUDE_DIR/hooks/bloquear-coautoria.sh"
ok "Hook que bloqueia Co-Authored-By instalado"

# ---------- settings.json (mescla: o kit vence, o resto é preservado) ----------
novo=$(sed "s#__HOME__#$HOME#g" "$KIT/config/settings.json")
if [ "$SEMAFORO" = 0 ]; then
  novo=$(jq '.hooks |= (with_entries(.value |= map(select(any(.hooks[]; .command|contains("/semaforo/"))|not))) | with_entries(select(.value|length>0)))' <<<"$novo")
fi
[ "$SEM_PLUGIN_SEMAFORO" = 1 ] && novo=$(jq 'del(.enabledPlugins["semaforo@semaforo"])' <<<"$novo")
# hook do rtk só se o rtk existir (https://github.com/rtk-ai/rtk)
if ! command -v rtk >/dev/null; then
  novo=$(jq '.hooks.PreToolUse |= map(select(any(.hooks[]; .command=="rtk hook claude")|not))' <<<"$novo")
  aviso "rtk não encontrado: hook do rtk não aplicado (instale o rtk e rode de novo)."
fi
if [ -f "$CLAUDE_DIR/settings.json" ]; then
  guardar "$CLAUDE_DIR/settings.json"
  jq -s '.[0] * .[1]' "$CLAUDE_DIR/settings.json" <(echo "$novo") > "$CLAUDE_DIR/settings.json.tmp"
else
  echo "$novo" > "$CLAUDE_DIR/settings.json.tmp"
fi
mv "$CLAUDE_DIR/settings.json.tmp" "$CLAUDE_DIR/settings.json"
ok "settings.json aplicado (atribuição desligada, hooks, plugins, idioma, tema)"

if [ -f "$CLAUDE_DIR/settings.local.json" ]; then
  guardar "$CLAUDE_DIR/settings.local.json"
  jq -s '.[0] * .[1]' "$CLAUDE_DIR/settings.local.json" "$KIT/config/settings.local.json" > "$CLAUDE_DIR/settings.local.json.tmp"
  mv "$CLAUDE_DIR/settings.local.json.tmp" "$CLAUDE_DIR/settings.local.json"
else
  cp "$KIT/config/settings.local.json" "$CLAUDE_DIR/"
fi
ok "settings.local.json aplicado"

# ---------- status line, temas, RTK.md ----------
cp "$KIT/config/statusline-command.sh" "$CLAUDE_DIR/" && chmod +x "$CLAUDE_DIR/statusline-command.sh"
mkdir -p "$CLAUDE_DIR/themes" && cp "$KIT/config/themes/"*.json "$CLAUDE_DIR/themes/"
ok "Status line (barra de contexto) e temas custom (bruce-wayne, theminha-dos-guri)"

# ---------- CLAUDE.md global ----------
if command -v rtk >/dev/null && ! grep -qs '@RTK.md' "$CLAUDE_DIR/CLAUDE.md"; then
  cp "$KIT/config/RTK.md" "$CLAUDE_DIR/"
  guardar "$CLAUDE_DIR/CLAUDE.md"
  { echo '@RTK.md'; echo; cat "$CLAUDE_DIR/CLAUDE.md" 2>/dev/null; } > "$CLAUDE_DIR/CLAUDE.md.tmp" && mv "$CLAUDE_DIR/CLAUDE.md.tmp" "$CLAUDE_DIR/CLAUDE.md"
  ok "RTK.md importado no CLAUDE.md"
fi
# o bloco do kit vai de "# Instruções globais" até o fim: é trocado inteiro, o que vem antes fica
guardar "$CLAUDE_DIR/CLAUDE.md"
antes=$(sed '/^# Instruções globais/,$d' "$CLAUDE_DIR/CLAUDE.md" 2>/dev/null || true)
kit=$(cat "$KIT/config/CLAUDE.md")
grep -q '^# graphify' <<<"$antes" && kit=$(sed '/^# graphify/,/^When the user types/d' <<<"$kit")
{ [ -n "$antes" ] && printf '%s\n\n' "$antes"; printf '%s\n' "$kit"; } > "$CLAUDE_DIR/CLAUDE.md"
ok "CLAUDE.md global com as regras do kit"

# ---------- skills ----------
# pstack vem pelo plugin pstack@pstack-claude; a cópia em skills/ só entra sem plugins (evita skill duplicada).
# skills-extras/ = skills avulsas (npx skills: addyosmani, mattpocock, vercel, visant, taste...).
mkdir -p "$CLAUDE_DIR/skills"
for s in "$KIT/skills/"*/ "$KIT/skills-extras/"*/; do
  n=$(basename "$s")
  [ "$PLUGINS" = 1 ] && [[ "$s" == "$KIT/skills/"* ]] && [ "$n" != make-bot-ui ] && continue
  [ -e "$CLAUDE_DIR/skills/$n" ] && { mkdir -p "$BACKUP/skills"; cp -r "$CLAUDE_DIR/skills/$n" "$BACKUP/skills/"; rm -rf "$CLAUDE_DIR/skills/$n"; }
  cp -r "$s" "$CLAUDE_DIR/skills/$n"
done
[ -f "$HOME/.agents/pstack-models.md" ] || cp "$KIT/agents/pstack-models.md" "$HOME/.agents/"
[ -f "$CLAUDE_DIR/pstack-models.md" ] || cp "$KIT/agents/pstack-models.md" "$CLAUDE_DIR/"
[ -f "$HOME/.agents/.skill-lock.json" ] || cp "$KIT/agents/.skill-lock.json" "$HOME/.agents/"
[ -d "$CLAUDE_DIR/skills/motionmaxxing" ] || git clone -q https://github.com/Tejashmakwana/motionmaxxing "$CLAUDE_DIR/skills/motionmaxxing" || aviso "motionmaxxing: clone falhou"
ok "$(ls "$KIT/skills-extras" | wc -l) skills avulsas + motionmaxxing$([ "$PLUGINS" = 0 ] && echo " + $(ls "$KIT/skills" | wc -l) do pstack")"
if ! command -v graphify >/dev/null; then
  command -v uv >/dev/null && uv tool install -q graphifyy && ok "graphify instalado (uv tool)" || aviso "graphify: rode 'uv tool install graphifyy'"
fi

# ---------- MCPs de usuário (config/mcp.json; só URLs públicas, sem credencial) ----------
if command -v claude >/dev/null; then
  for m in $(jq -r 'keys[]' "$KIT/config/mcp.json"); do
    claude mcp get "$m" >/dev/null 2>&1 && continue
    claude mcp add-json -s user "$m" "$(jq -c --arg m "$m" '.[$m]' "$KIT/config/mcp.json")" >/dev/null 2>&1 && ok "MCP $m" || aviso "MCP $m: falhou"
  done
fi

# ---------- plugins ----------
if [ "$PLUGINS" = 1 ] && command -v claude >/dev/null; then
  marketplaces=($(jq -r '.extraKnownMarketplaces[].source.repo // empty' <<<"$novo"))
  for m in "${marketplaces[@]}"; do
    claude plugin marketplace add "$m" >/dev/null 2>&1 && ok "marketplace $m" || aviso "marketplace $m (já existe ou falhou)"
  done
  for p in $(jq -r '.enabledPlugins | to_entries[] | select(.value) | .key' <<<"$novo"); do
    claude plugin install "$p" -s user >/dev/null 2>&1 && ok "plugin $p" || aviso "plugin $p: rode 'claude plugin install $p' manualmente"
  done
else
  aviso "Plugins não instalados agora; o Claude Code oferece instalar os de enabledPlugins ao abrir."
fi

echo
ok "Pronto. Backup do que existia: $BACKUP"
echo "  Abra o Claude Code e confira com /hooks, /plugin e /skills."
