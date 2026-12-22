# Walk agent handoff

The original walk and uniform-support ideas are documented in NOTES.md. They are not used by the selected complete barrier route in /research/PROOF_DRAFT.md. The mathematical review receipt REVIEW.md is provisional native same-family and predates final assembly.

Checked Lean handoff:
- Phase.lean proves compact closed cube containment, an abstract compact endpoint-or-cap phase driver, and finite termination for decreasing live count or increasing bounded held count. Pinned Lean command `cd /app && lake env lean /research/walk_math/Phase.lean`. Audit phase-build.log.
- StageBudget.lean proves displacement, scale radius reserve/halving, exponential energy factor, and gradient coefficient bounds. Residual.lean proves finite sum change bounds, sign completion, and energy range. Both are used by the concrete state block.
- StateArithmetic.block is the insertable proof body below the definitions in /research/scratch/StateDefs.lean. The build-arithmetic.sh script assembles the standalone exercise /research/walk_math/StateArithmetic.lean from those definitions, StageBudget.lean, Residual.lean, and the block. Run from /app with the pinned Lake environment. The latest receipt is arithmetic-build5.log.
- The concrete transition establishes validity and pointwise row-potential nonincrease, the held-card rank progress, zero-state validity with initial row potentials at most 2, terminal completion, the c=1 theorem constants, and transfer to an unchanged live set within the compact phase. The audited declarations use propext, Classical.choice, and Quot.sound only.
- Load.lean contains independent generic exponential and incidence helpers. The root integration can choose the analogous helpers from potential_math's adapter.

Root owns the official file, concrete Hessian wiring, global assembly, and the final full build and exported theorem axiom audit. Drop scratch imports and #print commands when using proof bodies. Keep one sdHeldSet definition, since the ConcreteDirection experiment had a duplicate of the equivalent filter.
