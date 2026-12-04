#!/usr/bin/env bash
# Grava o estado do Claude para o semáforo flutuante do Windows.
# Uso: estado.sh <pensando|esperando|pronto|erro|offline>   (JSON do hook no stdin)
DIR=__SEMAFORO_DIR__
estado="$1"
entrada=$(cat)
[ -d "$DIR" ] || exit 0

if [ "$estado" = "esperando" ]; then
  # Notification "parado há 60s" não é pedido de aprovação: ignora
  tipo=$(jq -r '.notification_type // ""' <<<"$entrada" 2>/dev/null)
  msg=$(jq -r '.message // ""' <<<"$entrada" 2>/dev/null)
  if [ "$tipo" = "idle_prompt" ] || grep -qi "waiting for your input" <<<"$msg"; then exit 0; fi
fi

projeto=$(basename "$(jq -r '.cwd // empty' <<<"$entrada" 2>/dev/null || pwd)")
[ -z "$projeto" ] && projeto=$(basename "$PWD")
printf '%s|%s|%s\n' "$estado" "$(date +%s)" "$projeto" > "$DIR/estado.tmp" && mv -f "$DIR/estado.tmp" "$DIR/estado.txt"
