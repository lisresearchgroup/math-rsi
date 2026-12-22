# A relative subgroup in a fourfold sumset over \(\mathbf F_2\)

Let \(X\ne\varnothing\) be a subset of \(G=\mathbf F_2^d\) with
\(|X+X|\le K|X|\). There is an absolute constant \(C\) and a subspace
\(H\subseteq 4X\) such that
\[
 |H|\ge |X|\exp[-C\log^4(2K)].
\]
For every integer \(m\ge 1\), \(|mX|\le K^m|X|\). In particular
\(|5X|\le K^5|X|\), and for each \(j=1,2,3\) the number of cosets of
this same \(H\) meeting \(jX\) is at most
\[
 |jX+H|/|H|\le K^{j+4}\exp[C\log^4(2K)].
\]
Here sums use exactly the indicated number of summands and allow repeats.

## Iterated sums

Choose a nonempty \(Y\subseteq X\) minimizing \(\lambda=|Y+X|/|Y|\), so
\(\lambda\le K\). For every subset \(Z\subseteq Y\),
\(|Z+X|\ge\lambda|Z|\), including \(Z=\varnothing\). Given a finite
set \(C=\{c_1,\ldots,c_m\}\), let \(Y_i\subseteq Y\) consist of the
\(y\) for which \(y+c_i\) is new in the union \(Y+C\). If
\(y\in Y\setminus Y_i\), then \(y+c_i=y'+c_j\) with \(j<i\), so
\(y+X+c_i\) was already present in the union \(Y+X+C\). The number of
elements added to that union at step \(i\) is at most
\[
 |Y+X|-|(Y\setminus Y_i)+X|\le\lambda|Y_i|.
\]
Summing gives \(|Y+X+C|\le\lambda|Y+C|\). Iterating with
\(C=0X,1X,\ldots\), where \(0X=\{0\}\), gives
\(|mX|\le |Y+mX|\le K^m|X|\). The first inequality uses any translate
of \(mX\) by one element of \(Y\).

## Dense subgroup lemma

Let \(A\) have density \(\alpha>0\) in a finite binary vector space
\(V\). All norms, convolutions, and Fourier transforms here use
uniform probability measure on \(V\), and \(\mu_A=1_A/\alpha\).
Put
\[
 f=1_{A+A},\qquad g=f*\mu_A,\qquad F=g*\mu_A.
\]
Then \(F(0)=1\), \(0\le g,F\le 1\), and \(F\) is supported on
\(4A\). Write \(\tau_t g(x)=g(x+t)\).

Take an even integer \(p\ge 2\), an error \(\epsilon>0\), and an
integer \(k\ge 4p/\epsilon^2\). For independent uniform
\(a_1,\ldots,a_k\in A\), let
\(g_{\mathbf a}(x)=k^{-1}\sum_i f(x+a_i)\). At fixed \(x\), Jensen
against a second independent sample gives
\[
 \mathbb E|g_{\mathbf a}(x)-g(x)|^p
 \le k^{-p}\mathbb E
 \left|\sum_i[f(x+a_i)-f(x+a'_i)]\right|^p.
\]
The independent differences in brackets have symmetric distributions
and absolute value at most one. Multiplying each difference by an
independent uniform sign preserves their joint law. For \(p=2m\),
fixed differences \(d_i\), and independent
uniform signs \(\sigma_i\), expansion of the even moment gives
\[
 \mathbb E_{\sigma}\left|\sum_i\sigma_i d_i\right|^{2m}
 \le \frac{(2m)!}{2^m m!}\left(\sum_i d_i^2\right)^m
 \le (pk)^{p/2}.
\]
The first inequality retains only the even exponents and uses
\((2j)!\ge2^j j!\). Thus
\(\mathbb E\|g_{\mathbf a}-g\|_p^p\le(p/k)^{p/2}\), and at least
half of the tuples in \(A^k\) satisfy
\(\|g_{\mathbf a}-g\|_p\le\epsilon\).

The diagonal translation action partitions \(V^k\) into
\(|V|^{k-1}\) orbits. Some orbit has at least
\(\alpha^k|V|/2\) good tuples. Choose a good tuple \(\mathbf a\) in
that orbit and let \(T\) be all translations taking it to a good
tuple. It has density \(\beta\ge\alpha^k/2\), and every \(t\in T\)
satisfies
\[
 \|\tau_tg-g\|_p
 \le \|\tau_t(g-g_{\mathbf a})\|_p+
       \|g_{\mathbf a+t}-g\|_p
 \le 2\epsilon.
\]
Write \(P\) for convolution by \(\mu_T\), a contraction in
\(L^p\). Averaging the last estimate over \(t\), and telescoping
\(P^\ell-I\), shows \(\|P^\ell g-g\|_p\le2\ell\epsilon\).

Choose
\[
 p=2\lceil\log(2/\alpha)\rceil,\qquad
 \ell=\left\lceil\log_2(16\alpha^{-1/2})\right\rceil,\qquad
 \epsilon=1/(64\ell),\qquad
 k=\lceil4p/\epsilon^2\rceil.
\]
By Hölder and \(\|\mu_A\|_{p/(p-1)}=\alpha^{-1/p}<2\),
\[
 \|P^\ell F-F\|_\infty
 \le 2\ell\epsilon\alpha^{-1/p}\le1/16.
\]
The number of samples is \(k=O(\log^3(2/\alpha))\), so
\(\log(1/\beta)=O(\log^4(2/\alpha))\).

Let \(S\) be the characters \(\chi\) for which
\(|\widehat{\mu_T}(\chi)|\ge1/2\), and let \(H_V\) be their common
kernel. For \(h\in H_V\), Fourier inversion and Cauchy–Schwarz give
\[
 |P^\ell F(h)-P^\ell F(0)|
 \le 2\cdot 2^{-\ell}\sum_\chi
       |\widehat g(\chi)\widehat{\mu_A}(\chi)|
 \le 2\cdot 2^{-\ell}\|g\|_2\|\mu_A\|_2\le1/8.
\]
Thus \(F(h)\ge3/4\) and \(H_V\subseteq4A\).

To bound the rank of \(S\), take independent characters
\(\chi_1,\ldots,\chi_q\) from \(S\) spanning it, and let
\(t\) be uniform on \(T\). Write \(W=(\chi_1(t),\ldots,\chi_q(t))\).
Each fiber of the map from \(V\) to sign vectors has size
\(|V|2^{-q}\). Entropy in natural units then gives
\[
 H(W)\ge\log |T|-\log(|V|2^{-q})=q\log 2+\log\beta.
\]
Each sign has absolute mean at least \(1/2\), so its entropy is at
most \(\log 2-1/8\). In fact the binary entropy function has second
derivative at most \(-4\) and has its maximum at \(1/2\).
Subadditivity gives \(H(W)\le q(\log 2-1/8)\). Consequently
\(q\le8\log(1/\beta)\), and \(H_V\) has codimension
\(O(\log^4(2/\alpha))\).

## Modeling, lifting, and covering

Take a random linear map \(\phi:G\to V\) where
\(2|16X|\le |V|<4|16X|\). For each fixed nonzero element of
\(16X\), the probability it belongs to the kernel is \(1/|V|\).
The union bound gives a choice for which
\(\ker\phi\cap16X=\{0\}\). In particular \(\phi\) is injective on
\(8X\) and on \(X\), since the sum of two elements of \(X\) lies
in \(2X\subseteq16X\). The inclusion follows by padding with equal
pairs from the nonempty set \(X\). For \(A=\phi(X)\) we have
\(\alpha\ge(4K^{16})^{-1}\).

Apply the dense subgroup lemma and let \(H\) be the lifts in \(4X\)
of the elements of \(H_V\subseteq4\phi(X)\). They exist because the
map preserves sums, and are unique because \(4X\subseteq8X\).
The lift of zero is zero. If \(u,v\in H\) and \(w\in H\) is the
lift of \(\phi(u)+\phi(v)\), then
\(u+v+w\in\ker\phi\cap12X\subseteq\ker\phi\cap16X\), so
\(u+v=w\). This proves that \(H\) is a subspace. Its size is
\[
 |H|=|H_V|\ge |V|\exp[-O(\log^4(2/\alpha))]
       \ge |X|\exp[-O(\log^4(2K))].
\]
Finally, \(jX+H\subseteq(j+4)X\). The expansion estimate proves the
coset counts. For an additive triple, the cosets of its first two
coordinates determine the third coset, so simultaneous cover counts
can be taken over those first two coordinates.
