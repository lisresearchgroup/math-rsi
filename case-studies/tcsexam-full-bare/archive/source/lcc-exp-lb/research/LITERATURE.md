# Prepare and survey restricted to the pinned Lean library

Sources are solely /inbox/instruction.md, /app/Task/Basic.lean, and the pinned
local Mathlib source at /opt/lean-lib/mathlib4. The approved survey searched
code-correction, decodability, Kneser and Kikuchi mechanism terms within
Mathlib and found no relevant declaration. Local combinatorial building blocks
located by file search include SimpleGraph/Matching, InformationTheory/Hamming,
Combinatorics/Additive/{Dissociation,SubsetSum,Energy,PluenneckeRuzsa},
Analysis/SpecialFunctions/BinaryEntropy, and Analysis/Fourier. Standard
Finset products, powersets and pointwise linear maps are expected to suffice
for the lifting reduction. Exact interfaces are logged as checked, below.
No literature or prior solutions were consulted.

## Finite averaging interfaces

Mathlib/Algebra/BigOperators/Expect.lean defines Finset.expect and provides
Fintype.expect_eq_sum_div_card, Finset.expect_product, Finset.expect_equiv,
Finset.expect_sum_comm, Finset.expect_mul and Finset.mul_expect (verify exact
elaboration names at caller). The Order counterpart supplies monotonicity.
Mathlib's Fin function decomposition via Fin.cases/Fin.cons, Fin.tail and
Equiv.piFinSucc is being checked, as are Function.update and Fintype.card_pi.
The original Lake build returned success with the original sorry warning.

## Interfaces used and checked in development

- Finite averaging: Fintype.expect_eq_sum_div_card, Fintype.expect_equiv,
  Finset.expect_product and Finset.expect_product', Finset.expect_comm,
  Finset.expect_sum_comm, Finset.expect_boole_mul', and
  Finset.expect_le_expect. Product and dependent tuple rewrites often benefited
  from explicit lambda arguments.
- Ordered layers: Fin.insertNthEquiv, Fin.update_insertNth,
  Fin.insertNth_apply_same, Fin.consEquiv, Fin.tail_cons, Fin.sum_univ_succ,
  and Function.update_of_ne. Fintype.card_fun and Fintype.card_prod give the
  cardinality of the grouped path draws.
- Original code: Fintype.equivFinOfCardEq, Finset.card_eq_three,
  Finset.card_biUnion, LinearMap.proj, LinearMap.comp, LinearMap.ext,
  and ZModModule.add_self.
- Bounds: Nat.clog_pos, Nat.le_pow_clog, Nat.clog_le_of_le_pow,
  Nat.lt_pow_succ_log_self, Nat.pow_log_le_self, and
  Real.logb_le_logb_of_le. Their callers, finite expectations, and fiber
  inequalities are all checked under the pinned Lean toolchain.
