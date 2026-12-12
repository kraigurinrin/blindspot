# Dependency Update Workflow

1. Inspect lockfiles and current dependency versions.
2. Check changelogs for breaking changes.
3. Update only necessary dependencies.
4. Run full test suite and build verification after updating.
5. Inspect `git diff` on manifests and lockfiles.
