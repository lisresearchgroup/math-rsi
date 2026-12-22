# Reviewed quantitative proof for bounded-exponent groups

The official theorem for arbitrary finite abelian groups remains open. The deadline is 2026-12-10 17:31:10.379504 UTC.

The [mixed fiber-norm proof](work/exact_soft_gate/MixedFiberPotential.md) establishes the mathematical bound
\[
 \log |G|\le C(1+\log(1/\delta))^{52}\log(2\exp G)
\]
for finite abelian \(G\) and positive density \(\delta\) of a corner-free set. In particular this gives exponent 52 for binary vector groups and other fixed-exponent families. It covers the official degree-600 logarithmic threshold whenever \(\log(2\exp G)\le O((1+\log(1/\delta))^{548})\). [Independent mathematical review](reviews/mixed_fiber_review.md)

The proof optimizes an outer \(L^p\) norm of the two-factor conditional scores with \(p\asymp 1+\log(1/\delta)\). The outer law starts from the sum law of the independent priors. This preserves compatible coset gains, controls the reference likelihood against independent cross priors, and imposes a conditional multiplier inequality strong enough for the adaptive profile. Compatible marginal spread, soft sifting and product repair acquire all the needed positive comparisons. The binary cumulative rank cost is \(O((1+\log(1/\delta))^{52})\). This closes the earlier low-information gap for bounded exponent using a different objective.

To finish the mathematical theorem it would suffice to prove a cyclic log threshold of degree at most 548. A finite abelian group has a cyclic subgroup whose order is its exponent. Compatible subgroup slicing gives a child with at least the parent density. The bounded-exponent estimate then covers the parent. The [prime-cyclic reduction](work/cyclic_reduction/PrimeSuffices.md) uses short integer arcs and a prime of comparable size, with constant density loss. The quantitative chain must subsequently be formalized in the official helper zone and audited.

## The high-exponent scope

- [Cyclic local sifting](work/cyclic_local_caller/LocalAdjacentSifting.md) acquires the incident-small-role raw upper tests through compatible regular Bohr windows, with polylogarithmic logarithmic size loss.
- [Mixed window gains](work/cyclic_local_caller/MixedFiberWindowGain.md) gives translated-window analogues of several compatible cuts, including variable ambient fiber sizes. It leaves the symmetric-to-asymmetric transition and later large-role gain unsynchronized.
- [Asymmetric reference obstruction](work/cyclic_local_caller/AsymmetricGeometryObstruction.md) gives true local indicator optimizers on inputs with corners whose two raw incident-small tests pass while a large-role pair retains a fixed rectangle excess. This prevents importing the whole-group repair with only the two acquired tests.
- [Two-window smoothing](work/cyclic_local_caller/TwoWindowSmoothing.md) gives an absolute same-law comparison for the smoothed reference. A rare-profile conditional comparison still needs a persistence argument.
- [Carry aggregation](work/exact_soft_gate/CyclicCarryModel.md) transfers a prime-cyclic input into a product of pairwise coprime groups with loss only one aggregate carry layer. The model exponent remains its full order. Shared denominators lower exponent but also lower detector rank, or require a cost linear in that rank.

## Other usable work

[Return core and bounded circulation](work/return_core/ReturnCore.md) proves a polynomial absolute return floor in binary sum fibers and an explicit flow with dominated input and output weights. It replaces part of an arbitrary high-entropy corner-free law by holes while preserving all three marginals. Formalized arm smoothing (`work/transverse/BilinearSmoothing.lean`) checks a separate exact identity on finite sums. Audit (`work/transverse/bilinear-audit.log`)

The official file is still byte-identical to the supplied original. The latest real build passes with the original warning, and the printed official theorem still depends on sorryAx. The new bounded-exponent proof is mathematical with a fresh native review. Actual official audit (`work/score_model/official-audit.log`) · [Verification](VERIFICATION.md)

The [conditioned outer-window normalization](work/cyclic_conditional/ConditionalOuterWindows.md) gives a compatible large-role gain with a small sum mask and comparable large child windows. Its localized adaptive inequality cancels the geometric window mass exactly. The remaining local input is the conditional reference upper bound on adaptive profiles, or another mixed comparison handling the large-role coupling. An [exact additive-role obstruction](work/cyclic_reduction/GraphModelObstruction.md), [carry-color barrier](work/cyclic_model_probe/CarryColorBarrier.md), and [representative-filter barrier](work/cyclic_model_probe/RepresentativeFilterBarrier.md) limit direct digit transference. [Return trade review](reviews/return_core_review.md) checks the separate all-order circulation and exact entropy gain for prescribed binary marginals.

The [conditioned local formulas](work/cyclic_conditional/ConditionalOuterWindows.md) also identify a weighted collar criterion for comparing the independent priors to the actual conditioned prior. A collar with sufficiently small weighted mass makes their local density ratio nearly constant. Its acquisition must preserve the mixed objective, and the current weighted collar bound depends on the actual prior sum mass. The [nonlinear defect barrier](work/cyclic_model_probe/DefectConcentrationBarrier.md) also excludes concentrated-defect reductions even without global digit linearity. The [representative filter barrier](work/cyclic_model_probe/RepresentativeFilterBarrier.md) gives a separate obstruction in the equal-prime-radix model.

A [latent cover calculation](work/cyclic_conditional/LatentCover.md) removes the global cross wedge penalty from the first moment conditional on a weighted collar and local self comparisons. The weighted collar, reference same-law local denominators and compatible shape need to be obtained jointly.

A [soft outer penalty](work/cyclic_conditional/SoftOuterPenalty.md) repairs nonattainment of the hard-conditioned local program. It keeps the ceiling one and the large-role window gain, bounds the reciprocal prior wedge mass, and supplies a sum-atom gate and retained tilt caps. The cyclic reference comparison still needs acquisition at the same optimizer. The most immediate route is a true conditional upper test on the matched-window adaptive profiles, without feedback from already acquired Bohr rank.

The [latest native window review](reviews/conditional_window_review.md) checks the conditioned normalization and the soft outer penalty, and gives the two-center latent cover and explicit regular-window boundary estimate. The [height–mass witness](work/exact_soft_gate/HeightMassWitness.md) removes the upper self-grid premise by matching the witness height to its mass and keeping the adaptive power of the profile cap. It still requires positive upper cuts and an upper bound for the true conditional reference on the selected profiles. This is the current prime-cyclic gap.
