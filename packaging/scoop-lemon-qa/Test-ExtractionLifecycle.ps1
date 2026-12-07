$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
if ($env:GITHUB_REPOSITORY -ne 'levindong2026/klakk-downloads' -or
    $env:GITHUB_REF -ne 'refs/heads/codex/scoop-lemon-native-20261207' -or
    $env:RUNNER_ENVIRONMENT -ne 'github-hosted') {
    throw 'This fixture is for the dedicated hosted QA branch only.'
}
$architecture = [Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
if ($architecture -ne $env:EXPECTED_ARCHITECTURE) { throw "Wrong native runner: $architecture" }
$fixture = Join-Path $PSScriptRoot 'klakk.json'
$fixtureHash = '26750c9ce55fe50b8b6c9519bdc4e04303f3abd160b3ac2bf839eafa89042b3b'
if ((Get-FileHash $fixture -Algorithm SHA256).Hash -ine $fixtureHash) { throw 'Manifest input differs from the reviewed fixture.' }

$protocol = 'HKCU:\Software\Classes\klakk-windows'
$commandKey = "$protocol\shell\open\command"
$runKey = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run'
$innoKey = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\{398236E7-8E2E-4998-934F-5E54AFA110E1}_is1'
$appData = Join-Path $env:LOCALAPPDATA 'Klakk'
$existingRun = (Get-ItemProperty -LiteralPath $runKey -Name 'Klakk' -ErrorAction SilentlyContinue).Klakk
if ((Test-Path $protocol) -or (Test-Path $innoKey) -or (Test-Path $appData) -or $existingRun -or
    (Get-Process 'Klakk.Windows' -ErrorAction SilentlyContinue)) {
    throw 'Hosted runner is not clean. No existing app, user data or registry values touched.'
}
$env:SCOOP = Join-Path $env:RUNNER_TEMP 'Klakk Lemon QA'
$boot = Join-Path $env:RUNNER_TEMP 'scoop-install.ps1'
Invoke-WebRequest 'https://raw.githubusercontent.com/ScoopInstaller/Install/1e2f334083d609986d8c8bc9e31ae8e87c39fab4/install.ps1' -OutFile $boot
& $boot -RunAsAdmin -ScoopDir $env:SCOOP
$scoop = Join-Path $env:SCOOP 'shims\scoop.ps1'
$core = Join-Path $env:SCOOP 'apps\scoop\current'
function Invoke-Scoop {
    param([string[]] $Arguments, [string] $ExpectedFailure)
    $message = @(& pwsh -NoProfile -NonInteractive -File $scoop @Arguments 2>&1)
    $result = $LASTEXITCODE
    if ($ExpectedFailure) {
        if ($result -eq 0 -or ($message -join "`n") -notmatch [regex]::Escape($ExpectedFailure)) {
            $message | Write-Host
            throw 'Expected installation guard did not run.'
        }
    } elseif ($result -ne 0) {
        $message | Write-Host
        throw "Unexpected Scoop failure ($result): $Arguments"
    }
}

Invoke-Scoop -Arguments @('update')
$expectedCore = 'fdd8f6a77e42e9650a53b0a6f033b92f263e6dc5'
& git -C $core fetch origin $expectedCore --depth=1
if ($LASTEXITCODE -ne 0) { throw 'Could not fetch the locked Scoop core.' }
& git -C $core checkout --detach $expectedCore
if ($LASTEXITCODE -ne 0 -or (& git -C $core rev-parse HEAD).Trim() -ne $expectedCore) { throw 'Scoop core was not locked.' }

$schema = Join-Path $core 'schema.json'
if (-not (Get-Content $fixture -Raw | Test-Json -SchemaFile $schema)) { throw 'Scoop schema check failed.' }
$arm = $architecture -eq 'Arm64'
$archOption = if ($arm) { 'arm64' } else { '64bit' }
$exeMachine = if ($arm) { 0xaa64 } else { 0x8664 }
$exePath = Join-Path $env:SCOOP 'apps\klakk\1.4.4\Klakk.Windows.exe'
$currentExe = Join-Path $env:SCOOP 'apps\klakk\current\Klakk.Windows.exe'
$unrelated = Join-Path $env:RUNNER_TEMP 'Deliberately separate QA app'
$foreignExe = Join-Path $unrelated 'Klakk.Windows.exe'
$foreignCommand = '"{0}" "%1"' -f $foreignExe
$foreignStartup = '"{0}" --background' -f $foreignExe
$knownHash = '65413b1048ff189186cfc683ed00feb6bc7e39f711930bb24e5a0a1eff54e406'

try {
    # A clean CI profile may not have the parent Uninstall key yet.
    $guardKey = [Microsoft.Win32.Registry]::CurrentUser.CreateSubKey($innoKey.Substring('HKCU:\'.Length))
    try {
        $separateUninstaller = '"{0}"' -f (Join-Path $unrelated 'unins000.exe')
        $guardKey.SetValue('UninstallString', $separateUninstaller)
    } finally { $guardKey.Dispose() }
    Invoke-Scoop -Arguments @('install', $fixture, '--arch', $archOption) -ExpectedFailure 'Another Klakk installation is registered'
    if ((Get-Item -LiteralPath $innoKey).GetValue('UninstallString') -ne $separateUninstaller -or (Test-Path $protocol)) {
        throw 'Another installer was changed by the rejected attempt.'
    }
    $stagedOnly = Split-Path $exePath
    $receipts = @('scoop-install.json','scoop-manifest.json','install.json','manifest.json') |
        ForEach-Object { Join-Path $stagedOnly $_ } | Where-Object { Test-Path -LiteralPath $_ }
    $currentDirectory = Split-Path $currentExe
    $shortcut = Join-Path ([Environment]::GetFolderPath('StartMenu')) 'Programs\Scoop Apps\Klakk.lnk'
    if ($receipts -or (Test-Path $currentDirectory) -or (Test-Path $shortcut)) {
        throw 'The rejected install created an installation receipt, current junction or shortcut.'
    }
    if (Test-Path -LiteralPath $stagedOnly) { Remove-Item -LiteralPath $stagedOnly -Recurse -ErrorAction Stop }
    Remove-Item -LiteralPath $innoKey -ErrorAction Stop
    Write-Host 'PASS per-user website-install guard left the existing registration intact.'

    Invoke-Scoop -Arguments @('install', $fixture, '--arch', $archOption)
    $cache = @(Get-ChildItem (Join-Path $env:SCOOP 'cache') -File -Filter 'klakk#1.4.4#*.exe')
    if ($cache.Count -ne 1 -or $cache[0].Length -ne 116945602 -or
        (Get-FileHash $cache[0].FullName -Algorithm SHA256).Hash -ine $knownHash) {
        throw 'Scoop did not save the exact official EXE.'
    }
    $r = [IO.BinaryReader]::new([IO.File]::OpenRead($exePath))
    try {
        if ($r.ReadUInt16() -ne 0x5a4d) { throw 'Missing DOS marker' }
        $r.BaseStream.Position = 0x3c
        $r.BaseStream.Position = $r.ReadUInt32()
        if ($r.ReadUInt32() -ne 0x4550 -or $r.ReadUInt16() -ne $exeMachine) { throw 'Wrong native PE' }
    } finally { $r.Dispose() }
    $packs = @(Get-ChildItem (Join-Path (Split-Path $exePath) 'SoundPacks') -Filter config.json -Recurse)
    if ($packs.Count -ne 14) { throw 'Unexpected extracted sound pack count' }
    $actual = (Get-Item -LiteralPath $commandKey).GetValue('')
    if ($actual -ne ('"{0}" "%1"' -f $currentExe) -or -not (Test-Path $currentExe) -or
        (Get-Item -LiteralPath $protocol).GetValue('URL Protocol') -ne '') {
        throw 'Registration does not target the native executable.'
    }
    Write-Host "PASS $architecture exact installer bytes, native PE, 14 packs and real purchase-return registration."

    Set-Item -LiteralPath $commandKey -Value $foreignCommand -ErrorAction Stop
    New-Item -Path $runKey -ErrorAction SilentlyContinue | Out-Null
    New-ItemProperty -LiteralPath $runKey -Name 'Klakk' -Value $foreignStartup -PropertyType String -ErrorAction Stop | Out-Null
    Invoke-Scoop -Arguments @('uninstall','klakk')
    if ((Get-Item -LiteralPath $commandKey).GetValue('') -ne $foreignCommand -or
        (Get-Item -LiteralPath $runKey).GetValue('Klakk') -ne $foreignStartup -or (Test-Path $exePath)) {
        throw 'Failed to preserve separate registrations.'
    }
    Write-Host 'PASS actual Scoop uninstall preserved the concurrently registered website path and startup value.'
    Remove-Item -LiteralPath $protocol -Recurse -ErrorAction Stop
    Remove-ItemProperty -LiteralPath $runKey -Name Klakk -ErrorAction Stop

    Invoke-Scoop -Arguments @('install', $fixture, '--arch', $archOption)
    New-ItemProperty -LiteralPath $runKey -Name 'Klakk' -Value ('"{0}" --background' -f $currentExe) -PropertyType String -ErrorAction Stop | Out-Null
    Invoke-Scoop -Arguments @('uninstall','klakk')
    if ((Test-Path $protocol) -or (Get-ItemProperty -LiteralPath $runKey -Name Klakk -ErrorAction SilentlyContinue) -or (Test-Path $exePath)) {
        throw 'The final uninstall did not clean the Scoop-owned registry and app files.'
    }
    if ((Get-Process 'Klakk.Windows' -ErrorAction SilentlyContinue) -or (Test-Path $appData)) {
        throw 'Klakk was unexpectedly run.'
    }
    Write-Host 'PASS actual Scoop uninstall removed owned registration and startup. App never launched.'
} finally {
    # Only fixture-owned values can exist after the initial clean-host gate above.
    if (Test-Path -LiteralPath $innoKey) { Remove-Item -LiteralPath $innoKey -ErrorAction SilentlyContinue }
    if (Test-Path -LiteralPath $protocol) { Remove-Item -LiteralPath $protocol -Recurse -ErrorAction SilentlyContinue }
    Remove-ItemProperty -LiteralPath $runKey -Name Klakk -ErrorAction SilentlyContinue
}
