#!/usr/bin/env bash
set -euo pipefail
name="${1:-World}"
printf 'Hi, %s!\n' "$name"
