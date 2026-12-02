# Proof of `Erdos142.erdos_142.variants.lower.R31.H1.R2.H1.R1.H2`

## Target
Prove `OMA.R_Erdos142_erdos_142_variants_lower_R31_H1_R2_H1_R1.H2`: for any finite set $A \subset \mathbb{N}$ with $\min A \ge 2^m$ and any nonnegative sequence $u : \mathbb{N} \to \mathbb{R}$ satisfying $|A \cap [2^j, 2^{j+1})| / 2^j \le u(j) - u(j+1)$ for all $j \ge m$,
$$\sum_{a \in A} \frac{1}{a} \le u(m).$$

## Method
1. Set $M = \max(m, \sup A + 1)$ so $m \le M$ and $a < 2^M$ for every $a \in A$.
2. Partition $A$ into the pairwise-disjoint dyadic blocks $A \cap [2^j, 2^{j+1})$ for $j \in [m, M)$ via $j = \lfloor \log_2 a \rfloor$.
3. Bound each block sum by $\sum_{a \in A \cap [2^j, 2^{j+1})} a^{-1} \le |A \cap [2^j, 2^{j+1})| / 2^j \le u(j) - u(j+1)$.
4. Sum over $j \in [m, M)$ to telescope to $u(m) - u(M) \le u(m)$ using $u(M) \ge 0$.
