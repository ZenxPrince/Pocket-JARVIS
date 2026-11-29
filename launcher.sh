#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
ROOT="$HOME/Pocket-JARVIS"
MODEL="$ROOT/models/MiniCPM5-2B-Q4_K_M.gguf"
command -v llama-server >/dev/null || { echo "llama-server missing; install llama-cpp."; exit 1; }
[ -s "$MODEL" ] || { echo "MiniCPM5-2B model file not installed. Run model-manager.sh for registry/status."; exit 1; }
echo "Starting MiniCPM5-2B server and API bridge. Ctrl+C to stop."
llama-server -m "$MODEL" --host 127.0.0.1 --port 8765 -c 2048 &
LLAMA_PID=$!
python "$ROOT/server.py" &
API_PID=$!
trap 'kill "$LLAMA_PID" "$API_PID" 2>/dev/null || true' EXIT
wait