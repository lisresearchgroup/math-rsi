# Native review of the selected barrier argument

Scope: same-family, provisional review of the mathematical route in /research/PROOF_DRAFT.md, the fixed task inputs, and the scalar/transition interface in /research/scratch/StateDefs.lean. The later final export is outside this receipt. No external sources were consulted.

- The column penalty includes original supports of both frozen and live coordinates. Its pointwise bound on every column load follows from a single positive exponential summand. Summing the resulting bound only over live columns gives the appropriate phase load mass.
- The Hessian factorization has the correct first derivative weight: C(Bv) at column j is sqrt(L*h_j) times q'_j, while the B-squared term accounts for the positive portion of q''_j. The support indicators in C use original columns as required. If D_l=0, every stage coefficient on that live column is zero, and changes supported on such columns leave the stage potentials constant. Held-row equations still constrain these moves.
- Stage locks preserve row sum and therefore the energy-free part of the row potential. This yields the required lower bound T/2 even when energy of a lock later rises, and the upper bound T on the energy-free part therefore persists. The full potential of a locked row need not stay at most T.
- Fresh reset decreases the current potential because 2*s/(8*k) ≤ S/(8*k) under halving. The scale discrepancy bound with 70000 follows from 136*512=69632. The anchor reserve is 8 times the single-stage displacement bound, so a 7/8 radius shrink suffices to transfer the invariant.
- A terminal row's universally quantified bound is preserved by transitivity of fixing. Rounding fewer than four remaining coordinates costs at most six, and a terminal row already bounds every such completion. The exact official k≥log² n hypothesis with c=1 implies positive k, k≥1 as a natural parameter, and log n≤sqrt k.
- A phase with unchanged live set preserves all old locks and big-row holds and adds one held row at a newly hit armed barrier. Counting all held rows works in the lexicographic rank because changes to the big regime occur only when the live count decreases.

The abstract compact phase and this agent's state lemmas have separate pinned Lean audits. Formal integration and the independent official verifier are separate checkpoints.
