# Read-only, privacy-preserving baseline audit. No raw account or environment data.
$ErrorActionPreference = 'Continue'
$os = Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion' -ErrorAction SilentlyContinue
Write-Output ("Windows build: {0}; release: {1}" -f $os.CurrentBuild, $os.DisplayVersion)
Write-Output ("PowerShell: {0}" -f $PSVersionTable.PSVersion)
foreach ($name in @('git','gh','winget','pwsh','python','node','npm','code','wsl')) {
    $command = Get-Command $name -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($command) { Write-Output "$name : present" } else { Write-Output "$name : missing" }
}
Write-Output ("Codex global instructions present: {0}" -f (Test-Path (Join-Path $HOME '.codex\AGENTS.md')))
Write-Output ("Private local config present: {0}" -f (Test-Path (Join-Path $PSScriptRoot '..\windows\local.json')))
Write-Output 'No account data, secrets, machine names or exact executable paths were exported.'

