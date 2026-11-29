# A360377 · Prime-free primitive Wythoff rows have positive lower density

**Number theory** · Written proof

Let $B(X)$ count the prime-free primitive rows among the first $X$ rows of A035513. There is a constant $c>0$ such that $B(X)\ge cX$ for all sufficiently large $X$.

The original A360377 conjecture already has a single-row disproof in LeftToSolve PR #87775. The density extension uses Vsemirnov’s finite prime cover and the Wythoff row classification. [Earlier disproof](https://github.com/lefttosolve2/open-math-agents/pull/87775) · [Vsemirnov, Theorem 1](https://cs.uwaterloo.ca/journals/JIS/VOL7/Vsemirnov/vsem5.pdf) · [Row classification and norm](https://github.com/NOELOO6/lean-conjecture-proofs/blob/cd6621b/solutions/A022344.md)

Write $M$ for the product of Vsemirnov’s 17 covering primes, and $(a,b)=(106276436867,35256392432)$ for his coprime initial pair. Choose integer seeds
$$
T\le x<2T,\qquad 4T\le y<5T,\qquad (x,y)\equiv(a,b)\pmod M,\qquad \gcd(x,y)=1.
$$
Every forward Fibonacci term from $(x,y)$ is divisible by one of the covering primes, because the entire recurrence agrees with Vsemirnov’s modulo $M$. For $T$ larger than all the primes, every term is composite.

The number of these seeds is
$$
\frac{T^2}{M^2}\prod_{p\nmid M}(1-p^{-2})+O_M(T\log T).
$$
Indeed, expand the coprimality indicator with the Möbius function. If $(d,M)>1$, no allowed pair has $d$ dividing both coordinates. Otherwise CRT gives $T/(Md)+O(1)$ choices in each interval. Sum their product with weight $\mu(d)$ up to $2T$. The accumulated error is $O_M(T\log T)$, and extending the absolutely convergent main sum to infinity costs $O_M(T)$.

To identify the row, put $\phi=(1+\sqrt5)/2$, $\psi=(1-\sqrt5)/2$ and $D=y-\phi x$. Initially $D>(4-2\phi)T$. Under $(x,y)\mapsto(y,x+y)$, $D$ is multiplied by $\psi$. For sufficiently large $T$, advancing by pairs of steps therefore reaches a unique positive $D'$ in $(\phi-1,\phi]$. If $(r,s)$ is the reached pair, this interval gives $s=\lfloor(r+1)\phi\rfloor$, since $(r+1)\phi$ is irrational. Thus the one-based Wythoff row $r+1$ consists of forward terms from this seed. Its adjacent terms are coprime, and every entry is composite.

Distinct seeds give distinct rows. Seeds have $y/x>2$, whereas every strictly later pair from such a seed has ratio strictly between 1 and 2. Two seeds reaching the same normalized pair would be forward shifts of each other by invertibility of the recurrence.

Finally, $|Q|=|(y-\phi x)(y-\psi x)|$ is invariant under the recurrence and is at most $35T^2$ on the chosen rectangle. At the reached pair, $|Q|=D'(D'+\sqrt5\,r)>(\phi-1)\sqrt5\,r>r$. Each seed therefore gives a different row numbered at most $35T^2+1$. Taking $T=\lfloor\sqrt{(X-1)/35}\rfloor$ proves the stated positive lower density.


An explicit bound follows by using all unit multiples of the seed modulo $M$. For each $u\in(\mathbb Z/M\mathbb Z)^\times$, replace $(a,b)$ by $(ua,ub)$. The new recurrence is termwise congruent to $u$ times the original, so the same primes cover it. These $\varphi(M)$ residue classes are distinct because $\gcd(a,b)=1$. The counting argument applies to each class, and injectivity still holds over their union. Consequently
$$
\liminf_{X\to\infty}\frac{B(X)}{X}
\ \ge\ \frac{\varphi(M)}{35M^2}\prod_{p\nmid M}(1-p^{-2})
\ =\ \frac{6}{35\pi^2\prod_{p\mid M}(p+1)}
\ >\ 2.45\times 10^{-30}.
$$
Here the cover uses the primes $2,3,5,7,11,17,19,23,31,41,47,61,107,181,541,1103,2521$.

[Written proof on LeftToSolve](https://github.com/lefttosolve2/open-math-agents/pull/87775#issuecomment-7262407364)

The modular refinement gives an exact density for the 20-prime certificate and proves that two consecutive rows can both be primitive and prime-free. [Density refinement and consecutive rows](A360377-covers.md)
