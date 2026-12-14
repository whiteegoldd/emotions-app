# Гуляющий котик (вид сбоку, идёт вправо). Переписывает в index.html всё от <g class="walk"...> до <g class="hwrap">.
# Стиль как у сидящего котика: пухлое тело, короткие лапки, пушистый хвост, та же мордочка анфас (копия головы сидящего, масштаб .72).
# Без швов: сначала слой обводки (хвост, 4 лапы, тело — каждая часть цветом обводки с толстым штрихом), потом слой заливок.
# Заливки закрывают обводку внутри силуэта, остаётся одна общая линия по краю. Для этого группы лап и хвоста повторены
# в обоих слоях с теми же классами: CSS-анимации (catwalk, forebend, hindbend, tailwave) двигают копии синхронно.
# Точки вращения лап и звеньев хвоста прежние, длина шага та же (walkTo считает скорость от ширины котика).
$p='C:\Users\ratmi\Desktop\emotions-app\emotions-app\index.html'
$t=[IO.File]::ReadAllText($p)
$i=$t.IndexOf('<g class="walk"'); $j=$t.IndexOf('<g class="hwrap">',$i)
if($i -lt 0 -or $j -lt 0){ throw 'walk not found' }

$CB='#d9d2de'; $CW='#f4f0f6'; $CF='#c3b9cd'; $CFL='#cfc6d8'; $CP='#9d90b0'; $CD='#857898'; $OL='#6f6383'; $OW=4

function O($d){ "<path d=`"$d`" fill=`"$OL`" stroke=`"$OL`" stroke-width=`"$OW`" stroke-linejoin=`"round`"/>" }
function F($d,$c){ "<path d=`"$d`" fill=`"$c`"/>" }

# Передняя лапа: плечо (pivot у лопатки) + предплечье с лапкой (pivot у локтя). $m: 'o' — обводка, 'f' — заливка
function Fore($m,$dx,$cls,$up,$low,$paw,$st){
  $sx=146+$dx; $ex=147+$dx
  $u="M$(138+$dx) 116 C$(135+$dx) 130 $(139+$dx) 146 $(141+$dx) 155 L$(155+$dx) 155 C$(158+$dx) 144 $(158+$dx) 130 $(155+$dx) 116 Z"
  $l="M$(139.5+$dx) 147 C$(139+$dx) 161 $(140.5+$dx) 175 $(140.5+$dx) 182 C$(139.5+$dx) 189.5 $(146+$dx) 191.5 $(154+$dx) 191 C$(159+$dx) 190.5 $(159.5+$dx) 186 $(155.5+$dx) 184 C$(155+$dx) 176 $(155+$dx) 161 $(155.5+$dx) 147 Z"
  $pw="M$(140.4+$dx) 180 C$(139.5+$dx) 189.5 $(146+$dx) 191.5 $(154+$dx) 191 C$(159+$dx) 190.5 $(159.5+$dx) 186 $(155.5+$dx) 184 L$(155.3+$dx) 180 Z"
  $g="<g class=`"leg fore $cls`" style=`"transform-origin:$($sx)px 122px`">"; $gl="<g class=`"low`" style=`"transform-origin:$($ex)px 150px`">"
  if($m -eq 'o'){ return $g+(O $u)+$gl+(O $l)+'</g></g>' }
  $g+$gl+(F $l $low)+(F $pw $paw)+"<path d=`"M$(147+$dx) 187.5 v3 M$(151.5+$dx) 187.5 v3`" stroke=`"$OL`" stroke-width=`"1.1`" stroke-linecap=`"round`" opacity=`".55`"/></g>"+(F $u $up)+'</g>'
}
# Задняя лапа: пушистое бедро (pivot у бедра) + плюсна с лапкой (pivot у пятки)
function Hind($m,$dx,$cls,$up,$low,$paw,$st){
  $hx=68+$dx; $kx=62+$dx
  $u="M$(52+$dx) 118 C$(47+$dx) 132 $(49+$dx) 146 $(53+$dx) 158 C$(54+$dx) 166 $(58+$dx) 171 $(64+$dx) 172 C$(68+$dx) 166 $(71+$dx) 158 $(76+$dx) 149 C$(83+$dx) 139 $(85+$dx) 127 $(80+$dx) 116 Z"
  $l="M$(55+$dx) 164 C$(55+$dx) 174 $(56.5+$dx) 182 $(56.5+$dx) 185.5 C$(56.5+$dx) 190.5 $(64+$dx) 191.5 $(70+$dx) 191 C$(74+$dx) 190.5 $(73.5+$dx) 186 $(69.5+$dx) 184.5 C$(68.5+$dx) 179 $(68.5+$dx) 172 $(69+$dx) 164 Z"
  $pw="M$(56.5+$dx) 180 L$(56.5+$dx) 185.5 C$(56.5+$dx) 190.5 $(64+$dx) 191.5 $(70+$dx) 191 C$(74+$dx) 190.5 $(73.5+$dx) 186 $(69.5+$dx) 184.5 L$(69.2+$dx) 180 Z"
  $g="<g class=`"leg hind $cls`" style=`"transform-origin:$($hx)px 124px`">"; $gl="<g class=`"low`" style=`"transform-origin:$($kx)px 168px`">"
  if($m -eq 'o'){ return $g+(O $u)+$gl+(O $l)+'</g></g>' }
  $g+$gl+(F $l $low)+(F $pw $paw)+"<path d=`"M$(62+$dx) 187.5 v3 M$(66.5+$dx) 187.5 v3`" stroke=`"$OL`" stroke-width=`"1.1`" stroke-linecap=`"round`" opacity=`".55`"/></g>"+(F $u $up)+'</g>'
}

# Хвост: 4 звена-«капсулы», вложены друг в друга (каждое вращается вокруг стыка с предыдущим, углы складываются — волна).
function TS($cls,$a,$ox,$oy,$i){ "<g class=`"ts $cls`" style=`"--a:$($a)deg;--i:$i;transform-origin:$($ox)px $($oy)px`">" }
function Cap($x0,$y0,$x1,$y1,$w,$c){ "<path d=`"M$x0 $y0 L$x1 $y1`" stroke=`"$c`" stroke-width=`"$w`" stroke-linecap=`"round`"/>" }
function Ring($x,$y,$h){ "<path d=`"M$x $($y-$h) q-2 $h 0 $(2*$h)`" stroke=`"$CP`" stroke-width=`"3.6`" fill=`"none`"/>" }
$tuft='M9 113.5 C3 113 -1.5 116.5 -2 119 C-4 120.5 -3.5 122.5 -1 123 C0 126 4 127.5 9 126.5 Z'
function Tail($m){
  $o= $m -eq 'o'; $w=$(if($o){$OW}else{0})
  $s=(TS 'stail' 3 57 118 0)+$(if($o){Cap 59 117.5 43 118 (17+$w) $OL}else{(Cap 59 117.5 43 118 17 $CB)+(Ring 50 117.8 6.6)})
  $s+=(TS 't2' 6 44 118 1)+$(if($o){Cap 44 118 30 119 (16.5+$w) $OL}else{(Cap 44 118 30 119 16.5 $CB)+(Ring 40 118.3 6.4)+(Ring 33 118.8 6.3)})
  $s+=(TS 't3' 9 31 119.5 2)+$(if($o){Cap 31 119.5 17 120 (15.5+$w) $OL}else{(Cap 31 119.5 17 120 15.5 $CB)+(Ring 27 119.6 6)+(Ring 21 119.8 5.9)})
  $s+=(TS 't4' 13 18 120.5 3)+$(if($o){(Cap 18 120.5 8 120 (14+$w) $OL)+(O $tuft)}else{(Cap 18 120.5 8 120 14 $CB)+(Cap 11 120.2 8 120 13 $CD)+(F $tuft $CD)})
  $s+'</g></g></g></g>'
}

# Тело-«батон», снизу пушистая бахрома
$bd='M58 104 C78 95 118 95 142 97 C160 98 171 110 171 127 C171 144 162 156 147 160 q-4 5 -9 1 q-4 5 -9 0 q-4 5 -9 0 q-4 5 -9 0 q-4 5 -9 0 q-4 5 -9 0 q-4 5 -9 0 q-4 4 -8 0 C56 160 43 147 43 131 C43 117 48 108 58 104 Z'
function Body($m){
  if($m -eq 'o'){ return '<g class="sbody">'+(O $bd)+'</g>' }
  '<g class="sbody">'+(F $bd $CB)+
  (F 'M147 106 C161 109 170 118 170 130 C170 144 162 154 149 159 q-3 4.5 -7 1 C139 150 141 138 139 128 C137 118 141 110 147 106 Z' $CW)+
  '<path d="M68 104 q3 7 -1 13 M82 99.5 q3 8 0 14 M96 97.5 q3 8 0 14 M110 97 q3 8 0 13 M124 97.6 q3 7 0 12" stroke="'+$CP+'" stroke-width="3.8" stroke-linecap="round" fill="none"/>'+
  '<path d="M50 123 q7 1 10 7 M47 133 q7 0 10 6" stroke="'+$CP+'" stroke-width="3" stroke-linecap="round" fill="none"/>'+
  '</g>'
}

# Голова: та же, что у сидящего (глаза .eye моргают, .happy при мурлыканье), уменьшена до .72
$face=@'
<g stroke="#6f6383" stroke-width="2" stroke-linejoin="round"><path d="M64 60 C61 42 63 26 70 17 C80 23 90 32 95 41 Z M136 60 C139 42 137 26 130 17 C120 23 110 32 105 41 Z" fill="#d9d2de"/>
<path d="M61 70 C61 48 78 36 100 36 C122 36 139 48 139 70 C140 78 145 84 151 88 L141 90 L147 96 L135 97 C127 106 114 110 100 110 C86 110 73 106 65 97 L53 96 L59 90 L49 88 C55 84 60 78 61 70 Z" fill="#d9d2de"/></g>
<path d="M70 51 C69 39 71 30 73 25 C79 30 84 36 87 42 Z M130 51 C131 39 129 30 127 25 C121 30 116 36 113 42 Z" fill="#f0a9c4"/>
<path d="M72 30 l2 7 M76 28 l1 7 M128 30 l-2 7 M124 28 l-1 7" stroke="#f4f0f6" stroke-width="1.4" stroke-linecap="round"/>
<path d="M100 40 v11 M90 42 l2.5 9 M110 42 l-2.5 9 M63 76 l9 2 M63 83 l8 0 M137 76 l-9 2 M137 83 l-8 0" stroke="#9d90b0" stroke-width="3" stroke-linecap="round" fill="none"/>
<ellipse cx="92" cy="94" rx="10" ry="7.5" fill="#f4f0f6"/><ellipse cx="108" cy="94" rx="10" ry="7.5" fill="#f4f0f6"/>
<ellipse cx="73" cy="92" rx="6" ry="3.5" fill="#f0a9c4" opacity=".6"/><ellipse cx="127" cy="92" rx="6" ry="3.5" fill="#f0a9c4" opacity=".6"/>
<g class="eye"><path d="M72 76 C74 69 80 67 86 69 C90 71 92 75 91 78 C88 83 77 83 72 76 Z" fill="#3a3150" stroke="#2a2236" stroke-width="1.5"/><ellipse cx="83" cy="75.5" rx="2.6" ry="5.5" fill="#15111c"/><circle cx="86" cy="72.5" r="2.1" fill="#fff"/><circle cx="79" cy="78.5" r="1" fill="#fff" opacity=".8"/></g>
<g class="eye"><path d="M128 76 C126 69 120 67 114 69 C110 71 108 75 109 78 C112 83 123 83 128 76 Z" fill="#3a3150" stroke="#2a2236" stroke-width="1.5"/><ellipse cx="117" cy="75.5" rx="2.6" ry="5.5" fill="#15111c"/><circle cx="120" cy="72.5" r="2.1" fill="#fff"/><circle cx="113" cy="78.5" r="1" fill="#fff" opacity=".8"/></g>
<path d="M95.5 88 Q100 85.5 104.5 88 Q102.5 92 100 93 Q97.5 92 95.5 88 Z" fill="#e88aa8"/>
<path d="M100 93 v3 M100 96 q-4 4.5 -8 1.5 M100 96 q4 4.5 8 1.5" stroke="#6a5a78" stroke-width="1.8" fill="none" stroke-linecap="round"/>
<path d="M70 92 L47 88 M70 96 L48 99 M130 92 L153 88 M130 96 L152 99" stroke="#f4eef7" stroke-width="1.3" stroke-linecap="round" opacity=".85"/>
<path class="happy" d="M73 78 q8.5 -7 17 0 M110 78 q8.5 -7 17 0" stroke="#2a2236" stroke-width="3" fill="none" stroke-linecap="round"/>
'@
$sHead='<g class="shead"><g transform="translate(156 78) scale(.72) translate(-100 -70)">'+$face.Trim()+'</g></g>'

$L=@(@('Hind',10,'far',$CF,$CFL,$CFL,$CD),@('Fore',-7,'far',$CF,$CFL,$CFL,$CD),@('Hind',0,'near',$CB,$CB,$CW,$CP),@('Fore',0,'near',$CB,$CB,$CW,$CP))
$lo=''; $lf=''
foreach($q in $L){ $lo+=& $q[0] 'o' $q[1] $q[2] $q[3] $q[4] $q[5] $q[6]; $lf+=& $q[0] 'f' $q[1] $q[2] $q[3] $q[4] $q[5] $q[6] }
$walk='<g class="walk">'+(Tail 'o')+$lo+(Body 'o')+(Tail 'f')+$lf+(Body 'f')+$sHead+'</g>'

$t=$t.Substring(0,$i)+$walk+$t.Substring($j)
[IO.File]::WriteAllText($p,$t,(New-Object Text.UTF8Encoding $false))
"ok len=$($walk.Length)"
