# Proof of `Erdos1052.erdos_1052.R2.H2.R9.H2.R1.H2.R2.H1`

## Target Statement
For all $a, c \in \mathbb{N}$ with $c > 0$ and every finite set $S$ of primes satisfying
$$\prod_{p \in S} (1 + p) \;\Big|\; 2^{a+1} c \prod_{p \in S} p,$$
the map $f(p) = \operatorname{minFac}(\operatorname{ordCompl}_2(1 + p))$ is injective on $\{p \in S : \max(2, c) < f(p)\}$.

## Proof Overview
Suppose for contradiction that two distinct primes $p_1, p_2 \in S$ satisfy $f(p_1) = f(p_2) = q > \max(2, c)$.
1. Since $q > 2 > 1$, $\operatorname{ordCompl}_2(1 + p_1) \neq 1$, so $q$ is prime and divides both $1 + p_1$ and $1 + p_2$.
2. Because $\{p_1, p_2\} \subseteq S$ with $p_1 \neq p_2$, $(1 + p_1)(1 + p_2) \mid \prod_{p \in S} (1 + p)$, whence
   $$q^2 \mid 2^{a+1} c \prod_{p \in S} p.$$
3. Since $q$ is prime with $q > 2$ and $q > c > 0$, $q^2$ is coprime to $2^{a+1} c$, so $q^2 \mid \prod_{p \in S} p$.
4. By primality of $q$ and the elements of $S$, $q \mid \prod_{p \in S} p$ forces $q \in S$; cancelling one factor of $q$ yields $q \mid \prod_{p \in S \setminus \{q\}} p$, forcing $q = r$ for some $r \in S \setminus \{q\}$, a contradiction.
