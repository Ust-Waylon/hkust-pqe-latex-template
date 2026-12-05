# Default latexmk configuration (works locally and on Overleaf)
$pdf_mode = 1;                  # Compile with pdflatex
$bibtex_use = 2;                # Run bibtex automatically when needed
$pdflatex = 'pdflatex -interaction=nonstopmode -synctex=1 %O %S';
@default_files = ('main.tex');
