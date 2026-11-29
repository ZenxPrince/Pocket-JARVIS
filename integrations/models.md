# Pocket-JARVIS model plan

Planned models:
- MiniCPM5-2B: compact primary target; GGUF/llama.cpp path, compatibility still needs device validation.
- MiniCPM5-15B-A2.5B: MoE (15B total, 2.5B active); large weight/storage footprint; not assumed phone-resident.
- WePocketModel 4B: multimodal model; its GGUF packaging/runtime is treated separately from llama.cpp chat-server assumptions.

No automatic model substitution. Model download, activation and multimodal paths require explicit compatibility checks.