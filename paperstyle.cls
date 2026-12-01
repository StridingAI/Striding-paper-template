\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{paperstyle}[2026/12/01 Reusable single-column preprint style]
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[10pt]{article}
\RequirePackage[top=2.35cm,bottom=2.5cm,left=2.5cm,right=2.5cm]{geometry}
\RequirePackage[T1]{fontenc}
\RequirePackage{amsmath,amssymb,amsthm,bm}
\RequirePackage{newpxtext}
\RequirePackage[bigdelims,vvarbb]{newpxmath}
\RequirePackage[scaled=0.96]{helvet}
\RequirePackage[scaled=1.1]{zlmtt}
\RequirePackage[table]{xcolor}
\RequirePackage{graphicx,booktabs,multirow}
\RequirePackage{setspace,parskip,etoolbox,titlesec}
\RequirePackage[most]{tcolorbox}
\RequirePackage{caption,subcaption}
\RequirePackage[numbers,sort&compress]{natbib}
\RequirePackage{fontawesome5}
\RequirePackage{hyperref}
\RequirePackage[capitalise,nameinlink,noabbrev]{cleveref}
\definecolor{paperaccent}{HTML}{2E6BB0}
\definecolor{paperbackground}{HTML}{F2F2F2}
\hypersetup{colorlinks=true,linkcolor=paperaccent,citecolor=paperaccent,urlcolor=paperaccent}
\setstretch{1.04}
\titleformat{\section}{\color{paperaccent}\bfseries\fontsize{12}{14}\selectfont}{\thesection}{0.75em}{}
\titleformat{\subsection}{\color{paperaccent}\bfseries\fontsize{11}{13}\selectfont}{\thesubsection}{0.75em}{}
\titleformat{\subsubsection}{\color{paperaccent}\normalsize\bfseries}{\thesubsubsection}{0.75em}{}
\captionsetup{font=small,labelfont=bf,labelsep=period}
\setlength{\textfloatsep}{10pt plus 2pt minus 2pt}
\setlength{\intextsep}{10pt plus 2pt minus 2pt}
\renewcommand{\topfraction}{0.92}
\renewcommand{\bottomfraction}{0.85}
\renewcommand{\textfraction}{0.05}
\raggedbottom
% Metadata: plain-text fields feed PDF properties; formatted fields feed the page.
\newcommand{\papertitleplain}{}
\newcommand{\paperauthorsplain}{}
\newcommand{\paperkeywords}{}
\newcommand{\affiliations}[1]{\gdef\paper@affiliations{#1}}
\newcommand{\authornotes}[1]{\gdef\paper@authornotes{#1}}
\newcommand{\abstracttext}[1]{\gdef\paper@abstract{#1}}
\newcommand{\projecturl}[1]{\gdef\paper@url{#1}}
\newcommand{\paperdate}[1]{\gdef\paper@date{#1}}
% Leave either setting empty to suppress it. Logo content may include graphics.
\newcommand{\headerlogo}[1]{\gdef\paper@logo{#1}}
\affiliations{}\authornotes{}\abstracttext{}\projecturl{}\paperdate{}\headerlogo{}
\AtBeginDocument{\hypersetup{pdftitle={\papertitleplain},pdfauthor={\paperauthorsplain},pdfkeywords={\paperkeywords}}}
\renewcommand{\maketitle}{%
  \begingroup
  \ifdefempty{\paper@logo}{}{%
    \vspace*{-19.9mm}%
    \noindent\hfill\raisebox{-0.5\height}{\paper@logo}%
    \par\vskip 1.3mm
    \hrule height 0.8pt\vskip 5.4mm}
  \begin{tcolorbox}[enhanced,colback=paperbackground,colframe=paperbackground,
    coltext=black,boxrule=0pt,arc=1mm,left=6mm,right=6mm,top=2.6mm,bottom=2mm,before skip=0pt]
    \setlength{\parindent}{0pt}\setlength{\parskip}{0pt}\setstretch{0.98}
    {\raggedright\sffamily\bfseries\fontsize{18}{19.5}\selectfont\@title\par}
    \vspace{2mm}
    {\raggedright\sffamily\bfseries\small\@author\par}
    \ifdefempty{\paper@affiliations}{}{\vspace{1.5mm}{\sffamily\small\paper@affiliations\par}}
    \ifdefempty{\paper@authornotes}{}{\vspace{1mm}{\sffamily\footnotesize\paper@authornotes\par}}
    \vspace{3.6mm}\paper@abstract\par
    \ifdefempty{\paper@url}{}{\vspace{2mm}{\small\faHome~\href{\paper@url}{\nolinkurl{\paper@url}}\par}}
    \ifdefempty{\paper@date}{}{\vspace{1mm}{\small\faIcon{calendar-alt}~\paper@date\par}}
  \end{tcolorbox}
  \endgroup
}
\newcommand{\startappendix}{\clearpage\appendix\section*{Appendix}}
\endinput
