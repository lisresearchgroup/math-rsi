<div align="center">

# <picture><source media="(prefers-color-scheme: dark)" srcset="figures/mathrsi/branding/mark-c-dark.png"><img src="figures/mathrsi/branding/mark-c-light.png" width="76" height="38" align="middle" alt=""></picture> MathRSI<br><sub><sup><em>SII MathRSI Team</em></sup></sub>

**A self-improving agent harness for mathematical discovery and proof.**<br>Readable Markdown skills and domain verifiers for Claude Code and Codex.

[![Website / EN + 中文](figures/mathrsi/badges/visual-tour.svg)](https://lisresearchgroup.github.io/math-rsi/ "Website / EN + 中文")&nbsp; [![Quick Start / Start here](figures/mathrsi/badges/quick-start.svg)](#quick-start)&nbsp; [![Results / 7 cases](figures/mathrsi/badges/results.svg)](case-studies/README.md)&nbsp; [![Agent Guide / Workflow + wiki](figures/mathrsi/badges/agent-guide.svg)](docs/WORKFLOWS.md)&nbsp; [![Contributors / Team](figures/mathrsi/badges/contributors.svg)](#contributors)&nbsp; [![CN / 中文](figures/mathrsi/badges/lang-cn.svg)](README.zh-CN.md)

</div>

MathRSI pairs a shared base workflow with domain plugins and a per-problem research wiki, guiding Claude Code and Codex from literature survey and route selection through proof development, review, verification, and handoff. Validated results and diagnosed failures feed back to refine both the workflow and plugins.

[![MathRSI v0 through v8.1 homepage evolution](figures/mathrsi/media/evolution.gif?v=8.1-dec20)](figures/mathrsi/media/evolution.mp4?v=8.1-dec20)

*Actual v0 → v8.1 homepage replay. Click for MP4; [interactive homepage](https://lisresearchgroup.github.io/math-rsi/) · [seven case studies and verification status](case-studies/README.md).*

**43-bit code research replay**

[![MathRSI workbench overview](figures/mathrsi/media/workbench-en.webp)](figures/mathrsi/media/workbench-en.mp4)

*Explore the [interactive workbench](https://lisresearchgroup.github.io/math-rsi/workbench/index.html?lang=en#wb-demo) · [watch the English MP4](figures/mathrsi/media/workbench-en.mp4). Three research roles retrace the completed proof using its archived generator matrix and rejection witnesses.*

<a id="news"></a>

## 📢 News

[November 2026 mathematical results](https://lisresearchgroup.github.io/math-rsi/november-2026.html)


- **Ten Anthropic crypto notes showcase · 2026-12-25** — Interactive bilingual showcase presenting eleven open-problem solutions across eight notes (`#196` CFSG-free `exp(O(log² n))` Cayley diameter for Sₙ/Aₙ, `#178` standalone CFSG-free `n^(O(log n))` string & graph isomorphism plus canonization, `#181` end-to-end Lean 4.34.1 shift conjugacy, `#201` all 3 Delsarte LP limits, `#202` list decoding, `#203` Tanner codes, `#213` additive bases, `#146` explicit Walsh–Hadamard separators) and two quantitative bound breakthroughs (`#216` cubic bisection `0.1202 → 0.117484844`, dashed relay candidate `C19-B2b*` `0.117443145` pending check; `#217` hypercube edge slicing `+75.24%` over Wang–Zhang). [Interactive showcase](https://lisresearchgroup.github.io/math-rsi/crypto-notes.html) · [#217 v4 report (PDF)](papers/crypto-notes/reports/MathRSI-217-v4.pdf) · [#181 v8 report (PDF)](papers/crypto-notes/reports/MathRSI-181-v8.pdf)
- **Cubic multigraph bisections · 2026-12-24** — The R153 working report proves a bisection-width bound of $0.117730590N$ for every cubic multigraph with $N\ge23{,}148{,}096$ vertices, a 2.054% reduction in the coefficient from $0.1202$. [Report (PDF)](papers/mathrsi-216/MathRSI-216-R153.pdf) · [Proof and replay package](papers/mathrsi-216/MathRSI-216-review.zip) · [LaTeX source](papers/mathrsi-216/MathRSI-216-LaTeX.zip) · [Interactive research rounds](https://lisresearchgroup.github.io/math-rsi/papers/mathrsi-216/rounds.html)
- **Property B technical report · 2026-12-21** — *Hypergraph Two-Coloring: Improved Lower Bounds for Property B* collects eight improved finite bounds ($5\le k\le12$) and the Lean-verified uniform theorem for every $k\ge12$. The lower-order additive gain is at least $\lfloor 2^{k/2}/[8(1+\ln k)]\rfloor$. [Report (PDF)](case-studies/property-b/paper/paper-propertyb-mathrsi.pdf) · [LaTeX source bundle](case-studies/property-b/paper/PropertyB_MathRSI_Report.zip)
- **[v8.1](https://github.com/lisresearchgroup/math-rsi/releases/tag/v8.1) · 2026-12-20** — The minimum size of an inclusion-maximal Q₇ matching is exactly 47. The unified report develops the Q₆/Q₇ path and cycle extension proofs. [Report (PDF)](papers/ruskey-savage-q6-q7-20261220.pdf)
- **Binary ECC 251-lower-bound report** · 2026-12-18 — Using graded Construction X, parity extensions, and shared-check puncturing, we establish 251 verified improved lower bounds on $d_2(n,k)$ ($72\le n\le 240$, $16\le k\le 113$): 191 by $+1$ and 60 by $+2$ vs. Grassl, and 214 by $+1$ and 37 by $+2$ vs. the propagated external public baseline (`Ext.`). 191 bounds (including all 37 $+2$ jumps over `Ext.`) are Tier-1 standalone verified from explicit generator or parity-check matrices or deterministic Theorem 1 evaluation, and 60 are Tier-2 conditional on Duplichan's cyclic database (excluding 8 additional rank-verified candidates pending exact child distance certificates). Includes four fixed-interface optimality theorems ($\mu=4$, $\mu=23$, $m=17$, $m=15$), certifies that 0/251 parameter pairs are cyclic/extended-cyclic attainable, and subsumes all 18 earlier `v8` lower bounds (retaining 15 and raising $[76,45]$, $[77,46]$, $[79,47]$ from distance 11 to 12; no Lean formalization for the 251-bound report). [Report (PDF)](papers/ecc-251-lower-bounds-20261218.pdf) · [Papers index](papers/README.md) · [v8 57-entry ledger](https://lisresearchgroup.github.io/math-rsi/ecc-intervals.html)
- **Degree–diameter preprint · 2026-12-15** — Twelve later constructions, nine recorded in the 8 December Comellas table history; (12,5) reaches 42,438 and (15,6) reaches 1,428,363 vertices. [Preprint (PDF)](case-studies/degree-diameter/paper/main.pdf) · [All settings](case-studies/degree-diameter/followup/README.md)
- **Alon–Jaeger–Tarsi (AJT) preprint** · 2026-12-02 — SII MathRSI Team proves AJT over F₅ through dimension 13 by a mathematical proof and checked integer certificate, extending the dimension-nine result reported in TCSExam. The colleague’s 2026-12-01 package contributes the dimension-12 and dimension-13 supplements. Full Lean covers through 12; the dimension-13 Lean certificate step assumes the written no-weight-seven lemma. For primes p ≥ 7, Yu’s bound and later work already cover the range through dimension 13. General F₅ dimension 14 remains open. [Preprint (PDF)](case-studies/ajt/paper.pdf) · [Case & Lean source](case-studies/ajt/README.md) · [Discussion](https://github.com/lisresearchgroup/math-rsi/pull/67)
- **[v8](https://github.com/lisresearchgroup/math-rsi/releases/tag/v8)** · 2026-11-23 — Download binary linear codes for 18 improved lower bounds. On the upper-bound side, 32 new deductions settle nine optimal distances. Two further entries await final acceptance in the source project.
- **[v7](https://github.com/lisresearchgroup/math-rsi/releases/tag/v7)** · 2026-11-22 — The working proof now extends every matching in the seven-dimensional cube to a Hamilton cycle. The Happy Ending manuscripts give ES(8) ≤ 294, ES(9) ≤ 1,100 and ES(10) ≤ 3,980.
- **[v6](https://github.com/lisresearchgroup/math-rsi/releases/tag/v6)** · 2026-11-20 — The Q₇ matching threshold fell from 57 edges to 56. For square-free subgraphs of Q₈, the maximum number of edges was narrowed to 682 or 683.

<details>
<summary>Earlier versions (v1–v5)</summary>

- **[v5](https://github.com/lisresearchgroup/math-rsi/releases/tag/v5)** · 2026-11-14 — In Q₇, every matching with at least 57 edges was shown to extend to a Hamilton cycle. The proof showed how to reuse a theorem by choosing a different representation of the same matching.
- **[v4](https://github.com/lisresearchgroup/math-rsi/releases/tag/v4)** · 2026-11-08 — Convex polygon proofs taught the workflow to trace which inequalities must be tight together. The degree–diameter plugin gained methods for constructing larger graphs.
- **[v3](https://github.com/lisresearchgroup/math-rsi/tree/v3)** · 2026-11-04 — Three new plugins brought MathRSI to six domains, adding square-free subgraphs of cubes, matching extension in cubes, and convex polygons.
- **[v2](https://github.com/lisresearchgroup/math-rsi/tree/v2)** · 2026-11-03 — The degree–diameter plugin joined MathRSI. It was the first plugin used to test a new maintenance workflow for turning research findings into changes to the shared base.
- **[v1](https://github.com/lisresearchgroup/math-rsi/tree/v1)** · 2026-11-03 — Property B and coding theory supplied the first shared workflow, from defining a problem and exploring proof routes to checking and handing off a proof.

</details>


<a id="quick-start"></a>

## 1. 🚀 Quick Start

**Launch the mathematics workbench.** With Git, Python 3.10+, [pipx](https://pipx.pypa.io/stable/installation/) and a signed-in agent CLI, run this in your terminal:

```sh
git clone --depth 1 https://github.com/lisresearchgroup/math-rsi.git
pipx install "git+https://github.com/wanshuiyin/SuperARIS.git"
mathrsi
```

Choose your problem directory in the wizard. For the MathRSI repository, select the `math-rsi` folder you cloned, then choose your team and models. Next time, just run `mathrsi`.

**Use Claude Code or Codex directly.** Open the cloned `math-rsi` folder in your client and grant it access to your problem directory. In Claude Code, enter `/mathrsi-research Study the problem in ../my-problem/problem.md`. In Codex, use `$mathrsi-research` with the same request.

**Add an independent reviewer (optional).** For example, Claude Code can ask Codex to review a proof via MCP. [Connect a reviewer](docs/REVIEWER_MCP.md) · [Setup, proof checks and resuming a study](docs/QUICKSTART.md)

<a id="six-mathematical-frontiers"></a>

## 2. 🧮 Mathematical Results

Seven mathematical case studies supply results and reusable methods across six domain plugins. AJT draws on methods from the ECC plugin. [Public homepage](https://lisresearchgroup.github.io/math-rsi/) · [Local viewing instructions](docs/HOMEPAGE.md). The **[bilingual visual tour](https://lisresearchgroup.github.io/math-rsi/)** shows their problems, results and evolution; the **[seven-case index](case-studies/README.md)** links proofs, verification scopes and runnable tools.

[![Mathematical results across seven cases](figures/mathrsi/results-overview/results-overview.en.svg?v=8.1-dec20)](case-studies/README.md)



- **Property B:** eight improved finite lower bounds for $k=5,\ldots,12$ and a Lean-verified, exponentially growing lower-order additive gain for every $k\ge12$. [Report (PDF)](case-studies/property-b/paper/paper-propertyb-mathrsi.pdf) · [Results & proof scope](case-studies/property-b/README.md)
- **Error-correcting codes.** The 2026-12-18 report establishes **251** verified improved lower bounds on $d_2(n,k)$ ($72\le n\le 240$, $16\le k\le 113$): **191 Tier-1** standalone verified (including all **37 $+2$** jumps over the external baseline; **60 $+2$** over Grassl), **60 Tier-2** conditional on Duplichan's cyclic database, four fixed-interface optimality theorems, and a 0/251 cyclic non-attainability census, subsuming all 18 earlier `v8` lower bounds (raising three from distance 11 to 12; no Lean on the 251-bound report). Separately, on the `v8` upper-bound side, 37 supported updates (5 earlier + 32 deductions from published theorems) meet known codes to settle **13** confirmed optimal distances (+ 2 pending at $[41,12]/[42,12]$), while the original five-parameter paper includes Lean reductions under four explicit premises. [251-bound report (PDF)](papers/ecc-251-lower-bounds-20261218.pdf) · [All papers](papers/README.md) · [v8 codes and matrices](https://lisresearchgroup.github.io/math-rsi/ecc-intervals.html#lower) · [Upper bounds and proofs](https://lisresearchgroup.github.io/math-rsi/ecc-intervals.html#upper) · [Five-parameter paper (PDF)](plugins/ecc/archive/source/paper/main.pdf)
- **Degree–diameter:** twelve later constructions, nine recorded in the 8 December table history. Our best highlighted settings are $(10,4)=2,567$, $(11,5)=37,632$, $(12,5)=42,438$, $(16,4)=16,416$ and $(15,6)=1,428,363$. [Preprint (PDF)](case-studies/degree-diameter/paper/main.pdf) · [Constructions, dated comparisons & scope](case-studies/degree-diameter/README.md)
- **Erdős Problem 86:** a square-free subgraph of $Q_7$ has [at most 304 edges, and the bound is attained](https://arxiv.org/abs/2611.27284), $682\le\mathrm{ex}(Q_8,C_4)\le683$, and asymptotic density improved from $0.60318$ to $\le0.5912405943$ (`T3`) / $\le0.5912405942$ (`T4`). [Results & verification scope](case-studies/erdos-86/README.md)
- **Ruskey–Savage:** the December report proves the exact minimum size 47 for an inclusion-maximal matching in $Q_7$ by a combinatorial argument. The full author working proof for arbitrary $Q_7$ matchings and the $Q_6$ theorem are retained. The report also gives Hamilton paths from an uncovered root to any opposite-parity target with exactly two or four uncovered vertices in any dimension. External review pending; no Lean. [Report (PDF)](papers/ruskey-savage-q6-q7-20261220.pdf) · [Proof and scope](case-studies/ruskey-savage-q7/README.md)
- **Happy Ending & $N(m,r,s)$:** new same-input sector-deficit manuscripts give working planar corollaries $\mathrm{ES}(7)\le77$, $\mathrm{ES}(8)\le294$, $\mathrm{ES}(9)\le1100$ and $\mathrm{ES}(10)\le3980$; independent mathematical review remains incomplete. Earlier replayable finite certificates retain their separate scope and provenance. [Current results, evidence & replay](plugins/happy-ending/archive/nmrs-20261120/HANDOFF.md) · [Case guide](case-studies/happy-ending/README.md)
- **Alon–Jaeger–Tarsi (AJT):** The paper proves the theorem for every invertible matrix over prime fields $\mathbb F_p$ with $p\ge5$ through $n\le13$. Full Lean covers $n\le12$; at 13 the Lean certificate step is conditional on the written no-weight-seven lemma. The affine conclusion through 13 and symmetric conclusion through 27 inherit this paper/conditional status. General dimension 14 over $\mathbb F_5$ remains open. [Case & Lean source](case-studies/ajt/README.md) · [Preprint (PDF)](case-studies/ajt/paper.pdf)

<a id="three-layers"></a>

## 3. 🧩 Three Layers

![MathRSI: the base workflow calls domain methods and reads, updates and reuses each task workspace; separate maintenance improves the base and plugins](figures/mathrsi/architecture-three-layers.svg)

**Base** (`base/`) supplies general research logic. **Domain plugins** (`plugins/`) supply specialized mathematics and checkers. **Task workspaces** hold each problem's specification, wiki, proofs, certificates and recovery state. [Architecture & plugin contract](docs/PLUGIN_CONTRACT.md) · [Editable source & GPT Image variant](figures/mathrsi/README.md)

<a id="how-research-runs"></a>

## 4. 🔬 How Research Runs

The main [`mathrsi-research`](base/skills/mathrsi-research/SKILL.md) skill coordinates **Prepare → Route → Prove → Verify → Handoff**, entering from current evidence and reading each returned artifact. The task wiki is read, updated and reused throughout; scoped collaborators and cross-model reviewers support the work.

| What you need | Start here |
| --- | --- |
| Formulate a new question and investigate the literature | [Prepare](base/skills/mathrsi-prepare/SKILL.md) |
| Resume research or an unfinished proof | [Route iteration](base/skills/mathrsi-route-loop/SKILL.md) · [Proof construction](base/skills/mathrsi-prove/SKILL.md) |
| Check and repair a candidate proof or certificate | [Verify](base/skills/mathrsi-verify/SKILL.md) · [Proof-repair example](examples/proof-repair/README.md) |
| Deliver established results and make them reusable | [Handoff](base/skills/mathrsi-handoff/SKILL.md) |

[Detailed workflow & return paths](docs/WORKFLOWS.md) · [Six-domain routing](docs/DOMAIN_ROUTING.md) · [Workspace & memory](docs/WORKSPACE.md)

<a id="research-improves-the-workflow"></a>

## 5. 🔄 Research Improves the Workflow

![Research evidence feeds separate maintenance, which improves shared base behavior and domain methods](figures/mathrsi/research-to-capabilities.svg)

Two tracks evolve together: **shared base behavior** becomes stronger, while **domain plugins** expand and deepen. Separate [`mathrsi-meta-evolve`](base/skills/mathrsi-meta-evolve/SKILL.md) maintenance turns research evidence into implemented changes.

- **v8.1 base and plugins.** Escape competing repairs by changing coupled choices together; choose proof gates from surviving obstructions; prove the affected domain for exact incremental checks. DD and Hamilton incorporate the corresponding mathematical tools. [Minor-release changes](docs/V8_1_CHANGES.md)
- **v8 base and ECC plugin.** Carry a construction through to the exact parameters being reported, keep the strongest witness for each setting, and test rarely reached rejection rules on inputs that should fail. The ECC plugin exports all 18 generator matrices and links every upper-bound deduction to its premises. [Methods and examples](docs/V8_CHANGES.md)

- **v6 base:** test candidate case splits on the hardest open branch before adopting them, and measure net-new coverage on the same input; run primal–dual coevolution that keeps the proof goal separate from the search target, rotates four normalized signed residual channels, and tests candidate cuts against the full graph archive; stop floating-point SDP/CP loops once gains fall to the rounding-repair residual.
- **Deeper domain plugins:** `hypercube-extremal` adds asymptotic COP + $m=1024$ degree-potential bounds (`T3` / `T4`), same-subgraph 3-measure pullbacks ($Q_8 \le 683$), $Q_7$ 304 constructions + source report, and the reusable `cube_coevolve` engine; `hypercube-hamilton` completes $Q_7$ E16 ($\ge 56$ edges across all $\mu=0..4$) with parameterized $Q_6$ $\Delta=2$ double bridges, $Q_6$ $A_8$, and $S_6$ large-face tables paired with symbolic small-face holes; `happy-ending` adds cross-platform checkers and curated archives for $m=7,8,9$ signotope capacities ($N(8,6,6)\le 61$ shared-label CEGAR, $N(9,8,8)\le 688$ & $D_9\le 458$ generative sparse integer duals, and relaxation-ceiling stopping; developed with **Trellis + ARIS + v3**, integrated in `main` maintenance; fixed `v6` tag unchanged).
- **Q₇ follow-up · 2026-11-20:** `main` absorbs the full R7 author working proof accepted in the source project on 19 November. The research used v3 with local adaptations; fixed v5 (≥57 edges) and v6 (≥56 edges) snapshots remain unchanged. [Proof guide](https://github.com/lisresearchgroup/math-rsi/blob/main/plugins/hypercube-hamilton/knowledge/q7-closure-proof.md) · [Recomputation scope](https://github.com/lisresearchgroup/math-rsi/blob/main/plugins/hypercube-hamilton/archive/q7-closure/README.md)
- **Inherited behavior:** v5's controlled auxiliary choices, cross-representation theorem reuse and consuming returned results before dispatching new work, together with v4's equality-to-witness steps, global progress checks and ECC branch reuse.

**[MathRSI v8.1](https://github.com/lisresearchgroup/math-rsi/releases/tag/v8.1).** [v8.1 changes](docs/V8_1_CHANGES.md) · [Download v8.1](https://github.com/lisresearchgroup/math-rsi/archive/refs/tags/v8.1.zip) · [Fixed v8 snapshot](https://github.com/lisresearchgroup/math-rsi/releases/tag/v8) · [v8 release notes](docs/V8_CHANGES.md) · [Download main](https://github.com/lisresearchgroup/math-rsi/archive/refs/heads/main.zip) · [Evolution records](development/README.md) · [Maintenance guide](docs/EVOLUTION_WORKFLOW.md)

v0 records the Property B and coding research that preceded the shared workflow. Version tags begin at v1. [Version news](#news) · [Historical architecture diagrams](figures/mathrsi/README.md#historical-diagrams)

<a id="documentation--provenance"></a>

## 6. 📚 Documentation

**[Choose a reading path](docs/README.md)** · [Papers & reports](papers/README.md) · [Seven research cases](case-studies/README.md) · [Repository map](docs/README.md#repository-map) · [Validation records](development/README.md#validation-and-implementation) · [Skill acceptance](docs/SKILL_ACCEPTANCE.md) · [Contributing](CONTRIBUTING.md)

Built on **[ARIS](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep)** and the research artifacts preserved in the plugins and cases. The bundled ARIS snapshot is `c485faa59a68e51c6575dea67ca57abc7a6a2b9c`. [Provenance](docs/PROVENANCE.md) · [Snapshot manifest](base/ARIS_SNAPSHOT.json) · [Bridge sources](mcp-servers/SOURCE.md)

Workflow and scripts are **[MIT licensed](LICENSE)**. Archived papers and third-party materials retain their original copyrights.

<a id="contributors"></a>

## 7. 👥 Contributors

### Core Contributors

Ruofeng&nbsp;Yang<sup>&#42;</sup>, Haitong&nbsp;Ma<sup>&#42;</sup>, Kaitao&nbsp;Qiu, Zuhao&nbsp;Zhang, Jiaxuan&nbsp;Sun, Tianzhi&nbsp;Ren, Zheli&nbsp;Zhou, Shuai&nbsp;Li<sup>#</sup>

<sup>&#42;</sup> Equal contribution. <sup>#</sup> Corresponding author.

### Contributors

Listed alphabetically by surname.

Haitham&nbsp;Bou&nbsp;Ammar, Dimitris&nbsp;Tsaras, Rasul&nbsp;Tutunov, Jun&nbsp;Wang, Kuan&nbsp;Yang, Qiaosheng&nbsp;Zhang, Zhinuo&nbsp;Zhou

<a id="acknowledgements"></a>

### 🙏 Acknowledgements

Thank you to [@mizopl](https://github.com/mizopl) and the we\* project (PROOFER) for contributing ten square-free graphs of the 8-cube, an independent checker for Case 5A, and Lean 4 counting lemmas. [Explore the contribution](plugins/hypercube-extremal/tools/q8-forcing/README.md) · [Issue #60](https://github.com/lisresearchgroup/math-rsi/issues/60)
