# Commit Workflow

Use Conventional Commits: `feat:`, `fix:`, `refactor:`, `test:`, `docs:`, `chore:`, `perf:`, `build:`, `ci:`.

1. Inspect `git status` and the complete `git diff`.
2. Stage only files related to the task (never run `git add .` blindly).
3. Review `git diff --cached` for secrets, generated files, or accidental changes.
4. Write a commit message describing the actual change.
5. Verify the resulting commit (`git log -1 --stat`).

Do not amend existing user commits without explicit permission. Do not commit automatically unless authorized.
