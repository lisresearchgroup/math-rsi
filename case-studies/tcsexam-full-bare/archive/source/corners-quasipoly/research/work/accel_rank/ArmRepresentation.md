# Difference fibers impose an exact arm representation cost

Let A be a nonempty set in G², δ=|A|/|G|², and K any field. Write x,y for a base, x′=x+h and y′=y+h for its shifted coordinates, and z′=x+y+h. An exact acceptor is a K-valued function Φ that is nonzero at h=0 for every selected base in A and vanishes for h≠0 at those bases. Its values at bases outside A are unrestricted. For corner-free A, multiplying the two exact arm indicators gives such a function. All bounds below apply to any exact acceptor, whether or not its individual factors are arm indicators.

## A sharp lower bound in the original pair coordinates

Suppose on the shift relation the acceptor has the representation

\[
\Phi=\sum_i H_i(x',y)V_i(x,y').
\]

There are no sign restrictions, no separate support restrictions on H_i or V_i, and cancellation between summands is allowed. Then

\[
\sum_i \operatorname{rank}_K(H_i)\operatorname{rank}_K(V_i)\ge
\max_t |D_t|\ge \delta |G|,
\qquad D_t=\{x:(x,x+t)\in A\}.
\]

Indeed, restrict the base to (x,x+t) and put h=u−x for u,x∈D_t. This gives (x′,y′,z′)=(u,u+t,u+x+t). The resulting matrix with rows u and columns x is diagonal and invertible. The ith summand in this matrix is the Hadamard product of the restriction of H_i to D_t × (D_t+t) and the transpose of the corresponding restriction of V_i. Its rank is at most the product of the two original ranks, by expanding both matrices as sums of rank-one matrices. Rank subadditivity gives the claim, and averaging uses that the difference fibers partition A.

The cost is sharp even for actual corner-free bases. Let G=K₀ × L₀ be a product of finite abelian groups and A={(x,x):x∈G}. Choose H(u,y) to test equality of the K₀-coordinates and V(x,v) to test equality of the L₀-coordinates. Each test can admit many false positives. On a diagonal base their product is 1 exactly when the shift vanishes. The ranks are |K₀| and |L₀| over every field, and their product is |G|, equal to |D₀|. In particular the two ranks can both be √|G| for balanced factors.

The same restriction shows that even representing Φ as Σᵢ L_i(x′,y′)R_i(x,y) requires at least δ|G| terms. Here each summand becomes the outer product L_i(u,u+t) R_i(x,x+t). This allows arbitrary coupling between the two shifted coordinates, together with arbitrary coupling of the base coordinates.

## Consequences for the low ordinary rank version

Apply the lower bound to H=V=1_A for corner-free A. If R is the rank of the original adjacency matrix, then R²≥δ|G| over every field. The same inequality holds for the matrix of A in the pair coordinates (x,x+y) and (y,x+y). To see this, the set in coordinates (x,−x−y) is again corner-free. A corner at (x,q) with step h in these coordinates gives the three original points (x,y), (x+h,y−h), (x,y−h), which form a corner based at (x,y−h). The corresponding assertion for (y,−x−y) follows by swapping x and y. Negating the sum coordinate just permutes columns.

For G=F_p^d, the previous estimate δ≤4 R² exp(−d/50) is implied by R²≥δ p^d and hence is vacuous for every corner-free A, including sets of very small density. Counting one original-arm factor for an X or Y slice, no factor for a Z slice, and both for a W slice improves the formal estimate to

\[
\delta\le (1+2R)e^{-d/50}+R^2e^{-d/25}.
\]

The W term alone is at least δ, so this improvement is also vacuous. A mixed-coordinate strategy can use 1_A(x′,y) and 1_A(z′−y′,y′), which are equal to the two original indicators on the shift relation and use disjoint mode pairs. It therefore needs only one ordinary rank multiplier for each slice. If Q is the adjacency rank in the (y,x+y) chart, the resulting bound is δ≤(R+2Q)e^{-d/50}+Re^{-d/25}. The R term alone is at least δ, since R≥√(δp^d) and δ≤1. The symmetric mixed-chart estimate is vacuous for the same reason. These ordinary rank consequences leave open other exact acceptors in mixed charts.

## Allowing factors in the shifted sum or either shifted coordinate

For a function f:G→K define its translation rank to be τ(f)=rank_K(f(u+x))_{u,x∈G}. Suppose Φ has an exact separated representation over the arithmetic relation,

\[
\Phi=\sum_{i=1}^C a_i(x')b_i(y')c_i(z')d_i(x,y).
\]

Then each of Σᵢτ(a_i), Σᵢτ(b_i), and Σᵢτ(c_i) is at least δ|G|. For c_i, use the difference fiber and the same restriction as above. Each summand becomes the translation matrix c_i(u+x+t), restricted to D_t and scaled in the rows by a_i(u)b_i(u+t), and in the columns by d_i(x,x+t). A translation of the argument permutes the indices of the full matrix, so the rank cost is at most τ(c_i).

For b_i, choose a horizontal fiber {x:(x,t)∈A} and use h=u−x. The shifted coordinates are now (u,t+u−x,t+u). The same argument gives the bound by Σᵢτ(b_i), since reversing one coordinate permutes a full translation matrix. For a_i, take a vertical fiber {y:(t,y)∈A} and use h=u−y. Its shifted coordinates are (t+u−y,u,t+u), giving the bound by Σᵢτ(a_i). Each family of fibers partitions A, so each has a fiber of cardinality at least δ|G|. The argument applies independently to each of the three modes. For the c_i bound alone, the product a_i(x′)b_i(y′) may be replaced by an arbitrary joint factor L_i(x′,y′).

In particular, for G=F_p^d over K=F_p, suppose that each c_i has reduced polynomial degree at most s·d(p−1), where 0≤s<1. Substituting u+x preserves the total degree bound, including after reduction in each variable. Each monomial has degree at most (s/2)d(p−1) in u or in x, so grouping by a low-degree monomial in either block gives

\[
\tau(c_i)\le 2p^d\exp\bigl(- (1-s)^2 d/2\bigr).
\]

Here the monomial count is the lower tail for d independent uniform normalized exponents in [0,1], by Hoeffding. Thus C≥(δ/2)exp((1−s)^2d/2), and the same separate statement holds for a_i and b_i. This prevents moving the exact arm cost to one of these modes by a decomposition with both few terms and uniformly low additive degree in that mode. Unrestricted single-mode factors remain possible, as the example below shows.

The original-chart obstruction cannot be extended to arbitrary mixed-coordinate acceptors. For the same diagonal A in characteristic two, every base has x+y=0, so Φ=1_{z′=0} is an exact acceptor of separated width one. The shifted-sum factor has translation rank |G|. The lower bounds for the shifted-coordinate factors still hold, since the other two factors may be taken constant only if the relevant fibers have size one. More precisely, the statement for a_i and b_i is at least the maximum vertical and horizontal fiber sizes, respectively. For diagonal A these sizes equal δ|G|=1, and the difference fiber has size |G|.

## Robustness on one fiber

If a fiber has m diagonal entries retained and the resulting m-by-m matrix has E nonzero off-diagonal entries, then the same rank argument forces separated width or total product-of-ranks cost at least m²/(m+2E). Join two indices if at least one of the corresponding off-diagonal entries is nonzero. A random ordering yields an independent set by taking every index earlier than all its neighbors. Its expected size is Σ_v 1/(1+deg v)≥m²/(m+2E), by Cauchy–Schwarz. On that independent set the submatrix is diagonal and invertible. This version is field-independent and permits arbitrary magnitudes for the errors.

Over the real or complex field, for diagonal entries all equal to 1 and mean-square off-diagonal magnitude ε², the corresponding bound is m/(1+(m−1)ε²). Indeed |tr M|≤Σ_j σ_j(M)≤√rank(M) ‖M‖_F, using the singular values σ_j. This is a bound on the profile of errors on the difference fiber itself. Average error under an ambient input law need not control that profile.

Lean checked the rank step and its specialization to corner-free product filters over arbitrary fields, with axioms `propext`, `Classical.choice`, and `Quot.sound`. FiberCost.lean (`FiberCost.lean`) · Check output (`fiber-check.log`) These representation barriers do not give a density bound for arbitrary A, and do not rule out an exact mixed-coordinate acceptor with high-translation-rank factors or a proof using controlled inexact acceptance.
