# AI Vibe Coding Toolkit (`.agents/`)

This directory houses the integrated AI Vibe Coding toolkit for **Antigravity** in `/workspaces/blindspot`.

## Integrated Repositories

| Repository | GitHub URL | Branch | Commit |
|---|---|---|---|
| **Chisle** | https://github.com/JayPokale/Chisle.git | `main` | `904811c` |
| **Ponytail** | https://github.com/dietrichgebert/ponytail.git | `main` | `4b36f09` |
| **Caveman** | https://github.com/juliusbrussee/caveman.git | `main` | `c5fea1e0` |
| **Graphify** | https://github.com/Graphify-Labs/graphify.git | `v8` | `464e551a` |
| **CodeGraph** | https://github.com/colbymchenry/codegraph.git | `main` | `9eb93750` |
| **Claude-Mem** | https://github.com/thedotmack/claude-mem.git | `main` | `bf7a07ddb` |
| **Context-Mode** | https://github.com/mksglu/context-mode.git | `main` | `714a05e5` |

## Directory Structure

- `.agents/_sources/` — Full upstream Git clones (unmodified, with original `LICENSE` and attribution).
- `.agents/skills/` — 37 extracted agent skills (`chisle*`, `ponytail*`, `caveman*`, `graphify`, `ctx-*`, etc.).
- `.agents/rules/` — Central working rules (`00-core-engineering.md`) and preserved upstream rules (`upstream/`).
- `.agents/mcp/` — Project-level MCP configuration reference (`mcp_config.json`).
- `.agents/docs/` — Integration matrix, tool selection guide, and upstream source tracking.

## Configured MCP Servers

- **caveman** (`caveman-mcp` v5.1.0): Configured in `/home/codespace/.gemini/antigravity/mcp_config.json` and `.agents/mcp/mcp_config.json`. Verified via stdio `initialize` handshake.

## Updating Upstream Repositories

```bash
for dir in .agents/_sources/*/; do
  echo "Updating $dir..."
  git -C "$dir" pull --ff-only
done
```
