#!/usr/bin/env bash
set -euo pipefail

VECTOR_BIN="${VECTOR_BIN:-vector}"
PORT=4175

python3 -m http.server "${PORT}" --bind 127.0.0.1 --directory app >/dev/null 2>&1 &
SERVER_PID=$!
trap 'kill "${SERVER_PID}" >/dev/null 2>&1 || true' EXIT
sleep 0.5

echo "==> Running vector heal against drifted UI (?drift=1)..."
"${VECTOR_BIN}" heal "http://127.0.0.1:${PORT}/?drift=1" \
  --file tests/checkout.spec.ts \
  --line 7 \
  --role button \
  --name "Continue to payment" \
  --min-score 0.25
