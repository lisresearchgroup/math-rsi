# Rank bounds for exposed and approximately pure product supports

Let \(G=\mathbb F_p^d\), \(n=|G|\), and \(\Omega=\{(x,y,z):x+y=z\}\), with uniform law \(U\). Identify a subset \(A\subset\Omega\) with a set in \(G^2\). A product law is a law on \(\Omega\) with density proportional to the product of three nonnegative one-coordinate functions. Let \(\mathcal S\) denote the closure of these laws. All logarithms below are natural.

## Weighted unique maxima in shift fibers

Fix three real functions \(a,b,c\) on \(G\), and write
\[
 h_0(x,y)=a(x)+b(y)+c(x+y).
\]
For a base \((x,y)\), set \(z=x+y\). Call it isolated in the direction set \(H\) if every nonzero \(v\in H\) satisfies
\[
 h_0(x+v,y)+h_0(x,y+v)<2h_0(x,y).
\]
If \(H\le G\) has dimension \(k\), the set of isolated bases has \(U\)-mass at most \(4e^{-k/50}\). The same bound applies with arbitrary masks for the three vertex roles if isolation is tested against shifts whose three shifted coordinates stay in the masks, and one counts only bases in the masks.

First take \(H=G\). For each isolated base in the masks introduce \(w=(x-z,y-z)\). These labels are all distinct because \(w=(-y,-x)\). Use the four-mode tensor from [FullSupportRank](../resume_root/FullSupportRank.md), with labels \(w\) only for the isolated bases. Every representation of a label differs from the designated \((x,y,z)\) by a common shift \(v\). Give the vertex modes weights \(a(x),b(y),2c(z)\) and the label \(w\) the negative of the designated total. The total weight of any tensor entry at that label is
\[
 a(x+v)+b(y+v)+2c(z+v)-a(x)-b(y)-2c(z)
 =h_0(x+v,y)+h_0(x,y+v)-2h_0(x,y).
\]
It is strictly negative for alternate representations, and zero for the designated one. Perturb the three vertex weights by sufficiently small amounts to make them injective in each mode and make all designated triple sums distinct. Such perturbations exist outside finitely many proper hyperplanes, and strict inequalities persist. Reset the fourth weights to the negative perturbed designated sums. Each mode now has distinct weights, and the tensor still has total weight at most zero everywhere on its support.

In the four-mode slice lower bound, use increasing weight order for the echelon pivots in the annihilator of each mode's slice factors. Each omitted vertex pivot kills at most \(n\) designated labels and each omitted fourth pivot kills one. If all pivots for a designated entry remain, evaluation on the four pivot vectors has no supported term of positive weight. Every term other than the designated one has positive total weight by injectivity and the pivot order. The evaluation is therefore nonzero. Thus the same lower bound on weighted slice cost as in FullSupportRank holds despite alternate representations. The original polynomial degree upper bound now gives at most \(4n^2e^{-d/50}\) designated labels.

For general \(H\), partition the bases into pairs of \(H\)-cosets. Translating each compatible triple of cosets to \(H\) transports the functions and masks. The argument in dimension \(k\) applies in each cell, and summing over the cells proves the claim.

## Exact support faces

Every \(S\in\mathcal S\) has support \(B\) of the form
\[
 B=\{(x,y,z)\in\Omega:a(x)+b(y)+c(z)=0\},
 \qquad a(x)+b(y)+c(z)\le0\ \text{on }\Omega.
\]
To prove this, approximate \(S\) by positive product densities \(f_j\), which is possible by making any zero factors positive before taking the limit. The functions \(\log f_j\) belong to the finite-dimensional space \(V\) of sums of three vertex functions. Their restrictions to \(B\) converge to \(\log(dS/dU)|_B\). Choose a linear right inverse of the restriction map from \(V\) onto its image in \(\mathbb R^B\), giving bounded functions \(v_j\in V\) with those same restrictions. Then \(\log f_j-v_j\) vanishes on \(B\) and tends to \(-\infty\) at every point outside \(B\). One sufficiently late term is the required exposing function. Conversely, any such zero set is a support in \(\mathcal S\), by normalizing the exponentials of successively larger multiples of the exposing function.

If \(B\) is corner-free, then every base in \(B\) is isolated for this exposing function. Both arms' scores are nonpositive, and the base score is zero. For each nonzero shift at least one arm falls outside \(B\), giving a strict inequality. Thus \(|B|\le4n^2e^{-d/50}\) for every corner-free support in the product closure.

This includes corner-free faces with holes in their arithmetic hulls. For instance, take three independent vectors \(u,v,w\) in \(\mathbb F_2^3\) and the three points \((0,0),(u,v),(w,v+w)\). Each coordinate projection of the three points is injective, so the set is corner-free. Its arithmetic hull adds exactly \((0,v)\). Give \(x=u\) score 1 and \(y=v\) score \(-1\), with all other in-mask scores zero. Give out-of-mask vertices in each role score \(-10\). The summed score is zero precisely on the three points and negative elsewhere. Cartesian powers keep the set corner-free and exposed, while their hull size relative to their set size is \((4/3)^m\) in the \(m\)-th power. Hölder's inequality for the weighted potential is attained by the uniform law on this support, since this law belongs to the closure.

## Quantitative holes for arbitrary product laws

Let \(A\) be any corner-free set, and let \(P\) be a probability law on \(A\). Put \(\alpha=D(P\|U)\). For every integer \(k\) with \(\lceil300(\alpha+1)\rceil\le k\le d\) and every \(S\in\mathcal S\),
\[
 D(P\|S)\ge \frac{1}{16p^{2k}}.
\]
More explicitly, if \(\|P-S\|_{\rm TV}\le1/4\), then \(S(A^c)\ge1/(16p^{2k})\).

For positive product densities \(f=dS/dU\), fix a \(k\)-dimensional subgroup \(H\) and take \(h_0=\log f\). Write \(B\) for the isolated bases. The event form of the entropy inequality gives
\[
 P(B)\log(1/U(B))\le \alpha+\log2.
\]
For \(U(B)>0\), this follows by grouping the entropy into the two events and bounding binary entropy by \(\log 2\). For \(U(B)=0\), \(B\) is empty. The rank estimate and the choice of \(k\) thus give \(P(B)\le1/4\).

For each base \(q\in A\setminus B\), pick one witnessing nonzero shift in \(H\). Its horizontal and vertical arms \(q_1,q_2\) satisfy \(S(q)\le\sqrt{S(q_1)S(q_2)}\). Assign the base to an arm that is outside \(A\), which exists by corner-freeness. For either fixed arm orientation a point has at most \(p^k-1\) preimages, since the arm and shift determine the base. Cauchy–Schwarz on the classes assigned to each orientation gives
\[
 S(A\setminus B)\le 2(p^k-1)\sqrt{S(A^c)}.
\]
In the closure, use positive product approximants \(S_j\). The isolated sets may depend on \(j\), but they all satisfy \(P(B_j)\le1/4\). Consequently \(S_j(A\setminus B_j)\ge3/4-\|P-S_j\|_{\rm TV}\). Passing to the limit gives the claimed hole bound for \(\|P-S\|_{\rm TV}\le1/4\). Because \(P(A)=1\), entropy decreases under projection to the indicator of \(A\), giving \(D(P\|S)\ge -\log S(A)\ge S(A^c)\). In the remaining case, Pinsker's inequality gives \(D(P\|S)>1/8\).

The same charging proof also gives a direct entropy bound on the product reference. If instead \(k=\lceil300(D(S\|U)+1)\rceil\le d\), apply the rank and binary entropy bound with \(P=S\) when controlling the isolated sets of the positive approximants. If \(S(A)\ge1/2\), their nonisolated \(A\)-mass has lower limit at least \(1/4\), and the displayed charging estimate gives \(S(A^c)\ge1/(64p^{2k})\). If \(S(A)<1/2\), the same bound holds immediately.

## Entropy with fixed marginals

The gap implies that the maximum entropy among laws with the three marginals of \(P\) exceeds the entropy of \(P\) by at least \((16p^{2k})^{-1}\), for the same \(k\). Let \(S_*\) be that maximum-entropy law. To see that \(S_*\in\mathcal S\), first prescribe the marginals of \(P_\varepsilon=(1-\varepsilon)P+\varepsilon U\). The maximum-entropy law for these marginals is positive everywhere. Otherwise a short segment toward the positive feasible law \(P_\varepsilon\) increases entropy by a term of order \(t\log(1/t)\) at the zero atoms and changes entropy by only \(O(t)\) on its positive atoms. The first-order equations on the linear space of variations with zero marginals imply that its log density belongs to \(V\). For each law \(Q\) with the marginals of \(P\), the comparison \((1-\varepsilon)Q+\varepsilon U\) is feasible for the perturbed constraints. Compactness and continuity then show that a limit of the positive product maximizers is a true maximizer for the original marginals.

The same segment argument shows that \(S_*\) is positive on the support of \(P\). On its own support its log density is the restriction of an element of \(V\), by the restriction-map argument used for exposed faces. Thus \(P\) and \(S_*\) give the same mean to that log density. This gives \(D(P\|S_*)=D(P\|U)-D(S_*\|U)\), proving the entropy gain. In fact \(S_*\) minimizes \(D(P\|S)\) over \(S\in\mathcal S\). If \(D(P\|S)<\infty\), its exposing function vanishes under \(P\) and therefore under \(S_*\) by equality of marginals. Hence \(S_*\) is supported in the support of \(S\). Comparing the logs using equality of marginals then gives \(D(P\|S)=D(P\|S_*)+D(S_*\|S)\).

## Consequence and remaining implication at the factor optimum

For the [weighted optimum](../WeightedLocality.md), let \(F=\mathbb E_U 1_A f^{1-\theta}\), \(M\) have density \(1_Af^{1-\theta}/F\), and \(\delta=U(A)>0\), \(L=\log(1/\delta)\). The entropy identity is
\[
 D(M\|S)=-\log F-\theta D(S\|U),\qquad D(M\|U)=-\log F+(1-\theta)D(S\|U).
\]
In particular \(D(M\|U)\le L/\theta\), because \(F\ge\delta\) and the first relative entropy is nonnegative. Therefore with \(k=\lceil300(L/\theta+1)\rceil\le d\),
\[
 -\log F-\theta D(S\|U)\ge(16p^{2k})^{-1}.
\]
This rules out a diffuse maximizer supported entirely on the corner-free set, including supports obtained only in the normalized closure. It also excludes approximate purity at the stated explicit scale. The remaining implication for this route is to find a law \(P\) on the corner-free set with controlled entropy against \(U\) and a product reference within the stated KL gap, or to turn this guaranteed outside mass into a profitable factor tilt. The identities at the maximum supply an upper bound of \(L\) for the KL term. The rank argument needs comparison at scale \(p^{-O(1+L/\theta)}\).

## Local checks

`lake env lean /research/work/resume_newbridge/ExposedWeight.lean` checks the score identity and strict maximizing property of an exposed corner-free support against `Task.Basic`. Both theorems report `[propext, Classical.choice, Quot.sound]`. The four-mode rank estimate and entropy argument above are mathematical proofs. A separate exhaustive check of the three-point example covered all 64 pairs and all nonzero shifts. Lean check (`ExposedWeight.lean`)
