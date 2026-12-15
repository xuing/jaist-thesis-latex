# JAIST Thesis LaTeX Template

English | [中文](README.zh-CN.md) | [日本語](README.ja.md)

Unofficial English and Japanese LaTeX templates for Master's theses, Master's research project reports, and Doctoral dissertations at Japan Advanced Institute of Science and Technology (JAIST).

## Download

Pick your degree and language from the [Latest Release](https://github.com/xuing/jaist-thesis-latex/releases/latest).

| | Master's / Research Project | PhD |
| --- | --- | --- |
| **English** (`pdfLaTeX` / `LuaLaTeX`) | [`jaist-thesis-en-master.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en-master.zip) | [`jaist-thesis-en-phd.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en-phd.zip) |
| **Japanese** (`LuaLaTeX`) | [`jaist-thesis-ja-master.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja-master.zip) | [`jaist-thesis-ja-phd.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja-phd.zip) |

## How to use

### Build (choose one)

- **Overleaf.** Upload your zip and click **Recompile**. The Japanese archives include a `latexmkrc` that routes Overleaf's default compiler flag to LuaLaTeX automatically.
- **Local.** Unzip the archive and run `latexmk` to build `main.pdf`, or clone this repository and run `make` (builds under `build/en/*` and `build/ja/*`; individual targets are `make english`, `make japanese`, and `make dist`).

### Edit your thesis

1. Fill in `metadata.tex` with your title, name, student ID, supervisor, laboratory, field, date, and keywords (uncomment `\jaistCollabUniv{...}` if you are in a Collaborative Education Program).
2. Write your chapters in `chapters/00_abstract.tex` through `chapters/99_appendix.tex`, add references in `references.bib`, and list your own publications in `publications.bib`.
3. For a Master's Research Project Report, change `degree=msc` to `degree=rp` at the top of `main.tex`.

## Doctoral submission extras

Both PhD archives follow the formatting rules in the official JAIST Doctoral Degree Application Guides ([English](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide-e.pdf) and [Japanese](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide.pdf)). They include two standalone entry points sharing `metadata.tex`, `chapters/00_abstract.tex`, and `publications.bib`.

- `phd-abstract.tex` builds the standalone 1-page English Abstract PDF (`latexmk phd-abstract.tex`).
- `phd-hearing.tex` builds the formal hearing abstract (`latexmk phd-hearing.tex`).

## Why use this instead of the official template

JAIST publishes official templates on the [Degree Application Documents](https://www.jaist.ac.jp/education/degree-private/documents.html) page. This repository keeps the official A4 cover structure, front-matter order, and doctoral formatting rules while applying modern LaTeX practices:

- **Works directly on Overleaf and local TeX Live.** Upload any zip to Overleaf (Japanese routes to LuaLaTeX automatically with JST timestamps) or run `latexmk` locally. All sample builds compile with 0 warnings without manual `pLaTeX` setup.
- **Separate Master's and PhD archives.** Download only the files for your degree (Research Project students set `degree=rp` in the Master's zip). Switch `oneside` / `twoside`, `examiners=true` (for review copies), and Collaborative Education Program notices in one line. PhD zips preconfigure the doctoral cover and 1-page 10 pt abstract, with `main.tex`, `phd-abstract.tex`, and `phd-hearing.tex` sharing one `metadata.tex`.
- **Built for long-form writing and IDEs.** Metadata, numbered chapters, figures, references, and publications live in separate files. Overleaf's File Outline lists all chapters directly from `main.tex`, and `% !TEX` directives let VS Code, TeXstudio, and TeXShop build and SyncTeX-jump from any chapter file.
- **Modern bibliography and publication lists (`biblatex` + Biber).** Generate UTF-8 IEEE citations from `references.bib` instead of hand-typed `\bibitem` entries, and group your own papers into `[P1]` lists from `publications.bib` shared with `phd-hearing.tex`.
- **Archival PDF/A-2b and modern packages.** Enables PDF/A-2b via `pdfmanagement` on TeX Live 2025 or newer (active by default on Overleaf) with all fonts embedded, uses `zref-clever` (`\zcref`) instead of unmaintained `cleveref` and `microtype` for English typography, and includes examples for `booktabs` + `siunitx` tables, TikZ figures, equations, algorithms, code listings, and glossaries.
