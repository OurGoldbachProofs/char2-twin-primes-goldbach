# 特征二多项式环上的一致孪生素数与强二元哥德巴赫猜想 / Uniform twin primes and strong binary Goldbach over $\mathbb{F}_q[T]$ in characteristic two

本仓库是 [`429349613/fq-char2-superpoly-chowla`](https://github.com/429349613/fq-char2-superpoly-chowla)（发行版 `v1.0.0`，Lean 验证提交 `a304790`）中两项无条件 Lean 4.36 形式化主定理的最小传递依赖抽取仓。对每个固定特征二有限域 $K = \mathbb{F}_q$（$q = 2^a \ge 2$，包括 $\mathbb{F}_2$），本仓库完整形式化了：(1) 全体次数小于 $n$ 的容许非零移位 $h$ 上的一致孪生素数（及特征二等次哥德巴赫）Hardy–Littlewood 渐近公式；(2) 全体 $n$ 次容许首一目标 $H$ 上的一致不等次强二元哥德巴赫渐近公式（$\deg P = n, \deg Q = n - 1, P + Q = H$）以及 $\mathbb{F}_2[T]$ 精确存在性签名 `strong_goldbach_f2t`。全部顶层定理无额外解析假设，仅依赖 Lean 三条标准公理 `propext`、`Classical.choice` 与 `Quot.sound`。紧箱闭合限于特征二且次数阈值 $n_{\ast}(K)$ 为定性存在性（未有效化）；固定奇特征与场阶随 $n$ 变化的一致性仍开放。

This repository is a minimal transitive Lean 4.36 extraction of two unconditional main theorems from [`429349613/fq-char2-superpoly-chowla`](https://github.com/429349613/fq-char2-superpoly-chowla) (`v1.0.0`, Lean verification commit `a304790`). For every fixed finite field $K = \mathbb{F}_q$ of characteristic two ($q = 2^a \ge 2$, including $\mathbb{F}_2$), it formalizes: (1) the Hardy–Littlewood twin-prime (and equal-degree Goldbach) asymptotic uniformly over all admissible nonzero shifts $h$ of degree less than $n$; and (2) the unequal-degree strong binary Goldbach asymptotic counting monic irreducible pairs $(P, Q)$ of degrees $(n, n - 1)$ with $P + Q = H$, uniformly over all admissible monic $H$ of degree $n$, together with the binary existence statement `strong_goldbach_f2t`. All top-level theorems take no extra analytic hypotheses and depend exclusively on `propext`, `Classical.choice`, and `Quot.sound`. The compact-box closure is restricted to characteristic two and the existence threshold $n_{\ast}(K)$ is qualitative (non-effective as stated); fixed odd prime powers and uniformity as $|K|$ varies with $n$ remain open.

## 主要结果 / Main results

| 结果 / Result | 范围与假设 / Scope and assumptions | 状态与证据 / Status and evidence |
| --- | --- | --- |
| 一致孪生素数与等次哥德巴赫渐近公式：$\lim_{n\to\infty}\sup_{h\in\mathcal{J}_n(K)}\left|\frac{n^2 N_n(K;h)}{|K|^n\mathfrak{S}_K(h)}-1\right|=0$ | 固定特征二有限域 $K$（$|K|=2^a\ge 2$）；$h\neq 0$、$\deg h < n$；当 $|K|=2$ 时要求 $T(T+1)\mid h$，$|K|\ge 4$ 无局部限制；定性极限，无额外解析假设 | Lean 4.36 已验证：[Results.lean](Results.lean) (`uniform_twin_primes_and_equal_degree_goldbach`) · [Audit.lean](Audit.lean) · 论文第 1–8 节 [papers/main.pdf](papers/main.pdf) |
| 一致强二元哥德巴赫渐近公式：$\lim_{n\to\infty}\sup_{H\in\mathcal{H}_n(K)}\left|\frac{n(n-1)G_n(K;H)}{|K|^{n-1}\mathfrak{S}_K(H)}-1\right|=0$ | 固定特征二有限域 $K$（$|K|=2^a\ge 2$）；首一 $H$、$\deg H = n$；当 $|K|=2$ 时要求 $T(T+1)\mid H$，$|K|\ge 4$ 无局部限制；计首一不可约对 $(P,Q)\in\mathcal{P}_n\times\mathcal{P}_{n-1}$ 满足 $P+Q=H$；无额外解析假设 | Lean 4.36 已验证：[Results.lean](Results.lean) (`uniform_strong_binary_goldbach`) · [Audit.lean](Audit.lean) · 论文第 9 节 [papers/main.pdf](papers/main.pdf) |
| 一致存在性阈值与二元域强哥德巴赫存在性 | 对每个固定特征二 $K$ 存在与目标无关的阈值 $n_{\ast}(K)$；特别地对 $\mathbb{F}_2[T]$，所有次数 $\ge N_0$ 且被 $X^2+X$ 整除的 $F$ 均可表为不可约 $P+Q$（$\deg P = \deg F > \deg Q$）；阈值非有效 | Lean 4.36 已验证：[Results.lean](Results.lean) (`uniform_strong_binary_goldbach_existence`, `strong_goldbach_f2t_endpoint`) · [Audit.lean](Audit.lean) · 论文推论 1.5 |
| 特征无关光滑领圈归约 | 任意固定素数幂 $q\ge 2$（不论奇偶），仅依赖曲线上的 Weil Riemann 猜想与一维 Kloosterman 界，将两点素数渐近归约至次数 $\le (\frac{1}{2}-\delta)n$ 的紧带号箱（含领圈衰减指数 $\frac{3}{2}-\sqrt{2}$） | 纸面证明覆盖全部固定奇偶 $q\ge 2$（论文定理 1.3、命题 9.1）；特征二情形已完整嵌入 Lean `Part63` 与 `Part64` |

## 研究背景与证明方法 / Context and proof method

在固定有限域大小 $q$ 而令次数 $n \to \infty$ 的情形：

- Sawin 与 Shusterman（*Annals of Mathematics* 196 (2022), 457–506）对充分大的奇素数幂（$q > p^2 e^2$）与固定移位证明了 $\mathbb{F}_q[T]$ 上的 Chowla 猜想与孪生素数猜想；Sawin（*Acta Mathematica* 233 (2024), 285–418）进一步在奇特征充分大 $q$ 下证明了无平方因子同余类上因式分解函数的平方根相消。
- 在特征二下，Conn（`hexagon:2612.01091v1`, 2026）对固定偶素数幂 $q \ge 2^{19}$ 证明了固定移位孪生素数与 Chowla 猜想；Pollack（*Int. J. Number Theory* 7 (2011), 579–591）界定了多项式二元哥德巴赫问题的不可表例外集，未对小 $q$ 下每个容许目标逐个建立渐近公式。
- 本工作将特征二下的一致孪生素数与强二元哥德巴赫渐近公式的范围下推至**全部固定偶素数幂 $q = 2^a \ge 2$（包括最小域 $q = 2$）**，并涵盖任意容许移动目标（$\deg h < n$ 或 $\deg H = n$）。

证明路线分为两部分：

1. **光滑 Gevrey-$G^2$ 半边领圈与分层 $L^2$ 归约（适用任意固定 $q \ge 2$）**：用支集在 $[\frac{1}{2}-2\delta, \frac{1}{2}+2\delta]$、振幅与宽度均为 $O(\delta)$ 的 Gevrey-$G^2$ 光滑隆起替代硬截断，配合一致 Euler 分解、$[0.499n, 0.501n]^2$ 倒数能量角区（Heath-Brown 分解与一维 Kloosterman 和）以及粗糙主导区间的代数线性因子恒等式，在领圈上获得 $O_q(\delta^{\frac{3}{2}-\sqrt{2}}\log(1/\delta) + e^{-0.03/\delta})$ 衰减；对强二元哥德巴赫，利用次高次系数可加性将深度 $1$ 短区间展开为 $q$ 个完全乘性 Hayes 迹特征（$L(u, \psi_\infty) \equiv 1$），保持同一奇异级数 $\mathfrak{S}_q(H)$ 且无无穷远局部因子。
2. **特征二紧带号箱闭合（`Part63` 与 `Part64`）**：利用特征二下维数接近 $n_0/2$ 的 Frobenius 核纤维匹配半次边界 $(\frac{1}{2}-\delta)n$，结合 Stickelberger–Pellet–Berlekamp 奇行与零亏格偶次局部分解（2-进 Witt 向量模 $8\mathcal{W}$）、由内置 Hayes 射线类平方根输入支撑的联合 Bessel 轴权方差估计、双向长轴相消（方向 2 同时固定无平方因子除子的剩余类与多项式迹）、迹过滤轴素多项式与顶部 1 系数冻结的异奇偶低对角估计，以及四路偶阶 Brun 细缝消去，将紧带号箱界定为 $O_{q,\delta}((\log n)^{32}/n^3) = o_{q,\delta}(n^{-2})$，令 $\delta \downarrow 0$ 完成证明。

## 构建与核验 / Build and verification

- **工具链与依赖锁定**：Lean `v4.36.0`（[`lean-toolchain`](lean-toolchain)）、Mathlib4 `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`、上游 `Char2Chowla` `14025b636c5397ba9719350473e1b0e2361b17de`（[`lakefile.toml`](lakefile.toml)、[`lake-manifest.json`](lake-manifest.json)），以及适配至 Lean 4.36 的本地 `lean/vendor/hayes-436/`（上游 Ruiyi Zhang `41ed23dbe570583c4152585598e7f11bce595778`，Apache-2.0）。
- **模块规模**：本抽取仓包含 457 个 `.lean` 文件（430 个最小传递依赖 `SuperPolyChar2` 模块 + 25 个 `vendor/hayes-436` 文件 + 顶层 [`Results.lean`](Results.lean) 与 [`Audit.lean`](Audit.lean)），共计 115,020 行。
- **顶层入口**：[`Results.lean`](Results.lean)（导出全部顶层定理）与 [`Audit.lean`](Audit.lean)（运行 `#check` 与 `#print axioms`）。

### 复现命令

```sh
lake exe cache get
lake --wfail build Results Audit
lake env lean Audit.lean
```

### 实测核验记录（2026-12-14 09:23 UTC）

在本机独立抽取目录（Windows / Lean `v4.36.0`，复用已预编译的上游 `mathlib` 与 `Char2Chowla` 包，全部 457 个本地 `.lean` 文件从源码完整编译）中执行上述构建与审计：

- `lake --wfail build Results Audit`：退出码 `0`，完成 `19,268` 项任务，0 错误、0 警告、0 `sorry`、0 `admit`。
- `lake env lean Audit.lean`：退出码 `0`，全部 9 条 `#print axioms` 输出（含 `uniform_twin_primes_and_equal_degree_goldbach`、`uniform_strong_binary_goldbach`、`uniform_strong_binary_goldbach_existence`、`strong_goldbach_f2t_endpoint` 及其底层入口）均严格仅依赖 `[propext, Classical.choice, Quot.sound]`。
- 完整机器核验记录与文件校验和见 [`verification.json`](verification.json) 与 [`SHA256SUMS`](SHA256SUMS)；上游单仓全库（20,952 项任务、1,423 条 `AxiomsCheck` 声明 / 3,372 条独立审计声明）与独立 Python 3.14 有限检查（100,573 条孪生素数断言 + 224,000+ 条强二元哥德巴赫断言）记录于上游 `v1.0.0` 发行版及论文第 10 节。

## 提交与贡献 / Contributions and milestones

| 贡献 / Contribution | 提交者与证据 / Contributor and evidence | 时间、事件与时区 / Time, event, and timezone |
| --- | --- | --- |
| `Part63` 无条件特征二一致孪生素数形式化合入 `main` | `@429349613`（Changlong Du），上游提交 `621ef63` | 2026-12-14 07:33 UTC（本机 `main` 合入与 20,718 项构建验证） |
| `Part64` 无条件特征二强二元哥德巴赫（118 模块）形式化完成 | `@429349613`（Changlong Du），上游提交 `1ce0f47` | 2026-12-14 08:21 UTC（Git 作者提交时间 `16:21 +08:00`） |
| `Part64StrongGoldbach` 接入主库与 `AxiomsCheck` 全库复验通过 | `@429349613`（Changlong Du），上游提交 `a304790`（20,952 项构建、0 警告、三标准公理） | 2026-12-14 08:45 UTC（本机全库 `--wfail` 与公理审计完成） |
| 上游 `429349613/fq-char2-superpoly-chowla` 推送 `main` 并发布 `v1.0.0` Release | `@429349613`（Changlong Du），提交 `8002898` / `5d57d04`，[Release `v1.0.0`](https://github.com/429349613/fq-char2-superpoly-chowla/releases/tag/v1.0.0) | 2026-12-14 08:56 UTC（GitHub 公开推送与 Release 发布） |
| 最小传递依赖抽取、独立源码重编验证与 `OurGoldbachProofs` 仓发布 | `@429349613`（Changlong Du），`Results.lean` / `Audit.lean`（19,268 项任务通过） | 2026-12-14 09:23 UTC（独立抽取仓源码构建与 `Audit.lean` 通过） |

## 论文、引用与许可证 / Paper, citation, and license

- **随附论文（保留既有个人作者署名 `Changlong Du`，遵循组织规范中尊重已有论文署名的原则）**：
  - 英文版（60 页）：[`papers/main.pdf`](papers/main.pdf) · [`papers/main.tex`](papers/main.tex)
  - 中文版（54 页）：[`papers/main_zh.pdf`](papers/main_zh.pdf) · [`papers/main_zh.tex`](papers/main_zh.tex)
  - 参考文献与声明对应表：[`papers/refs.bib`](papers/refs.bib) · [`papers/claim_ledger.md`](papers/claim_ledger.md)
- **上游仓与归档**：[`429349613/fq-char2-superpoly-chowla`](https://github.com/429349613/fq-char2-superpoly-chowla)（Release `v1.0.0`，Zenodo 概念 DOI [`10.5281/zenodo.25012626`](https://doi.org/10.5281/zenodo.25012626)）。推荐引用元数据见 [`CITATION.cff`](CITATION.cff) 与 [`.zenodo.json`](.zenodo.json)。
- **许可证与第三方来源**：本仓库主体代码采用 [MIT 许可证](LICENSE)（Copyright (c) 2026 Changlong Du）。上游依赖 `Char2Chowla` 采用 MIT 许可证；本地适配的 `lean/vendor/hayes-436/` 与 Mathlib4 采用 [Apache-2.0 许可证](LICENSES/Apache-2.0.txt)。详见 [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md)、[`SOURCES.md`](SOURCES.md) 与 [`CREDITS.md`](CREDITS.md)。
