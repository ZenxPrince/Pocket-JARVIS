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
MODEL="$ROOT/models/Qwen2.5-1.5B-Instruct-Q4_K_M.gguf"
if [ ! -s "$MODEL" ]; then
  FREE_KB=$(df -Pk "$ROOT" | awk 'NR==2 {print $4}')
  if [ "$FREE_KB" -lt 2500000 ]; then
    echo "Not enough free storage for model download. Need about 2.5GB free; freeing space or adding model manually required."
  else
    curl -L --fail --progress-bar -o "$MODEL" "https://huggingface.co/bartowski/Qwen2.5-1.5B-Instruct-GGUF/resolve/main/Qwen2.5-1.5B-Instruct-Q4_K_M.gguf"
  fi
fi
cat > "$ROOT/config/system.json" <<JSON
{"name":"Pocket-JARVIS","version":"0.3.0","model_path":"$MODEL","host":"127.0.0.1","port":8765,"api_port":8766}
JSON
cp "$(dirname "$0")/server.py" "$ROOT/server.py"
cp "$(dirname "$0")/launcher.sh" "$ROOT/launcher.sh"
cp "$(dirname "$0")/doctor.sh" "$ROOT/doctor.sh"
cp "$(dirname "$0")/uninstall.sh" "$ROOT/uninstall.sh"
chmod +x "$ROOT"/*.sh
bash "$ROOT/doctor.sh"
echo "Installed. Start: bash ~/Pocket-JARVIS/launcher.sh"