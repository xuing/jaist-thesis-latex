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

The [official JAIST template](https://www.jaist.ac.jp/education/degree-private/documents.html) is just a 60-line `.tex` file: no bibliography setup, no PDF bookmarks, no chapter files, and no PhD submission documents. Using it as-is means spending days wiring up basic thesis features before writing a page.

This template matches the official cover, page order, and Degree Application Guides (Master's: [EN](https://www.jaist.ac.jp/education/degree-private/data/m.as-guide-e.pdf) / [JA](https://www.jaist.ac.jp/education/degree-private/data/m.as-guide.pdf); PhD: [EN](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide-e.pdf) / [JA](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide.pdf)), so you can download a zip and start writing:

- Compiles on Overleaf and local TeX Live with 0 warnings and exports PDF/A-2b (TeX Live 2025+ / Overleaf).
- Ships separate Master's and PhD zips, with the PhD 1-page English abstract and formal hearing abstract ready to fill in.
- Splits your thesis by chapter, with Overleaf outline navigation from `main.tex` and editor jump-to-PDF from any chapter file.
- Generates IEEE references and a grouped `[P1]` publication list automatically, shared between the PhD thesis and hearing abstract.
- Includes PDF bookmarks, automatic cross-references, auto-hiding abbreviation/symbol lists, and working examples for figures, tables, math, theorems, algorithms, and code.
- Switches Research Project titles, two-sided print, draft mode, colored links, and Collaborative Education Program notices in one line.

Inspired by [linwest/JAISTthesisLaTeX](https://github.com/linwest/JAISTthesisLaTeX), updated for current TeX Live, Overleaf, and JAIST guidelines.
