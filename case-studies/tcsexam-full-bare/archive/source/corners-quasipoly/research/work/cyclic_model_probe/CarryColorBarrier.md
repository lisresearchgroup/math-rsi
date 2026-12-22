# Carry-vector coarsening has a linear logarithmic cost

Let \(H=\prod_i\mathbb Z/q_i\) have exponent \(m\) and \(q_i\ge2\). Let \(N\) be coprime to \(m\), and use an affine digit map \(\phi(x)=\sum_i c_i x_i\pmod N\) with standard integer representatives. An additive constant would not change the difference test. Let \(K\le H\) satisfy the detector condition \(\phi(x)=\phi(x')\Rightarrow x-x'\in K\). For each pair let \(C(x,y)\in\{0,1\}^{I}\) be its full coordinate carry vector. The exact sum identity is
\[
 \phi(x)+\phi(y)-\phi(x+y)=\sum_i q_ic_i C_i(x,y).
\]

Suppose \(B\subset\{0,1\}^I\) is a class of carry vectors with the following structural lifting property. Whenever a model corner has all three carry vectors in \(B\) and step outside \(K\), its two projected arm sums agree in \(\mathbb Z/N\). If \(\rho=\Pr_{x,y\sim U_H}[C(x,y)\in B]>0\), then
\[
 \log[H:K]\le C(1+\log(1/\rho))\log(2m).
\tag{1}
\]
The class can be an arbitrary subset of carry patterns. Thus a coarsening can use the base color as well as the two arm colors, but if its lifting rule is structural it cannot beat (1).

## A sunflower obstruction in each pivot slice

Write \(Q=H/K\), let \(Q_p\) be its primary component, and let \(Q^j\) be the image in \(Q_p\) of \(H[p^j]\), for \(p\mid m\) and \(1\le j\le v_p(m)\). This defines a filtration, with \(Q^0=0\), whose relative quotients \(Q^j/Q^{j-1}\) have exponent \(p\). The latter quotient is spanned by the images of \(d_i e_i\) for \(p^j\mid q_i\), where \(d_i=q_i/p^j\) and \(e_i\) is the coordinate generator. Coordinates with smaller \(p\)-primary exponent were already in \(Q^{j-1}\). Take a pivot set \(I_j\) on which these images form a basis, with \(s_j=|I_j|\). Thus every nonempty subset of those pivot steps has sum outside \(K\).

Fix all carry bits outside \(I_j\). Within the pivot coordinates, the corresponding section of \(B\) cannot contain three subsets \(b,h,v\), not all equal, with equal pairwise intersections. Repetition of two subsets is allowed in this claim. To see this, regard the subsets as binary vectors. In each pivot coordinate the allowed triple patterns for equal pairwise intersections are \(000,100,010,001,111\). Realize them as carries at a model base and two arms. For \(000,111\) take step zero and both coordinates \(0,q_i-1\), respectively. For \(001\) take coordinates \(q_i-d_i,d_i-1\) and step \(d_i\). This gives integer sums \(q_i-1,d_i-1,q_i+d_i-1\) at the three corners, using \(2d_i\le q_i\). For \(010\) swap the two coordinates. For \(100\) take both coordinates \(q_i-d_i\) with step \(d_i\). Outside the pivots use the specified common carry and zero step. The resulting model step is nonzero on exactly the union of the petals and is outside \(K\).

Since the three subsets are not all equal, choose the labeling so that the arms \(h,v\) differ. The model arm sums are equal. The difference of projected arm sums is
\[
 \sum_{i\in I_j} q_i c_i(h_i-v_i)
 = p^j\left(\phi\!\left((d_i h_i)_{i\in I_j}\right)
                 -\phi\!\left((d_i v_i)_{i\in I_j}\right)\right),
\]
with zero coordinates outside the pivots in the arguments of \(\phi\). It is nonzero. Indeed the detector distinguishes the two arguments by independence of the pivot images, and \(p^j\) is invertible modulo \(N\). This contradicts the structural lifting property.

## Biased measure bound

A family \(D\subset\{0,1\}^s\) with no such nontrivial sunflower has uniform density at most \(3e^{-s/18}\). Over \(\mathbb Q\) use the tensor
\[
 T(a,b,c)=\prod_{i=1}^s \left(1-\frac{a_i+b_i+c_i}{2}\right).
\]
It vanishes whenever a coordinate has exactly two ones, and is nonzero on all diagonals. Restricted to \(D^3\) it is therefore diagonal. A diagonal tensor on \(|D|\) labels has slice rank \(|D|\), using the [diagonal lower-bound proof](../resume_arithmetic/DIAGONAL_HOLES.md) from this trial. Its total degree is at most \(s\), so each monomial has degree at most \(s/3\) in at least one of the three blocks. Group by that block and its monomial. The upper slice rank is \(3\sum_{k\le s/3}\binom{s}{k}\le3\cdot2^s e^{-s/18}\), by the elementary binomial lower-tail bound.

Under independent uniform digits, carry bits are independent with parameters \(u_i=(q_i-1)/(2q_i)\in[1/4,1/2)\). Realize each as a fair bit on an independent active set where coordinate \(i\) is active with probability \(2u_i\), and put zero on inactive positions. Every restricted section of a sunflower-free family remains sunflower-free when the other bits are fixed. Thus its biased measure on \(s\) coordinates is at most
\[
 3\,\mathbb E e^{-|S|/18}
 \le3\left(1-\tfrac12(1-e^{-1/18})\right)^s,
\]
where \(S\) is the active set. Apply this on each pivot section and average over the fixed external bits. It gives \(s_j\le C(1+\log(1/\rho))\). Sum these bounds with weights \(\log p\) over the primary filtrations. The sum of \(s_j\log p\) is \(\log |Q|\), while \(\sum_{p\mid m}v_p(m)\log p=\log m\). This proves (1).

The quantifier over model corners before testing the original input is essential. The theorem leaves open an input-dependent filter, a class that also uses representative information beyond carry bits, or an alternative model with a different lifting criterion.
