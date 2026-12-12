# Skill Activation & Discovery Guide

All 37 skills are installed in `/workspaces/blindspot/.agents/skills/`.

## Lightweight Selection Policy
- **Do not activate all skills simultaneously.**
- **Token/Output Optimization**: Pick **one** of `caveman`, `chisle`, or `ponytail` per session.
- **Investigation before editing**: Use `investigate-first` or `caveman-explore` before risky modifications.
- **YAGNI & Minimalism**: Use `lean-build` or `ponytail` when designing new features.
- **Bug fixes**: Use `surgical-patch` for focused fixes.
- **Review & Verification**: Use `verify-and-stop` or `caveman-review` / `ponytail-review` / `chisle-review` before completion.
- **Codebase Intelligence**: Use `graphify` (or `codegraph` MCP) when exploring unfamiliar architecture.

## Skill Catalog

| Skill | Purpose | When to Activate | Conflicts / Overlaps |
|---|---|---|---|
| `caveman` | Terse caveman voice, fewer tokens | Default token-saving mode | Overlaps `chisle`, `ponytail` |
| `chisle` | Concise prose + YAGNI code | Prefer normal grammar over caveman | Overlaps `caveman`, `ponytail` |
| `ponytail` | Lazy senior dev, minimal code + tests | Feature/fix with minimal diff | Overlaps `caveman`, `chisle` |
| `investigate-first` | Diagnose ambiguous failures | Unknown root cause | — |
| `surgical-patch` | Narrowest-layer bug fix | Focused bug fixes | — |
| `lean-build` | Scope-locked feature build | High overbuilding risk | — |
| `safe-refactor` | Behavior-preserving restructure | Extractions / cleanups | — |
| `verify-and-stop` | Prove existing work passes | Validation-only tasks | — |
| `graphify` | Knowledge graph query/build | Unfamiliar codebase | Overlaps `codegraph` |
| `ctx-doctor` / `ctx-stats` / `ctx-upgrade` | Context-Mode diagnostics | Using `context-mode` MCP | — |
| `caveman-commit` / `caveman-review` / `chisle-review` / `ponytail-review` / `ponytail-audit` / `chisle-audit` | Specialized review/commit | Before committing or PR | Pick one review style |
