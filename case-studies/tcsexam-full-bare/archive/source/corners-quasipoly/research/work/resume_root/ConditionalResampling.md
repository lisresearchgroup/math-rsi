# Corner-free mass under conditional resampling of a sum color

Let S be any law on (x,y,z) with x+y=z in a finite abelian group. Its z-marginal is π. Write P_z for the law of x conditional on z and Q_z for that of y. Let J be a coupling on ordered colors (z,w) with both marginals π. In all claims take conditional laws at positive mass. Define
\[
e_X=\mathbf E_J\|P_z-P_w\|_{TV},\qquad
e_Y=\mathbf E_J\|Q_z-Q_w\|_{TV},\qquad b=J\{z=w\}.
\]

If A is corner-free, then
\[
3S(A)\le 2+b+e_X+e_Y.
\]
To see this, sample (z,w) from J and x from P_z, put y=z−x and d=w−z. The base (x,y) has law S. The vertical arm (x,y+d) has color w and its conditional x distribution at fixed (z,w) is P_z, so its probability of A is at least S(A)−e_X. The horizontal arm (x+d,y) has color w and conditional y distribution Q_z. Its probability of A is at least S(A)−e_Y. On z≠w the sum of the three indicators is at most 2, and on z=w it is at most 3.

When x is uniform in every slice, y is also uniform in every slice, so both errors vanish. Then independent colors give S(A)≤(2+Σπ(z)²)/3. For uniform colors from a set Z of size at least two, choose J to be uniform on distinct ordered pairs to get S(A)≤2/3. This is a relative bound even when Z is arbitrarily sparse in G.

When G has exponent two and the conditional x laws are uniform, add the fourth point (x+d,y+d) to the same sample. Its color is z, and its x coordinate is still uniform, so it also has law S. Each of the four choices of a base point in a nondegenerate square shows that at most two of its points belong to A. Thus S(A)≤(1+b)/2. For uniform colors from Z of size at least two this gives 1/2. If Z is any pair of distinct colors and d their difference, the latter constant is sharp. Choose a transversal of the cosets of the order-two subgroup {0,d} for x, and take every available point with x in that transversal.

## Relevance to the weighted route

For a factorized reference S with two constant powered factors, this bounds S(A) without any reference likelihood cap. At exact stationary factors with common M/S marginals, D(M||S) ≥ −log S(A), by restricting and normalizing S to A. Thus the thin complete component used in generic counterexamples cannot be a corner-free component carrying almost all reference mass when its color collision probability is small. For nearly uniform slice laws the estimate is stable under the displayed errors.

This is a fixed entropy gap. It does not bound log of the typical likelihood of the sparse pair, and cannot supply the current transfer cutoff independently of the tilt. With all three masks sparse, slice laws may be almost disjoint and the TV gaps may each approach one, so the bound does not extend directly.
