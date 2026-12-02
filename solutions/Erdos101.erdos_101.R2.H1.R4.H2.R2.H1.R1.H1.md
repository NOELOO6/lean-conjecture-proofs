# Proof of `Erdos101.erdos_101.R2.H1.R4.H2.R2.H1.R1.H1`

## Target
Prove `OMA.R_Erdos101_erdos_101_R2_H1_R4_H2_R2_H1_R1.H1`: for any finite set $T'$ and function $f : \alpha \to \beta$,
$$|T'|^2 \le |f(T')| \cdot \bigl(|\{(e_1, e_2) \in T'^{\text{offDiag}} : f(e_1) = f(e_2)\}| + |T'|\bigr).$$

## Method
1. Partition $T'$ into its fibres $\operatorname{fib}(y) = \{e \in T' : f(e) = y\}$ over $S = f(T')$, yielding $|T'| = \sum_{y \in S} |\operatorname{fib}(y)|$.
2. Count the set $P = \{(e_1, e_2) \in T' \times T' : f(e_1) = f(e_2)\}$ in two ways: splitting into off-diagonal and diagonal pairs gives $|P| = |\{(e_1, e_2) \in T'^{\text{offDiag}} : f(e_1) = f(e_2)\}| + |T'|$, while partitioning by common image $y \in S$ gives $|P| = \sum_{y \in S} |\operatorname{fib}(y)|^2$.
3. Expanding $0 \le \sum_{y, z \in S} (|\operatorname{fib}(y)| - |\operatorname{fib}(z)|)^2$ yields the discrete Cauchy–Schwarz inequality $(\sum_{y \in S} |\operatorname{fib}(y)|)^2 \le |S| \sum_{y \in S} |\operatorname{fib}(y)|^2$.
