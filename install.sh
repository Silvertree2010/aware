#!/bin/sh
set -e
R=$(cd "$(dirname "$0")" && pwd)
B="${AWARE_BIN:-$HOME/.local/bin}"
mkdir -p "$B"
ln -sf "$R/bin/aware" "$B/aware"
echo "linked $B/aware"
case ":$PATH:" in *":$B:"*) ;; *) echo "add $B to PATH" ;; esac
if [ "${1:-}" = skills ]; then
  D="${AWARE_SKILLS:-$HOME/.claude/skills}"
  mkdir -p "$D"
  for s in "$R"/skills/*/; do ln -sfn "$s" "$D/$(basename "$s")"; echo "skill $(basename "$s") -> $D"; done
fi
