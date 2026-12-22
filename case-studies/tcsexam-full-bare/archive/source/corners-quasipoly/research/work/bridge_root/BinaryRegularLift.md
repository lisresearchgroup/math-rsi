# A binary tag for the near-regular reduction

The [ordinary marginal regularization](../next_root/UniformMarginals.md) can stay within elementary abelian binary groups. On one binary block \(K_0=\mathbb F_2^2\), choose two independent linear functionals \(\alpha,\beta\), and use the tag relation
\[
 C_0=\{(u,v):\alpha(u)=\beta(v)\}.
\]
A corner with tag step \(d\) would imply both \(\alpha(d)=0\) and \(\beta(d)=0\), hence \(d=0\). Each first-role fiber and each second-role fiber has size two. On a sum fiber \(u+v=z\), the equation becomes \((\alpha+\beta)(u)=\beta(z)\), so the sum fiber also has size two.

Taking \(r\) Cartesian powers produces a corner-free relation \(C\) on \(K=\mathbb F_2^{2r}\), with all role degrees \(2^r\), density \(2^{-r}\), and \(\log|K|=2r\log2\). Independently translate the base input inside each occupied tag cell exactly as in the original near-regular lift. The same per-row Hoeffding test applies, with
\[
 r=O(1+\log(1/\delta)+\log(1/\epsilon)+\log(2+\log |G|)).
\]
The lifted density is \(\delta 2^{-r}\), and every ordinary role marginal is pointwise within \(\epsilon\) of uniform. Thus the nearly regular reduction preserves the elementary binary category.

This lift also inherits the [same-input optimizer obstruction](TaggedOptimizer.md). A single occupied tag cell has product reference objective at least \(\delta |K|^{-2\theta}=\delta2^{-4r\theta}\), compared with the ambient input density \(\delta2^{-r}\). For small fixed \(\theta\), concentrating in the tag quotient can already exceed the near-uniform objective by an exponential factor in \(r\). This ordinary regularization cannot itself ensure the two optimizer marginal caps.

The tag relation works more generally on \(K_0=H\times H\), with \(\alpha,\beta\) the two projections to any finite abelian \(H\). Both are surjective, their common kernel is trivial, and \(\alpha+\beta\) is surjective. All three role degrees are \(|H|\). The common-kernel implication was checked directly against Task.Basic. Lean proof (`LinearTag.lean`) · Axiom audit (`linear-tag-audit.log`)
