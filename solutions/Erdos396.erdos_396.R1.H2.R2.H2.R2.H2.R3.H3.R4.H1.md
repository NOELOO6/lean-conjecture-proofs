# Proof of `Erdos396.erdos_396.R1.H2.R2.H2.R2.H2.R3.H3.R4.H1`

## Statement

Whenever $k + 1 \le n$ and $(k + 1)!^2 \mid n + 1$, there exists $L : \mathbb{N} \to \mathbb{N}$ such that for every prime $p \le k + 1$:
- $p^{L(p)} \mid n + 1$, and
- $v_p((k + 1)!) + v_p\binom{n}{k+1} \le L(p)$.

## Proof Sketch

Take $L(p) := 2 v_p((k+1)!)$.
1. Since $p^{v_p((k+1)!)} \mid (k+1)!$, squaring gives $p^{2 v_p((k+1)!)} \mid (k+1)!^2 \mid n + 1$.
2. Using $(k+1)! \binom{n}{k+1} = n^{\underline{k+1}} = \prod_{i=0}^{k} (n - i)$, we have
   $v_p((k+1)!) + v_p\binom{n}{k+1} = \sum_{i=0}^{k} v_p(n - i)$.
3. For each $p \le k+1$, $v := v_p((k+1)!) \ge 1$, and for $0 \le i \le k$ we have $v_p(i+1) \le v < 2v$. Setting $m = \min(v_p(n-i), 2v)$, $p^m$ divides both $n+1$ and $n-i$, hence divides $(n+1) - (n-i) = i+1$, forcing $m \le v_p(i+1) < 2v$ and therefore $v_p(n-i) \le v_p(i+1)$.
4. Summing over $i \in [0, k]$ yields $\sum_{i=0}^k v_p(n-i) \le \sum_{i=0}^k v_p(i+1) = v_p((k+1)!) = v \le 2v = L(p)$.
