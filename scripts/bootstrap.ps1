[CmdletBinding()]
param([switch]$InstallBase,[switch]$InstallAgentInstructions)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$manifest = Get-Content -LiteralPath (Join-Path $root 'windows\packages.json') -Raw | ConvertFrom-Json
Write-Output 'Base package plan:'
foreach ($package in $manifest.base_install_plan) { Write-Output ("  {0} ({1})" -f $package.name,$package.winget_id) }
if ($InstallBase) {
    if (!(Get-Command winget -ErrorAction SilentlyContinue)) { throw 'WinGet unavailable; use official vendors or install App Installer first.' }
    foreach ($package in $manifest.base_install_plan) {
        Write-Output ("Verify package identity: {0}" -f $package.winget_id)
        & winget show --id $package.winget_id --exact --source winget
        if ($LASTEXITCODE -ne 0) { Write-Warning 'Catalog verification failed; skipped.'; continue }
        $answer = Read-Host "Install $($package.name) from displayed catalog entry? [y/N]"
        if ($answer -ne 'y') { continue }
        & winget install --id $package.winget_id --exact --source winget
        if ($LASTEXITCODE -ne 0) { Write-Warning "Installer exit: $LASTEXITCODE" }
    }
}
if ($InstallAgentInstructions) {
    $targetDir = Join-Path $HOME '.codex'
    $target = Join-Path $targetDir 'AGENTS.md'
    if (Test-Path -LiteralPath $target) { Write-Warning 'Existing AGENTS.md preserved; manually compare and merge.' }
    else {
        if ((Read-Host 'Install global AGENTS.md for this Windows user? [y/N]') -eq 'y') {
            New-Item -ItemType Directory -Force -Path $targetDir | Out-Null
            Copy-Item -LiteralPath (Join-Path $root 'AGENTS.md') -Destination $target
            Write-Output 'Agent instructions installed.'
        }
    }
}
if (!$InstallBase -and !$InstallAgentInstructions) { Write-Output 'Dry run only. No changes made.' }
Write-Output 'Restore account-side settings and automation manually using account/restore.md.'

