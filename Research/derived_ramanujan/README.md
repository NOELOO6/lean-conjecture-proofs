# An elementary bound for the second-order Ramanujan primes

Let $P(x)=\pi(x)$ and $D(x)=P(x)-P(\lfloor x/2\rfloor)$. The $k$th Ramanujan prime $R_k$ is the least integer beyond which $D$ always takes values at least $k$. Let $B_n$ be the least threshold beyond which every interval $(x/2,x]$ contains at least $n$ such primes. We prove T. D. Noe’s conjecture $P(B_n)\le7n$ for every $n\ge1$. @diptobiswas previously proved this result using Dusart’s prime-count estimates and submitted a Lean reduction. The proof here derives the needed numerical estimates from factorials and integer certificates. [Original conjecture](https://oeis.org/A192820) · [Earlier proof](https://github.com/diptobiswas/open-math-agents/blob/c987dd209b519e6b4e9439ccaf84bfc868b55644/research/sharp-derived-ramanujan/Research.md) · [Earlier reduction](https://github.com/lefttosolve2/open-math-agents/pull/158727)

## Consecutive threshold indices

It suffices to prove that for every $x$ there exists $z\ge\lfloor x/2\rfloor$ with
$$D(y)\ge D(z)+\lfloor P(x)/7\rfloor \qquad(y\ge x).$$
Indeed, the bound implies that every $R_k$ exists, since $P(x)$ tends to infinity. The first point of the final tail with $D\ge k$ has value exactly $k$, since $D$ rises by at most one per step and $D(0)=0$. Thus distinct positive indices have distinct thresholds. For $n\le\lfloor P(x)/7\rfloor$, the $n$ indices $D(z)+1,\ldots,D(z)+n$ all have thresholds at most $x$. Each threshold exceeds $z$, since $D(z)<k$. Hence they lie in $(x/2,x]$. Taking $x$ at and beyond the $7n$th prime gives the stated conjecture.

## Weighted factorial certificates

Write $K=2^{20}$ and $M(X)=\sum_{X/2<d\le X}\Lambda(d)$. There are two tables of integer pairs $(i,j_i)$ with $\sum_i j_i=0$. Each table has nonnegative integer gates $(g,h_g)$, a sign $s\in\{1,-1\}$, and the common denominator $U=10^8$. For every integer $r\ge0$ the table satisfies
$$\sum_i i j_i\lfloor r/i\rfloor\le s U\,\mathbf1_{r=1}+\sum_{g\le r}h_g.$$
Up to $r=16199$, the checker accumulates the left side by adding $i j_i$ at every positive multiple of $i$. Thereafter density cancellation bounds it by $\sum_i\max(0,-j_i)(i-1)$, which is covered by the final gate. [Coefficients](coefficients.json) · [Exact verifier](verify.py)

Let $H(t)=t\log t-t$. Telescoping the integral bounds for $\log$ on successive unit intervals gives $|\log(\lfloor t\rfloor!)-H(t)|\le1+\log(t+1)$ for $t\ge1$. For $X\ge K$ this error is at most $16X/K$ at every $t=X/i$ in the table. Indeed $t+1\le2X$ and $\log(X/K)\le X/K-1$.

Expand $\log(m!)=\sum_{d\le m}\Lambda(d)\lfloor m/d\rfloor$. Apply the certified inequality at $r=\lfloor X/d\rfloor$, sum in $d$, and bound each gate by $\psi(X/g)\le(7/5)X/g$. Density cancellation in the factorial estimate leaves
$$
s M(X)\ \ge\ X\left[-\sum_i(j_i/U)\log i-\frac75\sum_g\frac{h_g}{Ug}
-\frac{16}{KU}\sum_i |i j_i|\right].
$$
The global Chebyshev bound follows from $\operatorname{lcm}(1,\ldots,n)\le4^n$. The higher prime powers contribute at most $(21/5)\sqrt X$, by the same Chebyshev bound and the prime-power decomposition. Both inequalities were kernel-checked in the progression-prime proof. The verifier bounds logarithms with integer comparisons between $i^{2048}$ and consecutive powers of two. [Lean Chebyshev lemmas](https://github.com/NOELOO6/lean-conjecture-proofs/blob/4356632/Research/dyadic_primes/oeis-a185004.lean)

After removing prime powers for the lower bound, the certified coefficients exceed $0.4646033$ and $-0.5320268$ respectively. Set $L=0.464$ and $V=0.533$. For every integer $y\ge K$ this gives
$$D(y)\log y\ge Ly,\qquad D(y)\log(y/2)\le Vy.$$
For an integer $x$ with $\lfloor x/2\rfloor\ge K$ we also have $D(\lfloor x/2\rfloor)\log(x/4)\le Vx/2$, because every prime in that interval exceeds $x/4$.

## From dyadic counts to Noe’s bound

Set $B=1.18$. The finite check establishes $P(x)\log x\le Bx$ on $[K,2K)$. For $x\ge2K$, put $k=\lfloor x/2\rfloor$. To handle floor division exactly, use that $t/\log t$ is increasing for $t\ge3$. Then $P(k)\le B k/\log k\le B(x/2)/\log(x/2)$. Adding the bound for $D(x)$ gives $P(x)\le(V+B/2)x/\log(x/2)$. Since $V+B/2\le20B/21$ and $\log(x/2)\ge(20/21)\log x$, induction proves the bound for all $x\ge K$.

For $y\ge x\ge2^{22}$ the same monotonicity gives $D(y)\ge Lx/\log x$. Using $z=\lfloor x/2\rfloor$ and $\log(x/4)\ge(20/22)\log x$, we obtain
$$D(y)-D(z)\ge (L-(22/20)V/2)x/\log x\ge Bx/(7\log x)\ge P(x)/7.$$

For $x<2^{22}$ the exact sieve supplies 532 intervals $[l,h]$ and witnesses $z\ge\lfloor h/2\rfloor$. On each interval the verifier bounds $D(y)$ below by $P(l)-P(\lfloor h/2\rfloor)$. This lower bound covers every demand $D(z)+\lfloor P(h)/7\rfloor$ accumulated through that interval. Later intervals preserve all earlier demands. The largest demand is 115864. Beyond $2^{22}$ the analytic lower bound gives $D(y)\ge127466$. This proves the required inequality for every pair $x\le y$.

Run `python3 verify.py` to check the integer inequalities, rational constants, sieve and finite cover.

## Lean verification

The standalone Lean file proves the registered inequality for every positive index. The upstream checker accepted the file and audited the axioms of the full theorem. [Signed proof](oeis-a192820.lean) · [Checker verdict](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46571108995)
