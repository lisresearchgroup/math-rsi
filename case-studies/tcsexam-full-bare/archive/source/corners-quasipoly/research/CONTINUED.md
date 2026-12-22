# Continued trial findings

The official theorem for arbitrary corner-free sets remains open. The work in this batch closes additional structured regimes and gives new conditional transfer interfaces.

## Arithmetic hulls and localized moments

- [LocalRoth.md](work/next_cyclic/LocalRoth.md) gives a self-contained local moment proof of the degree-12 logarithmic progression-free threshold in odd-order groups. The proof uses a positive-definite midpoint tester and truncates a convolution only for the Fourier comparison, preserving the relative Bohr density budget.
- [FullHulls.md](work/next_cyclic/FullHulls.md) uses the diagonal argument to obtain degree 12 for cyclic full arithmetic hulls and degree 13 for all finite abelian full arithmetic hulls. [HullHoles.md](work/next_cyclic/HullHoles.md) gives quantitative hull-hole lower bounds and full-hull corner counts in cyclic and odd-order groups. Lean diagonal check (`work/next_cyclic/cyclic-diagonal-direct.log`)
- [BridgeScope.md](work/next_cyclic/BridgeScope.md) shows that large rotated graph moments can vanish when averaged over equal differences. This closes a generic shortcut from graph moments to the one-dimensional local increment.

## Reference graph methods

- [CapFreeTriangle.md](work/next_sparse/CapFreeTriangle.md) removes the absolute pair caps from signed high-moment transfer, rectangle extraction, and the diagonal size gate. The logarithm of reciprocal cut mass is cubic in the log density deficit. It still needs precise optional-edge reference moments and upper cuts on the same reference. [Derivation](work/next_sparse/CapFreeMoments.md) · [Native review](reviews/next_review.md)
- [WeakBiasObstruction.md](work/next_sparse/WeakBiasObstruction.md) disproves obtaining those moment accuracies from standard mixing even on moderate affine localizations of a true factor optimum for sets with corners. [MajorantObstruction.md](work/next_sparse/MajorantObstruction.md) addresses positive dominating families. [MajorantVariant.md](work/next_sparse/MajorantVariant.md)
- [PositiveKernelTransfer.md](work/next_joint/PositiveKernelTransfer.md) replaces exponentially accurate signed reference moments by upper cuts plus a positive semidefinite block hypothesis. [CayleyRepair.md](work/next_joint/CayleyRepair.md) supplies a same-law caller with two nearly uniform marginals and spectral mixing of the third. [BlockEnvelope.md](work/next_root/BlockEnvelope.md) refutes acquisition of the exact off-diagonal block hypothesis from generic cut mixing, even after moderate affine localization. A dominating off-diagonal entry is allowed by the positive transfer and is outside that latter obstruction.

## Fiber structure, smaller models, and obstructions

- [SmallModel.md](work/next_root/SmallModel.md) uses rolewise injective representatives and one cyclic carry choice to shrink cyclic or elementary abelian instances at any target scale. Its density guarantee is governed by the two largest projection supports. Checked injective transport (`work/next_root/model-direct.log`)
- [UniformMarginals.md](work/next_root/UniformMarginals.md) reduces the unrestricted problem to the class with all three nearly uniform marginals at additive logarithmic cost. [RandomRoleObstruction.md](work/next_regular/RandomRoleObstruction.md) shows that a small *relative* corner count, near-regularity, affine spread, and flat directional correlations alone cannot yield a common affine increment in the stated regime. Those examples have corners.
- [HeavyFiberIncrement.md](work/next_root/HeavyFiberIncrement.md) gives a genuine compatible density increment when enough binary sum-fiber mass is above one third. [NearHalfFibers.md](work/next_root/NearHalfFibers.md) gives a sharper quantitative palette bound close to half. [CommonShiftRounding.md](work/next_fiber/CommonShiftRounding.md) gives a conditional rounding theorem and a sharp two-color capacity.
- [IndependentFibers.md](work/next_fiber/IndependentFibers.md) proves that independent per-fiber size-nondecreasing transformations valid for every input are rigid. [FullHullThinning.md](work/next_root/FullHullThinning.md) rules out generic exact-hull extraction and tag lifts supported inside a thinned input as cheap shortcuts.
- [RelationClosure.md](work/next_root/RelationClosure.md) exhibits a five-point corner-free set forcing an arithmetic hole under additive tagging. [UniversalRelations.md](work/next_root/UniversalRelations.md) proves that sparse corner-free sets of size of order n log n can generate the full integer arithmetic relation lattice. These examples are far from the high-density regime.

The remaining exact quantitative obligation is an arbitrary-input gain on a common ambient region, or a count that rules out exact corner absence at the required degree-600 logarithmic scale. None of the new sufficient conditions has been derived for that input range.
