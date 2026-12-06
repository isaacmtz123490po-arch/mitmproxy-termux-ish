#!/bin/sh
set -eu
MODEL="${1:-${LLAMA_MODEL:-}}"
if [ -z "$MODEL" ]; then
  echo "Uso: scripts/coder.sh /ruta/al/modelo.gguf" >&2
  echo "También puedes definir LLAMA_MODEL=/ruta/al/modelo.gguf." >&2
  exit 2
fi
if [ ! -f "$MODEL" ]; then
  echo "No encuentro el archivo del modelo: $MODEL" >&2
  exit 1
fi
if ! command -v llama-cli >/dev/null 2>&1; then
  echo "No encuentro llama-cli. En Termux ejecuta primero: sh scripts/install-coder.sh" >&2
  exit 1
fi
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
PROMPT_FILE="$SCRIPT_DIR/coder-system-prompt.txt"
if [ ! -f "$PROMPT_FILE" ]; then
  echo "No encuentro el prompt de tutoría: $PROMPT_FILE" >&2
  exit 1
fi
CTX_SIZE="${LLAMA_CTX_SIZE:-4096}"
echo "Asistente local de programación. Modelo: $MODEL. Contexto: $CTX_SIZE tokens."
echo "Ajusta la memoria si hace falta con LLAMA_CTX_SIZE=2048. Sal con Ctrl+C."
exec llama-cli --model "$MODEL" --conversation --ctx-size "$CTX_SIZE" --system-prompt-file "$PROMPT_FILE"
