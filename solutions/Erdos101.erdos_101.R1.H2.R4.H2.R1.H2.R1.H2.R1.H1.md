# Proof of `Erdos101.erdos_101.R1.H2.R4.H2.R1.H2.R1.H2.R1.H1`

## Statement

For any bivariate real polynomials $G, Q \in \mathbb{R}[X_0, X_1]$ such that $G$ is absolutely irreducible (`Irreducible (G.map (algebraMap ℝ ℂ))`) with $\deg G \ge 4$, and $Q \ne 0$ with $\deg Q \le 3$, any finite set $V \subset \mathbb{R}^2$ of common zeros of $G$ and $Q$ satisfies
$$|V| \le 3 \deg G.$$

## Proof Sketch

We prove the full affine plane Bézout bound $|V| \le \deg G \cdot \deg Q$ via exact dimension counting on bounded-degree bivariate polynomials (Koszul syzygy rank–nullity):

1. **Primality in $\mathbb{R}[X_0, X_1]$:** Every polynomial $P \in \mathbb{R}[X_0, X_1]$ whose complexification is a unit must have total degree $0$ and nonzero constant term, hence is already a unit in $\mathbb{R}[X_0, X_1]$. Thus absolute irreducibility of $G$ implies irreducibility in the UFD $\mathbb{R}[X_0, X_1]$, hence `Prime G`. Since $\deg Q \le 3 < 4 \le \deg G$ and $Q \ne 0$, we have $G \nmid Q$.
2. **Dimension of bounded-degree polynomials:** Let $R_m = \{P \in \mathbb{R}[X_0, X_1] : \deg P \le m\}$. An explicit monomial-coefficient linear equivalence $R_m \simeq_{\mathbb{R}} (\{(a,b) : a + b \le m\} \to \mathbb{R})$ gives $2 \dim_{\mathbb{R}} R_m = (m+1)(m+2)$.
3. **Exact syzygy sequence:** Set $d = \deg G$, $e = \deg Q$, and $N = d + e + |V|$. Define $\Phi : R_{N-d} \times R_{N-e} \to R_N$ by $(A, B) \mapsto A G + B Q$. By primality of $G$ and $G \nmid Q$, $A G + B Q = 0$ holds if and only if $(A, B) = (-CQ, CG)$ for a unique $C \in R_{N-d-e}$. Rank–nullity gives
   $$\dim \operatorname{im}(\Phi) + \dim R_{N-d-e} = \dim R_{N-d} + \dim R_{N-e}.$$
4. **Lagrange interpolation and bound:** For each $p \in V$, taking $P_p = \prod_{q \in V \setminus \{p\}} L_{p,q}$ where $L_{p,q}$ is $X_0 - q_0$ if $q_0 \ne p_0$ and $X_1 - q_1$ otherwise gives a polynomial of degree $\le |V| \le N$ vanishing on $V \setminus \{p\}$ and nonzero at $p$. Hence the evaluation map $\operatorname{ev}_V : R_N \to \mathbb{R}^V$ is surjective, and $\operatorname{im}(\Phi) \subseteq \ker(\operatorname{ev}_V)$ since $G$ and $Q$ vanish on $V$. Therefore
   $$|V| = \dim R_N - \dim \ker(\operatorname{ev}_V) \le \dim R_N - \dim \operatorname{im}(\Phi) = d e \le 3 d.$$
