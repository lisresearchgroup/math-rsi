# Exact large affine fibers force rank decay

Let \(G=\mathbb F_p^d\), \(n=p^d\), and let \(A\subseteq G^2\) be corner-free. Put \(C=\{s:X_s\ne\varnothing\}\) and \(X_s=\{x:(x,s-x)\in A\}\). Suppose each occupied \(X_s\) is a coset of a subspace \(H_s\) of codimension at most \(t\). The subspaces may vary with the color. Then
\[
 |A|\le n\,\#\{(j_1,\dots,j_d)\in\{0,\dots,p-1\}^d:
                  j_1+\cdots+j_d\le t(p-1)\}.
\]

For a fixed \(x\), let \(C_x=\{s:x\in X_s\}\). If \(s,u\in C_x\), \(s\ne u\), and \(s-u\in H_s\), then \(x+s-u\in X_s\). The base \((x,u-x)\) and the two arms of step \(s-u\) are all in \(A\). Thus
\[
 (s+H_s)\cap C_x=\{s\}\qquad(s\in C_x).
\]
For each \(s\), choose linear forms \(\ell_{s,1},\dots,\ell_{s,c_s}\) with common kernel \(H_s\) and \(c_s\le t\). The polynomial
\[
 P_s(u)=\prod_{j=1}^{c_s}\left(1-\ell_{s,j}(u-s)^{p-1}\right)
\]
evaluates to the indicator of \(s+H_s\). On \(C_x\) the functions \(P_s\), for \(s\in C_x\), are the coordinate basis. Regarded as functions on \(G\), they reduce using \(u_i^p=u_i\) to a space of polynomials of individual degrees at most \(p-1\) and total degree at most \(t(p-1)\). Counting the monomials bounds \(|C_x|\) by the displayed cardinality. Sum over \(x\).

For \(t\le d/4\), the ratio of the monomial count to \(p^d\) is at most \(\exp(-d/8)\). Indeed it is the probability that \(d\) independent uniform variables in \(\{0,1/(p-1),\ldots,1\}\), each of mean \(1/2\), sum to at most \(d/4\). The usual bounded-variable exponential moment proof gives the stated Hoeffding bound, uniformly in \(p\).

For arbitrary exact affine fibers and density \(\delta>0\), keep just the colors with \(|X_s|\ge\delta n/2\). The discarded contribution is at most \(\delta n^2/2\), and each retained fiber has codimension at most \(\log_p(2/\delta)\). Writing \(a=\log(1/\delta)\), if \(d\ge 4(a+\log2)/\log p\), the retained density satisfies \(\delta/2\le\exp(-d/8)\). In the other case \(a+\log2> d\log p/4\). In particular \(d\le8(a+\log2)\) in either case. Thus in every fixed characteristic, adaptive exact affine fibers are excluded at large rank relative to deficit without any synchronization of their defining spaces.

The same reasoning works when each nonempty fiber contains a full affine coset of size at least \(|X_s|/R\), by keeping one such coset. The selected subset has deficit at most \(a+\log R\), so \(d\le8(a+\log R+\log 2)\). In particular a cover of each fiber by at most \(R\) affine cosets contained in that fiber supplies such a piece. For a subset merely dense in its affine hull there is no such implication. The proof needs the actual second input at \(x+s-u\), and a missing point creates an off-diagonal entry in the proposed polynomial matrix. No selection of large full affine pieces in an arbitrary corner-free input is established.

## Pointwise polynomial support certificates

A more general sufficient condition replaces full affine pieces by finite-field polynomial support. For each \(s\), let \(B_s\subseteq X_s\) consist of the \(x\) admitting a polynomial \(f_{s,x}\) of total degree at most \(D\) that vanishes on \(G\setminus X_s\) and is nonzero at \(x\). Then
\[
 \sum_s |B_s|\le n\,\#\{j\in\{0,\ldots,p-1\}^d:\ \sum_i j_i\le D\}.
\]
For fixed \(x\), on the colors \(s\) with \(x\in B_s\) use \(u\mapsto f_{s,x}(x+s-u)\). Its diagonal entry is nonzero. For \(u\ne s\) with \(x\in B_u\), the corner-free condition forces \(x+s-u\notin X_s\), so the off-diagonal entry vanishes. The previous dimension bound applies. An affine piece of codimension \(t\) supplies a witness of degree \(t(p-1)\). Dimension counting alone for an arbitrary fiber only guarantees a witness at cutoffs where the low-degree function space is larger than the complement, which is above the useful cutoff for sparse fibers.

## Uniform finite abelian bound for exact subgroup-coset fibers

The same class is closed under translated slices by any subgroup. Indeed, on a slice \((a+H)\times(b+H)\), each sum-color \(s\) requires the first coordinate to lie in \(X_s\cap(a+H)\). A nonempty intersection of two subgroup cosets is a coset of the intersection subgroup. The second coordinate then lies in \(b+H\) automatically for \(s\in a+b+H\).

In the elementary abelian case the preceding estimate also controls large primes. If a fiber is the whole group, every point of a different color would make a corner with its two arms in the full color. Thus \(A\) is a single full color, of density \(1/n\). Otherwise all fibers have size at most \(n/p\), so \(\delta\le1/p\) whenever \(n>1\). Consequently
\[
 \log n=d\log p\le8(a+\log2)a\le16a^2
\]
for \(a=\log(1/\delta)\ge\log2\).

For a cyclic group of size \(n>1\), the row-isolation argument still gives \((s+H_s)\cap C_x=\{s\}\). Retain colors of fiber size at least \(\delta n/2\); the resulting density is at least \(\delta/2\) and each retained index \(b_s=[G:H_s]\) is at most \(2/\delta\). A cyclic group has exactly one subgroup for each admissible index \(b\). For each fixed row \(x\) and each such \(b\), its colors of index \(b\) are in distinct subgroup cosets, and hence number at most \(b\). Summing over indices gives \(|C_x|\le (2/\delta)^2\) for the retained set. Therefore \(\delta n/2\le4/\delta^2\), or \(n\le8\delta^{-3}\). The general constant gap \(\delta\le2/3\) for \(n>1\) absorbs \(\log8\) into a constant multiple of \(a\).

Use both subgroup families in the invariant-factor decomposition. Write \(G\cong\prod_{i=1}^r\mathbb Z/m_i\) with \(2\le m_1\mid\cdots\mid m_r=M\). The cyclic subgroup of order \(M\) has a compatible slice of density at least \(\delta\), so \(\log M\le3a+\log8\). For a prime \(p\mid m_1\), the elementary abelian subgroup of rank \(r\) also has a compatible slice of density at least \(\delta\). The rank estimate before conversion to group size gives \(r\le8(a+\log2)\). The slices can be chosen separately because their conclusions bound two parameters of the original group. Therefore
\[
 \log|G|\le r\log M\le 8(a+\log2)(3a+\log8)\le K a^2
\]
for an absolute \(K\), since \(a\ge\log(3/2)\) when \(|G|>1\). This gives a density bound with exponent \(1/2\) for the exact subgroup-coset-fiber class over every finite abelian group.

For an arbitrary \(A\), it would suffice to select a subgroup coset inside each retained sum fiber while keeping total size at least \(|A|/R\), with \(\log R=O((1+a)^{300})\). One may discard some fibers, and no separate per-fiber retention bound is required. The selected subset has \(\log|G|\le K(a+\log R)^2\), which gives the requested threshold after the constant-gap calculation. For cyclic prime groups this selection cannot simplify the unresolved theorem: a proper nonempty fiber admits only singleton subgroup-coset pieces, and selecting so few points within the stated loss already demands the correct scale of group size. For general groups no comparable aggregate selection has been established. [Independent review](../../reviews/affine_review.md)
