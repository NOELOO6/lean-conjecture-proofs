# Where each Lucas–Wythoff row joins the Wythoff array

In section 2 of his 2020 paper, Clark Kimberling asks where a row of either Lucas–Wythoff array first agrees with an ordinary Wythoff row. Let $N$ be the paper’s row number, starting at one. Let $T=\sqrt5\,\{N\varphi\}$, where braces denote fractional part and $\varphi=(1+\sqrt5)/2$. The columns below also start at one. [Kimberling’s question, §2](https://cs.uwaterloo.ca/journals/JIS/VOL23/Kimberling/kimber12.pdf)

| First column of the pair | Second Lucas–Wythoff array | First Lucas–Wythoff array |
| --- | --- | --- |
| Start of a permanent common tail | 3 if $T>1$, otherwise 5 | 4 if $T>1$, otherwise 6 |
| First consecutive pair found anywhere in an ordinary Wythoff row | Same as the start of the permanent tail | 1 if $N=1$. For $N>1$, 2 if $T<\varphi$, otherwise 4 |
| First cold pair of Wythoff’s game | Same as the start of the permanent tail | 1 if $N=1$. For $N>1$, 2 if $T<1$, otherwise 4 |

The distinction matters in row 4 of the first array. It begins $12,13,21,33,54,\ldots$. The pair $(13,21)$ already occurs in the ordinary Fibonacci row, whose next entry is 34. The permanent common tail begins at $(33,54)$, in column 4. In row 2 of the second array, the first four entries are $5,10,15,25$, and the permanent common tail begins at $(40,65)$ in column 5.

## Derivation

For a pair $(x,y)$ written in reading order, put $d=y-\varphi x$. The pair occurs consecutively in an ordinary Wythoff row exactly when $\varphi-2<d<\varphi-1$. The upper boundary is impossible for positive integer $x$, by irrationality. The row normalization and width-one interval proof appear in the Wythoff multiplication result. For the classical game pair $(\lfloor m\varphi\rfloor,\lfloor m\varphi\rfloor+m)$ the criterion is $0\le d<\varphi-1$, obtained by setting $m=y-x$. [Wythoff row normalization](A357097.md)

Write $a=\lfloor N\varphi\rfloor$. Kimberling’s Theorem 5 gives the first pair in the second array as $(a+2(N-1),3a+(N-1))$. Its discrepancy $u$ satisfies

$$u=2\varphi-1-(3-\varphi)\{N\varphi\},\qquad u-\varphi=(\varphi-1)(1-T).$$

Advancing by one column multiplies $d$ by $1-\varphi$. The first discrepancy exceeds $\varphi-1$, and the second falls below $\varphi-2$. The third is $(2-\varphi)u>0$. It lies inside the interval precisely when $u<\varphi$, or $T>1$. If it misses above the interval, the fourth misses below. The fifth has positive discrepancy less than $\varphi-1$ in every row. Once a pair joins an ordinary row, the Fibonacci recurrence fixes the whole remaining tail.

The first array inserts an extra entry $x+1$ after its first entry $x$. Its first two pairs are $(x,x+1)$ and $(x+1,y)$, where $(x,y)$ was the second array’s first pair. The former belongs to an ordinary row only when $N=1$. The latter has discrepancy $u-\varphi$, so it is an ordinary adjacent pair exactly when $T<\varphi$ and a cold pair exactly when $T<1$. The pair beginning in column 3 always misses. After it the unmodified recurrence gives the permanent column in the table. [Lean proof of all cases](../Conjectures/KimberlingWythoffTails.lean)

The two concluding conjectures in section 6 concern different questions about summand counts. [Cumulative Fibonacci and Lucas counts](A214979.md) · [Exact mixed-basis limiting ratio](A214981.md)
