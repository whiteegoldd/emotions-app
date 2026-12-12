$p='C:\Users\ratmi\Desktop\emotions-app\emotions-app\index.html'
$t=[IO.File]::ReadAllText($p)
$i=$t.IndexOf('<g class="walk">'); $j=$t.IndexOf('<g class="hwrap">',$i)
if($i -lt 0 -or $j -lt 0){ throw 'walk not found' }

$CB='#d9d2de'; $CL='#ece7f0'; $CF='#c9c0d1'; $CFL='#d6cfdc'; $CP='#9d90b0'; $CD='#857898'

function N($v){ [string]::Format([Globalization.CultureInfo]::InvariantCulture,'{0}',$v) }
# Сдвиг x-координат пути (только абсолютные M/C/L/Q пары; относительные q не трогаем)
function Shift($d,$dx){
  $sb=New-Object Text.StringBuilder; $abs=$true
  foreach($tok in [regex]::Split($d,'(\s+|,)')){
    if($tok -match '^[A-Za-z]$'){ $abs = ($tok -cmatch '^[A-Z]$'); $script:k=0; [void]$sb.Append($tok); continue }
    [void]$sb.Append($tok)
  }
  $sb.ToString()
}

# Передняя лапа: плечо (pivot у лопатки) + предплечье с лапкой (pivot у локтя)
function Fore($dx,$cls,$up,$low){
  $sx=146+$dx; $ex=147+$dx
  "<g class=`"leg fore $cls`" style=`"transform-origin:$($sx)px 122px`">"+
  "<path fill=`"$up`" d=`"M$(138+$dx) 116 C$(135+$dx) 130 $(139+$dx) 146 $(141+$dx) 155 L$(154+$dx) 155 C$(157+$dx) 144 $(158+$dx) 130 $(155+$dx) 116 Z`"/>"+
  "<g class=`"low`" style=`"transform-origin:$($ex)px 150px`">"+
  "<path fill=`"$low`" d=`"M$(141.5+$dx) 147 C$(141+$dx) 161 $(142.5+$dx) 175 $(142.5+$dx) 183 C$(141.5+$dx) 189 $(147+$dx) 191 $(154+$dx) 190.5 C$(158+$dx) 190 $(158+$dx) 186.5 $(153.5+$dx) 185 C$(152.5+$dx) 176 $(152.5+$dx) 161 $(153+$dx) 147 Z`"/>"+
  "</g></g>"
}
# Задняя лапа: пушистые «штанишки» от бедра до скакательного сустава (pivot у бедра) + плюсна с лапкой (pivot у пятки)
function Hind($dx,$cls,$up,$low){
  $hx=68+$dx; $kx=62+$dx
  "<g class=`"leg hind $cls`" style=`"transform-origin:$($hx)px 124px`">"+
  "<path fill=`"$up`" d=`"M$(52+$dx) 118 C$(47+$dx) 132 $(49+$dx) 146 $(53+$dx) 158 q-3 3 0 6 q-1 4 4 6 L$(64+$dx) 172 C$(68+$dx) 166 $(71+$dx) 158 $(76+$dx) 149 C$(83+$dx) 139 $(85+$dx) 127 $(80+$dx) 116 Z`"/>"+
  "<g class=`"low`" style=`"transform-origin:$($kx)px 168px`">"+
  "<path fill=`"$low`" d=`"M$(56.5+$dx) 164 C$(56.5+$dx) 174 $(58+$dx) 182 $(58+$dx) 185.5 C$(58+$dx) 190 $(65+$dx) 191 $(70+$dx) 190.5 C$(73+$dx) 190 $(72.5+$dx) 186.5 $(68.5+$dx) 185 C$(66.5+$dx) 179 $(66.5+$dx) 172 $(67+$dx) 164 Z`"/>"+
  "</g></g>"
}

# Хвост: 4 звена, вложены друг в друга (каждое вращается вокруг стыка с предыдущим, углы складываются — получается волна).
# Края рваные: клочки шерсти разной длины сверху и снизу (снизу длиннее — шерсть свисает).
function TSeg($x0,$x1,$c0,$c1,$h0,$h1,$seed,$tip){
  $ci=[Globalization.CultureInfo]::InvariantCulture
  $pts=New-Object Collections.Generic.List[string]; $i=0
  for($x=$x0; $x -ge $x1; $x-=2.6){ $k=($x0-$x)/($x0-$x1); $c=$c0+($c1-$c0)*$k; $h=$h0+($h1-$h0)*$k
    $sp= if($i%2){ (($i*7+$seed)%4)*0.9+0.6 } else { 0 }
    $pts.Add(([math]::Round($x+($i%2)*0.8,1)).ToString($ci)+' '+([math]::Round($c-$h-$sp,1)).ToString($ci)); $i++ }
  if($tip){ # рваный кончик: несколько длинных прядей
    $cE=$c1; foreach($q in @(@(-4,-5),@(-7,-1.5),@(-5,1.5),@(-8,4.5),@(-4,7))){ $pts.Add(([math]::Round($x1+$q[0],1)).ToString($ci)+' '+([math]::Round($cE+$q[1],1)).ToString($ci)) } }
  $i=0
  for($x=$x1; $x -le $x0; $x+=2.6){ $k=($x0-$x)/($x0-$x1); $c=$c0+($c1-$c0)*$k; $h=$h0+($h1-$h0)*$k
    $sp= if($i%2){ (($i*5+$seed)%5)*1.0+1.0 } else { 0 }
    $pts.Add(([math]::Round($x-($i%2)*0.9,1)).ToString($ci)+' '+([math]::Round($c+$h+$sp,1)).ToString($ci)); $i++ }
  'M'+($pts -join ' L')+' Z'
}
function TS($cls,$a,$ox,$oy,$i){ "<g class=`"ts $cls`" style=`"--a:$($a)deg;--i:$i;transform-origin:$($ox)px $($oy)px`">" }
$sTail = (TS 'stail' 3 57 118 0)+
 '<path fill="'+$CP+'" d="'+(TSeg 59 41 117.5 118 6 9 1 $false)+'"/>'+
 (TS 't2' 6 44 118 1)+'<path fill="'+$CP+'" d="'+(TSeg 46 28 118 119.5 8.5 11 3 $false)+'"/>'+
 '<path d="M44 114 q-7 -2 -14 0 M44 122 q-7 2 -14 1" stroke="'+$CD+'" stroke-width="1" stroke-linecap="round" fill="none" opacity=".5"/>'+
 (TS 't3' 9 31 119.5 2)+'<path fill="'+$CD+'" d="'+(TSeg 33 15 119.5 120.5 10.5 11.5 2 $false)+'"/>'+
 '<path d="M31 113 q-8 -2 -15 1 M31 120 q-8 0 -16 2 M31 127 q-7 2 -14 3" stroke="#6f6384" stroke-width="1" stroke-linecap="round" fill="none" opacity=".45"/>'+
 (TS 't4' 13 18 120.5 3)+'<path fill="'+$CD+'" d="'+(TSeg 20 4 120.5 119.5 11 6 4 $true)+'"/>'+
 '<path d="M18 116 q-6 -1 -12 1 M18 123 q-7 1 -13 3" stroke="#6f6384" stroke-width="1" stroke-linecap="round" fill="none" opacity=".45"/>'+
 '</g></g></g></g>'
$sBody = '<g class="sbody">'+
 '<path fill="'+$CB+'" d="M56 116 C66 108 84 108 98 110 C114 112 128 106 142 104 C154 102 162 108 164 118 C167 130 163 142 154 149 q-4 4 -9 2 q-4 4 -9 1 q-4 4 -9 1 C118 151 106 148 96 146 q-4 3 -8 1 q-4 3 -8 1 C66 152 50 148 45 136 C42 124 46 117 56 116 Z"/>'+
 '<path fill="'+$CL+'" d="M152 114 C162 117 166 130 162 141 C159 146 154 149 149 150 q-4 4 -9 2 q-4 3 -9 1 q-4 2 -8 -1 C126 143 138 140 144 134 C149 129 151 121 152 114 Z"/>'+
 '<path fill="'+$CP+'" d="M68 112 C84 106 104 110 120 109 C130 108 138 106 142 107 C138 120 118 128 96 127 C80 126 70 120 68 112 Z"/>'+
 '<path fill="'+$CD+'" opacity=".5" d="M84 109 C96 104 114 105 126 108 C118 113 100 115 84 109 Z"/>'+
 '<path fill="'+$CP+'" opacity=".35" d="M58 122 C70 124 80 134 78 148 C72 140 64 132 52 128 Z"/>'+
 '<path fill="'+$CP+'" d="M46 130 C45 120 50 115 60 115 C68 116 70 123 64 129 C58 135 49 136 46 130 Z"/>'+
 '</g>'

$sHead = '<g class="shead">'+
 '<path fill="'+$CF+'" d="M155 89 Q156 77 159 70 Q165 77 169 84 Z"/>'+
 '<path fill="'+$CB+'" d="M147 100 q-6 6 -2 12 q-3 5 2 8 L162 121 L164 104 Z"/>'+
 '<path fill="'+$CB+'" d="M150 101 C148 88 156 80 166 80 C176 80 182 85 184 91 C188 93 190 97 189 100.5 C188 103.5 185 105.5 181 106.5 C178 110.5 172 113 166 113 C159 114 153 111 150 106 Z"/>'+
 '<path fill="'+$CL+'" d="M184 93 C188 95 190 98 189 101 C188 104 185 106 181 107 C178 111 172 113 166 113 C170 108 174 104 177 99 C179 96 181 94 184 93 Z"/>'+
 '<path fill="'+$CB+'" d="M161 85 Q166 73 171 67 Q175 76 178 85 Z"/>'+
 '<path fill="#f0a9c4" d="M164.5 83 Q168 75 171 71 Q173 77 175 83 Z"/>'+
 '<path d="M160 84 q3 -3 6 -1 M167 81.5 q3 -2 5 0" stroke="#b3a9bc" stroke-width="2" stroke-linecap="round" fill="none"/>'+
 '<circle cx="175" cy="101" r="4.5" fill="#f0a9c4" opacity=".55"/>'+
 '<g class="seye"><ellipse cx="177" cy="92.5" rx="2.7" ry="3.4" fill="#2a2236"/><circle cx="178" cy="91.3" r="1" fill="#fff"/></g>'+
 '<path class="shappy" d="M174 93 q3 -3 6 0" stroke="#2a2236" stroke-width="1.8" fill="none" stroke-linecap="round"/>'+
 '<path d="M186.5 98 q2 -0.5 2.5 1.5 q-1.5 1.5 -3 0 z" fill="#e88aa8"/>'+
 '<path d="M187.5 101 q-1 2.5 -4 2" stroke="#7a5c6e" stroke-width="1.1" fill="none" stroke-linecap="round"/>'+
 '<path d="M183 101 l13 -3 M183 103 l13 1.5" stroke="#f6f2f8" stroke-width=".8" stroke-linecap="round"/>'+
 '</g>'

$walk = '<g class="walk">'+$sTail+
 (Hind 10 'far' $CF $CFL)+(Fore -7 'far' $CF $CFL)+(Hind 0 'near' $CB $CL)+
 $sBody+$sHead+
 (Fore 0 'near' $CL $CL)+
 '</g>'

$t=$t.Substring(0,$i)+$walk+$t.Substring($j)
[IO.File]::WriteAllText($p,$t,(New-Object Text.UTF8Encoding $false))
"ok len=$($walk.Length)"
