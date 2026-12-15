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

[JAIST 公式テンプレート](https://www.jaist.ac.jp/education/degree-private/documents.html) は約 60 行の `.tex` ファイルが 1 つあるだけで、参考文献設定も PDF しおりも章分割も、博士用の要旨・公聴会ファイルもありません。そのまま書き始めると、執筆前の環境整備だけで何日もかかります。

本テンプレートは最新の学位申請要項（修士：[英語](https://www.jaist.ac.jp/education/degree-private/data/m.as-guide-e.pdf) / [日本語](https://www.jaist.ac.jp/education/degree-private/data/m.as-guide.pdf)、博士：[英語](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide-e.pdf) / [日本語](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide.pdf)）に合わせて表紙と製本順を揃えてあり、ZIP を開いたらすぐ執筆に入れます。

- Overleaf でもローカルでも警告ゼロでビルドでき、提出用の PDF/A-2b を自動出力します（TeX Live 2025+ / Overleaf）。
- 修士・博士でパッケージを分けており、博士版には 1 ページ英文要旨と公聴会用概要も同梱しています。
- 章ごとにファイルを分割済みで、`main.tex` から Overleaf のアウトライン移動やエディタの SyncTeX ジャンプが使えます。
- IEEE 形式の参考文献と種別ごとの `[P1]` 研究業績一覧を自動生成し、博士論文と公聴会用概要で 1 つのファイルを共有できます。
- PDF しおり、自動相互参照、未使用時は自動で隠れる略語表・記号表に加え、図・表・数式・定理・アルゴリズム・コードの実例を収録しています。
- 課題研究報告書、両面製本、草稿モード、色付きリンク、協働教育プログラム注記を 1 行で切り替えられます。

[linwest/JAISTthesisLaTeX](https://github.com/linwest/JAISTthesisLaTeX) に着想を得て、最新の TeX Live・Overleaf と現行の JAIST 学位申請要項に合わせて更新・改良しました。
