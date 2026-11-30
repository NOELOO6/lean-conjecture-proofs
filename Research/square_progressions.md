# Four further endpoint and gap equalities for sums of two squares

Hugo Pfoertner's A398603 asks for the least possible endpoint of an arithmetic progression of $n$ sums of two squares, allowing zero coordinates. A093365 requires both coordinates to be positive. The conjecture predicts equal endpoints from length 13, and A398604 predicts equal gaps from length 12. The published A398603 sequence lists endpoints through length 33. [A398603](https://oeis.org/A398603) · [A093365](https://oeis.org/A093365) · [A398604](https://oeis.org/A398604) · [A093366](https://oeis.org/A093366)

For these four lengths an exhaustive search excludes any minimizing progression containing a term with only an axial representation, up to and including the positive-square endpoint. Taking the published A093365 values as given, the two endpoint sequences agree. Every progression attaining that endpoint has positive-square representations throughout, so the sets of attaining differences also agree.

| Length | Endpoint from A093365 | Common gap from A093366 | Eligible square centers examined |
|---:|---:|---:|---:|
| 34 | 852,688,273 | 12,517,428 | 2,249 |
| 35 | 1,138,267,241 | 25,034,856 | 2,583 |
| 36 | 3,106,000,349 | 25,438,644 | 4,166 |
| 37 | 3,131,438,993 | 25,438,644 | 4,182 |

At length 38 the search excludes such progressions through $10^{10}$, covering 6,858 eligible square centers. Combined with the published positive-square lower bound, this gives $A398603(38)>10^{10}$.

## Why the search is exhaustive

Write $a,a+d,\ldots,a+(n-1)d$ for a progression attaining the minimum endpoint. If every term were even, division by two would give a smaller valid progression since $(x^2+y^2)/2=((x+y)/2)^2+((x-y)/2)^2$ when $x,y$ have the same parity. If a prime $p\equiv3\bmod4$ divided every term, its valuation in each positive term would be even. Division by $p^2$ would again give a smaller progression. Zero cannot occur for these lengths since $d$ and $3d$ cannot both be sums of two squares.

A sum of two squares cannot be 3 modulo 4. The presence of an odd term therefore forces $4\mid d$ at length at least four. If $2p\le n$ for a prime $p\equiv3\bmod4$, then $p\mid d$. Otherwise two multiples of $p$ occur exactly $p$ positions apart, and their difference $pd$ prevents both from being divisible by $p^2$. Thus $d$ is divisible by $D=4\prod_{2p\le n,\,p\equiv3\bmod4}p$, which is 924 for lengths 34–37 and 17,556 for length 38.

A term distinguished by the two definitions has the form $t^2$. If $p\equiv1\bmod4$ divides $t$, write $p=u^2+v^2$. Then $p^2=(u^2-v^2)^2+(2uv)^2$ has two positive coordinates, and scaling gives a positive representation of $t^2$. Also $\gcd(t,D)=1$ by the minimality argument. These conditions give the finite list of centers in the table.

All terms through a center belong to its class modulo $D$, contained in 1 modulo 4. In each such class the sieve discards exactly those values with odd valuation at some prime $p\equiv3\bmod4$ up to $\sqrt B$, for endpoint bound $B$. A larger odd-valuation prime of that type would force a second one because the number is 1 modulo 4. Their product would exceed $B$ if both exceeded $\sqrt B$. The two-square theorem now identifies all surviving values. The search tests every positive step divisible by $D$ which can fit $n$ terms, and extends in both directions from each square.

## Reproduction

Build and run the search for any row using the length and inclusive endpoint as arguments. The last two commands check a known positive control and the length-38 bound. [C++ source](square_progressions.cpp)

~~~sh
c++ -O3 -std=c++20 square_progressions.cpp -o square_progressions
./square_progressions 34 852688273
./square_progressions 12 1444
./square_progressions 38 10000000000
~~~

The control returns the progression from 37 to 961 in steps of 84, with exceptional square 121. The infinite conjectures remain open.
