# Compact phase handoff

Source is PhaseCaller.lean. To combine with the official proof, take the namespace contents after the two scratch imports. It depends on StateDefs.lean and the generic helper theorems in walk_math/Phase.lean.

- sdFeasible A k L mode x y fixes all coordinates outside sdLive x, preserves held row values, imposes the box and the armed caps, and bounds the unchanged-mode global potential by its value at x.
- sdFeasible_refl supplies feasibility for the phase start from its box membership and sdRowValid for each row.
- sdPhaseEndpoint accepts a local-direction obligation only when the old live coordinates and armed caps are all strict. It requires a nonzero full-coordinate d vanishing outside sdLive x, zero row dot product on held rows, and eventual nonincrease of the global potential at y along y+t•d in the two-sided neighborhood of zero. It returns a feasible y at a live endpoint or an armed cap. The continuities used to maintain strict constraints are proved from the actual potential functions.
- No assumptions about matrix entries, degree, k, or L are needed for this module.

Development verification used the pinned Lean executable with the local library search paths in check.sh. The scratch imports PhaseStateInput and PhaseCoreInput are isolated snapshots of StateDefs and the generic phase source for this check. phase-caller-build.log has no diagnostics and the build exited 0. PhaseAudit.lean performs the transitive-axiom audit. The official Lake build is handled by the parent.
