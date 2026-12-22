# Route report

Execution is the MathRSI mathematical route loop, adapted to the Bare
environment with fresh native Codex work and review.

Write q=|F| and R=10/δ. There are no pairs if C>1. When δ>1 the stated
threshold exceeds 1 for ℓ≥1. The active range is therefore 0<δ≤1.

For a fixed carrier W, put p=q^{-(j-a)}, j=2ℓ and a=dim Q. For each
L in the zoom, group all candidate functions by their restriction to Q.
In each group there are p^{-1} possible labels on L. Subtract the average
bucket size p times the group size from each bucket. In the sum of squared
residuals, the expected off-diagonal contributions are nonpositive.
Indeed a difference vanishing on Q is zero on a uniform L with
probability ≤p, by embedding p^{-1} disjoint graphs over every L lying
in its kernel. Differences which are nonzero on Q do not collide.
The expected squared residual sum is at most the number k of
candidates. The expected table bucket is ≥Ck, and its centered baseline
is at most pk. Cauchy–Schwarz gives (C-p)k ≤ sqrt k and k≤4C^{-2}
once C≥2p. An uncentered pair collision argument fails because C²
can be below p.

Count distinct carriers by ambient codimension r. At r=0 there is at
most one carrier. For r≥1 choose one function per carrier and suppose
the number reaches the refinement threshold at δ and r. For δ<1 use a
common modified table with bottom agreement at least q^{-2a} times
original agreement, removing one dimension of Q at a time. Work on
the same ambient space and all the original carriers. The exponent
margin 2(δ³−δ⁵)ℓ absorbs 2a.

For δ=1, C=1. Pair functions coincide on any intersection: each x
in it belongs to a j-subspace between Q and the intersection, and
the two original table restrictions agree there. Define a common
table at L from any representative whose carrier contains L. This gives
bottom agreement 1 to every representative. Thus refinement can be
called with the original δ even when r=10 at the endpoint.

Refinement gives A, h' and a uniform generic subfamily of size at least
q^{50rℓ/δ⁵}, all contained properly in A, and h' extends each selected
function. Apply sampling to the original table agreement event on
Zoom[Q,A]. Its mean on the refined family is at least C. The sampling
error is at most 3q^{-4ℓ} and is strictly below (4/5)C. The resulting
agreement on A contradicts maximality of any selected pair. Sum all
layers, using #layers≤R+1≤2R and the r-max exponent; even 8R C^{-2}
times that exponent suffices.

Native route review by /root/sampling independently found the full
agreement table construction after exploring a more expensive
generic-family extraction for δ=1. See reviews/route.md. Default
external reviewer calls are outside the allowed environment.

## Route execution and repair

The one-line transport replaced the initial all-at-once graph count.
For each removed dimension the upper count is q^(d−k) per intersection,
and the lower count is q^(d−k−2) in the good fiber, with natural
truncation handled by multiplying by q². This simplified the local
Lean geometry and only needs the cutoff b≤(δ³−δ⁵)ℓ.
[Checked transport](transport/REPORT.md)

The root assembly first elaborated with the independently checked
list lemma represented by an explicit scratch parameter. The first
integration log (root/Slim2.log) exposed a real-vs-Nat exponent
rewrite mismatch, an opaque power term under omega, and missing
dependent carrier binder types. The targeted exponent rewrite,
explicit cutoff inequalities, and explicit dependent binder fix
these. The next integration (root/Slim3.log) checked the complete
carrier argument conditionally on the exact list signature. The
received list helper checked separately with the required axioms.
The merged candidate discharges that parameter with its proved
lemma and places the main argument directly in the official slot.

The first real Lake elaboration loaded the broader Mathlib instances
and rejected a lint-only omission on the fiber-cardinality helper.
The narrow harness had inferred its classical equality decidability
without that section instance. The full-import repair makes the filter
predicate's decidability an explicit inferred instance of the helper.
This provides the same fiber cardinality to the centered variance
argument. No fixed definition, mathematical hypothesis or theorem
header changed. First full-build diagnostics (`root/lake-build-task-first.log`)
