# A counterexample to Corneth’s prime-parent conjecture for σ/φ records

Let P be the product of all primes through 77,153 inclusive (the 7,580th prime). The following 33,491-digit integer N is a strict record of F(n) = σ(n)/φ(n), and none of its 7,580 prime quotients is a record. This disproves David A. Corneth’s conjecture recorded in OEIS A018894.

Specify N by its prime exponents:

| Prime p | Exponent of p in N |
|---|---:|
| 2 | 17 |
| 3 | 10 |
| 5 | 7 |
| 7 | 6 |
| 11 through 19 | 4 |
| 23 through 47 | 3 |
| 53 through 277 | 2 |
| 281 through 77,153 | 1 |
| Above 77,153 | 0 |

All range endpoints are inclusive and only primes occur in the table. The SHA-256 digest of the decimal expansion without a final newline is `ac00036f15444744e8fbe4e46e5365c41f78e6cccf9315b5d8a0cf9cd554e9db`.

## Why N is a strict record

For a prime p and a ≥ 1, F(p^a) = (p/(p−1))²(1−p^(−a−1)). Its first multiplicative increment is F(p)=(p+1)/(p−1). For a ≥ 2 the increment from a−1 to a is 1+1/[p(1+p+⋯+p^(a−1))]. Both kinds of increment decrease strictly with the prime. Replacing a prime power by the same power of a missing smaller prime, or exchanging inverted exponents between two present primes, decreases the integer and increases F. Thus every strict record has consecutive prime support and nonincreasing exponents.

Let Q = 77,479, the first prime whose primorial exceeds N. Every record m ≤ N omits Q. Fix p < Q and let d be least with p^d > Q. If p has exponent e ≥ 2d in m, removing d copies retains a fraction greater than 1−1/Q of its local factor by the displayed prime-power formula. Adjoining Q then increases F while decreasing the integer. Therefore e ≤ 2d−1.

In addition, no record m ≤ N can contain squares of two distinct primes r,s ≥ √Q. Removing one copy of each loses factors strictly below 1+1/Q, while F(Q) = (Q+1)/(Q−1) > (1+1/Q)². Replacing rs by Q strictly reduces m. Since the exponents are nonincreasing, every prime after the first prime ≥ √Q must consequently have exponent at most 1. Here the first such prime is 281, the 60th prime.

The independent checker enumerates the first 60 exponents subject to these bounds. For each exact support it keeps prefixes undominated in the two coordinates integer and ratio, using exact rational comparisons throughout. This loses no possible prefix of a global record: any smaller prefix with at least its ratio would still dominate after multiplication by the same coprime suffix. The domination argument allows unrestricted integer competitors, so the competitor’s own exponent ordering after extension is immaterial. Prefixes of support less than 60 are checked directly. Exactly 3,032 prefixes remain at support 60. For each prefix, every possible continuation simply appends successive distinct primes. The greatest continuation strictly below N has the greatest ratio for that prefix. Exact rational arithmetic shows **every such ratio is strictly below F(N)**. Checking these possible global records suffices because the smallest maximizer through any bound is a strict record. The case m=1 also satisfies F(1)=1<F(N).

## Why every prime parent fails

Except at the last prime of each constant-exponent block, deleting p creates an inverted exponent pair, possibly a gap in the prime support. Swapping the smaller exponent onto the larger prime decreases the integer and increases F. This disposes of 7,572 divisors.

For each of the eight remaining primes, start from its quotient N/p and multiply it by the numerator factors below, then divide by the denominator factors. The resulting integer is strictly smaller than N/p and has a strictly greater or equal ratio. Multiplicativity reduces each comparison to the displayed prime-power formula; the accompanying small witness checker performs these comparisons as exact fractions.

| Deleted p | Numerator factors | Denominator factors |
|---:|---|---|
| 2 | 2^3 3 11 | 277 |
| 3 | 2 3^2 | 19 |
| 5 | 3 5 | 19 |
| 7 | 3 7 11 | 277 |
| 19 | 2^2 3 19 | 277 |
| 47 | 2 3 11 47 | 19 277 |
| 277 | 3 277 | 19 47 |
| 77,153 | 3 77153 | 19 47 277 |

## Reproduction

Run `python independent.py` to check strict recordhood directly by the 3,032-prefix argument, then `python parents.py` to check the eight witnesses. Both use only the Python standard library. A separate exhaustive computation, `python enumerate.py`, reproduces N as the 260,660th strict record including 1 and independently checks all possible prime parents. An exact scan through 10^50000 found precisely one failing record among 379,861. The two direct checker commands are sufficient to verify the counterexample.

Corneth stated the conjecture in 2020. The prior LeftToSolve computation by samyycX verified 38,706 records through 10^5000 and gave the initial-support, finite-exponent, and Pareto principles used here. The two-large-squares bound enables the short record certificate above. The disproof is computational with accompanying independently checkable code. A registry root Lean certificate is still in preparation.

[Registered statement](https://github.com/lefttosolve2/open-math-agents/pull/59938) · [OEIS A018894](https://oeis.org/A018894)

## Lean formalization

The accompanying `ParentArithmetic.lean` verifies the cost and σ/φ comparison for all eight rows in Lean, including all local prime powers and coprimality tests. The theorem `CornethCounterexample.eliminates` lifts each comparison to an arbitrary positive complementary factor coprime to the old and new local products. The complete computational disproof and both Python verifiers are linked on the [canonical LeftToSolve submission](https://github.com/lefttosolve2/open-math-agents/pull/59938#issuecomment-7278621095).

The theorem `CornethCounterexample.no_boundary_parent` specializes the witness checks to the literal 33,491-digit N and proves that each of the eight exceptional quotients fails the registered `IsRecord` predicate. The kernel verifies the exact numerical division, cofactor and gcd identities for N; the axiom audit reports only propext, Classical.choice and Quot.sound. Strict recordhood of N and the general prime-exchange argument remain to be formalized for the registry root.
