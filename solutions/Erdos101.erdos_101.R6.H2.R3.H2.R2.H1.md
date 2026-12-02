# Proof of `Erdos101.erdos_101.R6.H2.R3.H2.R2.H1`

## Statement
Given a finite set $B \subset \mathbb{R}^2$ and maps $f_1, f_2 : \mathbb{R}^2 \to \mathbb{R}^2$ each having fiber size at most $3$ on $B$, there exists $M \subseteq B$ with $|B| \le 5 |M|$ on which both $f_1$ and $f_2$ are injective.

## Proof Summary
By strong induction on $|B|$: for nonempty $B$, pick $b \in B$ and remove $K = \{x \in B : f_1(x) = f_1(b)\} \cup \{x \in B : f_2(x) = f_2(b)\}$. Since $b$ belongs to both fibers, $|K| \le 3 + 3 - 1 = 5$. Recursing on $B \setminus K$ yields $M'$ disjoint from $K$, and $M = \{b\} \cup M'$ satisfies $|B| = |B \setminus K| + |K| \le 5 |M'| + 5 = 5 |M|$ with both $f_1, f_2$ injective on $M$.
