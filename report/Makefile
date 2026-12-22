# Convert paper.md to a self-contained LaTeX project for Overleaf / arXiv.
#
#   make tex    write build/latex/ (main.tex, paper.bib, figures/)
#   make pdf    also compile it locally, to check that it builds
#   make zip    build/paper-latex.zip, for Overleaf: New Project > Upload Project
#   make check  list open TODOs and placeholders in the generated file
#   make clean  remove build/
#
# The conversion is one-way: once you edit in Overleaf, stop regenerating.

OUT := build/latex
LATEX := pdflatex -interaction=nonstopmode -halt-on-error main.tex

.PHONY: tex pdf zip check clean

tex:
	rm -rf $(OUT)/figures
	mkdir -p $(OUT)/figures
	pandoc paper.md --from markdown --to latex --standalone --no-highlight \
		--wrap=preserve --number-sections \
		--template latex/template.tex --lua-filter latex/paper.lua \
		-M figures_dir=$(OUT)/figures -o $(OUT)/main.tex
	cp paper.bib $(OUT)/

pdf: tex
	cd $(OUT) && $(LATEX) >/dev/null && bibtex main && $(LATEX) >/dev/null \
		&& $(LATEX) >/dev/null || { tail -40 main.log; exit 1; }
	@grep -E 'undefined|Overfull' $(OUT)/main.log || true

zip: tex
	rm -f build/paper-latex.zip
	cd $(OUT) && zip -qr ../paper-latex.zip main.tex paper.bib figures

check: tex
	@grep -nEi 'TODO|to be (confirmed|completed)|other (author|affiliation)' \
		$(OUT)/main.tex | cut -c1-160 || echo "No placeholders found."

clean:
	rm -rf build
