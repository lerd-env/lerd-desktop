<#
.SYNOPSIS
  Builds Install-Lerd.exe, the Inno Setup installer for lerd on Windows (WSL2).

.PARAMETER Version
  The installer's own version, not lerd's. Defaults to the one in lerd.iss.
#>
param(
    [string]$Version
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing

# Copies of lerd's logo, so the build needs nothing outside this repo.
$branding = Join-Path $PSScriptRoot 'branding'
$assets = Join-Path $PSScriptRoot 'assets'
New-Item -ItemType Directory -Force $assets | Out-Null
$logo = [System.Drawing.Image]::FromFile((Join-Path $branding 'icon-512.png'))

function Resize([System.Drawing.Image]$img, [int]$w, [int]$h, [System.Drawing.Color]$bg, [double]$scale) {
    $bmp = New-Object System.Drawing.Bitmap $w, $h
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.InterpolationMode = 'HighQualityBicubic'
    $g.SmoothingMode = 'HighQuality'
    $g.PixelOffsetMode = 'HighQuality'
    $g.Clear($bg)
    $side = [int]([Math]::Min($w, $h) * $scale)
    $g.DrawImage($img, [int](($w - $side) / 2), [int](($h - $side) / 2), $side, $side)
    $g.Dispose()
    $bmp
}

# An .ico whose frames are PNGs, which every Windows since Vista reads.
function Write-Ico([string]$path, [int[]]$sizes) {
    $frames = foreach ($s in $sizes) {
        $bmp = Resize $logo $s $s ([System.Drawing.Color]::Transparent) 1.0
        $ms = New-Object System.IO.MemoryStream
        $bmp.Save($ms, [System.Drawing.Imaging.ImageFormat]::Png)
        $bmp.Dispose()
        , $ms.ToArray()
    }
    $out = New-Object System.IO.BinaryWriter ([System.IO.File]::Create($path))
    $out.Write([uint16]0); $out.Write([uint16]1); $out.Write([uint16]$sizes.Count)
    $offset = 6 + 16 * $sizes.Count
    for ($i = 0; $i -lt $sizes.Count; $i++) {
        $s = $sizes[$i] % 256 # 256 is written as 0
        $out.Write([byte]$s); $out.Write([byte]$s); $out.Write([byte]0); $out.Write([byte]0)
        $out.Write([uint16]1); $out.Write([uint16]32)
        $out.Write([uint32]$frames[$i].Length); $out.Write([uint32]$offset)
        $offset += $frames[$i].Length
    }
    foreach ($f in $frames) { $out.Write($f) }
    $out.Close()
}

Write-Ico (Join-Path $assets 'lerd.ico') @(16, 24, 32, 48, 64, 256)

# The wizard's pictures: the logo whole and dimmed on each page colour, at the
# sizes the DPI settings ask for, and the flat colours of its bar and footer.
$ui = Join-Path $assets 'ui'
New-Item -ItemType Directory -Force $ui | Out-Null
$mark = [System.Drawing.Image]::FromFile((Join-Path $branding 'logo.png'))
$page = @{ light = '#ffffff'; dark = '#0f1115' }
$shown = @{ light = 0.24; dark = 0.30 } # how much of the logo shows before Setup starts

function Save-Logo([string]$mode, [int]$percent, [double]$opacity, [string]$name) {
    $w = [int](200 * $percent / 100); $h = [int](225 * $percent / 100)
    $bmp = New-Object System.Drawing.Bitmap $w, $h
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.InterpolationMode = 'HighQualityBicubic'
    $g.PixelOffsetMode = 'HighQuality'
    $g.Clear([System.Drawing.ColorTranslator]::FromHtml($page[$mode]))
    $matrix = New-Object System.Drawing.Imaging.ColorMatrix
    $matrix.Matrix33 = $opacity
    $attributes = New-Object System.Drawing.Imaging.ImageAttributes
    $attributes.SetColorMatrix($matrix)
    $g.DrawImage($mark, (New-Object System.Drawing.Rectangle 0, 0, $w, $h), 0, 0, $mark.Width, $mark.Height, 'Pixel', $attributes)
    $g.Dispose()
    $bmp.Save((Join-Path $ui "$name-$mode-$percent.png"), [System.Drawing.Imaging.ImageFormat]::Png)
    $bmp.Dispose()
}

function Save-Color([string]$name, [string]$color) {
    $bmp = New-Object System.Drawing.Bitmap 8, 8
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.Clear([System.Drawing.ColorTranslator]::FromHtml($color))
    $g.Dispose()
    $bmp.Save((Join-Path $ui "$name.png"), [System.Drawing.Imaging.ImageFormat]::Png)
    $bmp.Dispose()
}

foreach ($mode in 'light', 'dark') {
    foreach ($percent in 100, 125, 150, 175, 200, 250) {
        Save-Logo $mode $percent 1.0 'lit'
        Save-Logo $mode $percent $shown[$mode] 'dim'
    }
}
Save-Color 'track-light' '#ded4d4'
Save-Color 'track-dark' '#2a2f3a'
Save-Color 'foot-light' '#f0f0f0'
Save-Color 'foot-dark' '#0a0b0e'
Save-Color 'line-light' '#dfdfdf'
Save-Color 'line-dark' '#22262e'

# The progress bar glows towards its end.
$beam = New-Object System.Drawing.Bitmap 400, 4
$ends = foreach ($color in '#781810', '#ef331f') { [System.Drawing.ColorTranslator]::FromHtml($color) }
$brush = New-Object System.Drawing.Drawing2D.LinearGradientBrush (New-Object System.Drawing.Rectangle -1, 0, 402, 4), $ends[0], $ends[1], 0.0
$g = [System.Drawing.Graphics]::FromImage($beam)
$g.FillRectangle($brush, 0, 0, 400, 4)
$g.Dispose()
$beam.Save((Join-Path $ui 'beam.png'), [System.Drawing.Imaging.ImageFormat]::Png)
$beam.Dispose()
$mark.Dispose()
$logo.Dispose()

$iscc = @(
    (Join-Path $env:LOCALAPPDATA 'Programs\Inno Setup 6\ISCC.exe'),
    (Join-Path ${env:ProgramFiles(x86)} 'Inno Setup 6\ISCC.exe'),
    (Join-Path $env:ProgramFiles 'Inno Setup 6\ISCC.exe')
) | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $iscc) { throw 'ISCC.exe not found; install Inno Setup 6 (winget install JRSoftware.InnoSetup)' }

$isccArgs = @()
if ($Version) { $isccArgs += "/DAppVersion=$Version" }
$isccArgs += Join-Path $PSScriptRoot 'lerd.iss'
& $iscc $isccArgs
if ($LASTEXITCODE -ne 0) { throw "ISCC failed with exit code $LASTEXITCODE" }
