" keep only lines begining with \\clue
":g!/^\\clue/d
" keep only lines begining with \\clue or \\white{
:g!/^\\\(clue\|white{\)/d

":%s/\\clue(/\\singleclue{/g
":%s/\\cluewide(/\\singleclue{/g
":%s/\\cluetall(/\\singleclue{/g

" all solutions
":%s/%\(.*\)$/\\solution{\1}/g
":%s/;/}\\semisolution{/g

" remove font size stuff
:%s/\\creby.\d\+\s//g
" remove {{}, id est {\creby.3 {}in > in
:%s/{{}/{/g
" remove break
:%s/\\break//g
" remove wordbreak
:%s/\\wordbreak//g
" remove whitefont
:%s/\\whitefont//g
" remove myskip
:%s/\\myskip//g
" remove \- hyphens
:%s/\\-//g
" remove custom arrows
:%s/\\rput(\d\+,\d\+){[^}]*}//g

" singleclues
:%s/^\\\(clue\|cluetall\|cluewide\)(\d\+,\d\+){[^{]*/\\singleclue/g
:%s/^\(\\singleclue.*\)%\(.*\)$/\1\\singlesolution{\2}/g
:%s/^\\singleclue{}$//g " remove empty singleclues

" splits
:%s/^\\\(cluesplit\|cluetallsplit\|cluewidesplit\)(\d\+,\d\+){[^{]*/\\splitclue/g
:%s/^\(\\splitclue.*\)%\(.*\)$/\1\\splitsolution{\2}/g
" make 'em singleclues
:%s/^\\splitclue{\([^}]*\)}{\([^}]*\)}\s\+\\splitsolution{\([^;]*\);\([^}]*\)}/\\singleclue{\1}\\singlesolution{\3}\r\\singleclue{\2}\\singlesolution{\4}/g

" splitsplits
:%s/^\\\(cluesplitsplit\|cluetallsplitsplit\|cluewidesplitsplit\)(\d\+,\d\+){[^{]*/\\splitsplitclue/g
:%s/^\(\\splitsplitclue.*\)%\(.*\)$/\1\\splitsplitsolution{\2}/g
"\splitsplitclue{högsäte}{utveckla en tankegång}{indrivare} \splitsplitsolution{tron; blabla; kronofogde}
:%s/^\\splitsplitclue{\([^}]*\)}{\([^}]*\)}{\([^}]*\)}\s\+\\splitsplitsolution{\([^;]*\);\([^;]*\);\([^}]*\)}/\\singleclue{\1}\\singlesolution{\4}\r\\singleclue{\2}\\singlesolution{\5}\r\\singleclue{\3}\\singlesolution{\6}/g

" clueflex
:%s/^\\\(clueflex\|clueflexnoframe\)([^)]*)([^)]*){[^{]*/\\flexclue/g
:%s/^\(\\flexclue.*\)%\(.*\)$/\1\\flexsolution{\2}/g
:%s/\\flexclue/\\singleclue/g
:%s/\\flexsolution/\\singlesolution/g

" simplify
:%s/\\singleclue/\\clue/g
:%s/\\singlesolution/\\solution/g
:%s/\\splitclue/\\clue/g
:%s/\\splitsolution/\\solution/g
:%s/\\splitsplitclue/\\clue/g
:%s/\\splitsplitsolution/\\solution/g
"
" two or more spaces
:sil!%s/\s\{2,}/ /g
" remove spaces after {
:%s/{\s\+/{/g
" remove space between } and \
:%s/}\s\\/}\\/g

" todo from here
" todo splitclue, splitsolution : remove split
" todo remove empty lines
" remove empty lines
:g/^$/d
" todo clue solution > solution clue
" addify: solution : {clue [src: name of project]}
:%s/^\\clue{\([^}]*\)}\\solution{\([^}]*\)}/\2 : {\1 \[src: lucazin hj lätta#xx yyyy]}/g
:%s/^\\clue{\([^}]*\)}\s\+\\solution{\([^}]*\)}/\2 : {\1 \[src: lucazin hj lätta#xx yyyy]}/g
:%s/^\\white{\(.*\)}/\1 : {white \[src: lucazin hj lätta#xx yyyy]}/g
:write
:quit
:finish


" remove empty lines
:g/^$/d
" move non clues up
:g!/^\\clue/m0

" addify
:%s/^\\clue{\([^}]*\)}\\solution{\([^}]*\)}/\2 : {\1 \[src: lucazin hj lätta#xx yyyy]}/g

" todo from here
:write
:quit
:finish
" messages
" todo by hand
" todo remove todo(s) wait(s) done(s)
" hyphens: pre- post 
" korr
" title lucazin year customer level
execute "normal! ggO \<Esc>"
:normal! i-----------
execute "normal! ggO \<Esc>"
:normal! iSPLITS, TODOS, HYPHENS (- ), KORR, TITLE ... ETC
execute "normal! ggO \<Esc>"
:normal! iNOTA BENE, TODO BY HAND:

:write
:quit
":x
":finish
