#!/usr/bin/env bash
# crystal_alpha Lottie gallery — zero deps, python serves the folder.
# Usage: ./start.sh [port]
# Bulletproof: kills any stale listener on the port first (a wedged
# zombie server answers ERR_EMPTY_RESPONSE and looks like "no assets").
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
PORT="${1:-8123}"

# free the port: anything already listening there is stale
PIDS="$(lsof -ti ":$PORT" 2>/dev/null || true)"
if [ -n "$PIDS" ]; then
  echo "⟳ killing stale listener(s) on :$PORT (pid $PIDS)"
  kill -9 $PIDS 2>/dev/null || true
  sleep 1
fi

URL="http://localhost:$PORT/"
echo "🐧 penguin gallery ($DIR) → $URL  (Ctrl+C to stop)"
command -v open >/dev/null 2>&1 && open "$URL" || true
exec python3 -m http.server "$PORT" --bind 127.0.0.1 --directory "$DIR"
