# GitLab CI/CD Documentation

## GitHub Actions vs. GitLab CI/CD Parity

| Capability | GitHub Actions | GitLab CI/CD | Trigger |
|---|---|---|---|
| **Toolkit Validation** | `.github/workflows/ci.yml` | `.gitlab/ci/validate.yml` (`validate_toolkit`) | `main` branch, Merge Requests |
| **MR / PR Validation** | `.github/workflows/pr-validation.yml` | `.gitlab/ci/validate.yml` (`validate_mr`) | Merge Requests |
| **Safe Merge** | `.github/workflows/safe-merge.yml` | GitLab Merge Checks + Protected Branches + Merge Trains | Merge Requests / Merge Trains |
| **Security Audit** | `.github/workflows/security-audit.yml` | `.gitlab/ci/security.yml` (`security_config_check`) | `main` branch, Merge Requests |
| **Release** | `.github/workflows/release.yml` | `.gitlab/ci/release.yml` (`release_tag`) | Tags `v*.*.*` |

## Required GitLab Project Settings
- **Protected Branches**: Protect `main` and require pipelines to succeed before merging.
- **Merge Checks**: Enable *Pipelines must succeed* and *All discussions must be resolved*.
- **Merge Trains** (Premium/Ultimate): Enable *Merged results pipelines* and *Merge trains* if available.
- **Edition Note**: Native GitLab Dependency Scanning / Ultimate Secret Detection templates are not included by default so the pipeline runs on GitLab Free as well.
