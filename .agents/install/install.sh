#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
MODE="full"
DRY_RUN=false
CHECK_ONLY=false

usage() {
  cat <<EOF
Usage: $(basename "$0") [OPTIONS]
Options:
  --mode <full|mcp-only|skills-only|check|update>  Installation mode (default: full)
  --dry-run                                        Show actions without modifying files
  --check                                          Check environment only
  --non-interactive                                Run without prompts
  -h, --help                                       Show this help
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --mode) MODE="${2:-full}"; shift 2 ;;
    --dry-run) DRY_RUN=true; shift ;;
    --check) CHECK_ONLY=true; MODE="check"; shift ;;
    --non-interactive) shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage; exit 1 ;;
  esac
done

echo "[install.sh] OS: $(uname -s) ($(uname -m)) | Mode: $MODE | Dry-run: $DRY_RUN"

for cmd in git node npm python3 jq; do
  if command -v "$cmd" >/dev/null 2>&1; then
    echo "  [OK] $cmd: $($cmd --version 2>/dev/null | head -n 1)"
  else
    echo "  [MISSING] $cmd"
  fi
done

if [[ "$CHECK_ONLY" == true || "$MODE" == "check" ]]; then
  exit 0
fi

MCP_TARGET="${HOME}/.gemini/antigravity/mcp_config.json"
MCP_SOURCE="$REPO_ROOT/.agents/mcp/mcp_config.json"

if [[ "$MODE" == "full" || "$MODE" == "mcp-only" || "$MODE" == "update" ]]; then
  if [[ "$DRY_RUN" == true ]]; then
    node "$SCRIPT_DIR/lib/mcp_merge.mjs" --target "$MCP_TARGET" --source "$MCP_SOURCE" --dry-run
  else
    node "$SCRIPT_DIR/lib/mcp_merge.mjs" --target "$MCP_TARGET" --source "$MCP_SOURCE"
  fi
fi

echo "[install.sh] Complete."
