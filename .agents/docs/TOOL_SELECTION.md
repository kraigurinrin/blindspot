# Tool Selection Policy

## Primary Tools (Enabled by Default)

| Task | Preferred Tool |
|---|---|
| Coding workflow, review, audits, optimization | **Chisle** (`.agents/skills/chisle*`) |
| Architecture and relationships | **Graphify** (`graphify` MCP / CLI) |
| Source navigation and dependencies | **CodeGraph** (`codegraph` MCP / CLI) |
| Historical project knowledge | **Claude-Mem** (`claude-mem` MCP + `http://127.0.0.1:37700`) |
| Excessive context and tool output | **Context-Mode** (`context-mode` MCP) |

## Legacy Tools (Disabled by Default)
- **Caveman** and **Ponytail** are retained in `.agents/_sources/`, `.agents/skills/`, and `.agents/mcp/` for backward compatibility, but are **disabled by default** in recommended workflows.
- Do not invoke multiple tools for the same operation without a clear benefit.
