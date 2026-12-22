# One-chain endpoint distributions

For each head `u`, index its correction triples by a nonempty finite set of cardinality `d`, ordering each triple as `(sideL u e, sideR u e, next u e)`. All three coordinate maps in `e` are separately injective, by the matching property. The following moment argument uses `side` to denote either side separately.

Let `A` be the type of ordered `ell`-tuples of coordinates in the original block of length `n`. For a coordinate `v` and layer `a`, define `score(v,a)` as `(n/ell)` times the number of slots of `a` containing `v`. Its uniform average is `1`. Averaging a product of scores gives at most `1 + gamma [v=w]`, with `gamma=n/ell`. This follows by selecting two independent slots. Distinct slots give the product average `1`; the same slot gives `n[v=w]`.

A raw chain sample is a uniform sequence of correction choices, slots, and layers. For each step, replace the chosen layer slot with `sideL` for the left endpoint or `sideR` for the right endpoint, preserving every filler slot. Add the terminal's code column as a separate term to the right label. The sum of the two labels is the root's code column. Each step's two inserted columns sum to the sum of its head and successor. The intermediate columns therefore cancel along the chain, and the terminal cancels with the explicit right term. This argument is unaffected by repeated coordinates in one layer.

## Density definitions

The density `P_r(u,A,t)` of side layers `A` and terminal `t` uses uniform counting on layers and unnormalized counting on terminals. For zero steps it is `[u=t]`. It obeys the recurrence

```
P_(r+1)(u, (a,A), t) = E_e score(side(u,e),a) P_r(next(u,e),A,t).
```

The layer marginal density is `L_r(u,A)=sum_t P_r(u,A,t)`. The uniform-head density `F_r(A,t)=E_u P_r(u,A,t)` has total mass one like `P_r`. The suffix reference is `R_0(A,t)=1/n` and

```
R_(r+1)((a,A),t) = [ F_r(A,t) + (r+1) R_r(A,t) ] / (r+2).
```

Every `R_r` is positive and has total mass one. This recurrence samples a uniformly selected component from `r+1` possibilities at length `r`. The first `r` components ignore `j+1` leading layers for `j=0,...,r-1`, applying the side path from a uniform head to the remaining suffix. The last component is a uniform terminal, independent of all layers. There are two identical length-zero components if `r>0`.

## Mixed moments

Write `rho=gamma/d` and `lambda=n/d`. The one-layer score bound expands any mixed chain product as the sum of an independent-choice term and a shared-side term with multiplier `gamma`. In the shared-side term, for each first choice `e` there is at most one second choice `f` with `side(u,e)=side(v,f)`, since the side is injective for head `v`. Thus the average of the shared-side part of a pair kernel bounded above by `B` is at most `B/d`, when `B≥0`.

For the left marginal, integrate both terms over the suffix. If all mixed moments at length `r` are at most `B`, the independent term is at most `B` and the shared-side term is at most `rho B`. The initial moments are one. Hence

```
E_A L_r(u,A)L_r(v,A) ≤ (1+rho)^r.
```

For the right reference, let `M_r(u,v)=E_A sum_t P_r(u,A,t)P_r(v,A,t)/R_r(A,t)`. When the independent-choice bound is applied at the first layer, average one of the two path densities over its next state. The next map for that head is injective, so

```
E_e P_r(next(u,e),A,t) ≤ lambda F_r(A,t).
```

The denominator `R_(r+1)` is at least `F_r/(r+2)`, giving an independent-term contribution at most `(r+2)*lambda` after integrating the other path density. This pointwise estimate also applies if `F_r=0`, by using `F_r/R_(r+1) ≤ r+2` with the positive denominator. For the shared-side term, the denominator is at least `((r+1)/(r+2))*R_r`, and the at-most-one shared-side match gains `1/d`. If all `M_r(u,v)≤B_r` then

```
M_(r+1)(u,v) ≤ (r+2)*lambda + ((r+2)/(r+1))*rho*B_r.
```

At length zero the bound is `B_0=n`. By induction, if `rho≤1/2`, an upper bound for all pairs is

```
M_r(u,v) ≤ (r+1)*(2*lambda + n*rho^r).
```

In Lean these moment bounds are `ChainMoments.L_moment` and `ChainMoments.M_moment`. They concern arbitrary finite nonempty state, correction-choice, and layer types with the three score hypotheses and the stated injectivity.

## Application

Put `r=Nat.log 2 n + 1` and choose the layer size `ell≥2r*lambda` with `ell=O(r lambda)`. Then `rho≤1/(2r)` and `n*rho^r≤1`. The left moment is at most 2. One elementary bound is `(1+x)^r(1-rx)≤1` for `x≥0`, proved by induction from `(1+x)(1-(r+1)x)≤1-rx`. The right mixed moment is at most `3(r+1)*lambda`, since `lambda≥1`.

For each root, discard sampled edges whose left density exceeds `M` times uniform, or whose right density exceeds `M` times the suffix reference. Choosing an integer `M≥2(2+3(r+1)*lambda)` retains at least half the samples, by the two diagonal moment bounds. Each remaining endpoint fiber count is at most `M` times its reference fiber count. Thus each side can inject the good samples into a uniform raw-reference sample space times `Fin M`, mapping to copies of the actual endpoint. The two sides have disjoint vertex types. The good samples give a matching for each root and the telescoped label identity gives a two-query decoding edge. If the common raw sample size is `Q`, the resulting code length is `2QM`, with at least `Q/2` matching edges per root. The given bound yields `k≤8 M log₂(2QM)`.

The uniform raw sample space contains the reference component index, a uniform head, and `r` independent draws of a correction choice, slot, and layer. Thus `Q=(r+1)n(d ell n^ell)^r`. With `M=O(r lambda)` and `ell=O(r lambda)`, and `lambda` between `1` and `n`, its logarithm is `O(r ell log₂ n)`. Therefore `k=O(lambda² (log₂ n)^4)`, which implies the requested bound since `lambda≤1/delta` and `log₂ n≥1`.
