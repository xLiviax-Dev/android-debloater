<#
.SYNOPSIS
    Erzeugt das App-Icon (Assets\app.ico) fuer Fenster, EXE, Verknuepfung und
    Installer.

.DESCRIPTION
    Zeichnet ein abgerundetes dunkles Quadrat mit dem Muelleimer-Symbol der App
    (Deckel in Akzentblau, Korpus in Hell) und schreibt es als mehrgroessiges
    .ico (16/32/48/64/128/256). Dieses Skript ist die Quelle des mitgelieferten
    Icons - einmal ausfuehren, das Ergebnis wird eingecheckt.

.EXAMPLE
    .\make-icon.ps1
#>
param(
    [string]$OutFile = (Join-Path $PSScriptRoot 'src\AndroidDebloater.App\Assets\app.ico')
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing

$sizes = @(16, 32, 48, 64, 128, 256)
$frames = New-Object System.Collections.Generic.List[byte[]]

foreach ($size in $sizes) {
    $bmp = New-Object System.Drawing.Bitmap($size, $size)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
    $g.Clear([System.Drawing.Color]::Transparent)

    # Hintergrund: abgerundetes dunkles Quadrat mit sanftem Verlauf.
    $radius = [float]($size * 0.22)
    $d = $radius * 2
    $path = New-Object System.Drawing.Drawing2D.GraphicsPath
    $path.AddArc(0, 0, $d, $d, 180, 90)
    $path.AddArc($size - $d, 0, $d, $d, 270, 90)
    $path.AddArc($size - $d, $size - $d, $d, $d, 0, 90)
    $path.AddArc(0, $size - $d, $d, $d, 90, 90)
    $path.CloseFigure()

    $brush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
        [System.Drawing.Point]::new(0, 0),
        [System.Drawing.Point]::new(0, $size),
        [System.Drawing.Color]::FromArgb(255, 42, 51, 66),
        [System.Drawing.Color]::FromArgb(255, 22, 27, 36))
    $g.FillPath($brush, $path)

    # Muelleimer: derselbe Vektor-Pfad wie im Kopf der App
    # (Deckel "M4 7h16", Griff "M9 7V4h6v3", Korpus "M6 7l1 13h10l1-13").
    $inner = $size * 0.60
    $off = ($size - $inner) / 2.0
    $sc = $inner / 24.0
    $pt = { param([float]$x, [float]$y) [System.Drawing.PointF]::new([float]($off + $x * $sc), [float]($off + $y * $sc)) }

    $penW = [Math]::Max(1.0, $inner / 11.0)
    $lidPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 90, 141, 246), [float]$penW)
    $bodyPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 233, 239, 247), [float]$penW)
    foreach ($pen in @($lidPen, $bodyPen)) {
        $pen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
        $pen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
        $pen.LineJoin = [System.Drawing.Drawing2D.LineJoin]::Round
    }

    # Deckel (blauer Akzent)
    $g.DrawLine($lidPen, (& $pt 4 7), (& $pt 20 7))

    # Griff
    $handle = [System.Drawing.PointF[]]@((& $pt 9 7), (& $pt 9 4), (& $pt 15 4), (& $pt 15 7))
    $g.DrawLines($bodyPen, $handle)

    # Korpus
    $body = [System.Drawing.PointF[]]@((& $pt 6 7), (& $pt 7 20), (& $pt 17 20), (& $pt 18 7))
    $g.DrawLines($bodyPen, $body)

    $ms = New-Object System.IO.MemoryStream
    $bmp.Save($ms, [System.Drawing.Imaging.ImageFormat]::Png)
    $frames.Add($ms.ToArray())

    $g.Dispose(); $bmp.Dispose(); $ms.Dispose()
    $brush.Dispose(); $path.Dispose(); $lidPen.Dispose(); $bodyPen.Dispose()
}

# ICO-Container zusammensetzen (PNG-komprimierte Eintraege, Vista+).
$stream = New-Object System.IO.MemoryStream
$writer = New-Object System.IO.BinaryWriter($stream)
$writer.Write([UInt16]0)                       # reserved
$writer.Write([UInt16]1)                       # type: icon
$writer.Write([UInt16]$frames.Count)           # number of images

$offset = 6 + 16 * $frames.Count
for ($i = 0; $i -lt $frames.Count; $i++) {
    $bytes = $frames[$i]
    $dim = if ($sizes[$i] -ge 256) { [byte]0 } else { [byte]$sizes[$i] }
    $writer.Write($dim)            # width
    $writer.Write($dim)            # height
    $writer.Write([Byte]0)         # colour count
    $writer.Write([Byte]0)         # reserved
    $writer.Write([UInt16]1)       # planes
    $writer.Write([UInt16]32)      # bits per pixel
    $writer.Write([UInt32]$bytes.Length)
    $writer.Write([UInt32]$offset)
    $offset += $bytes.Length
}

foreach ($bytes in $frames) { $writer.Write($bytes) }
$writer.Flush()

$dir = Split-Path -Parent $OutFile
if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }
[System.IO.File]::WriteAllBytes($OutFile, $stream.ToArray())

$writer.Dispose(); $stream.Dispose()

Write-Host ("Icon geschrieben: {0} ({1} Groessen, {2:N1} KB)" -f $OutFile, $frames.Count, ((Get-Item $OutFile).Length / 1KB))
