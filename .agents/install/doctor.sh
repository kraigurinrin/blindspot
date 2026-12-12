#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
MCP_TARGET="${HOME}/.gemini/antigravity/mcp_config.json"
MCP_SOURCE="$REPO_ROOT/.agents/mcp/mcp_config.json"

echo "=== AI Vibe Coding Toolkit Doctor ==="
for cmd in git node npm python3 jq; do
  if command -v "$cmd" >/dev/null 2>&1; then
    echo "[OK] $cmd: $($cmd --version 2>/dev/null | head -n 1)"
  else
    echo "[MISSING] $cmd"
  fi
done

if command -v bun >/dev/null 2>&1 || [[ -x "${HOME}/.bun/bin/bun" ]]; then
  echo "[OK] bun: $( (${HOME}/.bun/bin/bun --version 2>/dev/null || bun --version) )"
else
  echo "[MISSING] bun"
fi

if [[ -f "$MCP_TARGET" ]] && jq empty "$MCP_TARGET" >/dev/null 2>&1; then
  echo "[OK] MCP config valid: $MCP_TARGET"
  echo "     Servers: $(jq -r '.mcpServers | keys | join(", ")' "$MCP_TARGET")"
else
  echo "[WARN] MCP config missing or invalid: $MCP_TARGET"
fi

if curl -fsS http://127.0.0.1:37700/api/health >/dev/null 2>&1; then
  echo "[OK] Claude-Mem worker running at http://127.0.0.1:37700"
else
  echo "[WARN] Claude-Mem worker not reachable at http://127.0.0.1:37700"
fi
