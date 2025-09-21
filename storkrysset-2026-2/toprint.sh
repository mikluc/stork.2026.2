#!/bin/sh
make split
convert -density 300 main-left.pdf -gamma 2 -monochrome tmp-left.pdf
xpdf tmp-left.pdf
convert -density 300 main-right.pdf -gamma 2 -monochrome tmp-right.pdf
xpdf tmp-right.pdf
exit
