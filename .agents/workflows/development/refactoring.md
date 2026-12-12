# Refactoring Workflow

1. **Pre-implementation checkpoint (mandatory)**: Run **Graphify** and **CodeGraph** to establish existing architecture, callers, and dependencies, and identify the exact refactoring objective.
2. Record relevant baseline tests before making changes.
3. Avoid mixing large refactoring with unrelated feature development.
4. Refactor in small, reversible steps.
5. Run tests after each meaningful change.
6. Compare behavior before and after.
7. Inspect API and backward-compatibility implications.
8. **Post-implementation checkpoint (mandatory)**: Review the final `git diff` using **Chisle** (`chisle-review`), then refresh and verify **Graphify** and **CodeGraph**.
