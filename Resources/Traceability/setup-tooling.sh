#!/bin/bash
# Copyright © 2026 Model Based Innovation LLC. All rights reserved.
# Fetch the credible-process toolchain at the commits pinned in Resources/credible-process.lock and
# install the tools package (editable, with the modelica and report extras) into an environment of
# THIS repository -- never into a shared one by accident, which would re-point every other checkout
# that uses that environment to these clones:
#
#   toolchain.venv: <dir>         a virtual environment (default Resources/.venv; created if missing)
#   toolchain.conda_env: <name>   a named conda/mamba environment instead (created if missing)
#   PY=/path/to/python3 ...       an interpreter you name explicitly, used as given
#
# toolchain.python, the gate's interpreter, is not an install target; the gate uses the repository's
# venv when toolchain.python is unset. CSP_SETUP_DRY_RUN=1: say where it would install, change nothing.
set -euo pipefail
cd "$(dirname "$0")/../.."
cfg() { sed -n "s/^ *$1: *//p" credible-process.yaml | head -1 | sed 's/ *#.*$//; s/^"\(.*\)"$/\1/'; }
DRY="${CSP_SETUP_DRY_RUN:-}"
LOCK=Resources/credible-process.lock
{ grep -v '^#' "$LOCK" || true; } | while read -r name url sha; do
    [ -z "$name" ] && continue
    dir="Resources/$name"
    if [ -n "$DRY" ]; then echo "  would check out $name at $sha"; continue; fi
    if [ ! -d "$dir/.git" ]; then git clone -q "$url" "$dir"; fi
    if [ "$(git -C "$dir" rev-parse HEAD)" != "$sha" ]; then
        git -C "$dir" fetch -q origin
        git -C "$dir" checkout -q "$sha"
    fi
    echo "  $name at $(git -C "$dir" rev-parse --short HEAD)"
done
ENV_NAME="" VENV=""
if [ -n "${PY:-}" ]; then
    WHERE="PY, as given"
elif ENV_NAME="$(cfg conda_env)" && [ -n "$ENV_NAME" ]; then
    WHERE="conda env $ENV_NAME"
    PY="<conda env $ENV_NAME>/bin/python"
else
    VENV="$(cfg venv)"
    VENV="${VENV:-Resources/.venv}"
    WHERE="venv $VENV"
    PY="$VENV/bin/python"
fi
if [ -n "$DRY" ]; then
    echo "would install into $PY ($WHERE)"
    exit 0
fi
if [ -n "$ENV_NAME" ]; then
    CONDA="${CONDA_EXE:-$(command -v mamba || command -v conda || true)}"
    [ -n "$CONDA" ] || { echo "toolchain.conda_env: neither mamba nor conda found" >&2; exit 1; }
    prefix() { "$CONDA" env list | awk -v n="$ENV_NAME" '$1 == n {print $NF}'; }
    [ -n "$(prefix)" ] || "$CONDA" create -y -q -n "$ENV_NAME" "python=${PYTHON_VERSION:-3.12}"
    PY="$(prefix)/bin/python"
elif [ -n "$VENV" ] && [ ! -x "$PY" ]; then
    "${BASE_PY:-python3}" -m venv "$VENV"
    echo '*' > "$VENV/.gitignore"                 # the environment is never committed
fi
"$PY" -m pip install -q -e "Resources/credible-process-tools[dev,modelica,report]"
CREDIBLE_PROCESS_SCHEMAS="$PWD/Resources/credible-process-schemas" "$PY" -m credible_process.cli info
echo "toolchain installed into $PY ($WHERE)"
