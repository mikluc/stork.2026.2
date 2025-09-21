# Created: 2015/10/19 @ 14:12:36
# Last Modified: 2024/01/07 @ 16:52:56
# Author: Mikael Lucazin

ts := $(shell date +%y%m%d@%H%M%S)#timestamp
project = storkrysset-yyyy-nn# TODO set projectname here!
facit = facit
texsrc = main
texinputfile = $(project)-$(ts).tex
projectdir = $(project)-$(ts)
proof = proof
karin = w
hj = h
clues = $(project)-$(ts)-clues.tex

# ------------------------------------------------------------------------
# from older versions, see projects makefiles before 2015/10/19 @ 14:10:24
# TODO, update
suffix = $(shell date +%y%m%d@%H%M%S)
projectname = latta-krysset-5
file=projectname-$(suffix).pdf
filefacit=projectname-facit-$(suffix).pdf
filei=projectname-vanster-$(suffix).pdf
fileii=projectname-hoger-$(suffix).pdf
fileifacit=projectname-vanster-facit-$(suffix).pdf
fileiifacit=projectname-hoger-facit-$(suffix).pdf
# ------------------------------------------------------------------------
#
clues: texts
	./getclues $(texinputfile) $(clues)

dvi:
	luatex --output-format=dvi main.tex

ps: dvi
	dvips -t unknown -Ppdf main.dvi

pdf: ps
	ps2pdf -dPDFSETTINGS=/prepress main.ps

pdfscreen: ps
	ps2pdf -dPDFSETTINGS=/screen main.ps

viewpdf: pdf
	#xpdf -z 140 main.pdf
	zathura main.pdf

pdfx: ps
	gs -dPDFX \
	-dBATCH \
	-dNOPAUSE \
	-dNOOUTERSAVE \
	-sDEVICE=pdfwrite \
	-sOutputFile=main.pdf \
	-sProcessColorModel=DeviceCMYK \
	-sColorConversionStrategy=CMYK \
	-sColorconversionStrategyForImages=CMYK \
	-dPDFSETTINGS=/prepress \
	-dPDFXSetBleedBoxToMediaBox=false \
	mainPDFX_def.ps \
	-c '.setpdfwrite << /NeverEmbed [ ] >> setdistillerparams' \
	-f main.ps
	zathura main.pdf

tightscreen: pdfscreen
	pdftops -eps main.pdf tmp.eps
	epstool --copy --bbox tmp.eps main.eps
	epstopdf main.eps

tight: pdf
	pdftops -eps main.pdf tmp.eps
	epstool --copy --bbox tmp.eps main.eps
	epstopdf main.eps

viewtight: tight
	xpdf -z 140 main.pdf

gray: tight
	pdftops -level1 main.pdf main.ps
	ps2pdf -dPDFSETTINGS=/prepress main.ps

viewgray: gray
	xpdf -z 140 main.pdf

draft: tight
	cp main.pdf $(file)
	xpdf -z 140 $(file)

draftfacit: tight
	cp main.pdf $(filefacit)
	xpdf -z 140 $(filefacit)

split:
	split.sh

viewsplit:
	split.sh
	xpdf -z 140  main-left.pdf
	xpdf -z 140  main-right.pdf

splitdraft: split
	cp main-left.pdf $(filei)
	xpdf -z 140 $(filei)
	cp main-right.pdf $(fileii)
	xpdf -z 140 $(fileii)

splitdraftfacit: split
	cp main-left.pdf $(fileifacit)
	xpdf -z 140 $(fileifacit)
	cp main-right.pdf $(fileiifacit)
	xpdf -z 140 $(fileiifacit)

texts:
	cp $(texsrc).tex $(texinputfile)

projectdir:
	mkdir $(projectdir)

graymodeon:
	perl -p -i -e 's/^\\graymodefalse/%\\graymodefalse/g' main.tex # graymode off

graymodeon.f:
	perl -p -i -e 's/^\\graymodefalse/%\\graymodefalse/g' $(texinputfile) # graymode on

graymodeoff:
	perl -p -i -e 's/^%\\graymodefalse/\\graymodefalse/g' main.tex # graymode off

graymodeoff.k graymodeoff.h:
	perl -p -i -e 's/^%\\graymodefalse/\\graymodefalse/g' $(texinputfile) # graymode off

foxon:
	perl -p -i -e 's/^%\\foxtrue/\\foxtrue/g' $(texinputfile) # fox on

foxoff:
	perl -p -i -e 's/^\\foxtrue/%\\foxtrue/g' $(texinputfile) # fox off

whiteliston:
	perl -p -i -e 's/^%\\whitelisttrue/\\whitelisttrue/g' main.tex # whitelist on

whiteliston.f whiteliston.k:
	perl -p -i -e 's/^%\\whitelisttrue/\\whitelisttrue/g' $(texinputfile) # whitelist on

whitelistoff:
	perl -p -i -e 's/^\\whitelisttrue/%\\whitelisttrue/g' main.tex # whitelist off

whitelistoff.h:
	perl -p -i -e 's/^\\whitelisttrue/%\\whitelisttrue/g' $(texinputfile) # whitelist off

facitoff:
	perl -p -i -e 's/^%\\solutionfalse/\\solutionfalse/g' main.tex # facit off

facitoff.f facitoff.k facitoff.h:
	perl -p -i -e 's/^%\\solutionfalse/\\solutionfalse/g' $(texinputfile) # facit off

faciton:
	perl -p -i -e 's/^\\solutionfalse/%\\solutionfalse/g' main.tex # facit on

faciton.k faciton.h:
	perl -p -i -e 's/^\\solutionfalse/%\\solutionfalse/g' $(texinputfile) # facit on

rules.k: foxoff graymodeoff.k whiteliston.k facitoff.k

rules.kf: foxoff faciton.k

rules.h: foxoff graymodeoff.h whitelistoff.h facitoff.h

rules.hf: foxoff faciton.h

rules.fox: foxon whiteliston.f graymodeon.f facitoff.f

job.k: jobname = $(project)-$(ts)-$(karin)
job.k: pdf.k

job.kf: jobname = $(project)-$(ts)-$(facit)-$(karin)
job.kf: pdf.kf

job.h: jobname = $(project)-$(ts)-$(hj)
job.h: pdf.h

job.hf: jobname = $(project)-$(ts)-$(facit)-$(hj)
job.hf: pdf.hf

job.fox: jobname = $(project)-$(ts)-$(proof)
job.fox: pdf.fox

pdf.fox pdf.k pdf.kf pdf.h pdf.hf:
	luatex --output-format=dvi --jobname=$(jobname) $(texinputfile) # dvi
	dvips -t unknown -Ppdf $(jobname).dvi # ps
	#ps2pdf -dPDFSETTINGS=/prepress $(jobname).ps # pdf
	#pdftops -eps $(jobname).pdf tmp.eps # eps
	#epstool --copy --bbox tmp.eps $(jobname).eps # trim
	#epstopdf $(jobname).eps # pdf
	#xpdf $(jobname).pdf # view
	#rm -f $(jobname).dvi $(jobname).ps $(jobname).eps $(jobname).log tmp.eps# clean
	# NYA LEVERANSKRAV, SE MAIL 2021-11-17
	sed -i 's/Title.*)/Title ($(jobname))/' mainPDFX_def.ps # correct pdf title
	gs -dPDFX \
	-dBATCH \
	-dNOPAUSE \
	-dNOOUTERSAVE \
	-sDEVICE=pdfwrite \
	-sOutputFile=$(jobname).pdf \
	-sProcessColorModel=DeviceCMYK \
	-sColorConversionStrategy=CMYK \
	-sColorconversionStrategyForImages=CMYK \
	-dPDFSETTINGS=/prepress \
	-dPDFXSetBleedBoxToMediaBox=false \
	mainPDFX_def.ps \
	-c '.setpdfwrite << /NeverEmbed [ ] >> setdistillerparams' \
	-f $(jobname).ps
	rm -f $(jobname).dvi $(jobname).ps $(jobname).eps $(jobname).log tmp.eps# clean

todir:
	cp $(project)-$(ts)-* $(projectdir)
	cp $(texinputfile) $(projectdir)

.PHONY: clean cleanprod
cleanprod:
	rm -f $(project)-$(ts)-*
	rm -f $(texinputfile)

prodfox: rules.fox job.fox

prodkarin: rules.k job.k rules.kf job.kf

prodhj: rules.h job.h rules.hf job.hf

proof: texts clues prodfox

prod: texts clues projectdir prodkarin prodhj todir cleanprod

prodall: texts clues projectdir prodfox prodkarin prodhj todir cleanprod

clean:
	rm -f main.aux
	rm -f main.dvi
	rm -f main.log
	rm -f main.pdf
	rm -f main.ps
	rm -f main.eps
	rm -f main-left.pdf
	rm -f main-right.pdf
	rm -f tmp.eps
