$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.Drawing
$main="$PSScriptRoot/../app/src/main"
function Assert-Check($ok,$message){ if(!$ok){throw $message} }
$files=Get-ChildItem $main -Recurse -Filter *.xml
foreach($f in $files){$xml=[xml](Get-Content $f.FullName -Raw -Encoding UTF8)}
[xml]$doc=Get-Content "$main/res/raw/watchface.xml" -Raw -Encoding UTF8
$s=$doc.WatchFace.Scene
Assert-Check ($doc.SelectNodes('//ComplicationSlot').Count -eq 0) 'Unexpected widget'
Assert-Check ($s.PartText.Count -eq 12) 'Dial'
Assert-Check ($doc.WatchFace.UserConfigurations.BooleanConfiguration.defaultValue -eq 'FALSE') 'Seconds default'
foreach($state in 'TRUE','FALSE'){
 $clock=$s.SelectSingleNode("BooleanConfiguration[@id='seconds']/BooleanOption[@id='$state']/Group/AnalogClock")
 Assert-Check ($clock.HourHand -and $clock.MinuteHand) 'Main hands'
 Assert-Check (([bool]$clock.SecondHand) -eq ($state -eq 'TRUE')) 'Seconds toggle'
}
foreach($lang in 'values','values-ru'){
 [xml]$strings=Get-Content "$main/res/$lang/strings.xml" -Raw -Encoding UTF8
 foreach($attr in $doc.SelectNodes('//@displayName')){
  Assert-Check ($strings.resources.string.name -contains $attr.Value) $attr.Value
 }
}
$labels=$s.SelectNodes('PartText/Text/Font/Template')
foreach($n in 1..12){Assert-Check (($labels | ForEach-Object InnerText) -contains "$n") "Hour $n"}
foreach($name in 'HourHand','MinuteHand','SecondHand'){
 $hand=$s.SelectSingleNode("BooleanConfiguration/BooleanOption[@id='TRUE']/Group/AnalogClock/$name")
 $img=[Drawing.Image]::FromFile("$main/res/drawable-nodpi/$($hand.resource).png")
 Assert-Check ($img.Width -eq $hand.width -and $img.Height -eq $hand.height) $name
 Assert-Check (([int]$hand.x+$img.Width*[double]$hand.pivotX) -eq 225 -and ([int]$hand.y+$img.Height*[double]$hand.pivotY) -eq 225) 'Pivot'
 $img.Dispose()
}
$preview=[Drawing.Image]::FromFile("$main/res/drawable-nodpi/preview.png")
Assert-Check ($preview.Width -eq 450 -and $preview.Height -eq 450) 'Preview'
$preview.Dispose()
"OK: XML, 12 numerals, two hand configurations, pivots, locales, preview"
