# Almost every base satisfies Karttunen’s conjecture at every exponent

Let $a$ be A163511, and call $n$ exceptional if $a(n^k)$ is a $k$th power for at least one integer $k>1$. Let $\rho=1.324717957\ldots$ be the real root of $\rho^3=\rho+1$ and put $\beta=\log(\rho)/\log(2)=0.40568\ldots$. Then
$$
\#\{1\le n<N:n\text{ is exceptional}\}\ll N^\beta\log(2N)\log\log(3N).
$$
In particular, the set of exceptional bases has natural density zero. This permits an exceptional base to choose its own exponent. The full conjecture asks whether the exceptional set is empty. [A163511](https://oeis.org/A163511)

## A uniform bound at each exponent

Write $L_k$ for the set generated from $2^{k-1}$ by appending either a binary one or $k$ zeros. By the checked binary characterization, $a(m)$ is a $k$th power exactly when $m\in L_k$, for $m>0$. All even exponents are excluded by the square case. For odd $k\ge3$, each word in $L_k$ avoids the three consecutive bits $101$. The initial zero block has at least two bits, and each later zero block has at least three. Padding on the left by zeros preserves avoidance. [Binary characterization](Encoding.lean) · [Square case](Cases.lean)

Fix $r\ge0$. For an odd base $n<8^r$, the residue $n^k\bmod 8^r$ can have no base-eight digit equal to $5$, since that digit is the binary window $101$. Raising to the odd power $k$ is injective on odd residues modulo $8^r$. For $r>0$ this follows because the unit group's order is a power of two, coprime to $k$. Consequently at most $7^r$ odd bases survive.

Now count *all* positive bases whose powers avoid $101$, and denote their number below $8^r$ by $T(r)$. For a base below $8^{r+1}$ with 2-adic valuation $0,1$ or $2$, removing the trailing zeros of its power leaves the odd part's power, which also avoids $101$. These cases yield at most $3\cdot7^{r+1}$ bases. Every remaining base has the form $8u$ with $u<8^r$, giving at most $T(r)$ more. Induction gives $T(r)\le4\cdot7^r$. Therefore, for every $k>1$,
$$
\#\{1\le n<8^r:a(n^k)\text{ is a }k\text{th power}\}\le4\cdot7^r.
$$
Choosing $8^{r-1}\le N\le8^r$ gives $O(N^{\log_8 7})$ with an absolute constant independent of $k$. The Lean module proves the finite bound for the original registered arithmetic function. [Lean proof](Density.lean)

## A sharper bound from the exact suffix language

For $k\ge5$, let $D_k(L)$ count the distinct low $L$ bits of elements of $L_k$, padding on the left as needed. At length $L+5$ the initial word contributes at most one residue. A word obtained by appending a one needs only $L+4$ bits of its parent. A word obtained by appending $k$ zeros needs at most $L$ bits of its parent. Hence
$$D_k(L+5)\le1+D_k(L+4)+D_k(L).$$
Adding one to each count removes the constant in this recurrence. For any $R\ge1$ satisfying $R^5\ge R^4+1$, strong induction from the five lengths below 5 gives $D_k(L)+1\le17R^L$. We may use $R=\rho$, since $X^5-X^4-1=(X^2-X+1)(X^3-X-1)$.

The odd bases below $2^L$ whose powers belong to $L_k$ inject into these suffixes by odd powering. For an even base $2u$, the last $k$ bits of $(2u)^k$ are zeros. As the initial word has only $k-1$ zeros, stripping those $k$ bits gives a word still in $L_k$, namely $u^k$. Thus the total count at length $L+1$ is at most $D_k(L+1)$ plus the total count at length $L$. This gives a uniform bound $100R^L$ when $R\ge1.3$. All even exponents and exponent three are already excluded. The Lean theorem covers every exponent $k>1$ and every $R\ge1.3$ satisfying the displayed polynomial inequality. It also proves the natural-density limit for each exponent. [Checked exact suffix count and density limit](SuffixCount.lean)

For general $N$, choose $2^{L-1}\le N\le2^L$. The preceding bound is $O(N^\beta)$ uniformly in $k$. The elementary octal argument above gives the weaker exponent $\log_8 7$ without the suffix recurrence.

## Bounding the exponent

If $n=2^t$, then $a(n^k)=2^{tk+1}$, by the definition of the walk. Its exponent is $1$ modulo $k$, which excludes every $k>1$. For any other base $n\ge3$, write $m=\lfloor\log_2(n^k)\rfloor$. Every word in $L_k$ begins with $1$ followed by at least $k-1$ zeros. Consequently a failure would give
$$
0<n^k2^{-m}-1<2^{1-k}.
$$
The strict lower bound follows since $n$ has an odd prime divisor.

Matveev’s lower bound for a nonzero product of rational powers minus one applies with bases $n,2$ and exponents $k,-m$. Since $m\le k\log_2 n$, it gives an absolute effective constant $C$ such that
$$
-\log |n^k2^{-m}-1|\le C\log n\,[1+\log(k\log_2 n)].
$$
Both bases are positive rationals and the logarithmic heights are $\log n$ and $\log 2$. Comparing the bounds gives $k\ll \log n\,[1+\log k+\log\log(3n)]$. To isolate $k$, put $A=\log(3n)$. Using $\log k\le\sqrt{k}$ first gives $k\ll A^2$, and substituting this into the logarithm gives $k\ll A\log(2A)$. [Matveev’s theorem](https://www.mathnet.ru/eng/im314) · [Product-form statement, theorem 2.1](https://doi.org/10.1016/j.jnt.2020.05.005)

For all bases below $N$, this leaves only $O(\log(2N)\log\log(3N))$ possible exponents. Summing the uniform finite estimate over them proves the stated result. The all-exponent argument uses Matveev’s theorem as a literature result. The accompanying Lean source verifies the finite estimate independently of that theorem. The same exponent cutoff gives an effective all-exponent test for each individual base. [Finite verification](AllExponents.md)
