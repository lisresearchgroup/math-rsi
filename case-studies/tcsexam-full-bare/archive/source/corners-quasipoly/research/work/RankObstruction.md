# Slice rank with arbitrary weights supported on oriented corners

Let E be a field. Index each of the three tensor modes by p=(x,y)∈G². Suppose a tensor is zero off ordered corner triples (p₁,p₂,p₃), and its diagonal coefficients on all p are nonzero. Its ordinary slice rank is exactly |G|², even if some off-diagonal corners have been set to zero or changed arbitrarily.

For p_i=(x_i,y_i) set z_i=x_i+y_i. The allowed support satisfies x₁=x₃, y₁=y₂, z₂=z₃. Choose integer functions a,b,c on G with distinct values such that each of a(x)+b(y), c(z)−b(y), and −a(x)−c(z) is injective as a function of its ordered pair. For representatives indexed by i∈{0,...,n−1}, one can use a=i, b=Bi, c=B²i with B>n. Set
w₁(p)=a(x)+b(y),  w₂(p)=c(z)−b(y),  w₃(p)=−a(x)−c(z).
All w_i are injective on G² since (x,y), (y,z), (x,z) each determine p. Every allowed triple has total weight zero.

If the slice rank were less than n², there would be subspaces U_i of the three dual mode spaces whose total codimension is less than n² and on whose simultaneous product the tensor evaluates to zero. This follows by taking the annihilator of the span of the vectors used as the one-mode factors in the slice decomposition, separately for each mode.

Order coordinates in U_i by increasing w_i. In row echelon form take a basis with distinct pivots and no nonzero entries earlier than each basis vector's pivot. The sets of pivot labels each omit exactly codim U_i labels, so by the total codimension bound there is some label p pivoting in all three. Evaluate the tensor on the three pivot vectors for p. Any coordinate in the i-th factor has weight at least w_i(p). Since the pivot triple has total weight zero, support on weight zero forces all three coordinate weights to equal their pivot weights. Injectivity leaves just (p,p,p), which contributes nonzero. This is a contradiction.

This rules out all choices of step mask or base-dependent weights for the ordered tensor as ordinary slice-rank shortcuts. Permuting orientations and combining them permits other supports; the proof does not apply to those combinations.

## A degree barrier for unordered support over F₂

For G=F₂^r the unordered permutations of genuine corners, including diagonal, form a set of at most 6·2^(3r) triples in the bit cube of 6r coordinates. A nonzero multilinear polynomial of degree D on {0,1}^N over F₂ has support at least 2^(N−D). To prove this by induction, split f(x,t)=g(x)+t h(x). If h vanishes, double the inductive bound for g. Otherwise deg h≤D−1, and at every x with h(x)≠0 at least one of f(x,0),f(x,1) is nonzero. Thus a polynomial supported on unordered corners has degree at least 3r−log₂6. The minimum degree cutoff in a three-block polynomial pigeonhole argument can move below its midpoint r by only a constant, with no stretched-exponential slice-count savings by this degree statistic alone.

## A transposition symmetry in characteristic two

Suppose a tensor on three copies of one N-element label set is symmetric in its first two modes, has nonzero entries at every diagonal, and is zero when exactly two labels agree. Over characteristic two it has full slice rank. Extend to an algebraic closure if necessary. If it vanishes on U₁×U₂×U₃, evaluate at (v,v,w) with v∈U₁∩U₂ and w∈U₃. Off-diagonal terms cancel by symmetry, leaving Σ_i T(i,i,i) v_i² w_i=0. The coordinatewise square is a semilinear bijection over the algebraic closure, and multiplication by the nonzero diagonal is invertible. Hence dim(U₁∩U₂)≤codim U₃ and total codimension is at least N. This covers fully symmetrized orientation masks with restored nonzero diagonal. Cyclic symmetry without a transposition is outside this argument.
