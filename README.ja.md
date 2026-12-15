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

JAIST の [学位申請関連書類ページ](https://www.jaist.ac.jp/education/degree-private/documents.html) には公式テンプレートがあります。本リポジトリは公式のレイアウトと書式要件を守りつつ、近年の LaTeX の実践的なベストプラクティスを取り入れています：

- **Overleaf 設定不要・警告ゼロでビルド：** 英語版・日本語版とも ZIP をアップロードするだけでビルドでき（日本語版は自動で LuaLaTeX に切り替わり、タイムゾーンも JST に対応）、ローカルも `latexmk` だけでフォントやパッケージの警告ゼロで通ります。公式サンプルのエラー修正や古い `pLaTeX` 設定は不要です。
- **全学位・審査版・博士付属書類を一括対応：** `degree=msc` / `rp` / `phd`、片面・両面（`oneside` / `twoside`）、審査委員ページ（`examiners=true`）、協働教育プログラム注記を 1 行で切替。博士表紙・1 ページ 10 pt 英文要旨・`phd-abstract.tex`・`phd-hearing.tex` はすべて共通の `metadata.tex` を参照します。
- **長文執筆とエディタ連携に強い構成：** メタデータ・各章・図・参考文献・研究業績を分割管理。`main.tex` を開けば Overleaf のアウトラインに全章が表示され、各子ファイルの `% !TEX` 指定により VS Code / TeXstudio / TeXShop からもそのままビルドと SyncTeX ジャンプができます。
- **モダンな参考文献・研究業績管理（`biblatex` + Biber）：** `\bibitem` の手入力ではなく `references.bib` から UTF-8 のまま IEEE 形式で自動生成。`publications.bib` からは種別ごとの `[P1]` 研究業績一覧を自動出力し、本論文と公聴会用概要で共有できます。
- **最新 LaTeX スタックと PDF/A-2b 出力：** LaTeX3 標準の `\DocumentMetadata` によるフォント完全埋め込み PDF/A-2b（JAIST の電子提出要件に準拠）、保守終了した `cleveref` の代替となる `zref-clever`（`\zcref`）、`microtype` による微調整に加え、`booktabs` + `siunitx` の表・TikZ 図・数式・アルゴリズム・コード・略語一覧の例を同梱しています。
- **複数 TeX Live と veraPDF による自動検証：** 更新ごとに CI で TeX Live 2024 / 2025 / Latest のビルド、veraPDF による PDF/A-2b 検証、全ページ A4 チェック、警告ゼロ検査を自動実行しているため、提出直前の環境更新で壊れる心配を減らせます。
