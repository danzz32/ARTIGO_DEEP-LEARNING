\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ifmaartigo}[2026/06/09 Classe simples para artigo academico]

\LoadClass[12pt,a4paper]{article}

\RequirePackage{float}
\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage[brazil]{babel}
% \RequirePackage{lmodern}
\RequirePackage{newtxtext}
\RequirePackage{newtxmath}
\RequirePackage{microtype}
\RequirePackage{geometry}
\RequirePackage{setspace}
\RequirePackage{indentfirst}
\RequirePackage{graphicx}
\RequirePackage{xcolor}
\RequirePackage{hyperref}
\RequirePackage{titlesec}
\RequirePackage{csquotes}
\RequirePackage[backend=biber,style=abnt,sorting=nyt]{biblatex}
\RequirePackage{float}


\geometry{left=3cm,right=2cm,top=3cm,bottom=2cm}
\onehalfspacing
\setlength{\parindent}{1.25cm}
\setlength{\parskip}{0.2em}

\hypersetup{
    colorlinks=true,
    linkcolor=black,
    citecolor=black,
    urlcolor=blue,
    pdftitle={Teste teste},
    pdfauthor={Nome Autor}
}

\titleformat{\section}{\normalfont\bfseries\large}{\thesection.}{0.5em}{}
\titleformat{\subsection}{\normalfont\bfseries}{\thesubsection.}{0.5em}{}

\newcommand{\instituicao}[1]{\def\@instituicao{#1}}
\newcommand{\departamento}[1]{\def\@departamento{#1}}
\newcommand{\keywords}[1]{\def\@keywords{#1}}
\newcommand{\palavraschave}[1]{\def\@palavraschave{#1}}
\newcommand{\resumo}[1]{\def\@resumo{#1}}
\newcommand{\abstracttext}[1]{\def\@abstracttext{#1}}

\instituicao{Instituto Federal de Ciência e Tecnologia do Maranhão}
\departamento{}
\keywords{}
\palavraschave{}
\resumo{}
\abstracttext{}

\renewcommand{\maketitle}{%
    \begin{center}
        {\bfseries\Large \@title\par}
        \vspace{1em}
        {\@author\par}
        \vspace{0.2em}
        {\@instituicao\par}
        {\@departamento\par}
    \end{center}
    \vspace{1em}
    \noindent\textbf{Abstract.} \@abstracttext\par
    \vspace{0.5em}
    \noindent\textbf{Keywords:} \@keywords\par
    \vspace{1em}
    \noindent\textbf{Resumo.} \@resumo\par
    \vspace{0.5em}
    \noindent\textbf{Palavras-chave:} \@palavraschave\par
    \vspace{1.5em}
}   