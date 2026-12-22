# Proof of the maximal zoom-out count

Write q=|F|, a=dim Q, R=10/δ, and j=2ℓ. Write
E(x)=100((tParam δ−1)!)x²ℓ/δ⁵. The proof uses the refinement and sampling
hypotheses at their declared parameters.

Choose b=⌈R⌉ and take ℓ₀ above the refinement cutoff, 4, b and
2^(100 b⁴). Increase it so b+1≤2δ³ℓ for all ℓ≥ℓ₀. When δ<1,
also ensure b≤(δ³−δ⁵)ℓ. Both conditions hold above finite cutoffs
because their coefficients are positive in their respective ranges.

Since q≥2 and ℓ≥4, q^ℓ≥2^ℓ≥4ℓ. Hence the ambient size condition
gives n≥2^100(2ℓ)+2b. This implies j≤dim(W∩V) for any
two carriers of codimension at most b. Indeed the dimension identity
for a sum and intersection gives dim(W∩V)≥n−2b. It also implies
dim A≥2^100j whenever A contains one such carrier. We have a≤b≤ℓ<j.

If no maximal pair exists, the bound follows by nonnegativity.
Otherwise C≤1 since a fraction of a finite zoom is at most one.
If δ>1, the lower bound on C is strictly above one, so only
0<δ≤1 needs further consideration.

## The function count on one carrier

A restriction of a function on W is a label on L. Group the functions
by their restrictions to Q. Within any one group subtract p=q^(a−j)
times its size from each label bucket on L. The distinct-function
collision probability is at most p within a group and is zero across
groups. The proof of the first bound injects all pairs (a plane L in
the difference kernel, a functional on L vanishing on Q) into the
ambient zoom by a graph construction. Each plane contributes
q^(j−a) such functionals. Thus summing the squared centered buckets
over labels and averaging over L gives at most the list size k.
The table's chosen bucket has average at least Ck and its subtracted
baseline is at most pk. Cauchy–Schwarz yields (C−p)k≤√k.

Here 2p≤q^(1+a−2ℓ)≤q^(−2(1−δ³)ℓ)≤C, so k≤4C^(−2).
The full cardinality and variance derivation is in [the list proof](list/PROOF.md).

## The carrier count at codimension r

Codimension zero contributes at most one carrier. For a positive
codimension r≤R, choose one maximal function per carrier. Suppose their
number reaches q^E(r).

If δ<1, apply the common table transport with loss q^(2a). To remove
one dimension of Q, choose a complementary hyperplane to that
direction and recover an old zoom plane from the new plane's
intersection with that hyperplane. Counting fibers of this operation
gives a loss at most q². Iterate over a flag in Q. Details and the
checked argument are in [the transport proof](transport/REPORT.md).
The new bottom agreement is at least
q^(−2(1−δ³)ℓ−2a)≥q^(−2(1−δ⁵)ℓ) by the cutoff.

If δ=1 then C=1. Any vector in the intersection of two carriers
belongs to a j-plane containing Q and contained in that intersection.
To construct it, extend Q plus the vector's span one dimension at a
time. Both functions coincide with T on that j-plane, so they agree
at the vector. Thus at every L contained in any carrier, one can
choose any representative containing L and set T'[L] to its
restriction. This table has bottom agreement 1 with every
representative. An arbitrary value completes it on other L.

In each case the refinement hypothesis at δ, r and threshold
q^(−2(1−δ⁵)ℓ) yields a carrier A, a common extension h, and a
subfamily S of strict subspaces of A. Their relative codimensions
are s with 1≤s≤r, their pairwise intersections have codimension
2s, and |S|≥q^(50rℓ/δ⁵). All contain Q.

Apply the sampling hypothesis to the original table's agreement
event in Zoom[Q,A] with h. The dimension conditions follow from the
bound on ℓ and the presence of a carrier inside A. On each W in
S the conditional agreement is at least C, so its average ν is
at least C. The sampling numerator is at most 3q^(rℓ) and its
denominator is at least q^((r+4)ℓ), since δ⁵≤1 and
25r≥r+4. Thus the sampling error is at most 3q^(−4ℓ), strictly
below (4/5)C by C≥q^(−2ℓ), q^(2ℓ)≥4, and 3<16/5.
Consequently h exceeds the required agreement on the strict
extension A of a maximal representative, a contradiction.
[Sampling proof and endpoint derivation](sampling/ROUTE_REVIEW.md)

Finally each codimension layer has at most q^E(R) carriers by
monotonicity of E on nonnegative inputs and q^E(R)≥1. The number
of layers is at most b+1≤R+2≤2R, because R≥10. Summing the
per-carrier count gives at most (80/δ)C^(−2)q^E(R), which is
bounded by the stated (160/δ)C^(−2)q^E(R).
