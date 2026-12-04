#!/usr/bin/env bash
# PreToolUse(Bash): barra git commit / gh pr|issue com atribuição de IA.
# Segunda camada além de "attribution" no settings.json: pega o caso de o modelo escrever a linha à mão.
# Exit 2 = bloqueia e devolve o motivo ao agente.
cmd=$(jq -r '.tool_input.command // ""' 2>/dev/null) || exit 0

grep -qE 'git([[:space:]]+-[^[:space:]]+([[:space:]]+[^-[:space:]][^[:space:]]*)?)*[[:space:]]+commit|gh[[:space:]]+(pr|issue)[[:space:]]+(create|edit|comment)' <<<"$cmd" || exit 0

texto="$cmd"
# texto vindo de arquivo: gh --body-file X / git commit -F X / --file=X
arquivo=$(grep -oE -- '(--body-file|--file|-F)[= ]+[^ ]+' <<<"$cmd" | head -1 | sed -E 's/^(--body-file|--file|-F)[= ]+//; s/^["'"'"']//; s/["'"'"']$//')
[ -n "$arquivo" ] && [ -r "$arquivo" ] && texto+=$'\n'"$(cat "$arquivo")"

if grep -qiE 'co-authored-by:[^\n]*(claude|anthropic|copilot|cursor|openai|gpt|gemini)|generated (with|by) .{0,3}(claude|ai)|🤖' <<<"$texto"; then
  echo "Bloqueado: commit/PR com atribuição de IA (Co-Authored-By, Generated with, 🤖). Remova e rode de novo." >&2
  exit 2
fi
exit 0
