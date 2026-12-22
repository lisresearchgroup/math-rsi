# An adaptive exponential barrier with two Frobenius estimates

This is an independent derivation from the Bare input. It supersedes the weaker bound and open bottleneck in PROGRESS.md. The local proof is deterministic. In particular there is no probability space, covariance fixed point, SDE, or need for equal progress of distinct columns.

## State and potentials

Assume k>0. Write L=log n>0. Let x belong to the cube, let V be the coordinates j with |x_j|<1, and let N=|V|. The original support of row i is S_i^0 and its live size is s_i=|S_i^0∩V|. Let z_i=∑_j a_ij x_j and E_i=∑_j a_ij²(1−x_j²). Entries in {0,±1} give 0≤E_i≤s_i.

Fix b=128, q_max=e+1, H≥128 e q_max, and D≥128 q_max. The small cutoff is D L. Rows at or below the cutoff are retired and p_i=0. The eventual discrepancy change of a retired row is at most 2s_i, because only its still-live coordinates can ever change again. A row with s_i>8k that is not retired is protected and p_i=e, and its linear form stays at zero from initialization. All other rows have a level ell determined by S_ell/2<s_i≤S_ell where S_ell=8k·2^(−ell). They remember their row sum z_i^0 at the start of the level and use

[
p_i=e^{-ell}exp(blambda_i^2 E_i)cosh(lambda_i (z_i-z_i^0)),
qquad
lambda_i=(4bsqrt{S_ell})^{-1}.
]

For these rows, S_ell≥s_i≥1, so 2b λ_i≤1/2 and b λ_i² E_i≤1. A newly entering level starts with p_i between e^(−ell) and e^(1−ell); the change of level cannot raise p_i because the old p_i was at least e^(−ell_old) and ell≥ell_old+1. Release from a big row cannot increase p_i either. Retirement decreases it to zero. Mark a nonfrozen level row frozen when p_i first meets T_i=Hk/S_ell, and keep z_i fixed until a level change or retirement. Since 0≤bλ_i² E_i≤1, a frozen level row always has p_i≥T_i/e, even after E_i changes. Initialization after a level transition is strictly below T_i since T_i≥H/8>e.

For every original column j, including already fixed columns, set q_j= (1/k)∑_{i:j∈S_i^0}p_i, and F=∑_j exp(L q_j). At initialization each p_i≤e, hence each q_j≤e and F≤n exp(L e). Preservation of this bound implies q_j≤q_max. Each live column sees at most k row incidences, and summing q_j over the live columns yields ∑_i p_i s_i ≤ q_max k N.

For each state the big row count is less than N/8, by the raw incidence count ∑_i s_i≤kN. A frozen level row has p_i s_i>H k/(2e), so there are fewer than N/64 frozen level rows by the preceding weighted incidence bound. Both classes of rows will give one linear equation each to the rounding direction.

## Local curvature computation

Keep all row modes, centers, levels and hard constraints fixed for a rounding phase. Split each nonretired nonbig level row into two signed terms h=(i,σ), σ∈{−1,1}:
[
p_h=(e^{-ell}/2)exp(sigmalambda_i(z_i-z_i^0)+blambda_i^2 E_i),
qquad
g_{h u}=sigma a_{iu}-2blambda_i a_{iu}^2 x_u.
]
Thus p_i=p_(i,+)+p_(i,−), each p_h>0, and |g_hu|≤3/2 with g_hu=0 outside the row support. A line x+t d with d zero off V transforms p_h into
[
p_hexp(tlambda_i sum_{uin V} g_{hu}d_u - blambda_i^2 t^2 sum_{uin V} a_{iu}^2 d_u^2).
]
This follows by expanding the square defining E_i. Retired and big-row potentials are constant during the phase.

Write θ_j=exp(L q_j), μ_h=∑_{j∈S_i^0}θ_j>0, α_h=p_h λ_i² μ_h/k, and D_u=∑_h α_h a_iu². For d supported on V write w_u=√D_u d_u. Define a matrix B from live columns to signed rows by B_hu=√α_h g_hu/√D_u with value zero in a zero-D column. Define a matrix C from signed rows to original columns by C_jh=0 off incidence, and C_jh=√(L θ_j) p_h λ_i/(k√α_h) on incidence. Direct differentiation on the line gives
[
F''(0)/L = |Bw|_2^2 + |CBw|_2^2 - 2b|w|_2^2.
]
Indeed each q_j'' contributes the square of the row directional derivative minus twice its quadratic energy cost; summing θ_j introduces μ_h and produces the B and D terms. The term L∑_j θ_j q_j'(0)^2 is the square of CBw. A zero-D coordinate has a_iu=g_hu=0 for every signed row, so it gives no missing term. The first derivative F'(0) is linear in d.

The diagonal definition gives ∑_(h,u) B_hu²≤(9/4)N. Squaring the entries of C and summing over j gives for each h the value L p_h/k, since its row incidence weights sum to μ_h. Every signed row has s_i>D L, so
[
|C|_F^2 = (L/k)sum_h p_h
le sum_h p_h s_i/(Dk)le q_{max}N/D le N/128.
]

## Direction and progress

For any real matrix T and `a>0`, one can force (|Ty|^2le a|y|^2) by adding at most (|T|_F^2/a) linear equations in y. To see it, greedily pick unit vectors successively orthogonal to the previous choices whenever a violating vector exists in their orthogonal complement. Their images have squared norms exceeding a. The sum of these squared norms is at most the Frobenius norm squared by applying Bessel to each row of T. The greedy process must stop as claimed. Its finite-dimensional proof needs no spectral theorem.

Apply this to B with a=64 in variables w, costing at most (9/256)N equations, and C with a=1 in variables Bw, costing at most N/128. Both pull back to homogeneous linear equations on d. Add the big and frozen row equations and F'(0)=0, making fewer than N equations if N≥4. Select nonzero d satisfying all. If w≠0, the previous identity and the two norm inequalities give F''(0)≤L(128−256)||w||²<0. If w=0, each coordinate moved has zero D and no signed row uses it, so F(x+t d)=F(x) for every t. In either case both signs of sufficiently small t keep F≤F(x), by the second derivative test in the first case.

For each phase, start at x and maximize ∑_j x_j² over the cube face of its already fixed coordinates, with the big and frozen linear forms fixed, the bound F≤F(x) for phase-start x, and p_i≤T_i for each currently nonfrozen level row. This feasible set is nonempty and compact; all potentials in it use the current phase's fixed choices. If an optimizer is interior on all live coordinates and strict in all nonfrozen thresholds, the preceding d gives a feasible segment around the optimizer. Indeed the cube and threshold inequalities are strict there and there are finitely many of them. Averaging the squared norms at ±t yields the initial squared norm plus t²||d||², contradicting maximality. Therefore the optimizer fixes a new coordinate or reaches some nonfrozen threshold. Fix coordinates at either endpoint, advance any triggered levels and retirement, then mark threshold rows that did not leave their current level. The potential never increases under these updates.

Every phase fixes a coordinate or freezes a row in its present level. There are only n coordinate fixes and finitely many row levels with s_i>0, and a row is frozen at most once per level. Thus the process stops. For N<4, round the remaining coordinates arbitrarily, which adds at most 6 to any row. One can instead notice D L≥4 with the given constants and retire every remaining row before the final rounding.

## Discrepancy sum

For any level row whenever its level ends, either it stayed below T_i or it froze at T_i and its z_i remained fixed afterwards. At threshold or level endpoint before freezing use (cosh(u)ge e^{|u|}/2) to get
[
|z_i-z_i^0| le (4bsqrt{S_ell})log(2Hk e^ell/S_ell)
le C_1sqrt k, 2^{-ell/2}(1+ell).
]
The constant is universal since S_ell=8k 2^(−ell). A row may skip levels, which only removes nonnegative estimates. The geometric series in ell is finite. Big rows contribute zero until release, and retired rows plus any final ≤3 rounding give at most 2D L+6. Thus the entire bound is (C_2sqrt k+C_3log n+6), which is (Csqrt k) under (kge (log n)^2) and n≥2, with a universal C. The signed ±1 entries are already incorporated in z_i, g_h and the energy.

## Lean checkpoint

Calculus.lean contains the independent one-dimensional calculation, including second derivative, line expansion, and the local energy step. The formal proof relies on Mathlib's second derivative test for a locally nonincreasing potential. Root and peer agents are handling the double-Frobenius combinatorial linear algebra, phase compact maximum, and state driver independently.

## Equivalent stage schedule used for formal development

The root's StateDefs and the peer's StageBudget use stage scale S equal to live size at stage entry and reset after 2s≤S. Each signed weight is S/(16k), so entering full potential is ≤S/(4k), old full potential is always ≥S/(8k), and therefore a halving reset is nonincreasing. The big placeholder is 2, and release is nonincreasing because new S≤8k. Global F≤exp(3L) gives q_j≤3 and weighted live incidence ≤3kN. A big held row pays at least 16k in p_i s_i and a locked stage pays at least 128k, giving the exact simpler held count ≤3N/16.

For a stage whose full potential is bounded by 512k/S, or whose bare potential is bounded by that threshold after locking, its displacement is ≤70000·(8kS)^(1/4), as established in the peer's StageBudget. This decreases geometrically under S halving. The explicit stage reserve maintained in the driver is |anchor| + (8·70000)(8kS)^(1/4) ≤ (24·70000)√k. When a row is locked the bare potential is unchanged by the fixed row sum; full potential is at least bare and at most twice bare. The lower locked charge and discrepancy upper therefore both persist without recording a freeze vector.
