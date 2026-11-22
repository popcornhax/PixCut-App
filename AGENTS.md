# PixCut Agent Guide

Read `docs/agent-contract.md` before changing USB transport, framing, layout, cutting, kiosk, or deployment behavior.

- Preserve the separation between offline conversion/layout and physical USB operations.
- Do not send printer commands, deploy to a Raspberry Pi, alter udev/systemd state, or start the kiosk against real hardware unless the user explicitly asks.
- Keep firmware development, loading tools, vendor documents, and unpublished research outside this public application repository.
- Validate with the canonical `just` recipes and clearly identify hardware scenarios that remain unverified.
