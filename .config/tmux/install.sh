#!/usr/bin/env bash
set -euo pipefail

MODULE_NAME="tmux"
ROOT="$(cd "$(dirname "$0")" && pwd)"

echo "Installing $MODULE_NAME"

ln -sfn "$ROOT" "$HOME/.config/$MODULE_NAME"
ln -sfn "$ROOT/tmux.conf" "$HOME/.tmux.conf"
