# Formal specification

Authoritative inputs are /inbox/instruction.md and the fixed header in /app/Task/Basic.lean. The latter is preserved in evidence/Basic.original.lean.

For universal real constants c,C>0, all natural m,n,k with n≥2, and all real m by n matrices A with entries in {0,1,−1}, at most k nonzero entries per column, and c(log n)^2≤k, find a real vector x with all coordinates in {1,−1} and |∑ⱼ Aᵢⱼxⱼ|≤C√k for every row. The row count has no independent upper bound. Empty rows impose no condition and can be omitted if a reduction needs bounded row count. The theorem asks for existence with constants independent of all dimensions and entries.

Only /app/Task/Basic.lean is the submission. Keep the exact fixed section, checkpoint marker lines, and theorem header. All new dependencies must be in its permitted helper zone. Use the pinned local library, lake build Task, and an independent local import of Task for a type and transitive-axiom audit. Research scope is the Bare inputs, local Mathlib, and native reasoning. Preserve experiments and partial formalizations outside the submission. Deadline 2026-12-10 17:31:10.379454 UTC.
