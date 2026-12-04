#!/usr/bin/env bash
# Abre o semáforo no Windows (se já estiver aberto, a nova instância sai sozinha)
cat >/dev/null
command -v powershell.exe >/dev/null || exit 0
setsid powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden \
  -File '__SEMAFORO_PS1_WIN__' >/dev/null 2>&1 < /dev/null &
