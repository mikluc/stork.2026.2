#!/bin/sh
#
# DEPENDENCIES:
# left.vim
# right.vim
# main.tex
#
# left
vim -es < left.vim tmp-file
#vim xtmp-left.tex # view
luatex --output-format=dvi xtmp-left.tex
dvips -t unknown -Ppdf xtmp-left.dvi
ps2pdf -dPDFSETTINGS=/prepress xtmp-left.ps
pdftops -eps xtmp-left.pdf xtmp-left.eps
epstool --copy --bbox xtmp-left.eps xtmp-left-tight.eps
epstopdf xtmp-left-tight.eps
cp xtmp-left-tight.pdf main-left.pdf
# right
vim -es < right.vim tmp-file
#vim xtmp-right.tex # view
luatex --output-format=dvi xtmp-right.tex
dvips -t unknown -Ppdf xtmp-right.dvi
ps2pdf -dPDFSETTINGS=/prepress xtmp-right.ps
pdftops -eps xtmp-right.pdf xtmp-right.eps
epstool --copy --bbox xtmp-right.eps xtmp-right-tight.eps
epstopdf xtmp-right-tight.eps
cp xtmp-right-tight.pdf main-right.pdf
# merge
gs -dBATCH -dNOPAUSE -q -sDEVICE=pdfwrite -dCompatibilityLevel=1.4 -dPDFSETTINGS=/prepress -sOutputFile=main.pdf xtmp-left-tight.pdf xtmp-right-tight.pdf
# clean up
rm -f xtmp-*
# view
#xpdf main-left.pdf
#xpdf main-right.pdf
#xpdf main.pdf
