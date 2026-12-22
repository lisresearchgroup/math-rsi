# Finite weighted graph moments

GraphMoments.lean (`GraphMoments.lean`) supplies the moment step of the [mixed fiber calculation](../exact_soft_gate/MixedFiberPotential.md) and the [cyclic chart graph calculation](../local_profile_sift/ChartGraphCaller.md). Its exports use finite weighted sums over arbitrary types.

| Declaration | What it proves |
| --- | --- |
| `moment_codegree_expand` | Tensor expansion of an integer moment over center tuples |
| `self_moment_nonneg` | Nonnegative self moments for every integer order, including odd orders |
| `abs_cross_moment_le` | Absolute cross moment bounded by the square root of the product of the two self moments |
| `codegree_sub_one`, `centered_self_moment_nonneg`, `centered_cross_moment_sq_le` | Exact centering for rows of mean one under a probability center law |
| `neg_witness_le_centered_moment` | A negative cross witness of weighted mass η below threshold −r contributes at least η r^k for even k |
| `choose_mul_centered_le`, `eight_pow_le_choose_mul`, `self_moment_amplify` | Binomial lower bound and the exact amplification from `(1/4)^k` at centered order k to `2^k` at uncentered order 8k |
| `exists_amplified_self_of_latent_cross` | Selects a positive-weight latent state and a self side after averaging the cross moments. The three finite types may depend on the latent index. |
| `exists_height_mass_witness` | For k ≥ 4, the amplified moment gives a realized level t > 21/20 with `(21/20)^(16k) < t^(16k) * mass{K ≥ t}` under the original product row law |

For the signed tensor estimates, only the center weight needs to be nonnegative. The same row measure appears twice in each self moment. The negative-witness and height–mass results use nonnegative row measures. The height–mass result uses probability row measures. The latent caller requires a normalized nonnegative latent law and mean-one rows under the common center law in each state. For the chart caller, condition the latent law on the good-center event. Its positive mass is at most one, so dividing the integrated cross moment by that mass preserves the required positive lower bound.

The height–mass proof is finite. Under the failure of the desired tail bound, take a minimum value `f(i)` on a remaining finite set of mass `T`. Write `R` for the mass after removing `i`. Then `f(i) * sqrt(T) ≤ c`, because the remaining set lies in the closed upper tail at that minimum. The contribution of `i` is at most `2*c*(sqrt(T)-sqrt(R))` by factoring `T-R` and using `sqrt(R) ≤ sqrt(T)`. Induction bounds the entire weighted average by `2*c`. Apply the contrapositive to the `8k`-th power. The selected level is a closed tail and the strict power inequality suffices for the raw overlap comparison. With a closed tail the pointwise raw lower bound is weak at the selected level. The strict height–mass product still makes the final comparison strict. Its use requires a nonnegative self-codegree kernel.

## Reproduction

From `/app`, run:

```sh
lake env lean /research/work/lean_graph_moments/GraphMoments.lean
```

The final audit (`final-audit.log`) also emits a scratch `.olean` with `lake env lean --root=/research/work/lean_graph_moments -o /research/work/lean_graph_moments/GraphMoments.olean /research/work/lean_graph_moments/GraphMoments.lean` and prints the source hash, pinned toolchain, three caller declaration types and transitive axioms. The final command exited 0. All 21 audited declarations use only `propext`, `Classical.choice`, and `Quot.sound`. This is a direct compilation of the standalone helper module. The original theorem is outside its scope.

The pinned library supplies `Fintype.sum_pow` in `Algebra.BigOperators.Ring.Finset`, `Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul` in `Algebra.Order.BigOperators.Ring.Finset`, `add_pow` and `Nat.add_one_mul_choose_eq` in the Nat choose modules, and `Finset.exists_min_image` in `Data.Finset.Max`. The early tensor proof permuted the sums at the wrong level diagnostics (`attempt1.log`). The finite tail attempts exposed a strong-induction syntax issue and addition-order mismatch first diagnostics (`attempt6.log`) · second diagnostics (`attempt7.log`).

The native route (`reviewer-route.json`) was resolved locally. A fresh independent module review remained pending at this handoff because all four native slots were occupied during authoring. The parent is scheduling review as capacity opens. Cross-family Lean checkpoints were unavailable under the Bare reviewer restrictions.

## Remaining connection

The module consumes the moment witness and normalized row laws. The chart proof must produce the inherited chart, actual reference cut estimates and sufficient negative cross mass from the arbitrary corner-free input. The test-profile contradiction after height–mass selection also needs formal assembly. No official submission file was edited.
