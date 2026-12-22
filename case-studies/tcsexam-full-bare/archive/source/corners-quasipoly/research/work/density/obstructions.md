# Local model obstruction and graph increment route

## Carry-free boxes cannot yield this growth by their own extremal bound

Let (P={0,dots,L-1}^m) for fixed (Lge2). Use integer-coordinate corners, i.e. steps (dinmathbb Z^m) and the three points remain in (P	imes P). Partition (P	imes P) by ((|x|_2^2,|y|_2^2,langle x,yangle)). Each coordinate of this statistic is an integer between (0) and (m(L-1)^2), so some class has density at least ((1+m(L-1)^2)^{-3}). Every class is corner-free: if ((x,y),(x+d,y),(x,y+d)) have matching data, then (langle d,yangle=0) by the second point and (2langle y,dangle+|d|^2=0) by the third, hence (d=0).

Thus embedding an (masymplog|G|) dimensional fixed-digit box via dissociated group elements and using only the ordinary carry-free corners of the box cannot yield the required stretched exponential in (m). This obstructs this route even if the embedding is perfectly injective. It does not obstruct a cyclic model containing carries or the exponent-two model where coordinate increments are in (mathbb F_2).

## Triangle formulation and what a relative increment must control

Encode ((x,y)in A) by the additive triple ((x,y,z=x+y)). It projects to three bipartite graphs on ((x,y),(x,z),(y,z)); their graph triangles correspond exactly to corners. Restricting to vertex sets (X,Y,Z) preserves a 1–1 correspondence between the edges of the three graphs. One can therefore prune all dimensions jointly and preserve additive provenance.

Write (M) for the number of surviving additive triples and (S) for the number of all additive triples on (X,Y,Z). Relative density is (M/S), whereas the graph-projection XY density is (M/(|X||Y|)). A relative increase in one projection does not alone increase (M/S) after shrinking its two coordinate sets. If (S/|X||Y|) is already close to the density of (Z), and the same upper bound holds for the selected subrectangle, then the projection increment does yield a relative increment. Symmetric versions are needed. Quantitatively controlling additive support in the ratio after potentially exponentially sparse restrictions is the main missing step.

## Planned derivation

A graph triangle deficit with separately bounded low-degree tails forces a large even K_{p,2} moment of a centered edge via Hölder and Cauchy, with p on the order of log inverse density. Gram moments are nonnegative in every integer degree, so a large even centered moment can force an uncentered moment increase if degrees are appropriately normalized. Next: make this graph statement explicit with only a lower degree assumption, then identify the strongest support control its caller needs.

## Why one naive support localization potential cannot close

Already in a common subgroup cell (H), consider a rectangle (X\times Y) carrying relative (A)-density \`alpha\`; write \`beta_X,beta_Y\` for support densities. Try \`Phi = alpha (beta_X beta_Y)^theta\`, with (0<\theta<1).

1. Pruning all columns of degree below \`(1-epsilon) alpha\` needs \`theta <= epsilon\` for a guaranteed nondecrease. If a fraction \`tau\` is removed at that threshold, the new/old potential ratio is \`[1-(1-epsilon)tau](1-tau)^(theta-1)\`, whose first derivative at \`tau=0\` is \`epsilon-theta\`. The inequality also holds globally when \`theta <= epsilon\` by the concavity tangent inequality.
2. Min degree after pruning assures any selected (Y)-subset keeps relative density at least \`(1-epsilon) alpha\`. Suppose an additively dense subcoset (Y' = Y\cap(y+H')) increases support density by only a factor (1+c) with (c<1). Splitting (X) into (H')-cosets and using Jensen on (s^{1-\theta}), some compatible rectangle has potential at least \`(1-epsilon)(1+c)^theta Phi\`. This lower bound is below \`Phi\` whenever \`theta <= epsilon\`, since \`theta log(1+c) < epsilon <= -log(1-epsilon)\`.

Consequently the obvious two-move potential estimates cannot both guarantee progress. Fixing the min-degree threshold once at \`alpha_floor\` does prevent compound alpha drift under arbitrary one-sided selection, but may deplete the total excess density and supplies no support-size bound when pruning later. A successful argument needs improved control of degrees on the specific dense support slices, a stronger uniformization move, or a different amortization.
