" Last Modified: 2014/11/19 @ 01:04:13
" make verso + recto of crossword
" read main.tex
sil!r main.tex
" right:
" comment all lines (0, to (18,
%s/^.*VÄNSTER.*$//g
%s/^[^(]*(0,.*$//g
%s/^[^(]*(1,.*$//g
%s/^[^(]*(2,.*$//g
%s/^[^(]*(3,.*$//g
%s/^[^(]*(4,.*$//g
%s/^[^(]*(5,.*$//g
%s/^[^(]*(6,.*$//g
%s/^[^(]*(7,.*$//g
%s/^[^(]*(8,.*$//g
%s/^[^(]*(9,.*$//g
%s/^[^(]*(10,.*$//g
%s/^[^(]*(11,.*$//g
%s/^[^(]*(12,.*$//g
%s/^[^(]*(13,.*$//g
%s/^[^(]*(14,.*$//g
%s/^[^(]*(15,.*$//g
%s/^[^(]*(16,.*$//g
%s/^[^(]*(17,.*$//g
%s/^[^(]*(18,.*$//g
" remove special
%s/^[^(]*(15.5,.*$//g
" remove empty lines
sil!g/^$/d
" save file as tmp-left.tex
w! xtmp-right.tex
