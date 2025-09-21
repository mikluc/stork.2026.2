#!/bin/sh
latexmk -latex='luatex --output-format=dvi' -pdfps -pvc main.tex
