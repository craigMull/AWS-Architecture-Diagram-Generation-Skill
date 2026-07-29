<#
.SYNOPSIS
    Exports a Draw.io (.drawio) file to PNG using the Draw.io Desktop CLI.

.DESCRIPTION
    Cross-platform export script that detects the Draw.io installation path
    and exports the specified .drawio file to PNG at 2x scale with a 20px border.

.PARAMETER InputFile
    Path to the .drawio source file to export.

.PARAMETER OutputFile
    Path for the output PNG file. Defaults to same name as input with .png extension.

.PARAMETER Scale
    Export scale factor. Default: 2 (retina/high-DPI).

.PARAMETER Border
    Border padding in pixels. Default: 20.

.EXAMPLE
    .\export-png.ps1 -InputFile "diagrams/architecture.drawio"
    .\export-png.ps1 -InputFile "diagrams/architecture.drawio" -OutputFile "docs/arch.png" -Scale 3
#>

param(
    [Parameter(Mandatory = $true)]
    [string]$InputFile,

    [Parameter(Mandatory = $false)]
    [string]$OutputFile,

    [Parameter(Mandatory = $false)]
    [int]$Scale = 2,

    [Parameter(Mandatory = $false)]
    [int]$Border = 20
)

# Resolve input path
$InputFile = Resolve-Path $InputFile -ErrorAction Stop

# Default output: same directory and name, .png extension
if (-not $OutputFile) {
    $OutputFile = [System.IO.Path]::ChangeExtension($InputFile, ".png")
}

# Detect Draw.io CLI path
$drawioPath = $null

if ($IsWindows -or $env:OS -match "Windows") {
    # Windows paths
    $candidates = @(
        "C:\Program Files\draw.io\draw.io.exe",
        "$env:LOCALAPPDATA\Programs\draw.io\draw.io.exe",
        "$env:ProgramFiles\draw.io\draw.io.exe"
    )
    foreach ($candidate in $candidates) {
        if (Test-Path $candidate) {
            $drawioPath = $candidate
            break
        }
    }
}
elseif ($IsMacOS) {
    # macOS path
    $macPath = "/Applications/draw.io.app/Contents/MacOS/draw.io"
    if (Test-Path $macPath) {
        $drawioPath = $macPath
    }
}
else {
    # Linux - try PATH first, then common locations
    $linuxPath = Get-Command "drawio" -ErrorAction SilentlyContinue
    if ($linuxPath) {
        $drawioPath = $linuxPath.Source
    }
    else {
        $snapPath = "/snap/bin/drawio"
        if (Test-Path $snapPath) {
            $drawioPath = $snapPath
        }
    }
}

if (-not $drawioPath) {
    Write-Error @"
Draw.io Desktop CLI not found.

Install Draw.io Desktop:
  Windows: https://github.com/jgraph/drawio-desktop/releases
  macOS:   brew install --cask drawio
  Linux:   snap install drawio

Or open the .drawio file in https://app.diagrams.net and export manually.
"@
    exit 1
}

Write-Host "Using Draw.io at: $drawioPath"
Write-Host "Exporting: $InputFile -> $OutputFile (scale: ${Scale}x, border: ${Border}px)"

# Run export
& $drawioPath --export --format png --scale $Scale --border $Border --output $OutputFile $InputFile

if ($LASTEXITCODE -eq 0) {
    Write-Host "Export successful: $OutputFile" -ForegroundColor Green
}
else {
    Write-Error "Export failed with exit code $LASTEXITCODE"
    exit $LASTEXITCODE
}
