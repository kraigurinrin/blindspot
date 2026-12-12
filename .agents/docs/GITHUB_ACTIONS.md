# GitHub Actions Automation System

## Workflow Matrix

| Workflow | File | Trigger | Permissions | Purpose |
|---|---|---|---|---|
| **CI** | `.github/workflows/ci.yml` | `push` / `pull_request` (`main`) | `contents: read` | Validate JSON configs & core agent files |
| **PR Validation** | `.github/workflows/pr-validation.yml` | `pull_request` | `pull-requests: read` | Enforce Conventional Commit PR titles & non-empty body |
| **Safe Merge** | `.github/workflows/safe-merge.yml` | `merge_group` (`main`) | `contents: read` | Verify toolkit integrity in merge queue |
| **Auto Label** | `.github/workflows/auto-label.yml` | `pull_request` | `contents: read`, `pull-requests: write` | Apply path-based labels without removing manual labels |
| **Security Audit** | `.github/workflows/security-audit.yml` | `pull_request` (`main`), weekly `schedule` | `contents: read`, `pull-requests: read` | Dependency review on PRs |
| **Release** | `.github/workflows/release.yml` | `push` tags `v*.*.*` | `contents: write` | Create GitHub Release with generated notes |

## Security Measures
- Minimum required `permissions` per workflow.
- No `pull_request_target` execution of untrusted PR code.
- Concurrency groups cancel duplicate in-progress runs.
- No `secrets: inherit` or hardcoded credentials.

## Required GitHub Settings
- Enable **Branch Protection** on `main` requiring `CI` and `PR Validation` status checks.
- Optionally enable **Merge Queue** for `Safe Merge`.
- Enable **Dependency Graph** in repository Security settings for `dependency-review-action`.
