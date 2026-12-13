# AGENTS.md — Canonical Engineering Instructions

This file is the canonical engineering instruction document for all compatible AI coding agents operating in `/workspaces/blindspot`.

## 1. Core Engineering Philosophy

Follow this sequence for all engineering tasks:
**Read → Understand → Plan → Implement → Review → Test → Verify → Document.**

For Git operations:
**Inspect → Branch → Implement → Verify → Stage → Review → Commit → Merge (with authorization) → Verify.**

## 2. Mandatory Cross-Platform Architecture (Non-Negotiable)

Blindspot supports four platforms with fixed architectural responsibilities:

| Platform | Technology | Location | Responsibilities |
|---|---|---|---|
| **Android** | Flutter + Rust | `apps/mobile/` | Flutter UI, Rust shared business logic via FRB (`crates/blindspot-ffi`) |
| **iOS** | Flutter + Rust | `apps/mobile/` | Flutter UI, Rust shared business logic via FRB (`crates/blindspot-ffi`) |
| **Windows** | Native Rust + Slint | `apps/windows/` | Native Windows UI consuming shared Rust crates directly |
| **Web** | SvelteKit + TypeScript | `apps/web/` | Preserve existing Web stack and architecture |
| **Shared Core** | Rust Workspace | `crates/` | Platform-agnostic domain models, validation, and business logic |

Do not migrate, replace, or introduce a different framework without explicit authorization.

### 2.1 Mandatory Cross-Platform Implementation
Whenever implementing a new feature, modifying existing functionality, fixing a bug, or changing shared behavior:
- Always inspect the implementation across all four platforms.
- Determine how the change applies to Android, iOS, Windows, and Web.
- Implement corresponding changes on every applicable platform; keep behavior, functionality, data structures, and UX consistent.
- Android and iOS share `apps/mobile/` and the Rust Core; changes affecting them must be verified for both platforms.
- Windows and Web must receive equivalent functionality through their respective architectures.
- Never consider a task complete simply because it works on the single platform currently being edited.

### 2.2 Shared Business Logic
- Implement reusable business logic in the Rust Shared Core (`crates/`) whenever appropriate; avoid duplicating business logic in Flutter, Windows, and Web.
- Expose Rust functionality to Flutter through Flutter–Rust Bridge (`crates/blindspot-ffi`).
- Windows (`apps/windows/`) consumes Rust crates directly.
- Web (`apps/web/`) follows its existing SvelteKit + TypeScript architecture and compatible data contracts; do not force Web to use FRB or Flutter.
- Keep platform-specific UI and native integration code separate from shared domain logic.

### 2.3 Cross-Platform Change Workflow
1. **Inspect:** Read relevant source code, `AGENTS.md`, `DESIGN.md`, and `ARCHITECTURE.md`.
2. **Audit:** Locate the feature and its dependencies across all four platforms.
3. **Plan:** Identify required changes for Android, iOS, Windows, and Web.
4. **Implement:** Update all applicable implementations.
5. **Synchronize:** Ensure shared data models, business rules, and behavior remain consistent.
6. **Test:** Run relevant tests and checks for each affected platform.
7. **Report:** Document which platforms were updated, which tests passed, and any remaining limitations.

### 2.4 No Platform Left Behind (Prohibited Practices)
- Implementing a feature only on Web while ignoring Mobile and Windows.
- Implementing a feature only in Flutter while ignoring Windows and Web.
- Fixing a bug on one platform without checking whether it exists on other platforms.
- Maintaining different business rules for the same feature across platforms without an explicit architectural reason.
- Replacing existing platform architecture to make implementation easier, or overwriting existing functionality without inspecting its dependencies.
- If a feature genuinely cannot apply to a platform, document the technical reason explicitly instead of silently skipping it.

### 2.5 Definition of Done
A cross-platform task is complete only when:
- All applicable platforms have received corresponding changes (Android/iOS via shared Flutter + Rust, Windows, and Web).
- Shared behavior and data contracts remain consistent.
- Relevant tests and builds have been executed for each affected platform.
- Remaining platform-specific limitations are explicitly reported. If a platform cannot be tested in the current environment, report it as **NOT VERIFIED** — never claim all platforms passed based on tests from only one platform.

## 3. Mandatory Codebase Intelligence Checkpoints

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

## 4. Mandatory Project Discovery

Before modifying any project:
1. Detect project type, language, framework, and build system.
2. Locate and read existing agent instructions (`AGENTS.md`, `.agents/rules/`, `.agents/docs/`).
3. Inspect `README.md`, package manifests, and dependency configuration.
4. Inspect architecture, entrypoints, and existing implementations before creating new ones.
5. Inspect tests, lint, type-check, and build commands.
6. Inspect `git status` and preserve all existing user modifications.

If entering a project without `AGENTS.md`, run `.agents/workflows/project/project-discovery.md` and `.agents/workflows/project/project-bootstrap.md` before implementing changes.

## 5. Primary Tool Selection

- **Coding workflows, review, audits, optimization**: **Chisle** (`.agents/skills/chisle*`)
- **Architecture & knowledge graph**: **Graphify** (`.agents/.venv-graphify/bin/graphify-mcp`)
- **Source navigation & dependencies**: **CodeGraph** (`codegraph` MCP)
- **Persistent cross-session memory**: **Claude-Mem** (`claude-mem` MCP + `http://127.0.0.1:37700`)
- **Excessive context / tool output**: **Context-Mode** (`context-mode` MCP)
- **Legacy (disabled by default)**: **Caveman** and **Ponytail** (retained in `.agents/_sources/` and `.agents/skills/` for backward compatibility).

See `.agents/docs/TOOL_SELECTION.md` and `.agents/docs/SKILL_ACTIVATION.md`.

## 6. Mandatory Engineering Principles

- **Source-first**: Read source code before modifying it.
- **Reuse first**: Search for existing implementations before writing new code.
- **Minimal, focused diffs**: Apply YAGNI; avoid unnecessary abstractions and duplicate dependencies.
- **Backward compatibility & explicit errors**: Preserve existing behavior and handle errors explicitly.
- **Security by default**: Never expose credentials, secrets, or private data.
- **Evidence-based verification**: Run relevant tests, lint, type checks, and builds. Never fabricate test results or claim unverified success.

## 7. Permission & Safety Boundaries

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
