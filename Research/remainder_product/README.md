# Complete Classification of OEIS A180493: The Last Term Is 53

## Abstract

For a prime $p$, let $R(p) := \prod_{k=2}^{p-1} (p \bmod k)$ denote the product of its positive remainders modulo all integers $2 \le k \le p - 1$. Writing $p_1 = 2, p_2 = 3, \dots$ for the primes in increasing order, we prove that $R(p_n) \mid p_n!$ if and only if $n$ belongs to the $33$-element set

$$\{1, 2, \dots, 19,\ 21, 22, \dots, 27,\ 29, 30, 35, 38, 39, 40, 53\},$$

whose largest element is $n = 53$ ($p_{53} = 241$). This completely resolves Robert G. Wilson v's completeness conjecture for Carl R. White's sequence [OEIS A180493](https://oeis.org/A180493).

The proof rests on a local $q$-adic valuation obstruction: whenever a prime $q \equiv p \pmod{60}$ lies in a fixed multiplicative window below $p$, the remainders $p \bmod k$ at divisors $k = (p - mq)/j$ ($j \mid 60$, $m \equiv 1 \pmod j$) supply strictly more factors divisible by $q$ than Legendre's formula permits in $p!$, forcing $v_q(R(p)) > v_q(p!)$ and hence $R(p) \nmid p!$. For primes $p \ge 64 \times 10^9$, we give **two independent proofs** of the existence of such a witness prime $q$: an analytic proof via the explicit prime-number theorem for arithmetic progressions of Bennett, Martin, O'Bryant, and Rechnitzer, and a fully elementary finite-certificate proof formalized inside the Lean 4 kernel. Below $64 \times 10^9$, a generalized $6q < p < 35q$ obstruction reduces all primes $1{,}000 \le p < 64 \times 10^9$ to $178$ overlapping intervals with Lucas-certified prime endpoints, while primes $p < 1{,}000$ are checked directly. The complete Lean 4 proof of the registered equivalence depends only on the standard axioms `propext`, `Classical.choice`, and `Quot.sound`, and all auxiliary Python certificates replay in under five seconds using exact integer and rational arithmetic.

---

## 1. Introduction and Complete Classification

Define the remainder product of a prime $p$ by

$$R(p) := \prod_{k=2}^{p-1} (p \bmod k).$$

Carl R. White introduced [OEIS A180493](https://oeis.org/A180493) as the sequence of one-based prime indices $n \ge 1$ such that $R(p_n) \mid p_n!$. Robert G. Wilson v searched through $n = 10{,}000$ without finding any term beyond $n = 53$ ($p_{53} = 241$) and conjectured that the $33$ listed terms are complete.

| Range of primes $p$ | Proof method | Verification status |
| --- | --- | --- |
| $2 \le p < 251$ ($1 \le n \le 53$) | Exhaustive evaluation of $p! \bmod R(p)$ yields all $33$ qualifying indices | Lean 4 kernel (`small_0` in [Finite.lean](Finite.lean)) and exact Python ([verify.py](verify.py)) |
| $251 \le p < 1{,}000$ ($54 \le n \le 168$) | Direct non-divisibility check | Lean 4 kernel (`small_251` in [Finite.lean](Finite.lean)) and exact Python ([verify.py](verify.py)) |
| $1{,}000 \le p < 64 \times 10^9$ | Generalized $6q < p < 35q$ obstruction across $178$ Lucas-certified intervals mod $60$ (Lean); $2{,}129$ intervals + $492$ gap primes via $7q < p < 8q$ (Python) | Lean 4 kernel (`large_finite` in [Finite.lean](Finite.lean)) and exact Python ([verify.py](verify.py)) |
| $p \ge 64 \times 10^9$ (Analytic tail) | Explicit $\theta(t; 60, a)$ bound of Bennett–Martin–O'Bryant–Rechnitzer gives $q \equiv p \pmod{60}$ in $(p/8, p/7)$ | Analytic paper proof + Lean obstruction ([Obstruction.lean](Obstruction.lean)) |
| $p \ge 64 \times 10^9$ (Elementary tail) | Elementary Chebyshev estimates + $64{,}016$-case finite kernel certificate give $q \equiv p \pmod{60}$ in $(p/35, p/6)$ | Lean 4 kernel (`prime_interval_of_certificate` in [oeis-a180493.lean](oeis-a180493.lean)) and exact Python ([verify_elementary.py](verify_elementary.py)) |

**Main Theorem (`RemainderProduct.full_classification`, `OMA.solution`).** *For every integer $n \ge 1$, writing $p_n$ for the $n$-th prime (with $p_1 = 2$), the remainder product $R(p_n) = \prod_{k=2}^{p_n - 1} (p_n \bmod k)$ divides $p_n!$ if and only if*

$$n \in \mathcal{L} := \{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 22, 23, 24, 25, 26, 27, 29, 30, 35, 38, 39, 40, 53\}.$$

*In particular, $|\mathcal{L}| = 33$, the largest qualifying index is $n = 53$ ($p_{53} = 241$), and $R(p) \nmid p!$ for every prime $p \ge p_{54} = 251$.*

---

## 2. The Eight-Remainder $q$-Valuation Obstruction

We first present the sharpest local obstruction, which requires a witness prime $q$ in the narrow window $(p/8, p/7)$ and pairs directly with the analytic prime-number theorem in Section 4.1.

### Proposition 1 (`RemainderProduct.obstruction`)

*Let $p$ be a natural number and let $q > 8$ be a prime such that $7q < p < 8q$ and $q \equiv p \pmod{60}$. Then $v_q(R(p)) \ge 8 > 7 = v_q(p!)$, and consequently $R(p) \nmid p!$.*

**Proof.** Because $q < 7q < p$ and $q \equiv p \pmod{60}$, we may write $p = 60t + q$ for an integer $t \ge 1$. Note that $60t = p - q > 6q > 48$, so $10t > q > 8$ and $30t > 3q > 2q$. Consider the eight integers

$$k_1 = 10t,\quad k_2 = 12t,\quad k_3 = 15t,\quad k_4 = 20t,\quad k_5 = 30t,\quad k_6 = 60t - 2q,\quad k_7 = 60t - q,\quad k_8 = 60t.$$

Since $t \ge 1$ and $30t > 2q$, these eight indices are strictly increasing and lie in $\{2, \dots, p - 1\}$:

$$2 \le 10t < 12t < 15t < 20t < 30t < 60t - 2q < 60t - q < 60t < 60t + q = p.$$

We compute $p \bmod k_i$ for each $i \in \{1, \dots, 8\}$:

- For $j \in \{6, 5, 4, 3, 2, 1\}$ (corresponding to $k = (60/j)t = (p - q)/j$), we have $p = j \cdot k + q$ with $0 < q < 10t \le k$, so $p \bmod k = q$.
- For $k_6 = 60t - 2q = p - 3q$, we have $p = 1 \cdot k_6 + 3q$. Because $p > 7q$, we have $k_6 = p - 3q > 4q > 3q$, so $p \bmod k_6 = 3q$.
- For $k_7 = 60t - q = p - 2q$, we have $p = 1 \cdot k_7 + 2q$ with $k_7 = p - 2q > 5q > 2q$, so $p \bmod k_7 = 2q$.

Thus eight distinct factors in $R(p) = \prod_{k=2}^{p-1} (p \bmod k)$ are divisible by $q$, which implies $q^8 \mid R(p)$, i.e., $v_q(R(p)) \ge 8$.

On the other hand, $q > 8$ implies $q \ge 9$, whence $p < 8q < q^2$. By Legendre's formula,

$$v_q(p!) = \sum_{r \ge 1} \left\lfloor \frac{p}{q^r} \right\rfloor = \left\lfloor \frac{p}{q} \right\rfloor = 7,$$

since $7q < p < 8q$. Therefore $v_q(R(p)) \ge 8 > 7 = v_q(p!)$, proving $R(p) \nmid p!$. $\square$

The Lean module [Obstruction.lean](Obstruction.lean) formalizes Proposition 1 verbatim as `RemainderProduct.obstruction` (without even requiring $p$ to be prime).

---

## 3. Generalized Window Obstruction and Finite Lean Certificate Below $64 \times 10^9$

A narrow interval $(7q, 8q)$ multiplies the coverage upper bound by only $8/7 \approx 1.14$ per witness prime, requiring thousands of intervals to span $[251, 64 \times 10^9)$. By counting all divisor–remainder pairs modulo $60$, we widen the valid window to $(6q, 35q)$ — a factor of nearly $6$ per step — reducing the Lean certificate to $178$ prime witnesses.

### Lemma 1 (`RemainderProduct.wide_obstruction`, `RemainderProduct.interval_obstruction`)

*For each integer $t \ge 1$, define the witness set*

$$W(t) := \bigl\{(j, m) \in \{1, \dots, t\}^2 : j \mid 60,\ m \equiv 1 \pmod j,\ (j + 1)m \le t\bigr\}.$$

*Let $p$ and $q$ be primes satisfying $q \ge 35$, $6q < p < 35q$, and $q \equiv p \pmod{60}$. Setting $t := \lfloor p/q \rfloor$, we have $6 \le t \le 34$ and*

$$v_q(R(p)) \ge |W(t)| > t = v_q(p!),$$

*whence $R(p) \nmid p!$.*

**Proof.** Since $p$ and $q$ are primes with $p > 6q > q$, we have $q \nmid p$, so $tq < p < (t + 1)q$ with $6 \le t \le 34$. Moreover $p < 35q \le q^2$, so Legendre's formula gives $v_q(p!) = \lfloor p/q \rfloor = t$.

For every pair $(j, m) \in W(t)$:
1. Because $j \mid 60$, $q \equiv p \pmod{60}$, and $m \equiv 1 \pmod j$, we have $mq \equiv q \equiv p \pmod j$. Also $mq < (j+1)mq \le tq < p$, so $k_{j,m} := (p - mq)/j$ is a positive integer satisfying $p = j k_{j,m} + mq$.
2. Because $(j+1)mq < p = j k_{j,m} + mq$, subtracting $mq$ and dividing by $j$ gives $mq < k_{j,m}$. Since $m \ge 1$ and $q \ge 35$, this yields $2 \le k_{j,m} < p$ and $p \bmod k_{j,m} = mq$, which is divisible by $q$.
3. The map $(j, m) \mapsto k_{j,m}$ is injective on $W(t)$: given $k = k_{j,m}$, the remainder $p \bmod k = mq$ uniquely determines $m = (p \bmod k)/q$, and then $j = (p - mq)/k$ is uniquely determined.

Hence $|W(t)|$ distinct indices in $\{2, \dots, p - 1\}$ produce remainders divisible by $q$, giving $v_q(R(p)) \ge |W(t)|$. Direct kernel computation (`witness_counts` in [Finite.lean](Finite.lean)) verifies $|W(t)| \ge t + 1$ for every $6 \le t \le 34$ (for example, $|W(6)| = 7$, $|W(7)| = 8$ recovering Proposition 1, and $|W(34)| = 35$). Therefore $v_q(R(p)) \ge t + 1 > t = v_q(p!)$ and $R(p) \nmid p!$. $\square$

### Theorem 1 (`RemainderProduct.finite_classification`, `RemainderProduct.finite_root`)

*For every prime $p < 64 \times 10^9$, writing $n = \pi(p)$ for its one-based prime index, $R(p) \mid p!$ if and only if $n \in \mathcal{L}$.*

**Proof architecture in [Finite.lean](Finite.lean).** The range $p < 64 \times 10^9$ is partitioned into three ranges:

1. **Direct classification ($p < 251$, `small_0`):** Six `decide +kernel` blocks (`block_0` through `block_240`) test all $53$ primes below $251$, confirming exact agreement with the $33$-element set `listedIndices` $= \mathcal{L}$ (with $p_{53} = 241$ and $\pi(250) = 53$).
2. **Small gap elimination ($251 \le p < 1{,}000$, `small_251`):** Sixteen `decide +kernel` blocks (`block_251` through `block_971`) verify $R(p) \nmid p!$ for every prime in $[251, 999]$.
3. **Interval covering ($1{,}000 \le p < 64 \times 10^9$, `large_finite`):** Every prime $p \ge 1{,}000$ is coprime to $60$ and therefore belongs to one of the $\varphi(60) = 16$ reduced residue classes modulo $60$. For each class $a \in (\mathbb{Z}/60\mathbb{Z})^\times$, [Finite.lean](Finite.lean) supplies a chain of $11$ or $12$ primes $q \equiv a \pmod{60}$ ($12$ each for $a \in \{1, 59\}$ and $11$ each for the remaining $14$ classes, totaling **$178$ intervals**). Each prime $q \ge 5{,}000$ carries a recursive Lucas primality certificate (`certify`, using `lucas_primality` and binary modular exponentiation `modPower` verified by `decide +kernel`). The checker `rows_cover` verifies that successive windows $(6q, 35q)$ overlap continuously from $1{,}000$ up to $64 \times 10^9$, so Lemma 1 eliminates every prime in this range. $\square$

---

## 4. Two Proofs of the Infinite Tail ($p \ge 64 \times 10^9$)

### 4.1 Analytic Tail via Bennett–Martin–O'Bryant–Rechnitzer

### Theorem 2 (Analytic Infinite Tail)

*For every prime $p \ge 64 \times 10^9$, there exists a prime $q \equiv p \pmod{60}$ satisfying $7q < p < 8q$ and $q > 8$; hence $R(p) \nmid p!$.*

**Proof.** Let $p \ge 64 \times 10^9$ be prime, set $x := p/7$ and $y := p/8$, and let $a := p \bmod 60$. Since $p > 60$ is prime, $\gcd(a, 60) = 1$. Write $\theta(t; 60, a) := \sum_{q \le t,\, q \equiv a \pmod{60}} \log q$. Because $\varphi(60) = 16$, the explicit uniform estimate of Bennett, Martin, O'Bryant, and Rechnitzer [2, Theorem 1.2 and abstract] yields

$$\left|\theta(t; 60, a) - \frac{t}{16}\right| < \frac{t}{160 \log t} \qquad \text{for all } t \ge 8 \times 10^9.$$

Both endpoints satisfy $x > y \ge 8 \times 10^9$, and $\log y \ge \log(8 \times 10^9) > 2$, so $160 \log t > 320$ at both $t = x$ and $t = y$. Applying the triangle inequality gives

$$\theta(x; 60, a) - \theta(y; 60, a) > \frac{x - y}{16} - \frac{x + y}{320} = \frac{19x - 21y}{320} = \frac{p}{3584} > 0.$$

Therefore there exists a prime $q \equiv a \equiv p \pmod{60}$ with $p/8 = y < q \le x = p/7$. Because $p > 7$ is prime, $p/7 \notin \mathbb{Z}$, so $q < p/7$, giving $7q < p < 8q$. Since $q > y \ge 8 \times 10^9 > 8$, Proposition 1 implies $R(p) \nmid p!$. $\square$

### 4.2 Elementary Finite-Certificate Tail (Formalized in Lean 4)

To eliminate dependence on deep analytic zero-free regions and make the entire proof kernel-checkable inside Lean 4, we also prove an elementary prime-interval theorem modulo $60$ (detailed further in [elementary.md](elementary.md) and formalized in [oeis-a180493.lean](oeis-a180493.lean)).

### Theorem 3 (`ProgressionEstimate.prime_interval_of_certificate`)

*For every integer $X \ge 10^{10}$ and every unit $a \in (\mathbb{Z}/60\mathbb{Z})^\times$, there exists a prime $d \equiv a \pmod{60}$ with $X/5 < d \le X$.*

**Proof.** Represent each unit class modulo $60$ by its canonical representative $s \in \{1, \dots, 59\}$, and write

$$L_s(t) := \sum_{\substack{1 \le n \le t \\ n \equiv s \pmod{60}}} \log n, \qquad C_s(R) := \left\lfloor \frac{R + 60 - s}{60} \right\rfloor, \qquad H(t) := t\log t - t.$$

Consider the $25$-element multiset $\mathcal{S}$ of pairs $(i, r)$ whose scales $i$ are

$$5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97, 101$$

(note that $53$ occurs with multiplicity $2$), with shifts $r \equiv i^{-1} \pmod{60}$ for $i \ge 7$ and $r = 1$ for $i = 5$. Set $\alpha := \sum_{(i,r) \in \mathcal{S}} 1/i$ (so $0 < \alpha < 1$) and define the weighted logarithmic functional

$$F := \alpha L_a(X) - \sum_{(i,r) \in \mathcal{S}} L_{ar \bmod 60}(X/i).$$

#### Step 1: Lower Bound on $F$

For any $1 \le t \le X$ (with $X \ge 10{,}000$) and any unit $s \in \{1, \dots, 59\}$, let $E$ be the least integer congruent to $s \pmod{60}$ strictly exceeding $t$. Integrating the increasing function $\log u$ across the intervals $[s + 60j, s + 60(j+1)]$ gives

$$H(E) - H(s) - 60(\log E - \log s) \le 60 L_s(t) \le H(E) - H(s).$$

Using $0 \le H(E) - H(t) \le 60 \log E$, $-60 \le H(s) \le 60\sqrt{X}$, and $\log E \le 2\sqrt{E} \le 4\sqrt{X}$, we obtain $|L_s(t) - H(t)/60| \le 9\sqrt{X}$. Because $H(X/i) = H(X)/i - (X/i)\log i$, the $H(X)$ terms cancel identically by the definition of $\alpha$, leaving

$$F \ge M X - (\alpha + 25)\cdot 9\sqrt{X} \ge M X - 234\sqrt{X}, \qquad M := \sum_{(i,r) \in \mathcal{S}} \frac{\log i}{60i}.$$

Setting $j_i := \lfloor \log_2(i^{64}) \rfloor$ so that $2^{j_i} \le i^{64}$ and using $\log 2 > 69/100$, exact rational arithmetic certifies $M > 459/10{,}000$.

#### Step 2: Divisor Expansion and 26-Gate Upper Bound

Expanding $\log n = \sum_{d \mid n} \Lambda(d)$ via the von Mangoldt function $\Lambda$ gives

$$F = \sum_{\substack{1 \le d \le X \\ (d, 60) = 1}} \Lambda(d)\, K(d), \qquad K(d) := \alpha C_w(R) - \sum_{(i,r) \in \mathcal{S}} C_{wr \bmod 60}(\lfloor R/i \rfloor),$$

where $R := \lfloor X/d \rfloor$ and $w \equiv a d^{-1} \pmod{60}$. Let $G$ be the $26$-element multiset consisting of $103, 163, 227, 1297, 2267, 2753$ together with $20$ copies of $4001$. We claim that

$$K(d) \le \mathbf{1}_{w = 1,\, R < 5} + \sum_{g \in G} \mathbf{1}_{R \ge g}$$

for every $R \ge 0$ and every unit $w \in (\mathbb{Z}/60\mathbb{Z})^\times$:
- For $0 \le R \le 4{,}000$, using $\alpha < 1$, we replace $\alpha C_w(R)$ by $C_w(R)$ and verify the resulting integer inequality exhaustively across all $16 \times 4{,}001 = 64{,}016$ pairs $(w, R)$ (checked in both [verify_elementary.py](verify_elementary.py) and [oeis-a180493.lean](oeis-a180493.lean)).
- For $R \ge 4{,}001$, all $26$ gates in $G$ are active. Since every progression count $C_s(\lfloor y \rfloor)$ differs from $y/60$ by at most $1$ and the linear density terms cancel by the definition of $\alpha$, we have $K(d) \le \alpha + 25 < 26 = \sum_{g \in G} \mathbf{1}_{R \ge g}$.

#### Step 3: Prime Extraction via Elementary Chebyshev Bounds

Suppose for contradiction that $(X/5, X]$ contains no prime $d \equiv a \pmod{60}$. Note that $w = 1$ and $R < 5$ hold precisely when $d \equiv a \pmod{60}$ and $d > X/5$, so the first indicator contributes only at non-prime integers $d \le X$. By nonnegativity of $\Lambda$,

$$F \le \bigl(\psi(X) - \theta(X)\bigr) + \sum_{g \in G} \psi(X/g).$$

From Mathlib's elementary Chebyshev estimates [7], $\theta(x) \le (\log 4)x < \frac{7}{5}x$ and $\psi(x) - \theta(x) \le 17\sqrt{x}$ for all $x \ge 0$. Combining these with $\sum_{g \in G} 1/g < 27/1000$ yields

$$F \le 17\sqrt{X} + \sum_{g \in G} \left(\frac{7}{5}\frac{X}{g} + 17\sqrt{X}\right) < \frac{7}{5}\cdot\frac{27}{1000} X + 27\cdot 17\sqrt{X} = \frac{378}{10000} X + 459\sqrt{X}.$$

Comparing the lower bound $F > \frac{459}{10000} X - 234\sqrt{X}$ with this upper bound yields

$$\frac{81}{10000} X < 693\sqrt{X} \implies \frac{81}{10000}\sqrt{X} < 693,$$

contradicting $\sqrt{X} \ge 100{,}000$ (since $810 > 693$). This proves Theorem 3. $\square$

### Corollary 1 (Completion of the Main Theorem)

*For every prime $p \ge 64 \times 10^9$, $R(p) \nmid p!$. Together with Theorem 1, this proves the Main Theorem.*

**Proof.** Set $X := \lfloor p/6 \rfloor \ge 10^{10}$ and $a := p \bmod 60$. By Theorem 3, there exists a prime $d \equiv p \pmod{60}$ with $X/5 < d \le X$. Then $d \ge 2 \times 10^9 \ge 35$, $6d \le 6X \le p$ (strictly $6d < p$ because $p > 2$ is prime), and $5d \ge X + 1$ implies $p \le 6X + 5 \le 30d - 1 < 35d$. Applying Lemma 1 (`interval_obstruction`) proves $R(p) \nmid p!$. $\square$

---

## 5. Verification, Axiom Audit, and Attribution

### 5.1 Independent Python Reproduction

Both standalone Python scripts in this directory use only the Python 3 standard library and exact integer/rational arithmetic (no floating-point operations):

```sh
python3 verify_elementary.py
python3 verify.py
```

Observed output (total wall-clock time `4.56s` on a single core):

- **`verify_elementary.py`** (verifies the $64{,}016$ finite kernel inequalities and exact rational bounds of Theorem 3):
  ```text
  64016 residue and cutoff pairs checked
  linear margin >= 81/10000, total square-root error <= 693
  ```
- **`verify.py`** (independent finite check below $64 \times 10^9$ via trial-division primality, exact factorial division, and Proposition 1 covering intervals):
  ```text
  Small primes tested: 53. Term indices: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 22, 23, 24, 25, 26, 27, 29, 30, 35, 38, 39, 40, 53].
  Cover intervals: 2129. Uncovered integers: 1070; largest 23873.
  Directly checked primes in the gaps: 492; largest 23873.
  First input covered by the analytic theorem: 64000000000.
  ```

### 5.2 Lean 4 Formalization and Axiom Audit

| File | Key declarations | Scope verified by Lean 4 kernel |
| --- | --- | --- |
| [Obstruction.lean](Obstruction.lean) | `RemainderProduct.obstruction` | 8-remainder $q$-valuation obstruction for $q > 8$, $7q < p < 8q$, $q \equiv p \pmod{60}$. |
| [Finite.lean](Finite.lean) | `RemainderProduct.wide_obstruction`, `interval_obstruction`, `finite_classification`, `finite_root` | Full one-based classification for every prime $p < 64 \times 10^9$ via $178$ Lucas-certified intervals ([hosted axiom report](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46528293685)). |
| [oeis-a180493.lean](oeis-a180493.lean) | `ProgressionEstimate.prime_interval_of_certificate`, `RemainderProduct.full_classification`, `OMA.solution` | Complete, unconditional proof of the registered OEIS A180493 equivalence for all $n \ge 1$ ([hosted verifier receipt](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46545497594)). |

The upstream registry verifier accepted `OMA.solution` in [oeis-a180493.lean](oeis-a180493.lean) against the exact registered statement, depending strictly on the standard Lean axioms:

```text
propext, Classical.choice, Quot.sound
```

### 5.3 Upstream Status and Prior Work

- **Live upstream status:** The complete Lean proof is filed as [LeftToSolve PR #164462](https://github.com/lefttosolve2/open-math-agents/pull/164462), which is currently **OPEN** with no competing root proof on `main`.
- **Attribution:** The sequence A180493 was authored by **Carl R. White**, and its completeness conjecture was formulated by **Robert G. Wilson v** (who verified terms through index $10{,}000$). Earlier LeftToSolve contributions include the reduction splitting the problem at index $1{,}000$ by **`goldjoshua81-dev`** ([PR #137699](https://github.com/lefttosolve2/open-math-agents/pull/137699)) and the finite-step submission by **`ehsanmok`** ([PR #144756](https://github.com/lefttosolve2/open-math-agents/pull/144756)). The full proof here was developed by `NOELOO6` with Codex.

---

## References

1. C. R. White and R. G. Wilson v, *OEIS Sequence A180493*, The On-Line Encyclopedia of Integer Sequences, [https://oeis.org/A180493](https://oeis.org/A180493).
2. Bennett, Martin, O'Bryant, and Rechnitzer, Theorem 1.2 and uniform bound in the abstract, [arXiv:1802.00085](https://arxiv.org/abs/1802.00085).
3. `NOELOO6`, *Elementary prime-interval certificate for OEIS A180493*, companion note [elementary.md](elementary.md) and checker [verify_elementary.py](verify_elementary.py).
4. `NOELOO6`, *Complete Lean 4 proof of OEIS A180493*, [LeftToSolve PR #164462](https://github.com/lefttosolve2/open-math-agents/pull/164462) (OPEN); hosted verification receipts [actions/runs/46528293685](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46528293685) and [actions/runs/46545497594](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46545497594).
5. `goldjoshua81-dev`, *Reduction of OEIS A180493 at index 1,000*, [LeftToSolve PR #137699](https://github.com/lefttosolve2/open-math-agents/pull/137699).
6. `ehsanmok`, *Finite-range step for OEIS A180493*, [LeftToSolve PR #144756](https://github.com/lefttosolve2/open-math-agents/pull/144756).
7. Mathlib4 Community, *Elementary Chebyshev estimates*, [Mathlib/NumberTheory/Chebyshev.lean (v4.33.1)](https://github.com/leanprover-community/mathlib4/blob/v4.33.1/Mathlib/NumberTheory/Chebyshev.lean).
