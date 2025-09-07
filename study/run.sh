#!/usr/bin/env bash
set -euo pipefail

echo "[run.sh] hello from run.sh"
date '+%Y-%m-%d %H:%M:%S'
echo "user: $(id -un) (uid=$(id -u), gid=$(id -g))"
echo "pwd : $(pwd)"
echo "files:"
ls -al

