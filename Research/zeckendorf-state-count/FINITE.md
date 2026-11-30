# An exact upper bound computable without building a quadratic-size machine

The program `bound.cpp` computes an integer upper bound on the minimal live-state count of A372846 for a given multiplier $n\ge4$. It counts the two-dimensional core by slices, subtracts certified flag identifications, and enumerates the distinct exterior right languages. It uses $O(n\log n)$ arithmetic probes; storing and comparing the exterior signatures adds the cost of the ordered maps and sets. These are finite computations in Fibonacci arithmetic. The quadratic algebraic endpoints are evaluated by integer square root with exact correction.

Use the notation of [the manuscript](NOTE.md). Write $z=A+Bg$, $z'=A+Bh$, $k=r+2$. For fixed $B$, the allowed integer interval for $A$ is the intersection of two intervals, one from each embedding. The code counts it directly. Computing $\lfloor t g\rfloor$ uses $\lfloor\sqrt{5t^2}\rfloor$ and the irrationality of $g$ for $t\ne0$. All integer $B$ with $|B|\le 2n+8$ suffice. For (2) this follows from $B=(z-z')/\sqrt5$, $|z'|\le g(n+1)$ and $-1\le z\le n$. For a live exterior state $|z|\le1+g^{-4}|z'|$ as shown below, which also gives this bound.

* Sum the four core rectangle counts (2).
* Subtract both output-flag overlaps for $nm_a-g^{-1}\le z\le nm_a$. The overlap in $z'$ is $(\inf I_1-n\sup I_a,\sup I_0-n\inf I_a)$. Section 3 of the manuscript proves these languages identical. Its explicit estimate is valid for $n\ge4$ since $|h|^k(2gn+2g)<\sqrt5 n$ for $k\ge3$.
* For each $b$ enumerate the input-flag overlap with $0\le z\le n/g-2$ and $z'\in I_b-n/g$. If a suffix distinguishes the flags it starts with input one and its length satisfies $k\ge3$. For any such suffix,
$$d_r\ge nF_{k-1}-(F_{k-b}-1).$$
Binet's identity gives
$$\sqrt5(d_r-nF_{k-1}+F_{k-b})\le -g^k+|h|^k(2gn+2g).$$
For $n\ge4$, $2gn+2g<5n$. Thus $F_k^2>5n$ excludes every distinguishing suffix. For each smaller $k$ the code tests if the integer interval
$$[F_{k-1},F_k-1]\cap[\lceil d_r/n\rceil,\lfloor(d_r+F_{k-b}-1)/n\rfloor]$$
is empty. When all are empty the flags are equivalent. This merger's $z$ strip is disjoint from both output-merger strips, so the savings can be added.

Outside the core put $w=-z>m_b$. Every accepted suffix has input zero by §4: the bound $|h|^k(g(n+1)+g)<\sqrt5 n$ already holds for $n\ge4$. Each possible length contributes exactly one word if $v=-F_k A-F_{k+1}B$ is an integer in $[0,F_{k-b})$. Outside the core $w-m_b$ is positive and $z+m_b$ is a nonzero algebraic integer, so
$$w-m_b\ge 1/|z'+h^{-b}|\ge 1/(2n+4).$$
The necessary condition $w-m_b\le |z'|g^{-2k}$ therefore implies $g^k\le 2n+4$. It also gives $w\le m_b+g^{-4}|z'|$ for $k\ge2$. It suffices to enumerate $F_k\le 2n+4$.

For each $B,k$, there is at most one possible $v$, namely the least nonnegative residue of $-BF_{k+1}$ modulo $F_k$. This determines $A$ by division. The program tests the real exterior inequality and the union of the two conjugate windows (the input flag has no effect on a zero input suffix). It records all possible $(r,v)$ for each $(A,B,b)$. These pairs completely specify a right language because the valid length-$r$ representation of $v$ is unique. Identical nonempty lists count once, including across output flags. Adding their count to the merged core count gives the claimed upper bound. The open-ended upper cutoff for $z$ in §3 also holds for $n\ge4$ since $g^{-2}(2gn+g)<\sqrt5 n$.

## Reproduction

Compile both programs with a C++17 compiler. The direct minimizer computes the exact state count. The geometric program's columns are $n$, its upper bound, the margin below the conjecture's integer upper bound, raw core count, input-flag savings, output-flag savings, and exterior count.

Running `python verify.py 10000` reproduces the finite verification through 10000. The harness compares the rectangular upper bound against full automaton minimization for 4 through 150 and checks the inequality in every case.
