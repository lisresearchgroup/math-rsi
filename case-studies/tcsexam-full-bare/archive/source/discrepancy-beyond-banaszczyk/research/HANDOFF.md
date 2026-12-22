# Handoff

The complete official submission is /app/Task/Basic.lean. Its fixed zone, theorem header and checkpoints match the supplied input. The proof chooses c=1 and C=1680518. The real Task Lake build succeeded and the exported theorem uses only propext, Classical.choice and Quot.sound. See VERIFICATION.md for source identity, commands, raw output and review scope.

PROOF_DRAFT.md records the complete mathematical argument. It links the original column sparsity to a column-load potential, proves local descent by factoring its second derivative and bounding two Frobenius norms, and uses compact maximization and a finite phase measure to obtain the coloring. ROUTE_REPORT.md and research-wiki/ preserve the alternative routes and the role of the native reviews.

To reproduce the local checks in the pinned workspace, run the following from /app.

    lake build Task
    lake env lean /research/scratch/ExportAudit.lean

Both checks were executed on the handoff version. The official independent benchmark verifier follows handoff.
