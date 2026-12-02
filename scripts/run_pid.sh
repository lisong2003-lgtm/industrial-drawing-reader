#!/usr/bin/env bash
# industrial-drawing-reader P&ID MVP 入口
set -euo pipefail
SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RTPY="$HOME/.cache/codex-runtimes/codex-primary-runtime/dependencies/python/bin/python3"
PY="${RTPY:-python3}"
export PYTHONPATH="$SKILL_DIR/scripts:${PYTHONPATH:-}"
export PYTHONPYCACHEPREFIX="${PYTHONPYCACHEPREFIX:-/tmp/cad-pycache}"
exec "$PY" "$SKILL_DIR/scripts/pid_pipeline.py" "$@"
