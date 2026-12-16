#!/bin/bash
# Deliberately broken script for self-healing CI test
msg=$1
echo "$msg"
lines=$(wc -l < test-autofix.sh)
echo "$lines"
if [ "$msg" == "test" ]; then
  echo "it was a test"
fi
