%% jaist-thesis-ja.cls — Unofficial Japanese JAIST Thesis & Dissertation Class (LuaLaTeX)
%% Options:
%%   degree=msc|rp|phd            (default: msc)
%%   mode=thesis|abstract|hearing (default: thesis)
%%   layout=oneside|twoside       (default: oneside; thesis mode only)
%%   bindingoffset=<dim>          (default: 5mm when twoside, 0mm when oneside)
%%   status=final|draft           (default: final; adds top DRAFT banner and visible \TODO notes)
%%   colorlinks=false|true        (default: false; false = black links, true = colored links)
%%   glsreset=none|chapter        (default: none; chapter resets glossary first-use expansion each chapter)

\NeedsTeXFormat{LaTeX2e}[2022-06-01]
\ProvidesClass{jaist-thesis-ja}[2026/12/16 v1.3.0 JAIST Japanese Thesis Class]

\RequirePackage{iftex}
\ifluatex\else
  \ClassError{jaist-thesis-ja}{LuaLaTeX is required for the Japanese template}{%
    Set the compiler to LuaLaTeX (Overleaf: Menu -> Compiler -> LuaLaTeX, or run latexmk main.tex).}%
\fi

\ExplSyntaxOn
\tl_new:N   \g__jaist_degree_tl
\tl_new:N   \g__jaist_mode_tl
\tl_new:N   \g__jaist_layout_tl
\tl_new:N   \g__jaist_binding_tl
\tl_new:N   \g__jaist_glsreset_tl
\bool_new:N \g__jaist_draft_bool
\bool_new:N \g__jaist_colorlinks_bool

\tl_gset:Nn \g__jaist_degree_tl   { msc }
\tl_gset:Nn \g__jaist_mode_tl     { thesis }
\tl_gset:Nn \g__jaist_layout_tl   { oneside }
\tl_gset:Nn \g__jaist_binding_tl  { auto }
\tl_gset:Nn \g__jaist_glsreset_tl { none }

\DeclareKeys[jaist-thesis-ja]
  {
    degree .choices:nn = { msc, rp, phd }
      { \tl_gset_eq:NN \g__jaist_degree_tl \l_keys_choice_tl },
    mode .choices:nn = { thesis, abstract, hearing }
      { \tl_gset_eq:NN \g__jaist_mode_tl \l_keys_choice_tl },
    layout .choices:nn = { oneside, twoside }
      { \tl_gset_eq:NN \g__jaist_layout_tl \l_keys_choice_tl },
    bindingoffset .tl_gset:N = \g__jaist_binding_tl,
    status .choices:nn = { final, draft }
      {
        \str_if_eq:VnTF \l_keys_choice_tl { draft }
          { \bool_gset_true:N \g__jaist_draft_bool }
          { \bool_gset_false:N \g__jaist_draft_bool }
      },
    draft .bool_gset:N = \g__jaist_draft_bool,
    draft .default:n = true,
    colorlinks .bool_gset:N = \g__jaist_colorlinks_bool,
    colorlinks .default:n = true,
    glsreset .choices:nn = { none, chapter }
      { \tl_gset_eq:NN \g__jaist_glsreset_tl \l_keys_choice_tl },
    unknown .code:n =
      {
        \ClassError{jaist-thesis-ja}
          {Unknown~option~'\l_keys_key_str'~(valid:~degree,~mode,~layout,~bindingoffset,~status,~colorlinks,~glsreset)}
          {Fix~or~remove~the~option~in~\string\documentclass[...]{jaist-thesis-ja}.}
      },
  }
\ProcessKeyOptions[jaist-thesis-ja]

\NewDocumentCommand{\jaistIfTwoside}{+m+m}
  { \str_if_eq:VnTF \g__jaist_layout_tl { twoside } { #1 } { #2 } }
\NewDocumentCommand{\jaistIfPhD}{+m+m}
  { \str_if_eq:VnTF \g__jaist_degree_tl { phd } { #1 } { #2 } }
\NewDocumentCommand{\jaistIfThesisMode}{+m+m}
  { \str_if_eq:VnTF \g__jaist_mode_tl { thesis } { #1 } { #2 } }
\NewDocumentCommand{\jaistIfAbstractMode}{+m+m}
  { \str_if_eq:VnTF \g__jaist_mode_tl { abstract } { #1 } { #2 } }
\NewDocumentCommand{\jaistIfHearingMode}{+m+m}
  { \str_if_eq:VnTF \g__jaist_mode_tl { hearing } { #1 } { #2 } }
\NewDocumentCommand{\jaistIfDraft}{+m+m}
  { \bool_if:NTF \g__jaist_draft_bool { #1 } { #2 } }
\NewDocumentCommand{\jaistIfColorLinks}{+m+m}
  { \bool_if:NTF \g__jaist_colorlinks_bool { #1 } { #2 } }
\NewDocumentCommand{\jaistIfGlsResetChapter}{+m+m}
  { \str_if_eq:VnTF \g__jaist_glsreset_tl { chapter } { #1 } { #2 } }

\NewDocumentCommand{\jaistBindingOffset}{}
  {
    \str_if_eq:VnTF \g__jaist_binding_tl { auto }
      { \str_if_eq:VnTF \g__jaist_layout_tl { twoside } { 5mm } { 0mm } }
      { \tl_use:N \g__jaist_binding_tl }
  }

\NewExpandableDocumentCommand{\jaistDegreeLabel}{}
  {
    \str_case:Vn \g__jaist_degree_tl
      {
        { msc } { 修士論文 }
        { rp  } { 課題研究報告書 }
        { phd } { 博士論文 }
      }
  }

\NewExpandableDocumentCommand{\jaistSubjectLabel}{}
  {
    \str_case:Vn \g__jaist_mode_tl
      {
        { thesis   } { \jaistDegreeLabel }
        { abstract } { Doctoral~Dissertation~Abstract }
        { hearing  } { 公聴会用博士学位論文概要 }
      }
  }
\ExplSyntaxOff

% Enable PDF/A-2b archival metadata on TeX Live 2025.06+ / 2026
\IfFileExists{pdfmanagement.sty}{%
  \RequirePackage{pdfmanagement}%
  \jaistIfAbstractMode{%
    \SetKeys[document/metadata]{pdfstandard=a-2b,lang=en}%
  }{%
    \SetKeys[document/metadata]{pdfstandard=a-2b,lang=ja}%
  }%
}{}

% ============================================================================
% 1. Base Class, Japanese Fonts & Page Geometry
% ============================================================================
\jaistIfThesisMode{%
  \jaistIfTwoside{%
    \LoadClass[12pt,a4paper,twoside,openright]{ltjsreport}%
  }{%
    \LoadClass[12pt,a4paper,oneside]{ltjsreport}%
  }%
}{%
  \jaistIfAbstractMode{%
    \LoadClass[10pt,a4paper,oneside]{ltjsarticle}%
  }{%
    \LoadClass[11pt,a4paper,oneside]{ltjsarticle}%
  }%
}

\RequirePackage{luatexja-fontspec}
\setmainjfont[
  YokoFeatures={JFM=jlreq},
  TateFeatures={JFM=jlreqv},
  BoldFont=HaranoAjiMincho-Bold.otf,
]{HaranoAjiMincho-Regular.otf}
\setsansjfont[
  YokoFeatures={JFM=jlreq},
  TateFeatures={JFM=jlreqv},
  BoldFont=HaranoAjiGothic-Bold.otf,
]{HaranoAjiGothic-Medium.otf}
\setmonofont{lmmono10-regular.otf}[
  BoldFont=lmmonolt10-bold.otf,
  ItalicFont=lmmono10-italic.otf,
  BoldItalicFont=lmmonolt10-boldoblique.otf,
]

\jaistIfThesisMode{%
  \jaistIfTwoside{%
    \RequirePackage[
      a4paper,
      top=30mm,
      bottom=30mm,
      inner=30mm,
      outer=25mm,
      bindingoffset=\jaistBindingOffset,
      headheight=16pt,
      headsep=18pt,
      footskip=26pt,
    ]{geometry}
    \RequirePackage{emptypage}
  }{%
    \RequirePackage[
      a4paper,
      top=30mm,
      bottom=30mm,
      left=30mm,
      right=30mm,
      headheight=16pt,
      headsep=18pt,
      footskip=26pt,
    ]{geometry}
  }%
}{%
  \jaistIfAbstractMode{%
    \RequirePackage[
      a4paper,
      top=25mm,
      bottom=25mm,
      left=20mm,
      right=20mm,
    ]{geometry}
  }{%
    \RequirePackage[
      a4paper,
      top=20mm,
      bottom=20mm,
      left=20mm,
      right=20mm,
      footskip=22pt,
    ]{geometry}
  }%
}

\RequirePackage{setspace}
\jaistIfThesisMode{%
  \setstretch{1.2}%
}{%
  \jaistIfAbstractMode{%
    \setstretch{1.0}%
  }{%
    \setstretch{1.12}%
  }%
}

% ============================================================================
% 2. Metadata Defaults & Setters (override in metadata.tex)
% ============================================================================
\newcommand{\@jaistTitle}{論文題目}
\newcommand{\@jaistTitleEn}{Your Thesis Title Goes Here}
\newcommand{\@jaistAuthor}{著者 氏名}
\newcommand{\@jaistAuthorEn}{Your Full Name}
\newcommand{\@jaistStudentID}{0000000}
\newcommand{\@jaistSupervisor}{指導教員 氏名}
\newcommand{\@jaistSupervisorTitle}{}
\newcommand{\@jaistLab}{○○研究室}
\newcommand{\@jaistDivision}{先端科学技術専攻}
\newcommand{\@jaistDivisionEn}{Division of Advanced Science and Technology}
\newcommand{\@jaistUniversity}{北陸先端科学技術大学院大学}
\newcommand{\@jaistField}{希望取得学位}
\newcommand{\@jaistDate}{令和XX年3月}
\newcommand{\@jaistKeywords}{}
\newcommand{\@jaistCollabUniv}{}

\newcommand{\jaistTitle}[1]{\renewcommand{\@jaistTitle}{#1}}
\newcommand{\jaistTitleEn}[1]{\renewcommand{\@jaistTitleEn}{#1}}
\newcommand{\jaistAuthor}[1]{\renewcommand{\@jaistAuthor}{#1}}
\newcommand{\jaistAuthorEn}[1]{\renewcommand{\@jaistAuthorEn}{#1}}
\newcommand{\jaistStudentID}[1]{\renewcommand{\@jaistStudentID}{#1}}
\newcommand{\jaistSupervisor}[1]{\renewcommand{\@jaistSupervisor}{#1}}
\newcommand{\jaistSupervisorTitle}[1]{\renewcommand{\@jaistSupervisorTitle}{#1}}
\newcommand{\jaistLab}[1]{\renewcommand{\@jaistLab}{#1}}
\newcommand{\jaistDivision}[1]{\renewcommand{\@jaistDivision}{#1}}
\newcommand{\jaistDivisionEn}[1]{\renewcommand{\@jaistDivisionEn}{#1}}
\newcommand{\jaistUniversity}[1]{\renewcommand{\@jaistUniversity}{#1}}
\newcommand{\jaistField}[1]{\renewcommand{\@jaistField}{#1}}
\newcommand{\jaistDate}[1]{\renewcommand{\@jaistDate}{#1}}
\newcommand{\jaistKeywords}[1]{\renewcommand{\@jaistKeywords}{#1}}
\newcommand{\jaistCollabUniv}[1]{\renewcommand{\@jaistCollabUniv}{#1}}

\newcommand{\@jaistSupervisorFull}{%
  \ifdefempty{\@jaistSupervisorTitle}{%
    \@jaistSupervisor
  }{%
    \@jaistSupervisor\ \@jaistSupervisorTitle
  }%
}

% ============================================================================
% 3. Core Packages (Math, Tables, Figures, Listings, BibLaTeX, Links, Glossary)
% ============================================================================
\RequirePackage{etoolbox}
\RequirePackage[table,svgnames]{xcolor}
\PassOptionsToPackage{final}{graphicx}

\RequirePackage{amsmath}
\RequirePackage{mathtools}
\RequirePackage{amsthm}
\RequirePackage[warnings-off={mathtools-colon,mathtools-overbracket}]{unicode-math}
\setmathfont{Latin Modern Math}
\newcommand{\Eval}[1]{\lBrack #1 \rBrack}

\newcommand{\cmark}{\ensuremath{\checkmark}}
\newcommand{\pmark}{\ensuremath{\triangle}}
\newcommand{\xmark}{\ensuremath{\times}}
\newcommand{\TODO}[1]{\textcolor{red}{\textbf{[TODO: #1]}}}

\RequirePackage{graphicx}
\graphicspath{{figures/}{./}}
\clubpenalty=4000
\widowpenalty=4000
\displaywidowpenalty=4000
\emergencystretch=1em
\renewcommand{\topfraction}{0.85}
\renewcommand{\bottomfraction}{0.75}
\renewcommand{\textfraction}{0.10}
\renewcommand{\floatpagefraction}{0.75}
\setcounter{topnumber}{3}
\setcounter{bottomnumber}{2}
\setcounter{totalnumber}{5}
\RequirePackage{float}
\RequirePackage{booktabs}
\RequirePackage{multirow}
\RequirePackage{array}
\RequirePackage{tabularx}
\RequirePackage{longtable}
\newcommand*\caption@documentclass{standard}
\RequirePackage[labelfont=bf,font=small]{caption}
\RequirePackage{subcaption}
\RequirePackage{tikz}
\usetikzlibrary{arrows.meta,positioning,shapes.geometric,fit,calc}

\RequirePackage{siunitx}
\sisetup{
  mode=text,
  detect-weight=true,
  detect-family=true,
  detect-shape=true,
  table-alignment-mode=format,
  table-number-alignment=center,
  per-mode=symbol,
  group-separator={,},
  group-minimum-digits=4,
}

\RequirePackage{enumitem}
\jaistIfThesisMode{%
  \RequirePackage[chapter]{algorithm}%
}{%
  \RequirePackage{algorithm}%
}
\RequirePackage{algpseudocode}
\floatname{algorithm}{アルゴリズム}
\renewcommand{\listalgorithmname}{アルゴリズム目次}

\RequirePackage{listings}
\RequirePackage{upquote}
\definecolor{jaistCodeBg}{RGB}{248,249,251}
\definecolor{jaistCodeFrame}{RGB}{214,220,229}
\definecolor{jaistCodeKw}{RGB}{20,76,148}
\definecolor{jaistCodeCom}{RGB}{92,108,124}
\definecolor{jaistCodeStr}{RGB}{152,44,44}
\lstdefinestyle{jaistcode}{
  backgroundcolor=\color{jaistCodeBg},
  frame=single,
  rulecolor=\color{jaistCodeFrame},
  basicstyle=\ttfamily\footnotesize,
  keywordstyle=\color{jaistCodeKw}\bfseries,
  commentstyle=\color{jaistCodeCom}\itshape,
  stringstyle=\color{jaistCodeStr},
  numbers=left,
  numberstyle=\tiny\color{jaistCodeCom},
  numbersep=8pt,
  breaklines=true,
  breakatwhitespace=true,
  columns=fullflexible,
  keepspaces=true,
  showstringspaces=false,
  tabsize=2,
  captionpos=b,
  xleftmargin=1.8em,
  framexleftmargin=1.4em,
}
\lstset{style=jaistcode}
\renewcommand{\lstlistingname}{リスト}
\renewcommand{\lstlistlistingname}{リスト目次}
\ExplSyntaxOn
\tl_new:N \l__jaist_code_tl
\cs_new_protected:Npn \__jaist_code:n #1
  {
    \tl_set:Nn \l__jaist_code_tl { #1 }
    \regex_replace_all:nnN { \cD\_ } { \c{_} } \l__jaist_code_tl
    \regex_replace_all:nnN { ( \c{_} | [\.\/\:]+ ) } { \1 \c{allowbreak} } \l__jaist_code_tl
    \mode_if_math:TF
      { \mbox { \ttfamily \l__jaist_code_tl } }
      { \group_begin: \ttfamily \hyphenchar \font = -1 \scan_stop: \l__jaist_code_tl \group_end: }
  }
\cs_new_eq:NN \jaistCodeTypeset \__jaist_code:n
\ExplSyntaxOff
\DeclareRobustCommand{\code}[1]{\texorpdfstring{\jaistCodeTypeset{#1}}{#1}}

\RequirePackage{csquotes}
\RequirePackage{xurl}
\RequirePackage[
  backend=biber,
  style=ieee,
  citestyle=numeric-comp,
  sorting=none,
  defernumbers=true,
  maxbibnames=99,
  isbn=false,
  eprint=true,
  doi=true,
  url=true,
]{biblatex}
\setcounter{biburlnumpenalty}{9000}
\setcounter{biburlucpenalty}{8000}
\setcounter{biburllcpenalty}{8000}
\providecommand{\bibname}{}
\renewcommand{\bibname}{参考文献}
\DefineBibliographyStrings{english}{bibliography={参考文献},references={参考文献}}

\RequirePackage[final,unicode=true,pdfusetitle,colorlinks=true]{hyperref}
\RequirePackage{bookmark}
\bookmarksetup{numbered,open,openlevel=1}

\jaistIfThesisMode{%
  \AddToHook{cmd/@chapter/before}{%
    \addtocontents{loa}{\protect\addvspace{10\p@}}%
    \addtocontents{lol}{\protect\addvspace{10\p@}}%
  }%
  \renewcommand*{\theHalgorithm}{\thechapter.\arabic{algorithm}}%
  \AtBeginDocument{%
    \@ifundefined{theHlstlisting}{}{%
      \renewcommand*{\theHlstlisting}{\thechapter.\arabic{lstlisting}}%
    }%
  }%
}{}

\RequirePackage{zref-clever}
\zcsetup{lang=english,cap=true,abbrev=false,namesep={}}
\zcsetup{pairsep={、},listsep={、},lastsep={、},rangesep={〜},tpairsep={、},tlistsep={、},tlastsep={、}}
\zcRefTypeSetup{page}{Name-sg={},Name-pl={},name-sg={},name-pl={},refbounds={,,,ページ}}
\zcRefTypeSetup{chapter}{Name-sg=第,Name-pl=第,refbounds={,,,章}}
\zcRefTypeSetup{section}{Name-sg=第,Name-pl=第,refbounds={,,,節}}
\zcRefTypeSetup{appendix}{Name-sg=付録,Name-pl=付録}
\zcRefTypeSetup{figure}{Name-sg=図,Name-pl=図}
\zcRefTypeSetup{table}{Name-sg=表,Name-pl=表}
\zcRefTypeSetup{equation}{Name-sg=式,Name-pl=式,refbounds={,(,,)}}
\zcRefTypeSetup{algorithm}{Name-sg=アルゴリズム,Name-pl=アルゴリズム}
\zcRefTypeSetup{listing}{Name-sg=リスト,Name-pl=リスト}
\zcRefTypeSetup{definition}{Name-sg=定義,Name-pl=定義}
\zcRefTypeSetup{property}{Name-sg=性質,Name-pl=性質}
\zcRefTypeSetup{theorem}{Name-sg=定理,Name-pl=定理}
\zcRefTypeSetup{lemma}{Name-sg=補題,Name-pl=補題}
\zcRefTypeSetup{proposition}{Name-sg=命題,Name-pl=命題}
\zcRefTypeSetup{corollary}{Name-sg=系,Name-pl=系}
\zcRefTypeSetup{example}{Name-sg=例,Name-pl=例}
\zcRefTypeSetup{remark}{Name-sg=注意,Name-pl=注意}

\jaistIfThesisMode{%
  \RequirePackage[
    nomain,
    abbreviations,
    symbols,
    nonumberlist,
    nogroupskip,
    toc=true,
    section=chapter,
  ]{glossaries-extra}%
}{%
  \RequirePackage[
    nomain,
    abbreviations,
    symbols,
    nonumberlist,
    nogroupskip,
    toc=false,
    section=section,
  ]{glossaries-extra}%
}
\setabbreviationstyle{long-short}
\newglossarystyle{jaistlist}{
  \setglossarystyle{long}
  \renewenvironment{theglossary}%
    {\begin{longtable}[l]{@{}p{0.18\textwidth}p{0.78\textwidth}@{}}}%
    {\end{longtable}}%
  \renewcommand*{\glossaryheader}{}%
  \renewcommand*{\glsgroupheading}[1]{}%
  \renewcommand*{\glossentry}[2]{%
    \glsentryitem{##1}\glstarget{##1}{\textbf{\glossentryname{##1}}} &
    \glossentrydesc{##1}\glspostdescription\space ##2\tabularnewline
  }%
  \renewcommand*{\glsgroupskip}{}%
}
\setglossarystyle{jaistlist}
\jaistIfThesisMode{%
  \makenoidxglossaries
  \jaistIfGlsResetChapter{%
    \AddToHook{cmd/@chapter/before}{\glsresetall}%
  }{}%
}{}

\jaistIfThesisMode{%
  \theoremstyle{definition}
  \newtheorem{definition}{定義}[chapter]
  \newtheorem{example}{例}[chapter]
  \theoremstyle{plain}
  \newtheorem{theorem}{定理}[chapter]
  \newtheorem{lemma}{補題}[chapter]
  \newtheorem{proposition}{命題}[chapter]
  \newtheorem{property}{性質}[chapter]
  \newtheorem{corollary}{系}[chapter]
  \theoremstyle{remark}
  \newtheorem{remark}{注意}[chapter]
}{%
  \theoremstyle{definition}
  \newtheorem{definition}{定義}[section]
  \newtheorem{example}{例}[section]
  \theoremstyle{plain}
  \newtheorem{theorem}{定理}[section]
  \newtheorem{lemma}{補題}[section]
  \newtheorem{proposition}{命題}[section]
  \newtheorem{property}{性質}[section]
  \newtheorem{corollary}{系}[section]
  \theoremstyle{remark}
  \newtheorem{remark}{注意}[section]
}

% ============================================================================
% 4. Headers, Draft Banner & PDF Metadata
% ============================================================================
\RequirePackage{fancyhdr}
\jaistIfThesisMode{%
  \fancypagestyle{jaistmain}{%
    \fancyhf{}%
    \jaistIfTwoside{%
      \fancyhead[LE]{\small\nouppercase{\leftmark}}%
      \fancyhead[RO]{\small\nouppercase{\rightmark}}%
    }{%
      \fancyhead[R]{\small\nouppercase{\leftmark}}%
    }%
    \fancyfoot[C]{\thepage}%
    \renewcommand{\headrulewidth}{0.4pt}%
    \renewcommand{\footrulewidth}{0pt}%
  }%
  \fancypagestyle{plain}{%
    \fancyhf{}%
    \fancyfoot[C]{\thepage}%
    \renewcommand{\headrulewidth}{0pt}%
    \renewcommand{\footrulewidth}{0pt}%
  }%
  \renewcommand{\plainifnotempty}{\thispagestyle{plain}}%
  \pagestyle{jaistmain}%
  \renewcommand{\chaptermark}[1]{\markboth{\ifnum\c@secnumdepth>\m@ne\@chapapp\thechapter\@chappos\quad\fi #1}{}}%
  \renewcommand{\sectionmark}[1]{\markright{\ifnum\c@secnumdepth>\z@\thesection\quad\fi #1}}%
  \apptocmd{\appendix}{%
    \addtocontents{toc}{\protect\def\protect\@chapapp{\appendixname}\protect\def\protect\@chappos{}}%
  }{}{}%
}{%
  \jaistIfAbstractMode{%
    \pagestyle{empty}%
  }{%
    \pagestyle{plain}%
  }%
}

\jaistIfDraft{%
  \definecolor{jaistDraftColor}{RGB}{185,55,55}
  \AddToHook{shipout/background}[jaist/draft]{%
    \put(0.5\paperwidth,-12mm){%
      \makebox(0,0)[c]{\sffamily\bfseries\footnotesize\color{jaistDraftColor}%
        DRAFT — \today}%
    }%
  }%
}{%
  \AtBeginDocument{\renewcommand{\TODO}[1]{\ClassWarning{jaist-thesis-ja}{Unresolved \string\TODO\space in final mode: #1}}}%
}

\AtBeginDocument{%
  \jaistIfAbstractMode{%
    \hypersetup{
      pdftitle={\@jaistTitleEn},
      pdfauthor={\@jaistAuthorEn},
      pdfsubject={Japan Advanced Institute of Science and Technology, \@jaistDivisionEn\ — \jaistSubjectLabel},
      pdfkeywords={\@jaistKeywords},
    }%
  }{%
    \hypersetup{
      pdftitle={\@jaistTitle},
      pdfauthor={\@jaistAuthor},
      pdfsubject={\@jaistUniversity\ \@jaistDivision\ — \jaistSubjectLabel},
      pdfkeywords={\@jaistKeywords},
    }%
  }%
  \jaistIfColorLinks{%
    \hypersetup{linkcolor=NavyBlue,citecolor=DarkGreen,urlcolor=MidnightBlue}%
  }{%
    \hypersetup{linkcolor=black,citecolor=black,urlcolor=black}%
  }%
}

% ============================================================================
% 5. Cover Page & Document Structure Helpers
% ============================================================================
\newcommand{\@jaistClearPage}{\jaistIfTwoside{\cleardoublepage}{\clearpage}}

\newcommand{\makejaistcover}{%
  \pagenumbering{Alph}%
  \begin{titlepage}%
    \thispagestyle{empty}%
    \begin{center}%
      \vspace*{\fill}%
      {\large \jaistDegreeLabel\par}%
      \vspace*{\fill}%
      {\LARGE\bfseries \@jaistTitle\par}%
      \vspace*{\fill}%
      {\large \@jaistAuthor\par}%
      \vspace*{\fill}%
      {\large 主指導教員\quad \jaistIfPhD{\@jaistSupervisor}{\@jaistSupervisorFull}\par}%
      \vspace*{\fill}%
      {\large
        \@jaistUniversity\\
        \@jaistDivision\\
        \jaistIfPhD{[\@jaistField]}{（\@jaistField）}\par
      }%
      \vspace*{\fill}%
      {\large \@jaistDate\par}%
      \vspace*{\fill}%
    \end{center}%
  \end{titlepage}%
  \@jaistClearPage
  \pagenumbering{roman}%
  \setcounter{page}{1}%
  \pagestyle{plain}%
}

\newcommand{\jaistchapterstar}[1]{%
  \@jaistClearPage
  \phantomsection
  \addcontentsline{toc}{chapter}{#1}%
  \chapter*{#1}%
  \markboth{#1}{#1}%
}

\newcommand{\jaistaddstar}[1]{%
  \phantomsection
  \addcontentsline{toc}{chapter}{#1}%
  \markboth{#1}{#1}%
}

\newcommand{\makejaistkeywords}{%
  \par\vspace{1em}%
  \ifdefempty{\@jaistKeywords}{}{%
    \noindent\textbf{Keywords: }\@jaistKeywords\par
  }%
}

% Mandatory English Abstract per JAIST Doctoral Guide III.3-1 and Master's Guide III.5(4):
% - mode=thesis, degree=msc/rp: standard English Abstract chapter
% - mode=thesis, degree=phd: 1-page 10pt / ~45-line layout (25mm/20mm margins)
%   bound immediately after cover page
% - mode=abstract: standalone 1-page English Abstract PDF per Doctoral Guide III.3-2
\newenvironment{jaistabstract}{%
  \jaistIfAbstractMode{%
    \begingroup
    \setstretch{1.0}%
    \fontsize{10pt}{15.72pt}\selectfont
    \begin{center}%
      {\bfseries Abstract\par}%
      \vspace{4pt}%
      {\bfseries \@jaistTitleEn\par}%
      \vspace{2pt}%
      {\@jaistAuthorEn\quad(\@jaistDivisionEn)\par}%
    \end{center}%
    \vspace{4pt}%
  }{%
    \clearpage
    \jaistIfPhD{%
      \newgeometry{top=25mm,bottom=25mm,left=20mm,right=20mm}%
      \thispagestyle{plain}%
      \phantomsection
      \addcontentsline{toc}{chapter}{Abstract}%
      \begingroup
      \setstretch{1.0}%
      \fontsize{10pt}{15.72pt}\selectfont
      \begin{center}%
        {\bfseries Abstract\par}%
        \vspace{4pt}%
        {\bfseries \@jaistTitleEn\par}%
        \vspace{2pt}%
        {\@jaistAuthorEn\quad(\@jaistDivisionEn)\par}%
      \end{center}%
      \vspace{4pt}%
    }{%
      \phantomsection
      \addcontentsline{toc}{chapter}{Abstract}%
      \chapter*{Abstract}%
    }%
  }%
}{%
  \par
  \jaistIfAbstractMode{%
    \ifdefempty{\@jaistKeywords}{}{%
      \vspace{6pt}\noindent\textbf{Keywords: }\@jaistKeywords\par
    }%
    \endgroup
  }{%
    \jaistIfPhD{%
      \ifdefempty{\@jaistKeywords}{}{%
        \vspace{6pt}\noindent\textbf{Keywords: }\@jaistKeywords\par
      }%
      \endgroup
      \clearpage
      \restoregeometry
    }{%
      \makejaistkeywords
      \@jaistClearPage
    }%
  }%
}

\newbool{jaist@list@nogls}
\newbool{jaist@list@allgls}
\newbool{jaist@list@listings}
\newbool{jaist@list@algorithms}
\ExplSyntaxOn
\cs_new_protected:Npn \jaist_parse_list_opts:n #1
  {
    \boolfalse{jaist@list@nogls}
    \boolfalse{jaist@list@allgls}
    \boolfalse{jaist@list@listings}
    \boolfalse{jaist@list@algorithms}
    \clist_map_inline:nn { #1 }
      {
        \str_case:nnF { ##1 }
          {
            { noglossary }  { \booltrue{jaist@list@nogls} }
            { allglossary } { \booltrue{jaist@list@allgls} }
            { listings }    { \booltrue{jaist@list@listings} }
            { algorithms }  { \booltrue{jaist@list@algorithms} }
          }
          {
            \ClassError{jaist-thesis-ja}
              {Unknown~option~'##1'~for~\string\makejaistlists}
              {Valid~options:~noglossary,~allglossary,~listings,~algorithms.}
          }
      }
  }
\cs_new_eq:NN \@jaistParseListOpts \jaist_parse_list_opts:n
\ExplSyntaxOff

\newcommand{\makejaistlists}[1][]{%
  \@jaistParseListOpts{#1}%
  \@jaistClearPage
  \phantomsection
  \addcontentsline{toc}{chapter}{\contentsname}%
  {\tableofcontents}%
  \ifdefempty{\@jaistCollabUniv}{}{%
    \par\vspace{1em}\noindent ※この論文は、\@jaistUniversity{}と\@jaistCollabUniv{}との協働教育プログラムにより編成された教育課程に基づき作成したものである。\par
  }%

  \@jaistClearPage
  \phantomsection
  \addcontentsline{toc}{chapter}{\listfigurename}%
  \listoffigures

  \@jaistClearPage
  \phantomsection
  \addcontentsline{toc}{chapter}{\listtablename}%
  \listoftables

  \ifbool{jaist@list@algorithms}{%
    \@jaistClearPage
    \phantomsection
    \addcontentsline{toc}{chapter}{\listalgorithmname}%
    \listofalgorithms
  }{}%

  \ifbool{jaist@list@listings}{%
    \@jaistClearPage
    \phantomsection
    \addcontentsline{toc}{chapter}{\lstlistlistingname}%
    \lstlistoflistings
  }{}%

  \global\let\warn@noprintglossary\relax
  \ifbool{jaist@list@nogls}{}{%
    \ifbool{jaist@list@allgls}{\glsaddall}{}%
    \ifcsdef{@glsref@abbreviations}{%
      \printnoidxglossary[type=abbreviations,sort=letter,title={略語一覧}]%
    }{}%
    \ifcsdef{@glsref@symbols}{%
      \printnoidxglossary[type=symbols,sort=use,title={記号一覧}]%
    }{}%
  }%
  \glsresetall
}

\newcommand{\jaistmainmatter}{%
  \@jaistClearPage
  \pagenumbering{arabic}%
  \setcounter{page}{1}%
  \pagestyle{jaistmain}%
}
\newcommand{\startjaistmain}{\jaistmainmatter}

\newcommand{\makejaistreferences}{%
  \@jaistClearPage
  \phantomsection
  \addcontentsline{toc}{chapter}{\bibname}%
  \printbibliography[heading=bibliography,title={\bibname}]%
}

\defbibcheck{jaistpubjournal}{\ifkeyword{journal}{}{\skipentry}}
\defbibcheck{jaistpubinternational}{\ifkeyword{international}{}{\skipentry}}
\defbibcheck{jaistpubdomestic}{\ifkeyword{domestic}{}{\skipentry}}
\defbibcheck{jaistpubother}{%
  \ifkeyword{journal}{\skipentry}{%
    \ifkeyword{international}{\skipentry}{%
      \ifkeyword{domestic}{\skipentry}{}%
    }%
  }%
}
\AtDataInput{%
  \ifkeyword{journal}{\csgdef{jaist@pub@journal@\the\c@refsection}{}}{}%
  \ifkeyword{international}{\csgdef{jaist@pub@international@\the\c@refsection}{}}{}%
  \ifkeyword{domestic}{\csgdef{jaist@pub@domestic@\the\c@refsection}{}}{}%
  \ifkeyword{journal}{}{%
    \ifkeyword{international}{}{%
      \ifkeyword{domestic}{}{\csgdef{jaist@pub@other@\the\c@refsection}{}}%
    }%
  }%
}
\newbool{jaist@pubstarted}
\newcommand{\@jaistPrintPubGroup}[2]{%
  \ifcsdef{jaist@pub@#1@\the\c@refsection}{%
    \ifbool{jaist@pubstarted}{%
      \printbibliography[heading=subbibliography,title={#2},check=jaistpub#1,resetnumbers=false]%
    }{%
      \printbibliography[heading=subbibliography,title={#2},check=jaistpub#1,resetnumbers=true]%
      \booltrue{jaist@pubstarted}%
    }%
  }{}%
}

\newcommand{\@jaistPrintPublications}[1]{%
  \begin{refsection}[#1]%
    \begin{refcontext}[labelprefix=P]%
      \nocite{*}%
      \boolfalse{jaist@pubstarted}%
      \@jaistPrintPubGroup{journal}{学術論文（査読あり）}%
      \@jaistPrintPubGroup{international}{国際会議（査読あり）}%
      \@jaistPrintPubGroup{domestic}{国内学会・シンポジウム}%
      \@jaistPrintPubGroup{other}{その他の業績}%
    \end{refcontext}%
  \end{refsection}%
}

\newcommand{\makejaistpublications}[1][publications.bib]{%
  \jaistchapterstar{研究業績}%
  \@jaistPrintPublications{#1}%
}

% Formal Hearing Abstract helpers (mode=hearing, JAIST Doctoral Guide III.7)
\newcommand{\makejaisthearingheader}{%
  \begin{center}%
    {\large\bfseries 公聴会用博士学位論文概要\par}%
    \vspace{6pt}%
    {\Large\bfseries \@jaistTitle\par}%
  \end{center}%
  \vspace{6pt}%
  \noindent\begin{tabularx}{\textwidth}{@{}lX@{}}
    \textbf{希望取得学位：} & 博士（\@jaistField） \\
    \textbf{研究室名：}     & \@jaistLab \\
    \textbf{学生番号：}     & \@jaistStudentID \\
    \textbf{氏名：}         & \@jaistAuthor \\
  \end{tabularx}%
  \par\vspace{4pt}\noindent\rule{\textwidth}{0.4pt}\par\vspace{8pt}%
}

\newcommand{\makejaisthearingpublications}[1][publications.bib]{%
  \@jaistPrintPublications{#1}%
}

\endinput
