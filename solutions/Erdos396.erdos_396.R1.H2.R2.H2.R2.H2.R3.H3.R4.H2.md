# Proof of `Erdos396.erdos_396.R1.H2.R2.H2.R2.H2.R3.H3.R4.H2`

## Statement

Given a prime $p$ and naturals $i < p$, $i \le n$ with $p \mid n - i$ and $q = (n - i)/p$,
$$\#\{j \in [1, \lfloor\log_p(2q)\rfloor] : p^j \le 2(q \bmod p^j)\} \le \#\{j \in [1, \lfloor\log_p(2n)\rfloor] : p^j \le 2(n \bmod p^j)\}.$$

## Proof Sketch

Since $p \mid n - i$ and $i \le n$, we have $n = pq + i$. We apply `Finset.card_le_card_of_injOn` with the injective shift map $j \mapsto j + 1$:
1. For any $j \in [1, \lfloor\log_p(2q)\rfloor]$, $2q \neq 0$ and $p^j \le 2q$, whence $p^{j+1} = p \cdot p^j \le 2pq \le 2n$, giving $1 \le j + 1 \le \lfloor\log_p(2n)\rfloor$.
2. Writing $q = p^j \lfloor q/p^j \rfloor + (q \bmod p^j)$ gives $n = p^{j+1}\lfloor q/p^j \rfloor + (p(q \bmod p^j) + i)$ with $p(q \bmod p^j) + i < p(q \bmod p^j + 1) \le p^{j+1}$, so $n \bmod p^{j+1} = p(q \bmod p^j) + i$.
3. Multiplying $p^j \le 2(q \bmod p^j)$ by $p$ yields $p^{j+1} \le 2p(q \bmod p^j) \le 2(n \bmod p^{j+1})$.
