# Code Review Workflow

Use **Chisle** (`chisle-review` / `chisle-audit`) as the primary review lens.

Review for:
- Correctness and logic errors
- Edge cases
- Security
- Performance and resource management
- Concurrency issues
- Backward compatibility
- Maintainability and test coverage
- Unintended changes

Prioritize findings by severity (`Critical`, `High`, `Medium`, `Low`).
Every finding must identify the file and location, explain the impact, and provide a practical correction. Do not report stylistic preferences as functional defects.
