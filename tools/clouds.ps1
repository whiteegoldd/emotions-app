$p='C:\Users\ratmi\Desktop\emotions-app\emotions-app\index.html'
$t=[IO.File]::ReadAllText($p)
$ci=[Globalization.CultureInfo]::InvariantCulture
function F($v){ ([math]::Round($v,1)).ToString($ci) }

# Пушистый ряд облаков: большие круги + «кочки» по верхней дуге + светлые блики сверху-слева + лёгкая тень снизу
function Row($cls,$fill,$hi,$sh,$y0,$circles){
  $base=''; $bumps=''; $his=''; $shs=''
  foreach($c in $circles){
    $cx=$c[0]; $cy=$c[1]; $r=$c[2]
    $base+="<circle cx=`"$(F $cx)`" cy=`"$(F $cy)`" r=`"$(F $r)`"/>"
    $n=0
    for($a=-165; $a -le -15; $a+=25){
      $rad=$a*[math]::PI/180; $k=0.26+0.08*(($n*7+[int]$cx) % 3)/2
      $bumps+="<circle cx=`"$(F ($cx+$r*0.92*[math]::Cos($rad)))`" cy=`"$(F ($cy+$r*0.92*[math]::Sin($rad)))`" r=`"$(F ($r*$k))`"/>"
      $n++
    }
    $his+="<circle cx=`"$(F ($cx-$r*0.22))`" cy=`"$(F ($cy-$r*0.38))`" r=`"$(F ($r*0.5))`"/><circle cx=`"$(F ($cx-$r*0.55))`" cy=`"$(F ($cy-$r*0.62))`" r=`"$(F ($r*0.22))`"/>"
    $shs+="<ellipse cx=`"$(F ($cx+$r*0.15))`" cy=`"$(F ($cy+$r*0.55))`" rx=`"$(F ($r*0.85))`" ry=`"$(F ($r*0.35))`"/>"
  }
  "<g class=`"$cls`"><g fill=`"$fill`"><rect x=`"-100`" y=`"$y0`" width=`"1400`" height=`"80`"/>$base$bumps</g>"+
  "<g fill=`"$sh`" opacity=`".35`">$shs</g><g fill=`"$hi`" opacity=`".55`">$his</g></g>"
}

$back = @( @(-30,205,48),@(90,198,56),@(230,208,50),@(380,200,54),@(470,210,46),@(560,202,54),@(660,208,50),@(760,204,52),@(880,196,58),@(1010,208,50),@(1130,200,54),@(1250,206,48) )
$mid  = @( @(0,232,52),@(140,226,58),@(300,234,50),@(430,228,56),@(550,234,52),@(680,228,58),@(800,236,54),@(930,228,58),@(1080,234,52),@(1200,228,56) )
$front= @(); for($x=-20; $x -le 1240; $x+=62){ $j=(($x/62) % 3); $front+= ,@($x, (236+4*$j), (30+3*(($x/62+1)%2))) }

$g1 = Row 'drift' '#f9cfe0' '#fdeaf2' '#eab0c8' 205 $back
$g2 = Row 'drift2' '#f2b3cd' '#f9d3e3' '#d991b2' 230 $mid
$g3 = Row 'drift3' '#eda0c0' '#f6c4d9' '#cf7fa4' 246 $front

$a=$t.IndexOf('<div class="ground" aria-hidden="true">'); $b=$t.IndexOf('</svg></div>',$a)+12
if($a -lt 0){ throw 'ground not found' }
$svgOpen='<svg viewBox="0 -30 1200 280" preserveAspectRatio="xMinYMax slice" xmlns="http://www.w3.org/2000/svg">'
$t=$t.Substring(0,$a)+'<div class="ground" aria-hidden="true">'+$svgOpen+"`n"+$g1+"`n"+$g2+"`n</svg></div>"+$t.Substring($b)

# Передний ряд облаков поверх котика: лапки утопают в облаках
$old=$t.IndexOf('<div class="ground gfront"')
if($old -ge 0){ $e=$t.IndexOf('</svg></div>',$old)+12; $t=$t.Remove($old,$e-$old) }
$k=$t.IndexOf('<div class="kitten">'); $ke=$t.IndexOf('</svg></div></div>',$k)
if($ke -lt 0){ throw 'kitten end not found' }
$ke+=18
$t=$t.Insert($ke,'<div class="ground gfront" aria-hidden="true">'+$svgOpen+$g3+'</svg></div>')
[IO.File]::WriteAllText($p,$t,(New-Object Text.UTF8Encoding $false))
"ok front=$($front.Count)"
