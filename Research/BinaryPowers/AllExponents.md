# An effective test at every exponent for a fixed base

The test verified every base from 1 through 100,000,000 for every exponent $k>1$. There were 27 powers of two and 99,999,973 other bases. For the latter it computed 4,727,351,014 exact integer powers. The largest exponent needing a direct test was 76. The conclusion for all larger exponents follows from a rational certificate for each base and Matveev’s theorem. The first 10,000,000 bases were independently repeated with rational, outward-rounded logarithm bounds using integer arithmetic. [Complete implementation](all_exponents.cpp) · [Results for all 100 batches](all-exponents-hundred-million.txt) · [Independent integer result](all-exponents-ten-million-integer.txt)

## Uniform initial cutoff

The argument works as written for $n\le10^8$. The case $n=2^t$ is excluded directly because $a(n^k)=2^{tk+1}$. Otherwise let $m=\lfloor k\log_2 n\rfloor$. For a word in the exponent-$k$ language, its leading $k$ bits imply
$$0<n^k2^{-m}-1<2^{1-k}.$$
Use the two-variable rational case of Matveev’s bound with heights $\log n$, $\log 2$, and $B=27k\ge\max(k,m)$. After dividing by $\log 2$ the resulting inequality is
$$k-1 < 1.4\cdot30^5\cdot 2^{4.5}\log(n)(1+\log(27k)) < 1.6\cdot10^{10}(1+\log(27k)).$$
The right-hand side is smaller than $k-1$ at $K=10^{13}$, and $(1+\log(27k))/(k-1)$ decreases for $k\ge K$. Thus a counterexample would have $k<K$. [Matveev](https://www.mathnet.ru/eng/im314) · [Explicit formulation, theorem 2.1](https://doi.org/10.1016/j.jnt.2020.05.005)

## A short certificate for each base

Put $\alpha=\log_2 n$. The program encloses $\alpha$ between $A/2^{192}$ and $B/2^{192}$ by computing the logarithm using MPFR’s directed rounding. Continued fractions of the lower endpoint propose coprime integers $p,q$ with $q>K$. The code verifies $\gcd(p,q)=1$ and checks against **both** endpoints by exact integer arithmetic that $|q\alpha-p|\le1/(2K)$. For $1\le k\le K$ and any integer $m$, the integer $kp-mq$ is nonzero because $q>k$ and $p,q$ are coprime. Therefore
$$
|k\alpha-m|\ge\frac{1-k|q\alpha-p|}{q}\ge\frac1{2q}.
$$
The leading bits would instead give $0<k\alpha-m<2^{1-k}/\log 2<2^{2-k}$. These inequalities are incompatible for $k\ge \operatorname{bitlength}(q)+3$. All smaller exponents are checked directly. The binary test iteratively removes either one trailing one or $k$ trailing zeros until it reaches the required initial word $2^{k-1}$ or rejects.

This is independent of any cutoff on $n^k$, and tests all the small exponents directly, including those already covered by modular proofs. The finite enumerator and the application of Matveev’s theorem are outside the Lean kernel. [Checked equivalence with the registered definition](Encoding.lean)

## Reproduction

Run with assertions enabled. The C++20 code requires GMP and MPFR.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -Werror all_exponents.cpp -o all_exponents -lmpfr -lgmpxx -lgmp
./all_exponents 1 100000000
```


## Independent integer logarithms

For $1\le c/d\le2$, put $z=(c-d)/(c+d)$ and use $\log(c/d)=2\sum_{i\ge0}z^{2i+1}/(2i+1)$. The integer version uses the first 80 terms at scale $2^{192}$, directed integer division at each operation, and one extra upper unit because the remaining tail is bounded by $9\cdot3^{-161}/4<2^{-192}$. Applying this to the normalized mantissa and to $\log 2$ encloses $\log_2 n$. The ten-million-base results, including every aggregate and the largest certificate denominator, agree with those from the separate MPFR logarithm implementation. An assertion checks both endpoints of the individual continued-fraction certificate in either method. The main test uses the same exact power and binary-language routines. [Integer enclosure implementation](IntegerLog.hpp)

```sh
g++ -O3 -std=c++20 -Wall -Wextra -Werror -DINTEGER_LOG_ONLY all_exponents.cpp -o all_exponents_integer -lgmpxx -lgmp
./all_exponents_integer 1 10000000
```
