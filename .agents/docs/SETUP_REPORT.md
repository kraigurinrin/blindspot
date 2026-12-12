# Setup Report

| Tool | Installed | Configured | Functional test | MCP | Status |
|---|---|---|---|---|---|
| **Caveman** | Yes (`caveman-mcp` `bin-v5.1.0`) | Yes (`mcp_config.json` + 22 skills + rule) | Passed stdio `initialize` handshake | Yes | **VERIFIED** |
| **Graphify** | Yes (`.agents/.venv-graphify` `0.9.129` + `mcp`) | Yes (`mcp_config.json` + 1 skill) | Passed `graphify --help` & `graphify-mcp` stdio `initialize` | Yes | **VERIFIED** |
| **CodeGraph** | Yes (`dist/` built `1.6.7`) | Yes (`mcp_config.json`) | Passed `codegraph --version` & `serve --mcp` stdio `initialize` | Yes | **VERIFIED** |
| **Context-Mode** | Yes (`release-out/cli.mjs` `2.2.14`) | Yes (`mcp_config.json` + 3 skills) | Passed `cli.mjs` stdio `initialize` | Yes | **VERIFIED** |
| **Chisle** | Yes (4 skills + 1 rule) | Yes | Skill & rule files verified | No | **VERIFIED** |
| **Ponytail** | Yes (7 skills + 1 rule) | Yes | Skill & rule files verified | No | **VERIFIED** |
| **Claude-Mem** | Yes (`v17.3.7` + Bun `1.4.5`) | Yes (`mcp_config.json` + Antigravity hooks) | Passed worker `/api/health` & `mcp-server.cjs` stdio `initialize` | Yes | **VERIFIED** |
