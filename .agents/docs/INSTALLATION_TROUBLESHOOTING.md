# Installation Troubleshooting

- **MCP config invalid**: Run `jq empty ~/.gemini/antigravity/mcp_config.json` and restore from `~/.gemini/antigravity/mcp_config.json.bak` if needed.
- **Claude-Mem worker unreachable**: Run `npx claude-mem restart` and check `curl -s http://127.0.0.1:37700/api/health`.
- **Health check**: Run `bash .agents/install/doctor.sh` (or `pwsh .agents/install/doctor.ps1`).
