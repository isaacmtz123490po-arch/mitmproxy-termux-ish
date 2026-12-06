#!/bin/sh
set -eu
ROOT="$HOME/.local/share/mitmproxy-mobile"
BIN="$ROOT/venv/bin/mitmdump"
HOST=127.0.0.1
PORT=8080

if [ "${1:-}" = "--lan" ]; then
  HOST=0.0.0.0
  echo "ATENCIÓN: el proxy escuchará en la red local. Úsalo solo en una red de confianza y con dispositivos propios/autorizados." >&2
  shift
fi
if [ "$#" -gt 0 ]; then
  echo "Uso: $0 [--lan]" >&2
  exit 2
fi
if [ ! -x "$BIN" ]; then
  BIN="$(command -v mitmdump || true)"
fi
if [ -z "$BIN" ] || [ ! -x "$BIN" ]; then
  echo "No encuentro mitmdump. Ejecuta scripts/install.sh primero; en iSH puede no haber un paquete o dependencias compatibles." >&2
  exit 1
fi
mkdir -p "$HOME/.mitmproxy"

# Brief, portable terminal animation; disable it when output is redirected or NO_COLOR is set.
if [ -t 1 ] && [ -z "${NO_COLOR:-}" ]; then
  printf 'Iniciando mitmproxy '
  i=0
  frames='|/-\\'
  while [ "$i" -lt 8 ]; do
    frame=$(printf '%s' "$frames" | cut -c $((i % 4 + 1)))
    printf '\rIniciando mitmproxy %s' "$frame"
    sleep 0.12
    i=$((i + 1))
  done
  printf '\rIniciando mitmproxy... listo.\n'
else
  echo "Iniciando mitmproxy..."
fi

echo "Proxy en $HOST:$PORT. Al primer inicio mitmproxy crea su CA en ~/.mitmproxy/. Para detenerlo: Ctrl+C."
exec "$BIN" --set confdir="$HOME/.mitmproxy" --listen-host "$HOST" --listen-port "$PORT"
