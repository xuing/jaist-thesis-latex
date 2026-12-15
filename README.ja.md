# JAIST 学位論文 LaTeX テンプレート

[English](README.md) | [中文](README.zh-CN.md) | 日本語

JAIST 向けの非公式学位論文 LaTeX テンプレートです。

## ダウンロード

| | 修士 / 課題研究 | 博士 |
| --- | --- | --- |
| 英語 | [`jaist-thesis-en-master.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en-master.zip) | [`jaist-thesis-en-phd.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en-phd.zip) |
| 日本語 | [`jaist-thesis-ja-master.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja-master.zip) | [`jaist-thesis-ja-phd.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja-phd.zip) |

## 使い方

- **Overleaf。** ZIP をアップロードして **Recompile** を押します。
- **ローカル。** ZIP を展開して `latexmk` を実行します（クローンした場合は `make`）。

主なファイル：

- `main.tex`（メインファイル：オプション設定・マクロ・略語/記号定義・章構成）
- `metadata.tex`（論文題目・氏名・指導教員などの書誌情報）
- `chapters/`（要旨と各章の本文）
- `figures/`（画像・TikZ ベクタ図）
- `references.bib`（参考文献）
- `publications.bib`（研究業績一覧）
- `phd-abstract.tex`（博士版のみ：1 ページ英文要旨）
- `phd-hearing.tex`（博士版のみ：公聴会用論文概要）

課題研究報告書は `main.tex` の `degree=msc` を `degree=rp` に変更します。

## 公式テンプレートではなく本テンプレートを使う理由

[JAIST 公式テンプレート](https://www.jaist.ac.jp/education/degree-private/documents.html) と学位申請要項（修士：[英語](https://www.jaist.ac.jp/education/degree-private/data/m.as-guide-e.pdf) / [日本語](https://www.jaist.ac.jp/education/degree-private/data/m.as-guide.pdf)、博士：[英語](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide-e.pdf) / [日本語](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide.pdf)）に沿った表紙構成と製本順序を保ちながら、執筆時の手間を減らしています。

- 4 つの ZIP はいずれも Overleaf・ローカル環境でそのまま警告ゼロでビルドできます。
- 修士・博士別パッケージに加え、両面印刷・表紙の審査委員欄・協働教育プログラム注記を 1 行で切り替えられます。
- 章ごとに分割した構成で、`main.tex` から Overleaf のアウトライン移動やエディタの SyncTeX ジャンプが使えます。
- 参考文献と種別ごとの `[P1]` 研究業績一覧を自動生成し、本論文と公聴会用概要で共有できます。
- PDF/A-2b 出力（TeX Live 2025+ / Overleaf）、しおり、自動相互参照に加え、図表・数式・アルゴリズム・コード・略語一覧の例を収録しています。
