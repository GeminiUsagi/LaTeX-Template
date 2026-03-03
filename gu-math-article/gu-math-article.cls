\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{gu-math-article}[2024/11/08 Gemini Usagi LaTeX class for mathematical article]
\LoadClass[fontset=none, 12pt]{ctexart}
%------------------------------
% 宏包依赖项
%------------------------------
\RequirePackage{minted}
\RequirePackage{fancyhdr}
\RequirePackage{titling}
\RequirePackage{tabularray}
\RequirePackage[inline]{enumitem}
\RequirePackage{amssymb, amsthm}
\RequirePackage{unicode-math}
\RequirePackage{extarrows}
\RequirePackage[paperwidth=210mm, paperheight=297mm]{geometry}
\RequirePackage[pdfborder={0 0 0}]{hyperref}
\RequirePackage{gu}
%------------------------------
% 中文文档设置
%------------------------------
\ctexset{
    section/name={\S},
    section/format={\large\bfseries},
    subsection/format={\normalsize\bfseries},
    tocdepth=subsection,
}
%------------------------------
% 字体设置
%------------------------------
\setmainfont{TeX Gyre Pagella}
\setmathfont{Latin Modern Math}
\setmathfont{XITS Math}[range=scr]
\setmathfont{Concrete Math}[range=cal]
\setmathfont{TeX Gyre Pagella Math}[range={up, it, bb, bfup, bfit}]
\setCJKmainfont[ItalicFont=ChillKai]{Source Han Serif SC}
\setCJKsansfont{Source Han Sans SC}
\setCJKmonofont{ChillKai}
\setCJKfamilyfont{zhsong}{Source Han Serif SC}
\setCJKfamilyfont{zhhei}{Source Han Sans SC}
\setCJKfamilyfont{zhkai}{ChillKai}
\setCJKfamilyfont{zhli}{STLiti}
\NewDocumentCommand\songti{}{\CJKfamily{zhsong}}
\NewDocumentCommand\heiti{}{\CJKfamily{zhhei}}
\NewDocumentCommand\kaishu{}{\CJKfamily{zhkai}}
\NewDocumentCommand\lishu{}{\CJKfamily{zhli}}
%------------------------------
% 页面设置
%------------------------------
\newcommand{\widelayout}{
    \newgeometry{
        top=27.4mm,
        bottom=27.4mm,
        inner=24.8mm,
        outer=24.8mm,
        marginparsep=0mm,
        marginparwidth=0mm,
    }%
}
\newcommand{\marginlayout}{
    \newgeometry{
        top=27.4mm,
        bottom=27.4mm,
        inner=24.8mm,
        textwidth=107mm,
        marginparsep=6.2mm,
        marginparwidth=60mm,
    }%
}
\DeclareDocumentCommand{\pagelayout}{m}{%
	\ifthenelse{\equal{margin}{#1}}{\marginlayout}{}%
	\ifthenelse{\equal{wide}{#1}}{\widelayout}{}%
}
%------------------------------
% 页眉、页脚
%------------------------------
\pagestyle{fancy}
\fancyhf{}
\fancyhead[L]{\rightmark}
\fancyhead[C]{}
\fancyhead[R]{\thepage}
\fancyhead[C]{\leftmark}
\fancyfoot[C]{\thepage}
\setlength{\headheight}{15pt}
%------------------------------
% 标题项
%------------------------------
\RenewDocumentCommand{\maketitle}{}{
  \newpage
  \vspace*{2cm}
  {\raggedright \textcolor{blue}{\rule{\linewidth}{1pt}}\par}
  {\raggedright\bfseries\Huge \@title\par}
  {\raggedright \textcolor{blue}{\rule{\linewidth}{1pt}}\par}
  \medskip
  {\raggedright\Large \@date\par}
  \bigskip
  {\raggedleft\Large \@author\par}
  \vspace*{2cm}
  \thispagestyle{empty}
}
%------------------------------
% 列表环境设置
%------------------------------
\setlist{mode=unboxed}
\setlist[enumerate, 1]{
    itemsep=1pt,
    left=0pt,
    label=(\arabic*)
}
\setlist[enumerate, 2]{
    itemsep=1pt,
    left=0pt,
    label=(\roman*)
}