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
$env:SCOOP = Join-Path $env:RUNNER_TEMP 'Klakk Lemon No Junction QA'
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
$fixtureFolder = Join-Path $env:RUNNER_TEMP 'Klakk Lemon no-junction fixture'
New-Item -ItemType Directory -Path $fixtureFolder -ErrorAction Stop | Out-Null
$tempManifest = Join-Path $fixtureFolder 'klakk.json'
Copy-Item -LiteralPath $fixture -Destination $tempManifest -ErrorAction Stop
$firstVersion = '1.4.4'
# Only the manifest version is simulated. Both versions unpack the same verified
# public 1.4.4 installer. No fictitious product build or release is created.
$syntheticVersion = '1.4.5'
$packageRoot = Join-Path $env:SCOOP 'apps\klakk'
$currentPath = Join-Path $packageRoot 'current'
$oldDirectory = Join-Path $packageRoot $firstVersion
$newDirectory = Join-Path $packageRoot $syntheticVersion
$oldExe = Join-Path $oldDirectory 'Klakk.Windows.exe'
$newExe = Join-Path $newDirectory 'Klakk.Windows.exe'
$oldRun = '"{0}" --background' -f $oldExe
$newRun = '"{0}" --background' -f $newExe
$oldProtocol = '"{0}" "%1"' -f $oldExe
$newProtocol = '"{0}" "%1"' -f $newExe
$digest = '65413b1048ff189186cfc683ed00feb6bc7e39f711930bb24e5a0a1eff54e406'
$exeMachine = if ($arm) { 0xaa64 } else { 0x8664 }

function Assert-RegisteredVersion {
    param([string] $Version, [string] $Directory, [string] $Exe, [string] $ExpectedProtocolCommand)
    $manifestPath = Join-Path $Directory 'scoop-manifest.json'
    if ((Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json).version -ne $Version) {
        throw 'Scoop did not register the intended manifest version.'
    }
    if ((Test-Path -LiteralPath $currentPath) -or (Get-Item -LiteralPath $commandKey).GetValue('') -ne $ExpectedProtocolCommand -or
        (Get-Item -LiteralPath $protocol).GetValue('URL Protocol') -ne '') {
        throw 'The URI does not match the exact version directory or Scoop created a junction.'
    }
    $binary = [IO.BinaryReader]::new([IO.File]::OpenRead($Exe))
    try {
        if ($binary.ReadUInt16() -ne 0x5a4d) { throw 'Missing DOS marker.' }
        $binary.BaseStream.Position = 0x3c
        $binary.BaseStream.Position = $binary.ReadUInt32()
        if ($binary.ReadUInt32() -ne 0x4550 -or $binary.ReadUInt16() -ne $exeMachine) { throw 'Wrong PE architecture.' }
    } finally { $binary.Dispose() }
}

try {
    Invoke-Scoop -Arguments @('config','no_junction','true')
    Invoke-Scoop -Arguments @('install',$tempManifest,'--arch',$archOption)
    Assert-RegisteredVersion -Version $firstVersion -Directory $oldDirectory -Exe $oldExe -ExpectedProtocolCommand $oldProtocol
    New-Item -Path $runKey -ErrorAction SilentlyContinue | Out-Null
    New-ItemProperty -LiteralPath $runKey -Name 'Klakk' -Value $oldRun -PropertyType String -ErrorAction Stop | Out-Null
    Write-Host "PASS $architecture real initial install created a version-specific URI and left no current junction."

    $scenario = Get-Content -LiteralPath $tempManifest -Raw | ConvertFrom-Json -AsHashtable
    $scenario.version = $syntheticVersion
    $scenario | ConvertTo-Json -Depth 20 | Set-Content -LiteralPath $tempManifest -Encoding utf8
    Invoke-Scoop -Arguments @('update','klakk','--independent')
    Assert-RegisteredVersion -Version $syntheticVersion -Directory $newDirectory -Exe $newExe -ExpectedProtocolCommand $newProtocol
    if ((Get-Item -LiteralPath $runKey).GetValue('Klakk') -ne $newRun -or
        (Get-FileHash -LiteralPath $oldExe).Hash -ine (Get-FileHash -LiteralPath $newExe).Hash) {
        throw 'Startup did not move to the exact new target or the app payload changed.'
    }
    $ca = @(Get-ChildItem (Join-Path $env:SCOOP 'cache') -File -Filter 'klakk#1.4.*#*.exe')
    if ($ca.Count -ne 2 -or @($ca | Where-Object { $_.Length -ne 116945602 -or (Get-FileHash $_.FullName).Hash -ine $digest }).Count) {
        throw 'The old and simulated-version update did not both use the exact official installer.'
    }
    Write-Host 'PASS actual no-junction Scoop upgrade moved both URI and startup to the new version path using identical 1.4.4 payloads.'

    Invoke-Scoop -Arguments @('cleanup','klakk')
    if ((Test-Path -LiteralPath $oldExe) -or (Get-Item -LiteralPath $runKey).GetValue('Klakk') -ne $newRun) {
        throw 'Cleanup removed the new startup entry or left the old target installed.'
    }
    Assert-RegisteredVersion -Version $syntheticVersion -Directory $newDirectory -Exe $newExe -ExpectedProtocolCommand $newProtocol
    Write-Host 'PASS actual Scoop cleanup removed the old version and preserved the new URI and startup.'

    Invoke-Scoop -Arguments @('uninstall','klakk')
    if ((Test-Path -LiteralPath $protocol) -or (Get-ItemProperty -LiteralPath $runKey -Name Klakk -ErrorAction SilentlyContinue) -or
        (Test-Path -LiteralPath $newExe) -or (Test-Path -LiteralPath $appData) -or (Get-Process 'Klakk.Windows' -ErrorAction SilentlyContinue)) {
        throw 'Uninstall left the test registration or the application was run.'
    }
    Write-Host 'PASS actual no-junction uninstall cleaned owned paths. App never launched.'
} finally {
    if (Test-Path -LiteralPath $protocol) { Remove-Item -LiteralPath $protocol -Recurse -ErrorAction SilentlyContinue }
    Remove-ItemProperty -LiteralPath $runKey -Name Klakk -ErrorAction SilentlyContinue
}
