#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"

# Run install.sh from child directories
for dir in "$ROOT"/.*; do
    if [[ -f "$dir/install.sh" ]]; then
        bash "$dir/install.sh"
    fi
done
