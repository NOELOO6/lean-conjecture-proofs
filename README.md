# Lean Conjecture Proofs

Machine-checked proofs and disproofs in Lean 4 for **278 problems** (212 OEIS sequences, 55 MathOverflow questions, and 11 arXiv problems). Each entry links to a standalone write-up covering the exact claim proved, the mathematical argument, the Lean source, and attribution for prior work. See the [field breakdown](#mathematical-fields) below for distribution by area.

## Selected Highlights

Full resolutions of open conjectures with self-contained scientific write-ups and complete Lean 4 verification:

- **[Unconditional disproof of Firoozbakht's 2003 prime concatenation conjectures (`A083677`, `A083684`)](Research/prime_gaps_concatenation/README.md)** ([Zenodo](https://doi.org/10.5281/zenodo.24782096)) — Refutes both conjectures unconditionally in Lean 4 (even for arbitrarily large separators): proves the existence of an eligible index $279{,}238{,}341{,}033{,}927 \le n \le 279{,}238{,}341{,}052{,}781$ ($n \not\equiv 1 \pmod 3$) where $11 \mid F(n, k)$ and $F(n, k) > 11$ for every nonnegative separator $k$, via a simultaneous mod-$11$ affine obstruction across $18{,}856$ seventeen-digit primes and a kernel-certified computation of $\pi(10^{16}) = 279{,}238{,}341{,}033{,}925$ under standard axioms only.
- **[Complete classification of OEIS A180493](Research/remainder_product/README.md)** ([Zenodo](https://doi.org/10.5281/zenodo.24760186)) — Proves Robert G. Wilson v's completeness conjecture in Lean 4: the prime remainder product $R(p_n) = \prod_{k=2}^{p_n-1}(p_n \bmod k)$ divides $p_n!$ for exactly $33$ indices, terminating forever at $n = 53$ ($p_{53} = 241$).
- **[Eventual period 48 for polycube symmetry orbits (`A376798`)](solutions/A376798.md)** ([Zenodo](https://doi.org/10.5281/zenodo.24760190)) — Proves Pontus von Brömssen's 2024 conjecture in Lean 4: for the minimum number $a(n)$ of symmetry-inequivalent cells in a face-connected $n$-cell polycube under full octahedral symmetry ($\lvert O_h \rvert = 48$), $a(n + 48) = a(n) + 1$ for all sufficiently large $n$, and every eventual period of $a(n) - n/48$ is divisible by $48$.
- **[Modular Ramanujan primes modulo 3 and 4 (`A185004`–`A185007`)](Research/dyadic_primes/README.md)** ([Zenodo](https://doi.org/10.5281/zenodo.24764086)) — Proves $D_a(x) \ge \lfloor D(x)/3 \rfloor$ for every $x \ge 0$ across all four reduced residue classes modulo $3$ and $4$ in standalone Lean 4, resolving Shevelev, Moses, and Greathouse's four conjectures ($R_n^{(q,a)} \le R_{3n}$).
- **[Unbounded separation threshold for unit disks by circles (`MO155708`)](solutions/mo-155708.md)** ([Zenodo](https://doi.org/10.5281/zenodo.24764096)) — Disproves the existence of a universal pairwise-distance threshold $D > 2$ guaranteeing circle separation of $2n$ unit disks in $\mathbb{R}^2$ via grid thinning, a finite $1$-Lipschitz net over circles and half-planes, and Chernoff concentration in Lean 4.

## All Problems

| # | Problem | Mathematical field | Result | Solution |
| ---: | --- | --- | --- | --- |
| #1 | A001752 · A coefficient of Spezia’s characteristic polynomial | Linear algebra | Proof | [Read solution](solutions/A001752.md) |
| #2 | A007052 · Two kinds of ordered set partitions | Enumerative combinatorics | Proof | [Read solution](solutions/A007052.md) |
| #3 | A011965 · Kurkov’s binary formula for Bell differences | Enumerative combinatorics | Proof | [Read solution](solutions/A011965.md) |
| #4 | A023110 · Squares with square decimal truncations | Number theory | Proof | [Read solution](solutions/A023110.md) |
| #5 | A025012 · Central heptanomial coefficients | Enumerative combinatorics | Proof and disproof | [Read solution](solutions/A025012.md) |
| #6 | A038348 · Terms in the derivatives of the gamma function | Analysis | Proof | [Read solution](solutions/A038348.md) |
| #7 | A052870 · Generating functions for the INRIA set grammar | Enumerative combinatorics | Proof | [Read solution](solutions/A052870.md) |
| #8 | A062205 · Congruences for multiple sequence alignments | Enumerative combinatorics | Proof | [Read solution](solutions/A062205.md) |
| #9 | A079243 · Howroyd’s divisor count for binary operations | Algebra | Proof | [Read solution](solutions/A079243.md) |
| #10 | A080894 · The exponential of the Motzkin series | Enumerative combinatorics | Proof | [Read solution](solutions/A080894.md) |
| #11 | A085260 · Ratio-determined insertion sequences | Discrete dynamics | Proof | [Read solution](solutions/A085260.md) |
| #12 | A095149 · Superprimorial divisors and the Bell triangle | Number theory | Proof | [Read solution](solutions/A095149.md) |
| #13 | A107267 · Colored Motzkin paths | Enumerative combinatorics | Proof | [Read solution](solutions/A107267.md) |
| #14 | A109035 · Growth of irreducible square partitions at nonsquare indices | Number theory | Proof | [Read solution](solutions/A109035.md) |
| #15 | A109036 · Growth of irreducible partitions into smaller squares | Number theory | Proof | [Read solution](solutions/A109035.md) |
| #16 | A109037 · Growth of irreducible triangular partitions at nontriangular indices | Number theory | Proof | [Read solution](solutions/A109037.md) |
| #17 | A109038 · Growth of irreducible partitions into smaller triangular numbers | Number theory | Proof | [Read solution](solutions/A109037.md) |
| #18 | A113413 · Schulte’s formula for the coordination triangle | Enumerative combinatorics | Proof | [Read solution](solutions/A113413.md) |
| #19 | A113676 · Rows cut from Golomb’s sequence | Enumerative combinatorics | Proof | [Read solution](solutions/A113676.md) |
| #20 | A124380 · Logarithmic growth of a generating-function coefficient | Analysis | Proof | [Read solution](solutions/A124380.md) |
| #21 | A125312 · The prime-input Moessner triangle | Number theory | Disproof | [Read solution](solutions/A125312.md) |
| #22 | A131357 · Doubling rate of the greedy coprime-sum sequence starting at 2 | Number theory | Proof | [Read solution](solutions/A131357.md) |
| #23 | A131388 · Kimberling’s written Rule 1 with arbitrary starts | Discrete dynamics | Disproof | [Read solution](solutions/A131388.md) |
| #24 | A133135 · Curtz’s inverse polynomial triangle | Algebra | Proof and disproof | [Read solution](solutions/A133135.md) |
| #25 | A144841 · Five points and 54 regions of a ball | Discrete geometry | Disproof | [Read solution](solutions/A144841.md) |
| #26 | A153197 · Adamson’s Bessel-number two-cycle | Enumerative combinatorics | Proof | [Read solution](solutions/A153197.md) |
| #27 | A170941 · Involutions avoiding adjacent transpositions | Probability | Proof | [Read solution](solutions/A170941.md) |
| #28 | A173419 · Shortest arithmetic programs | Theoretical computer science | Disproof | [Read solution](solutions/A173419.md) |
| #29 | A177780 · Hanna’s scaled product identities at q = 3 | Enumerative combinatorics | Proof | [Read solution](solutions/A177780.md) |
| #30 | A177781 · Hanna’s scaled product identities at q = 4 | Enumerative combinatorics | Proof | [Read solution](solutions/A177780.md) |
| #31 | A185095 · Cosine sums and generating functions for path walks | Graph theory | Proof and disproof | [Read solution](solutions/A198632.md) |
| #32 | A193418 · An upper bound for steric tree growth | Enumerative combinatorics | Disproof | [Read solution](solutions/A193418.md) |
| #33 | A198632 · Closed walks of even length on a path | Graph theory | Proof | [Read solution](solutions/A198632.md) |
| #34 | A204573 · Squares with square base-six truncations | Number theory | Proof | [Read solution](solutions/A204573.md) |
| #35 | A208060 · Weighted floor products | Analysis | Proof | [Read solution](solutions/A208060.md) |
| #36 | A212392 · Divisibility in Hanna’s quadratic self-composition equation | Number theory | Proof | [Read solution](solutions/A212392.md) |
| #37 | A212425 · Divisibility in Hanna’s cubic self-composition equation | Number theory | Proof | [Read solution](solutions/A212392.md) |
| #38 | A217876 · Adjacent transpositions in a random involution | Probability | Proof | [Read solution](solutions/A217876.md) |
| #39 | A224898 · Beck’s signed count of gap partitions | Enumerative combinatorics | Proof and disproof | [Read solution](solutions/A224898.md) |
| #40 | A227368 · Minimum binary codes for integer partitions | Enumerative combinatorics | Proof | [Read solution](solutions/A227368.md) |
| #41 | A227370 · First occurrences of partition weights | Enumerative combinatorics | Proof | [Read solution](solutions/A227370.md) |
| #42 | A232441 · Cosine power sums and closed walks on a path | Graph theory | Proof | [Read solution](solutions/A232441.md) |
| #43 | A233283 · Record positions of consecutive Fibonacci divisors | Number theory | Proof | [Read solution](solutions/A233283.md) |
| #44 | A236401 · The Kurepa determinant | Linear algebra | Proof | [Read solution](solutions/A236401.md) |
| #45 | A237591 · Consecutive partitions and the divisor staircase | Enumerative combinatorics | Proof | [Read solution](solutions/A237591.md) |
| #46 | A237593 · Nested symmetric Dyck paths | Enumerative combinatorics | Proof | [Read solution](solutions/A237593.md) |
| #47 | A245080 · Density of proper divisibility between prime-factor counts | Number theory | Disproof | [Read solution](solutions/A245080.md) |
| #48 | A249223 · The periods and partition interpretations of divisor-width columns | Number theory | Proof | [Read solution](solutions/A249223.md) |
| #49 | A254439 · Irwin’s count of two-pan balance partitions | Enumerative combinatorics | Proof | [Read solution](solutions/A254439.md) |
| #50 | A259268 · Ternary divisibility in Hanna’s coupled reversion series | Algebra | Proof | [Read solution](solutions/A259268.md) |
| #51 | A259270 · Binary divisibility in Hanna’s coupled reversion series | Algebra | Proof | [Read solution](solutions/A259268.md) |
| #52 | A259271 · Odd quotients in Hanna’s coupled reversion series | Algebra | Proof | [Read solution](solutions/A259268.md) |
| #53 | A260310 · Balanced prime-divisor sums | Number theory | Proof and disproof | [Read solution](solutions/A260310.md) |
| #54 | A261781 · Recurrence orders for marked compositions | Enumerative combinatorics | Proof | [Read solution](solutions/A261781.md) |
| #55 | A264906 · Taylor coefficients of polygon loop lengths | Discrete geometry | Proof and disproof | [Read solution](solutions/A264906.md) |
| #56 | A266685 · Loops formed by arcs on regular polygons | Discrete geometry | Proof | [Read solution](solutions/A266685.md) |
| #57 | A268601 · Mathar’s fourth-order recurrence for a radical generating function | Enumerative combinatorics | Proof | [Read solution](solutions/A268601.md) |
| #58 | A269870 · Coprimality with the number of odd divisors | Number theory | Proof | [Read solution](solutions/A269870.md) |
| #59 | A273464 · Counting lozenge tilings of a triangle | Enumerative combinatorics | Proof and disproof | [Read solution](solutions/A273464.md) |
| #60 | A280416 · Reading the right half-axis of rule 262 | Theoretical computer science | Proof | [Read solution](solutions/A280416.md) |
| #61 | A282715 · Nonzero entries in the ternary generalized Pascal triangle | Combinatorics on words | Proof | [Read solution](solutions/A282715.md) |
| #62 | A284386 · Kimberling’s substitution word | Combinatorics on words | Proof and disproof | [Read solution](solutions/A284386.md) |
| #63 | A285356 · Exactly 59 nonincreasing rows | Number theory | Proof | [Read solution](solutions/A285356.md) |
| #64 | A287548 · Catalan formulas for five arch-triangle columns | Enumerative combinatorics | Proof | [Read solution](solutions/A287548.md) |
| #65 | A292414 · Kotesovec’s logarithmic asymptotic | Analysis | Proof | [Read solution](solutions/A292414.md) |
| #66 | A297440 · Total variation of ternary digits | Combinatorics on words | Proof | [Read solution](solutions/A297440.md) |
| #67 | A297441 · Column recurrences for ternary down-variation | Combinatorics on words | Proof | [Read solution](solutions/A297441.md) |
| #68 | A297442 · Column recurrences for ternary up-variation | Combinatorics on words | Proof | [Read solution](solutions/A297441.md) |
| #69 | A297575 · Natural density of divisor-sum multiples | Number theory | Proof | [Read solution](solutions/A297575.md) |
| #70 | A306653 · Granvik’s shifted Möbius sums | Number theory | Proof | [Read solution](solutions/A306653.md) |
| #71 | A306761 · Exact tenth digital-sum minimum | Number theory | Proof | [Read solution](solutions/A306761.md) |
| #72 | A308669 · Doubling rate of the greedy coprime-sum sequence starting at 3 (conjecture 1) | Number theory | Proof | [Read solution](solutions/A131357.md) |
| #73 | A309666 · Least square roots with Fibonacci convergent denominators | Number theory | Proof | [Read solution](solutions/A309666.md) |
| #74 | A319316 · Comparing powers of four and three in factorials | Number theory | Proof | [Read solution](solutions/A319316.md) |
| #75 | A319317 · Comparing powers of four and three in factorials | Number theory | Proof | [Read solution](solutions/A319316.md) |
| #76 | A321341 · Four-term Padovan windows | Discrete dynamics | Disproof | [Read solution](solutions/A321341.md) |
| #77 | A322041 · Coordination numbers of the triangular grid on a torus | Graph theory | Proof | [Read solution](solutions/A322041.md) |
| #78 | A326411 · Three round-table seating formulas | Enumerative combinatorics | Disproof | [Read solution](solutions/A326411.md) |
| #79 | A327035 · Four-term Padovan windows | Discrete dynamics | Disproof | [Read solution](solutions/A321341.md) |
| #80 | A327551 · Sloane’s perfect shuffle conjecture | Enumerative combinatorics | Proof | [Read solution](solutions/A327551.md) |
| #81 | A329512 · Growth of even-width hexagonal cylinders | Graph theory | Proof | [Read solution](solutions/A329512.md) |
| #82 | A329515 · Growth of odd-width hexagonal cylinders | Graph theory | Proof | [Read solution](solutions/A329512.md) |
| #83 | A331404 · The inverse-function identity and its convergence radius | Analysis | Proof and disproof | [Read solution](solutions/A331404.md) |
| #84 | A332709 · Kagey’s ménage triangle | Enumerative combinatorics | Proof | [Read solution](solutions/A332709.md) |
| #85 | A332938 · Longest run and density of primitive Wythoff rows | Number theory | Proof | [Read solution](solutions/A332938.md) |
| #86 | A334184 · Widths of prime-divisor descent | Number theory | Proof and disproof | [Read solution](solutions/A334184.md) |
| #87 | A336633 · Bala’s three conjectures for the ascent triangle | Enumerative combinatorics | Proof | [Read solution](solutions/A336633.md) |
| #88 | A339451 · The greedy bit walk and skew-binary counting | Discrete dynamics | Proof | [Read solution](solutions/A339451.md) |
| #89 | A339636 · An infinite family of nonquotients of Cantor numbers | Number theory | Proof | [Read solution](solutions/A339636.md) |
| #90 | A340880 · Periodicity of Bala’s row polynomials | Number theory | Proof | [Read solution](solutions/A340880.md) |
| #91 | A341761 · The subword complexity polynomial | Combinatorics on words | Proof | [Read solution](solutions/A341761.md) |
| #92 | A342235 · Distances in the tetrastix graph | Graph theory | Proof | [Read solution](solutions/A342235.md) |
| #93 | A347753 · Internal cutting planes in a row of cubes | Discrete geometry | Proof | [Read solution](solutions/A347753.md) |
| #94 | A350963 · Red-tile coordination sequence in the XXOXX tiling | Graph theory | Proof | [Read solution](solutions/A350963.md) |
| #95 | A351966 · Green-tile coordination sequence in the XXOXX tiling | Graph theory | Proof | [Read solution](solutions/A350963.md) |
| #96 | A351967 · Blue-tile coordination sequence in the XXOXX tiling | Graph theory | Proof | [Read solution](solutions/A350963.md) |
| #97 | A352408 · Hanna’s ternary divisibility conjecture for Catalan coefficients | Number theory | Proof | [Read solution](solutions/A352408.md) |
| #98 | A352409 · Hanna’s zero coefficient diagonal and congruences | Number theory | Proof | [Read solution](solutions/A352408.md) |
| #99 | A352654 · Two diagonals for a Legendre coefficient | Enumerative combinatorics | Proof | [Read solution](solutions/A352654.md) |
| #100 | A356015 · Kotesovec’s factorial harmonic-sum constant | Analysis | Proof | [Read solution](solutions/A356015.md) |
| #101 | A356459 · Kotesovec’s factorial divisor-sum constant | Analysis | Proof | [Read solution](solutions/A356459.md) |
| #102 | A357314 · Decimal palindromes and the Tribonacci word | Combinatorics on words | Proof | [Read solution](solutions/A357314.md) |
| #103 | A357448 · Frequencies of every factor of Dekking’s word | Combinatorics on words | Proof | [Read solution](solutions/A357448.md) |
| #104 | A357518 · Factor frequencies of Dekking’s two-block word | Combinatorics on words | Proof | [Read solution](solutions/A357518.md) |
| #105 | A357638 · Palindromic columns of a partition triangle | Enumerative combinatorics | Proof | [Read solution](solutions/A357638.md) |
| #106 | A358976 · Coprimality with the factorial-base digit sum | Number theory | Proof | [Read solution](solutions/A358976.md) |
| #107 | A358977 · Coprimality with the primorial-base digit sum | Number theory | Proof | [Read solution](solutions/A358976.md) |
| #108 | A359416 · The right-to-left Doudna sequence | Number theory | Proof | [Read solution](solutions/A359416.md) |
| #109 | A360374 · Density of nonprimitive Wythoff rows | Number theory | Proof | [Read solution](solutions/A332938.md) |
| #110 | A366271 · The normalization factor in Kotesovec’s product | Analysis | Proof | [Read solution](solutions/A366271.md) |
| #111 | A368593 · Parity of Hanna’s power series | Number theory | Proof | [Read solution](solutions/A368593.md) |
| #112 | A369653 · The primorial arithmetic derivative has density 4/9 | Number theory | Proof | [Read solution](solutions/A369653.md) |
| #113 | A371798 · Spezia’s generating function | Enumerative combinatorics | Proof | [Read solution](solutions/A371798.md) |
| #114 | A372527 · Powers of two in a squared-substitution series | Number theory | Proof | [Read solution](solutions/A372527.md) |
| #115 | A372709 · Divisor counts in the last row of the multiplication table | Number theory | Disproof | [Read solution](solutions/A372709.md) |
| #116 | A372710 · Divisor sums in the last row of the multiplication table | Number theory | Disproof | [Read solution](solutions/A372709.md) |
| #117 | A373598 · Simultaneous primorial derivative divisibility | Number theory | Proof | [Read solution](solutions/A373598.md) |
| #118 | A374385 · Roots of a periodic divisor-weight series | Algebra | Proof | [Read solution](solutions/A374385.md) |
| #119 | A374412 · Exponents of the roots of the divisor-weight polynomial | Algebra | Proof | [Read solution](solutions/A374412.md) |
| #120 | A375231 · Checkerboard permanent identity | Linear algebra | Disproof | [Read solution](solutions/A375231.md) |
| #121 | A376238 · Column runs after the first triangular deletion | Enumerative combinatorics | Proof | [Read solution](solutions/A376239.md) |
| #122 | A376239 · Column runs in the original triangular queue | Enumerative combinatorics | Proof | [Read solution](solutions/A376239.md) |
| #123 | A376798 · Eventual period 48 for polycube symmetry orbits | Discrete geometry | Proof | [Read solution](solutions/A376798.md) |
| #124 | A378424 · Divisors of the Catalan product exponents | Number theory | Proof | [Read solution](solutions/A378424.md) |
| #125 | A380739 · Sycamore’s binary-weight permutation | Number theory | Proof | [Read solution](solutions/A380739.md) |
| #126 | A381810 · Kurkov’s binary partition matrix | Enumerative combinatorics | Proof and disproof | [Read solution](solutions/A381810.md) |
| #127 | A381932 · The subleading term of the iterated exponential | Enumerative combinatorics | Disproof | [Read solution](solutions/A381932.md) |
| #128 | A382237 · Pimentel’s digit-subset sequence outgrows the primes | Number theory | Proof | [Read solution](solutions/A382237.md) |
| #129 | A382868 · Sycamore’s greedy permutation | Number theory | Proof | [Read solution](solutions/A382868.md) |
| #130 | A385330 · Nagy’s rotating stars | Discrete geometry | Proof | [Read solution](solutions/A385330.md) |
| #131 | A385355 · Stable nullity of uniform binary matrices | Probability | Proof and disproof | [Read solution](solutions/A385355.md) |
| #132 | A387084 · Mathar’s recurrence for Manyama’s binomial series | Enumerative combinatorics | Proof | [Read solution](solutions/A387084.md) |
| #133 | A387631 · Sombor energy on a triangular honeycomb board | Graph theory | Disproof | [Read solution](solutions/A387631.md) |
| #134 | A391736 · A carryless quotient missed by a cubic search | Number theory | Disproof | [Read solution](solutions/A391736.md) |
| #135 | A391925 · Five identities between carryless multiplication rows | Theoretical computer science | Proof | [Read solution](solutions/A391925.md) |
| #136 | A392211 · Mathar’s recurrence for Manyama’s quartic series | Enumerative combinatorics | Proof | [Read solution](solutions/A392211.md) |
| #137 | A393039 · Upper bound for maximum Mahler measure (conjecture 2) | Analysis | Proof | [Read solution](solutions/A393039.md) |
| #138 | A393870 · Hanna’s functional-iteration series | Algebra | Proof | [Read solution](solutions/A393870.md) |
| #139 | A395160 · Odd divisors in the symmetric representation of sigma | Number theory | Proof | [Read solution](solutions/A395160.md) |
| #140 | A395348 · Black queens on a square spiral | Enumerative combinatorics | Proof | [Read solution](solutions/A395348.md) |
| #141 | A395349 · Red queens on a square spiral | Enumerative combinatorics | Proof | [Read solution](solutions/A395348.md) |
| #142 | A396563 · Kurkov’s determinant of Stirling numbers | Linear algebra | Proof | [Read solution](solutions/A396563.md) |
| #143 | A396760 · The records of the four-square balance gap | Number theory | Proof | [Read solution](solutions/A396760.md) |
| #144 | A397443 · Uniqueness of the parameter in a prime-counting asymptotic | Number theory | Disproof | [Read solution](solutions/A397443.md) |
| #145 | A397902 · Four consecutive degrees ending at a power of two | Number theory | Proof | [Read solution](solutions/A397902.md) |
| #146 | A276051 · Short top arches in connected semi-meanders | Enumerative combinatorics | Proof | [Read solution](solutions/A276051.md) |
| #147 | A396695 · The largest eigenvalue of the floored prime LCM matrix | Analysis | Proof | [Read solution](solutions/A396695.md) |
| #148 | A358612 · Three formulas for Kurkov’s binary Stirling triangle | Enumerative combinatorics | Proof | [Read solution](solutions/A358612.md) |
| #149 | A357990 · The permutation interpretation of Kurkov’s table | Enumerative combinatorics | Proof | [Read solution](solutions/A357990.md) |
| #150 | A226729 · A continued fraction for colored compositions and Dyck paths | Enumerative combinatorics | Proof | [Read solution](solutions/A226729.md) |
| #151 | A373183 · Nine formulas for binary row polynomials | Enumerative combinatorics | Proof and disproof | [Read solution](solutions/A373183.md) |
| #152 | A358631 · Four formulas for the binary first-kind Stirling triangle | Enumerative combinatorics | Proof | [Read solution](solutions/A358631.md) |
| #153 | A270668 · Five-row domino tilings with a central hole | Enumerative combinatorics | Proof | [Read solution](solutions/A270668.md) |
| #154 | A114726 · Fixed points of Quet’s logarithmic greedy permutation | Discrete dynamics | Proof | [Read solution](solutions/A114726.md) |
| #155 | A188288 · Lunar divisors of a binary number missing its second bit | Enumerative combinatorics | Proof | [Read solution](solutions/A188288.md) |
| #156 | A338042 · Vertices of two equally spaced fans | Discrete geometry | Proof | [Read solution](solutions/A338042.md) |
| #157 | A338043 · Edges of two equally spaced fans | Discrete geometry | Proof | [Read solution](solutions/A338043.md) |
| #158 | A307804 · Column recurrences for labelled digraph components | Enumerative combinatorics | Proof | [Read solution](solutions/A307804.md) |
| #159 | A230823 · A continued fraction for modified skew Dyck paths | Enumerative combinatorics | Proof | [Read solution](solutions/A230823.md) |
| #160 | A286429 · Highest island in a number square | Discrete geometry | Proof | [Read solution](solutions/A286429.md) |
| #161 | A286430 · Water around the largest island | Discrete geometry | Proof and disproof | [Read solution](solutions/A286430.md) |
| #162 | A366105 · The n-th partition of n | Enumerative combinatorics | Proof | [Read solution](solutions/A366105.md) |
| #163 | A285766 · Maximum spillway height of a once-bent lake | Discrete geometry | Proof | [Read solution](solutions/A285766.md) |
| #164 | A360753 · Three identities for the inverse 2-Stirling triangle | Enumerative combinatorics | Proof | [Read solution](solutions/A360753.md) |
| #165 | A294115 · Hanna’s logarithmic-reversion transform | Algebra | Proof | [Read solution](solutions/A294115.md) |
| #166 | A295607 · Missing odd distances from base-two pseudoprimes | Number theory | Proof | [Read solution](solutions/A295607.md) |
| #167 | A232434 · Weighted partitions in the reversed rows of Hanna’s triangle | Enumerative combinatorics | Proof | [Read solution](solutions/A232434.md) |
| #168 | A331905 · Spanning trees in the multigraph cube of a cycle | Graph theory | Proof | [Read solution](solutions/A331905.md) |
| #169 | A299322 · Ranks of alternating power towers | Enumerative combinatorics | Proof | [Read solution](solutions/A299322.md) |
| #170 | A214979 · Greedy Lucas and Zeckendorf summand totals | Number theory | Proof | [Read solution](solutions/A214979.md) |
| #171 | A214980 · Infinitely many ties at Lucas endpoints | Number theory | Proof | [Read solution](solutions/A214979.md) |
| #172 | A214981 · The exact Fibonacci–Lucas summand ratio | Number theory | Proof | [Read solution](solutions/A214981.md) |
| #173 | A117414 · Euler triangle and binomial moments | Enumerative combinatorics | Proof | [Read solution](solutions/A117414.md) |
| #174 | A131649 · Improper two-colorings of odd cycles | Graph theory | Disproof under dihedral equivalence | [Read solution](solutions/A131649.md) |
| #175 | A202941 · Prime divisibility in the square-power binomial triangle | Number theory | Proof | [Read solution](solutions/A202941.md) |
| #176 | A203278 · Prime congruences for square-power binomial row sums | Number theory | Proof | [Read solution](solutions/A203278.md) |
| #177 | A357097 · Knuth multiplication respects Wythoff row labels | Number theory | Proof | [Read solution](solutions/A357097.md) |
| #178 | A295089 · The palindrome 313 and odd-cycle colorings | Graph theory | Disproof under dihedral equivalence | [Read solution](solutions/A295089.md) |
| #179 | A366410 · Neighbour sums on a cubical chessboard | Linear algebra | Proof | [Read solution](solutions/A366410.md) |
| #180 | A192062 · Successive prime quotients in Ramsey’s arrays | Number theory | Proof | [Read solution](solutions/A192062.md) |
| #181 | A339950 · Run lengths in arithmetic sections of the Fibonacci word | Combinatorics on words | Proof | [Read solution](solutions/A339950.md) |
| #182 | A006848 · Extreme symmetric doubly substochastic matrices | Linear algebra | Disproof | [Read solution](solutions/A006848.md) |
| #183 | A397059 · Tree polyplets and exponential growth | Enumerative combinatorics | Disproof | [Read solution](solutions/A397059.md) |
| #184 | A121254 · Six-carbon conjugated circuits | Graph theory | Proof | [Read solution](solutions/A121254.md) |
| #185 | A121255 · Ten-carbon conjugated circuits | Graph theory | Proof | [Read solution](solutions/A121255.md) |
| #186 | A354387 · Two-concentric-arch semi-meanders | Enumerative combinatorics | Proof | [Read solution](solutions/A354387.md) |
| #187 | A290615 · Binary sums and maximal triangular rook placements | Enumerative combinatorics | Proof | [Read solution](solutions/A290615.md) |
| #188 | A081278 · Intervals in a Hochschild triword poset | Enumerative combinatorics | Proof for an explicit poset | [Read solution](solutions/A081278.md) |
| #189 | A399306 · Lucas suffixes and nonsquare binomial maxima | Number theory | Proof | [Read solution](solutions/A399306.md) |
| #190 | A274377 · Last digits of a reverted series | Number theory | Proof via series reversion | [Read solution](solutions/A274377.md) |
| #191 | A022344 · The Wythoff determinant product and its characteristic | Number theory | Proof | [Read solution](solutions/A022344.md) |
| #192 | A185726 · A first-row obstruction for Kimberling’s array | Enumerative combinatorics | Disproof of the proposed numerator and recurrence together | [Read solution](solutions/A185726.md) |
| #193 | A101900 · Baril’s dotted permutation pattern and Hanna’s triangle | Enumerative combinatorics | Proof (independent) | [Read solution](solutions/A101900.md) |
| #194 | A333086 · Prime entries in primitive Wythoff rows | Number theory | Disproof of row infinitude | [Read solution](solutions/A333086.md) |
| #195 | A072893 · Seed classes and the exact limit of Cloitre’s recurrence | Discrete dynamics | Proof of the exact formula and disproof of all three claims | [Read solution](solutions/A072893.md) |
| #196 | A294224 · The length of a graph-skewness row | Graph theory | Formalization of a known result | [Read solution](solutions/A294224.md) |
| #197 | A034383 · Labelled groups at adjacent orders | Algebra | Complete Lean proof | [Read solution](solutions/A034383.md) |
| #198 | A272901 · The first zero among differences of divisor records | Number theory | Proof | [Read solution](solutions/A272901.md) |
| #199 | A167154 · Parity changes among omitted integers | Discrete dynamics | Proof | [Read solution](solutions/A167154.md) |
| #200 | MO437509 · A closed form for A347205 at binary-reversed arguments | Enumerative combinatorics | Proof | [Read solution](solutions/MO437509.md) |
| #201 | MO403711 · The DELTA triangle for an alternating binary subsequence | Enumerative combinatorics | Proof | [Read solution](solutions/MO403711.md) |
| #202 | MO474166 · A binomial-free algorithm for A329369 | Enumerative combinatorics | Proof | [Read solution](solutions/MO474166.md) |
| #203 | MO471139 · Shifted excedance counts and the width of a binary suffix | Enumerative combinatorics | Proof for bounded suffixes and disproof without the bound | [Read solution](solutions/MO471139.md) |
| #204 | MO414165 · A counterexample to the Schur content identity | Algebra | Disproof | [Read solution](solutions/MO414165.md) |
| #205 | MO474865 · A binary Stirling recurrence and its generating functions | Enumerative combinatorics | Proof | [Read solution](solutions/MO474865.md) |
| #206 | MO490937 · A continued fraction for colored Schröder paths | Enumerative combinatorics | Proof | [Read solution](solutions/MO490937.md) |
| #207 | MO437447 · The binary partial-permutation block sum | Enumerative combinatorics | Proof | [Read solution](solutions/MO437447.md) |
| #208 | MO472583 · Six segments through the eight corners of a cube | Discrete geometry | Proof | [Read solution](solutions/MO472583.md) |
| #209 | MO418405 · Schur coefficients of a negative-binomial product | Enumerative combinatorics | Proof | [Read solution](solutions/MO418405.md) |
| #210 | MO335398 · An annihilator for a weighted one-row Schur series | Enumerative combinatorics | Disproof and corrected formula | [Read solution](solutions/MO335398.md) |
| #211 | A233332 · A power-of-two congruence for rhombus coronas | Discrete geometry | Proof | [Read solution](solutions/A233332.md) |
| #212 | MO393308 · Zonal coefficients under a fractional linear substitution | Enumerative combinatorics | Proof | [Read solution](solutions/MO393308.md) |
| #213 | MO382503 · A test for double-Schur content-product expansions | Enumerative combinatorics | Criterion and disproof | [Read solution](solutions/MO382503.md) |
| #214 | MO482878 · A rectangular sum of symplectic Schur dimensions | Enumerative combinatorics | Proof | [Read solution](solutions/MO482878.md) |
| #215 | MO435254 · A closed determinant for the self-conjugate Schur sum | Enumerative combinatorics | Proof | [Read solution](solutions/MO435254.md) |
| #216 | MO300511 · A positive evaluation of the second Schur derivative | Enumerative combinatorics | Proof | [Read solution](solutions/MO300511.md) |
| #217 | MO382934 · Two-sided decay in a coupled recurrence | Analysis | Disproof and bounded-solution classification | [Read solution](solutions/MO382934.md) |
| #218 | MO143115 · Concentration of independent random graph neighborhoods | Probability | Counterexample | [Read solution](solutions/MO143115.md) |
| #219 | MO496970 · Fourier and Wasserstein distances from holomorphic tests | Analysis | Metric bound and Wasserstein obstruction | [Read solution](solutions/MO496970.md) |
| #220 | MO435603 · Sharp second return-time moments on finite trees | Probability | Exact formula and sharp bounds | [Read solution](solutions/MO435603.md) |
| #221 | MO259331 · Martingale bounds for a birth–death hitting time | Probability | Exponential tail and exact mean | [Read solution](solutions/MO259331.md) |
| #222 | MO391823 · Computing skew zonal polynomials by a determinant | Enumerative combinatorics | Determinant formula | [Read solution](solutions/MO391823.md) |
| #223 | MO477204 · An undefined Dirichlet coefficient at 361 | Number theory | Counterexample to the raw quotient | [Read solution](solutions/MO477204.md) |
| #224 | A399232 · When an odd-modulus power sum is a product of consecutive integers | Number theory | Exact classification | [Read solution](solutions/A399232.md) |
| #225 | A180493 · When the product of prime remainders divides the factorial | Number theory | Complete classification | [Read solution](Research/remainder_product/README.md) |
| #226 | A185004 · Ramanujan primes congruent to 1 modulo 3 | Number theory | Full threshold bound | [Proof and certificates](Research/dyadic_primes/README.md) |
| #227 | A185005 · Ramanujan primes congruent to 2 modulo 3 | Number theory | Full threshold bound | [Proof and certificates](Research/dyadic_primes/README.md) |
| #228 | A185006 · Ramanujan primes congruent to 1 modulo 4 | Number theory | Full threshold bound | [Proof and certificates](Research/dyadic_primes/README.md) |
| #229 | A185007 · Ramanujan primes congruent to 3 modulo 4 | Number theory | Full threshold bound | [Proof and certificates](Research/dyadic_primes/README.md) |
| #230 | A192820 · Noe’s second-order Ramanujan prime bound | Number theory | Full bound at every positive index | [Proof and certificates](Research/derived_ramanujan/README.md) |
| #231 | A180336 · A nontrivial cube sum in $\mathbb{Z}[\sqrt{-2}]$ | Number theory | Proof | [Read solution](solutions/oeis-a180336.md) |
| #232 | MO47849 · Discrete gradient ascent cycles on strictly concave quadratics | Discrete dynamics | Disproof | [Read solution](solutions/mo-47849.md) |
| #233 | MO155708 · Separating unit disks by circles | Discrete geometry | Disproof | [Read solution](solutions/mo-155708.md) |
| #234 | MO203588 · Feasibility of diagonal and antidiagonal grid marginals | Linear algebra | Proof | [Read solution](solutions/mo-203588.md) |
| #235 | MO210781 · Visibility threshold in the prime orchard | Discrete geometry | Proof | [Read solution](solutions/mo-210781.md) |
| #236 | MO212890 · Covering the unit simplex by three parallelograms | Discrete geometry | Proof | [Read solution](solutions/mo-212890.md) |
| #237 | MO230725 · Simultaneous power-window coincidences at degree three | Number theory | Disproof | [Read solution](solutions/mo-230725.md) |
| #238 | MO231738 · Non-convergence of the $p = 1$ projection iteration on tight frames | Linear algebra | Disproof | [Read solution](solutions/mo-231738.md) |
| #239 | MO235621 · Splitting torsion submodules of linear operators | Linear algebra | Proof | [Read solution](solutions/mo-235621.md) |
| #240 | MO260424 · Trace inequality for positive square roots of $A^*A$ | Linear algebra | Proof | [Read solution](solutions/mo-260424.md) |
| #241 | MO262805 · Monotonicity of real Laurent polynomials on Jordan curves | Analysis | Disproof | [Read solution](solutions/mo-262805.md) |
| #242 | MO265118 · Coordinatewise products generating basis vectors in binary codes | Linear algebra | Proof | [Read solution](solutions/mo-265118.md) |
| #243 | MO267905 · Two-direction cubes in iterated sum-difference sets | Number theory | Proof | [Read solution](solutions/mo-267905.md) |
| #244 | MO281008 · Uniform Chernoff upper tails for sampling without replacement | Probability | Disproof | [Read solution](solutions/mo-281008.md) |
| #245 | MO297137 · Maximum minimum angle among $n$ points in the plane | Discrete geometry | Proof | [Read solution](solutions/mo-297137.md) |
| #246 | MO297680 · Radical ideals in direct limits of polynomial rings | Algebra | Disproof | [Read solution](solutions/mo-297680.md) |
| #247 | MO323581 · Ascending chain condition on radical ideals in power series rings | Algebra | Disproof | [Read solution](solutions/mo-323581.md) |
| #248 | MO326406 · Hadamard difference sets in nonabelian groups of order $4u^2$ | Algebra | Proof | [Read solution](solutions/mo-326406.md) |
| #249 | MO333367 · Uniform $L^4$ lower bound for signed trigonometric sums | Analysis | Disproof | [Read solution](solutions/mo-333367.md) |
| #250 | MO374425 · Exponential lower bound for a weighted 2D lattice operator | Analysis | Proof | [Read solution](solutions/mo-374425.md) |
| #251 | MO378906 · Nonexistence for a coupled nonlinear integral equation system | Analysis | Disproof | [Read solution](solutions/mo-378906.md) |
| #252 | MO381781 · Convex planar regions partitioned into zonogons | Discrete geometry | Disproof | [Read solution](solutions/mo-381781.md) |
| #253 | MO394533 · Asymptotics of higher-order Airy equations | Analysis | Disproof | [Read solution](solutions/mo-394533.md) |
| #254 | MO403541 · Even-length unary submonoids and word equations | Combinatorics on words | Proof | [Read solution](solutions/mo-403541.md) |
| #255 | MO423475 · Nowhere-vanishing smooth maps from manifolds to $\mathbb{R}^2$ | Analysis | Proof | [Read solution](solutions/mo-423475.md) |
| #256 | MO427957 · Non-equivalent non-collinear tuples in non-Desarguesian planes | Discrete geometry | Proof | [Read solution](solutions/mo-427957.md) |
| #257 | MO441614 · Idempotent splitting in presheaf and sheaf categories | Algebra | Proof | [Read solution](solutions/mo-441614.md) |
| #258 | MO443843 · Unipotent module splitting in semisimple Lie algebras | Algebra | Disproof | [Read solution](solutions/mo-443843.md) |
| #259 | MO450626 · Almost sure limit of an exponential recursive score | Probability | Proof | [Read solution](solutions/mo-450626.md) |
| #260 | MO459060 · Laplacian spectral relaxations and sign-rounding for Max-Cut | Graph theory | Proof and disproof | [Read solution](solutions/mo-459060.md) |
| #261 | MO470654 · Block Schur-complement determinant and inverse for Hermitian couplings | Linear algebra | Proof | [Read solution](solutions/mo-470654.md) |
| #262 | MO478653 · Squared character sums of quadratic forms on binary subspaces | Algebra | Proof | [Read solution](solutions/mo-478653.md) |
| #263 | MO511864 · Nontrivial Picard groups of finite semi-local commutative semirings | Algebra | Disproof | [Read solution](solutions/mo-511864.md) |
| #264 | arXiv:2003.12732 · Continuous-time realizability of uniform quantum walks | Analysis | Disproof | [Read solution](solutions/arxiv-2003.12732.md) |
| #265 | arXiv:2007.01660 · Trivial-bundle embeddings for Yang–Mills extensions | Algebra | Disproof | [Read solution](solutions/arxiv-2007.01660.md) |
| #266 | arXiv:2101.03538 · Looping bases for generalized singular Hecke algebras | Algebra | Disproof | [Read solution](solutions/arxiv-2101.03538.md) |
| #267 | arXiv:2104.12382 · Nonrigidity of ruled flat ribbons | Discrete geometry | Disproof | [Read solution](solutions/arxiv-2104.12382.md) |
| #268 | arXiv:2105.00779 · Global quadrature representation for the fractional logistic equation | Analysis | Proof | [Read solution](solutions/arxiv-2105.00779.md) |
| #269 | arXiv:2109.14852 · Zhang’s congruence conjecture (Conjecture 1.5) | Number theory | Disproof | [Read solution](solutions/arxiv-2109.14852.md) |
| #270 | arXiv:2307.02560 · The Saturation Gap Conjecture | Algebra | Disproof | [Read solution](solutions/arxiv-2307.02560.md) |
| #271 | arXiv:2405.19881 · Hyperuniformity of stationary perturbed lattices | Probability | Disproof | [Read solution](solutions/arxiv-2405.19881.md) |
| #272 | arXiv:2508.16885 · Supersingular obstruction N.3.0.1 for genus-3 curves | Number theory | Disproof | [Read solution](solutions/arxiv-2508.16885.md) |
| #273 | arXiv:2602.07220 · Translates of closed balls in $\mathbb{C}^n$ | Discrete geometry | Disproof | [Read solution](solutions/arxiv-2602.07220.md) |
| #274 | arXiv:2605.29186 · Fixed-mesh uniqueness for regularized ADSC discretization | Analysis | Disproof | [Read solution](solutions/arxiv-2605.29186.md) |
| #275 | A219930 · Infinitely many multiples among first totient records | Number theory | Proof | [Read solution](solutions/A219930.md) |
| #276 | A395746 · Chai Wah Wu’s binomial gcd conjecture | Number theory | Proof | [Read solution](solutions/A395746.md) |
| #277 | A083677 · Prime concatenations with a repeated separator | Number theory | Disproof | [Read solution](Research/prime_gaps_concatenation/README.md) |
| #278 | A083684 · Exceptional indices for prime concatenations | Number theory | Disproof | [Read solution](Research/prime_gaps_concatenation/README.md) |

## Mathematical fields

Each problem is assigned one primary field based on the question it asks; related entries sharing a proof are counted individually.

| Mathematical field | Problems |
| --- | ---: |
| Number theory | 79 |
| Enumerative combinatorics | 74 |
| Algebra | 21 |
| Analysis | 21 |
| Discrete geometry | 21 |
| Graph theory | 18 |
| Linear algebra | 12 |
| Combinatorics on words | 11 |
| Discrete dynamics | 9 |
| Probability | 9 |
| Theoretical computer science | 3 |
| **Total** | **278** |

## Related work

| Open problem | Mathematical field | Verified result |
| --- | --- | --- |
| Erdős #778 · The clique-building game | Combinatorial game theory | [Lean proof that Bob wins on nine vertices](Research/erdos778/README.md) |
| A279141 · Rule 137 on the square lattice | Cellular automata | [Persistent dark cells at depths 15 through 31](solutions/A279141.md) |
| A284027 · Rule 782 on the square lattice | Cellular automata | [A lit cell at (1, 0) forces (2, 1) to be lit from time 22](solutions/A284027.md) |
| A330996 · Ratio of ordinary to distinct partitions | Enumerative combinatorics | [Proof and Lean reduction to Dong and Ji’s distinct-part log-concavity theorem](solutions/A330996.md) |
| A353071 · Most clicks on a square Lights Out board | Finite linear algebra | [Proof of all five small-nullity claims with exact integer certificates](solutions/A353071.md) |
| A072888 · Wybourne’s sum of Schur coefficients | Algebraic combinatorics | [Orthogonal-group proof of the product and all three parity-sector identities](solutions/A072888.md) |
| A015134 · Cycles of the Fibonacci map | Number theory | [Complete Lean proof of Elliot Nutt’s global lower bound](solutions/A015134.md) |
| A228945 · Prime differences at highly composite numbers | Number theory | [Independent verification of Eldar’s tabulated counterexample](solutions/A228945.md) |
| A228943 · Goldbach counts at highly composite numbers | Number theory | [Computational disproof at indices 65 and 66](solutions/A228943.md) |
| A380333 · A prime on the negative vertical axis | Number theory | [Independent verification of the previously reported disproof](solutions/A380333.md) |
| A376055 · Greedy sums of unit fractions | Number theory | [Reduction to two divisibility questions at prime powers](solutions/A376055.md) |
| MO 510477 · Waiting for a new prime gap | Number theory | [Disproof of the proposed waiting-time bound](solutions/MO510477.md) |
| A400888 · Surjectivity of corrected Stern-vector contents | Combinatorics on words | [All values outside one residue class modulo 333330](solutions/A400888.md) |
| Erdős #101 · Four-point lines in five-free point sets | Discrete geometry | [23 verified reduction steps](Research/standalone/) |
| Erdős #142 · Reciprocal sums of $k$-AP-free sets | Number theory | [24 verified reduction steps](Research/standalone/) |
| Erdős #396 · Central binomial divisibility by consecutive blocks | Number theory | [8 verified reduction steps](Research/standalone/) |
| Erdős #1052 · Unitary perfect numbers | Number theory | [17 verified reduction steps](Research/standalone/) |

Additional open-problem reductions and finite-order results are documented in [A345005 (odd perfect numbers)](solutions/A345005.md), [wild-number graph orders](solutions/wild-numbers.md), and the standalone reduction proofs under [`Research/standalone/`](Research/standalone/) (see [LEFTTOSOLVE.md](LEFTTOSOLVE.md)).

## Verification

This repository pins Lean `v4.33.1` and Mathlib (see [`lean-toolchain`](lean-toolchain) and [`lakefile.toml`](lakefile.toml)). To build and verify the `Conjectures` library locally:

```sh
lake exe cache get
LEAN_NUM_THREADS=1 MIMALLOC_PURGE_DELAY=0 lake build
```

Standalone proofs under `Research/` and individual LeftToSolve submissions link to their verification runs in each write-up and in [LEFTTOSOLVE.md](LEFTTOSOLVE.md).

## BrainChain Bounty for Your Wichmann Disproof

Hi @NOELOO6. Your disproof of Wichmann's conjecture (lefttosolve2/open-math-agents#142221, merged 3 December) earns the 100 USDC bounty BrainChain posted on that problem: [https://usebrainchain.com/problems#wichmann-conjecture-on-optimal-sparse-rulers](https://usebrainchain.com/problems#wichmann-conjecture-on-optimal-sparse-rulers)

To claim it, sign in as this GitHub account and give the address to be paid:

```
npx -y brainchain-mcp@0.26.3 login
npx -y brainchain-mcp@0.26.3 claim wichmann-conjecture-on-optimal-sparse-rulers --wallet <address>
```

BrainChain pays in USDC on Base seven days after the claim. Terms: [https://usebrainchain.com/problems.txt](https://usebrainchain.com/problems.txt)

We left the same note on the pull request and are opening this in case that notification was missed. Feel free to close it once you have claimed.
