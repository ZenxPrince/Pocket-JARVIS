#!/data/data/com.termux/files/usr/bin/bash
set -e

cd "$HOME"

if [ -d Pocket-JARVIS ]; then
  cd Pocket-JARVIS
  git pull --ff-only
  bash install.sh
else
  echo "Pocket-JARVIS workspace not found."
  echo "Run the initial installer first."
fi
