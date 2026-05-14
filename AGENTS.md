# AGENTS.md

This repo is a minimal Hysteria2 VPN scaffold.

Rules:
- Do not commit secrets, state files, generated client URIs, or real domain values.
- Keep SSH closed. Use SSM for server debugging if needed.
- Keep the Mac client path simple: Hiddify in VPN mode, China region, LAN bypass on.
- Do not run `tofu apply` or `tofu destroy` without an explicit user request.

