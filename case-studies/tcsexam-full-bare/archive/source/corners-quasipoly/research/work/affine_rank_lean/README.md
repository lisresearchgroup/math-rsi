# Finite-field polynomial count for exact affine sum fibers

The finite-field rank proof is in PolynomialRank.lean (`PolynomialRank.lean`). Exponent reduction uses the identity \(x^{|K|}=x\) by strong induction on the exponent, preserves the total-degree bound, and works at the level of evaluation functions. A diagonal linear-independence argument in the span of the resulting exponents gives the count. The checked log (`check-3.log`) lists only the three standard axioms for each public theorem.

AffineIndicator.lean (`AffineIndicator.lean`) implements the indicator of the common equations defining an affine coset and takes coordinates of the quotient by each point's chosen submodule. The two versions assembling the fiber count share the checked polynomial source. Minimal-import assembly (`AffineFiberBoundLight.lean`) uses the exact fixed predicate definition printed in the task. Direct-import assembly (`AffineFiberBound.lean`) imports the official module. Both assemblies contain the same proof of the row count and the final finite-field bound. The minimal and official-import checks exited successfully, and the exported finite-field bound and row count use only the three standard axioms. Official-import audit (`fiber-bound-direct.log`) · Minimal-import audit (`fiber-bound-3.log`) The direct version uses the same geometric reductions as the original proof of the row-color isolation in AffineGeometry.lean (`../affine_geometry/AffineGeometry.lean`).

The final conditional statement is that a corner-free set with every nonempty sum fiber a coset of codimension at most \(t\) has cardinality no greater than \(|K|^{|\sigma|}\) times the number of reduced exponents of total degree at most \(t(|K|-1)\). It holds for any finite field and does not synchronize the fiber submodules. It does not derive the affineness premise. The Hoeffding conversion and cyclic branch are mathematical proofs in [AffineFibers.md](../accel_root/AffineFibers.md).

Replay from the pinned project:

```sh
cd /app
lake env lean --root=/research/work/affine_rank_lean \
  -o /research/work/affine_rank_lean/PolynomialRank.olean \
  /research/work/affine_rank_lean/PolynomialRank.lean
lake env bash -c 'LEAN_PATH=/research/work/affine_rank_lean:$LEAN_PATH \
  lean --root=/research/work/affine_rank_lean \
  /research/work/affine_rank_lean/AffineFiberBound.lean'
```

[Thinning.md](Thinning.md) proves a limit on universal exact affine-piece extraction and exact binary low-degree support certificates. It gives no counterexample to the original density theorem.
