# Session Memory Workflow

- **Claude-Mem**: Stores historical project context, architectural decisions, and bug solutions (`http://127.0.0.1:37700` + `claude-mem` MCP).
- **AGENTS.md**: Stores stable engineering instructions.
- **Project docs**: Store authoritative technical knowledge.
- **Git history**: Stores implementation history.

Never store secrets, credentials, or personal data in Claude-Mem. Avoid duplicating the same information across all memory systems.
