# Rank, entropy, and color-trade batch

The official theorem remains unproved. [Recovery](NEXT_SESSION.md) records the exact threshold and current status.

## Partial results

- [Role symmetry](work/accel_root/RoleSymmetry.md) gives a permutation lift of the three additive roles through three distinct tags summing to zero, with density factor \(6/|T|^2\). It works for every finite abelian group and retains characteristic two with binary tags. The note also gives the binary projective-plane separation. Lean source (`work/accel_root/RoleSymmetry.lean`) · Direct axiom output (`work/accel_root/role-symmetry-audit.log`).
- [Fiber rank](work/accel_rank/ArmRepresentation.md) identifies the induced diagonal on each difference fiber of an accepting tensor and derives a minimum ordinary matrix rank. Lean source (`work/accel_rank/FiberCost.lean`) · Axiom output (`work/accel_rank/fiber-check.log`).
- [Binary trades](work/accel_arith/TwoColorTrades.md) and [ternary trades](work/accel_arith/ThreeColorTrades.md) give rank-forced exchanges that preserve all three vertex multisets. Disjoint inputs cover all but an exponentially small fraction of the grid. The Sidon example proves that repeated outputs can cause linear entropy loss despite full input coverage. Lean geometry and example (`work/accel_arith/ColorTrades.lean`) · Axiom output (`work/accel_arith/lean-audit.log`) · Finite check (`work/accel_arith/example-audit.log`).
- [Width obstruction](work/accel_rank/WidthObstruction.md) counts polynomial minor zero patterns to give an exponential width lower bound on some corner-free sets even for separated acceptors with cancellations. It gives tradeoffs for partial capture and false accepting shifts. The examples have density of order \(n^{-1/2}\).
- [Partitioned arm transport](work/accel_root/PartitionedArms.md) preserves all individual marginals and a prescribed joint class law. [Entropic shifts](work/accel_law/EntropicShifts.md) give entropy and anti-concentration bounds through a masked Gibbs variational problem. [Exact type fixture](work/accel_law/TypeClassObstruction.md) shows the maximizing kernel can lose linear arm entropy, while another kernel on the same sets loses only logarithmically. Rational verifier (`work/accel_law/check_type_class_fixture.py`).

## Binary color localization

[Native proof review](reviews/accel_review.md) verifies the partial arguments and derives reciprocal switching for flat inputs. When the total variation between the color flow and its transpose is \(O(\log(a+2)/(a+1))\) with room for the diagonal term, the gap to maximum entropy is inverse-quadratic in the deficit \(a\). The [Perron construction](work/accel_root/StationaryTrades.md) changes the input law to get exact stationarity of all marginals. Under degree balance, a large relative return radius would keep entropy loss logarithmic. The [dictionary](work/accel_root/DefectDictionary.md) synchronizes supplied personal coset deficits in a single compatible cell at logarithmic cost \(O(t(\log(1/\beta)+t\log p+\log(1/\varepsilon)))\). Applying it to a new palette can multiply the costs.

The [norm-graph palette](work/accel_root/NormPalette.md) has balanced degrees and a relative spectral radius and maximal normalized Fourier coefficient both equal to \(\exp(-a/2)\). The [higher-order palette](work/accel_root/HigherUniformPalette.md) gives simultaneous decay \(\exp(-\Omega_s(\sqrt a))\) for the radius and centered normalized Gowers norm of any fixed order \(s\). Both corner-free constructions have rank linear in the deficit. The arbitrary-rank free extensions contain corners along the added directions. The [bent layer](work/accel_root/BentPalette.md) gives the elementary dense-palette instance. [Native palette review](reviews/palette_check.md)

[Global reassessments](reviews/accel_global.md) identify two distinct gaps. The localization must improve return or escaped entropy for the chosen law. Even with an inverse-polynomial entropy gain, the current factor optimum allows its KL gap to be as large as \(a\). A useful comparison must improve a density potential or give a KL upper bound below the certified gap for the same input law. Binary progress leaves cyclic and odd-characteristic coverage open.

## Closed structured subclass

[Affine fibers](work/accel_root/AffineFibers.md) give a uniform degree-two logarithmic threshold when every nonempty sum fiber is a subgroup coset. Subgroups can vary with the color. The proof combines a row-palette polynomial rank bound, a cyclic index bound, and separate subgroup slices. [Native review](reviews/affine_review.md)

[Random thinning](work/accel_root/ThinningObstruction.md) preserves corner-freeness and constant-fraction density while eliminating large exact cosets and low-degree binary support certificates. An exact subset selector with exponent-300 logarithmic loss would itself give the stronger general threshold. The note includes a small example where completing all fibers to cosets introduces a corner.

The finite-field monomial count has an end-to-end Lean certificate under the explicit affine-fiber hypothesis. The cyclic argument is supported by the checked grouped-row count and a mathematical count of cyclic subgroups of each index. [Formal scope and commands](work/affine_rank_lean/README.md) · [Verification](VERIFICATION.md) · [Near-full rounding](work/accel_root/AffineRounding.md)

The stronger official-import finite-field certificate (`work/affine_rank_lean/AffineFiberBound.lean`) also passed its direct axiom audit (`work/affine_rank_lean/fiber-bound-direct.log`). The [variational identity for the factor potential](work/accel_root/FactorVariational.md) makes the remaining same-law entropy requirement explicit.
