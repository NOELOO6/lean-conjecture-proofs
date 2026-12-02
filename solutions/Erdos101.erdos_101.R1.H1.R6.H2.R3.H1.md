# Proof of `Erdos101.erdos_101.R1.H1.R6.H2.R3.H1`

## Target
Prove `OMA.R_Erdos101_erdos_101_R1_H1_R6_H2_R3.H1` (disjoint block packing of common four-point pencil companions at interpolation anchors for Erdős Problem 101).

## Method
1. **Pruning anchor-secant neighbours**: Let $A = \text{as.toFinset}$ with $|A| \le m := \text{as.length}$. Discard from $W$ all points lying on $\operatorname{line}[a, b]$ for distinct $a, b \in A$. Any such line meeting $W$ at $w$ equals $\operatorname{line}[a, w]$ and is therefore a four-point line in $S$, so at most $4m^2$ points are removed. From $8 D m^2 \le |S| \le D |W|$ ($D > 0$) we obtain $8m^2 \le |W|$, leaving $W' \subseteq W$ with $|W| \le 2 |W'|$.
2. **Companion extraction**: For $w \in W'$ and $a \in A$, $\operatorname{line}[a, w]$ meets $A$ only at $a$, so removing $a$ and $w$ from $S \cap \operatorname{line}[a, w]$ leaves exactly two companions `f a w 0 ≠ f a w 1` in $S \setminus (A \cup \{w\})$.
3. **Block size and point multiplicity**: For each $w$, the block `block w = {w} ∪ {f a w i : a ∈ A, i ∈ Fin 2}` has size at most $1 + 2m$. Every point $q \in \mathbb{R}^2$ lies in `block w` for at most $1 + 3m$ points $w \in W'$ (at most one with $w = q$, plus at most three other points of $S$ on $\operatorname{line}[a, q]$ for each $a \in A$).
4. **Maximal disjoint packing**: Choosing a maximum-cardinality subset $U \subseteq W'$ with pairwise-disjoint blocks covers every $w \in W'$ by some block of $U$, yielding $|W'| \le (1 + 2m)(1 + 3m)|U|$ and $|S| \le D \cdot 2(1 + 2m)(1 + 3m)|U|$. Block disjointness implies `f a w i ∉ U` and separates centres $w \in U$, while the absence of secondary anchors on $\operatorname{line}[a, w]$ separates $a \in A$, giving injectivity on $A \times U \times \operatorname{Fin} 2$.
