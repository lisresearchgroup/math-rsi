# Relative density increment for the mass in binary fibers above one third

For a corner-free \(A\subset(\mathbb F_2^d)^2\) let \(p_s=|X_s|/n\), with \(X_s=\{x:(x,s+x)\in A\}\) and \(n=2^d\). Fix \(1/3<\alpha<1/2\), put \(\eta=\alpha-1/3\), and write \(w_s=(p_s-\alpha)_+\), \(W=\sum_s w_s\), and \(w=W/n\). If \(W\ge 16/\eta\), some compatible pair of cosets of an index-two subgroup, translated to that subgroup, gives \(w_{\rm new}\ge(1+\eta)w\). Consequently whenever \(w>0\) in the original set,
\[
 \log n \le O\big(\eta^{-1}(1+\log(1/w))+\log(1/\eta)\big).
\]
This does not presuppose affine fibers. It applies to inputs with a quantitatively substantial fraction of mass in fibers denser than \(\alpha\).

## Fourier extraction of a majority side

Consider only colors with \(w_s>0\), and put \(g_s=1_{X_s}-p_s\). For distinct \(s,t\), let \(h=s+t\). The occupancy in the two fibers across every \(h\)-pair is at most two, by the crossed-base test. Thus \(V_{s,t}=\Pi_h(1_{X_s}+1_{X_t})\) takes values in \([0,1]\) and has mean \(p_s+p_t\). In particular \(p_s+p_t\le1\), and
\[
 \|\Pi_h(g_s+g_t)\|_2^2\le(p_s+p_t)(1-p_s-p_t).
\]
Multiply by \(w_s w_t\), sum over distinct unordered pairs, and apply Parseval in the \(h\)-fixed component. Let \(P=\sum_s w_sp_s\), \(V=\sum_s w_s p_s(1-p_s)\), and \(u=\max_s w_s\). The right side is at most \(WV-P^2+2uV\): expand \(m(1-m)\) as \(p_s(1-p_s)+p_t(1-p_t)-2p_sp_t\), and use \(\sum_s w_s^2p_s^2\le 2uV\). The last inequality holds because there are at least two positive-weight colors and every \(p_s\) among them is at most \(1-\alpha\le2/3\). The left side is
\[
 \sum_\chi\sum_{\sigma=\pm1}
 \sum_{\{s,t\}\subset C_{\chi,\sigma}}w_s w_t
      (\widehat g_s(\chi)+\widehat g_t(\chi))^2 ,
\]
where \(C_{\chi,\sigma}\) is the corresponding character side of the positive-weight colors.

If every nonempty character side had total weight at least \(b W\), expanding the pair square inside each side would bound this left side below by \((bW-2u)V\). Compare the two bounds and use \(P\ge\alpha W\), \(V\le(1-\alpha)P\). Hence the minimum nonempty side fraction is at most
\[
 1-\frac{P^2}{WV}+\frac{4u}{W}
 \le 1-\frac{\alpha}{1-\alpha}+\frac{4u}{W}
 \le \frac12-\frac{\eta}{2}.
\]
For the last inequality, \(\alpha/(1-\alpha)-1/2=3\eta/(2(1-\alpha))\ge(9/4)\eta\), \(u\le1\), and \(W\ge16/\eta\). In particular the chosen character is nontrivial. Its majority side keeps at least \((1/2+\eta/2)W\) weight.

## Compatible iteration

Let \(H=\ker\chi\) and restrict the colors to the majority coset. For each retained color its occupancy \(p_s\) is the average of its occupancies in the two first-coordinate cosets of \(H\). Convexity of \(p\mapsto(p-\alpha)_+\) gives at least one such coset with aggregate weight at least the retained old weight. The sum coset and first-coordinate coset determine the second-coordinate coset. Translate to \(H^2\) and apply the corner-free property. Now the denominator of \(w\) is \(n/2\) and the numerator is at least \((1/2+\eta/2)W\), as needed.

After at most \(O(\eta^{-1}(1+\log(1/w)))\) steps one reaches \(W<16/\eta\), since otherwise \(w\) would exceed one. The terminal order is at most \(16/(\eta w)\) and each earlier step halved the order. This proves the logarithmic estimate.

## One-step variant on a restricted first-coordinate set

Suppose all selected \(X_s\) lie in a common \(U\) and \(|(U+s-t)\triangle U|\le\kappa|U|\) for every selected pair. Use \(p_s=|X_s|/|U|\), \(g_s=1_{X_s}-p_s1_U\), and \(\mu=|U|/n\). For \(h=s+t\), put \(T=\Pi_h(1_{X_s}+1_{X_t})\), \(B=\Pi_h1_U\), and \(m=p_s+p_t\). Then \(T\in[0,1]\), \(ET=\mu m\), \(E B^2\le\mu\), and \(E(TB)\ge\mu m-\kappa\mu/2\) since \(B=1\) on the overlap and \(T=0\) outside the union. Consequently
\[
 \|\Pi_h(g_s+g_t)\|_2^2\le\mu\big(m(1-m)+m\kappa\big).
\]
The ordinary variance of \(g_s\) is \(\mu p_s(1-p_s)\), and \(p_s+p_t\le1+\kappa/2\) because \(T\le1\) on the union. If \(\kappa\) is sufficiently small compared with \(\eta\), the same pair argument gives a strict weighted majority with a smaller absolute constant in the gain. The total extra error after dividing by \(\mu\) is \(O(\kappa W^2)\), with \(V\ge cW\) since each selected \(p_s\ge\alpha\) and is at most \(1+\kappa/2-\alpha\) when there are two positive weights. For convexity at the restriction, average the two first-coordinate cosets with weights proportional to their shares of \(U\). Iterating this variant would require preserving the relative translation invariant hypothesis after restriction.

For unrestricted sparse inputs there is no argument giving significant weight from fibers of occupancy above \(\alpha\) on a compatible common region.
