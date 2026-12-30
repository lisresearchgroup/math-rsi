<div align="center">

# <picture><source media="(prefers-color-scheme: dark)" srcset="figures/mathrsi/branding/mark-c-dark.png"><img src="figures/mathrsi/branding/mark-c-light.png" width="76" height="38" align="middle" alt=""></picture> MathRSI<br><sub><sup><em>SII MathRSI Team</em></sup></sub>

**面向数学探索与证明的自进化智能体系统。**<br>让 Claude Code 与 Codex 执行可读的 Markdown 技能与领域核验器。

[![项目主页 / EN + 中文](figures/mathrsi/badges/visual-tour.zh-CN.svg)](https://lisresearchgroup.github.io/math-rsi/ "项目主页 / EN + 中文")&nbsp; [![快速开始 / 立即上手](figures/mathrsi/badges/quick-start.zh-CN.svg)](#开始使用)&nbsp; [![数学成果 / 7 个案例](figures/mathrsi/badges/results.zh-CN.svg)](case-studies/README.md)&nbsp; [![Agent 指南 / 工作流 + Wiki](figures/mathrsi/badges/agent-guide.zh-CN.svg)](docs/WORKFLOWS.md)&nbsp; [![贡献者 / 团队](figures/mathrsi/badges/contributors.zh-CN.svg)](#contributors)&nbsp; [![EN / English](figures/mathrsi/badges/lang-en.svg)](README.md)

</div>

MathRSI 结合通用工作流、领域插件与单题研究知识库，引导 Claude Code 或 Codex 完成文献调研、路线探索、证明、审阅、验证与交付。研究成果和失败经验持续用于改进工作流与插件。

[![MathRSI 主页 v0 → v8.1 演进回放](figures/mathrsi/media/evolution.gif?v=8.1-dec20)](figures/mathrsi/media/evolution.mp4?v=8.1-dec20)

*真实主页 v0 → v8.1 演进回放。点击观看 MP4；[完整交互主页](https://lisresearchgroup.github.io/math-rsi/) · [七个数学案例与核验范围](case-studies/README.md)。*

**43 位码研究回放**

[![MathRSI 工作台总览](figures/mathrsi/media/workbench-zh.webp)](figures/mathrsi/media/workbench-zh.mp4)

*打开[交互工作台](https://lisresearchgroup.github.io/math-rsi/workbench/index.html?lang=zh#wb-demo) · [观看中文 MP4](figures/mathrsi/media/workbench-zh.mp4)。三位研究角色重演已完成的证明，回放中的生成矩阵和排除见证来自项目归档。*

<a id="news"></a>

## 📢 版本动态

[2026 年 11 月数学成果](https://lisresearchgroup.github.io/math-rsi/november-2026-zh.html)

- **Anthropic 十篇密码学笔记专题页 · 2026-12-25** — 中英双语交互专题页面汇总八篇笔记中十一个开放问题的构造与证明（`#196` 无 CFSG 对称群与交错群有向直径 `exp(O(log² n))`、`#178` 独立无 CFSG 准多项式字符串/图同构与规范形、`#181` 端到端 Lean 4.34.1 移位共轭实现、`#201` Delsarte 三问、`#202` 列表译码、`#203` Tanner 码、`#213` 加法基、`#146` 显式 Walsh–Hadamard 分离多项式）及两项定量上下界突破（`#216` 三正则多重图等分割 `0.1202 → 0.117484844`，中继候选 `C19-B2b*` `0.117443145` 待复核；`#217` 超立方体切边较 Wang–Zhang `+75.24%`）。[交互专题页](https://lisresearchgroup.github.io/math-rsi/crypto-notes.html) · [#217 v4 报告（PDF）](papers/crypto-notes/reports/MathRSI-217-v4.pdf) · [#181 v8 报告（PDF）](papers/crypto-notes/reports/MathRSI-181-v8.pdf)
- **三正则多重图等分割 · 2026-12-24** — R153 工作报告证明，对顶点数 $N\ge23{,}148{,}096$ 的任意三正则多重图，等分割宽度至多为 $0.117730590N$，上界系数较 $0.1202$ 降低 2.054%。[论文（PDF）](papers/mathrsi-216/MathRSI-216-R153.pdf) · [证明与复验包](papers/mathrsi-216/MathRSI-216-review.zip) · [LaTeX 源码](papers/mathrsi-216/MathRSI-216-LaTeX.zip) · [交互迭代图](https://lisresearchgroup.github.io/math-rsi/papers/mathrsi-216/rounds.html)
- **Property B 技术报告 · 2026-12-21** — 《Hypergraph Two-Coloring: Improved Lower Bounds for Property B》正式报告汇集 5–12 元的八项下界改进与所有 $k\ge12$ 的 Lean 统一定理。加性增益至少为 $\lfloor 2^{k/2}/[8(1+\ln k)]\rfloor$，随 $k$ 指数增长但保持渐近主阶。[报告（PDF）](case-studies/property-b/paper/paper-propertyb-mathrsi.pdf) · [LaTeX 源码包](case-studies/property-b/paper/PropertyB_MathRSI_Report.zip)
- **[v8.1](https://github.com/lisresearchgroup/math-rsi/releases/tag/v8.1) · 2026-12-20** — Q₇ 极大匹配最小边数恰为 47；统一报告整理 Q₆/Q₇ 路径与圈延拓。[报告（PDF）](papers/ruskey-savage-q6-q7-20261220.pdf)
- **二元纠错码 251 项下界改进报告** · 2026-12-18 — 利用有限域几何分级 Construction X、伴随式引导的奇偶扩展与共享校验穿孔，在 $72\le n\le 240$、$16\le k\le 113$ 上确立 251 项经核验的 $d_2(n,k)$ 新下界：相对 Grassl 码表 191 项 $+1$、60 项 $+2$，相对经传导收敛的外部公开基线（`Ext.`）214 项 $+1$、37 项 $+2$。其中 191 项（含全部 37 项相对 `Ext.` 的 $+2$ 跃升）由显式矩阵或定理 1 确定性求值独立完成 Tier-1 核验；60 项为以 Duplichan 循环码库为条件的 Tier-2 核验（另有 8 组仅验满秩的候选待精确子码距离证书，已排除）。报告附 4 条固定母码接口下的精确最优性定理（$\mu=4,\mu=23,m=17,m=15$），证明 0/251 组参数可由循环/扩展循环码达到，并完全覆盖此前 18 组 `v8` 下界（保留 15 项，将 $[76,45]$、$[77,46]$、$[79,47]$ 由距离 11 升至 12；本 251 项报告无 Lean 形式化）。[结果报告（PDF）](papers/ecc-251-lower-bounds-20261218.pdf) · [论文与报告目录](papers/README.md) · [v8 57 项参数账本](https://lisresearchgroup.github.io/math-rsi/ecc-intervals.html)
- **度直径预印本 · 2026-12-15** — 12 项后续构造，其中 9 项载于 12 月 8 日 Comellas 表历史；(12,5) 达 42,438 点，(15,6) 达 1,428,363 点。[预印本（PDF）](case-studies/degree-diameter/paper/main.pdf) · [逐组成果](case-studies/degree-diameter/followup/README.md)
- **Alon–Jaeger–Tarsi（AJT）预印本** · 2026-12-02 — SII MathRSI Team 以数学证明与已核整数证书，将 TCSExam 报告的 F₅ 上九维结论推进至十三维。同事的 2026-12-01 材料贡献了十二维与十三维补充证明。完整 Lean 覆盖至十二维；十三维的 Lean 证书步骤以书面无重量七引理为前提。p ≥ 7 时，Yu 的界及后续工作已覆盖至十三维的范围。F₅ 上一般十四维仍开放。[预印本（PDF）](case-studies/ajt/paper.pdf) · [案例与 Lean 源码](case-studies/ajt/README.md) · [讨论](https://github.com/lisresearchgroup/math-rsi/pull/67)
- **[v8](https://github.com/lisresearchgroup/math-rsi/releases/tag/v8)** · 2026-11-23 — 18 组参数有了更好的二元线性码，生成矩阵可以直接下载。上界方面，从已发表的定理推出了 32 项改进，其中 9 项确定了最优距离。另有两项等待原研究项目最终验收。
- **[v7](https://github.com/lisresearchgroup/math-rsi/releases/tag/v7)** · 2026-11-22 — 七维超立方体的工作证明已覆盖所有匹配，每个匹配都能延拓为哈密顿圈。凸多边形研究的新稿给出了 ES(8) ≤ 294、ES(9) ≤ 1,100、ES(10) ≤ 3,980 三个上界。
- **[v6](https://github.com/lisresearchgroup/math-rsi/releases/tag/v6)** · 2026-11-20 — 七维超立方体中，保证匹配能延拓为哈密顿圈的门槛从至少 57 条边降至至少 56 条。八维超立方体中，无四边形子图的最大边数被限定在 682 与 683 之间。

<details>
<summary>早期版本（v1–v5）</summary>

- **[v5](https://github.com/lisresearchgroup/math-rsi/releases/tag/v5)** · 2026-11-14 — 在七维超立方体中，至少含 57 条边的匹配都能延拓为哈密顿圈。证明通过改变同一个匹配的表示来复用已有定理，这个技巧也进入了通用工作流。
- **[v4](https://github.com/lisresearchgroup/math-rsi/releases/tag/v4)** · 2026-11-08 — 从凸多边形的证明中，团队提炼出一种方法，沿不等式逐步回溯，找出必须同时取等的条件。度–直径插件也加入了构造更大图的方法。
- **[v3](https://github.com/lisresearchgroup/math-rsi/tree/v3)** · 2026-11-04 — 新增三个插件，分别研究超立方体中的无四边形子图、超立方体匹配延拓和凸多边形。MathRSI 由此覆盖六个数学领域。
- **[v2](https://github.com/lisresearchgroup/math-rsi/tree/v2)** · 2026-11-03 — 度–直径插件加入 MathRSI。团队用这个插件首次试行版本维护流程，把图构造中积累的经验写回通用工作流。
- **[v1](https://github.com/lisresearchgroup/math-rsi/tree/v1)** · 2026-11-03 — 从超图二染色（Property B）和编码理论两项研究中，团队提炼出第一套通用工作流，涵盖问题界定、路线探索、证明、核验和交接。

</details>


<a id="开始使用"></a>

## 1. 🚀 快速开始

**一键启动数学工作台。** 准备好 Git、Python 3.10+、[pipx](https://pipx.pypa.io/stable/installation/) 和已登录的 Agent 客户端，在终端运行：

```sh
git clone --depth 1 https://github.com/lisresearchgroup/math-rsi.git
pipx install "git+https://github.com/wanshuiyin/SuperARIS.git"
mathrsi
```

在向导里选择自己的课题目录；提示填写 MathRSI 仓库时，选择刚克隆的 `math-rsi` 文件夹，再选团队和模型。以后打开工作台，直接输入 `mathrsi`。

**直接用 Claude Code 或 Codex。** 在客户端打开克隆的 `math-rsi` 文件夹，并允许访问课题目录。在 Claude Code 输入 `/mathrsi-research 研究 ../my-problem/problem.md 中的问题`；在 Codex 用 `$mathrsi-research` 接同一句请求。

**按需接入独立审阅。** 例如，Claude Code 可以通过 MCP 请 Codex 检查一份证明。[连接 MCP 审阅者](docs/REVIEWER_MCP.md) · [完整安装、验稿与恢复指南](docs/QUICKSTART.md)

<a id="六个数学方向"></a>

## 2. 🧮 数学成果

七个数学案例同时积累数学结果和可复用方法，由六个领域插件支持。AJT 复用 ECC 插件。[公开主页](https://lisresearchgroup.github.io/math-rsi/) · [本地运行方法](docs/HOMEPAGE.md)。**[中英可视化导览](https://lisresearchgroup.github.io/math-rsi/)**展示问题、成果与演进；**[七案例统一索引](case-studies/README.md)**连接证明、核验范围和可运行工具。

[![七个数学案例成果速览](figures/mathrsi/results-overview/results-overview.zh.svg?v=8.1-dec20)](case-studies/README.md)



- **Property B：** $k=5,\ldots,12$ 的八项有限下界改进；所有 $k\ge12$ 的 Lean 统一定理给出随 $k$ 指数增长的低阶加性增益。[报告（PDF）](case-studies/property-b/paper/paper-propertyb-mathrsi.pdf) · [证明与逐参数核验范围](case-studies/property-b/README.md)
- **纠错码。** 2026-12-18 报告在 $72\le n\le 240$、$16\le k\le 113$ 上确立 **251** 项 $d_2(n,k)$ 下界改进：**191 项 Tier-1** 独立矩阵/定理 1 核验（含全部 **37 项 $+2$** 相对外部基线跃升；相对 Grassl 为 **60 项 $+2$**）、**60 项 Tier-2** 以 Duplichan 循环码库为条件、4 条固定接口最优性定理与 0/251 循环码普查，完全覆盖此前 18 组 `v8` 下界（将 3 组由距离 11 升至 12；本 251 项报告无 Lean 形式化）。另在上界侧，37 项有证据支持的上界更新（5 项早期 + 32 项文献推论）与已有码相接，确定 **13** 组精确最优距离（另有 $[41,12]/[42,12]$ 两项待原项目最终验收）；早期五参数论文含带 4 条显式前提的 Lean 归约。[251 项下界报告（PDF）](papers/ecc-251-lower-bounds-20261218.pdf) · [全部论文与报告](papers/README.md) · [查看 v8 构造与矩阵](https://lisresearchgroup.github.io/math-rsi/ecc-intervals.html#lower) · [查看上界与证明](https://lisresearchgroup.github.io/math-rsi/ecc-intervals.html#upper) · [五参数论文（PDF）](plugins/ecc/archive/source/paper/main.pdf)
- **Degree–Diameter：** 12 项后续构造，9 项载于 12 月 8 日公开表历史；保留每组参数的最佳项目构造，包括 $(10,4)=2,567$、$(11,5)=37,632$、$(12,5)=42,438$、$(16,4)=16,416$ 与 $(15,6)=1,428,363$。[预印本（PDF）](case-studies/degree-diameter/paper/main.pdf) · [逐组构造与核验范围](case-studies/degree-diameter/README.zh-CN.md)
- **Erdős 第 86 题：** 七维超立方体的无四边形子图最多有 [304 条边](https://arxiv.org/abs/2611.27284)，$682\le\mathrm{ex}(Q_8,C_4)\le683$，渐近密度上界从 $0.60318$ 推进至 $\le0.5912405943$（`T3`）／$\le0.5912405942$（`T4`）。[结果与核验范围](case-studies/erdos-86/README.md)
- **Ruskey–Savage：** $Q_7$ 极大匹配最少恰为 47 条边（12 月报告的组合证明）；完整作者工作证明覆盖 $Q_7$ 任意匹配，保留 $Q_6$ 定理。任意维恰有两孔或四孔时，从自由根到任一异奇偶目标的 Hamilton 路也在报告中得到覆盖。待独立审阅，无 Lean。[报告（PDF）](papers/ruskey-savage-q6-q7-20261220.pdf) · [证明、复算与版本历史](case-studies/ruskey-savage-q7/README.md)
- **Happy Ending 与 $N(m,r,s)$：** 新同输入扇区缺额工作稿给出平面工作推论 $\mathrm{ES}(7)\le77$、$\mathrm{ES}(8)\le294$、$\mathrm{ES}(9)\le1100$、$\mathrm{ES}(10)\le3980$；独立数学审阅尚未完成。先前可重放的有限证书保留各自范围与来源。[现值、证据与复现](plugins/happy-ending/archive/nmrs-20261120/HANDOFF.md) · [案例导读](case-studies/happy-ending/README.md)
- **Alon–Jaeger–Tarsi（AJT）：** 论文证明覆盖所有 $p\ge5$ 素域上 $n\le13$ 的任意可逆矩阵。完整 Lean 至 $n\le12$；十三维的 Lean 证书步骤以书面无重量七引理为前提。仿射至 13 维、对称矩阵至 27 维继承这一论文／条件形式化状态。$\mathbb F_5$ 上一般十四维仍开放。[案例与 Lean 源码](case-studies/ajt/README.md) · [预印本（PDF）](case-studies/ajt/paper.pdf)

<a id="三层架构"></a>

## 3. 🧩 三层架构

![MathRSI 三层架构：Base 调用领域方法，读取、更新并复用任务工作区；独立维护改进 Base 和 Plugins](figures/mathrsi/architecture-three-layers.svg)

**Base**（`base/`）提供通用研究方法；**领域插件**（`plugins/`）提供专门数学和检查器；**任务工作区**保存单题规格、wiki、证明、证书与恢复状态。[架构与插件契约](docs/PLUGIN_CONTRACT.md) · [可编辑源文件与 GPT Image 版本](figures/mathrsi/README.md)

<a id="研究如何推进"></a>

## 4. 🔬 研究如何推进

主入口 [`mathrsi-research`](base/skills/mathrsi-research/SKILL.md) 协调 **准备 → 路线 → 证明 → 验证 → 交付**，从当前证据进入并读取每阶段实际产物。任务 wiki 贯穿读取、更新和再次使用；职责明确的协作者与跨模型 reviewer 参与研究。

| 当前需要 | 使用入口 |
| --- | --- |
| 明确新问题，调查文献 | [Prepare · 准备](base/skills/mathrsi-prepare/SKILL.md) |
| 续接研究或未完成证明 | [路线迭代](base/skills/mathrsi-route-loop/SKILL.md) · [证明推进](base/skills/mathrsi-prove/SKILL.md) |
| 检查并修复候选证明或证书 | [Verify · 验证](base/skills/mathrsi-verify/SKILL.md) · [证明修复示例](examples/proof-repair/README.md) |
| 交付已有成果并供后续复用 | [Handoff · 交付](base/skills/mathrsi-handoff/SKILL.md) |

[详细工作流与返回路径](docs/WORKFLOWS.md) · [六领域路由](docs/DOMAIN_ROUTING.md) · [工作区与记忆](docs/WORKSPACE.md)

<a id="研究经验如何改进工作流"></a>

## 5. 🔄 研究经验如何改进工作流

![研究证据经单独维护转为更强 Base 和更深领域插件](figures/mathrsi/research-to-capabilities.svg)

两条线共同演进：**共享 Base 的行为持续强化**，**领域 Plugins 持续扩展与深化**。独立的 [`mathrsi-meta-evolve`](base/skills/mathrsi-meta-evolve/SKILL.md) 维护流程把研究证据转成实际改动。

- **v8.1 通用流程与插件。** 从真实冲突出发联合调整冻结选择；依据剩余障碍选择下一项证明工具；证明受影响义务范围后精确增量核验。DD 与 Hamilton 插件吸收相应数学方法。[小版本更新](docs/V8_1_CHANGES.md)
- **v8 通用流程与 ECC 插件。** 从一个构造推到相邻参数时，把变换后的对象一并交付。同组参数保留最强的见证。对于很少触发的排除条件，用已知应被拒的输入检验。ECC 插件据此导出 18 份生成矩阵，也保留了每项上界推导所用的前提。[方法与实例](docs/V8_CHANGES.md)

- **v6 通用流程：** 采纳新分类前，先在最难的未闭合分支上做小规模试探，并在同一输入上统计新增覆盖；上下界协同搜索中把证明目标与对抗搜索目标分开，轮换四路归一化带符号残差，并在全部历史构造上检验候选不等式；当浮点 SDP 或完全正规划的单轮增益不高于有理化修补误差时及时停机。
- **深化领域插件：** `hypercube-extremal` 新增渐近 COP + $m=1024$ 广义度数势上界（`T3` / `T4`）、同一子图耦合三组测度的有限维拉回（$Q_8 \le 683$）、$Q_7$ 304 边构造与原包报告归档，以及可复用的 `cube_coevolve` 引擎；`hypercube-hamilton` 完成 $Q_7$ 完整 E16（$\ge 56$ 边，涵盖全部 $\mu=0..4$），加入参数化 $Q_6$ $\Delta=2$ 双桥、$Q_6$ $A_8$ 及大面 $S_6$ 独立孔表与小面符号原孔的组合建模；`happy-ending` 新增 $m=7,8,9$ signotope 受限容量的跨平台核验器与精选归档（$N(8,6,6)\le 61$ 共享标签 CEGAR、$N(9,8,8)\le 688$ 与 $D_9\le 458$ 参数化稀疏整数对偶及松弛封顶停机判据；由 **Trellis + ARIS + v3** 做出，并入主线维护，固定 `v6` 标签不变）。
- **Q₇ 后续维护 · 2026-11-20：** `main` 吸收原项目 11 月 19 日接受的完整 R7 作者工作证明。研究使用 v3 本地适配；固定 v5（≥57 边）与 v6（≥56 边）快照不变。[证明导读](https://github.com/lisresearchgroup/math-rsi/blob/main/plugins/hypercube-hamilton/knowledge/q7-closure-proof.md) · [复算范围](https://github.com/lisresearchgroup/math-rsi/blob/main/plugins/hypercube-hamilton/archive/q7-closure/README.md)
- **延续既有能力：** 保留 v5 的受控辅助选择、跨等价表示复用定理、先消化返回结果再派发新任务，以及 v4 的把取等情形收成可用见证、全局进展重评和 ECC 分支计算共享。

**[MathRSI v8.1](https://github.com/lisresearchgroup/math-rsi/releases/tag/v8.1)。** [v8.1 更新](docs/V8_1_CHANGES.md) · [下载 v8.1](https://github.com/lisresearchgroup/math-rsi/archive/refs/tags/v8.1.zip) · [v8 固定快照](https://github.com/lisresearchgroup/math-rsi/releases/tag/v8) · [v8 更新说明](docs/V8_CHANGES.md) · [下载 main](https://github.com/lisresearchgroup/math-rsi/archive/refs/heads/main.zip) · [演进记录](development/README.md) · [维护指南](docs/EVOLUTION_WORKFLOW.md)

v0 记录通用框架形成前的 Property B 和编码研究。首个版本标签是 v1。 [历版动态](#news) · [早期架构图](figures/mathrsi/README.md#historical-diagrams)

<a id="文档与来源"></a>

## 6. 📚 文档与来源

**[按目的选择阅读路径](docs/README.md)** · [论文与结果报告](papers/README.md) · [七个研究案例](case-studies/README.md) · [仓库地图](docs/README.md#repository-map) · [验证记录](development/README.md#validation-and-implementation) · [技能验收](docs/SKILL_ACCEPTANCE.md) · [参与贡献](CONTRIBUTING.zh-CN.md)

基于 **[ARIS](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep)** 和插件／案例保留的研究原件。随仓 ARIS 快照为 `c485faa59a68e51c6575dea67ca57abc7a6a2b9c`。[来源说明](docs/PROVENANCE.md) · [快照清单](base/ARIS_SNAPSHOT.json) · [桥接来源](mcp-servers/SOURCE.md)

工作流和脚本采用 **[MIT 许可证](LICENSE)**；归档论文与第三方材料保留原版权。

<a id="contributors"></a>

## 7. 👥 贡献者

### 核心贡献者

Ruofeng&nbsp;Yang<sup>&#42;</sup>, Haitong&nbsp;Ma<sup>&#42;</sup>, Kaitao&nbsp;Qiu, Zuhao&nbsp;Zhang, Jiaxuan&nbsp;Sun, Tianzhi&nbsp;Ren, Zheli&nbsp;Zhou, Shuai&nbsp;Li<sup>#</sup>

<sup>&#42;</sup> 同等贡献。<sup>#</sup> 通讯作者。

### 贡献者

按姓氏字母顺序排列。

Haitham&nbsp;Bou&nbsp;Ammar, Dimitris&nbsp;Tsaras, Rasul&nbsp;Tutunov, Jun&nbsp;Wang, Kuan&nbsp;Yang, Qiaosheng&nbsp;Zhang, Zhinuo&nbsp;Zhou

<a id="acknowledgements"></a>

### 🙏 致谢

感谢 [@mizopl](https://github.com/mizopl) 和 we\* 项目（PROOFER）分享八维超立方体的 10 份无四边形子图构造、Case 5A 的独立核验程序，以及用 Lean 4 证明的计数引理。[查看这项贡献](plugins/hypercube-extremal/tools/q8-forcing/README.md) · [Issue #60](https://github.com/lisresearchgroup/math-rsi/issues/60)
