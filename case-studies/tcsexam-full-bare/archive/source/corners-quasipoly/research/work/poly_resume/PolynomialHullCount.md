# Corner counts for joint polynomial cells with arbitrary role masks

Let \(G=\mathbb F_p^r\) for a prime \(p\), and let \(S\subseteq G^2\) consist of all points satisfying
\[
 x\in X,\qquad y\in Y,\qquad x+y\in Z,\qquad P_j(x,y)=b_j\quad(j=1,\ldots,m),
\]
where the role masks are arbitrary and \(D=\sum_j\deg P_j\).

Write \(\sigma=|S|/|G|^2>0\) and \(k=\max\{1,8D,\lceil 200\log(8/\sigma)\rceil\}\). If \(k\le r\), its ordered nonzero-step corner count normalized by \(|G|^3\) is at least \(\sigma/(4p^k)\). The bound allows using only a subset of eligible bases of density \(\sigma\), with the given hull and constraints on the arms.

## Rank estimate in a subspace

In dimension \(k\) with \(k\ge8D\), for a base \((x,y)\) put \(w=(x-z,y-z)=(-y,-x)\), where \(z=x+y\). In the four-mode tensor with inputs \((x',y',z',w)\) impose \(w=(x'-z',y'-z')\). Write \(w=(u,v)\). Impose \(P_j(x',-u)=b_j\) and \(P_j(-v,y')=b_j\) and restrict the first three domains to \(X,Y,Z\). The equalities force \((x',y',z')=(x+d,y+d,z+d)\) for one shared \(d\). The mask and polynomial conditions state exactly that \((x',-u),(-v,y')\) are arms in \(S\). The designated term at \(d=0\) occurs.

Restrict labels to bases with no nonzero step. Each label then has a unique support term. The weighted slice lower bound from [FullSupportRank.md](../resume_root/FullSupportRank.md) applies. Assign distinct vertex weights with distinct triple sums, and give each label the negative of its designated triple sum. All support has zero total weight, and annihilator pivots at a common designated term isolate it. A missing vertex pivot spoils at most \(p^k\) designated terms because the distinguished triples are additive. A missing label pivot spoils one. Thus the number of these bases is at most \(p^k(r_X+r_Y+r_Z)+r_W\), with \(r_i\) the number of slices in each mode.

The equality conditions have tensor polynomial degree at most \(2k(p-1)\). Factors \(1-(P_j-b_j)^{p-1}\) after the linear substitutions cost at most \(2D(p-1)\) additional degree. The total degree is at most \((9/4)k(p-1)\). Reduce all variable exponents to at most \(p-1\). The four blocks have \(k,k,k,2k\) coordinates, so every monomial has some block degree at most \((9/20)(p-1)\) times its number of coordinates. Group by a monomial of that block. For \(b\) coordinates the number of these monomials is at most \(p^b e^{-b/200}\) by Hoeffding applied to uniform exponents. Thus there are at most \(4p^{2k}e^{-k/200}\) bases with no nonzero step.

## Subgroup averaging and cut comparison

Fix any linear \(k\)-space \(H\) and restrict to translated \(H^2\) slices. The role masks restrict to role masks and affine substitution does not increase the degrees. Summing the rank bound makes the count of bases with no nonzero step in \(H\) at most \(4|G|^2e^{-k/200}\le |S|/2\), or half the prescribed base mass if that determines \(\sigma\). Averaging uniformly over \(H\), each fixed nonzero step appears with probability \((p^k-1)/(p^r-1)\). At least \(\tfrac12 |S|(p^r-1)/(p^k-1)\) nonzero-step corners follow.

For a proxy \(q:G^2\to[0,1]\) with \(q\ge w1_S\), place it on the three pairs by the additive correspondence. Its triangle density is at least \(w^3\sigma/(4p^k)\). If \(A\) is corner-free of density \(\delta\), telescope by conditioning each pair difference on its opposite vertex to get
\[
 \sum_{i=1}^3\|q_i-(1_A)_i\|_{\square}
 \ge \frac{w^3\sigma}{4p^k}-\delta p^{-r}.
\]
This extends the [full-hull proxy test](../noise_robust_exact/ConditionalCutStability.md) to arbitrary role masks intersected with joint polynomial cells, also in compatible slices. Acquiring a proxy with enough dominated mass and the stated cut accuracy remains open.

## When there are no role masks

For each \((x,y)\in S\), restrict the two shifted-arm systems to a \(k\)-space of shifts with \(k=2D+1\le r\). Their common zero indicator has degree less than \(k(p-1)\). Its sum over the shift space vanishes in \(\mathbb F_p\), since every monomial has at least one variable of exponent below \(p-1\) and summing that variable gives zero. Zero shift belongs to the common zero set, so another shift exists. Averaging the \(k\)-spaces gives at least \((p^r-1)/(p^k-1)\ge p^{r-k}\) nonzero shifts per base. This gives normalized count at least \(\sigma p^{-k}\).

## A parallel proxy criterion from matrix rank

Let \(S\) be the intersection of the three role masks with a Boolean matrix condition \(B(x,y)=1\), where \(B\) has rank \(R_0\ge1\) over \(\mathbb F_p\). Let \(\sigma\) be the occupied density as above. With \(k=\lceil50\log(8R_0^2/\sigma)\rceil\le r\), the same corner bound \(\sigma/(4p^k)\) holds.

In each translated \(k\)-space, rank of the submatrix of \(B\) cannot increase. Multiply the additive four-mode tensor by \(B(x',-u)B(-v,y')\) to require the arms in this extra mask. A rank decomposition for each factor expresses their product as a sum of at most \(R_0^2\) products of single-mode functions. Each product preserves the existing slice cost bound. The same unique-label lower bound then gives at most \(4R_0^2p^{2k}e^{-k/50}\) bases with no step. This is the [rank argument for exact supports](../resume_root/FullSupportRank.md) used on the isolated bases in each slice; the preceding averaging and cut comparison complete the positive proxy criterion. It accepts smoothing in cut distance while retaining exact submatrix rank only for the prospective proxy.
