# Feature Development Workflow

1. Read and understand the user's request.
2. Identify expected behavior and acceptance criteria.
3. Inspect `AGENTS.md`, `.agents/rules/`, and relevant **Chisle** skills.
4. Search existing implementations before writing new code.
5. **Pre-implementation checkpoint (mandatory)**: Run **Graphify** (architectural relationships) and **CodeGraph** (source navigation, call paths), then read the actual target source files.
6. Identify dependencies and side effects.
7. Create a proportional implementation plan (see `.agents/templates/implementation-plan.md`).
8. Implement the smallest appropriate change (use **Context-Mode** if tool output becomes excessive).
9. Review the code independently using **Chisle** (`chisle-review`).
10. Write or update tests.
11. Run relevant tests, lint, type checks, and builds.
12. **Post-implementation checkpoint (mandatory)**: Refresh and verify **Graphify** and **CodeGraph** (`codegraph sync` / `index`), then inspect the final `git diff`.
13. Report completed work and verification evidence, and save valuable discoveries in **Claude-Mem**.
