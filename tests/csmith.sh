#!/bin/sh
set -euv
ROOT="$(git rev-parse --show-toplevel)"

if [ -n "${CSMITH_HOME:-}" ]; then
    INC_DIR="$CSMITH_HOME/runtime"
elif [ -d "/usr/include/csmith" ]; then
    INC_DIR="/usr/include/csmith"
elif [ -d "/opt/homebrew/include/csmith" ]; then
    INC_DIR="/opt/homebrew/include/csmith"
elif [ -d "/usr/local/include/csmith" ]; then
    INC_DIR="/usr/local/include/csmith"
else
    echo "Error: csmith.h directory not found. Set CSMITH_HOME." >&2
    exit 1
fi

csmith | "$ROOT/tests/mycpp" -I"$INC_DIR" | cargo run
