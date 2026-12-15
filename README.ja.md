# JAIST 学位論文 LaTeX テンプレート

[English](README.md) | [中文](README.zh-CN.md) | 日本語

北陸先端科学技術大学院大学（JAIST）の修士論文・課題研究報告書・博士論文向けの非公式英語・日本語 LaTeX テンプレートです。

## ダウンロード

[最新 Release](https://github.com/xuing/jaist-thesis-latex/releases/latest) から学位と言語に合う ZIP を選んでダウンロードしてください：

| | 修士論文 / 課題研究報告書 | 博士論文 |
| --- | --- | --- |
| **英語**（`pdfLaTeX` / `LuaLaTeX`） | [`jaist-thesis-en-master.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en-master.zip) | [`jaist-thesis-en-phd.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en-phd.zip) |
| **日本語**（`LuaLaTeX`） | [`jaist-thesis-ja-master.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja-master.zip) | [`jaist-thesis-ja-phd.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja-phd.zip) |

## 使い方

### ビルド方法（いずれかを選択）

- **Overleaf：** 該当する ZIP をアップロードし、そのまま **Recompile** を押します。日本語版は同梱の `latexmkrc` により自動で LuaLaTeX が使われるため、コンパイラ設定の変更は不要です。
- **ローカル環境：** ZIP を展開して `latexmk` を実行します（`main.pdf` を出力）。リポジトリをクローンした場合は `make` で英日両方を `build/en/*`・`build/ja/*` にビルドできます（個別実行：`make english` / `make japanese` / `make dist`）。

### 執筆手順

1. `metadata.tex` に論文題目・学生番号・主指導教員・研究室名・希望取得学位・年月・キーワードを記入します（協働教育プログラムの対象学生は `\jaistCollabUniv{...}` のコメントを外してください）。
2. `chapters/00_abstract.tex` から `chapters/99_appendix.tex` に本文を執筆し、参考文献を `references.bib`、研究業績を `publications.bib` に記入します。
3. 課題研究報告書を書く場合は、`main.tex` 先頭の `degree=msc` を `degree=rp` に変更します。

## 博士学位申請向け付属ファイル

英語・日本語の博士版 ZIP はいずれも JAIST 公式の博士学位申請要項の書式要件に準拠しており（[英語要項](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide-e.pdf) / [日本語要項](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide.pdf)）、`metadata.tex`・`chapters/00_abstract.tex`・`publications.bib` を共有する独立ファイルも同梱しています：

- `phd-abstract.tex` —— 1 ページの英文要旨 PDF（`latexmk phd-abstract.tex`）。
- `phd-hearing.tex` —— 公聴会用博士学位論文概要テンプレート（`latexmk phd-hearing.tex`）。

## 公式テンプレートではなく本テンプレートを使う理由

JAIST の [学位申請関連書類ページ](https://www.jaist.ac.jp/education/degree-private/documents.html) には公式テンプレートがあります。本リポジトリは公式のレイアウトと書式要件を守りつつ、近年の LaTeX の実践的なベストプラクティスを取り入れています：

- **Overleaf 設定不要・警告ゼロでビルド：** いずれの ZIP もアップロードするだけでビルドでき（日本語版は自動で LuaLaTeX に切り替わり、タイムゾーンも JST に対応）、ローカルも `latexmk` だけでフォントやパッケージの警告ゼロで通ります。公式サンプルのエラー修正や古い `pLaTeX` 設定は不要です。
- **修士・博士別の配布：** 自分の学位に必要なファイルだけを収録（課題研究報告書は修士版で `degree=rp` に変更）。片面・両面（`oneside` / `twoside`）、表紙の審査委員欄（`examiners=true`）、協働教育プログラム注記も 1 行で切り替えられます。博士版は博士表紙と 1 ページ 10 pt 英文要旨が標準設定済みで、`main.tex`・`phd-abstract.tex`・`phd-hearing.tex` が共通の `metadata.tex` を参照します。
- **長文執筆とエディタ連携に強い構成：** メタデータ・各章・図・参考文献・研究業績を分割管理。`main.tex` を開けば Overleaf のアウトラインに全章が表示され、各子ファイルの `% !TEX` 指定により VS Code / TeXstudio / TeXShop からもそのままビルドと SyncTeX ジャンプができます。
- **モダンな参考文献・研究業績管理（`biblatex` + Biber）：** `\bibitem` の手入力ではなく `references.bib` から UTF-8 のまま IEEE 形式で自動生成。`publications.bib` からは種別ごとの `[P1]` 研究業績一覧を自動出力し、本論文と公聴会用概要で共有できます。
- **最新 LaTeX スタックと PDF/A-2b 出力：** LaTeX3 標準の `\DocumentMetadata` によるフォント完全埋め込み PDF/A-2b（JAIST の電子提出要件に準拠）、保守終了した `cleveref` の代替となる `zref-clever`（`\zcref`）、`microtype` による微調整に加え、`booktabs` + `siunitx` の表・TikZ 図・数式・アルゴリズム・コード・略語一覧の例を同梱しています。
