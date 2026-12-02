# Proof of `Erdos101.erdos_101.R3.H2.R11.H2.R1.H2.R2.H1`

## Statement

For any types $\alpha, \beta, \iota$, finite index set $I \subseteq \iota$, edges $E : \iota \to \operatorname{Finset}\alpha$ with $|E(i)| \le 4$, and witness sets $W : \alpha \to \operatorname{Finset}\beta$ such that for every $i \in I$ the blocks $\{W(p) : p \in E(i)\}$ are pairwise disjoint and each satisfies $|W(p)| \le 4$, there exist a 4-coloring $\mathrm{color} : \beta \to \operatorname{Fin} 4$ and a subset $J \subseteq I$ with $|I| \le 4^{16} |J|$ such that every $i \in J$ admits an injective labeling $\mathrm{label} : \alpha \to \operatorname{Fin} 4$ on $E(i)$ satisfying $\mathrm{color}(a) = \mathrm{label}(p)$ for all $p \in E(i)$ and $a \in W(p)$.

## Proof Method

Pure finite double counting over the uniform coloring space $\Omega = (\{b \in B\} \to \operatorname{Fin} 4)$, where $B = \bigcup_{i \in I} \bigcup_{p \in E(i)} W(p)$:

1. For each $i \in I$, pick an injection $\mathrm{label}_i : \alpha \to \operatorname{Fin} 4$ on $E(i)$ (using $|E(i)| \le 4$). By pairwise disjointness of $\{W(p) : p \in E(i)\}$, each anchor $a \in S(i) = \bigcup_{p \in E(i)} W(p)$ lies in a unique block $W(p)$ and thus has a well-defined target color $\mathrm{target}_i(a) = \mathrm{label}_i(p)$.
2. Since $|S(i)| \le 4 \cdot 4 = 16$, an explicit bijection between colorings in $\Omega$ matching $\mathrm{target}_i$ on $S(i)$ and unrestricted colorings on $B \setminus S(i)$ gives exactly $4^{|B| - |S(i)|}$ satisfying colorings for each $i \in I$, hence $4^{16} \cdot |\{f \in \Omega : f \text{ satisfies } i\}| \ge 4^{|B|} = |\Omega|$.
3. Summing over $i \in I$ and swapping the order of summation yields a coloring $f \in \Omega$ whose surviving set $J = \{i \in I : f \text{ satisfies } i\}$ obeys $|I| \le 4^{16} |J|$.

## Verification

Verified with `tools/check.sh proofs/Erdos101.erdos_101.R3.H2.R11.H2.R1.H2.R2.H1.lean` (`verdict: accepted`, standard axioms only, zero warnings).
