#!/bin/sh
set -eu
SRC="$HOME/.mitmproxy/mitmproxy-ca-cert.pem"
DEST="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)/certs/mitmproxy-ca-cert.pem"
if [ ! -f "$SRC" ]; then
  echo "Aún no existe el certificado. Ejecuta start.sh una vez y luego vuelve a intentarlo." >&2
  exit 1
fi
mkdir -p "$(dirname -- "$DEST")"
cp "$SRC" "$DEST"
chmod 644 "$DEST"
echo "Certificado público exportado a: $DEST"
echo "No compartas la clave privada mitmproxy-ca.pem. certs/ está excluido de Git."
