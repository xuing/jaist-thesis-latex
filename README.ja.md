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

## 公式テンプレートではなく本テンプレートを使う理由

JAIST の [学位申請関連書類ページ](https://www.jaist.ac.jp/education/degree-private/documents.html) には公式テンプレートがあります。本リポジトリは公式のレイアウトと書式要件を守ったまま、執筆や提出の手間を減らしています：

- **Overleaf に上げてそのままコンパイルできる：** 英語版・日本語版とも Overleaf とローカル TeX Live でそのまま通り、サンプルのエラー修正や古い `pLaTeX` 環境の調整が不要です。
- **修士・課題研究・博士を一括カバー：** オプション 1 行で学位種別を切り替えられ、博士表紙・1 ページ 10 pt の英文要旨に加え、独立ファイル `phd-abstract.tex` と公聴会用 `phd-hearing.tex` も揃っています。
- **長文論文を管理しやすい：** メタデータ・各章・参考文献（`references.bib`）・研究業績一覧（`publications.bib`）を別ファイルに分割しており、`main.tex` を開けば Overleaf のアウトラインから各章へ直接移動できます。
- **提出向け PDF と執筆サンプルを同梱：** しおり付き PDF/A-2b 出力と自動相互参照（`\zcref`）に対応し、図表・数式・アルゴリズム・コード・略語一覧の記述例も入っています。
