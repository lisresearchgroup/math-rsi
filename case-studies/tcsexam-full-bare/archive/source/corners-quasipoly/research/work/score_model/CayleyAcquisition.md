# Acquiring the Cayley upper test from marginal spread in binary groups

Let \(G=\mathbb F_2^d\), let \(t\ge0\) have uniform mean one, and write \(t_J=\min(t,e^J)\), \(J\ge1\). A marginal coset spread hypothesis supplies the clipped Cayley biclique bound needed by [IndependentCrossPair.md](IndependentCrossPair.md).

## Upper cuts give a clipped high moment

Let \(s(x,y)=t_J(x+y)\), so its row and column integrals are at most one and \(s\le e^J\). Fix an integer \(r\ge2\), set \(\beta=c/r^2\) for small absolute \(c>0\), and set \(\log(1/\zeta)=C(r^2J+\log r)\) for large absolute \(C\). Assume every rectangle \(U\times V\) of product mass at least \(\zeta\) has \(s\)-mass at most \(1+\beta\) times product. For \(0\le h\le e^{iJ}\), layer cake gives
\[
 \mathbb E_{x\in U}\mathbb E_y s(x,y)h(y)
 \le (1+\beta)\mathbb E h+e^{iJ}\sqrt{\zeta}/\mu(U).
\]
The small-product rectangles have \(s\)-mass at most their smaller marginal mass. For \(\mu(U)\ge\zeta^{1/4}\) the error is at most \(e^{iJ}\zeta^{1/4}\).

Sample the \(r\) row positions independently. Let \(V_i=\mathbb E_y\prod_{a\le i}s(x_a,y)\), \(V_0=1\). After fixing the first \(i\) rows, the set of next rows where \(V_{i+1}>(1+\beta)V_i+e^{iJ}\zeta^{1/4}\) has measure below \(\zeta^{1/4}\), by the preceding inequality. Except on row tuples of mass at most \(r\zeta^{1/4}\), the recurrence holds at every step. On these tuples it gives \(V_r\le(1+\beta)^r+2r e^{rJ}\zeta^{1/4}\). On exceptional tuples use \(V_r\le e^{rJ}\). Taking the \(r\)-th power and increasing \(C\) yields \(\mathbb E V_r^r\le2\).

## A cut violation gives a coset gain

Suppose the cut hypothesis fails for \(t'\), where \(0\le t'\le t\), \(\|t'\|_\infty\le e^J\), and \(\mathbb E t'\le1\). This includes \(t'=t_J\). For the witness \(U\times V\), write \(\rho_U=\mu(U)\), \(\rho_V=\mu(V)\), and \(f=\mu_U*t'\). Hölder gives \(\|f\|_p\ge1+\beta/2\) for an integer \(p=O(\beta^{-1}(1+\log(1/\rho_V)+\log(1/\beta)))\) chosen with a sufficiently large multiplier. Let \(D=\{f\ge1+\beta/4\}\). With a uniform \(p\)-tuple \(v\in G^p\), let \(T_v=\bigcap_a (U-v_a)\) and \(w_v(y)=\prod_a e^{-J}t'(y+v_a)\in[0,1]\). Independence gives
\[
 \mathbb E_v1_{T_v}(x)w_v(y)=(\rho_Ue^{-J})^p f(y-x)^p .
\]
Tuples with \(\mu(T_v)\mathbb E w_v<(\rho_U e^{-J})^p/4\) contribute at most one quarter of total. The fraction of total at \(y-x\notin D\) is at most \([(1+\beta/4)/(1+\beta/2)]^p\le\beta/1000\). Some surviving tuple therefore has probability at least \(1-\beta/100\) of \(y-x\in D\), under independent uniform \(x\in T_v\) and \(y\) with density \(w_v/\mathbb E w_v\). Moreover
\[
 \log(1/\mu(T_v)),\ \log(1/\mathbb E w_v)
 \le R_0=O\big(p(1+\log(1/\rho_U)+J)\big).
\]

The sampling and spectrum steps of the [one-dimensional increment](../density/one-dimensional-increment.md) apply to \(1_D*\mu_{T_v}\), testing against the normalized \(w_v\). The testing \(L^{q'}\) norm is at most \(e\) for \(q\ge R_0\), since \(w_v\le1\). Take \(q=O(R_0+1)\), a smoothing power \(\ell=O(R_0+1+\log(1/\beta))\), and \(O(q\ell^2\beta^{-2})\) sample positions. The good-tuples translation set has log inverse density \(O(R_0q\ell^2\beta^{-2})\). In characteristic two the common kernel of its \(1/2\)-spectrum has codimension at most a constant times this log size by the dissociation estimate. Characters in the spectrum are constant there. After \(\ell\) convolutions the remaining Fourier tail is at most \(2^{1-2\ell}e^{R_0/2}\). Testing against the smoothed or unsmoothed \(w_v\) uses contraction of its \(L^{q'}\) norm. These estimates give a subspace \(H\) of codimension \(O(R_0q\ell^2\beta^{-2})\) such that adding a uniform \(h\in H\) leaves \(D\)-probability at least \(1-\beta/20\). The average of \(f\) on these differences plus \(h\) is at least \((1+\beta/4)(1-\beta/20)\ge1+\beta/10\). Rearranging \(f=\mu_U*t'\) shows that some coset of \(H\) has mean \(t'\), and hence mean \(t\), at least \(1+\beta/10\).

## Application and remaining condition

In the repaired-reference caller choose \(a=1+L\), \(\theta=c_0a^{-3}\), \(J=O(a^4)\) and \(r=O(a^4)\) large enough for the adaptive comparison. The cut threshold has \(\log(1/\zeta)=O(a^{12})\), \(\beta^{-1}=O(a^8)\), \(p=O(a^{20})\), \(R_0,q,\ell=O(a^{32})\), and the coset search has codimension \(O(a^{144})\). Absence of a coset with normalized \(Z_0\)-marginal density at least \(1+\beta/10\) up to that codimension supplies \(t(K_{r,r},t_J(x+y))\le2\).

The clipped reference can be used in the self-moment and adaptive positive comparisons. The retained tilt is dominated by \(K t_J\) in the affected pair because it is supported where \(t\le e^J\). The clipped padded self-codegree is at most \((3+K_s)/4\) by the upper row integrals. The adaptive positive comparison needs only nonnegativity of its reference. The final comparison with the original \(S(E)\) also uses the clipped \(R\)-density because the product test forces \(t(Z_0)\le e^J\) on the additive triple.

Absence of density gains on codimension-one cosets already implies the required small nontrivial Fourier supremum for the repair, by the two-coset decomposition of each binary character. Conversely, any such coset gain in a true reference marginal has a compatible factor optimum gain at least \(c\theta\beta\) in log objective, by the [one-role localization](../WeightedLocality.md). Iteration of such density gains alone uses \(O(a^{12})\) steps and total codimension \(O(a^{156})\). This cost bound describes the actual marginal-gain steps and gives no acquisition of the two pointwise-flat marginal hypotheses during reoptimization. The remaining input is a way to ensure those two hypotheses, or a replacement producing adequate cross-pair comparison, when there is no affordable coset gain.
