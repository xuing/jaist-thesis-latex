# JAIST 学位論文 LaTeX テンプレート

[English](README.md) | [中文](README.zh-CN.md) | 日本語

JAIST の修士論文・課題研究報告書・博士論文（英語）向けの非公式 LaTeX テンプレートです。

## 使い方

[最新リリース](https://github.com/xuing/jaist-thesis-latex/releases/latest)から [`jaist-thesis-template.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-template.zip) をダウンロードし、Overleaf にアップロードして **Recompile** をクリックしてください。

ローカル環境では、展開先ディレクトリで `latexmk main.tex` を実行すると `main.pdf` が、リポジトリをクローンして `make` を実行すると `build/main.pdf` が生成されます。

## 論文の編集手順

1. [`metadata.tex`](metadata.tex) にタイトル・氏名・学籍番号・指導教員を設定します。
2. [`main.tex`](main.tex) 先頭で学位区分を `degree=msc`（既定：修士論文）、`degree=rp`（課題研究報告書）、`degree=phd`（博士論文）から選びます。
3. [`chapters/`](chapters/) に各章を執筆し、参考文献を [`references.bib`](references.bib)、研究業績を [`publications.bib`](publications.bib) に追記します。

## 公式テンプレートとの違い

JAIST は[学位申請書類ページ](https://www.jaist.ac.jp/education/degree-private/documents.html)で Word および LaTeX の公式テンプレートを配布しています。公式の英語 LaTeX テンプレート（`thesis(E).tex`）は単一ファイルの必要最小限の `report` 雛形です。本テンプレートは JAIST の表紙構成を踏まえつつ、論文執筆に必要な設定を整えています。

| 項目 | 公式 `thesis(E).tex` | 本テンプレート |
| --- | --- | --- |
| コンパイル環境 | `[dvipdfmx]` 指定と未同梱の `boltzmann.jpg` があり、既定の `pdfLaTeX` でエラーになる | `pdfLaTeX` と `LuaLaTeX` の両方に対応し、Overleaf でもローカルでもそのままコンパイル可能 |
| 学位区分 | 修士論文・課題研究報告書のみ対応（表紙の文言を手動編集） | `degree=msc` / `degree=rp` / `degree=phd` で切替可能（10 pt の博士論文要旨にも対応） |
| ファイル構成 | 表紙・要旨・各章・参考文献が 1 ファイルに混在 | `metadata.tex` と章の順に番号を付けた `chapters/`（`00_abstract`〜`99_appendix`）に分離 |
| 文献管理・業績一覧 | `\bibitem` による手書き管理、研究業績一覧なし | Biber/IEEE 形式の自動引用（`references.bib`）と `[P1]` 番号付きの分類済み業績一覧（`publications.bib`） |
| 提出・執筆向け機能 | 通常の PDF のみ（しおり・リンク・各種パッケージ未設定） | PDF/A-2b 出力（`pdfmanagement` 利用可能環境）・クリック可能な PDF しおりに加え、図表・数式・アルゴリズム・コード・略語の実例を同梱 |

最終提出前には、必ず提出年度の JAIST 公式要項を確認してください。
