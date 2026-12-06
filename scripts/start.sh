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

# Device/runtime details are collected locally and are never sent anywhere.
device_name="$(getprop ro.product.model 2>/dev/null | sed -n '1p' || true)"
[ -n "$device_name" ] || device_name="$(uname -n 2>/dev/null || echo desconocido)"
os_name=""
if [ -r /etc/os-release ]; then
  os_name="$(sed -n 's/^PRETTY_NAME=//p' /etc/os-release | head -n 1 | tr -d '"' || true)"
fi
if [ -n "${TERMUX_VERSION:-}" ] || command -v getprop >/dev/null 2>&1; then
  android_version="$(getprop ro.build.version.release 2>/dev/null | sed -n '1p' || true)"
  [ -n "$android_version" ] && os_name="Android $android_version"
fi
[ -n "$os_name" ] || os_name="$(uname -s 2>/dev/null || echo desconocido)"
architecture="$(uname -m 2>/dev/null || echo desconocida)"
ram_info="no disponible"
if command -v free >/dev/null 2>&1; then
  ram_info="$(free -h 2>/dev/null | awk '/^Mem:/ {print $2 " total, " $7 " disponible"; exit}' || true)"
fi
if [ -z "$ram_info" ] && [ -r /proc/meminfo ]; then
  ram_info="$(awk '/^MemTotal:/ {t=$2} /^MemAvailable:/ {a=$2} END {if(t) printf "%.1f MiB total", t/1024; if(a) printf ", %.1f MiB disponible", a/1024}' /proc/meminfo)"
fi
[ -n "$ram_info" ] || ram_info="no expuesta por este entorno"
storage_info="$(df -h "$HOME" 2>/dev/null | awk 'END {if (NR>1) print $4 " disponible / " $2 " total en " $NF}')"
[ -n "$storage_info" ] || storage_info="no disponible"
version_info="$("$BIN" --version 2>&1 | head -n 1 || true)"
[ -n "$version_info" ] || version_info="no disponible"
printf 'Dispositivo: %s\nSistema: %s (%s)\nRAM: %s\nAlmacenamiento: %s\nmitmproxy: %s\n' \
  "$device_name" "$os_name" "$architecture" "$ram_info" "$storage_info" "$version_info"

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
