# Improved one-sided repair from a Fourier gap

The conclusion of [OneSidedRepair.md](OneSidedRepair.md) holds under the improved tolerance \(\epsilon\le10^{-18}d^3\eta^2\) when \(d\) is the Fourier spectral gap. The proof replaces its scalar Jensen step by a convex spectral estimate. This improves the power of the gap, but it does not absorb arbitrary \(O(d)\) localization leakage.

Use the same clipped scores and notation as in that note, except set \(q=d/10^6\), \(K=10^6/d\). Put \(A_\psi=\mathbb E\psi(|h_0|)+\mathbb E\psi(|k_0|)\), where \(\psi(t)=t^2/(1+t)\) for \(t\ge0\). Define
\[
 \Psi(t)=\int_0^1\frac{1-\cos(st)}{s^2}\,ds.
\]
The bounds \(\frac14\psi(|t|)\le\Psi(t)\le5\psi(|t|)\) follow as follows. For \(|t|\le1\) use \(u^2/4\le1-\cos u\le u^2/2\) on \([-1,1]\). For \(|t|\ge1\), change variables \(u=s|t|\), and bound the resulting integral below by the part on \([0,1]\) and above by \(\int_0^1 1/2\,du+\int_1^\infty2/u^2\,du\).

Write \(u=h_0-\mathbb Eh_0\) and \(v=k_0-\mathbb Ek_0\). The conditional convolution bound on the two roles says for complex-valued unit functions \(f(X),g(Y)\),
\[
 \mathbb E_R|f-g|^2\ge d\bigl(\mathbb E|f-\mathbb Ef|^2+\mathbb E|g-\mathbb Eg|^2\bigr).
\]
Indeed the cross term of the centered functions is at most \((1-d)\sqrt{\operatorname{Var}(f)\operatorname{Var}(g)}\), and the difference of means contributes a nonnegative square. Apply this to \(f=e^{isu},g=e^{-isv}\), then integrate. In terms of independent uniform copies \(h'_0,k'_0\), this gives
\[
 \mathbb E_R\Psi(u+v)
 \ge(d/2)(\mathbb E\Psi(h_0-h'_0)+\mathbb E\Psi(k_0-k'_0)).
\]
Each clipped score has median zero. Conditional on one copy, the other has opposite sign with probability at least one half, so the expected \(\psi\) of their difference is at least half the expected \(\psi\) of the first. Consequently \(\mathbb E_R\psi(|u+v|)\ge dA_\psi/80\).

Convexity and \(\psi(2t)\le4\psi(t)\) imply both \(\psi(|a+b|)\le2\psi(|a|)+2\psi(|b|)\) and \(\mathbb E\psi(|W-\mathbb EW|)\le4\mathbb E\psi(|W|)\). The bad sum set \(B\) still has mass at most \(8q\). Its contribution to \(\psi(|u+v|)\) is at most \(8S_Z(B)A_\psi\) by the two inequalities and conditional uniformity. Thus \(\mathbb E_R1_{B^c}\psi(|u+v|)\ge dA_\psi/100\). Conditional centering on each good sum changes \(w\) to \(u+v\). Hence
\[
 \mathbb E_R1_{B^c}\psi(|w|)\ge d A_\psi/400.
\]

The proof of the payoff bound (5) in the first note now loses at most \((48q+24/K)A_\psi\). Indeed for factor clipping at height \(B_0\ge1\), the tails under \(R,S\) are bounded by \(A_\psi/\psi(B_0)\) and \((1+\epsilon)A_\psi/\psi(B_0)\), and \(\psi(B_0)\ge B_0/2\). This changes the previous \(12/K\) loss to \(24/K\). For the bad-sum region in which \(w>0\) and the true score is negative, one has \(|h_0|+|k_0|>C\ge1\). At such a point \(w\le6(\psi(|h_0|)+\psi(|k_0|))\), since the larger absolute score is at least \(1/2\) and \(\psi(t)\ge t/3\) there. Conditional uniformity then gives the loss \(48q A_\psi\).

Altogether the bounded payoff lies between \(dA_\psi/500\) and \(4\epsilon K(1+L)\) by the common third marginal. If \(L\ge1\), then \(A_\psi\ge q\psi(L)\ge qL/2\) and \(1+L\le4A_\psi/q\), a contradiction under the displayed tolerance, already with \(10^{-17}d^3\eta^2\) in the positive-factor case. If \(L<1\), then \(A_\psi\le4000\epsilon K/d<\eta^2/3\). By Jensen, \(A_\psi\ge2\psi(A/2)\), so \(A<\eta\) for \(\eta\le1\). The same product trim and closure argument then finish.
