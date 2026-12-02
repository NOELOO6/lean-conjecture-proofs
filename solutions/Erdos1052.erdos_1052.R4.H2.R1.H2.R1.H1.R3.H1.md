# Proof of `Erdos1052.erdos_1052.R4.H2.R1.H2.R1.H1.R3.H1`

## Statement
For every odd prime $q$ and every odd integer $e \ge 3$, there exists an odd prime $r$ such that $r \mid 1 + q^e$ and $r \nmid q^k - 1$ for all $0 < k < 2e$.

## Proof Summary
Following Bang–Zsigmondy for $q^{2e} - 1$ with $q \ge 3$ and odd $e \ge 3$ (adapted under Apache-2.0 from `proofs/Erdos1052.erdos_1052.R2.H1.R4.H2.R2.H2.lean`, authored by `@peva3`), $\Phi_{2e}(q) > (q - 1)^{\varphi(2e)} \ge 2^{\varphi(e)} > e$, while $\Phi_{2e}(q)$ is odd and every odd prime $p \mid 2e$ divides $\Phi_{2e}(q)$ to at most the first power by lifting the exponent. Hence $\Phi_{2e}(q)$ has a prime divisor $r \nmid 2e$. Then $q \bmod r$ is a primitive $(2e)$-th root of unity, so $r > 2e \ge 6$ is odd, $q^e \equiv -1 \pmod r$ (giving $r \mid 1 + q^e$), and $\mathrm{ord}_r(q) = 2e$ excludes $r \mid q^k - 1$ for $0 < k < 2e$.
