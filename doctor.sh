#!/data/data/com.termux/files/usr/bin/bash

ROOT="$HOME/Pocket-JARVIS"

echo "Pocket-JARVIS diagnostics"
echo "========================"

for tool in git python node curl jq tmux; do
  if command -v "$tool" >/dev/null 2>&1; then
    echo "[OK] $tool"
  else
    echo "[MISSING] $tool"
  fi
done

echo
echo "Memory/storage:"
df -h "$HOME"

echo
echo "RAM:"
grep MemTotal /proc/meminfo 2>/dev/null || echo "RAM details unavailable"

echo
echo "Workspace:"
ls -la "$ROOT" 2>/dev/null || echo "Not installed yet"

echo
echo "Inference:"
command -v llama-cli || command -v llama.cpp || echo "Inference executable not detected"
