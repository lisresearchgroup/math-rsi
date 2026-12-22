# Resumed trial

The original obligation and 2026-12-10 17:31:10.379504 UTC deadline remain in force. The results below are independent work in the current Bare environment.

## Results that change the route

- [FullSupportRank.md](work/resume_root/FullSupportRank.md) proves an exponential-in-rank uniform-prime bound for exact full arithmetic supports. The four-mode weighted slice rank argument relies on unique representations of projected labels. It yields a near-full hull hole bound after affine subgroup slicing, including characteristic two. [Independent review](reviews/resume_check.md)
- [Diagonal holes](work/resume_arithmetic/DIAGONAL_HOLES.md) proves a different weighted hole estimate in odd characteristic from diagonal 3APs and a cap-set bound. The geometric hole implication and exact-full-support 3AP-free consequence check in Lean against Task.Basic with only standard axioms. Audit (`work/resume_arithmetic/diagonal-holes-audit.log`)
- [Spectral witness](work/resume_graph/spectral-witness.md) replaces one reference pair cap by an exponentially accurate signed spectral estimate. Its corner-free example shows the need for a third-pair condition when treating the likelihood parameter abstractly. Its actual ambient density decays exponentially, so it does not rule out an argument that uses ambient density.
- [Star tests](work/resume_weighted/star-tests.md) gives exact isolated rectangles and stationary upper bounds. The two-point model explains why the deficit on a single very sparse star can survive arbitrary pair tilts.
- [Conditional resampling](work/resume_root/ConditionalResampling.md) gives a fixed relative density gap when two slice marginals are uniform or close in total variation. The uniform-color thin-mask gap was checked in Lean against Task.Basic after a minimal-import development check.

## Remaining mathematics

The completed full-support bound does not extend to general A merely by projecting to its arithmetic hull. An arbitrary corner-free set can leave many holes in its hull, even after common subgroup localization. A route through the weighted factor optimum would need to create a suitably full cell within the polylogarithmic budget or count triangles without near-fullness. The new spectral comparison still requires two controlled adjacent likelihoods and signed mixing on the omitted pair. Neither condition on the same optimizer has been proved in general. The official theorem remains open.

## Weighted support extension

[ProductRankHoles.md](work/resume_newbridge/ProductRankHoles.md) extends the full-support estimate to exposed support faces of product laws. It also gives a KL gap of at least \(1/(16p^{2k})\) for a reference against a corner-free law \(P\) when \(k\ge \lceil300(D(P\|U)+1)\rceil\) fits the ambient rank. [CoupledArms.md](work/resume_root/CoupledArms.md) constructs a same-marginal law of shifted arms with at least 3/8 of its mass outside A and entropy loss at most k log p. Its induced entropy gap is again exponentially small. The original weighted optimum permits a KL gap as large as L, leaving a quantitative gap between these scales.

The direct-import audits for thin sum support (`work/resume_root/thin-gap-audit.log`), diagonal holes (`work/resume_arithmetic/diagonal-holes-audit.log`), and the exposed-support identities (`work/resume_newbridge/ExposedWeight.lean`) succeeded. The official build replay completed with the original placeholder warning.
