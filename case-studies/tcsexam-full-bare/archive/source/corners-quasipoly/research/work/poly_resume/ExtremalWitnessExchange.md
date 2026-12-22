# Exact witness exchanges in a maximum binary corner-free set

Let \(G=\mathbb F_2^d\). Every three points of a square with nonzero step form a corner with that step. Thus a corner-free set meets each square in at most two points. For an exterior point \(v\), let \(W_A(v)\) count squares through \(v\) with two occupied points. This agrees with the ordered-corner witness count because each triple of \(v\) with the two occupied points has a unique base.

Assume \(A\) is cardinality-maximizing. Translate an anchor of \(A\) to \((0,0)\). Define
\[
 T_1=\{t\ne0:(0,t)\notin A,\ W_A(0,t)=1,\ (t,t)\in A\},\qquad
 T_2=\{t\ne0:(0,t)\notin A,\ W_A(0,t)=1,\ (t,0)\in A\}.
\]
Both sets are sum-free: neither contains distinct \(s,t\) and \(s+t\).

Suppose instead \(s,t,d=s+t\in T_1\). Delete \((0,0)\) and add \((0,s),(0,t)\). Each added point's unique old witness included the deleted anchor. A new corner with both added points must use them as base and vertical arm, since their first coordinates agree. Its third point would be \((d,s)\) or \((d,t)\). The point \((d,s)\) is absent from \(A\), since \((s,s),(d,d)\in A\) would be its two arms with step \(t\). Likewise \((d,t)\) is absent using \((t,t),(d,d)\). Thus the exchange increases cardinality, a contradiction.

For \(T_2\), deleting the anchor again removes each added point's unique witness. The points \((d,0),(t,0)\in A\) exclude \((d,s)\), since it would be the vertical arm at \((d,0)\) with step \(s\). The horizontal arm there is \((t,0)\). Using \((d,0),(s,0)\) excludes \((d,t)\). This proves the second sum-free property. Permuting the three additive roles yields its analogues on columns and sum fibers.

If a square has two occupied points and both holes have exactly one witness, exchange its occupied pair for its hole pair. Each new point's sole witness with two old points was removed. Any corner with both new points must be in the same square, because any two distinct points of a square determine their shared role and the step in a binary group. The square now has only two occupied points. Thus the exchange preserves corner-freeness and cardinality. At an extremizer maximizing a secondary additive weight, the weight of the occupied pair is at least that of the hole pair in every such square.

These identities restrict one-witness holes by maximality. The sum-free property still allows half a palette, and gives no quantitative lower bound on the witnesses of most holes at the target densities. [Earlier witness stability](../noise_robust_exact/PairCompletion.md)

## A global witness identity

Write \(n=|G|\) and \(d_i(v)\) for the number of occupied points at coordinate \(v\) in role \(i\), for the first, second and sum roles. Then for every corner-free \(A\), including nonextremal ones,
\[
 \sum_{v\notin A}W_A(v)
   =2\sum_{i=1}^3\sum_{v\in G}\binom{d_i(v)}2.
\]
Any unordered pair of distinct occupied points sharing one role determines a unique binary square. They are its only occupied points. Conversely, every square with exactly two occupied points contributes one role pair, since its two distinct points agree on one and only one of the three roles. Its two holes each receive a witness.

If \(\delta=|A|/n^2\), Cauchy–Schwarz gives a lower bound \(3(\delta^2 n^3-\delta n^2)\) on the sum of witness counts. A single hole with role degrees \(d_1,d_2,d_3\) receives at most \((d_1+d_2+d_3)/2\) witnesses. For each nonzero step a witness needs two occupied points on its three different role lines through the hole. Each occupied point on the lines determines the step and can participate only once. This gives a substantial strongly witnessed part under degree bounds, but no bound forcing almost every hole to have a large witness degree. In particular the exchange argument for one witness does not supply the quantitative premise of the earlier thinning stability for most holes.
