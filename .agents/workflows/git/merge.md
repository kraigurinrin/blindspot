# Merge Workflow

1. Identify source and target branches and inspect both.
2. Fetch remote state when appropriate.
3. Identify conflicts and overlapping changes.
4. Resolve conflicts based on intended behavior (never choose `ours` or `theirs` indiscriminately).
5. Run relevant tests after conflict resolution.
6. Review the final merge diff.
7. Merge only when explicitly authorized.
8. Verify the resulting branch. Never force-push or discard user changes.
