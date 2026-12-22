# Linear tolerance fails for the actual Fourier gap

There are product laws \(S_k\) on elementary abelian binary groups for which the first two marginal densities are at most \(1+\epsilon_k\), and the actual sum law has Fourier gap \(d_k>0\), with
\[
 \epsilon_k/d_k\asymp1/\log(1/d_k).
\]
Let \(R_k\) use the actual sum law and choose its first coordinate uniformly and independently of the sum. There are absolute constants \(c,\gamma>0\) and events \(E_k\) with \(S_k(E_k)\ge c\) and \(S_k/R_k\ge1+\gamma\) everywhere on \(E_k\). Every cut giving an upper comparison below \(1+\gamma\) discards at least \(c\) of \(S_k\). In particular, a tolerance of the form \(c_0d\) times any fixed polynomial in the trimming and likelihood parameters fails, by fixing those parameters sufficiently small and letting \(k\) grow.

## A reference with a fixed likelihood discrepancy

Use the product laws in [BinaryGapObstruction.md](../bridge_root/BinaryGapObstruction.md) before their full-support perturbation. On \(H=\mathbb F_2^m\) write
\[
 P(v,w)=\frac{V(v+w)}{|H|}f(v)g(w),
\]
where \(f,g>0\), \(P_X\) is uniform, and the density of \(P_Y\) is at most \(1+e_m\) for \(e_m=O(m^{-1/2})\). The probability \(V\) puts half its mass at zero and the rest uniformly on the standard basis vectors. Put \(T=P_Z\) and \(R_P(v,w)=T(v+w)/|H|\). The reference provides an event \(E_*\) with \(P(E_*)\ge c_*\) and \(P/R_P\ge1+2\gamma_*\), for fixed \(c_*,\gamma_*>0\) and all large \(m\). The event uses only basis-vector colors. On these colors \(V/T\le C_*\) for an absolute \(C_*\), since their total \(T\)-mass is bounded below and they have equal \(T\)-mass.

## Directions and a local ball

Let \(K=\mathbb F_2^k\), \(n=|K|=2^k\), \(M=16k\) and \(L=\lfloor k/1000\rfloor\). For all sufficiently large \(k\) choose \(g_1,\ldots,g_M\in K\) so that uniform sampling from the list has Fourier gap at least \(1/2\) and no nonempty sublist of size at most \(2L+2\) sums to zero. For independent uniform generators, the probability that a fixed nontrivial character has mean of modulus above \(1/2\) is at most \(2e^{-M/8}\) by Hoeffding, so the union over characters tends to zero. The chance of a short relation is at most \(2^{-k}\sum_{j=1}^{2L+2}\binom Mj=o(1)\). Indeed for large \(k\), \(2L+2\le k/400\) and \(\sum_{j=1}^{2L+2}\binom Mj\le k(6400e)^{k/400}\), by \(\binom Mj\le(eM/j)^j\) and monotonicity of the latter bound for \(j\le M\).

Let \(B_j\) be the sums of \(j\) distinct generators for \(0\le j\le L\), and put \(B=\bigcup_{j=0}^L B_j\). Uniqueness gives \(|B_j|=\binom Mj=:c_j\). Each vertex of \(B_j\) for \(j<L\) has \(M-j\) directions to \(B_{j+1}\), and each vertex of \(B_{j+1}\) receives \(j+1\) such directed edges. There are
\[
 a_j=c_j(M-j)=c_{j+1}(j+1)
\]
directed edges from \(B_j\) to \(B_{j+1}\), with \(a_j/M=\binom{M-1}{j}\) of each color. Also \(q:=|B|/n=o(1)\).

## The product law and its outer caps

Set \(b=2^{-2k}/L^2\) and choose \(m\) so large that \(e_m\le b/L\). Define a desired forward measure \(\mu\) on \(K^2\) by giving each edge \(B_j\to B_{j+1}\) weight \(b/(La_j)\). Its total mass is \(b\). At any vertex of an interior layer \(B_j\), both marginals equal \(b/(Lc_j)\). The outgoing surplus is \(b/L\) at the origin and the incoming surplus sums to \(b/L\) on \(B_L\). Thus
\[
 \sum_{\xi\in K}\max\{\mu_X(\xi),\mu_Y(\xi)\}=b+b/L.
\]
Write \(u(\xi)=1-n\max\{\mu_X(\xi),\mu_Y(\xi)\}\). It is constant on each layer, equals one outside \(B\), and belongs to \([1-bn,1]\).

For a large parameter \(A>0\), define \(h=h_j\) on \(B_j\), with
\[
 h_L=0,\qquad h_j-h_{j+1}=A-\log a_j\quad(0\le j<L),
\]
and \(h=0\) outside \(B\). Write \(f_\xi=f\) and \(g_\xi=g\) outside \(B\), and \(f_\xi=g_\xi=1\) on \(B\).

On \(G=H\times K\), let the unnormalized third factor \(W\) assign weight \(V(a)\) to \((a,0)\) and weight \(\omega/(|H|M)\) to each \((a,g_i)\), where \(\omega=bnMe^{-A}/L\). Define an unnormalized product law \(Q\) on \(x=(v,\xi), y=(w,\zeta)\) by
\[
 Q(x,y)=\frac{W(x+y)}{|G|}
       \sqrt{u(\xi)u(\zeta)}\,e^{h(\xi)-h(\zeta)} f_\xi(v)g_\zeta(w).
\]
The main colors \((a,0)\) give mass \(u(\xi)/n\) to each diagonal auxiliary rectangle \(\xi=\zeta\). The conditional pair law there is \(P\) outside \(B\), and the Cayley law for \(V\) inside \(B\). The total main mass is \(1-b-b/L\).

On a forward edge \(\xi\in B_j,\ \zeta\in B_{j+1}\), summing over \(v,w\) gives
\[
 \frac{\omega}{nM}e^{A-\log a_j}\sqrt{u(\xi)u(\zeta)}
 =\mu(\xi,\zeta)\sqrt{u(\xi)u(\zeta)}.
\]
Conditional on the edge, \(v,w\) are independent uniform on \(H\). The actual forward mass \(b'\) belongs to \([(1-bn)b,b]\). Forward contributions to the two role densities are at most \(n\mu_X(\xi)\) and \(n\mu_Y(\zeta)\). The choice of \(u\) makes each forward contribution plus its main contribution at most one on the ball. Outside \(B\) the main density is at most \(1+e_m\).

Every off-color edge with unequal \(h\) is forward or backward. Any such edge meets \(B_j\) for \(j<L\), so its direction adds or removes a generator from the unique short representation. Take \(A\ge\max_j\log a_j\) so every backward or flat edge has \(e^{h(\xi)-h(\zeta)}\le1\). Let \(C\ge1\) bound all products \(f_\xi(v)g_\zeta(w)\). The residual off-color contribution to either role density is at most \(\omega C\), since \(W\) gives total weight \(\omega\) to off colors and each fixed color has uniform role marginals in the underlying Cayley measure. Take \(A\) large enough that \(\omega C\le b/L^2\).

For \(Z_0=Q(G^2)\) and \(S=Q/Z_0\), we have
\[
 1-b/L-b^2n\le Z_0\le1-b/L+b/L^2.
\]
In particular \(Z_0\ge1-2b/L\) for large \(k\). The two marginal densities of \(S\) are at most
\[
 \frac{1+e_m+b/L^2}{1-2b/L}\le1+6b/L.
\]
Outside \(B\), the main first marginal density of \(Q\) is exactly one, and the residual contribution is nonnegative. Thus the least valid common cap error \(\epsilon\) satisfies \(\epsilon\ge1/Z_0-1\ge b/(2L)\) for large \(k\).

## Actual Fourier gap and persistent likelihood discrepancy

The forward measure has sum law \(b' U_H\times\nu\), where \(\nu\) is uniform on the generators. The correction \(\sqrt{u(\xi)u(\zeta)}\) depends only on the layer, each color occurs equally often in every layer, and \(v+w\) is uniform on \(H\). The actual sum law has a mixture component of weight \(b'/Z_0\) with gap at least \(1/2\). Thus \(d\ge b'/(2Z_0)\ge b/4\) for large \(k\). Also \(d=O(b)\), since a nontrivial character of \(K\) lifted to \(G\) is one on all main colors and the total off mass is \(O(b)\). It follows that \(\log(1/d)=2k\log 2+O(\log k)\) and \(\epsilon/d\asymp1/L\asymp1/\log(1/d)\).

For a main color \((a,0)\), its \(S_Z\)-mass is
\[
 [(1-q)T(a)+q_uV(a)]/Z_0,\qquad
 q_u=\frac1n\sum_{\xi\in B}u(\xi)\le q.
\]
At \(\xi=\zeta\notin B\), the ratio to the actual Cayley comparator is
\[
 \frac{S((v,\xi),(w,\xi))}{R((v,\xi),(w,\xi))}
 =\frac{P(v,w)}{R_P(v,w)}
  \frac{T(v+w)}{(1-q)T(v+w)+q_uV(v+w)}.
\]
On the exterior lift of \(E_*\) this is at least \((1+2\gamma_*)/(1+C_*q)\), hence at least \(1+\gamma_*\) for large \(k\). The \(S\)-mass of the lift is \((1-q)P(E_*)/Z_0\ge c_*/2\) for large \(k\).

Adding an arbitrarily small uniform term to \(W\) makes the law strictly positive. At each fixed \(k,m,A\), finite continuity preserves the inequalities with slack. Taking the perturbation sufficiently small for each \(k\) preserves \(\epsilon/d=O(1/\log(1/d))\).

## Scope

The positive versions can be realized to arbitrary multiplicative accuracy by exact global indicator optimizers on binary uniform lifts using [IndicatorOptimum.md](../bridge_flat/IndicatorOptimum.md). For each base law, choose the tilt small enough that the fractional indicator input has arbitrarily flat input marginals, then choose a lift large enough to preserve the marginal, Fourier and likelihood inequalities. The exact uniform lift preserves the Fourier gap, and the approximation changes it by at most the \(L^1\) discrepancy in the sum law. This realization uses inputs that can contain corners.

The quantitative separation rules out fixed linear tolerance and tolerances \(d/(\log(1/d))^p\) for fixed \(p<1\), up to arbitrary fixed positive prefactors for the chosen trimming parameters. A tolerance of order \(d/\log(1/d)\) with a sufficiently small constant, or with a larger logarithmic loss, remains possible and could still be enough for threshold trees with a polynomial bound on \(\log(1/d)\). The construction leaves open repairs that use corner absence or additional control on the colors giving the actual gap. The third-factor gap is a different premise. Here the actual gap comes from \(O(b)\) mass of colors whose prior weight can be arbitrarily small.
