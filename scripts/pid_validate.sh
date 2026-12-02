#!/usr/bin/env bash
set -euo pipefail
SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RTPY="$HOME/.cache/codex-runtimes/codex-primary-runtime/dependencies/python/bin/python3"
PY="${RTPY:-python3}"
exec "$PY" "$SKILL_DIR/scripts/pid_validate.py" "$@"
