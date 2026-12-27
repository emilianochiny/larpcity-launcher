param(
    [string]$Root = '',
    [string]$Csc = '',
    [switch]$KeepTemp
)

# Compila LarpCity Launcher.exe embebiendo el launcher actual.
# No descarga nada: usa el compilador de .NET Framework que ya trae Windows.
# El .exe no incluye el juego, saves, mods, cache ni DLLs de terceros.

$ErrorActionPreference = 'Stop'
if (-not $Root) { $Root = Split-Path -Parent $PSScriptRoot }
$Root = (Resolve-Path -LiteralPath $Root).Path

if (-not $Csc) {
    $candidates = @(
        (Join-Path $env:SystemRoot 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'),
        (Join-Path $env:SystemRoot 'Microsoft.NET\Framework\v4.0.30319\csc.exe')
    )
    foreach ($candidate in $candidates) {
        if (Test-Path -LiteralPath $candidate) { $Csc = $candidate; break }
    }
}
if (-not $Csc -or -not (Test-Path -LiteralPath $Csc)) {
    throw 'No se encontro csc.exe de .NET Framework 4.x en Windows.'
}

$launcherPath = Join-Path $Root 'LarpCity Launcher.ps1'
$updateSourcePath = Join-Path $Root 'update-source.txt'
$leemePath = Join-Path $Root 'LEEME-LAUNCHER.txt'
foreach ($required in @($launcherPath, $updateSourcePath, $leemePath)) {
    if (-not (Test-Path -LiteralPath $required -PathType Leaf)) {
        throw "Falta $required para compilar el .exe."
    }
}

$launcherText = [System.IO.File]::ReadAllText($launcherPath, [System.Text.Encoding]::UTF8)
$versionMatch = [regex]::Match($launcherText, '(?m)^\s*\$script:LauncherVersion\s*=\s*''([0-9]+(?:\.[0-9]+){1,3})''')
if (-not $versionMatch.Success) { throw 'No se encontro LauncherVersion en el launcher.' }
$launcherVersion = $versionMatch.Groups[1].Value
$parsed = [version]$launcherVersion
$fourParts = '{0}.{1}.{2}.{3}' -f $parsed.Major, $parsed.Minor, [Math]::Max($parsed.Build, 0), [Math]::Max($parsed.Revision, 0)

$programPath = Join-Path $PSScriptRoot 'launcher-exe\Program.cs'
$manifestPath = Join-Path $PSScriptRoot 'launcher-exe\app.manifest'
foreach ($required in @($programPath, $manifestPath)) {
    if (-not (Test-Path -LiteralPath $required -PathType Leaf)) {
        throw "Falta $required para compilar el .exe."
    }
}

$tempDir = Join-Path ([System.IO.Path]::GetTempPath()) ('larpcity-exe-build-' + [Guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $tempDir -Force | Out-Null
try {
    Add-Type -AssemblyName System.Drawing

    function New-RoundedRectPath([single]$X, [single]$Y, [single]$W, [single]$H, [single]$R) {
        $path = New-Object System.Drawing.Drawing2D.GraphicsPath
        $d = [single]($R * 2)
        $path.AddArc($X, $Y, $d, $d, 180, 90)
        $path.AddArc([single]($X + $W - $d), $Y, $d, $d, 270, 90)
        $path.AddArc([single]($X + $W - $d), [single]($Y + $H - $d), $d, $d, 0, 90)
        $path.AddArc($X, [single]($Y + $H - $d), $d, $d, 90, 90)
        $path.CloseFigure()
        return $path
    }

    $iconSizes = @(16, 24, 32, 48, 64, 128, 256)
    $pngImages = New-Object System.Collections.ArrayList
    foreach ($size in $iconSizes) {
        $bmp = New-Object System.Drawing.Bitmap($size, $size, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
        $g = [System.Drawing.Graphics]::FromImage($bmp)
        try {
            $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
            $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
            $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
            $g.Clear([System.Drawing.Color]::Transparent)

            $s = [single]$size
            $inset = [single]($s * 0.04)
            $box = $s - ($inset * 2)
            $radius = [single]($s * 0.22)
            $bgPath = New-RoundedRectPath $inset $inset $box $box $radius
            $bgBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
                (New-Object System.Drawing.PointF(0, 0)),
                (New-Object System.Drawing.PointF(0, $s)),
                [System.Drawing.Color]::FromArgb(255, 22, 30, 27),
                [System.Drawing.Color]::FromArgb(255, 7, 11, 10))
            $g.FillPath($bgBrush, $bgPath)

            $borderPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 34, 197, 94), [single]([Math]::Max(1.0, $s * 0.055)))
            $borderPen.Alignment = [System.Drawing.Drawing2D.PenAlignment]::Inset
            $g.DrawPath($borderPen, $bgPath)

            $vPoints = [System.Drawing.PointF[]]@(
                (New-Object System.Drawing.PointF([single]($s * 0.20), [single]($s * 0.25))),
                (New-Object System.Drawing.PointF([single]($s * 0.38), [single]($s * 0.25))),
                (New-Object System.Drawing.PointF([single]($s * 0.50), [single]($s * 0.59))),
                (New-Object System.Drawing.PointF([single]($s * 0.62), [single]($s * 0.25))),
                (New-Object System.Drawing.PointF([single]($s * 0.80), [single]($s * 0.25))),
                (New-Object System.Drawing.PointF([single]($s * 0.58), [single]($s * 0.80))),
                (New-Object System.Drawing.PointF([single]($s * 0.42), [single]($s * 0.80)))
            )
            $vBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
                (New-Object System.Drawing.PointF(0, [single]($s * 0.2))),
                (New-Object System.Drawing.PointF(0, [single]($s * 0.82))),
                [System.Drawing.Color]::FromArgb(255, 134, 239, 172),
                [System.Drawing.Color]::FromArgb(255, 34, 197, 94))
            $g.FillPolygon($vBrush, $vPoints)

            $accentBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 240, 253, 244))
            $accentW = [single]($s * 0.10)
            $accentH = [single]([Math]::Max(1.0, $s * 0.055))
            $g.FillRectangle($accentBrush, [single]($s * 0.42), [single]($s * 0.84), $accentW, $accentH)

            $ms = New-Object System.IO.MemoryStream
            $bmp.Save($ms, [System.Drawing.Imaging.ImageFormat]::Png)
            [void]$pngImages.Add([pscustomobject]@{ Size = $size; Bytes = $ms.ToArray() })

            $vBrush.Dispose(); $accentBrush.Dispose(); $bgBrush.Dispose(); $borderPen.Dispose(); $bgPath.Dispose()
        } finally {
            $g.Dispose()
            $bmp.Dispose()
        }
    }

    $iconPath = Join-Path $tempDir 'app.ico'
    $fs = [System.IO.File]::Create($iconPath)
    $bw = New-Object System.IO.BinaryWriter($fs)
    try {
        $bw.Write([UInt16]0)
        $bw.Write([UInt16]1)
        $bw.Write([UInt16]$pngImages.Count)
        $offset = 6 + (16 * $pngImages.Count)
        foreach ($img in $pngImages) {
            $dim = if ($img.Size -eq 256) { 0 } else { $img.Size }
            $bw.Write([byte]$dim)
            $bw.Write([byte]$dim)
            $bw.Write([byte]0)
            $bw.Write([byte]0)
            $bw.Write([UInt16]1)
            $bw.Write([UInt16]32)
            $bw.Write([UInt32]$img.Bytes.Length)
            $bw.Write([UInt32]$offset)
            $offset += $img.Bytes.Length
        }
        foreach ($img in $pngImages) { $bw.Write($img.Bytes) }
    } finally {
        $bw.Dispose()
        $fs.Dispose()
    }

    $assemblyInfoPath = Join-Path $tempDir 'AssemblyInfo.cs'
    $assemblyInfo = @(
        'using System.Reflection;',
        '[assembly: AssemblyTitle("LarpCity Launcher")]',
        '[assembly: AssemblyDescription("Inicio nativo del launcher VODKA/LARP")]',
        '[assembly: AssemblyCompany("LarpCity")]',
        '[assembly: AssemblyProduct("VODKA/LARP Launcher")]',
        '[assembly: AssemblyCopyright("LarpCity Launcher")]',
        "[assembly: AssemblyVersion(""$fourParts"")]",
        "[assembly: AssemblyFileVersion(""$fourParts"")]",
        "[assembly: AssemblyInformationalVersion(""$launcherVersion"")]"
    ) -join "`r`n"
    [System.IO.File]::WriteAllText($assemblyInfoPath, $assemblyInfo, (New-Object System.Text.UTF8Encoding($true)))

    $outPath = Join-Path $Root 'LarpCity Launcher.exe'
    $cscArgs = @(
        '/nologo',
        '/target:winexe',
        '/optimize+',
        '/codepage:65001',
        '/platform:anycpu',
        "/win32manifest:$manifestPath",
        "/win32icon:$iconPath",
        "/out:$outPath",
        '/reference:System.dll',
        '/reference:System.Core.dll',
        '/reference:System.Drawing.dll',
        '/reference:System.Windows.Forms.dll',
        "/resource:$launcherPath,LarpCityLauncher.LauncherPs1",
        "/resource:$updateSourcePath,LarpCityLauncher.UpdateSource",
        "/resource:$leemePath,LarpCityLauncher.Leeme",
        $programPath,
        $assemblyInfoPath
    )

    & $Csc @cscArgs
    if ($LASTEXITCODE -ne 0) { throw "csc.exe fallo con codigo $LASTEXITCODE." }

    $hash = (Get-FileHash -LiteralPath $outPath -Algorithm SHA256).Hash.ToUpperInvariant()
    $size = (Get-Item -LiteralPath $outPath).Length
    Write-Host "OK: LarpCity Launcher.exe v$launcherVersion ($size bytes)"
    Write-Host "SHA256: $hash"
} finally {
    if (-not $KeepTemp) {
        Remove-Item -LiteralPath $tempDir -Recurse -Force -ErrorAction SilentlyContinue
    } else {
        Write-Host "Temp: $tempDir"
    }
}
