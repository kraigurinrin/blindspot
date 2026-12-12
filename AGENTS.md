# AGENTS.md — Canonical Engineering Instructions

This file is the canonical engineering instruction document for all compatible AI coding agents operating in `/workspaces/blindspot`.

## 1. Core Engineering Philosophy

Follow this sequence for all engineering tasks:
**Read → Understand → Plan → Implement → Review → Test → Verify → Document.**

For Git operations:
**Inspect → Branch → Implement → Verify → Stage → Review → Commit → Merge (with authorization) → Verify.**

## 2. Mandatory Codebase Intelligence Checkpoints

For every coding task that modifies source code, configuration, architecture, dependencies, tests, or project behavior, **Graphify** and **CodeGraph** are mandatory checkpoints:

**Before implementation:**
`Graphify → CodeGraph → Direct Source Inspection → Plan → Implement`
1. **Graphify**: Check/refresh the knowledge graph and query architectural relationships, callers, and affected subsystems.
2. **CodeGraph**: Locate implementations, trace call paths, and inspect symbol dependencies.
3. **Direct Source Inspection**: Read the actual target files before editing.

**After implementation:**
`Review → Test → Graphify Refresh → CodeGraph Refresh → Final Verification`
1. Refresh Graphify and verify changed components are represented.
2. Refresh CodeGraph (`codegraph sync` or `codegraph index`) and verify updated symbols/dependencies.
3. If either tool is unavailable, report the gap and fall back to direct source inspection (do not fabricate index/graph results).

See `.agents/templates/codebase-intelligence-checklist.md`.

## 3. Mandatory Project Discovery

Before modifying any project:
1. Detect project type, language, framework, and build system.
2. Locate and read existing agent instructions (`AGENTS.md`, `.agents/rules/`, `.agents/docs/`).
3. Inspect `README.md`, package manifests, and dependency configuration.
4. Inspect architecture, entrypoints, and existing implementations before creating new ones.
5. Inspect tests, lint, type-check, and build commands.
6. Inspect `git status` and preserve all existing user modifications.

If entering a project without `AGENTS.md`, run `.agents/workflows/project/project-discovery.md` and `.agents/workflows/project/project-bootstrap.md` before implementing changes.

## 3. Primary Tool Selection

- **Coding workflows, review, audits, optimization**: **Chisle** (`.agents/skills/chisle*`)
- **Architecture & knowledge graph**: **Graphify** (`.agents/.venv-graphify/bin/graphify-mcp`)
- **Source navigation & dependencies**: **CodeGraph** (`codegraph` MCP)
- **Persistent cross-session memory**: **Claude-Mem** (`claude-mem` MCP + `http://127.0.0.1:37700`)
- **Excessive context / tool output**: **Context-Mode** (`context-mode` MCP)
- **Legacy (disabled by default)**: **Caveman** and **Ponytail** (retained in `.agents/_sources/` and `.agents/skills/` for backward compatibility).

See `.agents/docs/TOOL_SELECTION.md` and `.agents/docs/SKILL_ACTIVATION.md`.

## 4. Mandatory Engineering Principles

- **Source-first**: Read source code before modifying it.
- **Reuse first**: Search for existing implementations before writing new code.
- **Minimal, focused diffs**: Apply YAGNI; avoid unnecessary abstractions and duplicate dependencies.
- **Backward compatibility & explicit errors**: Preserve existing behavior and handle errors explicitly.
- **Security by default**: Never expose credentials, secrets, or private data.
- **Evidence-based verification**: Run relevant tests, lint, type checks, and builds. Never fabricate test results or claim unverified success.

## 5. Permission & Safety Boundaries

**Agents may autonomously:**
- Read source code, search files, analyze architecture, write plans.
- Modify files within the requested scope.
- Run safe test, build, lint, and type-check commands.
- Inspect `git status` and `git diff`.

**Agents must obtain explicit approval before:**
- Deleting user data or important files.
- Resetting or cleaning Git state, force-pushing, or overwriting user changes.
- Merging branches or publishing releases when not explicitly authorized.
- Running destructive database migrations or modifying production infrastructure.
