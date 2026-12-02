# Proof of `Erdos101.erdos_101.R10.H2.R3.H2.R2.H2.R2.H2`

## Statement
For every $\delta > 0$, there exists $c > 0$ such that any $E \subseteq U \times U$ with $|E| \ge \delta |U|^2$ contains at least $c |U|^4$ ordered bipartite four-cycles $(x_1, x_2, y_1, y_2) \in U^4$ (with repeated vertices allowed) having all four edges $(x_i, y_j) \in E$.

## Proof Summary
Take $c = \delta^4$. Writing $\deg(y) = |\{x \in U : (x, y) \in E\}|$ and $\operatorname{codeg}(x_1, x_2) = |\{y \in U : (x_1, y), (x_2, y) \in E\}|$, double counting gives $\sum_y \deg(y) = |E|$, $\sum_{x_1, x_2} \operatorname{codeg}(x_1, x_2) = \sum_y \deg(y)^2$, and the four-cycle count equals $\sum_{x_1, x_2} \operatorname{codeg}(x_1, x_2)^2$. Two applications of Cauchy-Schwarz yield $\sum \deg(y)^2 \ge \delta^2 |U|^3$ and $\sum \operatorname{codeg}(x_1, x_2)^2 \ge \delta^4 |U|^4$.
