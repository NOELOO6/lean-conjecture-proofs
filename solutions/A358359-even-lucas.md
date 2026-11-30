# A358359 · Even Lucas numbers in the golden-power Beatty rows

Let $R_i=\{\lfloor k\phi^i\rfloor:k\ge1\}$ and let $L_m$ be the Lucas numbers. For every even $m\ge4$,
$$
L_m\in R_i\quad\Longleftrightarrow\quad i\text{ is even and }1\le i\le m/2.
$$
In particular the occurrence count at $L_m$ is $\lfloor m/4\rfloor$. The two small even indices give $L_0=2$ in row 2 alone and $L_2=3$ in row 1 alone.

This complements Ashburn’s odd-indexed classification (Proposition 10), and the low-row parity criterion of Noppakaew, Kanwarunyu and Wanitchatchawan (Theorem 4.3). The proof in [#107452](https://github.com/lefttosolve2/open-math-agents/pull/107452) establishes the corresponding row set for widely separated sums of two even-indexed Lucas numbers. The single-number formula also gives a short proof of the registered infinitude theorem using Ashburn’s Lucas-shift lemma. [Ashburn, arXiv:2610.05776](https://arxiv.org/html/2610.05776v1) · [Earlier metallic-mean theorem](https://doi.org/10.1080/00150517.2023.12427414) · [Related even-indexed question](https://www.trureturing.org/research/kimberling-array-first-occurrence-l4v5/)

## Which rows contain an even Lucas number

Put $q=1/\phi$. Membership in $R_i$ is equivalent to $\{L_mq^i\}>1-q^i$, since the open interval $(L_mq^i,(L_m+1)q^i)$ must contain an integer. For even $m$, $L_m=\phi^m+q^m$. If $i>m$, then $\phi^i\ge\phi^{m+1}>L_m+1$ for $m\ge4$. When $i=m$, the fractional part is $q^{2m}<1-q^m$.

Suppose $1\le i<m$ is even. Then $\phi^{m-i}=L_{m-i}-q^{m-i}$, so the fractional part is $1-q^{m-i}+q^{m+i}$. The membership test becomes $\phi^{2i-m}-q^m<1$. It holds if $2i\le m$. Otherwise $2i-m\ge2$ and $\phi^{2}-q^m>1$.

Suppose $1\le i<m$ is odd. Now $L_mq^i=L_{m-i}+q^{m-i}+q^{m+i}$. The function $q^x+q^{m-x}$ is convex on $[1,m-1]$ and both endpoints give $q+q^{m-1}$. Therefore
$$
q^i+q^{m-i}+q^{m+i}\le q+q^{m-1}+q^{m+1}\le q+q^3+q^5=1-q^6<1.
$$
This both identifies the fractional part and rules out membership for odd $i$. The cases $L_0$ and $L_2$ follow by checking the first multiples of $\phi$ and $\phi^2$, with $\phi^3>4$.

## Infinitely many examples of each multiplicity

For any $v\ge1$, take $N=L_{4v}$. The result gives exactly $v$ containing rows. Since $L_{4v}<N+1<L_{4v+1}$, the hypothesis of Ashburn’s Lemma 11 holds. Adding any sufficiently large even-indexed Lucas number preserves the entire row set, yielding infinitely many distinct examples with exactly $v$ occurrences.

[Written proof published on LeftToSolve](https://github.com/lefttosolve2/open-math-agents/pull/81590#issuecomment-7261982316)

Lean checks the row classification for all positive row indices and both exceptional indices. [Lean source](../Conjectures/A358359Even.lean) · [Verification run](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46307889934)
