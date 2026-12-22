# Verification

The proof of SparseDiscrepancy.sparse_column_discrepancy_large_k has passed the local build and export audit with the original theorem type. Its source is /app/Task/Basic.lean with SHA-256 5465727e380c073381eb7272e4f14089ae6881f58b0db7dcdc1d01c927b71dbc. The exact fixed zone, theorem header, checkpoint markers, sole Mathlib import and forbidden-token scan were checked against evidence/Basic.original.lean. See evidence/submission-structure.log.

## Executed checks

- In /app, lake build Task exited 0. It rebuilt Task.Basic and Task and reported 8691 successful jobs. Its only diagnostic was an unnecessary tactic-sequencing style warning. See evidence/final-lake-build.log and evidence/final-lake-build.exit.
- In /app, lake env lean /research/scratch/ExportAudit.lean exited 0. This command independently imports the built Task module and prints the exported theorem type and transitive axioms. The complete axiom list is propext, Classical.choice, Quot.sound. See evidence/export-audit.log and evidence/export-audit.exit.
- The exact compiled theorem keeps c and C existential and all original hypotheses. The proof chooses c=1 and C=1680518 internally. The rounding driver builds its state from original matrix data, derives the initial potential from ColSparse, uses EntriesPM throughout, and supplies an actual coloring from the terminal state. No abstract certificate or new hypothesis remains in the exported statement.

## Review and development history

Independent native Codex checkpoint A/B is recorded in reviews/native-A-B.md. It checked statement alignment and the mathematical argument. The final static and export checkpoint is recorded in reviews/native-C.md. These reviews are same-family and provisional. Cross-family A/B/C checks are unavailable within the Bare restrictions. The user requested a Lean proof, so the direct formal verification branch was used, with no separate natural-language proof-checker audit.

The first integrated Lake build caught two used row transition lemmas omitted by the assembly filter. They were restored before the successful build and audit. Its log is evidence/first-integrated-build.log. Earlier focused proofs and their logs are preserved in the individual research directories. The official independent benchmark verifier runs after handoff.
