# Zoom-in transport

`transport_table` takes T,Q and a hypothesis a≤j, where a=dim Q. It gives one T' independent of W,g. For every Q≤W, the agreement probability on Zoom[Q,W] with T is at most q^(2a) times the agreement probability on Zoom[⊥,W] with T'. The proof is coded in Transport.lean. Lean checking uses build.sh, which copies the necessary exact fixed definitions into Slim.lean with explicit pinned imports. The official file is untouched by this worker.

## Argument

Peel one dimension. For Q₀≤Q₁ with dim Q₁=dim Q₀+1, pick e∈Q₁\Q₀ and a functional f with f(e)=1 and Q₀⊆U=ker f. The functional comes from the projection onto the line through e's image in the quotient by Q₀. At an arbitrary sampled L, let recover(L)=(L∩U)+⟨e⟩ and set T'[L] to the restriction to L of a chosen ambient extension of T[recover(L)]. In this step the sampling dimension is written j+1.

Every L in Zoom[Q₀,W] has a j-plane K between Q₀ and L∩U by rank-nullity. Then A=K+⟨e⟩ is in Zoom[Q₁,W] and A∩U=K. For each such A, the number of j+1 planes above K is at most q^(dim W−j), since each such plane is K+⟨x⟩ for a vector x in a complement R to K in W. Thus the size of the new zoom is at most q^(dim W−j) times the size of the old zoom.

For each good old A let K=A∩U, choose a complement R to K within W, and let d be the difference between an ambient extension of g and the chosen ambient extension of T[A]. The map d vanishes on A. For each x∈R in the common kernel of f,d, consider the plane K+⟨e+x⟩. Its intersection with U is K since f(e+x)=1, so it recovers A. It agrees with the new table because d vanishes on the plane. Distinct x give distinct planes: applying f to e+x=k+λ(e+y), for k∈K, gives λ=1, and x−y∈K∩R=0. The common kernel has dimension ≥dim R−2 by rank-nullity for R→F×F. These preimages of distinct A are disjoint. Hence the old good count times q^(dim W−j) is at most the new good count times q². Cross-multiply the numerator and denominator bounds to obtain the claimed probability relation for one step. Induction applies successive tables down a dimension flag, giving q^(2a). An empty old zoom has agreement zero by definition.

## Development

The all-at-once alternative has a factor q^(a(a+1)) by using graphs of linear maps and spanning tuples. It was superseded by the one-line argument to simplify the formal geometry. Full-import scratch processes were stopped after overlapping Mathlib imports put pressure on physical memory. Local discovery was confined to pinned Mathlib. No cross-family reviewer was used in this workstream and no external material was consulted.

## Check receipt

At 05:43:34 UTC on 2026-12-10, `bash /research/transport/build.sh` exited 0 under the pinned local Lake environment. The scratch source included the exact official definitions needed by this helper and explicit pinned Mathlib imports. `slim4.log` prints `PCPAlphabetSoundness.transport_table` transitive axioms as `[propext, Classical.choice, Quot.sound]`. The checked Transport.lean SHA-256 is `7ee495c683f49816fe19d09ddf26cd3be0dbee3c7547d023ec3f46db1e88bfdc`. The complete official file still needs composition and its own Lake and audit receipt.
