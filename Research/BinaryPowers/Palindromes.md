# Palindromic bases, without a size bound

For every positive binary palindrome $x$, every $j\ge0$, and every $2\le k\le100{,}000{,}001$, the registered A163511 conclusion holds at $2^jx$. This combines a Lean theorem and a finite integer interval certificate. It imposes no bound on the binary length of $x$. [Kernel-checked matching outer gaps](FreeEdges.lean) · [C++ verifier](palindrome_scan.cpp) · [Refined interval census](palindromes-hundred-million-refined.txt)

The case $x=1$ and all even exponents are already covered. For odd $k\ge5$, a palindrome beginning with 10 has equal outer set-bit gaps of length at least two and is covered for every exponent. Cubes are known for all bases. It remains to check palindromes beginning and ending with at least two ones at odd $k\ge5$.

Let $L$ be the bitlength of $x$ and let $t=v_2(x+1)\ge2$ count its trailing ones. By symmetry it also begins with $t$ ones. If $t\ge\lceil\log_2(4k)\rceil$, then
$$x^k/2^{kL}\ \ge\ (1-2^{-t})^k\ \ge\ 1-k2^{-t}\ \ge\ 3/4.$$
The ratio is strictly less than one. In this range the two highest bits are both one, whereas a language word begins with one followed by at least $k-1$ zeros. This bounds the number of $t$ values for each exponent.

For smaller $t$, a language word $x^k$ must satisfy
$$x^k\equiv 2^t-1\pmod {2^{t+k-1}}.$$
This follows from the trailing-run formula and $v_2(x^k+1)=v_2(x+1)$ at odd exponents. Choose $r\le t+k-1$ with $r>t$. Since $k$ is odd, powering by $k$ permutes the odd classes modulo $2^r$. The unique candidate residue $u$ can be computed by exponentiating $2^t-1$ by the inverse of $k$ modulo $2^{r-2}$. Every odd unit modulo $2^r$ has exponent dividing $2^{r-2}$ when $r\ge3$. The program checks the resulting congruence independently. [Trailing-run lemma](Mersenne.lean)

If $L<r$, the only possible base is $x=u$. Its binary expansion must be palindromic. If $L\ge r$, the first $r$ bits equal the reversal $z$ of the $r$ low bits of $u$, treating those low bits as a word of exactly length $r$. Hence
$$ z\,2^{L-r}\le x<(z+1)\,2^{L-r}. $$
The possible powers after scaling out $2^{k(L-r)}$ belong to $[z^k,(z+1)^k)$. For a language word this interval must meet one of the windows $[2^a,2^a(1+2^{1-k}))$ for integer $a$. The test rejects a class only when the entire interval misses every such window.

## Kernel proofs for fourteen prime exponents

The fifth-power case is separately proved against the exact registered prime walk using the actual Mathlib binary digit list. The proof first shows that reversing any low block of a palindrome gives its high block of the same length. For palindromes ending in 01 it applies the equal-gap theorem. For those ending in 11 the binary-language suffix condition leaves fifteen possible residues modulo 256. The Lean kernel checks every residue interval for bases of length at least eight, and directly checks the shorter palindromic candidates. The theorem also proves the fifth-power result for every dyadic multiple of a palindrome. [Complete Lean proof](Palindrome.lean)

A second Lean certificate proves the same unbounded palindrome statement at the five prime exponents 13, 17, 31, 61 and 83. It enumerates the compatible nine-bit residues, checks the full numerical power intervals in the kernel, and covers every length using the same reversal lemma. The ten-bit and eleven-bit certificates add 71, 89, 101, 103, 107, 109, 137 and 139. Including exponent five, these fourteen prime exponents all lie outside the earlier nineteen globally certified cases. [Nine-bit Lean proof](MorePalindromes.lean) · [Ten-bit Lean proof](Palindromes10.lean) · [Eleven-bit Lean proof](Palindromes11.lean)

## Exact verification

The C++20 verifier uses $r=\min(t+k-1,48)$. It bounds the powers by repeated squaring with directed integer rounding to 60 leading mantissa bits, retaining the full exponent. It widens the language window when $k-1>30$. Both changes enlarge the candidate sets, so an empty result is conclusive. It prints any overlap for separate checking. The unsigned 64-bit wraparound in the modular exponentiation preserves all the required low bits. Mantissa products use 128-bit unsigned integers, and the stated range fits each shift and exponent.

For the 49,999,999 odd exponents from 5 through 100,000,001, the 1,282,891,161 tested pairs $(k,t)$ leave 364 initial candidate intervals. Every one is excluded by repeating the test with a 132-bit suffix, 160-bit outward-rounded mantissas, and a 95-bit leading window. This also rechecks the possible short palindromic base at each refined residue. The independent Python program using complete integers and full suffixes verifies every odd exponent through 1,001. A second Python implementation with 45-bit suffixes and a wider window independently checks every odd exponent through 100,001. [Refinement script](refine_palindromes.py) · [Initial batch](palindromes-ten-million.txt) · [Second batch](palindromes-100m-a.txt) · [Third batch](palindromes-100m-b.txt) · [Fourth batch](palindromes-100m-c.txt) · [Fifth batch](palindromes-100m-d.txt)

These finite interval enumerations are outside the Lean kernel. [Full-integer verifier](palindrome_check.py) · [Full-integer output](palindromes-1001.txt) · [Python bounded verifier](palindrome_fast.py) · [Independent output](palindromes-100001.txt)

```sh
g++ -O3 -std=c++20 -Wall -Wextra -Werror palindrome_scan.cpp -o palindrome_scan
./palindrome_scan 5 10000001 > palindromes-ten-million.txt
./palindrome_scan 10000003 32500001 > palindromes-100m-a.txt
./palindrome_scan 32500003 55000001 > palindromes-100m-b.txt
./palindrome_scan 55000003 77500001 > palindromes-100m-c.txt
./palindrome_scan 77500003 100000001 > palindromes-100m-d.txt
python3 refine_palindromes.py palindromes-ten-million.txt palindromes-100m-{a,b,c,d}.txt
python3 palindrome_check.py 5 1001
python3 palindrome_fast.py 5 100001
```
