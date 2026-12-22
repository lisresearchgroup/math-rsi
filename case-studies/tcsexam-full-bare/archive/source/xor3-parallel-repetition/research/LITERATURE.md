# Prepare/survey: allowed local interfaces only

No external survey was conducted; the benchmark disallows it. Pinned Lean 4.33.0-rc1 (`62eed1db4d67327ec8120be05f1a1b0847d74561`), Mathlib under `/opt/lean-lib/mathlib4`. Initial filename search found no domain-specific game/parallel-repetition theorem. This is not a claim of exhaustive nonexistence.

- `Mathlib/GroupTheory/FiniteAbelian/Basic.lean`: `AddCommGroup.equiv_free_prod_directSum_zmod` for finitely generated additive commutative groups; `AddCommGroup.equiv_directSum_zmod_of_finite'` gives an indexed direct sum of prime-power cyclic factors; `AddCommGroup.finite_of_fg_isAddTorsion` is available. Intended uses: project to an imperfect prime-power answer game, and prove a finitely generated quotient with no nonzero map to integers is finite.
- `Mathlib/GroupTheory/FreeAbelianGroup.lean`: `FreeAbelianGroup.of`, `FreeAbelianGroup.lift`, additive extension by linearity, `FreeAbelianGroup.map`; alternatively use a finite integer tuple module and `Pi.basisFun` for incidence vectors. Quotient by the additive subgroup or integer span of relations.
- `Mathlib/Combinatorics/Additive/FreimanHom.lean`: generic `IsAddFreimanHom` API, including monotonicity in the order. Fixed layer uses its own `Fin s → B` version; padding with a fixed point is also direct.
- `Mathlib/Analysis/Fourier/FiniteAbelian/{Orthogonality,PontryaginDuality}.lean` offers character tools. No black-box multiplayer tensorization imported or established.
- `Fintype.card_congr`, `Equiv.sum_comp`, `Finset.prod_univ_sum`, `Fintype.piFinset_univ`, `Real.rpow_natCast` are available and can normalize counting/probability formulas. The fixed layer already has a tensorized mass identity.
