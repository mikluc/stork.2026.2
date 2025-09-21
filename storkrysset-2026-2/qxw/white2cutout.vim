" vim: set ai ft=vim foldmethod=marker:
" Last Modified: 2015/05/07 @ 11:22:40

" cut out (whites to cut out), id est
" SQ 0 0 0 0 0 > SQ 0 0 0 0 8
sil!%s/\(^SQ\s\d\+\s\d\+.*\)0\(\s\s$\)/\18\2/g
"{{{2 write file
echo 'write tmp.tex'
sil!write tmp.qxw
"{{{1  undo changes in .qxw file
echo 'undo changes in .qxw file'
sil! execute "normal! u"
"{{{1  view .tex file
echo 'view tmp'
sil! new tmp.qxw
sil! :!qxw tmp.qxw
" finish
finish
