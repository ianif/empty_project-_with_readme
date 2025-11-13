TEXDIR=thesis
MAIN=$(TEXDIR)/main.tex
OUTDIR=$(TEXDIR)/out

.PHONY: all clean distclean watch pdf zip lint check

all: pdf

$(OUTDIR):
	mkdir -p $(OUTDIR)

pdf: $(OUTDIR)
	latexmk -pdf -cd -outdir=$(OUTDIR) $(MAIN)

watch: $(OUTDIR)
	latexmk -pdf -cd -pvc -outdir=$(OUTDIR) $(MAIN)

lint:
	@echo "Checking for TODO/TBD/FIXME/?? markers...";
	@! grep -REn "TODO|TBD|FIXME|\\?\\?" $(TEXDIR) || (echo "Markers found. Please resolve." && exit 1)

check:
	@echo "Verifying embedded fonts and metadata requires external tools (pdfinfo, pdffonts).";
	@which pdfinfo >/dev/null 2>&1 && pdfinfo $(OUTDIR)/main.pdf || true
	@which pdffonts >/dev/null 2>&1 && pdffonts $(OUTDIR)/main.pdf || true

zip: pdf
	@echo "Packaging submission zip";
	zip -r submission.zip $(TEXDIR) README.md -x "$(OUTDIR)/*" "$(TEXDIR)/out/*"

clean:
	latexmk -C -cd -outdir=$(OUTDIR) $(MAIN)

distclean: clean
	rm -rf $(OUTDIR) submission.zip
