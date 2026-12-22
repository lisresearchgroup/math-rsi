# An interpolated normalization with compatible quotient gain

Let \(A\subseteq G^2\) be nonempty, \(n=|G|\), and choose \(0<\lambda<1\) and \(r>(3-\lambda)/2\). Put \(\Delta=1-\lambda\) and \(\tau=1-(3-\lambda)/(2r)>0\). For three probability mass functions \(a_i\) on the roles, write
\[
 C_a=\sum_{x,y} a_X(x)a_Y(y)a_Z(x+y),\qquad
 F(a)=\frac{n^{3/r-2}\sum_{(x,y)\in A}
                [a_X(x)a_Y(y)a_Z(x+y)]^{1/r}}
              {(n C_a)^{\lambda/r}}.
\]
Set \(F=0\) when \(C_a=0\). For each fixed ambient group this is continuous there, since Hölder bounds the numerator by a constant times \(C_a^{1/r}\). Take a maximum \(F_*\), which is at least \(\delta=|A|/n^2\) by uniform factors. At a maximizer, let \(S\) be the normalized factor product on the additive plane and \(M\) the tilt on \(A\) given by the numerator.

For positive factor entries, vary an entry by \(e^t\) and normalize its role mass. The three derivative terms are \((M_i-a_i)/r\), \(-(\lambda/r)(S_i-a_i)\), and zero from the ambient constants. Thus
\[
 M_i=\lambda S_i+\Delta a_i
\tag{1}
\]
pointwise, including zero entries. This gives the approximate identities \(\|M_i-S_i\|_{\rm TV}\le\Delta\), \(S_i\le M_i/\lambda\), and \(a_i\le M_i/\Delta\).

## Entropy budget

Let \(E=D(M\|U_{G^2})\) and \(I_{ij}=I_M(X_i;X_j)\). The tilt density formula and the product factorization of \(S\) give
\[
 -\log F_*
  = \tau E +\frac{\Delta}{2r}\sum_{i<j}I_{ij}
         +\frac{\Delta}{r}\sum_iD(M_i\|a_i)
         +\frac{\lambda}{r}D(M\|S).
\tag{2}
\]
For the algebra, one has
\[
 D(M\|S)=-H(M)+\sum_i(H(M_i)+D(M_i\|a_i))+\log C_a.
\]
Insert this into the average of the log numerator density. The additive pair coordinates determine all of \(M\), so \(\sum I_{ij}=2\sum H(M_i)-3H(M)\). Substituting proves (2), with all powers of \(n\) canceling. Every term in (2) is nonnegative, yielding bounds from \(F_*\ge\delta\).

## Compatible restriction

For each product cut \(B\), multiplying the three factors by its role indicators and normalizing them gives
\[
 M(B)\le S(B)^{\lambda/r}\prod_i a_i(B_i)^{\Delta/r}.
\tag{3}
\]
If \(B\) is a compatible subgroup coset cell for a subgroup of index \(K\), the translated child potential is at least \(F_*\) times the ratio of the two sides, multiplied by \(K^\gamma\), where \(\gamma=2-(3-\lambda)/r=2\tau\). This follows by replacing the ambient \(n\) by \(n/K\) in both numerator and denominator. The denominator's new additive mass is \(C_a S(B)/\prod_i a_i(B_i)\).

Let \(v_i\) be the quotient laws of \(a_i\), put \(p=\lambda/r\), \(q=\Delta/r\), and \(s=3q/(2(1-p))<1\). Hölder across compatible cells and the critical Young inequality of [CriticalFactorPotential.md](CriticalFactorPotential.md) give
\[
 \begin{split}
 \sum_B S(B)^p \prod_i v_i(B_i)^q
 &\le \left(\sum_{j,k}\prod_i v_i(B_i)^{q/(1-p)}\right)^{1-p}\\
 &\le K^\gamma
    \exp\left[-\frac23(1-p)(1-s)\sum_i D_s(v_i\|U_{G/H})\right].
 \end{split}
\]
Comparing with \(\sum_BM(B)=1\) yields a compatible gain of at least the reciprocal of the exponential factor. For \(\lambda\) close to one and \(r\) just above its critical value, the product-cut powers in (3) remain close to the original factor optimizer powers when \(S\) is comparable to independent marginals. The exact budget (2) also penalizes pairwise mutual information and disagreement with both normalizations.

Acquiring that relative comparison on the same cells remains open. The mixed-marginal identities (1) are approximate, so methods that require exact equality of tilt and additive reference marginals need either a replacement estimate or controlled losses. The entropy bound does not itself give the required likelihood control.

## Bounds on the additive prior and a light-atom count

The normalization \(B_a=nC_a\) has a lower bound with polynomial logarithmic cost. Data processing the independent law \(a_X\otimes a_Y\otimes a_Z\) to the additive plane yields
\[
 -\log C_a\le D(M\|a_X\otimes a_Y\otimes a_Z)
 =\log n+E-\sum_iD(M_i\|U_G)+\sum_iD(M_i\|a_i).
\]
Hence \(-\log B_a\le E+\sum_iD(M_i\|a_i)\), controlled by (2). Moreover
\[
 D(S\|U_{G^2})=\sum_i\mathbb E_{S_i}\log(na_i)-\log B_a
 \le \lambda^{-1}\sum_iD(M_i\|U_G)-\log B_a.
\]
Use (1) and drop the nonnegative \(\Delta\sum_iD(a_i\|U_G)\) when solving for the sum of \(S_i\)-expectations. The additive product law also has controlled entropy deficit when \(\tau,\Delta\) are inverse-polynomial.

For corner-free \(A\), trim the joint tilt to atoms of size at most \(n^{-2}e^J\), leaving a submeasure \(P\) on its designated triples. With reference the original product marginals \(\prod M_i\), its pair likelihoods have triangle integral
\[
 \sum_p\frac{P(p)^3}{\prod_i M_i(p_i)}
 \le
 \frac{\Delta^{-3}e^{(2-r)J}}{F_*^r B_a^\lambda n}
 \quad (r\le2).
\]
The original atom formula is \(M(p)=n^{3/r-2} F_*^{-1} B_a^{-\lambda/r}(\prod_i a_i)^{1/r}\). Use \(a_i\le M_i/\Delta\) and \(\sum P^{3-r}\le(n^{-2}e^J)^{2-r}\), since \(P\) has mass at most one. The entropy bound on \(M\) makes the trim mass small for \(J\) of order \((1+E)\) divided by the desired error. This exact upper count can be compared with a future same-law lower estimate. A denominator-free generic lower count would also face the ordinary edge-disjoint triangle problem. The extra hypotheses here are the additive prior and compatible quotient gain.

## Single-coset gains at the matched exponents

For \(1<r<2\), make the useful choice \(\Delta=r-1\) and \(\lambda=2-r\). Then \(q=\Delta/r=1-1/r\) and \(p=\lambda/r=1-2q\), so \(1-p=2q\) and \(\gamma=2\tau=q\). There is an improvement on the averaged quotient gain for a single coset of any of the three roles.

Fix a first-role coset \(J\) of a subgroup of index \(K\), with \(s_X=S_X(J)>0\), \(u_X=a_X(J)>0\), and \(v_X=M_X(J)=\lambda s_X+\Delta u_X\). Sum the product cost over compatible cells having that first coset. Hölder gives
\[
 \sum_{B:X=J} S(B)^p\prod_i a_i(B_i)^q
 \le s_X^p u_X^q
    \left(\sum_{j\in G/H}\sqrt{a_Y(j)a_Z(J+j)}\right)^{1-p}
 \le s_X^p u_X^q.
\]
Here the second- and third-role probabilities in the sum are their quotient probabilities, and Cauchy–Schwarz bounds the overlap by 1. Comparing against their total \(M\)-mass \(v_X\), some compatible child has
\[
 F_{child}/F_*\ge K^q v_X/(s_X^p u_X^q)\ge(Kv_X)^q.
\]
The second inequality uses the weighted arithmetic-geometric mean \(s_X^p u_X^q=(s_X^\lambda u_X^\Delta)^{1/r}\le v_X^{1/r}\). Thus any relative actual marginal increment on one coset raises the objective by a fixed power, even if that coset has very small absolute mass.

There is also a prior-factor cutoff with a constant relative threshold. Write \(v=u_X/s_X\). The same lower bound is \((Ku_X)^q(\Delta v^p+\lambda v^{p-1})\). The function in parentheses has its minimum at \(v=2\), of value \(r2^{-2q}\). Hence a prior factor coset of relative density greater than \(4/r^{1/q}\) is profitable. This threshold tends to \(4/e\) as \(r\downarrow1\). Both claims hold for all three roles by reindexing the sum relation.

In a binary iteration allowing subgroup codimension at most \(D_0\), one can therefore obtain actual marginal upper spread \(1+\epsilon\) on every such coset and normalized-factor upper spread 2, with at most \(O(L/(q\epsilon))\) gains and cumulative codimension at most that times \(D_0\), for \(L=1+\log(1/\delta)\) and small \(q\). At each reoptimization use the same \(r,\lambda\), and the entropy budget bounds the objective above by 1. Reference marginal spread follows pointwise on quotient cells from \(\lambda S_i\le M_i\). The acquisition of the exponentially accurate reference moments from these compatible relative spread bounds remains an open, stronger step.
