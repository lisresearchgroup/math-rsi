# The Alon–Jaeger–Tarsi problem over the five-element field

Every invertible matrix of order at most **13** over the five-element field sends some vector with no zero coordinate to another such vector. This gives the result for every prime field with $p\ge5$ through the same dimension. Prescribing one forbidden value at each input and output coordinate is also possible through dimension 13, and through **27** for symmetric invertible matrices. The first unrestricted matrix size over the five-element field outside this theorem is **14**. [Paper (PDF)](paper.pdf) · [LaTeX source](paper.tex) · [Literature comparison](PRIOR-ART.md)

The initial MathRSI v8 study with GPT-6.2 Astra and Gemini Neon established dimensions ten and eleven. A colleague supplied the subsequent proofs in dimensions twelve and thirteen. The comparison point is the all-matrix result through dimension nine in [TCSExam, Appendix F.3](https://arxiv.org/html/2611.07962v1#A6.SS3).

| Result | Proof and reproducibility |
| --- | --- |
| Every matrix through dimension 12 | Complete Lean proof. [Coordinate statement](formal/Audit12.lean) · [affine through 12 and symmetric through 25](formal/Audit12Consequences.lean) · [build instructions](formal/README.md) |
| Ordinary tables in dimension 10 and five marked coordinates in dimension 11 | [Ordinary replay](replay_ordinary.py) · [marked replay](replay_marked.py) · [Lean proof in dimension eleven](formal/Task/DimensionEleven.lean) |
| Removing words of total weight at most six in dimension 12 | [Support reduction](formal/Twelve/PrimalSix.lean) · [integer replay](replay_six.py) · [Lean theorem](formal/Twelve/DimensionTwelve.lean) |
| Every matrix in dimension 13 | The paper proves that a counterexample cannot have a graph-code word of total weight seven. An exact integer certificate then rules out a counterexample. [Structural supplement](weight-seven-proof.zh-CN.md) · [certificate and two exhaustive checks of the small spanning lemma](thirteen/README.md) |
| Lean coverage in dimension 13 | The conditional theorem takes the weight-seven exclusion as an explicit hypothesis. The affine-through-13 and symmetric-through-27 callers take the same hypothesis. [Coordinate statement](formal/Audit13.lean) · [consequence callers](formal/Audit13Cor.lean) · [clean build and axiom audit](formal/evidence/check13-20261202.md) |
| Why the older tables admitted dimension 13 | The rational examples in dimensions 13 and 14 satisfy the weight-six relaxation. The structural lemma supplies additional zero entries for the thirteen-dimensional proof. [Witnesses and replay](relaxation/README.md) |

To build the paper run `latexmk -pdf paper.tex` in this directory. To repeat the dimension-thirteen finite checks run `bash thirteen/verify.sh`. The [original research discussion](https://github.com/lisresearchgroup/math-rsi/pull/67) records the first two dimensions.

## 中文

五元域上，任取一张 **13 阶或更小的可逆矩阵** $A$，总能找到一个向量 $x$，使 $x$ 和 $Ax$ 的每个坐标都非零。初始研究证明了十维和十一维，同事随后提供了十二维和十三维证明。本次修订也给出了仿射情形至 13 维、对称可逆矩阵至 27 维的推论。[英文论文](paper.pdf) · [中文结构证明](weight-seven-proof.zh-CN.md)

十二维以内已有完整 Lean 证明。十三维新增的数学论证先排除总重量为七的码字，再由整数证书推出矛盾。前一步有纸面证明，后一步有独立整数复算和以该引理为前提的 Lean 证明。一般十四维和五元域任意维数仍待解决。[有限检查与证书](thirteen/README.md) · [Lean 核验记录](formal/evidence/check13-20261202.md)
