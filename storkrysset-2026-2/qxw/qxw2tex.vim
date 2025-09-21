" vim: set ai ft=vim foldmethod=marker:
" Last Modified: 2021/12/10 @ 12:53:20
" todo:
" geometry hsize etc
" arrow macros ie arrowsn, arrowwe etc
" remove sep-pages
"
" todo make DATE work - do better strftime or r!date ...
" todo folds in .tex-file
" todo cleaner crossword head and foot
" todo clean up this file, really good
" todo g/^$/d at last

"{{{1 clean tmp file

echo 'clean up tmp-files'
sil! !rm -f tmp.tex
sil! !rm -f tmp-facit.rows
sil! !rm -f tmp-facit.cols
sil! !rm -f tmp-joined.tex
"sil! !touch tmp.tex
"sil! !touch tmp-facit.rows
"sil! !touch tmp-facit.cols
"sil! !touch tmp-joined.tex

"{{{1 fetch number of rows, put in register a
" clear register a
sil! execute "normal! qaq"
" delete all but information on rows
%s/^GP\s\d\+\s\d\+\s\(\d\+\).*/\1/
" put number of rows - 1 in register A, for use later
2g/.*/y a | let y = @a - 1

u

" clear register b
sil! execute "normal! qbq"
" delete all but information on rows
%s/^GP\s\d\+\s\(\d\+\)\s\d\+.*/\1/
" put number of rows - 1 in register A, for use later
2g/.*/y b | let z = @b - 1

"{{{1 clean .qxw file
" delete unwanted strings, i. e.
" remove qxw ttl aut glp tm tmsg dfn + dsf daf sqlp sqct
echo 'remove all but SQ and SQSP'
sil!g!/^SQ\s\|^SQSP\s/d
" keep gulingar by removing white
echo 'remove ffffff'
sil!g/ffffff/d

"begintmp
"sil!%s/^SQ\s\(\d\+\)\s\(\d\+\).*1\s\s$/%\\solution(\1,\2){cutout} % cut out/g
"sil!%s/^SQ\s\(\d\+\)\s\(\d\+\).*\(\a\)$/\\solution(\1,\2){\3}/g
"sil!%s/^SQ\s\(\d\+\)\s\(\d\+\).*0\s\s$/\\solution(\1,\2){X} % todo 123fix/g
"sil!%s/^SQ\s\(\d\+\)\s\(\d\+\).*8\s\s$/\\clue(\1,\2){}{putbackslashherecreby\.3 todo} % todo/g
"sil!%s/^SQSP\s\(\d\+\)\s\(\d\+\).*$/\\guling(\1,\2){}/g
"finish
"endtmp

"{{{1 cut outs, solutions, clues, gulingar at top

"{{{2 cutouts
" cut out (blacks to cut out), id est
" SQ 0 0 0 0 1 > %\solution(x,y){ } % cut out
echo '%\solution(x,y({cutout} % cut out'
sil!%s/^SQ\s\(\d\+\)\s\(\d\+\).*1\s\s$/%\\solution(\1,\2){cutout} % cut out/g

" {{{2 solution
" \solution
" SQ # # # # # A > \solution(x,y){z} " todo tolower
echo '\solution(x,y){alpha}'
sil!%s/^SQ\s\(\d\+\)\s\(\d\+\).*\(\a\)$/\\solution(\1,\2){\3}/g

" fix åäö, i.e. 123 in qxw, todo better
echo '\solution(x,y){X} % todo 123fix'
"sil!%s/^SQ\s\(\d\+\)\s\(\d\+\).*0\s\s$/\\solution(\1,\2){\.} % todo 123fix/g
sil!%s/^SQ\s\(\d\+\)\s\(\d\+\).*0\s\s$/\\solution(\1,\2){X} % todo 123fix/g

" {{{2  clues
" SQ # # # # 8 > \clue(x,y){}{z}
echo '\clue(x,y){}{creby.3 todo} % todo'
sil!%s/^SQ\s\(\d\+\)\s\(\d\+\).*8\s\s$/\\clue(\1,\2){}{putbackslashherecreby\.3 todo} % todo/g

" {{{2 gulingar
" SQSP ... > \guling(x,y){}
echo '\guling(x,y){}'
sil!%s/^SQSP\s\(\d\+\)\s\(\d\+\).*$/\\guling(\1,\2){}/g

" guling to top + fold
echo 'move all guling to top of file'
normal! gg
/guling
normal! V
?guling
sil!normal! dggP
nohls

"{{{2 write file
echo 'write tmp.tex'
sil!write tmp.tex

"{{{1  undo changes in .qxw file
echo 'undo changes in .qxw file'
sil! execute "normal! u"

"{{{1  view .tex file
echo 'view tmp.tex'
sil! new tmp.tex
"to top and fold
normal! ggzx
echo 'save and exit'
sil!x

"{{{1 facit
"{{{2 facit rows
echo 'create tmp-facit.rows; read tmp.tex; parse'
sil!new tmp-facit.rows
sil!r tmp.tex

sil!g/guling/d
sil!g!/(/d
normal! ggVG
"sort rows: y
sort n /^.*(.*,/
execute "normal! \<Esc>"
normal! gg
" todo why
sil!%s/ % todo 123fix//g

" strip out facit chars
sil!%s/^\\solution.*{\(.*\)}$/\1/g
" join facit lines with previous line
sil!g/^.$/-join!
" remove single chars
"%s/\(cut out\|todo\|123fix\).$/todo/g
echo 'save and exit'
sil!x

"{{{2 facit columns
echo 'create tmp-facit.cols; read tmp.tex; parse'
sil!new tmp-facit.cols
sil!r tmp.tex

sil!g/guling/d
sil!g!/(/d
normal! ggVG
"sort columns: (x,
sort n /^.*(/
execute "normal! \<Esc>"
normal! gg
" todo why
sil!%s/ % todo 123fix//g

" strip out facit chars
sil!%s/^\\solution.*{\(.*\)}$/\1/g
" join facit lines with previous line
sil!g/^.$/-join!
" remove single chars
"%s/\(cut out\|todo\|123fix\).$/todo/g
" space after todo
"%s/\(cut out\|todo\|123fix\)\(.\)/\1 \2/g
" mark col-facit
sil!%s/\u\+$/PUTCOLLAST&/g
echo 'save and exit'
sil!x

" {{{1 join facit rows and cols
echo 'new tmp-joined.tex; read 3 files'
sil!new tmp-joined.tex
sil!r tmp.tex
sil!r tmp-facit.rows
sil!r tmp-facit.cols

"{{{1 puzzle facit words together at their proper places
" trailing spaces
sil!%s/\s\+$//g
"todo.  cut out.  123fix.
sil!%s/\(% todo\|% cut out\|% todo 123fix\).$/\1/g
" remove single facit char, todo better
sil!%s/\(% todo\|% cut out\|% 123fix\)\(.*\)$/\1 \2/g
sil!%s/\(% todo\)\s\+\(123fix\)\(.*\)$/\1 \2 \3/g
"sort uniq
%sort u
"%sort n /.*(/
"%sort n /.*(\d\+,/
" join equal
sil!g/^\(.*(\d\+,\d\+)\).*\n\1/join
" again
sil!g/^\(.*(\d\+,\d\+)\).*\n\1/join
" again, no need really
echo 'third time joining, no need for this? ...'
g/^\(.*(\d\+,\d\+)\).*\n\1/join

echo 'split and remove'
" if joined lines then mark
sil!%s/^\(.*(\d\+,\d\+)\).*\1/one&/g
" surround facit: <facit>
sil!%s/\u\{2,}/<\0>/g
" remove stuff before first < if two <
sil!%s/^.*[^<]\(<.*<\)/\1/g
" put ^<facit> last
sil!%s/^\(<[^>]*>\)\(.*\)/check\2\1/g
" remove check\s
sil!%s/^check\s//g
" <facit><facit> to facit; facit
sil!%s/></; /g
sil!%s/<\(.*\);\(.*\)>/\1;\2/g

sil!%s/^.*todo \\/\\\1/g
sil!%s/^.*cut out %\\/%\\\1/g
sil!%s/<//g
sil!%s/>//g
sil!%s/putbackslashhere/\\/g
echo 'to lowercase'
sil!normal! ggVGu
echo 'remove empty lines'
sil!g/^$/d

" put todo after cut out facit
sil!%s/\(cut out\)\s\(\a\+\)/\1 todo \2/g

" putcollast
sil!%s/\(putcollast\a\+\);\s\(\a\+\)/\2; \1/g
sil!%s/putcollast//g

"{{{1 change origo to bottom left, use register a
echo 'shifting origo'
" nremovethislater should be equal to tot rows of puzzle -1
" todo better. use .qxw GP 0 18 21 1 0 0: 21-1=20
"let y = 21 - 1
" see above let y
"let y = @A -1
%s/,\zs\d\+\ze/\=submatch(0) - y.'removemelater'/g
" remove -
%s/-\(\d\+\)removemelater/\1/g
" remove removemelater
%s/removemelater//g

"{{{1 sort
"up
normal! gg

"sort by row, nota bene! column first
echo 'sorting by row'
%sort n /.*(/
%sort n /.*(\d\+,/

echo 'guling up, twice to make them sorted'
g/guling/m0
g/guling/m0

" todo sort row 0 at bottom etc

"{{{1 todo folds
"
"{{{1 read head
execute "normal! ggO\<Esc>"
r head.tex

" set crossword grid geometry
"let x = @b
"let y = @a
"%s/placeholder.xword.x/\=x.'removemelater-join'/
"%s/placeholder.xword.y/\=y.'removemelater-join'/
"sil!g/removemelater-join/-join!
"sil!%s/removemelater-join//g
"" set variables, and increment them for TEX geometry
"let x = @b * 10 + 20
"let y = @a * 10 + 20
"%s/hsize = \zs.*\ze/\=x . 'mm % todo !nb! you might need to change this'/
"%s/vsize = \zs.*\ze/\=y . 'mm % todo !nb! you might need to change this'/
"sil!g/removemelater0mm/-join!
"%s/removemelater//g
normal! gg
"r!date
"echo strftime("%c")

"{{{1 read foot
normal! G
r foot.tex
"{{{2 set frame
"let x = @b
"let y = @a
"%s/placeholder.psframe.x/\=x.'removemelater-join'/
"%s/placeholder.psframe.y/\=y.'removemelater-join'/
"sil!g/removemelater-join/-join!
"%s/removemelater-join//g
"{{{2 set id text
"let y = @a
"%s/placeholder.id/\=y.'removemelater-join'/
"sil!g/removemelater-join/-join!
"%s/removemelater-join//g

"{{{1 clean up file, save and exit
"no empty lines
g/^$/d

" save
echo 'save'
sil!x

"{{{1 clean up directory; name tex-file and open it
echo 'remove tmp-files; create tmp.tex'
sil! !rm -f tmp.tex
sil! !rm -f tmp-facit.rows
sil! !rm -f tmp-facit.cols
sil! !cp tmp-joined.tex main.tex
sil! !rm -f tmp-joined.tex

echo 'view result'
sil! new main.tex
" insert filename and time of creation
%s/inputfilenamehere/main.tex/
%s/inputdatetimehere/\=strftime("%Y\/%m\/%d @ %T")/
:w

" finish
echo 'finished'
echo 'number of cols in grid:'@b
echo 'number of rows in grid:'@a
!echo 'COPY main.tex TO WORKING DIRECTORY'
"close file main.tex
sil!quit
"close file .qxw
sil!quit
finish
