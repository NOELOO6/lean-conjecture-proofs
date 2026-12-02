# Proof of `Erdos101.erdos_101.R10.H2.R3.H2.R2.H2.R2.H1`

## Statement
Given four-point normalized lines $D$ on a punctured-sphere set $U$ separated by three strictly increasing cuts, there is a set $E \subseteq U \times U$ with $|D| \le |E|$ whose pairs $(e_1, e_2)$ witness distinct lines $n \in D$ with $h(e_1) < \mathrm{cut}_0$ and $\mathrm{cut}_2 \le h(e_2)$.

## Proof Summary
For each $n \in D$, the cut counts guarantee a point $u_1 \in U$ on $n$ with $h(u_1) < \mathrm{cut}_0$ and (since $4 - 3 = 1 > 0$) a point $u_2 \in U$ on $n$ with $\mathrm{cut}_2 \le h(u_2)$. Because $\mathrm{cut}_0 < \mathrm{cut}_2$, we have $u_1 \ne u_2$. By stereographic injectivity and Lagrange's identity with the canonical half-plane sign condition, any two distinct points of $U$ determine at most one normalized line $n \in D$, so $n \mapsto (u_1, u_2)$ is injective on $D$ and its image $E$ has $|E| = |D|$.
