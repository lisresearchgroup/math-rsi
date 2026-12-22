# Forrelation via a stopped walk

This is an independent proof of the mathematical statement in `ForrWalk.forrelation_pseudorandom` in `/app/Task/Basic.lean`. It uses the Boolean cube and restriction hypotheses. Both packaged Gaussian hypotheses may be left unused. The slack-scaled walk below proves the theorem with $K=553/\log 2$. The companion Lean file implements the concentration interface. The full walk proof is in prose.

## Fixed-time concentration for both walks

Write $I=\mathrm{Bits}(n)$, $N=2^n$, $\epsilon=1/(100n)$ and $a=\sqrt{\epsilon}/\sqrt N$. Use $A_{xy}=a\chi_x(y)$. Thus $Na^2=\epsilon$, $a\le 1/\sqrt N$, and the argument of `trnc` in `biasF` is $(Af)_x$. This last equality follows from `Real.sqrt_mul` and $(\sqrt N)^2=N$. Each character is a sign. If $x\ne x'$, choose a bit at which they differ and pair each $y$ with its flip at that bit. The values of $\chi_x(y)\chi_{x'}(y)$ on paired inputs are negatives, so their sum is zero. Also $N\le e^n$ and $2\le e^n$ for $n\ge1$, using $2\le e$.

For independent real $U_i\in[l_i,r_i]$ and deterministic weights $w_i$, put $v=\sum_i (w_i(r_i-l_i)/2)^2$. Hoeffding gives
$$
\begin{aligned}
\mathbb E\exp\left(\lambda\sum_i w_i(U_i-\mathbb E U_i)\right)&\le e^{v\lambda^2/2},\\
\Pr\left(\left|\sum_i w_i(U_i-\mathbb E U_i)\right|\ge u\right)&\le 2e^{-u^2/(2v)}
\quad(u\ge0, v>0).
\end{aligned}
$$
For $v=0$ the centered sum is zero almost surely. The Lean bound remains valid in this case, with division by zero giving a right side of two. Use `ForrWalk.Concentration.hasSubgaussianMGF_weightedSum` for the MGF and `ForrWalk.Concentration.measureReal_abs_weightedSum_sub_mean_ge` for the tail. The `measureReal_abs_weightedSum_ge` form takes a proof that the weighted mean is zero, as it is for both applications below. Both take the original family `X`, an `iIndepFun` proof, a.e. measurability, a finite index set, the weights, and a.e. interval bounds. The MGF's NNReal parameter has the real formula in `coe_hoeffdingParam`. All probabilities in the tail and union interfaces use `μ.real`. On a fixed time layer, a coordinatewise measurable function of the independent coordinate histories stays independent by `iIndepFun.comp`. Equal distributions give the common mean via `IdentDistrib.integral_eq`. For a common mean $b$, the centering term is $\sum_i w_i b=b\sum_iw_i$.

- **Walsh transform $Y=AX$.** Apply Hoeffding with $X_i\in[-1,1]$, $\mathbb E X_i=0$, and $w_i=A_{xi}$. The parameter is $\sum_i A_{xi}^2=\epsilon$. At threshold $r=1/2$, the per-row tail is $2e^{-25n/2}$. A union over all rows at a fixed step costs $2N e^{-25n/2}$. A union over $M+1$ time layers costs $2(M+1)N e^{-25n/2}$, at most $N^{-1/2}$ if $M+1\le e^{10n}$. An arbitrarily fine mesh allows larger $M$. In that case the maximal argument below removes the time factor.
- **Squared slack masks.** Let $U_i=s_i^2\in[0,1]$, with $s_i=1-|X_i|$. For $x\ne x'$ use $w_i=\chi_x(i)\chi_{x'}(i)$. The $U_i$ are independent with common mean at each fixed step. Walsh cancellation gives zero weighted mean, and the parameter is $N/4$. The same argument applies to $U_i=\mathbf1_{\{|X_i|<1\}}$ for the grid walk. If $W=\max_{x\ne x'}|\sum_i w_iU_i|$, then
$$
\Pr(W\ge u)\le 2N(N-1)e^{-2u^2/N}\le 2N^2 e^{-2u^2/N}.
$$
Use the subtype of ordered distinct pairs for the union in Lean, or set the diagonal bad events to the empty set. Its size is bounded by $N^2$. The sharper $N-1$ event count also holds because each weight product is the character indexed by the bitwise XOR, and every nonzero XOR arises. With $u=2\sqrt{nN}$, the coarse union costs at most $e^{-5n}\le N^{-5}$, since $2N^2\le e^{3n}$. As $W\le N$ deterministically,
$$
\mathbb E W\le 2\sqrt{nN}+N e^{-5n}\le3\sqrt{nN}.
$$
Consequently $a^2\mathbb E W\le 3/(100\sqrt{nN})\le 1/\sqrt N$. Use this expectation at each step in the telescoping sum. A simultaneous threshold across $M+1$ layers would cost an additional factor $M+1$.

The union interface is `ForrWalk.Concentration.measureReal_exists_le_card_mul`. Row, pair, and time events can be dependent. For the good-history cutoff $25n\sqrt N$ used in `GoodHistory.lean`, the unrelaxed per-pair exponent is $-1250n^2$. The good-history complement theorem bounds the two failure probabilities by $2N e^{-12n}$ and $2N^2 e^{-12n}$, respectively, on the product of a common centered probability law supported in $[-1,1]$. The first exponent is rounded from $-25n/2$.

## Maximal bound for the right cube

Use the unstopped, independent first-coordinate processes $X_{k,i}$, and form $Y_k=AX_k$. Suppose $X_{k,i}$ are martingales bounded by one in absolute value. Fix a row $x$ and let $B_k$ be the event that $|Y_{j,x}|\ge r$ for some $j\le k$. Set $F(y)=e^{\lambda y}+e^{-\lambda y}$ for $\lambda>0$, and $D_k=\mathbb E[\mathbf1_{B_k}F(Y_{k,x})]$. For each past, $\mathbb E[e^{\pm\lambda (Y_{k+1,x}-Y_{k,x})}\mid\mathrm{past}]\ge1$ by $e^z\ge1+z$ and mean-zero increments. Thus the previous-hit contribution at step $k+1$ is at least $D_k$. On $B_{k+1}\setminus B_k$, $F(Y_{k+1,x})\ge e^{\lambda r}$. Since $Y_0=0$, induction gives $e^{\lambda r}\Pr(B_M)\le D_M\le\mathbb EF(Y_{M,x})$. Apply the fixed-time MGF at $M$ and choose $\lambda=r/\epsilon$. After a union over rows, the probability of any hit by time $M$ is at most $2N e^{-r^2/(2\epsilon)}\le1/N$ for $r=1/2$. The proof uses one-step averaging and induction, so it also works directly with finite uniform averages.

To evaluate the polynomial inside the cube, freeze the **entire** pair $(X_k,Y_k)$ at the first right-coordinate hit at threshold $r=1/2$. Keep the original independent processes defined at all times for the concentration argument. If each left increment has magnitude at most $h$ and $Na h\le1/2$, every right increment has magnitude at most $Na h$. At the first hit the new right point is therefore still in $[-1,1]^I$. Before a hit the pair has first block $X_k$ and second block $AX_k$. After a hit it has zero increments. The unstopped transform itself can leave $[-1,1]^I$, so only use the cube estimates below at points of the frozen process.

## Multilinear estimates and the exact endpoints

Let $C=\mathrm{mlEval}(c)$ on $J=I\oplus I$. At $z\in[-1,1]^J$, take independent signs $b_i$ with probabilities $(1\pm z_i)/2$, and denote this product law by $P_z$. For any square-free monomial, its average under $P_z$ is its value at $z$, by factoring the product. Consequently $|C(z)|\le1$, $\mathrm{unifExp}(C)=C(0)$, and
$$
\mathrm{forrExp}(C)=\mathbb E_{f\ \mathrm{uniform}} C(f,\operatorname{trnc}(Af)).
$$
For the last equality apply the product average to the right block conditional on each left sign table. The normalizing cardinalities are $\# I=2^n$, $\#(I\oplus I)=2N$, and $\#(\kappa\to\mathrm{Bool})=2^{\#\kappa}$. The law $P_z$ and these facts can all be expressed as finite sums over Bool-valued functions.

For $U\subseteq J$, let
$$
q_U(z)=\sum_{S\supseteq U}c(S)\prod_{i\in S\setminus U}z_i.
$$

### Weighted bound on the quadratic coefficients

For any $z\in[-1,1]^J$, choose a random restriction by fixing each $i$ with probability $|z_i|$ to the sign of $z_i$, leaving it free otherwise. The choices are independent. Put $p_i=1-|z_i|$. The expected $U$-Fourier coefficient of $C\circ\mathrm{restr}_\rho$ is $(\prod_{i\in U}p_i)q_U(z)$. A monomial indexed by $S$ survives averaging against the $U$-character only when $U\subseteq S$ and every index of $U$ is free. Each variable in $U$ then contributes the square of its uniform sign. For $i\in S\setminus U$, the uniform evaluation of a free variable contributes mean zero and the fixed sign contributes mean $z_i$. Take absolute values using the triangle inequality inside each expectation, sum over $U$, and use the hypothesis on each restriction. This gives
$$
\sum_{|U|=2}\left|\left(\prod_{i\in U}p_i\right)q_U(z)\right|\le t.
	ag{1}
$$
This includes cube faces, where $p_i=0$ for boundary coordinates. The drift estimate below bounds each increment covariance by a common factor times $p_i p_j$.

For arbitrary $z,d$, the exact expansion is $C(z+d)=\sum_U q_U(z)\prod_{i\in U}d_i$, by distributing the finite products. At $|z_i|\le1$, $|d_i|\le\eta\le1$, all terms with $|U|\ge3$ have total absolute value at most $R\eta^3$, where $R=2^{|J|}\sum_S |c(S)|$. Expand back over $S$, bound each product by $\eta^3$, and count at most $2^{|J|}$ choices of $U$. Also, two cube evaluations of $C$ differ by at most their $\ell^1$ distance. To see this, vary the coordinates one at a time. The partial slope at fixed other coordinates is half the difference of the two endpoint evaluations, hence has absolute value at most one.

## Slack-scaled walk, with an exact cube target

Take iid bounded symmetric noises $V_{k,i}\in[-1,1]$ of second moment $v_0>0$, independent of the past. Set $X_{0,i}=0$, $s_{k,i}=1-|X_{k,i}|$, and $\Delta X_{k,i}=h s_{k,i}V_{k,i}$, with $0<h\le1$. Put $v=h^2v_0$. This covers clipped standard Gaussian noises with $V=\operatorname{trnc}(G)$. Its second moment is positive because $\operatorname{trnc}(G)=0$ exactly when $G=0$, and $G$ has variance one. For $V=\pm1$ it has a finite uniform sample space and $v=h^2$. Each first coordinate stays in $[-1,1]$, and conditional increments have mean zero and independent components. The unstopped coordinates are iid at any fixed time. The pair is frozen at the right threshold as above.

On an unfrozen history write $z=(X_k,AX_k)$. The right slacks $p_x=1-|Y_{k,x}|$ exceed $1/2$. A left slack equals $s_{k,i}$. Off-diagonal covariances of the increments, conditional on that past, are as follows.

| Pair | Covariance | Bound after division by the slacks |
| --- | --- | --- |
| distinct left indices | $0$ | $0$ |
| left $i$, right $x$ | $v s_{k,i}^2 A_{xi}$ | $2va$ |
| distinct right $x,x'$ | $v a^2\sum_i\chi_x(i)\chi_{x'}(i)s_{k,i}^2$ | $4va^2 W_k$ |

If a left slack is zero, its increment is identically zero, so use the inequality $|\operatorname{Cov}(d_i,d_j)|\le (p_i p_j)v(2a+4a^2W_k)$ directly without dividing. With (1), the conditional quadratic contribution is bounded in absolute value by $tv(2a+4a^2W_k)$. The linear contribution vanishes. Frozen histories have zero drift. Average the bound over all histories using the unstopped $W_k$ and its nonnegativity. Since $a\le1/\sqrt N$ and $a^2\mathbb EW_k\le1/\sqrt N$, the expectation of the entire quadratic term at a step is bounded by $6tv/\sqrt N$.

For endpoint control, put $s=1-|X_{k,i}|$. If $X_{k,i}\ge0$ then $s_{k+1,i}\le s(1-hV_{k,i})$, by $|x|\ge x$. If $X_{k,i}<0$, use $s(1+hV_{k,i})$. For $|u|\le1$ the identity
$$
1+u/2-\sqrt{1+u}=\frac{u^2}{2(1+\sqrt{1+u})^2}\ge u^2/18
$$
uses $\sqrt{1+u}\le2$. Taking the conditional average gives $\mathbb E\sqrt{s_{k,i}}\le (1-v/18)^k\le e^{-vk/18}$. At time $M=\lceil 90n/v\rceil$ round each $X_{M,i}$ to a sign $F_i$ with conditional mean $X_{M,i}$, using independent rounding across coordinates. These signs are unconditionally iid fair because the coordinate processes are independent and have mean zero. Conditional expected absolute rounding error is $1-X_{M,i}^2\le2\sqrt{s_{M,i}}$. For the finite Rademacher version, a simpler alternative is to round to the nearer sign and resolve ties with an independent fair bit. Symmetry still makes the signs iid fair, and then the absolute error is exactly $s_{M,i}$.

On histories with no hit, compare $C(X_M,AX_M)$ to $C(F,\operatorname{trnc}(AF))$. Truncation is 1-Lipschitz and is the identity on $AX_M$ on this event. Using the cube $\ell^1$ bound, the expected difference there is bounded by $2N(1+Na)e^{-vM/18}\le4N^2 e^{-5n}\le4/N$. The absolute difference on a hit is at most two, adding at most $2/N$ to the expected error.

Take $D=1+Na$ and choose $h>0$ sufficiently small that $Dh\le1/2$ and $R D^3(90n/v_0+1)h\le1/\sqrt N$. This is possible for each fixed $n,c$. Since $|d_i|\le Dh$ and $M\le90n/(h^2v_0)+1$, the accumulated expansion remainder is at most $1/\sqrt N$. The time and mesh are finite, with $Mv\le91n$. Summing the step bounds and endpoint errors gives
$$
|\mathrm{forrExp}(C)-\mathrm{unifExp}(C)|
\le 546nt/\sqrt N+7/\sqrt N
\le \frac{553}{\log 2}\,\max(t,1)\,\frac{\log N}{\sqrt N}.
$$
Thus the slack walk with Rademacher increments is a finite proof of the exact theorem. It uses the same mask as the clipped-Gaussian version.

## Lean implementation choices

1. Use `Fin k → (I → Bool)` for finite histories in the Rademacher version. Decomposing a length-$k+1$ history into its prefix and last layer proves the one-step expectation identity. Transposing the two finite function indices shows independence across coordinate histories. For a clipped-Gaussian implementation the same independence statement follows from the product law and measurable coordinate maps.
2. Prove the product expectation identity once and apply it to the two exact endpoints, the random restriction identity (1), and product-form tail or independence reasoning as needed. For (1), represent a restriction by independent free/fixed flags with coordinate probabilities $p_i,1-p_i$. Expand on each monomial and then sum. This also handles coordinates with $p_i=0$ and $z_i=0$.
3. Define $q_U$ by the finite sum above and use `Finset.prod_add` for the expansion. A formal proof can bound the remainder before changing the sum order by pairs. Use the finite Hoeffding theorem already exposed by `HasSubgaussianMGF.sum_of_iIndepFun` via the companion interface for the general measure-space route. For a purely finite averaging route, the exponential chord bound on $[-1,1]$, `Real.cosh_le_exp_half_sq`, and finite product averages give the same estimates.
4. Formalize the maximal bound via the scalar recurrence for $D_k$. It avoids a stopping-time type and works identically on finite prefixes or with conditional expectations. Use the active event in the one-step drift and apply concentration under the original law.
5. Use a tiny rational $h=1/m$ if convenient, then pick $m$ by the Archimedean property. For $v=h^2$ take $M=90n m^2$, simplifying the arithmetic and avoiding a ceiling.

## Grid absorption and its limitation

In the additive grid walk, each coordinate moves by a fair `±1` on the integer range $[-m,m]$ and freezes at an endpoint. Set $X=L/m$, $h=1/m$. Its left increments have conditional variance $h^2U_i$ for $U_i=\mathbf1_{\{|X_i|<1\}}$. These are iid active indicators across the underlying left histories at each fixed time. Hence exactly the mask concentration bound in the first section applies to $U_i$. Moreover the expected squared position increases by $h^2\Pr(U_i=1)$ at each step. With blocks of $2m^2$ steps, monotonicity of the active event and
$$
\mathbb E X_{s+2m^2,i}^2-\mathbb E X_{s,i}^2\le\Pr(U_{s,i}=1)
$$
show that the active probability at least halves each block. After $2n$ blocks the probability that any coordinate is still active is at most $1/N$. Filling unabsorbed coordinates with independent fair signs produces iid fair signs by symmetry and independence. The right exit bound also applies.

There is a drift obstruction for this additive mesh. A left $i$ can be one mesh point from its boundary, so $p_i=h$ while its left-right covariance still has magnitude $h^2 a$. Dividing by $p_i$ in (1) gives order $ha$ per step, too large over $O(n/h^2)$ steps. Shrinking the additive mesh therefore does not close the above proof. The slack walk supplies the missing factor via its squared slack and also retains the Walsh mask concentration. Its Rademacher version keeps the finite-history implementation and yields the stated exact theorem.
