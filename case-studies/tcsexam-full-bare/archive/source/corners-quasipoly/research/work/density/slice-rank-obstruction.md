# Full slice rank for every exact corner-relation tensor

The unweighted tensor for the corners configuration is the matrix multiplication tensor under different changes of label in its three slots. More strongly, every field-valued tensor supported on corner triples (including d=0) and nonzero on every d=0 triple has full slice rank |G|². This rules out the usual direct strategy of choosing arbitrary weights or a low-degree polynomial supported on this exact relation, then bounding its global slice rank.

Let n=|G| and choose an enumeration r:G→{0,…,n−1}. Use new coordinates in the three slots as follows. Slot 1 label (x,y) is unchanged; slot 2 label (u,v) is represented as (y'=v,z'=u+v); slot 3 label (w,t) is represented as (z''=w+t,x''=w). A triple of original labels is a corner exactly when the new labels have the form ((x,y),(y,z),(z,x)); indeed the second original pair is (z−y,y) and the third is (x,z−x), with common difference d=z−x−y. Each coordinate change is bijective.

Set M≥max(2,n) and assign an integer weight to each transformed label in the three slots:
\[
w_1(x,y)=r(x)+M r(y),\quad
w_2(y,z)=-M r(y)+M^2 r(z),\quad
w_3(z,x)=-M^2 r(z)-r(x).
\]
The weights in each slot are injective. On every supported triangle the three weights sum to zero. Original d=0 triples give a matching of size n² covering every label in each slot, with nonzero tensor values.

The following elementary argument works over any field. Suppose a tensor T with such weights and matching, indexed by D labels in each slot, had slice rank r<D. Group the slices according to their singled-out slot. There are subspaces U_i in the three input vector spaces of codimension at most r_i, with r_1+r_2+r_3=r, on whose product the trilinear form T vanishes: take common kernels of the linear functionals contributed by the slices in each slot. Echelon reduction on U_i, ordering coordinates by decreasing w_i, gives a basis with distinct leading labels of maximum weight in their respective basis vectors. At most r_i labels in slot i fail to appear as these leading labels. Since the matching covers each slot bijectively and r<D, some matching triple consists of leading labels in all three slots. Evaluate T on the corresponding three echelon basis vectors. Their leading labels have weight sum zero. Every term using any other label has strictly smaller weight in that slot and no higher weight in the other slots, hence weight sum strictly negative and tensor coefficient zero. The sole surviving contribution is the matching value times three nonzero leading coefficients, which is nonzero, contradiction.

Taking D=n² proves the statement. The argument applies unchanged to arbitrary weightings on off-diagonal corners, including setting some to zero, and to products of group inputs. It leaves open approaches that use further variables or a different relation.
