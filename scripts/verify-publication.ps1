param([string]$Root = '')

$ErrorActionPreference = 'Stop'
if (-not $Root) { $Root = Split-Path -Parent $PSScriptRoot }
$Root = (Resolve-Path -LiteralPath $Root).Path

function Fail([string]$Message) {
    throw "Publicación inválida: $Message"
}

function Get-Sha256Bytes([byte[]]$Bytes) {
    $sha = [System.Security.Cryptography.SHA256]::Create()
    try {
        return (($sha.ComputeHash($Bytes) | ForEach-Object { $_.ToString('X2') }) -join '')
    } finally {
        $sha.Dispose()
    }
}

function Get-Sha256File([string]$Path) {
    return (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash.ToUpperInvariant()
}

$launcherName = 'LarpCity Launcher.ps1'
$packageFiles = @(
    'LarpCity Launcher.ps1',
    'LarpCity Launcher.cmd',
    'LarpCity Launcher.vbs',
    'LEEME-LAUNCHER.txt'
)
$sumFiles = @(
    'README.md',
    'LICENSE',
    'VODKA-LARP-Launcher-codigo.zip',
    'LarpCity Launcher.ps1',
    'LarpCity Launcher.cmd',
    'LarpCity Launcher.vbs',
    'Instalar LarpCity Launcher.exe',
    'LEEME-LAUNCHER.txt',
    'update.json',
    'update-source.txt',
    'intro-video.txt',
    'intro-video.mp4'
)

foreach ($name in @($sumFiles + 'SHA256SUMS.txt')) {
    $path = Join-Path $Root $name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        Fail "falta $name"
    }
}

$sourceFiles = @(
    'LarpCity Launcher.ps1',
    'LarpCity Launcher.cmd',
    'LarpCity Launcher.vbs',
    'LEEME-LAUNCHER.txt',
    'update-source.txt',
    'LICENSE'
)
Add-Type -AssemblyName System.IO.Compression
$zipPath = Join-Path $Root 'VODKA-LARP-Launcher-codigo.zip'
$zipStream = [System.IO.File]::OpenRead($zipPath)
try {
    $zip = New-Object System.IO.Compression.ZipArchive($zipStream, [System.IO.Compression.ZipArchiveMode]::Read)
    try {
        $entries = @($zip.Entries)
        if ($entries.Count -ne $sourceFiles.Count) { Fail 'el ZIP de código tiene archivos inesperados' }
        foreach ($name in $sourceFiles) {
            $entry = $zip.GetEntry($name)
            if (-not $entry) { Fail "el ZIP de código no contiene $name" }
            $stream = $entry.Open()
            $memory = New-Object System.IO.MemoryStream
            try {
                $stream.CopyTo($memory)
                $actual = Get-Sha256Bytes -Bytes $memory.ToArray()
            } finally {
                $memory.Dispose()
                $stream.Dispose()
            }
            if ($actual -ne (Get-Sha256File -Path (Join-Path $Root $name))) {
                Fail "el ZIP de código no coincide con $name"
            }
        }
    } finally { $zip.Dispose() }
} finally { $zipStream.Dispose() }

foreach ($source in @('scripts\build-launcher-installer.ps1', 'scripts\launcher-installer\installer.nsi', 'scripts\launcher-installer\app.ico')) {
    if (-not (Test-Path -LiteralPath (Join-Path $Root $source) -PathType Leaf)) {
        Fail "falta el codigo fuente del instalador: $source"
    }
}

$installerPath = Join-Path $Root 'Instalar LarpCity Launcher.exe'
$installerBytes = [System.IO.File]::ReadAllBytes($installerPath)
if ($installerBytes.Length -lt 0x100 -or $installerBytes[0] -ne 0x4D -or $installerBytes[1] -ne 0x5A) {
    Fail 'Instalar LarpCity Launcher.exe no es un ejecutable PE valido'
}
$peOffset = [BitConverter]::ToInt32($installerBytes, 0x3C)
$subsystem = [BitConverter]::ToUInt16($installerBytes, $peOffset + 0x5C)
if ($subsystem -ne 2) {
    Fail "Instalar LarpCity Launcher.exe no es una aplicacion Windows GUI (subsystem $subsystem)"
}

$launcherPath = Join-Path $Root $launcherName
$tokens = $null
$parseErrors = $null
[void][System.Management.Automation.Language.Parser]::ParseFile($launcherPath, [ref]$tokens, [ref]$parseErrors)
if ($parseErrors.Count -gt 0) {
    Fail "el launcher no tiene sintaxis válida (línea $($parseErrors[0].Extent.StartLineNumber))"
}

$launcherText = [System.IO.File]::ReadAllText($launcherPath, [System.Text.Encoding]::UTF8)
$versionMatch = [regex]::Match($launcherText, '(?m)^\s*\$script:LauncherVersion\s*=\s*''([0-9][0-9.]*)''')
if (-not $versionMatch.Success) { Fail 'no se encontró LauncherVersion' }
$launcherVersion = $versionMatch.Groups[1].Value

$manifestPath = Join-Path $Root 'update.json'
$manifestText = [System.IO.File]::ReadAllText($manifestPath, [System.Text.Encoding]::UTF8)
try { $manifest = $manifestText | ConvertFrom-Json } catch { Fail "update.json no es JSON válido: $($_.Exception.Message)" }
if ([string]$manifest.app -ne 'LarpCity Launcher') { Fail 'update.json tiene un app incorrecto' }
if ([string]$manifest.version -ne $launcherVersion) {
    Fail "update.json dice v$($manifest.version), pero el launcher dice v$launcherVersion"
}

$manifestEntries = @($manifest.files)
if ($manifestEntries.Count -ne $packageFiles.Count) {
    Fail "update.json debe contener exactamente $($packageFiles.Count) archivos del launcher"
}
foreach ($name in $packageFiles) {
    $entry = $manifestEntries | Where-Object { [string]$_.name -eq $name } | Select-Object -First 1
    if (-not $entry) { Fail "update.json no contiene $name" }
    $path = Join-Path $Root $name
    try { $bytes = [System.IO.File]::ReadAllBytes($path) } catch { Fail "no se pudo leer $name" }
    $actual = Get-Sha256Bytes -Bytes $bytes
    $expected = ([string]$entry.sha256).ToUpperInvariant()
    if ($actual -ne $expected) { Fail "$name no coincide con su SHA-256 del manifiesto" }
    $manifestBytes = $null
    try { $manifestBytes = [Convert]::FromBase64String([string]$entry.data) } catch { Fail "$name tiene base64 inválido en update.json" }
    if ((Get-Sha256Bytes -Bytes $manifestBytes) -ne $expected) {
        Fail "$name tiene contenido base64 que no coincide con su SHA-256"
    }
    if ([Convert]::ToBase64String($bytes) -ne [string]$entry.data) {
        Fail "$name no coincide byte a byte con update.json"
    }
}

$sums = @{}
foreach ($line in [System.IO.File]::ReadAllLines((Join-Path $Root 'SHA256SUMS.txt'))) {
    if (-not $line.Trim()) { continue }
    if ($line -notmatch '^([0-9A-Fa-f]{64})\s{2}(.+)$') { Fail "línea inválida en SHA256SUMS.txt: $line" }
    $sums[$Matches[2]] = $Matches[1].ToUpperInvariant()
}
foreach ($name in $sumFiles) {
    if (-not $sums.ContainsKey($name)) { Fail "SHA256SUMS.txt no contiene $name" }
    $actual = Get-Sha256File -Path (Join-Path $Root $name)
    if ($actual -ne $sums[$name]) { Fail "$name no coincide con SHA256SUMS.txt" }
}

$sourceLines = [System.IO.File]::ReadAllLines((Join-Path $Root 'update-source.txt'))
$sourceUrl = $sourceLines | Where-Object { $_.Trim() -and -not $_.Trim().StartsWith('#') } | Select-Object -First 1
if ($sourceUrl -notmatch '^https://raw\.githubusercontent\.com/emilianochiny/larpcity-launcher/(main|refs/heads/main)/update\.json$') {
    Fail 'update-source.txt no apunta al update.json público de main'
}

Write-Host "OK: launcher v$launcherVersion, instalador .exe, manifiesto firmado y SHA256SUMS verificados."
