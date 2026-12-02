# Proof of `Erdos1052.erdos_1052.R1.H2.R6.H2.R1.H1.R2.H1`

## Statement
For every odd integer $x \ge 3$ and odd prime $q$ dividing $1 + x^q$, there exists a prime $p$ such that $2q \mid p - 1$ and $q^2 p \mid 1 + x^q$.

## Proof Summary
By Fermat's little theorem, $q \mid 1 + x^q$ implies $q \mid x + 1$; expanding $(qk - 1)^q + 1$ by the binomial theorem shows $q^2 \mid 1 + x^q$. Independently, Bang–Zsigmondy at $(x, q)$ (adapted under Apache-2.0 from `proofs/Erdos1052.erdos_1052.R2.H1.R4.H2.R2.H2.lean`, authored by `@peva3`) produces a prime $p \mid \Phi_{2q}(x)$ with $p \nmid 2q$, giving $\mathrm{ord}_p(x) = 2q$, hence $2q \mid p - 1$, $p > 2q > q$, and $p \mid 1 + x^q$. Coprimality of $q^2$ and $p$ yields $q^2 p \mid 1 + x^q$.
