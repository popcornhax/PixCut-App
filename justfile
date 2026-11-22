set shell := ["zsh", "-cu"]

default: check

bootstrap:
    python3 -m venv .venv
    .venv/bin/python -m pip install -r requirements.txt -r requirements-server.txt

build:
    python3 -m py_compile pixcut_cli.py server.py pixcut/*.py

test:
    @echo "No automated test suite is configured at this revision; tests/ contains manual fixtures." >&2; exit 1

lint:
    @echo "No lint command is configured for PixCut-App." >&2; exit 1

check: build
