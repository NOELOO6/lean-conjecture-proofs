# State complexity of multiplication in Fibonacci representation

**Status.** The [full computer-assisted argument](FULL.md) covers every positive multiplier. It uses this manuscript’s asymptotic carry analysis, a sharper uniform estimate, and exact finite certificates. Independent mathematical review and a full Lean proof remain pending.

## Result

Let $s(n)$ be the number of live states in the minimal deterministic automaton for multiplication by $n$ in parallel, most-significant-first Zeckendorf representation, with leading zeroes allowed and both tracks required to be valid. Put $g=(1+\sqrt5)/2$, $h=-1/g$, and $q=g^{-4}$. Then

$$
2n^2-O(n)\ \leq\ s(n),\qquad
\limsup_{n\to\infty}\frac{s(n)-2n^2}{n}
\leq \frac{2g^2}{\sqrt5}
+\frac{g^3}{\sqrt5}\left(\frac{q(1+q)}{2}
+\left(\frac{q}{1-q}\right)^2\right)<2.56 .
$$

In particular, Jeffrey Shallit’s conjectured upper bound $2n^2+g^2 n+1$ holds for every sufficiently large $n$. The [first explicit cutoff](CUTOFF.md) gives $n\ge10^{40}$; counting the exterior trapezoids directly [improves this to $n\ge10^{11}$](CUTOFF-IMPROVED.md). Its conclusion for the full sequence is $s(n)=2n^2+O(n)$.

Moradi, Rampersad and Shallit constructed an automaton with at most $36n^2$ states, proved safe discrepancy cutoffs and described minimization. Their Remark 12 reports the empirical leading coefficient. We use their language and count live right languages via algebraic carries. [Moradi, Rampersad and Shallit, §3.2](https://arxiv.org/html/2603.21645v1#S3.SS2) · [OEIS A372846](https://oeis.org/A372846) · [Registered statement](https://github.com/lefttosolve2/open-math-agents/pull/78721)

## 1. Prefix and suffix coordinates

Write $F_0=0,F_1=1$. For a digit string $v$ with no adjacent ones, let $P(v)=\sum_{j\ge0} v_j g^j$, with its rightmost digit in position zero, and $[v]=\sum_{j\ge0}v_jF_{j+2}$. A prime on an algebraic integer denotes the embedding $g\mapsto h$. For a prefix pair $(x,y)$ put $z=P(y)-nP(x)$. Last digits $a,b$ belong to $\{0,1\}$, with zero used on both empty tracks. Appending digits $c,d$ changes $z$ to $gz+d-nc$. Last digits and $z$ determine the right language.

Put $m_0=1,m_1=g^{-1}$ and define the open intervals

$$I_0=(-1,g^{-1}),\qquad I_1=(g^{-1},g),\qquad
L_0=g,\quad L_1=1.$$

For a finite valid prefix ending in $a$, $P(x)'\in I_a$. For $a=0$, the sum of all negative powers at odd positions is $-1$ and the sum of all positive powers at even positions $j\ge2$ is $1/g$. For $a=1$ the preceding digit vanishes, giving endpoints $1+h^3/(1-h^2)=1/g$ and $1+h^2/(1-h^2)=g$. Finiteness makes all four endpoint inequalities strict. Consequently every reachable carry obeys $z'\in I_b-nI_a$, an interval of length $L_b+nL_a$.

Conversely every lattice point in this open conjugate window is reachable with these flags. The linear functional $D(A+Bg)=A+2B$ equals $[x]$ on $P(x)$. For $k\ge0$, the canonical Zeckendorf word $x(k)$ therefore has $P(x(k))'=k-g^2 B$ for some integer $B$. The interval $(-1,g)$ has length $g^2$. It contains at most one such representative, and the canonical word supplies one. As $k$ ranges over arbitrarily large integers, these representatives are dense in $(-1,g)$ by irrationality. For $z'\in I_b-nI_a$ choose $k$ sufficiently large that $P(x(k))'\in I_a$ and $z'+nP(x(k))'\in I_b$. Now $z+nP(x(k))$ has nonnegative integer $D$ and conjugate in $(-1,g)$. Uniqueness of that representative identifies it with the algebraic value of the corresponding canonical word. Its last digit is $b$, and the first word's last digit is $a$. Pad the shorter word on the left.

For a continuation of length $r$, write $k=r+2$. Valid suffixes on the input track represent each of the integers $0\le u<F_{k-a}$ exactly once, including leading zeroes. This is the usual fixed-length Zeckendorf bijection. For $r\ge1$ those beginning with one represent precisely $F_{k-1}\le u<F_k$ when $a=0$. The same formulas hold on the output track for $v,b$. A pair is accepted exactly when

$$
d_r=n u-v,\qquad d_r=D(g^rz)
=\frac{g^k z-h^k z'}{\sqrt5}.
\tag{1}
$$

Here $D(g^r(A+Bg))=F_k A+F_{k+1}B$. Equation (1) is just Binet's identity.

## 2. Lattice counts

The lattice $\Lambda=\{(A+Bg,A+Bh):A,B\in\mathbb Z\}$ has covolume $\sqrt5$. Rectangles used below have horizontal and vertical sides, lengths $O(n)$, and arbitrary translations. Their lattice counts are their areas divided by $\sqrt5$, with error $o(n)$ uniformly in those lengths and translations. This also applies to rectangles of one bounded side.

To see the uniform error, transform to $(A,B)$ coordinates and slice by the integer $B$. The upper and lower endpoints in $A$ are piecewise affine with slopes $-g$ or $-h$ and a bounded number of pieces. On each piece the rounding errors at the two endpoints cancel up to $o(n)$, since an irrational rotation has discrepancy $o(N)$ uniformly in its starting point on any interval of $N$ consecutive integers. This follows by the geometric-sum test for uniform distribution, or by uniform approximation with trigonometric polynomials. Segments of length $o(n)$ contribute $o(n)$ at once. The sum of the real slice lengths differs from the continuous area by $O(1)$: the slice-length function is continuous, piecewise linear, zero off its support, has uniformly bounded slopes and has a bounded number of breakpoints. The trapezoidal rule is exact away from their unit cells. Endpoint lattice points on each side contribute at most one because the slopes are irrational.

We shall also use this observation for bounded-width regions in coordinates $(z,z'/n)$. On any fixed bounded interval of the second coordinate, finite unions of rectangles obey the area formula after division by $n$. Regions whose upper and lower boundaries are uniformly piecewise Lipschitz on compact subintervals away from zero follow by upper and lower rectangle sums. A slab $|z'|<\epsilon n$ of bounded width contributes $O(\epsilon n)+o(n)$. These facts allow geometric breakpoints tending to zero.

## 3. The main rectangles

For flags $a,b$ take the reachable lattice points with

$$ -m_b\le z\le n m_a,\qquad z'\in I_b-nI_a. \tag{2}$$

No reachable point above the upper edge can accept any suffix. Indeed, acceptance implies $d_r\le n(F_{k-a}-1)$. If $z\ge n m_a$, Binet gives

$$\sqrt5(d_r-nF_{k-a})\ge -|h|^k|z'-nh^{-a}|.$$

We have $|z'|\le g(n+1)$, $|h^{-a}|\le g$ and $k\ge2$. Hence the right-hand side exceeds $-\sqrt5 n$ for all sufficiently large $n$, uniformly in $r$.

Adding the areas of (2) over $a,b$ gives

$$ \frac1{\sqrt5}\sum_{a,b}(n m_a+m_b)(nL_a+L_b)
=2n^2+\frac{2g^3}{\sqrt5}n+O(1). \tag{3}$$

Two families of equivalent flags reduce the linear coefficient.

* Fix $b$. The two conjugate windows for $a=0,1$ overlap in an interval of length $L_b$ for sufficiently large $n$, since $I_0,I_1$ adjoin at $1/g$. In this overlap take $0<z<(m_1-\delta)n$ for a fixed $\delta>0$. The two input flags have identical right languages unless an accepted extension of the $a=0$ state starts with an input one. Such an extension has $u\ge F_{k-1}$ and $v<F_k$. By (1), uniformly for these states and all sufficiently large $r$ (depending on $\delta$), $d_r/(nF_k)\le m_1-\delta/2$ while $(nF_{k-1}-F_k)/(nF_k)>m_1-\delta/2$ for all sufficiently large $n,r$. This excludes such an extension. For the remaining finitely many $r,u,v$, the exact identity $F_k A+F_{k+1}B=nu-v$ restricts the lattice to a line. Its consecutive points are separated by a positive amount in $z'$ depending only on $r$, so its intersection with a window of length $L_b$ contains $O_\delta(1)$ points. Thus at least $(m_1-\delta)L_b n/\sqrt5+o(n)$ flag pairs can be merged.
* Fix $a$. The two conjugate windows for $b=0,1$ overlap in length $nL_a+O(1)$. Consider $nm_a-m_1\le z\le nm_a$. An extension starting with output one would give $d_r\le nF_{k-a}-n-F_{k-1}$, with $r\ge1$. But
$$\sqrt5(d_r-nF_{k-a}+F_{k-1})\ge -|h|^k|z'-nh^{-a}+h^{-1}|>-\sqrt5 n$$
for all sufficiently large $n$, using $k\ge3$. Hence both output flags have the same right language on this strip. This merges $m_1 L_a n/\sqrt5+o(n)$ pairs.

The two merger families can overlap only where both $z$ and $z'$ lie in intervals of bounded length, once the value of $a,b$ is fixed. These intersections cost $O(1)$. Letting $\delta\downarrow0$, (3) therefore bounds the number of distinct right languages represented in (2) by

$$2n^2+\left(\frac{2g^3-2m_1g^2}{\sqrt5}+o(1)\right)n
=2n^2+\left(\frac{2g^2}{\sqrt5}+o(1)\right)n. \tag{4}$$

## 4. The exterior states

Suppose $z=-w<-m_b$. Every accepted continuation has $u=0$. Indeed
$$\sqrt5(d_r+F_{k-b})\le |h|^k (|z'|+|h|^{-b})<\sqrt5 n$$
for all sufficiently large $n$, whereas $u\ge1$ would require $d_r+F_{k-b}>n$. For each length there is now at most one accepted word, fixed by $v=-d_r$. Since $0\le v<F_{k-b}$, (1) implies the necessary condition
$$0\le w+(h/g)^k z'\le m_b.$$
For the upper endpoint use $\sqrt5v/g^k\le m_b-g^{-k}(\sqrt5+h^{k-b})<m_b$.

If $w\ge m_b+\delta$ for fixed $\delta>0$, an accepted length has $g^k\le \sqrt{|z'|/\delta}=O_\delta(\sqrt n)$. A state with just one accepted length has a singleton right language, all-zero input and a valid output. Summing the $F_{k}$ possible outputs over this geometric range gives $O_\delta(\sqrt n)$ languages. The remaining strip $m_b<w<m_b+\delta$ contains $O(\delta n)+o(n)$ lattice points. Thus singleton languages outside (2) add $o(n)$.

For a state with at least two accepted lengths, $(h/g)^k z'$ must be negative at both. For that parity, the candidate magnitudes $R=|(h/g)^k z'|$ form a geometric progression with ratio $q=g^{-4}$. At least two values must lie in $[w-m_b,w]$. We upper bound by allowing the entire two-sided geometric progression, including inadmissible small lengths. Write $m=m_b$ and let $s m$ be its largest element at most $m$, so $q<s\le1$. If the larger of a consecutive admissible pair is $R\le m$, the possible $w>m$ have total width at most $q s m$. If $R>m$, it must be the *first* element above $m$, namely $sm/q$: to permit the next element one needs $R\le m/(1-q)$, and $q<1/2$. This only occurs when $s\le q/(1-q)$. Its additional width is at most $m q/(1-q)$. Thus the union of possible $w$ has length at most
$$m\left(qs+c\,\mathbf1_{\{s\le c\}}\right),\qquad c=\frac q{1-q}. \tag{5}$$
The underlying union consists of at most two intervals with piecewise affine endpoints, so the bounds in §2 apply to its area.

For either sign of $z'$, the variable $s$ cycles linearly from $q$ to $1$ on successive multiplicative intervals in $|z'|$, related by the ratio $q$. For any $Y>0$, the average of $s$ on $0<|z'|<Y$ is at most $(1+q)/2$. Indeed, after scaling the last cycle to $(q,1]$ with endpoint $t$, the mean is $(t+q/t)/2$, whose maximum over $q\le t\le1$ occurs at an endpoint. The fraction with $s\le c$ is at most $(c-q)/(c(1-q))=c$. To check, the total such length in $(0,1]$ is $(c-q)/(1-q)$. The mean on $(0,t]$ peaks at $t=c$, where the numerator is the same total. The phase of the progression and the choice of $Y$ do not affect either inequality.

For fixed $b$, the union over $a$ of the conjugate windows covers $-gn+O(1)<z'<n+O(1)$, with overlap of bounded length. All exterior states counting here have bounded $w$, since $w\le m/(1-q)$ for two accepted lengths. Hence endpoint and overlap discrepancies cost $O(1)$. Apply the two mean bounds to the positive and negative intervals separately. Uniformity of the lattice count in the changing phase follows from §2 after rescaling $z'/n$. On $\epsilon\le |z'|/n\le g+1$ the number of affine pieces and their slopes are bounded solely in terms of $\epsilon$. Fixed rectangle meshes thus squeeze the scaled regions with an area gap tending to zero uniformly in the phase: only boundedly many endpoints and bounded-slope graphs meet mesh cells along the boundary. Let $\epsilon$ tend to zero. The number of non-singleton exterior right languages is at most
$$
\frac{g^3}{\sqrt5}\left(\frac{q(1+q)}2+c^2+o(1)\right)n .
$$
Here the sum of $m_b$ is $g$ and the combined lengths on the conjugate axis are $(g+1)n=g^2 n$. Together with (4) this proves the upper bound.

## 5. Matching quadratic lower bound

For each $a,b$ restrict to $1<z<nm_a-2$. Restrict $z'$ inside the conjugate window to points at distance greater than 4 from $-n/g$, the junction between the two input windows. Removing these bounded-width strips costs $O(n)$. For different input flags, the remaining conjugate windows are disjoint (the output windows contribute only bounded endpoint shifts). Section 1 makes every state reachable.

Each remaining state admits accepted extensions for all sufficiently large lengths. For fixed $n,z,z'$, $d_r/F_k\to z$. Choose a suffix output $v$ in $[0,F_{k-b})$ in the residue class $-d_r\bmod n$. Then $u=(d_r+v)/n$ lies between zero and $F_{k-a}-1$ for all sufficiently large $r$, since $1<z<nm_a-2$. For two different carries, $d_r$ is unequal for every sufficiently large $r$ by (1), so their right languages differ. For equal carries and differing output flags, choose $v$ in $[F_{k-1},F_k)$ in that same residue class, possible for large $r$. This witnesses a word whose output begins with one and distinguishes the flags. Thus all retained states are pairwise distinguishable. Their rectangles have total leading area $2\sqrt5 n^2$ as in (3), proving the lower bound.

## Computational check

The accompanying Python program enumerates reachable carry states with the published cutoff $-n\le D(z)<2n$, refines their accepting/nonaccepting partition to stability, and removes the dead class. The first 48 state counts agree with the current OEIS entry. The independent integer-state radix implementation in `scan.cpp` verifies the proposed inequality for every multiplier through 400. This provides an independent finite check of the convention used in the paper.
