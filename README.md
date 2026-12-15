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

JAIST publishes official templates on the [Degree Application Documents](https://www.jaist.ac.jp/education/degree-private/documents.html) page. This repo keeps the same official layout and formatting rules while applying modern LaTeX best practices:

- **Zero-config Overleaf & zero-warning builds:** Upload either zip to Overleaf (Japanese automatically routes to LuaLaTeX with JST timestamps) or run `latexmk` locally — both compile with 0 font or package warnings, without fixing broken official sample files or legacy `pLaTeX`.
- **All degrees, review modes, and PhD extras:** Switch `degree=msc` / `rp` / `phd`, `layout=oneside` / `twoside`, `examiners=true` (for review copies), and Collaborative Education Program notices in one line. PhD cover rules, the 1-page 10 pt abstract, `phd-abstract.tex`, and `phd-hearing.tex` are already wired to share one `metadata.tex`.
- **Built for long-form writing & IDEs:** Metadata, numbered chapters, figures, references, and publications live in separate files. Overleaf's File Outline lists all chapters directly from `main.tex`, and `% !TEX` directives let VS Code / TeXstudio / TeXShop build and SyncTeX-jump from any chapter file.
- **Modern bibliography & publication lists (`biblatex` + Biber):** Native UTF-8 IEEE citations from `references.bib` instead of hand-typed `\bibitem` entries, plus an auto-grouped `[P1]` publication list from `publications.bib` shared with `phd-hearing.tex`.
- **Up-to-date LaTeX stack & archival PDF/A-2b:** Uses LaTeX's native `\DocumentMetadata` for PDF/A-2b with 100% embedded fonts (matching JAIST's electronic submission rules), `zref-clever` (`\zcref`) instead of unmaintained `cleveref`, `microtype` typography, and working examples for `booktabs` + `siunitx` tables, TikZ figures, equations, algorithms, code listings, and glossaries.
- **Continuously tested before release:** Every push is verified in CI across TeX Live 2024, 2025, and Latest with veraPDF PDF/A-2b validation, A4 page checks, and strict 0-warning checks — so an Overleaf or TeX Live update won't surprise you right before submission.
