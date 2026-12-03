#!/usr/bin/env bash
# Avvia WeBeep Sync al login. Se non c'è un token salvato, apre la finestra
# di login CieID (vedi WEBEEP_LOGIN_ON_START in src/index.ts).
set -u

LOG_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/webeep-sync"
mkdir -p "$LOG_DIR"
LOG_FILE="$LOG_DIR/autostart.log"

# Ruota il log se supera 5 MB.
if [ -f "$LOG_FILE" ] && [ "$(stat -c %s "$LOG_FILE" 2>/dev/null || echo 0)" -gt 5242880 ]; then
  mv -f "$LOG_FILE" "$LOG_FILE.1"
fi

# Usa Node dal sistema; aggiunge fnm solo se node non è nel PATH.
if ! command -v node >/dev/null 2>&1; then
  export PATH="$HOME/.local/share/fnm:$PATH"
  if command -v fnm >/dev/null 2>&1; then
    eval "$(fnm env)"
  fi
fi

# Attende che il socket Wayland sia disponibile (niri lo crea all'avvio).
if [ -n "${WAYLAND_DISPLAY:-}" ]; then
  for _ in $(seq 1 50); do
    [ -S "${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/$WAYLAND_DISPLAY" ] && break
    sleep 0.1
  done
fi

export WEBEEP_LOGIN_ON_START=1
cd "$HOME/others/webeep-sync" || exit 1

echo "--- $(date -Is) avvio WeBeep Sync ---" >>"$LOG_FILE"
# --password-store rende disponibile il keyring anche sotto niri.
exec yarn start --password-store=gnome-libsecret >>"$LOG_FILE" 2>&1
