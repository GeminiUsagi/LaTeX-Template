\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{gubook}[2025/07/05 Gemini Usagi LaTeX class for book]
\LoadClass[fontset=none, 12pt]{ctexbook}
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
    part/pagestyle=empty,
    part/name={第,部分},
    chapter/name={章节},
    chapter/nameformat={{\raggedright \textcolor{blue}{\rule{\linewidth}{1pt}}\par}},
    chapter/format={\huge\bfseries},
    chapter/aftertitle={\par\bigskip\nointerlineskip{\raggedright \textcolor{blue}{\rule{\linewidth}{1pt}}\par}},
    section/name={\S},
    section/format={\large\bfseries},
    subsection/format={\normalsize\bfseries},
    tocdepth=section,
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
        textwidth=130mm,
        marginparsep=10mm,
        marginparwidth=40.2mm,
    }%
}
\DeclareDocumentCommand{\pagelayout}{m}{%
	\ifthenelse{\equal{margin}{#1}}{\marginlayout}{}%
	\ifthenelse{\equal{wide}{#1}}{\widelayout}{}%
}

% Front matter
\let\oldfrontmatter\frontmatter % Store the old command
\renewcommand{\frontmatter}{%
	\oldfrontmatter% First of all, call the old command
	\pagestyle{plain}% Use a plain style for the header and the footer
	\pagelayout{wide}% Use a wide page layout
}

% Main matter
\let\oldmainmatter\mainmatter % Store the old command
\renewcommand{\mainmatter}{%
	\oldmainmatter% Call the old command
	\pagestyle{fancy}% Use a fancy style for the header and the footer
	\pagelayout{margin}% Use a 1.5 column layout
}

% Back matter
\let\oldbackmatter\backmatter% Store the old command
\renewcommand{\backmatter}{%
	\oldbackmatter% Call the old command
	\pagestyle{plain}% Use a plain style for the header and the footer
	\pagelayout{wide}% Use a wide page layout
}
%------------------------------
% 页眉、页脚
%------------------------------
\pagestyle{fancy}
\fancyhf{}
\fancyhead[LE]{\rightmark}
\fancyhead[CE]{}
\fancyhead[RE]{\thepage}
\fancyhead[CO]{\leftmark}
\fancyfoot[CO]{\thepage}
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
  % TODO：给用户提供一个接口，用于插入版权图片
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
%------------------------------
% 自定义 \part 页面的样式
%------------------------------
\let\oldpart\part % 保存原始的 \part 命令
\renewcommand{\part}[1]{%
    \pagelayout{wide}%
    \oldpart{#1}%
    \pagelayout{margin}%
}