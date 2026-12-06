#!/bin/sh
set -eu
if [ -z "${TERMUX_VERSION:-}" ] && ! command -v pkg >/dev/null 2>&1; then
  echo "Este instalador es para Termux. iSH no está soportado para ejecutar el modelo local." >&2
  exit 1
fi
pkg update
pkg install -y llama-cpp
if ! command -v llama-cli >/dev/null 2>&1; then
  echo "llama-cpp se instaló, pero no encuentro llama-cli en PATH. Revisa la instalación del paquete en Termux." >&2
  exit 1
fi
echo "Asistente local instalado. Pon un modelo GGUF en el dispositivo y ejecuta scripts/coder.sh /ruta/al/modelo.gguf"
echo "La descarga del modelo es manual y opcional; puede ocupar varios GB."
