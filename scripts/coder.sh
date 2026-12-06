#!/bin/sh
set -eu
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
DEFAULT_MODEL="${LLAMA_MODELS_DIR:-$HOME/models}/qwen2.5-coder-1.5b-instruct-q4_k_m.gguf"
MODEL="${1:-${LLAMA_MODEL:-$DEFAULT_MODEL}}"
if [ ! -f "$MODEL" ]; then
  echo "No encuentro el modelo coder preentrenado: $MODEL" >&2
  echo "Descárgalo con: sh scripts/download-coder-model.sh" >&2
  exit 1
fi
if ! command -v llama-cli >/dev/null 2>&1; then
  echo "No encuentro llama-cli. En Termux ejecuta primero: sh scripts/install-coder.sh" >&2
  exit 1
fi
PROMPT_FILE="$SCRIPT_DIR/coder-system-prompt.txt"
if [ ! -f "$PROMPT_FILE" ]; then
  echo "No encuentro el prompt de tutoría: $PROMPT_FILE" >&2
  exit 1
fi
CTX_SIZE="${LLAMA_CTX_SIZE:-2048}"
echo "Modelo preentrenado para programación: Qwen2.5-Coder-1.5B-Instruct (Q4_K_M)"
echo "Contexto: $CTX_SIZE tokens. Si hay poca memoria, baja el contexto; sal con Ctrl+C."
exec llama-cli --model "$MODEL" --conversation --ctx-size "$CTX_SIZE" --system-prompt-file "$PROMPT_FILE"
