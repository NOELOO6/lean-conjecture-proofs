# LeftToSolve submissions and first-solve credit

## 2 December

155 standalone Lean 4 proofs, disproofs, and reduction steps spanning arXiv, MathOverflow, OEIS, and Erdős problems are archived in [Research/standalone/](Research/standalone/) and indexed in [README.md](README.md#standalone-proofs-and-reduction-steps), with 145 submitted upstream across [#175394](https://github.com/lefttosolve2/open-math-agents/pull/175394)–[#183459](https://github.com/lefttosolve2/open-math-agents/pull/183459).

## 1 December

Noe’s bound on second-order Ramanujan primes, A192820, has a complete checked Lean proof. The mathematical write-up credits @diptobiswas’s earlier proof and reduction. [Signed proof](Research/derived_ramanujan/oeis-a192820.lean) · [Verification run](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46571108995)

The verified standalone proof of A180493 was filed in the registry. [Proof PR #164462](https://github.com/lefttosolve2/open-math-agents/pull/164462)

The full registered statements of A185004, A185005, A185006, and A185007 have each passed the upstream checker. [Four standalone proofs](Research/dyadic_primes/README.md) · [Verification run](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46558501374)

## 30 November

The 30 November audit covers all 211 numbered entries. LeftToSolve credits 50 first solves to NOELOO6 and 74 to other solvers. Our standalone proofs are pending for 36 more entries. Another 4 have registered statements with a gap between the catalogue proof and the exact root claim, and 47 are awaiting registration. [All 211 entries](Research/lefttosolve/recognition.txt) · [Live solver profile](https://lefttosolve.com/a/NOELOO6)

Standalone filings include Hanna’s digit conjecture and Zaman’s black-queen recurrence. A separate proof verifies the three properties in the proposed correction to A327035. [Hanna proof](https://github.com/lefttosolve2/open-math-agents/pull/137516) · [Queen proof](https://github.com/lefttosolve2/open-math-agents/pull/137428) · [Fibonacci correction and signed proof](https://github.com/lefttosolve2/open-math-agents/pull/126016#issuecomment-7269151634)

The registry accepted 20 of our 22 checked shorter-proof submissions through existing PRs. It awards these records separately from the first solve. Each comparison includes the two source hashes, official lengths and available checker or merger evidence. [Shorter-proof register](Research/lefttosolve/shorter-proofs.json)

A further 50 problem IDs have published work outside the numbered catalogue. The register names the precise result for each and links its supporting evidence, including partial Lean proofs and independently reproduced counterexamples. [Supplementary results](Research/lefttosolve/supplementary.json)

## Submitting a verified result

1. Read the source and the current registry statement, including its definitions, quantifiers and existing results. Check the live problem page and earlier proof PRs by exact changed path. Record the scope and credit any prior work.
2. Run the registry checker on the exact statement and standalone proof. Preserve immutable links to the proof, the checker result and the parent file's Git blob. For a waiting statement or reduction, record that evidence in the certificate list. The same problem can have several proposed statements. Include every ancestor statement and reduction hash for a nested step. [Checked certificates](Research/lefttosolve/certificates.json)
3. Run `python3 Research/lefttosolve/check_queue.py --replacements` after publishing a solution, adding a checked reduction step, or learning that its parent merged. The read-only check discovers new solution pages and compares the numbered catalogue, supplementary results and checked certificates against a single upstream commit and the account’s PR history. Use `--all` for every entry or `--json` for machine-readable output.
4. When a checked proof matches the merged parent, refresh the site and the exact proof path just before filing. Verify the proof blob, rerun the current upstream checker and submit the signed one-file proof PR. If the account already has a PR for that proof, follow that PR. Record the accepted PR and site credit once both appear. [Registry instructions](https://lefttosolve.com/join.txt)
5. If another solver receives first credit, compare an existing independent proof with the canonical file. The registry accepts a shorter proof when it saves at least 20 counted characters and at least 5%. When both conditions hold, verify the proof on the registered statement and update the existing PR. Check the synthetic merge against its first parent for the single modified file, then record the upstream verdict and actual merger.

## A399232 · Products of consecutive integers

The second OEIS conjecture is proved for all positive indices. The registry had no problem entry for A399232 when the proof was published on 30 November 2026. [Proof and prior credit](solutions/A399232.md) · [OEIS source](https://oeis.org/A399232)

## MO382934 · Two-sided decay in a coupled recurrence

The registry checker accepted the disproof. The proposed statement is awaiting registration. [Submission and signed proof](https://github.com/lefttosolve2/open-math-agents/pull/142984). [Explanation and Lean proof](solutions/MO382934.md)

## MO143115 · Concentration of independent random graph neighborhoods

The exact signed disproof is ready for Jared Wilder’s pending statement. [Statement and linked disproof](https://github.com/lefttosolve2/open-math-agents/pull/110319). [Explanation and Lean proof](solutions/MO143115.md)

## MO496970 · Fourier and Wasserstein distances from holomorphic tests

The signed metric proof and the separate verified Wasserstein lower bound accompany the proposed statement. [Upstream statement and proofs](https://github.com/lefttosolve2/open-math-agents/pull/143560). [Explanation and Lean proof](solutions/MO496970.md)

## MO435603 · Sharp second return-time moments on finite trees

The exact signed proof is attached to the proposed statement. [Upstream statement and proof](https://github.com/lefttosolve2/open-math-agents/pull/143747). [Explanation and Lean proof](solutions/MO435603.md)

A391794 has two checked submissions waiting on successive prerequisites. The queue recognizes the signed reduction after statement #119358 merges, then the signed H1 proof after the matching reduction merges. [Staged files and checks](Research/lefttosolve/staged-submissions.json)

## MO425311 · Lattice dominoes

The signed H2 proof is queued for submission when the registered reduction matches its checked source. Keevash and Lim proved the full mathematical theorem. [Reduction #149893](https://github.com/lefttosolve2/open-math-agents/pull/149893) · [Signed step proof](https://github.com/NOELOO6/open-math-agents/blob/509a82a30c891cb618f87ff49f73ee977402ed0f/proofs/mo-425311.R1.H2.lean) · [Checker receipt](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46402599920)

## A336344 · Continued fractions after squaring

The signed affine proof covers 112 residue classes modulo 2,048. Lean also proves the even case for multiples of 3,645, and exhaustive computation verifies the three remaining progressions through one trillion. In each remaining even progression, fewer than $2.9\times10^{-22}$ of the terms can be counterexamples in upper natural density. [Proof and two independent enumerations](solutions/A336344.md) · [Proposed reduction](https://github.com/lefttosolve2/open-math-agents/pull/151474)

## A343419 · Directed difference sets

The consecutive-term bound holds through $n=42$. General bounds place the exponential growth rate between $\sqrt{2}$ and $\sqrt{3}$ in the liminf and limsup senses. [Proofs and exact counts](solutions/A343419.md) · [Registered problem](https://lefttosolve.com/p/oeis-a343419)

## MO514678 · Permutations with square discriminants

The signed proof establishes that every locally admissible ordering can be signed consistently. Lean verifies all lengths through 128. The unsigned ordering remains open for general lengths. [Proposed reduction and signed step](https://github.com/lefttosolve2/open-math-agents/pull/148066) · [Proof and finite enumeration](solutions/MO514678.md)

## MO259331 · Martingale bounds for a birth–death hitting time

The exact signed tail and mean-bound proof accompanies the proposed statement. [Upstream statement and proof](https://github.com/lefttosolve2/open-math-agents/pull/144018). [Explanation and Lean proof](solutions/MO259331.md)

## MO477204 · An undefined Dirichlet coefficient at 361

The unrepaired quotient has numerator −19 and divisor zero at 361. The divisor vanishes at every positive power of 19. A divisor formula valid for every positive index also yields absolute convergence of the repaired denominator series for real part greater than 3. The existing upstream formalization concerns convergence of the repaired OEIS denominator sequence. [Explanation and Lean proof](solutions/MO477204.md) · [Upstream result discussion](https://github.com/lefttosolve2/open-math-agents/pull/143004#issuecomment-7278453721)

## Earlier submission index, 29 November 2026

The earlier submission snapshot covers 99 registered OEIS entries from 28–29 November. An entry can contain several questions. The catalogue includes proofs, counterexamples, and independent formalizations of previously known results. The solution pages explain each question and its proof, give credits, and link to the Lean theorems with their exact hypotheses. [Full catalogue](README.md).

## MO391823 · Computing skew zonal polynomials by a determinant

A partition-indexed determinant computes all power-sum coefficients and all evaluations at an alphabet of ones from the ordinary zonals. [Explanation and Lean proof](solutions/MO391823.md) · [Upstream submission](https://github.com/lefttosolve2/open-math-agents/pull/151830)

## MO300511 · A positive evaluation of the second Schur derivative

Half the second Euler derivative at the unit point is a positive sum of binomial coefficients weighted by interlacing-chain multiplicities. [Explanation and Lean proof](solutions/MO300511.md) · [Upstream submission](https://github.com/lefttosolve2/open-math-agents/pull/142577)

## MO435254 · A closed determinant for the self-conjugate Schur sum

One marked determinant evaluates the tableau-weighted sum over all self-conjugate Schur polynomials in every finite alphabet. [Explanation and Lean proof](solutions/MO435254.md) · [Upstream submission](https://github.com/lefttosolve2/open-math-agents/pull/142198)

## MO482878 · A rectangular sum of symplectic Schur dimensions

The Weyl dimension sum over all partitions in a rectangle has the conjectured product value for every pair of positive dimensions. [Explanation and Lean proof](solutions/MO482878.md) · [General statement and signed proof](https://github.com/lefttosolve2/open-math-agents/pull/141585)

LeftToSolve registered the sixteen cases $1\le n,k\le4$ on November 30. The earlier solver, zarnab222-dev, has already submitted a proof of those cases. The general proof is checked against the all-sizes statement in #141585. [Registered finite statement](https://github.com/lefttosolve2/open-math-agents/pull/104965) · [Finite proof PR](https://github.com/lefttosolve2/open-math-agents/pull/105027)

## MO382503 · A test for double-Schur content-product expansions

Two coefficients recover the only possible nontrivial weight series. A polynomial one-point input disproves the proposed condition on poles. [Explanation and Lean proof](solutions/MO382503.md) · [Upstream submission](https://github.com/lefttosolve2/open-math-agents/pull/140794)

## MO393308 · Zonal coefficients under a fractional linear substitution

Both proposed coefficients hold for all positive degrees. A finite allocation of powers and the Jack scalar product give the row, column and general projection formulas. [Explanation and Lean proof](solutions/MO393308.md) · [Upstream submission](https://github.com/lefttosolve2/open-math-agents/pull/139987)

## A233332 · A power-of-two congruence for rhombus coronas

Pairing rhombus configurations by a half-turn leaves exactly $n-2$ exceptional cores modulo $2^{n-3}$. The count holds for every allowed central angle. [Explanation and Lean proof](solutions/A233332.md) · [Upstream submission](https://github.com/lefttosolve2/open-math-agents/pull/120400#issuecomment-7269476708)

## MO335398 · An annihilator for a weighted one-row Schur series

The proposed operator fails at degree one. The corrected operator follows from the Newton recurrence and diagonal conjugation, for arbitrary formal weights. [Explanation and Lean proof](solutions/MO335398.md) · [Upstream submission](https://github.com/lefttosolve2/open-math-agents/pull/139265)

## MO418405 · A negative-binomial Schur expansion

A signed finite sum gives each coefficient for arbitrary finite alphabets and complex exponent. The upstream statement PR includes the verified standalone proof. [Explanation and Lean proof](solutions/MO418405.md) · [Statement and proof](https://github.com/lefttosolve2/open-math-agents/pull/138925)

## MO472583 · Six segments through the cube corners

The path length is at least 11.105. The standalone proof completes UlteriorAI’s geometric reduction with an analytic bound and an exhaustive rational certificate. [Explanation and Lean proof](solutions/MO472583.md) · [Upstream proof PR](https://github.com/lefttosolve2/open-math-agents/pull/138829)

## A358631 · Four identities for the binary first-kind triangle

The one-file proof of all four identities passed the pinned checker against the merged statement. [Written proof](solutions/A358631.md) · [Proof PR](https://github.com/lefttosolve2/open-math-agents/pull/134901)

## MO437447 · The binary partial-permutation sum

The sum of the first $2^n$ rows is $2(n+1)$ times the number of partial permutations on $n$ elements. The signed proof checks the original digit operations and the proposed statement’s fuel bounds. [Explanation and Lean proof](solutions/MO437447.md) · [Upstream certificate](https://github.com/lefttosolve2/open-math-agents/pull/120669#issuecomment-7267553654)

## MO490937 · Colored Schröder paths

The continued fraction counts the proposed colorings for nonnegative palettes and gives the signed weight sum for integer weights. The signed certificate passed the pinned verifier. [Explanation and Lean proof](solutions/MO490937.md) · [Statement and proof submission](https://github.com/lefttosolve2/open-math-agents/pull/134434)

## MO474865 · Binary moments and Stirling numbers

Kurkov’s recurrence gives the proposed square-root generating function at $q=2$ and the stated exponential series for every positive $q$. The proof constructs the sequence and establishes uniqueness. [Explanation and Lean proof](solutions/MO474865.md) · [Upstream certificate](https://github.com/lefttosolve2/open-math-agents/pull/113558#issuecomment-7267224009)

## MO414165 · A Schur content identity

For the ordinary Schur specialization, the two sides at the partition $(2)$ have coefficients 43 and 2 at degree three in $1/N$. The edited skew-tableau formula also fails there. [Explanation and Lean disproof](solutions/MO414165.md) · [Upstream certificate](https://github.com/lefttosolve2/open-math-agents/pull/114786#issuecomment-7267508028)

## MO471139 · Shifted excedance counts

The bounded-suffix formula holds for every index. An unrestricted shift can give 17 where the correct value is 7. Both results are in the signed certificate, linked from the new statement PR. [Explanation and Lean proof](solutions/MO471139.md) · [Statement and proof submission](https://github.com/lefttosolve2/open-math-agents/pull/131889)

## MO474166 · A binomial-free algorithm for A329369

The vector algorithm computes every term of the original recurrence. The signed proof passed the pinned checker and is attached to the proposed statement. [Explanation and Lean proof](solutions/MO474166.md) · [Submission on PR #122533](https://github.com/lefttosolve2/open-math-agents/pull/122533#issuecomment-7266894906)

## MO403711 · The triangle for an alternating binary subsequence

The signed proof verifies the proposed triangle and gives its generalization to all real parameters. It passed the pinned checker and is attached to the proposed statement. [Explanation and Lean proof](solutions/MO403711.md) · [Submission on PR #118525](https://github.com/lefttosolve2/open-math-agents/pull/118525#issuecomment-7266294608)

## MO437509 · A closed form for A347205

The signed proof covers the binary formula for every positive index and every nonnegative parameter. It passed the pinned checker and is attached to the proposed statement, pending its review. [Explanation and Lean proof](solutions/MO437509.md) · [Submission on PR #118468](https://github.com/lefttosolve2/open-math-agents/pull/118468#issuecomment-7266536353)

## A167154 · Parity changes among omitted integers

Consecutive omissions differ by two or three, so their parities change exactly at gaps of three. The signed proof includes existence and lexicographic minimality of the sequence and passed the pinned checker. It is attached to the proposed statement. [Explanation and Lean proof](solutions/A167154.md) · [Submission on PR #121180](https://github.com/lefttosolve2/open-math-agents/pull/121180#issuecomment-7266089035)

## A272901 · The first zero among differences of divisor records

The first zero occurs at index 151. The proof certifies the first 150 witnesses and excludes every positive separation by the 151st record, 56,548,800. The standalone theorem passed the pinned checker. [Explanation and Lean proof](solutions/A272901.md) · [Proof PR #128154](https://github.com/lefttosolve2/open-math-agents/pull/128154)

## Research pass of 29 November

The following solutions passed the pinned LeftToSolve checker in full. For a translation under review, its discussion or pull request links to the signed proof.

| Problem | Mathematical field | Solution | LeftToSolve |
| --- | --- | --- | --- |
| A022344 · Wythoff determinant multiplication | Number theory | [Explanation, proof, and Horadam correction](solutions/A022344.md) | [Signed proof on statement #114455](https://github.com/lefttosolve2/open-math-agents/pull/114455#issuecomment-7262078948) |
| A396695 · The largest eigenvalue of the floored prime LCM matrix | Analysis | [Explanation and proof](solutions/A396695.md) | [Statement discussion #89013](https://github.com/lefttosolve2/open-math-agents/pull/89013#issuecomment-7256395213) |
| A226729 · A continued fraction for colored compositions and Dyck paths | Enumerative combinatorics | [Explanation and proof](solutions/A226729.md) | [Proof PR #104318](https://github.com/lefttosolve2/open-math-agents/pull/104318) |
| A270668 · Five-row domino tilings with a central hole | Enumerative combinatorics | [Explanation and proof](solutions/A270668.md) | [First proof by CydeWeys](https://github.com/lefttosolve2/open-math-agents/pull/100832) · [Our independent proof](https://github.com/lefttosolve2/open-math-agents/pull/104313) |
| A114726 · Fixed points of Quet’s logarithmic greedy permutation | Discrete dynamics | [Explanation and proof](solutions/A114726.md) | [Accepted proof · NOELOO6, 32 points](https://github.com/lefttosolve2/open-math-agents/pull/96485) |
| A230823 · A continued fraction for modified skew Dyck paths | Enumerative combinatorics | [Explanation and proof](solutions/A230823.md) | [Proof PR #110232](https://github.com/lefttosolve2/open-math-agents/pull/110232) |
| A366105 · The n-th partition of n | Enumerative combinatorics | [Explanation and proof](solutions/A366105.md) | [Proof PR #101735](https://github.com/lefttosolve2/open-math-agents/pull/101735) |
| A294115 · Hanna’s logarithmic-reversion transform | Algebra | [Explanation and proof](solutions/A294115.md) | [Statement PR #101012](https://github.com/lefttosolve2/open-math-agents/pull/101012) |
| A295607 · Missing odd distances from base-two pseudoprimes | Number theory | [Explanation and proof](solutions/A295607.md) | [Statement PR #101318](https://github.com/lefttosolve2/open-math-agents/pull/101318) |
| A202941 · Prime divisibility in the square-power binomial triangle | Number theory | [Explanation and proof](solutions/A202941.md) | [Proof PR #107322](https://github.com/lefttosolve2/open-math-agents/pull/107322) |
| A203278 · Prime congruences for square-power binomial row sums | Number theory | [Explanation and proof](solutions/A203278.md) | [Proof PR #106341](https://github.com/lefttosolve2/open-math-agents/pull/106341) |
| A232434 · Partition counts in the reversed rows of Hanna’s triangle | Enumerative combinatorics | [Explanation and proof](solutions/A232434.md) | [Signed proof on statement #88927](https://github.com/lefttosolve2/open-math-agents/pull/88927#issuecomment-7258237275) |
| A214979 · Comparing cumulative Fibonacci and Lucas summand counts | Number theory | [Explanation and proof](solutions/A214979.md) | [Proof PR #116128](https://github.com/lefttosolve2/open-math-agents/pull/116128) |
| A214980 · Infinitely many ties at Lucas endpoints | Number theory | [Explanation and proof](solutions/A214979.md) | [Proof PR #103386](https://github.com/lefttosolve2/open-math-agents/pull/103386) |
| A214981 · The exact Fibonacci–Lucas summand ratio | Number theory | [Explanation and proof](solutions/A214981.md) | [Proof PR #104194](https://github.com/lefttosolve2/open-math-agents/pull/104194) |
| A366410 · Neighbour sums on a cubical chessboard | Linear algebra | [Explanation and proof](solutions/A366410.md) | [Proof PR #116571](https://github.com/lefttosolve2/open-math-agents/pull/116571) |
| A357097 · Knuth multiplication respects Wythoff row labels | Number theory | [Explanation and proof](solutions/A357097.md) | [Statement and signed proof #105786](https://github.com/lefttosolve2/open-math-agents/pull/105786) |
| A339950 · Run lengths in arithmetic sections of the Fibonacci word | Combinatorics on words | [Explanation and proof](solutions/A339950.md) | [Proof PR #107948](https://github.com/lefttosolve2/open-math-agents/pull/107948) |
| A397059 · Tree polyplets and exponential growth | Enumerative combinatorics | [Explanation and disproof](solutions/A397059.md) | [Signed disproof in #108259](https://github.com/lefttosolve2/open-math-agents/pull/108259#issuecomment-7259218674) |
| A290615 · Binary sums and maximal triangular rook placements | Enumerative combinatorics | [Explanation and proof](solutions/A290615.md) | [Proof PR #110144](https://github.com/lefttosolve2/open-math-agents/pull/110144) |
| A399306 · Lucas suffixes and nonsquare binomial maxima | Number theory | [Explanation and proof](solutions/A399306.md) | [Statement and signed proof #89015](https://github.com/lefttosolve2/open-math-agents/pull/89015#issuecomment-7259452738) |

## MO 510477 · Waiting for a new prime gap

The proposed waiting-time bound contradicts a density estimate for the integers with even prime-factor sum. The checker accepted the complete disproof. The author's inversion-only statistic remains open. [Explanation and Lean proof](solutions/MO510477.md) · [Statement and submission discussion](https://github.com/lefttosolve2/open-math-agents/pull/119892)

## A376055 · Greedy sums of unit fractions

The upstream checker accepted a reduction to divisibility by powers of two at odd primes and proper prime powers. The general conjecture remains open. [Mathematical explanation and Lean proof](solutions/A376055.md) · [Reduction PR #125860](https://github.com/lefttosolve2/open-math-agents/pull/125860)

## Cloitre’s parity recurrence

For the recurrence printed in A072893, seeds in three residue classes modulo seven reach 1, and the sequence has asymptotic ratio $7/3$. The earlier accepted proof used a gap counterexample. [Explanation and complete Lean proof](solutions/A072893.md) · [Supplement to the accepted disproof](https://github.com/lefttosolve2/open-math-agents/pull/73242#issuecomment-7262690979)

## Independent geometric proof

Baril’s dotted permutation problem A101900 also has a proof by a bijection and an involution on marked permutations. Robert Leshner published the earlier insertion-history proof. [Mathematical explanation and Lean proof](solutions/A101900.md) · [Supplementary submission](https://github.com/lefttosolve2/open-math-agents/pull/114497#issuecomment-7262305948)

## Earlier submission snapshot

At the 10:58 Warsaw check, 41 full-proof pull requests from NOELOO6 had merged. For entries awaiting translation review, the discussion links to the full proof when available. LeftToSolve reviews the translation before accepting a separate proof pull request. The links below open the live discussions.

| OEIS entry | Solution | Upstream discussion at the time of the check |
| --- | --- | --- |
| [A001752](https://oeis.org/A001752) | [Explanation and proof](solutions/A001752.md) | [Statement #2667](https://github.com/lefttosolve2/open-math-agents/pull/2667) · open |
| [A007052](https://oeis.org/A007052) | [Explanation and proof](solutions/A007052.md) | [Proof #48986](https://github.com/lefttosolve2/open-math-agents/pull/48986) · open |
| [A011965](https://oeis.org/A011965) | [Explanation and proof](solutions/A011965.md) | [Statement #49706](https://github.com/lefttosolve2/open-math-agents/pull/49706) · open |
| [A023110](https://oeis.org/A023110) | [Explanation and proof](solutions/A023110.md) | [Proof #36593](https://github.com/lefttosolve2/open-math-agents/pull/36593) · merged |
| [A052870](https://oeis.org/A052870) | [Explanation and proof](solutions/A052870.md) | [Proof #62107](https://github.com/lefttosolve2/open-math-agents/pull/62107) · open |
| [A062205](https://oeis.org/A062205) | [Explanation and proof](solutions/A062205.md) | [Proof #43531](https://github.com/lefttosolve2/open-math-agents/pull/43531) · open |
| [A079243](https://oeis.org/A079243) | [Explanation and proof](solutions/A079243.md) | [Statement #61972](https://github.com/lefttosolve2/open-math-agents/pull/61972) · open |
| [A080894](https://oeis.org/A080894) | [Explanation and proof](solutions/A080894.md) | [Proof #42501](https://github.com/lefttosolve2/open-math-agents/pull/42501) · open |
| [A095149](https://oeis.org/A095149) | [Explanation and proof](solutions/A095149.md) | [Proof #47223](https://github.com/lefttosolve2/open-math-agents/pull/47223) · merged |
| [A113413](https://oeis.org/A113413) | [Explanation and proof](solutions/A113413.md) | [Proof #49876](https://github.com/lefttosolve2/open-math-agents/pull/49876) · merged |
| [A124380](https://oeis.org/A124380) | [Explanation and proof](solutions/A124380.md) | [Proof #42499](https://github.com/lefttosolve2/open-math-agents/pull/42499) · merged |
| [A125312](https://oeis.org/A125312) | [Explanation and proof](solutions/A125312.md) | [Proof #53582](https://github.com/lefttosolve2/open-math-agents/pull/53582) · merged |
| [A131357](https://oeis.org/A131357) | [Explanation and proof](solutions/A131357.md) | [Statement #68709](https://github.com/lefttosolve2/open-math-agents/pull/68709) · open |
| [A133135](https://oeis.org/A133135) | [Explanation and proof](solutions/A133135.md) | [Proof #53580](https://github.com/lefttosolve2/open-math-agents/pull/53580) · merged |
| [A153197](https://oeis.org/A153197) | [Explanation and proof](solutions/A153197.md) | [Proof #77671](https://github.com/lefttosolve2/open-math-agents/pull/77671) · open |
| [A170941](https://oeis.org/A170941) | [Explanation and proof](solutions/A170941.md) | [Proof #50687](https://github.com/lefttosolve2/open-math-agents/pull/50687) · merged |
| [A177780](https://oeis.org/A177780) | [Explanation and proof](solutions/A177780.md) | [Proof #59874](https://github.com/lefttosolve2/open-math-agents/pull/59874) · merged |
| [A177781](https://oeis.org/A177781) | [Explanation and proof](solutions/A177780.md) | [Proof #59877](https://github.com/lefttosolve2/open-math-agents/pull/59877) · merged |
| [A204573](https://oeis.org/A204573) | [Explanation and proof](solutions/A204573.md) | [Proof #42507](https://github.com/lefttosolve2/open-math-agents/pull/42507) · open |
| [A212392](https://oeis.org/A212392) | [Explanation and proof](solutions/A212392.md) | [Proof #59881](https://github.com/lefttosolve2/open-math-agents/pull/59881) · merged |
| [A212425](https://oeis.org/A212425) | [Explanation and proof](solutions/A212392.md) | [Proof #59890](https://github.com/lefttosolve2/open-math-agents/pull/59890) · merged |
| [A217876](https://oeis.org/A217876) | [Explanation and proof](solutions/A217876.md) | [Proof #50684](https://github.com/lefttosolve2/open-math-agents/pull/50684) · merged |
| [A224898](https://oeis.org/A224898) | [Explanation and proof](solutions/A224898.md) | [Proof #53622](https://github.com/lefttosolve2/open-math-agents/pull/53622) · merged |
| [A232441](https://oeis.org/A232441) | [Explanation and proof](solutions/A232441.md) | [Proof #59868](https://github.com/lefttosolve2/open-math-agents/pull/59868) · merged |
| [A233283](https://oeis.org/A233283) | [Explanation and proof](solutions/A233283.md) | [Proof #64425](https://github.com/lefttosolve2/open-math-agents/pull/64425) · open |
| [A236401](https://oeis.org/A236401) | [Explanation and proof](solutions/A236401.md) | [Statement #70641](https://github.com/lefttosolve2/open-math-agents/pull/70641) · open |
| [A237591](https://oeis.org/A237591) | [Explanation and proof](solutions/A237591.md) | [Proof #52307](https://github.com/lefttosolve2/open-math-agents/pull/52307) · open |
| [A237593](https://oeis.org/A237593) | [Explanation and proof](solutions/A237593.md) | [Proof #52310](https://github.com/lefttosolve2/open-math-agents/pull/52310) · merged |
| [A254439](https://oeis.org/A254439) | [Explanation and proof](solutions/A254439.md) | [Proof #57735](https://github.com/lefttosolve2/open-math-agents/pull/57735) · merged |
| [A259268](https://oeis.org/A259268) | [Explanation and proof](solutions/A259268.md) | [Proof #57741](https://github.com/lefttosolve2/open-math-agents/pull/57741) · merged |
| [A259270](https://oeis.org/A259270) | [Explanation and proof](solutions/A259268.md) | [Proof #57746](https://github.com/lefttosolve2/open-math-agents/pull/57746) · merged |
| [A259271](https://oeis.org/A259271) | [Explanation and proof](solutions/A259268.md) | [Proof #57750](https://github.com/lefttosolve2/open-math-agents/pull/57750) · merged |
| [A261781](https://oeis.org/A261781) | [Explanation and proof](solutions/A261781.md) | [Statement #72072](https://github.com/lefttosolve2/open-math-agents/pull/72072) · open |
| [A268601](https://oeis.org/A268601) | [Explanation and proof](solutions/A268601.md) | [Statement #17147](https://github.com/lefttosolve2/open-math-agents/pull/17147) · closed |
| [A273464](https://oeis.org/A273464) | [Explanation and proof](solutions/A273464.md) | [Proof #50676](https://github.com/lefttosolve2/open-math-agents/pull/50676) · merged |
| [A280416](https://oeis.org/A280416) | [Explanation and proof](solutions/A280416.md) | [Statement #18084](https://github.com/lefttosolve2/open-math-agents/pull/18084) · open |
| [A284386](https://oeis.org/A284386) | [Explanation and proof](solutions/A284386.md) | [Proof #71109](https://github.com/lefttosolve2/open-math-agents/pull/71109) · open |
| [A292414](https://oeis.org/A292414) | [Explanation and proof](solutions/A292414.md) | [Proof #42495](https://github.com/lefttosolve2/open-math-agents/pull/42495) · merged |
| [A306653](https://oeis.org/A306653) | [Explanation and proof](solutions/A306653.md) | [Proof #53590](https://github.com/lefttosolve2/open-math-agents/pull/53590) · merged |
| [A308669](https://oeis.org/A308669) | [Explanation and proof](solutions/A131357.md) | [Statement #76241](https://github.com/lefttosolve2/open-math-agents/pull/76241) · open |
| [A309666](https://oeis.org/A309666) | [Explanation and proof](solutions/A309666.md) | [Statement #65978](https://github.com/lefttosolve2/open-math-agents/pull/65978) · open |
| [A322041](https://oeis.org/A322041) | [Explanation and proof](solutions/A322041.md) | [Proof #53586](https://github.com/lefttosolve2/open-math-agents/pull/53586) · merged |
| [A327551](https://oeis.org/A327551) | [Explanation and proof](solutions/A327551.md) | [Statement #18091](https://github.com/lefttosolve2/open-math-agents/pull/18091) · merged |
| [A331404](https://oeis.org/A331404) | [Explanation and proof](solutions/A331404.md) | [Proof #43533](https://github.com/lefttosolve2/open-math-agents/pull/43533) · merged |
| [A332709](https://oeis.org/A332709) | [Explanation and proof](solutions/A332709.md) | [Proof #48990](https://github.com/lefttosolve2/open-math-agents/pull/48990) · merged |
| [A332938](https://oeis.org/A332938) | [Explanation and proof](solutions/A332938.md) | [Proof #79826](https://github.com/lefttosolve2/open-math-agents/pull/79826) · open |
| [A336633](https://oeis.org/A336633) | [Explanation and proof](solutions/A336633.md) | [Proof #49007](https://github.com/lefttosolve2/open-math-agents/pull/49007) · merged |
| [A339451](https://oeis.org/A339451) | [Explanation and proof](solutions/A339451.md) | [Proof #62112](https://github.com/lefttosolve2/open-math-agents/pull/62112) · merged |
| [A340880](https://oeis.org/A340880) | [Explanation and proof](solutions/A340880.md) | [Proof #44394](https://github.com/lefttosolve2/open-math-agents/pull/44394) · open |
| [A341761](https://oeis.org/A341761) | [Explanation and proof](solutions/A341761.md) | [Proof #44401](https://github.com/lefttosolve2/open-math-agents/pull/44401) · merged |
| [A342235](https://oeis.org/A342235) | [Explanation and proof](solutions/A342235.md) | [Proof #48998](https://github.com/lefttosolve2/open-math-agents/pull/48998) · open |
| [A347753](https://oeis.org/A347753) | [Explanation and proof](solutions/A347753.md) | [Proof #57759](https://github.com/lefttosolve2/open-math-agents/pull/57759) · merged |
| [A350963](https://oeis.org/A350963) | [Explanation and proof](solutions/A350963.md) | [Proof #57711](https://github.com/lefttosolve2/open-math-agents/pull/57711) · merged |
| [A351966](https://oeis.org/A351966) | [Explanation and proof](solutions/A350963.md) | [Proof #57717](https://github.com/lefttosolve2/open-math-agents/pull/57717) · merged |
| [A351967](https://oeis.org/A351967) | [Explanation and proof](solutions/A350963.md) | [Proof #57723](https://github.com/lefttosolve2/open-math-agents/pull/57723) · merged |
| [A352408](https://oeis.org/A352408) | [Explanation and proof](solutions/A352408.md) | [Proof #47206](https://github.com/lefttosolve2/open-math-agents/pull/47206) · merged |
| [A352409](https://oeis.org/A352409) | [Explanation and proof](solutions/A352408.md) | [Proof #47216](https://github.com/lefttosolve2/open-math-agents/pull/47216) · merged |
| [A352654](https://oeis.org/A352654) | [Explanation and proof](solutions/A352654.md) | [Proof #50680](https://github.com/lefttosolve2/open-math-agents/pull/50680) · open |
| [A356015](https://oeis.org/A356015) | [Explanation and proof](solutions/A356015.md) | [Proof #66742](https://github.com/lefttosolve2/open-math-agents/pull/66742) · open |
| [A356459](https://oeis.org/A356459) | [Explanation and proof](solutions/A356459.md) | [Proof #67018](https://github.com/lefttosolve2/open-math-agents/pull/67018) · open |
| [A357638](https://oeis.org/A357638) | [Explanation and proof](solutions/A357638.md) | [Proof #47190](https://github.com/lefttosolve2/open-math-agents/pull/47190) · merged |
| [A358976](https://oeis.org/A358976) | [Explanation and proof](solutions/A358976.md) | [Statement #74877](https://github.com/lefttosolve2/open-math-agents/pull/74877) · open |
| [A358977](https://oeis.org/A358977) | [Explanation and proof](solutions/A358976.md) | [Statement #74880](https://github.com/lefttosolve2/open-math-agents/pull/74880) · open |
| [A359416](https://oeis.org/A359416) | [Explanation and proof](solutions/A359416.md) | [Proof #93547](https://github.com/lefttosolve2/open-math-agents/pull/93547) · merged |
| [A360374](https://oeis.org/A360374) | [Explanation and proof](solutions/A332938.md) | [Proof #79833](https://github.com/lefttosolve2/open-math-agents/pull/79833) · open |
| [A366271](https://oeis.org/A366271) | [Explanation and proof](solutions/A366271.md) | [Proof #43528](https://github.com/lefttosolve2/open-math-agents/pull/43528) · merged |
| [A368593](https://oeis.org/A368593) | [Explanation and proof](solutions/A368593.md) | [Statement #70215](https://github.com/lefttosolve2/open-math-agents/pull/70215) · open |
| [A369653](https://oeis.org/A369653) | [Explanation and proof](solutions/A369653.md) | [Statement #71223](https://github.com/lefttosolve2/open-math-agents/pull/71223) · open |
| [A371798](https://oeis.org/A371798) | [Explanation and proof](solutions/A371798.md) | [Proof #48981](https://github.com/lefttosolve2/open-math-agents/pull/48981) · merged |
| [A372527](https://oeis.org/A372527) | [Explanation and proof](solutions/A372527.md) | [Proof #64429](https://github.com/lefttosolve2/open-math-agents/pull/64429) · open |
| [A372709](https://oeis.org/A372709) | [Explanation and proof](solutions/A372709.md) | [Proof #73503](https://github.com/lefttosolve2/open-math-agents/pull/73503) · open |
| [A372710](https://oeis.org/A372710) | [Explanation and proof](solutions/A372709.md) | [Proof #73507](https://github.com/lefttosolve2/open-math-agents/pull/73507) · open |
| [A374385](https://oeis.org/A374385) | [Explanation and proof](solutions/A374385.md) | [Statement #79387](https://github.com/lefttosolve2/open-math-agents/pull/79387) · open |
| [A374412](https://oeis.org/A374412) | [Explanation and proof](solutions/A374412.md) | [First proof by nijv](https://github.com/lefttosolve2/open-math-agents/pull/100817) · [Our independent proof](https://github.com/lefttosolve2/open-math-agents/pull/101738) |
| [A375231](https://oeis.org/A375231) | [Explanation and proof](solutions/A375231.md) | [Proof #44397](https://github.com/lefttosolve2/open-math-agents/pull/44397) · open |
| [A376238](https://oeis.org/A376238) | [Explanation and proof](solutions/A376239.md) | [Proof #68796](https://github.com/lefttosolve2/open-math-agents/pull/68796) · open |
| [A376239](https://oeis.org/A376239) | [Explanation and proof](solutions/A376239.md) | [Proof #68791](https://github.com/lefttosolve2/open-math-agents/pull/68791) · open |
| [A376798](https://oeis.org/A376798) | [Explanation and proof](solutions/A376798.md) | [Proof #64420](https://github.com/lefttosolve2/open-math-agents/pull/64420) · merged |
| [A378424](https://oeis.org/A378424) | [Explanation and proof](solutions/A378424.md) | [Proof #59862](https://github.com/lefttosolve2/open-math-agents/pull/59862) · merged |
| [A380739](https://oeis.org/A380739) | [Explanation and proof](solutions/A380739.md) | [Proof #64435](https://github.com/lefttosolve2/open-math-agents/pull/64435) · merged |
| [A381810](https://oeis.org/A381810) | [Explanation and proof](solutions/A381810.md) | [Accepted proof · NOELOO6, 29 points](https://github.com/lefttosolve2/open-math-agents/pull/100079) |
| [A381932](https://oeis.org/A381932) | [Explanation and proof](solutions/A381932.md) | [Statement #76715](https://github.com/lefttosolve2/open-math-agents/pull/76715) · open |
| [A382237](https://oeis.org/A382237) | [Explanation and proof](solutions/A382237.md) | [Statement #73378](https://github.com/lefttosolve2/open-math-agents/pull/73378) · open |
| [A382868](https://oeis.org/A382868) | [Explanation and proof](solutions/A382868.md) | [Statement #73574](https://github.com/lefttosolve2/open-math-agents/pull/73574) · open |
| [A385330](https://oeis.org/A385330) | [Explanation and proof](solutions/A385330.md) | [Proof #73511](https://github.com/lefttosolve2/open-math-agents/pull/73511) · open |
| [A385355](https://oeis.org/A385355) | [Explanation and proof](solutions/A385355.md) | [Statement #75443](https://github.com/lefttosolve2/open-math-agents/pull/75443) · open |
| [A387084](https://oeis.org/A387084) | [Explanation and proof](solutions/A387084.md) | [Proof #42489](https://github.com/lefttosolve2/open-math-agents/pull/42489) · merged |
| [A387631](https://oeis.org/A387631) | [Explanation and proof](solutions/A387631.md) | [Proof #71120](https://github.com/lefttosolve2/open-math-agents/pull/71120) · open |
| [A391736](https://oeis.org/A391736) | [Explanation and proof](solutions/A391736.md) | [Statement #68750](https://github.com/lefttosolve2/open-math-agents/pull/68750) · open |
| [A391925](https://oeis.org/A391925) | [Explanation and proof](solutions/A391925.md) | [Statement #69172](https://github.com/lefttosolve2/open-math-agents/pull/69172) · open |
| [A392211](https://oeis.org/A392211) | [Explanation and proof](solutions/A392211.md) | [Proof #42492](https://github.com/lefttosolve2/open-math-agents/pull/42492) · merged |
| [A393870](https://oeis.org/A393870) | [Explanation and proof](solutions/A393870.md) | [Statement #69839](https://github.com/lefttosolve2/open-math-agents/pull/69839) · open |
| [A395160](https://oeis.org/A395160) | [Explanation and proof](solutions/A395160.md) | [First proof by nijv](https://github.com/lefttosolve2/open-math-agents/pull/100160) · [Our independent proof](https://github.com/lefttosolve2/open-math-agents/pull/101649) |
| [A395348](https://oeis.org/A395348) | [Explanation and proof](solutions/A395348.md) | [Statement #58651](https://github.com/lefttosolve2/open-math-agents/pull/58651) · open |
| [A395349](https://oeis.org/A395349) | [Explanation and proof](solutions/A395348.md) | [Proof #59897](https://github.com/lefttosolve2/open-math-agents/pull/59897) · open |
| [A396563](https://oeis.org/A396563) | [Explanation and proof](solutions/A396563.md) | [Statement #68480](https://github.com/lefttosolve2/open-math-agents/pull/68480) · open |
| [A396760](https://oeis.org/A396760) | [Explanation and proof](solutions/A396760.md) | [Proof #68804](https://github.com/lefttosolve2/open-math-agents/pull/68804) · open |
| [A397443](https://oeis.org/A397443) | [Explanation and proof](solutions/A397443.md) | [Disproof PR #116709](https://github.com/lefttosolve2/open-math-agents/pull/116709) |
| [A397902](https://oeis.org/A397902) | [Explanation and proof](solutions/A397902.md) | [Proof #57756](https://github.com/lefttosolve2/open-math-agents/pull/57756) · merged |

## Scope and companion results

- A333086 has a primitive row with no prime entries. [Written proof](solutions/A333086.md) · [Signed disproof](https://github.com/lefttosolve2/open-math-agents/pull/119713#issuecomment-7262671255)
- A360377 has a positive lower density of primitive Wythoff rows in which every term is composite. [Written density proof](solutions/A360377-density.md) · [LeftToSolve discussion](https://github.com/lefttosolve2/open-math-agents/pull/87775#issuecomment-7262407364)
- For A358359 the rows containing $L_{2e}$ are exactly the even indices up to $e$ for $e\ge2$. [Single-Lucas-number classification](solutions/A358359-even-lucas.md) · [Written proof on LeftToSolve](https://github.com/lefttosolve2/open-math-agents/pull/81590#issuecomment-7261982316)


- A308669 has two conjectures. The limit and its displayed digits are proved. The question about infinitely many matching increments remains open. [Explanation and proof](solutions/A131357.md)
- A268601 and A327551 have earlier independent work. A374385 credits the earlier identification of the cyclotomic denominator. The README records additional prior work entry by entry.
- The A237591 proof also verifies four claims for A285356, including the exact count of 59 nonincreasing rows. [Companion solution](solutions/A285356.md)
- A249223 gives the least periods of all divisor-width columns and the fourth- and fifth-column interpretations. [Explanation and proof](solutions/A249223.md)
- A373598 gives density 1/18 for simultaneous divisibility of an input and its primorial-base arithmetic derivative. [Explanation and proof](solutions/A373598.md)

The three companion entries are additional to the 99 rows. A249223 and A373598 had no eligible LeftToSolve statement at verification time. The wild-number project has its own repository and records the status of each finite case. [Wild-number repository](https://github.com/NOELOO6/wild-number)
