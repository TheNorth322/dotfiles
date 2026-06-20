#!/usr/bin/env bash
set -euo pipefail

MODULE_NAME=".config"
ROOT="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$HOME/$MODULE_NAME"

for dir in "$ROOT"/*; do
    if [[ -f "$dir/install.sh" ]]; then
        bash "$dir/install.sh"
    fi
done
