# Proof of `Erdos101.erdos_101.R7.H2.R2.H2.R1.H2.R1.H1.R1.H1`

## Target
Prove `OMA.R_Erdos101_erdos_101_R7_H2_R2_H2_R1_H2_R1_H1_R1.H1`: index rich collinear secants of a graph $\{(x, f(x)) : x \in X\} \subseteq W \subseteq U$ (with $U$ five-free) by their extreme abscissae $E \subseteq X \times X$ with middle abscissae $y(e), z(e)$ forming a linear 4-uniform hypergraph and satisfying $|P| = 12 |E|$.

## Method
1. **Collinearity invariance (`col_iff_linear`, `col_iff_of_mem`)**: For distinct $a \neq b$, the collinearity equation $(b - a)(f(t) - f(a)) = (f(b) - f(a))(t - a)$ is equivalent to $f(t) = m t + q$, so any distinct pair $c \neq d$ on the same locus determines the identical slice `lineX c d = lineX a b`.
2. **Exact cardinality 4 (`card_col_filter_le_four`)**: Because $x \mapsto !₂[x, f(x)]$ embeds `lineX a b` injectively into a collinear subset of $U$, `NonCollinearFor 5 U` forces $|\text{lineX } a\ b| \le 4$, so every rich pair $(a, b) \in P$ defines a 4-element collinear set.
3. **12-to-1 partition**: The image $Q = \{\text{lineX } a\ b : (a, b) \in P\}$ consists of 4-element subsets of $X$ whose pairwise intersections have size at most 1; their off-diagonals are pairwise disjoint of size 12 and partition $P$, yielding $|P| = 12 |Q|$.
4. **Extreme-abscissa indexing**: Sorting each $q \in Q$ via `q.orderEmbOfFin` gives `endpoints q = (ord 0, ord 3)`, which is injective on $Q$ (since `lineX (ord 0) (ord 3) = q`). Setting $E = \text{endpoints}(Q)$ and defining $y(e), z(e)$ as the middle two sorted elements of `lineX e.1 e.2` establishes $|P| = 12 |E|$, strict ordering $e_1 < y(e) < z(e) < e_2$, collinearity on $\{y(e), z(e)\}$, and pairwise intersection size at most 1.
