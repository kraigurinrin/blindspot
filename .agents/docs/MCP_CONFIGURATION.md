# MCP Configuration Manager

`.agents/install/lib/mcp_merge.mjs` manages MCP server registrations atomically:
- Validates JSON before writing.
- Creates a `.bak` backup of existing configs.
- Preserves all existing user-defined MCP servers.
- Avoids duplicate registrations.
- Writes atomically via temporary file + rename.
