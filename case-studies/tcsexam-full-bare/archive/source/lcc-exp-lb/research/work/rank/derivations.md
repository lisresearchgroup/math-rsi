# Rank and additive routes

All coordinates are generator columns `x_v` in `F₂^k`. A relation is `x_u+x_a+x_b+x_c=0`, preserving relation validity in all vector-space quotients. For distinct labels the unordered pairs of any fixed nonzero difference form a matching. Multiplicities of labels are allowed in the input and can be handled with matching sizes directly.

## Dense differences

For any family of independent differences `y_1,...,y_s` with pair matchings of size ≥ `τ n`, the supplied 2-LDC lemma implies `s ≤ 2 log₂(n)/τ`. The new encoder restricts the message by a linear right-inverse to `b↦(y_i(b))_i`, which is surjective by independence. This works in any quotient of the generators: take the annihilator of the quotient kernel before making the right-inverse.

If a recovery triple contains a pair whose difference lies in `W`, then root `u` and the remaining third coordinate have the same label in the quotient by `W`. For each `u`, the triple matching produces distinct third indices. Thus if `W` spans an independent family of τ-popular differences, every root that has ≥ η n triples with a τ-popular pair belongs to one of at most `1/η` quotient labels. If this holds at every root then rank ≤ `2 log₂(n)/τ + 1/η`. One may add the representatives of these quotient labels to `W` and apply the same argument to bulk roots, but a single application leaves arbitrary other roots.

This only reduces to the regime where many triples have all pair differences of multiplicity below `τ n`. A high δ matching can coexist with O(1)-multiplicity differences: a graph of a nonlinear map on F₂^r can exhibit bounded multiplicity where the rank is already O(r). Therefore showing every code has many popular differences is not the correct target.

## Word-state construction

A chain of recovery triples substitutes one successor at each step and emits an unordered pair: `x_u = x_v + ∑_{j=1}^r (x_{a_j}+x_{b_j})`. For states consisting of r independent small subsets (one per layer), a chain gives an equal-size state move when exactly one of `a_j,b_j` is present in layer j. To decode `x_u` by two queries at the same state-space scale, require `x_v` in a small subspace (then quotient) and use pair swapping. For ℓ random sampled indices per layer, expected proportion of usable paths landing at a fixed terminal is roughly `(δℓ)^r/n`. The bottleneck is collisions of reachability across roots and the corresponding concentration needed for a matching.

For a fixed sampled index a, transition u→c occurs when `{a,b,c}` is a recovery triple for u. For fixed a,c, all incoming roots satisfy `x_u+x_b=x_a+x_c`. With distinct labels, each u has a unique b as a label, so large indegree produces many coordinate pairs of one difference (at least half the indegree), but an indegree on a small reached set is not popular at a global `τ n` threshold. A local version would need to bound the ranks of such differences relative to the union of the underlying pair matchings, which might be small enough to apply the 2-LDC lower bound again.

## Basic attempts that lose polynomial factors

- Sampling vertices then closing under 3-neighbor rules uses `Ω(n^(2/3))` seeds because the coverage probability per triple is p³. Sampling enough to give a hit in each matching reduces to 2-query correction in the quotient, but each root has only O(δ |S|) edges, giving a global density O(δ|S|/n).
- Single-step subset translation with O(polylog n) state size usually inserts two new elements after erasing one. Pairing weight-ℓ states against weight-(ℓ+1) states loses n/ℓ. Same-size chain pair-swaps avoid the arity imbalance only after controlling the terminal.
- A difference representation count `≥2` is plentiful, but this is threshold ≈1/n for the supplied 2-LDC bound. Effective reduction requires a way to concentrate those representations in a small support or amplified states.

## Pair-swap involutions and collision count

Orient each recovery triple once, naming its two emitted vertices a,b and successor c. For any one layer state S, call a triple eligible when exactly one of a,b is in S. All eligible triples for a fixed u are preserved by swapping one eligible pair, since u's triples are disjoint. Choosing an eligible triple uniformly and then swapping its pair defines a symmetric transition on states and marks c, with success when at least one pair is available. Lift to r independent layers. For fixed starting u, the same chain path remains valid in reverse from the resulting state and with identical probability, because at layer j the current chain root agrees and the eligibility sets coincide. Thus choosing uniform eligible paths is a symmetric substochastic operator, partitioned by terminal v. Terminal-v paths decode x_u+x_v via 2 queries. If one can show that the terminal distribution for many states is sufficiently spread and comparable to a reference terminal distribution from u₀ (or from a low-dimensional set of roots), then composition can cancel v. Conditioning on v requires controlling each kernel's row sums.

For two roots u,w, use distinct generator labels for the moment. Fix a successor c occurring in both matchings. If their emitted pairs overlap, they cannot be equal, since that would force x_u=x_w. If they have common emitted vertex a and spare emitted vertices b,b', then x_b+x_{b'}=x_u+x_w. Across such successors all b in the first matching are distinct, so the number of correlated successors c is at most twice the coordinate pair multiplicity m(x_u+x_w). For random state S of size ℓ, disjoint emitted pairs have simultaneous eligibility probability O(ℓ²/n²), intersecting pairs have O(ℓ/n). On rows with Ω(δℓ) eligible edges, joint choices coalesce at probability at most O(1/(δ² n) + m(x_u+x_w)/(δ²ℓ n)). Removing globally popular differences bounds the second term by only a polylogarithmically small quantity, which gives much less than needed to show linear-size reached terminal sets.

# Full alternative reduction with guarded slot swaps

This section is a complete mathematical route independent of the forced-slot density recurrence. It uses the supplied 2-LDC bound and elementary uniform finite probabilities. No extra additive or matrix theorem is needed.

## One transition

Let `V = Fin n`, `d = d0 > 0`, and write `g(u)` for the linear label at coordinate u. For each head u, choose an order (a,b,c) for each triple in its matching. Call a,b valid probe coordinates, and use c as successor. The valid probe set has size 2d, and the two valid probes for an edge are paired with each other. All their successors c are distinct within the row. A slot is an ordered list of T uniformly sampled probes (sampling with replacement), where
`r = ceil(log₂ n)` and `T = r * ceil(n/d)`.
For a head u and a slot, scan the probes in order. If a valid probe occurs, let t be the successor of the matching triple for the first valid probe, and replace that probe by its partner within the slot. If no valid probe occurs, use t=u and leave the slot unchanged. Both cases give the transition identity
`g(u)+g(t) = label(slot)+label(modified slot)`,
where the slot label is the sum of its probes' labels. The modified slot operation for fixed u is an involution and preserves t. In the success case the first valid position is unchanged, and exchanging the pair twice returns the array.

For uniform slot contents, the successor probability at any fixed t is at most `1/d + 1/n ≤ 2/d`. To see the first bound, each valid triple is equally likely to be the first valid one, by exchanging its two valid probe indices with those of any other triple in the row. The no-probe probability is `(1-2d/n)^T ≤ 2^{-r} ≤ 1/n`. Indeed `(1-p)^m ≤ 1/(1+mp)` for p in [0,1], from the binomial theorem or induction, and `m=ceil(n/d)` has `mp≥1`.

## Layered states and laws

A state S consists of r independent layers, each with two slots of T probes. For s ∈ {0,1}^r, walk from u by using the chosen slot s_j in layer j, modifying the selected slot as above. Write `v_u(S,s)` for the terminal and `A_u(S,s)` for the modified state. The result satisfies
`g(u) = label(S) + label(A_u(S,s)) + g(v_u(S,s))`;
the internal heads cancel in F₂. For each fixed u,s, A_u is an involution of the state space and preserves the terminal. This follows by induction over layers from the one-slot observation: the second run visits the same sequence of heads and restores the selected slot.

Put p_u(S,v) = Pr_s[v_u(S,s)=v]. For suffix length j∈[0,r), set q_j(S,v) to the terminal law when starting at a uniform vertex and walking only in the last j layers with uniform independent slots. In particular q_0 is uniform on V. Let q(S,v) = (1/r) sum_j q_j(S,v). Both the path law and q are realized on the same finite sample universe
`Ω = State × {0,1}^r × Fin r × V`
by ignoring surplus variables. DrawL is S and DrawR is (A_u(S,s),v_u(S,s)); RefL is S and RefR is (S, endpoint of a suffix walk from the last independent uniform vertex). The distribution of DrawR is exactly (uniform state S, conditional terminal law p_u(S,·)), by the involution preserving the terminal. The left laws are equal. On right, q(S,v) ≥ 1/(rn), so the reference has full support.

## Terminal moment

Let κ = 2n/d. For each starting u,
`E_S sum_v p_u(S,v)^2/q(S,v) ≤ r² κ + r n 2^{-r} ≤ (r² κ + r)`.
Choose independent uniform slot sequences s,s' in the same random state S. The second moment is the expectation of the terminal coincidence indicator divided by q(S,v). If s=s', the bound q≥1/(rn) gives contribution ≤rn 2^{-r}. Otherwise let j<r be the length of their common suffix. This event has probability at most 2^{-j}. Condition on the slot sequences, on all layers before the last mismatching slot, and on all layers of the common suffix. The two slots in the mismatching layer are independent. Thus the two successors there are independent, and each law pointwise is at most κ times uniform on V. The shared suffix is a deterministic map on V. Write h for its uniform-start pushforward. The two terminal laws p and p' are still independent, with p'≤κ h. As q_j includes this fixed sequence of suffix slots with weight 2^{-j}, we have q≥(2^{-j}/r)h. This lower bound is fixed under the remaining independent slots. It follows that the conditional weighted coincidence is at most
`sum_{v:h(v)>0} p(v) p'(v) r 2^j / h(v) ≤ κ r 2^j`.
Multiplying by probability ≤2^{-j} and summing j yields κr².

## Rounding and parameter bound

Take an integer M at least `4(r² κ+r+1)`. For each systematic start u=i, retain samples whose draw-to-reference frequency ratio is ≤M on both sides. For either side the draw mass of overloaded endpoints is bounded by its second moment divided by M: if p>Mq>0, then p≤p²/(Mq). Thus at least half the samples survive (indeed only right-side trimming is needed here). Each surviving side's endpoint fiber has size ≤ M times the reference fiber. Assign good samples injectively within each endpoint fiber to tagged reference copies. The new 2-query linear code has positions `(Ω×Fin M) ⊕ (Ω×Fin M)`, each labeled by the corresponding reference expression, with the right label including its terminal. Each systematic bit has a disjoint matching of at least |Ω|/2 reachable pairs; H2LDC yields `k ≤ 8 M log₂(2 |Ω| M)`.

Since δ≤d/n, κ≤2/δ, and M can be chosen O(r²/δ). Since d≤n, r=Θ(log₂ n), and 1/δ can be replaced by n/d≤n for bounding log M (choose M by κ), we have `log₂(2 |Ω| M)=O(r T log₂ n+log M)=O((log₂ n)^3/δ)`. Therefore k=O((log₂ n)^5/δ²), stronger than the task. The case k=0 is immediate. Positive δ forces d≥1. This route uses no restriction excluding self-occurrence of the head in a matching triple.

The guarded moment can be sharpened by splitting at the first layer in the recurrence. Set B_r = max_u E_S sum_v p_u(S,v)^2/q(S,v). In an (r+1)-layer state, condition on its tail A. The two first-layer slots are independent, and the path probability is half the sum of two evaluations of p on different independently drawn successors. Its averaged square is half the average square, plus half the square of the average. The reference on length r+1 is (F_r + r Q_r)/(r+1), where F_r is the uniform-root mean suffix law and Q_r its existing reference. The square of the average term is bounded using that its mean is ≤ κ F_r and sums to one. The average square is bounded by (r+1)B_r/r using the Q_r part of the reference. Consequently B_{r+1} ≤ (r+1) B_r/(2r) + κ(r+1)/2, starting B_1 ≤ n/2 + κ/2. Thus B_r ≤ rn/2^r + κr. The proof above uses the less sharp but still sufficient O(κ r²) estimate.

## Lean deliverable

`Rounding.lean` and `Trimming.lean` give the finite ratio-moment-to-2-LDC reduction, including reference copy injections and two-sided trimming. The narrow reproducible check (fixed h2ldc definition + pinned Mathlib imports) returned exit 0 for both declarations and the combined endpointMoments_twoLDC interface. Parent uses its own forced-slot sample law with the same interface.
