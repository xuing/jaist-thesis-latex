# JAIST 学位論文 LaTeX テンプレート

[English](README.md) | [中文](README.zh-CN.md) | 日本語

北陸先端科学技術大学院大学（JAIST）の修士論文・課題研究報告書・博士論文向けの非公式英語・日本語 LaTeX テンプレートです。

## ダウンロード

[最新 Release](https://github.com/xuing/jaist-thesis-latex/releases/latest) からテンプレート ZIP をダウンロードできます：

- **英語（`english/`）：** [`jaist-thesis-en.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en.zip)（`pdfLaTeX` / `LuaLaTeX` 対応）
- **日本語（`japanese/`）：** [`jaist-thesis-ja.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja.zip)（`LuaLaTeX`、`ltjsreport`＋原ノ味フォント）

## 使い方

### ビルド方法（いずれかを選択）

- **Overleaf：** `jaist-thesis-en.zip` または `jaist-thesis-ja.zip` をアップロードし、そのまま **Recompile** を押します。日本語版は同梱の `latexmkrc` により自動で LuaLaTeX が使われるため、コンパイラ設定の変更は不要です。
- **ローカル環境：** Release ZIP を展開して `latexmk` を実行します（`main.pdf` を出力）。リポジトリをクローンした場合は `make` で英日両方をビルドできます（個別実行：`make english` / `make japanese` / `make dist`）。

### 執筆手順

1. `metadata.tex` に論文題目・学生番号・主指導教員・研究室名・希望取得学位・年月・キーワードを記入します（協働教育プログラムの対象学生は `\jaistCollabUniv{...}` のコメントを外してください）。
2. `main.tex` 先頭で `degree=msc`（修士論文）、`degree=rp`（課題研究報告書）、`degree=phd`（博士論文）を切り替えます。
3. `chapters/00_abstract.tex` から `chapters/99_appendix.tex` に本文を執筆し、参考文献を `references.bib`、研究業績を `publications.bib` に記入します。

## 博士学位申請向け付属ファイル

`english/`・`japanese/` ともに JAIST 公式の博士学位申請要項の書式要件に準拠しており（[英語要項](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide-e.pdf) / [日本語要項](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide.pdf)）、`metadata.tex`・`chapters/00_abstract.tex`・`publications.bib` を共有する独立ファイルも同梱しています：

- `phd-abstract.tex` —— 1 ページの英文要旨 PDF（`latexmk phd-abstract.tex`）。
- `phd-hearing.tex` —— 公聴会用博士学位論文概要テンプレート（`latexmk phd-hearing.tex`）。

## 公式テンプレートとの違い

JAIST の [学位申請関連書類ページ](https://www.jaist.ac.jp/education/degree-private/documents.html) に公式の Word・LaTeX テンプレートがあります。本リポジトリは公式の A4 レイアウト・表紙構成・製本順序および博士要項の書式を保ったまま、公式 TeX テンプレート（`thesis(E).tex`・`thesis(J).tex`）から次の点を変えています：

| | 公式 LaTeX（`thesis(E).tex` / `thesis(J).tex`） | 本テンプレート（`english/` / `japanese/`） |
| --- | --- | --- |
| コンパイル環境 | `thesis(E).tex` は `[dvipdfmx]` 固定で未同梱の `boltzmann.jpg` を参照。`thesis(J).tex` は `jreport` / `pLaTeX` 前提 | 英語版は `pdfLaTeX` / `LuaLaTeX`、日本語版は `LuaLaTeX`（`ltjsreport`＋原ノ味フォント）で Overleaf・ローカル環境ともそのまま通る |
| 学位種別 | 表紙の表記を手動で書き換える必要があり、要旨・公聴会用ファイルはない | `main.tex` の `degree=msc` / `rp` / `phd` で切替。博士表紙と 1 ページ 10 pt 英文要旨に自動対応し、`phd-abstract.tex`・`phd-hearing.tex` を同梱 |
| ファイル構成 | 表紙・要旨・本文・参考文献が 1 つの `.tex` にまとまっている | `metadata.tex` と番号付き `chapters/`（`00_abstract`〜`99_appendix`）に分割 |
| 参考文献・業績 | `\bibitem` を手書き、研究業績一覧はなし | Biber + IEEE 形式（`references.bib`）と種別ごとの `[P1]` 研究業績一覧（`publications.bib`）に対応 |
| PDF・よく使う機能 | 通常の PDF 出力のみ | `pdfmanagement` がある環境で PDF/A-2b 出力に対応。PDF しおり、`\zcref` 相互参照、図表・数式・アルゴリズム・コード・略語一覧の例を収録 |
