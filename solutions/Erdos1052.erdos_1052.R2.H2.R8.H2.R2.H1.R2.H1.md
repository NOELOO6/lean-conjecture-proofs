# Proof of `Erdos1052.erdos_1052.R2.H2.R8.H2.R2.H1.R2.H1`

## Statement
For the peeling step `peel (n, b)` that extracts the largest prime $p \mid n$ outside $\{2, 3, 139\}$ and replaces $(n, b)$ by $((n/p)(p+1), p)$ when $p < b$ and $p \notin \{5, 19, 23, 137, 151, 547, 4831, 9661\}$ (leaving $(n,b)$ fixed if $p = 0$ and transitioning to $(0, 0)$ otherwise), any positive terminal value $v = (\mathrm{peel}^{[k]}(n, b))_1$ yields a finite set $P$ of primes $< b$ avoiding $\{2, 3, 5, 19, 23, 137, 139, 151, 547, 4831, 9661\}$ such that
$$n \prod_{p \in P} (p + 1) = v \prod_{p \in P} p.$$

## Proof Summary
By induction on $k$ over arbitrary $(n, b)$: the base case $k = 0$ takes $P = \emptyset$; a fixed step ($p = 0$) applies the inductive hypothesis directly; the error state $(0, 0)$ is fixed by `peel` and contradicts $v > 0$; and an active step peels $p \in \mathrm{primeFactors}(n) \setminus \{2, 3, 139\}$, applies the inductive hypothesis to $((n/p)(p+1), p)$ to obtain $P'$ of primes strictly below $p$ (so $p \notin P'$), and adjoins $p$ to $P'$.
