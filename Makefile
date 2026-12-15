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

define DIST_PY
import os, time, zipfile
from pathlib import Path

distdir = Path(os.environ["DISTDIR_ABS"])
common = [
    "LICENSE", "latexmkrc", "main.tex", "metadata.tex",
    "references.bib", "publications.bib", "figures/architecture.tex",
    "chapters/00_abstract.tex", "chapters/01_introduction.tex", "chapters/02_related_work.tex",
    "chapters/03_method.tex", "chapters/04_evaluation.tex", "chapters/05_conclusion.tex",
    "chapters/90_acknowledgments.tex", "chapters/99_appendix.tex",
]
phd_extra = ["phd-abstract.tex", "phd-hearing.tex"]

abstract_both = (
    "around 1,200 English words for a master's thesis or research project report, "
    "or strictly 1 A4 page at 10\\,pt (about 45 lines, 2.5\\,cm top/bottom and "
    "2\\,cm left/right margins, followed by 5 or more keywords) for a doctoral dissertation."
)
abstract_master = "around 1,200 English words for a master's thesis or research project report."
abstract_phd = (
    "strictly 1 A4 page at 10\\,pt (about 45 lines, 2.5\\,cm top/bottom and "
    "2\\,cm left/right margins, followed by 5 or more keywords) for a doctoral dissertation."
)

def replace_once(text: str, old: str, new: str, label: str) -> str:
    if old not in text:
        raise RuntimeError(f"Expected snippet not found in {label}: {old!r}")
    return text.replace(old, new, 1)

specs = [
    (
        "jaist-thesis-en-master.zip", Path("english"), ["jaist-thesis.cls"] + common,
        {
            "main.tex": [
                (
                    "%%   degree=msc | rp | phd         (Master's Thesis / Research Project / PhD)",
                    "%%   degree=msc | rp               (Master's Thesis / Research Project)",
                ),
            ],
            "metadata.tex": [
                ("\\jaistStudentID{0000000}\n", ""),
                ("\\jaistLab{Your Laboratory Name}\n", ""),
                (
                    "% Optional: uncomment if enrolled in a Collaborative Education Program",
                    "% Optional: printed on the cover only when `coverid=true` in main.tex\n"
                    "% \\jaistStudentID{0000000}\n\n"
                    "% Optional: uncomment if enrolled in a Collaborative Education Program",
                ),
            ],
            "chapters/00_abstract.tex": [
                (
                    "%% Shared by main.tex and phd-abstract.tex — keep this file self-contained\n"
                    "%% (or place any custom macros used here in metadata.tex).\n",
                    "",
                ),
                (abstract_both, abstract_master),
            ],
        },
        {
            "main.tex": ("degree=msc,", ("phd",)),
            "metadata.tex": ("\\jaistTitle{", ("\\jaistLab{",)),
            "chapters/00_abstract.tex": ("master's thesis", ("doctoral dissertation",)),
        },
    ),
    (
        "jaist-thesis-en-phd.zip", Path("english"), ["jaist-thesis.cls"] + common + phd_extra,
        {
            "main.tex": [
                ("%%   degree=msc | rp | phd         (Master's Thesis / Research Project / PhD)\n", ""),
                ("  degree=msc,", "  degree=phd,"),
            ],
            "chapters/00_abstract.tex": [(abstract_both, abstract_phd)],
        },
        {"main.tex": ("degree=phd,", ("degree=msc",)), "chapters/00_abstract.tex": ("doctoral dissertation", ("master's thesis",))},
    ),
    (
        "jaist-thesis-ja-master.zip", Path("japanese"), ["jaist-thesis-ja.cls"] + common,
        {
            "main.tex": [
                (
                    "%%   degree=msc | rp | phd         （修士論文 / 課題研究報告書 / 博士論文）",
                    "%%   degree=msc | rp               （修士論文 / 課題研究報告書）",
                ),
            ],
            "metadata.tex": [
                ("\\jaistStudentID{0000000}\n", ""),
                ("\\jaistLab{○○研究室}\n", ""),
                (
                    "% 英文要旨（Abstract）用の英語表記・キーワード（博士論文は5語以上必須）\n"
                    "\\jaistTitleEn{Your Thesis Title Goes Here}\n"
                    "\\jaistAuthorEn{Your Full Name}\n"
                    "\\jaistDivisionEn{Division of Advanced Science and Technology}\n",
                    "% 英文要旨（Abstract）末尾のキーワード\n",
                ),
                (
                    "% 任意：協働教育プログラムの対象学生のみコメントを外してください",
                    "% 任意：main.tex で coverid=true を指定したときのみ表紙に表示されます\n"
                    "% \\jaistStudentID{0000000}\n\n"
                    "% 任意：協働教育プログラムの対象学生のみコメントを外してください",
                ),
            ],
            "publications.bib": [
                ("（\\makejaistpublications および公聴会用概要の第3部で自動出力）", "（\\makejaistpublications で自動出力）"),
                ("博士学位申請要項 III.7(4) に合わせ、", ""),
            ],
            "chapters/00_abstract.tex": [
                (
                    "%% main.tex と phd-abstract.tex の両方から読み込まれます。\n"
                    "%% このファイル単体で成立する表記にするか、共通マクロは metadata.tex に定義してください。\n",
                    "",
                ),
                (abstract_both, abstract_master),
            ],
        },
        {
            "main.tex": ("degree=msc,", ("phd",)),
            "metadata.tex": ("\\jaistKeywords{", ("博士論文", "\\jaistLab{", "\\jaistTitleEn{", "\\jaistAuthorEn{", "\\jaistDivisionEn{")),
            "publications.bib": ("\\makejaistpublications", ("博士学位申請要項",)),
            "chapters/00_abstract.tex": ("master's thesis", ("doctoral dissertation",)),
        },
    ),
    (
        "jaist-thesis-ja-phd.zip", Path("japanese"), ["jaist-thesis-ja.cls"] + common + phd_extra,
        {
            "main.tex": [
                ("%%   degree=msc | rp | phd         （修士論文 / 課題研究報告書 / 博士論文）\n", ""),
                ("  degree=msc,", "  degree=phd,"),
            ],
            "chapters/00_abstract.tex": [(abstract_both, abstract_phd)],
        },
        {"main.tex": ("degree=phd,", ("degree=msc",)), "chapters/00_abstract.tex": ("doctoral dissertation", ("master's thesis",))},
    ),
]

for zip_name, src_dir, files, edits, checks in specs:
    out_zip = distdir / zip_name
    tmp_zip = distdir / f".{zip_name}.tmp"
    try:
        with zipfile.ZipFile(tmp_zip, "w", compression=zipfile.ZIP_DEFLATED) as zf:
            for rel in files:
                src = src_dir / rel
                raw = src.read_bytes()
                if rel in edits:
                    txt = raw.decode("utf-8")
                    for old, new in edits[rel]:
                        txt = replace_once(txt, old, new, f"{zip_name}:{rel}")
                    if rel in checks:
                        must_have, must_nots = checks[rel]
                        if must_have not in txt or any(bad in txt for bad in must_nots):
                            raise RuntimeError(f"Post-transform check failed for {zip_name}:{rel}")
                    raw = txt.encode("utf-8")
                st = src.stat()
                dt = time.gmtime(st.st_mtime)[:6]
                zi = zipfile.ZipInfo(rel, date_time=(max(dt[0], 1980), *dt[1:]))
                zi.compress_type = zipfile.ZIP_DEFLATED
                zi.external_attr = (st.st_mode & 0o777) << 16
                zf.writestr(zi, raw)
        os.replace(tmp_zip, out_zip)
    finally:
        if tmp_zip.exists():
            tmp_zip.unlink()
endef
export DIST_PY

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
	@DISTDIR_ABS="$(DISTDIR_ABS)" python3 -c "$$DIST_PY"

clean:
	@if [ "$(OUTDIR_ABS)" != "$(CURDIR)" ] && [ "$(OUTDIR_ABS)" != "/" ]; then rm -rf "$(OUTDIR_ABS)"; fi
	@rm -f "$(DISTDIR_ABS)/jaist-thesis-en-master.zip" "$(DISTDIR_ABS)/jaist-thesis-en-phd.zip" \
	       "$(DISTDIR_ABS)/jaist-thesis-ja-master.zip" "$(DISTDIR_ABS)/jaist-thesis-ja-phd.zip" \
	       "$(DISTDIR_ABS)"/.jaist-thesis-*.tmp
	@if [ "$(DISTDIR_ABS)" != "$(CURDIR)" ] && [ "$(DISTDIR_ABS)" != "/" ]; then rmdir "$(DISTDIR_ABS)" 2>/dev/null || true; fi
	rm -f english/main.pdf english/main-*.pdf english/phd-abstract.pdf english/phd-hearing.pdf \
	      japanese/main.pdf japanese/main-*.pdf japanese/phd-abstract.pdf japanese/phd-hearing.pdf
	find english japanese -maxdepth 2 -type f \( \
	  -name '*.aux' -o -name '*.bbl' -o -name '*.bcf' -o -name '*.blg' \
	  -o -name '*.fdb_latexmk' -o -name '*.fls' -o -name '*.log' -o -name '*.lof' \
	  -o -name '*.lot' -o -name '*.out' -o -name '*.run.xml' -o -name '*.synctex.gz' \
	  -o -name '*.toc' \
	\) -delete
