# JAIST Thesis LaTeX Template

English | [中文](README.zh-CN.md) | [日本語](README.ja.md)

Unofficial English and Japanese LaTeX templates for Master's theses, research project reports, and PhD dissertations at JAIST.

## Download

| | Master's / Research Project | PhD |
| --- | --- | --- |
| English | [`jaist-thesis-en-master.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en-master.zip) | [`jaist-thesis-en-phd.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en-phd.zip) |
| Japanese | [`jaist-thesis-ja-master.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja-master.zip) | [`jaist-thesis-ja-phd.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja-phd.zip) |

## How to use

- **Overleaf.** Upload your zip and click **Recompile**.
- **Local.** Unzip and run `latexmk` (or `make` in a cloned repo).

Edit `metadata.tex`, write your chapters under `chapters/`, put citations in `references.bib`, and list your papers in `publications.bib`. For a Research Project Report, change `degree=msc` to `degree=rp` in `main.tex`.

## Doctoral extras

Both PhD zips follow the official JAIST Doctoral Degree Application Guides ([English](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide-e.pdf), [Japanese](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide.pdf)) and include two standalone files:

- `phd-abstract.tex` (1-page English abstract)
- `phd-hearing.tex` (formal hearing abstract)

## Why use this instead of the official template

Compared with the [official JAIST templates](https://www.jaist.ac.jp/education/degree-private/documents.html), this repo keeps the official cover structure and front-matter order while saving setup work:

- Every zip compiles cleanly on Overleaf and local TeX Live with 0 warnings.
- Separate Master's and PhD zips, with one-line switches for two-sided print, cover examiners, and Collaborative Education Program notices.
- Multi-file chapter layout with Overleaf File Outline support from `main.tex` and IDE jump-to-PDF from any chapter file.
- Automatic IEEE bibliography and grouped `[P1]` publication list shared between the thesis and hearing abstract.
- Submission-ready PDF/A-2b output (TeX Live 2025+ / Overleaf) with bookmarks, automatic cross-references, and examples for figures, tables, math, algorithms, code, and glossaries.
