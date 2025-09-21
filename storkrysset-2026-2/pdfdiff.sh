#/bin/sh
# 1 = pdf
# 2 = pdf

# DIFFERENT SIZES COMPARISON (TRIM FIRST)
convert $1 -trim +repage tmp-removemelater-a.gif
convert $2 -trim +repage tmp-removemelater-b.gif
compare -verbose -debug coder tmp-removemelater-a.gif tmp-removemelater-b.gif -compose src x:
  # SEE SCRIPT
./flicker_cmp tmp-removemelater-a.gif tmp-removemelater-b.gif

rm -f tmp-removemelater-a.gif
rm -f tmp-removemelater-b.gif

exit 0

# COMPARE AND AUTO DISPLAY (IMAGES OF SAME SIZE)
compare pdf-file pdf-file x:
# compare pdf-file pdf-file -compose option x:

# diffpdf pdf-file pdf-file
exit
