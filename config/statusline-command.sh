#!/bin/bash
# Status line: modelo + barra de contexto usado (verde <50, amarelo 50-70, vermelho >70 + COMPACTA)
input=$(cat)
model=$(echo "$input" | jq -r '.model.display_name // "?"')
used=$(echo "$input" | jq -r '.context_window.used_percentage // empty')

if [ -z "$used" ]; then
  printf '%s | contexto: --' "$model"
  exit 0
fi

pct=$(printf '%.0f' "$used")
[ "$pct" -gt 100 ] && pct=100
[ "$pct" -lt 0 ] && pct=0

if [ "$pct" -gt 70 ]; then
  color='\033[31m'
elif [ "$pct" -ge 50 ]; then
  color='\033[33m'
else
  color='\033[32m'
fi
reset='\033[0m'

width=10
filled=$(( pct * width / 100 ))
bar=""
for ((i=0; i<width; i++)); do
  if [ "$i" -lt "$filled" ]; then bar+="█"; else bar+="░"; fi
done

out="${model} | ${color}${bar} ${pct}%${reset}"
[ "$pct" -gt 70 ] && out="${out} ${color}COMPACTA${reset}"
printf '%b' "$out"
