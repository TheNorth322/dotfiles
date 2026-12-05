#!/usr/bin/env bash
set -euo pipefail

MODULE_NAME=".local"
ROOT="$(cd "$(dirname "$0")" && pwd)"

echo "Installing $MODULE_NAME"

mkdir -p "$HOME/.local"

pip_install() {
    python3 -m pip install --user -q "$@" 2>/dev/null \
        || python3 -m pip install --user -q --break-system-packages "$@"
}

pip_install "$ROOT/lib/img2art"
if [[ ! -x "$HOME/.local/bin/img2art" ]]; then
    pip_install --force-reinstall --no-deps "$ROOT/lib/img2art"
fi
