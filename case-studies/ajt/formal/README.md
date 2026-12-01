# Lean evidence for the Alon–Jaeger–Tarsi conjecture

The complete Lean theorem below covers dimension twelve. The paper's extension
to dimension thirteen over the five-element field also has a Lean certificate
reduction, with an explicit premise: no nonsingular dimension-thirteen
counterexample has a graph-code word of weight seven. The paper proves that
structural premise; it has not been formalized in Lean.
[Dimension-thirteen evidence](../thirteen/README.md).

For a prime *p*, let *A* be an *n* × *n* matrix over `ZMod p` with
`A.det ≠ 0`. The original conclusion asks for *x* with every coordinate
nonzero and every coordinate of *Ax* nonzero. The affine conclusion allows
independent vectors *a* and *b* of forbidden values and asks for
`xᵢ ≠ aᵢ` and `(Ax)ᵢ ≠ bᵢ` in every coordinate *i*.

| Field and dimension | All nonsingular matrices | All nonsingular symmetric matrices |
| --- | --- | --- |
| Every prime p ≥ 5, n ≤ 12 | Affine and homogeneous | Affine and homogeneous |

For all primes p ≥ 5, the symmetric affine and homogeneous consequences hold
through dimension 25. The proof uses the fact that if all nonsingular
matrices satisfy the affine conclusion in every dimension through *k*, then
for each nonsingular *A* of dimension at most 2*k* + 1, one of *A* and its
transpose satisfies the affine conclusion. The same-dimension affine reduction
applied to the new homogeneous theorem gives *k* = 12. The delivered new
`Audit12.lean` directly audits the homogeneous statements through dimension 12;
[Audit12Consequences.lean](Audit12Consequences.lean) additionally exports and
audits `IndependentN12Consequences.affine_all_n_le_12` and
`IndependentN12Consequences.symmetric_affine_all_n_le_25`, using the existing
reduction theorems. Its coordinate statements allow any output shift `b`;
an arbitrary input forbidden vector is absorbed by translating the input.

The prime-dependent permanent bound for general matrices is n < 2<sup>p−2</sup>.
It covers n = 12 for every prime p ≥ 7. For p = 5 it covers n < 8;
the dimension-eleven argument uses a marked MacWilliams inequality, and the
new dimension-twelve argument uses the weight-sum-six repair lemma and an
ordinary double-block integer certificate.

## Lean declarations

- [Thirteen/DimensionThirteenCore.lean](Thirteen/DimensionThirteenCore.lean)
  exports `AlonJaegerTarsi.hasAJTVector_five_dim_thirteen_of_primal_seven`.
  [Audit13.lean](Audit13.lean) restates its premise using the actual counts of
  nonzero coordinates in `x` and `Ax`, then exports
  `IndependentN13Audit.dim13_of_no_weight_seven`.
- [Thirteen/Corollaries.lean](Thirteen/Corollaries.lean) and
  [Audit13Cor.lean](Audit13Cor.lean) supply affine through 13 and symmetric
  affine through 27 over the five-element field, with the same explicit
  weight-seven premise. Neither caller removes that premise.
- [Thirteen/OrdinarySeven.lean](Thirteen/OrdinarySeven.lean) checks the
  dimension-thirteen integer certificate by kernel `decide`.

- [Twelve/DimensionTwelve.lean](Twelve/DimensionTwelve.lean) exports
  `AlonJaegerTarsi.hasAJTVector_five_dim_twelve` and
  `AlonJaegerTarsi.hasAJTVector_dim_le_twelve`.
- [Twelve/PrimalSix.lean](Twelve/PrimalSix.lean) proves the weight-sum-six
  repair lemma and the corresponding zero cells for actual counterexamples.
- [Twelve/OrdinarySix.lean](Twelve/OrdinarySix.lean) checks the integer
  coefficient inequalities by kernel `decide`; no native evaluation is used.
- [Audit12.lean](Audit12.lean) restates the new conclusions with the original
  coordinate quantifiers. [Audit12Explicit.lean](Audit12Explicit.lean) additionally
  checks fully qualified operations and explicit canonical instances.

- [Task/DimensionEleven.lean](Task/DimensionEleven.lean) exports
  `AlonJaegerTarsi.hasAJTVector_dim_le_eleven` and
  `AlonJaegerTarsi.hasAJTVector_five_dim_eleven`.
- [Task/PermanentRank.lean](Task/PermanentRank.lean) exports
  `AlonJaegerTarsi.PermanentApproach.hasAJTVector_prime_dim_lt`.
- [Task/SameDimensionAffine.lean](Task/SameDimensionAffine.lean) exports
  `AlonJaegerTarsi.AffineReduction.affine_of_same_dimension`,
  `affine_prime_dim_le_eleven` and `symmetric_affine_dim_le_twenty_three`
  in the same namespace. The same-dimension implication assumes the
  homogeneous conclusion for every nonsingular matrix in the fixed dimension.
- [Task/SymmetricDimensions.lean](Task/SymmetricDimensions.lean) and
  [AuditAffine.lean](AuditAffine.lean) give the conditional least-dimension
  result. If *r* is the least dimension in which the homogeneous conclusion
  fails over a fixed field of order *p* with p ≥ 5, the corresponding least
  dimensions are *r* for general affine matrices and 2*r* for symmetric
  affine matrices. Existence of a failure remains the premise.

[Audit.lean](Audit.lean) checks the homogeneous results against the expanded
original coordinate statement, including the field of order five in dimension 11 and
primes p ≥ 7 in dimension 12. [AuditAffine.lean](AuditAffine.lean) checks
the affine results directly for independently specified forbidden coordinates.
Both audits print the actual Lean types and transitive axioms. The source tree
contains the definitions of the original problem, 44 `Task` modules,
four `Twelve` modules and three conditional `Thirteen` modules with their root
imports. The original task proof slots were removed.
See [attribution and licensing](NOTICE.md).

## Replay

With Git and [Elan](https://github.com/leanprover/elan) installed, run from
this directory:

```sh
lake exe cache get
bash check12.sh
```

For the dimension-thirteen conditional reduction and both consequence callers,
run `bash check13.sh` in the same directory. It builds the explicit `Thirteen`
target, checks the JSON/Lean literals and prints ten transitive-axiom lists.
The default Lake targets remain `Task` and `Twelve`, so the existing
`check12.sh` continues to check the same twelve-dimensional statements.
The [new replay record](evidence/check13-20261202.md) specifies the actual
build and audit scope.

The cache is optional. If a prebuilt cache is unavailable, install a C/C++
build toolchain and Node.js with npm for the upstream dependencies, then run
`bash check12.sh` to build them from source. The lockfile pins
[Mathlib](https://github.com/leanprover-community/mathlib4/commit/5b3f719bf129e3cf48daf6ff76a2ec5cb6e9b1e3)
and its transitive packages. The Lean toolchain is
`leanprover/lean4:v4.33.0-rc1`. The project requires no benchmark runner,
test suite, or verifier image.

## Earlier through-eleven verification record

All 44 local modules were rebuilt from the delivered source in a fresh
network-disabled Linux container with 2 CPUs and 8 GiB RAM. The run used
Lean 4.33.0-rc1, commit `62eed1db4d67327ec8120be05f1a1b0847d74561`,
and prebuilt Mathlib dependencies at the pinned commits. Its local Lean build
directory started empty. The build and both independent import audits exited
with status 0. All 19 printed declarations depend on exactly `propext`,
`Classical.choice` and `Quot.sound`, including both dimension-12 specializations.
[Source build](evidence/source-rebuild.log) · [Actual types and axioms](evidence/caller-and-axioms.log).


### Dimension-twelve verification record

The four new `Twelve/*.lean` files, `Twelve.lean`, `Audit12.lean`, the explicit
caller are copied unchanged from the verified dimension-twelve package.
`check12.sh` additionally runs the explicit caller and the new affine/symmetric
consequence caller, checking every printed axioms list. All 44 `Task/*.lean` files, the old audits, the dependency manifest,
and the toolchain file were compared byte for byte and agree with that package.
The new Lake configuration adds `Twelve` to the default build targets.
No new full Lean build was run while assembling that dimension-twelve supplement.

The supplied package records a clean local build directory, 44 rebuilt `Task`
modules plus five `Twelve` targets, and successful execution of all three audits
(`check12: PASS`). Its additional explicit caller also exited 0. All four new
printed theorem/caller axioms lists contain exactly `propext`, `Classical.choice`,
and `Quot.sound`. Independent kernel replay of the four new modules and a fresh
replay including their transitive dependencies also exited 0. These are source
package records, not claims of a new machine reproduction:

- [Clean build and audits](evidence/check12-clean-build.log)
- [Second-directory rebuild](evidence/check12-extracted-package-build.log)
- [Explicit caller](evidence/audit12-explicit.log)
- [New-module kernel replay](evidence/leanchecker-twelve.log)
- [Fresh transitive kernel replay](evidence/leanchecker-fresh.log)

On 29 November 2026 the new affine-through-12 and symmetric-through-25 caller
was compiled successfully in an isolated cached Linux container. The missing
`Task.SameDimensionAffine` dependency chain was compiled, then
`lake env lean Audit12Consequences.lean` exited 0. Both exported statements
have exactly the three standard axioms. This was incremental compilation by
the same executor, reusing the successful Twelve cache, rather than another
clean Twelve build or an independent-person reproduction.
[Receipt and exact stdout](evidence/affine12-symmetric25.log).

From the parent `ajt/` directory, the standard-library integer replay is:

```sh
python3 -B replay_six.py
```

It checks all 152 primal and 165 dual constrained cells, the strictly positive
corner gap, equality of all certificate literals with the Lean source, and the
Krawtchouk table against its defining coefficient formula. This arithmetic
replay complements the Lean proof; it is not an extra hypothesis of the theorem.
The older `check.sh`, ordinary/marked replays, and their evidence remain available.
