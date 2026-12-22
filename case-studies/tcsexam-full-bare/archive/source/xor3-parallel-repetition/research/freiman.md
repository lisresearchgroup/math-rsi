# Exponential decay for a nonsplit extension over uniform sum-zero

Let `π : E →+ Q` be a surjection of finite abelian groups with no additive right inverse, and write $K=\ker\pi$. The verifier samples a uniform triple $(x,y,z)$ with $x+y+z=0$. In $n$ repetitions, the strategies are lifts $F,G,H:Q^n\to E^n$, with $\pi^n F(x)=x$ and the analogous equations for $G,H$. They win when $F(x)+G(y)+H(z)=0$. For example, with a section $s:Q\to E$, the one-coordinate target is $-(s(x)+s(y)+s(z))\in K$ on sum-zero triples. The first player's lift is $F(x)_i=s(x_i)+f(x)_i$ for an answer $f(x)\in K^n$. Each player can also use a separate section.

## Obtain a cyclic torsion obstruction

1. Decompose $Q$ as a direct sum of finite cyclic groups of orders $m_i>1$. If each cyclic generator admitted a lift killed by $m_i$, those lifts would define homomorphisms from the summands to $E$. Their sum would give an additive right inverse. Thus there exist $m>1$ and $q\in Q$ with $m q=0$ such that no lift of $q$ is killed by $m$.
2. Fix a lift $e$ of $q$. If $m e=m v$ for some $v\in K$, then $e-v$ would be a lift killed by $m$. Thus $[m e]\ne 0$ in $E/(m K)$. Decompose this finite quotient and project to a cyclic summand $\mathbb Z/r\mathbb Z$ on which $[m e]$ is nonzero.
3. Choose the exact parameters $(p,k,M)=(2,1,mr)$ in `FreimanAssumption`, with $s=2mr$. The map $\mathbb Z/r\mathbb Z\hookrightarrow\mathbb Z/s\mathbb Z$ given by $[a]\mapsto[(2m)a]$ is an injective additive homomorphism. Composing the quotient, cyclic projection and injection gives $\lambda:E\to\mathbb Z/s\mathbb Z$ with $\lambda(mK)=0$ and $\lambda(m e)\ne 0$.
4. The map $m\lambda$ kills $K$, so it descends to $L:Q\to\mathbb Z/s\mathbb Z$ with $L(\pi a)=m\lambda(a)$. This gives $m q=0$, $L(q)\ne 0$ and $m\le s$, with all data fixed before the repetition count and the strategies.

Passing to $E/(mK)$ makes the obstruction invariant under replacing a lift by another representative.

## Pack the Freiman set

Let $P>0$ be the probability that $F,G,H$ win at length $n\ge1$. Project the functions coordinatewise through $\lambda$ to obtain $U,V,W$. Original wins imply projected wins in the zero-target game over `ZMod s` on the same `Dist.pi3 (sumZeroDist Q) n`. Apply `FreimanAssumption` with $\varepsilon=P$ and let $a=Cs>0$, where $C\ge1$ is the fixed constant. It produces $S\subseteq Q^n$ with
$$
  P^a |Q|^n/C\le |S|
$$
and $U$ a Freiman homomorphism of order $s$ on $S$.

If $x,y\in S$ satisfy $m x=m y$, compare $s$ copies of $x$ with $m$ copies of $y$ followed by $s-m$ copies of $x$. The equal input sums give equal output sums by the exact order-$s$ Freiman property. Repetitions are allowed because the relation is indexed by two functions `Fin s → _`. Cancel the common copies to obtain $m U(x)=m U(y)$. Since $F$ is a lift, $m U(x)=L^n(x)$ and $m U(y)=L^n(y)$.

The map
$$
  S\times\{0,1\}^n\longrightarrow Q^n,\qquad
  (x,b)\longmapsto x+(b_i q)_{i=1}^n
$$
is injective. A collision gives $m x=m y$ after multiplying by $m$, hence $L^n(x)=L^n(y)$. Apply $L^n$ to the collision and cancel those equal terms. This gives $b_i L(q)=b'_i L(q)$ at every coordinate. Since $L(q)\ne0$, the bits agree and cancellation of the matching translates gives $x=y$. Thus
$$
  |S|2^n\le |Q|^n,\qquad P^a 2^n\le C .
$$
The second inequality follows by canceling $|Q|^n>0$. It also holds for $P=0$.

## Remove the constant for every positive repetition count

Fix $n\ge1$ and a strategy with success probability $P$. Replay it on $j\ge1$ disjoint blocks of $n$ coordinates. The concatenated functions are lifts and the success probability is $P^j$ under the product distribution. Apply the same bound at length $jn$ using the same $C,a$:
$$
  (P^a 2^n)^j\le C \qquad (j\ge1).
$$
If $P^a2^n>1$, its natural powers are unbounded. Hence $P^a2^n\le1$ and $P\le 2^{-n/a}$. The rate $c=1/(Cs)>0$ is uniform over strategies, so it also bounds the finite maximum for every $n\ge1$.

## Lean interfaces for the extension witness

The uniform theorem takes `q : Q`, `m : ℕ`, `χ : E →+ ZMod (p ^ k * M)` and `L : Q →+ ZMod (p ^ k * M)`. Supply `m ≤ p ^ k * M`, `m • q = 0`, `L q ≠ 0` and `∀ e, m • χ e = L (π e)`, together with the prime and parameter hypotheses of `FreimanAssumption`.

- `AddCommGroup.equiv_directSum_zmod_of_finite'` supplies cyclic factors of order greater than one. Use `DirectSum.of` to include a generator, `ZMod.lift` with `zmultiplesHom` to extend its lift, and `DirectSum.toAddMonoid` with `DirectSum.addHom_ext` to assemble the putative section. `ZMod.intCast_surjective` and `ZMod.lift_coe` reduce the section identity to integer multiples of the generators.
- Define $mK$ as `π.ker.map (nsmulAddMonoidHom m)`. Use `QuotientAddGroup.mk'` for the quotient map, `QuotientAddGroup.eq_zero_iff` for its kernel, and `AddSubgroup.mem_map` to extract a representative in `π.ker`. After decomposing the finite quotient, `DFinsupp.evalAddMonoidHom` projects to a cyclic coordinate.
- For the injection into the larger modulus, use `ZMod.lift r` with the integer map given by `zmultiplesHom` on `((2 * m : ℕ) : ZMod (2 * (m * r)))`. Use `ZMod.lift_injective`, `ZMod.intCast_zmod_eq_zero_iff_dvd`, and `Int.mul_dvd_mul_iff_right`. The descent to `L` uses `π.liftOfSurjective hπ ⟨χ.comp (nsmulAddMonoidHom m), hker⟩`.

The mathematical argument starts from the extension-game representation. To use it for `xor3_parallel_repetition` one must also justify a reduction from its arbitrary distribution and establish a probability comparison that transfers the exponential bound.

## Checked Lean scope

Uniform.lean (`Uniform.lean`) imports only `Task.Basic`. Its theorem
`XOR3PR.uniform_lift_exponential` proves the uniform probability bound
for every $n\ge1$ given the explicit torsion witness and
`FreimanAssumption`. The first strategy must lift its questions. The
second and third may be arbitrary $E^n$-valued functions, which
includes both being lifts. The proof checks the padding to the
exact Freiman order, the packing injection and cardinality, the
projection inequality, the product identity for the block strategy,
and the removal of the Freiman constant.

The pinned Lean check used a byte-for-byte copy of `Uniform.lean`
followed only by three `#print axioms` commands. The packing lemma
`freiman_uniform_torsion_card`, the intermediate bound
`uniform_lift_prefactor`, and `uniform_lift_exponential` each depend on
exactly `propext`, `Classical.choice`, and `Quot.sound`.

## Extension integration

UniformWitness.lean (`UniformWitness.lean`) constructs the witness from a
surjective nonsplit additive map in `uniform_extension_witness`. The
construction uses $p=2$, $k=1$ and $M=mr$ as above. The theorem
`uniform_section_winProb_eq` identifies the kernel-valued section-target
game with the lifted zero-target game in every repetition count. The
strategy lift and lower maps are inverse and apply to each of the three
players.

The theorem `uniform_section_perfect_iff` identifies value one with the
existence of an additive right inverse. Given perfect lifted functions
$f,g,h$, comparing the equations at $(x,y,-x-y)$ and
$(x+y,0,-x-y)$ gives $f(x)+g(y)=f(x+y)+g(0)$. Comparing
$(0,y,-y)$ and $(y,0,-y)$ gives $f(0)+g(y)=f(y)+g(0)$.
Together these show that $x\mapsto f(x)-f(0)$ is an additive right
inverse. Conversely, an additive right inverse supplies all three
perfect lifts.

For callers that already have lifts, `uniform_lift_exponential_univ`
takes the explicit witness and bounds `uniformLiftWin` on the original
types. It transports the question group through `Fintype.equivFin` and
the extension group through `Shrink`. A finite extension group supplies
the required `Small.{0} E` instance. The transport preserves both the
sum-zero mass and the winning equation. The theorem
`uniform_section_exponential` combines this wrapper with the witness
and the strategy correspondence to bound the repeated game value.

The pinned Lean build produced `UniformWitness.olean`. The five public
theorems named in this section each depend on exactly `propext`,
`Classical.choice`, and `Quot.sound`.

The remaining formalization obligation for the general theorem is the
reduction and probability comparison from the original distribution
and target to the uniform sum-zero setting.
