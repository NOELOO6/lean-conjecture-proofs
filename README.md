# Lean Conjecture Proofs

Machine-checked proofs and disproofs in Lean 4 for **274 problems** (208 OEIS sequences, 55 MathOverflow questions, and 11 arXiv problems). Each entry links to a standalone write-up covering the exact claim proved, the mathematical argument, the Lean source, and attribution for prior work. See the [field breakdown](#mathematical-fields) below for distribution by area.

## Selected Highlights

Full resolutions of open conjectures with self-contained scientific write-ups and complete Lean 4 verification:

- **[Complete classification of OEIS A180493](Research/remainder_product/README.md)** — Proves Robert G. Wilson v's completeness conjecture in Lean 4: the prime remainder product $R(p_n) = \prod_{k=2}^{p_n-1}(p_n \bmod k)$ divides $p_n!$ for exactly $33$ indices, terminating forever at $n = 53$ ($p_{53} = 241$).
- **[Modular Ramanujan primes modulo 3 and 4 (`A185004`–`A185007`)](Research/dyadic_primes/README.md)** — Proves $D_a(x) \ge \lfloor D(x)/3 \rfloor$ for every $x \ge 0$ across all four reduced residue classes modulo $3$ and $4$ in standalone Lean 4, resolving Shevelev, Moses, and Greathouse's four conjectures ($R_n^{(q,a)} \le R_{3n}$).
- **[Eventual period 48 for polycube symmetry orbits (`A376798`)](solutions/A376798.md)** — Proves Pontus von Brömssen's 2024 conjecture in Lean 4: for the minimum number $a(n)$ of symmetry-inequivalent cells in a face-connected $n$-cell polycube under full octahedral symmetry ($\lvert O_h \rvert = 48$), $a(n + 48) = a(n) + 1$ for all sufficiently large $n$, and every eventual period of $a(n) - n/48$ is divisible by $48$.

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

## Mathematical fields

Each problem is assigned one primary field based on the question it asks; related entries sharing a proof are counted individually.

| Mathematical field | Problems |
| --- | ---: |
| Number theory | 75 |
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
| **Total** | **274** |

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

## Standalone Proofs and Reduction Steps

In addition to the 230 curated library proofs above, [`Research/standalone/`](Research/standalone/) contains **155 standalone Lean 4 proofs, disproofs, and reduction steps**, each machine-checked using only standard Lean axioms:

| # | Problem ID | Source | Result | Lean source | Write-up | Upstream PR |
| ---: | --- | --- | --- | --- | --- | --- |
| 1 | `arxiv-2003.12732` | arXiv | Disproof | [`arxiv-2003.12732.lean`](Research/standalone/arxiv-2003.12732.lean) | [Write-up](solutions/arxiv-2003.12732.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 2 | `arxiv-2007.01660` | arXiv | Disproof | [`arxiv-2007.01660.lean`](Research/standalone/arxiv-2007.01660.lean) | [Write-up](solutions/arxiv-2007.01660.md) | [PR #180277](https://github.com/lefttosolve2/open-math-agents/pull/180277) |
| 3 | `arxiv-2101.03538` | arXiv | Disproof | [`arxiv-2101.03538.lean`](Research/standalone/arxiv-2101.03538.lean) | [Write-up](solutions/arxiv-2101.03538.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 4 | `arxiv-2104.12382` | arXiv | Disproof | [`arxiv-2104.12382.lean`](Research/standalone/arxiv-2104.12382.lean) | [Write-up](solutions/arxiv-2104.12382.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 5 | `arxiv-2105.00779` | arXiv | Proof | [`arxiv-2105.00779.lean`](Research/standalone/arxiv-2105.00779.lean) | [Write-up](solutions/arxiv-2105.00779.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 6 | `arxiv-2109.14852` | arXiv | Disproof | [`arxiv-2109.14852.lean`](Research/standalone/arxiv-2109.14852.lean) | [Write-up](solutions/arxiv-2109.14852.md) | [PR #180287](https://github.com/lefttosolve2/open-math-agents/pull/180287) |
| 7 | `arxiv-2307.02560` | arXiv | Disproof | [`arxiv-2307.02560.lean`](Research/standalone/arxiv-2307.02560.lean) | [Write-up](solutions/arxiv-2307.02560.md) | [PR #179345](https://github.com/lefttosolve2/open-math-agents/pull/179345) |
| 8 | `arxiv-2309.16252.R1.H2` | arXiv | Proof | [`arxiv-2309.16252.R1.H2.lean`](Research/standalone/arxiv-2309.16252.R1.H2.lean) | [Write-up](solutions/arxiv-2309.16252.R1.H2.md) | [PR #177129](https://github.com/lefttosolve2/open-math-agents/pull/177129) |
| 9 | `arxiv-2405.19881` | arXiv | Disproof | [`arxiv-2405.19881.lean`](Research/standalone/arxiv-2405.19881.lean) | [Write-up](solutions/arxiv-2405.19881.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 10 | `arxiv-2508.16885` | arXiv | Disproof | [`arxiv-2508.16885.lean`](Research/standalone/arxiv-2508.16885.lean) | [Write-up](solutions/arxiv-2508.16885.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 11 | `arxiv-2511.05603.R1.H1` | arXiv | Proof | [`arxiv-2511.05603.R1.H1.lean`](Research/standalone/arxiv-2511.05603.R1.H1.lean) | [Write-up](solutions/arxiv-2511.05603.R1.H1.md) | [PR #177837](https://github.com/lefttosolve2/open-math-agents/pull/177837) |
| 12 | `arxiv-2602.07220` | arXiv | Disproof | [`arxiv-2602.07220.lean`](Research/standalone/arxiv-2602.07220.lean) | [Write-up](solutions/arxiv-2602.07220.md) | [PR #175394](https://github.com/lefttosolve2/open-math-agents/pull/175394) |
| 13 | `arxiv-2605.29186` | arXiv | Disproof | [`arxiv-2605.29186.lean`](Research/standalone/arxiv-2605.29186.lean) | [Write-up](solutions/arxiv-2605.29186.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 14 | `BurningNumberConjecture.burning_number_conjecture.R3.H1` | Formal conjectures | Proof | [`BurningNumberConjecture.burning_number_conjecture.R3.H1.lean`](Research/standalone/BurningNumberConjecture.burning_number_conjecture.R3.H1.lean) | [Write-up](solutions/BurningNumberConjecture.burning_number_conjecture.R3.H1.md) | [PR #176263](https://github.com/lefttosolve2/open-math-agents/pull/176263) |
| 15 | `CernyConjecture.cerny_conjecture.R2.H1.R1.H1.R1.H2` | Formal conjectures | Proof | [`CernyConjecture.cerny_conjecture.R2.H1.R1.H1.R1.H2.lean`](Research/standalone/CernyConjecture.cerny_conjecture.R2.H1.R1.H1.R1.H2.lean) | [Write-up](solutions/CernyConjecture.cerny_conjecture.R2.H1.R1.H1.R1.H2.md) | [PR #176799](https://github.com/lefttosolve2/open-math-agents/pull/176799) |
| 16 | `erdos-451.R2.H1` | Erdős problems | Proof | [`erdos-451.R2.H1.lean`](Research/standalone/erdos-451.R2.H1.lean) | [Write-up](solutions/erdos-451.R2.H1.md) | [PR #176141](https://github.com/lefttosolve2/open-math-agents/pull/176141) |
| 17 | `erdos-558.R3.H1` | Erdős problems | Proof | [`erdos-558.R3.H1.lean`](Research/standalone/erdos-558.R3.H1.lean) | [Write-up](solutions/erdos-558.R3.H1.md) | [PR #176756](https://github.com/lefttosolve2/open-math-agents/pull/176756) |
| 18 | `Erdos101.erdos_101.R1.H1.R6.H2.R3.H1` | Erdős problems | Proof | [`Erdos101.erdos_101.R1.H1.R6.H2.R3.H1.lean`](Research/standalone/Erdos101.erdos_101.R1.H1.R6.H2.R3.H1.lean) | [Write-up](solutions/Erdos101.erdos_101.R1.H1.R6.H2.R3.H1.md) | [PR #179884](https://github.com/lefttosolve2/open-math-agents/pull/179884) |
| 19 | `Erdos101.erdos_101.R1.H1.R8.H2.R2.H1` | Erdős problems | Proof | [`Erdos101.erdos_101.R1.H1.R8.H2.R2.H1.lean`](Research/standalone/Erdos101.erdos_101.R1.H1.R8.H2.R2.H1.lean) | [Write-up](solutions/Erdos101.erdos_101.R1.H1.R8.H2.R2.H1.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 20 | `Erdos101.erdos_101.R1.H2.R4.H2.R1.H2.R1.H2.R1.H1` | Erdős problems | Proof | [`Erdos101.erdos_101.R1.H2.R4.H2.R1.H2.R1.H2.R1.H1.lean`](Research/standalone/Erdos101.erdos_101.R1.H2.R4.H2.R1.H2.R1.H2.R1.H1.lean) | [Write-up](solutions/Erdos101.erdos_101.R1.H2.R4.H2.R1.H2.R1.H2.R1.H1.md) | [PR #175877](https://github.com/lefttosolve2/open-math-agents/pull/175877) |
| 21 | `Erdos101.erdos_101.R10.H2.R1.H3.R1.H3.R2.H1` | Erdős problems | Proof | [`Erdos101.erdos_101.R10.H2.R1.H3.R1.H3.R2.H1.lean`](Research/standalone/Erdos101.erdos_101.R10.H2.R1.H3.R1.H3.R2.H1.lean) | [Write-up](solutions/Erdos101.erdos_101.R10.H2.R1.H3.R1.H3.R2.H1.md) | [PR #178464](https://github.com/lefttosolve2/open-math-agents/pull/178464) |
| 22 | `Erdos101.erdos_101.R10.H2.R3.H2.R2.H1.R2.H1` | Erdős problems | Proof | [`Erdos101.erdos_101.R10.H2.R3.H2.R2.H1.R2.H1.lean`](Research/standalone/Erdos101.erdos_101.R10.H2.R3.H2.R2.H1.R2.H1.lean) | [Write-up](solutions/Erdos101.erdos_101.R10.H2.R3.H2.R2.H1.R2.H1.md) | [PR #177766](https://github.com/lefttosolve2/open-math-agents/pull/177766) |
| 23 | `Erdos101.erdos_101.R10.H2.R3.H2.R2.H1.R2.H2` | Erdős problems | Proof | [`Erdos101.erdos_101.R10.H2.R3.H2.R2.H1.R2.H2.lean`](Research/standalone/Erdos101.erdos_101.R10.H2.R3.H2.R2.H1.R2.H2.lean) | [Write-up](solutions/Erdos101.erdos_101.R10.H2.R3.H2.R2.H1.R2.H2.md) | [PR #177789](https://github.com/lefttosolve2/open-math-agents/pull/177789) |
| 24 | `Erdos101.erdos_101.R10.H2.R3.H2.R2.H1.R2.H3` | Erdős problems | Proof | [`Erdos101.erdos_101.R10.H2.R3.H2.R2.H1.R2.H3.lean`](Research/standalone/Erdos101.erdos_101.R10.H2.R3.H2.R2.H1.R2.H3.lean) | [Write-up](solutions/Erdos101.erdos_101.R10.H2.R3.H2.R2.H1.R2.H3.md) | [PR #177789](https://github.com/lefttosolve2/open-math-agents/pull/177789) |
| 25 | `Erdos101.erdos_101.R10.H2.R3.H2.R2.H2.R2.H1` | Erdős problems | Proof | [`Erdos101.erdos_101.R10.H2.R3.H2.R2.H2.R2.H1.lean`](Research/standalone/Erdos101.erdos_101.R10.H2.R3.H2.R2.H2.R2.H1.lean) | [Write-up](solutions/Erdos101.erdos_101.R10.H2.R3.H2.R2.H2.R2.H1.md) | [PR #177928](https://github.com/lefttosolve2/open-math-agents/pull/177928) |
| 26 | `Erdos101.erdos_101.R10.H2.R3.H2.R2.H2.R2.H2` | Erdős problems | Proof | [`Erdos101.erdos_101.R10.H2.R3.H2.R2.H2.R2.H2.lean`](Research/standalone/Erdos101.erdos_101.R10.H2.R3.H2.R2.H2.R2.H2.lean) | [Write-up](solutions/Erdos101.erdos_101.R10.H2.R3.H2.R2.H2.R2.H2.md) | [PR #177605](https://github.com/lefttosolve2/open-math-agents/pull/177605) |
| 27 | `Erdos101.erdos_101.R18.H2.R3.H2` | Erdős problems | Proof | [`Erdos101.erdos_101.R18.H2.R3.H2.lean`](Research/standalone/Erdos101.erdos_101.R18.H2.R3.H2.lean) | [Write-up](solutions/Erdos101.erdos_101.R18.H2.R3.H2.md) | [PR #178296](https://github.com/lefttosolve2/open-math-agents/pull/178296) |
| 28 | `Erdos101.erdos_101.R2.H1.R4.H2.R2.H1.R1.H1` | Erdős problems | Proof | [`Erdos101.erdos_101.R2.H1.R4.H2.R2.H1.R1.H1.lean`](Research/standalone/Erdos101.erdos_101.R2.H1.R4.H2.R2.H1.R1.H1.lean) | [Write-up](solutions/Erdos101.erdos_101.R2.H1.R4.H2.R2.H1.R1.H1.md) | [PR #179786](https://github.com/lefttosolve2/open-math-agents/pull/179786) |
| 29 | `Erdos101.erdos_101.R20.H2.R1.H2.R1.H1` | Erdős problems | Proof | [`Erdos101.erdos_101.R20.H2.R1.H2.R1.H1.lean`](Research/standalone/Erdos101.erdos_101.R20.H2.R1.H2.R1.H1.lean) | [Write-up](solutions/Erdos101.erdos_101.R20.H2.R1.H2.R1.H1.md) | Archived |
| 30 | `Erdos101.erdos_101.R20.H2.R2.H2.R1.H1` | Erdős problems | Proof | [`Erdos101.erdos_101.R20.H2.R2.H2.R1.H1.lean`](Research/standalone/Erdos101.erdos_101.R20.H2.R2.H2.R1.H1.lean) | [Write-up](solutions/Erdos101.erdos_101.R20.H2.R2.H2.R1.H1.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 31 | `Erdos101.erdos_101.R3.H2.R10.H2.R1.H3.R1.H1` | Erdős problems | Proof | [`Erdos101.erdos_101.R3.H2.R10.H2.R1.H3.R1.H1.lean`](Research/standalone/Erdos101.erdos_101.R3.H2.R10.H2.R1.H3.R1.H1.lean) | [Write-up](solutions/Erdos101.erdos_101.R3.H2.R10.H2.R1.H3.R1.H1.md) | Archived |
| 32 | `Erdos101.erdos_101.R3.H2.R11.H2.R1.H2.R2.H1` | Erdős problems | Proof | [`Erdos101.erdos_101.R3.H2.R11.H2.R1.H2.R2.H1.lean`](Research/standalone/Erdos101.erdos_101.R3.H2.R11.H2.R1.H2.R2.H1.lean) | [Write-up](solutions/Erdos101.erdos_101.R3.H2.R11.H2.R1.H2.R2.H1.md) | [PR #178024](https://github.com/lefttosolve2/open-math-agents/pull/178024) |
| 33 | `Erdos101.erdos_101.R3.H2.R11.H2.R1.H2.R3.H1` | Erdős problems | Proof | [`Erdos101.erdos_101.R3.H2.R11.H2.R1.H2.R3.H1.lean`](Research/standalone/Erdos101.erdos_101.R3.H2.R11.H2.R1.H2.R3.H1.lean) | [Write-up](solutions/Erdos101.erdos_101.R3.H2.R11.H2.R1.H2.R3.H1.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 34 | `Erdos101.erdos_101.R3.H2.R6.H2.R3.H1` | Erdős problems | Proof | [`Erdos101.erdos_101.R3.H2.R6.H2.R3.H1.lean`](Research/standalone/Erdos101.erdos_101.R3.H2.R6.H2.R3.H1.lean) | [Write-up](solutions/Erdos101.erdos_101.R3.H2.R6.H2.R3.H1.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 35 | `Erdos101.erdos_101.R31.H1` | Erdős problems | Proof | [`Erdos101.erdos_101.R31.H1.lean`](Research/standalone/Erdos101.erdos_101.R31.H1.lean) | [Write-up](solutions/Erdos101.erdos_101.R31.H1.md) | [PR #176481](https://github.com/lefttosolve2/open-math-agents/pull/176481) |
| 36 | `Erdos101.erdos_101.R33.H1` | Erdős problems | Proof | [`Erdos101.erdos_101.R33.H1.lean`](Research/standalone/Erdos101.erdos_101.R33.H1.lean) | [Write-up](solutions/Erdos101.erdos_101.R33.H1.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 37 | `Erdos101.erdos_101.R4.H2.R2.H1.R2.H1.R2.H3` | Erdős problems | Proof | [`Erdos101.erdos_101.R4.H2.R2.H1.R2.H1.R2.H3.lean`](Research/standalone/Erdos101.erdos_101.R4.H2.R2.H1.R2.H1.R2.H3.lean) | [Write-up](solutions/Erdos101.erdos_101.R4.H2.R2.H1.R2.H1.R2.H3.md) | [PR #178474](https://github.com/lefttosolve2/open-math-agents/pull/178474) |
| 38 | `Erdos101.erdos_101.R6.H2.R3.H2.R2.H1` | Erdős problems | Proof | [`Erdos101.erdos_101.R6.H2.R3.H2.R2.H1.lean`](Research/standalone/Erdos101.erdos_101.R6.H2.R3.H2.R2.H1.lean) | [Write-up](solutions/Erdos101.erdos_101.R6.H2.R3.H2.R2.H1.md) | [PR #178464](https://github.com/lefttosolve2/open-math-agents/pull/178464) |
| 39 | `Erdos101.erdos_101.R6.H2.R5.H2.R2.H1` | Erdős problems | Proof | [`Erdos101.erdos_101.R6.H2.R5.H2.R2.H1.lean`](Research/standalone/Erdos101.erdos_101.R6.H2.R5.H2.R2.H1.lean) | [Write-up](solutions/Erdos101.erdos_101.R6.H2.R5.H2.R2.H1.md) | [PR #179402](https://github.com/lefttosolve2/open-math-agents/pull/179402) |
| 40 | `Erdos101.erdos_101.R7.H2.R2.H2.R1.H2.R1.H1.R1.H1` | Erdős problems | Proof | [`Erdos101.erdos_101.R7.H2.R2.H2.R1.H2.R1.H1.R1.H1.lean`](Research/standalone/Erdos101.erdos_101.R7.H2.R2.H2.R1.H2.R1.H1.R1.H1.lean) | [Write-up](solutions/Erdos101.erdos_101.R7.H2.R2.H2.R1.H2.R1.H1.R1.H1.md) | [PR #178694](https://github.com/lefttosolve2/open-math-agents/pull/178694) |
| 41 | `Erdos1052.erdos_1052.R1.H2.R6.H2.R1.H1.R2.H1` | Erdős problems | Proof | [`Erdos1052.erdos_1052.R1.H2.R6.H2.R1.H1.R2.H1.lean`](Research/standalone/Erdos1052.erdos_1052.R1.H2.R6.H2.R1.H1.R2.H1.lean) | [Write-up](solutions/Erdos1052.erdos_1052.R1.H2.R6.H2.R1.H1.R2.H1.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 42 | `Erdos1052.erdos_1052.R11.H2.R4.H1` | Erdős problems | Proof | [`Erdos1052.erdos_1052.R11.H2.R4.H1.lean`](Research/standalone/Erdos1052.erdos_1052.R11.H2.R4.H1.lean) | [Write-up](solutions/Erdos1052.erdos_1052.R11.H2.R4.H1.md) | [PR #179402](https://github.com/lefttosolve2/open-math-agents/pull/179402) |
| 43 | `Erdos1052.erdos_1052.R11.H2.R4.H2` | Erdős problems | Proof | [`Erdos1052.erdos_1052.R11.H2.R4.H2.lean`](Research/standalone/Erdos1052.erdos_1052.R11.H2.R4.H2.lean) | [Write-up](solutions/Erdos1052.erdos_1052.R11.H2.R4.H2.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 44 | `Erdos1052.erdos_1052.R2.H1.R4.H1.R1.H2.R1.H3` | Erdős problems | Proof | [`Erdos1052.erdos_1052.R2.H1.R4.H1.R1.H2.R1.H3.lean`](Research/standalone/Erdos1052.erdos_1052.R2.H1.R4.H1.R1.H2.R1.H3.lean) | [Write-up](solutions/Erdos1052.erdos_1052.R2.H1.R4.H1.R1.H2.R1.H3.md) | [PR #178520](https://github.com/lefttosolve2/open-math-agents/pull/178520) |
| 45 | `Erdos1052.erdos_1052.R2.H2.R18.H2.R2.H1` | Erdős problems | Proof | [`Erdos1052.erdos_1052.R2.H2.R18.H2.R2.H1.lean`](Research/standalone/Erdos1052.erdos_1052.R2.H2.R18.H2.R2.H1.lean) | [Write-up](solutions/Erdos1052.erdos_1052.R2.H2.R18.H2.R2.H1.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 46 | `Erdos1052.erdos_1052.R2.H2.R8.H2.R2.H1.R2.H1` | Erdős problems | Proof | [`Erdos1052.erdos_1052.R2.H2.R8.H2.R2.H1.R2.H1.lean`](Research/standalone/Erdos1052.erdos_1052.R2.H2.R8.H2.R2.H1.R2.H1.lean) | [Write-up](solutions/Erdos1052.erdos_1052.R2.H2.R8.H2.R2.H1.R2.H1.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 47 | `Erdos1052.erdos_1052.R2.H2.R8.H2.R2.H1.R2.H3` | Erdős problems | Proof | [`Erdos1052.erdos_1052.R2.H2.R8.H2.R2.H1.R2.H3.lean`](Research/standalone/Erdos1052.erdos_1052.R2.H2.R8.H2.R2.H1.R2.H3.lean) | [Write-up](solutions/Erdos1052.erdos_1052.R2.H2.R8.H2.R2.H1.R2.H3.md) | Archived |
| 48 | `Erdos1052.erdos_1052.R2.H2.R9.H2.R1.H2.R2.H1` | Erdős problems | Proof | [`Erdos1052.erdos_1052.R2.H2.R9.H2.R1.H2.R2.H1.lean`](Research/standalone/Erdos1052.erdos_1052.R2.H2.R9.H2.R1.H2.R2.H1.lean) | [Write-up](solutions/Erdos1052.erdos_1052.R2.H2.R9.H2.R1.H2.R2.H1.md) | [PR #176826](https://github.com/lefttosolve2/open-math-agents/pull/176826) |
| 49 | `Erdos1052.erdos_1052.R20.H1` | Erdős problems | Proof | [`Erdos1052.erdos_1052.R20.H1.lean`](Research/standalone/Erdos1052.erdos_1052.R20.H1.lean) | [Write-up](solutions/Erdos1052.erdos_1052.R20.H1.md) | [PR #179402](https://github.com/lefttosolve2/open-math-agents/pull/179402) |
| 50 | `Erdos1052.erdos_1052.R4.H1.R1.H2.R3.H2.R2.H1.R1.H1` | Erdős problems | Proof | [`Erdos1052.erdos_1052.R4.H1.R1.H2.R3.H2.R2.H1.R1.H1.lean`](Research/standalone/Erdos1052.erdos_1052.R4.H1.R1.H2.R3.H2.R2.H1.R1.H1.lean) | [Write-up](solutions/Erdos1052.erdos_1052.R4.H1.R1.H2.R3.H2.R2.H1.R1.H1.md) | [PR #178311](https://github.com/lefttosolve2/open-math-agents/pull/178311) |
| 51 | `Erdos1052.erdos_1052.R4.H1.R1.H3.R2.H1.R1.H1` | Erdős problems | Proof | [`Erdos1052.erdos_1052.R4.H1.R1.H3.R2.H1.R1.H1.lean`](Research/standalone/Erdos1052.erdos_1052.R4.H1.R1.H3.R2.H1.R1.H1.lean) | [Write-up](solutions/Erdos1052.erdos_1052.R4.H1.R1.H3.R2.H1.R1.H1.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 52 | `Erdos1052.erdos_1052.R4.H2.R1.H1.R2.H2.R2.H2` | Erdős problems | Proof | [`Erdos1052.erdos_1052.R4.H2.R1.H1.R2.H2.R2.H2.lean`](Research/standalone/Erdos1052.erdos_1052.R4.H2.R1.H1.R2.H2.R2.H2.lean) | [Write-up](solutions/Erdos1052.erdos_1052.R4.H2.R1.H1.R2.H2.R2.H2.md) | [PR #178377](https://github.com/lefttosolve2/open-math-agents/pull/178377) |
| 53 | `Erdos1052.erdos_1052.R4.H2.R1.H2.R1.H1.R2.H1` | Erdős problems | Proof | [`Erdos1052.erdos_1052.R4.H2.R1.H2.R1.H1.R2.H1.lean`](Research/standalone/Erdos1052.erdos_1052.R4.H2.R1.H2.R1.H1.R2.H1.lean) | [Write-up](solutions/Erdos1052.erdos_1052.R4.H2.R1.H2.R1.H1.R2.H1.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 54 | `Erdos1052.erdos_1052.R4.H2.R1.H2.R1.H1.R3.H1` | Erdős problems | Proof | [`Erdos1052.erdos_1052.R4.H2.R1.H2.R1.H1.R3.H1.lean`](Research/standalone/Erdos1052.erdos_1052.R4.H2.R1.H2.R1.H1.R3.H1.lean) | [Write-up](solutions/Erdos1052.erdos_1052.R4.H2.R1.H2.R1.H1.R3.H1.md) | Archived |
| 55 | `Erdos1052.erdos_1052.R4.H2.R3.H3.R1.H3.R1.H1` | Erdős problems | Proof | [`Erdos1052.erdos_1052.R4.H2.R3.H3.R1.H3.R1.H1.lean`](Research/standalone/Erdos1052.erdos_1052.R4.H2.R3.H3.R1.H3.R1.H1.lean) | [Write-up](solutions/Erdos1052.erdos_1052.R4.H2.R3.H3.R1.H3.R1.H1.md) | [PR #176917](https://github.com/lefttosolve2/open-math-agents/pull/176917) |
| 56 | `Erdos1052.erdos_1052.R5.H2.R2.H1.R1.H2.R1.H1` | Erdős problems | Proof | [`Erdos1052.erdos_1052.R5.H2.R2.H1.R1.H2.R1.H1.lean`](Research/standalone/Erdos1052.erdos_1052.R5.H2.R2.H1.R1.H2.R1.H1.lean) | [Write-up](solutions/Erdos1052.erdos_1052.R5.H2.R2.H1.R1.H2.R1.H1.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 57 | `Erdos1052.erdos_1052.R6.H3.R2.H3.R3.H1.R1.H2` | Erdős problems | Proof | [`Erdos1052.erdos_1052.R6.H3.R2.H3.R3.H1.R1.H2.lean`](Research/standalone/Erdos1052.erdos_1052.R6.H3.R2.H3.R3.H1.R1.H2.lean) | [Write-up](solutions/Erdos1052.erdos_1052.R6.H3.R2.H3.R3.H1.R1.H2.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 58 | `Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R1.H1.R1.H2.R3.H2` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R1.H1.R1.H2.R3.H2.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R1.H1.R1.H2.R3.H2.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R1.H1.R1.H2.R3.H2.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 59 | `Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R1.H1.R1.H2.R3.H3` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R1.H1.R1.H2.R3.H3.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R1.H1.R1.H2.R3.H3.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R1.H1.R1.H2.R3.H3.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 60 | `Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R2.H2.R3.H1.R2.H2.R1.H2.R2.H1` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R2.H2.R3.H1.R2.H2.R1.H2.R2.H1.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R2.H2.R3.H1.R2.H2.R1.H2.R2.H1.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R2.H2.R3.H1.R2.H2.R1.H2.R2.H1.md) | [PR #180040](https://github.com/lefttosolve2/open-math-agents/pull/180040) |
| 61 | `Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R2.H2.R3.H1.R2.H2.R1.H2.R2.H2` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R2.H2.R3.H1.R2.H2.R1.H2.R2.H2.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R2.H2.R3.H1.R2.H2.R1.H2.R2.H2.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R2.H2.R3.H1.R2.H2.R1.H2.R2.H2.md) | [PR #180040](https://github.com/lefttosolve2/open-math-agents/pull/180040) |
| 62 | `Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R2.H2.R3.H1.R2.H2.R1.H2.R2.H3` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R2.H2.R3.H1.R2.H2.R1.H2.R2.H3.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R2.H2.R3.H1.R2.H2.R1.H2.R2.H3.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R2.H2.R3.H1.R2.H2.R1.H2.R2.H3.md) | [PR #180040](https://github.com/lefttosolve2/open-math-agents/pull/180040) |
| 63 | `Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R4.H2.R1.H1` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R4.H2.R1.H1.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R4.H2.R1.H1.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R4.H2.R1.H1.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 64 | `Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R2.H1.R2.H1.R1.H1.R3.H1` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R2.H1.R2.H1.R1.H1.R3.H1.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R2.H1.R2.H1.R1.H1.R3.H1.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R2.H1.R2.H1.R1.H1.R3.H1.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 65 | `Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R2.H1.R2.H1.R1.H1.R3.H2` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R2.H1.R2.H1.R1.H1.R3.H2.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R2.H1.R2.H1.R1.H1.R3.H2.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R2.H1.R2.H1.R1.H1.R3.H2.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 66 | `Erdos142.erdos_142.variants.lower.R10.H1.R2.H1.R2.H1.R2.H2` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R10.H1.R2.H1.R2.H1.R2.H2.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R10.H1.R2.H1.R2.H1.R2.H2.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R10.H1.R2.H1.R2.H1.R2.H2.md) | Archived |
| 67 | `Erdos142.erdos_142.variants.lower.R10.H1.R3.H2.R1.H1` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R10.H1.R3.H2.R1.H1.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R10.H1.R3.H2.R1.H1.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R10.H1.R3.H2.R1.H1.md) | [PR #176473](https://github.com/lefttosolve2/open-math-agents/pull/176473) |
| 68 | `Erdos142.erdos_142.variants.lower.R2.H1.R1.H2.R2.H1.R2.H1.R1.H2.R1.H1.R1.H2.R3.H2` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R2.H1.R1.H2.R2.H1.R2.H1.R1.H2.R1.H1.R1.H2.R3.H2.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R2.H1.R1.H2.R2.H1.R2.H1.R1.H2.R1.H1.R1.H2.R3.H2.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R2.H1.R1.H2.R2.H1.R2.H1.R1.H2.R1.H1.R1.H2.R3.H2.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 69 | `Erdos142.erdos_142.variants.lower.R2.H1.R1.H2.R2.H1.R2.H2.R1.H2.R2.H2.R1.H2.R1.H3` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R2.H1.R1.H2.R2.H1.R2.H2.R1.H2.R2.H2.R1.H2.R1.H3.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R2.H1.R1.H2.R2.H1.R2.H2.R1.H2.R2.H2.R1.H2.R1.H3.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R2.H1.R1.H2.R2.H1.R2.H2.R1.H2.R2.H2.R1.H2.R1.H3.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 70 | `Erdos142.erdos_142.variants.lower.R2.H1.R1.H2.R4.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R1.H1` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R2.H1.R1.H2.R4.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R1.H1.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R2.H1.R1.H2.R4.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R1.H1.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R2.H1.R1.H2.R4.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R1.H1.md) | [PR #178045](https://github.com/lefttosolve2/open-math-agents/pull/178045) |
| 71 | `Erdos142.erdos_142.variants.lower.R3.H2.R2.H2.R1.H1.R1.H3.R31.H1` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R3.H2.R2.H2.R1.H1.R1.H3.R31.H1.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R3.H2.R2.H2.R1.H1.R1.H3.R31.H1.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R3.H2.R2.H2.R1.H1.R1.H3.R31.H1.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 72 | `Erdos142.erdos_142.variants.lower.R30.H2.R2.H2.R2.H1` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R30.H2.R2.H2.R2.H1.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R30.H2.R2.H2.R2.H1.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R30.H2.R2.H2.R2.H1.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 73 | `Erdos142.erdos_142.variants.lower.R31.H1.R2.H1.R1.H2` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R31.H1.R2.H1.R1.H2.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R31.H1.R2.H1.R1.H2.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R31.H1.R2.H1.R1.H2.md) | Archived |
| 74 | `Erdos142.erdos_142.variants.lower.R41.H1.R2.H1.R1.H2` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R41.H1.R2.H1.R1.H2.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R41.H1.R2.H1.R1.H2.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R41.H1.R2.H1.R1.H2.md) | Archived |
| 75 | `Erdos142.erdos_142.variants.lower.R41.H2.R2.H2.R1.H1.R1.H2` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R41.H2.R2.H2.R1.H1.R1.H2.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R41.H2.R2.H2.R1.H1.R1.H2.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R41.H2.R2.H2.R1.H1.R1.H2.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 76 | `Erdos142.erdos_142.variants.lower.R41.H2.R2.H2.R1.H1.R2.H2` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R41.H2.R2.H2.R1.H1.R2.H2.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R41.H2.R2.H2.R1.H1.R2.H2.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R41.H2.R2.H2.R1.H1.R2.H2.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 77 | `Erdos142.erdos_142.variants.lower.R42.H1.R2.H1.R2.H1.R2.H2` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R42.H1.R2.H1.R2.H1.R2.H2.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R42.H1.R2.H1.R2.H1.R2.H2.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R42.H1.R2.H1.R2.H1.R2.H2.md) | [PR #180040](https://github.com/lefttosolve2/open-math-agents/pull/180040) |
| 78 | `Erdos142.erdos_142.variants.lower.R51.H1.R2.H1.R1.H1.R2.H2` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R51.H1.R2.H1.R1.H1.R2.H2.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R51.H1.R2.H1.R1.H1.R2.H2.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R51.H1.R2.H1.R1.H1.R2.H2.md) | [PR #177296](https://github.com/lefttosolve2/open-math-agents/pull/177296) |
| 79 | `Erdos142.erdos_142.variants.lower.R60.H3.R2.H1.R1.H1.R2.H2` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R60.H3.R2.H1.R1.H1.R2.H2.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R60.H3.R2.H1.R1.H1.R2.H2.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R60.H3.R2.H1.R1.H1.R2.H2.md) | [PR #177928](https://github.com/lefttosolve2/open-math-agents/pull/177928) |
| 80 | `Erdos142.erdos_142.variants.lower.R9.H1.R2.H2.R1.H1` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R9.H1.R2.H2.R1.H1.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R9.H1.R2.H2.R1.H1.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R9.H1.R2.H2.R1.H1.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 81 | `Erdos142.erdos_142.variants.lower.R9.H1.R2.H2.R1.H2.R1.H2` | Erdős problems | Proof | [`Erdos142.erdos_142.variants.lower.R9.H1.R2.H2.R1.H2.R1.H2.lean`](Research/standalone/Erdos142.erdos_142.variants.lower.R9.H1.R2.H2.R1.H2.R1.H2.lean) | [Write-up](solutions/Erdos142.erdos_142.variants.lower.R9.H1.R2.H2.R1.H2.R1.H2.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 82 | `Erdos165.erdos_165.variants.conjecture.R2.H2.R1.H1` | Erdős problems | Proof | [`Erdos165.erdos_165.variants.conjecture.R2.H2.R1.H1.lean`](Research/standalone/Erdos165.erdos_165.variants.conjecture.R2.H2.R1.H1.lean) | [Write-up](solutions/Erdos165.erdos_165.variants.conjecture.R2.H2.R1.H1.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 83 | `Erdos233.erdos_233.variants.upper_bound_unconditional.R2.H1` | Erdős problems | Proof | [`Erdos233.erdos_233.variants.upper_bound_unconditional.R2.H1.lean`](Research/standalone/Erdos233.erdos_233.variants.upper_bound_unconditional.R2.H1.lean) | [Write-up](solutions/Erdos233.erdos_233.variants.upper_bound_unconditional.R2.H1.md) | [PR #176756](https://github.com/lefttosolve2/open-math-agents/pull/176756) |
| 84 | `Erdos396.erdos_396.R1.H2.R2.H2.R2.H2.R3.H3.R4.H1` | Erdős problems | Proof | [`Erdos396.erdos_396.R1.H2.R2.H2.R2.H2.R3.H3.R4.H1.lean`](Research/standalone/Erdos396.erdos_396.R1.H2.R2.H2.R2.H2.R3.H3.R4.H1.lean) | [Write-up](solutions/Erdos396.erdos_396.R1.H2.R2.H2.R2.H2.R3.H3.R4.H1.md) | [PR #176796](https://github.com/lefttosolve2/open-math-agents/pull/176796) |
| 85 | `Erdos396.erdos_396.R1.H2.R2.H2.R2.H2.R3.H3.R4.H2` | Erdős problems | Proof | [`Erdos396.erdos_396.R1.H2.R2.H2.R2.H2.R3.H3.R4.H2.lean`](Research/standalone/Erdos396.erdos_396.R1.H2.R2.H2.R2.H2.R3.H3.R4.H2.lean) | [Write-up](solutions/Erdos396.erdos_396.R1.H2.R2.H2.R2.H2.R3.H3.R4.H2.md) | [PR #177097](https://github.com/lefttosolve2/open-math-agents/pull/177097) |
| 86 | `Erdos396.erdos_396.R2.H2.R2.H2.R2.H2.R2.H2.R2.H2.R3.H3` | Erdős problems | Proof | [`Erdos396.erdos_396.R2.H2.R2.H2.R2.H2.R2.H2.R2.H2.R3.H3.lean`](Research/standalone/Erdos396.erdos_396.R2.H2.R2.H2.R2.H2.R2.H2.R2.H2.R3.H3.lean) | [Write-up](solutions/Erdos396.erdos_396.R2.H2.R2.H2.R2.H2.R2.H2.R2.H2.R3.H3.md) | [PR #176756](https://github.com/lefttosolve2/open-math-agents/pull/176756) |
| 87 | `Erdos396.erdos_396.R2.H2.R5.H2.R3.H1.R2.H1` | Erdős problems | Proof | [`Erdos396.erdos_396.R2.H2.R5.H2.R3.H1.R2.H1.lean`](Research/standalone/Erdos396.erdos_396.R2.H2.R5.H2.R3.H1.R2.H1.lean) | [Write-up](solutions/Erdos396.erdos_396.R2.H2.R5.H2.R3.H1.R2.H1.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 88 | `Erdos396.erdos_396.R3.H2.R4.H3.R2.H2.R2.H2` | Erdős problems | Proof | [`Erdos396.erdos_396.R3.H2.R4.H3.R2.H2.R2.H2.lean`](Research/standalone/Erdos396.erdos_396.R3.H2.R4.H3.R2.H2.R2.H2.lean) | [Write-up](solutions/Erdos396.erdos_396.R3.H2.R4.H3.R2.H2.R2.H2.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 89 | `Erdos396.erdos_396.R4.H2.R3.H2.R1.H1.R1.H2.R1.H1` | Erdős problems | Proof | [`Erdos396.erdos_396.R4.H2.R3.H2.R1.H1.R1.H2.R1.H1.lean`](Research/standalone/Erdos396.erdos_396.R4.H2.R3.H2.R1.H1.R1.H2.R1.H1.lean) | [Write-up](solutions/Erdos396.erdos_396.R4.H2.R3.H2.R1.H1.R1.H2.R1.H1.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 90 | `Erdos396.erdos_396.R4.H2.R4.H2.R3.H2` | Erdős problems | Proof | [`Erdos396.erdos_396.R4.H2.R4.H2.R3.H2.lean`](Research/standalone/Erdos396.erdos_396.R4.H2.R4.H2.R3.H2.lean) | [Write-up](solutions/Erdos396.erdos_396.R4.H2.R4.H2.R3.H2.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 91 | `Erdos396.erdos_396.R9.H2.R3.H3` | Erdős problems | Proof | [`Erdos396.erdos_396.R9.H2.R3.H3.lean`](Research/standalone/Erdos396.erdos_396.R9.H2.R3.H3.lean) | [Write-up](solutions/Erdos396.erdos_396.R9.H2.R3.H3.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 92 | `Erdos604.erdos_604.variants.sqrt_log.R2.H1` | Erdős problems | Proof | [`Erdos604.erdos_604.variants.sqrt_log.R2.H1.lean`](Research/standalone/Erdos604.erdos_604.variants.sqrt_log.R2.H1.lean) | [Write-up](solutions/Erdos604.erdos_604.variants.sqrt_log.R2.H1.md) | [PR #176784](https://github.com/lefttosolve2/open-math-agents/pull/176784) |
| 93 | `Erdos78.erdos_78.variants.cohen.R3.H1` | Erdős problems | Proof | [`Erdos78.erdos_78.variants.cohen.R3.H1.lean`](Research/standalone/Erdos78.erdos_78.variants.cohen.R3.H1.lean) | [Write-up](solutions/Erdos78.erdos_78.variants.cohen.R3.H1.md) | [PR #176756](https://github.com/lefttosolve2/open-math-agents/pull/176756) |
| 94 | `Erdos821.erdos_821.variants.lichtman.R2.H1` | Erdős problems | Proof | [`Erdos821.erdos_821.variants.lichtman.R2.H1.lean`](Research/standalone/Erdos821.erdos_821.variants.lichtman.R2.H1.lean) | [Write-up](solutions/Erdos821.erdos_821.variants.lichtman.R2.H1.md) | [PR #176243](https://github.com/lefttosolve2/open-math-agents/pull/176243) |
| 95 | `Erdos852.erdos_852.parts.ii.R2.H1` | Erdős problems | Proof | [`Erdos852.erdos_852.parts.ii.R2.H1.lean`](Research/standalone/Erdos852.erdos_852.parts.ii.R2.H1.lean) | [Write-up](solutions/Erdos852.erdos_852.parts.ii.R2.H1.md) | [PR #176458](https://github.com/lefttosolve2/open-math-agents/pull/176458) |
| 96 | `Erdos92.erdos_92.variants.weak.R2.H3` | Erdős problems | Proof | [`Erdos92.erdos_92.variants.weak.R2.H3.lean`](Research/standalone/Erdos92.erdos_92.variants.weak.R2.H3.lean) | [Write-up](solutions/Erdos92.erdos_92.variants.weak.R2.H3.md) | [PR #177046](https://github.com/lefttosolve2/open-math-agents/pull/177046) |
| 97 | `mo-155708` | MathOverflow | Disproof | [`mo-155708.lean`](Research/standalone/mo-155708.lean) | [Write-up](solutions/mo-155708.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 98 | `mo-203588` | MathOverflow | Proof | [`mo-203588.lean`](Research/standalone/mo-203588.lean) | [Write-up](solutions/mo-203588.md) | [PR #177689](https://github.com/lefttosolve2/open-math-agents/pull/177689) |
| 99 | `mo-210781` | MathOverflow | Proof | [`mo-210781.lean`](Research/standalone/mo-210781.lean) | [Write-up](solutions/mo-210781.md) | [PR #176865](https://github.com/lefttosolve2/open-math-agents/pull/176865) |
| 100 | `mo-212890` | MathOverflow | Proof | [`mo-212890.lean`](Research/standalone/mo-212890.lean) | [Write-up](solutions/mo-212890.md) | [PR #179037](https://github.com/lefttosolve2/open-math-agents/pull/179037) |
| 101 | `mo-230725` | MathOverflow | Disproof | [`mo-230725.lean`](Research/standalone/mo-230725.lean) | [Write-up](solutions/mo-230725.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 102 | `mo-231738` | MathOverflow | Proof | [`mo-231738.lean`](Research/standalone/mo-231738.lean) | [Write-up](solutions/mo-231738.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 103 | `mo-235621` | MathOverflow | Proof | [`mo-235621.lean`](Research/standalone/mo-235621.lean) | [Write-up](solutions/mo-235621.md) | [PR #177401](https://github.com/lefttosolve2/open-math-agents/pull/177401) |
| 104 | `mo-260424` | MathOverflow | Proof | [`mo-260424.lean`](Research/standalone/mo-260424.lean) | [Write-up](solutions/mo-260424.md) | [PR #179765](https://github.com/lefttosolve2/open-math-agents/pull/179765) |
| 105 | `mo-262805` | MathOverflow | Disproof | [`mo-262805.lean`](Research/standalone/mo-262805.lean) | [Write-up](solutions/mo-262805.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 106 | `mo-265118` | MathOverflow | Proof | [`mo-265118.lean`](Research/standalone/mo-265118.lean) | [Write-up](solutions/mo-265118.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 107 | `mo-267905` | MathOverflow | Proof | [`mo-267905.lean`](Research/standalone/mo-267905.lean) | [Write-up](solutions/mo-267905.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 108 | `mo-281008` | MathOverflow | Disproof | [`mo-281008.lean`](Research/standalone/mo-281008.lean) | [Write-up](solutions/mo-281008.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 109 | `mo-297137` | MathOverflow | Proof | [`mo-297137.lean`](Research/standalone/mo-297137.lean) | [Write-up](solutions/mo-297137.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 110 | `mo-297680` | MathOverflow | Disproof | [`mo-297680.lean`](Research/standalone/mo-297680.lean) | [Write-up](solutions/mo-297680.md) | [PR #178184](https://github.com/lefttosolve2/open-math-agents/pull/178184) |
| 111 | `mo-323581` | MathOverflow | Disproof | [`mo-323581.lean`](Research/standalone/mo-323581.lean) | [Write-up](solutions/mo-323581.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 112 | `mo-326406` | MathOverflow | Proof | [`mo-326406.lean`](Research/standalone/mo-326406.lean) | [Write-up](solutions/mo-326406.md) | [PR #179042](https://github.com/lefttosolve2/open-math-agents/pull/179042) |
| 113 | `mo-333367` | MathOverflow | Disproof | [`mo-333367.lean`](Research/standalone/mo-333367.lean) | [Write-up](solutions/mo-333367.md) | [PR #179037](https://github.com/lefttosolve2/open-math-agents/pull/179037) |
| 114 | `mo-374425` | MathOverflow | Proof | [`mo-374425.lean`](Research/standalone/mo-374425.lean) | [Write-up](solutions/mo-374425.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 115 | `mo-378906` | MathOverflow | Disproof | [`mo-378906.lean`](Research/standalone/mo-378906.lean) | [Write-up](solutions/mo-378906.md) | [PR #176116](https://github.com/lefttosolve2/open-math-agents/pull/176116) |
| 116 | `mo-381781` | MathOverflow | Disproof | [`mo-381781.lean`](Research/standalone/mo-381781.lean) | [Write-up](solutions/mo-381781.md) | [PR #176756](https://github.com/lefttosolve2/open-math-agents/pull/176756) |
| 117 | `mo-390388.R1.H1` | MathOverflow | Proof | [`mo-390388.R1.H1.lean`](Research/standalone/mo-390388.R1.H1.lean) | [Write-up](solutions/mo-390388.R1.H1.md) | [PR #176107](https://github.com/lefttosolve2/open-math-agents/pull/176107) |
| 118 | `mo-394533` | MathOverflow | Disproof | [`mo-394533.lean`](Research/standalone/mo-394533.lean) | [Write-up](solutions/mo-394533.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 119 | `mo-403541` | MathOverflow | Proof | [`mo-403541.lean`](Research/standalone/mo-403541.lean) | [Write-up](solutions/mo-403541.md) | [PR #179037](https://github.com/lefttosolve2/open-math-agents/pull/179037) |
| 120 | `mo-423475` | MathOverflow | Proof | [`mo-423475.lean`](Research/standalone/mo-423475.lean) | [Write-up](solutions/mo-423475.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 121 | `mo-427957` | MathOverflow | Proof | [`mo-427957.lean`](Research/standalone/mo-427957.lean) | [Write-up](solutions/mo-427957.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 122 | `mo-441614` | MathOverflow | Proof | [`mo-441614.lean`](Research/standalone/mo-441614.lean) | [Write-up](solutions/mo-441614.md) | [PR #179059](https://github.com/lefttosolve2/open-math-agents/pull/179059) |
| 123 | `mo-443843` | MathOverflow | Disproof | [`mo-443843.lean`](Research/standalone/mo-443843.lean) | [Write-up](solutions/mo-443843.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 124 | `mo-450626` | MathOverflow | Proof | [`mo-450626.lean`](Research/standalone/mo-450626.lean) | [Write-up](solutions/mo-450626.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 125 | `mo-459060` | MathOverflow | Proof | [`mo-459060.lean`](Research/standalone/mo-459060.lean) | [Write-up](solutions/mo-459060.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 126 | `mo-470654` | MathOverflow | Proof | [`mo-470654.lean`](Research/standalone/mo-470654.lean) | [Write-up](solutions/mo-470654.md) | [PR #179059](https://github.com/lefttosolve2/open-math-agents/pull/179059) |
| 127 | `mo-47849` | MathOverflow | Disproof | [`mo-47849.lean`](Research/standalone/mo-47849.lean) | [Write-up](solutions/mo-47849.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 128 | `mo-478653` | MathOverflow | Proof | [`mo-478653.lean`](Research/standalone/mo-478653.lean) | [Write-up](solutions/mo-478653.md) | [PR #179765](https://github.com/lefttosolve2/open-math-agents/pull/179765) |
| 129 | `mo-511864` | MathOverflow | Disproof | [`mo-511864.lean`](Research/standalone/mo-511864.lean) | [Write-up](solutions/mo-511864.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 130 | `mo-514686.R1.H1` | MathOverflow | Proof | [`mo-514686.R1.H1.lean`](Research/standalone/mo-514686.R1.H1.lean) | [Write-up](solutions/mo-514686.R1.H1.md) | Archived |
| 131 | `mo-514729.R1.H1` | MathOverflow | Proof | [`mo-514729.R1.H1.lean`](Research/standalone/mo-514729.R1.H1.lean) | [Write-up](solutions/mo-514729.R1.H1.md) | [PR #177205](https://github.com/lefttosolve2/open-math-agents/pull/177205) |
| 132 | `mse-511808.R1.H3` | MathStackExchange | Proof | [`mse-511808.R1.H3.lean`](Research/standalone/mse-511808.R1.H3.lean) | [Write-up](solutions/mse-511808.R1.H3.md) | [PR #179202](https://github.com/lefttosolve2/open-math-agents/pull/179202) |
| 133 | `mse-948616.R1.H2` | MathStackExchange | Proof | [`mse-948616.R1.H2.lean`](Research/standalone/mse-948616.R1.H2.lean) | [Write-up](solutions/mse-948616.R1.H2.md) | [PR #176756](https://github.com/lefttosolve2/open-math-agents/pull/176756) |
| 134 | `oeis-a092951.R1.H2` | OEIS | Proof | [`oeis-a092951.R1.H2.lean`](Research/standalone/oeis-a092951.R1.H2.lean) | [Write-up](solutions/oeis-a092951.R1.H2.md) | [PR #176876](https://github.com/lefttosolve2/open-math-agents/pull/176876) |
| 135 | `oeis-a127441.R1.H1` | OEIS | Proof | [`oeis-a127441.R1.H1.lean`](Research/standalone/oeis-a127441.R1.H1.lean) | [Write-up](solutions/oeis-a127441.R1.H1.md) | [PR #176038](https://github.com/lefttosolve2/open-math-agents/pull/176038) |
| 136 | `oeis-a180336` | OEIS | Proof | [`oeis-a180336.lean`](Research/standalone/oeis-a180336.lean) | [Write-up](solutions/oeis-a180336.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 137 | `oeis-a214495.R1.H1` | OEIS | Proof | [`oeis-a214495.R1.H1.lean`](Research/standalone/oeis-a214495.R1.H1.lean) | [Write-up](solutions/oeis-a214495.R1.H1.md) | [PR #176447](https://github.com/lefttosolve2/open-math-agents/pull/176447) |
| 138 | `oeis-a264752.R1.H1` | OEIS | Proof | [`oeis-a264752.R1.H1.lean`](Research/standalone/oeis-a264752.R1.H1.lean) | [Write-up](solutions/oeis-a264752.R1.H1.md) | Archived |
| 139 | `oeis-a267824.R1.H1` | OEIS | Proof | [`oeis-a267824.R1.H1.lean`](Research/standalone/oeis-a267824.R1.H1.lean) | [Write-up](solutions/oeis-a267824.R1.H1.md) | [PR #183459](https://github.com/lefttosolve2/open-math-agents/pull/183459) |
| 140 | `oeis-a287238.R1.H1` | OEIS | Proof | [`oeis-a287238.R1.H1.lean`](Research/standalone/oeis-a287238.R1.H1.lean) | [Write-up](solutions/oeis-a287238.R1.H1.md) | [PR #176038](https://github.com/lefttosolve2/open-math-agents/pull/176038) |
| 141 | `oeis-a292794.R1.H1` | OEIS | Proof | [`oeis-a292794.R1.H1.lean`](Research/standalone/oeis-a292794.R1.H1.lean) | [Write-up](solutions/oeis-a292794.R1.H1.md) | [PR #176952](https://github.com/lefttosolve2/open-math-agents/pull/176952) |
| 142 | `oeis-a337455.R1.H1` | OEIS | Proof | [`oeis-a337455.R1.H1.lean`](Research/standalone/oeis-a337455.R1.H1.lean) | [Write-up](solutions/oeis-a337455.R1.H1.md) | [PR #176010](https://github.com/lefttosolve2/open-math-agents/pull/176010) |
| 143 | `oeis-a341861.R1.H1` | OEIS | Proof | [`oeis-a341861.R1.H1.lean`](Research/standalone/oeis-a341861.R1.H1.lean) | [Write-up](solutions/oeis-a341861.R1.H1.md) | [PR #176018](https://github.com/lefttosolve2/open-math-agents/pull/176018) |
| 144 | `oeis-a344845.R1.H1` | OEIS | Proof | [`oeis-a344845.R1.H1.lean`](Research/standalone/oeis-a344845.R1.H1.lean) | [Write-up](solutions/oeis-a344845.R1.H1.md) | [PR #176322](https://github.com/lefttosolve2/open-math-agents/pull/176322) |
| 145 | `oeis-a355885.R1.H1` | OEIS | Proof | [`oeis-a355885.R1.H1.lean`](Research/standalone/oeis-a355885.R1.H1.lean) | [Write-up](solutions/oeis-a355885.R1.H1.md) | [PR #176141](https://github.com/lefttosolve2/open-math-agents/pull/176141) |
| 146 | `oeis-a357039.R1.H1` | OEIS | Proof | [`oeis-a357039.R1.H1.lean`](Research/standalone/oeis-a357039.R1.H1.lean) | [Write-up](solutions/oeis-a357039.R1.H1.md) | [PR #176756](https://github.com/lefttosolve2/open-math-agents/pull/176756) |
| 147 | `OeisA262813.conjecture_2.R2.H1` | OEIS | Proof | [`OeisA262813.conjecture_2.R2.H1.lean`](Research/standalone/OeisA262813.conjecture_2.R2.H1.lean) | [Write-up](solutions/OeisA262813.conjecture_2.R2.H1.md) | Archived |
| 148 | `opg-a-discrete-iteration-related-to-pierce-expansions.R1.H1` | Open problems | Proof | [`opg-a-discrete-iteration-related-to-pierce-expansions.R1.H1.lean`](Research/standalone/opg-a-discrete-iteration-related-to-pierce-expansions.R1.H1.lean) | [Write-up](solutions/opg-a-discrete-iteration-related-to-pierce-expansions.R1.H1.md) | [PR #176322](https://github.com/lefttosolve2/open-math-agents/pull/176322) |
| 149 | `opg-unfriendly-partitions.R1.H2.R1.H1` | Open problems | Proof | [`opg-unfriendly-partitions.R1.H2.R1.H1.lean`](Research/standalone/opg-unfriendly-partitions.R1.H2.R1.H1.lean) | [Write-up](solutions/opg-unfriendly-partitions.R1.H2.R1.H1.md) | [PR #175965](https://github.com/lefttosolve2/open-math-agents/pull/175965) |
| 150 | `PartitionParity.ahlgren.even.R3.H1` | Formal conjectures | Proof | [`PartitionParity.ahlgren.even.R3.H1.lean`](Research/standalone/PartitionParity.ahlgren.even.R3.H1.lean) | [Write-up](solutions/PartitionParity.ahlgren.even.R3.H1.md) | [PR #175602](https://github.com/lefttosolve2/open-math-agents/pull/175602) |
| 151 | `RamanujanTau.ramanujan_petersson.R2.H1` | Formal conjectures | Proof | [`RamanujanTau.ramanujan_petersson.R2.H1.lean`](Research/standalone/RamanujanTau.ramanujan_petersson.R2.H1.lean) | [Write-up](solutions/RamanujanTau.ramanujan_petersson.R2.H1.md) | [PR #176458](https://github.com/lefttosolve2/open-math-agents/pull/176458) |
| 152 | `RamseyNumbers.ramsey_number_four_five.R1.H1.R1.H2.R1.H4.R1.H3.R2.H2.R1.H2` | Formal conjectures | Proof | [`RamseyNumbers.ramsey_number_four_five.R1.H1.R1.H2.R1.H4.R1.H3.R2.H2.R1.H2.lean`](Research/standalone/RamseyNumbers.ramsey_number_four_five.R1.H1.R1.H2.R1.H4.R1.H3.R2.H2.R1.H2.lean) | [Write-up](solutions/RamseyNumbers.ramsey_number_four_five.R1.H1.R1.H2.R1.H4.R1.H3.R2.H2.R1.H2.md) | [PR #175993](https://github.com/lefttosolve2/open-math-agents/pull/175993) |
| 153 | `WeierstrassCurve.Affine.Rat.weakBSD.R1.H3.R5.H1` | Formal conjectures | Proof | [`WeierstrassCurve.Affine.Rat.weakBSD.R1.H3.R5.H1.lean`](Research/standalone/WeierstrassCurve.Affine.Rat.weakBSD.R1.H3.R5.H1.lean) | [Write-up](solutions/WeierstrassCurve.Affine.Rat.weakBSD.R1.H3.R5.H1.md) | [PR #176756](https://github.com/lefttosolve2/open-math-agents/pull/176756) |
| 154 | `wp-hadwiger-conjecture.R1.H1` | Open problems | Proof | [`wp-hadwiger-conjecture.R1.H1.lean`](Research/standalone/wp-hadwiger-conjecture.R1.H1.lean) | [Write-up](solutions/wp-hadwiger-conjecture.R1.H1.md) | [PR #179273](https://github.com/lefttosolve2/open-math-agents/pull/179273) |
| 155 | `wp-sphere-packing.R1.H3.R1.H2` | Open problems | Proof | [`wp-sphere-packing.R1.H3.R1.H2.lean`](Research/standalone/wp-sphere-packing.R1.H3.R1.H2.lean) | [Write-up](solutions/wp-sphere-packing.R1.H3.R1.H2.md) | [PR #176892](https://github.com/lefttosolve2/open-math-agents/pull/176892) |

