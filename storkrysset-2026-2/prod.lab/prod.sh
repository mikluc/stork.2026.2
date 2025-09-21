#/bin/sh
# Created: 2015/10/17 @ 23:02:53
# Last Modified: 2015/10/19 @ 00:54:57
# Author: Mikael Lucazin
# Purpose: Lätta krysset for Karin and hjkryss.prod@egmont.se
# Instructions:
#   1. Fill project=name-of-project, id est latta-krysset-nr
#   2. Run silently by
#      $./prod.sh &> /dev/null
# -----------------------------------------------------------
# TODO {{{1 
# make dir with timestamp
# (b)zip it or tar.gz
# SILENT EXEC {{{1 
# redirect stdout(1) and stderr(2) to null:
exec 1>/dev/null 2>/dev/null
# logfile style
##exec 1>/path/to/logfile 2>&1

# VARIABLES {{{1 
timestamp=$(date +%y%m%d@%H%M%S)
project=latta-krysset-5
facit=facit
whiteliston=wl
whitelistoff=hj
karin=$project-$timestamp-$whiteliston
karinfacit=$project-$timestamp-$facit-$whiteliston
hj=$project-$timestamp-$whitelistoff
hjfacit=$project-$timestamp-$facit-$whitelistoff
texsrc=main
texinputfile=$project-$timestamp.tex
projectdir=$project-$timestamp

# ARCHIVE MAIN.TEX {{{1 
cp $texsrc.tex $texinputfile
# MAKE DIRECTORY
mkdir $projectdir
# KARIN FACIT OFF {{{1 
perl -p -i -e 's/^%\\graymodefalse/\\graymodefalse/g' $texinputfile # graymode off
perl -p -i -e 's/^%\\whitelisttrue/\\whitelisttrue/g' $texinputfile # whitelist on
perl -p -i -e 's/^%\\solutionfalse/\\solutionfalse/g' $texinputfile # facit off
# pdf
luatex --output-format=dvi --jobname=$karin $texinputfile
dvips -t unknown -Ppdf $karin.dvi
ps2pdf -dPDFSETTINGS=/prepress $karin.ps
# trim
pdftops -eps $karin.pdf tmp.eps
epstool --copy --bbox tmp.eps $karin.eps
epstopdf $karin.eps
# view
#xpdf $karin.pdf
# clean
rm -f $karin.dvi $karin.ps $karin.eps $karin.log

# KARIN FACIT ON {{{1 
perl -p -i -e 's/^\\solutionfalse/%\\solutionfalse/g' $texinputfile # facit on
# pdf
luatex --output-format=dvi --jobname=$karinfacit $texinputfile
dvips -t unknown -Ppdf $karinfacit.dvi
ps2pdf -dPDFSETTINGS=/prepress $karinfacit.ps
# trim
pdftops -eps $karinfacit.pdf tmp.eps
epstool --copy --bbox tmp.eps $karinfacit.eps
epstopdf $karinfacit.eps
# view
#xpdf $karinfacit.pdf
# clean
rm -f $karinfacit.dvi $karinfacit.ps $karinfacit.eps $karinfacit.log

# HJ FACIT OFF {{{1 
# perl -p -i -e 's/^%\\graymodefalse/\\graymodefalse/g' $texinputfile # graymode off # no need, see above
perl -p -i -e 's/^\\whitelisttrue/%\\whitelisttrue/g' $texinputfile # whitelist off
perl -p -i -e 's/^%\\solutionfalse/\\solutionfalse/g' $texinputfile # facit off
# pdf
luatex --output-format=dvi --jobname=$hj $texinputfile
dvips -t unknown -Ppdf $hj.dvi
ps2pdf -dPDFSETTINGS=/prepress $hj.ps
# trim
pdftops -eps $hj.pdf tmp.eps
epstool --copy --bbox tmp.eps $hj.eps
epstopdf $hj.eps
# view
#xpdf $hj.pdf
# clean
rm -f $hj.dvi $hj.ps $hj.eps $hj.log

# HJ FACIT ON {{{1 
perl -p -i -e 's/^\\solutionfalse/%\\solutionfalse/g' $texinputfile # facit on
# pdf
luatex --output-format=dvi --jobname=$hjfacit $texinputfile
dvips -t unknown -Ppdf $hjfacit.dvi
ps2pdf -dPDFSETTINGS=/prepress $hjfacit.ps
# trim
pdftops -eps $hjfacit.pdf tmp.eps
epstool --copy --bbox tmp.eps $hjfacit.eps
epstopdf $hjfacit.eps
# view
#xpdf $hjfacit.pdf
# clean
rm -f $hjfacit.dvi $hjfacit.ps $hjfacit.eps $hjfacit.log

# CLEAN {{{1 
#rm -f main.dvi main.ps main.eps main.log # no need

# COMPARE {{{1 
compare $hjfacit.pdf $karinfacit.pdf x:
compare $hj.pdf $karin.pdf x:

# MOVE TO PROJECT DIRECTORY {{{1 
cp $project-$timestamp* $projectdir
# clean up todo verify cp first
rm -f $project-$timestamp*

# END OF SCRIPT {{{1 
exit 0

#  MODELINE {{{1 
# vim: set ft=sh foldmethod=marker: 
# eof
