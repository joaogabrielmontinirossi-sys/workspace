# Pepsi Doidão Workspace: faz o ícone a partir da logo do topo da página (docs\logo.jpg) e compila dist\Workspace.exe.
# Usa apenas o que já vem no Windows: System.Drawing e o compilador C# do .NET Framework.
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$dist = Join-Path $root 'dist'
New-Item -ItemType Directory -Force $dist | Out-Null
Add-Type -AssemblyName System.Drawing

$logo = [System.Drawing.Image]::FromFile((Join-Path $root 'docs\logo.jpg'))
# a logo com os cantos arredondados, como no topo do site
function New-Icon([int]$size) {
    $bmp = New-Object System.Drawing.Bitmap($size, $size, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = 'AntiAlias'; $g.InterpolationMode = 'HighQualityBicubic'; $g.PixelOffsetMode = 'HighQuality'
    $g.Clear([System.Drawing.Color]::Transparent)
    $r = [single]([Math]::Max(2, $size * 0.22)); $d = 2 * $r; $s = [single]$size
    $p = New-Object System.Drawing.Drawing2D.GraphicsPath
    $p.AddArc(0, 0, $d, $d, 180, 90); $p.AddArc($s - $d, 0, $d, $d, 270, 90)
    $p.AddArc($s - $d, $s - $d, $d, $d, 0, 90); $p.AddArc(0, $s - $d, $d, $d, 90, 90); $p.CloseFigure()
    $g.SetClip($p)
    $g.DrawImage($logo, 0, 0, $size, $size)
    $g.Dispose(); $p.Dispose()
    return $bmp
}

# .ico com várias medidas (entradas em PNG)
$ico = Join-Path $root 'desktop\workspace.ico'
$sizes = 16, 24, 32, 48, 64, 256
$pngs = foreach ($s in $sizes) { $ms = New-Object System.IO.MemoryStream; $b = New-Icon $s; $b.Save($ms, [System.Drawing.Imaging.ImageFormat]::Png); $b.Dispose(); , $ms.ToArray() }
$ms = New-Object System.IO.MemoryStream
$bw = New-Object System.IO.BinaryWriter $ms
$bw.Write([uint16]0); $bw.Write([uint16]1); $bw.Write([uint16]$sizes.Count)
$offset = 6 + 16 * $sizes.Count
for ($i = 0; $i -lt $sizes.Count; $i++) {
    $bw.Write([byte]($sizes[$i] % 256)); $bw.Write([byte]($sizes[$i] % 256)); $bw.Write([byte]0); $bw.Write([byte]0)
    $bw.Write([uint16]1); $bw.Write([uint16]32); $bw.Write([uint32]$pngs[$i].Length); $bw.Write([uint32]$offset)
    $offset += $pngs[$i].Length
}
foreach ($p in $pngs) { $bw.Write($p) }
[System.IO.File]::WriteAllBytes($ico, $ms.ToArray())
$logo.Dispose()

$csc = "$env:WINDIR\Microsoft.NET\Framework64\v4.0.30319\csc.exe"
& $csc /nologo /target:winexe /optimize+ /codepage:65001 "/out:$dist\Workspace.exe" "/win32icon:$ico" /reference:System.Windows.Forms.dll (Join-Path $root 'desktop\Workspace.cs')
if ($LASTEXITCODE -ne 0) { throw 'Falha ao compilar Workspace.exe' }

Get-ChildItem $dist | Select-Object Name, Length
