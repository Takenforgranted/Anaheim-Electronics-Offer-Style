<p align="right"><sub><i>Katsuragi Lilja, with her Mom Katsuragi Misato, will return in Mobile Suit Gundam: Hathaway's Flash III</i></sub></p>

# Anaheim Electronics Offer 物料制作模板（LaTeX & HTML）

先构建了一份网页版（HTML/CSS）的「阿纳海姆正式Offer」，
之后使用latex1:1 复刻成可参数化的 LaTeX 模板：

坐标全部沿用原页面的盒模型，逐行对齐，一次构建同时产出**矢量 PDF**与 **1200dpi PNG**，
正文里所有会变的东西（编号、姓名、称谓、职位、驻地、邮编、两个日期、公司名）都收在 `main.tex` 的十几个宏里，可自定义。

> 将你的天赋带到阿纳海姆吧！

## 效果

<img src="ae-latex/out/Anaheim_Offer.png" width="640" alt="Anaheim Electronics — Formal Appointment Letter">

| 输出 | 规格 |
| --- | --- |
| [`ae-latex/out/Anaheim_Offer.pdf`](ae-latex/out/Anaheim_Offer.pdf) | A4 210×297mm 单页，纯矢量（文字 + 图形，无位图背景） |
| [`ae-latex/out/Anaheim_Offer.png`](ae-latex/out/Anaheim_Offer.png) | 9922×14032 px，1200dpi，由矢量直接光栅化 |

## 环境

| 项 | 要求 |
| --- | --- |
| 引擎 | **XeLaTeX**（TeX Live 2025 / 2026 已验证，2026 实机） |
| 宏包 | `fontspec` `tikz` `geometry` `xcolor` `graphicx` `hyperref` `expl3`（TeX Live 全量安装即自带） |
| 字体 | **Arial**、**Georgia**（Windows 自带；其它平台改 `anaheim-letter.sty` 里的 `\AEfontdir` 或删掉路径回退） |
| 位图 | `pdftoppm`（poppler，TeX Live 自带） |
| 平台 | Windows（`build.bat`）；macOS / Linux 把三条命令抄进 shell 脚本即可 |

## 快速开始

```bat
cd ae-latex
build.bat          :: 默认 1200dpi
build.bat 600      :: 想小一点就传参
```

`out/` 里只会留下 `Anaheim_Offer.pdf` 与 `Anaheim_Offer.png` 两个成品，中间文件（`.aux` / `.log` / `.out` / `main.pdf`）构建成功后自动删除，失败时才保留 `out/main.log` 供排查。

手动编译也可以，但**必须跑两遍**（TikZ 的页面绝对定位依赖 `.aux`，单遍是白页）：

```bat
xelatex main.tex
xelatex main.tex
```

## 目录结构

```
.
├─ AE-Offer-HTML/
│  ├─ anaheim_offer_lilja_final_v5.html          原始设计（单文件 HTML，图内嵌 base64）
│  └─ anaheim_offer_lilja_final_v5_1200dpi.png   原始设计稿（位图版，供对照）
└─ ae-latex/
   ├─ main.tex               ← 只改这个：全部可自定义内容
   ├─ anaheim-letter.sty     ← 版式内核：坐标 / 字号 / 行距 / 图片位置
   ├─ build.bat              ← 一键构建
   ├─ README.md              ← 模板用法详版（字段表、换行规则、参数说明）
   ├─ assets/                ← 从 HTML 里抽出的 4 张 PNG
   └─ out/                   ← 成品
```

## 自定义

打开 `ae-latex/main.tex` 第一节，改宏即可，收件人栏是**拼**出来的，会跟着同步：

| 宏 | 默认值 | 出现位置 |
| --- | --- | --- |
| `\AECode` | `U.C.0114` | 收件人栏第 1 行 |
| `\AEName` | `Katsuragi Lilja` | 收件人栏第 2 行 |
| `\AEHonorific` + `\AESurname` | `Miss.` + `Lilja` | 称谓「Dear Miss. Lilja,」 |
| `\AERole` | `Pilot` | 收件人栏 + 正文 |
| `\AECity` | `Stockholm, Sweden` | 收件人栏 + 正文 |
| `\AEPostalCode` / `\AERegion` | `Postal Code: 0114514` / `Earth Sphere` | 收件人栏 |
| `\AECompany` | `Anaheim Electronics` | 品牌行、正文、落款 |
| `\AEOnboardingDate` | `10 January 2027` | 正文第二段 |
| `\AEReplyDeadline` | `03 January 2027` | 正文第三段 |

完整字段表、换行规则（`\\` 与原文 `<br>` 一一对应）、版式参数怎么调，见 **[ae-latex/README.md](ae-latex/README.md)**。

## 复刻是怎么做的

- **坐标**：原 CSS 的百分比直接乘页面尺寸换成毫米，原点取页面左上角；
  每行文字单独一个 TikZ 节点，基线 = 首行基线 + i×行距，绕开 TeX 行盒的 ascent/descent 差异。
- **配色**：`#F8F3E3` 纸色 / `#8293B0` 蓝 / `#080808` 墨色，与原页面 `:root` 一致。
- **字体**：正文 Arial，右上角品牌行 Georgia，字号与行距按 CSS 的 mm/pt 原值。

几处「照抄 CSS 就会错」的地方，都是按浏览器实际渲染结果还原的：

1. CSS 写 `border:1.05mm`，Chrome 实际取整成 3 个 CSS px（**0.794mm**），四条边还各自对齐设备像素；
2. LaTeX 默认 `\nonfrenchspacing`，冒号/句号后词距会加宽（本例一处差 0.4mm），必须 `\frenchspacing`；
3. 行距要按 Chrome 取整后的 27px（**7.146mm**），不是 1.66×4.35=7.221mm；
4. `letter-spacing` 半生效：标题的 .03mm 实际没生效、品牌行的 .05mm 生效了。

### 实测精度

以 Chrome 打印同一份 HTML 得到的 PDF 为基准，600dpi 位图 + PDF 文字层双重比对：

| 项 | 偏差 |
| --- | --- |
| 各文本块左端 / 横向位置 | 0.00mm |
| 各文本行基线 | ≤0.17mm（栅格噪声级） |
| 行宽（字推进累计） | ≤0.25mm |
| 边框四边位置与粗细 | ≤0.04mm |
| 四张图片位置 | ≤0.13mm（来自浏览器页面尺寸 594.96pt 与 A4 595.28pt 的 0.05% 缩放差） |

## 已知限制

- 必须编译两遍，否则白页；
- 正文是「手工断行」的（等价于原页面的 `white-space:nowrap`），改长文字需要自己补 `\\`，
  超宽时日志会打印 `** anaheim-letter: 有一行文字宽 XX mm，超过了栏宽 XX mm…`；
- 字体依赖 Arial / Georgia，缺失时 XeLaTeX 会退回默认字体、字宽对不上；
- 单页设计，内容变多不会自动分页。

## 致谢

最后，向传奇**偶研彗星**——**噶斯巴尔·扎维·乌昂**以及传奇**高槻马士文**——**博多徽太郎**致敬：U149，启动！
