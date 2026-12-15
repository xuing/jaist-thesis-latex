# JAIST 学位论文 LaTeX 模板

[English](README.md) | 中文 | [日本語](README.ja.md)

JAIST 非官方学位论文 LaTeX 模板。

## 下载

| | 硕士 / 课题研究 | 博士 |
| --- | --- | --- |
| 英文 | [`jaist-thesis-en-master.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en-master.zip) | [`jaist-thesis-en-phd.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en-phd.zip) |
| 日文 | [`jaist-thesis-ja-master.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja-master.zip) | [`jaist-thesis-ja-phd.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja-phd.zip) |

## 使用方法

- **Overleaf。** 上传压缩包，直接点 **Recompile**。
- **本地。** 解压后运行 `latexmk`（克隆仓库则运行 `make`）。

主要文件：

- `main.tex`（主入口：选项开关、自定义宏、缩写/符号定义与章节顺序）
- `metadata.tex`（论文题目、作者、导师等元数据）
- `chapters/`（摘要与各章正文）
- `figures/`（图片与矢量图）
- `references.bib`（参考文献）
- `publications.bib`（个人发表列表）
- `phd-abstract.tex`（仅博士包：1 页英文要旨）
- `phd-hearing.tex`（仅博士包：公听会论文概要）

写硕士课题研究报告时，把 `main.tex` 里的 `degree=msc` 改成 `degree=rp`。

## 为什么选择本模板而非学校官方模板

[JAIST 官方模板](https://www.jaist.ac.jp/education/degree-private/documents.html) 只有一个约 60 行的 `.tex` 文件：没有参考文献配置、没有 PDF 书签、没有分章结构，也没有博士英文要旨和公听会概要，拿它写论文光配模板就能折腾好几天。

本模板按最新学位申请要项（硕士：[英文](https://www.jaist.ac.jp/education/degree-private/data/m.as-guide-e.pdf) / [日文](https://www.jaist.ac.jp/education/degree-private/data/m.as-guide.pdf)；博士：[英文](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide-e.pdf) / [日文](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide.pdf)）对齐了封面和装订顺序，下完压缩包就能直接写正文：

- 上传 Overleaf 或本地直接编译，0 警告，自动输出符合提交要求的 PDF/A-2b（TeX Live 2025+ / Overleaf）。
- 硕博分包，博士版直接带齐 1 页英文要旨和公听会概要。
- 按章拆分文件，Overleaf 从 `main.tex` 可用左侧大纲跳章节，本地编辑器支持任意子文件编译与正反向跳转。
- 自动生成 IEEE 参考文献和按类别分组的 `[P1]` 个人发表列表，博士主论文与公听会概要改一份就行。
- 配好了 PDF 书签、自动交叉引用、没用到自动隐藏的缩写/符号表，以及图、表、公式、定理、伪代码、代码高亮示例。
- 课题研究报告、双面装订、草稿模式（日期条 + `\TODO`）、彩色链接、协同教育项目声明全是一行切换。

受 [linwest/JAISTthesisLaTeX](https://github.com/linwest/JAISTthesisLaTeX) 启发，面向新版 TeX Live、Overleaf 和现行 JAIST 学位申请要项重新整理与完善。
