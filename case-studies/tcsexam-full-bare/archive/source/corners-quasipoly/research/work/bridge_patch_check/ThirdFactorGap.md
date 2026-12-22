# Repair from a gap of the normalized third factor

Write \(R_W(x,y)=W(x+y)/n\) for the additive law with \(X\) uniform and \(Z\sim W\), where \(W\) is a probability law on a finite abelian group of order \(n\). Suppose \(S/R_W=e^{h(x)+k(y)}\) on the support of \(R_W\), with finite scores \(h,k\). Thus \(W\) is a normalized third factor of \(S\), and it need not be the actual third marginal. Let \(d=1-\max_{\chi\ne1}|\widehat W(\chi)|>0\), and suppose both first and second marginal densities of \(S\) relative to uniform are at most \(1+\epsilon\). For \(0<\eta\le1\), assume \(\epsilon\le10^{-7}d\eta^2\). After a gauge shift preserving \(h+k\), the two excluded role sets for the cut \(T=\{|h|,|k|\le a\}\), for \(0<a\le1\), have combined uniform probability at most \(\eta/a\). Thus \(S(T^c)\) and the corresponding probability under any law sharing both marginals are at most \((1+\epsilon)\eta/a\). On the cut,
\[
 e^{-2a}\le S/R_W\le e^{2a}.
\]
Writing \(R_S(x,y)=S_Z(x+y)/n\), one also gets, for \(\eta/a<1\),
\[
 S/R_S\le \frac{e^{4a}}{1-\eta/a}
\]
on \(T\). The proof allows \(W\) to have zeros. A singleton group is immediate.

## Sign-preserving bounded scores

Shift \(h,k\) by opposite constants so their uniform medians both equal \(m\). Put \(q=1/100\) and let \(L\) be the larger of the two least uniform absolute quantiles of \(|h-m|\), \(|k-m|\) capturing mass \(1-q\). In the event \(E\) where both deviations are at most \(L\), one has \(R_W(E)\ge1-2q\) and \(S(E)\ge1-2(1+\epsilon)q\), by the first two marginal caps. Since \(e^{2m-2L}\le S/R_W\le e^{2m+2L}\) on \(E\), the two displayed probability bounds give \(|m|\le L+1\).

Let \(B=4(L+1)\), and let \(h_0,k_0\) be the clips of \(h,k\) to \([-B,B]\). Their medians are still \(m\). A common symmetric clip is odd, nondecreasing and 1-Lipschitz. By applying it to \(h\) and \(-k\), its clipped sum \(w=h_0+k_0\) has the sign of \(h+k\) unless zero, and \(|w|\le|h+k|\). With \(\psi(t)=t^2/(1+t)\) for \(t\ge0\), this gives
\[
 \mathbb E_{R_W}\psi(|w|)\le
 \mathbb E_{R_W}(S/R_W-1)w\le4\epsilon B .
\tag{1}
\]
The lower bound uses \(1-e^{-|h+k|}\ge |h+k|/(1+|h+k|)\). For the upper bound each role density differs from uniform in \(L^1\) by at most \(2\epsilon\). No third score is clipped because the chosen reference already contains the actual third factor.

## Spectral estimate and quantitative trim

Set \(\Psi(t)=\int_0^1(1-\cos(st))/s^2\,ds\), with bounds \(\psi(|t|)/4\le \Psi(t)\le5\psi(|t|)\) as in [OrliczRepair.md](../localize_near_coset/OrliczRepair.md). Under \(R_W\), the cross term on centered role functions has modulus at most \(1-d\) times their \(L^2\) norms, since convolution in Fourier sends a character to a scalar multiple of its inverse. Therefore for unit phases \(f(X),g(Y)\) the mean square difference is at least \(d(\mathrm{Var}(f)+\mathrm{Var}(g))\). Apply this to \(e^{is h_0(X)}\) and \(e^{-is k_0(Y)}\) and integrate in \(s\). With independent uniform copies \(h_0',k_0'\), this yields
\[
 \mathbb E_{R_W}\Psi(w)\ge
 \frac d2 (\mathbb E\Psi(h_0-h_0')+\mathbb E\Psi(k_0-k_0')).
\]
Each copy lies on the opposite median side with probability at least one half. Hence
\[
 \mathbb E_{R_W}\psi(|w|)\ge \frac d{80}A_\psi,\quad
 A_\psi=\mathbb E\psi(|h_0-m|)+\mathbb E\psi(|k_0-m|).
\tag{2}
\]

If \(L\ge1\), an upper quantile of a role attaining \(L\) gives \(A_\psi\ge q\psi(L)\ge qL/2\). Clipping preserves this lower bound since \(B-|m|\ge L\). In that case \(B\le16 A_\psi/q\), and (1) and (2) contradict \(\epsilon\le10^{-7}d\eta^2\) because \(64\cdot10^{-7}/q < 1/80\). Hence \(L<1\), so \(B<8\), \(\mathbb E_{R_W}\psi(|w|)\le32\epsilon\), and \(A_\psi\le2560\epsilon/d\). Also \(2m=w-(h_0-m)-(k_0-m)\). Convexity and \(\psi(3t)\le9\psi(t)\) give
\[
 \psi(|m|)\le\psi(|2m|)\le3(32\epsilon+A_\psi)\le7776\epsilon/d.
\]
The absolute clipped-score energy is at most \(2A_\psi+4\psi(|m|)\le36224\epsilon/d\), by \(\psi(2t)\le4\psi(t)\). Jensen bounds it below by \(2\psi((\mathbb E|h_0|+\mathbb E|k_0|)/2)\). The latter is at least \(\eta^2/3\) if the sum of the two \(L^1\) norms is at least \(\eta\). Our epsilon restriction excludes this. Since \(B\ge4>a\), Markov gives the stated combined uniform trim, and the near-unit ratio on the cut is immediate. Conditional on any \(z\) with \(W(z)>0\), both roles under \(R_W\) are uniform. It follows that \(S_Z(z)/W(z)\ge(1-\eta/a)e^{-2a}\), giving the same-third-law comparison.

This gives the factor-level premise of [MatchedCosetPatching.md](../bridge_root/MatchedCosetPatching.md) whenever the common \(W\) on the chosen sum coset has the gap and the conditional first two caps are sufficiently accurate. Eliminating the third-marginal score gives a tolerance linear in the gap. It still requires the defect to be smaller than the gap times the squared trimming scale. The [prior-amplification example](ThirdFactorAmplification.md) shows that concentration of \(W\) alone cannot guarantee that the chosen coset carries \(S\).
