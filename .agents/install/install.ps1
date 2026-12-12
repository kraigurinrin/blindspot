param(
  [ValidateSet("full","mcp-only","skills-only","check","update")]
  [string]$Mode = "full",
  [switch]$DryRun,
  [switch]$Check,
  [switch]$NonInteractive,
  [switch]$Help
)

$ErrorActionPreference = "Stop"

if ($Help) {
  Write-Host "Usage: install.ps1 [-Mode full|mcp-only|skills-only|check|update] [-DryRun] [-Check] [-NonInteractive] [-Help]"
  exit 0
}

if ($Check) { $Mode = "check" }

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot = Resolve-Path (Join-Path $ScriptDir "..\..")
Write-Host "[install.ps1] Mode: $Mode | DryRun: $DryRun"

foreach ($cmd in @("git", "node", "npm", "python")) {
  $found = Get-Command $cmd -ErrorAction SilentlyContinue
  if ($found) { Write-Host "  [OK] $cmd" } else { Write-Host "  [MISSING] $cmd" }
}

if ($Mode -eq "check") { exit 0 }

$McpTarget = Join-Path $HOME ".gemini\antigravity\mcp_config.json"
$McpSource = Join-Path $RepoRoot ".agents\mcp\mcp_config.json"

if ($Mode -in @("full", "mcp-only", "update")) {
  $mergeArgs = @((Join-Path $ScriptDir "lib\mcp_merge.mjs"), "--target", $McpTarget, "--source", $McpSource)
  if ($DryRun) { $mergeArgs += "--dry-run" }
  & node @mergeArgs
  exit $LASTEXITCODE
}
