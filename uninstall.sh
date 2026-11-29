#!/data/data/com.termux/files/usr/bin/bash
read -r -p "Delete Pocket-JARVIS workspace and its memory/model files? Type REMOVE: " ans
[ "$ans" = "REMOVE" ] || exit 0
rm -rf "$HOME/Pocket-JARVIS"
echo "Workspace deleted. Termux packages were not removed."