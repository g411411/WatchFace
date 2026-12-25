$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.Drawing
$dir=(Resolve-Path "$PSScriptRoot/../app/src/main/res/drawable-nodpi").Path
function New-Canvas($w,$h) {
 $script:b=[Drawing.Bitmap]::new($w,$h)
 $script:g=[Drawing.Graphics]::FromImage($b)
 $g.SmoothingMode='AntiAlias'
 $g.TextRenderingHint='AntiAliasGridFit'
}
function Save-Canvas($name) {
 $b.Save("$dir/$name.png",[Drawing.Imaging.ImageFormat]::Png)
 $g.Dispose()
 $b.Dispose()
}
function Draw-Needle($x,$length,$width,$color) {
 $pen=[Drawing.Pen]::new($color,$width)
 $pen.StartCap='Round'
 $pen.EndCap='Round'
 $g.DrawLine($pen,$x,($width/2+1),$x,$length)
 $pen.Dispose()
}
New-Canvas 20 130
Draw-Needle 10 108 18 Black
Draw-Needle 10 108 16 White
Save-Canvas hour
New-Canvas 16 200
Draw-Needle 8 164 14 Black
Draw-Needle 8 164 10 White
Save-Canvas minute
New-Canvas 8 200
Draw-Needle 4 192 3 White
$g.FillEllipse([Drawing.Brushes]::White,0,188,8,8)
Save-Canvas second
New-Canvas 450 450
$white=[Drawing.Brushes]::White
$format=[Drawing.StringFormat]::new()
$format.Alignment='Center'
$format.LineAlignment='Center'
function Write-Dial($x,$y,$size,$value,$brush){
 $font=[Drawing.Font]::new('Arial',$size,[Drawing.FontStyle]::Bold,[Drawing.GraphicsUnit]::Pixel)
 $g.DrawString([string]$value,$font,$brush,[Drawing.PointF]::new($x,$y),$format)
 $font.Dispose()
}
$g.FillEllipse([Drawing.Brushes]::Black,0,0,450,450)
Write-Dial 225 40 48 12 $white
Write-Dial 318 65 48 1 $white
Write-Dial 385 133 48 2 $white
Write-Dial 410 225 48 3 $white
Write-Dial 385 317 48 4 $white
Write-Dial 318 385 48 5 $white
Write-Dial 225 410 48 6 $white
Write-Dial 133 385 48 7 $white
Write-Dial 65 318 48 8 $white
Write-Dial 40 225 48 9 $white
Write-Dial 65 133 48 10 $white
Write-Dial 132 65 48 11 $white
foreach($hand in @('hour','minute')){
 $img=[Drawing.Image]::FromFile("$dir/$hand.png")
 $g.TranslateTransform(225,225)
 $g.RotateTransform($(if($hand -eq 'hour'){305}else{60}))
 $g.DrawImageUnscaled($img,[int](-$img.Width/2),[int](-$img.Height*0.8))
 $g.ResetTransform()
 $img.Dispose()
}
$g.FillEllipse($white,214,214,22,22)
$g.FillEllipse([Drawing.Brushes]::Black,220,220,10,10)
Save-Canvas preview
