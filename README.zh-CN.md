# JAIST 论文 LaTeX 模板

[English](README.md) | 中文 | [日本語](README.ja.md)

适用于 JAIST 硕士与博士英文学位论文的非官方 LaTeX 模板。

## 使用方法

从 [最新 Release](https://github.com/xuing/jaist-thesis-latex/releases/latest) 下载 [`jaist-thesis-template.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-template.zip)，上传到 Overleaf 后点击 **Recompile**。

本地编译可在解压目录运行 `latexmk main.tex` 生成 `main.pdf`，或克隆仓库后运行 `make` 生成 `build/main.pdf`。

## 编写论文

1. 在 [`metadata.tex`](metadata.tex) 中填写论文标题、姓名、学号和导师信息。
2. 在 [`main.tex`](main.tex) 顶部设置学位类型：`degree=msc`（默认，硕士论文）、`degree=rp`（课题研究报告）或 `degree=phd`（博士论文）。
3. 在 [`chapters/`](chapters/) 中撰写各章内容，并在 [`references.bib`](references.bib) 与 [`publications.bib`](publications.bib) 中维护参考文献和发表列表。

## 为什么使用这个模板

JAIST 在 [学位申请材料页面](https://www.jaist.ac.jp/education/degree-private/documents.html) 提供了官方 Word 和 LaTeX 模板。官方英文 LaTeX 模板（`thesis(E).tex`）只是一个极简的单文件 `report` 骨架。本模板沿用 JAIST 封面结构，并补齐了撰写完整学位论文所需的配置：

| 项目 | 官方 `thesis(E).tex` | 本模板 |
| --- | --- | --- |
| 编译与引擎 | 使用 `[dvipdfmx]` 并引用缺失的 `boltzmann.jpg`，默认 `pdfLaTeX` 无法编译 | 同时支持 `pdfLaTeX` 和 `LuaLaTeX`，Overleaf 与本地均可直接编译 |
| 学位类型 | 仅涵盖硕士论文或课题研究报告，需手动删改封面文字 | 通过 `degree=msc`、`degree=rp`、`degree=phd` 参数切换（含 10 pt 博士摘要格式） |
| 文件结构 | 封面、摘要、各章和参考文献全部放在单个文件中 | 拆分 `metadata.tex` 与按阅读顺序编号的 `chapters/`（`00_abstract` 至 `99_appendix`） |
| 引用与发表列表 | 手动编写 `\bibitem`，无发表列表 | 使用 Biber/IEEE 自动生成参考文献（`references.bib`），并按类别自动生成 `[P1]` 发表列表（`publications.bib`） |
| 提交与写作配置 | 普通 PDF，无书签、超链接或科研宏包 | 支持 PDF/A-2b 输出（需环境具备 `pdfmanagement`）和可点击书签，并附带图表、公式、算法、代码块与缩略语示例 |

提交前，请核对当年的 JAIST 官方要求。
