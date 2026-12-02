#!/usr/bin/env bash
set -euo pipefail
actual="$(bash src/greet.sh)"
[[ "$actual" == "Hello, World!" ]] || {
echo "FAIL: default greeting"
exit 1
}
actual="$(bash src/greet.sh Ashwin)"
[[ "$actual" == "Hello, Ashwin!" ]] || {
echo "FAIL: named greeting"
exit 1
}
echo "PASS: all tests"