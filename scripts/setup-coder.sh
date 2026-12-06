#!/bin/sh
set -eu
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
REPO_DIR="$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)"
cd "$REPO_DIR"

if ! command -v git >/dev/null 2>&1; then
  echo "Instalando Git en Termux..."
  pkg install -y git
fi

echo "Actualizando repo..."
git pull --ff-only

echo "Instalando llama.cpp y el descargador..."
sh scripts/install-coder.sh

echo "Descargando el modelo coder preentrenado (puede tardar y ocupar bastante espacio)..."
sh scripts/download-coder-model.sh

echo "Iniciando el asistente local..."
exec sh scripts/coder.sh
