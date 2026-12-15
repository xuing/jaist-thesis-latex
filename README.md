# JAIST Thesis LaTeX Template

English | [中文](README.zh-CN.md) | [日本語](README.ja.md)

Unofficial English and Japanese LaTeX templates for Master's theses, Master's research project reports, and Doctoral dissertations at Japan Advanced Institute of Science and Technology (JAIST).

## Download

Download a template zip from the [Latest Release](https://github.com/xuing/jaist-thesis-latex/releases/latest):

- **English (`english/`):** [`jaist-thesis-en.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en.zip) (`pdfLaTeX` or `LuaLaTeX`)
- **Japanese (`japanese/`):** [`jaist-thesis-ja.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja.zip) (`LuaLaTeX`, `ltjsreport` + HaranoAji fonts)

## How to Use

### Build (choose one)

- **Overleaf:** Upload `jaist-thesis-en.zip` or `jaist-thesis-ja.zip` and click **Recompile**. The Japanese zip includes a `latexmkrc` that routes Overleaf's default compiler flag to LuaLaTeX automatically.
- **Local:** Unzip a release archive and run `latexmk` (outputs `main.pdf`), or clone this repository and run `make` (builds under `build/en/*` and `build/ja/*`; individual targets: `make english`, `make japanese`, `make dist`).

### Edit your thesis

1. Fill in `metadata.tex` with your title, student ID, supervisor, laboratory, field, date, and keywords (uncomment `\jaistCollabUniv{...}` if you are in a Collaborative Education Program).
2. Set `degree=msc`, `degree=rp`, or `degree=phd` at the top of `main.tex`.
3. Write your chapters in `chapters/00_abstract.tex` through `chapters/99_appendix.tex`, add references in `references.bib`, and list your own publications in `publications.bib`.

## Doctoral Submission Extras

Both `english/` and `japanese/` follow all formatting rules in the official JAIST Doctoral Degree Application Guides ([English](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide-e.pdf) / [Japanese](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide.pdf)), and include two optional standalone entry points sharing `metadata.tex`, `chapters/00_abstract.tex`, and `publications.bib`:

- `phd-abstract.tex` — standalone 1-page English Abstract PDF (`latexmk phd-abstract.tex`).
- `phd-hearing.tex` — formal hearing abstract template (`latexmk phd-hearing.tex`).

## Why use this instead of the official template

JAIST publishes official templates on the [Degree Application Documents](https://www.jaist.ac.jp/education/degree-private/documents.html) page. This repo keeps the same official layout and formatting rules, with a few practical advantages:

- **Upload and compile on Overleaf:** Both the English and Japanese zips build on Overleaf and local TeX Live without fixing broken sample files or wrestling with legacy `pLaTeX` setup.
- **All degrees and PhD extras in one place:** Switch between Master's, Research Project, and PhD with one option; PhD cover rules, the 1-page 10 pt abstract, `phd-abstract.tex`, and `phd-hearing.tex` are already set up.
- **Easy to write a long thesis:** Metadata, chapters, references (`references.bib`), and your publication list (`publications.bib`) are split into separate files, and Overleaf's File Outline lists every chapter from `main.tex`.
- **Submission-ready PDF and writing examples:** Outputs PDF/A-2b with bookmarks and automatic cross-references (`\zcref`), along with working examples for figures, tables, equations, algorithms, code listings, and glossaries.
