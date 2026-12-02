# Proof of `erdos-451.R2.H1`

We transfer the natural-exponent growth hypotheses on `f : ℕ → ℕ` to the real-exponent statement of Erdős Problem 451:

1. **Upper bound (`f k < exp (ε * k)`):** For any real $\varepsilon > 0$, choose a natural number $m > \frac{\log 2}{\varepsilon}$ (so $m > 0$ and $\log 2 < m \varepsilon$). Eventually $f(k)^m < 2^k = \exp(k \log 2) \le \exp(m \varepsilon k) = \exp(\varepsilon k)^m$, which forces $f(k) < \exp(\varepsilon k)$.
2. **Lower bound (`k ^ d < f k`):** For any real $d > 0$, choose a natural number $n \ge d$. Eventually $k \ge 1$ and $k^n < f(k)$, so $k^d \le k^n < f(k)$ by monotonicity of `Real.rpow` in the exponent for base $\ge 1$.
