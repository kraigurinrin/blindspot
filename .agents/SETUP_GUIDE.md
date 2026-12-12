# AI Vibe Coding Toolkit — Setup Guide

> Complete installation, configuration, and maintenance guide for the AI Vibe Coding Toolkit.
>
> Target environment: Antigravity IDE, Gemini-based agents, and compatible AI coding agents.

---

## 1. Overview

This workspace integrates seven open-source projects to create a comprehensive AI-assisted development environment.

| Project | Responsibility | Integration |
|---|---|---|
| Chisle | Coding efficiency and optimization | Skills |
| Ponytail | YAGNI, simplicity, reducing overengineering | Skills + Rules |
| Caveman | Concise coding workflows and context optimization | Skills + MCP |
| Graphify | Codebase knowledge graph | CLI + MCP |
| CodeGraph | Code navigation and dependency intelligence | CLI + MCP |
| Claude-Mem | Persistent cross-session memory | Worker + MCP + Hooks |
| Context-Mode | Context and tool-output optimization | CLI + MCP |

### Architecture

The toolkit uses separate components for different responsibilities:

- Skills provide reusable capabilities and instructions.
- Rules establish consistent coding practices.
- Workflows describe repeatable development procedures.
- MCP servers expose tools to compatible AI agents.
- CLI tools provide direct command-line functionality.
- Claude-Mem provides persistent historical memory.
- Graphify and CodeGraph provide codebase intelligence.

Avoid enabling multiple tools that perform identical operations without a clear reason.

---

## 2. Directory Structure

The expected directory structure:

```text
.agents/
├── _sources/
│   ├── Chisle/
│   ├── Ponytail/
│   ├── Caveman/
│   ├── Graphify/
│   ├── CodeGraph/
│   ├── Claude-Mem/
│   └── Context-Mode/
│
├── skills/
├── rules/
│   └── upstream/
│
├── workflows/
├── mcp/
│   └── mcp_config.json
│
├── docs/
│   ├── INTEGRATION_MATRIX.md
│   ├── TOOL_SELECTION.md
│   ├── UPSTREAM_SOURCES.md
│   ├── SKILL_ACTIVATION.md
│   ├── SETUP_REPORT.md
│   └── CLAUDE_MEM_ANTIGRAVITY.md
│
├── scripts/
├── .venv-graphify/
├── README.md
└── SETUP_GUIDE.md
```

Do not assume that every directory must contain files. Some repositories may not provide compatible workflows or resources.

---

## 3. Prerequisites

Install the following tools before setting up the toolkit.

| Dependency | Purpose |
|---|---|
| Git | Clone and update repositories |
| Node.js | Node-based tools |
| npm | Package management |
| Python 3 | Graphify and Python tools |
| Bun | Claude-Mem runtime |
| jq | Validate and manipulate JSON |
| Antigravity IDE | AI agent and MCP integration |

Verify the environment:

```bash
git --version
node --version
npm --version
python3 --version
bun --version
jq --version
```

If a dependency is missing, install it using the official installation method for the operating system.

Do not install multiple competing runtime managers unnecessarily.

---

## 4. Repository Installation

### 4.1 Clone repositories

From the workspace root:

```bash
mkdir -p .agents/_sources
```

Clone each repository if it does not already exist:

```bash
git clone https://github.com/JayPokale/Chisle.git .agents/_sources/Chisle

git clone https://github.com/dietrichgebert/ponytail.git .agents/_sources/Ponytail

git clone https://github.com/juliusbrussee/caveman.git .agents/_sources/Caveman

git clone https://github.com/Graphify-Labs/graphify.git .agents/_sources/Graphify

git clone https://github.com/colbymchenry/codegraph.git .agents/_sources/CodeGraph

git clone https://github.com/thedotmack/claude-mem.git .agents/_sources/Claude-Mem

git clone https://github.com/mksglu/context-mode.git .agents/_sources/Context-Mode
```

If a repository already exists, inspect its Git status and remote before updating.

Never overwrite local modifications.

### 4.2 Record repository versions

```bash
for dir in .agents/_sources/*; do
    if [ -d "$dir/.git" ]; then
        echo "=== $dir ==="
        git -C "$dir" remote get-url origin
        git -C "$dir" rev-parse HEAD
        git -C "$dir" branch --show-current
    fi
done
```

Keep the recorded commit hashes in:

`.agents/docs/UPSTREAM_SOURCES.md`

---

## 5. Skills, Rules and Workflows

### 5.1 Skills

Imported skills are stored in:

`.agents/skills/`

Each skill should preserve its original directory structure and `SKILL.md`.

To inspect available skills:

```bash
find .agents/skills -name SKILL.md
```

Read the relevant skill before using it.

Do not activate every skill for every task.

Use `.agents/docs/SKILL_ACTIVATION.md` to determine which skill is appropriate.

### 5.2 Rules

Central coding rules are stored in:

`.agents/rules/`

Upstream rules are preserved in:

`.agents/rules/upstream/`

Rules should cover:

- Read before modifying.
- Understand architecture before implementation.
- Preserve existing functionality.
- Prefer minimal changes.
- Apply YAGNI.
- Avoid unnecessary dependencies.
- Inspect Git diffs.
- Run relevant tests.
- Never claim unverified success.

### 5.3 Workflows

Store compatible agent workflows in:

`.agents/workflows/`

Only import workflows that are compatible with the target agent.

Do not mistake GitHub Actions CI workflows for AI agent workflows.

---

## 6. MCP Configuration

### 6.1 Configuration locations

Project configuration:

```text
.agents/mcp/mcp_config.json
```

Antigravity user configuration:

```text
~/.gemini/antigravity/mcp_config.json
```

The user-level configuration is the actual Antigravity integration point in the current setup.

The project-level configuration is maintained as a reference and reproducibility record.

### 6.2 Configured MCP servers

The current integration contains:

| Server | Responsibility |
|---|---|
| Caveman | Coding workflow and context tools |
| Graphify | Knowledge graph operations |
| CodeGraph | Codebase navigation |
| Context-Mode | Context optimization |
| Claude-Mem | Persistent memory |

Always inspect the existing configuration before making changes.

Do not replace the entire `mcpServers` object.

Merge new servers while preserving existing entries.

### 6.3 Validate JSON

```bash
jq empty ~/.gemini/antigravity/mcp_config.json
jq empty .agents/mcp/mcp_config.json
```

Check configured servers:

```bash
jq '.mcpServers | keys' ~/.gemini/antigravity/mcp_config.json
```

After configuration changes, restart or reload Antigravity as appropriate.

Verify that all expected MCP tools are discoverable.

A successful JSON validation does not prove that an MCP server works.

---

## 7. Individual Tool Setup

### 7.1 Chisle

Repository:

```text
.agents/_sources/Chisle/
```

Integrated resources:

- Chisle skills.
- Chisle audit.
- Chisle help.
- Chisle review.
- Upstream rules.

Setup:

1. Inspect the original README.
2. Verify skill files.
3. Read the skill relevant to the current task.
4. Use its official commands where applicable.

No dedicated MCP server is registered in the current integration.

### 7.2 Ponytail

Repository:

```text
.agents/_sources/Ponytail/
```

Integrated resources:

- Ponytail.
- Ponytail audit.
- Ponytail debt.
- Ponytail gain.
- Ponytail help.
- Ponytail review.
- Ponytail task-to-PR.

Primary purpose:

- Reduce unnecessary complexity.
- Avoid premature abstractions.
- Apply YAGNI.
- Identify unnecessary engineering work.

Use during planning, implementation reviews, and refactoring.

No dedicated MCP server is registered in the current integration.

### 7.3 Caveman

Repository:

```text
.agents/_sources/Caveman/
```

Installed MCP package:

```text
caveman-mcp
```

Current integration:

- 22 skills.
- Upstream activation rules.
- MCP server.

Verify:

1. Inspect Antigravity MCP configuration.
2. Confirm the server starts.
3. Confirm MCP initialization.
4. Discover available tools.
5. Run an appropriate diagnostic workflow.

Do not reinstall if the current installation is healthy.

### 7.4 Graphify

Repository:

```text
.agents/_sources/Graphify/
```

Python environment:

```text
.agents/.venv-graphify/
```

The isolated environment prevents Graphify dependencies from polluting the global Python installation.

Activate:

```bash
source .agents/.venv-graphify/bin/activate
```

On Windows PowerShell:

```powershell
.\.agents\.venv-graphify\Scripts\Activate.ps1
```

Verify:

```bash
graphify --help
graphify-mcp --help
```

Use the official Graphify documentation to initialize and index the current workspace.

Do not assume that the graph is current simply because the CLI is installed.

Verify indexing and query functionality.

The MCP server must be independently tested.

### 7.5 CodeGraph

Repository:

```text
.agents/_sources/CodeGraph/
```

Build:

```bash
cd .agents/_sources/CodeGraph
npm install
npm run build
```

Prefer the lockfile-preserving installation command documented by the repository when available.

Verify:

```bash
npm run
```

Check the actual generated build artifacts.

Test:

```bash
codegraph --version
codegraph --help
```

Use the documented MCP server command from the repository configuration.

Verify:

- Process startup.
- MCP initialization.
- Tool discovery.
- Actual workspace queries.

If source code changes, rebuild using the official procedure.

### 7.6 Context-Mode

Repository:

```text
.agents/_sources/Context-Mode/
```

The current integration uses the generated release entrypoint:

```text
release-out/cli.mjs
```

Verify the actual file exists before running it.

Example:

```bash
node .agents/_sources/Context-Mode/release-out/cli.mjs --help
```

Use the documented command to start its MCP server.

Verify:

- Runtime startup.
- MCP initialization.
- Tool discovery.
- Context-processing functionality.

If the release build is missing or outdated, inspect the upstream build instructions before rebuilding.

### 7.7 Claude-Mem

Repository:

```text
.agents/_sources/Claude-Mem/
```

Claude-Mem is the persistent memory backend.

Current integration:

- Claude-Mem v17.3.7.
- Bun v1.4.5.
- Local SQLite storage.
- Local worker.
- MCP server.
- Antigravity IDE integration.

Official installer:

```bash
npx -y claude-mem install --ide antigravity
```

Before rerunning the installer, inspect the current installation and upstream instructions.

Do not reinstall unnecessarily.

#### Worker health

Default local endpoint:

```text
http://127.0.0.1:37700/api/health
```

Check:

```bash
curl -s http://127.0.0.1:37700/api/health
```

Expected healthy response should indicate:

- Worker status is OK.
- Initialization is complete.
- MCP is ready.

#### Search API

Example:

```bash
curl -G http://127.0.0.1:37700/api/search \
  --data-urlencode "query=test" \
  --data-urlencode "limit=3"
```

#### Persistent storage

Current database location:

```text
~/.claude-mem/
```

Current configuration uses local SQLite storage with cloud sync disabled.

Do not delete this directory when troubleshooting unless the user explicitly requests it and a backup has been made.

#### MCP integration

Verify the `claude-mem` server in:

```text
~/.gemini/antigravity/mcp_config.json
```

Test:

1. MCP initialize.
2. Tool discovery.
3. Memory search.
4. Memory retrieval.
5. Memory persistence after worker restart.

#### Session memory workflow

At the start of a coding task:

- Search for relevant project history.
- Retrieve previous architectural decisions.
- Check known bugs and solutions.

During implementation:

- Save useful discoveries.
- Save important design decisions.
- Avoid storing secrets or irrelevant logs.

At the end:

- Save a concise summary when supported.
- Record important file paths and commits.
- Avoid duplicate observations.

Do not assume automatic session-end hooks work without testing the actual Antigravity lifecycle.

See:

`docs/CLAUDE_MEM_ANTIGRAVITY.md`

---

## 8. Recommended Vibe Coding Workflow

Use the tools according to their responsibilities.

### Phase 1: Understand

1. Search Claude-Mem for historical context.
2. Read the project's AGENTS.md and relevant rules.
3. Use Graphify to understand architectural relationships.
4. Use CodeGraph to navigate relevant source code.
5. Apply investigation-first skills.

### Phase 2: Plan

1. Identify the actual problem.
2. Identify existing implementations.
3. Avoid duplicate features.
4. Apply Ponytail and YAGNI principles.
5. Select the smallest safe implementation.

### Phase 3: Implement

1. Follow central engineering rules.
2. Use relevant skills.
3. Preserve existing architecture.
4. Keep changes focused.
5. Avoid unnecessary abstractions.
6. Use Context-Mode when tool output becomes excessive.

### Phase 4: Verify

1. Inspect Git diff.
2. Run relevant tests.
3. Run type checks.
4. Run lint.
5. Build the project.
6. Review the implementation.
7. Fix actual failures.

### Phase 5: Preserve Knowledge

1. Record important architectural discoveries.
2. Save reusable solutions in Claude-Mem.
3. Update project documentation when necessary.
4. Keep Graphify and CodeGraph indexes current using their supported procedures.

---

## 9. Maintenance and Updates

### Update upstream repositories

Inspect the current Git state first:

```bash
for dir in .agents/_sources/*; do
    if [ -d "$dir/.git" ]; then
        echo "=== $dir ==="
        git -C "$dir" status --short
    fi
done
```

Only pull updates when the repository has no conflicting local modifications, or after carefully reconciling them.

Example:

```bash
git -C .agents/_sources/Chisle pull --ff-only
```

Repeat for other repositories as appropriate.

After updates:

1. Review upstream changes.
2. Check for changed dependencies.
3. Check for new skills and rules.
4. Rebuild tools when necessary.
5. Revalidate MCP configurations.
6. Update commit hashes.
7. Update integration documentation.

Never blindly overwrite imported resources.

### Backup

Back up:

- `.agents/`
- `~/.gemini/antigravity/mcp_config.json`
- `~/.claude-mem/`

Do not commit private memory databases or credentials into Git.

---

## 10. Troubleshooting

### MCP server does not appear

Check:

1. JSON syntax.
2. Executable paths.
3. Runtime availability.
4. Working directory.
5. Environment variables.
6. Server logs.

Restart Antigravity after configuration changes.

### Graphify cannot run

Check:

- Python environment.
- Installed dependencies.
- CLI entrypoint.
- Index initialization.
- Workspace permissions.

### CodeGraph fails to start

Check:

- Node.js version.
- Dependency installation.
- Build output.
- CLI entrypoint.
- MCP startup command.

### Context-Mode fails

Check:

- Node.js runtime.
- Generated release files.
- Build process.
- MCP transport configuration.

### Claude-Mem worker is unavailable

Check:

```bash
curl -s http://127.0.0.1:37700/api/health
```

Then inspect:

- Bun installation.
- Worker process.
- SQLite permissions.
- Port 37700 availability.
- Worker logs.

Do not delete the memory database to fix a worker startup problem.

### Skills are not activated

Check:

- Skill directory.
- `SKILL.md` existence.
- Frontmatter validity.
- Agent compatibility.
- Skill activation instructions.

A skill existing on disk does not necessarily mean the agent has discovered or activated it.

---

## 11. Verification Checklist

Use this checklist after a fresh setup or major update.

### Repository integrity

- [ ] All seven repositories exist.
- [ ] Git remotes are correct.
- [ ] Commit hashes are recorded.
- [ ] No user modifications were overwritten.

### Agent resources

- [ ] Skills are discoverable.
- [ ] Rules are preserved.
- [ ] Workflows are compatible.
- [ ] Activation documentation is current.

### CLI and MCP

- [ ] Caveman works.
- [ ] Graphify works.
- [ ] CodeGraph works.
- [ ] Context-Mode works.
- [ ] Claude-Mem works.
- [ ] MCP configurations are valid.
- [ ] All expected tools are discoverable.

### Persistent memory

- [ ] Claude-Mem worker is healthy.
- [ ] SQLite storage is accessible.
- [ ] Search works.
- [ ] Memory persists after restart.
- [ ] Antigravity can access the memory tools.

### Documentation

- [ ] README is current.
- [ ] Integration matrix is current.
- [ ] Tool selection guide is current.
- [ ] Setup report is current.
- [ ] Upstream versions are recorded.

---

## 12. Documentation References

Consult these files for detailed information:

| Document | Purpose |
|---|---|
| `README.md` | Toolkit overview |
| `docs/INTEGRATION_MATRIX.md` | Integration status |
| `docs/TOOL_SELECTION.md` | Tool selection |
| `docs/UPSTREAM_SOURCES.md` | Source repositories |
| `docs/SKILL_ACTIVATION.md` | Skill activation |
| `docs/SETUP_REPORT.md` | Installation verification |
| `docs/CLAUDE_MEM_ANTIGRAVITY.md` | Persistent memory integration |

Official upstream repositories:

- https://github.com/JayPokale/Chisle
- https://github.com/dietrichgebert/ponytail
- https://github.com/juliusbrussee/caveman
- https://github.com/Graphify-Labs/graphify
- https://github.com/colbymchenry/codegraph
- https://github.com/thedotmack/claude-mem
- https://github.com/mksglu/context-mode

---

## 13. Important Engineering Principles

1. Read source code before changing it.
2. Inspect the current architecture before implementing features.
3. Reuse existing components and utilities.
4. Prefer small, reversible changes.
5. Avoid unnecessary dependencies.
6. Do not blindly overwrite configuration files.
7. Preserve all existing user customizations.
8. Verify every installation and integration.
9. Distinguish installed, configured, and verified states.
10. Never claim success without evidence.

**Final objective:** Maintain a reliable, reproducible, and efficient AI Vibe Coding environment in which Antigravity can use codebase intelligence, specialized skills, context optimization, and persistent project memory without unnecessary complexity.
