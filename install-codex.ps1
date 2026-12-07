$ErrorActionPreference = "Stop"

if (-not (Get-Command codex -ErrorAction SilentlyContinue)) {
  throw "Codex CLI is required. Install or update Codex, then run this script again."
}

$marketplaces = codex plugin marketplace list --json | Out-String
if ($LASTEXITCODE -ne 0) { throw "Could not read Codex plugin marketplaces." }
if ($marketplaces -notmatch '"name"\s*:\s*"learning-compass"') {
  codex plugin marketplace add HuangXinzhe/learning-compass --ref master
  if ($LASTEXITCODE -ne 0) { throw "Could not register the Learning Compass marketplace." }
}

$plugins = codex plugin list | Out-String
if ($LASTEXITCODE -ne 0) { throw "Could not read installed Codex plugins." }
if ($plugins -notmatch '(?m)^\s*learning-compass@learning-compass\s+installed') {
  codex plugin add learning-compass@learning-compass
  if ($LASTEXITCODE -ne 0) { throw "Could not install Learning Compass." }
}

Write-Host "Learning Compass is installed. Restart Codex desktop to refresh its plugin menu."
