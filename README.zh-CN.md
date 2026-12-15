# JAIST 学位论文 LaTeX 模板

[English](README.md) | 中文 | [日本語](README.ja.md)

适用于日本北陆先端科学技术大学院大学（JAIST）硕士论文、硕士课题研究报告和博士论文的非官方英文与日文 LaTeX 模板。

## 下载

从 [最新 Release](https://github.com/xuing/jaist-thesis-latex/releases/latest) 下载模板压缩包：

- **英文（`english/`）：** [`jaist-thesis-en.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en.zip)（支持 `pdfLaTeX` 与 `LuaLaTeX`）
- **日文（`japanese/`）：** [`jaist-thesis-ja.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja.zip)（`LuaLaTeX`，`ltjsreport` + 原ノ味フォント）

## 使用方法

### 编译方式（二选一）

- **Overleaf：** 上传 `jaist-thesis-en.zip` 或 `jaist-thesis-ja.zip` 后直接点击 **Recompile**。日文包内置的 `latexmkrc` 会自动调用 LuaLaTeX，不需要手动改编译器设置。
- **本地编译：** 解压后直接运行 `latexmk`（生成 `main.pdf`）；或克隆仓库后运行 `make`（输出到 `build/en/*` 与 `build/ja/*`，也可单独执行 `make english`、`make japanese`、`make dist`）。

### 撰写论文

1. 在 `metadata.tex` 中填写论文题目、学号、导师、研究室、专业领域、日期和关键词（协働教育项目学生可取消 `\jaistCollabUniv{...}` 的注释）。
2. 在 `main.tex` 顶部切换 `degree=msc`（硕士论文）、`degree=rp`（课题研究报告）或 `degree=phd`（博士论文）。
3. 在 `chapters/00_abstract.tex` 到 `chapters/99_appendix.tex` 中编写正文，把参考文献写入 `references.bib`，个人发表记录写入 `publications.bib`。

## 博士学位申请配套文档

`english/` 与 `japanese/` 均已完整遵循 JAIST 官方博士学位申请要项的排版与格式要求（[英文要项](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide-e.pdf) / [日文要项](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide.pdf)），并额外提供两个共享 `metadata.tex`、`chapters/00_abstract.tex` 与 `publications.bib` 的独立入口：

- `phd-abstract.tex` —— 1 页英文要旨独立 PDF（`latexmk phd-abstract.tex`）。
- `phd-hearing.tex` —— 公听会用博士学位论文概要模板（`latexmk phd-hearing.tex`）。

## 和学校官方模板的区别

JAIST 在 [学位申请文档页面](https://www.jaist.ac.jp/education/degree-private/documents.html) 提供了官方 Word / LaTeX 模板。本仓库沿用官方的 A4 版式、封面结构、装订顺序和博士要项格式，与官方 TeX 模板（`thesis(E).tex` / `thesis(J).tex`）的具体区别如下：

| | 官方 LaTeX 模板（`thesis(E).tex` / `thesis(J).tex`） | 本模板（`english/` / `japanese/`） |
| --- | --- | --- |
| 编译环境 | `thesis(E).tex` 写死了 `[dvipdfmx]`，还引用了包里没有的 `boltzmann.jpg`；`thesis(J).tex` 用的是旧 `jreport` / `pLaTeX` | 英文版直接跑 `pdfLaTeX` 或 `LuaLaTeX`；日文版用 `LuaLaTeX`（`ltjsreport` + 原ノ味フォント），Overleaf 和本地 TeX Live 都能直接编译 |
| 学位切换 | 封面字样得手动改，没有单独的博士要旨和公听会概要模板 | 在 `main.tex` 里改一行 `degree=msc` / `rp` / `phd` 即可，博士封面和 1 页 10 pt 英文要旨自动生效，另附 `phd-abstract.tex` 和 `phd-hearing.tex` |
| 目录结构 | 封面、摘要、正文和参考文献全堆在一个 `.tex` 文件里 | 元数据放在 `metadata.tex`，各章拆到 `chapters/`（`00_abstract`–`99_appendix`） |
| 参考文献 | 手写 `\bibitem`，没有个人发表列表 | 用 Biber + IEEE 格式管理 `references.bib`，并在 `publications.bib` 里按类别生成 `[P1]` 发表列表 |
| 输出与常用宏 | 普通 PDF | 支持 PDF/A-2b（环境带 `pdfmanagement` 时），配好 PDF 书签、`\zcref` 交叉引用，以及图表、公式、伪代码、代码高亮和缩写表写法示例 |
