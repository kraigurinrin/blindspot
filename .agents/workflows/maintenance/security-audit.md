# Security Audit Workflow

1. Check for hardcoded secrets, tokens, or credentials.
2. Inspect third-party scripts and unpinned dependencies.
3. Verify local services (e.g., Claude-Mem worker) bind to `127.0.0.1` only.
4. Review input validation, auth boundaries, and file-system permissions.
