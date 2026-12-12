$ErrorActionPreference = "Stop"
$McpTarget = Join-Path $HOME ".gemini\antigravity\mcp_config.json"

Write-Host "=== AI Vibe Coding Toolkit Doctor (PowerShell) ==="
foreach ($cmd in @("git", "node", "npm", "python", "bun")) {
  if (Get-Command $cmd -ErrorAction SilentlyContinue) { Write-Host "[OK] $cmd" } else { Write-Host "[MISSING] $cmd" }
}
if (Test-Path $McpTarget) {
  $json = Get-Content $McpTarget -Raw | ConvertFrom-Json
  Write-Host "[OK] MCP config valid: $McpTarget"
  Write-Host ("     Servers: " + (($json.mcpServers.PSObject.Properties.Name) -join ", "))
} else {
  Write-Host "[WARN] MCP config missing: $McpTarget"
}
