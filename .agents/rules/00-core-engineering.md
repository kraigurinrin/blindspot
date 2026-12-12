# Core Engineering & Vibe Coding Rules

1. **Read before modifying**: Always read existing source code and understand the architecture before editing.
2. **Reuse first**: Reuse existing components, utilities, and patterns rather than reinventing them.
3. **Minimal changes & YAGNI**: Prefer minimal, surgical changes. Avoid unnecessary abstractions and duplicate dependencies.
4. **Preserve user state**: Never blindly overwrite user customizations or configuration files.
5. **Git discipline**: Inspect `git status` and `git diff` before and after modifications.
6. **Real verification**: Verify changes with actual tests and build commands. Never claim a test passed unless it ran and passed after your final edit.
7. **Mandatory codebase intelligence**: Run **Graphify** and **CodeGraph** before implementation (`Graphify → CodeGraph → Direct Source Inspection → Plan`) and refresh/verify both after implementation (`Review → Test → Graphify Refresh → CodeGraph Refresh → Final Verification`).
8. **Tooling discipline**: Use persistent memory (**Claude-Mem**) only when verified, and optimize token/context usage (**Chisle**, **Context-Mode**) without sacrificing correctness.
