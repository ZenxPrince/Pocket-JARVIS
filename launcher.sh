#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
ROOT="$HOME/Pocket-JARVIS"
MODEL="$ROOT/models/Qwen2.5-1.5B-Instruct-Q4_K_M.gguf"
command -v llama-server >/dev/null || { echo "llama-server missing; install llama-cpp."; exit 1; }
[ -s "$MODEL" ] || { echo "Model file missing. Run installer again or place a GGUF at $MODEL"; exit 1; }
echo "Starting model server and memory/API bridge. Ctrl+C to stop."
llama-server -m "$MODEL" --host 127.0.0.1 --port 8765 -c 2048 &
LLAMA_PID=$!
python "$ROOT/server.py" &
API_PID=$!
trap 'kill "$LLAMA_PID" "$API_PID" 2>/dev/null || true' EXIT
wait