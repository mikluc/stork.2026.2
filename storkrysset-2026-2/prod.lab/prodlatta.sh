#!/bin/sh
# Created: 2015/10/17 @ 23:02:53
# Last Modified: 2015/10/19 @ 00:45:15
# Author: Mikael Lucazin
# TODOS {{{1 
# search 'todo'
# USAGE {{{1 
# USAGE: todo scriptname [-k|-karin] [-hj] [-o value]
# USAGE: todo scriptname [-h|-help]
#
# OPTIONS:
#
# -k|-karin todo description
#
# -hj       todo description
#
###
#
# NAME: todo scriptname
# 
# PURPOSE: Lätta krysset for Karin and hjkryss.prod@egmont.se
# 
# DESCRIPTION: todo
# 
# OPTIONS: 
# 
# -k|-karin ...
# todo
# 
# -hj ...
# todo
# 
# CAVEAT: No guarantee that this script will work on all platforms. Use At Your Own Risk. 

Usage() { # {{{1 
  echo `basename $0`: ERROR: $* 1>&2
  echo Usage: `basename $0` '[-k|-karin] [-hj] [-o value]' 1>&2
  exit 1
}

# SILENT EXEC {{{1 
# redirect stdout(1) and stderr(2) to null:
exec 1>/dev/null 2>/dev/null
# logfile style
##exec 1>/path/to/logfile 2>&1

# SET DEFAULT VALUES {{{1 
timestamp=$(date +%y%m%d@%H%M%S)
project=latta-krysset-5 # todo set projectname here!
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

# ARGUMENTS {{{1 
while : 
do
  case "$1" in
    -h|--help|--doc*) Usage ;; # {{{2
    -k|-karin) # {{{2 
      echo "processing -karin"
      # KARIN FACIT OFF {{{3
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
      # KARIN FACIT ON {{{3 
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
      ;;
    -hj) # {{{2 
      echo "processing -hj"
      # HJ FACIT OFF {{{3
      perl -p -i -e 's/^%\\graymodefalse/\\graymodefalse/g' $texinputfile # graymode off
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
      # HJ FACIT ON {{{3 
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
      ;;
    -o) shift; o="$1" # {{{2 this is an argument with value, just for knowledge
      echo $o
      ;;
    --)shift; break;; # {{{2
    -*) Usage "bad argument $1";; # {{{2
    *) break;; # {{{2
  esac
  shift
done


# CLEAN {{{1 
#rm -f main.dvi main.ps main.eps main.log # no need

# COMPARE {{{1 
#compare $hjfacit.pdf $karinfacit.pdf x: # todo as an argument
#compare $hj.pdf $karin.pdf x: # todo as an argument

#compare $hj.pdf $hjfacit.pdf x: # todo
#compare $karin.pdf $karinfacit.pdf x: # todo

# MOVE TO PROJECT DIRECTORY {{{1 
cp $project-$timestamp* $projectdir
# clean up todo verify cp first
rm -f $project-$timestamp*

# END OF SCRIPT {{{1 
# MESSAGE {{{1 
echo end

exit 0

#  MODELINE {{{1 
# vim: set ft=sh foldmethod=marker: 
# eof
