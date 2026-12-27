param(
    [string]$Root = '',
    [string]$MakeNsis = '',
    [string]$OutFile = '',
    [switch]$KeepTemp
)

# Compila Instalar LarpCity Launcher.exe con NSIS 3.x.
# No descarga nada: requiere makensis.exe instalado o indicado con -MakeNsis
# (o en la variable de entorno MAKENSIS).
# El instalador no incluye el juego, saves, mods, cache ni DLLs de terceros.

$ErrorActionPreference = 'Stop'
if (-not $Root) { $Root = Split-Path -Parent $PSScriptRoot }
$Root = (Resolve-Path -LiteralPath $Root).Path

if (-not $MakeNsis) {
    $candidates = @()
    if ($env:MAKENSIS) { $candidates += $env:MAKENSIS }
    $cmd = Get-Command 'makensis.exe' -ErrorAction SilentlyContinue
    if ($cmd) { $candidates += $cmd.Source }
    if (${env:ProgramFiles(x86)}) { $candidates += (Join-Path ${env:ProgramFiles(x86)} 'NSIS\makensis.exe') }
    if ($env:ProgramFiles) { $candidates += (Join-Path $env:ProgramFiles 'NSIS\makensis.exe') }
    foreach ($candidate in $candidates) {
        if ($candidate -and (Test-Path -LiteralPath $candidate -PathType Leaf)) { $MakeNsis = $candidate; break }
    }
}
if (-not $MakeNsis -or -not (Test-Path -LiteralPath $MakeNsis -PathType Leaf)) {
    throw 'No se encontró makensis.exe (NSIS 3.x). Pasá -MakeNsis o definí la variable MAKENSIS.'
}
$MakeNsis = (Resolve-Path -LiteralPath $MakeNsis).Path
$nsisVersion = (& $MakeNsis /VERSION | Out-String).Trim()
if ($LASTEXITCODE -ne 0 -or $nsisVersion -notmatch '^v3\.') {
    throw "Se requiere NSIS 3.x; makensis informó '$nsisVersion'."
}

$launcherPath = Join-Path $Root 'LarpCity Launcher.ps1'
$launcherText = [System.IO.File]::ReadAllText($launcherPath, [System.Text.Encoding]::UTF8)
$versionMatch = [regex]::Match($launcherText, '(?m)^\s*\$script:LauncherVersion\s*=\s*''([0-9]+(?:\.[0-9]+){1,3})''')
if (-not $versionMatch.Success) { throw 'No se encontró LauncherVersion en el launcher.' }
$launcherVersion = $versionMatch.Groups[1].Value
$parsed = [version]$launcherVersion
$fourParts = '{0}.{1}.{2}.{3}' -f $parsed.Major, $parsed.Minor, [Math]::Max($parsed.Build, 0), [Math]::Max($parsed.Revision, 0)

$sourceDir = Join-Path $PSScriptRoot 'launcher-installer'
$nsiSource = Join-Path $sourceDir 'installer.nsi'
$iconSource = Join-Path $sourceDir 'app.ico'
foreach ($required in @($nsiSource, $iconSource)) {
    if (-not (Test-Path -LiteralPath $required -PathType Leaf)) { throw "Falta $required para compilar el instalador." }
}
$packageFiles = @(
    'LarpCity Launcher.ps1',
    'LarpCity Launcher.cmd',
    'LarpCity Launcher.vbs',
    'update-source.txt',
    'LEEME-LAUNCHER.txt',
    'LICENSE'
)
foreach ($name in $packageFiles) {
    if (-not (Test-Path -LiteralPath (Join-Path $Root $name) -PathType Leaf)) {
        throw "Falta $name para compilar el instalador."
    }
}

if (-not $OutFile) { $OutFile = Join-Path $Root 'Instalar LarpCity Launcher.exe' }
$outDir = Split-Path -Parent $OutFile
if ($outDir -and -not (Test-Path -LiteralPath $outDir -PathType Container)) {
    [void](New-Item -ItemType Directory -Path $outDir -Force)
}

$tempDir = Join-Path ([System.IO.Path]::GetTempPath()) ('larpcity-installer-build-' + [Guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $tempDir -Force | Out-Null
try {
    foreach ($name in $packageFiles) {
        Copy-Item -LiteralPath (Join-Path $Root $name) -Destination (Join-Path $tempDir $name) -Force
    }
    Copy-Item -LiteralPath $iconSource -Destination (Join-Path $tempDir 'app.ico') -Force
    Copy-Item -LiteralPath $nsiSource -Destination (Join-Path $tempDir 'installer.nsi') -Force

    Push-Location $tempDir
    try {
        & $MakeNsis /V2 "/DVERSION=$launcherVersion" "/DFOURPART=$fourParts" (Join-Path $tempDir 'installer.nsi')
        if ($LASTEXITCODE -ne 0) { throw "makensis falló con código $LASTEXITCODE." }
    } finally {
        Pop-Location
    }

    $built = Join-Path $tempDir 'Instalar LarpCity Launcher.exe'
    if (-not (Test-Path -LiteralPath $built -PathType Leaf)) { throw 'makensis no generó el instalador.' }
    Copy-Item -LiteralPath $built -Destination $OutFile -Force

    $hash = (Get-FileHash -LiteralPath $OutFile -Algorithm SHA256).Hash.ToUpperInvariant()
    $size = (Get-Item -LiteralPath $OutFile).Length
    Write-Host "OK: Instalar LarpCity Launcher.exe v$launcherVersion ($size bytes)"
    Write-Host "SHA256: $hash"
} finally {
    if (-not $KeepTemp) {
        Remove-Item -LiteralPath $tempDir -Recurse -Force -ErrorAction SilentlyContinue
    } else {
        Write-Host "Temp: $tempDir"
    }
}
