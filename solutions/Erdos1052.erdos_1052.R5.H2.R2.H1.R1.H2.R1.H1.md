# Proof of `Erdos1052.erdos_1052.R5.H2.R2.H1.R1.H2.R1.H1`

## Statement
For primes $p, q$ with $q \ne 2$ and $e > 0$ such that $q \mid 1 + p^e$,
$$v_q(1 + p^e) = v_q(p^{q - 1} - 1) + v_q(e).$$

## Proof Summary
We establish the odd-prime Lifting-The-Exponent (LTE) identity $v_q(a^n - 1) = v_q(a - 1) + v_q(n)$ for $a \ge 2$, $q \mid a - 1$, $n > 0$ via the binomial expansion for $n = q$ and the geometric-sum quotient for $q \nmid k$. Since $q \mid 1 + p^e$ and $q$ is odd, $q \nmid p^e - 1$, so $v_q(1 + p^e) = v_q(p^{2e} - 1)$. Letting $d = \operatorname{ord}_q(p)$, we have $d \mid q - 1$ and $d \mid 2e$ with $q \nmid d$ and $q \nmid (q - 1)/d$. Applying LTE with base $a = p^d$ gives $v_q(p^{q - 1} - 1) = v_q(p^d - 1)$ and $v_q(p^{2e} - 1) = v_q(p^d - 1) + v_q(2e/d) = v_q(p^{q-1} - 1) + v_q(e)$.
