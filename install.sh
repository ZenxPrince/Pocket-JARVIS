#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
ROOT="$HOME/Pocket-JARVIS"
command -v pkg >/dev/null || { echo "Run this in Termux."; exit 1; }
mkdir -p "$ROOT"/{models,memory,archive,skills,logs,config}
pkg update -y
pkg upgrade -y
pkg install -y git python curl wget jq tmux llama-cpp
python -m pip install --upgrade pip
python -m pip install fastapi uvicorn requests yfinance pandas-datareader gymnasium numpy
cp "$(dirname "$0")/server.py" "$ROOT/server.py"
cp "$(dirname "$0")/launcher.sh" "$ROOT/launcher.sh"
cp "$(dirname "$0")/doctor.sh" "$ROOT/doctor.sh"
cp "$(dirname "$0")/uninstall.sh" "$ROOT/uninstall.sh"
cp "$(dirname "$0")/model-manager.sh" "$ROOT/model-manager.sh"
chmod +x "$ROOT"/*.sh
cat > "$ROOT/config/system.json" <<JSON
{"name":"Pocket-JARVIS","version":"0.4.0","model_path":"$ROOT/models/MiniCPM5-2B-Q4_K_M.gguf","host":"127.0.0.1","port":8765,"api_port":8766}
JSON
bash "$ROOT/doctor.sh"
echo "Installed model registry. Model weights are not auto-downloaded."
echo "Start: bash ~/Pocket-JARVIS/launcher.sh"
echo "Registry: bash ~/Pocket-JARVIS/model-manager.sh"