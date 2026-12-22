# Exact isolated rectangles and stationarity

A finite calculation using the corner-free support, the same laws M and S, and exact factor optimality. This gives a cutoff-free inequality on the actual reference mass of a family of rectangles. One sparse rectangle, even with a perfectly independent reference pair, cannot give the desired contradiction.

## Isolating one or several fibers

Use the additive coordinates X=x, Y=y, Z=x+y. Let B be the support of M, a subset of the additive representation of A. For a center x in the first part, define
\[
 U_x=\{y:(x,y,x+y)\in B\},\qquad V_x=\{z:(x,z-x,z)\in B\}.
\]
For a point in B whose (Y,Z) pair lies in U_x times V_x, the first coordinate equals x. Indeed writing the point as (x',y,z) gives (x,y),(x',y),(x,z-x) in A and a common step d=x'-x=z-x-y. Thus
\[
 M_{YZ}(U_x\times V_x)=\mu_X(x).
\]
This argument applies with any part as center, by the exact triangle-support criterion. It needs the support property only and includes boundary laws.

For a nonempty center set I, put U_I=intersection over x in I of U_x and V_I=union over x in I of V_x. Then
\[
 M_{YZ}(U_I\times V_I)\le \mu_X(I).
\]
Every pair from this rectangle lies in at least one of the individual star rectangles, so its lift has center in I. The assertion also holds with the intersection and union interchanged.

## Bounds from full stationarity

Write r=1/(1-theta). For any pair rectangle U times V put a=mu_Y(U), b=mu_Z(V), m=M(U times V), and s=S(U times V). Exact product-tilt optimality implies
\[
 a-m\le (a-s)^{1/r},\qquad b-m\le (b-s)^{1/r}.
\]
Apply it to U times the complement of V and to the complement of U times V. Consequently
\[
 s\le \min\{a-(a-m)^r,\ b-(b-m)^r\}
   \le rm+(r-1)\min\{a\log(1/a),b\log(1/b)\}.
\]
For the last line use the tangent estimate (a-m)^r >= a^r-r a^(r-1)m and 1-a^(r-1) <= (r-1) log(1/a), with zero terms defined by continuity.

A different bound follows from the Hessian. For h=phi(Y)+psi(Z), the second derivative of the log objective along the density tilt exp(t h), normalized against S, is
\[
 (1-\theta)^2\operatorname{Var}_M(h)
 -(1-\theta)\operatorname{Var}_S(h)\le0.
\]
The one-coordinate variance terms agree under M and S. Applying this to arbitrary real multiples of phi and psi, positivity of the resulting 2 by 2 quadratic form gives
\[
 \left|\operatorname{Cov}_S(\phi,\psi)
  -(1-\theta)\operatorname{Cov}_M(\phi,\psi)\right|
 \le \theta\sqrt{\operatorname{Var}_{\mu_Y}(\phi)
                         \operatorname{Var}_{\mu_Z}(\psi)}.
\]
In particular
\[
 s\le (1-\theta)m+\theta ab+
    \theta\sqrt{a(1-a)b(1-b)}.
\]
All bounds apply to a one-star test with m=mu_X(x) and to the union-intersection test with m at most mu_X(I). There is no pair likelihood cutoff in the bounds.

For example, suppose the reference gives a particular such rectangle s>=kappa ab, and m is negligible compared with ab. The complement estimate rules out b bounded below by a positive constant whenever theta log(1/a) is sufficiently small, and symmetrically with a and b exchanged. At s=ab and a=b=d the Hessian only requires (1-theta)(d^2-m)<=theta d(1-d). On roughly uniform sparse rows, d can be exponentially small in L and no inverse-polynomial theta is contradicted.

## Single-rectangle obstruction even to arbitrary two-coordinate tilts

Let both pair marginals be Bernoulli(d) with 0<d<=1/2 and let S be their product. Define M by
\[
 M(1,1)=0,\quad M(1,0)=M(0,1)=d,\quad M(0,0)=1-2d.
\]
Thus the missing rectangle has \(S\)-mass \(d^2\) and side masses \(d\). For \(1<r\le2\) and \(d\le(r-1)^2/8\), this pair obeys the exact global two-coordinate tilt inequality
\[
 E_M[u(Y)v(Z)]\le \big(E_S[u(Y)^r v(Z)^r]\big)^{1/r}
\]
for every nonnegative \(u\) and \(v\).

To see this, by homogeneity assume both functions have mean \(1\) in their respective marginals. Write \(t=u(1)-u(0)\) and \(t'=v(1)-v(0)\). Then the left side is \(1-d^2tt'\). If \(tt'\ge0\) the right side is at least \(1\) by Jensen. Otherwise exchange the axes so \(t\ge0\ge t'\). Now \(u\le1/d\) and \(v\le1/(1-d)\), since their larger values occur on atoms of masses \(d\) and \(1-d\), respectively. If \(0\le f\le K\) and \(E f=1\), Taylor's lower bound on \(w^r\) at \(w=1\) and the mean value upper bound on \(\|f\|_r^r-1\) give
\[
 E f^r-1\ge \tfrac12r(r-1)K^{r-2}\operatorname{Var}f,\qquad
 E f^r-1\le rK^{r-1}(\|f\|_r-1).
\]
This remains valid at zero by continuity. Hence the two norm gains sum to at least
\[
 \tfrac12(r-1)d^2(1-d)t^2+
 \tfrac12(r-1)d(1-d)^2(t')^2
 \ge (r-1)d^{3/2}(1-d)^{3/2}t|t'|.
\]
This dominates d^2t|t'| by the assumed parameter range. The product of the norms is at least 1 plus the two gains. An arbitrarily small positive M mass in the rectangle is also possible by mixing M with S, since the inequality is linear in M and holds for S by Hölder.

This is a pair-law obstruction to using just one isolated rectangle with the entire pair test. It does not realize all the simultaneous additive stars of a corner-free set.

## Remaining issue

Need a way to combine many isolated rectangles using their arithmetic translations, obtaining a deficient product rectangle with one side of substantial mass and the other of mass at least exp(-poly(L)), or a test that benefits collectively from all deficits. The union-intersection family is exact, but selecting enough stars to cover a positive mass on one axis can leave their common neighborhood far below this scale. On this route, lower reference mass on the chosen rectangle also must be proved. No typical pair-likelihood bound or quantitative corners estimate follows here.
