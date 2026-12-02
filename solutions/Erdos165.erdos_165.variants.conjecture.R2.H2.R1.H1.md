# Proof of `Erdos165.erdos_165.variants.conjecture.R2.H2.R1.H1`

## Statement
For every real $d \ge 2$ and every triangle-free simple graph $G$ on $\mathrm{Fin}\ n$ with $2 |E(G)| \le n d$, there exists an independent set $S \subseteq \mathrm{Fin}\ n$ such that
$$n (\log d - 1) \le |S| \cdot d.$$

## Proof Summary
For $n = 0$ or $\log d \le 1$, $S = \emptyset$ suffices trivially. Otherwise, using Shearer's 1983 independence bound (`shearer_indep`, adapted under Apache-2.0 from `@TheWaler`'s proof in `proofs/Erdos165.erdos_165.variants.upper.lean`), $G$ contains an independent set $I$ with $|I| \ge n \cdot f(\bar{d})$, where $\bar{d} = 2|E(G)|/n \le d$ and $f(x) = \frac{x\log x - x + 1}{(x-1)^2}$ is antitone on $[0,\infty)$. For $d \ge 2$ and $\log d > 1$, $f(\bar{d}) \ge f(d) \ge \frac{\log d - 1}{d}$, giving $n(\log d - 1) \le |I| d$.
