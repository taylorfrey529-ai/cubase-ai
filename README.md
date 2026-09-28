# Cubase AI

Canonical recovery and engineering backup for the Cubase AI Workbench.

## Validated state — 2026-09-27
- Cubase LE/AI/Elements 12.0.70 installed under an isolated Wine 11.17 win64 prefix.
- Steinberg Generic Lower Latency ASIO Driver 1.0.30 installed.
- Seven VST Sound archives staged locally.
- Vulkan SDK 1.4.321.1 + Mesa 25.2.8 llvmpipe verified on X11 :88.
- The Wine DirectComposition / Cubase graphics2d 0x80004001 startup failure was resolved through the license-check boundary.
- Steinberg Activation Manager 1.9.0.1466 installed and rendered successfully.
- Cubase reaches Checking Licenses; the remaining application gate is a legitimate Steinberg license.
- General Internet egress is blocked by host/container policy.

This repository stores manifests, recovery scripts, compatibility notes, network policy, evidence summaries, and cryptographic identities. It intentionally excludes Steinberg proprietary binaries/content, account exports, activation codes, offline activation request/license files, credentials, and Wine prefixes.

See backup/PRIVATE-ARTIFACTS.md and backup/LOCAL-SOURCE-INVENTORY.sha256.
