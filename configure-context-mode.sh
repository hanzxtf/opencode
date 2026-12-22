#!/usr/bin/env bash
# Install and wire context-mode across available agents. Idempotent. Safe to re-run.
#
# Wires up:
#   - Global `context-mode` binary (latest via npm; requires Node.js >= 24.15.0)
#   - OpenCode:    native in-process plugin + MCP + ctx-* skills via `context-mode setup`
#   - Claude Code: native marketplace plugin + hooks via `context-mode setup` (if `claude` on PATH)
#   - agy:         native plugin via `agy plugin install "$(npm root -g)/context-mode"` (if `agy` on PATH)
#   - Crush:       declarative stdio MCP in crushrc (mcp-only)
#   - Hermes:      skipped (no native context-mode adapter)
set -euo pipefail

# 1. Preflight: Node.js + version >= 24.15.0 + npm
if ! command -v node >/dev/null 2>&1; then
  echo "error: Node.js not found. context-mode requires Node.js >= 24.15.0 (built-in node:sqlite)." >&2
  echo "install: brew install node   (or nvm install 24)" >&2
  exit 1
fi

if ! node -e '
const [maj, min] = process.versions.node.split(".").map(Number);
if (!(maj > 24 || (maj === 24 && min >= 15))) {
  console.error(`error: Node.js ${process.versions.node} is too old. context-mode requires >= 24.15.0.`);
  console.error("upgrade: brew upgrade node   (or nvm install 24)");
  process.exit(1);
}
'; then
  exit 1
fi

if ! command -v npm >/dev/null 2>&1; then
  echo "error: npm not found. Install npm with Node.js >= 24.15.0 to install context-mode." >&2
  exit 1
fi

# 2. Global binary (idempotent, latest)
if command -v context-mode >/dev/null 2>&1; then
  echo "context-mode already installed: $(context-mode --version 2>/dev/null || echo unknown)"
else
  npm i -g context-mode
  if ! command -v context-mode >/dev/null 2>&1; then
    echo "error: context-mode installed but not on PATH." >&2
    echo "add to PATH: $(npm prefix -g)/bin" >&2
    exit 1
  fi
fi

# 3. Native agent setup (guard optional CLIs)
failed=0

run_setup() {
  local agent="$1"
  if ! context-mode setup --yes --agents "$agent"; then
    echo "warning: context-mode setup failed for $agent" >&2
    failed=1
  fi
}

run_setup opencode

if command -v claude >/dev/null 2>&1; then
  run_setup claude-code
else
  echo "skip: claude not on PATH"
fi

if command -v agy >/dev/null 2>&1; then
  if agy plugin list 2>/dev/null | grep -qw "context-mode"; then
    echo "agy plugin already installed: context-mode"
  else
    pkg_dir="$(npm root -g)/context-mode"
    if [[ ! -d "$pkg_dir" ]]; then
      echo "error: $pkg_dir not found" >&2
      failed=1
    elif ! agy plugin install "$pkg_dir"; then
      echo "warning: agy plugin install failed for context-mode" >&2
      failed=1
    fi
  fi
else
  echo "skip: agy not on PATH"
fi

echo "crush: configured declaratively in crushrc (mcp-only)"
echo "skip: hermes has no native context-mode adapter"

# 4. Verify
verify() {
  local vfail=0
  if ! command -v context-mode >/dev/null 2>&1; then
    echo "verify: context-mode missing from PATH" >&2
    vfail=1
  fi

  if ! grep -q "context-mode" "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/opencode.jsonc"; then
    echo "verify: opencode.jsonc missing context-mode" >&2
    vfail=1
  fi

  if command -v agy >/dev/null 2>&1; then
    if ! agy plugin list 2>/dev/null | grep -qw "context-mode"; then
      echo "verify: agy plugin context-mode missing" >&2
      vfail=1
    fi
  fi

  if [[ $vfail -ne 0 || $failed -ne 0 ]]; then
    echo "verify: FAILED" >&2
    exit 1
  fi
  echo "verify: ok"
}

verify
