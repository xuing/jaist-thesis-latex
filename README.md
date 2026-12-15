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

- Compiles out of the box on Overleaf and local TeX Live with 0 warnings (PDF/A-2b on TeX Live 2025+ and Overleaf).
- Separate Master's and PhD zips (including the PhD 1-page English abstract and formal hearing abstract), with one-line switches for Research Project reports, two-sided print, draft mode, and Collaborative Education Program notices.
- Multi-file chapter layout with Overleaf outline navigation from `main.tex` and editor jump-to-PDF from any chapter file.
- Automatic IEEE bibliography and grouped `[P1]` publication list shared between the thesis and PhD hearing abstract.
- Clickable PDF bookmarks, automatic cross-references for figures/tables/chapters/equations, and abbreviation/symbol lists that hide cleanly when unused.
- Ready-to-copy examples for figures, subfigures, tables, equations, theorems, algorithms, and code listings.

Inspired by [linwest/JAISTthesisLaTeX](https://github.com/linwest/JAISTthesisLaTeX), and updated for modern TeX Live, Overleaf, and current JAIST guidelines.
