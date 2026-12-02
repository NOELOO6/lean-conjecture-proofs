# Proof of `Erdos101.erdos_101.R10.H2.R1.H3.R1.H3.R2.H1`

## Statement
Given $\eta > 0$, four blocks $Q_0, Q_1, Q_2, Q_3 \subseteq P \subset \mathbb{R}^2$, and a family $D$ of at least $\eta |P|^2$ transversal lines hitting all four blocks, there exist sub-blocks $Q'_i \subseteq Q_i$ and $D' \subseteq D$ with $|D'| \ge (\eta/2)|P|^2$ such that every $l \in D'$ hits every $Q'_i$ and every $v \in Q'_i$ is incident to at least $(\eta/8)|P|$ lines in $D'$.

## Proof Summary
By strong induction on $m = \sum_{i=0}^3 |Q_i|$ maintaining the invariant
$$|D_0| \ge \frac{\eta}{2} |P|^2 + \frac{\eta}{8} |P| \cdot m.$$
Initially $m \le 4 |P|$ gives $\frac{\eta}{2}|P|^2 + \frac{\eta}{8}|P| m \le \eta |P|^2 \le |D|$. Whenever some $v_0 \in Q_0(i_0)$ has fewer than $(\eta/8)|P|$ incident lines in $D_0$, deleting $v_0$ from $Q_0(i_0)$ drops $m$ by $1$ and removes strictly fewer than $(\eta/8)|P|$ transversal lines, preserving the invariant until all remaining vertices satisfy the minimum-degree condition.
