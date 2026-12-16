%% jaist-thesis.cls — Unofficial English JAIST Thesis & Dissertation Class
%% Options:
%%   degree=msc|rp|phd           (default: msc)
%%   mode=thesis|abstract|hearing (default: thesis)
%%   layout=oneside|twoside      (default: oneside; thesis mode only)
%%   bindingoffset=<dim>         (default: 5mm when twoside, 0mm when oneside)
%%   status=final|draft          (default: final; adds top DRAFT banner and visible \TODO notes)
%%   colorlinks=false|true       (default: false; false = black links, true = colored links)
%%   glsreset=none|chapter       (default: none; chapter resets glossary first-use expansion each chapter)

\NeedsTeXFormat{LaTeX2e}[2022-06-01]
\ProvidesClass{jaist-thesis}[2026/12/16 v1.3.0 JAIST English Thesis Class]

% Enable PDF/A-2b archival metadata on TeX Live 2025.06+ / 2026
\IfFileExists{pdfmanagement.sty}{%
  \RequirePackage{pdfmanagement}%
  \SetKeys[document/metadata]{pdfstandard=a-2b,lang=en}%
}{}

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

\DeclareKeys[jaist-thesis]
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
        \ClassError{jaist-thesis}
          {Unknown~option~'\l_keys_key_str'~(valid:~degree,~mode,~layout,~bindingoffset,~status,~colorlinks,~glsreset)}
          {Fix~or~remove~the~option~in~\string\documentclass[...]{jaist-thesis}.}
      },
  }
\ProcessKeyOptions[jaist-thesis]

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
        { msc } { Master's~Thesis }
        { rp  } { Master's~Research~Project~Report }
        { phd } { Doctoral~Dissertation }
      }
  }

\NewExpandableDocumentCommand{\jaistSubjectLabel}{}
  {
    \str_case:Vn \g__jaist_mode_tl
      {
        { thesis   } { \jaistDegreeLabel }
        { abstract } { \jaistDegreeLabel\space Abstract }
        { hearing  } { Abstract~of~Dissertation~for~Formal~Hearing }
      }
  }
\ExplSyntaxOff

% ============================================================================
% 1. Base Class, Fonts & Page Geometry
% ============================================================================
\RequirePackage{iftex}
\jaistIfThesisMode{%
  \jaistIfTwoside{%
    \LoadClass[12pt,a4paper,twoside,openright]{report}%
  }{%
    \LoadClass[12pt,a4paper,oneside]{report}%
  }%
}{%
  \jaistIfAbstractMode{%
    \LoadClass[10pt,a4paper,oneside]{article}%
  }{%
    \LoadClass[11pt,a4paper,oneside]{article}%
  }%
}

\ifluatex
  \RequirePackage{fontspec}
  \setmonofont{lmmono10-regular.otf}[
    BoldFont=lmmonolt10-bold.otf,
    ItalicFont=lmmono10-italic.otf,
    BoldItalicFont=lmmonolt10-boldoblique.otf,
  ]
\else
  \RequirePackage[T1]{fontenc}
  \RequirePackage{lmodern}
\fi

\jaistIfThesisMode{%
  \jaistIfTwoside{%
    \RequirePackage[
      a4paper,
      top=30mm,
      bottom=30mm,
      inner=30mm,
      outer=25mm,
      bindingoffset=\jaistBindingOffset,
      headheight=15pt,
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
      headheight=15pt,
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
\newcommand{\@jaistTitle}{Your Thesis Title}
\newcommand{\@jaistAuthor}{Your Full Name}
\newcommand{\@jaistStudentID}{0000000}
\newcommand{\@jaistSupervisor}{Supervisor Name}
\newcommand{\@jaistSupervisorTitle}{}
\newcommand{\@jaistLab}{Your Laboratory Name}
\newcommand{\@jaistDivision}{Division of Advanced Science and Technology}
\newcommand{\@jaistUniversity}{Japan Advanced Institute of Science and Technology}
\newcommand{\@jaistField}{Your Field of Study}
\newcommand{\@jaistDate}{Month, Year}
\newcommand{\@jaistKeywords}{}
\newcommand{\@jaistCollabUniv}{}

\newcommand{\jaistTitle}[1]{\renewcommand{\@jaistTitle}{#1}}
\newcommand{\jaistAuthor}[1]{\renewcommand{\@jaistAuthor}{#1}}
\newcommand{\jaistStudentID}[1]{\renewcommand{\@jaistStudentID}{#1}}
\newcommand{\jaistSupervisor}[1]{\renewcommand{\@jaistSupervisor}{#1}}
\newcommand{\jaistSupervisorTitle}[1]{\renewcommand{\@jaistSupervisorTitle}{#1}}
\newcommand{\jaistLab}[1]{\renewcommand{\@jaistLab}{#1}}
\newcommand{\jaistDivision}[1]{\renewcommand{\@jaistDivision}{#1}}
\newcommand{\jaistUniversity}[1]{\renewcommand{\@jaistUniversity}{#1}}
\newcommand{\jaistField}[1]{\renewcommand{\@jaistField}{#1}}
\newcommand{\jaistDate}[1]{\renewcommand{\@jaistDate}{#1}}
\newcommand{\jaistKeywords}[1]{\renewcommand{\@jaistKeywords}{#1}}
\newcommand{\jaistCollabUniv}[1]{\renewcommand{\@jaistCollabUniv}{#1}}

\newcommand{\@jaistSupervisorFull}{%
  \ifdefempty{\@jaistSupervisorTitle}{%
    \@jaistSupervisor
  }{%
    \@jaistSupervisorTitle\ \@jaistSupervisor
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
\ifluatex
  \RequirePackage[warnings-off={mathtools-colon,mathtools-overbracket}]{unicode-math}
  \setmathfont{Latin Modern Math}
  \newcommand{\Eval}[1]{\lBrack #1 \rBrack}
\else
  \RequirePackage{amssymb}
  \RequirePackage[only,llbracket,rrbracket]{stmaryrd}
  \SetSymbolFont{stmry}{bold}{U}{stmry}{m}{n}
  \newcommand{\Eval}[1]{\llbracket #1 \rrbracket}
\fi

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
\renewcommand{\lstlistlistingname}{List of Listings}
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
\renewcommand{\lstlistingname}{Listing}

\RequirePackage{microtype}
\ifpdftex
  \DisableLigatures[-]{family = tt*}
\fi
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
\renewcommand{\bibname}{References}
\DefineBibliographyStrings{english}{bibliography={References},references={References}}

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
\zcsetup{lang=english,cap=true,abbrev=false}
\zcRefTypeSetup{algorithm}{Name-sg=Algorithm,Name-pl=Algorithms}
\zcRefTypeSetup{listing}{Name-sg=Listing,Name-pl=Listings}
\zcRefTypeSetup{definition}{Name-sg=Definition,Name-pl=Definitions}
\zcRefTypeSetup{property}{Name-sg=Property,Name-pl=Properties}
\zcRefTypeSetup{theorem}{Name-sg=Theorem,Name-pl=Theorems}
\zcRefTypeSetup{lemma}{Name-sg=Lemma,Name-pl=Lemmas}
\zcRefTypeSetup{proposition}{Name-sg=Proposition,Name-pl=Propositions}
\zcRefTypeSetup{corollary}{Name-sg=Corollary,Name-pl=Corollaries}
\zcRefTypeSetup{example}{Name-sg=Example,Name-pl=Examples}
\zcRefTypeSetup{remark}{Name-sg=Remark,Name-pl=Remarks}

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
  \newtheorem{definition}{Definition}[chapter]
  \newtheorem{example}{Example}[chapter]
  \theoremstyle{plain}
  \newtheorem{theorem}{Theorem}[chapter]
  \newtheorem{lemma}{Lemma}[chapter]
  \newtheorem{proposition}{Proposition}[chapter]
  \newtheorem{property}{Property}[chapter]
  \newtheorem{corollary}{Corollary}[chapter]
  \theoremstyle{remark}
  \newtheorem{remark}{Remark}[chapter]
}{%
  \theoremstyle{definition}
  \newtheorem{definition}{Definition}[section]
  \newtheorem{example}{Example}[section]
  \theoremstyle{plain}
  \newtheorem{theorem}{Theorem}[section]
  \newtheorem{lemma}{Lemma}[section]
  \newtheorem{proposition}{Proposition}[section]
  \newtheorem{property}{Property}[section]
  \newtheorem{corollary}{Corollary}[section]
  \theoremstyle{remark}
  \newtheorem{remark}{Remark}[section]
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
  \pagestyle{jaistmain}%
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
        DRAFT — COMPILED \today}%
    }%
  }%
}{%
  \AtBeginDocument{\renewcommand{\TODO}[1]{\ClassWarning{jaist-thesis}{Unresolved \string\TODO\space in final mode: #1}}}%
}

\AtBeginDocument{%
  \hypersetup{
    pdftitle={\@jaistTitle},
    pdfauthor={\@jaistAuthor},
    pdfsubject={\@jaistUniversity, \@jaistDivision\ — \jaistSubjectLabel},
    pdfkeywords={\@jaistKeywords},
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
      \jaistIfPhD{%
        {\large Supervisor : \@jaistSupervisor\par}%
      }{%
        {\large Supervisor\quad \@jaistSupervisorFull\par}%
      }%
      \vspace*{\fill}%
      {\large
        \@jaistDivision\\
        \@jaistUniversity\\
        \jaistIfPhD{[\@jaistField]}{(\@jaistField)}\par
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

% Abstract environment:
% - mode=thesis, degree=msc/rp: standard Abstract chapter
% - mode=thesis, degree=phd: 1-page 10pt / ~45-line layout (25mm/20mm margins)
%   bound immediately after cover page per JAIST Doctoral Guide III.3-1
% - mode=abstract: standalone 1-page 10pt / ~45-line PDF per Guide III.3-2
\newenvironment{jaistabstract}{%
  \jaistIfAbstractMode{%
    \begingroup
    \setstretch{1.0}%
    \fontsize{10pt}{15.72pt}\selectfont
    \begin{center}%
      {\bfseries Abstract\par}%
      \vspace{4pt}%
      {\bfseries \@jaistTitle\par}%
      \vspace{2pt}%
      {\@jaistAuthor\quad(\@jaistDivision)\par}%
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
        {\bfseries \@jaistTitle\par}%
        \vspace{2pt}%
        {\@jaistAuthor\quad(\@jaistDivision)\par}%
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

\renewcommand{\contentsname}{Table of Contents}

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
            \ClassError{jaist-thesis}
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
  \tableofcontents
  \ifdefempty{\@jaistCollabUniv}{}{%
    \par\vspace{1em}\noindent This \jaistIfPhD{dissertation}{thesis} was prepared according to the curriculum for the Collaborative Education Program organized by \@jaistUniversity{} and \@jaistCollabUniv.\par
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
      \printnoidxglossary[type=abbreviations,sort=letter,title={List of Abbreviations}]%
    }{}%
    \ifcsdef{@glsref@symbols}{%
      \printnoidxglossary[type=symbols,sort=use,title={List of Symbols}]%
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
      \@jaistPrintPubGroup{journal}{Journal Articles (Peer-Reviewed)}%
      \@jaistPrintPubGroup{international}{International Conferences (Peer-Reviewed)}%
      \@jaistPrintPubGroup{domestic}{Domestic Conferences and Symposia}%
      \@jaistPrintPubGroup{other}{Other Publications}%
    \end{refcontext}%
  \end{refsection}%
}

\newcommand{\makejaistpublications}[1][publications.bib]{%
  \jaistchapterstar{List of Publications}%
  \@jaistPrintPublications{#1}%
}

% Formal Hearing Abstract helpers (mode=hearing, JAIST Doctoral Guide III.7)
\newcommand{\makejaisthearingheader}{%
  \begin{center}%
    {\large\bfseries Abstract of Dissertation for Formal Hearing\par}%
    \vspace{6pt}%
    {\Large\bfseries \@jaistTitle\par}%
  \end{center}%
  \vspace{6pt}%
  \noindent\begin{tabularx}{\textwidth}{@{}lX@{}}
    \textbf{Intended Degree:} & Doctor of Philosophy (\@jaistField) \\
    \textbf{Laboratory:}      & \@jaistLab \\
    \textbf{Student Number:}  & \@jaistStudentID \\
    \textbf{Name:}            & \@jaistAuthor \\
  \end{tabularx}%
  \par\vspace{4pt}\noindent\rule{\textwidth}{0.4pt}\par\vspace{8pt}%
}

\newcommand{\makejaisthearingpublications}[1][publications.bib]{%
  \@jaistPrintPublications{#1}%
}

\endinput
