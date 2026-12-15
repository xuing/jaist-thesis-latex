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

对照 [JAIST 官方模板](https://www.jaist.ac.jp/education/degree-private/documents.html) 与学位申请要项（硕士：[英文](https://www.jaist.ac.jp/education/degree-private/data/m.as-guide-e.pdf) / [日文](https://www.jaist.ac.jp/education/degree-private/data/m.as-guide.pdf)；博士：[英文](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide-e.pdf) / [日文](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide.pdf)），本模板保留官方封面结构与装订顺序，同时省去常见折腾：

- 上传 Overleaf 或本地直接出 PDF，0 警告，在 TeX Live 2025+ 与 Overleaf 上自动输出 PDF/A-2b。
- 硕博分包（博士包含 1 页英文要旨与公听会概要），一行切换课题研究报告、双面装订、草稿模式与协同教育项目声明。
- 分章目录结构，在 Overleaf 打开 `main.tex` 可用左侧大纲跳章节，本地编辑器支持任意子文件直接编译与跳转。
- 自动生成 IEEE 格式参考文献与按类别分组的 `[P1]` 个人发表列表，博士主论文与公听会概要共享同一份文件。
- 内置 PDF 书签、图表章节公式自动交叉引用，以及无条目时自动隐藏的缩写表与符号表。
- 示例章节直接覆盖图片、子图、三线表、公式、定理、伪代码与代码高亮的常用写法。

本项目受 [linwest/JAISTthesisLaTeX](https://github.com/linwest/JAISTthesisLaTeX) 启发，结合新版 TeX Live、Overleaf 与现行 JAIST 学位申请要项进行了更新与完善。
