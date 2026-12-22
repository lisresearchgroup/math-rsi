# A lower bound on holes in odd-characteristic arithmetic supports

Let \(V=\mathbb F_p^r\) for an odd prime \(p\), let \(n=|V|\), and let \(A\subseteq V^2\) have density \(\alpha>0\). Write \(X_A,Y_A,Z_A\) for the sets of first coordinates, second coordinates, and sums of points in \(A\). Its arithmetic hull is
\[
S_A=\{(u,v):u\in X_A,\ v\in Y_A,\ u+v\in Z_A\}.
\]
For a pair \(q=(u,v)\), put \(D(q)\) equal to the minimum of the sizes of the three fibers of \(A\) at \(u\), \(v\), and \(u+v\). Define \(k=\lceil18\log(6/\alpha)\rceil\). If \(A\) is corner-free and \(r\ge k\), then
\[
\sum_{q\in S_A\setminus A}D(q)
\ \ge\ \frac{\alpha n^2(n-1)}{4(p^k-1)},
\qquad
\frac{|S_A\setminus A|}{n^2}\ \ge\ \frac{\alpha}{6p^k}.
\tag{1}
\]
If \(r<k\), then \(\alpha<6e^{-r/18}\). In particular, if \(A\) lies in a full arithmetic support \(S=\{(x,y):x\in X,y\in Y,x+y\in Z\}\), the rightmost bound holds also for \(|S\setminus A|/n^2\). For corner-free \(A=S\), direct application of the cap bound below gives the stronger \(\alpha\le 3e^{-r/18}\), uniformly in the odd prime. Restriction to a pair of subgroup cosets preserves the full-support condition after translation, so the latter statement also applies by averaging over any subgroup isomorphic to \(\mathbb F_p^r\).

## Diagonal progressions force holes

Count ordered progressions with midpoint \((x,y)\) and step \((d,d)\), \(d\neq0\), all three points in \(A\). Denote their number by \(P(A)\). For each such progression, both points \(q_+=(x+d,y-d)\) and \(q_-=(x-d,y+d)\) are in \(S_A\). Their first and second coordinates occur at the endpoints of the progression and their sum is the sum at the midpoint. If both crossed points belong to \(A\), the earlier endpoint \((x-d,y-d)\) gives a corner of increment \(2d\). Doubling is injective in odd characteristic.

For fixed \(q_+=(u,v)\), the three original points are
\[
(u-2d,v),\qquad (u-d,v+d),\qquad (u,v+2d).
\]
As \(d\) varies, the first point injects into the second-coordinate fiber at \(v\), the last into the first-coordinate fiber at \(u\), and the middle into the sum fiber at \(u+v\). The same bound for \(q_-\) follows by replacing \(d\) by \(-d\). Each ordered progression is therefore counted at least once and each hole at most \(2D(q)\) times, giving
\[
P(A)\le 2\sum_{q\in S_A\setminus A}D(q).
\tag{2}
\]
The Lean proof of the crossed-point argument and its exact three-term-progression-free consequence when \(A=S_A\) is in DiagonalHoles.lean (`DiagonalHoles.lean`). A minimal-import checker used the identical supplied predicate definition and reported only the three standard axioms for both declarations. The counting argument in (2) also passed exhaustive enumeration of all \(178\) corner-free subsets of \(\mathbb F_3^2\), encompassing \(270\) ordered diagonal progressions. Minimal-import audit (`diagonal-holes-light.log`)

## Uniform cap bound and supersaturation

For \(C\subseteq \mathbb F_p^k\) with no nontrivial three-term progression, consider the function on \(C^3\) given by
\[
T(a,b,c)=\prod_{i=1}^k\bigl(1-(a_i+c_i-2b_i)^{p-1}\bigr).
\]
Its values form the diagonal tensor. In each polynomial monomial at least one of the three blocks has degree at most \(k(p-1)/3\). Distribute monomials to such blocks, then extract that block's monomial as one factor and group all terms with the same extracted monomial. This expresses \(T\) as a sum of at most \(3M\) slices, where \(M\) counts tuples of exponents in \(\{0,\dots,p-1\}^k\) with sum at most \(k(p-1)/3\).

For completeness, the diagonal tensor on \(m\) labels requires at least \(m\) slices. A sum of slices gives subspaces \(U_1,U_2,U_3\) in the three dual modes by annihilating the one-mode slice factors. Their total codimension is at most the number of slices and the tensor vanishes on \(U_1\times U_2\times U_3\). A vector \(u\in U_1\) with all its echelon pivot coordinates equal to one has at least \(\dim U_1\) nonzero coordinates. Evaluating the diagonal tensor at \(u\) in the first mode gives a bilinear form of rank at least \(\dim U_1\). Vanishing on \(U_2\times U_3\) bounds its rank by \(\operatorname{codim}U_2+\operatorname{codim}U_3\). Indeed, the rank of the associated linear map restricted to \(U_2\) is at most \(\operatorname{codim}U_3\), and extending its domain adds at most \(\operatorname{codim}U_2\) to its rank. The total codimension is therefore at least \(m\).

For a uniform exponent \(J\in\{0,\ldots,p-1\}\), put \(U=J/(p-1)\). The chord bound for the exponential on \([0,1]\), using \(\mathbb E U=1/2\), gives \(\mathbb E\exp(\lambda(1/2-U))\le\cosh(\lambda/2)\le\exp(\lambda^2/8)\). The second inequality follows from \((2j)!\ge 2^j j!\) in the series for the hyperbolic cosine. For \(k\) independent copies and \(\lambda=2/3\), exponential Markov yields \(M/p^k\le\exp(-k/18)\). Thus \(|C|\le 3p^k e^{-k/18}\). Removing one point per nontrivial progression from an arbitrary \(C\) shows it has at least \(|C|-3p^k e^{-k/18}\) ordered nontrivial progressions. This last bound allows negative right-hand sides for small sets.

Take \(C_t=\{x:(x,x+t)\in A\}\) and choose \(t\) uniformly in \(V\). Independently choose a uniform affine \(k\)-flat \(H\) in \(V\), assuming \(r\ge k\). Then \(\mathbb E_{t,H}|C_t\cap H|=\alpha p^k\). The mean number of ordered nontrivial progressions in \(C_t\cap H\) is at least \(\alpha p^k/2\) since \(3e^{-k/18}\le\alpha/2\). For a fixed nontrivial progression, the probability that its direction belongs to the linear subspace parallel to \(H\) is \((p^k-1)/(n-1)\), by symmetry among nonzero directions. Given this event the probability that its center belongs to the flat is \(p^k/n\). By linearity the same mean progression count equals
\[
\frac{P(A)}{n}\cdot\frac{p^k}{n}\cdot\frac{p^k-1}{n-1}.
\]
This proves \(P(A)\ge \alpha n^2(n-1)/(2(p^k-1))\). Apply (2), then \(D(q)\le n\) and \(n\ge3\), to obtain (1).

## Scope of the bound

For fixed odd \(p\), a corner-free set of density \(\alpha\) in sufficiently high dimension must miss an explicit polynomial-in-\(\alpha\) amount of any containing arithmetic support. The cap threshold for an exact full support depends on the dimension with an absolute constant. The proof for near-full supports does not supply a localization that makes an arbitrary corner-free set close to its hull at the threshold in (1). The crossed-point completion uses the nonzero step \(2d\), so it gives no corresponding estimate in characteristic two.

Equal fiber degrees alone permit a large deficit. For any nonempty three-term-progression-free \(T\subset V\), the difference lift \(A=\{(x,y):x-y\in T\}\) is corner-free. Every first-coordinate and second-coordinate fiber has size \(|T|\). Each sum fiber also has size \(|T|\), since a prescribed sum and a prescribed difference determine a unique pair. Its hull is all of \(V^2\). On a pair of cosets of a linear subspace \(H\), translation gives the difference lift of \(H\cap(T-(a-b))\), where \(a,b\) are the coset representatives. Every nonempty such slice therefore has full hull in \(H^2\) and relative density at most \(3e^{-\dim H/18}\). ProgressionLift.lean (`../ProgressionLift.lean`)
