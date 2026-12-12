# Cross-Platform Installation Guide

## Quick Start

- **Bash (Linux/macOS)**:
  ```bash
  bash .agents/install/install.sh
  ```
- **PowerShell (Windows/Linux/macOS)**:
  ```powershell
  pwsh .agents/install/install.ps1
  ```
- **Windows CMD**:
  ```cmd
  .agents\install\install.cmd
  ```

## Modes & Flags
- `--mode full|mcp-only|skills-only|check|update`
- `--dry-run` — Preview changes without modifying files
- `--check` — Inspect environment only
- `--non-interactive` — Run without prompts
- `doctor.sh` / `doctor.ps1` — Verify runtimes, MCP configs, and worker health
- `uninstall.sh` / `uninstall.ps1` — Safely remove toolkit-owned MCP entries
