#!/data/data/com.termux/files/usr/bin/bash
ROOT="$HOME/Pocket-JARVIS"
echo "Pocket-JARVIS diagnostics"
for t in git python curl llama-server; do command -v "$t" >/dev/null && echo "[OK] $t" || echo "[MISSING] $t"; done
df -h "$HOME"; grep MemTotal /proc/meminfo 2>/dev/null || true
ls -lh "$ROOT/models"/*.gguf 2>/dev/null || echo "Model not found"
echo "Model API: http://127.0.0.1:8765/v1"
echo "Bridge API: http://127.0.0.1:8766 (health: /health)"