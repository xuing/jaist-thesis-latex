OUTDIR       ?= build
TEX_IMAGE    ?= texlive/texlive:latest
TEX_CACHE    ?= /tmp/jaist-texlive-cache
HAS_LOCAL    := $(shell command -v latexmk 2>/dev/null)
USE_DOCKER   ?= $(if $(HAS_LOCAL),0,1)
STRICT_FLAGS := -pdflatex='pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -synctex=1 %O %S' \
                -lualatex='lualatex -interaction=nonstopmode -halt-on-error -file-line-error -synctex=1 %O %S'

ifeq ($(USE_DOCKER),1)
  TEX_RUN = mkdir -p $(TEX_CACHE) && docker run --rm -u $$(id -u):$$(id -g) -e HOME=/texcache -v "$(TEX_CACHE):/texcache" -v "$$(pwd):/work" -w /work $(TEX_IMAGE)
else
  TEX_RUN =
endif

.PHONY: pdf lualatex clean

pdf:
	@mkdir -p $(OUTDIR)/chapters
	$(TEX_RUN) latexmk -pdf $(STRICT_FLAGS) -outdir=$(OUTDIR) main.tex

lualatex:
	@mkdir -p $(OUTDIR)/chapters
	$(TEX_RUN) latexmk -lualatex $(STRICT_FLAGS) -outdir=$(OUTDIR) -jobname=main-lua main.tex

clean:
	rm -rf $(OUTDIR) *.aux *.bbl *.bcf *.blg *.fdb_latexmk *.fls *.log *.lof *.lot *.out *.run.xml *.synctex.gz *.toc
