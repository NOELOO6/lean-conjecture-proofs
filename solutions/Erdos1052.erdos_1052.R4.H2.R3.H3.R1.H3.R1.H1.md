# Proof of `Erdos1052.erdos_1052.R4.H2.R3.H3.R1.H3.R1.H1`

## Statement
For every natural number $n$,
$$\operatorname{IsUnitaryPerfect}(n) \iff 0 < n \wedge \prod_{p \in \operatorname{primeFactors}(n)} \bigl(1 + p^{v_p(n)}\bigr) = 2n.$$

## Proof Summary
For any $n > 0$, adjoin $n$ to `Erdos1052.properUnitaryDivisors n` to obtain the set $U$ of all unitary divisors $d \in [1, n]$ with $d \mid n$ and $\gcd(d, n/d) = 1$. The map $T \mapsto \prod_{p \in T} p^{v_p(n)}$ from `n.primeFactors.powerset` to $U$ is a bijection with inverse $d \mapsto d.\mathrm{primeFactors}$, so expanding $\prod_{p \in n.\mathrm{primeFactors}} (1 + p^{v_p(n)})$ via `Finset.prod_one_add` gives
$$\left(\sum_{d \in \operatorname{properUnitaryDivisors}(n)} d\right) + n = \prod_{p \in n.\mathrm{primeFactors}} \bigl(1 + p^{v_p(n)}\bigr).$$
Equating this with $2n$ immediately yields the equivalence with `Erdos1052.IsUnitaryPerfect n`.
