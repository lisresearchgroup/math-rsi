# Pinned local library survey

Pinned Lean is leanprover/lean4:v4.33.0-rc1. Mathlib at /opt/lean-lib/mathlib4 is commit 5b3f719bf129e3cf48daf6ff76a2ec5cb6e9b1e3.

Search used local source enumeration and case-insensitive search for CornerFree, corner.free, Ruzsa.Szemerédi, triangle.remove, Roth, quasipoly and density.increment. Relevant sources:

- Mathlib/Combinatorics/Additive/Corner/Defs.lean defines `IsCorner`, `IsCornerFree`, `isCornerFree_iff`, and Freiman-transport lemmas `IsCornerFree.of_image` and `isCornerFree_image`. The statement's equal increment agrees by choosing d=x₂−x₁.
- Mathlib/Combinatorics/Additive/Corner/Roth.lean has `corners_theorem (ε : ℝ) (hε : 0 < ε) (hG : cornersTheoremBound ε ≤ Fintype.card G) (A : Finset (G × G)) (hAε : ε * Fintype.card G ^ 2 ≤ A.card) : ¬ IsCornerFree (A : Set (G × G))` and `corners_theorem_nat`. The bound is ⌊(triangleRemovalBound (ε / 9) * 27)⁻¹⌋₊ + 1, not the needed quasipolynomial threshold.
- Mathlib/Combinatorics/SimpleGraph/Triangle/Removal.lean has `SimpleGraph.triangleRemovalBound`, its positivity, and `SimpleGraph.triangle_removal`. Its bound uses `SzemerediRegularity.bound` whose dependence is tower-type.
- Mathlib/Combinatorics/SimpleGraph/Triangle/Tripartite.lean has the tripartite edge-disjoint triangle construction and correct counting interfaces. The convenient corners-specific triangle index definitions in Corner/Roth.lean are private.
- Mathlib/Combinatorics/Extremal/RuzsaSzemeredi.lean has lower bound constructions from progression-free sets. It supplies no required upper bound.

No external source, previous solution, or previous trajectory was consulted.

## Mixed fiber and cyclic modeling interfaces in the pinned library

The weighted compatible-cut estimate uses Real.geom_mean_le_arith_mean2_weighted from Mathlib.Analysis.MeanInequalities. Finite perspective Jensen, including zero conditional denominators, checks in the new scratch proof against the pinned imports. Short interval transport uses ZMod.intCast_zmod_eq_zero_iff_dvd and Int.eq_zero_of_dvd_of_natAbs_lt_natAbs. Bertrand's theorem is Nat.exists_prime_lt_and_le_two_mul in Mathlib.NumberTheory.Bertrand. These are local library interfaces, not imports of a quantitative corners proof. Mixed algebra (`work/exact_soft_gate/MixedFiberAlgebra.lean`) · Perspective Jensen (`work/exact_soft_gate/MixedFiberPerspectiveZeros.lean`) · Short interval reflection (`work/cyclic_reduction/ShortIntervals.lean`)

## Finite Fourier and localized graph interfaces

The pinned library has no additive-combinatorial Bohr-set module. `Mathlib.Analysis.Fourier.FiniteAbelian.PontryaginDuality` provides `AddChar.complexBasis`, finite duality, `AddChar.sum_apply_eq_ite`, and separation by characters. `Orthogonality` provides normalized orthogonality and the finite type of characters. The scratch kernel uses unnormalized sums and mass functions, so the Parseval factor is the ambient cardinality. `AddChar.map_add_eq_mul`, `AddChar.inv_apply_eq_conj`, and `AddChar.norm_apply` implement translations and reflection. `Finset.sum_mul_sq_le_sq_mul_sq` supplies the support-sensitive (L^1) estimate. Checked interface names and unsuccessful probes (`work/lean_bohr_kernel/interfaces.log`)

The graph moments use `Fintype.sum_pow`, finite weighted Cauchy–Schwarz, and `add_pow`. The dependent latent caller and height–mass argument are in GraphMoments.lean (`work/lean_graph_moments/GraphMoments.lean`).
