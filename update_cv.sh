#!/bin/bash
echo "pulling latest code from github"
git pull
echo  "Generate LaTeX file"
quarto render regenerate_cv.qmd
echo "Compile pdf with XeTeX"
xelatex CV_Nicole_regenerated.tex
echo "commit to Github"
git add CV_Nicole_regenerated.pdf
git commit -m "updated pdf"
git push
