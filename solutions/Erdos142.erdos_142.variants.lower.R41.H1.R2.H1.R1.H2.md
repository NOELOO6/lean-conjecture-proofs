# Proof of `Erdos142.erdos_142.variants.lower.R41.H1.R2.H1.R1.H2`

## Target
Prove `OMA.R_Erdos142_erdos_142_variants_lower_R41_H1_R2_H1_R1.H2`: for every $C > 0$ and $k \in \mathbb{N}$, for all sufficiently large $N \in \mathbb{N}$ and every $q \in \mathbb{N}$ with $q \le (\log N)^4$,
$$C (2 + \log q)^k \le \log N.$$

## Method
1. From $1 + t \le e^t$ applied to $t = y / (k + 1)$ ($y \ge 0$), raising both sides to the $(k + 1)$-th power yields $y^{k + 1} \le (k + 1)^{k + 1} e^y$.
2. Setting $K = (k + 1)^{k + 1}$, $Y_0 = \max(1, C \cdot 6^k K)$, and $N_0 = \lceil \exp(\exp Y_0) \rceil + 1$, every $N \ge N_0$ satisfies $x := \log N \ge \exp Y_0 > 1$ and $y := \log x \ge Y_0 \ge 1$.
3. For every $q \in \mathbb{N}$ with $q \le x^4$ (including $q = 0$, where $\log 0 = 0$), we have $0 \le \log q \le 4 y$, hence $0 \le 2 + \log q \le 6 y$, so
   $$K \cdot C (2 + \log q)^k \le (C \cdot 6^k K) y^k \le y^{k + 1} \le K e^y = K x,$$
   and cancelling $K > 0$ completes the proof.
