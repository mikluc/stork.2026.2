" Last Modified: 2014/11/19 @ 10:44:45
" make verso + recto of crossword
" read main.tex
sil!r main.tex
" left:
" delete all lines (19, to (37,
%s/^.*HÖGER.*$//g
" 19, not followed by .*frame left page
%s/^.*(19,\(.*frame left page\)\@!.*//g
"%s/^.*(19,.*$//g
%s/^.*(20,.*$//g
%s/^.*(21.*$//g
%s/^.*(22.*$//g
%s/^.*(23.*$//g
%s/^.*(24.*$//g
%s/^.*(25.*$//g
%s/^.*(26.*$//g
%s/^.*(27.*$//g
%s/^.*(28.*$//g
%s/^.*(29.*$//g
%s/^.*(30.*$//g
%s/^.*(31.*$//g
%s/^.*(32.*$//g
%s/^.*(33.*$//g
%s/^.*(34.*$//g
%s/^.*(35.*$//g
%s/^.*(36.*$//g
%s/^.*(37.*$//g
" remove empty lines
sil!g/^$/d
" save file as tmp-left.tex
w! xtmp-left.tex
"
" undo
" right:
" comment all lines (0, to (17,
" save file as tmp-right.tex
