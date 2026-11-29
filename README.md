# Pocket-JARVIS

Local-first Android AI runtime for Termux, with a localhost API intended to connect to a separate JARVIS system.

## Planned model lineup
- MiniCPM5-2B — compact primary target
- MiniCPM5-15B-A2.5B — MoE model, large weight footprint
- WePocketModel 4B — multimodal target with a separate runtime path

The installer does not silently substitute models or automatically download all model weights.

## Install in Termux
```bash
pkg install -y git
git clone https://github.com/ZenxPrince/Pocket-JARVIS.git
cd Pocket-JARVIS
bash install.sh
```

Model registry/status:
```bash
bash ~/Pocket-JARVIS/model-manager.sh
```

Start (after the MiniCPM5-2B model file is manually placed in `~/Pocket-JARVIS/models/`):
```bash
bash ~/Pocket-JARVIS/launcher.sh
```

Model endpoint: `http://127.0.0.1:8765/v1`
Bridge: `http://127.0.0.1:8766`
- `GET /health`
- `POST /chat` with `{"message":"..."}`
- `POST /memory` with `{"text":"..."}`
- `GET /memory/search?q=...`
- `GET /memory`
- `GET /archive`