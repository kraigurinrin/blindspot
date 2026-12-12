# Bug-Fix Workflow

1. Reproduce or establish the reported failure.
2. Inspect logs, stack traces, and relevant source code.
3. **Pre-implementation checkpoint (mandatory)**: Run **Graphify** and **CodeGraph** to trace the execution path and callers, then read the actual source files.
4. Identify the root cause (never patch symptoms without understanding the cause unless an emergency workaround is explicitly authorized).
5. Check related historical bugs using **Claude-Mem** when useful.
6. Create a minimal regression test.
7. Implement the smallest safe fix.
8. Run the regression test and relevant existing tests.
9. Review side effects with **Chisle** (`chisle-review`).
10. **Post-implementation checkpoint (mandatory)**: Refresh and verify **Graphify** and **CodeGraph**, then verify the final `git diff`.
