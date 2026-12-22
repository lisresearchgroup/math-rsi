# Handoff

The proof of the unchanged official theorem is in
[Task/Basic.lean](../Basic.lean). It supplies the absolute
constant 10000000. The official source is the only submission.

The argument lifts each systematic coordinate through correction chains.
A shared suffix-mixture reference controls right endpoint multiplicities
and permits the lifted samples to be assembled into matchings for the
given 2-LDC lower bound. [Mathematical derivation](PROOF_DRAFT.md)

The pinned `lake build Task` and separate import axiom audit exited 0.
The exported theorem uses exactly `propext`, `Classical.choice`, and
`Quot.sound`. The fixed prefix, exact theorem header, checkpoint markers,
and restricted-token checks passed. [Verification](VERIFICATION.md)

From `/app`, the local checks can be reproduced with `lake build Task` and
`lake env lean -j 1 /research/Audit.lean`. The native review receipts and
checkpoint scope are linked in the verification record. The official
independent verifier runs after this handoff.
