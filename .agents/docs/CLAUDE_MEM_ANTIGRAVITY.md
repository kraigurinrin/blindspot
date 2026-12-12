# Claude-Mem Antigravity Integration

**Status**: **VERIFIED** (`v17.3.7`)

## Installation Method
Installed via the official Antigravity integration:
```bash
npx -y claude-mem install --ide antigravity
```
Runtime: **Bun** (`1.4.5`) + **Node.js** (`v24.22.2`).

## Worker & Database
- **Worker URL**: `http://127.0.0.1:37700` (loopback only)
- **Health endpoint**: `GET http://127.0.0.1:37700/api/health`
- **Database & Settings**: `~/.claude-mem/` (local SQLite, `cloudSync: false`)
- **Plugin dir**: `~/.claude/plugins/marketplaces/thedotmack`

## MCP Integration
Registered in `/home/codespace/.gemini/antigravity/mcp_config.json` and `.agents/mcp/mcp_config.json`:
- **Command**: `/usr/local/share/nvm/versions/node/v24.22.2/bin/node`
- **Args**: `["/home/codespace/.claude/plugins/marketplaces/thedotmack/plugin/scripts/mcp-server.cjs"]`
- **Key MCP Tools**: `search`, `timeline`, `get_observations`, `save_memory`, `work_state_write`, `work_state_read`

## CLI Commands
- `npx claude-mem status` — Check worker & hook status
- `npx claude-mem restart` — Restart local worker
- `npx claude-mem search "<query>"` — Search memories

## Coexistence & Limitations
- **Role**: Persistent historical memory only. Do not use for codebase graph indexing (use Graphify/CodeGraph) or token compression (use Caveman/Context-Mode).
- **Note**: `/api/health` reports `claude_cli` as degraded when Claude Code CLI is not installed, which does not block local MCP memory search/storage.
