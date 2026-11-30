# Matching outer set-bit gaps

Let $x>1$ be odd. If the gap between its two most significant set bits equals the gap between its two least significant set bits, and this common distance $s$ is at least two, then A163511 holds on $2^jx$ for every $j\ge0$ and every exponent $k>1$. The middle bits are arbitrary. In particular, all binary palindromes beginning with the two digits 10 satisfy the result, because reflection interchanges the two pairs of bits. [Kernel-checked arithmetic statement](FreeEdges.lean)

Write $x=1+2^s u$ with $u$ odd. Put $C=2^d$ for the second highest set bit and $A=2^s C$ for the highest. That pair specifies the entire interval $A+C\le x<A+2C$. If $x^k$ belonged to the binary language for an odd $k\ge5$, the bottom-gap theorem would give $k\mid s-1$. Hence $2^{s-1}\ge2^k$. The square and cube cases were previously established. [Bottom-gap theorem](BottomGap.lean)

For $T=CA^{k-1}$, the binomial bounds at the two endpoints give
$$ A^k+kT\le x^k<A^k+2(k+1)T. $$
They apply to $A+C$ with ratio $A/C=2^s$ and to $A+2C$ with $A/(2C)=2^{s-1}$. Write $A^k=2^h$ and $T=2^N$, so $h=N+s$. The highest bit of $x^k$ is at $h$. Its second highest bit is at $N+e$, with $2\le e<k$, since $4\le k$ and $2(k+1)\le2^k$. The leading bit gap of every language word is divisible by $k$. Thus $k\mid s-e$ and $k\mid s-1$, forcing $k\mid e-1$ despite $1\le e-1<k$. [Endpoint inequalities](EdgeGaps.lean)
