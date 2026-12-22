# Arm transport preserving a prescribed joint partition law

Let G=F_p^d, A⊂G² corner-free, and P a probability law on A with a=D(P||U), U uniform on G². Fix arbitrary finite partitions of the x, y and z=x+y roles into respectively m_X,m_Y,m_Z classes, and set m=m_X m_Y m_Z. If
k ≥ ceil(300(a+log m+1)) and k≤d,
then for any k-dimensional subgroup H there exists a law of (base, shift) with base law P and shift v∈H such that:

- z+v remains in the same Z class as z.
- The shift is nonzero with probability ≥3/4.
- The law Q of an equally likely horizontal or vertical arm has the same **joint law of the three class labels** as P, and also the same individual exact x,y,z marginals.
- Q(A^c)≥3/8 and H(Q)≥H(P)−k log p, in Shannon entropy.

## Proof of the joint-law constraint

The convex-separation argument for [CoupledArms](../resume_root/CoupledArms.md) applies to the larger feature vector containing the three marginal indices and all joint class triples. Thus test an arbitrary real score
φ(x,y)=a_X(x)+a_Y(y)+a_Z(x+y)+b(i(x),j(y),l(x+y)).
Fix a base class triple (i,j,l). Restrict permitted shifts by z+v∈Z_l. The sum of the two arm scores, for bases of this class triple, has the form
u(x+v)+v_0(y+v)+2a_Z(z+v)+a_X(x)+a_Y(y),
where u(x')=a_X(x')+b(i(x'),j,l) and v_0(y')=a_Y(y')+b(i,j(y'),l). At zero shift the expression equals 2φ(x,y). Therefore the difference from zero shift separates in the three shifted vertex roles; the scores need agree only within this base class triple. The weighted unique-max rank bound applies in each affine product of H cosets, with the target z mask restricted to Z_l, and counts at most 4|H|²exp(−k/50) bases with no nonzero allowed shift of nonnegative payoff. Sum over cosets and the m class triples. Bad bases have U mass ≤4m exp(−k/50), so the event form of the entropy inequality bounds their P mass by 1/4 for the displayed k. The kernel given by choosing a nonnegative shift payoff outside the bad bases and zero shift inside has nonnegative expectation. Apply convex separation to the compact feasible kernels to accept zero difference for the entire feature vector simultaneously.

The escaping-mass and entropy calculations are those for [CoupledArms](../resume_root/CoupledArms.md). In particular each fixed arm and shift determine the base.

## Scope

The lemma rules out approximating a high-entropy corner-free P by a low-cost sufficient statistic that determines membership in A on all locally reachable arms. In particular, if A were a union of joint classes for these three partitions, preserving the joint class law would force Q(A^c)=0. There is no general bound on the needed partition size or on how well those classes distinguish A from the actual same-class arm law.
