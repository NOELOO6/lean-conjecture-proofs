# Proof of `Erdos1052.erdos_1052.R20.H1`

## Statement
1. For every prime $p \neq 5$ and $e \ge 1$, $5 \mid 1 + p^e$ iff $(p \equiv 4 \pmod 5 \land e \equiv 1 \pmod 2)$ or $((p \equiv 2 \text{ or } 3 \pmod 5) \land e \equiv 2 \pmod 4)$.
2. For any $n > 0$ satisfying $\prod_{p \in \mathrm{primeFactors}(n)} (1 + p^{v_p(n)}) = 2n$, letting $D_5$ be the set of prime factors $p \neq 5$ of $n$ matching the criterion above: $v_5(n) = \sum_{p \in D_5} v_5(1 + p^{v_p(n)})$, $|D_5| \le v_5(n)$, $5 \nmid n \leftrightarrow D_5 = \emptyset$, $v_2(n) \equiv 2 \pmod 4 \to 5 \mid n$, and $v_5(n) = 1 \leftrightarrow \exists p_0,\; D_5 = \{p_0\} \land v_5(1 + p_0^{v_{p_0}(n)}) = 1$.

## Proof Summary
By periodicity of $p^e \bmod 5$ with period $4$, a direct 16-case check on $(p \bmod 5, e \bmod 4)$ establishes the divisibility criterion. Taking $v_5$ of the product equation and dropping zero terms outside $D_5$ yields $v_5(n) = \sum_{p \in D_5} v_5(1 + p^{v_p(n)})$, from which all five consequences follow directly.
