# The state bound for every positive multiplier

**Theorem.** Write $g=(1+\sqrt5)/2$. For every integer $n\ge1$, the language of valid parallel Zeckendorf expansions $(x,y)$ satisfying $[y]=n[x]$ has a partial deterministic automaton with at most $2n^2+g^2n+1$ states and a leading-zero loop. This gives a computer-assisted mathematical proof of Jeffrey Shallit's conjecture for OEIS A372846. The new estimates and finite certificates are available for independent review. The [upstream Lean reduction](https://github.com/lefttosolve2/open-math-agents/pull/151848) formalizes the residual-language construction and the unit case. Full Lean verification remains open.

We use the notation and carry lemmas in [the companion manuscript, §§1–4](NOTE.md), based on the multiplication language and the published automaton construction of [Moradi, Rampersad and Shallit, §3.2](https://arxiv.org/html/2603.21645v1#S3.SS2). The accompanying computations use rational arithmetic, integer arithmetic and comparisons in $\mathbb Q(\sqrt5)$. They cover three ranges with shared endpoints. The final section gives commands for all three.

## 1. Counting the core and singletons

Let $h=1-g$, $m_b=g^{-b}$, $L_0=g$, $L_1=1$, $q=g^{-4}$ and $c=q/(1-q)$. Consider $n\ge20001$. Each valid pair of prefixes has final bits $a,b$ and lattice coordinates $(z,z')=(A+Bg,A+Bh)$ with integer $A,B$. The reachability window is $z'\in I_b-nI_a$, where $I_0=(-1,1/g)$ and $I_1=(1/g,g)$. For a continuation of length $r$ put $k=r+2$. Its two numerical suffix values $u,v$ range through the integers $0\le u<F_{k-a}$ and $0\le v<F_{k-b}$. It is accepted exactly when
$$
d_r=F_kA+F_{k+1}B=(g^kz-h^k z')/\sqrt5=nu-v.
$$
The fixed-length representation of each admissible value is unique. [SuffixValues.lean](SuffixValues.lean) proves this for both final bits, constructs the unique joint suffix, and proves equivalence with the numerical carry equation using the registered validity and value definitions. We count nonempty right languages. Their transition on a letter takes the corresponding left quotient, with the empty quotient discarded. The initial right language loops on the pair of zeros because padding preserves validity and value.

[CarryGeometry.lean](CarryGeometry.lean) derives the two embeddings from the two integer discrepancies, proves Binet’s identity for the actual recurrence, and proves the conjugate-window inclusion for every valid prefix pair.

The four core rectangles have $-m_b\le z\le nm_a$ and the indicated conjugate windows. The sum of their areas divided by $\sqrt5$ is $2n^2+2g^3n/\sqrt5+2$. A prefix above the core cannot accept, since Binet gives $\sqrt5(d_r-nF_{k-a})\ge-g^{-2}(2gn+g)>-\sqrt5n$. For each $a$, merge output flags throughout the rectangle $nm_a-m_1\le z\le nm_a$ with the overlapping conjugate windows, of length exactly $nL_a$. Indeed the test for an output beginning with one in §3 gives $\sqrt5(d_r-nF_{k-a}+F_{k-1})\ge-g^{-3}(2gn+2g)>-\sqrt5n$, whereas such an accepted suffix would require this quantity to be at most $-\sqrt5n$.

For each $b$, merge the input flags on $0\le z\le (m_1-\delta)n$, with $\delta=1/500$ and $z'\in I_b-n/g$. The conjugate width is $L_b$. Count the following exceptions. If $k\ge9$ then $|h/g|^k<0.000174$. Binet gives $|d_r/(nF_k)-z/n|<0.0007$ and $|F_{k-1}/F_k-m_1|<0.00053$. For the first bound use $|z/n|+|z'/n|<4$ and divide by $1-|h/g|^k$; for the second use $m_1(1+g^2)|h/g|^k/(1-|h/g|^k)$. These bounds and $1/n<0.00005$ exclude $u\ge F_{k-1}$, using $v<F_k$. Thus no such suffix distinguishes the flags. For $3\le k\le8$, write $z'=-n/g+t$, $t\in I_b$. Since $z\le n/g$, we have
$$
\sqrt5(d_r-nF_{k-1})\le g^{-k}|z'-nh^{-1}|\le g^{-3}(n+2).
$$
As $v<F_k\le21$, a distinguishing suffix must have $u=F_{k-1}$. For each $v$ the line $F_kA+F_{k+1}B=nu-v$ has successive conjugates separated by $F_{k+1}-hF_k=g^k>L_b$, using coprimality of consecutive Fibonacci numbers. At most one state is lost per $v$. The total exceptions are at most $2\sum_{k=3}^8 F_k=104$. The empty suffix cannot distinguish flags. The input- and output-merger rectangles have disjoint real coordinates since $\delta n>m_1$. Each identification joins a separate pair.

Write $R$ for a bound on the absolute discrepancy between the lattice count of any of these rectangles and its area divided by $\sqrt5$. Adding four core counts and subtracting four merger counts bounds the core by
$$
2n^2+(C+D)n+106+8R,\qquad C=2g^2/\sqrt5,\quad D=\delta g^2/\sqrt5.
$$

In the exterior $z=-w<-m_b$, every accepted suffix has input zero. [Exterior.lean](Exterior.lean) proves this conclusion uniformly for $n\ge2$, proves the upper-edge exclusion for $n\ge5$, and derives the two-sided suffix strip and the required conjugate sign. In fact $\sqrt5(d_r+F_{k-b})\le g^{-2}(g(n+1)+g)<\sqrt5n$, and $u\ge1$ would give $d_r+F_{k-b}>n$. For each length there is at most one accepted word. An accepted output has positive integer $j=F_{k-b}-v$ and
$$
\sqrt5j=g^k(m_b-w)-h^k(h^{-b}+z'),\qquad j\le 0.725n g^{-k}.
$$
For each $k,b$ the number of possible words is at most $\min(F_{k-b},0.725n g^{-k})$. Use $F_t\le g^t/2$ for $t\ge2$ by induction, reserving one word for $k=2,b=1$. For positive $U,V$,
$$
\sum_{k\in\mathbb Z}\min(Ug^k,Vg^{-k})\le g^3\sqrt{UV}.
$$
Indeed choose $K$ with $g^K\le\sqrt{V/U}<g^{K+1}$. Putting $t=g^K/\sqrt{V/U}$, the two geometric sums have ratio to $\sqrt{UV}$ equal to $g^2t+g/t$, maximized at the endpoints of $[1/g,1]$ where it equals $g^3$. After summing over $b$, the number of distinct singleton exterior languages is at most $1+g^3\sqrt{0.725/2}(1+g^{-1/2})\sqrt n<1+4.6\sqrt n$.

## 2. Rectangular covers for the other exterior states

Use $y=|z'|$ and $m=m_b$. The possible suffix lengths in an exterior state with at least two accepted words have one parity, as the necessary condition in §4 of the companion manuscript requires $(h/g)^k z'<0$. That condition places at least two elements of the corresponding sequence $R=g^{-2k}y$ in $[w-m,w]$. Extend the sequence to all integers of that parity. The ratio of successive magnitudes is $q$. A pair gives $w-m\le qw$ and hence $w\le m+cm$. Write $sm$ for the largest element at most $m$. If $s>c$, the first element greater than $m$ is $sm/q>m/(1-q)$ and lies above $w$. The smaller of any qualifying pair then is at most $qsm$, so $w\le m+qsm$.

For either sign the phase is $s=y/B$ on $qB<y\le B$. Its endpoints are $B=mg^{2e}q^j$, $j\in\mathbb Z$, with $e=1$ for positive $z'$ and $e=0$ for negative $z'$. Partition each phase cycle with right endpoints $c=t_0<t_1<\cdots<t_d=1$, starting at $q$. The first bin uses height $H_0=c$ and later bins use $H_i=qt_i$. A bin covers the rectangle from $m$ to $m+mH_i$ in $w$. Use the possibly partial final cycle and $J$ completed predecessor cycles. All earlier $y$ form one coarse rectangle of height $mc$. The rectangles cover every relevant lattice point including their boundaries. The two-sided extension and a closed boundary at the jump can only increase the count. For $y=0$ there are no such exterior states.

Input flags have the same exterior language for any fixed $(z,b)$ since every accepted suffix has zero input. Enlarge their union to $0\le y\le Y_+=n+2$ on the positive side or $0\le y\le Y_-=gn+2$ on the negative side. Denote the sum of the rectangle areas across both signs and flags by $A(n)$. As the cutoff $Y$ increases, the counted area is nondecreasing. Inside a cycle we extend the truncated cover. When moving to a new cycle the earliest previously binned cycle joins the coarse rectangle, whose height dominates every bin height. Endpoints have zero area. There are at most $K=8+4((J+1)(d+1)+1)$ rectangles including the core and mergers. All sides are at most $5n$. Thus the estimates above give
$$
s(n)\le2n^2+(C+D)n+A(n)/\sqrt5 + KR+107+4.6\sqrt n. \tag{1}
$$

## 3. A discrepancy certificate up to two million

For a rectangle with embedding side lengths at most $5n$, the $B$ projection has length at most $10n/\sqrt5$. In integer coordinates its upper and lower affine endpoints have slopes $-g$ or $-h$, with at most two pieces per endpoint. The half-open slice $[L,U)$ has count $\lceil U\rceil-\lceil L\rceil$. Rounding amounts to centered fractional-part sums with the slopes or their reflections, since $\lceil x\rceil-x=\{-x\}$. Partition the consecutive integer arguments into endpoint pieces, attributing a shared argument to just one piece.

Put $\alpha=g-1$ and $S_t=\sum_{i=1}^t(\{i\alpha\}-1/2)$ with $S_0=0$. The integer program [rotation.cpp](rotation.cpp) verifies $|S_t|\le2$ for every $1\le t\le10{,}000{,}012$. It brackets $\alpha$ between $P/D_0$ and $(P+1)/D_0$, where $D_0=10^{17}$ and $P=61803398874989484$, checks the bracket by squaring, and checks that both endpoints give the same floor for every $i$. The rational bounds on the sums then give the asserted inequalities. Every product fits signed 128-bit arithmetic.

For $N$ consecutive terms with any initial phase, the centered sum lies in $[-4.5,4.5]$ in this range. It is affine between discontinuities of the shift and takes its extrema among the one-sided limits there. At the discontinuity of term $j$ (numbered $0\le j<N$), its right-hand value is $-1/2+S_{N-1-j}-S_j$ and its left-hand value is larger by one. Reflection of the slope also follows by reversing the order. There are at most four such endpoint sums, contributing at most 18 together. Using either convention on each rectangle edge changes the count by at most four since each edge has irrational slope and contains at most one lattice point.

The real slice length as a function of $B$, extended by zero, has successive slopes $0,\sqrt5,0,-\sqrt5,0$ (zero-length pieces are permitted). It is the length of the intersection of two translating intervals of fixed lengths and relative speed $g-h$. Its integral is the area divided by $\sqrt5$. The unit-interval trapezoidal rule on a hinge at a fractional location $t$ errs by at most $|\Delta\mathrm{slope}|t(1-t)/2$. Summing over hinges costs at most $4\sqrt5/8<2$. With the boundary allowance above this gives $R=24$ whenever the projection contains no more than $10{,}000{,}012$ integers, in particular for $n\le2{,}000{,}000$.

Use four equal subdivisions of $[c,1]$ and $J=1$, giving $K=52$. The script [middle.py](middle.py) computes all rectangle areas exactly in $\mathbb Q(\sqrt5)$. Starting with $l=20001$, set $u=\min(2000000,l+\lfloor l/500\rfloor)$. In each of 2,299 contiguous blocks, the program checks
$$
(g^2-C-D)l>A(u)/\sqrt5+52\cdot24+120+4.6(\lfloor\sqrt u\rfloor+1),
$$
then advances to $l=u+1$. Monotonicity of $A$ and (1) prove the claimed inequality on every block.

## 4. The infinite tail

For $n\ge2{,}000{,}000$, use bin endpoints $c,0.30,0.48,0.65,0.82,1$ and $J=2$, giving $K=84$. Write $t_{-1}=q$ and
$$
P_0=\frac{\sum_i(t_i-t_{i-1})H_i}{1-q}.
$$
This is the mean height, before multiplication by $m$, on a full cycle and therefore on all the full cycles below a cycle endpoint. For an arbitrary terminal phase, the cumulative mean is at most
$$
P_1=\max\{P_0,(qP_0+c(c-q))/c\}.
$$
On each bin the mean moves monotonically toward its height. After the first bin the successive heights increase, so the mean can change from decreasing to increasing at most once there. The maximum is attained at $q,c$ or $1$, giving precisely the two values displayed. The coarse prefix has length at most $q^2Y$: the partial-cycle endpoint satisfies $Y\ge qB$ and the coarse prefix ends at $q^3B$. Replacing that prefix by the coarse height increases the mean by at most $(c-\min_i H_i)q^2$. Hence with $M=P_1+(c-\min_i H_i)q^2$ we have
$$
A(n)\le gM((1+g)n+4)=g^3Mn+4gM.
$$

For these larger rectangles use $R(n)=24(\log_g(5n+2)+4)+150$. For completeness, take a Fibonacci-denominator block of length $Q$ and its coprime convergent $p/Q$ to $\alpha$ with error at most $1/Q^2$. The phases on such a block lie within $1/Q$ of the points of a translated uniform grid. The count error in any circle interval is at most six, by expanding or contracting the interval by $1/Q$ at each end. Integration yields the same bound six on the centered fractional-part sum. Split an arbitrary run of at most $5n+2$ integer arguments into blocks with the distinct Fibonacci lengths of its Zeckendorf expansion. There are at most $\log_g(5n+2)+4$ blocks since $F_k\ge g^{k-2}$ for $k\ge2$. Summing across four endpoint pieces and adding the previous edge and trapezoid allowances proves the bound. Its ratio to $n$ decreases throughout the stated range by differentiation. At $n=2{,}000{,}000$ we have $\log_g(5n+2)<34$ (equivalently $g^{34}>10{,}000{,}002$), so $R(n)\le1200n/2{,}000{,}000$.

Exact field comparisons at the end of [middle.py](middle.py) give
$$
C+g^3M/\sqrt5<2.5555,\qquad
2.5555+D+(84\cdot1200+122)/2{,}000{,}000+4.6/1414<g^2 .
$$
Here $4gM/\sqrt5<2$ follows already from $M\le2c<0.35$, and $\sqrt{2000000}>1414$. Substituting in (1) proves the desired inequality on the infinite tail.

## 5. Small multipliers and reproduction

For $1\le n\le150$ perform exact DFA minimization with the safe discrepancy cutoff of Moradi, Rampersad and Shallit. For $151\le n\le20000$, the [finite counting argument](FINITE.md) computes a certified upper bound through core and merger lattice slices and the explicit set of exterior suffix profiles. The harness also cross-checks the upper bound against the exact minimum for $4\le n\le150$. Together with §§3–4 this exhausts all positive integers.

From this directory run the following three commands. Keep C++ assertions enabled.

```sh
python3 verify.py 20000
c++ -std=c++17 -O3 rotation.cpp -o /tmp/zeck-rotation && /tmp/zeck-rotation
python3 middle.py
```


For a separate Lean check of individual small multipliers, [SmallAutomata.lean](SmallAutomata.lean) proves that a finite quotient table satisfying local transition and acceptance certificates recognizes the multiplication language for words of every length. This checker uses an invariant two-sided escape bound with a direct Fibonacci induction. Its [generator](generate_small.py) emits Lean terms whose transition, acceptance and state-count obligations are all checked by the kernel. [Finite2.lean](Finite2.lean) gives the ten-state case. The generated proofs have been locally kernel-checked for every $2\le n\le11$. The ten-state certificate also type-checked directly as a specialization of the official recognizer statement. The existing upstream reduction handles $n=1$.

From the repository root, the following reproduces the geometric proofs and the first four generated certificates in a temporary directory. Supply positive multiplier arguments after the script name to select additional cases. Kernel checking large generated tables requires more time and memory.

```sh
lake env bash Research/zeckendorf-state-count/verify_lean.sh 2 3 4 5
```
