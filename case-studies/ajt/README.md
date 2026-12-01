# Alon–Jaeger–Tarsi over the five-element field through dimension twelve

For every prime $p\ge5$, every $n\le12$, and every invertible $n\times n$ matrix
$A$ over $\mathbb F_p$, there is a vector $x$ such that **every coordinate of both
$x$ and $Ax$ is nonzero**. The affine conclusion also holds through dimension 12,
and the symmetric affine and homogeneous conclusions hold through dimension 25.
[Paper (PDF)](paper.pdf) · [Prior work and comparison scope](PRIOR-ART.md) ·
[Lean project](formal/README.md)

The five-element field is the smallest field in the conjecture whose
all-dimensional case remains open. TCSExam Appendix F.3, Eq. (9), reports the
prime-field theorem through dimension nine. The present supplement contains
the initial dimension-ten and dimension-eleven arguments and the subsequent
dimension-twelve proof. [TCSExam Appendix F.3](https://arxiv.org/html/2611.07962v1#A6.SS3)

| What to check | Where to start |
| --- | --- |
| The original coordinate theorem through dimension 12 | [Direct caller](formal/Audit12.lean) · [Explicit canonical instances](formal/Audit12Explicit.lean) |
| Why dimensions ten and eleven close | [Dimension ten](formal/Task/DimensionTen.lean) · [Marked dimension-eleven argument](formal/Task/DimensionEleven.lean) |
| Why dimension twelve closes | [Weight-sum-six repair](formal/Twelve/PrimalSix.lean) · [Integer certificate](formal/Twelve/OrdinarySix.lean) · [Final theorem](formal/Twelve/DimensionTwelve.lean) |
| Affine through 12 and symmetric through 25 | [Coordinate callers and axioms](formal/Audit12Consequences.lean) · [Compilation receipt](formal/evidence/affine12-symmetric25.log) |
| Where the specified relaxation stops | Exact rational feasible tables in dimensions 13 and 14 satisfy the strengthened six-system. They are formal tables, not matrix counterexamples. [Constraints and replay](relaxation/README.md) |
| Integer certificate replays | [Ordinary split weights](replay_ordinary.py) · [Five marked coordinates](replay_marked.py) · [Weight-sum-six certificate](replay_six.py). Run each with Python 3. |
| Paper source | Run `latexmk -pdf paper.tex` in this directory. [LaTeX source](paper.tex) |

The initial research used MathRSI v8 with GPT-6.2 Astra and Gemini Neon and
established the dimension-ten and dimension-eleven results. The revised paper
also incorporates a subsequently supplied colleague research package proving
the dimension-twelve case over the five-element field. Its proof modules,
exact certificate, build records and kernel-replay records are included in the
supplement; the affine and symmetric consequence callers were subsequently
compiled on 29 November 2026. [Verification scope](formal/README.md) ·
[Public discussion of the initial research](https://github.com/lisresearchgroup/math-rsi/pull/67)

The benchmark asks for a proof or refutation in all dimensions. The theorem
here is bounded-dimensional. Over $\mathbb F_5$, general dimension 13 and higher
remain outside the proved range; symmetric dimensions through 25 are covered.
For primes at least seven, dimension twelve already follows from Yu's earlier
prime-dependent bound. The literature comparison retains its original
27 November 2026 check date. [Prior work](PRIOR-ART.md)

## 中文

对于每个至少为 5 的素数域，这份证明覆盖 **12 维以内的全部可逆矩阵**：
存在向量，使它本身以及矩阵乘积的每个坐标都非零。仿射结论同样覆盖至 12 维；
对称可逆矩阵的仿射及齐次结论覆盖至 **25 维**。
[论文 PDF](paper.pdf) · [Lean 源码与复验](formal/README.md)

初始 MathRSI 研究完成了十维和十一维证明。修订稿进一步收入后来提供的同事研究包，
证明中先处理输入与输出的非零坐标总数至多为六的情形，再用整数证书排除十二维反例。
仿射十二维及对称二十五维的原坐标调用已于 2026 年 11 月 29 日编译通过，
公理只有三项标准公理。各次构建、内核重放和审阅的实际范围见验证说明。

五元域上的一般十三维及更高维仍不在已证范围内。十三、十四维的精确有理可行表表明，
仅靠这里的重量表约束无法把同一论证延伸到这两个维数。这些有理表是否来自真实矩阵，还需额外条件判断。旧十二维有理表不满足新增的权重和六零格条件，与新定理相容。
[有理表及复算](relaxation/README.md) · [文献比较](PRIOR-ART.md)
