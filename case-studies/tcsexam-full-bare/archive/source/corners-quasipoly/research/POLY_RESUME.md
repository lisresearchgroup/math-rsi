# Polynomial proxy counts and actual-gap precision

The official arbitrary-input threshold remains open. This batch used only the original Bare inputs, pinned Lean/Mathlib, and the current trial's mathematical reasoning. [Global reassessment](reviews/poly_resume_global.md) · [Scoped review](reviews/actual_gap_review.md)

## Direct corner counting

- PolynomialCount.lean (`work/polynomial_count/PolynomialCount.lean`) checks that every point of an exact polynomial cell in a finite-field grid has a nonzero corner when the number of variables per role exceeds twice the total degree budget. Its pinned audit (`work/polynomial_count/audit.log`) prints only the three permitted axioms. The proof uses the local Chevalley–Warning theorem and a checked degree bound for affine substitution.
- [Polynomial hull and matrix-rank counts](work/poly_resume/PolynomialHullCount.md) handle polynomial cells or low-rank Boolean constraints intersected with arbitrary role masks. The count gives an explicit cut discrepancy test against genuine corner-free inputs, while tolerating independent thinning of the proposed proxy.
- [Periodic cyclic proxy](work/poly_resume/PeriodicCyclicProxy.md) gives a cyclic analogue for a joint condition on residues of the two integer coordinates. Its cost is logarithmic in the period and uses the already reviewed local cyclic hull count. The [combined test](work/poly_resume/CompatibleProxyFamilies.md) gives a conditional all-group bound whose logarithmic cost is the product of the cyclic and elementary slice parameters. Acquiring a controlled cut-close proxy remains open.
- [Maximum-set exchanges](work/poly_resume/ExtremalWitnessExchange.md) prove a sum-free constraint for particular low-witness palettes and an exact square replacement. The global binary witness identity gives a mean witness count, but does not supply the witness tail required for a small completed proxy.

## Actual-gap comparison

- [Two-sided repair](work/poly_resume/TwoSidedLinearGap.md) proves a linear-in-gap estimate with two-sided pointwise defects. Binary conditioning only supplies the one-sided upper version.
- [Actual-gap counterexample](work/linear_actual/ActualGapCounterexample.md) uses binary product laws with upper defects \(\epsilon\asymp d/\log(1/d)\) and a fixed discrepancy from their same-third-law Cayley comparators. The proof gives exact global indicator realization with sets that can contain corners. Fixed linear tolerance from one-sided caps therefore fails even when the spectral gap uses the actual third law.
- [Increasing thresholds](work/poly_resume/GeometricThresholdTree.md) would absorb a near-linear one-sided comparison with a logarithmic loss and still fit the proposed polynomial budget. That comparison, initial optimizer caps, and patching on different sum cosets remain unproved.

[Current recovery](NEXT_SESSION.md) · [Verification](VERIFICATION.md)

## Further conditional progress

- [Linear invariance](work/poly_resume/LinearInvariance.md) gives an exponential-in-dimension bound for any exact invariant subspace of the plane, and a compatible corner-count lower bound for invariant proxies. Orbit completion tolerates constant-relative holes. In the binary case it also rules out large independent families of arbitrary joint shifts whose boundary lies below order density divided by log inverse density.
- [Weighted reference codegree](work/poly_resume/ReferenceCodegreeLower.md) gives reference overlap of quasipolynomial scale on most high-entropy weighted bases in prime-field groups without signed simple graph moments. An exact corner-free tilt only has its designated additive common neighbor. The missing step is an efficient relative rectangle gain from the small overlap deficit.
- [Product-norm optimizer](work/poly_resume/CriticalFactorPotential.md) has exact marginal weights, an entropy identity, and a compatible quotient Rényi gain above the critical exponent. [Relative Bogolyubov](work/critical_cap/RelativeBogolyubov.md) and [compatible role-tail localization](work/critical_cap/CompatibleRoleCap.md) give a binary structural cap step with controlled codimension. A coarser extraction is [also derived here](work/poly_resume/BalancedOptimizerCells.md). The remaining problem is a weighted triangle-count lower bound exploiting more than generic product-norm optimality.
- The [interpolated potential](work/poly_resume/InterpolatedPotential.md) combines plane and product normalizations with a mixed marginal identity. The [review](reviews/interpolation_review.md) verifies a compatible joint Rényi gain and a cap-free triangle contradiction under the same reference moments as before, even though tilt and reference marginals are only approximately equal. Reference moment acquisition is still open.

The [linear-invariance review](reviews/invariance_review.md) verifies the orbit counts, improves the exact density exponent, and supplies a cyclic sliding-window boundary estimate for the three role-equivalent diagonal slopes. All structured comparison models require acquisition before they apply to arbitrary input.

At the matched interpolation exponents, [single actual-marginal coset gains](work/poly_resume/InterpolatedPotential.md) hold even for a small absolute coset mass. They also bound normalized-prior spread by a constant factor. An [asymmetric extension](work/poly_resume/AsymmetricFactorGain.md) can tighten the relative affine spread of one chosen prior, while the signed reference graph moment family remains unacquired. The joint orbit-completion lemma (`work/poly_resume/OrbitCompletion.lean`) has a clean pinned check.
