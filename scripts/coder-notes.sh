#!/bin/sh
set -eu
DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/mitmproxy-mobile"
NOTES="$DATA_DIR/coder-learning-notes.txt"
mkdir -p "$DATA_DIR"
if [ ! -f "$NOTES" ]; then
  cat > "$NOTES" <<'EOF_NOTES'
# Apuntes de estudio locales para el tutor de programación.
# Este archivo permanece en tu dispositivo y no se sube al repo.
# Escribe aquí conceptos aprendidos, proyectos y preferencias útiles.
# No guardes contraseñas, tokens ni claves privadas.
EOF_NOTES
fi
if [ -n "${EDITOR:-}" ]; then
  exec "$EDITOR" "$NOTES"
elif command -v nano >/dev/null 2>&1; then
  exec nano "$NOTES"
elif command -v vi >/dev/null 2>&1; then
  exec vi "$NOTES"
else
  echo "No encuentro editor. Puedes editar este archivo con nano si lo instalas:" >&2
  echo "$NOTES"
  exit 1
fi
