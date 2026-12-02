# Proof of `Erdos142.erdos_142.variants.lower.R51.H1.R2.H1.R1.H1.R2.H2`

## Statement
For all real $c > 0$, $\varepsilon > 0$, and $m \in \mathbb{N}$, eventually as $x \to \infty$,
$$\exp(-c x^\varepsilon) \cdot x^m \le 1.$$

## Proof Summary
Choose $k \in \mathbb{N}$ such that $m + 1 \le \varepsilon k$, and set $C = (c/k)^k > 0$. For all $x \ge \max(1, C^{-1})$, putting $u = (c/k) x^\varepsilon \ge 0$ and applying $u \le e^u$ gives
$$x^m \le (C x) x^m = C x^{m+1} \le C x^{\varepsilon k} = u^k \le (e^u)^k = \exp(c x^\varepsilon),$$
whence $\exp(-c x^\varepsilon) x^m \le 1$.
