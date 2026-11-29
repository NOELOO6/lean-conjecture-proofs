# A360377 · Consecutive prime-free primitive rows

**Number theory** · Written proof and exact finite enumeration

**A modular density formula and a stronger lower bound.** Among all one-based Wythoff row numbers, the primitive rows certified prime-free by the family of covers below have natural density
$$
\frac{6}{\pi^2}\frac{138240}{\prod_{p\in P}(p+1)}>1.18\times10^{-23},
$$
where $P$ is Vsemirnov's set of 17 primes. In particular this is a lower bound for the lower density of *all* prime-free primitive rows. The exact density here concerns the specified family of certificates.

**Residue classes of primitive rows.** Put $s_r=\lfloor(r+1)\phi\rfloor$. The one-based row $r+1$ is primitive precisely when $\gcd(r,s_r)=1$. For fixed $M$ and any residue pair $(a,b)$ with $\gcd(a,b,M)=1$, the density of $r$ in this class with $\gcd(r,s_r)=1$ is
$$
\frac1{M^2}\prod_{p\nmid M}(1-p^{-2}).
$$
Indeed, modulo any fixed $h$, $(r,s_r)$ is uniformly distributed on all $h^2$ pairs. On $r=u+jh$, this follows by equidistribution of the fractional parts of $j\phi+(u+1)\phi/h$ in the $h$ equal intervals. Möbius inversion up to $d\le D$ now gives the finite sum of $\mu(d)/(Md)^2$ over $(d,M)=1$ by CRT. Terms with $(d,M)>1$ contribute zero.

Here is a bound justifying passage to arbitrarily large $D$. The norm identity $(j-\phi k)(j-\psi k)=j^2-jk-k^2$ gives $\|k\phi\|\ge c/k$ for $k\ge1$, with $c=1/(1+\sqrt5)$ and $\psi=(1-\sqrt5)/2$. If $d\mid r,s_r$, $1\le r\le X$, write $r=dk$. Because $0<s_r-\phi r\le\phi$, one has $\|k\phi\|\le\phi/d$, hence $d=O(\sqrt X)$. For $d\ge2$, the fractional parts $\{k\phi\}$ for eligible $k$ lie in an interval of length $\phi/d$ adjacent to 1. Their pairwise circular spacings are at least $cd/X$. Thus there are $O(1+X/d^2)$ eligible $k$ for each $d$. Summation over $d>D$ bounds the normalized error by $O(X^{-1/2}+D^{-1})$. Taking first $X$ and then $D$ to infinity proves the formula.

**Counting the covers.** In the following order take the primes, their Fibonacci ranks of apparition, and one covering phase per prime:

| | Values |
|---|---|
| $p$ | 2, 3, 5, 7, 17, 11, 47, 19, 61, 23, 41, 31, 1103, 107, 181, 541, 2521 |
| $m$ | 3, 4, 5, 8, 9, 10, 16, 18, 15, 24, 20, 30, 48, 36, 90, 90, 60 |
| $t$ | 0, 2, 3, 4, 1, 5, 8, 13, 11, 16, 17, 29, 32, 7, 79, 61, 47 |

The residues cover every index modulo 720, as can be checked directly; they are a shift of Vsemirnov's cover. At a prime $p$, specifying that Fibonacci term $U_t$ vanish cuts out a line of seed pairs modulo $p$. For a nonzero seed on that line $U_{t+1}\ne0$, and $U_{t+j}=F_j U_{t+1}\pmod p$ for $j\ge0$. Therefore zeros occur precisely once per period $m$, and distinct phases modulo $m$ give distinct lines. For a fixed phase vector, CRT gives $\prod_{p\in P}(p-1)$ admissible seed classes modulo $M=\prod_{p\in P}p$. The primitive-row density formula gives $6/(\pi^2\prod_{p\in P}(p+1))$ per vector. Every later row term exceeds each divisor for sufficiently large row numbers.

To generate distinct covers, write an index modulo $720=16\cdot9\cdot5$ in its three CRT coordinates. In each coordinate independently permute the next base-$q$ digit, allowing a different permutation after each fixed string of lower digits. This bijects the index set and sends each residue class modulo any divisor of 720 to a class of the same modulus. Thus every image of the displayed cover is still a cover.

To count distinct labeled phase vectors, at each lower-digit prefix count the number $h$ of distinct next digits actually used in the phase table for constraints extending this prefix. There are $q!/(q-h)!$ choices of their images. Multiply over the occupied prefixes. In base 2 there are five branching prefixes, each using both next digits, giving $2^5=32$. In base 3 there are two, each using all three digits, giving $6^2=36$. In base 5 the root uses all five digits, giving $120$. Thus there are $32\cdot36\cdot120=138240$ distinct phase vectors. Their nonzero seed classes are pairwise disjoint by the line argument, so their densities add.

[Original prime cover, Vsemirnov (2004)](https://cs.uwaterloo.ca/journals/JIS/VOL7/Vsemirnov/vsem5.pdf) · [Earlier single-row disproof](https://github.com/lefttosolve2/open-math-agents/pull/87775)

**Consecutive primitive rows can both be prime-free.** There is a positive lower density of starting indices for which two consecutive Wythoff rows are primitive and every entry in both rows is composite.

Write $s_r=\lfloor(r+1)\phi\rfloor$ and use the increment $s_{r+1}-s_r=1$. Then the two generating pairs are $(r,s_r)$ and $(r+1,s_r+1)$. The following finite certificate assigns residues $(x,y)$ to the first pair modulo each prime. In each column, write $U_0=x,U_1=y,U_{j+2}=U_{j+1}+U_j$. The period $m$ is the rank of apparition. The phases $t$ are as in the preceding comment.

| | Values, in matching order |
|---|---|
| $p$ | 2, 3, 5, 7, 17, 11, 47, 19, 61, 23, 41, 31, 1103, 107, 181, 541, 2521 |
| $m$ | 3, 4, 5, 8, 9, 10, 16, 18, 15, 24, 20, 30, 48, 36, 90, 90, 60 |
| $t$ | 0, 2, 3, 4, 1, 5, 8, 13, 11, 16, 17, 29, 32, 7, 79, 61, 47 |
| $x$ | 0, 1, 1, 4, 3, 1, 13, 15, 10, 5, 5, 19, 372, 42, 120, 213, 2520 |
| $y$ | 1, 1, 4, 6, 0, 3, 0, 9, 55, 0, 2, 3, 7, 56, 59, 348, 1679 |

For each column, the pair $(x,y)$ is nonzero modulo $p$ and its term at index $(t+9)\bmod m$ vanishes. The pair $(x+1,y+1)$ is likewise nonzero and vanishes at $(t+13)\bmod m$. These statements follow by iterating the recurrence for at most 89 steps per column. Since $p\mid F_m$, the divisibility persists every $m$ steps. The original classes $t\bmod m$ cover all 720 index residues; both translated covers therefore cover every index. For row numbers larger than the largest covering prime the divisors are proper.

Let $M$ be the product of the listed primes. CRT combines the displayed pairs into one class modulo $M$. Among $r$ in that class, the increment condition restricts $\{(r+1)\phi\}$ to $[0,2-\phi)$, a proportion $2-\phi$ independent of any fixed pair of residues: the uniform interval in the equidistribution argument is shortened by this factor. For each further prime $p\nmid M$, precisely two residue pairs are forbidden by the two coprimality conditions, $(0,0)$ and $(-1,-1)$. Sieve first by finitely many primes and pass to the limit. The large-divisor bound of the preceding comment applies to either row, so the discarded proportion is $O(1/D)$ for primes above $D$. Hence the density of starts satisfying this certificate and both primitivity conditions is exactly
$$
\frac{2-\phi}{M^2}\prod_{p\nmid M}(1-2/p^2)>0.
$$

[Single-row density and tail estimate](https://github.com/lefttosolve2/open-math-agents/pull/87775#issuecomment-7262649733) · [Vsemirnov's original covering method](https://cs.uwaterloo.ca/journals/JIS/VOL7/Vsemirnov/vsem5.pdf)

**The full combined 20-prime certificate.** Allowing any of the 20 primes in either Nicol’s or Vsemirnov’s cover, the primitive Wythoff rows for which these primes cover every term have exact natural density
$$
\frac{6}{\pi^2}\frac{36683447132160}{243261027374278993120725401862144000}
\ \simeq\ 9.16746177626\times10^{-23}.
$$
This counts a sufficient certificate for prime-free rows. The density of *all* prime-free primitive rows may be higher.

For a prime $p$ of Fibonacci rank $m$, there are $p+1$ projective seed lines. Exactly $m$ lines have a zero, one per possible phase modulo $m$. The other $p+1-m$ lines cover no indices. Choices for different primes are independent among primitive seeds by the residue-class density formula. Thus the denominator is $\prod(p+1)$, and the numerator is the number of projective assignments that cover every index modulo the least common multiple of the ranks.

Two enumerations gave 552,960 assignments for Vsemirnov’s 17 primes, 1,658,880 for Nicol’s 17 primes (agreeing with section 4 of his paper), and 36,683,447,132,160 for their union. Both enumerate phase choices, including inactive lines, and require coverage of all 2,160 residues in the combined case. At any partial assignment the sum, over unassigned primes, of their largest possible numbers of newly covered residues is an upper bound. A branch whose bound is too small contributes zero. A completely covered branch contributes all remaining choices.

To avoid counting isomorphic branches separately, fix previously chosen phases. Two proposed phases $x,y$ for modulus $m$ are equivalent precisely when $\gcd(x-s,\gcd(m,n))=\gcd(y-s,\gcd(m,n))$ at every previously fixed phase $s\bmod n$. In each prime-power coordinate these gcds specify how many lower digits are shared with each fixed prefix. The free branches of the digit tree can be permuted independently to carry one proposed phase to the other, while fixing all previous constraints. One representative therefore suffices with the number of choices in its class as weight.

[Residue-class density proof](https://github.com/lefttosolve2/open-math-agents/pull/87775#issuecomment-7262649733) · [Nicol (1999)](https://doi.org/10.37236/1476) · [Vsemirnov (2004)](https://cs.uwaterloo.ca/journals/JIS/VOL7/Vsemirnov/vsem5.pdf)

[Reproduce the counts and the adjacent-row certificate](../Research/primefree_covers.py) · [LeftToSolve discussion](https://github.com/lefttosolve2/open-math-agents/pull/87775#issuecomment-7262753631)

An explicit pair of adjacent one-based row numbers is
```text
301002015710492190141651019646097650244999300992740978457
301002015710492190141651019646097650244999300992740978458
```
For the first row number $n$, the exact floor $\lfloor n\phi\rfloor$ is $487031492101806192738244086685587887727110497511300095669$; the second floor is one larger. Both consecutive seed pairs have gcd 1 and have the residues in the displayed table. Thus neither row contains a prime. The floors can be checked using $\lfloor n\phi\rfloor=(n+\lfloor\sqrt{5n^2}\rfloor)\mathbin{\mathrm{div}}2$.

**Arbitrarily long blocks.** For every fixed $L\ge2$, there is a positive density of blocks of $L$ consecutive prime-free Wythoff rows in which exactly the first two are primitive. Start with the displayed two-row certificate. Take an open subinterval $I\subset(0,2-\phi)$ on which all the finitely many integers $h_j=\lfloor u+j\phi\rfloor$ are constant for $0\le j<L$. Such an interval exists because there are only finitely many breakpoints. Restrict $u=\{(r+1)\phi\}$ to $I$, so the $j$th generating pair is $(r+j,s_r+h_j)$. For each $2\le j<L$ choose a different prime $q_j>L$ outside the 17-prime cover and impose $r\equiv-j$, $s_r\equiv-h_j\pmod{q_j}$. CRT imposes these independently. Every entry of row $j$ is then divisible by $q_j$ and is eventually larger than it as $r$ grows. The extra primes do not divide either of the first two pairs coordinatewise, since $j$ and $j-1$ are nonzero modulo $q_j$. With $M'=M\prod q_j$, the density of this certificate is $|I|/(M')^2\prod_{p\nmid M'}(1-2/p^2)>0$ by the same sieve. This proves the assertion for each $L$.

Lean checked the primitivity of both explicit consecutive rows and the absence of primes at **every** column of each. The density argument is written separately. [Lean source](../Conjectures/AdjacentPrimeFree.lean) · [Axiom audit](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46311589404)
