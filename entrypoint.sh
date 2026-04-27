#!/bin/sh
set -e

mkdir -p /var/dendrite/media /etc/dendrite

# Generate signing key if not present
if [ ! -f /etc/dendrite/matrix_key.pem ]; then
  echo "[entrypoint] Generating Matrix signing key..."
  /usr/bin/generate-keys --private-key /etc/dendrite/matrix_key.pem
fi

echo "[entrypoint] Starting Dendrite..."
exec /usr/bin/dendrite --config /etc/dendrite/dendrite.yaml --http-bind-address 0.0.0.0:8008
