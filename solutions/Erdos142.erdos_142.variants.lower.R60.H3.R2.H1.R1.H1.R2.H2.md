# Proof of `Erdos142.erdos_142.variants.lower.R60.H3.R2.H1.R1.H1.R2.H2`

## Statement
For all real $K > 0$ and $\varepsilon > 0$, there exists $C \in \mathbb{N}$ such that for all positive integers $N, r$ with $C (1 + \log r)^C \le \log N$, there exists $m \in \mathbb{N}$ satisfying $N \le 2^m$ and
$$r \cdot \bigl(K \cdot 2^m \cdot \exp(-m^\varepsilon)\bigr) < N.$$

## Proof Summary
Choose $C \in \mathbb{N}$ with $C > \max(1, 1/\varepsilon, B^{1/\varepsilon})$ where $B = \max(1, \log(2K) + 2)$. Taking $m = \lfloor \log_2 N \rfloor + 1$ gives $N \le 2^m \le 2N$ and $\log N \le m \log 2 \le m$, so
$$m^\varepsilon \ge C^\varepsilon (1 + \log r)^{C\varepsilon} \ge C^\varepsilon (1 + \log r) > \log(2K) + \log r.$$
Exponentiating yields $2Kr < \exp(m^\varepsilon)$, hence $r K 2^m \exp(-m^\varepsilon) \le 2Kr N \exp(-m^\varepsilon) < N$.
