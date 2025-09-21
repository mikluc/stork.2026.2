#!/bin/bash
# Created: 2018/10/09 @ 11:49:02
# Last Modified: 2018/10/09 @ 13:21:19
# M. Lucazin

# PURPOSE
# Comparing pdf files.
# Due to an error after insalling inkscape (2018-10-08) -
# imagemagick no longer finds ghostscript.

# USAGE
# $./compare.sh file-i.pdf file-ii.pdf


gs -dNOPAUSE -dBATCH -sDEVICE=pngalpha -r100 -sOutputFile=tmpoutone.png $1
gs -dNOPAUSE -dBATCH -sDEVICE=pngalpha -r100 -sOutputFile=tmpouttwo.png $2
compare tmpoutone.png tmpouttwo.png x:
rm -f tmpoutone.png tmpouttwo.png

# TODO
# use pdftoppm or pdftocairo, see resp. manpages

exit
