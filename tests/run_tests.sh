#!/bin/sh
# Runs every example through the full pipeline.
# Usage (from anywhere): sh tests/run_tests.sh
cd "$(dirname "$0")/.." || exit 1
PY=$(command -v python3 || command -v python)
failed=0

# check <file> <text expected in the output>
check() {
  if "$PY" interpreter/interpreter.py "$1" 2>&1 | grep -q "$2"; then
    echo "PASS  $1"
  else
    echo "FAIL  $1 (expected: $2)"
    failed=1
  fi
}

check examples/cleanWorld.clean "SUCCESS"
check examples/fail_const.clean "E_CONST_ASSIGN"
check examples/fail_dup.clean "E_DUP_DECL"
check examples/fail_undef.clean "E_UNDEFINED"
exit $failed
