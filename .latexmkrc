# latexmk configuration
$pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error %O %S';
$pdf_mode = 1;
$clean_ext = 'bbl bcf run.xml';
$max_repeat = 5;

# Use biber when biblatex is detected
$biber = 'biber %O %B';
$bibtex = 'bibtex %O %B';
