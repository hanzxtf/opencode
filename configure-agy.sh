#!/usr/bin/env bash
# Install Antigravity CLI (agy) config from this repo. Idempotent. Safe to re-run on any machine.
#
# Wires up:
#   ~/.gemini/config/AGENTS.md -> AGENTS.md   (global rules)
#   ~/.gemini/config/skills    -> skills/     (auto-resolves new skills)
#   MCP servers (context7, agent-browser, svelte, paradedb) via `agy mcp add`
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${AGY_CONFIG_DIR:-$HOME/.gemini/config}"
mkdir -p "$CONFIG_DIR"

link() {
  local source="$1" dest="$2"
  if [[ ! -e "$source" ]]; then
    echo "error: $source not found" >&2
    exit 1
  fi
  if [[ -L "$dest" && "$(readlink "$dest")" == "$source" ]]; then
    echo "already linked: $dest -> $source"
    return
  fi
  if [[ -e "$dest" || -L "$dest" ]]; then
    rm -rf "$dest"
    echo "removed existing $dest"
  fi
  ln -s "$source" "$dest"
  echo "linked $dest -> $source"
}

link "$REPO_DIR/AGENTS.md" "$CONFIG_DIR/AGENTS.md"
link "$REPO_DIR/skills" "$CONFIG_DIR/skills"

if command -v agy >/dev/null 2>&1; then
  mcp_list="$(agy mcp list 2>/dev/null || true)"
  add_mcp_http() {
    local name="$1" url="$2"
    if grep -qw "$name" <<<"$mcp_list"; then
      echo "mcp already registered: $name"
    else
      agy mcp add --type http "$name" "$url"
    fi
  }
  add_mcp_stdio() {
    local name="$1"; shift
    if grep -qw "$name" <<<"$mcp_list"; then
      echo "mcp already registered: $name"
    else
      agy mcp add "$name" -- "$@"
    fi
  }

  add_mcp_http context7 https://mcp.context7.com/mcp
  add_mcp_stdio agent-browser agent-browser mcp
  add_mcp_stdio svelte npx -y @sveltejs/mcp
  add_mcp_http paradedb https://www.paradedb.com/docs/mcp
else
  echo "warning: agy CLI not found, skipping MCP registration" >&2
fi

verify() {
  local failed=0 dest
  for dest in "$CONFIG_DIR/AGENTS.md" "$CONFIG_DIR/skills"; do
    if [[ ! -e "$dest" ]]; then
      echo "verify: missing $dest" >&2
      failed=1
    fi
  done

  if command -v agy >/dev/null 2>&1; then
    local listed name
    listed="$(agy mcp list 2>/dev/null || true)"
    for name in context7 agent-browser svelte paradedb; do
      if ! grep -qw "$name" <<<"$listed"; then
        echo "verify: mcp $name missing" >&2
        failed=1
      fi
    done
  fi

  if [[ $failed -eq 0 ]]; then
    echo "verify: ok"
  else
    echo "verify: FAILED" >&2
    exit 1
  fi
}

verify
