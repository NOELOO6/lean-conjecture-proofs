# Proof of `Erdos101.erdos_101.R6.H2.R5.H2.R2.H1`

## Statement
Given $\delta > 0$, $n > 0$, and a bipartite graph $E \subseteq A_L \times A_R$ with $|A_R| \le n$, $|A_L| \ge 2\delta n$, and every $a \in A_L$ having degree at least $2\delta n$ in $E$, there exists $a_0 \in A_L$ whose neighborhood $N_0 = \{b \in A_R : (a_0, b) \in E\}$ satisfies $|N_0| \ge 2\delta n$ and receives at least $4\delta^2 n |A_L|$ edges of $E$.

## Proof Summary
For each $a \in A_L$, $|N(a)| = \deg_E(a) \ge 2\delta n$ and the number of edges of $E$ entering $N(a)$ is $\sum_{b \in N(a)} \deg_R(b)$. Summing over $a \in A_L$ yields $\sum_{b \in A_R} \deg_R(b)^2$. By Cauchy-Schwarz,
$$\sum_{b \in A_R} \deg_R(b)^2 \ge \frac{|E|^2}{|A_R|} \ge \frac{(2\delta n |A_L|)^2}{n} = 4\delta^2 n |A_L|^2.$$
Choosing $a_0 \in A_L$ maximizing the edge count into $N(a)$ gives at least $4\delta^2 n |A_L|$ edges.
