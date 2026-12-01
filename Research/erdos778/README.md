# Erdős Problem #778 on Nine Vertices ($K_9$): Winning Strategy, Lean 4 Kernel Proof, and Ten-Vertex & Asymptotic Extensions

## Abstract

We prove that Bob (the second player) wins the **ordinary (1:1) unbiased clique-building game** of Erdős Problem #778 on the complete graph $K_9$. In this game, Alice (red) and Bob (blue) alternate claiming **one** unclaimed edge per turn on $K_n$, with Alice moving first; once all edges are coloured, Alice wins if and only if her largest red clique is strictly larger than Bob's largest blue clique, so ties go to Bob. Pushing past the published small-board computation of Cambie and Provoost ($3 \le n \le 8$) [2], we combine the Ramsey bound $R(3, 4) = 9$ with a complete red-$K_4$-blocking strategy for Bob.

The nine-vertex result is established at two complementary levels of verification: (i) an independently replayed strategy certificate (`73,160` branching positions, `1,314,698` pairing leaves, `1,732,460` legal Alice moves covered via `1,591,006` representative replies, reaching a pairing leaf within `11` rounds) validated by both C++ and Python checkers; and (ii) a **complete Lean 4 kernel replay** (`1,951` branching positions and `23,464` pairing leaves, max `10` rounds) proving `Erdos778.bob_wins_nine` directly against the unmodified upstream `OMA.S_erdos_778.AliceForces` definition using only the standard axioms `propext`, `Classical.choice`, and `Quot.sound`.

We also document companion results from the same investigation: on $K_{10}$, a complete classification of when a blue $K_4$ suffices by Bob's 8th or 9th move (with a legal 9th-move sharpness counterexample where Alice wins), alongside finite-horizon Maker–Breaker $K_4$-blocking certificates through Maker's 11th move (with the 8-move bound kernel-checked in Lean 4); and for general $n$, matching $\Theta(n)$ lower and upper bounds on the shortest favourable opening from which Bob can commit to a fixed reply pairing. **Scope note:** This work addresses the ordinary (1:1) unbiased game (distinct from the biased (1:2) variant of Erdős #778); the winner of the unrestricted ordinary game on $K_{10}$ and for general $n$ remains open.

---

## 1. Introduction, Game Variants, and Current Status

In the **ordinary (1:1) unbiased clique-building game** on $K_n$ (the first question of [Erdős Problem #778](https://lefttosolve.com/p/erdos-778)), Alice and Bob alternate claiming one previously unclaimed edge of $K_n$ per turn, with Alice moving first. Let $R$ and $B$ be the final sets of red (Alice) and blue (Bob) edges partitioning $E(K_n)$, and let $\omega(R)$ and $\omega(B)$ denote their clique numbers. Alice wins if $\omega(R) > \omega(B)$, and Bob wins if $\omega(B) \ge \omega(R)$ (ties go to Bob).

> **Distinction from the biased (1:2) variant.** Erdős Problem #778 also includes a biased variant in which Bob claims two edges per turn (1:2). Every theorem, certificate, and Lean formalization in this directory concerns strictly the **ordinary (1:1) unbiased game** (`OMA.S_erdos_778.AliceForces`) and associated unbiased Maker–Breaker subgames.

| Board size $n$ / regime | Ordinary (1:1) game status | Proof & attribution |
| --- | --- | --- |
| $3 \le n \le 8$ | Solved (small-board range) | Published computation by Cambie and Provoost [2, Proposition 9]. |
| **$n = 9$ ($K_9$)** | **Bob wins** | **This work (`NOELOO6`)**: $R(3,4) = 9$ bridge + full C++/Python certificate (`73,160` branches / `1,314,698` leaves) and complete Lean 4 kernel proof `Erdos778.bob_wins_nine` (`1,951` branches / `23,464` leaves) ([KERNEL.md](KERNEL.md)). |
| $n = 10$ ($K_{10}$) | **Unrestricted game open**; partial theorems proved | Blue-$K_4$ switch after 8/9 moves + sharpness example ([Ten.md](Ten.md)); Maker–Breaker $K_4$ blocked for 8–11 moves, with 8-move bound kernel-checked in Lean 4 ([TimedK10/README.md](TimedK10/README.md)); 24-min minimax search (`4.77B` nodes) returned `unknown`. |
| Asymptotic density | Density $\ge 3/4$ of $n$ are Bob wins | Malekshahian and Spiro [1, Theorem 1]. |
| Commitment to fixed pairs | $\Theta(n)$ earliest favourable opening | **This work (`NOELOO6`)**: lower bound $\Omega(n)$ ($\le 10^{-12}n$ edges) and favourable $O(n)$ construction ([LinearOpening.md](LinearOpening.md)). |
| General $n$ | **Open** | Whether Bob wins for all $n \ge 3$ remains open. |

**Main Theorem (`Erdos778.bob_wins_nine`).** *In the ordinary (1:1) unbiased clique-building game on $K_9$, Bob has a winning strategy:*

$$\neg\, \mathrm{AliceForces}(36, \emptyset, \emptyset).$$

---

## 2. Ramsey Reduction on $K_9$ (`RamseyBridge.lean`)

The nine-vertex proof reduces the score-comparison objective $\omega(B) \ge \omega(R)$ to a purely defensive Maker–Breaker objective: preventing Alice from forming a red $K_4$.

### Lemma 1 (Ramsey Bound $R(3, 4) = 9$, `ramseyNine`)

*For every simple graph $G$ on $9$ vertices, either $G$ contains a triangle $K_3$ or its complement $G^c$ contains a $4$-clique $K_4$.*

**Proof.** We first verify $R(3, 3) = 6$: if a graph $M$ on $6$ vertices is $K_3$-free and $M^c$ is $K_3$-free, then the neighborhood $N_M(v)$ of any vertex $v$ is independent in $M$ (else $v$ completes a $K_3$ in $M$), hence forms a clique in $M^c$, forcing $\deg_M(v) \le 2$. By symmetry $\deg_{M^c}(v) \le 2$, contradicting $\deg_M(v) + \deg_{M^c}(v) = 5$.

Now suppose for contradiction that $G$ on $9$ vertices is $K_3$-free and $G^c$ is $K_4$-free. Fix any vertex $v$:
1. $N_G(v)$ is independent in $G$, hence a clique in $G^c$; since $G^c$ is $K_4$-free, $\deg_G(v) \le 3$.
2. On $N_{G^c}(v)$, $G$ is $K_3$-free and $G^c$ is also $K_3$-free (else $v$ extends a $K_3$ in $G^c[N_{G^c}(v)]$ to a $K_4$ in $G^c$). By $R(3, 3) = 6$, we must have $\deg_{G^c}(v) \le 5$.

Since $\deg_G(v) + \deg_{G^c}(v) = 8$, every vertex $v \in V(G)$ satisfies $\deg_G(v) = 3$. Summing degrees gives $\sum_{v \in V(G)} \deg_G(v) = 9 \cdot 3 = 27$, which is odd, contradicting the handshaking identity $\sum_v \deg_G(v) = 2|E(G)|$. $\square$

### Proposition 1 (Reduction to $K_4$-Blocking, `nine_terminal`, `nine_game_transfer`, `nine_of_blocking`)

*Let $\mathrm{ForcesFour}(m, R, B)$ denote the alternating (1:1) game predicate from position $(R, B)$ with $m$ moves remaining in which Alice wins if and only if $\omega(R) \ge 4$ at termination. For every $m \ge 0$ and every position $(R, B)$ on $K_9$ with $|E(K_9) \setminus (R \cup B)| = m$,*

$$\mathrm{AliceForces}(m, R, B) \implies \mathrm{ForcesFour}(m, R, B).$$

*In particular, $\neg\, \mathrm{ForcesFour}(36, \emptyset, \emptyset)$ implies $\neg\, \mathrm{AliceForces}(36, \emptyset, \emptyset)$.*

**Proof.** Proceed by induction on $m$.
- **Base case ($m = 0$):** Since $E(K_9) \subseteq R \cup B$, suppose $\omega(B) < \omega(R)$ and assume for contradiction that $\omega(R) \le 3$. Then $\omega(B) \le 2$, so the blue graph $G$ is $K_3$-free and its complement $G^c \subseteq R$ is $K_4$-free, contradicting Lemma 1 (`nine_terminal`). Hence $\omega(R) \ge 4$.
- **Inductive step ($m + 1$):** Both $\mathrm{AliceForces}$ and $\mathrm{ForcesFour}$ have identical move rules (existential quantifier over free edges when $|R| = |B|$, universal quantifier when $|R| \neq |B|$), and each move decreases $|E(K_9) \setminus (R \cup B)|$ by exactly $1$. Monotonicity of existential and universal quantifiers transfers the implication directly (`nine_game_transfer`). Setting $m = |E(K_9)| = 36$ and $R = B = \emptyset$ yields `nine_of_blocking`. $\square$

*(The Lean proof of `ramseyNine` in [RamseyBridge.lean](RamseyBridge.lean) adapts the registry's Ramsey proof, originally filed by `TheWaler` [5] and accepted in revised form by `joshuadc11` [6]; the game-transfer theorems are independent.)*

---

## 3. Pairing-Strategy Framework and Nine-Vertex Certificates

### Lemma 2 (Pairing Invariant and Two-Ply Induction, `Pairing.lean`)

*Let $(R, B)$ be a disjoint Alice-to-move position on $K_n$ ($|R| = |B|$), and write $F(R, B) := E(K_n) \setminus (R \cup B)$ for the set of free edges. Suppose there exists an involution $\tau : E(K_n) \to E(K_n)$ such that:*
1. *For every $e \in F(R, B)$, $\tau(e) \in F(R, B)$ and $\tau(e) \neq e$;*
2. *For every $4$-vertex set $s \subseteq V(K_n)$ whose $6$ edges $E(s)$ are disjoint from $B$, there exists $x \in E(s) \cap F(R, B)$ with $\tau(x) \in E(s)$.*

*Then $\neg\, \mathrm{ForcesFour}(2k, R, B)$ holds for every $k \ge 0$.*

**Proof.** Condition (2) guarantees that every surviving $4$-clique contains a complete free pair $\{x, \tau(x)\}$ (`pairing_of_four_tests`). Whenever Alice claims any free edge $e \in F(R, B)$, Bob responds with $\tau(e) \in F(R, B) \setminus \{e\}$. In the resulting position $(R \cup \{e\}, B \cup \{\tau(e)\})$, every surviving $4$-clique disjoint from $B \cup \{\tau(e)\}$ cannot contain $\tau(e)$ and hence cannot use $\{e, \tau(e)\}$ as its witness pair, so its original witness pair $\{x, \tau(x)\}$ remains completely free (`PairInvariant.after`). By induction on the remaining number of complete rounds $k$, at $k = 0$ no $4$-clique can lie entirely in $R$, since every $4$-clique disjoint from $B$ still contains a free edge (`pairing_blocks`). $\square$

*(In practice, at a leaf with an explicit list of disjoint free pairs hitting all live $4$-cliques, any free edge outside the listed pairs — or whose partner Bob already owns — allows Bob to play an arbitrary free edge; the remaining free edges can be paired arbitrarily to form the involution $\tau$.)*

At non-leaf (branching) positions, `round_blocks` composes two-ply continuations: if for every legal Alice move $e \in F(R, B)$ there exists a legal Bob reply $f \in F(R \cup \{e\}, B)$ leading to a blocked position $\neg\, \mathrm{ForcesFour}(k, R \cup \{e\}, B \cup \{f\})$, then $\neg\, \mathrm{ForcesFour}(k + 2, R, B)$. Moreover, if a vertex permutation $\sigma \in S_n$ preserves both $R$ and $B$, any Alice move $\sigma(e)$ maps to the representative move $e$ with reply $\sigma(f)$ (`Relabel.lean`), drastically compressing branching factors.

### Summary of the Two Certified $K_9$ Proofs

| Certificate | File & Uncompressed SHA-256 | Branching positions | Pairing leaves | Max depth | Verification |
| --- | --- | ---: | ---: | ---: | --- |
| **Full strategy certificate** | `strategy.txt.gz` (`3ebe13e34213e656dba90c01b8fd5e3d0df4f59500191c286612722ab1ecef2a`) | $73{,}160$ | $1{,}314{,}698$ | $11$ rounds | `1,732,460` legal Alice moves covered by `1,591,006` representative replies; independently passed both C++ (`verify_k9.cpp`) and Python (`check.py`). |
| **Compact Lean 4 kernel certificate** | `compact.txt.gz` (`ad9f70224e7c33b437bce59d8005f0081a68fdc02db96fd46bb03f2290928f94`) | $1{,}951$ | $23{,}464$ | $10$ rounds | Fully replayed inside Lean 4.33.1 (`190` generated modules + foundations) in [Nine.lean](Nine.lean) against unmodified `OMA.S_erdos_778.AliceForces`; axioms: `[propext, Classical.choice, Quot.sound]` ([KERNEL.md](KERNEL.md)). |

Together, Proposition 1 and the Lean 4 kernel replay of `compact.txt.gz` establish `Erdos778.bob_wins_nine` completely without external trust beyond the Lean 4 kernel and Mathlib.

---

## 4. Ten-Vertex Switch Theorems, Timed Deadlines, and Structural Obstructions

Although the unrestricted ordinary game on $K_{10}$ remains open (a 24-minute minimax search visited $4{,}768{,}661{,}504$ nodes and returned `unknown` [9]), our investigation establishes sharp structural boundaries on $K_{10}$ and $K_{11}$.

### 4.1 When a Blue $K_4$ Suffices on $K_{10}$ ([Ten.md](Ten.md), [Reductions.md](Reductions.md))

Once Bob completes a blue $K_4$ on $\{0, 1, 2, 3\} \subset V(K_{10})$, he wins the ordinary game whenever he prevents Alice from completing a red $K_5$. Only $66$ of the $\binom{10}{5} = 252$ five-vertex sets avoid all $6$ edges of the blue $K_4$ (each contains at most one vertex of $\{0, 1, 2, 3\}$). Writing $d(Q)$ for the number of unclaimed edges in a live five-set $Q$, the **Erdős–Selfridge potential criterion** guarantees a Bob defense whenever $\sum_Q 2^{-d(Q)} < 1/2$ with Alice to move (Alice's first move at most doubles the potential to $< 1$, and Bob greedily claims an edge of maximum incident potential each turn to keep the potential strictly below $1$ after every Alice turn). Combining this criterion with explicit pairing and branching certificates across all labelled red placements outside the $6$ blue clique edges yields:

| Red move count | Total labelled masks | Covered by potential ($< 1/2$) | Static pairings | Branching witnesses | Immediate red $K_5$ threats | Outcome |
| :---: | ---: | ---: | ---: | ---: | ---: | --- |
| $8$ | $\binom{39}{8} = 61{,}523{,}748$ | $55{,}209{,}699$ | $6{,}314{,}049$ ($1{,}469$ orbit witnesses) | $0$ | $0$ | **Bob always wins.** |
| $9$ | $\binom{39}{9} = 211{,}915{,}132$ | $148{,}016{,}861$ | $63{,}893{,}036$ | $4{,}575$ ($14$ reps) | $660$ (all $K_5 - e$ masks) | **Bob wins iff Alice has no immediate red $K_5$.** |

- **Sharpness at move 9:** The unconditional guarantee fails at move $9$. Place blue edges on the $K_4$ $\{0, 1, 2, 3\}$ plus $\{48, 58, 68\}$ ($9$ blue edges) and give Alice all $9$ edges of $\{0, 4, 5, 6, 7\}$ except $67$. Alice claims $67$ to complete a red $K_5$. Only $26$ blue five-sets remain live ($3, 9, 9, 3, 2$ having $1, 2, 3, 4, 6$ blue edges respectively), giving blue potential $(3\cdot 2 + 9\cdot 4 + 9\cdot 8 + 3\cdot 16 + 2\cdot 64)/1024 = 290/1024 < 1/2$, so Alice prevents blue $K_5$ and wins the ordinary game.
- **Transfer to later turns ([Reductions.md](Reductions.md)):** Calling a red edge *active* if it lies in at least one live five-set (one containing no blue edge), the 8- and 9-move certificates apply at *any* turn where Bob holds a blue $K_4$ and at most $9$ active red edges remain (without an immediate completion).

### 4.2 Finite-Horizon Maker–Breaker $K_4$ Deadlines on $K_{10}$ ([TimedK10/README.md](TimedK10/README.md))

In the unbiased Maker–Breaker game on $K_{10}$ (Maker moves first, aiming for a $K_4$ within $h$ Maker moves), Breaker can prevent Maker from forming $K_4$ through at least Maker's first $11$ moves:

| Maker move deadline $h$ | Branching positions | Pairing leaves | Representative replies | Verification status |
| ---: | ---: | ---: | ---: | --- |
| **$8$** | $13$ | $86$ | $135$ | **Lean 4 kernel proof** `Erdos778.Ten.maker_no_four_by_eight` (`16` alternating plies) + local Python check (`timed8.txt`, SHA-256 `b10bc70b...`). |
| $9$ | $94$ | $974$ | $1{,}579$ | Independent strategy checker (`check_timed.py`). |
| $10$ | $1{,}143$ | $16{,}458$ | $28{,}063$ | Independent strategy checker (`check_timed.py`). |
| $11$ | $12{,}799$ | $190{,}352$ | $353{,}979$ | Independent strategy checker (`timed11.txt.gz`, SHA-256 `5c7656d1...`). |

This rules out any naive $K_{10}$ plan requiring Bob to force a blue $K_4$ by move $8$ (or move $11$) against pure blocking; a winning $K_{10}$ strategy must exploit the moves Alice spends attacking.

### 4.3 Additional Reductions and Obstructions ([Reductions.md](Reductions.md))

- **Outside-board reduction (`Outside.lean`, kernel-checked for all $n$):** If Bob holds a blue clique on $S$, any red clique meets $S$ in at most one vertex, so preventing red cliques of size $|S|$ outside $S$ wins the game. For $n \le 13$, a blue $K_4$ with a red-free outside board of $\le 9$ vertices immediately wins by simulating the certified $K_9$ strategy.
- **Seven-vertex subgame outside a blue triangle (`triangle7.cpp`):** On $7$ vertices outside a blue triangle (no red edges initially, Alice to move), no placement of $\le 6$ blue edges prevents a red triangle, whereas exactly $28{,}395$ of the $\binom{21}{7} = 116{,}280$ seven-edge blue graphs win (for instance, a disjoint blue $K_3 \sqcup C_4$, paired via the $6$ pairs connecting each $K_3$-vertex to the endpoints of each $C_4$-diagonal).
- **Obstruction to extending $K_9$ to $K_{11}$ (`NineCoreCertified.lean`, `TruthTables.lean`, `FixedSixCertified.lean`):** If a $K_9$ core finishes with $\omega(R) = \omega(B) = 3$ and Bob mirrors the spokes of two outside vertices, every such core admits a vertex partition $X \sqcup Y$ with a red triangle $T \subseteq X$ such that neither $X$ nor $Y$ contains a blue triangle. Alice claims one outside vertex's spokes to $X$ and the other's to $Y$, gaining a red $K_4$ while blocking every blue $K_4$.

---

## 5. Asymptotic $\Theta(n)$ Bounds on Commitment to Fixed Pairings

How early in the ordinary game on $K_n$ can Bob possibly commit to a fixed pairing of all remaining edges (with at most one spare edge)? Answering this sharply determines the minimal length of an opening phase before a pairing rule can take over ([LinearOpening.md](LinearOpening.md), [StaticPairings.md](StaticPairings.md)).

### Theorem 1 (Linear Lower Bound on Fixed-Pairing Commitment, [LinearOpening.md](LinearOpening.md))

*For all sufficiently large $n$, at every Alice-to-move position of the ordinary game on $K_n$ with at most $10^{-12} n$ previously coloured edges, Alice wins against every choice of fixed reply pairs (with at most one spare edge), even when the pairing is chosen after observing the entire opening.*

**Proof outline (mathematical proof; not formalized in Lean).** Let $\tau$ denote the mate involution of the live pairs, $B_0$ the previously blue edges ($|B_0| = b$), $D$ the endpoints of $B_0$, and $k := \lfloor \sqrt{n}/1000 \rfloor$, $t := \binom{k}{2}$.
1. **Forced-clique rigidity:** If Alice claims a rainbow $k$-clique $Q$ (all edges in distinct live pairs) whose mate set $M = \tau(E(Q))$ satisfies $\deg_M(z) \le k/16$ for all $z \in D$, and if every random orientation of the remaining pairs contains a blue $K_k$, then a first-moment calculation over $k$-sets $S$ (splitting by $x = |S \cap D| = 0$, $1 \le x \le k/2$, and $x > k/2$) forces $M$ itself to be the exact edge set of a $K_k$.
2. **Double rainbow extension with bounded mate degrees:** Removing $D$, endpoints of previously red edges and any spare, and high-degree vertices of the mate-incidence graphs $G_z$ leaves a set $U$ of size $\ge 0.99 n$. Sampling $2k$ vertices uniformly around any *good* triangle $T$ in $U$ simultaneously controls hubs (degree $> n/(C \log n)$ in $G_z$, $C = 10^6$), nonhub matchings, and internal mate conflicts with probability $1 - o(1)$, yielding two vertex-disjoint rainbow $k$-extensions $Q_1, Q_2$ of $T$. Because $\tau(E(Q_1))$ and $\tau(E(Q_2))$ are cliques meeting in exactly the $3$ edges $\tau(E(T))$, $\tau$ sends every good triangle to a triangle.
3. **Vertex-map reconstruction:** Pairwise intersection of nonexceptional star images reconstructs an injective map $\phi : U \to V(K_n)$ with $\tau(ab) = \phi(a)\phi(b)$ on all edges in $U$ (ruling out exceptional sides via fixed-point counting). Restricting to $C = \{x \in U : \phi(x) \in U\}$ ($|C| \ge 2|U| - n > 2$) forces $\phi$ to be an involution on $C$; either a transposed pair or two fixed vertices then fix an edge under $\tau$, contradicting that $\tau$ is fixed-point-free on live edges. $\square$

*(For $n = 9$, [NoFixed.lean](NoFixed.lean) separately kernel-checks the finite obstruction that after one blue edge, any collection of $17$ disjoint edge pairs leaves at least $3$ four-sets uncovered.)*

### Theorem 2 (Matching Linear Favourable Opening, [LinearOpening.md](LinearOpening.md))

*For every sufficiently large $n$, there exists a legal alternating opening of at most $4(n - 4) + \lfloor(n - 4)/2\rfloor + 3 = O(n)$ coloured edges (ending with Alice to move) from which Bob wins by a fixed pairing.*

**Proof.** Reserve special pairs $A = \{a_1, a_2\}$ and $B = \{b_1, b_2\}$, and partition the remaining $r = n - 4$ *bulk* vertices into $m = \lfloor r/2 \rfloor$ transpositions of an involution $\sigma$ (with one fixed vertex if $r$ is odd). Precolour all $A$–bulk edges red, all $B$–bulk edges blue, and both $a_1 a_2$ and $b_1 b_2$ blue. Among the $m$ internal edges of the transpositions, precolour $(m + 2)/2$ red and the rest blue if $m \ge 2$ is even (leaving the four $A$–$B$ edges in two pairs); if $m$ is odd, precolour $(m + 1)/2$ internal edges and one $A$–$B$ edge red, and the remaining internal edges blue (leaving one pair and one spare among $A$–$B$). Equal red and blue counts allow legal alternating ordering. Pairing every remaining bulk edge $e$ with $\sigma(e)$ guarantees that any red bulk clique contains both vertices of at most one transposition; deleting one such vertex leaves a red clique whose $\sigma$-mirror is blue (`MirrorBulk.lean`, kernel-checked in Lean). Thus $\omega_{\mathrm{bulk}}(R) \le \omega_{\mathrm{bulk}}(B) + 1$. Any red clique meeting the bulk gains at most one vertex from $A$ (since $a_1 a_2$ is blue), whereas every blue bulk clique extends by both vertices of $B$ (and any red clique outside the bulk has size $\le 2 = |B|$), so $\omega(B) \ge \omega(R)$ always. $\square$

*(Whether Bob can force a favourable opening of linear length against arbitrary Alice play remains open. Indeed, as noted in [Reductions.md](Reductions.md), Alice can orient $K_n$ as a balanced tournament and pair outgoing edges at each vertex, forcing every vertex to have red degree $\ge \lfloor(n - 1)/4\rfloor$ and blocking any plan requiring a blue vertex adjacent to $n - o(n)$ vertices.)*

---

## 6. Verification, Reproduction, and Attribution

### 6.1 Reproducing the Certificates

- **Lean 4 kernel proof of $K_9$ ([KERNEL.md](KERNEL.md), [verify_lean.py](verify_lean.py)):** Using Lean 4.33.1, the pinned `formal-conjectures` checkout [7], and the read-only registered statement [8] (SHA-256 `1e0e9e1840bde9b3d3af702882f0c61ae757bf56cdadbfde5d528448591add3a`):
  ```sh
  python3 verify_lean.py --project /path/to/formal-conjectures \
    --statement /path/to/open-math-agents/statements/erdos-778.lean \
    --build /tmp/erdos778-kernel --jobs 1
  ```
  Verified axiom output:
  ```text
  'Erdos778.bob_wins_nine' depends on axioms: [propext, Classical.choice, Quot.sound]
  ```
  Quick Python replay of the same compact certificate (`ad9f70224e7c33b437bce59d8005f0081a68fdc02db96fd46bb03f2290928f94`):
  ```sh
  gzip -dc compact.txt.gz > /tmp/erdos778-compact.txt
  python3 check_compact.py /tmp/erdos778-compact.txt
  ```

- **Full independent $K_9$ certificate (`strategy.txt.gz`):**
  ```sh
  gzip -dc strategy.txt.gz > /tmp/erdos778-k9-strategy.txt
  sha256sum /tmp/erdos778-k9-strategy.txt
  c++ -std=c++20 -O2 verify_k9.cpp -o /tmp/erdos778-verify
  /tmp/erdos778-verify /tmp/erdos778-k9-strategy.txt
  python3 check.py /tmp/erdos778-k9-strategy.txt
  ```
  Verified SHA-256: `3ebe13e34213e656dba90c01b8fd5e3d0df4f59500191c286612722ab1ecef2a`.

- **Eight-move $K_{10}$ timed Maker–Breaker certificate ([TimedK10/README.md](TimedK10/README.md)):** Locally replayed via `python3 TimedK10/check_timed.py TimedK10/timed8.txt 8` (observed output):
  ```text
  K10 verified. 13 branching positions, 86 pairing certificates, 135 representative replies, maximum depth 5 complete rounds.
  SHA-256 b10bc70b6e2832f3eb0e6046702da2e083720ec6f9650415a5fd5348a79b54ec
  ```
  The Lean 4 kernel replay of `Erdos778.Ten.maker_no_four_by_eight` uses `TimedK10/verify_k10_timed.py`; the $K_{10}$ blue-$K_4$ switch certificates (`switch8.txt`, `switch9*.txt`) are replayed by `verify_switches.cpp`.

### 6.2 Attribution

- **Published literature:** **Malekshahian and Spiro** [1] ($\ge 3/4$ asymptotic density of Bob-winning orders) and **Cambie and Provoost** [2] (small-board computation for $3 \le n \le 8$).
- **LeftToSolve community contributions:** **`TheWaler`** ([PR #142](https://github.com/lefttosolve2/open-math-agents/pull/142)) and **`joshuadc11`** ([PR #13396](https://github.com/lefttosolve2/open-math-agents/pull/13396)) for the Lean proof of $R(3, 4) = 9$ adapted in [RamseyBridge.lean](RamseyBridge.lean); **`jgabel27`** ([LeftToSolve desk](https://lefttosolve.com/api/desk/board?problem=erdos-778)) for prior small-board checks and documenting the failure of a five-vertex mirroring strategy.
- **Present work:** The $K_9$ solver, full and compact certificates, independent C++/Python checkers, Lean 4 kernel replay, $K_{10}$ switch and timed Maker–Breaker theorems, and $\Theta(n)$ fixed-pairing bounds were developed in `NOELOO6`'s coordinated Codex research chats.

---

## References

1. Malekshahian and Spiro, Theorem 1, [arXiv:2410.18304](https://arxiv.org/html/2410.18304v2).
2. Cambie and Provoost, Proposition 9, [arXiv:2505.03497](https://arxiv.org/html/2505.03497v2).
3. LeftToSolve problem registry, *Erdős Problem #778*, [https://lefttosolve.com/p/erdos-778](https://lefttosolve.com/p/erdos-778).
4. `jgabel27`, *Earlier game checks and five-vertex mirroring obstruction*, [LeftToSolve desk for erdos-778](https://lefttosolve.com/api/desk/board?problem=erdos-778).
5. `TheWaler`, *Original Lean proof filing for $R(3, 4) = 9$*, [LeftToSolve PR #142](https://github.com/lefttosolve2/open-math-agents/pull/142).
6. `joshuadc11`, *Accepted Lean proof of $R(3, 4) = 9$*, [LeftToSolve PR #13396](https://github.com/lefttosolve2/open-math-agents/pull/13396).
7. Google DeepMind, *Pinned `formal-conjectures` Mathlib revision*, [commit `9097e2f9`](https://github.com/google-deepmind/formal-conjectures/tree/9097e2f90e66d2f6244209cb1c07f7120d17ec53).
8. LeftToSolve, *Registered Lean statement `statements/erdos-778.lean`*, [commit `bf3e5b47`](https://github.com/lefttosolve2/open-math-agents/blob/bf3e5b4739e6da76663fa3ee2ff873b4a25f204f/statements/erdos-778.lean).
9. `NOELOO6`, *Companion notes and hosted $K_{10}$ minimax search log*: [KERNEL.md](KERNEL.md), [Ten.md](Ten.md), [TimedK10/README.md](TimedK10/README.md), [LinearOpening.md](LinearOpening.md), [StaticPairings.md](StaticPairings.md), [Reductions.md](Reductions.md), and [actions/runs/46486946342](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46486946342).
