# Modular Ramanujan Primes in Arithmetic Progressions Modulo 3 and Modulo 4 (`A185004`–`A185007`)

## Abstract

For each modulus $q \in \{3, 4\}$ and each reduced residue class $a \in (\mathbb{Z}/q\mathbb{Z})^\times$, let $D(x) := \pi(x) - \pi(x/2)$ count all primes in the dyadic interval $(x/2, x]$ and let $D_a(x)$ count the primes $p \equiv a \pmod q$ in $(x/2, x]$. We prove that

$$D_a(x) \ge \left\lfloor \frac{D(x)}{3} \right\rfloor \qquad \text{for every integer } x \ge 0$$

and all four reduced classes $a \equiv 1, 2 \pmod 3$ and $a \equiv 1, 3 \pmod 4$, with the stronger inequality $D(x) \le 3 D_a(x)$ and quantitative lower bound $D_a(x) \ge x / (200 \log x)$ holding for every $x \ge 65{,}536$. Consequently, for every $n \ge 1$, the $n$-th modular Ramanujan prime $R_n^{(q,a)}$ exists and satisfies $R_n^{(q,a)} \le R_{3n}$, where $R_{3n}$ is the $3n$-th ordinary Ramanujan prime; equivalently, every interval $(x/2, x]$ with $x \ge R_{3n}$ contains at least $n$ primes in **each** of the four residue classes. This resolves the four OEIS conjectures [A185004](https://oeis.org/A185004), [A185005](https://oeis.org/A185005), [A185006](https://oeis.org/A185006), and [A185007](https://oeis.org/A185007) of Shevelev, Moses, and Greathouse.

Replacing earlier analytic estimates of Bennett, Martin, O'Bryant, and Rechnitzer with a completely elementary, self-contained method suitable for formal verification, we combine a weighted logarithmic functional over arithmetic progressions, a finite integer divisor-sum gate certificate (`75` weights and `16` gates for $q = 3$; `98` weights and `15` gates for $q = 4$), an elementary binomial-carry proof of Chebyshev's bound $\psi(x) \le (\log 4)x \le \frac{7}{5}x$, and a finite sieve for $0 \le x < 65{,}536$. All four standalone Lean 4 proofs pass the upstream LeftToSolve checker, and the independent exact-arithmetic Python verifier replays every certificate and small-$x$ check in under `0.3` seconds.

---

## 1. Introduction and Statement of Results

Recall that the $k$-th **ordinary Ramanujan prime** $R_k$ is the smallest positive integer such that every $x \ge R_k$ satisfies $D(x) = \pi(x) - \pi(x/2) \ge k$. Analogously, for a modulus $q \ge 3$ and a reduced residue class $a \in (\mathbb{Z}/q\mathbb{Z})^\times$, the $n$-th **modular Ramanujan prime** $R_n^{(q,a)}$ is the least integer such that every $x \ge R_n^{(q,a)}$ satisfies

$$D_a(x) := \bigl|\{p \text{ prime} : x/2 < p \le x,\ p \equiv a \pmod q\}\bigr| \ge n.$$

Vladimir Shevelev, Peter J. C. Moses, and Charles R. Greathouse IV [1] (with `A185007` attributed in the registry to Shevelev and Moses, and `A185004`–`A185006` also crediting Greathouse) conjectured that $R_n^{(q,a)} \le R_{3n}$ for all $n \ge 1$ across all four reduced classes modulo $3$ and $4$.

| OEIS ID | Residue class | Standalone Lean proof | Upstream LeftToSolve PR (Status) |
| --- | :---: | --- | --- |
| [A185004](https://oeis.org/A185004) | $p \equiv 1 \pmod 3$ | [oeis-a185004.lean](oeis-a185004.lean) | [PR #170771](https://github.com/lefttosolve2/open-math-agents/pull/170771) (OPEN; checker passed) |
| [A185005](https://oeis.org/A185005) | $p \equiv 2 \pmod 3$ | [oeis-a185005.lean](oeis-a185005.lean) | [PR #170775](https://github.com/lefttosolve2/open-math-agents/pull/170775) (OPEN; checker passed) |
| [A185006](https://oeis.org/A185006) | $p \equiv 1 \pmod 4$ | [oeis-a185006.lean](oeis-a185006.lean) | [PR #170779](https://github.com/lefttosolve2/open-math-agents/pull/170779) (OPEN; checker passed) |
| [A185007](https://oeis.org/A185007) | $p \equiv 3 \pmod 4$ | [oeis-a185007.lean](oeis-a185007.lean) | [PR #170781](https://github.com/lefttosolve2/open-math-agents/pull/170781) (OPEN; checker passed) |

**Main Theorem.** *For every $q \in \{3, 4\}$, every reduced residue $a \in (\mathbb{Z}/q\mathbb{Z})^\times$, and every integer $x \ge 0$,*

$$D_a(x) \ge \left\lfloor \frac{D(x)}{3} \right\rfloor.$$

*Moreover, for every integer $x \ge 65{,}536$,*

$$D(x) \le 3 D_a(x) \qquad \text{and} \qquad D_a(x) \ge \frac{x}{200 \log x}.$$

**Corollary (`dyadic_threshold`, `OMA.solution`).** *For every $q \in \{3, 4\}$, every $a \in (\mathbb{Z}/q\mathbb{Z})^\times$, and every $n \ge 1$, the thresholds $R_{3n}$ and $R_n^{(q,a)}$ both exist and satisfy $R_n^{(q,a)} \le R_{3n}$. In particular, for every integer $x \ge R_{3n}$, the dyadic interval $(x/2, x]$ contains at least $n$ primes in each of the four classes $1 \bmod 3$, $2 \bmod 3$, $1 \bmod 4$, and $3 \bmod 4$.*

**Proof of Corollary from Main Theorem.** Because $D_a(x) \ge x / (200 \log x) \ge \sqrt{x}/400$ for all $x \ge 65{,}536$ (using $\log x \le 2\sqrt{x}$), we have $D_a(x) \ge m$ for all $x \ge \max(65{,}536, (400m)^2)$, so both $R_n^{(q,a)}$ and $R_{3n}$ exist. For any $x \ge R_{3n}$, the definition of $R_{3n}$ gives $D(x) \ge 3n$, and the Main Theorem immediately yields $D_a(x) \ge \lfloor D(x)/3 \rfloor \ge n$. Taking the infimum over such thresholds gives $R_n^{(q,a)} \le R_{3n}$. $\square$

---

## 2. Weighted-Logarithm Functional and Explicit $O(\sqrt{X})$ Error Bound

Fix a modulus $q \in \{3, 4\}$, an integer $X \ge 65{,}536 = 2^{16}$, and a reduced residue class $a \in \{1, q - 1\}$. For $s \in \{1, \dots, q\}$ and $t \ge 1$, define

$$L_s(t) := \sum_{\substack{1 \le n \le t \\ n \equiv s \pmod q}} \log n, \qquad C_s(N) := \left\lfloor \frac{N + q - s}{q} \right\rfloor, \qquad H(t) := t\log t - t.$$

### Lemma 1 (Integral Bracket for Arithmetic Progressions, `logAP_bracket`)

*For any $q \ge 1$, $r \ge 1$, and $k \ge 0$, set $E := r + q k$. Then*

$$H(E) - H(r) - q(\log E - \log r) \le q \sum_{j=0}^{k-1} \log(r + qj) \le H(E) - H(r).$$

**Proof.** For any reals $0 < x \le y$, applying the elementary inequality $\log u \le u - 1$ to $u = x/y$ and $u = y/x$ yields

$$(y - x)\log x \le H(y) - H(x) \le (y - x)\log y$$

(`H_increment`). Taking $x_j = r + qj$ and $y_j = r + q(j + 1)$ (so $y_j - x_j = q$) and summing over $j = 0, \dots, k - 1$ telescopes $\sum_{j=0}^{k-1} (H(y_j) - H(x_j)) = H(E) - H(r)$ and $\sum_{j=0}^{k-1} (\log y_j - \log x_j) = \log E - \log r$, yielding both inequalities. $\square$

### Lemma 2 (Uniform $O(\sqrt{X})$ Approximation, `progression_error`)

*Let $q \in \{3, 4\}$, $X \ge 65{,}536$, $1 \le t \le X$, $N = \lfloor t \rfloor$, and $1 \le s \le q$. Then*

$$\left|L_s(t) - \frac{H(t)}{q}\right| \le \frac{18}{256}\sqrt{X}.$$

**Proof.** Let $k := C_s(N)$ and $E := s + qk$, so $L_s(t) = \sum_{j=0}^{k-1} \log(s + qj)$ and $N < E \le N + q$, whence $t < N + 1 \le E \le t + q \le X + 4 \le 2X$. By `H_increment` on $t \le E$,

$$0 \le H(E) - H(t) \le (E - t)\log E \le q \log E.$$

For $1 \le s \le q \le 4$, $\log s \ge 0$ gives $H(s) = s\log s - s \ge -s \ge -q$, while $\log s \le s - 1$ gives $H(s) \le s(s - 2) \le q(q - 2) \le 4q$. Dividing Lemma 1 by $q$ and subtracting $H(t)/q$ yields:

- Upper bound: $L_s(t) - H(t)/q \le \frac{H(E) - H(t)}{q} - \frac{H(s)}{q} \le \log E + 1 \le 4 + \log(2X)$.
- Lower bound: $H(t)/q - L_s(t) \le \frac{H(s)}{q} + \log E - \log s - \frac{H(E) - H(t)}{q} \le 4 + \log E \le 4 + \log(2X)$.

Thus $|L_s(t) - H(t)/q| \le 4 + \log(2X)$. Writing $2X = 2^{17}(X/65{,}536)$ and using $\log 2 \le 7/10$ (from $2 \le (1007/1000)^{100}$), $\log y \le 2\sqrt{y}$ for $y > 0$ (`log_le_two_sqrt`), and $\sqrt{X} \ge 256$, we obtain

$$4 + \log(2X) = 4 + 17\log 2 + \log\!\left(\frac{X}{65{,}536}\right) \le 4 + \frac{119}{10} + \frac{2\sqrt{X}}{256} < \frac{16}{256}\sqrt{X} + \frac{2}{256}\sqrt{X} = \frac{18}{256}\sqrt{X}. \qquad \square$$

### Proposition 1 (Lower Bound on the Weighted Functional $F$, `form_lower`)

*Let $\mathcal{W}_q$ be the certified finite table of integer triples $(i, r, c)$ in [coefficients.json](coefficients.json) (`75` triples for $q = 3$, `98` triples for $q = 4$), satisfying $1 \le i \le 65{,}536$, $1 \le r < q$, $\gcd(r, q) = 1$, $i \mid c$, and the zero-density balance condition*

$$\sum_{(i,r,c) \in \mathcal{W}_q} \frac{c}{i} = 0.$$

*Define the functional*

$$F(X, a) := \sum_{(i,r,c) \in \mathcal{W}_q} c\, L_{ar \bmod q}(X/i).$$

*Then for every $X \ge 65{,}536$ and every $a \in (\mathbb{Z}/q\mathbb{Z})^\times$,*

$$F(X, a) \ge M X - A \frac{18}{256}\sqrt{X}, \qquad M := -\frac{1}{q}\sum_{(i,r,c) \in \mathcal{W}_q} \frac{c}{i}\log i, \qquad A := \sum_{(i,r,c) \in \mathcal{W}_q} |c|.$$

**Proof.** Because $1 \le i \le 65{,}536 \le X$, each scaled argument $t = X/i$ satisfies $1 \le t \le X$. Applying Lemma 2 to each term and summing with weights $c$ gives

$$\left|F(X, a) - \frac{1}{q}\sum_{(i,r,c) \in \mathcal{W}_q} c\, H(X/i)\right| \le A\frac{18}{256}\sqrt{X}.$$

Substituting the exact identity $H(X/i) = H(X)/i - (X/i)\log i$ and using $\sum c/i = 0$ cancels the $H(X)$ main term completely:

$$\frac{1}{q}\sum_{(i,r,c) \in \mathcal{W}_q} c\, H(X/i) = \frac{H(X)}{q}\sum_{(i,r,c)} \frac{c}{i} - \frac{X}{q}\sum_{(i,r,c)} \frac{c}{i}\log i = M X.$$

The stated lower bound follows immediately. $\square$

**Exact dyadic certification of $M$.** To avoid floating-point logarithms, for each scale $i$ we compute the unique integer $\ell_i := \lfloor 512 \log_2 i \rfloor$ satisfying $2^{\ell_i} \le i^{512} \le 2^{\ell_i + 1}$. Writing $d_i := c/i \in \mathbb{Z}$, each term satisfies

$$512\bigl(-d_i \log i\bigr) \ge -d_i\bigl(\ell_i + \mathbf{1}_{d_i > 0}\bigr)\log 2.$$

Summing these integer scores yields $S_3 \ge 213{,}082{,}894$ (for $q = 3$) and $S_4 \ge 262{,}373{,}578$ (for $q = 4$). Using the elementary bound $\log 2 \ge 69/100$ (verified in Lean from $1/2 \le (9931/10000)^{100}$), exact rational arithmetic certifies

$$M \ge \frac{69\, S_q}{100 \cdot 512 \cdot q} \ge \begin{cases} 95{,}720 & (q = 3), \\ 88{,}397 & (q = 4). \end{cases}$$

---

## 3. Divisor Expansion and Universal Gate Inequality

### Lemma 3 (Von Mangoldt Convolution, `convolution`, `expansion`)

*For every $X \ge 1$ and $a \in (\mathbb{Z}/q\mathbb{Z})^\times$,*

$$F(X, a) = \sum_{\substack{1 \le d \le X \\ (d, q) = 1}} \Lambda(d)\, K\!\left(\left\lfloor \frac{X}{d} \right\rfloor,\, a d^{-1} \bmod q\right),$$

*where for integers $R \ge 0$ and units $u \in (\mathbb{Z}/q\mathbb{Z})^\times$, the integer kernel $K(R, u)$ is defined by*

$$K(R, u) := \sum_{(i,r,c) \in \mathcal{W}_q} c \left\lfloor \frac{\lfloor R/i \rfloor + q - (ur \bmod q)}{q} \right\rfloor = \sum_{(i,r,c) \in \mathcal{W}_q} c\, C_{ur \bmod q}(\lfloor R/i \rfloor),$$

*with residues taken in $\{1, \dots, q - 1\}$.*

**Proof.** Expanding $\log n = \sum_{d \mid n} \Lambda(d)$ inside $L_s(N)$ and interchanging the order of summation, only divisors $d \le X$ with $\gcd(d, q) = 1$ divide integers $n \equiv s \pmod q$. For such $d$, writing $n = d m$ gives $m \le \lfloor N/d \rfloor$ and $m \equiv d^{-1} s \pmod q$, so there are $C_{d^{-1} s \bmod q}(\lfloor N/d \rfloor)$ multiples of $d$ in the progression up to $N$. Applying this to $N = \lfloor X/i \rfloor$ and $s = ar \bmod q$, noting $\lfloor \lfloor X/i \rfloor / d \rfloor = \lfloor \lfloor X/d \rfloor / i \rfloor$, and setting $R := \lfloor X/d \rfloor$ and $u := a d^{-1} \bmod q$ produces the identity. $\square$

### Proposition 2 (Universal Gate Inequality, `kernel_upper`)

*Define the target function $T(R, u)$ on $\mathbb{N} \times (\mathbb{Z}/q\mathbb{Z})^\times$ by*

$$T(R, u) := \begin{cases} 1{,}000{,}000 & \text{if } R = 1 \text{ and } u = 1, \\ -550{,}000 & \text{if } R = 1 \text{ and } u = q - 1, \\ 0 & \text{if } R \neq 1. \end{cases}$$

*Let $\mathcal{G}_q$ be the certified finite table of gate pairs $(g, w)$ in [coefficients.json](coefficients.json) (`16` gates for $q = 3$, `15` gates for $q = 4$), all satisfying $1 \le g \le 5{,}001$, $w \ge 0$, and $\sum_{(g,w) \in \mathcal{G}_q} w \ge A$. Then for every integer $R \ge 0$ and every unit $u \in (\mathbb{Z}/q\mathbb{Z})^\times$,*

$$K(R, u) \le T(R, u) + \sum_{\substack{(g, w) \in \mathcal{G}_q \\ g \le R}} w.$$

**Proof.** Split into two regimes:

1. **Finite range ($0 \le R \le 5{,}000$):** Both sides are exact integers. Direct evaluation across both reduced residues $u \in \{1, q - 1\}$ and all $5{,}001$ cutoffs $R$ (`10,002` checks per modulus) verifies the inequality (`bounded_kernel` in Lean via `decide +kernel` in blocks of $64$, and independently in [verify.py](verify.py)).
2. **Asymptotic range ($R \ge 5{,}001$):** Every gate satisfies $g \le 5{,}001 \le R$, so every gate is active, while $T(R, u) = 0$. For each triple $(i, r, c)$, the progression count satisfies $\left|C_s(\lfloor R/i \rfloor) - \frac{R}{qi}\right| \le 1$ (`count_scaled`). Multiplying by $c$ and summing over $\mathcal{W}_q$, the linear density terms cancel via $\sum c/i = 0$ (`far_kernel`), yielding

$$K(R, u) \le \sum_{(i,r,c) \in \mathcal{W}_q} |c| = A \le \sum_{(g,w) \in \mathcal{G}_q} w = T(R, u) + \sum_{\substack{(g,w) \in \mathcal{G}_q \\ g \le R}} w. \qquad \square$$

---

## 4. Elementary Chebyshev and Higher Prime-Power Bounds

To turn the gate inequality into a purely linear upper bound on $F(X, a)$ without invoking analytic prime-number theory, we use an elementary proof of Chebyshev's bound $\psi(x) \le (\log 4)x \le \frac{7}{5}x$.

### Lemma 4 (Chebyshev's Upper Bound via Binomial Carries, `DyadicAP.psi_sharp`)

*For every real $x \ge 0$, the second Chebyshev function satisfies*

$$\psi(x) := \sum_{1 \le d \le x} \Lambda(d) \le (\log 4)\, x \le \frac{7}{5} x.$$

**Proof.** For $n \in \mathbb{N}$, set $L_n := \operatorname{lcm}(1, \dots, n)$, so $\psi(x) = \log L_{\lfloor x \rfloor}$. We first show that for every $n \ge 2$, setting $h := \lceil n/2 \rceil$ and $k := \lfloor n/2 \rfloor$ (so $k + h = n$ and $k \le h$),

$$L_n \;\Big|\; \binom{n}{k} L_h$$

(`DyadicAP.lcm_half`). Fix any prime $p$. The $p$-adic valuation of $L_n$ is $v_p(L_n) = \lfloor \log_p n \rfloor$. If $\lfloor \log_p n \rfloor \le \lfloor \log_p h \rfloor$, the valuation condition holds immediately. Otherwise, put $j := \lfloor \log_p n \rfloor > \lfloor \log_p h \rfloor$. Since $p \ge 2$ and $p^{\lfloor \log_p h \rfloor + 1} \ge h + 1$, we have

$$p^{\lfloor \log_p h \rfloor + 2} \ge 2(h + 1) > n,$$

so $j = \lfloor \log_p h \rfloor + 1$ (the $p$-adic valuation increases by at most $1$ from $h$ to $n$). Moreover $k \le h < p^j \le n = k + h$, so $(k \bmod p^j) + (h \bmod p^j) = k + h = n \ge p^j$. By Kummer's carry theorem, base-$p$ addition of $k$ and $h$ produces a carry into position $j$, so $p \mid \binom{n}{k}$, proving $v_p(L_n) = v_p(L_h) + 1 \le v_p\!\left(\binom{n}{k} L_h\right)$.

We now prove $L_n \le 4^n$ by strong induction on $n$ (`DyadicAP.lcmUpto_le_four`). The base cases $n \in \{0, 1\}$ are immediate ($1 \le 1$, $1 \le 4$). For $n \ge 2$, $h = \lceil n/2 \rceil < n$ and $\binom{n}{k} \le 2^{n-1}$ (from $\binom{n}{k} = \binom{n-1}{k-1} + \binom{n-1}{k} \le 2^{n-1}$), so

$$L_n \le \binom{n}{k} L_h \le 2^{n-1} \cdot 4^h = 2^{n - 1 + 2\lceil n/2 \rceil} \le 2^{2n} = 4^n.$$

Taking logarithms gives $\psi(x) = \log L_{\lfloor x \rfloor} \le (\log 4)\lfloor x \rfloor \le (\log 4) x$. Finally, $4 \le (1007/1000)^{200}$ together with $\log u \le u - 1$ gives $\log 4 \le 200 \cdot (7/1000) = 7/5$. $\square$

### Lemma 5 (Higher Prime-Power Error, `DyadicAP.psi_powers`)

*For every real $x \ge 1$,*

$$\psi(x) - \theta(x) = \sum_{\substack{1 \le d \le x \\ d \text{ not prime}}} \Lambda(d) \le \frac{21}{5}\sqrt{x}.$$

**Proof.** By Mathlib's prime-power covering inequality [6] (`Chebyshev.psi_sub_theta_le_psi_add_psi_add_psi`),

$$\psi(x) - \theta(x) \le \psi(x^{1/2}) + \psi(x^{1/3}) + \psi(x^{1/5}),$$

which bounds all prime powers $p^m \le x$ with $m \ge 2$ (covering even exponents via $x^{1/2}$, multiples of $3$ via $x^{1/3}$, and remaining odd exponents $m \ge 5$ via $x^{1/5}$). Applying Lemma 4 to each term for $x \ge 1$ yields

$$\psi(x) - \theta(x) \le \frac{7}{5}\bigl(x^{1/2} + x^{1/3} + x^{1/5}\bigr) \le \frac{21}{5}\sqrt{x}. \qquad \square$$

---

## 5. Synthesis, Certified Constants, and Proof of the Main Theorem

### Proof of the Main Theorem for $X \ge 65{,}536$

Fix $q \in \{3, 4\}$, $a \in (\mathbb{Z}/q\mathbb{Z})^\times$, and an integer $X \ge 65{,}536$. Combine Lemma 3 and Proposition 2 using $\Lambda(d) \ge 0$:

$$F(X, a) \le \sum_{\substack{1 \le d \le X \\ (d, q) = 1}} \Lambda(d)\, T\!\left(\left\lfloor \frac{X}{d} \right\rfloor, a d^{-1} \bmod q\right) + \sum_{(g,w) \in \mathcal{G}_q} w \sum_{\substack{1 \le d \le X \\ g \le \lfloor X/d \rfloor}} \Lambda(d).$$

We bound the two sums separately:

1. **Target sum (`wanted_upper`):** Note that $\lfloor X/d \rfloor = 1 \iff X/2 < d \le X$, and for $(d, q) = 1$, $a d^{-1} \equiv 1 \pmod q \iff d \equiv a \pmod q$. Put $B := D(X) - D_a(X)$ for the number of primes in $(X/2, X]$ not congruent to $a \pmod q$. Every prime $p \in (X/2, X]$ satisfies $p > 32{,}768 > q$, hence $\gcd(p, q) = 1$, and:
   - If $p \equiv a \pmod q$, its contribution is $10^6 \log p \le 10^6 \log X$.
   - If $p \not\equiv a \pmod q$, then $a p^{-1} \equiv q - 1 \pmod q$, and its contribution is $-550{,}000 \log p$. Since $X \le 2p$ and $X \ge 2^{16}$, we have $\log p \ge \log X - \log 2 \ge \frac{15}{16}\log X$, hence $-550{,}000 \log p \le -550{,}000 \cdot \frac{15}{16}\log X = -515{,}625 \log X \le -500{,}000 \log X$.
   - Primes $p \le X/2$ have $\lfloor X/p \rfloor \ge 2$, contributing $0$.
   - Non-prime $d \le X$ have $T \le 10^6$, contributing at most $10^6(\psi(X) - \theta(X)) \le 10^6 \cdot \frac{21}{5}\sqrt{X}$ by Lemma 5.

2. **Gate sum (`gate_upper`):** Since $g \le \lfloor X/d \rfloor \iff d \le \lfloor X/g \rfloor$, Lemma 4 gives

$$\sum_{(g,w) \in \mathcal{G}_q} w\,\psi(X/g) \le \left(\frac{7}{5}\sum_{(g,w) \in \mathcal{G}_q} \frac{w}{g}\right) X \le G X.$$

Combining both upper bounds with Proposition 1 yields

$$\bigl(10^6 D_a(X) - 500{,}000 B\bigr)\log X \ge (M - G) X - \left(A\frac{18}{256} + 10^6\frac{21}{5}\right)\sqrt{X}.$$

The exact certified constants from [coefficients.json](coefficients.json) (checked in both Lean and [verify.py](verify.py)) are:

| Modulus $q$ | Weights $\lvert \mathcal{W}_q \rvert$ | Gates $\lvert \mathcal{G}_q \rvert$ | Lower bound for $M$ | Upper bound for $G$ | Upper bound for $A$ | Margin $256(M - G - 5000)$ | Error $A\frac{18}{256} + 4{,}200{,}000$ |
| :---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| $3$ | $75$ | $16$ | $95{,}720$ | $41{,}300$ | $34{,}000{,}000$ | $12{,}651{,}520$ | $6{,}590{,}625$ |
| $4$ | $98$ | $15$ | $88{,}397$ | $48{,}200$ | $55{,}000{,}000$ | $9{,}010{,}432$ | $8{,}067{,}187.5$ |

Because $\sqrt{X} \ge 256$ implies $(M - G - 5000)X \ge 256(M - G - 5000)\sqrt{X} \ge \left(A\frac{18}{256} + 4{,}200{,}000\right)\sqrt{X}$ in both rows, we conclude (`weighted_count`)

$$5000 X \le \bigl(10^6 D_a(X) - 500{,}000 B\bigr)\log X.$$

Since $X \ge 65{,}536 > 1$, $\log X > 0$, so $10^6 D_a(X) - 500{,}000 B > 0$, giving $B \le 2 D_a(X)$ and hence $D(X) = D_a(X) + B \le 3 D_a(X)$ (`large_balance`). Dropping the nonpositive term $-500{,}000 B \log X$ also yields $D_a(X) \ge X / (200 \log X)$.

### Finite Verification for $0 \le X < 65{,}536$

For $0 \le X < 65{,}536$, direct enumeration checks $D(X) \le 3 D_a(X) + 2$, equivalently $D_a(X) \ge \lfloor D(X)/3 \rfloor$, using a sliding window that adds a prime $p$ when $X = p$ and removes it when $X = 2p$. In Lean, primality for $n \le 65{,}536$ is tested inside the kernel via `primeTest` using `wheel = 256!` (since a number $256 < n \le 65{,}536 = 256^2$ is prime if and only if $\gcd(n, 256!) = 1$), certifying `DyadicAP.Finite31.bound` through `DyadicAP.Finite43.bound`. Together with the $X \ge 65{,}536$ theorem, this completes the proof of the Main Theorem for all $x \ge 0$. $\square$

---

## 6. Verification, Attribution, and Upstream Status

### 6.1 Independent Python Reproduction

The standalone verifier [verify.py](verify.py) checks every requirement of [coefficients.json](coefficients.json) (divisibility $i \mid c$, zero density $\sum c/i = 0$, $A \le \sum w$, all $2 \times 5{,}001$ finite kernel inequalities per modulus, the $512$-bit dyadic lower bound on $M$, the rational gate cost $G$, and the $\sqrt{X} \ge 256$ margin) and executes the exact Sieve of Eratosthenes check for $0 \le x < 65{,}536$:

```sh
python3 verify.py
```

Observed output (wall-clock runtime `0.27s` on a single core):

```text
modulo 3: 75 weights, 16 gates, all inequalities pass
modulo 4: 98 weights, 15 gates, all inequalities pass
All four residue classes pass for 0 <= x < 65536.
```

### 6.2 Lean 4 Formalization and Upstream Status

Each of the four standalone Lean 4 files proves `OMA.solution` against the unmodified upstream registry statement:

- [oeis-a185004.lean](oeis-a185004.lean) ($p \equiv 1 \pmod 3$) — [LeftToSolve PR #170771](https://github.com/lefttosolve2/open-math-agents/pull/170771)
- [oeis-a185005.lean](oeis-a185005.lean) ($p \equiv 2 \pmod 3$) — [LeftToSolve PR #170775](https://github.com/lefttosolve2/open-math-agents/pull/170775)
- [oeis-a185006.lean](oeis-a185006.lean) ($p \equiv 1 \pmod 4$) — [LeftToSolve PR #170779](https://github.com/lefttosolve2/open-math-agents/pull/170779)
- [oeis-a185007.lean](oeis-a185007.lean) ($p \equiv 3 \pmod 4$) — [LeftToSolve PR #170781](https://github.com/lefttosolve2/open-math-agents/pull/170781)

All four PRs are currently **OPEN** on LeftToSolve with **no competing root proofs on `main`**, and all four passed the upstream checker ([checker receipts](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46558501374)).

### 6.3 Attribution and Scope

- **Conjecture and formal statement:** Conjectures due to **Vladimir Shevelev**, **Peter J. C. Moses**, and **Charles R. Greathouse IV** [1] (with the registered Lean statements formalized by **Sudharsan Rajendiran**).
- **Prior work on LeftToSolve:** **Joseph Abickel** submitted reduction steps for `A185005` ([PR #149205](https://github.com/lefttosolve2/open-math-agents/pull/149205)) and `A185007` ([PR #130706](https://github.com/lefttosolve2/open-math-agents/pull/130706)). An earlier analytic proof of all four inequalities by `NOELOO6` used the explicit bounds of Bennett, Martin, O'Bryant, and Rechnitzer ([PR #69149 comment](https://github.com/lefttosolve2/open-math-agents/pull/69149#issuecomment-7267476387)); the present work replaces those analytic inputs with elementary Chebyshev estimates and finite integer certificates formalized in Lean 4 (`NOELOO6` with Codex).
- **Scope:** This establishes $R_n^{(q,a)} \le R_{3n}$ for all $n \ge 1$ and all four reduced classes modulo $3$ and $4$. Stronger constants (such as asymptotic refinement toward $2n$ for large $n$) and higher moduli $q \ge 5$ are outside the scope of these four files.

---

## References

1. V. Shevelev, P. J. C. Moses, and C. R. Greathouse IV, *Journal of Integer Sequences* **16** (2013), Article 13.7.3; OEIS entries [A185004](https://oeis.org/A185004), [A185005](https://oeis.org/A185005), [A185006](https://oeis.org/A185006), and [A185007](https://oeis.org/A185007).
2. `NOELOO6`, *Standalone Lean 4 proofs of A185004–A185007*, LeftToSolve PRs [#170771](https://github.com/lefttosolve2/open-math-agents/pull/170771), [#170775](https://github.com/lefttosolve2/open-math-agents/pull/170775), [#170779](https://github.com/lefttosolve2/open-math-agents/pull/170779), and [#170781](https://github.com/lefttosolve2/open-math-agents/pull/170781); upstream checker receipts [actions/runs/46558501374](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46558501374).
3. `NOELOO6`, *Earlier analytic proof via Bennett–Martin–O'Bryant–Rechnitzer estimates*, [LeftToSolve PR #69149 comment](https://github.com/lefttosolve2/open-math-agents/pull/69149#issuecomment-7267476387).
4. J. Abickel, *Reductions for A185005 and A185007*, LeftToSolve PRs [#149205](https://github.com/lefttosolve2/open-math-agents/pull/149205) and [#130706](https://github.com/lefttosolve2/open-math-agents/pull/130706).
5. `NOELOO6`, *Exact coefficient tables and Python verifier*, [coefficients.json](coefficients.json) and [verify.py](verify.py).
6. Mathlib4 Community, *Elementary Chebyshev and prime-power estimates*, [Mathlib/NumberTheory/Chebyshev.lean (v4.33.1)](https://github.com/leanprover-community/mathlib4/blob/v4.33.1/Mathlib/NumberTheory/Chebyshev.lean).
