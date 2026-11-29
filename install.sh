#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

ROOT="$HOME/Pocket-JARVIS"
mkdir -p "$ROOT"/{models,memory,archive,skills,logs,tools,config}

echo "=== Pocket-JARVIS ==="
echo "Android local AI environment bootstrap"
echo

if ! command -v pkg >/dev/null 2>&1; then
  echo "ERROR: This installer requires Termux."
  exit 1
fi

echo "[1/5] Updating Termux packages..."
pkg update -y
pkg upgrade -y

echo "[2/5] Installing base packages..."
pkg install -y git python nodejs curl wget jq nano tmux

echo "[3/5] Checking local inference package..."
if pkg install -y llama-cpp; then
  echo "llama-cpp installed."
else
  echo "WARNING: llama-cpp package unavailable in current repositories."
  echo "Inference setup will remain pending."
fi

echo "[4/5] Preparing workspace..."
mkdir -p "$ROOT"/{models,memory,archive,skills,logs,tools,config}

cat > "$ROOT/config/system.json" <<'JSON'
{
  "name": "Pocket-JARVIS",
  "version": "0.1.0",
  "mode": "local-first",
  "model_path": "",
  "integrations": {
    "archive": false,
    "graph_memory": false,
    "research": false,
    "skills": false
  }
}
JSON

cat > "$ROOT/README.txt" <<'TXT'
Pocket-JARVIS local workspace

models   - locally stored model files
memory   - local memory data
archive  - conversation archive
skills   - manually reviewed skills
logs     - diagnostic logs
tools    - local utilities

Do not put API keys, passwords or private credentials in public files.
TXT

echo "[5/5] Checking installation..."
for tool in git python node curl jq tmux; do
  if command -v "$tool" >/dev/null 2>&1; then
    echo "OK: $tool"
  else
    echo "MISSING: $tool"
  fi
done

echo
echo "Workspace: $ROOT"
echo "Bootstrap complete."
echo "Run: bash $ROOT/doctor.sh"
