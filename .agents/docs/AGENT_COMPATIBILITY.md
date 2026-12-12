# Agent Compatibility

| Agent | Entrypoint | Discovery Mechanism |
|---|---|---|
| **Canonical (All)** | `AGENTS.md` | Root-level canonical engineering instructions |
| **Claude Code** | `CLAUDE.md` | References `AGENTS.md` and `.agents/README.md` |
| **Gemini CLI / Gemini** | `GEMINI.md` | References `AGENTS.md` and `.agents/README.md` |
| **Antigravity IDE** | `.agents/rules/`, `.agents/skills/`, `~/.gemini/antigravity/mcp_config.json` | Native `.agents/` discovery + user-level MCP config |

Do not claim automatic rule/workflow loading for an agent unless verified in its official documentation.
