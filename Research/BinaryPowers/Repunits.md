# Bases with equally spaced binary ones

For all integers $s,m\ge1$, $j\ge0$ and $k>1$, the registered A163511 conclusion holds at the base
$$n=2^j\sum_{i=0}^{m-1}2^{si}.$$
Thus the set-bit positions of $n$ may form any finite arithmetic progression. This includes all lengths and spacings, with no upper bound on the exponent. [Lean theorem](Repunits.lean) · [General edge-gap theorem](EdgeGaps.lean)

A more general condition also allows unequal interior bit gaps. Suppose $s\ge2$, $B=2^s$, $C=2^d$, and $x=1+Bu$ for an odd positive $u$. Set $A=BC$. Assume
$$ A+C\le x,\qquad(B-1)x\le BA. $$
Under these conditions every odd $k\ge5$ is excluded. The square and cube obstructions give the registered all-exponent conclusion after stripping powers of two. In a radix-$B$ repunit with $m\ge2$ ones, take $C=B^{m-2}$. The lower inequality uses its leading two digits and the upper follows from $(B-1)x=B^m-1$. The case $s=1$ was covered by the Mersenne-base theorem. [Earlier base families](BaseFamilies.md)

To see the obstruction, assume $x^k$ is a word of the exponent-$k$ binary language. The lower gap proves $k\mid s-1$, so $k\le s$ and $B\ge2^k$. Put $t=1/B$ and $r=x/A$. The two inequalities give $r\ge1+t$ and $(1-t)r\le1$. Bernoulli’s inequality gives
$$1+kt\le r^k\le\frac{1}{1-kt}<1+(k+1)t.$$
The strict inequality follows from $k(k+1)<2^k\le B$ for $k\ge5$. Thus
$$A^k+kCA^{k-1}\le x^k<A^k+(k+1)CA^{k-1}.$$
Since $A$ and $C$ are powers of two and $C/A=2^{-s}$, the top two bits of $x^k$ differ in position by $s-\lfloor\log_2k\rfloor$. The language forces $k$ to divide this difference. Subtracting from $k\mid s-1$ gives $k\mid\lfloor\log_2k\rfloor-1$, impossible for $k\ge5$.

The normalized-prime-walk equality in A364297 also forces membership in the same binary language. Its separately registered formulation therefore has the same all-exponent exclusion for every $n$ above. [Normalized-walk results](https://github.com/NOELOO6/lean-conjecture-proofs/pull/34)
