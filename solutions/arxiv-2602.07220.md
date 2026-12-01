# Disproof of `arxiv-2602.07220` (as formalized in `OMA.S_arxiv_2602_07220.main`)

## Result

We prove `¬ (type_of% @OMA.S_arxiv_2602_07220.main)` in Lean 4 using only the standard axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Proof Sketch

Let $n = 1$, $c = (1) \in \mathbb{C}^1$ (with $\|c\| = 1$), $K_0 = \overline{B}(0, 1)$, and $K_1 = \overline{B}(c, 1) = K_0 + c$. Both $K_0$ and $K_1$ are compact convex bodies in `Space 1` with nonempty interior.

1. **Symmetry of $K_0$:** Since multiplication by $z \in S^1$ preserves the norm, $K_0$ is `Toric`. Taking $Q = \mathrm{id}$, the assumed equivalence `main` applied to $K_0$ yields `MinimalWidth K_0`.
2. **Translation invariance of `MinimalWidth`:** Translation $T(x) = x + c$ is a smooth symplectic diffeomorphism (`fderiv T = id`) and preserves `directionalWidth` (hence `meanWidth`) identically because $(x + c) - (y + c) = x - y$. Since symplectic diffeomorphisms are closed under composition, for every symplectic $f$,
   $$\mathrm{meanWidth}(K_1) = \mathrm{meanWidth}(K_0) \le \mathrm{meanWidth}((f \circ T)(K_0)) = \mathrm{meanWidth}(f(K_1)),$$
   so `MinimalWidth K_1` holds.
3. **Contradiction:** Applying `main` to $K_1$ produces a linear isometry $Q : \mathbb{C}^1 \simeq_{\ell_i} \mathbb{C}^1$ such that $Q(K_1)$ is `Toric`. Taking $z = (-1)$ implies $Q(K_1)$ is symmetric under negation $w \mapsto -w$. Since $2c \in K_1$ (as $\|2c - c\| = 1$), $-Q(2c) = Q(-2c) \in Q(K_1)$, so by injectivity of $Q$ we get $-2c \in K_1$. Yet $\|-2c - c\| = 3 > 1$, contradiction.

(Note: mathematically, Ahn–Kerman Conjecture 3.8 intends equivalence up to unitary maps *and translations*; the formalization omits translation in the right-hand side `∃ Q : Space n ≃ₗᵢ[ℂ] Space n, Toric (Q '' K)`.)
