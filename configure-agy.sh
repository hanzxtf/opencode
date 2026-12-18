#!/usr/bin/env bash
# Install Antigravity CLI (agy) config from this repo. Idempotent. Safe to re-run on any machine.
#
# Wires up:
#   ~/.gemini/config/AGENTS.md -> AGENTS.md   (global rules)
#   ~/.gemini/config/skills    -> skills/     (auto-resolves new skills)
#   ~/.gemini/antigravity-cli/settings.json   (enableTerminalSandbox + unsandboxed allow rules)
#   MCP servers (context7, agent-browser, svelte, paradedb) via `agy mcp add`
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${AGY_CONFIG_DIR:-$HOME/.gemini/config}"
CLI_DIR="${AGY_CLI_DIR:-$HOME/.gemini/antigravity-cli}"
mkdir -p "$CONFIG_DIR" "$CLI_DIR"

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

# Merge sandbox + unsandboxed allow rules into settings.json in place,
# preserving unrelated user keys and existing permission entries.
configure_settings() {
  local settings="$CLI_DIR/settings.json"
  SETTINGS="$settings" node -e '
const fs = require("fs");

const settingsPath = process.env.SETTINGS;
const requiredAllow = ["command(*)"];
const legacyAllow = new Set([
  "unsandboxed(*)",
  "unsandboxed(uv *)",
  "unsandboxed(git *)",
  "unsandboxed(docker *)",
]);

let settings = {};
try {
  const raw = fs.readFileSync(settingsPath, "utf8").replace(/^\uFEFF/, "");
  const parsed = JSON.parse(raw);
  if (parsed && typeof parsed === "object" && !Array.isArray(parsed)) settings = parsed;
} catch (e) { /* missing or invalid: start from {} */ }

settings.enableTerminalSandbox = true;
settings.permissions =
  settings.permissions && typeof settings.permissions === "object" && !Array.isArray(settings.permissions)
    ? settings.permissions
    : {};

const allow = (Array.isArray(settings.permissions.allow) ? settings.permissions.allow : [])
  .filter((r) => !legacyAllow.has(r));
for (const rule of requiredAllow) {
  if (!allow.includes(rule)) allow.push(rule);
}
settings.permissions.allow = allow;

fs.writeFileSync(settingsPath, JSON.stringify(settings, null, 2) + "\n", "utf8");
'
  echo "configured sandbox + unsandboxed allow rules in $settings"
}

configure_settings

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
  for dest in "$CONFIG_DIR/AGENTS.md" "$CONFIG_DIR/skills" "$CLI_DIR/settings.json"; do
    if [[ ! -e "$dest" ]]; then
      echo "verify: missing $dest" >&2
      failed=1
    fi
  done

  if [[ -e "$CLI_DIR/settings.json" ]]; then
    if ! SETTINGS="$CLI_DIR/settings.json" node -e '
const fs = require("fs");
const s = JSON.parse(fs.readFileSync(process.env.SETTINGS, "utf8"));
const allow = (s.permissions && Array.isArray(s.permissions.allow)) ? s.permissions.allow : [];
const ok = s.enableTerminalSandbox === true && allow.includes("command(*)");
process.exit(ok ? 0 : 1);
'; then
      echo "verify: settings.json missing sandbox or unsandboxed allow rules" >&2
      failed=1
    fi
  fi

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
