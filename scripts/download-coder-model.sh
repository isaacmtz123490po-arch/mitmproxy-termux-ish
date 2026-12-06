#!/bin/sh
set -eu
REPO="Qwen/Qwen2.5-Coder-1.5B-Instruct-GGUF"
FILE="qwen2.5-coder-1.5b-instruct-q4_k_m.gguf"
DEST="${LLAMA_MODELS_DIR:-$HOME/models}"
HF_ENV="$HOME/.local/share/mitmproxy-mobile/hf-venv"
HF="$(command -v hf || true)"
if [ -z "$HF" ] && [ -x "$HF_ENV/bin/hf" ]; then HF="$HF_ENV/bin/hf"; fi
if [ -z "$HF" ]; then
  echo "No encuentro el descargador hf. Ejecuta primero: sh scripts/install-coder.sh" >&2
  exit 1
fi
mkdir -p "$DEST"
if command -v df >/dev/null 2>&1; then
  echo "Espacio disponible en destino:"
  df -h "$DEST" | awk 'NR==1 || NR==2'
fi
echo "Descargando modelo coder Qwen 2.5 1.5B Instruct, cuantización Q4_K_M, desde Hugging Face..."
"$HF" download "$REPO" "$FILE" --local-dir "$DEST"
printf '\nModelo listo: %s/%s\n' "$DEST" "$FILE"
printf 'Para ejecutarlo: sh scripts/coder.sh "%s/%s"\n' "$DEST" "$FILE"
