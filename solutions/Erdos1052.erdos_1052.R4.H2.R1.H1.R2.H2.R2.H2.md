# Proof of `Erdos1052.erdos_1052.R4.H2.R1.H1.R2.H2.R2.H2`

## Statement
For every prime $p \equiv 1 \pmod 4$ and every integer $a \ge 4$, there exists an odd prime $r$ such that $r \mid 1 + p^a$ and $\operatorname{ord}_r(p) = 2a$.

## Proof Strategy
Let $p$ be a prime with $p \equiv 1 \pmod 4$ (hence $p \ge 5$ and $p$ is odd) and $a \ge 4$, and put $n = 2a \ge 8$. We split on whether $n$ is a power of $2$:

1. **Power-of-two case ($2a = 2^k$, $k \ge 3$):**
   Since $p \equiv 1 \pmod 4$, we have $1 + p^a \equiv 2 \pmod 4$, so $N = (1 + p^a)/2$ is odd and satisfies $N \ge (1 + 5^4)/2 = 313 > 1$. Any prime divisor $r \mid N$ is odd and divides $1 + p^a$, hence $p^a \equiv -1 \pmod r$. Because $r$ is odd, $-1 \not\equiv 1 \pmod r$, so $p^{2a} \equiv 1 \pmod r$ while $p^a \not\equiv 1 \pmod r$. Thus $\operatorname{ord}_r(p) \mid 2^k$ and $\operatorname{ord}_r(p) \nmid 2^{k-1}$, forcing $\operatorname{ord}_r(p) = 2^k = 2a$.

2. **Non-power-of-two case ($2a \ne 2^k$):**
   We consider $\Phi_n(p) \in \mathbb{Z}$.
   - First, $\Phi_n(p)$ is odd: writing $n = 2^s m$ with $2 \nmid m$, we have $m \ne 1$. If $2 \mid \Phi_n(p)$, then $p \equiv 1 \pmod 2$ would be a primitive $m$-th root of unity in $\mathbb{Z}/2\mathbb{Z}$, forcing $m = \operatorname{ord}_2(1) = 1$, a contradiction.
   - Second, $|\Phi_n(p)| \ge (p - 1)^{\varphi(n)} \ge 4 > 1$.
   - Suppose for contradiction that no prime $q$ has $\operatorname{ord}_q(p) = n$. Then every prime divisor $q \mid \Phi_n(p)$ is odd and divides $n$. By the cyclotomic prime-power lemma (`P_lemma`), $q$ must be the largest prime factor $r = \max\text{PF}(n) \ge 3$ and $r^2 \nmid \Phi_n(p)$, giving $|\Phi_n(p)| \le r$.
   - Writing $n = r^s m$ with $s \ge 1$ and $r \nmid m$, the cyclotomic expansion bound (`lower_bound`) yields
     $$\bigl(u^r - 1\bigr)^{\varphi(m)} \le |\Phi_n(p)| \cdot (u + 1)^{\varphi(m)}, \qquad u = p^{r^{s-1}} \ge 5 \ge \tfrac{14}{5}.$$
     Since $r \ge 3$ and $u \ge 14/5$, we have $r(u + 1) < u^r - 1$, hence $r < |\Phi_n(p)|$, contradicting $|\Phi_n(p)| \le r$.
   - Therefore some prime $r$ satisfies $\operatorname{ord}_r(p) = 2a$. Since $2a \ge 8 > 1 = \operatorname{ord}_2(p)$, we have $r \ne 2$; and from $p^{2a} \equiv 1 \pmod r$ with $p^a \not\equiv 1 \pmod r$, we deduce $p^a \equiv -1 \pmod r$, i.e. $r \mid 1 + p^a$.

## Attribution
The cyclotomic Zsigmondy helper lemmas (`maxPF` through `conclude`) are adapted under the Apache-2.0 license from the merged proofs `proofs/Erdos1052.erdos_1052.R5.H1.lean` (`@yongukpark`, `@Hankyone`), `proofs/mo-383878.lean` (`@JamesSlash`), and `proofs/Erdos977.erdos_977.variants.schinzel.lean` (`@sebastianbachmaier`).
