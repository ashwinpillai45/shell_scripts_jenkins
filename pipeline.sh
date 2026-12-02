#!/usr/bin/env bash
set -euo pipefail
echo "Stage 1: Validate shell syntax"
bash -n src/greet.sh
bash -n tests/test_greet.sh
echo "Stage 2: Run tests"
bash tests/test_greet.sh
echo "Stage 3: Package application"
mkdir -p dist
tar -czf dist/greeting-app.tar.gz -C src greet.sh
echo "Pipeline passed"