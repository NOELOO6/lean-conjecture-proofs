# Proof of `Erdos101.erdos_101.R3.H2.R11.H2.R1.H2.R3.H1`

## Statement

Let `close(S)` denote the set of points in $\mathbb{R}^2$ that either belong to $S$ or are the intersection of two distinct lines each spanned by two distinct points of $S$. For every $s, C \in \mathbb{N}$ with $s > 0$, there exist $N, E \in \mathbb{N}$ such that whenever $T, B \subset \mathbb{R}^2$ are finite with $|T| \ge N$, no five points of $T$ collinear, $|B|^2 \le C |T|$, $T \subseteq \operatorname{close}(B)$, and $F$ is a finite family of 4-point lines of $T$ with $|T|^2 \le s |F|$, there exist $A \subseteq B$ with $|A|^8 \le E |T|^3$ and $G \subseteq F$ with $|F| \le 2 |G|$ such that every point $p \in T$ lying on any $L \in G$ belongs to $\operatorname{close}(\operatorname{close}(A))$.

## Proof Method

We formalize the finite probabilistic second-moment sampling argument completely elementarily using uniform averaging over the finite function space $\Omega = (\{b \in B\} \to \operatorname{Fin} M)$ (no measure theory required):

1. **High-degree pruning:** Remove from $F$ every line incident to a point $p \in T$ with $16 s |\operatorname{pencil}(p)| < |T|$. Double counting discards at most $|F|/16$ lines, leaving $F_{\text{good}} \subseteq F$.
2. **8-anchor pencil witnesses:** From $T \subseteq \operatorname{close}(B)$, assign each $q \in T$ a witness set $W(q) \subseteq B$ of size $1 \le |W(q)| \le 4$ such that $W(q) \subseteq A \implies q \in \operatorname{close}(A)$. For each line $L \in \operatorname{pencil}(p)$, pick two distinct points $x_L, y_L \in (T \cap L) \setminus \{p\}$ and set $U_p(L) = W(x_L) \cup W(y_L)$ ($1 \le |U_p(L)| \le 8$). Two distinct lines $L_1, L_2 \in \operatorname{pencil}(p)$ with $U_p(L_1), U_p(L_2) \subseteq A$ certify $p \in \operatorname{close}(\operatorname{close}(A))$.
3. **Overlap degree bounds:** For fixed $L_1 \in \operatorname{pencil}(p)$, the 4-points-per-secant cap and injectivity of $L \mapsto x_L, y_L$ on $\operatorname{pencil}(p)$ bound:
   - $|\{L_2 \in \operatorname{pencil}(p) : U_p(L_1) \cap U_p(L_2) \neq \emptyset\}| \le 80 |B|$,
   - $|\{L_2 \in \operatorname{pencil}(p) : |U_p(L_1) \cap U_p(L_2)| \ge 5\}| \le 512$ (by pigeonhole, one endpoint shares $\ge 3$ anchors with $U_p(L_1)$ and therefore lies on a secant through a pair of anchors in $U_p(L_1)$).
4. **Weighted second moment & deterministic extraction:** Set $K = (2^{22} s (C + 1))^2$, choose $M \ge 1$ maximal with $K M^8 \le |T|$, and sample $A(f) = \{b \in B : f(b) = 0\}$ uniformly over $\Omega$ (inclusion probability $r = 1/M$). The weighted count $Y_p(f) = \sum_{L \in \operatorname{pencil}(p)} r^{8 - |U_p(L)|} \mathbf{1}_{U_p(L) \subseteq A(f)}$ satisfies $\mathbb{E}[Y_p] = |\operatorname{pencil}(p)| r^8 \ge 4$ and $\operatorname{Var}(Y_p) \le |\operatorname{pencil}(p)| (80 |B| r^{12} + 512 r^8) \le \mathbb{E}[Y_p]^2 / 256$. Chebyshev gives $\mathbb{P}(Y_p \le 1) \le 1/64$, so a union bound over the 4 points of each $L \in F_{\text{good}}$ yields $\mathbb{E}[|\operatorname{badLines}|] \le |F|/16$. Averaging the nonnegative potential $|A(f)| / (4 |B| r) + 4 |\operatorname{badLines}(f)| / |F|$ (expectation $\le 1/2 < 1$) yields $f \in \Omega$ with $|A(f)|^8 \le E |T|^3$ ($E = 4^8 \cdot 256 \cdot K \cdot C^4$) and $|F| \le 2 |G|$ for $G = F_{\text{good}} \setminus \operatorname{badLines}(f)$.

## Verification

Verified with `tools/check.sh proofs/Erdos101.erdos_101.R3.H2.R11.H2.R1.H2.R3.H1.lean` (`verdict: accepted`, standard axioms only, zero warnings).
