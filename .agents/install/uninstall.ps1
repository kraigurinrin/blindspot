param([switch]$Yes)
$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot = Resolve-Path (Join-Path $ScriptDir "..\..")
$McpTarget = Join-Path $HOME ".gemini\antigravity\mcp_config.json"
$McpSource = Join-Path $RepoRoot ".agents\mcp\mcp_config.json"

if (-not $Yes) {
  $ans = Read-Host "Remove toolkit MCP entries from $McpTarget? [y/N]"
  if ($ans -notmatch "^[Yy]$") { Write-Host "Cancelled."; exit 0 }
}

& node (Join-Path $ScriptDir "lib\mcp_merge.mjs") --target $McpTarget --source $McpSource --remove
exit $LASTEXITCODE
