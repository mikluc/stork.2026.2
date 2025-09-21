" Created: 2020/05/07 @ 11:01:07 
" Last Modified: 2022/02/23 @ 12:29:59
" make verso + recto of crossword
" read main.tex
"sil!r main.tex
" left:
" showgrid false
%s/\\showgrid.*$/%&/g
" delete all lines (18, to (36,
%s/(37,/(38,/g
%s/(36,/(37,/g
%s/(35,/(36,/g
%s/(34,/(35,/g
%s/(33,/(34,/g
%s/(32,/(33,/g
%s/(31,/(32,/g
%s/(30,/(31,/g
%s/(29,/(30,/g
%s/(28,/(29,/g
%s/(27,/(28,/g
%s/(26,/(27,/g
%s/(25,/(26,/g
%s/(24,/(25,/g
%s/(23,/(24,/g
%s/(22,/(23,/g
%s/(21,/(22,/g
%s/(20,/(21,/g
%s/(19,/(20,/g
" todo increase hsize
" remove empty lines
"sil!g/^$/d
" save facit
" w tmp-left
" solutionfalse true
"%s/^%.*\\solutionfalse.*$/\\solutionfalse/g
" save facit
" save file as tmp-left.tex
"w! tmp-left.tex
"
" undo
" right:
" comment all lines (0, to (17,
" save file as tmp-right.tex
