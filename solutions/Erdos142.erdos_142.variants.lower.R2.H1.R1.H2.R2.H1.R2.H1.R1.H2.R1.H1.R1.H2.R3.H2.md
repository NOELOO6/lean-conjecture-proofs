# Erdos142.erdos_142.variants.lower.R2.H1.R1.H2.R2.H1.R2.H1.R1.H2.R1.H1.R1.H2.R3.H2

## Statement
Unconditional Gowers $U^3$ generalized von Neumann inequality for 4-AP-free subsets of $\mathbb{Z}/p\mathbb{Z}$ ($p \ge 5$ prime): letting $\alpha = |E|/p$ and $f = \mathbf{1}_E - \alpha$,
$$(|E| - \alpha^4 p^2)^8 \le 3^8 p^{12} \sum_{x, h_1, h_2, h_3 \in \mathbb{Z}/p\mathbb{Z}} \prod_{\omega \in \{0,1\}^3} f(x + \omega \cdot h).$$

## Proof Outline
1. Since $E$ contains no nontrivial 4-AP ($d \ne 0$), $\Lambda(\mathbf{1}_E, \mathbf{1}_E, \mathbf{1}_E, \mathbf{1}_E) = |E|$.
2. Expanding $\mathbf{1}_E = f + \alpha$ via a 4-term telescope gives $|E| - \alpha^4 p^2 = \Lambda(\mathbf{1}_E, \mathbf{1}_E, \mathbf{1}_E, f) + \Lambda(\mathbf{1}_E, \mathbf{1}_E, f, \alpha)$ because the last two terms vanish from $\sum f = 0$. Reindexing casts both surviving terms as $T_4(f, A, B, C) = \sum_{y,d} f(y) A(y+d) B(y+2d) C(y+3d)$ with $|A|,|B|,|C| \le 1$.
3. Three Cauchy–Schwarz steps successively eliminate $C$, $B$, and $A$, giving $T_4(f, A, B, C)^8 \le p^{12} \sum_{k_1,k_2,k_3,y} \Delta_{-k_3}\Delta_{-2k_2}\Delta_{-3k_1} f(y)$.
4. Because $p \ge 5$ is prime, $-1, -2, -3$ are nonzero in $\mathbb{Z}/p\mathbb{Z}$, so rescaling identifies the sum with the unnormalized $U^3$ norm. Combining the two terms yields $(u+v)^8 \le 256 p^{12} U_3(f) \le 3^8 p^{12} U_3(f)$.
