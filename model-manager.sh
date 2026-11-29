#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
ROOT="$HOME/Pocket-JARVIS"
mkdir -p "$ROOT/models"
echo "Pocket-JARVIS model registry"
echo "1) MiniCPM5-2B (compact; default target)"
echo "2) MiniCPM5-15B-A2.5B (large MoE; requires substantial storage/RAM)"
echo "3) WePocketModel 4B (multimodal; separate runtime)"
echo
echo "This manager currently displays the planned registry only."
echo "Model download/runtime activation is not enabled until each"
echo "model's Android/Termux compatibility is verified."
echo "No model is silently substituted."