# Portable adaptation of the owner's desktop toolkit. No embedded local paths or credentials.
[CmdletBinding()]
param(
    [Parameter(Mandatory,Position=0)][ValidateSet('wbc','research','vm')][string]$Command,
    [Parameter(Position=1,ValueFromRemainingArguments=$true)][ValidateSet('nvidia','google','anthropic','openai')][string[]]$Companies
)
$ErrorActionPreference = 'Stop'
switch ($Command) {
    'wbc' {
        # Networking/VPN remains manual: do not change proxy/global network settings.
        Start-Process 'https://chatgpt.com/'
    }
    'research' {
        $sites = [ordered]@{nvidia='https://developer.nvidia.com/';google='https://cloud.google.com/blog';anthropic='https://www.anthropic.com/';openai='https://openai.com/'}
        if (!$Companies) { $Companies = @('nvidia','google','anthropic','openai') }
        $urls = @($Companies | ForEach-Object { $sites[$_] } | Select-Object -Unique)
        $zone = [TimeZoneInfo]::FindSystemTimeZoneById('China Standard Time')
        $now = [TimeZoneInfo]::ConvertTime([DateTimeOffset]::UtcNow,$zone)
        $start = $now.AddDays(-7).ToString('yyyy-MM-dd HH:mm zzz')
        $end = $now.ToString('yyyy-MM-dd HH:mm zzz')
        $prompt = "Review official blogs, research and announcements from $start through $end.`n$($urls -join "`n")`nWrite a detailed Chinese briefing by organization: verified date, title, changes, concrete technical/business details, why it matters and direct official link. Merge duplicate coverage; state if no verified major items. End with up to three biggest developments."
        foreach ($url in $urls) { Start-Process $url }
        Write-Output $prompt
        if (Get-Command Set-Clipboard -ErrorAction SilentlyContinue) { $prompt | Set-Clipboard; Write-Output 'Prompt copied; paste into the intended ChatGPT/Codex conversation and review before sending.' }
    }
    'vm' {
        if (!$env:WIN_BASE_VMWARE_EXE -or !$env:WIN_BASE_VMX) { throw 'Set WIN_BASE_VMWARE_EXE and WIN_BASE_VMX locally first.' }
        if (!(Test-Path -LiteralPath $env:WIN_BASE_VMWARE_EXE -PathType Leaf) -or !(Test-Path -LiteralPath $env:WIN_BASE_VMX -PathType Leaf)) { throw 'VMware executable or VMX not found.' }
        Start-Process -FilePath $env:WIN_BASE_VMWARE_EXE -ArgumentList @('-x', ('"{0}"' -f $env:WIN_BASE_VMX))
    }
}

