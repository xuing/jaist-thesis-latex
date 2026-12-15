# JAIST 学位論文 LaTeX テンプレート

[English](README.md) | [中文](README.zh-CN.md) | 日本語

北陸先端科学技術大学院大学（JAIST）向けの非公式英語・日本語 LaTeX テンプレートです。修士論文・課題研究報告書・博士論文に対応します。

## ダウンロード

| | 修士 / 課題研究 | 博士 |
| --- | --- | --- |
| 英語 | [`jaist-thesis-en-master.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en-master.zip) | [`jaist-thesis-en-phd.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en-phd.zip) |
| 日本語 | [`jaist-thesis-ja-master.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja-master.zip) | [`jaist-thesis-ja-phd.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja-phd.zip) |

## 使い方

- **Overleaf。** ZIP をアップロードして **Recompile** を押します。
- **ローカル。** ZIP を展開して `latexmk` を実行します（クローンした場合は `make`）。

`metadata.tex` を編集し、`chapters/` に本文、`references.bib` に参考文献、`publications.bib` に研究業績を書きます。課題研究報告書は `main.tex` の `degree=msc` を `degree=rp` に変更します。

## 博士向け付属ファイル

JAIST 公式の博士学位申請要項（[英語](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide-e.pdf) / [日本語](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide.pdf)）に準拠し、博士版には 2 つの独立ファイルを同梱しています。

- `phd-abstract.tex`（1 ページ英文要旨）
- `phd-hearing.tex`（公聴会用論文概要）

## 公式テンプレートではなく本テンプレートを使う理由

[JAIST 公式テンプレート](https://www.jaist.ac.jp/education/degree-private/documents.html) の表紙構成と製本順序を保ちながら、執筆時の手間を減らしています。

- 4 つの ZIP はいずれも Overleaf・ローカル環境でそのまま警告ゼロでビルドできます。
- 修士・博士別パッケージに加え、両面印刷・表紙の審査委員欄・協働教育プログラム注記を 1 行で切り替えられます。
- 章ごとに分割した構成で、`main.tex` から Overleaf のアウトライン移動やエディタの SyncTeX ジャンプが使えます。
- 参考文献と種別ごとの `[P1]` 研究業績一覧を自動生成し、本論文と公聴会用概要で共有できます。
- PDF/A-2b 出力（TeX Live 2025+ / Overleaf）、しおり、自動相互参照に加え、図表・数式・アルゴリズム・コード・略語一覧の例を収録しています。
