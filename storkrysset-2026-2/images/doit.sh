#!/bin/sh

#122:170
eog tmp.png
convert tmp.png -trim +repage tmp-i.png
#convert tmp.png -trim +repage -geometry 70x tmp-i.png
eog tmp-i.png

aspectcrop -a 7:10 tmp-i.png tmp-ii.png
eog tmp-ii.png

convert tmp-ii.png eps3:tmp.eps
gv tmp.eps
