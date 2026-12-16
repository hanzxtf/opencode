#!/usr/bin/env bash
# Install the shared agents skills dir from this repo. Idempotent. Safe to re-run.
# Mirrors configure-claude.sh / configure-crush.sh: one source of truth, symlinked.
#
# Wires up:
#   ~/.agents/skills -> skills/
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE="$REPO_DIR/skills"
CONFIG_DIR="${AGENTS_CONFIG_DIR:-$HOME/.agents}"
DEST="$CONFIG_DIR/skills"

if [[ ! -d "$SOURCE" ]]; then
  echo "error: $SOURCE not found" >&2
  exit 1
fi

mkdir -p "$CONFIG_DIR"

# Remove existing file/symlink (never touch $SOURCE, which is inside this repo).
if [[ -e "$DEST" || -L "$DEST" ]]; then
  if [[ -L "$DEST" && "$(readlink "$DEST")" == "$SOURCE" ]]; then
    echo "skills already linked to $SOURCE"
    exit 0
  fi
  echo "backing up existing $DEST -> $DEST.bak.$(date +%s)"
  mv "$DEST" "$DEST.bak.$(date +%s)"
fi

ln -s "$SOURCE" "$DEST"
echo "linked $DEST -> $SOURCE"
