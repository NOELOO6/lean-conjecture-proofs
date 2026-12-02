# Proof of `Erdos1052.erdos_1052.R4.H1.R1.H2.R3.H2.R2.H1.R1.H1`

## Statement
Every finite family $F$ of nonempty closed integer intervals $[a, b]$ admits a pairwise disjoint subfamily $D \subseteq F$ and a transversal $T$ of $F$ with $|T| \le |D|$.

## Proof Summary
By strong induction on $|F|$: for nonempty $F$, choose $e_0 \in F$ with minimum right endpoint $e_0.2$, recurse on $F' = \{e \in F : e_0.2 < e.1\}$, and adjoin $e_0$ to $D'$ and $e_0.2$ to $T'$. Every interval in $F \setminus F'$ contains $e_0.2$ by minimality of $e_0.2$, and $e_0$ is disjoint from every interval in $D' \subseteq F'$.
