# Собирает about/index.html из tools/about.tpl: котик и облака берутся из приложения (index.html),
# чтобы на сайте они всегда были такими же. Запуск из корня проекта: perl tools/build-about.pl
use strict; use warnings; local $/;
sub rd { open my $f,'<:raw',$_[0] or die "$_[0]: $!"; my $s=<$f>; $s =~ s/\r\n/\n/g; $s }
my $app=rd('index.html'); my $t=rd('tools/about.tpl');
my ($cat)=$app=~m{(<svg viewBox="0 0 200 200".*?</svg>)}s or die 'cat';
$cat=~s{<g class="walk".*?(?=<g class="hwrap">)}{}s or die 'walk';   # идущий котик на сайте не нужен
$cat=~s{<g class="bubble">.*?</g>}{}s; $cat=~s{<text class="note.*?</text>}{}sg;
$cat=~s{<svg }{<svg aria-hidden="true" };
my ($back)=$app=~m{<div class="ground" aria-hidden="true">(<svg.*?</svg>)}s or die 'back';
my ($front)=$app=~m{<div class="ground gfront" aria-hidden="true">(<svg.*?</svg>)}s or die 'front';
$t=~s/\@\@CAT\@\@/$cat/; $t=~s/\@\@BACK\@\@/$back/; $t=~s/\@\@FRONT\@\@/$front/;
open my $o,'>:raw','about/index.html' or die; print $o $t; close $o; print length($t)," bytes\n";
