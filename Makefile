CHAPTERS=Chapter-*/Chapter-*.tex Appendix-*/Appendix-*.tex
FRONTMATTER=front.tex
LEGACY_NAME=StudentName-dissertation
ACCESSIBLE_NAME=StudentName-dissertation-accessible
BIBFILE=StudentName-thesis.bib
COMMON_AUX=$(FRONTMATTER:.tex=.aux) Chapter-*/*.aux Appendix-*/*.aux
LEGACY_AUX=$(LEGACY_NAME).aux optional.aux $(COMMON_AUX)
ACCESSIBLE_AUX=$(ACCESSIBLE_NAME).aux optional-accessible.aux $(COMMON_AUX)
LEGACY_INTERMEDIATES=$(LEGACY_NAME).bbl $(LEGACY_NAME).blg $(LEGACY_NAME).lof \
	$(LEGACY_NAME).lot $(LEGACY_NAME).log $(LEGACY_NAME).toc
ACCESSIBLE_INTERMEDIATES=$(ACCESSIBLE_NAME).bbl $(ACCESSIBLE_NAME).blg \
	$(ACCESSIBLE_NAME).lof $(ACCESSIBLE_NAME).lot $(ACCESSIBLE_NAME).log \
	$(ACCESSIBLE_NAME).toc

.PHONY: all legacy accessible clean

all: accessible

legacy: $(LEGACY_NAME).pdf

accessible: $(ACCESSIBLE_NAME).pdf

$(LEGACY_NAME).pdf: $(LEGACY_NAME).tex $(BIBFILE) $(FRONTMATTER) $(CHAPTERS) ncsuthesis.cls optional.tex
	pdflatex $(LEGACY_NAME)
	bibtex $(LEGACY_NAME)
	pdflatex $(LEGACY_NAME)
	pdflatex $(LEGACY_NAME)

$(ACCESSIBLE_NAME).pdf: $(ACCESSIBLE_NAME).tex $(BIBFILE) $(FRONTMATTER) $(CHAPTERS) ncsuthesis.cls optional-accessible.tex
	lualatex $(ACCESSIBLE_NAME)
	bibtex $(ACCESSIBLE_NAME)
	lualatex $(ACCESSIBLE_NAME)
	lualatex $(ACCESSIBLE_NAME)

clean:
	rm -f $(LEGACY_AUX) $(ACCESSIBLE_AUX) $(LEGACY_INTERMEDIATES) $(ACCESSIBLE_INTERMEDIATES)
