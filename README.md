# Pocket-JARVIS
Local-first Android AI runtime for Termux, with a localhost API intended to connect to a separate JARVIS system.

## Install in Termux
```bash
pkg install -y git
git clone https://github.com/ZenxPrince/Pocket-JARVIS.git
cd Pocket-JARVIS
bash install.sh
```
Start:
```bash
bash ~/Pocket-JARVIS/launcher.sh
```
Model endpoint (OpenAI-compatible): `http://127.0.0.1:8765/v1`
Bridge: `http://127.0.0.1:8766`
- `GET /health`
- `POST /chat` with `{"message":"..."}`
- `POST /memory` with `{"text":"..."}`
- `GET /memory/search?q=...`
- `GET /memory`
- `GET /archive`

## Integration replacements
Only DreamerV3 and OpenBB are replaced for Termux feasibility: Gymnasium for the simulation/environment interface, and yfinance + pandas-datareader for finance-data retrieval libraries. Compatibility and provider access vary; no guarantees are implied.