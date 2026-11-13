# Installs these skills + CLAUDE.md into ~/.claude (Windows PowerShell).
# Usage:  powershell -ExecutionPolicy Bypass -File install.ps1 [-SkipBrowser]
param([switch]$SkipBrowser)
$ErrorActionPreference = 'Stop'
$repo = $PSScriptRoot
$claude = Join-Path $HOME '.claude'
$skillsDir = Join-Path $claude 'skills'
New-Item -ItemType Directory -Force $skillsDir | Out-Null

Get-ChildItem (Join-Path $repo 'skills') -Directory | ForEach-Object {
    $dest = Join-Path $skillsDir $_.Name
    if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
    Copy-Item -Recurse $_.FullName $dest
    Write-Host "  skill: $($_.Name)"
}

$md = Join-Path $claude 'CLAUDE.md'
if ((Test-Path $md) -and ((Get-FileHash $md).Hash -ne (Get-FileHash (Join-Path $repo 'CLAUDE.md')).Hash)) {
    Copy-Item $md "$md.bak" -Force
    Write-Host "  backed up existing CLAUDE.md -> CLAUDE.md.bak"
}
Copy-Item (Join-Path $repo 'CLAUDE.md') $md -Force
Write-Host "  CLAUDE.md installed"

if (-not $SkipBrowser -and (Get-Command npm -ErrorAction SilentlyContinue)) {
    Write-Host "Installing agent-browser CLI + Chrome..."
    npm i -g agent-browser
    agent-browser install
}
Write-Host "Done. Restart Claude Code to load the skills."
