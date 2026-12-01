# Exact evidence for dimension thirteen

This directory contains the primary integer certificate and the exhaustive
finite checks used in the dimension-thirteen proof over the five-element
field. The paper proves that a hypothetical nonsingular counterexample in
dimension 13 has no graph-code word of weight seven (Theorem 6 in the supplied
proof). That structural theorem is a paper proof. The subsequent contradiction
from the split-weight certificate is also checked in Lean, with that theorem's
conclusion retained as an explicit hypothesis.

Run the complete arithmetic and finite replay from this directory:

```sh
bash verify.sh
```

It requires Python 3 (standard library only) and a C11 compiler. The default
includes the full row-normalized dimension-four enumeration and the independent
column-normalized enumeration. No solver, network access, benchmark environment,
or original research directory is used. Temporary executables are removed when
the script exits.

## Integer certificate

[certificate.json](certificate.json) supplies integer vectors `u`, `v` and a
symmetric integer matrix `t`. Both [replay_certificate.py](replay_certificate.py)
and [verify_certificate.py](verify_certificate.py) independently compute

```text
K[a,i] = sum_r (-1)^r 4^(a-r) binom(i,r) binom(13-i,a-r),
P[i,j] = u[i] + u[j] + (K^T t K)[i,j],
Q[i,j] = v[i] + v[j] - 5^13 t[i,j],
R = 2 sum_i (u[i] + v[i]) binom(13,i) 4^i.
```

The zero cells are generated from the proof's rules, rather than accepted from
the certificate metadata. The primal exemptions are `(0,0)`, `(13,13)`, the
nonzero axis cells, and positive `i,j` with `i+j<=7`. The dual exemptions are
`(0,0)`, the nonzero axis cells, `(1,1)`, `(1,2)`, `(2,1)`, `(1,3)`, `(3,1)`
and `(2,2)`. All remaining 147 primal and 163 dual coefficients are nonnegative;
their minima are zero. The exact strict gap is

```text
P[0,0] + Q[0,0] - R = 1219933882029613875263671875000.
```

The two verifiers use different implementations of the Krawtchouk transform.
[verify_lean_literals.py](verify_lean_literals.py) additionally compares every
certificate literal in [OrdinarySeven.lean](../formal/Thirteen/OrdinarySeven.lean)
with the JSON and rebuilds its Krawtchouk table from the defining formula.
The certificate filename in the original package carried a historical
`CONDITIONAL` prefix; the needed weight-seven zero cells are proved in the paper.
The Lean reduction continues to expose that premise.

## Exhaustive small-dimensional spanning statement

The finite claim (Lemma 7.1 in the supplied proof) says: for `1<=t<=4`, every
invertible `C` over the five-element field and every nonzero linear form `gamma`
admit a vector `z` for which `z`, `Cz`, and `gamma(z)` are all nonzero in the
required coordinates. This is equivalent to the solution set
`S(C)={z: z and Cz are nowhere zero}` spanning the whole space. Dimension one
is immediate. Two separately written C programs check dimensions two to four.

| Program | Exhaustive domain | Count of invertible inputs |
| --- | --- | --- |
| [lemma71_rows.c](lemma71_rows.c), t=2,3 | Every matrix, discarding singular ones | 480; 1,488,000 |
| Same, t=4 | All ordered row-normalized matrices, discarding singular ones | 453,375,000 |
| [lemma71_columns.c](lemma71_columns.c), t=2,3 | Every ordered independent column tuple | 480; 1,488,000 |
| Same, t=4 | All 23,738,715 four-element sets of normalized projective columns, discarding singular ones | 18,890,625 |

Row scaling preserves `S(C)` exactly. Every invertible dimension-four matrix
has a unique row-normalized representative, with `4^4` preimages. Column scaling
and column permutation give `C'=CM` for a monomial `M`, and
`S(C')=M^{-1}S(C)`, preserving spanning. The column representatives cover exactly
`4^4*4!` matrices each. Thus both enumerations cover all
`|GL_4(F_5)|=116,064,000,000` matrices without a structural assumption.
The row implementation enumerates vectors with first coordinate one, one per
scalar orbit; the column implementation uses all nowhere-zero vectors. This
explains their respective minimum solution counts `2,6,16` and `8,24,64`.

Both programs test the rank of the actual solution span, rather than sampling
linear forms. These finite checks support the specified small-dimensional
lemma. They do not enumerate dimension-thirteen matrices or replace the paper's
remaining structural argument.

## Lean and source provenance

Run `bash check13.sh` in [../formal](../formal/README.md) for the conditional
certificate reduction and affine/symmetric consequences. The original
dimension-twelve entry `check12.sh` remains available. The three `Thirteen`
modules and their root import are copied from the supplied colleague package;
only the certificate-location comment is changed. The two `Audit13` callers
are unchanged. The certificate and the four arithmetic/C implementations are
selected from that package; the first Python verifier's historical probe wording
was updated for the public layout. Research sessions, model trajectories,
benchmark scoring materials, exploratory relaxations and dimension-fourteen
probes are omitted.

The [replay log](evidence/replay-20261202.log) records the new execution of the
public entry point. [Verification scope](evidence/VERIFICATION.md) records the
executed checks and comparison with the supplied package.
