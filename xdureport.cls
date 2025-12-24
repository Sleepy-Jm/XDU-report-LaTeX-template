\ProvidesClass{xdureport}
\LoadClass[a4paper,zihao=5,fontset=windows]{ctexart}
\RequirePackage{graphicx}
\RequirePackage{amsmath}
\RequirePackage{geometry}
\RequirePackage{fontspec}
\RequirePackage{fancyhdr}
\RequirePackage{setspace}
\RequirePackage{lipsum}
\RequirePackage{zhlipsum}
\RequirePackage{xcolor}
\RequirePackage{tabularx}
\RequirePackage{booktabs}
\RequirePackage{gbt7714}
\RequirePackage[colorlinks=true,linkcolor=black,citecolor=black,urlcolor=black]{hyperref}
% 代码高亮方案宏包
\RequirePackage{listings}
%\RequirePackage{minted}

\setmainfont{Times New Roman}
% 正文：五号宋体；标题：黑体（由 ctex 的 \heiti 提供）
\setCJKmainfont{SimSun}[BoldFont=SimHei]
% SimHei 本身没有粗体字形，这里将粗体也映射到 SimHei，避免粗体形状缺失报错/警告
\setCJKsansfont{SimHei}[BoldFont=SimHei]

\RequirePackage{caption}
% 设置等宽的代码字体
% \setmonofont{Courier New}
\setmonofont{Consolas}
% \setmonofont{Source Code Pro}
\bibliographystyle{gbt7714-numerical}

% 页面：A4；边距：上下左右 20mm
\geometry{top=20mm,bottom=20mm,left=20mm,right=20mm}

% 1.5 倍行距
\setstretch{1.5}

% 正文首行缩进 2 字符
\setlength{\parindent}{2em}

% 参考文献悬挂缩进
\setlength{\bibhang}{1.13cm}

% 类文件内部使用 @ 命名的宏
\makeatletter

% 信息
\newcommand\major[1]{\def\@major{#1}}
\newcommand\name[1]{\def\@name{#1}}
\newcommand\stuid[1]{\def\@stuid{#1}}
\newcommand\college[1]{\def\@college{#1}}
\renewcommand\date[1]{\def\@date{#1}}
\newcommand\expname[1]{\def\@expname{#1}}
\newcommand\course[1]{\def\@course{#1}}
\newcommand\class[1]{\def\@class{#1}}
\newcommand\teacher[1]{\def\@teacher{#1}}
\newcolumntype{C}[1]{>{\centering\arraybackslash}p{#1}}

% 页眉页脚：不显示页眉；页脚居中显示页码
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0pt}
\fancyfoot[C]{\thepage}

% 标题样式：黑体；段前段后 6pt
\ctexset{
  section={format={\heiti},beforeskip=6pt,afterskip=6pt},
  subsection={format={\heiti},beforeskip=6pt,afterskip=6pt},
  subsubsection={format={\heiti},beforeskip=6pt,afterskip=6pt}
}

% 图表题注：黑体、居中
\DeclareCaptionFont{heiti}{\heiti}
\captionsetup{font=heiti,justification=centering}

%“目录/插图清单/附表清单”使用 16pt 黑体居中大标题
\newcommand{\reportbigtitle}[1]{%
  \par\vspace*{6pt}%
  \begin{center}\heiti\fontsize{16pt}{16pt}\selectfont #1\end{center}%
  \par\vspace*{6pt}%
}
\newcommand{\makereporttoc}{%
  \clearpage
  \reportbigtitle{目\ \ 录}%
  \@starttoc{toc}%
}
\newcommand{\makelistoffigures}{%
  \clearpage
  \reportbigtitle{插图清单}%
  \begingroup
    \renewcommand\numberline[1]{\hb@xt@\@tempdima{图##1\hfil}}%
    \@starttoc{lof}%
  \endgroup
}
\newcommand{\makelistoftables}{%
  \clearpage
  \reportbigtitle{附表清单}%
  \begingroup
    \renewcommand\numberline[1]{\hb@xt@\@tempdima{表##1\hfil}}%
    \@starttoc{lot}%
  \endgroup
}

% 封面
\newcommand{\makecover}{
  \thispagestyle{empty}
  \newgeometry{top=45mm,bottom=20mm,left=20mm,right=20mm}
  \begin{center}
    \includegraphics[width=0.55\linewidth]{figure/logo.pdf}\par
    \vspace{1.6cm}
    {\bfseries\fontsize{30pt}{30pt}\selectfont\@course\par}
    \vspace{0.5cm}
    {\bfseries\huge\@expname\par}
    \vspace{3cm}
    \begin{center}
      \large
      \renewcommand\arraystretch{1.5}
      \begin{tabular}{C{4cm}C{6cm}}
        \bfseries\Large{姓名：}     & \Large\@name    \\ \cline{2-2}
        \bfseries\Large{学号：}     & \Large\@stuid   \\ \cline{2-2}
        \bfseries\Large{学院：}     & \Large\@college \\ \cline{2-2}
        \bfseries\Large{专业：}     & \Large\@major   \\ \cline{2-2}
        \bfseries\Large{班级：}     & \Large\@class   \\ \cline{2-2}
        \bfseries\Large{指导老师：} & \Large\@teacher \\ \cline{2-2}
      \end{tabular}
    \end{center}
    \vfill
    {\Large\@date\par}
  \end{center}
  \newpage
  \newgeometry{top=20mm,bottom=20mm,left=20mm,right=20mm}
}

\makeatother

% 环境
\newenvironment{note}{\kaishu 注：}{}

% 用来设置附录中代码的样式

\lstset{
  basicstyle          =   \sffamily,          % 基本代码风格
  keywordstyle        =   \bfseries,          % 关键字风格
  commentstyle        =   \rmfamily\itshape,  % 注释的风格，斜体
  stringstyle         =   \ttfamily,  % 字符串风格
  flexiblecolumns,                % 别问为什么，加上这个
  numbers             =   left,   % 行号的位置在左边
  showspaces          =   false,  % 是否显示空格，显示了有点乱，所以不现实了
  numberstyle         =   \zihao{-4}\ttfamily,    % 行号的样式，小五号，tt等宽字体
  showstringspaces    =   false,
  captionpos          =   t,      % 这段代码的名字所呈现的位置，t指的是top上面
  frame               =   lrtb,   % 显示边框
}

\lstdefinestyle{Python}{
  language        =   Python, % 语言选Python
  basicstyle      =   \zihao{-4}\ttfamily,
  numberstyle     =   \zihao{-4}\ttfamily,
  keywordstyle    =   \color{blue},
  keywordstyle    =   [2] \color{teal},
  stringstyle     =   \color{magenta},
  commentstyle    =   \color{red}\ttfamily,
  breaklines      =   true,   % 自动换行，建议不要写太长的行
  columns         =   fixed,  % 如果不加这一句，字间距就不固定，很丑，必须加
  basewidth       =   0.5em,
}

\lstdefinestyle{Matlab}{
  language        =   Matlab, % 语言选Matlab
  basicstyle      =   \zihao{-4}\ttfamily,
  numberstyle     =   \zihao{-4}\ttfamily,
  keywordstyle    =   \color{blue},
  keywordstyle    =   [2] \color{teal},
  stringstyle     =   \color{magenta},
  commentstyle    =   \color{red}\ttfamily,
  breaklines      =   true,   % 自动换行，建议不要写太长的行
  columns         =   fixed,  % 如果不加这一句，字间距就不固定，很丑，必须加
  basewidth       =   0.5em,
}