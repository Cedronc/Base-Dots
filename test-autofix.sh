#!/bin/bash
# Deliberately broken script for self-healing CI test
msg=$1
echo $msg
lines=$(cat test-autofix.sh | wc -l)
echo $lines
if [ $msg == "test" ]; then
  echo "it was a test"
fi
