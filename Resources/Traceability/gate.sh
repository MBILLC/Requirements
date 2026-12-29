#!/bin/bash
# Copyright © 2026 Model Based Innovation LLC. All rights reserved.
# The release gate: `csp modelica gate` (credible-process-tools). --strict: open sign-off items fail too.
cd "$(dirname "$0")/../.." || exit 1
PY="${PY:-$(sed -n 's/^ *python: *//p' credible-process.yaml | head -1)}"
VENV="$(sed -n 's/^ *venv: *//p' credible-process.yaml | head -1)"
[ -z "$PY" ] && [ -x "${VENV:-Resources/.venv}/bin/python" ] && PY="${VENV:-Resources/.venv}/bin/python"
exec "${PY:-python3}" -m credible_process.cli modelica gate "$@"
