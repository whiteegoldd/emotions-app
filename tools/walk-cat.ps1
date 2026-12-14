# Гуляющий котик (вид сбоку, мордой вправо). Переписывает в index.html всё от <g class="walk"...> до <g class="hwrap">.
# Стиль как у сидящего котика: чистая иллюстрация без фильтра.
# Голова увеличена в 1,3 раза вокруг шеи (внутренняя группа в .shead), чтобы пропорции были как у сидящего. Обводка сделана «подложкой»: каждая часть рисуется
# сначала цветом обводки с толстым штрихом, потом заливкой. Так на стыках частей (колено, суставы хвоста) нет лишних линий.
# Точки вращения лап и звеньев хвоста те же, что раньше: анимации catwalk/forebend/hindbend/tailwave/headbob не менялись.
$p='C:\Users\ratmi\Desktop\emotions-app\emotions-app\index.html'
$t=[IO.File]::ReadAllText($p)
$i=$t.IndexOf('<g class="walk"'); $j=$t.IndexOf('<g class="hwrap">',$i)
if($i -lt 0 -or $j -lt 0){ throw 'walk not found' }

$CB='#d9d2de'; $CW='#f4f0f6'; $CF='#c3b9cd'; $CFL='#cfc6d8'; $CP='#9d90b0'; $CD='#857898'; $OL='#6f6383'

function O($d){ "<path d=`"$d`" fill=`"$OL`" stroke=`"$OL`" stroke-width=`"4`" stroke-linejoin=`"round`"/>" }
function F($d,$c){ "<path d=`"$d`" fill=`"$c`"/>" }

# Передняя лапа: плечо (pivot у лопатки) + предплечье с лапкой (pivot у локтя)
function Fore($dx,$cls,$up,$low,$paw,$st){
  $sx=146+$dx; $ex=147+$dx
  $u="M$(138+$dx) 116 C$(135+$dx) 130 $(139+$dx) 146 $(141+$dx) 155 L$(154+$dx) 155 C$(157+$dx) 144 $(158+$dx) 130 $(155+$dx) 116 Z"
  $l="M$(141.5+$dx) 147 C$(141+$dx) 161 $(142.5+$dx) 175 $(142.5+$dx) 183 C$(141.5+$dx) 189 $(147+$dx) 191 $(154+$dx) 190.5 C$(158+$dx) 190 $(158+$dx) 186.5 $(153.5+$dx) 185 C$(152.5+$dx) 176 $(152.5+$dx) 161 $(153+$dx) 147 Z"
  $pw="M$(142.3+$dx) 182 C$(141.5+$dx) 189 $(147+$dx) 191 $(154+$dx) 190.5 C$(158+$dx) 190 $(158+$dx) 186.5 $(153.5+$dx) 185 L$(153+$dx) 182 Z"
  "<g class=`"leg fore $cls`" style=`"transform-origin:$($sx)px 122px`">"+(O $u)+
  "<g class=`"low`" style=`"transform-origin:$($ex)px 150px`">"+(O $l)+(F $l $low)+(F $pw $paw)+
  "<path d=`"M$(150+$dx) 187 v3 M$(154+$dx) 186.5 v3`" stroke=`"$OL`" stroke-width=`"1`" stroke-linecap=`"round`" opacity=`".6`"/></g>"+
  (F $u $up)+"<path d=`"M$(140+$dx) 128 q5 1 9 0 M$(140.5+$dx) 136 q5 1 9 0`" stroke=`"$st`" stroke-width=`"2.6`" stroke-linecap=`"round`" fill=`"none`"/></g>"
}
# Задняя лапа: бедро до скакательного сустава (pivot у бедра) + плюсна с лапкой (pivot у пятки)
function Hind($dx,$cls,$up,$low,$paw,$st){
  $hx=68+$dx; $kx=62+$dx
  $u="M$(52+$dx) 118 C$(47+$dx) 132 $(49+$dx) 146 $(53+$dx) 158 C$(54+$dx) 166 $(58+$dx) 171 $(64+$dx) 172 C$(68+$dx) 166 $(71+$dx) 158 $(76+$dx) 149 C$(83+$dx) 139 $(85+$dx) 127 $(80+$dx) 116 Z"
  $l="M$(56.5+$dx) 164 C$(56.5+$dx) 174 $(58+$dx) 182 $(58+$dx) 185.5 C$(58+$dx) 190 $(65+$dx) 191 $(70+$dx) 190.5 C$(73+$dx) 190 $(72.5+$dx) 186.5 $(68.5+$dx) 185 C$(66.5+$dx) 179 $(66.5+$dx) 172 $(67+$dx) 164 Z"
  $pw="M$(58+$dx) 182 L$(58+$dx) 185.5 C$(58+$dx) 190 $(65+$dx) 191 $(70+$dx) 190.5 C$(73+$dx) 190 $(72.5+$dx) 186.5 $(68.5+$dx) 185 L$(67.6+$dx) 182 Z"
  "<g class=`"leg hind $cls`" style=`"transform-origin:$($hx)px 124px`">"+(O $u)+
  "<g class=`"low`" style=`"transform-origin:$($kx)px 168px`">"+(O $l)+(F $l $low)+(F $pw $paw)+
  "<path d=`"M$(64+$dx) 187 v3 M$(68+$dx) 186.5 v3`" stroke=`"$OL`" stroke-width=`"1`" stroke-linecap=`"round`" opacity=`".6`"/></g>"+
  (F $u $up)+"<path d=`"M$(50+$dx) 132 q7 0 11 5 M$(50.5+$dx) 142 q7 0 11 5 M$(53+$dx) 152 q6 0 9 4`" stroke=`"$st`" stroke-width=`"2.8`" stroke-linecap=`"round`" fill=`"none`"/></g>"
}

# Хвост: 4 звена-«капсулы», вложены друг в друга (каждое вращается вокруг стыка с предыдущим, углы складываются — волна).
# Порядок внутри звена: обводка, следующее звено, заливка: заливка родителя закрывает обводку ребёнка на стыке.
function TS($cls,$a,$ox,$oy,$i){ "<g class=`"ts $cls`" style=`"--a:$($a)deg;--i:$i;transform-origin:$($ox)px $($oy)px`">" }
function Cap($x0,$y0,$x1,$y1,$w,$c){ "<path d=`"M$x0 $y0 L$x1 $y1`" stroke=`"$c`" stroke-width=`"$w`" stroke-linecap=`"round`"/>" }
function Ring($x,$y,$h){ "<path d=`"M$x $($y-$h) q-1.5 $h 0 $(2*$h)`" stroke=`"$CP`" stroke-width=`"3.4`" fill=`"none`"/>" }
$sTail = (TS 'stail' 3 57 118 0)+(Cap 59 117.5 43 118 15 $OL)+
  (TS 't2' 6 44 118 1)+(Cap 44 118 30 119 14 $OL)+
   (TS 't3' 9 31 119.5 2)+(Cap 31 119.5 17 120 13 $OL)+
    (TS 't4' 13 18 120.5 3)+(Cap 18 120.5 6 120 12 $OL)+(Cap 18 120.5 6 120 8 $CB)+(Cap 10 120.2 6 120 8 $CD)+'</g>'+
   (Cap 31 119.5 17 120 9 $CB)+(Ring 26 119.7 4.3)+(Ring 20 119.9 4.2)+'</g>'+
  (Cap 44 118 30 119 10 $CB)+(Ring 39 118.4 4.8)+(Ring 33 118.8 4.6)+'</g>'+
 (Cap 59 117.5 43 118 11 $CB)+(Ring 52 117.7 5.3)+(Ring 46 117.9 5.1)+'</g>'

$bd='M56 114 C70 106 90 108 104 108 C120 108 134 102 146 102 C158 102 165 110 165 122 C165 136 158 146 148 150 C134 154 118 150 104 149 C90 148 76 152 62 150 C50 148 44 138 45 128 C46 120 50 116 56 114 Z'
$sBody = '<g class="sbody">'+(O $bd)+(F $bd $CB)+
 (F 'M150 108 C160 111 164 123 162 135 C160 143 155 147 149 149 C146 138 147 122 150 108 Z' $CW)+
 (F 'M104 147 C116 149 130 151 142 149 C130 143 116 143 104 147 Z' '#e6e0ea')+
 '<path d="M74 109.5 q3 6 0 12 M87 108.5 q3 7 0 13 M100 108.2 q3 7 0 13 M113 107.8 q3 7 0 12.5 M126 105.5 q3 6 0 11 M138 103.5 q2.5 5 0 9" stroke="'+$CP+'" stroke-width="4" stroke-linecap="round" fill="none"/>'+
 '<path d="M52 122 q7 1 10 7 M48 131 q7 0 10 6" stroke="'+$CP+'" stroke-width="3" stroke-linecap="round" fill="none"/>'+
 '</g>'

$earF='M155 89 Q156 77 159 70 Q165 77 169 84 Z'
$neck='M147 100 C144 106 144 114 148 120 L162 121 L164 104 Z'
$head='M150 101 C148 88 156 80 166 80 C176 80 182 85 184 91 C188 93 190 97 189 100.5 C188 103.5 185 105.5 181 106.5 C178 110.5 172 113 166 113 C162 113.5 158 113 155 111 L151 112 L152 108 C151 106 150 104 150 101 Z'
$earN='M161 85 Q166 73 171 67 Q175 76 178 85 Z'
$sHead = '<g class="shead"><g transform="translate(156 110) scale(1.3) translate(-156 -110)">'+(O $earF)+(O $neck)+(O $head)+(O $earN)+
 (F $earF $CF)+(F $neck $CB)+(F $head $CB)+(F $earN $CB)+
 (F 'M164.5 83 Q168 75 171 71 Q173 77 175 83 Z' '#f0a9c4')+
 '<path d="M168 76 l1.5 5 M171 75 l0.5 5" stroke="'+$CW+'" stroke-width="1.1" stroke-linecap="round"/>'+
 (F 'M184 92 C188 94 190 98 189 101 C188 104 185 106 181 107 C178 111 172 113 167 112.5 C171 108 175 104 177.5 99.5 C179.5 96 181.5 93.5 184 92 Z' $CW)+
 '<path d="M160 84 q2.5 -3 5.5 -1.5 M166.5 82 q2.5 -2.5 5 -0.5 M157 96 l6 1.5 M157 101 l6 0" stroke="'+$CP+'" stroke-width="2.4" stroke-linecap="round" fill="none"/>'+
 '<ellipse cx="174.5" cy="102" rx="4" ry="2.6" fill="#f0a9c4" opacity=".6"/>'+
 '<g class="seye"><path d="M173.2 93 C174.2 89.8 178 88.6 180.8 90.8 C180.4 94 176.2 95.6 173.2 93 Z" fill="#3a3150" stroke="#2a2236" stroke-width="1"/><ellipse cx="177.6" cy="92.3" rx="1" ry="2.3" fill="#15111c"/><circle cx="178.6" cy="91.2" r=".8" fill="#fff"/></g>'+
 '<path class="shappy" d="M173.5 93 q3.5 -3 7 0" stroke="#2a2236" stroke-width="1.8" fill="none" stroke-linecap="round"/>'+
 '<path d="M186.5 98 q2 -0.5 2.5 1.5 q-1.5 1.5 -3 0 z" fill="#e88aa8"/>'+
 '<path d="M187.5 101 q-1 2.5 -4 2" stroke="#6a5a78" stroke-width="1.1" fill="none" stroke-linecap="round"/>'+
 '<path d="M183 101 l13 -3 M183 103 l13 1.5" stroke="#f4eef7" stroke-width=".8" stroke-linecap="round" opacity=".9"/>'+
 '</g></g>'

$walk = '<g class="walk">'+$sTail+
 (Hind 10 'far' $CF $CFL $CFL $CD)+(Fore -7 'far' $CF $CFL $CFL $CD)+(Hind 0 'near' $CB $CB $CW $CP)+(Fore 0 'near' $CB $CB $CW $CP)+
 $sBody+$sHead+
 '</g>'

$t=$t.Substring(0,$i)+$walk+$t.Substring($j)
[IO.File]::WriteAllText($p,$t,(New-Object Text.UTF8Encoding $false))
"ok len=$($walk.Length)"
