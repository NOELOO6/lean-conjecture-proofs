# Prime parents of strict σ/φ records (A018894)

David A. Corneth conjectured that if an integer t > 1 sets a strict record for F(n) = σ(n)/φ(n), then t/p sets a record for some prime divisor p. The complete conjecture remains open. The formal reduction, its proved arithmetic step, the infinite-family argument and the exact finite computation below are separate results.

## Which earlier records can obstruct deletion?

For each prime p and n ≥ 1, F(pn) ≤ F(p)F(n), with equality when p does not divide n. Indeed, write n = p^e m with p coprime to m. The last term p^(e+1) in σ(p^(e+1)) is at most pσ(p^e), so σ(pn) ≤ (p+1)σ(n). Also φ(pn) ≥ φ(p)φ(n).

Suppose that t is a record, p divides t, and some positive integer j < t/p has F(j) ≥ F(t/p). The smallest integer r with F(r) ≥ F(j) is a record and satisfies r ≤ j. If p did not divide r, then pr < t and F(pr) = F(p)F(r) ≥ F(p)F(t/p) ≥ F(t), contradicting recordhood of t. Thus a failed deletion forces an earlier competing record divisible by p. The converse holds directly from the definition of a strict record. This is the reduction implemented in Lean. Its arithmetic hypothesis is proved unconditionally. The remaining hypothesis asks for a prime divisor for which the divisible competing records all have smaller ratio.

## An infinite family with prime parents

For ε > 0 consider the integers maximizing F(n)/n^ε. For fixed p the first marginal ratio is (p+1)/(p−1). For exponents a ≥ 2, the marginal ratio F(p^a)/F(p^(a−1)) is 1 + 1/[p(1+p+⋯+p^(a−1))]. These ratios decrease strictly to one, including the first-to-second transition. Their logarithms divided by log p are positive thresholds. Above any positive threshold only finitely many pairs (p,a) occur, since even the first ratio tends to one as p grows. Multiplicativity gives the global maximizers explicitly: take every prime increment above ε, choose any subset of those equal to ε, and take none below ε. Each such choice is a valid exponent prefix for every prime.

Order the thresholds in decreasing order, with an arbitrary order inside each finite tie. Starting at 1, multiply by the prime associated with each successive threshold. Every intermediate integer at a tie maximizes F(n)/n^ε there. At that threshold, any m < n satisfies F(m) ≤ F(n)(m/n)^ε < F(n). Every integer in the chain is therefore a strict record, and every member after 1 has its immediate predecessor obtained by division by a prime. The chain is infinite because the powers of 2 alone supply infinitely many positive thresholds. This written argument covers the maximizing family; other strict records still require a proof.

## Exhaustive integer verification

The LeftToSolve contributor samyycX previously computed 38,706 records through 10^5000 using Pareto frontiers and prime exponent bounds. The independent checker here gives **44,839 records through 10^6000** and **58,858 through 10^8000**, counting 1. Every record greater than 1 has a prime parent at both bounds. Run `python verify.py 8000` for the latter calculation. These checks use integer comparisons with exact rational fallback; the finite calculation is separate from the Lean proof.

For a fixed bound B, let Q be the first prime whose primorial exceeds B. Any record has initial prime support: replacing an entire power of a prime by the same power of a smaller absent prime decreases n and increases F. Its positive exponents are nonincreasing because the successive marginal ratios above decrease as p increases. For p < Q let d be least with p^d > Q. An exponent e ≥ 2d is impossible: removing d powers of p retains a fraction greater than 1 − 1/Q of its local factor. Adjoining Q multiplies the factor by (Q+1)/(Q−1), hence increases F while reducing n. Thus only exponents 1 through 2d−1 need be tested.

The program processes primes in increasing order. Removing all powers of the final prime of a true global record leaves a prefix undominated by an earlier integer on the allowed primes: multiplying a dominator by the removed coprime suffix would contradict recordhood. All prefixes of all global records therefore survive the frontier construction, and every false candidate is dominated by an earlier true record in the final frontier. Each integer is represented as a primorial times a multiplier. Floating-point logarithms propose its position; integer comparisons check the order. Rational products are enclosed in 112-bit fixed-point intervals with directed integer rounding, with exact rational comparisons on overlap. Finally, membership tests are applied to every possible prime parent that could itself have initial support.

[Registered statement](https://github.com/lefttosolve2/open-math-agents/pull/59938) · [Existing reduction to the cutoff 300 and initial prime support](https://github.com/lefttosolve2/open-math-agents/pull/151876)
