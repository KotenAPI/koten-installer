param([Parameter(Mandatory)] [string]$OutDir)
# Generates the Koten installer graphics from the KOTEN mark used on app.koten.dk
# (Koten-platform app/components/Logo.tsx) and the Revit theme colours (KotenPalette.cs).
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
New-Item -ItemType Directory -Force $OutDir | Out-Null

$forest  = [System.Drawing.ColorTranslator]::FromHtml('#283B30')   # Header
$primary = [System.Drawing.ColorTranslator]::FromHtml('#365F49')   # Primary
$cream   = [System.Drawing.ColorTranslator]::FromHtml('#E3D8C1')   # HeaderMutedText
$white   = [System.Drawing.Color]::White

# Mark geometry, normalised from the Logo.tsx viewBox (324.67 x 364.23).
$markW = 324.67; $markH = 364.23
$left  = @(@(158.5, 0.01), @(0, 91.52), @(158.5, 183.02))
$right = @(@(324.04, 90.79), @(166.8, 0.01), @(166.8, 364.22), @(324.67, 273.08), @(324.67, 91.15))

function New-Points($pts, [double]$x, [double]$y, [double]$h) {
    $s = $h / $markH
    [System.Drawing.PointF[]]($pts | ForEach-Object { New-Object System.Drawing.PointF ([float]($x + $_[0] * $s)), ([float]($y + $_[1] * $s)) })
}

function Draw-Mark($g, [double]$cx, [double]$cy, [double]$h) {
    $w = $h * $markW / $markH
    $x = $cx - $w / 2; $y = $cy - $h / 2
    $g.FillPolygon((New-Object System.Drawing.SolidBrush $cream), (New-Points $left $x $y $h))
    $g.FillPolygon((New-Object System.Drawing.SolidBrush $white), (New-Points $right $x $y $h))
}

function New-Canvas([int]$w, [int]$h) {
    $bmp = New-Object System.Drawing.Bitmap $w, $h, ([System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = 'AntiAlias'; $g.InterpolationMode = 'HighQualityBicubic'
    $g.PixelOffsetMode = 'HighQuality'; $g.TextRenderingHint = 'AntiAliasGridFit'
    return $bmp, $g
}

function Get-Font([string]$file, [float]$size) {
    $pfc = New-Object System.Drawing.Text.PrivateFontCollection
    $path = Join-Path $env:LOCALAPPDATA "Microsoft\Windows\Fonts\$file"
    if (-not (Test-Path $path)) { $path = Join-Path $env:WINDIR "Fonts\$file" }
    if (Test-Path $path) { $pfc.AddFontFile($path); return New-Object System.Drawing.Font $pfc.Families[0], $size, ([System.Drawing.GraphicsUnit]::Pixel) }
    return New-Object System.Drawing.Font 'Segoe UI Semibold', $size, ([System.Drawing.GraphicsUnit]::Pixel)
}

function Draw-Spaced($g, [string]$text, $font, $brush, [double]$cx, [double]$y, [double]$spacing) {
    $fmt = [System.Drawing.StringFormat]::GenericTypographic
    $widths = $text.ToCharArray() | ForEach-Object { if ($_ -eq ' ') { $font.Size * 0.32 } else { $g.MeasureString([string]$_, $font, 1000, $fmt).Width } }
    $total = ($widths | Measure-Object -Sum).Sum + $spacing * ($text.Length - 1)
    $x = $cx - $total / 2
    for ($i = 0; $i -lt $text.Length; $i++) { $g.DrawString([string]$text[$i], $font, $brush, [float]$x, [float]$y, $fmt); $x += $widths[$i] + $spacing }
}

function Save-Bmp24($bmp, [string]$path) {
    $out = New-Object System.Drawing.Bitmap $bmp.Width, $bmp.Height, ([System.Drawing.Imaging.PixelFormat]::Format24bppRgb)
    $g = [System.Drawing.Graphics]::FromImage($out); $g.DrawImage($bmp, 0, 0, $bmp.Width, $bmp.Height); $g.Dispose()
    $out.Save($path, [System.Drawing.Imaging.ImageFormat]::Bmp); $out.Dispose()
}

# 1. Welcome/finish panel, 164 x 314 (MUI_WELCOMEFINISHPAGE_BITMAP). Rendered at 2x, then scaled down.
$k = 2
$bmp, $g = New-Canvas (164 * $k) (314 * $k)
$grad = New-Object System.Drawing.Drawing2D.LinearGradientBrush (New-Object System.Drawing.Rectangle 0, 0, (164 * $k), (314 * $k)), $primary, $forest, 90
$g.FillRectangle($grad, 0, 0, 164 * $k, 314 * $k)
Draw-Mark $g (82 * $k) (128 * $k) (78 * $k)
Draw-Spaced $g 'KOTEN' (Get-Font 'Poppins-SemiBold.ttf' (17 * $k)) (New-Object System.Drawing.SolidBrush $white) (82 * $k) (184 * $k) (3.5 * $k)
$small = New-Object System.Drawing.SolidBrush $cream
Draw-Spaced $g 'TIL REVIT' (Get-Font 'Poppins-Medium.ttf' (8 * $k)) $small (82 * $k) (210 * $k) (1.6 * $k)
$panel = New-Object System.Drawing.Bitmap 164, 314
$pg = [System.Drawing.Graphics]::FromImage($panel); $pg.InterpolationMode = 'HighQualityBicubic'; $pg.PixelOffsetMode = 'HighQuality'
$pg.DrawImage($bmp, 0, 0, 164, 314); $pg.Dispose()
Save-Bmp24 $panel (Join-Path $OutDir 'wizard.bmp')
$panel.Save((Join-Path $OutDir 'wizard-preview.png'), [System.Drawing.Imaging.ImageFormat]::Png)

# 2. Header, 150 x 57 (MUI_HEADERIMAGE_BITMAP), on the forest header background.
$bmp, $g = New-Canvas (150 * $k) (57 * $k)
$g.Clear($forest)
Draw-Mark $g (118 * $k) (28.5 * $k) (34 * $k)
$header = New-Object System.Drawing.Bitmap 150, 57
$hg = [System.Drawing.Graphics]::FromImage($header); $hg.InterpolationMode = 'HighQualityBicubic'; $hg.PixelOffsetMode = 'HighQuality'
$hg.DrawImage($bmp, 0, 0, 150, 57); $hg.Dispose()
Save-Bmp24 $header (Join-Path $OutDir 'header.bmp')
$header.Save((Join-Path $OutDir 'header-preview.png'), [System.Drawing.Imaging.ImageFormat]::Png)

# 3. Icon: forest rounded square with the mark, PNG-compressed entries 16-256 px.
$sizes = 16, 24, 32, 48, 64, 128, 256
$pngs = foreach ($s in $sizes) {
    $bmp, $g = New-Canvas $s $s
    $r = [Math]::Max(3, $s * 0.22); $d = $r * 2
    $path = New-Object System.Drawing.Drawing2D.GraphicsPath
    $path.AddArc(0, 0, $d, $d, 180, 90); $path.AddArc($s - $d - 0.01, 0, $d, $d, 270, 90)
    $path.AddArc($s - $d - 0.01, $s - $d - 0.01, $d, $d, 0, 90); $path.AddArc(0, $s - $d - 0.01, $d, $d, 90, 90); $path.CloseFigure()
    $g.FillPath((New-Object System.Drawing.SolidBrush $forest), $path)
    Draw-Mark $g ($s / 2) ($s / 2) ($s * ($(if ($s -le 24) { 0.74 } else { 0.66 })))
    if ($s -eq 256) {
        $bmp.Save((Join-Path $OutDir 'icon-preview.png'), [System.Drawing.Imaging.ImageFormat]::Png)
        $ms = New-Object System.IO.MemoryStream; $bmp.Save($ms, [System.Drawing.Imaging.ImageFormat]::Png); ,$ms.ToArray(); continue
    }
    # Classic DIB entry: BITMAPINFOHEADER, 32bpp BGRA bottom-up, then a 1bpp AND mask.
    $ms = New-Object System.IO.MemoryStream; $w = New-Object System.IO.BinaryWriter $ms
    $maskRow = [int]([Math]::Ceiling($s / 32.0) * 4)
    $w.Write([UInt32]40); $w.Write([Int32]$s); $w.Write([Int32]($s * 2)); $w.Write([UInt16]1); $w.Write([UInt16]32)
    $w.Write([UInt32]0); $w.Write([UInt32](($s * $s * 4) + ($maskRow * $s))); $w.Write([Int32]0); $w.Write([Int32]0); $w.Write([UInt32]0); $w.Write([UInt32]0)
    for ($yy = $s - 1; $yy -ge 0; $yy--) { for ($xx = 0; $xx -lt $s; $xx++) { $c = $bmp.GetPixel($xx, $yy); $w.Write([byte]$c.B); $w.Write([byte]$c.G); $w.Write([byte]$c.R); $w.Write([byte]$c.A) } }
    for ($yy = $s - 1; $yy -ge 0; $yy--) {
        $row = New-Object byte[] $maskRow
        for ($xx = 0; $xx -lt $s; $xx++) { if ($bmp.GetPixel($xx, $yy).A -eq 0) { $row[[int][Math]::Floor($xx / 8)] = $row[[int][Math]::Floor($xx / 8)] -bor (0x80 -shr ($xx % 8)) } }
        $w.Write($row)
    }
    $w.Flush(); ,$ms.ToArray()
}
$ico = New-Object System.IO.MemoryStream
$bw = New-Object System.IO.BinaryWriter $ico
$bw.Write([UInt16]0); $bw.Write([UInt16]1); $bw.Write([UInt16]$sizes.Count)
$offset = 6 + 16 * $sizes.Count
for ($i = 0; $i -lt $sizes.Count; $i++) {
    $s = $sizes[$i]; $b = if ($s -ge 256) { 0 } else { $s }
    $bw.Write([byte]$b); $bw.Write([byte]$b); $bw.Write([byte]0); $bw.Write([byte]0)
    $bw.Write([UInt16]1); $bw.Write([UInt16]32); $bw.Write([UInt32]$pngs[$i].Length); $bw.Write([UInt32]$offset)
    $offset += $pngs[$i].Length
}
foreach ($p in $pngs) { $bw.Write($p) }
[System.IO.File]::WriteAllBytes((Join-Path $OutDir 'koten.ico'), $ico.ToArray())
Get-ChildItem $OutDir | Select-Object Name, Length
