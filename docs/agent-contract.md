# Agent Contract

## Stack and layout

Python PixCut S1 CLI and kiosk. `pixcut/` owns protocol framing, USB transport,
conversion, image tracing, layout, orchestration, and logging. `pixcut_cli.py`
is the CLI entry point. `server.py` and `static/` provide the local kiosk.
`deploy/` and `deploy.sh` configure Raspberry Pi USB, systemd, and networking.
`docs/pixcut-usb-protocol.md` contains the published application protocol reference.

## Boundaries

Keep offline conversion and layout separate from physical USB operations.
USB commands and kiosk print routes can actuate hardware. Do not access real
hardware or deploy unless the user explicitly asks. Protocol framing, image
sizes, chunking, ACK handling, pressure, and cut paths are compatibility critical.
Deployment modifies packages, udev, systemd, firewall, and Raspberry Pi state.
Keep runtime logs, generated output, local settings, and personal assets ignored.
Firmware development, loading tools, vendor documents, and unpublished research
belong outside this public application repository.

## Canonical commands

- `just bootstrap`: create the application virtual environment and install dependencies.
- `just build`: syntax check the CLI, server, and first-party Python package.
- `just check`: full safe check at this revision (syntax only).
- `just test` and `just lint`: fail explicitly; neither lane is configured at this revision.

## Completion evidence

Run `just check`. Exercise offline conversion/layout with non-personal fixtures
when changing those paths. Report USB, printing/cutting, kiosk UI, and Raspberry
Pi deployment as unverified unless explicitly authorized and tested.
