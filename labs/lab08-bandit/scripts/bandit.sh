#!/usr/bin/env bash
set -euo pipefail
# Usage: ./bandit.sh <level>
# Connects to the OverTheWire Bandit server as bandit<level> on port 2220.
# No password is stored here: SSH asks for it, and I paste it from my private file.

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <level>   (a number from 0 to 34)" >&2
  exit 1
fi

level="$1"

if [[ ! "$level" =~ ^[0-9]+$ ]]; then
  echo "Error: level must be a number, got '$level'" >&2
  exit 2
fi

if (( 10#$level > 34 )); then
  echo "Error: Bandit has levels 0 to 34, got $level" >&2
  exit 3
fi

user="bandit${level}"
ssh "${user}@bandit.labs.overthewire.org" -p 2220
