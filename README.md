# Striding Paper Template

[查看模板预览 PDF](preview.pdf)

用于新工作 arXiv 预印本的单栏 LaTeX 模板，沿用 ProgressFlip arXiv 版的视觉设计。模板样式代码重新整理为独立文档类，无需 ProgressFlip 仓库或外部同步脚本。

## 默认外观

- Palatino 系正文、无衬线标题，蓝色章节名和链接（`2E6BB0`）。
- 标题、作者、单位和摘要放在 `F2F2F2` 浅灰圆角框内，正文为黑色。
- 右上角保留 Striding AI 纯文字 logo；摘要下有主页链接和日历图标日期。
- 数字引用按首次引用顺序编号，附录内联。
- 提供概览图、表格、公式和参考文献的最小示例。

## 环境和编译

安装完整 TeX Live 或 MacTeX（需要 `latexmk`、BibTeX、pdfLaTeX）。图片可直接使用 PDF、PNG、JPG，无需 shell escape。无需 Python 第三方库。

```bash
bash build.sh
```

预览 `build/main.pdf`。本地 macOS 的 MacTeX 路径会自动识别。Overleaf 上传源码后，以 `main.tex` 为主文件、选择 pdfLaTeX 即可；不上传 `build/`、`dist/`。

## 开始一个新项目

1. 复制或克隆本仓库，修改 `main.tex` 中的标题、作者、单位、作者说明、网址和固定日期。
2. 同步修改 `papertitleplain`、`paperauthorsplain` 和 `paperkeywords`，这些用于 PDF 元数据。
3. 修改 `sections/abstract.tex` 和其余章节，替换示例图表与文献。
4. 修改 `figs/` 中的插图；使用 `\includegraphics`，文件名建议只用英文、数字、下划线或连字符。
5. 编译并检查所有页面、引用和图表。删除模板中的指导文字与示例结果。

`\author{...}` 使用完整的作者列表；上标用 `\textsuperscript{1,*}`，单位和作者说明分别放在 `\affiliations{...}`、`\authornotes{...}` 中。作者名单较长时可手动用 `\\` 换行。

### Logo 与可选内容

默认公司 logo 为素材包中的英文标志，仅用 LaTeX 裁切显示黑色文字部分；不含清华校徽。显示宽度为 29 mm，可在 `main.tex` 修改。保留原图避免重复压缩。

```latex
% 使用另一张已裁好的 logo：
\headerlogo{\includegraphics[width=29mm]{figs/my-logo.pdf}}
% 隐藏 logo（同时隐藏上方横线）：
\headerlogo{}
% 不显示作者说明、项目地址或日期：
\authornotes{}
\projecturl{}
\paperdate{}
```

不要用 `\today` 作为发布日期，以免平台重新编译时日期变化。首次公开后，更新论文时手动修改固定日期。

### 图表和首页

`main.tex` 中首个 figure 为可删除的概览图。正文使用普通 `figure` / `table` 浮动体，无需双栏论文的 `figure*` 队列或手动释放标记。摘要、作者和图注长度变化可能使概览图移到下一页，这是正常浮动行为；按实际内容调整尺寸即可，不必强制挤进第一页。

配色在 `paperstyle.cls` 中的 `paperaccent` 和 `paperbackground` 定义。需要额外宏包时在 `main.tex` 中添加，避免为单篇论文修改通用样式。

## 打包上传 arXiv

```bash
python3 tools/package_arxiv.py
```

脚本先编译，再从 `build/main.fls` 收集实际使用的本地源码和插图，并从辅助文件收集文献数据库，加入生成的 `main.bbl`。输出 `dist/arxiv-source.zip`。不包括 `.git/`、README、未使用插图、备份、日志或论文 PDF。

上传该 ZIP，主文件选 `main.tex`，编译器选 pdfLaTeX。务必检查 arXiv 实际生成的 PDF；本地编译通过不保证不同 TeX Live 版本的版式完全相同。若用自定义外部读取脚本或非标准依赖，请自行确认 ZIP 中包含其输入。

## Git 与远程仓库

本目录为独立 Git 仓库，默认分支 `main`，未配置远程仓库。创建空的 GitHub 仓库后：

```bash
git remote add origin https://github.com/YOUR_ACCOUNT/striding-paper-template.git
git push -u origin main
```

`build/`、`dist/` 和 LaTeX 中间产物已忽略，不会误提交。示例 PDF 和上传包均可在本地生成。

## 素材权利与说明

模板代码使用 MIT 许可，见 LICENSE。`figs/logo_striding_wordmark_source.png` 是用户提供的 Striding AI 标志，相关商标与素材权利归权利人所有，不包含在 MIT 授权中；仅在获得授权的项目中使用。

这是自用预印本模板，不是 arXiv 官方模板，也不替代会议或期刊的正式投稿模板。
