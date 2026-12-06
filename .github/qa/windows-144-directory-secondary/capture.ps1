$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

function Invoke-OwnedProcess {
    param(
        [string] $Executable,
        [string[]] $ArgumentList,
        [string] $Label,
        [int] $TimeoutSeconds
    )
    $process = Start-Process -FilePath $Executable -ArgumentList $ArgumentList -PassThru `
        -RedirectStandardOutput (Join-Path $scratch "$Label-stdout.txt") `
        -RedirectStandardError (Join-Path $scratch "$Label-stderr.txt")
    try {
        if (-not $process.WaitForExit($TimeoutSeconds * 1000)) {
            $process.Kill($true)
            $process.WaitForExit()
            throw "$Label timed out"
        }
        if ($process.ExitCode -ne 0) { throw "$Label exited with code $($process.ExitCode)" }
    } finally {
        $process.Dispose()
    }
}

function Assert-OfflineRule {
    param([string] $Name, [string] $Program)
    $rule = Get-NetFirewallRule -Name $Name -PolicyStore ActiveStore
    $filter = $rule | Get-NetFirewallApplicationFilter
    if ($rule.Action -ne 'Block' -or $rule.Direction -ne 'Outbound' -or
        $rule.Enabled -ne 'True' -or $filter.Program -ne $Program) {
        throw 'Application isolation did not activate'
    }
}

if ($env:GITHUB_ACTIONS -ne 'true' -or $env:GITHUB_REPOSITORY -ne 'levindong2026/klakk-downloads' -or
    $env:GITHUB_REF -ne 'refs/heads/codex/windows144-directory-secondary-20261206' -or $env:GITHUB_RUN_ATTEMPT -ne '1' -or
    $env:RUNNER_ENVIRONMENT -ne 'github-hosted' -or $env:RUNNER_OS -ne 'Windows' -or $env:RUNNER_ARCH -ne 'X64') {
    throw 'Unexpected execution context'
}
if ((Get-Service -Name MpsSvc).Status -ne 'Running' -or
    @(Get-NetFirewallProfile -PolicyStore ActiveStore | Where-Object { $_.Enabled -ne 'True' }).Count -ne 0) {
    throw 'Windows Firewall is not enforcing every profile'
}
Get-Command node -ErrorAction Stop | Out-Null

$releaseHash = '65413b1048ff189186cfc683ed00feb6bc7e39f711930bb24e5a0a1eff54e406'
$releaseUrl = 'https://downloads.tryklakk.com/Klakk-1.4.4-Windows-Setup.exe'
$scratch = Join-Path $env:RUNNER_TEMP "klakk-directory-secondary-$env:GITHUB_RUN_ID"
if (Test-Path -LiteralPath $scratch) { throw 'Capture directory already exists' }
[void] (New-Item -Path $scratch -ItemType Directory)
$setup = Join-Path $scratch 'Klakk-1.4.4-Windows-Setup.exe'
$installRoot = Join-Path $scratch 'installed'
$app = Join-Path $installRoot 'Klakk.Windows.exe'
$images = Join-Path $scratch 'screens'
$ruleNames = @("KlakkPadSetup-$env:GITHUB_RUN_ID", "KlakkPadApp-$env:GITHUB_RUN_ID")
$createdRules = [System.Collections.Generic.List[string]]::new()

try {
    Invoke-WebRequest -Uri $releaseUrl -OutFile $setup -TimeoutSec 120
    $size = (Get-Item -LiteralPath $setup).Length
    if ($size -ne 116945602 -or (Get-FileHash -LiteralPath $setup -Algorithm SHA256).Hash -ne $releaseHash) {
        throw 'Installer size or SHA-256 mismatch'
    }
    foreach ($binding in @(@{ Name = $ruleNames[0]; Program = $setup }, @{ Name = $ruleNames[1]; Program = $app })) {
        New-NetFirewallRule -Name $binding.Name -DisplayName $binding.Name -Program $binding.Program `
            -Direction Outbound -Action Block -Enabled True -Profile Any | Out-Null
        $createdRules.Add($binding.Name)
        Assert-OfflineRule -Name $binding.Name -Program $binding.Program
    }

    $installArgs = @('/VERYSILENT', '/SUPPRESSMSGBOXES', '/NORESTART', '/NOCLOSEAPPLICATIONS',
        '/SP-', '/NOICONS', "/DIR=`"$installRoot`"")
    Invoke-OwnedProcess -Executable $setup -ArgumentList $installArgs -Label 'setup' -TimeoutSeconds 90
    $appVersion = (Get-Item -LiteralPath $app).VersionInfo
    if ($appVersion.FileVersion -ne '1.4.4.0' -or $appVersion.ProductVersion -notmatch '^1\.4\.4(?:\+[0-9a-f]+)?$') {
        throw 'Unexpected installed version'
    }
    $reader = [IO.BinaryReader]::new([IO.File]::OpenRead($app))
    try {
        if ($reader.ReadUInt16() -ne 0x5a4d) { throw 'Not a Windows executable' }
        $reader.BaseStream.Position = 0x3c
        $reader.BaseStream.Position = $reader.ReadInt32()
        if ($reader.ReadUInt32() -ne 0x4550 -or $reader.ReadUInt16() -ne 0x8664) {
            throw 'Installed executable is not x64'
        }
    } finally {
        $reader.Dispose()
    }
    Assert-OfflineRule -Name $ruleNames[1] -Program $app
    $env:KLAKK_SMOKE_SCREENSHOT_DIR = $images
    Invoke-OwnedProcess -Executable $app -ArgumentList @('--smoke-test') -Label 'capture' -TimeoutSeconds 100
    Assert-OfflineRule -Name $ruleNames[1] -Program $app

    $audio = Join-Path $images 'en/audio.png'
    $purchase = Join-Path $images 'en/purchase.png'
    foreach ($filename in @($audio, $purchase)) {
        $file = Get-Item -LiteralPath $filename
        if ($file.Length -lt 2048 -or $file.Length -gt 256KB -or
            ($file.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
            throw 'Settings image size or attributes invalid'
        }
        $png = [IO.File]::ReadAllBytes($file.FullName)
        if ([Convert]::ToHexString($png, 0, 8) -ne '89504E470D0A1A0A') { throw 'Invalid PNG signature' }
    }
    $manifestPath = Join-Path $scratch 'capture.json'
    @{
        githubRun = $env:GITHUB_RUN_ID
        githubCommit = $env:GITHUB_SHA
        installer = @{ sha256 = $releaseHash; size = $size }
        executable = @{
            sha256 = (Get-FileHash -LiteralPath $app -Algorithm SHA256).Hash.ToLowerInvariant()
            fileVersion = $appVersion.FileVersion
            productVersion = $appVersion.ProductVersion
            machine = 'x64'
        }
        images = @{
            'audio.png' = (Get-FileHash -LiteralPath $audio -Algorithm SHA256).Hash.ToLowerInvariant()
            'purchase.png' = (Get-FileHash -LiteralPath $purchase -Algorithm SHA256).Hash.ToLowerInvariant()
        }
    } | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath $manifestPath -Encoding utf8NoBOM
    $archive = Join-Path $scratch 'capture.zip'
    $sealed = Join-Path $scratch 'capture.sealed.json'
    Compress-Archive -LiteralPath @($audio, $purchase, $manifestPath) -DestinationPath $archive
    & node (Join-Path $PSScriptRoot 'seal-capture.mjs') seal `
        (Join-Path $PSScriptRoot 'recipient.pem') $archive $sealed
    if ($LASTEXITCODE -ne 0 -or -not (Test-Path -LiteralPath $sealed)) {
        throw 'Could not seal capture'
    }
    $envelope = Get-Content -LiteralPath $sealed -Raw
    $envelopeHash = (Get-FileHash -LiteralPath $sealed -Algorithm SHA256).Hash.ToLowerInvariant()
    Write-Host "KLAKK_SEALED_CAPTURE_SHA256=$envelopeHash"
    for ($offset = 0; $offset -lt $envelope.Length; $offset += 960) {
        $length = [Math]::Min(960, $envelope.Length - $offset)
        Write-Host ('KLAKK_SEALED_CAPTURE_PART_{0:D4}={1}' -f [int]($offset / 960), $envelope.Substring($offset, $length))
    }
} finally {
    try {
        Remove-Item -LiteralPath $scratch -Recurse -Force
    } finally {
        foreach ($ruleName in $createdRules) {
            Remove-NetFirewallRule -Name $ruleName -ErrorAction SilentlyContinue
        }
    }
}
