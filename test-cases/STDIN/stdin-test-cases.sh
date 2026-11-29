#!/bin/bash
. ../common.sh

openingtasks

# - followed by a file name: only STDIN is read for -, then the file is read
cat myfile.tex| latexindent.pl - 713971.tex > stdin-dash.txt

cat myfile.tex | latexindent.pl -s -o=myfile-default 
cat myfile.tex | latexindent.pl -s -o=myfile-default -l=dontMeasure.yaml -

# -o=+name with STDIN input has its + removed, so it outputs to name.tex
cat myfile.tex| latexindent.pl -s -o=+myfile-plus -
grep "Outputting to file" indent.log > myfile-plus.txt

# issue 493
cat issue-493.tex| latexindent.pl -s -m -l latexindent.yaml -o=issue-493-mod1 -
latexindent.pl -s -l -m -o=+-mod2 issue-493.tex 
cat issue-493.tex| latexindent.pl -s -m -l issue-493a.yaml -o=issue-493-mod3 -

# -w and -wd need a file to overwrite, so they are rejected for STDIN
cat myfile.tex| latexindent.pl -s -w > stdin-overwrite.txt
cat myfile.tex| latexindent.pl -s -wd >> stdin-overwrite.txt

cat issue-528.tex| latexindent.pl -s -o=issue-528-mod1 -

# issue 662: in text mode, as on Windows (emulated here with PERLIO=:unix:crlf),
# LF input from STDIN is written to STDOUT with LF line breaks
cat issue-662.tex | PERLIO=:unix:crlf latexindent.pl - > issue-662-mod1.tex

cat 713971.tex| latexindent.pl -s -o=713971-mod1 -

# -o=++ needs an input file name, so it is ignored for STDIN (and no file called .tex is written)
cat myfile.tex | latexindent.pl -s -o=++ - -g stdin-plusplus.log
egrep 'WARN|ignoring' stdin-plusplus.log > stdin-plusplus.txt
ls -a | grep -x '\.tex' >> stdin-plusplus.txt
rm -f .tex

set +x 
wrapuptasks
