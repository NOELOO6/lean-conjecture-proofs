# A counterexample to Firoozbakht’s prime concatenation conjecture

Let $p_n$ denote the $n$th prime, starting at $p_1=2$. Write $F(n,k)$ for the decimal concatenation of the first $n$ primes, with the same nonnegative integer $k$ inserted in every gap. The separator $0$ has one digit. There is an index

$$279238341033927\le n\le279238341052781$$

with $n\not\equiv1\pmod3$ such that **every** $F(n,k)$ is divisible by 11. All these numbers exceed 11. Hence there is no prime concatenation at this index, even with an arbitrarily large separator. This refutes the 2003 conjecture in both its positive and exceptional-set formulations. [Firoozbakht’s A083677](https://oeis.org/A083677) · [Companion A083684](https://oeis.org/A083684)

## The two gap coefficients

For a fixed digit length $d$ of $k$, write $F(n,k)\equiv A_d(n)+B_d(n)k\pmod{11}$. At $n=1$ the coefficients are $2,0$. Appending the separator and an $e$-digit prime $p$ gives

$$A'_d=(-1)^{d+e}A_d+p,\qquad B'_d=(-1)^{d+e}B_d+(-1)^e\pmod{11}.$$

This follows directly from $10\equiv-1\pmod{11}$ and decimal place value. In particular there are just two coefficient pairs, one for odd widths and one for even widths. The earlier reduction by **jgx0** established the fixed-width affine formula and studied modular obstructions at small indices. [Earlier LeftToSolve reduction](https://github.com/lefttosolve2/open-math-agents/pull/119725)

Set $N=\pi(10^{16})=279238341033925$. The gap coefficients after the first $N$ primes are

$$ (B_{\rm odd}(N),B_{\rm even}(N))=(2,0) \pmod{11}.$$

To check this, start at $n=1$ and apply the displayed recurrence in blocks of equal prime digit length. The first block has three further primes after 2. At length $e>1$ the block has $\pi(10^e)-\pi(10^{e-1})$ primes. A map $x\mapsto x+b$ iterated $h$ times gives $x+hb$, and $x\mapsto -x+b$ is an involution. The script below includes the 16 published counts it uses. [Prime counts at powers of ten](https://oeis.org/A006880/b006880.txt)

## Eliminating both unknown constants

Let $q_i=p_{N+i}$, and for $t$ even define

$$ S_t=\sum_{i=1}^{t}q_i,\qquad H_t=\sum_{i=1}^{t}(-1)^i q_i.$$

The primes used below have 17 digits. An odd separator width therefore updates its constant by $A\mapsto A+q_i$ and its coefficient by $B\mapsto B-1$. An even width updates the two residues by $A\mapsto -A+q_i$ and $B\mapsto -B-1$. At every $t\equiv2\pmod{22}$, both gap coefficients vanish, and the two constants become

$$ A_{\rm odd}(N)+S_t,\qquad A_{\rm even}(N)+H_t.$$

Enumerate the primes in $(10^{16},10^{16}+692419]$, keeping the offsets $t$ with $t\equiv2\pmod{22}$ and $N+t\not\equiv1\pmod3$. The pairs $(S_t,H_t)\bmod11$ attain all 121 possible values. In particular one retained offset cancels both unknown constants simultaneously. Its index satisfies the conjecture’s eligibility conditions, and $11\mid F(N+t,k)$ for every $k$. This proves the claimed counterexample. The certificate identifies a list of 121 candidate indices, which suffices for the existential assertion.

## Reproducing the finite check

Run `python3 verify.py`. It checks the gap coefficients, sieves the interval by all primes up to the exact square root of the upper endpoint, counts 18,856 primes, and prints one offset for each of the 121 residue pairs. The rows are indexed by $S_t$ and the columns by $H_t$, starting at zero. The largest offset in the table is 18,856. The prime counts through $10^{16}$ are tabulated inputs. [Verifier](verify.py)

A hosted check recomputed all 16 prime counts using both the Gourdon and the Deleglise–Rivat algorithms. It then reproduced the interval certificate. [Verification run](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46530765255)

The Lean proof gives an admissible index where every separator yields a composite concatenation. Lean has verified the local prime window, the residue cover, and the prime counts at powers of ten through $10^{13}$. The final implications for both registered conjectures still require three residues. If $D_j$ counts the $j$-digit primes, these are $D_{14}\equiv0\pmod{11}$, $D_{15}\equiv1\pmod2$, and $D_{16}\equiv7\pmod{11}$. [Conditional registered proofs](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46602974032/job/142488581342) · [Ten-trillion theorem](counts/13/checked/CertifiedDecimal13.lean)

A separate numerical calculation recovers $\pi(10^{16})=279{,}238{,}341{,}033{,}925$ from 19,232 lower sieve terms, 49,229 upper terms, and an independently computed semiprime correction of 134,415,413,869,943. Its inputs include the Lean-certified prime counts at both ends of the upper interval. The quick replay checks every prime index and subtotal. The full replay regenerates all 79 lower graphs, all upper quotient ranks, and the semiprime sum. The final calculation uses no tabulated value of $\pi(10^{16})$. Run `python3 Research/prime_gaps_concatenation/counts/16/numerical/replay.py` or add `--regenerate` for the full native calculation. [Numerical inputs and replay](counts/16/numerical) · [Lower sieve](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46685970304) · [Upper sieve](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46683205633) · [Independent pair-sum producer](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46629246235/job/142579085922)

## Kernel certificates

The decimal-width recurrence now derives the two gap coefficients from the fifteen prime counts at powers of ten from 100 through 10¹⁶. The count at 10 is proved directly. The table still occurs as an explicit hypothesis of `decade_slopes`. [Boundary recurrence](Boundary.lean) · [Count inputs and coefficient calculation](DecadeTable.lean)

A second certificate represents each prime by a recursive Lucas witness and checks the integers between consecutive primes by a common factor or a Fermat witness. Its soundness theorem identifies the checked list with the actual consecutive primes used in the conjectures. The small example replays all 32 primes in (10¹⁶, 10¹⁶ + 1551] and proves the interval contains no others. [Checker](Packets.lean) · [32-prime certificate](PacketPilot.lean)

From this directory, compile `Obstruction`, `Boundary`, `DecadeTable`, `FastPower`, `Pratt`, `Interval`, and `Packets` in that order. Run each as `lean -o Name.olean Name.lean` inside the repository's `lake env` with this directory added to `LEAN_PATH`, then run `lean PacketPilot.lean`. The certificates use Lean 4.33.1 and kernel reduction.

The full interval (10¹⁶, 10¹⁶ + 692419] has now been replayed in the Lean kernel. All 197 packets passed, together proving the primality of the 18,856 listed numbers and the compositeness of every intervening integer. The packet data are checked by eight independent shards. From this directory use the Lean environment described above and run `python3 replay.py N` for each N from 0 to 7, or compile the complete `PacketData.lean` directly. [Full packet certificates](PacketData.lean) · [Hosted verification, all eight shards](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46584287932)

The separate prefix proof checks one eligible witness for each of the 121 pairs of residues modulo 11. It takes the exact enumerations of the 197 intervals as its input. `FullRows.lean` contains the compressed gaps. `FullCover.lean` proves the residues by combining consecutive blocks of actual primes. The wrappers in `RegisteredForms.lean` identify the disproof with the two registered statements, including their different decimal-length and indexing conventions. [Prefix lemmas](CoverTools.lean) · [Residue witnesses](FullCover.lean) · [Hosted verification and axiom audit](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46586924398) · [Registered formulations](RegisteredForms.lean)

The outstanding global inputs are the prime counts at the decimal boundaries in `CountInputs`. The external recomputation above and the Lean certificates are available independently.

## Joined Lean proof

`FiroozCert.Full.a083677` and `FiroozCert.Full.a083684` prove the exact registered negations assuming `Firoozbakht.CountInputs`. A single hosted run compiled all dependencies, established the exact list of primes, checked the 121 prefixes, and audited both final theorems. Each uses only the standard axioms `propext`, `Classical.choice`, and `Quot.sound`. Run `bash replay-root-inputs.sh` from this checkout to reproduce it. The hosted check used up to about 14 GiB of memory. [Joined proof](FullResult.lean) · [Verification run](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46587113618)

The joined proof certifies all 18,856 primes together by trial division on their exact product. It checks every possible prime divisor through 100,000,000 using eight coprimality computations. The remaining 27,737 integers missed by a wheel containing all primes through 4093 receive explicit proper-divisor witnesses. Together with the wheel these account for every omitted integer. This supplies a second verification of the full interval, independent of the Lucas and Fermat checks. [Batch primality theorem](BatchProof.lean) · [Proper-divisor checker](GapHints.lean)

## Certifying the global counts

Lean proves five of the fifteen `CountInputs` entries directly, at 10² through 10⁶. At the last endpoint the kernel checks π(10⁶) = 78,498. The positive integer being counted in each file is (10^e-1), which matches the strict boundary in the conjecture proof. [Small boundaries](LowCounts.lean) · [Million endpoint](FirstMillion.lean) · [Hosted million-endpoint check](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46587748823/job/142437678523)

The general counting development proves the recurrence for removing a prime from a partial sieve, Meissel’s formula for counting the surviving products of two primes, and a Legendre counter with a periodic wheel of length 210. The result of that counter equals Mathlib’s prime-counting function at every natural-number input. [Partial sieve](Phi.lean) · [Surviving products](Meissel.lean) · [Meissel’s formula](Pairs.lean) · [Legendre counter](Legendre.lean)

The checked table now also includes π(10⁷) = 664,579 and π(10⁸) = 5,761,455. Lean certified the former by a segmented sieve and the latter with Meissel’s formula. The quotient lookup in the latter proof comes from a checked bit table with exact prefix counts. Seven of the fifteen decimal counts in `CountInputs` now have kernel proofs here. [Ten-million boundary](Decimal7.lean) · [Hundred-million boundary](Quotient8.lean) · [Ten-million audit](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46590854983/job/142448062925) · [Hundred-million audit](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46590854983/job/142448062671)

### Bounded sieve expansion

`Leaves.lean` proves the ordinary and special leaf decomposition of Legendre's sieve underlying the Lagarias–Miller–Odlyzko method. Each retained divisor carries its inclusion–exclusion sign. A newly formed product exceeding the cutoff contributes immediately through the partial sieve for the remaining primes. The theorem applies to every cutoff and every endpoint. `RoughRank.lean`, `Cached.lean` and `Wheels.lean` connect packed survivor counts and periodic tables to that partial sieve. `Wheel13.lean` checks the period of 30,030 and its 5,760 survivors in Lean.

The independent segmented replay in `Decimal8.lean` also verifies the 5,761,455 primes below one hundred million. Both the segmented count and the Meissel count passed [the hosted kernel replay](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46590854983).

### Decimal residues and partial sieve tables

The verified 18,856-prime interval also gives the counterexamples from weaker arithmetic inputs. `ModCounts.lean` proves that, for both separator widths, the boundary calculation depends only on the prime counts modulo 22. `ModEnd.lean` combines these residues and the final index modulo 3 with the original 121 prefix witnesses.

For a larger interval that covers both admissible index classes for each offset and pair of sums, the even-separator coefficient is sufficient. Write `D(j)` for the number of primes with exactly `j` digits. Using the certified counts through one hundred million, `FiveChecks.lean` and `LowSlope.lean` reduce the vanishing of this coefficient to five congruences. They require that `D(9)+D(11)` be odd, `D(13)+D(15)` be even, `D(10)` and `D(14)` each be divisible by 11, and `D(12)+D(16)` be 9 modulo 11. Those high congruences still require verification.

`FlatRank.lean` proves a byte-prefix lookup table correct against the mathematical population count. `RangeOracle.lean` assembles checked intervals into a prime-counting function. `TriangleCounter.lean` proves the one-query-per-prime form of Meissel's semiprime correction, and `LeafRanges.lean` proves that signed partial-sieve contributions from consecutive intervals can be checked independently and combined.


Lean has certified π(10⁹) = 50,847,534. The exact theorem is `FiroozCount.Flat9.certified`, and its axiom audit reports only `propext`, `Classical.choice`, and `Quot.sound`. Run `bash replay-billion.sh` to reproduce the calculation with the repository's pinned toolchain. The final module used about 13.75 GiB. The companion 10¹⁰ job reached its final module and the runner stopped before it returned a verdict. [Billion-endpoint theorem](counts/9/Flat9Result.lean) · [Successful billion-endpoint job](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46595487812/job/142463433483)

## The longer interval certificate

Lean has verified every prime in the interval from 10¹⁶ + 1 through 10¹⁶ + 1,295,209. There are 35,272. It also checked the composite gaps and all 2,662 residue classes used in the concatenation argument. The resulting theorems `FiroozCert.Long.a083677` and `FiroozCert.Long.a083684` have a single hypothesis that the incoming even-width separator coefficient is 0 or −1 modulo 11. The ordinary and alternating residues of the prefix before this interval and the index modulo 3 can take any values. [Interval-to-conjecture proof](UniversalResult.lean) · [Residue coverage](UniversalChain.lean)

The corresponding `FiroozCert.Reduced` theorems derive both registered negations from the five concrete prime-count congruences in `ResidueChecks`, using the proven decimal counts through 10⁸. The additional billion-endpoint certificate above is available for closing those congruences. The high-count checks remain open in Lean. All four final axiom audits returned `propext`, `Classical.choice`, and `Quot.sound`. Reproduce the full interval and the conditional root proofs with `bash replay-universal.sh`. [Five-congruence theorem](FiveRoots.lean) · [Successful full replay](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46602974032/job/142488581342)

## Ten-billion endpoint and the four remaining congruences

The Lean kernel has checked π(10¹⁰) = 455,052,511, using the repository's pinned toolchain and the three standard axioms. The proof certifies the individual partial-sieve and semiprime sums and combines their verified values. Run `bash replay-ten-billion.sh` to reproduce the theorem. [Final declaration](counts/10/Flat10JoinResult.lean) · [Successful computation and axiom audit](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46604878629/job/142495014263)

Together with π(10⁸) and π(10⁹), this establishes that the ninth decimal block has odd size and the tenth has size divisible by 11. The remaining requirements are that the eleventh block have even size, the combined size of blocks 13 and 15 be even, block 14 have size divisible by 11, and the combined size of blocks 12 and 16 be 9 modulo 11. [Reduction to four congruences](FourChecks.lean)

The kernel also verifies the cutoff formula of Lagarias, Miller, and Odlyzko in `lmo_sieve`. Each special leaf has a signed squarefree weight and a smallest-factor test. Prime-pair leaves can be grouped when the endpoint counts agree, and above the cube-root threshold an entire row reduces to a difference of two prime counts. [Indexed cutoff formula](IndexedLeaves.lean) · [Grouped prime pairs](GroupedPairs.lean) · [Trivial-leaf count](TrivialPairs.lean)

For numerical verification, partial-sieve values can be supplied as a table in dependency order. A verified row either reads a previously proved value or evaluates a bounded terminal formula. Every prime gap, terminal value and subtraction is checked. The public soundness lemmas support this method for any input. [Dependency checker](PhiDag.lean) · [Kernel-checked population-count tables](PackedPrefixes.lean) · [Final counting identity](DagCount.lean)

The signed ordinary and special leaf calculation now has an end-to-end Lean example. For a sieve up to 46, it gives 14,204 survivors among the first 99,999 integers. The verified semiprime correction makes the prime count 9,592. Each partial sum, prime index and least-factor lookup is checked by the kernel. Run `bash replay-lmo-pilot.sh` from this directory. The higher decimal endpoints require their own numerical checks. [Signed layer theorem](NumericLayers.lean) · [Final certificate](counts/lmo-pilot/Lmo5End.lean) · [Replay script](replay-lmo-pilot.sh)

Lean certifies **π(10¹¹) = 4,118,054,813**. The kernel checks the contiguous prime ranks, semiprime correction, partial-sieve lookup tables and every arithmetic dependency in the final count. Subtracting the certified count at ten billion gives **3,663,002,302** eleven-digit primes. This is even and discharges the second of the original five congruences. Three conditions remain for the two full counterexamples, involving the counts of primes with 12 through 16 digits. Run `bash replay-hundred-billion.sh` to regenerate the complete certificate. [Successful axiom audit](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46608996937/job/142509053966) · [Three remaining conditions](ThreeChecks.lean) · [Exact replay](replay-hundred-billion.sh)

The [compact wheel replay](replay-wheel-pilot.sh) checks the signed partial sieve at 99,999 with cutoff 184. It proves the partial sieve count 10,163 and the prime count 9,592. It uses independent least-factor and inverse-prime-index checks, a 30-wheel with one stored rank per 128 bits, and certified lists for the semiprime correction queries. Run it from a checkout with the pinned Mathlib dependency available.

The [segmented sieve replay](replay-segmented-pilot.sh) verifies each interval of sieving primes separately. It also checks partial-sieve masks one prime at a time. At 2,879 it finds 409 positive integers with no prime factor at most 43. The same replay uses both kinds of certificate to prove the prime count 9,592 below 100,000.

The [prime-pair replay](replay-hyperbola.sh) proves the symmetry formula used to count ordered prime pairs on both sides of the hyperbola. At the numerical input 99,999 it verifies signed layer sums of −431 and −1,178 for sieve cutoffs 46 and 184. It also recovers the exact prime count 9,592 by two routes, using a signed sum and a 424-node partial-sieve trace. The two full conjecture refutations still require three prime-count congruences above the verified hundred-billion boundary.

### Prime count at one trillion

Lean verifies that exactly 37,607,912,018 primes lie below one trillion. The proof checks a partial-sieve value of 57,113,659,999 across 852,574 linked steps and then applies the semiprime correction. The final theorem is `FiroozCount.Transfer12.verified`. The axiom report lists `propext`, `Classical.choice`, and `Quot.sound`. The replay includes the complete source for each of its four stages and checks the original Git blob identifiers. [Final Lean audit](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46633415271/job/142615362348) · [Replay from source](replay-trillion.sh)

Together with the verified count at 10¹¹, this gives 33,489,857,205 primes in the twelfth decimal block, congruent to 2 modulo 11. The remaining sufficient conditions for the two concatenation counterexamples concern the parity of the combined thirteenth and fifteenth blocks, the fourteenth block modulo 11, and the sixteenth block modulo 11. [Lean reduction](UpperChecks.lean)

### Verified signed sieve sums at one quadrillion

For the prime count below $10^{15}$, the signed sum after sieving through 23 is 2,051,654,119,986. Three disjoint prime intervals in the subsequent sieve contribute −5,012,951,716 for $5623 < p ≤ 5639$, −2,320,628,703 for $49934 < p ≤ 50064$, and −12,003,418 for $98000 < p ≤ 100000$. The complete count still requires the intervening terms and the semiprime correction. [Initial sum](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46637291508/job/142607032624) · [Three interval audits](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46641831549)

The terminal Lean sources and SHA-256 manifests from the four successful checks are in [counts/15/bands](counts/15/bands). From a full clone with the pinned mathlib cache installed, fetch the revision history with `git fetch origin research/firooz-middle-endpoints` and run `bash Research/prime_gaps_concatenation/replay-quadrillion-bands.sh` to regenerate the inputs, check each proof and compare every generated Lean source against its archived hash.

### A prime-indexed formula for the remaining sieve terms

At any cutoff $p$ with $7 ≤ p ≤ y < (p+1)^2$, each integer at most $y$ that survives sieving through $p$ is 1 or a prime. The initial signed sum therefore reduces to one partial-sieve count per prime between a chosen lower cutoff $a$ and $y$. For a prime $q$, the query counts the survivors up to $\lfloor x/q\rfloor$ after sieving through the smaller of $p$ and $q-1$. The proof partitions the losses below $p$ according to the least prime factor.

The [complete replay](replay-prime-losses.sh) starts at $a=17$, checks the 35 independent prime terms through 184, and obtains a signed initial sum of 9,953 at $p=73$. Joining the remaining contribution gives 10,163 survivors and an exact prime count of 9,592 below 100,000. The same replay checks a numerical two-factor formula and the boundary of an extended sieve table.

At the quadrillion boundary, Lean checked the first 20 prime losses in the new formula. The primes are 41 through 131, and their total is 35,723,880,301,094. Lean also checked that the signed initial sum through 37 equals 3,553,933,213,238. The original generated Lean sources for both calculations are preserved as archives with SHA-256 manifests in [counts/15/prime-losses](counts/15/prime-losses). [Loss audit](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46652355541/job/142659605036) · [Initial-sum audit](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46649243674/job/142648655136)

Two larger inputs also passed their final kernel checks. The prime-rank table covers every argument up to 2,499,993,750, and the partial sieve covers all prime cutoffs from 5 through 7,069 for arguments through 50,380,800. Both are used to replay the 13,908,645-step candidate trace for the count below $10^{14}$. [Prime-rank audit](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46623992380/job/142657430159) · [Partial-sieve audit](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46643116244/job/142645778454)

### The semiprime correction at the quadrillion boundary

For \(x=10^{15}-1\) and \(y=400{,}000\), Lean verified that the sum of \(\pi(\lfloor x/p\rfloor)\) over primes \(y<p\le31{,}622{,}776\) is **15,839,624,880,369**. After subtracting the triangular correction the semiprime count is **13,935,131,024,293**. The kernel checked the lookup table through 2,499,993,750 and all 953 prime-query modules. The final theorem uses `propext`, `Classical.choice`, and `Quot.sound`. Run `bash Research/prime_gaps_concatenation/replay-semiprimes-15.sh` from a built checkout to reproduce both historical stages with their original source hashes. [Terminal theorem](counts/15/semiprimes/Total15Result.lean) · [Lean audit](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46652717283/job/142679392505)

The remaining count at this boundary is the number of positive integers at most \(x\) whose least prime factor exceeds \(y\), including 1. The theorem `direct_sieve_losses` computes it by summing the integers removed at each least prime factor. The theorem `jump_loss_ok` combines consecutive factors whenever their quotients are small enough for a prime-count lookup. The complete numerical replay at 99,999 gives 10,163 survivors at cutoff 184 and hence 9,592 primes. Run `bash Research/prime_gaps_concatenation/replay-direct-losses.sh` to check the example. [Direct sieve identity](DirectLoss.lean) · [Grouped prime-factor calculation](CubicJump.lean)

At the ten-quadrillion boundary, the shifted signed sum through prime 23 is 12,818,025,102,033. Lean also checked three disjoint prime-pair intervals there. The exact theorem statements, source archives, and per-module SHA-256 digests are under `counts/16/bands`. [Replay the four signed sums](replay-ten-quadrillion-bands.sh) · [Hosted verification](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46658783169)

For the direct sieve at the quadrillion boundary, prime indices 32 through 63 remove 16,168,372,379,433 survivors, indices 64 through 79 remove 4,209,761,244,019, and indices 33852 through 33859 remove 971,389,554. At the ten-quadrillion boundary, indices 12 through 31 remove 357,238,799,578,294. Indices start at zero for the prime 2. Each loss is the number of integers with that least prime factor. The posted archives contain the Lean source files for every checked interval, including the prime-table lookup definitions and terminal theorem. [Quadrillion intervals](counts/15/direct) · [Ten-quadrillion interval](counts/16/direct) · [Interior interval verdict](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46659450387/job/142684706210) · [Final eight verdict](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46661088038/job/142690500138) · [Two-boundary verdict](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46663699397)

The prime-count certificate can check each internal sieve operation separately from its terminal values and compressed prime intervals. The complete replay for 99,999 has 57 linked operations and 31 distinct terminal values and certifies a count of 9,592 primes. The new direct base theorems count the survivors after prime 37 at both large endpoints. [Replay the certificate](replay-checked-ledger.sh) · [Graph soundness](RevealedTrace.lean) · [Initial sieve counts](DirectBases.lean) · [Transfer between prime tables](LossIntervals.lean)

### The prime counts at both ends of the high quotient interval

The sieve for the 10¹⁶ boundary uses individual prime counts of the form π(⌊(10¹⁶−1)/q⌋). Two independent Legendre certificates establish π(11,603,927,039) = 524,478,884 and π(46,415,216,639) = 1,973,923,502. Their difference is 1,449,444,618. The Lean proof checks 3,645 rows shared by the two calculations. Both terminal theorems use only the standard axioms reported in the [verification log](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46673414866/job/142734567103).

Run `bash Research/prime_gaps_concatenation/replay-high-ranks.sh` to rebuild the input tables, replay the proofs and compare the resulting sources with [the originals](counts/high-ranks/anchors). The source manifest records the historical Git blob identifier for every input file.

A separate [factor certificate](counts/high-ranks/factor-packets) verifies that every unmarked wheel candidate in sixteen packets has two proper factors. Each packet covers 32,768 candidates. Run `bash Research/prime_gaps_concatenation/replay-factor-packets.sh` to check the original packet sources directly. The interior of the high quotient interval and the full conjecture proofs still require further evidence. [Factor verification](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46676485473/job/142745652389)

## The exact prime count at ten trillion

Lean proves that exactly **346,065,536,839** primes are below $10^{13}$. The partial sieve leaves **530,319,039,065** integers coprime to $43088!$ up to $10^{13}-1$. The semiprime correction and the final count were checked in the same Lean environment. The axiom report for `FiroozCount.Transfer13.verified` lists `propext`, `Classical.choice`, and `Quot.sound`. [Final Lean theorem](counts/13/checked/CertifiedDecimal13.lean) · [Hosted verification](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46688490663/job/142789009115)

Run `bash Research/prime_gaps_concatenation/replay-ten-trillion.sh` from a built checkout to regenerate the inputs, the twelve proof shards and the final theorem. The replay compares the generated Lean sources with the checked release. With this boundary and the trillion boundary proved, the concatenation argument still needs three decade residues, for 14, 15, and 16 digits. [Replay script](replay-ten-trillion.sh) · [Remaining hypotheses](Beyond13.lean)

## Eight prime losses and two complete lookup checks

For the first eight primes above the cube root of $10^{16}-1$, Lean verifies the eight individual deletion counts in the partial sieve. They sum to **15,788,994,871**. The prime quotients belong to the interval between the two certified prime-count anchors above. Rebuild the eight exact counts with `bash Research/prime_gaps_concatenation/replay-high-ranks.sh --eight-losses`. [The eight theorems](counts/high-ranks/eight-losses/HighLossRanks15End.lean) · [Lean audit](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46681609046/job/142764213240)

For the $10^{15}-1$ sieve, Lean also verified the predecessor-prime lookup at all **400,001** positions and the values of all **2,897** terminal entries handled by prime counting. The published binary preserves the original graph indices. Rebuild these checks with `bash Research/prime_gaps_concatenation/replay-high-ranks.sh --ledger-lookups`. [Predecessor theorem](counts/high-ranks/ledger-lookups/BaseLookups15GapVerified.lean) · [Prime-count terminals](counts/high-ranks/ledger-lookups/BaseLookups15RankVerified.lean) · [Lean audit](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46682183798/job/142766273366)

## Twelve terminal values and six prime-count anchors

Lean independently evaluated the twelve cubic terminal entries of the $10^{15}-1$ partial sieve using 7,836 arithmetic rows. The theorem covers original indices 6,075,082 through 6,075,093. For example, exactly 455,604,468 integers up to 10,012,916,662 are coprime to $99859!$. The replay regenerates and hashes the entire original terminal array before checking these entries. Run `bash Research/prime_gaps_concatenation/replay-high-ranks.sh --cubic-leaves`. [The twelve exact values](counts/high-ranks/cubic-leaves/IndependentCubicLeaves15Values.lean) · [Original index theorem](counts/high-ranks/cubic-leaves/IndependentCubicLeaves15End.lean) · [Lean audit](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46695803497/job/142815335263)

Six independent prime-count endpoints supply exact bounds for the sparse quotient calculation at $10^{16}$. The first two give 524,478,884 primes below 11,603,927,040 and 525,156,730 below 11,619,655,680. The last gives 567,836,508 primes below 12,610,560,000. Run `bash Research/prime_gaps_concatenation/replay-high-ranks.sh --interior-anchors`. [All six theorems](counts/high-ranks/interior-anchors/PrimeCensusAnchors15End.lean) · [Lean audit](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46694242735/job/142809693996)

### First 83 high quotient counts for the ten-quadrillion sieve

Lean proves all 83 requested values of `Nat.primeCounting` at the quotients of (10^{16}-1) whose exclusive endpoints lie between 11,603,927,040 and 11,619,655,680. For example, there are exactly 524,488,248 primes up to 11,604,145,464 and 525,149,517 up to 11,619,489,602. The proof checks 211 consecutive interval bounds from 128 wheel tiles. Independent counts at both endpoints force all the intermediate inequalities to be equalities. Run `bash replay-high-ranks.sh --sparse-census 0 128` to regenerate the checked sources. [83 Lean theorems](counts/high-ranks/sparse-census/0-128/ConfirmedCensus11603927040To11619655680.lean) · [Hosted kernel verdict](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46708920171/job/142862684939)

### A complete 339-prime contribution at ten quadrillion

For prime indices 67,799 through 68,137, counting the prime 2 at index zero, the sieve deletes exactly **179,145,311,343** entries in total. The Lean theorem sums the actual least-prime-factor losses at `Nat.nth Nat.Prime i`. Its inputs include 339 exact counts of primes at the quotients, obtained from certified prime counts at both endpoints and 512 tiles of checked factors. Run `bash replay-high-ranks.sh --sparse-census 512 512` to reproduce the 339 counts and the complete sum. [Lean theorem](counts/high-ranks/sparse-census/512-512/losses/ConfirmedUpper67799To68138Total.lean) · [Hosted kernel verdict](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46708920154/job/142862683677)

### All 674 requested prime counts in the first 1,024 tiles

The intervening 384 tiles add **252 exact prime counts**. Together with the 83 and 339 counts on either side, Lean now covers every requested quotient in the first 125,829,120 consecutive integers of the high-rank sieve. The middle proof joins 636 interval bounds between two independently computed endpoint counts. Run `bash replay-high-ranks.sh --sparse-census 128 384` to reproduce it. [252 Lean theorems](counts/high-ranks/sparse-census/128-384/ConfirmedCensus11619655680To11666841600.lean) · [Hosted kernel verdict](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46708920021/job/142862683333)

The 52 consecutive prime factors from 41 through 311 account for exactly **518,922,620,239,386** least-prime-factor deletions below `10^16`. The theorem joins seven original sums. Run `bash replay-lower-through-311.sh` to rebuild the underlying sieves and every loss, then check the eight published source hashes. [Lean theorem](counts/16/direct/through-311/JoinedLoss16From12To64.lean) · [Kernel verification](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46702102593/job/142895659737).

The grouped lookup theorem checks several successive prime deletions using one partial-sieve row. A separate complete example uses three such rows covering thirteen prime terms, the other trace rows, and the semiprime correction to prove there are 9,592 primes below 100,000. Run `bash replay-grid-jumps.sh` for the kernel replay. [Grouped lookup proof](GridPrimeJump.lean) · [Complete worked example](counts/grid-jump-pilot/GridEnd5.lean).

The divisor-sum parity calculation now has an end-to-end Lean check below 100,000, together with checked pieces of the actual calculation below `10^15`. The complete source bundle regenerates the divisor ranges from the endpoints and checks them in the kernel. [Proof and replay](counts/prime-parity/README.md)

Lean verified twelve exact prime counts between 12,610,559,999 and 46,415,216,639. These endpoints let independent intervals of the upper prime census be checked in parallel. The last endpoint gives $\pi(46415216639)=1973923502$. Run `bash replay-high-ranks.sh --extended-anchors` to reproduce the proofs. [Twelve exact counts](counts/high-ranks/extended-anchors/PrimeCensusAnchors15End.lean) · [Lean verification](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46730199990/job/142939134348).

Lean verified the exact prime counts at all 1,928 original upper quotients between census tiles 1,024 and 4,096. It proves the least-prime-factor contribution at the consecutive prime indices [65,871, 67,799) below $10^{16}$ is **1,037,091,513,115**. The check used 16,269,188 explicitly certified primes in 5,000 adjacent intervals, with independent endpoint counts. Replay with `bash replay-high-ranks.sh --prime-lists 1024 3072`. [Terminal theorem](counts/high-ranks/prime-lists/1024-3072/ConfirmedUpper65871To67799Total.lean) · [Lean verification](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46735040244/job/142956486686).

Lean verified the exact prime counts at all 2,436 original upper quotients between census tiles 4,096 and 8,192. It proves the least-prime-factor contribution at the consecutive prime indices [63,435, 65,871) below $10^{16}$ is **1,356,236,262,375**. The check used 21,660,162 explicitly certified primes in 6,532 adjacent intervals, with independent endpoint counts. Replay with `bash replay-high-ranks.sh --prime-lists 4096 4096`. [Terminal theorem](counts/high-ranks/prime-lists/4096-4096/ConfirmedUpper63435To65871Total.lean) · [Lean verification](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46740459367/job/142975865549).

Lean proved that the number of primes in the fifteenth decimal decade is odd. The proof verifies that $\pi(10^{14}-1)$ is even and $\pi(10^{15}-1)$ is odd, using the divisor-sum method of D. H. J. Polymath and both checked higher-power corrections. Regenerate and verify the full calculation with `bash Research/prime_gaps_concatenation/replay-fifteenth-decade.sh`. [Decade theorem](counts/prime-parity/decade15/FifteenthDecadeParity.lean) · [Lean verification](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46744533969/job/142990464768).

Lean certified **73,971,524,951,476** least-prime-factor deletions below $10^{16}$ for the 32 consecutive prime indices 64 through 95 (zero-based). Together with the preceding 52 indices, the two verified intervals account for 592,894,145,190,862 deletions. Reproduce the new interval with `bash replay-lower-interval.sh 64-96`. [Joined theorem](counts/16/direct/bands/64-96/JoinedLoss16From64To96.lean) · [Lean verification](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46745640729/job/142994480212).

A separate run certified **13,767,553,592** deletions for the four prime indices 12,000 through 12,003. For 224 identical cubic-sieve rows, reading each divisor's known prime index shortened the four measured Lean checks from 33.12 to 28.10 seconds. Reproduce the full calculation and comparison with `bash replay-lower-interval.sh 12000-12004`. [Four-prime theorem](counts/16/direct/bands/12000-12004/Loss16DirectFrom12000To12004Total.lean) · [Lean verification](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46742184831/job/142982036812).

The packed lookup theorem verifies every inclusive prime count through **2,088,958**. It stores the eight wheel candidates in each block of 30 integers together with the preceding count. Lean checked 4,096 sampled queries from the ten-quadrillion sieve with both lookups. The 16 files took 29.36 seconds with the prior lookup and 27.01 seconds with the packed lookup, including import time. Rebuild and compare the same sources with `bash replay-byte-rank.sh`. [Prime-count theorem](counts/16/packed-prime-rank/ByteRank14P544W128End.lean) · [Lean verification](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46747244846/job/143000276783).

Lean verified the exact prime counts at all 2,066 original upper quotients between census tiles 12,288 and 16,384. It proves the least-prime-factor contribution at the consecutive prime indices [59,105, 61,171) below $10^{16}$ is **1,239,658,866,061**. The check used 21,587,405 explicitly certified primes in 6,162 adjacent intervals, with independent endpoint counts. Replay with `bash replay-high-ranks.sh --prime-lists 12288 4096`. [Terminal theorem](counts/high-ranks/prime-lists/12288-4096/ConfirmedUpper59105To61171Total.lean) · [Lean verification](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46740429156/job/142975754368).

### A single residue suffices for both refutations

Write \(P_j=\pi(10^j-1)\). The checked small endpoints give the even-width gap coefficient \(6\) after the primes with 13 digits. The proved odd parity of the number of 15-digit primes then gives the coefficient after 16 digits as \(P_{16}-P_{15}-P_{14}-7\) modulo 11. The certified prime window covers both possible offset parities. Consequently either residue 6 or 7 for \(P_{16}+10(P_{14}+P_{15})\) suffices for both counterexamples. The independently computed counts give 609733462768635, with residue 7. A kernel certificate of this last congruence remains open. The kernel-checked reduction is [ResidueBalance.lean](ResidueBalance.lean). It uses the earlier affine reduction credited to jgx0 and the verified window above. [Replay the reduction](replay-final-balance.sh) · [Proof of the required parity](counts/prime-parity/decade15/FifteenthDecadeParity.lean)

The lower and upper parts of the sieve at $10^{16}-1$ meet at prime index 19,244. Lean proves $\pi(215443)=19244$, $\pi(861772)=68473$, and the identity that combines the 49,229 upper prime contributions with the lower sieve. The same checker proves $\pi(99999)=9592$ end to end using 62 arithmetic rows, 33 terminal values and 30 deletion intervals. At $10^{16}-1$ the two numerical sums in this identity still require certificates. Run `bash Research/prime_gaps_concatenation/replay-shared-lower.sh` with the repository's pinned Lean toolchain. [Cutoff counts and recombination](counts/16/shared-lower/kernel/LowerSieveCutoffs.lean) · [Complete small example](counts/16/shared-lower/example/SharedLower5Count.lean)

Lean verified 5,453 more exact prime counts and least-prime-factor terms below $10^{16}$. The three consecutive bands cover prime indices [53,652, 59,105) and their proved totals add to 3,501,813,565,390. Each directory contains the sources, hashes, prime-count endpoints and the exact sum. Replay any band with `bash replay-high-ranks.sh --prime-lists OFFSET 4096`. [Tiles 16,384–20,480](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46740429156/job/143009560227) · [Tiles 20,480–24,576](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46740429156/job/143009560474) · [Tiles 24,576–28,672](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46740429156/job/143009560246)

The first two published census intervals now also have Lean proofs of their least-prime-factor sums. The prime indices [68,138, 68,390) contribute 132,573,860,137, and [68,390, 68,473) contribute 43,554,774,688 to the sieve at $10^{16}-1$. Replay them with `bash replay-high-ranks.sh --sparse-census 128 384` and `bash replay-high-ranks.sh --sparse-census 0 128`. [252 terms](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46750588089/job/143012277158) · [83 terms](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46750588089/job/143012276678)

Lean verified the exact prime counts at all 2,264 original upper quotients between census tiles 8,192 and 12,288. It proves the least-prime-factor contribution at the consecutive prime indices [61,171, 63,435) below $10^{16}$ is **1,309,642,080,506**. The check used 21,621,646 explicitly certified primes in 6,360 adjacent intervals, with independent endpoint counts. Replay with `bash replay-high-ranks.sh --prime-lists 8192 4096`. [Terminal theorem](counts/high-ranks/prime-lists/8192-4096/ConfirmedUpper61171To63435Total.lean) · [Lean verification](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46758061952/job/143038959956).
