#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
MCP_TARGET="${HOME}/.gemini/antigravity/mcp_config.json"
MCP_SOURCE="$REPO_ROOT/.agents/mcp/mcp_config.json"

if [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then
  echo "Usage: $(basename "$0") [--yes]"
  exit 0
fi

if [[ "${1:-}" != "--yes" ]]; then
  read -r -p "Remove toolkit MCP entries from $MCP_TARGET? [y/N] " ans
  [[ "$ans" =~ ^[Yy]$ ]] || { echo "Cancelled."; exit 0; }
fi

node "$SCRIPT_DIR/lib/mcp_merge.mjs" --target "$MCP_TARGET" --source "$MCP_SOURCE" --remove
