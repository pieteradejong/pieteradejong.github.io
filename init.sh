#!/usr/bin/env bash
# init.sh — nothing to install: a one-file GitHub Pages site.
# Checks the tools the other scripts need are present. Idempotent; exit 0 = ready.
#   ./init.sh
set -euo pipefail
cd "$(dirname "$0")"
case "${1:-}" in -h|--help) sed -n '2,4p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;; esac
command -v python3 >/dev/null 2>&1 || { echo "python3 not found" >&2; exit 1; }
echo "ready: ./test.sh, then ./run.sh (serves on http://localhost:${PORT:-8000})"
