# JAIST 学位論文 LaTeX テンプレート

[English](README.md) | [中文](README.zh-CN.md) | 日本語

北陸先端科学技術大学院大学（JAIST）の修士論文・課題研究報告書・博士論文向けの非公式 **英語**・**日本語** LaTeX テンプレートです。

## ダウンロード

[最新 Release](https://github.com/xuing/jaist-thesis-latex/releases/latest) から、執筆・コンパイルに必要な 18 ファイルのみをまとめた ZIP をダウンロードできます：

- **英語テンプレート（`english/`）**：[`jaist-thesis-en.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en.zip) —— `pdfLaTeX`（標準）・`LuaLaTeX` 対応。
- **日本語テンプレート（`japanese/`）**：[`jaist-thesis-ja.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja.zip) —— `LuaLaTeX`（`ltjsreport`＋原ノ味フォント）専用。

## 使い方

1. **Overleaf：** `jaist-thesis-en.zip` または `jaist-thesis-ja.zip` をアップロードします。**英語テンプレート**はそのまま **Recompile** を押します。**日本語テンプレート**は先に **Menu → Compiler → LuaLaTeX** を選択してから **Recompile** を押してください。
2. **ローカル環境：** Release ZIP を展開して `latexmk main.tex` を実行します（`main.pdf` を出力）。リポジトリをクローンした場合は `make` で英日両方を個別ディレクトリ（`build/en/*`・`build/ja/*`）に出力できます（個別実行は `make english` / `make japanese` / `make dist`）。
3. `metadata.tex` で論文題目・学生番号・主指導教員・研究室名・希望取得学位・年月・キーワードを編集します（協働教育プログラムの対象学生は `\jaistCollabUniv{...}` のコメントを外してください）。
4. `main.tex` 先頭で `degree=msc`（修士論文）、`degree=rp`（課題研究報告書）、`degree=phd`（博士論文）を切り替えます。
5. `chapters/00_abstract.tex` から `chapters/99_appendix.tex` に本文を執筆し、参考文献を `references.bib`、研究業績を `publications.bib` に記入します。

## 博士学位申請向け付属ファイル

`english/`・`japanese/` ともに博士学位申請要項の規則（博士表紙の `[希望取得学位]` 角括弧、主指導教員の職名省略、1 ページ・10 pt・約 45 行の英文要旨と 5 語以上のキーワード、協働教育プログラムの所定注記）に対応しており、`metadata.tex`・`chapters/00_abstract.tex`・`publications.bib` を共有する独立ファイルも同梱しています：

- `phd-abstract.tex` —— 学位授与決定後に単独提出する「学位論文の内容の要旨」PDF（1 ページ、`latexmk phd-abstract.tex`）。
- `phd-hearing.tex` —— 公聴会用博士学位論文概要テンプレート（目安 4 ページ程度・第 1〜3 部構成、`latexmk phd-hearing.tex`）。

提出上の注意：
- **博士課程：** 所定様式（様式 1〜4、様式 3・4 は該当者のみ）は学位申請時に提出します。学位授与決定後の最終提出では、PDF ファイル名を `paper, <学生番号>, <氏名>.pdf`・`abstract, <学生番号>, <氏名>.pdf` に変更し、別途指定の Word 版要旨（`.docx`）も提出してください。
- **修士課程：** 公式の修士学位申請要項では大学配布テンプレートの使用（および学位別の発表概要テンプレート、情報公開承諾書・様式 5、該当する場合の独立要旨等の提出）が定められています。本リポジトリは公式規則に準拠した非公式テンプレートですので、大学配布ファイルそのものの使用が必要な場合は指導教員へご確認ください。

## 公式テンプレートとの違い

JAIST は [学位申請関連書類ページ](https://www.jaist.ac.jp/education/degree-private/documents.html) で公式テンプレートを公開しています。本リポジトリは公式の A4 レイアウト・表紙構成・製本順序および博士学位申請要項の規則を踏襲しつつ、従来の TeX テンプレート（`thesis(E).tex`・`thesis(J).tex`）の課題を改善しています：

| 項目 | 公式 LaTeX テンプレート（`thesis(E).tex` / `thesis(J).tex`） | 本テンプレート（`english/`・`japanese/`） |
| --- | --- | --- |
| ビルド・エンジン | `thesis(E).tex` は `[dvipdfmx]` 固定かつ未同梱の `boltzmann.jpg` を参照。`thesis(J).tex` は旧来の `jreport`/`pLaTeX` 前提 | 英語版は `pdfLaTeX`・`LuaLaTeX` でそのまま動作。日本語版は Overleaf とローカル TeX Live で共通利用できる `LuaLaTeX`（`ltjsreport`＋原ノ味フォント）を採用 |
| 学位種別・博士申請対応 | 表紙の種別表記を手動修正。独立要旨・公聴会用概要は未収録 | `degree=msc` / `rp` / `phd` の 1 行切替、博士表紙・1 ページ 10 pt 英文要旨への自動対応に加え、`phd-abstract.tex`・`phd-hearing.tex` を同梱 |
| ファイル構成 | 表紙・要旨・各章・参考文献が単一 `.tex` に混在 | 独立した `english/`・`japanese/` フォルダに分離し、`metadata.tex` と番号付き `chapters/`（`00_abstract`〜`99_appendix`）で管理 |
| 参考文献・研究業績 | `\bibitem` による手入力。研究業績一覧なし | Biber / IEEE 形式で自動生成（`references.bib`）、種別ごとの `[P1]` 番号付き研究業績一覧（`publications.bib`）に対応 |
| アーカイブ出力・執筆支援 | 通常の PDF 出力のみ | `pdfmanagement` 利用可能環境で PDF/A-2b に対応。しおり・相互参照（`\zcref`）に加え、表・TikZ 図・数式・アルゴリズム・コード・略語／記号一覧の例を内蔵 |
