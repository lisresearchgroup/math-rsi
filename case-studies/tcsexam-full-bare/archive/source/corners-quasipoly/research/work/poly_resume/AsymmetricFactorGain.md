# An asymmetric compatible gain targeting one prior

There is an asymmetric extension of the [interpolated potential](InterpolatedPotential.md). Let \(a_i\) be probability factors, \(C=\sum_{x,y}a_X(x)a_Y(y)a_Z(x+y)\), and choose \(p>0,q_i>0\) with \(p+q_i<1\). Put \(c_i=p+q_i\) and \(\gamma=2-2p-\sum_iq_i>0\). Maximize
\[
 F(a)=n^{\sum_i c_i-2}\,(nC)^{-p}
       \sum_{(x,y)\in A}\prod_i a_i(x_i)^{c_i},
\]
with \(x_Z=x+y\). A continuous extension at \(C=0\) follows by bounding the summand by \((\prod a_i)^{\min_i c_i}\) and using concavity, since \(\min_i c_i>p\). There is a positive maximum because the uniform factors give \(\delta\). For its additive reference \(S\) and tilt \(M\), derivative in one role gives
\[
 c_i M_i=p S_i+q_i a_i.
\]
The entropy identity becomes
\[
 -\log F_*=\tfrac{\gamma}{2}D(M\|U_{G^2})
   +\tfrac12\sum_{i<j}(q_i+q_j-q_k)I_M(X_i;X_j)
   +\sum_iq_iD(M_i\|a_i)+pD(M\|S)
\]
where \(k\) is the omitted role. To verify it, average the log atom formula, eliminate \(\log C\) via \(D(M\|S)\), and use the pair determining the third. Explicitly, if \(b_i=D(M_i\|U_G)\) and \(E=D(M\|U_{G^2})\), then the result before substitution is \((1-p)E-\sum q_i b_i+\sum q_iD(M_i\|a_i)+pD(M\|S)\), and \(2b_i=E-I_{ij}-I_{ik}+I_{jk}\). In particular the budget is nonnegative when the \(q_i\) satisfy the triangle inequalities.

On a compatible subgroup child of index \(K\), conditioned factors give the same ratio as before with power \(K^\gamma\) and denominator \(S(B)^p\prod_i a_i(B_i)^{q_i}\). For a fixed first-role coset \(J\), put \(u=a_X(J),s=S_X(J)\), and suppose
\[
 q_Y+q_Z\le 1-p.
\]
Hölder over the compatible second and third quotient coordinates bounds the sum of their denominators by \(s^p u^{q_X}K^{1-p-q_Y-q_Z}\). Therefore a child gains at least
\[
 K^{1-c_X}\frac{M_X(J)}{s^p u^{q_X}}
   \ge (K M_X(J))^{1-c_X}
\]
by weighted arithmetic-geometric mean. The prior-only bound for this same child is
\[
 (Ku)^{1-c_X} c_X^{-1}
               \left(1+\frac{1-c_X}{q_X}\right)^{-(1-p)}.
\]
Indeed let \(v=u/s\). The factor to minimize is \((q_Xv^p+pv^{p-1})/c_X\), with minimum at \(v=(1-p)/q_X=1+(1-c_X)/q_X\). At fixed \(p\), the relative density threshold for the prior tends to 1 as \(q_X\uparrow1-p\). For example take \(q_Y=q_Z\) close to \((1-p)/2\) from below and \(q_X\) still below \(q_Y+q_Z\) and approaching \(1-p\). The entropy coefficients remain nonnegative.

This gives arbitrarily tight relative upper spread for a prespecified prior factor under bounded-codimension affine localization, at a gain proportional to its chosen exponent defect. It does not impose the same precision on all three factors simultaneously. Whether a single tightly spread prior is enough for the signed part of the corner test remains open.
