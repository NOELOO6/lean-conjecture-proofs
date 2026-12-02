# Proof of `Erdos101.erdos_101.R20.H2.R2.H2.R1.H1`

## Statement
For every $\theta > 0$, there exist $\rho > 0$ and $N \in \mathbb{N}$ such that any five-free configuration $U \subset \mathbb{R}^2$ with $|U| \ge N$ in which every point lies on at least $\theta |U|$ four-point lines contains distinct centers $u, v \in U$ and $T \subseteq U$ with $|T| \ge \rho |U|$ such that every $x \in T$ lies on distinct four-point lines through $u$ and $v$.

## Proof Summary
Take $\rho = \theta^2$ and $N = \max(2, \lceil 2/\theta \rceil + 1)$. Each apex $x \in U$ lies on $d_x \ge \max(2, \theta |U|)$ four-point lines; every ordered pair of distinct four-point lines through $x$ contributes $3 \times 3 = 9$ ordered pairs $(u, v) \in U^{\text{offDiag}}$ forming distinct cherries with $x$. Summing over $x \in U$ gives at least $\sum_{x \in U} 9 d_x(d_x - 1) \ge \theta^2 |U|^3$ cherries. Averaging over the at most $|U|^2$ pairs $(u, v) \in U^{\text{offDiag}}$ produces centers $u \ne v$ with common-neighbor set $T$ of size at least $\theta^2 |U|$.
