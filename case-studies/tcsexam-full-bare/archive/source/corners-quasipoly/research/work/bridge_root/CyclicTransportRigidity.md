# Exact same-marginal arm transport is rigid on cyclic short arcs

Let \(G=\mathbb Z/n\mathbb Z\), \(n\ge 16\), and \(m=\lfloor n/8\rfloor\). Interpret \(X=Y=[0,m-1]\) and \(Z=[0,2m-2]\) as integer representatives in \(G\). Let \(P\) be any joint law on grid pairs in \(X\times Y\). Suppose each sampled pair \((x,y)\) is given a random shift \(d\in G\) and the law \(Q\) of a uniformly chosen arm \((x+d,y)\) or \((x,y+d)\) has the same first, second and sum marginals as \(P\). Then \(d=0\) almost surely.

Indeed, support preservation of the marginals implies \(x+d\in X\), \(y+d\in Y\), \(z+d\in Z\) almost surely, with \(z=x+y\) represented by the ordinary sum. All three representative differences are integers of magnitude at most \(2m\) and congruent to the same \(d\), hence equal to an integer \(e\). Use the additive score on the supported roles
\[
 \psi(x,y)=-x^2-y^2+\tfrac12(x+y)^2 ,
\]
with the last term evaluated at the representative of the sum. Its arm average equals \(\psi(x,y)-e^2/2\). This follows by expanding the two squares, since the change of the first-coordinate and second-coordinate terms together is \(-2e(x+y)-2e^2\) in the sum of the arm scores, while the change of the sum terms is \(2e(x+y)+e^2\). Equal role marginals give equal expectations of \(\psi\) under \(P\) and \(Q\), forcing \(\mathbb E e^2=0\).

By averaging translates of \(X\times Y\), every subset of the cyclic grid has a translated short-arc restriction of relative density at least its original density. Viewed as a subset of the cyclic grid, the restricted density loses at most an absolute factor. This preserves corner-freeness. Thus even on actual corner-free inputs with any high-density range that might exist, exact marginal-preserving arm shifts cannot be a universal method after this density-preserving geometric restriction. In particular the finite-field stationary-shift argument cannot be transferred by assuming a uniform cyclic counterpart of its weighted unique-maxima lemma.

Only exact, three-role stationarity is excluded. With the same support conditions and differences in marginal total variation \(b_X,b_Y,b_Z\), the bounded scores give \(\mathbb E e^2\le O(n^2(b_X+b_Y+b_Z))\). This leaves room for schemes with controlled marginal error and small steps.
