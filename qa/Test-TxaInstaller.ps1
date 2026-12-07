$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

function Assert-Condition([bool]$Condition, [string]$Failure) {
    if (-not $Condition) { throw $Failure }
}

function Get-PeMachine([string]$Path) {
    $stream = [IO.File]::OpenRead($Path)
    $reader = [IO.BinaryReader]::new($stream)
    try {
        Assert-Condition ($reader.ReadUInt16() -eq 0x5A4D) 'Missing PE DOS signature.'
        $stream.Position = 0x3C
        $stream.Position = $reader.ReadUInt32()
        Assert-Condition ($reader.ReadUInt32() -eq 0x4550) 'Missing PE signature.'
        return $reader.ReadUInt16()
    } finally {
        $reader.Dispose()
    }
}

function Invoke-Txa([string]$Tool, [string[]]$Arguments) {
    & $Tool @Arguments
    if ($LASTEXITCODE -ne 0) { throw "TXA exited with code $LASTEXITCODE." }
}

Assert-Condition ($env:GITHUB_ACTIONS -ceq 'true' -and $env:RUNNER_ENVIRONMENT -ceq 'github-hosted') 'The test requires a disposable GitHub-hosted runner.'
Assert-Condition ($env:GITHUB_REPOSITORY -ceq 'levindong2026/klakk-downloads') 'Unexpected test repository.'
$native = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
Assert-Condition ($native -ceq $env:EXPECTED_ARCHITECTURE) 'Runner OS architecture does not match the matrix.'
$targets = @{
    X64 = @{ Name = 'x64'; Size = 38925198; Hash = '8d4dd33a26b8f0edd9cb2cba2fdf3e79763a8af5830e4e8da3e64604ba20f7ce'; Machine = 0x8664 }
    Arm64 = @{ Name = 'arm64'; Size = 37989266; Hash = 'c2de8894fd4eb095373dbdf9d241b56cca50456a608a700a6f685ca0f6ff37e5'; Machine = 0xAA64 }
}
$target = $targets[$native]
$package = Join-Path $PSScriptRoot '../manifests/t/TXAVL/Klakk/1.4.4'
$package = (Resolve-Path -LiteralPath $package).Path
$cards = @{
    'about.en-US.txa.yaml' = '236ce9620697feaa8e1c62fd97ba7125a5cd21559319736706dcbeac13395521'
    'about.vi-VN.txa.yaml' = '22fd1205d5ffa1cd011df1bd84cf1dd8491e1d365f7a68724f4d70fe7d5fb951'
    'build.txa.yaml' = '7c0fc6eb489a25981c31b84c61939f60f8a3d89b0e267743bec5136dce9e812a'
    'core.txa.yaml' = '375f13d25f99ca3e86f6e41483520e21361cfaac3301cc37dfbda9a8abd242a4'
}
Assert-Condition (@(Get-ChildItem -File -LiteralPath $package).Count -eq $cards.Count) 'Unexpected files in the manifest folder.'
foreach ($card in $cards.Keys) {
    $file = Join-Path $package $card
    Assert-Condition ((Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash -eq $cards[$card]) "Unexpected card digest: $card"
}
$appFolder = Join-Path $env:LOCALAPPDATA 'Programs/Klakk'
$app = Join-Path $appFolder 'Klakk.Windows.exe'
$uninstaller = Join-Path $appFolder 'unins000.exe'
$protocolRoot = 'HKCU:\Software\Classes\klakk-windows'
$protocolCommand = Join-Path $protocolRoot 'shell\open\command'
$runKey = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run'
$shortcut = Join-Path ([Environment]::GetFolderPath('Programs')) 'Klakk.lnk'
$identity = Join-Path $env:LOCALAPPDATA 'Klakk'
Assert-Condition (-not (Test-Path -LiteralPath $appFolder)) 'Klakk is already installed on the runner.'
Assert-Condition (-not (Test-Path -LiteralPath $identity)) 'The runner already has Klakk user state.'
Assert-Condition (-not (Test-Path -LiteralPath $protocolRoot)) 'The runner already has a Klakk URI handler.'
Assert-Condition (-not (Test-Path -LiteralPath $shortcut)) 'The runner already has a Klakk shortcut.'
$run = Get-ItemProperty -LiteralPath $runKey -Name Klakk -ErrorAction SilentlyContinue
Assert-Condition ($null -eq $run) 'The runner already has a Klakk startup entry.'

$scratch = Join-Path $env:RUNNER_TEMP ('klakk-txa-' + [Guid]::NewGuid().ToString('N'))
$bin = Join-Path $scratch 'bin'
$env:TXA_HOME = Join-Path $scratch 'home'
$env:TXA_NO_UPDATE_CHECK = '1'
$env:TXA_LANG = 'en'
$env:TEMP = Join-Path $scratch 'temp'
$env:TMP = $env:TEMP
New-Item -ItemType Directory -Path $bin,$env:TXA_HOME,$env:TEMP | Out-Null
$archiveName = 'txa-windows-' + $target.Name + '.zip'
$archive = Join-Path $scratch $archiveName
$releaseBase = 'https://github.com/TXAVL/txa-repo/releases/download/v1.6.4/'
Invoke-WebRequest -Uri ($releaseBase + $archiveName) -OutFile $archive -TimeoutSec 100
Assert-Condition ((Get-Item -LiteralPath $archive).Length -eq $target.Size) 'TXA archive length does not match the publisher.'
Assert-Condition ((Get-FileHash -LiteralPath $archive -Algorithm SHA256).Hash -eq $target.Hash) 'TXA archive digest does not match the publisher.'
$zip = [IO.Compression.ZipFile]::OpenRead($archive)
try {
    $entries = @($zip.Entries | ForEach-Object FullName)
    Assert-Condition ((($entries | Sort-Object) -join ',') -ceq 'txacli.exe,txacreate.exe,txapm.exe') 'TXA archive contains unexpected entries.'
} finally {
    $zip.Dispose()
}
Expand-Archive -LiteralPath $archive -DestinationPath $bin
$create = Join-Path $bin 'txacreate.exe'
$pm = Join-Path $bin 'txapm.exe'
foreach ($tool in $create,$pm) {
    Assert-Condition ((Get-PeMachine $tool) -eq $target.Machine) 'TXA release is present for the wrong native architecture.'
}
Invoke-Txa $create @('--version')
Invoke-Txa $pm @('--version')
Write-Output "QA_ARCHIVE_PIN_OK native=$native"
Invoke-Txa $create @('validate', $package)
Write-Output "QA_TXA_VALIDATE_OK native=$native"
$expectedInstallerHash = '65413b1048ff189186cfc683ed00feb6bc7e39f711930bb24e5a0a1eff54e406'
$publisherFile = Join-Path $scratch 'official-klakk-1.4.4.exe'
Invoke-WebRequest -Uri 'https://downloads.tryklakk.com/Klakk-1.4.4-Windows-Setup.exe' -OutFile $publisherFile -TimeoutSec 100 -MaximumRedirection 0
Assert-Condition ((Get-Item -LiteralPath $publisherFile).Length -eq 116945602) 'Publisher preflight length mismatch.'
Assert-Condition ((Get-FileHash -LiteralPath $publisherFile -Algorithm SHA256).Hash -eq $expectedInstallerHash) 'Publisher preflight digest mismatch.'
Write-Output "QA_PUBLISHER_PREFLIGHT_OK native=$native"
try {
    Invoke-Txa $pm @('install', '--manifest', $package)
    $payload = Join-Path $env:TEMP "txa/TXAVL.Klakk/1.4.4/$($target.Name)/Klakk-1.4.4-Windows-Setup.exe"
    Assert-Condition ((Get-Item -LiteralPath $payload).Length -eq 116945602) 'Incorrect Klakk payload length.'
    Assert-Condition ((Get-FileHash -LiteralPath $payload -Algorithm SHA256).Hash -eq $expectedInstallerHash) 'Wrong fully downloaded official Klakk payload.'
    $record = (Get-Content -Raw -LiteralPath (Join-Path $env:TXA_HOME 'state/installed.json') | ConvertFrom-Json).'TXAVL.Klakk'
    Assert-Condition ($record.arch -ceq $target.Name -and $record.version -ceq '1.4.4' -and $record.engine -ceq 'inno' -and $record.scope -ceq 'user' -and $record.exit_code -eq 0) 'Wrong TXA resolved package record.'
    Assert-Condition ((Get-PeMachine $app) -eq $target.Machine) 'Wrong installed Klakk native architecture.'
    Assert-Condition ((Get-Item -LiteralPath $protocolCommand).GetValue('') -ceq ('"{0}" "%1"' -f $app)) 'Klakk purchase return is not registered to the installed executable.'
    Assert-Condition ((Get-ItemProperty -LiteralPath $runKey -Name Klakk).Klakk -ceq ('"{0}" --background' -f $app)) 'The ordinary Klakk startup registration is missing.'
    $shell = New-Object -ComObject WScript.Shell
    Assert-Condition (Test-Path -LiteralPath $shortcut -PathType Leaf) 'Klakk Start shortcut is missing.'
    Assert-Condition ($shell.CreateShortcut($shortcut).TargetPath -eq $app) 'The Start shortcut target is wrong.'
    Assert-Condition (@(Get-Process -Name 'Klakk.Windows' -ErrorAction SilentlyContinue).Count -eq 0) 'The silent installer launched Klakk.'
    Assert-Condition (-not (Test-Path -LiteralPath $identity)) 'Klakk wrote app identity or preference state during the silent install.'
    Write-Output "QA_TXA_INSTALL_OK native=$native full_sha256=65413b1048ff189186cfc683ed00feb6bc7e39f711930bb24e5a0a1eff54e406"
} finally {
    if (Test-Path -LiteralPath $uninstaller -PathType Leaf) {
        $result = Start-Process -FilePath $uninstaller -ArgumentList '/VERYSILENT','/SUPPRESSMSGBOXES','/NORESTART' -PassThru -Wait
        Assert-Condition ($result.ExitCode -eq 0) 'The official Klakk uninstaller failed.'
    }
}
Assert-Condition (-not (Test-Path -LiteralPath $app)) 'Klakk executable remains after uninstall.'
Assert-Condition (-not (Test-Path -LiteralPath $protocolRoot)) 'Klakk protocol remains after uninstall.'
Assert-Condition (-not (Test-Path -LiteralPath $shortcut)) 'The Klakk shortcut remains after uninstall.'
Assert-Condition ($null -eq (Get-ItemProperty -LiteralPath $runKey -Name Klakk -ErrorAction SilentlyContinue)) 'Klakk startup remains after uninstall.'
Assert-Condition (-not (Test-Path -LiteralPath $identity)) 'Klakk user state was created during the test.'
Write-Output "QA_TXA_UNINSTALL_OK native=$native"
