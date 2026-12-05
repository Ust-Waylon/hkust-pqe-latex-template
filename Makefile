TARGET := main

.PHONY: all pdf clean distclean

all: pdf

pdf:
	@if command -v latexmk >/dev/null 2>&1; then \
		latexmk -pdf $(TARGET).tex; \
	else \
		pdflatex -interaction=nonstopmode $(TARGET).tex && \
		bibtex $(TARGET) && \
		pdflatex -interaction=nonstopmode $(TARGET).tex && \
		pdflatex -interaction=nonstopmode $(TARGET).tex; \
	fi

clean:
	@if command -v latexmk >/dev/null 2>&1; then \
		latexmk -c $(TARGET).tex; \
	else \
		rm -f *.aux *.bbl *.blg *.fdb_latexmk *.fls *.lof *.log *.lot *.out *.toc; \
	fi
	rm -f $(TARGET).synctex.gz

distclean: clean
	rm -f $(TARGET).pdf
