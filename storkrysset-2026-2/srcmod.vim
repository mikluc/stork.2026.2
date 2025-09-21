" Created: 2018/10/23 @ 09:43:13 
" Last Modified: 2018/10/23 @ 09:44:21
" Author: M. Lucazin
" Purpose: put (src) in place
" Exec: :so scrmod.vim
"
sil!%s/\( (.*\)\( : {\)\(.*]\)/\2\3\1/g
:finish
