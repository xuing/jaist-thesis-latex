# JAIST 学位论文 LaTeX 模板

[English](README.md) | 中文 | [日本語](README.ja.md)

适用于日本北陆先端科学技术大学院大学（JAIST）硕士论文、硕士课题研究报告和博士论文的非官方英文与日文 LaTeX 模板。

## 下载

从 [最新 Release](https://github.com/xuing/jaist-thesis-latex/releases/latest) 按学位与语言下载对应压缩包：

| | 硕士论文 / 课题研究报告 | 博士论文 |
| --- | --- | --- |
| **英文**（`pdfLaTeX` / `LuaLaTeX`） | [`jaist-thesis-en-master.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en-master.zip) | [`jaist-thesis-en-phd.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-en-phd.zip) |
| **日文**（`LuaLaTeX`） | [`jaist-thesis-ja-master.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja-master.zip) | [`jaist-thesis-ja-phd.zip`](https://github.com/xuing/jaist-thesis-latex/releases/latest/download/jaist-thesis-ja-phd.zip) |

## 使用方法

### 编译方式（二选一）

- **Overleaf：** 上传对应压缩包后直接点击 **Recompile**。日文包内置的 `latexmkrc` 会自动调用 LuaLaTeX，不需要手动改编译器设置。
- **本地编译：** 解压后直接运行 `latexmk`（生成 `main.pdf`）；或克隆仓库后运行 `make`（输出到 `build/en/*` 与 `build/ja/*`，也可单独执行 `make english`、`make japanese`、`make dist`）。

### 撰写论文

1. 在 `metadata.tex` 中填写论文题目、学号、导师、研究室、专业领域、日期和关键词（协同教育项目学生可取消 `\jaistCollabUniv{...}` 的注释）。
2. 在 `chapters/00_abstract.tex` 到 `chapters/99_appendix.tex` 中编写正文，把参考文献写入 `references.bib`，个人发表记录写入 `publications.bib`。
3. 撰写硕士课题研究报告时，在 `main.tex` 顶部把 `degree=msc` 改为 `degree=rp` 即可。

## 博士学位申请配套文档

英文与日文博士包均遵循 JAIST 官方博士学位申请要项的格式要求（[英文要项](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide-e.pdf) / [日文要项](https://www.jaist.ac.jp/education/degree-private/data/d.as-guide.pdf)），并内置两个共享 `metadata.tex`、`chapters/00_abstract.tex` 与 `publications.bib` 的独立入口：

- `phd-abstract.tex` —— 1 页英文要旨独立 PDF（`latexmk phd-abstract.tex`）。
- `phd-hearing.tex` —— 公听会用博士学位论文概要模板（`latexmk phd-hearing.tex`）。

## 为什么选择本模板而非学校官方模板

JAIST 在 [学位申请文档页面](https://www.jaist.ac.jp/education/degree-private/documents.html) 提供了官方模板。本仓库沿用官方版式与学位申请格式，并按现代 LaTeX 最佳实践做了整理：

- **Overleaf 免配置 + 零警告编译：** 任意压缩包上传 Overleaf 直接出 PDF（日文自动切到 LuaLaTeX，并已对齐日本 JST 时区），本地直接运行 `latexmk` 即可，全程 0 字体/宏包警告，不用修官方示例报错，也不用折腾老式 `pLaTeX`。
- **硕博独立分包：** 只下载自己学位需要的文件（课题研究报告在硕士包里把 `degree=msc` 改为 `degree=rp`）。一行可切换单双面（`oneside` / `twoside`）、封面审查委员栏（`examiners=true`）与协同教育项目声明；博士包默认配好博士封面和 1 页 10 pt 英文要旨，并让 `main.tex`、`phd-abstract.tex`、`phd-hearing.tex` 共享同一份 `metadata.tex`。
- **顺手的长文目录与编辑器体验：** 元数据、各章正文、图片、参考文献与个人发表分文件管理；Overleaf 打开 `main.tex` 可直接用左侧大纲跳转各章，子文件已配好 `% !TEX` 指令，在 VS Code / TeXstudio / TeXShop 里改任意章节都能直接编译并 SyncTeX 跳转。
- **现代参考文献与发表列表（`biblatex` + Biber）：** 用 `references.bib` 自动生成原生 UTF-8 的 IEEE 参考文献（告别手写 `\bibitem`），并用 `publications.bib` 按期刊/会议自动分组生成 `[P1]` 个人发表列表，主论文和公听会概要自动同步。
- **现代 LaTeX 技术栈与 PDF/A-2b 归档输出：** 基于 LaTeX3 原生 `\DocumentMetadata` 生成 100% 嵌入字体的 PDF/A-2b（符合 JAIST 电子提交规范），采用 `zref-clever`（`\zcref`）替代已停止维护的 `cleveref`，启用 `microtype` 微排版，并附带 `booktabs` + `siunitx` 学术表格、TikZ 矢量图、公式、伪代码、代码高亮和缩写表示例。
