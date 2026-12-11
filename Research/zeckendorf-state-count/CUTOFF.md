# An explicit cutoff for the A372846 upper bound

For every integer $n\ge 10^{40}$, the minimal live-state count satisfies
$$s(n) < 2n^2 + 2.58 n < 2n^2 + g^2 n+1.$$
Here $g=(1+\sqrt5)/2$. This estimate makes the finite gap in the [asymptotic argument](NOTE.md) explicit. It uses the same rectangles, digit flags, suffix formula (1), and geometric ratio $q=g^{-4}$. The constants leave room for the rounding estimates.

## Quantitative rectangle estimate

For $n\ge10^{40}$, each horizontal-vertical rectangle in embedding coordinates with both side lengths at most $5n$ has lattice count differing from its area divided by $\sqrt5$ by at most $1000\sqrt n$. Open or closed edges and arbitrary translations are allowed.

In integer coordinates $(A,B)$ the projection on $B$ has length at most $10n/\sqrt5<5n$. For each $B$, the upper and lower endpoints for $A$ are piecewise affine with slopes $-g$ and $-h$, where $h=-1/g=1-g$. Each endpoint has at most two pieces. Choose a Fibonacci denominator $Q$ with $\sqrt n/2<Q\le\sqrt n$ and a convergent $p/Q$ to the slope with error at most $Q^{-2}$. This holds for both slopes since their fractional parts are those of $g$ or $-g$. The Fibonacci convergent formula follows from $gF_j-F_{j+1}=-h^j$ and $|h|^jF_j<1$.

In a block of $Q$ successive integer arguments the phases of an affine endpoint stay within $1/Q$, on the circle, of a translated equispaced grid. The discrepancy in the count in any interval is at most six. Integrating these interval counts bounds the deviation of the sum of fractional parts from $Q/2$ by six. On any piece of at most $5n+2$ successive arguments, full blocks and the leftover block contribute at most $6(5n+2)/Q+Q<62\sqrt n$. The rounding of both endpoints on their at most four pieces therefore contributes less than $250\sqrt n$, apart from bounded endpoint conventions. At most one lattice point lies on each straight edge. The difference between the continuous slice area and the sum of real slice lengths is less than 100: the lengths are continuous piecewise linear, with at most four breakpoints and slopes of magnitude at most $g-h<3$. The trapezoidal rule is exact on unit intervals away from breakpoints. This proves the stated rectangle estimate.

## Core and singleton terms

Take $\delta=10^{-3}$. The four main rectangles (2) contribute their exact total area divided by $\sqrt5$, namely $2n^2+2g^3 n/\sqrt5+2$, with total error at most $4000\sqrt n$. All reachable conjugates have $|z'|\le g(n+1)<2n$ in the stated range.

For the input-flag mergers restrict $0<z<(m_1-\delta)n$. For length $r\ge30$, $k=r+2$, the quantity $d_r/(nF_k)$ differs from $z/n$ by at most $4|h/g|^k/(1-|h/g|^k)<10^{-7}$, by (1). In the same range $F_{k-1}/F_k$ differs from $m_1$ by less than $10^{-7}$. Thus an accepted suffix starting with input one is impossible. For $r<30$, each of $u,v$ is smaller than $F_{32}$ and there are fewer than $30 F_{32}^2<10^{15}$ triples. On the line $F_k A+F_{k+1}B=nu-v$, consecutive lattice conjugates differ by $|F_{k+1}-hF_k|=g^k>2$. This exceeds $L_b$ for either flag, so at most one candidate state per triple and per flag is lost. The overlap of the input windows has length exactly $L_b$.

The output-flag merger applies to the entire upper strip as in §3. Its conjugate overlap has length exactly $nL_a$. Its intersections with the input-flag merger rectangles have side lengths at most two. Each contains at most 25 lattice points: both integer coordinates $A$ and $B$ vary by less than five. There are at most four choices of flags. Applying the rectangle estimate to the four merger counts shows that the core upper bound (4) increases by at most
$$0.002n+8000\sqrt n+3\cdot 10^{15}$$
when all terms, including the core rectangle errors and the constant 2, are retained. Here $\delta(L_0+L_1)/\sqrt5<0.002$.

In the exterior strip $m_b<w<m_b+\delta$, the four rectangles have total area divided by $\sqrt5$ smaller than $0.003(n+1)$ and discrepancy at most $4000\sqrt n$. For singletons outside that strip, (1) gives $g^k\le\sqrt{2n/\delta}<45\sqrt n$. The number of distinct singleton continuation words is at most $150\sqrt n$, by summing $F_k\le g^k$ over $k$ up to this maximum (the geometric sum is smaller than $g^2$ times its last term). The input track is zero throughout, so this counts the words for both flags at once.

## Exterior states accepting two or more lengths

In either sign of $z'$, use the scaled coordinate $y=|z'|/n$. The conjugate windows over the two input flags together give either $0\le y\le g$ or $0\le y\le 1$, up to bounded endpoint and overlap intervals in $z'$. Their difference from these exact intervals is confined to at most three bands of width four per output flag, with $w$ bounded between zero and two. A total allowance of 1000 lattice points covers these bands, by bounding the ranges of $A,B$ directly.

For either output flag the exact possible $w$ for two lengths lies between $m=m_b$ and $m/(1-q)<m+0.2$. Cover $0\le y<0.001$ by a rectangle of width 0.2 in $w$. Over both signs and output flags its total area is below $0.001n$.

On $0.001\le y\le2$ use bins of length at most $10^{-8}$. Within each multiplicative cycle the phase $s$ of (5) is linear with derivative $s/y\le1000$. An upper cover is the interval $[m,m+qsm]$ together with $[sm/q,sm/q+cm]$ when $s\le c=q/(1-q)$. These intervals have total length bounded by (5). The absolute slopes of their endpoints as functions of $y$ are at most $1000/q<10000$. On each bin with no breakpoint, taking the extreme endpoints of each interval adds at most $4\cdot10000\cdot10^{-8}=0.0004$ to the summed width. There are fewer than 100 breakpoint bins per sign and flag: the ratio of successive cycle boundaries is $1/q>6$, the full range has endpoint ratio at most 2000, and each cycle has one internal threshold $c$. On a breakpoint bin use the full possible band of width 0.2.

The area of this covering, over both signs and flags, exceeds the integral upper bound from (5) by less than $0.005n$, including the bins below $0.001$. Indeed each of the four tracks has $y$-length at most 2, so the regular-bin contribution is at most $4\cdot2\cdot0.0004n$. The breakpoint contribution is less than $4\cdot100\cdot10^{-8}\cdot0.2n$, and the excluded origin bins contribute less than $0.001n$. The total number of covering rectangles is at most $2\cdot10^9$. Every scaled-back rectangle has side lengths at most $5n$. Thus the total discrepancy is at most $2\cdot10^{12}\sqrt n$. The integral of (5) on the exact positive and negative windows is bounded by the coefficient computed in §4 of the manuscript.

## Resulting inequality

Adding the bounds gives, for $n\ge10^{40}$,
$$
s(n)\le 2n^2+(2.555279+0.002+0.003+0.005)n
+ 3\cdot 10^{12}\sqrt n+4\cdot10^{15}.
$$
The contribution of the last two terms divided by $n$ is less than $10^{-6}$. The claimed coefficient 2.58 follows. The constants $2.555279$ and $2.58<g^2$ can be checked using $2.23606797749<\sqrt5<2.23606797750$ and the formula in the manuscript's theorem.
