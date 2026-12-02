# Proof of `Erdos101.erdos_101.R4.H2.R2.H1.R2.H1.R2.H3`

## Statement
If a nonzero bivariate polynomial $F \in \mathbb{R}[X, Y]$ of total degree at most $d$ vanishes on every point of $S(a)$ for at least $c |A|$ elements $a \in A$, then for $k = d + 2$ and $I = \mathrm{Fin}\ k \times \mathrm{Fin}\ k$, at least $c^{k^2} |A|^{k^2}$ tuples $t : I \to A$ have the property that every transversal $p : I \to \mathbb{R}^2$ with $p_i \in S(t_i)$ yields linearly dependent monomial evaluation rows $i \mapsto (p_{i,0}^{j_1} p_{i,1}^{j_2})_{j \in I}$.

## Proof Summary
Let $A_{\mathrm{cov}} \subseteq A$ be the covered subset with $|A_{\mathrm{cov}}| \ge c |A|$. The product $A_{\mathrm{cov}}^I$ has size $|A_{\mathrm{cov}}|^{k^2} \ge c^{k^2} |A|^{k^2}$. Since $\deg F \le d < k$ and $F \ne 0$, the coefficient vector $v \in \mathbb{R}^I$ of $F$ is nonzero and orthogonal to every evaluation row $M_i$ for $p_i \in S(t_i)$ with $t \in A_{\mathrm{cov}}^I$. If the $k^2$ rows were linearly independent in $\mathbb{R}^I$, they would span $\mathbb{R}^I$, forcing $0 = \langle v, v \rangle = \sum_j v_j^2 > 0$, a contradiction.
