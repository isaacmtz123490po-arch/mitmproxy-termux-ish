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
cat <<'EOF_PROMPT'
Asistente local de programación. Responde en español, explica paso a paso y adapta los ejemplos a Termux cuando sea posible. Prioriza código seguro; indica cuando una sugerencia dependa de versiones o permisos. No afirmes haber ejecutado código que no has ejecutado. El modelo funciona localmente en este dispositivo.
EOF_PROMPT
exec llama-cli --model "$MODEL" --conversation --ctx-size 2048
