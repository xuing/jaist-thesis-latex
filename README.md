# JAIST Thesis LaTeX Template

English | [中文](README.zh-CN.md) | [日本語](README.ja.md)

Unofficial **English** and **Japanese** LaTeX templates for Master's theses, Master's research project reports, and Doctoral dissertations at Japan Advanced Institute of Science and Technology (JAIST).

## Download

Grab a ready-to-upload template zip from the [Latest Release](https://github.com/xuing/jaist-thesis-latex/releases/latest) (each zip contains only the 18 files needed to write and compile):

- **English template (`english/`)**: [`jaist-thesis-en.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en.zip) — compiles with `pdfLaTeX` (default) or `LuaLaTeX`.
- **Japanese template (`japanese/`)**: [`jaist-thesis-ja.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja.zip) — compiles with `LuaLaTeX` (`ltjsreport` + HaranoAji fonts).

## How to Use

1. **Overleaf:** Upload `jaist-thesis-en.zip` or `jaist-thesis-ja.zip`. For the **English** template, click **Recompile**. For the **Japanese** template, set **Menu → Compiler → LuaLaTeX** first, then click **Recompile**.
2. **Local:** Unzip a release archive and run `latexmk main.tex` (outputs `main.pdf`), or clone this repository and run `make` (builds isolated target directories under `build/en/*` and `build/ja/*`; individual targets `make english`, `make japanese`, `make dist`).
3. Edit `metadata.tex` for your title, student ID, supervisor, laboratory, field, date, and keywords (and uncomment `\jaistCollabUniv{...}` if you are in a Collaborative Education Program).
4. Set `degree=msc`, `degree=rp`, or `degree=phd` at the top of `main.tex`.
5. Write your chapters in `chapters/00_abstract.tex` through `chapters/99_appendix.tex`, and put references in `references.bib` and your own publications in `publications.bib`.

## Doctoral Submission Extras

Both `english/` and `japanese/` follow the JAIST Doctoral Degree Application Guide (square brackets `[Field]` on the doctoral cover, no supervisor position title, 1-page 10 pt / ~45-line English abstract with 5+ keywords, and verbatim Collaborative Education Program notice when configured), and include two optional standalone entry points that share `metadata.tex`, `chapters/00_abstract.tex`, and `publications.bib`:

- `phd-abstract.tex` — standalone 1-page English Abstract PDF for post-defense submission (`latexmk phd-abstract.tex`).
- `phd-hearing.tex` — formal hearing abstract template with the required Part 1–3 structure (target ~4 pages; `latexmk phd-hearing.tex`).

Administrative notes:
- **Doctoral applicants:** Official Forms 1–4 (Forms 3–4 conditional) are prepared at initial degree application. After passing the defense, rename the final electronic PDFs to `paper, <student number>, <author name>.pdf` and `abstract, <student number>, <author name>.pdf`, and also submit the Word `.docx` abstract required by JAIST.
- **Master's applicants:** Official master's guides specify using the university-provided templates (including the degree-specific presentation synopsis template) and submitting Form 5 (Information Disclosure Acceptance) plus any applicable separate abstract. Check with your supervisor if strict use of JAIST's official template file is required; this repository is an unofficial community template modeled on the official rules.

## Why use this instead of the official template

JAIST provides official thesis templates on the [JAIST Degree Application Documents](https://www.jaist.ac.jp/education/degree-private/documents.html) page. This repository keeps the official A4 layout, cover structure, front-matter order, and doctoral formatting rules while fixing the friction points of the legacy TeX templates (`thesis(E).tex` and `thesis(J).tex`):

| Area | Official LaTeX templates (`thesis(E).tex` / `thesis(J).tex`) | This template (`english/` & `japanese/`) |
| --- | --- | --- |
| Build & engines | `thesis(E).tex` hardcodes `[dvipdfmx]` and references an unpacked `boltzmann.jpg`; `thesis(J).tex` targets legacy `jreport`/`pLaTeX` | English works out of the box on `pdfLaTeX` & `LuaLaTeX`; Japanese uses modern `LuaLaTeX` (`ltjsreport` + HaranoAji) on Overleaf & local TeX Live |
| Degree & PhD workflow | Manual cover edits; no doctoral abstract or formal hearing entry points | One-line `degree=msc` / `rp` / `phd` switch, automatic PhD cover & 1-page 10 pt abstract rules, plus `phd-abstract.tex` and `phd-hearing.tex` |
| File layout | Cover, abstract, chapters, and bibliography live in one `.tex` file | Split into `metadata.tex` and numbered `chapters/` (`00_abstract`–`99_appendix`) inside self-contained `english/` and `japanese/` folders |
| References & publications | Manual `\bibitem` entries; no publications list | Automated Biber / IEEE bibliography (`references.bib`) and grouped `[P1]` publication list (`publications.bib`) |
| Archival output & writing helpers | Plain PDF output | PDF/A-2b archival metadata when `pdfmanagement` is available, clickable bookmarks & cross-references (`\zcref`), plus ready-to-use tables, TikZ figures, equations, algorithms, code listings, and glossaries |
