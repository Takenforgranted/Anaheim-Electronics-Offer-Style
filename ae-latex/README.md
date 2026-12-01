# Anaheim Electronics — Formal Appointment Letter（LaTeX 版）

把 `AE-Offer-HTML/anaheim_offer_lilja_final_v5.html` 的版式 1:1 复刻成 LaTeX 模板，
数字坐标全部沿用该 HTML 的盒模型（百分比 × 210mm × 297mm），
逐行与原 `<br>` 断行位置一致。

## 目录结构

```
ae-latex/
├─ main.tex               ← 只改这个文件（所有可自定义的内容）
├─ anaheim-letter.sty     ← 版式内核（坐标、字号、行距、字号、图片位置）
├─ build.bat              ← 一键构建：PDF + 高清 PNG
├─ assets/                ← 从 HTML 里抽出来的 4 张 PNG（蓝色标志、中央 logo、底部 logo、签名）
└─ out/                   ← 构建产物（只留这两个文件）
   ├─ Anaheim_Offer.pdf
   └─ Anaheim_Offer.png
```

## 构建

双击 `build.bat`，或命令行：

```
build.bat        :: 默认 1200dpi PNG
build.bat 600    :: 改成 600dpi
```

产出：

| 文件 | 说明 |
| --- | --- |
| `out/Anaheim_Offer.pdf` | 矢量 PDF，A4 210×297mm，单页 |
| `out/Anaheim_Offer.png` | 位图，默认 1200dpi → 9922×14032 px（210×297mm） |

构建结束会自动删除 `main.aux` / `main.log` / `main.out` / `main.pdf` 等中间文件；
若编译失败则保留 `out/main.log` 供排查。

> TikZ 用的是页面绝对定位（`remember picture`），**必须编译两遍**才出图，
> `build.bat` 已经自动跑了两遍。用编辑器一键编译时若第一遍是白页，再跑一遍即可；
> 或用 `latexmk -xelatex main.tex`（会自动重跑）。

## 可自定义的字段

全部在 `main.tex` 第一节，改完直接重新构建：

| 宏 | 默认值 | 出现位置 |
| --- | --- | --- |
| `\AECode` | `U.C.0114` | 右上收件人栏第 1 行 |
| `\AEName` | `Katsuragi Lilja` | 收件人栏第 2 行 |
| `\AESurname` | `Lilja` | 称谓行「Dear Miss. **Lilja**」 |
| `\AEHonorific` | `Miss.` | 称谓行「Dear **Miss.** Lilja」 |
| `\AERole` | `Pilot` | 收件人栏 + 正文「a full-time Pilot」 |
| `\AECity` | `Stockholm, Sweden` | 收件人栏 + 正文「branch in Stockholm, Sweden」 |
| `\AEPostalCode` | `Postal Code: 0114514` | 收件人栏 |
| `\AERegion` | `Earth Sphere` | 收件人栏 |
| `\AECompany` | `Anaheim Electronics` | 品牌行、正文、落款公司 |
| `\AEOnboardingDate` | `10 January 2027` | 正文第二段入职日期 |
| `\AEReplyDeadline` | `03 January 2027` | 正文第三段答复截止日 |
| `\AEHeading` | `FORMAL APPOINTMENT LETTER` | 页首标题 |
| `\AESubject` | `Subject: Formal Employment Invitation` | 主题行 |
| `\AESignRole` | `Head of Human Resources` | 落款职位 |

正文三段 `\AEParaOne` / `\AEParaTwo` / `\AEParaThree`、欢迎句 `\AEWelcome`、
联系块 `\AEContact` 都是整段可改的自由文本。

## 换行规则（重要）

原 HTML 用 `white-space:nowrap` + `<br>` 手工断行，模板照搬：

- 文本里的 `\\` = 换行，位置与原文逐行对应，**不要随意删**；
- 一行太长会像网页里一样直接溢出边框，编译日志报 `Overfull \hbox (... too wide)`，
  在该行语义合适的位置补一个 `\\` 即可（`\hbox to` 的宽度就是 CSS 里声明的栏宽：
  正文 83%、收件人栏 24%）。

## 版式参数

都在 `anaheim-letter.sty` 顶部的「版式常量」区：

- `\AESbody` / `\AELbody` 等：各区块字号与行距（mm）；
- `\AEYbrand` / `\AEYhead` / `\AEYrecip` …：各文本块**首行基线**相对页面顶边的位置；
- `\AEXleft` / `\AEXrecip` / `\AEXsign` …：横向锚点；
- `\AEimg*W`：四张图片的显示宽度（高度按原图比例自动算）。

改动这些值只会移动整块，不影响文字内容。

## 与原 HTML 的对应关系（复刻依据）

| HTML | LaTeX |
| --- | --- |
| `--paper:#F8F3E3` | `AEpaper` |
| `--blue:#8293b0` | `AEblue` |
| `--ink:#080808` | `AEink` |
| `font-family:Arial` | `\setmainfont{Arial}` |
| `.brand-top` 的 Georgia | `\AEgeorgia` |
| `.frame` `border:1.05mm` | 0.794mm（浏览器把 1.05mm 取整成 3 个 CSS px，实测描边中心线还原） |
| `.heading` `letter-spacing:.03mm` | 省略（浏览器实际未生效） |
| `.signoff` `text-indent:2em` | 起点取 66.8% + 8.7mm |

实测比对（与原 HTML 的 Chrome 渲染逐行对齐，600dpi 位图 + PDF 文字层双重校验）：
所有文本块左端偏差 0.00mm、基线偏差 ≤0.17mm、行宽偏差 ≤0.25mm；
边框四条边的位置与粗细偏差 ≤0.04mm；四张图片位置偏差 ≤0.13mm。

## 依赖

- XeLaTeX（TeX Live 2025/2026，需 `fontspec`、`tikz`、`geometry`、`xcolor`、`hyperref`）
- 系统字体：Arial、Georgia（Windows 自带；非 Windows 需改 `\AEfontdir` 或删掉路径回退）
- `pdftoppm`（poppler，TeX Live 自带）
