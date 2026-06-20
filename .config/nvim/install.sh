#!/usr/bin/env bash
set -euo pipefail

MODULE_NAME="nvim"
ROOT="$(cd "$(dirname "$0")" && pwd)"

echo "Installing $MODULE_NAME"

ln -sfn "$ROOT" "$HOME/.config/$MODULE_NAME"
