#!/bin/sh
set -eu
if [ -z "${TERMUX_VERSION:-}" ] && ! command -v pkg >/dev/null 2>&1; then
  echo "Este instalador es para Termux. iSH no está soportado para ejecutar el modelo local." >&2
  exit 1
fi
pkg update
pkg install -y llama-cpp python
if ! command -v llama-cli >/dev/null 2>&1; then
  echo "llama-cpp se instaló, pero no encuentro llama-cli en PATH." >&2
  exit 1
fi

HF_ENV="$HOME/.local/share/mitmproxy-mobile/hf-venv"
mkdir -p "$(dirname "$HF_ENV")"
if ! command -v hf >/dev/null 2>&1; then
  python -m venv --system-site-packages "$HF_ENV"
  "$HF_ENV/bin/python" -m pip install --upgrade huggingface_hub
  if [ ! -x "$HF_ENV/bin/hf" ]; then
    echo "No se instaló el descargador de Hugging Face (hf)." >&2
    exit 1
  fi
  echo "Descargador instalado en $HF_ENV/bin/hf"
fi

echo "Instalación lista. Descarga el modelo coder preentrenado con: sh scripts/download-coder-model.sh"
echo "El modelo es un archivo grande; usa Wi-Fi y verifica que tengas espacio libre suficiente."
