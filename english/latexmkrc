# latexmkrc — Shared Overleaf and local build configuration
$bibtex_use = 2;
$biber = 'biber %O %B';

$pdf_mode = 1;
$max_repeat = 7;
$pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';
$lualatex = 'lualatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';

push @generated_exts, 'bbl', 'bcf', 'blg', 'run.xml', 'synctex.gz';
$clean_ext .= ' %R.run.xml %R.bbl %R.bcf %R.blg';
