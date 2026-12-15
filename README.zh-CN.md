# JAIST 学位论文 LaTeX 模板

[English](README.md) | 中文 | [日本語](README.ja.md)

适用于日本北陆先端科学技术大学院大学（JAIST）硕士论文、硕士课题研究报告和博士论文的非官方**英文**与**日文** LaTeX 模板。

## 下载

直接从 [最新 Release](https://github.com/xuing/jaist-thesis-latex/releases/latest) 下载精简压缩包（每个压缩包仅包含写作与编译所需的 18 个文件，可直接上传 Overleaf）：

- **英文模板（`english/`）**：[`jaist-thesis-en.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en.zip) —— 支持 `pdfLaTeX`（默认）与 `LuaLaTeX`。
- **日文模板（`japanese/`）**：[`jaist-thesis-ja.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja.zip) —— 基于 `LuaLaTeX`（`ltjsreport` + 原ノ味フォント）。

## 使用方法

1. **Overleaf：** 上传 `jaist-thesis-en.zip` 或 `jaist-thesis-ja.zip`。**英文版**直接点击 **Recompile**；**日文版**先在 **Menu → Compiler** 中选择 **LuaLaTeX**，再点击 **Recompile**。
2. **本地编译：** 解压压缩包后运行 `latexmk main.tex`（生成 `main.pdf`）；或克隆仓库后运行 `make`（在 `build/en/*` 与 `build/ja/*` 独立目录中构建各目标，也可单独运行 `make english`、`make japanese`、`make dist`）。
3. 在 `metadata.tex` 中修改论文题目、学号、导师、研究室、专业领域、日期和关键词（协働教育项目学生可取消 `\jaistCollabUniv{...}` 的注释）。
4. 在 `main.tex` 顶部按需切换 `degree=msc`（硕士论文）、`degree=rp`（课题研究报告）或 `degree=phd`（博士论文）。
5. 在 `chapters/00_abstract.tex` 到 `chapters/99_appendix.tex` 中撰写正文，将参考文献填入 `references.bib`，个人发表记录填入 `publications.bib`。

## 博士学位申请配套文档

`english/` 与 `japanese/` 均已按 JAIST 博士学位申请要项对齐（博士封面 `[专业领域]` 方括号、导师不写职名、1 页 10 pt / 约 45 行英文要旨与 5 个及以上关键词、以及协働教育项目官方原句声明），并额外提供两个共享 `metadata.tex`、`chapters/00_abstract.tex` 与 `publications.bib` 的独立入口：

- `phd-abstract.tex` —— 答辩通过后单独提交的 1 页英文要旨 PDF（`latexmk phd-abstract.tex`）。
- `phd-hearing.tex` —— 公听会用博士学位论文概要模板（目标约 4 页，内置第 1–3 部标准结构，`latexmk phd-hearing.tex`）。

提交注意事项：
- **博士申请者：** 官方 Form 1–4（其中 Form 3–4 视条件提交）需在初次学位申请阶段准备；答辩通过后需按学校要求将最终 PDF 重命名为 `paper, <学号>, <姓名>.pdf` 与 `abstract, <学号>, <姓名>.pdf`，并另行提交学校要求的 Word 版要旨（`.docx`）。
- **硕士申请者：** 官方硕士申请要项要求使用学校提供的模板（另含按专业区分的发表概要 synopsis 模板），并提交信息公开承诺书（Form 5）及适用时的独立要旨。本仓库为参照官方规则实现的非官方社区模板，如导师或院系要求严格使用学校原版模板文件，请先确认。

## 为什么选择本模板而非学校官方模板

JAIST 在 [学位申请文档页面](https://www.jaist.ac.jp/education/degree-private/documents.html) 提供了官方论文模板。本仓库在完整遵循官方 A4 版式、封面结构、前付け装订顺序及博士要项规范的基础上，解决了旧版官方 TeX 模板（`thesis(E).tex` 与 `thesis(J).tex`）的实际痛点：

| 对比项 | 官方 LaTeX 模板（`thesis(E).tex` / `thesis(J).tex`） | 本模板（`english/` 与 `japanese/`） |
| --- | --- | --- |
| 编译与引擎 | `thesis(E).tex` 硬编码 `[dvipdfmx]` 且引用未打包的 `boltzmann.jpg`；`thesis(J).tex` 依赖旧式 `jreport`/`pLaTeX` | 英文版开箱支持 `pdfLaTeX` 与 `LuaLaTeX`；日文版采用现代 `LuaLaTeX`（`ltjsreport` + 原ノ味フォント），兼容 Overleaf 与本地 TeX Live |
| 学位与博士流程 | 需手动改封面文字，不含博士要旨和公听会概要模板 | 一行切换 `degree=msc` / `rp` / `phd`，自动适配博士封面与 1 页 10 pt 英文要旨，附带 `phd-abstract.tex` 与 `phd-hearing.tex` |
| 文件结构 | 封面、摘要、各章与参考文献混在单个 `.tex` 文件中 | 拆分为独立 `english/`、`japanese/` 目录，`metadata.tex` 与编号章节（`00_abstract`–`99_appendix`）清晰分离 |
| 参考文献与发表列表 | 手写 `\bibitem`，不含个人发表列表 | Biber / IEEE 自动管理参考文献（`references.bib`），按类别自动生成 `[P1]` 编号发表列表（`publications.bib`） |
| 归档与写作支持 | 仅输出普通 PDF | 在提供 `pdfmanagement` 时支持 PDF/A-2b 归档标准，内置可点击书签与交叉引用（`\zcref`），预置三线表、TikZ 矢量图、公式、伪代码、代码高亮与术语表 |
