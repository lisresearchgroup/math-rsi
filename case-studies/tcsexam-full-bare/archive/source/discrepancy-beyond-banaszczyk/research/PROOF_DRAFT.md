# Proof by row scales and a column potential

Use L=log n, k>0, b=128, H=512 and s*=256L. Keep x in the box [-1,1]^n and fixed coordinates at endpoints. J is the live set, N=|J|. For row i, R_i is its original support, s_i=|J∩R_i|, z_i=∑ A_ij x_j, and E_i=∑ A_ij²(1−x_j²) lies in [0,s_i]. Big rows with s_i>8k are held at z_i=0 with p_i=2. Rows with s_i≤s* retire with p_i=0 once released from the big regime. Their fixed-coordinate row sum in absolute value plus active support size is nonincreasing thereafter, by the triangle inequality on newly fixed coordinates.

A nonbig, nonretired row starts a stage at S=s_i and a=z_i. In the stage S/2<s_i≤S. Put w=S/(8k), λ=1/(4b√S), T=Hk/S. With σ=±1, the two signed terms φ_σ=(w/2)exp(bλ² E_i+σλ(z_i−a)) sum to p_i. When an accepted phase endpoint has p_i=T and the stage continues, hold z_i constant for the rest of that stage. Then p_i≥T/2 because exp(bλ² E_i) lies between 1 and 2. The stage resets at s_i≤S/2 or retires at s_i≤s*. On reset new p_i≤2s_i/(8k)≤w≤old p_i. Release from big and retirement also do not increase p_i.

Set q_j=(∑_{i:j∈R_i} p_i)/k for every original column, and F=∑_j exp(L q_j). Initially q_j≤2, so F≤n exp(2L)=exp(3L), and nonincrease of F implies all q_j≤3. Double counting gives ∑ p_i s_i≤3kN. Each big row contributes more than 16k and each locked row contributes at least Hk/4≥16k. The total number of held rows is at most 3N/16.

## Direction estimate

At a point x with the current free coordinates strict, r denotes a signed label of a stage row. Write φ_r for its term, g_rl=σ_r A_il−2bλ_r A_il²x_l for l∈J. Then |g_rl|≤2 and g_rl=0 off R_r. For u on J, the term along x+tu is φ_r exp(tλ_r(g_r·u)−t²bλ_r²∑_{l∈J∩R_r}u_l²). Let h_j=exp(Lq_j), μ_r=∑_{j∈R_r} h_j, α_r=φ_r λ_r² μ_r/k>0, D_l=∑_{r:l∈R_r}α_r and v_l=√D_l u_l. Define

    B_rl = √α_r g_rl / √D_l
    C_jr = 1[j∈R_r] √(L h_j) φ_r λ_r / (k √α_r).

Zero denominators for B correspond only to coordinates in no stage support. Along any u, the second derivative equals

    F''(0)/L = ||Bv||² + ||CBv||² − 2b||v||².

The first derivative is linear in u. The squared Frobenius norm of B is ≤4N by summing columnwise. The squared Frobenius norm of C equals L∑_r φ_r/k by summing over the original columns and cancelling μ_r and α_r. This is ≤3LN/s*≤N/64 since ∑ φ_r s_r≤3kN and s_r>s*.

For a real matrix M and t>0, there is a subspace of codimension d with dt≤||M||_F² on which ||Mu||²≤t||u||². Greedily choose orthogonal unit vectors violating the inequality. By Bessel the sum of their squared image norms is at most ||M||_F². Use t=64 for B and t=1 for C. Impose their at most N/16 and N/64 constraints on v and Bv. Also annihilate the first derivative, big rows, and locked rows. For N≥4 the total is ≤N/16+N/64+1+3N/16<N. Some nonzero u obeys the constraints. If v≠0, then F''(0)/L≤(128−2b)||v||²<0. If v=0, u vanishes on every stage support, so F is constant. Together with vanishing first derivative this supplies local feasibility in both signs.

## Phase, discrepancy budget, and termination

Maximize squared norm on the compact set formed by the current cube face, preservation of locked and big row values, F≤its phase-start value, and p_i≤T for unlocked rows. The current point is feasible. If the maximizer has no new endpoint or newly hit barrier, the direction estimate and continuity give small feasible moves of both signs. One increases the squared norm, a contradiction. Use the maximizer, then normalize row records by the new support sizes, locking any row hit at a barrier if it continues in the same stage. The free count strictly decreases or, if unchanged, the locked count strictly increases. This terminates, with the remaining <4 coordinates rounded at cost at most 6 per row.

For stage discrepancy, let K₀=70000, B₀=24K₀, R(S)=√√(8kS). Keep the anchor invariant |a|+8K₀R(S)≤B₀√k. At release z_i=0 and S≤8k, so R(S)≤√(8k)≤3√k. From p_i≤T before locking and unchanged z_i afterward, exp(λ|z_i−a|)≤2T/w. With r=(8k/S)^(1/4)≥1, the right side is 128r⁸. Its log is ≤136r by log r≤r−1 and log 128≤127. Thus |z_i−a|≤136·4b·√S r≤K₀R(S). On halving, R(S')≤(7/8)R(S) since (7/8)^4≥1/2, and the invariant persists with a'=z_i. Nonretired rows have discrepancy ≤B₀√k. At retirement their absolute fixed part plus size is ≤|z_i|+2s_i≤B₀√k+512L, then remains bounded. After final rounding the uniform bound is B₀√k+512 log n+6. With c=1, log n≤√k and k≥1 imply C=B₀+518.
