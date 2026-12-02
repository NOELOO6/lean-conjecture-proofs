# Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R4.H2.R1.H1

## Statement
Unconditional Varnavides affine subprogression supersaturation in $\mathbb{Z}/p\mathbb{Z}$ ($p$ prime, $2 \le k$, $2 \le L \le p$): if every $k$-AP-free subset of $\{1, \dots, L\}$ has cardinality at most $M$, then every subset $A \subseteq \mathbb{Z}/p\mathbb{Z}$ satisfies
$$(p - 1) L |A| \le (p - 1) p M + L^3 |AP_k^*(A)|,$$
where $AP_k^*(A) = \{(u_1, u_2) \in (\mathbb{Z}/p\mathbb{Z})^2 : u_2 \ne 0 \text{ and } u_1 + i u_2 \in A \text{ for all } 0 \le i < k\}$.

## Proof Outline
1. For each affine map $(x, t) \in \mathbb{Z}/p\mathbb{Z} \times (\mathbb{Z}/p\mathbb{Z})^\times$, define the pullback $S(x, t) = \{j \in [1, L] : x + j t \in A\}$. Summing $|S(x, t)|$ over all $p(p-1)$ pairs yields $(p-1) L |A|$ by translation invariance in $x$.
2. If $S(x, t)$ contains no nontrivial $k$-AP, then $|S(x, t)| \le M$; otherwise $|S(x, t)| \le L \le M + L$.
3. Choosing one nontrivial $k$-AP $(a, d)$ in each bad pullback $S(x, t)$ satisfies $1 \le a \le L$ and $1 \le d < L \le p$, so $(d : \mathbb{Z}/p\mathbb{Z}) \ne 0$. Hence $(x, t) \mapsto ((x + a t, d t), (a, d))$ injects the set of bad pairs into $AP_k^*(A) \times [1, L]^2$, giving $|\text{bad}| \le L^2 |AP_k^*(A)|$ and completing the bound.
