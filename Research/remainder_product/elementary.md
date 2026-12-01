# An elementary prime-interval certificate for OEIS A180493

For every integer $X\ge 10^{10}$ and every unit $a$ modulo 60 there is a prime $d\equiv a\pmod{60}$ with $X/5<d\le X$. This gives the infinite part of the proof of Robert G. Wilson v’s completeness conjecture for Carl R. White’s sequence A180493. The argument uses elementary bounds for the Chebyshev functions and a finite integer comparison. [OEIS A180493](https://oeis.org/A180493) · [Finite classification and remainder obstruction](Finite.lean) · [Arithmetic certificate](verify_elementary.py)

## A difference of logarithmic products

Use the representative in $1,\ldots,59$ for a unit modulo 60. Write $L_s(t)=\sum_{n\le t,\ n\equiv s\ (60)}\log n$, with positive integer summation indices. In the following multiset of pairs $(i,r)$, each prime $i\ge7$ has $r=i^{-1}\pmod {60}$, while $i=5$ has $r=1$. The scales are

$$
5,7,11,13,17,19,23,29,31,37,41,43,47,53,53,59,61,67,71,73,79,83,89,97,101.
$$

Put $\alpha=\sum 1/i$ and $F=\alpha L_a(X)-\sum L_{ar}(X/i)$. In subscripts, products are always reduced modulo 60. Put $H(t)=t\log t-t$. For $1\le t\le X$, each class satisfies $|L_s(t)-H(t)/60|\le 9\sqrt X$ for $X\ge10000$. To see this, let $E$ be the first member of the class strictly above $t$. Integrating the increasing function $\log u$ over successive intervals of length 60 gives

$$
H(E)-H(s)-60(\log E-\log s)\le60L_s(t)\le H(E)-H(s).
$$

Also $0\le H(E)-H(t)\le60\log E$, $-60\le H(s)\le60\sqrt X$ and $\log E\le 2\sqrt E\le4\sqrt X$. These bounds prove the stated error. Since $0<\alpha<1$, the main terms combine to give

$$
F\ge MX-234\sqrt X,\qquad M=\sum\frac{\log i}{60i}>\frac{459}{10000}.
$$

Indeed $H(X/i)=H(X)/i-(X/i)\log i$. For the numerical lower bound use $2^{j_i}\le i^{64}$ with $j_i=\lfloor\log_2(i^{64})\rfloor$, and $\log 2>69/100$. The script checks the remaining rational inequality exactly.

## The divisor sum

Write $C_s(R)=\lfloor(R+60-s)/60\rfloor$ for the count of positive integers at most $R$ in class $s$. Expanding $\log n=\sum_{d\mid n}\Lambda(d)$ gives
$F=\sum_{d\le X,\ (d,60)=1}\Lambda(d)K(d)$ where, for $R=\lfloor X/d\rfloor$ and $w=ad^{-1}\pmod{60}$,

$$
K(d)=\alpha C_w(R)-\sum C_{wr}(\lfloor R/i\rfloor).
$$

Write $G$ for the multiset $103,163,227,1297,2267,2753$ followed by twenty copies of $4001$. Then

$$
K(d)\le {\bf1}_{w=1,\ R<5}+\sum_{g\in G}{\bf1}_{R\ge g}.
$$

For $0\le R\le4000$ use $\alpha\le1$ and check the integer inequality for all 16 units $w$. For $R\ge4001$, the count at real cutoff $y$ differs from $y/60$ by at most 1, including $y=R/i$. The density terms cancel by the definition of $\alpha$. Thus $K(d)\le\alpha+25\le26$, and all 26 gates are present.

## Extracting a prime

Suppose the required interval has no prime in class $a$. Then the first indicator in the previous bound only contributes at nonprime indices. Positivity of $\Lambda$ gives

$$
F\le\psi(X)-\theta(X)+\sum_{g\in G}\psi(X/g).
$$

Use $\theta(x)\le x\log 4$ and $\psi(x)-\theta(x)\le17\sqrt x$ for $x\ge0$. The latter follows from the elementary Chebyshev bound $\psi(y)\le(\log 4+4)y$ and the upper bound by $\psi(\sqrt x)+\psi(x^{1/3})+\psi(x^{1/5})$ for $x\ge1$. Both functions vanish below 1. These estimates are in Mathlib. [Mathlib’s elementary Chebyshev estimates](https://github.com/leanprover-community/mathlib4/blob/v4.33.1/Mathlib/NumberTheory/Chebyshev.lean)

Since $\sum_{g\in G}1/g<27/1000$ and $\log 4<7/5$, the upper and lower bounds on $F$ imply $(81/10000)X\le693\sqrt X$. This contradicts $\sqrt X\ge100000$, since $810>693$.

Finally take $X=\lfloor p/6\rfloor$ and $a=p\bmod60$ for prime $p\ge64\,000\,000\,000$. The prime $d$ just found satisfies $6d<p<35d$ and $d\ge35$. Equality $6d=p$ is impossible for a prime $p$. The previously verified remainder obstruction excludes every such $p$ and the finite certificate gives exactly the 33 listed indices below the cutoff. The earlier reduction by goldjoshua81-dev separates at index 1000. [Earlier reduction](https://github.com/lefttosolve2/open-math-agents/pull/137699)
