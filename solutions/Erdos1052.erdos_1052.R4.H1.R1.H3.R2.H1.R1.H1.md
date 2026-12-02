# Proof of `Erdos1052.erdos_1052.R4.H1.R1.H3.R2.H1.R1.H1`

## Statement
For any $n \neq 0$ and $a \mid 2n$, if $a$ does not divide
$$2 \prod_{\substack{r \in \mathrm{primeFactors}(n) \\ r = 2 \;\lor\; v_r(n) \ge 2}} r^{v_r(n)},$$
then there exists $p \in \mathrm{primeFactors}(n)$ with $p \neq 2$, $v_p(n) = 1$, and $p \mid a$.

## Proof Summary
Split the prime factorization $n = M_1 M_2$ into $M_1$ (the retained factors with $r = 2$ or $v_r(n) \ge 2$) and $M_2$ (the deleted odd primes with $v_p(n) = 1$). If no prime $p$ in the support of $M_2$ divided $a$, then $\gcd(a, M_2) = 1$, whence $a \mid (2 M_1) M_2$ would force $a \mid 2 M_1$, contradicting the hypothesis.
