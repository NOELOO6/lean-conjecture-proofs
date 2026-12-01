# Ramanujan primes in the reduced classes modulo 3 and 4

For each of the four reduced classes $a$ modulo $q=3,4$, let $D_a(x)$ count the primes $p\equiv a\pmod q$ in $(x/2,x]$, and let $D(x)$ count all primes there. We prove $D_a(x)\ge\lfloor D(x)/3\rfloor$ for every nonnegative integer $x$. In particular, if $R_{3n}$ is the ordinary $3n$-th Ramanujan prime, every $x\ge R_{3n}$ contains at least $n$ primes of **each** class in the interval. The registered statements attribute these bounds to Vladimir Shevelev and Peter J. C. Moses, and also credit Charles R. Greathouse IV for the first three. [A185004](https://oeis.org/A185004) · [A185005](https://oeis.org/A185005) · [A185006](https://oeis.org/A185006) · [A185007](https://oeis.org/A185007)

An earlier proof by NOELOO6 used the explicit estimates of Bennett, Martin, O’Bryant and Rechnitzer. The proof below replaces that analytic input with finite integer comparisons and elementary estimates suited to a Lean kernel check. Joseph Abickel submitted reductions for two of the four registry entries. [Earlier proof](https://github.com/lefttosolve2/open-math-agents/pull/69149#issuecomment-7267476387) · [A185005 reduction](https://github.com/lefttosolve2/open-math-agents/pull/149205) · [A185007 reduction](https://github.com/lefttosolve2/open-math-agents/pull/130706)

## A weighted sum of logarithms

Fix $X\ge65536$ and one reduced class $a$. Write $L_s(t)=\sum_{1\le n\le t,\ n\equiv s\pmod q}\log n$ and $H(t)=t\log t-t$. For each triple $(i,r,c)$ in the coefficient table, take $c L_{ar}(X/i)$ and sum to get $F$. All the $i$ divide their corresponding $c$, and $\sum c/i=0$. Consequently the $H(X)$ terms cancel and

$$F\ \ge\ M X - A\frac{18}{256}\sqrt X,\qquad M=-\frac1q\sum\frac c i\log i,\qquad A=\sum |c|.$$

To see the error bound, take the representative $1\le s<q$ and the first $E\equiv s\pmod q$ above $t$. Integrating the increasing logarithm along the consecutive intervals of length $q$ from $s$ to $E$ places $q L_s(t)$ between $H(E)-H(s)-q(\log E-\log s)$ and $H(E)-H(s)$. Since $1\le t\le X$, $E\le t+q$, $-q\le H(s)\le4q$, and $0\le H(E)-H(t)\le q\log E$, the error is at most $4+\log(2X)$. Now $\log(2X)=17\log 2+\log(X/65536)$, $\log y\le2\sqrt y$ for $y>0$, and $\sqrt X\ge256$. These inequalities give $4+\log(2X)\le(18/256)\sqrt X$.

## Divisor sums and explicit constants

Expand $\log n=\sum_{d\mid n}\Lambda(d)$. Only $d$ coprime to $q$ contribute. For $R=\lfloor X/d\rfloor$ and $u\equiv a d^{-1}\pmod q$, the multiplier of $\Lambda(d)$ is

$$K(R,u)=\sum_{i,r,c}c\left\lfloor\frac{\lfloor R/i\rfloor+q-s}{q}\right\rfloor,\qquad s\equiv u r\pmod q,\quad 1\le s<q.$$

For $R=1$ set $T(R,1)=10^6$ and $T(R,q-1)=-550000$. Set $T=0$ at other $R$. The table contains positive thresholds and weights $(g,w)$ with $K(R,u)\le T(R,u)+\sum_{g\le R}w$. Direct integer evaluation checks both units and every $0\le R\le5000$. Beyond this range all thresholds apply. Each count in $K$ differs from $R/(qi)$ by at most one, the density cancels, and the total gate weight is at least $A$. [Integer certificate](coefficients.json) · [Independent verification script](verify.py)

We use $\psi(x)\le(\log 4)x\le1.4x$. For an integer $n\ge2$ write $h=\lceil n/2\rceil$, $k=\lfloor n/2\rfloor$ and $L_n=\operatorname{lcm}(1,\ldots,n)$. Then $L_n\mid \binom{n}{k}L_h$. Indeed each prime valuation rises by at most one from $h$ to $n$. If $p^j\in(h,n]$, adding $k$ and $h$ produces a carry modulo $p^j$, so $p\mid\binom{n}{k}$. Induction with $\binom{n}{k}\le2^{n-1}$ gives $L_n\le4^n$. Taking logarithms proves the estimate. The prime powers with exponent at least two contribute at most $\psi(X^{1/2})+\psi(X^{1/3})+\psi(X^{1/5})\le(21/5)\sqrt X$. The covering inequality here counts all even exponents, all multiples of three and enough remaining exponents via the fifth root. [Mathlib’s prime-power inequality](https://github.com/leanprover-community/mathlib4/blob/v4.33.1/Mathlib/NumberTheory/Chebyshev.lean)

Put $B=D(X)-D_a(X)$. For each prime in the interval, the target term is at most $10^6\log X$ in class $a$ and at most $-500000\log X$ in the other class. The second bound uses $X<2p$ and $\log X\ge16\log2$. Other primes contribute zero to the target, and higher prime powers contribute at most $10^6(21/5)\sqrt X$. The thresholds contribute at most $GX$ with $G=(7/5)\sum w/g$.

| Modulus | Lower bound for $M$ | Upper bound for $G$ | Upper bound for $A$ |
| --- | ---: | ---: | ---: |
| 3 | 95,720 | 41,300 | 34,000,000 |
| 4 | 88,397 | 48,200 | 55,000,000 |

For the lower bounds, enclose $512\log_2 i$ between successive integers by comparing powers of $2$ with $i^{512}$. Sum with the correct sign and use $\log2\ge0.69$. All the remaining constant checks are rational. The table and $\sqrt X\ge256$ now give

$$5000X\le (10^6 D_a(X)-500000B)\log X.$$

Thus $B\le2D_a(X)$, and $D_a(X)\ge X/(200\log X)$ grows without bound. The ordinary and progression Ramanujan thresholds therefore exist. For $X<65536$, a sieve checks $D(X)\le3D_a(X)+2$ directly, adding a prime at $X=p$ and removing it at $X=2p$. This gives the asserted floor inequality for all $X$.

## Lean verification

Each file proves the full registered statement. The upstream checker accepted all four against their original statements. [Checker receipts](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46558501374)

- [A185004](oeis-a185004.lean) covers primes congruent to 1 modulo 3.
- [A185005](oeis-a185005.lean) covers primes congruent to 2 modulo 3.
- [A185006](oeis-a185006.lean) covers primes congruent to 1 modulo 4.
- [A185007](oeis-a185007.lean) covers primes congruent to 3 modulo 4.
