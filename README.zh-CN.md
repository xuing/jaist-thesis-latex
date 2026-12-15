# JAIST 学位论文 LaTeX 模板

[English](README.md) | 中文 | [日本語](README.ja.md)

北陆先端科学技术大学院大学（JAIST）非官方英文与日文 LaTeX 模板，支持硕士论文、课题研究报告与博士论文。

## 下载

| | 硕士 / 课题研究 | 博士 |
| --- | --- | --- |
| 英文 | [`jaist-thesis-en-master.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en-master.zip) | [`jaist-thesis-en-phd.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en-phd.zip) |
| 日文 | [`jaist-thesis-ja-master.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja-master.zip) | [`jaist-thesis-ja-phd.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja-phd.zip) |

## 使用方法

- **Overleaf。** 上传压缩包，直接点 **Recompile**。
- **本地。** 解压后运行 `latexmk`（克隆仓库则运行 `make`）。

填好 `metadata.tex`，在 `chapters/` 下写正文，参考文献放 `references.bib`，个人发表放 `publications.bib`。写硕士课题研究报告时，把 `main.tex` 里的 `degree=msc` 改成 `degree=rp`。

## 博士配套文档

遵循 JAIST 官方博士学位申请要项（[英文](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide-e.pdf) / [日文](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide.pdf)），博士包另含两个独立文档：

- `phd-abstract.tex`（1 页英文要旨）
- `phd-hearing.tex`（公听会论文概要）

## 为什么选择本模板而非学校官方模板

对照 [JAIST 官方模板](https://www.jaist.ac.jp/education/degree-private/documents.html)，本模板保留官方封面结构与装订顺序，省去常见折腾：

- 四套压缩包上传 Overleaf 或本地直接出 PDF，0 警告。
- 硕博分包，一行切换单双面、封面审查委员栏与协同教育项目声明。
- 分章目录结构，Overleaf 打开 `main.tex` 可直接用左侧大纲跳章节，本地编辑器支持子文件直接编译与跳转。
- 参考文献与 `[P1]` 个人发表列表按类别自动生成，主论文与公听会概要同步。
- 自动输出 PDF/A-2b（TeX Live 2025+ / Overleaf），带书签、自动交叉引用及图表、公式、伪代码、代码高亮与缩写表示例。
