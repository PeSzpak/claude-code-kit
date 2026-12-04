#!/usr/bin/env bash
# Instala o kit pessoal do Claude Code (settings, hooks, skills, plugins).
# Uso: ./instalar.sh [--sem-plugins] [--sem-semaforo]
set -euo pipefail

KIT=$(cd "$(dirname "$0")" && pwd)
CLAUDE_DIR="$HOME/.claude"
BACKUP="$CLAUDE_DIR/backup-all-include-$(date +%Y%m%d-%H%M%S)"
PLUGINS=1; SEMAFORO=1
for a in "$@"; do
  case "$a" in
    --sem-plugins)  PLUGINS=0 ;;
    --sem-semaforo) SEMAFORO=0 ;;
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
  aviso "Semáforo ignorado (só funciona no WSL com Windows)."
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

# ---------- CLAUDE.md global ----------
if [ -f "$CLAUDE_DIR/CLAUDE.md" ] && grep -q 'Esforço proporcional' "$CLAUDE_DIR/CLAUDE.md"; then
  ok "CLAUDE.md já tem as regras do kit"
else
  guardar "$CLAUDE_DIR/CLAUDE.md"
  { [ -s "$CLAUDE_DIR/CLAUDE.md" ] && echo; cat "$KIT/config/CLAUDE.md"; } >> "$CLAUDE_DIR/CLAUDE.md"
  ok "CLAUDE.md global com regras pessoais"
fi

# ---------- skills (pstack) ----------
mkdir -p "$CLAUDE_DIR/skills"
for s in "$KIT/skills/"*/; do
  n=$(basename "$s")
  [ -e "$CLAUDE_DIR/skills/$n" ] && { mkdir -p "$BACKUP/skills"; cp -r "$CLAUDE_DIR/skills/$n" "$BACKUP/skills/"; rm -rf "$CLAUDE_DIR/skills/$n"; }
  cp -r "$s" "$CLAUDE_DIR/skills/$n"
done
[ -f "$HOME/.agents/pstack-models.md" ] || cp "$KIT/agents/pstack-models.md" "$HOME/.agents/"
[ -f "$CLAUDE_DIR/pstack-models.md" ] || cp "$KIT/agents/pstack-models.md" "$CLAUDE_DIR/"
[ -f "$HOME/.agents/.skill-lock.json" ] || cp "$KIT/agents/.skill-lock.json" "$HOME/.agents/"
ok "$(ls "$KIT/skills" | wc -l) skills do pstack instaladas"

# ---------- plugins ----------
if [ "$PLUGINS" = 1 ] && command -v claude >/dev/null; then
  marketplaces=(gabrielhom/claude-discord-presence)
  for m in "${marketplaces[@]}"; do
    claude plugin marketplace add "$m" >/dev/null 2>&1 && ok "marketplace $m" || aviso "marketplace $m (já existe ou falhou)"
  done
  for p in $(jq -r '.enabledPlugins | keys[]' <<<"$novo"); do
    claude plugin install "$p" -s user >/dev/null 2>&1 && ok "plugin $p" || aviso "plugin $p: rode 'claude plugin install $p' manualmente"
  done
else
  aviso "Plugins não instalados agora; o Claude Code oferece instalar os de enabledPlugins ao abrir."
fi

echo
ok "Pronto. Backup do que existia: $BACKUP"
echo "  Abra o Claude Code e confira com /hooks, /plugin e /skills."
