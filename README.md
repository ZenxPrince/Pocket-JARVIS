# Pocket-JARVIS

**A local-first AI runtime for Android.**

Pocket-JARVIS brings on-device AI infrastructure to Android through Termux, combining local model execution, persistent memory, a modular integration layer and a localhost API for external AI interfaces.

Designed to operate locally, extend modularly and remain under user control.

## Architecture

- **Local inference** — on-device model execution without relying on cloud inference.
- **Model management** — explicit model selection and management.
- **Persistent memory** — local storage for memory and information retrieval.
- **API bridge** — localhost endpoints for external interfaces and JARVIS systems.
- **Integration layer** — modular expansion into retrieval, archives, tools and other systems.
- **Android-native environment** — built around Termux rather than a remote server.

## Planned Models

| Model | Role |
|---|---|
| MiniCPM5-2B | Compact inference target |
| MiniCPM5-15B-A2.5B | MoE inference target |
| WePocketModel 4B | Multimodal inference target |

Model availability depends on runtime, hardware, memory and compatibility. Models are managed explicitly, without silent substitutions.

## Installation

Install through Termux:

```bash
pkg update -y && pkg install -y git
git clone https://github.com/ZenxPrince/Pocket-JARVIS.git
cd Pocket-JARVIS
bash install.sh
```

## Usage

Model manager:

```bash
bash ~/Pocket-JARVIS/model-manager.sh
```

Runtime launcher:

```bash
bash ~/Pocket-JARVIS/launcher.sh
```

## API

| Service | Address |
|---|---|
| Model API | `127.0.0.1:8765/v1` |
| Bridge | `127.0.0.1:8766` |

### Endpoints

| Method | Endpoint | Purpose |
|---|---|---|
| GET | `/health` | Health status |
| POST | `/chat` | Chat interface |
| POST | `/memory` | Store memory |
| GET | `/memory` | Retrieve memory |
| GET | `/memory/search?q=` | Search memory |
| GET | `/archive` | Archive access |

## Integrations

Pocket-JARVIS is designed as a modular runtime rather than a closed assistant. Planned integration work includes conversation archives, retrieval systems, knowledge graphs, web access, skills and lightweight simulation environments.

Integrations are developed incrementally and are not all operational yet.

## Development

Pocket-JARVIS is in early development. Runtime compatibility, model support, memory, APIs and integrations are evolving.

---

**Built by Prince Vyas**

