#!/usr/bin/env bash
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
PORT=8765
cd "$DIR"
python3 -m http.server "$PORT" >/tmp/axenda_visual_faro.log 2>&1 &
SERVER_PID=$!
trap 'kill $SERVER_PID 2>/dev/null || true' EXIT
sleep 1
if command -v xdg-open >/dev/null 2>&1; then
  xdg-open "http://127.0.0.1:$PORT/index.html"
elif command -v firefox >/dev/null 2>&1; then
  firefox "http://127.0.0.1:$PORT/index.html"
else
  echo "Abre http://127.0.0.1:$PORT/index.html no navegador"
fi
wait $SERVER_PID
