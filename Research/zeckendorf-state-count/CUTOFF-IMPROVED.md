# An upper cutoff of 100 billion

For every integer $n\ge 10^{11}$, the conjectured inequality of OEIS A372846 holds. The proof below sharpens the [first explicit cutoff](CUTOFF.md). It uses the same arithmetic and leaves a smaller finite gap.

## Core rectangles

For a horizontal-vertical rectangle in the two embedding coordinates, with side lengths at most $5n$, the error in the area estimate is at most $1000\log_{10}(2n)$ for $n\ge10^{11}$. In the rectangle proof of the first cutoff, divide each interval of integer $B$-coordinates into consecutive blocks whose lengths are the distinct Fibonacci summands of its length. On a complete Fibonacci-denominator block, the discrepancy in the count in any circle interval is at most six, as proved there. An interval of length at most $5n+2$ needs at most $\log_g(5n+2)+4$ such blocks, since $F_k\ge g^{k-2}$ for $k\ge2$. The two upper and two lower pieces and the error 100 for real cross-sections give the claimed bound. This estimate also covers endpoints inside the rectangle's projection.

Use the input-merger cutoff $r\ge10$ in place of $r\ge30$. Here $k=r+2\ge12$, so $|h/g|^k<0.000011$. Thus $d_r/(nF_k)$ differs from $z/n$ by less than $0.00005$, and $F_{k-1}/F_k$ differs from $1/g$ by less than $0.00004$. Both bounds fit inside the margin $\delta=0.001$ for $n\ge10^{11}$. The excluded short-length witnesses number at most $10F_{12}^2$ per output flag, below 415000 across both flags. Everything else in the core, input-merger, output-merger and thin-singleton estimates is unchanged. Their combined contribution to the error above the two area coefficients is at most
$$0.005n+12000\log_{10}(2n)+150\sqrt n+420000.$$
This includes the sum of all twelve rectangle discrepancies, the bounded intersections, the constant in the core area, and the singleton continuation words outside the thin strip.

## Counting the exterior without a fine mesh

Use the unscaled coordinate $y=|z'|$. For a fixed sign and output flag, one full multiplicative cycle of the phase in §4 of the manuscript has $Y\le y\le Y/q$ and $s=qy/Y$. A truncated cycle ending at the desired endpoint is allowed. Its two covering regions from (5) can be taken as
$$m\le w\le m+qsm,$$
and, on the subinterval $s\le c=q/(1-q)$,
$$sm/q\le w\le sm/q+cm.$$
Both are trapezoids. Their total area is exactly the integral of the upper-cover widths used in (5). In either sign of either coordinate each nonvertical boundary in the $(z,z')$ plane has slope, as a function of $z'$, of magnitude at most $1/Y$.

For $Y\ge16$, each such trapezoid has lattice count at most area divided by $\sqrt5$ plus $650\sqrt Y$. To prove this, transform to the integer coordinates $A,B$. A boundary $z=\alpha+tz'$ has slope $-(g-th)/(1-t)$ in the $(B,A)$ plane. It differs from $-g$ by at most $\sqrt5/(Y-1)<2.5/Y$. The other two boundaries have slope $-h$. The $B$-projection has length at most $((1/q-1)Y+2)/\sqrt5<3Y$. There are at most four affine upper and lower endpoint pieces in total.

Choose a Fibonacci denominator $Q$ in $(\tfrac12\sqrt{Y/3},\sqrt{Y/3}]$. On each affine piece the slope differs from a rational of denominator $Q$ with coprime numerator by at most $Q^{-2}+2.5/Y<2Q^{-2}$. On a block of length $Q$ each phase is therefore within $2/Q$ of a translated uniform grid. Counting grid points in the enlarged or contracted interval gives error at most ten in any interval, also for intervals wrapping around zero. Integration yields the same bound for the fractional-part sum about $Q/2$. For counting the *inclusive* endpoints directly, the zero fractional part requires a small clarification for rational slopes: the centered rounding errors $\lfloor x\rfloor-x+1/2$ and $x-\lceil x\rceil+1/2$ are translates or reflections of centered fractional parts. The grid bound applies to open and closed test intervals and also to either reflected function. Thus no separate bound for the number of lattice points on a rational edge is needed.

Each endpoint piece has at most $3Y+2$ arguments. Blocks and remainder give rounding error at most $10(3Y+2)/Q+Q<110\sqrt Y$ for $Y\ge16$. The at most four such errors sum to $440\sqrt Y$. In ordinary coordinates the upper or lower slope has magnitude less than 2, and slice lengths are continuous, piecewise linear with slopes of magnitude less than 4. The trapezoidal-rule error for the real slice-area sum is less than 100. Endpoints at changes of formula, including a vertical section at a degenerate limiting tip, cost at most ten extra rounding units. These bounds give $650\sqrt Y$. The regions used here have no vertical edge in $(B,A)$ coordinates, since the four finite boundary slopes displayed above exist.

The sum of $\sqrt Y$ over all admitted cycles with $Y\ge16$ is at most $\sqrt {Y_{\rm end}}/(1-\sqrt q)$. There are two trapezoids per cycle. The absolute endpoints in $y$ are $gn$ and $n$ for the two signs, for each of the two output flags. Therefore all four families contribute total rounding error below
$$1300\,\frac{2\sqrt g+2}{1-\sqrt q}\sqrt n<9700\sqrt n.$$
Cycles starting below 16 only reach $y<16/q<110$. All possible physical $w$ lie between $m$ and $m/(1-q)<m+0.2$. In this region the ranges of $A$ and $B$ each have length less than 90, or more sharply each fixed $B$ allows at most one $A$ because the $w$ interval has width below 1. The number of possible $B$ is less than 52 per sign/flag combination, since its range has length at most $(110+0.2)/\sqrt5$. Together with overlaps and endpoint shifts of the conjugate windows, an allowance of 2000 lattice points suffices. Replacing all such short-cycle contributions by this allowance, and keeping the full (nonnegative) area of (5) on the right, preserves the upper bound.

## Numerical margin

The two area coefficients sum to less than 2.555279. The preceding estimates give
$$
s(n)\le2n^2+(2.555279+0.005)n
+9850\sqrt n+12000\log_{10}(2n)+422000 .
$$
For $n\ge10^{11}$ the last three terms divided by $n$ sum to less than 0.032. Indeed, the three ratios decrease throughout this range. Hence the linear upper coefficient is less than $2.593<g^2$. The [finite verifier](FINITE.md) treats the opposite end of the remaining interval.
