# Count of functions on a fixed zoom-out

For the exact Task.Basic definitions, fix (Q\le W) and a finite set (G) of distinct functionals (W\to F), each with agreement at least (C) on `zoom F n j Q W`. Write (q=|F|), (a=\dim Q), (p=q^{-(j-a)}) with natural subtraction in the exponent. The local target is
[
 C\ge 2p \quad\Longrightarrow\quad |G|\le 4 C^{-2}.
]

## Restriction fibers and pair collision

Restriction from (L^*) to (Q^*) is a surjective linear map, since (Q\hookrightarrow L) admits a linear left inverse. Rank-nullity and cardinality of a finite vector space give (q^{j-a}) elements in its kernel for every zoom plane (L). Translation by one preimage identifies each fiber with the kernel.

For a nonzero (d:W\to F), choose (u\in W) with (d(u)=1) and extend (d) to the ambient space for convenience. For each zoom plane (L) with (d|_L=0) and every (lambda\in L^*) vanishing on (Q), send ((L,\lambda)) to the range of (x\mapsto x+\lambda(x)u). This is a zoom plane: projection (v\mapsto v-d(v)u) is a left inverse, the map is identity on (Q), and its range lies in (W). Projection recovers (L), and applying (d) then recovers (lambda) once (L) is known. This injects (q^{j-a}) times the vanishing planes into all zoom planes. Apply this to the difference of distinct (g,g'\in G) to bound their restriction collision rate by (p). Their collision rate is zero if (g|_Q\ne g'|_Q).

## Centered buckets

On a zoom plane (L), for each label (y\in L^*) and (g\in G), set
[
 d_{L,g}(y)=\mathbf 1_{y=g|_L}-p\mathbf 1_{y|_Q=g|_Q}.
]
The fiber cardinality gives
[
 \sum_y d_{L,g}(y)d_{L,g'}(y)
   =\mathbf 1_{g|_L=g'|_L}-p\mathbf 1_{g|_Q=g'|_Q}.
]
The off-diagonal terms on the right sum to at most zero over the zoom planes by the collision bound. Diagonal terms are at most one per plane. Hence for (D_L(y)=\sum_g d_{L,g}(y)),
[
 \sum_{L,y}D_L(y)^2\le N K,
 qquad N=|\operatorname{zoom}|,\quad K=|G|.
]
The selected table labels obey
[
 Z:=\sum_L D_L(T[L])\ge NK(C-p)\ge NK C/2.
]
Cauchy–Schwarz and restriction to those selected labels give (Z^2\le N^2 K). If (K>0), then positive agreement implies (N>0), so canceling yields (KC^2/4\le1). The empty list is immediate.

## Work and evidence

- Draft declarations live in `Geometry.lean`, `Variance.lean`, and `Assembly.part`. `assemble.sh` generates `List.lean` for eventual integration. The generated file imports Task.Basic for exploration only, and the helper declarations are the submission-compatible portion.
- `slim.sh` generates a scratch harness using exact needed fixed definitions with targeted imports. The source declarations are unchanged.
- `check.log` records the pinned interface probe. A failed trial used `Finset.card_coe`, which is named `Fintype.card_coe` in this library.
- `slim.log` records the first slim failure: missing explicit real import and statement-local decidability. `slim2.log` is the next actual trial.
- Full-import scratch processes were stopped after the parent observed concurrent import memory pressure. No kernel evidence is inferred from stopped processes.
- The uncentered pair collision argument cannot close the theorem's small agreement range. It requires (C^2\) to exceed the pair collision scale, while the theorem permits (C) close to (q^{-2\ell}). Subtracting the conditional uniform label baseline before summing removes this obstruction.
- Native same-family review is coordinated at root. This worker makes no external review call under the Bare restrictions. The pinned Lean trial is evidence for this local claim only.
- `slim2.log` exposed the current Finset membership API, the two instances behind a dependent filter, the explicit subtype-sum lemma arguments, and the changes needed to normalize integer powers.
- `slim3.log` isolated the subtype projection required by `LinearMap.comp` and the last numeric identity (2^2=4). Both were corrected with explicit terms.
- `slim4.log` printed the three standard transitive axioms for the local theorem. The trial reported a redundant `rfl` after a closing rewrite and thus exited with status 1. That redundant tactic was removed. `ListHelpers.lean.part` holds the helper-zone source for the rerun, without the scratch import, namespace, or audit command.
- The final slim check exited 0. From /app the command was `lake env lean -j1 /research/list/Slim.lean`. The output in `slim5.log` reports exactly `propext`, `Classical.choice`, and `Quot.sound` for `list_card_le_of_zoom_agreement`. `ListHelpers.lean.part` contains the checked helper-zone content and requires the final caller's ordinary Lake build.
