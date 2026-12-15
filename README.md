# JAIST Thesis LaTeX Template

English | [中文](README.zh-CN.md) | [日本語](README.ja.md)

Unofficial LaTeX thesis templates for JAIST.

## Download

| | Master's / Research Project | PhD |
| --- | --- | --- |
| English | [`jaist-thesis-en-master.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en-master.zip) | [`jaist-thesis-en-phd.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en-phd.zip) |
| 日本語 | [`jaist-thesis-ja-master.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja-master.zip) | [`jaist-thesis-ja-phd.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja-phd.zip) |

## How to use

- **Overleaf.** Upload your zip and click **Recompile**.
- **Local.** Unzip and run `latexmk` (or `make` in a cloned repo).

Key files:

- `main.tex` (main entry point: options, macros, abbreviations/symbols, and chapter order)
- `metadata.tex` (title, author, supervisor, and other metadata)
- `chapters/` (abstract and chapters)
- `figures/` (images and TikZ figures)
- `references.bib` (bibliography)
- `publications.bib` (your publications)
- `phd-abstract.tex` (PhD only: 1-page English abstract)
- `phd-hearing.tex` (PhD only: formal hearing abstract)

For a Research Project Report, change `degree=msc` to `degree=rp` in `main.tex`.

## Why use this instead of the official template

Built around the [official JAIST templates](https://www.jaist.ac.jp/education/degree-private/documents.html) and Degree Application Guides (Master's: [EN](https://www.jaist.ac.jp/education/degree-private/data/m.as-guide-e.pdf) / [JA](https://www.jaist.ac.jp/education/degree-private/data/m.as-guide.pdf); PhD: [EN](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide-e.pdf) / [JA](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide.pdf)), this repo keeps the official cover structure and front-matter order while saving setup work:

- Every zip compiles cleanly on Overleaf and local TeX Live with 0 warnings.
- Separate Master's and PhD zips, with one-line switches for two-sided print, cover examiners, and Collaborative Education Program notices.
- Multi-file chapter layout with Overleaf File Outline support from `main.tex` and IDE jump-to-PDF from any chapter file.
- Automatic IEEE bibliography and grouped `[P1]` publication list shared between the thesis and hearing abstract.
- Submission-ready PDF/A-2b output (TeX Live 2025+ / Overleaf) with bookmarks, automatic cross-references, and examples for figures, tables, math, algorithms, code, and glossaries.
