# Handoff

**PROOF_READY**

The only submission is [Task/Basic.lean](../Basic.lean).
The unchanged official theorem has a complete proof. The actual
Task Lake target rebuilt successfully, and the exported theorem's
only transitive axioms are `propext`, `Classical.choice`, and
`Quot.sound`. [Verification and logs](VERIFICATION.md)

The proof uses centered restriction labels to count functions on a
carrier, transports agreement to the bottom zoom for refinement, and
applies generic sampling with the original table to contradict
maximality. It treats δ=1 by full agreement on carrier intersections.
[Mathematical derivation](PROOF.md)

To reproduce the development checks with the pinned local project
from /app, run `bash /research/root/verify.sh`. It checks the
source boundary, rebuilds the required Lake target, and prints and
checks the imported theorem's transitive axioms. The official
independent verifier is the next stage after handoff.

The proof development and review history are indexed in
[NEXT_SESSION.md](NEXT_SESSION.md) and the
[ARIS idea entry](research-wiki/ideas/count-by-carrier.md).
