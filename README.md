# Lean conjecture proofs

[LeftToSolve proof index](LEFTTOSOLVE.md) · [Independent wild-number project](https://github.com/NOELOO6/wild-number)

## OEIS A038348 · Terms in the derivatives of the gamma function

David Ulgenes counted four distinct products in the fourth derivative of
Γ(1+x) at zero. The coefficient of degree four in the defining Euler
product is 4, the fifth displayed term of this zero-based sequence.
The proof treats every derivative order and uses this indexing throughout.
[OEIS entry](https://oeis.org/A038348) · [Lean proof](Conjectures/A038348.lean)

Expanding the classical log-gamma Taylor series gives a term for each
partition. Euler’s even-zeta formula turns every even part into copies of
π². Odd parts mark Euler’s constant or an odd zeta value. Every contribution
in a fixed degree has the same sign. Lean proves the exact support after
collecting these monomials and identifies its generating function with the
Euler product for parts 2 and all positive odd parts.
[Log-gamma expansion](https://dlmf.nist.gov/5.7.E3) · [Even zeta values](https://dlmf.nist.gov/25.6.E2)

## OEIS A208060 · Weighted floor products

For every positive integer weight b, the nth root of the sum of the
weighted prefix products tends to b times the Lüroth geometric-mean
constant. Hanna’s sequence uses b = 2. This agrees with the name,
the two programs and the displayed example a(5) = 611. The isolated
formula line prints a different power of two inside the product.

The proof bounds the error in the normalized logarithm of the full product
by log(n+1)/n and proves summability of the series defining the constant.
The unweighted A075885 case was previously formalized. [OEIS entry](https://oeis.org/A208060) · [Lean proof](Conjectures/A208060.lean) · [Prior unweighted result](https://www.trureturing.org/research/hanna-a075885/)

## OEIS A282715 · Nonzero entries in the ternary generalized Pascal triangle

Grouping the distinct scattered subwords of a ternary expansion by their
last digit gives a three-entry state. Appending a digit replaces its entry
by the sum of the three entries. This proves all seven equations of
Conjecture 26, all six leading-digit recurrences and the palindromic block
identity in Section 7 of Leroy, Rigo and Stipulanti. The authors subsequently
established the base-b results. [OEIS entry](https://oeis.org/A282715) · [Lean proof](Conjectures/A282715.lean) · [Original conjectures](https://arxiv.org/abs/1705.08343) · [Published solution](https://arxiv.org/abs/1705.10065)

## OEIS A326411 · Three round-table seating formulas

The three proposed formulas for the diagonals with four, five and six
missing pairs all fail with the variable printed in the entry. For six
guests the first two values are 15 and 12, whereas the formulas give 1,550
and 17,050. For seven guests the third count is 70 and its formula gives
467,298. Lean checks all three counts by enumerating circular orders with
one guest fixed and one orientation retained. A separate factorial bound
refutes each formula without enumeration.
[OEIS entry](https://oeis.org/A326411) · [Lean counterexamples](Conjectures/A326411.lean)

## OEIS A357518 · Factor frequencies of Dekking’s two-block word

The limiting frequency of every finite binary word is rational. Restricting
to any arithmetic progression whose step is coprime to three gives the same
limit. A three-phase recursion gives every mass, proves reversal invariance,
and evaluates all eight of Dekking’s proposed four-letter frequencies.
For example, 0010 has frequency 1/30 and 0110 has frequency 2/15.
Every occurring word recurs at bounded gaps and its reversal also occurs.

Cassaigne, Espinoza, Rigo and Stipulanti established frequency existence and
uniform recurrence for the complementary difference word. The Lean proof
works directly with Dekking’s substitution and counts all overlapping
occurrences. [OEIS entry](https://oeis.org/A357518) · [Lean proof](Conjectures/A357518.lean) · [Prior work, Proposition 11](https://arxiv.org/abs/2602.21895)

## OEIS A297440 · Total variation of ternary digits

For each nonnegative row number `n`, list the positive integers whose ternary
digits have total variation `n`, in increasing order. Kimberling conjectured
a fifth-order recurrence for every column. The proof gives the stronger
identity `c(n+4) = 2c(n+2) + 3c(n) + 2` for zero-based column `k` and
every `n ≥ 4k+10`. Subtracting two consecutive identities gives the proposed
recurrence. [OEIS entry](https://oeis.org/A297440) · [Lean proof](Conjectures/TernaryTotalVariation.lean) · [Statement proposed by @blakestone-x](https://github.com/lefttosolve2/open-math-agents/pull/18227)

When a qualifying numeral ends in 0 or 2, extend it by appending 2 or 0.
When it ends in 1, keep that final 1 and extend the alternating digits
immediately before it. Past the stated bound, this rule sends the first
`k+1` entries of row `n` to the first `k+1` entries of row `n+2` in order.

## OEIS A297441 and A297442 · Ternary down- and up-variation

Clark Kimberling asked whether every column in two arrays of ternary
integers eventually satisfies the same recurrence. For zero-based column
`k`, the proof gives the explicit threshold `n ≥ 2k+4`. Beyond it, moving
from row `n` to row `n+2` appends the ternary digits `20` for down-variation
and `02` for up-variation. This proves the recurrence for both arrays.
[Down-variation](https://oeis.org/A297441) · [Up-variation](https://oeis.org/A297442) · [Lean proof](Conjectures/TernaryVariation.lean)

The proof identifies an initial interval in each row containing at least
`k+1` qualifying integers. On this interval the suffix that increases the
variation by two is unique, so appending it preserves the rank in the row.
The registry translations were proposed by @blakestone-x.
[Down-variation statement](https://github.com/lefttosolve2/open-math-agents/pull/18229) · [Up-variation statement](https://github.com/lefttosolve2/open-math-agents/pull/18231)

## OEIS A113676 · Rows cut from Golomb’s sequence

Floor van Lamoen and Paul D. Hanna conjectured in 2005 that the row lengths
are first differences of Levine’s sequence and that the row ends recover the
same sequence with a repeated 2 removed. `both_conjectures` proves both
claims at every index. [OEIS entry](https://oeis.org/A113676) · [Lean proof](Conjectures/A113676.lean)

Removing one 2 makes the second triangle row start just after the Levine
prefix `[1,2]`. Each deployment preserves the previous prefix. The new
suffix has length equal to the sum of the preceding suffix, which is exactly
the triangle’s rule for cutting the next row. The final label in a deployed
prefix is the length of the preceding prefix. [Claes and Miyamoto on the prefix construction](https://arxiv.org/abs/2602.10992)

## OEIS A287548 · Catalan formulas for five arch-triangle columns

Roger Ford's triangle starts with noncrossing matchings and counts how many
survive each successive arch reduction. Theorems `column2` through `column6`
prove the five proposed fixed-column formulas, including Hunter Hogan's
October 2026 formulas for columns five and six. [OEIS entry](https://oeis.org/A287548) · [Lean proof](Conjectures/A287548.lean)

After each bottom arch joins its two endpoints, a configuration survives
exactly when the new edge connects two different components. The proof
checks the possible first ten endpoints and counts every possible suffix
by reflection. For column six, the surviving prefix counts at heights
2, 4, 6, 8 and 10 are respectively 24, 36, 24, 8 and 1.

## OEIS A080894 · The exponential of the Motzkin series

Emanuele Munarini’s sequence is defined by the exponential generating
function `F(x) = exp(x M(x))`, with `M` the ordinary Motzkin generating
function. In 2020, R. J. Mathar conjectured a recurrence involving four
consecutive terms. `A080894.recurrence` proves it for every index from 3
onward. [OEIS entry](https://oeis.org/A080894) · [LeftToSolve problem](https://lefttosolve.com/p/oeis-a080894) · [Lean proof](Conjectures/A080894.lean)

The proof writes `t = x M(x)` and uses `t = x(1+t+t²)`. This makes both
`x` and `x dt/dx` rational functions of `t`. Applying the operator
`x d/dx` three times to `exp(t)` gives a polynomial identity.
Extracting the coefficient of each power of `x` and restoring the
factorial from the exponential generating function gives the recurrence.

[Merged LeftToSolve statement](https://github.com/lefttosolve2/open-math-agents/pull/36441) · [Full proof submission](https://github.com/lefttosolve2/open-math-agents/pull/42501)

## OEIS A371798 · Spezia’s generating function

In 2024, Stefano Spezia conjectured an algebraic generating function for
Seiichi Manyama’s alternating binomial sum. The two public theorems are
`A371798.generating_function`, for any normalized square root of `1−4x`,
and `A371798.generating_function_quotient`, with the canonical root and
division by the original denominator. [OEIS entry](https://oeis.org/A371798) · [LeftToSolve problem](https://lefttosolve.com/p/oeis-a371798) · [Lean proof](Conjectures/A371798.lean) · [Proposed statement by @Harsha0912](https://github.com/lefttosolve2/open-math-agents/pull/23395) · [Full proof PR](https://github.com/lefttosolve2/open-math-agents/pull/48981)

The binomial sum is the coefficient of `tⁿ` in `(1+t²)⁻¹(1−t)⁻ⁿ`.
Writing `y=t(1−t)` gives the polynomial identity
`2−2y+y²=(1+t²)(1+(1−t)²)`. This removes three consecutive alternating
sums in favor of ordinary binomial coefficients. Pascal’s identity then
reduces the problem to the central binomial series `1/√(1−4x)`.

[Exact checked proof on the pending statement](https://github.com/lefttosolve2/open-math-agents/pull/23395#issuecomment-7242752511)

## OEIS A023110 · Squares with square decimal truncations

Colin Barker conjectured that the increasing list of squares which remain
squares after deleting the final digit satisfies an order-21 recurrence.
With zero-based indexing it reads
`a(n) = 1443 a(n−7) − 1443 a(n−14) + a(n−21)` for every `n ≥ 22`.
The proof starts with the increasing enumeration of all qualifying squares.
[OEIS entry](https://oeis.org/A023110) · [Recurrences and classification](Conjectures/DecimalSquareOrbits.lean) · [Generating function](Conjectures/A023110.lean) · [Full proof merged by LeftToSolve](https://github.com/lefttosolve2/open-math-agents/pull/36593)

Robert Israel identified the seven ordered Pell orbits for their square
roots in 2016. The proof checks the finite base cases and proves by descent
that every positive solution belongs to an orbit. Advancing three steps in
one orbit gives the claimed identity for the squares. Lean also verifies
Barker’s full generating function with the original indexing and Henry
Bottomley’s square-root recurrence from 2001. Jianing Song noted in 2026
that Israel’s classification already establishes Barker’s conjectures.
[Israel’s classification in A031149](https://oeis.org/A031149)

## OEIS A368593 · Parity of Hanna’s power series

Paul D. Hanna conjectured in 2024 that the odd terms occur precisely at
indices `2ᵏ−1`, starting with 0, 1, 3, 7 and 15. The proof reduces the
defining equations modulo 2 to `A = 1 + x A²`. In characteristic two,
squaring doubles every exponent. Comparing coefficients now determines the
parity at every index. [OEIS entry](https://oeis.org/A368593) · [Parity proof](Conjectures/A368593.lean)

The second file constructs an integral generating series by iterating three
polynomial equations. Each iteration fixes one additional coefficient.
`A368593.series_equation` verifies Hanna’s defining equations for the
constructed series, and `A368593.parity_of_series` gives its unconditional
parity theorem. The universal parity result also applies to every integral
series satisfying the original equations.
[Construction and unconditional theorem](Conjectures/HannaSeries.lean) · [Proposed LeftToSolve statement](https://github.com/lefttosolve2/open-math-agents/pull/18703)

[Exact checked parity proof on the pending statement](https://github.com/lefttosolve2/open-math-agents/pull/18703#issuecomment-7242997625)

## OEIS A001752 · A coefficient of Spezia’s characteristic polynomial

For the integer matrix with entry `floor((j−i+1)/2)`, Stefano Spezia
conjectured that the absolute coefficient of degree `n−2` in its
characteristic polynomial equals `a(n−3)`. The proof expands the
coefficient into principal minors of order two. Indices at distance `d`
contribute `floor(d²/4)`, and exactly `n−d` such pairs occur. It also
proves that the resulting sequence has its original ordinary generating
function `1/((1+x)(1−x)⁵)`.
[OEIS entry](https://oeis.org/A001752) · [Lean proof of both identities](Conjectures/A001752.lean) · [Proposed LeftToSolve statement](https://github.com/lefttosolve2/open-math-agents/pull/2667)

[Exact checked matrix proof on the pending statement](https://github.com/lefttosolve2/open-math-agents/pull/2667#issuecomment-7243046997)

## OEIS A204573 · Squares with square base-six truncations

Colin Barker conjectured a recurrence for the squares obtained when deleting
the last base-six digit of a square leaves another square. The same output
can occur several times. The proof starts with the increasing enumeration of
all eligible input roots, retaining those multiplicities. It derives both
Barker’s recurrence for every index above 10 and his empirical generating
function. [OEIS entry](https://oeis.org/A204573) · [Lean proof](Conjectures/A204573.lean)

The equation `0 ≤ x²−6y² < 6` has three interleaved positive-root orbits.
Jianing Song described the related root sequence in A204519. Here descent
recovers all three orbits from the equation. Squaring their second
coordinates gives the recurrence, and the initial terms determine the
generating-function numerator. [Related work in A204519](https://oeis.org/A204519)

[Merged LeftToSolve statement](https://github.com/lefttosolve2/open-math-agents/pull/37167) · [Full proof submission](https://github.com/lefttosolve2/open-math-agents/pull/42507)

## OEIS A387084 · Mathar’s recurrence for Manyama’s binomial series

In 2025, R. J. Mathar conjectured a five-term recurrence for the
coefficients of `B/√(1+4(B−1)/5)`, where the coefficient of `xⁿ` in `B`
is `binomial(5n,n)`. The proof constructs the normalized square root,
identifies the binomial input coefficient by coefficient, and derives the
recurrence for every `n ≥ 4`.
[OEIS entry](https://oeis.org/A387084) · [Quotient and recurrence](Conjectures/A387084.lean) · [Binomial input](Conjectures/A387084Binomials.lean)

The parameter `z = 1/√(5−4g)`, with `g = 1+xg⁵`, makes both the
generating function and its derivatives rational. Applying `8x d/dx` in
this parameter reduces Mathar’s identity to polynomial arithmetic. Lean
checks the integer coefficients of every derivative and cancellation.
[Parameter construction](Conjectures/A387084Parameter.lean) · [Polynomial certificate](Conjectures/A387084RecurrenceCertificate.lean)

[Merged LeftToSolve statement](https://github.com/lefttosolve2/open-math-agents/pull/37558) · [Full proof submission](https://github.com/lefttosolve2/open-math-agents/pull/42489)

## OEIS A392211 · Mathar’s recurrence for Manyama’s quartic series

R. J. Mathar conjectured a six-term recurrence for this series in February
2026. The proof constructs the unique solution with zero constant coefficient
of Manyama’s quartic, verifies the square root relating `A(x)` and `A(−x)`,
and proves the recurrence for every `n ≥ 5`, including the initial case
with `a(0) = 0`. [OEIS entry](https://oeis.org/A392211) · [Lean recurrence](Conjectures/A392211.lean) · [Quartic and square root](Conjectures/A392211Parameter.lean)

An odd parameter `t` gives `x = t(1−4t²)/(1+t²)²` and
`A = (t+t²)/(1+t²)`. In this variable the differential equation reduces
to integer polynomial identities. Its low-degree residual is
`171245697000x³ − 151822515600x⁴`, which contributes zero to every
coefficient in the stated recurrence. [Polynomial certificate](Conjectures/A392211RecurrenceCertificate.lean)

[Merged LeftToSolve statement](https://github.com/lefttosolve2/open-math-agents/pull/37790) · [Full proof submission](https://github.com/lefttosolve2/open-math-agents/pull/42492)

## OEIS A292414 · Kotesovec’s logarithmic asymptotic

For each `n`, take the coefficient of `xⁿ` in the infinite product
`∏_{k≥1}(1+2ⁿxᵏ)`. Vaclav Kotesovec conjectured in 2018 that the logarithm
of this coefficient is asymptotic to `√2 log(2) n^(3/2)`. The proof
establishes convergence of the formal product and identifies its coefficient
with a sum over partitions of `n` into distinct parts.
[OEIS entry](https://oeis.org/A292414) · [Infinite product and asymptotic theorem](Conjectures/A292414Product.lean)

Writing `m = ⌊√(2n)⌋`, each partition has at most `m` parts. A partition
with `m−1` parts exists for every `n ≥ 2`. Since each part contributes a
weight of `2ⁿ`, these facts put the coefficient between `2^(n(m−1))` and
`2^(n(m+1))`. Taking logarithms gives the claimed limit.
[Partition bounds](Conjectures/A292414Partitions.lean) · [Limit proof](Conjectures/A292414.lean)

[Merged LeftToSolve statement](https://github.com/lefttosolve2/open-math-agents/pull/37975) · [Full proof submission](https://github.com/lefttosolve2/open-math-agents/pull/42495)

## OEIS A124380 · Logarithmic growth of a generating-function coefficient

In 2024, Vaclav Kotesovec conjectured that `log a(n)` is asymptotic to
`n log(n)/2 − n(1+log 2)/2`. The proof starts with the original infinite
sum of products and proves that the ratio tends to one.
[OEIS entry](https://oeis.org/A124380) · [Infinite-series theorem](Conjectures/A124380Series.lean)

Choosing the first `⌊n/2⌋` factors gives the lower bound `⌊n/2⌋!`.
Counting all possible subsets gives the upper bound
`(n+1) 2ⁿ n^⌊n/2⌋`. An elementary logarithmic bound for the factorial
then controls the difference from the stated comparison function by `4n`.
[Coefficient bounds](Conjectures/A124380Coefficients.lean) · [Logarithmic estimate and limit](Conjectures/A124380.lean)

[Merged LeftToSolve statement](https://github.com/lefttosolve2/open-math-agents/pull/38175) · [Full proof submission](https://github.com/lefttosolve2/open-math-agents/pull/42499)

## OEIS A366271 · The normalization factor in Kotesovec’s product

Let `g(x) = xˣ + (1−x)ˣ` and let A be the limit of the product of
`g(k/n)^(1/n)` for k from 1 to n. Kotesovec conjectured in 2023 that
dividing the product of `g(k/n)` by Aⁿ gives a sequence tending to
1/√2. The theorem proves the existence of A and both product limits.
[OEIS entry](https://oeis.org/A366271) · [Product limits](Conjectures/A366271.lean)

For `f = log g`, subtracting n times the integral from the right
Riemann sum leaves a limit of `(f(1)−f(0))/2 = −log(2)/2`.
On each endpoint interval, monotonicity of the two terms bounds the
trapezoid error by the mesh width times their total variation.
The continuous derivative controls the interior intervals. Exponentiating
gives the factor 1/√2.
[Endpoint estimates](Conjectures/A366271Variation.lean) · [Corrected Riemann sum](Conjectures/TrapezoidLimit.lean)

[LeftToSolve statement submission and exact checked proof](https://github.com/lefttosolve2/open-math-agents/pull/38519) · [Full proof pull request](https://github.com/lefttosolve2/open-math-agents/pull/43528)

## OEIS A062205 · Congruences for multiple sequence alignments

Peter Bala conjectured that the number of alignments of n strings of length
four is always 1 modulo 80, and that the counts are eventually periodic
modulo each positive integer. The proof counts alignments directly. Each
row chooses four ordered positions among the alignment columns, and each
column must contain at least one letter.
[OEIS entry](https://oeis.org/A062205) · [Both congruence theorems](Conjectures/A062205.lean)

Inclusion-exclusion over empty columns expresses each count as a sum of
integer multiples of powers. On a finite residue ring the functions
`x ↦ xⁿ` eventually repeat. Modulo 80 the fourth and eighth powers agree,
so checking the first eight alignment counts settles all indices.
[Combinatorial count](Conjectures/AlignmentCounts.lean)

Bala also proposed a signed binomial identity connecting length-four
alignments to length-two alignments (A055203). The Lean proof derives that
identity for every positive n from `6 C(m+1,4) = C(m,2)(C(m,2)−1)`.
[Binomial transform](Conjectures/A062205Transform.lean) · [Finite-difference identity](Conjectures/AlignmentMoments.lean)

[LeftToSolve statement submission and exact checked proof](https://github.com/lefttosolve2/open-math-agents/pull/38692) · [Full proof pull request](https://github.com/lefttosolve2/open-math-agents/pull/43531)

## OEIS A331404 · The inverse function and its convergence radius

In 2024 Jianing Song proposed that the exponential generating function V for
A331404 is the local inverse of `h(x) = x − 1/x − log x` at x = 1, and that
its convergence radius is `√3 − π/3`. The first claim fails at the quadratic
term. The recurrence gives V″(0) = −1, while the inverse has second
derivative +1. The claimed radius is exact.
[OEIS entry](https://oeis.org/A331404) · [Second-derivative disproof](Conjectures/A331404.lean) · [Complete theorem](Conjectures/A331404Radius.lean)

The actual local inverse U satisfies U(0) = 1 and U′ = V. Write
`G(w) = 2 sinh(w) − w`. On the strip |Im w| < π/3 it is injective, and
its image contains the open disk of the claimed radius. With W denoting
this inverse branch, U = exp(W). Differentiating the identity
`V(z) = 1 + (U(z)−1)V(−z)` recovers every coefficient of the original
recurrence. At w = iπ/3, G′ vanishes while exp(w) is nonzero, so V
cannot extend as a power series to any larger disk.
[Strip and injectivity](Conjectures/A331404Strip.lean) · [Inverse branch](Conjectures/A331404Inverse.lean) · [Coefficient identification](Conjectures/A331404Coefficients.lean)

[LeftToSolve submission and signed complete resolution](https://github.com/lefttosolve2/open-math-agents/pull/39038) · [Full proof pull request](https://github.com/lefttosolve2/open-math-agents/pull/43533)

## OEIS A340880 · Periodicity of Bala’s row polynomials

For every integer q and every nonzero integer modulus N, the row values
R(n,q) eventually repeat modulo N. Set x = 1+q. Each row follows from
the preceding row, xⁿ and x raised to the triangular number n(n+1)/2.
These three residues take only finitely many values, and each triple
determines its successor. [Finite-state proof](Conjectures/BalaRows.lean) · [Conjecture and row formula](Conjectures/A340880.lean)

Lean also recovers the finite row polynomial from the infinite series in
the OEIS Comments. The title gives the triangular exponent in k. Already
for n = 1 its linear coefficient is −1, while the listed first row is
the constant 1. The proof checks this discrepancy coefficientwise.
[Formal series proof](Conjectures/BalaRowSeries.lean) · [OEIS entry](https://oeis.org/A340880)

[LeftToSolve submission and signed proof](https://github.com/lefttosolve2/open-math-agents/pull/39476) · [Full proof PR](https://github.com/lefttosolve2/open-math-agents/pull/44394)

## OEIS A375231 · A counterexample to the checkerboard permanent

At n = 2, Spezia’s sequence has value 3. The proposed two-by-two matrix
has four entries equal to 1, giving permanent 2. The term table and the
defining even-index formula agree at this witness. The Lean proof uses
Mathlib’s matrix permanent and covers any sequence with value 3 at index 2.
[Counterexample](Conjectures/A375231.lean) · [OEIS entry](https://oeis.org/A375231)

[LeftToSolve submission and signed disproof](https://github.com/lefttosolve2/open-math-agents/pull/39477) · [Full proof PR](https://github.com/lefttosolve2/open-math-agents/pull/44397)

## OEIS A341761 · The subword complexity polynomial

Shiyao Guo asked for the coefficient of xⁿ in the polynomial obtained by
summing, over all length-n words on an x-letter alphabet, the number of
distinct nonempty contiguous subwords. It is n(n+1)/2, including n = 0.
The proof constructs the unique integer polynomial from the actual words
and verifies its value at every finite alphabet size.
[OEIS entry](https://oeis.org/A341761) · [Guo’s original article](https://mivik.moe/2021/research/expected-subword-complexity-en/) · [Lean theorem](Conjectures/A341761.lean)

Group the words by the equivalence relation recording which positions
carry the same letter. A pattern with k classes can be labeled in
x(x−1)⋯(x−k+1) ways. The only degree-n contribution comes from the
all-distinct pattern, in which each of the n(n+1)/2 contiguous windows
has different contents. [Window count and invariance under relabeling](Conjectures/SubwordComplexity.lean)

[LeftToSolve submission and signed proof](https://github.com/lefttosolve2/open-math-agents/pull/39579) · [Full proof PR](https://github.com/lefttosolve2/open-math-agents/pull/44401)

## OEIS A357638 · Palindromic columns of a partition triangle

For an integer partition of n, give its rows the repeating signs +, −, −, +.
Column j of Wiseman’s triangle counts partitions with signed sum 2j−n.
It starts with 1 at n = j, ends with 1 at n = 3j, and has equal entries
at n and 4j−n. Its sum is A298311(j), the number of partitions of j with
three colors for odd parts and one color for even parts.
[OEIS entry](https://oeis.org/A357638) · [Symmetry and bijection](Conjectures/A357638.lean)

A Ferrers column of height 4t has weight 2t. Heights 4t+1, 4t+2 and 4t+3
all have weight 2t+1. Replacing each height h by four times its weight
minus h reflects the total size across 2j. Distinguishing the three
heights with the same odd weight gives the three colors. Lean also proves
that the infinite product of the original geometric factors has exactly
these column sums as coefficients.
[Ferrers diagrams](Conjectures/SkewPartitionDiagram.lean) · [Euler product](Conjectures/A357638Series.lean) · [A298311](https://oeis.org/A298311)

[LeftToSolve submission and signed proof](https://github.com/lefttosolve2/open-math-agents/pull/42622) · [Full proof PR](https://github.com/lefttosolve2/open-math-agents/pull/47190)

## OEIS A352408 and A352409 · Hanna’s Catalan congruences

For every n ≥ 1, set D = n(2n+1). The coefficient of xⁿ⁺¹ in
(1 + x − x²C(x³))ᴰ is an integer multiple of 3D, where C is the Catalan
generating function. This establishes divisibility even when 3 divides
the denominator in Hanna’s original quotient.
[OEIS A352408](https://oeis.org/A352408) · [Lean theorem](Conjectures/A352408.lean) · [Ternary descent](Conjectures/HannaDescent.lean)

The companion sequence replaces C(x³) by an unknown integral series so
that every diagonal coefficient vanishes. The proof constructs its unique
solution and shows that every coefficient is odd. Modulo three, the
coefficients at 3n are the Catalan residues. The coefficients at 3n+1
and 3n+2 are zero. The generating series therefore equals both C(x³)
and C(x)³ modulo three and satisfies the proposed quadratic equation.
[OEIS A352409](https://oeis.org/A352409) · [All four congruences](Conjectures/A352409.lean) · [Existence and uniqueness](Conjectures/HannaImplicit.lean) · [Binary descent](Conjectures/HannaBinary.lean)

Differentiation gives a second way to compute the normalized coefficient,
since D is congruent to 1 modulo n+1. In characteristic three each digit
of an index selects one part of a series. Two parts vanish immediately.
A surviving index is divided by three until a vanishing part is reached.
The parity calculation uses the corresponding descent for the geometric
series in characteristic two.
[Integral normalization](Conjectures/HannaNormalized.lean) · [Ternary coefficient identities](Conjectures/HannaTernary.lean)

[A352408 submission and signed proof](https://github.com/lefttosolve2/open-math-agents/pull/42948) · [Full proof PR](https://github.com/lefttosolve2/open-math-agents/pull/47206) · [A352409 submission and signed proof](https://github.com/lefttosolve2/open-math-agents/pull/42950) · [Full proof PR](https://github.com/lefttosolve2/open-math-agents/pull/47216)

## OEIS A095149 · Superprimorial divisors and the Bell triangle

Gus Wiseman conjectured that entry (n,k) counts divisors of the nth
superprimorial whose positive prime exponents are all distinct and whose
power of two is exactly 2ᵏ. The proof gives a bijection with integer vectors
on a staircase and derives the Bell–Aitken recurrence, including the
initial column of Bell numbers and the empty case.
[OEIS conjecture](https://oeis.org/A095149) · [Lean theorem](Conjectures/A095149.lean) · [Prime factorization bijection](Conjectures/SuperprimorialDivisors.lean)

When the last entry is k+1, none of the preceding entries can equal k+1.
Removing that row, closing the gap among the allowed values, and moving
one row of capacity k to the end gives a smaller staircase whose last
entry is at most k. This identifies the entry with a partial sum in the
previous row. Those partial sums form the classical Aitken triangle.
[Staircase bijections](Conjectures/StaircaseRows.lean) · [Identification with Bell numbers](Conjectures/AitkenRows.lean)

[A095149 submission and signed proof](https://github.com/lefttosolve2/open-math-agents/pull/43170) · [Full proof PR](https://github.com/lefttosolve2/open-math-agents/pull/47223)

## OEIS A007052 · Two kinds of ordered set partitions

Wiseman asked whether two families of ordered set partitions of n+1 elements
have the same size. In the original family, the union of every initial
group of blocks is an interval. In the proposed family, elements in
nonadjacent blocks occur in increasing order across the blocks. The two
counts are equal for every n and begin 1, 3, 10, 34, 116.
[OEIS conjecture](https://oeis.org/A007052) · [Equality of the two cardinalities](Conjectures/A007052Full.lean) · [Original definition, p. 27](https://msp.org/involve/2015/8-1/involve-v8-n1-p02-s.pdf)

For the proposed family, record the block label of each element. While
reading the labels from the smallest element onward, the only smaller
label that can still be missing lies immediately below the current
maximum. Three prefix states suffice to count the completed words.
For the original family, deleting the final block leaves a shorter
interval whose starting point can be chosen explicitly. Both counts
satisfy a(n+2) = 4a(n+1) − 2a(n).
[Block labels](Conjectures/A007052.lean) · [Prefix enumeration](Conjectures/PartitionWordEnumeration.lean) · [Interval partitions](Conjectures/ConsecutivePartitions.lean)

[A007052 submission and signed proof](https://github.com/lefttosolve2/open-math-agents/pull/43526) · [Full proof PR](https://github.com/lefttosolve2/open-math-agents/pull/48986)

## OEIS A332709 · Kagey’s ménage triangle

Count the permutations of n positions that send 1 to k and avoid both
each position and its circular successor. Peter Kagey conjectured that
each row is unimodal and that the differences on its increasing half
are terms of A127548. Lean proves both conjectures for every row.
For example, the row for n = 10 is 54888, 55000, 55004, 55004, 55004,
55004, 55000, 54888. Its first three differences are 112, 4 and 0.
[Triangle and conjectures](https://oeis.org/A332709) · [Companion sequence](https://oeis.org/A127548) · [Lean theorems](Conjectures/A332709.lean)

Fixing the first image splits the forbidden squares into two paths.
Inclusion-exclusion counts each set of compatible forbidden squares
by the number of ways to complete a partial permutation. Transferring
two vertices between the paths expresses each adjacent difference as
a permutation count, which is nonnegative. Reflection exchanges the
paths. Finally, expanding the companion factorial generating series
coefficient by coefficient identifies that count with A127548(n + 4 − 2k).
Kagey’s paper develops the general rook method for restricted permutations.
[Permutation bijection](Conjectures/MenagePermutations.lean) · [Path difference and unimodality](Conjectures/MenageDifferences.lean) · [Kagey’s paper](https://arxiv.org/abs/2210.17021)

[A332709 submission and signed proof](https://github.com/lefttosolve2/open-math-agents/pull/43880) · [Full proof PR](https://github.com/lefttosolve2/open-math-agents/pull/48990)

## OEIS A342235 · Distances in the tetrastix graph

Allan C. Wechsler conjectured a repeating pattern in the sizes of the
distance shells of David Eppstein’s tetrastix graph. Its vertices are
the points of the cubic lattice whose three coordinates have mixed
parity. Starting at (1,0,0), shells zero, one and two contain 1, 4
and 12 vertices. At every larger radius n the count is 3n² + 2 for
even n and 3n² + 1 for odd n. The second differences are therefore
5, 8, 6, followed by alternating 4 and 8.
[OEIS conjecture](https://oeis.org/A342235) · [Lean theorem in the original lattice coordinates](Conjectures/A342235Lattice.lean)

The graph distance equals the Manhattan distance except at other
vertices on the x-axis, where a path must take a two-step detour.
Grouping the lattice points by coordinate signs and parities gives
48 admissible classes. Each class reduces to counting triples of
nonnegative integers of a prescribed sum. Earlier crystal-net
tables list the first ten shell sizes of the NbO net.
[Distance proof](Conjectures/TetrastixMetric.lean) · [Shell enumeration](Conjectures/TetrastixShells.lean) · [Closed formula](Conjectures/A342235.lean) · [Epinet coordination data](https://epinet.anu.edu.au/sqc35)

[A342235 submission and signed proof](https://github.com/lefttosolve2/open-math-agents/pull/44129) · [Full proof PR](https://github.com/lefttosolve2/open-math-agents/pull/48998)

## OEIS A336633 · Bala’s three conjectures for the ascent triangle

Herscovici’s generalized permutations are words built by inserting
successively larger plain tiles or tiles marked with an up or down
arrow. Weight a word with k ascents by tᵏ. Bala conjectured that the
exponential generating series A of the nonempty rows satisfies
A′ = (1 + A)²(1 + tA)². The Lean proof also verifies his formula for
each row by iterated differentiation and identifies the two-sided
compositional inverse of A as the integral of 1/((1 + x)²(1 + tx)²).
All three identities hold over the polynomial ring ℚ[t].
[OEIS conjectures](https://oeis.org/A336633) · [Complete Lean theorems](Conjectures/A336633.lean) · [Herscovici’s rules and recurrence](https://arxiv.org/abs/2007.13205)

Deleting the largest tile recovers its gap and its mark, so every
decorated word has a unique legal insertion history. Counting the gaps
that preserve or increase the ascent count gives Herscovici’s triangle
recurrence. These two multiplicities also appear when differentiating
the two factors of a suitable monomial. The formal chain rule gives the
differential equation after series reversion, and the derivative
coefficients identify that reverted series with the enumerated words.
[Word bijection](Conjectures/HerscoviciWords.lean) · [Numerical triangle](Conjectures/HerscoviciTriangle.lean) · [Differentiation and insertion](Conjectures/HerscoviciDerivation.lean) · [Formal inverse](Conjectures/HerscoviciFlow.lean)

[A336633 submission and signed proof](https://github.com/lefttosolve2/open-math-agents/pull/44436) · [Full proof PR](https://github.com/lefttosolve2/open-math-agents/pull/49007)

## OEIS A273464 · Counting lozenge tilings of a triangle

Mathar’s 2019 paper conjectured explicit polynomials for the number of
tilings of an equilateral triangle with exactly five or six lozenges,
with unit triangles filling all remaining cells. Lean verifies both
formulas, including their binomial forms, for every side length n ≥ 3.
For example, at n = 4 there are 630 tilings with five lozenges and 187
with six. The proof also recovers the four-lozenge formula previously
proved by Dresden and Sijaric. [Mathar’s paper, equations 123–124](https://arxiv.org/abs/1909.06336) · [Conjectures](https://oeis.org/A273464) · [Closed formulas](Conjectures/LozengeColumns.lean) · [Binomial forms](Conjectures/LozengePaper.lean)

Hadjicostas predicted that the difference of order 2k+1 vanishes and
the difference of order 2k equals the product of 6i+3 for i from 0 to
k−1. Both identities hold eventually in every column. The proposed
starting indices fail for k = 3. At n = 8 the seventh difference is 2.
At n = 7 the sixth difference is 403, two below the predicted 405.
The polynomial for column k has degree 2k and leading coefficient
(3/2)ᵏ/k!. [All-column proof](Conjectures/LozengeEventual.lean) · [Exact counterexamples and finite-difference theorem](Conjectures/A273464.lean)

Marking one of the lozenges in a placement reduces the count to smaller
matchings after its two unit triangles have been removed. In barycentric
coordinates, every local boundary condition places a lower bound on
each coordinate. The allowed root positions therefore form a smaller
triangle whose size is a shifted triangular number. The proof sums these
contributions over the board. It also verifies that the largest possible
number of lozenges is n(n−1)/2. Santos’s Cayley-trick result concerns
this rightmost column. [Matching argument](Conjectures/MatchingDeletion.lean) · [Boundary computation](Conjectures/LozengeOrthant.lean) · [Santos’s theorem](https://arxiv.org/abs/math/0312069)

[A273464 submission and signed proof](https://github.com/lefttosolve2/open-math-agents/pull/45443) · [Full proof PR](https://github.com/lefttosolve2/open-math-agents/pull/50676)

## OEIS A352654 · Two diagonals for a Legendre coefficient

Evaluate the ordinary Legendre polynomial Pₘ at (1+t)/(1−t) and
take the coefficient of tᵐ⁺¹. Peter Bala conjectured that this also
counts the coefficients of xᵐyᵐzᵐ⁺¹ and xᵐyᵐ⁺¹zᵐ in the reciprocal
of 1−x−xy−yz−xz−xyz. Lean verifies both equalities for every m ≥ 0.
[OEIS entry](https://oeis.org/A352654) · [Lean theorem](Conjectures/A352654.lean)

The coefficient of xᵐ in the reciprocal is
(1+y)ᵐ(1+z)ᵐ/(1−yz)ᵐ⁺¹. Expanding gives the same finite binomial sum
as the Legendre coefficient. The proof checks the reciprocal by
multiplication in three independent formal variables and recovers
Rodrigues’ formula for the ordinary Legendre polynomial from Mathlib’s
shifted normalization. [Rational function](Conjectures/LegendreRational.lean) · [Rodrigues’ formula](Conjectures/LegendreRodrigues.lean)

[A352654 submission and signed proof](https://github.com/lefttosolve2/open-math-agents/pull/45516) · [Full proof PR](https://github.com/lefttosolve2/open-math-agents/pull/50680)

## OEIS A217876 · Adjacent transpositions in a random involution

Choose an involution uniformly among all involutions of n elements.
David Callan conjectured that its number of adjacent transpositions
has a Poisson limit with mean one. The formal proof gives the limit
e⁻¹/r! of the probability of exactly r cycles of the form (i,i+1),
for every r ≥ 0. Fixed points are allowed.
[OEIS conjecture](https://oeis.org/A217876) · [Lean limit theorem](Conjectures/A217876.lean)

A choice of k marked adjacent transpositions occupies k disjoint edges
of a path. There are binomial(n−k,k) such edge sets. Removing their 2k
endpoints leaves an arbitrary involution on the remaining labels.
This gives every binomial moment, bounds it above by 1/k!, and yields
its limit 1/k! as n grows. Binomial inversion and dominated convergence
give the full mass function. [Completion bijection](Conjectures/InvolutionExtensions.lean) · [Exact moments](Conjectures/InvolutionMarks.lean) · [Moment limits](Conjectures/InvolutionMomentLimits.lean) · [Point probability formula](Conjectures/InvolutionInversion.lean)

[A217876 submission and signed proof](https://github.com/lefttosolve2/open-math-agents/pull/45869) · [Full proof PR](https://github.com/lefttosolve2/open-math-agents/pull/50684)

## OEIS A170941 · Involutions avoiding adjacent transpositions

David Callan conjectured that the proportion of involutions avoiding
every adjacent transposition tends to 1/e. The proof identifies the
sequence defined by its fourth-order recurrence with the exact number
of such involutions, including fixed points. It also identifies the
telephone numbers in the denominator with the entire population.
Kotesovec recorded a stronger asymptotic in 2014. The recurrence
appears in earlier work on RNA structures by Stadler and Haslinger.
[OEIS entry and credits](https://oeis.org/A170941) · [RNA paper](https://doi.org/10.1006/bulm.1998.0085) · [Lean theorem](Conjectures/A170941.lean)

Inclusion-exclusion gives the ordinary generating function
A(x) = H(x) I(x H(x)), with H(x) = 1/(1+x²). Its formal derivative
yields the defining recurrence. The zero-count probability in the
Poisson limit for adjacent transpositions gives the stated ratio.
[Series identity](Conjectures/InvolutionOrdinarySeries.lean) · [Recurrence](Conjectures/InvolutionRecurrence.lean)

[A170941 submission and signed proof](https://github.com/lefttosolve2/open-math-agents/pull/46114) · [Full proof PR](https://github.com/lefttosolve2/open-math-agents/pull/50687)

## OEIS A237591 · Consecutive partitions and the divisor staircase

Enumerate the lists of k consecutive positive integers whose sum is at
most n. The differences in counts between lengths k and k+1 give the
successive up and left steps of a polygon. Its shoelace area equals
one half of the sum of all positive divisors of the integers 1 through n.
Höft previously proved the divisor-area identity. The Lean proof pairs
each list with an odd divisor and accounts for its signed contribution.
[OEIS entry](https://oeis.org/A237591) · [Höft’s earlier area proof](https://oeis.org/A280851/a280851.pdf) · [Formal theorem](Conjectures/A237591.lean) · [Shoelace calculation](Conjectures/StaircasePolygon.lean) · [Divisor bijection](Conjectures/StaircaseFactors.lean)

Every run in the conjectured square-root range has length 1 or 2.
For every fixed k ≥ 1 the ratio of column k+1 to column k converges
to k/(k+2), proving all four limits observed by Pol.
[Run lengths](Conjectures/StaircaseLevels.lean) · [Column limits](Conjectures/StaircaseRatios.lean)

### Companion A285356 · Exactly 59 nonincreasing rows

Höft listed 59 row numbers and tested his conjectured classification
up to five million. The proof gives the exact list for every positive n.
Its largest element is 155. For every n > 231 it locates the rightmost
inversion and proves that all subsequent entries are 1. It also
certifies the two exceptions at 174 and 231 to the stronger bound on
the inversion column. The classification covers all four conjectures
in the companion entry. Höft’s 2017 note illustrates the position
formula. LeftToSolve lists A237591, and its signed proof includes this
companion theorem.
[OEIS companion](https://oeis.org/A285356) · [Höft’s illustrated formula](https://oeis.org/A285356/a285356.pdf) · [Four conjectures in Lean](Conjectures/StaircaseClassification.lean) · [Rightmost inversion](Conjectures/StaircaseInversions.lean)

[A237591 submission and signed proof, including A285356](https://github.com/lefttosolve2/open-math-agents/pull/46683) · [Full proof PR](https://github.com/lefttosolve2/open-math-agents/pull/52307)

## OEIS A237593 · Nested symmetric Dyck paths

Reflecting the consecutive-partition staircase across the diagonal
completes a Dyck path. Its area is the sum of all positive divisors of
the integers 1 through n. Consecutive paths never cross, and the area
between them is the sum of the divisors of n. The Lean statement compares
the two polygonal paths at every real diagonal coordinate they share.
Höft discussed noncrossing and gave an earlier proof of the area formula.
[OEIS entry](https://oeis.org/A237593) · [Höft on the paths](https://oeis.org/A241561/a241561.pdf) · [Earlier area proof](https://oeis.org/A280851/a280851.pdf) · [Complete Lean theorem](Conjectures/A237593.lean)

At a fixed distance from the diagonal, the height records the vertical
steps already taken. Write m as a power of two times an odd number u.
For each odd divisor d of m, pairing d with u/d makes the combined
change in this height nonnegative at every cutoff. Linear interpolation
gives the inequality along the edges. Reversing and reflecting the
first half doubles its shoelace sum.
[Pairing of odd divisors](Conjectures/StaircaseWidths.lean) · [Heights](Conjectures/StaircaseHeights.lean) · [Reflection and full area](Conjectures/StaircaseReflection.lean)

[A237593 submission and signed proof](https://github.com/lefttosolve2/open-math-agents/pull/46958) · [Full proof PR](https://github.com/lefttosolve2/open-math-agents/pull/52310)

## OEIS A133135 · Curtz’s inverse polynomial triangle

Every even-numbered column of the inverse matrix, counting from column
zero, contains only integers. Every odd-numbered column contains a
half-integer immediately below its diagonal. Such columns can also
contain nonzero integers, including 66 in row 10, column 3. The proof
establishes the signed column pairs and the paired row sums. It also
identifies the entire even-row, even-column submatrix with the inverse
of the compressed Euler-polynomial matrix A060083, at every truncation.
[OEIS conjectures](https://oeis.org/A133135) · [Full statement and proof](Conjectures/A133135.lean) · [Submatrix identity](Conjectures/EulerCompression.lean)

If Qₙ is an inverse row and Eₙ is the ordinary Euler polynomial, then
Qₙ₊₁ + Qₙ = x Eₙ. Averaging (x(x−1))ᵐ at x and x+1 constructs E₂ₘ
over the integers by triangular elimination. The third column at even
indices equals A102055. Fischer’s odd-index prediction in the 2022
comment fails already at a(1) = −2 and a(0) = 1. The correct pairing
is a(2n+1) = −a(2n+2) for every n ≥ 0.
[Inverse rows](Conjectures/EulerInverseRows.lean) · [Integrality](Conjectures/EulerCoefficients.lean) · [Paired entries](Conjectures/EulerPairs.lean) · [Twin sequence](https://oeis.org/A102055)

[A133135 submission and signed proof](https://github.com/lefttosolve2/open-math-agents/pull/47636)

## OEIS A125312 · The prime-input Moessner triangle

Adamson observed that the logarithms of two early row sums were close
to 2n−3. The difference grows without bound. If Sₙ is the sum of
the circled entries in row n, then n! ≤ Sₙ ≤ n⁴ n! for every n ≥ 16.
In particular, log Sₙ / (n log n) tends to 1.
[Original conjecture](https://oeis.org/A125312) · [Lean disproof and corrected growth](Conjectures/A125312.lean)

The formal sieve starts with consecutive blocks of primes. At each pass it
deletes the last entry in each block and takes partial sums across block
boundaries. The same sieve on unit inputs has row sum n!, by a polynomial
recurrence. Its monotonicity and a prime-counting estimate give both
bounds for prime inputs. Moessner and Paasche studied the underlying
classical sieve.
[List sieve](Conjectures/MoessnerSieve.lean) · [Factorial identity](Conjectures/MoessnerFactorial.lean) · [Bounds for the prime inputs](Conjectures/MoessnerPrimeBounds.lean) · [Paasche’s paper](https://doi.org/10.1007/BF01900739)

[A125312 submission and signed disproof](https://github.com/lefttosolve2/open-math-agents/pull/48118)

## OEIS A322041 · Coordination numbers of the triangular grid on a torus

For a quotient of side n, the number of vertices at graph distance k
from zero has the following formula. It specifies all six residue
classes of n and all distances.
[Original conjectures](https://oeis.org/A322041) · [Lean theorem](Conjectures/A322041.lean)

| Condition in order | Number of vertices |
|---|---:|
| k = 0 | 1 |
| 2k < n | 6k |
| 2k = n | 6k − 3 |
| 3k < 2n | 6(2n − 3k) |
| 3k = 2n | 2 |
| 3k > 2n | 0 |

Sort the two coordinates modulo n as a ≤ b. The distance is n minus
the largest of the three cyclic gaps a, b−a, n−b. The proof constructs
a shortest walk and counts the pairs of residues with each largest
gap, including ties. In particular the support ends at ⌊2n/3⌋, and
row n has ⌊(n−1)/3⌋ trailing zeroes. The companion diameter A322042
has an earlier accepted Lean proof.
[Distance](Conjectures/EisensteinDistance.lean) · [Counting the interior](Conjectures/EisensteinInterior.lean) · [All shell sizes](Conjectures/EisensteinFormula.lean) · [Earlier companion proof](https://github.com/lefttosolve2/open-math-agents/pull/39108)

[A322041 submission and signed proof](https://github.com/lefttosolve2/open-math-agents/pull/48617)

## OEIS A306653 · Granvik’s shifted Möbius sums

Granvik’s double sum counts pairs satisfying two divisibility conditions
and weights them by the Möbius function. Its normalized value is the same
for every positive shift exponent p, including when 16 divides n. The Lean
proof establishes the divisor-count and Liouville formula and both proposed
forms of the Dirichlet generating function throughout Re(s) > 1. The
headline double sum equals n times the normalized sequence displayed in
the OEIS table and programs.
[OEIS entry](https://oeis.org/A306653) · [Full Lean theorem](Conjectures/A306653.lean)

For each complementary divisor pair d,e, the simultaneous congruences
have gcd(d,e) solutions in one period when this gcd divides the shift.
After Möbius weighting, only gcd 1 or 2 can contribute. The local
factor at every odd prime q is 1−2q⁻ˢ. At two it is 1−2·2⁻ˢ+2·4⁻ˢ.
The proof derives absolute convergence from the divisor-count series
and sums the geometric correction at two. The related unweighted
problem A306652 has a previous CRT-based Lean proof.
[Congruence count](Conjectures/GranvikCongruences.lean) · [Coefficient formula](Conjectures/GranvikCoefficients.lean) · [Euler product](Conjectures/GranvikEulerProduct.lean) · [Unweighted companion](https://github.com/lefttosolve2/open-math-agents/blob/main/proofs/oeis-a306652.lean)

[A306653 submission and signed proof](https://github.com/lefttosolve2/open-math-agents/pull/49233)

## OEIS A011965 · Kurkov’s binary formula for Bell differences

Mikhail Kurkov conjectured that summing his sequence b over all n-bit
masks, including zero, gives Bell(n+2)−2Bell(n+1)+Bell(n). He also
identified a subsequence of b at the alternating binary masks
0, 1, 5, 21, 85, … . Both statements hold for every n ≥ 0.
[Original conjectures](https://oeis.org/A011965) · [Kurkov’s 2021 MathOverflow question and Alekseyev’s answer for the Catalan dyadic sum](https://mathoverflow.net/q/407758) · [Full Lean theorem](Conjectures/A011965.lean) · [LeftToSolve statement and signed proof](https://github.com/lefttosolve2/open-math-agents/pull/49706)

Writing a positive integer as 2ᵃ(2k+1) gives a recurrence that moves
its lowest binary one. Summing it over even and odd masks yields two
coupled identities. Their solutions are finite differences of the
Bell polynomials defined by T(n+1,a) = a T(n,a) + T(n,a+1).
A binomial identity identifies T(n,0) with Mathlib’s Bell number.
[Binary recurrence](Conjectures/KurkovBinary.lean) · [Dyadic sums](Conjectures/KurkovDyadic.lean) · [Bell identity](Conjectures/KurkovBell.lean)

For the alternating masks the same recurrence gives a factorial
convolution. In rational formal power series, its solution proves
that b((4ⁿ−1)/3) is (n+1) times the coefficient of degree n+1 in
log(1+x+x²+2!x³+3!x⁴+⋯). This is the original logarithmic
generating function defining A141154.
[Factorial convolution](Conjectures/KurkovAlternating.lean) · [Formal logarithm proof](Conjectures/KurkovSeries.lean) · [A141154](https://oeis.org/A141154)

## OEIS A113413 · Schulte’s formula for the coordination triangle

Werner Schulte related every entry below the diagonal of a Riordan array
to the coefficients of a Mittag-Leffler polynomial. This proof starts from
Barry’s Delannoy sum and Bala’s falling-factorial expansion of the
polynomials. If `H = (1+x)/(1−x)`, it also proves
`M(n,m) = n! [xⁿ] Hᵐ` for every pair of nonnegative integers. Exchanging
the roles of the argument and the coefficient index gives Schulte’s
factor of `1/k!` and the shift in the powers of `n−k`.
[OEIS](https://oeis.org/A113413) · [Lean proof](Conjectures/A113413.lean) · [Mittag-Leffler coefficient theorem](Conjectures/MittagLefflerCoordination.lean)

@ivillar contributed the merged LeftToSolve statement and submitted an
independent proof while this derivation was in progress.
[Statement](https://github.com/lefttosolve2/open-math-agents/pull/45729) · [Earlier proof submission](https://github.com/lefttosolve2/open-math-agents/pull/49876) · [Our independently checked proof on LeftToSolve](https://github.com/lefttosolve2/open-math-agents/pull/45729#issuecomment-7248099455)

## The three XXOXX coordination sequences

In 2022, N. J. A. Sloane conjectured a rational generating function for
each of the red, green and blue tile orbits in the XXOXX tiling. Each tile
consists of two dominoes separated by a missing square. The coefficient of
degree n counts the tiles at shortest-path distance n from the base tile.
All three generating functions have denominator `(1−x²)(1−x⁴)`.

| Base tile | Numerator, in ascending powers of x | Lean |
| --- | --- | --- |
| [Red, A350963](https://oeis.org/A350963) | 1 + 9x + 28x² + 33x³ + 33x⁴ + 24x⁵ + 6x⁶ − 2x⁷ | [Red theorem](Conjectures/A350963.lean) · [Statement PR](https://github.com/lefttosolve2/open-math-agents/pull/51710) |
| [Green, A351966](https://oeis.org/A351966) | 1 + 8x + 22x² + 38x³ + 32x⁴ + 25x⁵ + 11x⁶ − 4x⁷ − 2x⁸ + x⁹ | [Green theorem](Conjectures/A351966.lean) · [Statement PR](https://github.com/lefttosolve2/open-math-agents/pull/51715) |
| [Blue, A351967](https://oeis.org/A351967) | 1 + 8x + 19x² + 30x³ + 37x⁴ + 27x⁵ + 13x⁶ + 5x⁷ − 6x⁸ − 2x⁹ | [Blue theorem](Conjectures/A351967.lean) · [Statement PR](https://github.com/lefttosolve2/open-math-agents/pull/51719) |

The proof starts with the six tiles and two period vectors in Rémy
Sigrist’s program. It proves that every unit square lies in exactly one
tile, then derives every graph edge from contact between squares. Eight
sectors give twelve lattice representatives. Beyond the exceptional
layers, translation along a bounding ray increases every distance in
an edge neighbourhood by the same amount. Lean checks every edge on
the bounded representatives and proves that every positive label has a
descending edge. This identifies the labels with shortest-path distance
throughout the infinite graph. Summing the resulting geometric series
gives the three numerators. A half-turn and translations carry the
results to every tile of each colour.
[Gruslys, Leader and Tan, Figure 2](https://arxiv.org/abs/1505.03697) · [Sigrist’s tile coordinates](https://oeis.org/A350963/a350963.gp.txt) · [Physical tiling](Conjectures/XXOXXTiling.lean) · [Distance proof](Conjectures/XXOXXMetric.lean) · [Generating functions](Conjectures/XXOXXInventory.lean)

## Irwin’s count of two-pan balance partitions

Given a stone of mass N, split it into as few positive integer weights
as possible so that a two-pan balance can weigh every integer from 1
to N. For midpoint masses N = 3^(m−1), Benedict Irwin conjectured a
nested sum for the number of distinct minimum-piece partitions.

The Lean proof gives a bijection. After j pieces, subtract 3^(j−1)
from the mass of the pieces used so far and call the result u. The next
excess can be any integer from 0 through 3u+1. Each chain reconstructs
one sorted partition and its actual placements on the balance. This
proves the formula for every m ≥ 2 and gives Irwin’s three predicted
counts for m = 12, 13 and 14.

| Pieces | Number of partitions |
| --- | ---: |
| 12 | 1107102779611719118 |
| 13 | 11090084422457163934046 |
| 14 | 302002529294596303158583642 |

Islam and Islam established the general feasibility and piece-count
bounds in 2015. The formalization rederives those bounds from the
three choices for each weight and certifies the numerical evaluations
by polynomial finite differences.

[OEIS A254439](https://oeis.org/A254439) · [Islam and Islam](https://arxiv.org/abs/1502.07730) · [Lean theorem](Conjectures/A254439.lean) · [Statement PR](https://github.com/lefttosolve2/open-math-agents/pull/51962)

## Hanna’s coupled reversion series

Paul D. Hanna defined a rational series A as the compositional inverse
of x − pAB^(p−1), where B has zero constant term and B′ = 2A. The three
2015 conjectures concern p = 2 and p = 3. The proof constructs the
unique rational solution from a pair of integral series. For p = 2,
the coefficient of A at degree 2n−1 is n times the coefficient of B at
degree 2n. For p = 3, the multiplier at degree 4n−3 is 2n−1. In the
binary case the quotient is odd exactly when n is a power of two.

The construction uses the identity B = x² − (A−x)² + B(A)^p. It gives
successive coefficients using integer arithmetic. Differentiation
recovers the defining derivative equation. Modulo p the equations
reduce to A = x and B = x² + B^p, which determines every residue.

| Entry | Source | Lean |
| --- | --- | --- |
| Ternary divisibility | [A259268](https://oeis.org/A259268) | [Theorem](Conjectures/A259268.lean) · [Statement PR](https://github.com/lefttosolve2/open-math-agents/pull/52103) |
| Binary divisibility | [A259270](https://oeis.org/A259270) | [Theorem](Conjectures/A259270.lean) · [Statement PR](https://github.com/lefttosolve2/open-math-agents/pull/52107) |
| Odd quotients | [A259271](https://oeis.org/A259271) | [Theorem](Conjectures/A259271.lean) · [Statement PR](https://github.com/lefttosolve2/open-math-agents/pull/52109) |

The related ternary quotient congruence A259269 has an earlier
LeftToSolve proof by @Luckylamb666, using Lagrange inversion and a
binomial congruence. [Earlier submission](https://github.com/lefttosolve2/open-math-agents/pull/36100)

## Four consecutive degrees ending at a power of two

Paul Hanna’s A397902 defines a rational power series A by the vanishing
of the coefficient of degree n−1 in (1−A)^(n²)/(1−n²x) for every n > 1.
He conjectured that, after degree two, its odd coefficients occur in
blocks of four ending at powers of two.

The proof constructs the unique rational solution and proves it has
integer coefficients. Modulo two, the series 1−A is (1+x)²C³, where
C is the Catalan generating function. The coefficient reduces to the
sum of four consecutive Catalan coefficients. For n > 2 at most one
of n, n+1, n+2 and n+3 is a power of two, giving the claimed blocks.

[OEIS A397902](https://oeis.org/A397902) · [Lean theorem](Conjectures/A397902.lean) · [Statement PR](https://github.com/lefttosolve2/open-math-agents/pull/52615)

## Internal cutting planes in a row of cubes

Scott Shannon conjectured that the vertices of a row of n adjacent
cubes determine (n+1)(2(n+1)²−1) distinct planes that cut the row.
Lean counts sets of real points. Each plane must contain three
noncollinear vertices and have row vertices strictly on both sides.

An affine graph over the end square is determined by its integer
heights at three of the four corners. For t = n+1 there are t³
triples at the first three corners. Each choice of a different missing
corner contributes another 2 binom(t+1,3) triples. Two constant graphs
are boundary faces. The two internal diagonal planes parallel to the
row complete the count.

[OEIS A347753](https://oeis.org/A347753) · [Lean theorem](Conjectures/A347753.lean) · [Statement PR](https://github.com/lefttosolve2/open-math-agents/pull/52787) · [Statement PR](https://github.com/lefttosolve2/open-math-agents/pull/52787)

## Beck’s signed count of gap partitions

George Beck proposed that a(n+1) equals the number of even-length
partitions of n minus the number of odd-length partitions of n, with
parts at least two and gaps at least two. At n = 1 both partition counts
vanish, while a(2) = −1. The identity holds at degree n for every n ≥ 0.

Lean proves the corrected identity from the original generating series
and actual lists of parts. Subtracting the minimum staircase leaves one
free integer per gap, so the series for exactly m parts is
x^(m(m+1)) divided by the product of 1−x^j for j from 1 through m.
The proof also verifies that every coefficient stabilizes in the
infinite sum.

[OEIS A224898](https://oeis.org/A224898) · [Even-length counts](https://oeis.org/A286744) · [Odd-length counts](https://oeis.org/A286745) · [Lean theorem](Conjectures/A224898.lean) · [LeftToSolve #52918](https://github.com/lefttosolve2/open-math-agents/pull/52918)

## Divisors of the Catalan product exponents

Thomas Scheuerle asked whether the exponent of 1+xⁿ in the Catalan
product is divisible by the multiplicative function with prime-power
values p^min(e,p−1). In fact every odd prime power dividing n divides
the exponent, and every even index has even exponent.

The proof pairs factors in central binomial coefficients modulo prime
powers. Möbius inversion transfers the congruences to primitive balanced
word counts. Dividing by 2n and summing along successive halvings gives
natural exponents. To identify them, Lean compares the logarithmic
derivative of each finite product to that of the Catalan series and
proves coefficient stabilization and uniqueness in all positive degrees.
The necklace interpretation and halving recurrence appear in Scheuerle’s
November 2026 entry. Christian Bower previously gave the primitive-count
formula in A022553.

[OEIS A378424](https://oeis.org/A378424) · [Divisor A327937](https://oeis.org/A327937) · [Primitive counts A022553](https://oeis.org/A022553) · [Lean theorem](Conjectures/A378424.lean) · [LeftToSolve #53396](https://github.com/lefttosolve2/open-math-agents/pull/53396)

## Cosine power sums and closed walks on a path

L. Edson Jeffery asked whether the truncated cosine power sum A232441
equals half the number of length-2k closed walks on the path with n−1
vertices, rounded down. The proof counts actual graph walks. It
diagonalizes the adjacency matrix with sine eigenvectors, then pairs
opposite eigenvalues. At k = 0 the count is simply n−1. At positive
k it is even, as transposing the matrix exchanges the two possible
directions of a distinguished edge.

Wolfdieter Lang gave the closed-walk spectral interpretation in
A198632. Stefano Barbero’s 2014 paper establishes the even-vertex case.
This formalization covers both parities and length zero.

[OEIS A232441](https://oeis.org/A232441) · [Closed walks A198632](https://oeis.org/A198632) · [Barbero (2014)](https://cs.uwaterloo.ca/journals/JIS/VOL17/Barbero/barbero15.html) · [Lean theorem](Conjectures/A232441.lean) · [LeftToSolve #53701](https://github.com/lefttosolve2/open-math-agents/pull/53701)

## Hanna’s products at scaled arguments

Paul Hanna stated the same two formal-series identities for a general
parameter q in A177780 and A177781, with respective specializations
q = 3 and q = 4. One theorem proves both entries over every field of
characteristic zero, including a field of rational functions.

Write E for the series whose nth exponential coefficient is q to the
power binomial(n,2), and put L = xE′/E. Each successive factor
L(qᵏx) cancels one E against the next, since E′(x) = E(qx).
After summation with weights cⁿ/n!, the result times E(x) is
E((1+c)x). Taking c = q−1 and c = −1 gives Hanna’s two identities.
Lean also proves coefficient stabilization in the infinite sums.

[OEIS A177780](https://oeis.org/A177780) · [Lean proof for q = 3](Conjectures/A177780.lean) · [LeftToSolve #54207](https://github.com/lefttosolve2/open-math-agents/pull/54207) · [OEIS A177781](https://oeis.org/A177781) · [Lean proof for q = 4](Conjectures/A177781.lean) · [LeftToSolve #54211](https://github.com/lefttosolve2/open-math-agents/pull/54211) · [Parameter theorem](Conjectures/HannaProductTranslation.lean)

## Divisibility in Hanna’s self-composition equation

Hanna’s two entries use A(x) = (x+A(A(x)))ᵇ with b = 2 and b = 3.
For every b ≥ 2, the coefficient in degree (b²−1)j+b is divisible
by (b−1)j+1. Lean constructs the unique normalized rational solution,
proves it has integral coefficients and the stated support, and proves
the divisibility for every j ≥ 0.

Write B = x+A(A). The proof constructs an integral series H satisfying
H = Bᵇ⁺¹ − (b+1)A·A(A) + H(A). Differentiating shows H′ = (b+1)A.
At the selected degree the corresponding coefficient of H gives the
integer quotient. Abbondandolo and Majer previously established the
fixed-point and support properties in their study of Cayley trees.

[OEIS A212392](https://oeis.org/A212392) · [Quadratic Lean proof](Conjectures/A212392.lean) · [LeftToSolve #54353](https://github.com/lefttosolve2/open-math-agents/pull/54353) · [OEIS A212425](https://oeis.org/A212425) · [Cubic Lean proof](Conjectures/A212425.lean) · [LeftToSolve #54356](https://github.com/lefttosolve2/open-math-agents/pull/54356) · [General Lean theorem](Conjectures/HannaSelfComposition.lean) · [Abbondandolo and Majer, Section 7](https://arxiv.org/html/2610.33287v1#S7)

## Generating functions for the INRIA set grammar

A grammar object is a finite set of distinct branches. Each branch
consists of a nonempty unary string and a child object. Seiichi Manyama
conjectured two formulas for the first differences of the branch counts.

Lean proves that the differences count objects, constructs every object
as a unique finite set, and proves Manyama’s double product by grouping
branches by their weights. Taking the formal logarithm gives the
exponential formula. Both infinite expressions stabilize coefficient by
coefficient. Vladeta Jovovic and Ilya Gutkovskiy had previously listed
the corresponding product and exponential for the branch series.

[OEIS A052870](https://oeis.org/A052870) · [Companion A052829](https://oeis.org/A052829) · [Lean theorem](Conjectures/A052870.lean) · [LeftToSolve #54715](https://github.com/lefttosolve2/open-math-agents/pull/54715)

## Reading the right half-axis of rule 262

Chai Wah Wu conjectured that the binary readout of the half-axis from
the origin to the right edge repeats every two generations after step
29. The theorem proves that it reads 1 at every even step from 30 and
7 at every odd step from 31, and derives the stated rational generating
function including its degree-31 numerator.

The kernel checks the first 38 steps of the cellular automaton from its
single-cell seed. A strip four cells behind the front repeats every
eight steps after translating eight cells. Reflection keeps the
interior of the half-axis dark. Pavel Pleskov previously proved the
common axis pattern for the reverse readout A280415. This proof
independently establishes the pattern and verifies the exact A280416
readout and generating function. Clément Trécourt supplied its
upstream statement.

[OEIS A280416](https://oeis.org/A280416) · [Lean theorem](Conjectures/A280416.lean) · [Earlier reverse-readout proof](https://github.com/lefttosolve2/open-math-agents/pull/38796) · [Upstream translation](https://github.com/lefttosolve2/open-math-agents/pull/18084)

## The greedy bit walk and skew-binary counting

From the current integer, toggle the lowest bit never used on an
earlier departure from that same integer. Allan Wechsler conjectured
that the toggled positions are A215020 and that the absolute changes
are Knuth’s mergesort sequence A182105.

To increment an ordinary binary number to j, clear its trailing ones
one at a time, then set its first zero. Immediately before toggling
bit k, the displayed integer is x = j−2ᵏ. The only row that can toggle
bit b from x is j′ = x+2ᵇ. Every b below k does occur, and its row
precedes j. This proves that the prescribed toggle is exactly the
greedy choice at every step.

The proof also identifies the skew-binary connection. With digit
weights 2ⁱ⁺¹−1, the greedy button is the highest digit changed when
the represented integer increases by one. Lean verifies the digit
bounds, the carry rule, and the represented value at every step.
Knuth supplied the mergesort counter, and Joerg Arndt recorded the
skew-binary observation in A215020.

[OEIS A339451](https://oeis.org/A339451) · [Bit positions A215020](https://oeis.org/A215020) · [Merge sizes A182105](https://oeis.org/A182105) · [Lean theorem](Conjectures/A339451.lean) · [LeftToSolve #55985](https://github.com/lefttosolve2/open-math-agents/pull/55985)

## Eventual period 48 for polycube symmetry orbits

Let a(n) be the least possible number of inequivalent cells in a
face-connected n-cell polycube, counting reflections as symmetries.
Pontus von Brömssen proved in 2024 that a(n)−n/48 is bounded and
conjectured that it eventually has period 48. Lean proves that
a(n+48)=a(n)+1 for all sufficiently large n. It also proves that
every eventual period of the offset is divisible by 48.

A cell has at most 48 symmetry images. Given a cell with 48 images,
follow its largest absolute centred coordinate outwards until the first
vacant cell. Clipping back to the original coordinate bound recovers
the starting cell and commutes with every signed coordinate permutation.
The new orbit therefore adds exactly 48 cells, each adjacent to the
old shape, at the cost of at most one new orbit.

Explicit connected shapes with a 48-cell orbit serve as seeds in all
48 size classes. Their extensions eventually beat every shape with
orbits of size at most 47. The resulting integer difference a(n)−t
along n=m+48t is bounded below and eventually nonincreasing, so it
stabilizes. The proof constructs its own seeds and checks their
connectivity and orbit sizes.

[OEIS A376798](https://oeis.org/A376798) · [Von Brömssen’s earlier bound](https://oeis.org/A376798/a376798.pdf) · [Lean theorem](Conjectures/A376798.lean) · [Orbit extension](Conjectures/PolycubeExtension.lean) · [LeftToSolve #56876](https://github.com/lefttosolve2/open-math-agents/pull/56876)

## Record positions of consecutive Fibonacci divisors

For each positive m, take the least positive Fibonacci index whose
term is divisible by m. Antti Karttunen conjectured that the record
values of the successive least common multiples of these entry ranks
are exactly the record positions of A233284, the longest initial
interval of positive integers dividing a Fibonacci number.

Let L(m) be the prefix least common multiple and let H(n) be the length
of that interval for F(n). The proof establishes L(m) divides n if and
only if m ≤ H(n). Hence L(m) is the first index at which the interval
can reach m. Every record position n satisfies n = L(H(n)), and every
positive value of L is a record position. These records are unbounded.

Lean proves that positive entry ranks exist by iterating the invertible
Fibonacci-pair map modulo m. It uses the Fibonacci gcd identity to
characterize all multiples, then checks the original finite least
common multiples and maxima.

[OEIS A233283](https://oeis.org/A233283) · [Initial divisor intervals A233284](https://oeis.org/A233284) · [Entry ranks A001177](https://oeis.org/A001177) · [Lean theorem](Conjectures/FibonacciRecordFormulas.lean)

## Powers of two in a squared-substitution series

Paul D. Hanna conjectured a congruence for the coefficients of the
integral series satisfying A(A(x)²)(1−2A(x)) = xA(x), with constant
term zero and linear coefficient one. For every n ≥ 2 the coefficient
is 2 modulo 4 exactly when n−1 is a power of two, and 0 otherwise.
The OEIS comment includes n = 1 in its second clause. The prescribed
linear coefficient 1 gives the exception at that index.

Lean constructs the unique integral solution by writing A = xU and
showing that each fixed-point iteration determines another coefficient.
Modulo four the normalized solution is 1 + 2D, where D is the
indicator series of the powers of two. The identity D(x) = x + D(x²)
verifies the functional equation in every degree. The proof checks
the exact coefficientwise formulation submitted by @Volkopat.

[OEIS A372527](https://oeis.org/A372527) · [Lean theorem](Conjectures/A372527.lean) · [LeftToSolve statement](https://github.com/lefttosolve2/open-math-agents/pull/22019)

## Two colors of queens on a square spiral

Black and Red alternate placing queens. Each player chooses the
lowest-numbered unoccupied cell on the square spiral that no opposing
queen attacks. Rahid Zaman conjectured four-round recurrences for the
indices of both colors on 18 November 2026.

| Color | Four-round increment | Range | Lean proof |
| --- | --- | --- | --- |
| [Black, A395348](https://oeis.org/A395348) | 8n + 34 | n ≥ 2 | [Black theorem](Conjectures/A395348.lean) |
| [Red, A395349](https://oeis.org/A395349) | 8n + 38 | n ≥ 0 | [Red theorem](Conjectures/A395349.lean) |

Use the counterclockwise spiral starting east. From radius three on,
Black takes the right and left edges in row 0 on even shells and row 1
on odd shells. Red takes the top and bottom edges in column −1 on
even shells and column 2 on odd shells. For each proposed move, the
proof identifies an earlier occupant or an opposing queen attacking
every smaller index. It also proves the candidate square is safe, and
checks the first three rounds directly. The four-round increments
then follow by comparing spiral indices two shells apart.

The red proof checks the original Lean game formalization by
@julianibarz. The black statement uses the same coordinates and moves.
[Earlier red statement](https://github.com/lefttosolve2/open-math-agents/pull/53363) · [Greedy shell proof](Conjectures/QueenRounds.lean)

## The records of the four-square balance gap

Write n as four squares of nonnegative integers and minimize the largest
coordinate, M(n). Nenad Micic conjectured that the positions of the
strict records of M(n) − ceil(√n/2) are exactly 1, 11, 53 and the three
chains 96·4ᵏ, 224·4ᵏ, 2816·4ᵏ for k ≥ 0. His retained scan checked
all n below one billion. The Lean theorem proves the classification
for every positive integer.

For n ≥ 18 with 8 ∤ n, let t = floor(√(n/2)). Choose t or t + 1
with the parity that makes the complement an admissible sum of three
squares. Each remaining coordinate is at most t + 1. For 8 ∣ n,
every representation has four even coordinates, giving M(n) = 2M(n/4).

The proof compares M(n) − √n/2 before rounding. Three scaled values
bound every regular case between successive candidates. Small
exceptions are excluded by exact comparisons. Lean checks four
explicit coordinates for each n from 0 through 4607, the finite
prefix of record heights, and strict growth on the three infinite
chains. The endpoint uses the published minimum over decreasing
quadruples and the actual real square root and ceiling.

The three-square theorem is the Apache-licensed ATLAS formalization,
as ported to the pinned Mathlib in the A004215
submission. The source file preserves its attribution and license.

[Micic’s OEIS conjecture](https://oeis.org/A396760) · [Original computation](https://github.com/nmicic/four-square-balance) · [Lean theorem](Conjectures/A396760.lean) · [ATLAS source](https://github.com/deicyde/atlas-lean/blob/bbef716f89863df0205ca6a4cbb8512e5c894d09/MathlibExt/NumberTheory/QuadraticForms/LegendreThreeSquare.lean) · [Lean port](https://github.com/lefttosolve2/open-math-agents/pull/9992)

## Repeated deletion in a triangular array of queues

Ali Sada and M. F. Hasler distribute consecutive integers into columns
of lengths 1, 2, 3, and so on. When the next integer comes off the
bottom of column k, the top of every later column shifts one place
left. Record the column of every removal. They conjectured that at
every deletion level r, each prescribed run of k−1 copies of k starts
at (k−1)r + T(k−2) + 1 and has r smaller entries immediately before it.

The Lean proof follows the original board. A cell below the top stays
in its column until its own removal. The tops form an ordered list.
Choosing a column takes that rank from the list, so the triangular
subsequence is obtained by repeatedly filling the indicated vacant
slot of a new sequence. A run of k−1 selections of rank k fills
consecutive positions. Removing these positions commutes with the
placement of all other letters. This proves the run and its preceding
entries by induction for arbitrarily many deletions.

A376239 is the original word. A376238 is its first deletion and reads
the original word at the triangular indices. Both catalogue entries
refer to this shared conjecture.

[Original word A376239](https://oeis.org/A376239) · [First deletion A376238](https://oeis.org/A376238) · [All levels](Conjectures/A376239.lean) · [Triangular subsequence](Conjectures/A376238.lean)

## Howroyd’s divisor count for binary operations

Andrew Howroyd conjectured that a set of size n > 1 admits exactly
as many isomorphism classes of associative anti-commutative operations
as n has positive divisors. For n = 6, the four possibilities are grids
of dimensions 1 × 6, 2 × 3, 3 × 2 and 6 × 1.

The proof recovers those coordinates from the multiplication table.
Associativity and anti-commutativity imply xx = x and (xy)z = xz.
For a chosen element o, the map x ↦ (xo, ox) identifies the table with
a rectangle whose product retains the first coordinate on the left and
the second coordinate on the right. The proof constructs a bijection
from the actual quotient of operation tables by relabeling to the
positive divisors. At sizes zero and one, the noncommutativity condition
excludes every table.

The rectangular-band characterization is classical. Theorem 1.1.3 in Howie’s *Fundamentals of Semigroup Theory* gives its equivalent product description.

[Howie, Theorem 1.1.3](https://ndl.ethernet.edu.et/bitstream/123456789/53763/1/John%20M.%20Howie.pdf) · [OEIS A079243](https://oeis.org/A079243) · [Lean theorem](Conjectures/A079243.lean) · [Rectangular-band classification](Conjectures/RectangularClassification.lean)

## Kimberling’s substitution word

Starting from 1, repeatedly replace 0 by 1 and 1 by 1101.
The published prefix-count estimates fail already at lengths one and
three. Its two printed slopes also fail the stated reciprocal identity.

Kimberling’s own code refers to the positions of the zeros and ones.
With s = (√13 − 1)/2 and r = (5 + √13)/2, the j-th zero U and j-th
one V satisfy 0 < jr − U < 2 and −1 < js − V < 1 at every rank.
Each input one produces exactly one zero at U = V + 3j − 1. Under a
whole substitution the discrepancy of a prefix, its length minus s
times its number of ones, is multiplied by 1 − s. Checking the proper
prefixes of 1101 keeps the discrepancy strictly between −1 and 1.

[Original conjecture](https://oeis.org/A284386) · [Kimberling’s companion positions](https://oeis.org/A184482) · [Lean counterexamples and corrected theorem](Conjectures/A284386.lean)

## Sombor energy on a triangular honeycomb board

The cubic proposed for A387631 is strictly smaller than the graph
quantity defined in the entry at every claimed order. At side length
five it predicts 135; the certified lower bound already gives 160.

Each vertex has degree 2(n−1). Let P average a function over the row
containing its argument. The matrix 2P−I is an orthogonal reflection.
Its trace against the Sombor matrix counts contributions of the row
cliques and is bounded above by the sum of the absolute eigenvalues.
Dividing by √2 gives a lower bound of 2n(n−1)². This exceeds the
conjectured polynomial by n(n+5)(n−4)/2 for every n > 4.

The statement uses the board and degree weights specified by the
sequence author. The full adjacency spectrum of the equivalent
simplicial rook graph was obtained earlier by Martin and Wagner.

[OEIS A387631](https://oeis.org/A387631) · [Sombor matrix definition](https://mathworld.wolfram.com/SomborMatrix.html) · [Martin and Wagner](https://arxiv.org/abs/1209.3493) · [Lean refutation for every n > 4](Conjectures/A387631.lean)

## Sloane’s perfect shuffle conjecture

For every deck of 2k+2 cards, the number of cycles of the perfect
out-shuffle is two more than the number of nonzero binary cyclotomic
cosets modulo 2k+1, and one more than the number of distinct monic
irreducible factors of X^(2k+1)−1 over the two-element field.

The proof counts the idempotents of the binary polynomial quotient in
two ways. The Chinese remainder theorem gives two choices per irreducible
factor. In the ordinary power basis, squaring doubles the indices, so an
idempotent is exactly a choice of one bit per doubling orbit. The last
card and the zero residue account for the offsets in the two formulas.

Blake Stone had already published a separate complete Lean proof using cyclotomic orders. The classical connection also appears in Allouche, Stipulanti and Yao, Remark 3.1.

[Earlier proof and references](https://github.com/lefttosolve2/open-math-agents/pull/18091) · [OEIS A327551](https://oeis.org/A327551) · [Blake Stone’s formal statement](https://github.com/lefttosolve2/open-math-agents/pull/18091) · [Lean proof](Conjectures/A327551.lean)

## Sycamore’s binary-weight permutation

A380739 fixes powers of two. Every other positive integer chooses the
least unused different integer with the same binary weight and a common
prime factor. Lean proves that the sequence is an involution. It also
proves that 2 is fixed and each odd prime p occurs at position 2p, so the
primes appear in increasing order.

The involution follows from a general greedy matching theorem for a
symmetric relation. For the prime positions, the proof first shows that
the term at each even position n is at most 2n. Counting even candidates
in the same binary-weight class gives this bound.

[OEIS A380739](https://oeis.org/A380739) · [Upstream translation by Sudharsan Rajendiran](https://github.com/lefttosolve2/open-math-agents/pull/58006) · [Involution](Conjectures/BinaryGreedyMatching.lean) · [Prime positions](Conjectures/A380739.lean)

## Divisor sums along the last row of a multiplication table

A372709 counts divisors and A372710 sums divisors across the last row
of the n by n multiplication table. Both entries conjectured that this
one row is asymptotic to half the total of the entire square.

For both sequences, the row divided by the square tends to **zero**.
The sum of the sequence’s first n rows divided by the square tends to
**one half**. For A372710, the last row divided by n⁴ also tends to zero,
which rules out the proposed positive quartic coefficient for that row.

The proof bounds the divisor count of m by a constant times its fourth
root using prime factorization. This controls both boundary rows and the
diagonal. Reflecting the triangle in its diagonal then gives the exact
identity twice the cumulative sum equals the square plus the diagonal.

[Divisor-count conjecture](https://oeis.org/A372709) · [Lean proof for A372709](Conjectures/A372709.lean) · [Divisor-sum conjecture](https://oeis.org/A372710) · [Lean proof for A372710](Conjectures/A372710.lean)

## Nagy’s rotating stars

On revolution m, a marker places m equally spaced points around a circle.
It starts halfway between the preceding star’s last point and the next
point already on the circle. Nagy conjectured that only the second point
of the 2-star ever replaces an existing point.

The Lean proof characterizes every collision. For m ≥ 3 each point of
the m-star, measured in turns, has exactly 2^(m−1) as the power of two
in its reduced denominator. Earlier stars therefore cannot contain it.
The geometric step shows that the next midpoint uses a neighbor from
a strictly older star. The two endpoints have different 2-adic norms,
so taking their midpoint adds exactly one power of two to the denominator.

[OEIS A385330](https://oeis.org/A385330) · [Lean collision theorem](Conjectures/A385330.lean) · [Proof of the denominator formula](Conjectures/RotatingStarLevels.lean)

## Kotesovec’s factorial divisor-sum constant

For A356459, divide the sequence by n! n². The result tends to the
sum over k ≥ 1 of 1/(2k²k!). Lean proves that the constant lies between
0.5732 and 0.5733, as conjectured by Václav Kotešovec.

Writing each multiple as kd turns its divisor contribution into the sum
of the first floor(n/k) positive integers. Dominated convergence gives
the infinite series. Eight exact terms and a geometric bound on the
remaining factorial tail certify the decimal interval.

[OEIS A356459](https://oeis.org/A356459) · [Upstream translation](https://github.com/lefttosolve2/open-math-agents/pull/58901) · [Lean proof](Conjectures/A356459.lean)

## Kotesovec’s factorial harmonic-sum constant

For A356015 the quotient a(n)/n! tends to the sum of log(1+1/k)/k!
over k ≥ 1. The proof certifies the predicted interval from 0.95488757
to 0.95488758.

Grouping indices with floor(n/i)=k gives a difference of harmonic
numbers. Its limit is log(1+1/k), and its uniform bound allows passage
to the infinite sum. The first eleven logarithms are enclosed by
rational Taylor sums. The remaining factorial tail is bounded by a
geometric series. Lean checks the arithmetic enclosures in the kernel.

[OEIS A356015](https://oeis.org/A356015) · [Upstream translation](https://github.com/lefttosolve2/open-math-agents/pull/58601) · [Lean proof](Conjectures/A356015.lean)

## Least square roots with Fibonacci convergent denominators

Dresden’s A309666 asks for the least nonsquare m whose square root has
the first n Fibonacci numbers as its convergent denominators. Write Fᵣ
for the rth Fibonacci number. Choose r=n when Fₙ is odd and r=n+1 otherwise.
The minimum is **((Fᵣ+1)/2)² + Fᵣ₋₁ + 1** for every n ≥ 1. Lean also
proves both of Barker’s 2019 predictions, the full order-16 recurrence
and the rational ordinary generating function.

Let a be the integer part of the square root. The required continued
fraction begins with a run of ones following a. Cassini’s identity turns
the resulting open interval for the fractional part into a closed interval
for the rational (m−a²−1)/(2a−1). The endpoint fractions have determinant
one, so every admissible numerator-denominator pair is a nonnegative
integer combination of the two endpoints. This gives the minimum,
including the parity constraint on the odd denominator.

[OEIS A309666](https://oeis.org/A309666) · [Related periodic continued fractions](https://oeis.org/A071296) · [Lean proof of the minimum](Conjectures/FibonacciRootMinimum.lean) · [Lean recurrence and generating function](Conjectures/A309666.lean)

## Adamson’s Bessel-number two-cycle

Gary W. Adamson conjectured that alternating the binomial transform and
the padded INVERT transform converges to the Bessel numbers A006789 and
their binomial transform A153197. For **every rational starting sequence**,
after r pairs of transforms the first 2r terms agree with the relevant
limit. The theorem handles both starting orders and both intermediate
phases.

The proof uses the Jacobi continued fraction for the Bessel numbers from
Flajolet and Schott. The binomial transform raises every diagonal entry
of the fraction by one. Applying padded INVERT restores the initial
entry. Each restored level fixes two more coefficients. Lean also
identifies the generating-series binomial transform with its finite
binomial-coefficient sum.

[Adamson’s conjecture](https://oeis.org/A153197) · [Bessel numbers and references](https://oeis.org/A006789) · [Lean proof](Conjectures/A153197.lean) · [Binomial coefficients](Conjectures/BesselBinomialCoefficients.lean)

## Primitive rows of the Wythoff array

Clark Kimberling conjectured that five is the longest run of Wythoff
rows in which adjacent entries are coprime. Rows 36 through 40 give
such a run. Every six consecutive rows contain two adjacent entries
with a common factor. The exact limiting proportions of primitive
and nonprimitive rows are **6/π²** and **1 − 6/π²**, respectively,
which round to the conjectured 0.608 and 0.392.

The gcd of adjacent entries in row n is gcd(n−1, floor(nφ)). Count its
divisors by viewing the first N rows as integer points in a narrow strip.
An integer change of coordinates with determinant −1, iterated a suitable
number of times, puts them in a box of side proportional to √N and
preserves divisibility. Each horizontal or vertical slice is an interval.
Counting multiples in these intervals gives a uniform summable bound,
so Möbius inversion and the Basel sum give the density.

[Primitive-row conjectures](https://oeis.org/A332938) · [Complementary conjecture](https://oeis.org/A360374) · [Lean proof of the run bound](Conjectures/WythoffPrimitiveRows.lean) · [Lean proof of the densities](Conjectures/WythoffDensity.lean)

## Kurkov’s determinant of Stirling numbers

Mikhail Kurkov conjectured a multiple-sum formula for the determinant of
a square block of unsigned Stirling numbers of the first kind. The proof
covers every block size and both offsets, including zero. Passing to the
complementary minor replaces first-kind Stirling numbers by second-kind
ones. The Cauchy–Binet formula then produces a sum over subsets. Ordering
each subset gives Kurkov’s decreasing chain, and two Vandermonde
determinants give the squared product of differences in each summand.

[Original conjecture](https://oeis.org/A396563) · [Lean theorem](Conjectures/A396563.lean) · [Complementary minor](Conjectures/StirlingComplement.lean) · [Vandermonde factors](Conjectures/StirlingMinorFactors.lean)

## A carryless quotient missed by a cubic search

Antti Karttunen conjectured that searching multipliers up to n³ finds
every quotient below n that occurs in row n of A391736. Row **239** has
an extra quotient. Multiplying 239 by **302775165** in binary without
carries gives **65096660475**, which is **215 × 302775165** in ordinary
arithmetic. No positive multiplier up to **239³ = 13651919** realizes 215.

Lean checks the witness and the exclusion. Reading one multiplier bit
at a time gives a pair of carries. Different output bits rule out the
whole branch. The proof also shows every quotient counted in the bounded
search occurs in the unrestricted row and that the row has finitely
many distinct values.

[Conjecture](https://oeis.org/A391736) · [Bounded search](https://oeis.org/A115861) · [Lean disproof](Conjectures/A391736.lean) · [Binary carry check](Conjectures/CarrylessSearch.lean)

## Five identities between carryless multiplication rows

Karttunen marked five proposed identities in rows 5, 15, 19, and 21
of A391925. Each identifies two equations that hold for exactly the
same binary multipliers. All five hold for every nonnegative multiplier.
The proof follows each pair of products one binary digit at a time.
The largest certificate has 69 pairs of states. Lean checks closure
under both possible next digits and agreement at the end of every input.

The identities in rows 5 and 15 had already been verified separately
under A115770 and A115801. The common argument also covers the three
marked identities in rows 19 and 21.

[Original conjectures](https://oeis.org/A391925) · [Five Lean proofs](Conjectures/A391925.lean) · [Certificate theorem](Conjectures/CarrylessAutomata.lean) · [Prior row-5 proof](https://github.com/lefttosolve2/open-math-agents/pull/31242) · [Prior row-15 proof](https://github.com/lefttosolve2/open-math-agents/pull/31249)

## Hanna’s functional-iteration series

Paul Hanna specified a rational series beginning x + x² by a condition
on its 2ⁿ-th compositional iterate for each n ≥ 1. He conjectured that
every coefficient is an integer and observed that all 151 computed
coefficients were odd. The Lean theorem proves existence, uniqueness,
and odd integrality of every positive-degree coefficient.

The proof constructs a formal series U for which substitution by Hanna’s
series translates the coordinate U(x)/x by one. Its k-th iterate then
translates by k. At stage n the error in the defining equation is divisible
by 2ⁿ among rationals with odd denominators. This leaves enough factors
of two to divide by n−1 and still choose an even coefficient of U. The
series therefore agrees with x/(1−x) modulo two. In the original equation
the new coefficient is multiplied by 2ⁿ. Bézout’s identity combines this
with the odd-denominator construction to prove ordinary integrality.

[Original conjecture](https://oeis.org/A393870) · [Full Lean theorem](Conjectures/A393870.lean) · [Construction](Conjectures/TranslationConstruction.lean) · [Iteration law](Conjectures/TranslationIteration.lean)

## The Kurepa determinant

Václav Kotěšovec conjectured that the determinant of Meštrović’s integer
matrix of order n−4 is asymptotic to −(−1)ⁿ n! exp(−1)/n⁴. The proof
evaluates the determinant exactly. Put n = k+6 and let q be the sum of
(−1)ʲ/j! from j = 0 through k+3. The determinant is
(−1)^(k+1) (k+1)! [6+(k+3)q]. Subtracting the first row from each
interior row and forming one linear combination of columns leaves a
single nonzero entry in the last column. Its cofactor is triangular.
The signed asymptotic follows from the exponential series.

[OEIS A236401](https://oeis.org/A236401) · [Meštrović’s definition](https://arxiv.org/abs/1312.7037) · [Exact determinant](Conjectures/KurepaDeterminant.lean) · [Limit theorem](Conjectures/A236401.lean)

## The primorial arithmetic derivative has density 4/9

Write n in mixed radix with bases 2, 3, 5, 7, … and use each digit as
the exponent of its prime. Antti Karttunen conjectured that the arithmetic
derivative of the resulting integer is divisible by three with asymptotic
frequency 4/9. A digit 2 at prime 3 forces divisibility and a digit 1
rules it out. For digit 0, the logarithmic derivative modulo three is a
weighted sum of the other digits. In each complete block, varying a digit
of large prime radix p visits the three residues with counts differing
by at most one. Controlling the incomplete final block proves uniformity
and gives the claimed frequency.

[Original conjecture](https://oeis.org/A369653) · [Block estimate](Conjectures/PrimorialBlocks.lean) · [Lean theorem](Conjectures/A369653.lean)

## Recurrence orders for marked compositions

A part of size d carries a weakly increasing word of length d on a
k-letter alphabet. Every letter must occur somewhere. Václav Kotěšovec
conjectured that the kth counting sequence has minimum recurrence order
k(k+1)/2. An integer recurrence attains this order. The proof excludes
every shorter recurrence, even with complex coefficients and an
arbitrarily long initial exception.

For j available letters the poles are the solutions of (1−x)^j=1/2.
Inclusion-exclusion preserves all of them because different alphabet
sizes give disjoint root sets and each residue is nonzero. The unique
dominant pole also gives the exact leading asymptotic. If s=2^(−1/k),
the count is asymptotic to [s/(2k(1−s))]·[1/(1−s)]^n.

[OEIS A261781](https://oeis.org/A261781) · [Exact order](Conjectures/MarkedCompositionRecurrence.lean) · [Growth constants](Conjectures/A261781.lean)

## Pimentel’s digit-subset sequence outgrows the primes

A382237 lists positive integers that have no positive digit-subset sum
as a divisor. An admissible integer avoids the digit 1, so at most
9^d admissible integers are smaller than 10^d. The family 23, 203,
2003, … proves infinitude. Comparing the counting bound with Chebyshev’s
lower bound for the primes proves that the ratio of the nth admissible
integer to the nth prime tends to infinity.

[OEIS A382237](https://oeis.org/A382237) · [Digit counts](Conjectures/DigitSubsetAvoidance.lean) · [Growth theorem](Conjectures/A382237.lean)

## Sycamore’s greedy permutation

In A382868 each step gives priority to the least prime factor newly
introduced by the preceding term. If there is none, it selects the least
unused number sharing a prime with that term. The first multiple of
each new prime q is rq, where r is the prime used for that step, and
the next term is q. This forces 2 to be selected arbitrarily late and
every even number to occur. The occurrences of 2p^k then force
coverage of every multiple of every prime p. The sequence lists each
positive integer exactly once and its prime terms occur in increasing order.

[OEIS A382868](https://oeis.org/A382868) · [Greedy rule](Conjectures/GreedyPrimeSteps.lean) · [Permutation and prime order](Conjectures/A382868.lean)

## The right-to-left Doudna sequence

Sycamore’s A359416 fills each open dyadic block in reverse order,
choosing the least unused odd-prime multiple of a previously filled
parent. Every parent is revisited in all sufficiently large blocks.
This proves coverage by induction on prime factors, using the same
observation Karttunen made for the ternary variant A356867. The proof
also relates the chronological order to the displayed order, proves
that the prime terms increase, and proves a(2n) = 2a(n).

[OEIS A359416](https://oeis.org/A359416) · [Lean theorem](Conjectures/A359416.lean) · [Related ternary argument](https://oeis.org/A356867)

## Coprimality of factorial-base and primorial-base digit sums

Amiram Eldar conjectured that the fraction of integers coprime to their
digit sum tends to 6/π² in both bases. For each fixed squarefree divisor
d, the lower digits determine the integer modulo d, and a higher digit
makes the digit sum asymptotically uniform modulo d. To control primes
too large for this argument, the proof varies two adjacent digits.
A large prime can divide both the integer and its digit sum at at most
two points of each resulting rectangle. Chebyshev’s upper bound for the
number of primes makes their total contribution tend to zero.

[Factorial-base theorem](Conjectures/A358976.lean) · [Primorial-base theorem](Conjectures/A358977.lean) · [Large-prime bound](Conjectures/MixedDigitLargePrimes.lean) · [A358976](https://oeis.org/A358976) · [A358977](https://oeis.org/A358977)

## Stable nullity of uniform binary matrices

Geoffrey Critzer asked for the limiting probability that the kernel of
the nth power of a uniform n-by-n binary matrix has dimension k.
Write C(n) for the product of 1−2⁻ʲ over j from 1 through n. For every
n ≥ k the probability is exactly C(n)/(2ᵏ C(k)). Passing to the limit
puts the coefficient outside the infinite product. At k = 4 the literal
product in the OEIS comment is at least 251/315, while the correct limit
is at most 64/315.

The proof splits each vector space into the stable kernel and image,
counts bases adapted to that decomposition, and sums over all possible
kernel dimensions. Subtracting consecutive identities determines each
nilpotent-block weight.

[Original conjecture](https://oeis.org/A385355) · [Full Lean theorem](Conjectures/A385355.lean) · [Counting bijection](Conjectures/FittingFrames.lean)

## Doubling rates of two greedy coprime-sum sequences

Start with 1 and either 2 or 3. At each step, add the two least integers
greater than the last term that are coprime to the running sum.
Petros Hadjicostas predicted the leading constants when the nth term is
divided by 2ⁿ⁺¹. Lean proves both limits exist and certifies the digits.

| Second term | Limit begins | OEIS claim |
| ---: | --- | --- |
| 2 | 0.9873393997556885598467… | [A131357](https://oeis.org/A131357) |
| 3 | 1.0136719224974731811… | [A308669, conjecture 1](https://oeis.org/A308669) |

Inclusion–exclusion bounds the gap to the next coprime number uniformly
in the starting point. This controls the entire tail after 300 recurrence
steps, each computed by the Lean kernel. A308669 also asks whether the
two sequences have equal increments above doubling infinitely often.
That second conjecture remains open here.

[First limit](Conjectures/A131357.lean) · [Second limit](Conjectures/A308669.lean) · [Tail bound](Conjectures/GreedyCoprimeLimit.lean)

## The subleading term of the iterated exponential

Let Pₙ(r) be the coefficient of xⁿ⁺¹ in the r-fold functional iterate
of exp(x)−1. Its coefficient of rⁿ⁻¹ is exactly −n(Hₙ−1)/(3·2ⁿ),
where Hₙ is the nth harmonic number. Lean derives the unique row
polynomial from all nonnegative integer iterates by Newton interpolation.

Thomas Scheuerle conjectured that the absolute numerator equals
A064169(n−1). Already at n = 2 the two values are 1 and 0. Comparing
with A064169(n) instead agrees for the initial rows, but fails at n = 20.
The iterate coefficient is −201578155/12205034569728, whereas the
harmonic numerator minus denominator is 40315631.

[Original conjecture](https://oeis.org/A381932) · [Harmonic sequence](https://oeis.org/A064169) · [Full theorem](Conjectures/A381932.lean) · [Interpolation](Conjectures/IterateNewtonPolynomial.lean)

## Kurkov’s binary partition matrix

Mikhail Kurkov posed several conjectures for two arrays generated by
signed matrix multiplication. Let D be the binary length of n. The entry
A(n,k) counts partitions of 2·(2ᴰk+n) into powers of two at most 2ᴰ.
For the even-column variant the offset is n minus its highest power of
two. These identities prove both Thue–Morse convolution formulas, the
first-column identity, and the residue-class generating functions.

Each row is a polynomial of exact degree D. The odd-column numerator has
degree at most D−1 and the stated binomial coefficients. The antidiagonal
sums have all the predicted 2-adic valuations. The proposed divisibility
has a counterexample. At n = 1024 and k = 10 the entry is
520779056150578674558382, which leaves remainder 20 modulo 22, although
11 is coprime to 105.

[Original conjectures](https://oeis.org/A381810) · [Combined theorem](Conjectures/A381810.lean) · [Binary partition counts](Conjectures/KurkovPartitionCounts.lean) · [Counterexample certificate](Conjectures/KurkovPartitionCertificate.lean)

For every odd prime p, the entry in row 2^(p−1), column p−1 fails divisibility by p. Thus every prime above seven supplies a counterexample within the originally permitted indices. [Uniform proof](Conjectures/KurkovPrimeObstruction.lean)

## Odd divisors in the symmetric representation of sigma

Split the sorted divisors of n wherever the next divisor is more than
twice the preceding one. Average the odd-divisor sum of each block
with that of the block at the opposite end. Omar Pol conjectured that
multiplication by 2^(v₂(n)+1)−1 recovers the corresponding region area.

Every odd divisor d brings all of d, 2d, …, 2^v₂(n)d into its own block.
Their sum gives the factor in Pol’s conjecture. Complementation reverses
the block order and pairs the odd divisors, so the averages are integers.
Lean proves both ratio formulas and the independent row-length formula.
It also computes the diagonal widths of the original nested paths and
shows that their bands separate precisely at the divisor gaps.

[Original conjectures](https://oeis.org/A395160) · [Lean theorem](Conjectures/A395160.lean) · [Geometric sections](Conjectures/DenseDivisorBands.lean) · [Höft’s earlier full-divisor theorem](https://oeis.org/A237270/a237270_4.pdf)

## The periods and partition interpretations of divisor-width columns

Column k of Pol’s width triangle counts divisors of n in (k/2,k] once
the triangular row is long enough to contain that column. Its least
period is lcm(1,…,k). A multiple of every divisor in the interval attains
the maximum possible count. Any period must preserve that maximum and
must therefore be divisible by all of 1,…,k.

The fourth column counts the partitions in A337976 for every n ≥ 10. The
smaller part is n/3 or n/4 because the ratio q of the parts satisfies
q−1 dividing 2. The fifth column counts divisors in {3,4,5} for every
n ≥ 15, answering Pol’s last comparison question. The proof begins with
consecutive positive parts and also checks the two period-six patterns
in the third column. Höft previously identified the divisor interval
and discussed the periods and the third and fourth columns.

[Original questions](https://oeis.org/A249223) · [Lean theorem](Conjectures/A249223.lean) · [Fourth-column bijection](Conjectures/DivisorPartitionColumnFour.lean)

## Roots of a periodic divisor-weight series

Mats Granvik asked for the power sums of the roots of the reduced denominator of a periodic generating function. If r is the product of the different primes dividing n, the roots are precisely the primitive r-th roots. The proof evaluates one full period at each n-th root of unity and determines exactly which factors survive cancellation. This gives every power sum, the root count, the value at 1, and the squarefree case. Andrei Zabolotskii identified the cyclotomic denominator and observed the last two consequences in 2025.

[Original conjectures and prior observation](https://oeis.org/A374385) · [All three claims](Conjectures/A374385.lean) · [Reduction proof](Conjectures/CyclotomicReducedDenominators.lean)

## Exponents of the roots of the divisor-weight polynomial

Granvik verified the signed exponential parametrization numerically through 200. Let q be the product of the distinct odd primes dividing n. Every reduced fraction j/q with 1 ≤ j ≤ q gives one root, and each root occurs exactly once. The generator −exp(πi/q) has order q. For even n, negating its primitive powers gives exactly the roots of order 2q. The proof checks the signs, the reduced numerator and denominator, and the original infinite generating series.

[Original conjecture](https://oeis.org/A374412) · [Exponent formula and uniqueness](Conjectures/A374412.lean) · [Original generating series](Conjectures/CyclotomicOriginalSeries.lean)

## The parameter in the truncated prime-counting asymptotic

Rocchelli asked whether the displayed expression is asymptotic to the inverse truncated Riemann counting function exactly when A = 2. Under the usual ratio-one definition, all values of A give asymptotically equivalent expressions. If 2 works, then 0 works as well. This disproves the biconditional for the source sequence, for every integration cutoff, and indeed for any sequence.

The difference of the expressions for A and B is exactly (B−A)n/log n. A sharper error term could therefore distinguish a coefficient at that scale. Its value for the actual inverse counting sequence is a separate question.

[Original conjecture](https://oeis.org/A397443) · [Lean refutation and exact difference](Conjectures/A397443.lean)

## Simultaneous primorial derivative divisibility

Karttunen observed a mean close to 1/18 for the indicator that both n and the arithmetic derivative of the primorial-base encoding of n are divisible by three. Among six consecutive arguments, only the first can satisfy both conditions. One third of those first arguments qualify by equidistribution of the higher digits modulo three. The last incomplete block contributes at most 6/N to the average.

[OEIS A373598](https://oeis.org/A373598) · [Lean limit theorem](Conjectures/A373598.lean) · [Digit equidistribution](Conjectures/PrimorialDensity.lean)

## OEIS A268601 · Independent proof of Mathar’s recurrence

R. J. Mathar conjectured a fourth-order recurrence for the coefficients of
`1/(2√(1−4x)) − 1/(4−2√(1+4x))` in 2020. The theorem
`A268601.recurrence` proves it for every index from 4 onward. Its definition
of the sequence starts with the formal generating function over the rationals.
[OEIS entry](https://oeis.org/A268601) · [LeftToSolve problem](https://lefttosolve.com/p/oeis-a268601) · [Lean proof](Conjectures/A268601.lean)

An earlier public Lean proof is available in @ivillar’s LeftToSolve fork.
[Earlier proof](https://github.com/ivillar/open-math-agents/blob/oma/oeis-a268601/proofs/oeis-a268601.lean)

Rationalizing the second denominator gives a first-order relation between
the sequence and two binomial expansions, one for the reciprocal square root
of `1−4x` and one for the square root of `1+4x`. Each binomial expansion
has a first-order coefficient recurrence. Eliminating their coefficients
gives Mathar’s recurrence. The file also proves `A268601.leftToSolve` for
arbitrary formal series satisfying the equations in the proposed catalogue
statement. [Statement by @ivillar](https://github.com/lefttosolve2/open-math-agents/pull/17147) · [Merged statement by @vivanpoddar](https://github.com/lefttosolve2/open-math-agents/pull/35791)

## Related research · Wild numbers

The independent wild-number project studies minimum proper edge colorings
of complete graphs. It proves the wild number is 36 for orders 53 and 54,
40 for orders 59 and 60, and 41 for orders 61 and 62. At order 61 the
attachment vertex can be prescribed. The full conjecture remains open.
The proof for orders 61 and 62 uses Lean’s native reduction axiom
`Lean.ofReduceBool` for 51 finite arithmetic intervals. The canonical
repository records the verification method and scope for each order.

[Canonical repository](https://github.com/NOELOO6/wild-number) · [Orders 53 and 54](https://github.com/NOELOO6/wild-number/blob/0a8bc070d2d116610aeae1ef60beafc009558b3f/cases/absorption/mean-cuts/Exact53.lean) · [Orders 59 and 60](https://github.com/NOELOO6/wild-number/blob/47ecea82c8c593c1c98b9bffd9034fc103b29a49/cases/absorption/two-leaves/Exact59.lean) · [Orders 61 and 62](https://github.com/NOELOO6/wild-number/blob/fa2ec9b3bf7a3ed44a3b7354635ec0641883b89d/cases/absorption/mean-cuts/Exact61.lean)

## OEIS A107267 · Colored Motzkin paths

For all lengths and all numbers of colors, the defining binomial sum counts Motzkin paths with each up or horizontal step colored independently. Removing the horizontal steps leaves a Dyck word. Choosing its positions and coloring the remaining eligible steps gives the Catalan sum, including the empty path and zero colors. Paul Barry identified the step colors in 2005. Seiichi Manyama recorded the Catalan expression in 2019. [Lean proof](Conjectures/A107267.lean) · [OEIS entry](https://oeis.org/A107267)

## OEIS A131388 · Kimberling’s Rule 1 with arbitrary starts

Every trajectory starting at 2 or higher misses 1. The strict lower bound on a downward displacement forces its target above 1, and an upward step increases the position. This disproves the permutation conjecture quantified over all starts. The permutation question for the listed sequence starting at 1 remains open here. [Lean disproof](Conjectures/A131388.lean) · [Rule 1](https://oeis.org/A131388)

## OEIS A334184 · Widths of prime-divisor descent

De Vlieger’s published counterexample at 57 has widths 1, 2, 3, 2, 3, 2, 2, 1, 1. The same construction answers the follow-up question about three peaks above 710. Row 1467 has widths 1, 2, 4, 3, 4, 3, 4, 4, 4, 3, 3, 2, 2, 1, 1. Lean computes each finite set of reachable values in the kernel. [Lean proof](Conjectures/A334184.lean) · [Original conjecture](https://oeis.org/A334184) · [Follow-up question](https://oeis.org/A334238)

## OEIS A357448 · Frequencies of every factor of Dekking’s word

Every finite binary word has a rational limiting frequency in Dekking’s two-block word. Reversing a factor or complementing its bits preserves the frequency. For instance, 00 has frequency 1/10 and 01 has frequency 2/5. The function `factorMass` computes the rational value for any word. These results cover conjecture C4 in Section 1.4 of Cassaigne, Espinoza, Rigo and Stipulanti. The authors proved the one-letter case, uniform recurrence and the two symmetries of the set of factors. [Lean proof](Conjectures/A357448.lean) · [OEIS entry](https://oeis.org/A357448) · [Paper](https://arxiv.org/html/2602.21895v1#S1.SS4)

The proof uses the authors’ representation of Dekking’s word as the image of the base-3/2 Thue–Morse word under 0 ↦ 010 and 1 ↦ 101. For the underlying word, applying the substitution twice to a periodic signed weight multiplies its squared norm by at most 15 as the period grows by a factor of 4. This gives cancellation on blocks of length 9ᵏ and yields the one-letter frequencies on dyadic residue classes. Pulling a factor of length L back through its three possible starting positions leaves at most 2(L−1) unresolved adjacent pairs in total. After d rounds their normalized contribution is bounded by (L−1)(2/3)ᵈ. The resulting rational recursion also pairs each reversed factor with the reflected starting position.

## OEIS A144841 · Five points and 54 regions of a ball

Five integer points on the sphere of radius 3990 determine ten planes. The proof gives 54 integer points strictly inside the ball, each with a different pattern of signs against the ten planes. The intermediate value theorem puts them in distinct connected components of the complement. This refutes the proposed maximum of 41. Sugaku_day and Taichi Aoki had already reported a configuration with 54 regions in 2025. [Lean certificate](Conjectures/A144841.lean) · [OEIS entry and earlier examples](https://oeis.org/A144841)

## OEIS A085260 · Ratio-determined insertion sequences

At every stage, Layman’s rule inserts the sum of two neighbors when the left neighbor is at least 0.0833344 times the right. Each position eventually stabilizes, and the limiting sequence starts at 1 and 12 with recurrence a(n+2) = 13a(n+1) − a(n). The proof follows a frozen prefix through the actual finite insertion rows. It also proves pointwise stabilization at every reciprocal ratio 1/m, and characterizes the positive coordinates of the conic x² − 13xy + y² + 11 = 0 by descent. [Lean proof](Conjectures/A085260.lean) · [OEIS entry](https://oeis.org/A085260) · [Layman’s construction](https://oeis.org/A085376/a085376.txt)

## OEIS A193418 · An upper bound for steric tree growth

The cycle-index recurrence for rooted steric trees and the generating function for a spine with two marked ends give A005960(n) ≤ (5/2)(15/4)ⁿ. Together with the floor-sum formula for A193418, this places the logarithmic growth rate strictly below the proposed value. The proof checks coefficient stability for both height recurrences and needs no numerical asymptotic estimate. [Lean proof](Conjectures/A193418.lean) · [OEIS conjecture](https://oeis.org/A193418) · [Marked steric trees](https://oeis.org/A005960)

## OEIS A306761 · Exact tenth digital-sum minimum

The tenth term is 1,069,808,930,190. Dividing it by each of its ten distinct prime factors preserves its decimal digit sum of 54. The term is a multiple of 54, and its quotient by 27 is divisible by 7². Giovanni Resta had identified it as the smallest possible multiple of 54. The proof removes that restriction using congruences modulo 9 and an exhaustive search of 7,210 smaller candidates. Lean checks the finite search with `native_decide`. [Lean proof](Conjectures/A306761.lean) · [OEIS entry and Resta’s observation](https://oeis.org/A306761)

## OEIS A321341 and A327035 · Four-term Padovan windows

David Nacin constructed two unbounded sequences in which the largest of any four successive terms equals the sum of the two smallest. One returns to 1 infinitely often, and the other consists entirely of Fibonacci numbers. The Lean proof verifies the four-term rule at every index and proves that neither sequence satisfies the Padovan recurrence on any tail. [Lean proof](Conjectures/A321341.lean) · [Nacin’s paper](https://cs.uwaterloo.ca/journals/JIS/VOL26/Nacin/nacin5.html)

## OEIS A173419 · Shortest arithmetic programs

Rosario Patanè’s prime counterexample has exact lengths 7 for 3359 and 8 for 3358. The upper bounds are explicit programs starting from 1. For the lower bounds, the proof covers arbitrary signed integer registers and all three operations, then uses native evaluation to check the remaining finite searches. [Lean proof](Conjectures/A173419.lean) · [OEIS entry and Patanè’s examples](https://oeis.org/A173419)

## OEIS A260310 · Balanced prime-divisor sums

Every nontrivial balanced pair in Wilson’s enumeration contains exactly one prime. Two pairs, (29,820, 35,407) and (34,350, 35,407), refute the strict-increase conjecture and appear in Wilson’s table. The distinct pair (140,140, 141,601) refutes the conjecture that a smaller composite member must be divisible by six. [Lean proof](Conjectures/A260310.lean) · [OEIS entry](https://oeis.org/A260310) · [Wilson’s table](https://oeis.org/A260310/b260310.txt)

## OEIS A266685 · Loops formed by arcs on regular polygons

An arc centered at vertex v joins v−j to v+j. Traversing it advances the cyclic vertex label by 2j, so an N-gon has gcd(N,2j) loops. Substitution gives the proposed even antidiagonals of A109004, with their first column omitted. [Lean proof](Conjectures/A266685.lean) · [Original drawings](https://oeis.org/A266685/a266685.pdf)

## OEIS A297575 · Natural density of divisor-sum multiples

For every positive integer m, the fraction of positive integers n ≤ N for which m divides the sum of the divisors of n tends to one. The OEIS conjecture asks for m = 10. The proof derives divergence of the reciprocal-prime sum in every reduced residue class and uses a finite sieve to find primes p ≡ −1 (mod m) that divide n exactly once. [Lean proof](Conjectures/A297575.lean) · [OEIS entry](https://oeis.org/A297575)

## OEIS A264906 · Taylor coefficients of polygon loop lengths

For every n-gon in the next-to-nearest-neighbor construction, the proof gives all rational coefficients of the length of one loop. The printed cubic denominator is wrong exactly when n is congruent to 4 modulo 32, beginning at n = 36, where the correct denominator is 162 and the table gives 324. The proposed fifth-power numerator already fails at n = 22, where the correct value is 3. The cubic numerator at n = 132 is −2, a counterexample also independently submitted by xor2k. [Lean proof](Conjectures/A264906.lean) · [OEIS entry](https://oeis.org/A264906) · [Independent cubic-numerator proof](https://github.com/lefttosolve2/open-math-agents/pull/71454)

## OEIS A227368 · Minimum binary codes for integer partitions

Bondyboy2001 and ivillar previously formalized the bit-width conjecture in the [LeftToSolve registry](https://github.com/lefttosolve2/open-math-agents/blob/main/proofs/oeis-a227368.lean). The smallest binary code for a partition of size n+1 has exactly ⌊√(4n+1)⌋ bits. At each bit the algorithm tests whether appending zero leaves a feasible partition sum. The proof shows that the admissible sums for fixed counts of bit changes and repetitions form a complete integer interval, and that this greedy choice gives the least integer code. [Lean proof](Conjectures/A227368.lean) · [OEIS entry](https://oeis.org/A227368)

## OEIS A269870 · Coprimality with the number of odd divisors

All terms of A046642 occur in A269870. Every extra term is a square or twice a square. Consequently the difference in counts up to N is at most 2⌊√N⌋, and the two counting proportions approach each other. Spiro proved that A046642 has a natural density in 1981, so A269870 has that same density. [Lean comparison and finite bound](Conjectures/A269870.lean) · [OEIS conjecture](https://oeis.org/A269870) · [A046642 and Spiro’s reference](https://oeis.org/A046642)

## OEIS A245080 · Density of proper divisibility between prime-factor counts

Let ω(n) count distinct prime factors and Ω(n) count them with multiplicity. The integers for which ω(n) properly divides Ω(n) have natural density zero. The ratio of the index to the corresponding sequence term also tends to zero, resolving Sykora’s proposed positive limit. The proof shows that the proportion of integers with at most k distinct prime factors tends to zero for every fixed k, whereas a large difference Ω(n)−ω(n) forces a large square divisor. [Lean proof](Conjectures/A245080.lean) · [OEIS entry and numerical observations](https://oeis.org/A245080)

## OEIS A329512 and A329515 · Hexagonal cylinder growth

For a strip of width w hexagons, the number of vertices at graph distance r is 3r for 0 < r < w, then 3w−⌊w/2⌋−1 at r = w, and 2w at every larger distance. This proves both proposed generating functions, including the width-one cylinder. The proof counts the endpoints of walks in the honeycomb and accounts for vertices identified when the strip is rolled up. [Lean proof](Conjectures/A329512.lean) · [Even widths and source diagrams](https://oeis.org/A329512) · [Odd widths and source diagrams](https://oeis.org/A329515)

## OEIS A227370 · First occurrences of partition weights

The order in which the binary codes first represent each partition weight is an involution. It exchanges the adjacent pair (2k−1, 2k) precisely when 2a² ≤ k ≤ 2a²+2a for some integer a ≥ 0, and fixes all other indices. This proves both of Karttunen’s conjectures by comparing the minimum codes for consecutive weights. [Lean proof](Conjectures/A227370.lean) · [OEIS conjectures](https://oeis.org/A227370)

## OEIS A109035 and A109036 · Growth of irreducible square partitions

For every K, all sufficiently large integers have at least K irreducible partitions into smaller squares. At nonsquare indices the same bound holds when every subpartition, including the whole partition, is tested for irreducibility. The proof gives an explicit threshold of degree eight in K. It constructs K different largest parts, chooses a second square by modular arithmetic, then merges residual parts until they are irreducible. This resolves the two growth conjectures Adams-Watters recorded in 2005. The question about which exact counts occur remains open. [Lean proof and threshold](Conjectures/A109035.lean) · [A109035](https://oeis.org/A109035) · [A109036](https://oeis.org/A109036)

## OEIS A109037 and A109038 · Growth of irreducible triangular partitions

The number of irreducible partitions into smaller triangular numbers tends to infinity. The original irreducible count also tends to infinity along nontriangular indices and is unbounded. The proof gives the same degree-eight threshold as for squares. Two triangular parts of sizes Q(2Q−1) and Q(2Q+1) can fill every sufficiently large multiple of Q, which makes it possible to construct many distinct irreducible partitions. The surjectivity question in A109037 remains open. [Lean proof](Conjectures/A109037.lean) · [A109037](https://oeis.org/A109037) · [A109038](https://oeis.org/A109038)

## OEIS A319316 and A319317 · Comparing powers of four and three in factorials

For a set of integers of natural density one, the exponent of the largest power of four dividing n! exceeds the corresponding exponent of three. Both equality and the reverse inequality have density zero. The proof applies Legendre’s formula and bounds the binary and ternary digit-sum tails separately, with an explicit exponential bound in the number of digit blocks. [Lean proof](Conjectures/A319316.lean) · [A319316](https://oeis.org/A319316) · [A319317](https://oeis.org/A319317)

## OEIS A339636 · An infinite family of nonquotients of Cantor numbers

For every k ≥ 0, the integer 23·3^(4k+3)−20 cannot be the quotient of two positive integers with only 0 and 2 in their ternary expansions. Timofei Iuzhakov proved this using a finite table of allowed carries. This Lean formalization checks every table transition for all k and connects the table to the original integers by induction on their remaining ternary digits. [Lean proof](Conjectures/A339636.lean) · [Iuzhakov’s proof and certificate](https://github.com/ppadfoot/ternary-cantor-quotients/blob/main/paper/ternary_cantor_quotients.tex) · [OEIS conjecture](https://oeis.org/A339636)

## OEIS A357314 · Decimal palindromes and the Tribonacci word

Starting at 1, append the second-smallest larger integer that makes the entire decimal string a palindrome. The length of the nth appended number is the (n+2)nd Tribonacci number. The infinite concatenation is the Tribonacci word with letters 1, 2, 3 coded as 1, 2, 1. The proof identifies the second eligible continuation at every stage and shows that the matching digit prefixes have unbounded lengths. [Lean proof](Conjectures/A357314.lean) · [Original conjectures](https://oeis.org/A357314) · [Digit word A305393](https://oeis.org/A305393)

## OEIS A198632 and A185095 · Closed walks on a path

For a path on 2q vertices, half the total number of closed walks of length 2k equals the kth coefficient of Jeffery’s rational generating function for row q of A185095. The Lean proof constructs the generating function for walks between each pair of vertices, including the two boundary vertices, and sums its diagonal. The spectral proof gives the corrected cosine sum with q summands, one per eigenvalue pair. The printed upper limit k+1 already fails at q=2 and k=0. A continuant identity proves that each column has zero second differences for k<2q+1 and a generating function with denominator (1−x)². Barbero studied the walk and cosine identities in 2014. [Lean proof](Conjectures/A198632.lean) · [Original conjecture](https://oeis.org/A198632) · [Barbero’s paper](https://cs.uwaterloo.ca/journals/JIS/VOL17/Barbero/barbero15.html)

## Replay

With elan installed, run the following commands from this directory.

```sh
lake exe cache get
LEAN_NUM_THREADS=1 MIMALLOC_PURGE_DELAY=0 lake build
```

Import a single proof by its module name, for example `import Conjectures.A001752`.
The default build checks every proof module.

The collection uses Lean 4.33.1 and the Mathlib revision pinned by LeftToSolve. The upstream verifier audits the
transitive axioms of each submitted solution. The submitted proofs use only `propext`,
`Classical.choice` and `Quot.sound`.

## OEIS A393039 · Maximum Mahler measure

For ternary polynomials of positive degree d, the maximum Mahler measure is at most √(d+1−1/(d+1)). This proves Charles R. Greathouse IV’s second conjecture. The proof multiplies the polynomial by a binomial that cancels part of its middle coefficient, then applies Landau’s inequality. Multiplication by x also proves that the maximum is nondecreasing. Strict increase in every degree remains open here. [Lean proof](Conjectures/A393039.lean) · [OEIS conjectures](https://oeis.org/A393039)

## OEIS A025012 · Central heptanomial coefficients

The largest coefficient of (1+x+⋯+x⁶)ⁿ is the coefficient of x³ⁿ. We prove this by symmetry and unimodality, then prove Mathar’s eight-term recurrence for every n ≥ 7 by an explicit degree-36 polynomial certificate. Zeilberger described creative telescoping for this problem in 2011. An independent order-four certificate shows that the printed rational recurrence is strictly negative at every index. Replacing 4n+1 by 4n+11 in the coefficient of a(n+3) makes it exactly zero. At n=0 the printed left side is −214970/121. The registry already held a separate proof of the order-seven recurrence. [Lean proof](Conjectures/A025012.lean) · [OEIS A025012](https://oeis.org/A025012) · [Earlier registry proof](https://github.com/lefttosolve2/open-math-agents/commit/07a0bae1dead721e8531fe38ef0bf591ed704d42)

## OEIS A345005 · An equivalent form of the odd perfect number problem

The odd-only conjecture in A345005 holds exactly when there are no odd perfect numbers. Using the original divisor sums, Lean factors the difference of A344998 and A344999. Equality occurs when the number is perfect or its arithmetic derivative equals Dedekind’s psi. For a hypothetical odd perfect number the derivative is odd and psi is even, so it would be an extra member of the equality set. The related all-integer classification A345003 already has a registry proof. [Lean reduction](Conjectures/A345005.lean) · [OEIS conjecture](https://oeis.org/A345005) · [Related classification](https://github.com/lefttosolve2/open-math-agents/blob/main/proofs/oeis-a345003.lean)
