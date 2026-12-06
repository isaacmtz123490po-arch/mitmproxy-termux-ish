#!/bin/sh
set -eu
ROOT="$HOME/.local/share/mitmproxy-mobile"
VENV="$ROOT/venv"
mkdir -p "$ROOT"

if [ -n "${TERMUX_VERSION:-}" ] || [ -d "${PREFIX:-/nonexistent}/com.termux" ]; then
  command -v pkg >/dev/null 2>&1 || { echo "No encuentro pkg de Termux." >&2; exit 1; }
  pkg update
  pkg install -y python python-cryptography openssl libffi clang make pkg-config rust
  # Termux builds for Android; expose the device API level to maturin/Rust if a source build is needed.
  if command -v getprop >/dev/null 2>&1; then
    API_LEVEL="$(getprop ro.build.version.sdk 2>/dev/null | tr -cd '0-9' || true)"
    [ -z "$API_LEVEL" ] || export ANDROID_API_LEVEL="$API_LEVEL"
  fi
  PYTHON=python
elif command -v apk >/dev/null 2>&1; then
  echo "Entorno Alpine/iSH: primero intento el paquete nativo de Alpine." >&2
  if apk add mitmproxy openssl >/dev/null 2>&1 && command -v mitmdump >/dev/null 2>&1; then
    echo "mitmproxy instalado desde el paquete Alpine."
    exit 0
  fi
  echo "No hay paquete mitmproxy disponible para esta instalación; probaré con Python/pip. iSH puede no ser compatible." >&2
  apk add python3 py3-pip py3-virtualenv openssl libffi
  PYTHON=python3
else
  echo "Entorno no reconocido. Instala Python 3 y pip y consulta README.md." >&2
  exit 1
fi

"$PYTHON" -m venv --system-site-packages "$VENV" || {
  echo "No se pudo crear el entorno virtual de Python." >&2
  exit 1
}
"$VENV/bin/python" -m pip install --upgrade pip
"$VENV/bin/python" -m pip install mitmproxy || {
  echo "La instalación de mitmproxy falló en esta arquitectura/entorno. Consulta README.md; iSH puede no admitir sus dependencias." >&2
  exit 1
}
printf '\nInstalado. Ejecuta: %s/scripts/start.sh\n' "$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
