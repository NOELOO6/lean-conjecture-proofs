# Proof of `Erdos101.erdos_101.R10.H2.R3.H2.R2.H1.R2.H3`

## Statement
For every $\eta > 0$, there exist $\delta > 0$ and $M \in \mathbb{N}$ such that every ordered linear $4$-uniform hypergraph $(U, C)$ with $|U| \ge M$, injective ordering $h : U \to \mathbb{R}$, and $|C| \ge \eta |U|^2$ contains a subfamily $D \subseteq C$ of size $|D| \ge \delta |U|^2$ and three strictly increasing cuts $c_0 < c_1 < c_2$ such that every edge $n \in D$ has exactly $i + 1$ vertices strictly below $c_i$ for $i = 0, 1, 2$.

## Proof Summary
Choose $B = \max(4, \lceil 8/\eta \rceil + 1)$ and $M = B$, and partition $U$ by rank into $B$ consecutive blocks of size at most $s = \lceil |U|/B \rceil$. By linearity, edges meeting some block at least twice inject into the within-block pairs, contributing at most $B s^2 \le (4/B) |U|^2 \le (\eta/2) |U|^2$ bad edges. The remaining $(\eta/2)|U|^2$ good edges each hit four distinct blocks; pigeonholing over all $2^B$ block subsets yields a subfamily $D$ of size at least $(\eta / (2 \cdot 2^B)) |U|^2$ sharing four blocks $b_0 < b_1 < b_2 < b_3$. Placing $c_i$ at the midpoint between $\max h$ on block $b_i$ and $\min h$ on block $b_{i+1}$ gives strictly increasing cuts separating the four vertices of every edge in $D$.
