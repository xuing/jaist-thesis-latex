OUTDIR       ?= build
DISTDIR      ?= dist
OUTDIR_ABS   := $(abspath $(OUTDIR))
DISTDIR_ABS  := $(abspath $(DISTDIR))
TEX_IMAGE    ?= texlive/texlive:latest
TEX_CACHE    ?= /tmp/jaist-texlive-cache
HAS_LOCAL    := $(shell command -v latexmk 2>/dev/null)
USE_DOCKER   ?= $(if $(HAS_LOCAL),0,1)
STRICT_FLAGS := -pdflatex='pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -synctex=1 %O %S' \
                -lualatex='lualatex -interaction=nonstopmode -halt-on-error -file-line-error -synctex=1 %O %S'

ifeq ($(USE_DOCKER),1)
  define RUN_TEX
    mkdir -p "$(TEX_CACHE)" "$(OUTDIR_ABS)/$(2)/chapters" && \
    docker run --rm -u $$(id -u):$$(id -g) -e HOME=/texcache \
      -v "$(TEX_CACHE):/texcache" \
      -v "$$(pwd):/work" \
      -v "$(OUTDIR_ABS):/out" \
      -w /work/$(1) $(TEX_IMAGE) \
      latexmk $(3) $(STRICT_FLAGS) -outdir=/out/$(2) $(4)
  endef
else
  define RUN_TEX
    mkdir -p "$(OUTDIR_ABS)/$(2)/chapters" && \
    (cd $(1) && latexmk $(3) $(STRICT_FLAGS) -outdir="$(OUTDIR_ABS)/$(2)" $(4))
  endef
endif

TEMPLATE_FILES = \
  LICENSE latexmkrc main.tex metadata.tex phd-abstract.tex phd-hearing.tex \
  references.bib publications.bib figures/architecture.tex \
  chapters/00_abstract.tex chapters/01_introduction.tex chapters/02_related_work.tex \
  chapters/03_method.tex chapters/04_evaluation.tex chapters/05_conclusion.tex \
  chapters/90_acknowledgments.tex chapters/99_appendix.tex

.PHONY: all english english-lualatex japanese dist clean

all: english japanese

english:
	$(call RUN_TEX,english,en/main,-pdf,main.tex)
	$(call RUN_TEX,english,en/phd-abstract,-pdf,phd-abstract.tex)
	$(call RUN_TEX,english,en/phd-hearing,-pdf,phd-hearing.tex)

english-lualatex:
	$(call RUN_TEX,english,en/main-lua,-lualatex,-jobname=main-lua main.tex)

japanese:
	$(call RUN_TEX,japanese,ja/main,-lualatex,main.tex)
	$(call RUN_TEX,japanese,ja/phd-abstract,-lualatex,phd-abstract.tex)
	$(call RUN_TEX,japanese,ja/phd-hearing,-lualatex,phd-hearing.tex)

dist:
	@mkdir -p "$(DISTDIR_ABS)"
	@rm -f "$(DISTDIR_ABS)/jaist-thesis-en.zip" "$(DISTDIR_ABS)/jaist-thesis-ja.zip"
	cd english && zip -q -X -r "$(DISTDIR_ABS)/jaist-thesis-en.zip" jaist-thesis.cls $(TEMPLATE_FILES)
	cd japanese && zip -q -X -r "$(DISTDIR_ABS)/jaist-thesis-ja.zip" jaist-thesis-ja.cls $(TEMPLATE_FILES)

clean:
	@if [ "$(OUTDIR_ABS)" != "$(CURDIR)" ] && [ "$(OUTDIR_ABS)" != "/" ]; then rm -rf "$(OUTDIR_ABS)"; fi
	@rm -f "$(DISTDIR_ABS)/jaist-thesis-en.zip" "$(DISTDIR_ABS)/jaist-thesis-ja.zip"
	@if [ "$(DISTDIR_ABS)" != "$(CURDIR)" ] && [ "$(DISTDIR_ABS)" != "/" ]; then rmdir "$(DISTDIR_ABS)" 2>/dev/null || true; fi
	rm -f english/main.pdf english/main-*.pdf english/phd-abstract.pdf english/phd-hearing.pdf \
	      japanese/main.pdf japanese/main-*.pdf japanese/phd-abstract.pdf japanese/phd-hearing.pdf
	find english japanese -maxdepth 2 -type f \( \
	  -name '*.aux' -o -name '*.bbl' -o -name '*.bcf' -o -name '*.blg' \
	  -o -name '*.fdb_latexmk' -o -name '*.fls' -o -name '*.log' -o -name '*.lof' \
	  -o -name '*.lot' -o -name '*.out' -o -name '*.run.xml' -o -name '*.synctex.gz' \
	  -o -name '*.toc' \
	\) -delete
