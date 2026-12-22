# Review of linear translation invariance

The three-mode rank bound, orbit deletion, random subspace averaging, and rounding in [LinearInvariance.md](../work/poly_resume/LinearInvariance.md) check out. The cut comparison requires \(q\in[0,1]\) for the two remaining factors to be admissible cut tests. The ambient-independent exponent in equation (2) improves from \(\ell/72\) to \(\ell/54\).

## Rank and exact invariance

Write \(Q=G^2/L\) and \(r=\dim Q=2d-\ell\). If both \((h,0)\) and \((0,h)\) belong to \(L\) for \(h\ne0\), any occupied point is a corner base. Thus the map \(h\mapsto ([(h,0)],[(0,h)])\) is injective, its image \(D\) has dimension \(d\), and \(2r\ge d\). A triple of occupied quotient cosets lifts at any representative of the first coset to a corner exactly when its two differences lie in \(D\). The step is zero precisely for a diagonal triple. This gives the diagonal indicator tensor on the quotient support.

The product over \(2r-d\) defining linear equations detects membership in \(D\) and has total degree at most \((2r-d)(p-1)\). Reduction in each coordinate by \(X^p=X\) cannot increase this degree. Assign each reduced monomial to one block of degree at most \((2r-d)(p-1)/3\) and group by its monomial in that block. This gives at most three times the stated monomial count in slices.

For the diagonal lower bound, suppose the three modes contribute \(k_1,k_2,k_3\) slices on a diagonal tensor with \(N\) nonzero entries. If \(k_1\ge N\) the bound is immediate. Otherwise contract against a vector orthogonal to the \(k_1\) first-mode slice functions. The orthogonal subspace has dimension at least \(N-k_1\). The sum of a reduced row-echelon basis has at least \(N-k_1\) nonzero pivot coordinates. The contracted diagonal matrix has rank at least \(N-k_1\), while the remaining slices give a sum of at most \(k_2+k_3\) rank-one matrices. This proves \(N\le k_1+k_2+k_3\) over the same field, including small characteristic.

For independent uniform exponents in \(\{0,\ldots,p-1\}\), the cutoff is \(\ell(p-1)/6\) below the mean. The Hoeffding tail is \(\exp(-2(\ell(p-1)/6)^2/(r(p-1)^2))=\exp(-\ell^2/(18r))\). Multiplying by \(p^r\) gives the count. Density is preserved by the quotient. For \(W=\pi_1(L)+\pi_2(L)\), the translated \(W^2\) slices are invariant under \(L\) and their quotient rank is \(2\dim W-\ell\le3\ell\), since each projection has dimension at most \(\ell\). Applying equation (1) to the slices gives \(\delta\le3\exp(-\ell/54)\). Empty slices and the case \(\ell=0\) in this last bound are immediate.

## Orbit count and averaging

For any \(t\)-space \(T\le L\), translation by \(T\) acts freely on both points and ordered nonzero-step corners in each translated \(W_T^2\) slice. Choose a vertex orbit for deletion for each original corner orbit. The union uses at most \(|T|\) points per corner orbit, meets every corner of the original set, and leaves an invariant corner-free subset. Its density in each slice is at most \(3e^{-t/72}\). Hence at least \(\sigma n^2/2\) original ordered corners have nonzero step in \(W_T\) when \(t=\lceil72\log(6/\sigma)\rceil\).

In the small-projection case, the kernel of \(\pi_1+a\pi_2\) projects isomorphically onto its other coordinate image, including when \(a=0\) or the chosen projection is \(\pi_2\). Its dimension is at least \(\ell/2\ge t\). The resulting \(W_T\) is a uniform \(t\)-space in \(H\). The inclusion probability of a fixed nonzero step is \((p^t-1)/(|H|-1)\le2p^t/|H|\). Averaging proves the stronger normalized count \(\sigma/(4p^t)\) in this case.

Otherwise, write \(H_*=\pi_1(L)+\pi_2(L)\) of dimension \(h\). The map \((u,v)\mapsto\pi_1(u)+\pi_2(v)\) on \(L^2\) has fibers of size \(p^{2\ell-h}\) over \(H_*\). For an independent representing pair, its inclusion probability is
\[
 \frac{(p^t-1)(p^t-p)}{(p^\ell-1)(p^\ell-p)}\le4p^{2(t-\ell)}.
\]
Here \(\ell\ge2t\), and for \(t=1\) the probability is zero. The nonzero dependent representations are uniquely parametrized by \((u,au)\) with \(u\ne0\), or \((0,v)\) with \(v\ne0\). Each direction's projection fiber has at most \(p^{\ell-m_a}\) elements, each included with probability at most \(2p^{t-\ell}\). The union bound in the source follows. Every reference group has dimension at least \(\ell/2\). If \(M(H)\) denotes the nonzero-step count on \(H\) normalized by \(n^2|H|\), then
\[
 \sigma/2\le (4p^{2t}+2(p+1)p^t)\max_H M(H)\le 8p^{2t}\max_H M(H).
\]
This yields the stated \(\sigma/(16p^{2t})\).

For the cut claim, on two coordinate cosets and their sum coset set \(z=x+y+h\). The corner product becomes \(q(x,y)q(z-y,y)q(x,z-x)\). For \(q:G^2\to[0,1]\), telescope the three factors and condition on the complementary variable. The other two factors are a row test times a column test with values in \([0,1]\), so each error is bounded by the pair cut norm. The proxy triangle density is at least \(w^3\sigma/(16p^{2t})\) after averaging the slices. The exact corner-free density equals \(\delta_A/|H|\le p^{-\ell/2}\). The stated dimension gate bounds the latter by \(w^3\sigma/(32p^{2t})\).

## Rounding and directional threshold

The completion of cosets of occupancy strictly above \(2/3\) works for every subgroup \(L\le G^2\) of every finite abelian group. Translate any prospective nonzero corner in the completion by the same uniform element of \(L\). Each point misses \(A\) with probability less than \(1/3\), so some common translate lies in \(A\). This also handles coincidence of cosets. In a coset of occupancy \(q\le2/3\), the occupied mass is at most \(3q(1-q)\), which is three times the conditional squared residual. This proves the density lower bound for the completion. Conditional averaging by \(L\) retains exactly the characters trivial on \(L\), which gives the claimed Parseval identity.

For independent \(v_j\) spanning \(L\), a uniform shift in \(L\) is a sum of independent uniform scalar multiples of the \(v_j\). The triangle inequality bounds its mean translation difference by \(2\sum_j\beta(v_j)\). The same mean equals \(2e_L\), since two independent uniform points in a common coset disagree with probability \(2q(1-q)\). With \(t=\lceil72\log(6/\delta)\rceil\), \(t\) directions under the strict threshold give \(e_L<\delta/6\), whereas the exact bound on the completed set gives \(\delta-3e_L\le\delta/2\). If \(t>2d\), no independent \(t\)-tuple exists. For \(p=2\) the coefficient average is half the difference at the nonzero shift, giving the stated \(L^1\) threshold \(\delta/(3t)\). The improved exponent allows \(t=\lceil54\log(6/\delta)\rceil\) here and in the orbit count.

## Single-shift estimate in cyclic subgroups

Let \(A\subseteq G^2\) be corner-free of density \(\delta>0\) in a finite abelian group, and let \(g\in G\) have order \(M\). Set \(b(v)=\tfrac12\|1_A(\cdot+v)-1_A\|_1\). For each \(v\in\{(g,g),(g,-2g),(-2g,g)\}\), each integer \(8\le m\le M\), and an absolute \(c>0\),
\[
 \delta\le3e\exp\bigl(-c(\log m)^{1/12}\bigr)+\frac{4m}{3}b(v).
 \tag{5}
\]
In particular there are absolute constants \(C,C'>0\) such that when \(M\ge\exp(C(1+\log(1/\delta))^{12})\), each shift has boundary at least \(\exp(-C'(1+\log(1/\delta))^{12})\). The estimate uses the trial's [odd cyclic progression bound](../work/next_cyclic/LocalRoth.md).

First take \(v=(g,g)\). On each translated \(\langle g\rangle^2\) slice parametrize \(x=x_0+(s+t)g\), \(y=y_0+tg\) with \(s,t\in\mathbb Z/M\mathbb Z\). Write \(F(s,t)\) for the indicator. The shift \(v\) increments \(t\). In the window \(I_k=\{k,\ldots,k+m-1\}\), set \(q_s(k)=m^{-1}\sum_{t\in I_k}F(s,t)\) and \(B_k=\{s:q_s(k)>3/4\}\). Put \(u=\lfloor m/8\rfloor\). On any arc of \(u\) consecutive transverse positions, \(B_k\) is free of nontrivial three-term progressions in its integer labels. Indeed a progression \(s-d,s,s+d\) would have \(0<|d|<u\). There are at least \(m-|d|\) distinct residues \(t\) with \(t,t+d\in I_k\), using the integer representatives of the window. Each of \(F(s,t),F(s+d,t),F(s-d,t+d)\) vanishes on fewer than \(m/4\) of these choices. Since \(m-|d|>3m/4\), some \(t\) makes all three equal one. The points form a corner of nonzero step \(dg\).

Embed the arc labels in the odd cyclic group of order \(2u+1\). Every modular progression of the arc labels is an integer one since \(|a+c-2b|\le2u-2<2u+1\). The odd cyclic bound gives density at most \(3e\exp(-c(\log m)^{1/12})\) on each arc, using \((2u+1)/u\le3\) to compare densities and decreasing \(c\) by an absolute factor. Averaging the arcs gives the same bound on the density of \(B_k\).

Average over windows, transverse positions, and equally sized slices. The mean of \(q_s(k)\) is \(\delta\). For independent uniform \(i,j\in\{0,\ldots,m-1\}\), the variance identity and telescoping single shifts give
\[
 \mathbb E q_s(k)(1-q_s(k))
 =\tfrac12\mathbb E_{s,k,i,j}|F(s,k+i)-F(s,k+j)|
 \le \mathbb E_{i,j}|i-j|\,b(v)\le(m/3)b(v),
\]
where the expectation on the right of the equality also averages the slices. Outside \(B_k\), \(q_s(k)\le4q_s(k)(1-q_s(k))\), while inside it \(q_s(k)\le1\). This proves (5). Choosing \(m=\lceil\exp(C_0(1+\log(1/\delta))^{12})\rceil\) for a sufficiently large absolute \(C_0\) makes the exponential term at most \(\delta/2\), giving \(b(v)\ge3\delta/(8m)\).

The bijection \((x,y)\mapsto(x,-x-y)\) sends a corner to a corner, with the image of the old \(y\)-arm as the new base. It sends \((g,g)\) to \((g,-2g)\). Exchanging coordinates gives the third shift. The bijections preserve density and the respective shift boundary.

The cyclic estimate uses these three slopes. An arbitrary cyclic translation graph and the arbitrary-input density bound remain open.
