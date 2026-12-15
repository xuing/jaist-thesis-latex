# JAIST thesis template

English | [中文](README.zh-CN.md) | [日本語](README.ja.md)

Unofficial English LaTeX template for JAIST master's and doctoral theses.

## Use it

Download [`jaist-thesis-template.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-template.zip) from the [latest release](https://github.com/xuing/jaist-thesis-latex/releases/latest), upload it to Overleaf, and click **Recompile**.

Locally, run `latexmk main.tex` in the extracted folder to build `main.pdf`, or clone the repository and run `make` to build `build/main.pdf`.

## Edit your thesis

1. Set your title, name, student ID, and supervisor in [`metadata.tex`](metadata.tex).
2. Set `degree=msc` (default), `degree=rp`, or `degree=phd` in [`main.tex`](main.tex).
3. Write chapters in [`chapters/`](chapters/) and update [`references.bib`](references.bib) and [`publications.bib`](publications.bib).

## Why use this instead of the official template

JAIST publishes official Word and LaTeX templates on the [Degree Application Documents page](https://www.jaist.ac.jp/education/degree-private/documents.html). Its English LaTeX file (`thesis(E).tex`) is a minimal single-file `report` skeleton. This template follows the JAIST cover structure and adds the setup needed for a full thesis:

| Area | Official `thesis(E).tex` | This template |
| --- | --- | --- |
| Build and compilers | Uses `[dvipdfmx]` and a missing `boltzmann.jpg`; fails on default `pdfLaTeX` | Works with `pdfLaTeX` and `LuaLaTeX` on Overleaf and locally |
| Degree tracks | Master's thesis or research project, edited by hand on the cover | One option for `degree=msc`, `degree=rp`, or `degree=phd` (with 10 pt PhD abstract) |
| Structure | One flat file for cover, abstract, chapters, and references | Separate `metadata.tex` and ordered `chapters/` (`00_abstract` to `99_appendix`) |
| Citations and publications | Manual `\bibitem` list; no publications section | Automatic Biber/IEEE citations (`references.bib`) and grouped `[P1]` list (`publications.bib`) |
| Submission and writing | Plain PDF; no links, bookmarks, or scientific packages | PDF/A-2b output (where `pdfmanagement` is available), clickable bookmarks, plus working figure, table, math, algorithm, code, and acronym examples |

Always check the official JAIST guidelines for your submission year before final upload.
